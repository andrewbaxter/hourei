//! Interpreter for the IR exported from Lean.
//!
//! Semantics are Lean's, restricted to the first-order fragment the IR covers;
//! `check_vectors` confirms that on every `#vector` case the corpus authors
//! wrote. On top of Lean's semantics the interpreter adds one thing Lean does
//! not have: inputs may be [`Value::Unknown`]. Connectives short-circuit around
//! unknowns (a conjunction with a false side is false whatever the other side
//! is), and every unknown that was actually consulted is reported in
//! [`Evaluation::needed`], which is what drives a form that asks only for the
//! inputs that still matter.

use horei_api::{
    Ctor, Date, Decl, DeclExport, Evaluation, Export, Expr, FieldKind, FormField, InputPath,
    PathSeg, Ty, Value,
};
use std::collections::{BTreeMap, BTreeSet};

pub use horei_api;

#[derive(Debug, thiserror::Error)]
pub enum Error {
    #[error("unknown function {0}")]
    UnknownFunction(String),
    #[error("{name} has no executable IR{}", reason.as_deref().map(|e| format!(": {e}")).unwrap_or_default())]
    NoIr {
        name: String,
        reason: Option<String>,
    },
    #[error("{0} is not a function")]
    NotFunction(String),
    #[error("unbound variable {0}")]
    Unbound(String),
    #[error("{fn_} expects {expected} arguments, got {got}")]
    Arity {
        fn_: String,
        expected: usize,
        got: usize,
    },
    #[error("type error: {0}")]
    Type(String),
    #[error("record {ty} has no field {field}")]
    NoField { ty: String, field: String },
    #[error("evaluation nested deeper than {0} calls")]
    Depth(usize),
}

pub type Result<T> = std::result::Result<T, Error>;

/// Runtime value with provenance for unknowns.
#[derive(Debug, Clone, PartialEq, Eq)]
enum Val {
    Unknown(Option<InputPath>),
    Bool(bool),
    Nat(u64),
    Date(Date),
    None,
    Some(Box<Val>),
    List(Vec<Val>),
    Ctor {
        ty: String,
        name: String,
    },
    Record {
        ty: String,
        fields: BTreeMap<String, Val>,
    },
}

impl Val {
    fn to_value(&self) -> Value {
        match self {
            Val::Unknown(_) => Value::Unknown,
            Val::Bool(b) => Value::Bool(*b),
            Val::Nat(n) => Value::Nat(*n),
            Val::Date(d) => Value::Date(*d),
            Val::None => Value::None,
            Val::Some(x) => Value::Some(Box::new(x.to_value())),
            Val::List(xs) => Value::List(xs.iter().map(Val::to_value).collect()),
            Val::Ctor { ty, name } => Value::Ctor {
                ty: ty.clone(),
                name: name.clone(),
            },
            Val::Record { ty, fields } => Value::Record {
                ty: ty.clone(),
                fields: fields
                    .iter()
                    .map(|(k, v)| (k.clone(), v.to_value()))
                    .collect(),
            },
        }
    }

    /// Collect every unknown inside (for equality on partially known data).
    fn unknowns(&self, out: &mut Vec<Option<InputPath>>) {
        match self {
            Val::Unknown(p) => out.push(p.clone()),
            Val::Some(x) => x.unknowns(out),
            Val::List(xs) => xs.iter().for_each(|x| x.unknowns(out)),
            Val::Record { fields, .. } => fields.values().for_each(|x| x.unknowns(out)),
            _ => {}
        }
    }
}

const MAX_DEPTH: usize = 512;

struct Ctx {
    needed: BTreeSet<InputPath>,
    consulted: BTreeSet<String>,
    depth: usize,
}

impl Ctx {
    fn unknown(&mut self, path: &Option<InputPath>) -> Val {
        if let Some(p) = path {
            self.needed.insert(p.clone());
        }
        Val::Unknown(path.clone())
    }
}

type Env = Vec<(String, Val)>;

fn lookup<'e>(env: &'e Env, name: &str) -> Option<&'e Val> {
    env.iter().rev().find(|(n, _)| n == name).map(|(_, v)| v)
}

