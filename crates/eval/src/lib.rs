//! Interpreter for the IR exported from Lean.
//!
//! Semantics are Lean's, restricted to the first-order fragment the IR covers;
//! `check_vectors` confirms that on every `#vector` case the corpus authors
//! wrote. On top of Lean's semantics the interpreter adds one thing Lean does
//! not have: inputs may be [`Value::Unknown`]. Connectives short-circuit around
//! unknowns (a conjunction with a false side is false whatever the other side
//! is), and every unknown that was actually consulted is reported in
//! [`Evaluation::needed`], which is what drives a form that asks only for the
//! inputs that still matter. [`Evaluation::next`] orders them: an input behind
//! a condition that is still unknown waits for the condition.

use horei_api::{
    Ctor, Date, Decl, DeclExport, Evaluation, Export, Expr, Fact, FieldKind, FieldTerm, FormField,
    InputPath, PathSeg, Ty, Value,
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
    /// Unknowns consulted while not behind an unknown condition.
    next: BTreeSet<InputPath>,
    /// How many unknown conditions the current expression sits behind.
    blocked: usize,
    consulted: BTreeSet<String>,
    depth: usize,
}

impl Ctx {
    fn new() -> Self {
        Ctx {
            needed: BTreeSet::new(),
            next: BTreeSet::new(),
            blocked: 0,
            consulted: BTreeSet::new(),
            depth: 0,
        }
    }

    fn unknown(&mut self, path: &Option<InputPath>) -> Val {
        if let Some(p) = path {
            self.needed.insert(p.clone());
            if self.blocked == 0 {
                self.next.insert(p.clone());
            }
        }
        Val::Unknown(path.clone())
    }
}

/// Keep only the most specific paths: `x` adds nothing when `x.役員` is listed.
fn most_specific(paths: BTreeSet<InputPath>) -> Vec<InputPath> {
    let all: Vec<InputPath> = paths.into_iter().collect();
    all.iter()
        .filter(|p| !all.iter().any(|q| q != *p && q.starts_with(p)))
        .cloned()
        .collect()
}

type Env = Vec<(String, Val)>;

fn lookup<'e>(env: &'e Env, name: &str) -> Option<&'e Val> {
    env.iter().rev().find(|(n, _)| n == name).map(|(_, v)| v)
}

/// A loaded corpus ready to evaluate.
pub struct Interpreter<'a> {
    export: &'a Export,
    index: BTreeMap<&'a str, &'a DeclExport>,
    /// Leaf terms by the fact they read.
    terms: BTreeMap<Fact, Vec<FieldTerm>>,
}

impl<'a> Interpreter<'a> {
    pub fn new(export: &'a Export) -> Self {
        let index = export.index();
        Interpreter {
            export,
            terms: leaf_terms(export, &index),
            index,
        }
    }