/// A loaded corpus ready to evaluate.
pub struct Interpreter<'a> {
    export: &'a Export,
    index: BTreeMap<&'a str, &'a DeclExport>,
}

impl<'a> Interpreter<'a> {
    pub fn new(export: &'a Export) -> Self {
        Interpreter {
            export,
            index: export.index(),
        }
    }

    pub fn export(&self) -> &'a Export {
        self.export
    }

    fn function(&self, name: &str) -> Result<(&'a [horei_api::Param], &'a Expr)> {
        let d = self
            .index
            .get(name)
            .ok_or_else(|| Error::UnknownFunction(name.into()))?;
        match &d.ir {
            Some(Decl::Function { params, body, .. }) => Ok((params, body)),
            Some(_) => Err(Error::NotFunction(name.into())),
            None => Err(Error::NoIr {
                name: name.into(),
                reason: d.ir_error.clone(),
            }),
        }
    }

    /// Convert a wire value to a runtime value, guided by its type: missing
    /// record fields become unknowns that know their own path.
    fn load_value(&self, v: &Value, ty: &Ty, path: &InputPath) -> Result<Val> {
        let mismatch = |v: &Value| Error::Type(format!("{v:?} is not a {ty:?} (at {path})"));
        Ok(match (v, ty) {
            (Value::Unknown, _) => Val::Unknown(Some(path.clone())),
            (Value::Bool(b), Ty::Bool | Ty::Prop) => Val::Bool(*b),
            (Value::Nat(n), Ty::Nat) => Val::Nat(*n),
            (Value::Date(d), Ty::Date) => Val::Date(*d),
            (Value::None, Ty::Option { .. }) => Val::None,
            (Value::Some(x), Ty::Option { elem }) => Val::Some(Box::new(self.load_value(
                x,
                elem,
                &path.child(PathSeg::Some),
            )?)),
            (Value::List(xs), Ty::List { elem }) => Val::List(
                xs.iter()
                    .enumerate()
                    .map(|(i, x)| self.load_value(x, elem, &path.child(PathSeg::Index(i))))
                    .collect::<Result<_>>()?,
            ),
            (Value::Ctor { ty: cty, name }, Ty::Named { name: tn }) if cty == tn => Val::Ctor {
                ty: cty.clone(),
                name: name.clone(),
            },
            (Value::Record { ty: rty, fields }, Ty::Named { name: tn }) if rty == tn => {
                let d = self
                    .index
                    .get(tn.as_str())
                    .ok_or_else(|| Error::UnknownFunction(tn.clone()))?;
                let Some(Decl::Structure { fields: schema }) = &d.ir else {
                    return Err(Error::Type(format!("{tn} is not a structure")));
                };
                let mut out = BTreeMap::new();
                for f in schema {
                    let p = path.child(PathSeg::Field(f.name.clone()));
                    let v = match fields.get(&f.name) {
                        Some(x) => self.load_value(x, &f.ty, &p)?,
                        None => Val::Unknown(Some(p)),
                    };
                    out.insert(f.name.clone(), v);
                }
                for k in fields.keys() {
                    if !schema.iter().any(|f| &f.name == k) {
                        return Err(Error::NoField {
                            ty: tn.clone(),
                            field: k.clone(),
                        });
                    }
                }
                Val::Record {
                    ty: tn.clone(),
                    fields: out,
                }
            }
            (v, _) => return Err(mismatch(v)),
        })
    }

    /// Evaluate `fn_` on inputs keyed by parameter name. Missing parameters are
    /// unknown.
    pub fn evaluate(&self, fn_: &str, inputs: &BTreeMap<String, Value>) -> Result<Evaluation> {
        let (params, body) = self.function(fn_)?;
        let mut env: Env = Vec::new();
        for p in params {
            let path = InputPath::root(&p.name);
            let v = match inputs.get(&p.name) {
                Some(v) => self.load_value(v, &p.ty, &path)?,
                None => Val::Unknown(Some(path)),
            };
            env.push((p.name.clone(), v));
        }
        let mut ctx = Ctx {
            needed: BTreeSet::new(),
            consulted: BTreeSet::new(),
            depth: 0,
        };
        ctx.consulted.insert(fn_.to_string());
        let v = self.eval(body, &env, &mut ctx)?;
        // Keep only the most specific paths: `x` adds nothing when `x.法人である` is listed.
        let all: Vec<InputPath> = ctx.needed.into_iter().collect();
        let needed = all
            .iter()
            .filter(|p| !all.iter().any(|q| q != *p && q.starts_with(p)))
            .cloned()
            .collect();
        Ok(Evaluation {
            value: v.to_value(),
            needed,
            consulted: ctx.consulted.into_iter().collect(),
        })
    }

    /// Evaluate `fn_` on positional, fully known literal arguments (the shape
    /// test vectors use).
    pub fn apply(&self, fn_: &str, args: &[Expr]) -> Result<Evaluation> {
        let (params, _) = self.function(fn_)?;
        if params.len() != args.len() {
            return Err(Error::Arity {
                fn_: fn_.into(),
                expected: params.len(),
                got: args.len(),
            });
        }
        let mut ctx = Ctx {
            needed: BTreeSet::new(),
            consulted: BTreeSet::new(),
            depth: 0,
        };
        let mut inputs = BTreeMap::new();
        for (p, a) in params.iter().zip(args) {
            let v = self.eval(a, &Vec::new(), &mut ctx)?;
            inputs.insert(p.name.clone(), v.to_value());
        }
        self.evaluate(fn_, &inputs)
    }

    fn eval(&self, e: &Expr, env: &Env, ctx: &mut Ctx) -> Result<Val> {
        Ok(match e {
            Expr::Var { name } => {
                let v = lookup(env, name)
                    .ok_or_else(|| Error::Unbound(name.clone()))?
                    .clone();
                if let Val::Unknown(p) = &v {
                    return Ok(ctx.unknown(p));
                }
                v
            }
            Expr::BoolLit { value } => Val::Bool(*value),
            Expr::NatLit { value } => Val::Nat(*value),
            Expr::Date { year, month, day } => Val::Date(Date {
                year: *year,
                month: *month,
                day: *day,
            }),
            Expr::Proj { target, field } => match self.eval(target, env, ctx)? {
                Val::Unknown(p) => {
                    let child = p.map(|p| p.child(PathSeg::Field(field.clone())));
                    ctx.unknown(&child)
                }
                Val::Record { ty, fields } => match fields.get(field) {
                    Some(Val::Unknown(p)) => ctx.unknown(p),
                    Some(v) => v.clone(),
                    None => {
                        return Err(Error::NoField {
                            ty,
                            field: field.clone(),
                        })
                    }
                },
                Val::Date(d) => match field.as_str() {
                    "year" => Val::Nat(d.year),
                    "month" => Val::Nat(d.month),
                    "day" => Val::Nat(d.day),
                    _ => {
                        return Err(Error::NoField {
                            ty: "Horei.Date".into(),
                            field: field.clone(),
                        })
                    }
                },
                other => return Err(Error::Type(format!("projection .{field} of {other:?}"))),
            },
            Expr::And { left, right } => {
                let l = self.truth(left, env, ctx)?;
                if l == Some(false) {
                    return Ok(Val::Bool(false));
                }
                let r = self.truth(right, env, ctx)?;
                match (l, r) {
                    (_, Some(false)) => Val::Bool(false),
                    (Some(true), Some(true)) => Val::Bool(true),
                    _ => Val::Unknown(None),
                }
            }
            Expr::Or { left, right } => {
                let l = self.truth(left, env, ctx)?;
                if l == Some(true) {
                    return Ok(Val::Bool(true));
                }
                let r = self.truth(right, env, ctx)?;
                match (l, r) {
                    (_, Some(true)) => Val::Bool(true),
                    (Some(false), Some(false)) => Val::Bool(false),
                    _ => Val::Unknown(None),
                }
            }
            Expr::Not { operand } => match self.truth(operand, env, ctx)? {
                Some(b) => Val::Bool(!b),
                None => Val::Unknown(None),
            },
            Expr::Implies {
                premise,
                conclusion,
            } => {
                let p = self.truth(premise, env, ctx)?;
                if p == Some(false) {
                    return Ok(Val::Bool(true));
                }
                let c = self.truth(conclusion, env, ctx)?;
                match (p, c) {
                    (_, Some(true)) => Val::Bool(true),
                    (Some(true), Some(false)) => Val::Bool(false),
                    _ => Val::Unknown(None),
                }
            }
            Expr::Iff { left, right } => {
                match (self.truth(left, env, ctx)?, self.truth(right, env, ctx)?) {
                    (Some(a), Some(b)) => Val::Bool(a == b),
                    _ => Val::Unknown(None),
                }
            }
            Expr::Eq { left, right } => {
                let l = self.eval(left, env, ctx)?;
                let r = self.eval(right, env, ctx)?;
                let mut unknowns = Vec::new();
                l.unknowns(&mut unknowns);
                r.unknowns(&mut unknowns);
                if unknowns.is_empty() {
                    Val::Bool(l == r)
                } else {
                    for u in unknowns {
                        ctx.unknown(&u);
                    }
                    Val::Unknown(None)
                }
            }
            Expr::Lt { left, right } => self.compare(left, right, env, ctx, |o| o.is_lt())?,
            Expr::Le { left, right } => self.compare(left, right, env, ctx, |o| o.is_le())?,
            Expr::Exists { var, over, body } => self.quantify(var, over, body, env, ctx, true)?,
            Expr::Forall { var, over, body } => self.quantify(var, over, body, env, ctx, false)?,
            Expr::Ctor { ty, name } => Val::Ctor {
                ty: ty.clone(),
                name: name.clone(),
            },
            Expr::None => Val::None,
            Expr::Some { value } => Val::Some(Box::new(self.eval(value, env, ctx)?)),
            Expr::List { elems } => Val::List(
                elems
                    .iter()
                    .map(|x| self.eval(x, env, ctx))
                    .collect::<Result<_>>()?,
            ),
            Expr::Record { ty, fields } => Val::Record {
                ty: ty.clone(),
                fields: fields
                    .iter()
                    .map(|(k, x)| Ok((k.clone(), self.eval(x, env, ctx)?)))
                    .collect::<Result<_>>()?,
            },
            Expr::Call { fn_, args } => self.call(fn_, args, env, ctx)?,
        })
    }

    /// Evaluate a proposition to `Some(bool)` or `None` for unknown.
    fn truth(&self, e: &Expr, env: &Env, ctx: &mut Ctx) -> Result<Option<bool>> {
        match self.eval(e, env, ctx)? {
            Val::Bool(b) => Ok(Some(b)),
            Val::Unknown(_) => Ok(None),
            other => Err(Error::Type(format!(
                "expected a proposition, got {other:?}"
            ))),
        }
    }

    fn compare(
        &self,
        left: &Expr,
        right: &Expr,
        env: &Env,
        ctx: &mut Ctx,
        pred: fn(std::cmp::Ordering) -> bool,
    ) -> Result<Val> {
        let l = self.eval(left, env, ctx)?;
        let r = self.eval(right, env, ctx)?;
        Ok(match (l, r) {
            (Val::Nat(a), Val::Nat(b)) => Val::Bool(pred(a.cmp(&b))),
            (Val::Date(a), Val::Date(b)) => Val::Bool(pred(a.key().cmp(&b.key()))),
            (Val::Unknown(_), _) | (_, Val::Unknown(_)) => Val::Unknown(None),
            (a, b) => return Err(Error::Type(format!("cannot order {a:?} and {b:?}"))),
        })
    }

    fn quantify(
        &self,
        var: &str,
        over: &Expr,
        body: &Expr,
        env: &Env,
        ctx: &mut Ctx,
        exists: bool,
    ) -> Result<Val> {
        let coll = match self.eval(over, env, ctx)? {
            Val::List(xs) => xs,
            Val::Unknown(_) => return Ok(Val::Unknown(None)),
            other => return Err(Error::Type(format!("quantification over {other:?}"))),
        };
        let mut unknown = false;
        for x in coll {
            let mut env2 = env.clone();
            env2.push((var.to_string(), x));
            match self.truth(body, &env2, ctx)? {
                Some(b) if b == exists => return Ok(Val::Bool(exists)),
                Some(_) => {}
                None => unknown = true,
            }
        }
        Ok(if unknown {
            Val::Unknown(None)
        } else {
            Val::Bool(!exists)
        })
    }

    fn call(&self, fn_: &str, args: &[Expr], env: &Env, ctx: &mut Ctx) -> Result<Val> {
        let argv: Vec<Val> = args
            .iter()
            .map(|a| self.eval(a, env, ctx))
            .collect::<Result<_>>()?;
        let arity = |n: usize| -> Result<()> {
            if argv.len() == n {
                Ok(())
            } else {
                Err(Error::Arity {
                    fn_: fn_.into(),
                    expected: n,
                    got: argv.len(),
                })
            }
        };
        match fn_ {
            "Horei.unless'" => {
                arity(2)?;
                // rule ∧ ¬ exception, with the same short-circuiting as And/Not
                let rule = as_truth(&argv[0])?;
                let exc = as_truth(&argv[1])?;
                Ok(match (rule, exc) {
                    (Some(false), _) | (_, Some(true)) => Val::Bool(false),
                    (Some(true), Some(false)) => Val::Bool(true),
                    _ => Val::Unknown(None),
                })
            }
            "Horei.notYetElapsedYears" => {
                arity(3)?;
                Ok(match (&argv[0], &argv[1], &argv[2]) {
                    (Val::Date(from), Val::Nat(n), Val::Date(as_of)) => {
                        Val::Bool(as_of.key() < from.add_years(*n).key())
                    }
                    (a, b, c) if is_unknown(a) || is_unknown(b) || is_unknown(c) => {
                        Val::Unknown(None)
                    }
                    (a, b, c) => {
                        return Err(Error::Type(format!("notYetElapsedYears {a:?} {b:?} {c:?}")))
                    }
                })
            }
            "Horei.withinDaysBefore" => {
                arity(3)?;
                Ok(match (&argv[0], &argv[1], &argv[2]) {
                    (Val::Date(r), Val::Nat(n), Val::Date(d)) => {
                        Val::Bool(d.key() <= r.key() && r.key() <= d.key() + n)
                    }
                    (a, b, c) if is_unknown(a) || is_unknown(b) || is_unknown(c) => {
                        Val::Unknown(None)
                    }
                    (a, b, c) => {
                        return Err(Error::Type(format!("withinDaysBefore {a:?} {b:?} {c:?}")))
                    }
                })
            }
            "Horei.Date.addYears" => {
                arity(2)?;
                Ok(match (&argv[0], &argv[1]) {
                    (Val::Date(d), Val::Nat(n)) => Val::Date(d.add_years(*n)),
                    (a, b) if is_unknown(a) || is_unknown(b) => Val::Unknown(None),
                    (a, b) => return Err(Error::Type(format!("addYears {a:?} {b:?}"))),
                })
            }
            "Horei.Date.key" => {
                arity(1)?;
                Ok(match &argv[0] {
                    Val::Date(d) => Val::Nat(d.key()),
                    a if is_unknown(a) => Val::Unknown(None),
                    a => return Err(Error::Type(format!("Date.key {a:?}"))),
                })
            }
            "Horei.Date.mk" => {
                arity(3)?;
                Ok(match (&argv[0], &argv[1], &argv[2]) {
                    (Val::Nat(y), Val::Nat(m), Val::Nat(d)) => Val::Date(Date {
                        year: *y,
                        month: *m,
                        day: *d,
                    }),
                    (a, b, c) if is_unknown(a) || is_unknown(b) || is_unknown(c) => {
                        Val::Unknown(None)
                    }
                    (a, b, c) => return Err(Error::Type(format!("Date.mk {a:?} {b:?} {c:?}"))),
                })
            }
            "Option.toList" => {
                arity(1)?;
                Ok(match &argv[0] {
                    Val::None => Val::List(vec![]),
                    Val::Some(x) => Val::List(vec![(**x).clone()]),
                    Val::Unknown(p) => Val::Unknown(p.clone()),
                    a => return Err(Error::Type(format!("Option.toList {a:?}"))),
                })
            }
            _ => {
                let (params, body) = self.function(fn_)?;
                if params.len() != argv.len() {
                    return Err(Error::Arity {
                        fn_: fn_.into(),
                        expected: params.len(),
                        got: argv.len(),
                    });
                }
                if ctx.depth >= MAX_DEPTH {
                    return Err(Error::Depth(MAX_DEPTH));
                }
                ctx.consulted.insert(fn_.to_string());
                let env2: Env = params.iter().map(|p| p.name.clone()).zip(argv).collect();
                ctx.depth += 1;
                let r = self.eval(body, &env2, ctx);
                ctx.depth -= 1;
                r
            }
        }
    }

    /// The inputs a form must collect to evaluate `fn_`, one tree per parameter.
    pub fn form(&self, fn_: &str) -> Result<Vec<FormField>> {
        let (params, _) = self.function(fn_)?;
        params
            .iter()
            .map(|p| self.field(&p.name, None, &p.ty, &mut Vec::new()))
            .collect()
    }

    fn field(
        &self,
        name: &str,
        doc: Option<&str>,
        ty: &Ty,
        stack: &mut Vec<String>,
    ) -> Result<FormField> {
        let kind = match ty {
            Ty::Bool | Ty::Prop => FieldKind::Bool,
            Ty::Nat => FieldKind::Nat,
            Ty::Date => FieldKind::Date,
            Ty::Option { elem } => FieldKind::Option {
                inner: Box::new(self.field(name, None, elem, stack)?),
            },
            Ty::List { elem } => FieldKind::List {
                elem: Box::new(self.field(name, None, elem, stack)?),
            },
            Ty::Named { name: ty_name } => {
                let d = self
                    .index
                    .get(ty_name.as_str())
                    .ok_or_else(|| Error::UnknownFunction(ty_name.clone()))?;
                match &d.ir {
                    Some(Decl::Enum { ctors }) => FieldKind::Enum {
                        ty: ty_name.clone(),
                        ctors: ctors.clone(),
                    },
                    Some(Decl::Structure { fields }) => {
                        if stack.contains(ty_name) {
                            return Err(Error::Type(format!("recursive structure {ty_name}")));
                        }
                        stack.push(ty_name.clone());
                        let fs = fields
                            .iter()
                            .map(|f| self.field(&f.name, f.doc.as_deref(), &f.ty, stack))
                            .collect::<Result<_>>()?;
                        stack.pop();
                        FieldKind::Record {
                            ty: ty_name.clone(),
                            fields: fs,
                        }
                    }
                    Some(Decl::Function { .. }) => {
                        return Err(Error::Type(format!("{ty_name} is a function, not a type")))
                    }
                    None => {
                        return Err(Error::NoIr {
                            name: ty_name.clone(),
                            reason: d.ir_error.clone(),
                        })
                    }
                }
            }
        };
        Ok(FormField {
            name: name.to_string(),
            doc: doc.map(str::to_string),
            kind,
        })
    }
}

fn is_unknown(v: &Val) -> bool {
    matches!(v, Val::Unknown(_))
}

fn as_truth(v: &Val) -> Result<Option<bool>> {
    match v {
        Val::Bool(b) => Ok(Some(*b)),
        Val::Unknown(_) => Ok(None),
        other => Err(Error::Type(format!(
            "expected a proposition, got {other:?}"
        ))),
    }
}

/// One `#vector` the interpreter disagrees with (or could not run).
#[derive(Debug, Clone, PartialEq, Eq, serde::Serialize)]
pub struct Mismatch {
    pub index: usize,
    pub fn_: String,
    pub source: String,
    pub expected: bool,
    pub got: String,
}

/// Run every exported vector; the result is empty when the interpreter agrees
/// with Lean on all of them.
pub fn check_vectors(export: &Export) -> Vec<Mismatch> {
    let interp = Interpreter::new(export);
    let mut out = Vec::new();
    for (i, v) in export.vectors.iter().enumerate() {
        let got = match interp.apply(&v.fn_, &v.args) {
            Ok(Evaluation {
                value: Value::Bool(b),
                ..
            }) => {
                if b == v.expected {
                    continue;
                }
                b.to_string()
            }
            Ok(e) => format!("{:?} (needed {:?})", e.value, e.needed),
            Err(e) => format!("error: {e}"),
        };
        out.push(Mismatch {
            index: i,
            fn_: v.fn_.clone(),
            source: v.source.clone(),
            expected: v.expected,
            got,
        });
    }
    out
}