    /// Terms whose definition reads this one input and nothing else.
    pub fn terms_of(&self, fact: &Fact) -> &[FieldTerm] {
        self.terms.get(fact).map(Vec::as_slice).unwrap_or(&[])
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
        let mut ctx = Ctx::new();
        ctx.consulted.insert(fn_.to_string());
        let v = self.eval(body, &env, &mut ctx)?;
        // A decided result needs nothing more, whatever was left unknown on
        // the way (the other side of a true disjunction, say).
        let (needed, next) = if matches!(v, Val::Unknown(_)) {
            (most_specific(ctx.needed), most_specific(ctx.next))
        } else {
            (vec![], vec![])
        };
        Ok(Evaluation {
            value: v.to_value(),
            needed,
            next,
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
        let mut ctx = Ctx::new();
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
                let r = self.behind(l, right, env, ctx)?;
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
                let c = self.behind(p, conclusion, env, ctx)?;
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

    /// Evaluate `e`, which only matters when `condition` holds. While the
    /// condition is unknown, `e`'s unknowns are needed but not asked next.
    fn behind(
        &self,
        condition: Option<bool>,
        e: &Expr,
        env: &Env,
        ctx: &mut Ctx,
    ) -> Result<Option<bool>> {
        if condition.is_some() {
            return self.truth(e, env, ctx);
        }
        ctx.blocked += 1;
        let r = self.truth(e, env, ctx);
        ctx.blocked -= 1;
        r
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
        if fn_ == "Horei.unless'" {
            // rule ∧ ¬ exception: the exception is asked once the rule applies.
            if args.len() != 2 {
                return Err(Error::Arity {
                    fn_: fn_.into(),
                    expected: 2,
                    got: args.len(),
                });
            }
            let rule = self.truth(&args[0], env, ctx)?;
            if rule == Some(false) {
                return Ok(Val::Bool(false));
            }
            let exc = self.behind(rule, &args[1], env, ctx)?;
            return Ok(match (rule, exc) {
                (_, Some(true)) => Val::Bool(false),
                (Some(true), Some(false)) => Val::Bool(true),
                _ => Val::Unknown(None),
            });
        }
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
            .map(|p| self.field(&p.name, None, None, &p.ty, &mut Vec::new()))
            .collect()
    }

    fn field(
        &self,
        name: &str,
        doc: Option<&str>,
        fact: Option<Fact>,
        ty: &Ty,
        stack: &mut Vec<String>,
    ) -> Result<FormField> {
        let kind = match ty {
            Ty::Bool | Ty::Prop => FieldKind::Bool,
            Ty::Nat => FieldKind::Nat,
            Ty::Date => FieldKind::Date,
            Ty::Option { elem } => FieldKind::Option {
                inner: Box::new(self.field(name, None, None, elem, stack)?),
            },
            Ty::List { elem } => FieldKind::List {
                elem: Box::new(self.field(name, None, None, elem, stack)?),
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
                            .map(|f| {
                                let fact = Fact {
                                    owner: ty_name.clone(),
                                    field: f.name.clone(),
                                };
                                self.field(&f.name, f.doc.as_deref(), Some(fact), &f.ty, stack)
                            })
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
            terms: fact
                .as_ref()
                .map(|f| self.terms_of(f).to_vec())
                .unwrap_or_default(),
            fact,
        })
    }
}

/// The one input a function body reads, as (parameter, field chain), when it
/// reads exactly one and calls no other rule.
fn sole_input(body: &Expr) -> Option<(String, Vec<String>)> {
    fn chain(e: &Expr) -> Option<(String, Vec<String>)> {
        match e {
            Expr::Var { name } => Some((name.clone(), vec![])),
            Expr::Proj { target, field } => {
                let (v, mut fs) = chain(target)?;
                fs.push(field.clone());
                Some((v, fs))
            }
            _ => None,
        }
    }
    /// `false` when the body does something other than combine reads of
    /// parameters with connectives and literals.
    fn walk(e: &Expr, out: &mut BTreeSet<(String, Vec<String>)>) -> bool {
        match e {
            Expr::Var { .. } | Expr::Proj { .. } => match chain(e) {
                Some(c) => {
                    out.insert(c);
                    true
                }
                None => false,
            },
            Expr::BoolLit { .. }
            | Expr::NatLit { .. }
            | Expr::Date { .. }
            | Expr::Ctor { .. }
            | Expr::None => true,
            Expr::Not { operand } => walk(operand, out),
            Expr::Some { value } => walk(value, out),
            Expr::And { left, right }
            | Expr::Or { left, right }
            | Expr::Iff { left, right }
            | Expr::Eq { left, right }
            | Expr::Lt { left, right }
            | Expr::Le { left, right } => walk(left, out) && walk(right, out),
            Expr::Implies {
                premise,
                conclusion,
            } => walk(premise, out) && walk(conclusion, out),
            Expr::Call { .. }
            | Expr::Exists { .. }
            | Expr::Forall { .. }
            | Expr::List { .. }
            | Expr::Record { .. } => false,
        }
    }
    let mut reads = BTreeSet::new();
    if !walk(body, &mut reads) || reads.len() != 1 {
        return None;
    }
    reads.into_iter().next().filter(|(_, fs)| !fs.is_empty())
}

/// Every term-carrying rule that reads a single input, keyed by that input.
fn leaf_terms(
    export: &Export,
    index: &BTreeMap<&str, &DeclExport>,
) -> BTreeMap<Fact, Vec<FieldTerm>> {
    let mut out: BTreeMap<Fact, Vec<FieldTerm>> = BTreeMap::new();
    for d in &export.decls {
        let (Some(term), Some(Decl::Function { params, body, .. })) = (&d.term, &d.ir) else {
            continue;
        };
        let Some((var, fields)) = sole_input(body) else {
            continue;
        };
        let Some(param) = params.iter().find(|p| p.name == var) else {
            continue;
        };
        // Follow the chain through nested structures to the one owning the
        // last field.
        let mut ty = &param.ty;
        let mut fact = None;
        for f in &fields {
            let Ty::Named { name } = ty else {
                fact = None;
                break;
            };
            let Some(Decl::Structure { fields: schema }) =
                index.get(name.as_str()).and_then(|d| d.ir.as_ref())
            else {
                fact = None;
                break;
            };
            let Some(sf) = schema.iter().find(|sf| &sf.name == f) else {
                fact = None;
                break;
            };
            fact = Some(Fact {
                owner: name.clone(),
                field: f.clone(),
            });
            ty = &sf.ty;
        }
        if let Some(fact) = fact {
            out.entry(fact).or_default().push(FieldTerm {
                decl: d.name.clone(),
                term: term.clone(),
                provision: d.provision.clone(),
            });
        }
    }
    out
}

fn is_unknown(v: &Val) -> bool {
    matches!(v, Val::Unknown(_))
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
    use horei_api::Selection;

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

    /// The made-up statute with amendments and bills (`lean/Fixture`), exported
    /// beside the corpus.
    fn load_fixture() -> Export {
        let path = match std::env::var("HOREI_CORPUS") {
            Ok(p) => std::path::Path::new(&p).with_file_name("fixture.json"),
            Err(_) => concat!(
                env!("CARGO_MANIFEST_DIR"),
                "/../../lean/.lake/build/fixture.json"
            )
            .into(),
        };
        let s = std::fs::read_to_string(&path).unwrap_or_else(|e| {
            panic!(
                "cannot read {}: {e}. Run `lake build` in lean/.",
                path.display()
            )
        });
        Export::from_json(&s).expect("fixture.json does not match horei-api types")
    }

    fn examinee(age: u64, disqualified: bool, trained: Option<bool>) -> Value {
        let mut fields = vec![
            ("年齢", Value::Nat(age)),
            ("欠格", Value::Bool(disqualified)),
        ];
        if let Some(t) = trained {
            fields.push(("講習修了", Value::Bool(t)));
        }
        rec("«試験法».«受験者»", &fields)
    }

    fn passes(corpus: &Export, x: Value, mark: u64) -> Value {
        let mut inputs = BTreeMap::new();
        inputs.insert("x".to_string(), x);
        inputs.insert("点".to_string(), Value::Nat(mark));
        Interpreter::new(corpus)
            .evaluate("«試験法».«合格»", &inputs)
            .unwrap()
            .value
    }

    #[test]
    fn every_view_agrees_with_lean() {
        for export in [load(), load_fixture()] {
            for v in &export.views {
                let corpus = export.view(&v.id).unwrap();
                let bad = check_vectors(&corpus);
                assert!(
                    bad.is_empty(),
                    "{}: {}",
                    v.id,
                    serde_json::to_string_pretty(&bad).unwrap()
                );
                let interp = Interpreter::new(&corpus);
                for d in &corpus.decls {
                    if matches!(d.ir, Some(Decl::Function { .. })) {
                        interp
                            .form(&d.name)
                            .unwrap_or_else(|e| panic!("{}: {}: {e}", v.id, d.name));
                    }
                    for dep in &d.deps {
                        assert!(
                            corpus.decl(dep).is_some(),
                            "{}: {} uses {dep}, which the view does not have",
                            v.id,
                            d.name
                        );
                    }
                }
            }
        }
    }

    #[test]
    fn a_date_selects_the_law_in_force() {
        let export = load_fixture();
        assert!(!export.views.iter().all(|v| v.vectors.is_empty()));
        let id = |date: &str| export.in_force(date).map(|v| v.id.as_str());
        assert_eq!(id("2021-12-31"), None);
        assert_eq!(id("2022-04-01"), Some("令和四年改正"));
        assert_eq!(id("2024-03-31"), Some("令和四年改正"));
        assert_eq!(id("2030-01-01"), Some("令和六年改正"));

        // Age 19: enough until 2022, not after. The rule that changed is the
        // age requirement; the pass rule was rebuilt on top of it.
        let young = examinee(19, false, None);
        assert_eq!(passes(&export, young.clone(), 60), Value::Bool(true));
        let y2022 = export.view("令和四年改正").unwrap();
        assert_eq!(passes(&y2022, young, 60), Value::Bool(false));

        // From 2024 the course is a new fact: unknown until answered.
        let y2024 = export.view("令和六年改正").unwrap();
        assert_eq!(
            passes(&y2024, examinee(30, false, None), 60),
            Value::Unknown
        );
        assert_eq!(
            passes(&y2024, examinee(30, false, Some(true)), 60),
            Value::Bool(true)
        );
        let form = Interpreter::new(&y2024).form("«試験法».«合格»").unwrap();
        let facts = serde_json::to_string(&form).unwrap();
        assert!(facts.contains("講習修了"), "{facts}");
        // The statute that borrows the rule follows it, and is cited at the
        // revision the view has.
        let licence = y2024.decl("«免許法».«免許を受けられる»").unwrap();
        assert_eq!(licence.module, "Fixture.Licence");
        let revision = |c: &Export| {
            let d = c.decl("«試験法».«合格»").unwrap();
            d.provision.as_ref().unwrap().instrument.revision_id.clone()
        };
        assert_eq!(revision(&export), "20200401_000000000000000");
        assert_eq!(revision(&y2024), "20240401_FIXTUREA002");
    }

    #[test]
    fn bills_combine_or_conflict() {
        let export = load_fixture();
        let bills: Vec<&str> = export.bills().map(|v| v.id.as_str()).collect();
        assert_eq!(bills.len(), 3, "{bills:?}");
        assert_eq!(export.with_bills(&[]), Selection::Enacted);

        let trained = examinee(30, false, Some(true));
        let barred = examinee(30, true, Some(true));
        let Selection::View(mark) = export.with_bills(&["合格点法案"]) else {
            panic!("the pass mark bill has a view")
        };
        let mark = export.view(&mark.id).unwrap();
        assert_eq!(passes(&mark, trained.clone(), 65), Value::Bool(false));
        assert_eq!(passes(&mark, barred.clone(), 70), Value::Bool(false));

        // Two independent bills: each one's change holds in the combination.
        let Selection::View(both) = export.with_bills(&["欠格廃止法案", "合格点法案"])
        else {
            panic!("independent bills combine")
        };
        assert!(both.removed.contains(&"«試験法».«欠格でない»".to_string()));
        let both = export.view(&both.id).unwrap();
        assert!(both.decl("«試験法».«欠格でない»").is_none());
        assert_eq!(passes(&both, barred.clone(), 65), Value::Bool(false));
        assert_eq!(passes(&both, barred, 70), Value::Bool(true));

        // Two bills rewriting the same rule do not, with or without a third.
        for choice in [
            vec!["合格点法案", "筆記免除法案"],
            vec!["合格点法案", "筆記免除法案", "欠格廃止法案"],
        ] {
            let Selection::Conflict(c) = export.with_bills(&choice) else {
                panic!("{choice:?} should conflict")
            };
            assert!(c.reason.contains("合格"), "{}", c.reason);
        }
        assert_eq!(export.with_bills(&["no such bill"]), Selection::NotBuilt);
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

    fn names(paths: &[InputPath]) -> Vec<String> {
        paths.iter().map(ToString::to_string).collect()
    }

    fn rec(ty: &str, fields: &[(&str, Value)]) -> Value {
        Value::Record {
            ty: ty.into(),
            fields: fields
                .iter()
                .map(|(k, v)| (k.to_string(), v.clone()))
                .collect(),
        }
    }

    fn person(kind: &str) -> Value {
        rec(
            "«民法».«人»",
            &[(
                "種別",
                Value::Ctor {
                    ty: "«民法».«人の種別»".into(),
                    name: kind.into(),
                },
            )],
        )
    }

    const REFUSAL: &str = "«銀行法».«登録拒否事由»";
    const APPLICANT: &str = "«銀行法».«登録申請者»";

    #[test]
    fn partial_inputs_report_needed_paths() {
        let export = load();
        let interp = Interpreter::new(&export);
        // Nothing known: both parameters are needed.
        let r = interp.evaluate(REFUSAL, &BTreeMap::new()).unwrap();
        assert_eq!(r.value, Value::Unknown);
        let needed = names(&r.needed);
        assert!(needed.iter().any(|p| p == "x.人.種別"), "{needed:?}");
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
        // A false statement is a ground whatever else is unknown, and a
        // decided result asks for nothing more.
        let mut inputs = BTreeMap::new();
        inputs.insert(
            "x".to_string(),
            rec(
                APPLICANT,
                &[(
                    "申請書等に重要事項の虚偽記載又は重要事実の記載欠落がある",
                    Value::Bool(true),
                )],
            ),
        );
        let r = interp.evaluate(REFUSAL, &inputs).unwrap();
        assert_eq!(r.value, Value::Bool(true));
        assert!(r.needed.is_empty() && r.next.is_empty(), "{r:?}");
    }

    /// Inputs behind an unknown condition wait for it, and the side of the
    /// applicant that does not apply is never asked.
    #[test]
    fn next_asks_conditions_before_what_they_guard() {
        let export = load();
        let interp = Interpreter::new(&export);
        let ask = |fields: &[(&str, Value)]| {
            let mut inputs = BTreeMap::new();
            inputs.insert("x".to_string(), rec(APPLICANT, fields));
            interp.evaluate(REFUSAL, &inputs).unwrap()
        };
        let corporate = "x.法人としての事実.";
        let individual = "x.個人としての事実.";

        // Kind unknown: it is asked; nothing that depends on it is.
        let r = ask(&[]);
        let (needed, next) = (names(&r.needed), names(&r.next));
        assert!(next.iter().any(|p| p == "x.人.種別"), "{next:?}");
        assert!(
            !next
                .iter()
                .any(|p| p.starts_with(corporate) || p.starts_with(individual)),
            "{next:?}"
        );
        assert!(
            needed.iter().any(|p| p.starts_with(corporate)),
            "{needed:?}"
        );
        assert!(next.iter().all(|p| needed.contains(p)));

        // A domestic corporation: officers, but neither the representative in
        // Japan (foreign corporations only) nor anything about individuals.
        let r = ask(&[("人", person("内国法人"))]);
        let (needed, next) = (names(&r.needed), names(&r.next));
        assert!(
            next.iter().any(|p| p == "x.法人としての事実.役員"),
            "{next:?}"
        );
        assert!(
            !needed.iter().any(|p| p.starts_with(individual)
                || p == "x.法人としての事実.日本における代表者を定めている"),
            "{needed:?}"
        );

        // A foreign corporation is asked about its representative.
        let next = names(&ask(&[("人", person("外国法人"))]).next);
        assert!(
            next.iter()
                .any(|p| p == "x.法人としての事実.日本における代表者を定めている"),
            "{next:?}"
        );

        // An individual: residence first, the agent only once abroad.
        let r = ask(&[("人", person("個人"))]);
        let (needed, next) = (names(&r.needed), names(&r.next));
        assert!(
            !needed.iter().any(|p| p.starts_with(corporate)),
            "{needed:?}"
        );
        assert!(
            next.iter()
                .any(|p| p == "x.個人としての事実.外国に住所を有する"),
            "{next:?}"
        );
        let agent = "x.個人としての事実.日本における代理人を定めている";
        assert!(needed.iter().any(|p| p == agent), "{needed:?}");
        assert!(!next.iter().any(|p| p == agent), "{next:?}");
    }

    /// A conjunction is asked one condition at a time.
    #[test]
    fn next_walks_a_conjunction_in_order() {
        let export = load();
        let interp = Interpreter::new(&export);
        let fn_ = "«銀行法».«第一号行為»";
        let r = interp.evaluate(fn_, &BTreeMap::new()).unwrap();
        assert_eq!(names(&r.next), ["x.委託者"]);
        // The ordinance's method is asked only once the relay is known to be
        // of the content alone, and never when it is not.
        let act = |fields: &[(&str, Value)]| {
            let mut all = vec![
                (
                    "委託者",
                    Value::Ctor {
                        ty: "«銀行法».«委託者»".into(),
                        name: "預金者".into(),
                    },
                ),
                ("電子情報処理組織を使用する", Value::Bool(true)),
                (
                    "為替取引の指図の伝達を受け銀行に伝達する",
                    Value::Bool(true),
                ),
            ];
            all.extend(fields.iter().cloned());
            let mut inputs = BTreeMap::new();
            inputs.insert("x".to_string(), rec("«銀行法».«行為»", &all));
            interp.evaluate(fn_, &inputs).unwrap()
        };
        let r = act(&[]);
        assert_eq!(names(&r.next), ["x.指図の内容のみの伝達である"]);
        let r = act(&[("指図の内容のみの伝達である", Value::Bool(false))]);
        assert_eq!(r.value, Value::Bool(true));
        assert!(r.needed.is_empty());
        let r = act(&[("指図の内容のみの伝達である", Value::Bool(true))]);
        assert_eq!(
            names(&r.next),
            ["x.内容のみの伝達が内閣府令で定める方法による"]
        );
    }

    /// Form inputs carry their identity and the terms they alone decide.
    #[test]
    fn form_fields_carry_facts_and_terms() {
        let export = load();
        let interp = Interpreter::new(&export);
        fn find<'f>(f: &'f FormField, path: &[&str]) -> &'f FormField {
            let Some((head, rest)) = path.split_first() else {
                return f;
            };
            let FieldKind::Record { fields, .. } = &f.kind else {
                panic!("{} is not a record", f.name)
            };
            find(
                fields
                    .iter()
                    .find(|x| x.name == *head)
                    .unwrap_or_else(|| panic!("no field {head} in {}", f.name)),
                rest,
            )
        }
        let form = interp.form(REFUSAL).unwrap();
        let x = form.iter().find(|f| f.name == "x").unwrap();
        // 法人, 外国法人 and 個人 are all decided by the applicant's kind, the
        // same fact whichever rule asks.
        let kind = find(x, &["人", "種別"]);
        let fact = kind.fact.as_ref().unwrap();
        assert_eq!(fact.to_string(), "«民法».«人».種別");
        let mut terms: Vec<&str> = kind.terms.iter().map(|t| t.term.source.as_str()).collect();
        terms.sort();
        assert_eq!(terms, ["個人", "外国法人", "法人"]);
        assert!(kind
            .terms
            .iter()
            .all(|t| t.term.status == horei_api::TermStatus::External));
        let other = interp.form("«銀行法».«登録申請書が要件を満たす»").unwrap();
        let p = other.iter().find(|f| f.name == "p").unwrap();
        assert_eq!(find(p, &["種別"]).fact, kind.fact);
        // A delegated term sits on the input that stands in for the ordinance.
        let basis = find(x, &["内閣府令で定める基準に適合する財産的基礎を有する"]);
        assert_eq!(basis.terms.len(), 1);
        assert_eq!(basis.terms[0].decl, "«銀行法».«イ_財産的基礎を有しない»");
        assert_eq!(basis.terms[0].term.status, horei_api::TermStatus::Delegated);
        // An input no term is defined by has a fact and no terms.
        let false_statement = find(
            x,
            &["申請書等に重要事項の虚偽記載又は重要事実の記載欠落がある"],
        );
        assert!(false_statement.fact.is_some() && false_statement.terms.is_empty());
    }

    /// The convention the forms rely on: a term that is not decided by
    /// anything encoded (open, delegated, external) is a definition over one
    /// input, so the input can be labelled with it and later replaced by
    /// finer ones.
    #[test]
    fn undecided_terms_read_one_input() {
        use horei_api::TermStatus::*;
        let export = load();
        let interp = Interpreter::new(&export);
        let leaf: BTreeSet<&str> = interp
            .terms
            .values()
            .flatten()
            .map(|t| t.decl.as_str())
            .collect();
        for d in &export.decls {
            let Some(term) = &d.term else { continue };
            if matches!(term.status, Delegated | External)
                && matches!(d.ir, Some(Decl::Function { .. }))
            {
                assert!(
                    leaf.contains(d.name.as_str()),
                    "{} is {:?} but reads more than one input",
                    d.name,
                    term.status
                );
            }
        }
    }
}