/// Enumerate the constructors of an enumeration, for clients that need them
/// outside a form.
pub fn enum_ctors(export: &Export, ty: &str) -> Option<Vec<Ctor>> {
    match &export.decl(ty)?.ir {
        Some(Decl::Enum { ctors }) => Some(ctors.clone()),
        _ => None,
    }
}

#[cfg(test)]
mod tests {
    use super::*;

    fn load() -> Export {
        let path = std::env::var("HOREI_CORPUS").unwrap_or_else(|_| {
            concat!(
                env!("CARGO_MANIFEST_DIR"),
                "/../../lean/.lake/build/corpus.json"
            )
            .into()
        });
        let s = std::fs::read_to_string(&path).unwrap_or_else(|e| {
            panic!(
                "cannot read corpus at {path}: {e}. Run `lake build` in lean/ or set HOREI_CORPUS."
            )
        });
        Export::from_json(&s).expect("corpus.json does not match horei-api types")
    }

    #[test]
    fn vectors_agree_with_lean() {
        let export = load();
        assert!(!export.vectors.is_empty(), "no vectors exported");
        let bad = check_vectors(&export);
        assert!(
            bad.is_empty(),
            "{}",
            serde_json::to_string_pretty(&bad).unwrap()
        );
    }

    #[test]
    fn every_function_has_a_form() {
        let export = load();
        let interp = Interpreter::new(&export);
        for d in &export.decls {
            if matches!(d.ir, Some(Decl::Function { .. })) {
                interp
                    .form(&d.name)
                    .unwrap_or_else(|e| panic!("{}: {e}", d.name));
            }
        }
    }

    #[test]
    fn partial_inputs_report_needed_paths() {
        let export = load();
        let interp = Interpreter::new(&export);
        let fn_ = "«銀行法».«登録拒否事由»";
        // Nothing known: both parameters are needed.
        let r = interp.evaluate(fn_, &BTreeMap::new()).unwrap();
        assert_eq!(r.value, Value::Unknown);
        let needed: Vec<String> = r.needed.iter().map(ToString::to_string).collect();
        assert!(needed.iter().any(|p| p == "x.法人である"), "{needed:?}");
        assert!(
            !needed.iter().any(|p| p == "x"),
            "root should be pruned: {needed:?}"
        );
        assert!(needed.iter().any(|p| p == "基準日"), "{needed:?}");
        let round: InputPath = "x.役員[1].受けた罰金刑[0].執行終了等の日?".parse().unwrap();
        assert_eq!(
            round.to_string(),
            "x.役員[1].受けた罰金刑[0].執行終了等の日?"
        );
        // A corporation with a false statement is refused whatever else is unknown.
        let mut fields = BTreeMap::new();
        fields.insert(
            "申請書等に重要事項の虚偽記載又は重要事実の記載欠落がある".to_string(),
            Value::Bool(true),
        );
        let mut inputs = BTreeMap::new();
        inputs.insert(
            "x".to_string(),
            Value::Record {
                ty: "«銀行法».«登録申請者»".into(),
                fields,
            },
        );
        let r = interp.evaluate(fn_, &inputs).unwrap();
        assert_eq!(r.value, Value::Bool(true));
    }
}
