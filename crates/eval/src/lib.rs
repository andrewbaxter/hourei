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
    InputPath, Int, Nat, PathSeg, Pattern, Period, Rat, Ty, Value,
};
use num_traits::{Euclid, Signed, ToPrimitive, Zero};
use std::collections::{BTreeMap, BTreeSet};
use std::rc::Rc;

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
    Nat(Nat),
    Int(Int),
    Rat(Rat),
    Date(Date),
    None,
    Some(Box<Val>),
    List(Vec<Val>),
    Ctor {
        ty: String,
        name: String,
        args: Vec<Val>,
    },
    Record {
        ty: String,
        fields: BTreeMap<String, Val>,
    },
    /// A function value: parameters, body and the variables it captured.
    Closure {
        params: Vec<String>,
        body: Rc<Expr>,
        env: Env,
    },
}

impl Val {
    fn to_value(&self) -> Value {
        match self {
            Val::Unknown(_) => Value::Unknown,
            Val::Bool(b) => Value::Bool(*b),
            Val::Nat(n) => Value::Nat(n.clone()),
            Val::Int(n) => Value::Int(n.clone()),
            Val::Rat(n) => Value::Rat(n.clone()),
            Val::Date(d) => Value::Date(*d),
            Val::None => Value::None,
            Val::Some(x) => Value::Some(Box::new(x.to_value())),
            Val::List(xs) => Value::List(xs.iter().map(Val::to_value).collect()),
            Val::Ctor { ty, name, args } => Value::Ctor {
                ty: ty.clone(),
                name: name.clone(),
                args: args.iter().map(Val::to_value).collect(),
            },
            Val::Record { ty, fields } => Value::Record {
                ty: ty.clone(),
                fields: fields
                    .iter()
                    .map(|(k, v)| (k.clone(), v.to_value()))
                    .collect(),
            },
            // Functions have no wire form; Lean cannot return one from a
            // rule a form evaluates either.
            Val::Closure { .. } => Value::Unknown,
        }
    }

    /// Collect every unknown inside (for equality on partially known data).
    fn unknowns(&self, out: &mut Vec<Option<InputPath>>) {
        match self {
            Val::Unknown(p) => out.push(p.clone()),
            Val::Some(x) => x.unknowns(out),
            Val::List(xs) => xs.iter().for_each(|x| x.unknowns(out)),
            Val::Ctor { args, .. } => args.iter().for_each(|x| x.unknowns(out)),
            Val::Record { fields, .. } => fields.values().for_each(|x| x.unknowns(out)),
            _ => {}
        }
    }

    fn is_known(&self) -> bool {
        let mut unknowns = Vec::new();
        self.unknowns(&mut unknowns);
        unknowns.is_empty()
    }
}

/// Nested calls (rule calls, helper recursion, closure applications) one
/// evaluation may make. Measured on a recursive helper: natively a level
/// costs about 11 KB of stack in debug builds and 3 KB in release, and runs on
/// `EVAL_STACK`. In wasm the engine's own call stack is the limit (V8's
/// default holds about 1,400 levels), and the linear-memory stack needs about
/// 1.1 KB per level: the default 1 MiB overflows (silently corrupting memory)
/// near 900 levels, so an embedder must link a larger one (hourei-web links
/// 16 MiB).
#[cfg(not(target_arch = "wasm32"))]
const MAX_DEPTH: usize = 20_000;
#[cfg(target_arch = "wasm32")]
const MAX_DEPTH: usize = 1_000;

/// Longest list `List.range` builds (a bounded quantifier `∀ i < n`).
const MAX_RANGE: usize = 10_000_000;

/// Stack for one evaluation. The interpreter recurses on the IR, and
/// `MAX_DEPTH` nested calls need far more than a default 2 MiB thread stack
/// (about 220 MiB in debug builds). The memory is reserved, not committed, so
/// a large figure costs nothing until used.
#[cfg(not(target_arch = "wasm32"))]
const EVAL_STACK: usize = 1 << 30;

/// Run `f` with a stack large enough for `MAX_DEPTH` nested calls. On wasm
/// there are no threads; the embedder sizes the stack at link time.
fn with_stack<T: Send>(f: impl FnOnce() -> T + Send) -> T {
    #[cfg(not(target_arch = "wasm32"))]
    {
        std::thread::scope(|s| {
            std::thread::Builder::new()
                .stack_size(EVAL_STACK)
                .spawn_scoped(s, f)
                .expect("spawn the evaluation thread")
                .join()
                .unwrap_or_else(|panic| std::panic::resume_unwind(panic))
        })
    }
    #[cfg(target_arch = "wasm32")]
    {
        f()
    }
}

struct Ctx {
    needed: BTreeSet<InputPath>,
    /// Unknowns consulted while not behind an unknown condition.
    next: BTreeSet<InputPath>,
    /// How many unknown conditions the current expression sits behind.
    blocked: usize,
    consulted: BTreeSet<String>,
    active: Vec<(String, Vec<Val>)>,
    depth: usize,
}

impl Ctx {
    fn new() -> Self {
        Ctx {
            needed: BTreeSet::new(),
            next: BTreeSet::new(),
            blocked: 0,
            consulted: BTreeSet::new(),
            active: Vec::new(),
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
            (Value::Nat(n), Ty::Nat) => Val::Nat(n.clone()),
            (Value::Int(n), Ty::Int) => Val::Int(n.clone()),
            (Value::Rat(n), Ty::Rat) => Val::Rat(n.clone()),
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
            (
                Value::Ctor {
                    ty: cty,
                    name,
                    args,
                },
                Ty::Named {
                    name: tn,
                    args: targs,
                },
            ) if cty == tn => {
                let d = self
                    .index
                    .get(tn.as_str())
                    .ok_or_else(|| Error::UnknownFunction(tn.clone()))?;
                let Some(Decl::Enum { ctors, params }) = &d.ir else {
                    return Err(Error::Type(format!("{tn} is not an inductive")));
                };
                let ctor = ctors.iter().find(|c| &c.name == name).ok_or_else(|| {
                    Error::Type(format!("inductive {tn} has no constructor {name}"))
                })?;
                if args.len() > ctor.fields.len() {
                    return Err(Error::Arity {
                        fn_: format!("{tn}.{name}"),
                        expected: ctor.fields.len(),
                        got: args.len(),
                    });
                }
                let mut loaded = Vec::with_capacity(ctor.fields.len());
                for (i, field) in ctor.fields.iter().enumerate() {
                    let path = path.child(PathSeg::Index(i));
                    let value = match args.get(i) {
                        Some(value) => {
                            self.load_value(value, &field.ty.subst(params, targs), &path)?
                        }
                        None => Val::Unknown(Some(path)),
                    };
                    loaded.push(value);
                }
                Val::Ctor {
                    ty: cty.clone(),
                    name: name.clone(),
                    args: loaded,
                }
            }
            (
                Value::Record { ty: rty, fields },
                Ty::Named {
                    name: tn,
                    args: targs,
                },
            ) if rty == tn => {
                let d = self
                    .index
                    .get(tn.as_str())
                    .ok_or_else(|| Error::UnknownFunction(tn.clone()))?;
                let Some(Decl::Structure {
                    fields: schema,
                    params,
                }) = &d.ir
                else {
                    return Err(Error::Type(format!("{tn} is not a structure")));
                };
                let mut out = BTreeMap::new();
                for f in schema {
                    let p = path.child(PathSeg::Field(f.name.clone()));
                    let v = match fields.get(&f.name) {
                        Some(x) => self.load_value(x, &f.ty.subst(params, targs), &p)?,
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
            // A rule polymorphic in a type takes any value for it.
            (v, Ty::Var { .. }) => Self::load_untyped(v, path),
            (v, _) => return Err(mismatch(v)),
        })
    }

    /// Convert a wire value without a schema (for a type parameter).
    fn load_untyped(v: &Value, path: &InputPath) -> Val {
        match v {
            Value::Unknown => Val::Unknown(Some(path.clone())),
            Value::Bool(b) => Val::Bool(*b),
            Value::Nat(n) => Val::Nat(n.clone()),
            Value::Int(n) => Val::Int(n.clone()),
            Value::Rat(n) => Val::Rat(n.clone()),
            Value::Date(d) => Val::Date(*d),
            Value::None => Val::None,
            Value::Some(x) => {
                Val::Some(Box::new(Self::load_untyped(x, &path.child(PathSeg::Some))))
            }
            Value::List(xs) => Val::List(
                xs.iter()
                    .enumerate()
                    .map(|(i, x)| Self::load_untyped(x, &path.child(PathSeg::Index(i))))
                    .collect(),
            ),
            Value::Ctor { ty, name, args } => Val::Ctor {
                ty: ty.clone(),
                name: name.clone(),
                args: args
                    .iter()
                    .enumerate()
                    .map(|(i, x)| Self::load_untyped(x, &path.child(PathSeg::Index(i))))
                    .collect(),
            },
            Value::Record { ty, fields } => Val::Record {
                ty: ty.clone(),
                fields: fields
                    .iter()
                    .map(|(k, x)| {
                        (
                            k.clone(),
                            Self::load_untyped(x, &path.child(PathSeg::Field(k.clone()))),
                        )
                    })
                    .collect(),
            },
        }
    }

    /// Evaluate `fn_` on inputs keyed by parameter name. Missing parameters are
    /// unknown.
    pub fn evaluate(&self, fn_: &str, inputs: &BTreeMap<String, Value>) -> Result<Evaluation> {
        with_stack(|| self.evaluate_here(fn_, inputs))
    }

    fn evaluate_here(&self, fn_: &str, inputs: &BTreeMap<String, Value>) -> Result<Evaluation> {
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
        // A recursively known result needs nothing more, whatever was left
        // unknown on the way (the other side of a true disjunction, say).
        let (needed, next) = if v.is_known() {
            (vec![], vec![])
        } else {
            (most_specific(ctx.needed), most_specific(ctx.next))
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

    /// Evaluate an expression. Every compound case lives in its own
    /// function: nested rule calls recurse through here, and a single large
    /// `match` would make every level's frame as large as its largest case.
    fn eval(&self, e: &Expr, env: &Env, ctx: &mut Ctx) -> Result<Val> {
        match e {
            Expr::Var { name } => self.var(name, env, ctx),
            Expr::BoolLit { value } => Ok(Val::Bool(*value)),
            Expr::None => Ok(Val::None),
            Expr::Call { fn_, args } => self.call(fn_, args, env, ctx),
            Expr::Cases { targets, arms } => self.cases(targets, arms, env, ctx),
            Expr::Lt { left, right } => self.compare(left, right, env, ctx, |o| o.is_lt()),
            Expr::Le { left, right } => self.compare(left, right, env, ctx, |o| o.is_le()),
            Expr::Add { left, right } => self.arithmetic(left, right, env, ctx, "+"),
            Expr::Sub { left, right } => self.arithmetic(left, right, env, ctx, "-"),
            Expr::Mul { left, right } => self.arithmetic(left, right, env, ctx, "*"),
            Expr::Div { left, right } => self.arithmetic(left, right, env, ctx, "/"),
            Expr::Mod { left, right } => self.arithmetic(left, right, env, ctx, "%"),
            Expr::Pow { base, exponent } => self.power(base, exponent, env, ctx),
            Expr::Min { left, right } => self.extreme(left, right, env, ctx, true),
            Expr::Max { left, right } => self.extreme(left, right, env, ctx, false),
            Expr::Exists { var, over, body } => self.quantify(var, over, body, env, ctx, true),
            Expr::Forall { var, over, body } => self.quantify(var, over, body, env, ctx, false),
            Expr::Map { var, over, body } => self.map(var, over, body, env, ctx),
            Expr::Filter { var, over, body } => self.filter(var, over, body, env, ctx),
            Expr::Fold {
                acc,
                var,
                init,
                over,
                body,
            } => self.fold((acc, var), init, over, body, env, ctx),
            Expr::Ite {
                condition,
                then_branch,
                else_branch,
            } => self.ite(condition, then_branch, else_branch, env, ctx),
            Expr::And { left, right } => self.and(left, right, env, ctx),
            Expr::Or { left, right } => self.or(left, right, env, ctx),
            Expr::Implies {
                premise,
                conclusion,
            } => self.implies(premise, conclusion, env, ctx),
            Expr::Eq { left, right } => self.equal(left, right, env, ctx),
            Expr::App { fn_, args } => self.app(fn_, args, env, ctx),
            _ => self.eval_other(e, env, ctx),
        }
    }

    #[inline(never)]
    fn var(&self, name: &str, env: &Env, ctx: &mut Ctx) -> Result<Val> {
        let v = lookup(env, name)
            .ok_or_else(|| Error::Unbound(name.to_string()))?
            .clone();
        if let Val::Unknown(p) = &v {
            return Ok(ctx.unknown(p));
        }
        Ok(v)
    }

    #[inline(never)]
    fn ite(
        &self,
        condition: &Expr,
        then_branch: &Expr,
        else_branch: &Expr,
        env: &Env,
        ctx: &mut Ctx,
    ) -> Result<Val> {
        Ok(match self.truth(condition, env, ctx)? {
            Some(true) => self.eval(then_branch, env, ctx)?,
            Some(false) => self.eval(else_branch, env, ctx)?,
            None => {
                ctx.blocked += 1;
                let then_value = self.eval(then_branch, env, ctx);
                let else_value = self.eval(else_branch, env, ctx);
                ctx.blocked -= 1;
                let then_value = then_value?;
                let else_value = else_value?;
                if then_value == else_value && !matches!(then_value, Val::Unknown(_)) {
                    then_value
                } else {
                    Val::Unknown(None)
                }
            }
        })
    }

    #[inline(never)]
    fn and(&self, left: &Expr, right: &Expr, env: &Env, ctx: &mut Ctx) -> Result<Val> {
        let l = self.truth(left, env, ctx)?;
        if l == Some(false) {
            return Ok(Val::Bool(false));
        }
        let r = self.behind(l, right, env, ctx)?;
        Ok(match (l, r) {
            (_, Some(false)) => Val::Bool(false),
            (Some(true), Some(true)) => Val::Bool(true),
            _ => Val::Unknown(None),
        })
    }

    #[inline(never)]
    fn or(&self, left: &Expr, right: &Expr, env: &Env, ctx: &mut Ctx) -> Result<Val> {
        let l = self.truth(left, env, ctx)?;
        if l == Some(true) {
            return Ok(Val::Bool(true));
        }
        let r = self.truth(right, env, ctx)?;
        Ok(match (l, r) {
            (_, Some(true)) => Val::Bool(true),
            (Some(false), Some(false)) => Val::Bool(false),
            _ => Val::Unknown(None),
        })
    }

    #[inline(never)]
    fn implies(&self, premise: &Expr, conclusion: &Expr, env: &Env, ctx: &mut Ctx) -> Result<Val> {
        let p = self.truth(premise, env, ctx)?;
        if p == Some(false) {
            return Ok(Val::Bool(true));
        }
        let c = self.behind(p, conclusion, env, ctx)?;
        Ok(match (p, c) {
            (_, Some(true)) => Val::Bool(true),
            (Some(true), Some(false)) => Val::Bool(false),
            _ => Val::Unknown(None),
        })
    }

    #[inline(never)]
    fn equal(&self, left: &Expr, right: &Expr, env: &Env, ctx: &mut Ctx) -> Result<Val> {
        let l = self.eval(left, env, ctx)?;
        let r = self.eval(right, env, ctx)?;
        let mut unknowns = Vec::new();
        l.unknowns(&mut unknowns);
        r.unknowns(&mut unknowns);
        if unknowns.is_empty() {
            Ok(Val::Bool(l == r))
        } else {
            for u in unknowns {
                ctx.unknown(&u);
            }
            Ok(Val::Unknown(None))
        }
    }

    #[inline(never)]
    fn app(&self, fn_: &Expr, args: &[Expr], env: &Env, ctx: &mut Ctx) -> Result<Val> {
        let f = self.eval(fn_, env, ctx)?;
        let argv = args
            .iter()
            .map(|a| self.eval(a, env, ctx))
            .collect::<Result<_>>()?;
        self.apply_closure(f, argv, ctx)
    }

    /// The remaining cases: literals, data construction, projections.
    #[inline(never)]
    fn eval_other(&self, e: &Expr, env: &Env, ctx: &mut Ctx) -> Result<Val> {
        Ok(match e {
            Expr::NatLit { value } => Val::Nat(value.clone()),
            Expr::IntLit { value } => Val::Int(value.clone()),
            Expr::RatLit {
                numerator,
                denominator,
            } => Val::Rat(Rat::new(numerator.clone(), denominator.clone())),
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
                    "year" => Val::Nat(d.year.into()),
                    "month" => Val::Nat(d.month.into()),
                    "day" => Val::Nat(d.day.into()),
                    _ => {
                        return Err(Error::NoField {
                            ty: "Horei.Date".into(),
                            field: field.clone(),
                        })
                    }
                },
                other => return Err(Error::Type(format!("projection .{field} of {other:?}"))),
            },
            Expr::Not { operand } => match self.truth(operand, env, ctx)? {
                Some(b) => Val::Bool(!b),
                None => Val::Unknown(None),
            },
            Expr::Neg { operand } => match self.eval(operand, env, ctx)? {
                Val::Int(n) => Val::Int(Int(-n.0)),
                Val::Rat(n) => Val::Rat(Rat(-n.0)),
                Val::Unknown(p) => Val::Unknown(p),
                other => return Err(Error::Type(format!("cannot negate {other:?}"))),
            },
            Expr::Iff { left, right } => {
                match (self.truth(left, env, ctx)?, self.truth(right, env, ctx)?) {
                    (Some(a), Some(b)) => Val::Bool(a == b),
                    _ => Val::Unknown(None),
                }
            }
            Expr::OptionBind { var, value, body } => match self.eval(value, env, ctx)? {
                Val::None => Val::None,
                Val::Some(value) => {
                    let mut env2 = env.clone();
                    env2.push((var.clone(), *value));
                    self.eval(body, &env2, ctx)?
                }
                Val::Unknown(_) => Val::Unknown(None),
                other => return Err(Error::Type(format!("Option.bind on {other:?}"))),
            },
            Expr::Ctor { ty, name, args } => Val::Ctor {
                ty: ty.clone(),
                name: name.clone(),
                args: args
                    .iter()
                    .map(|arg| self.eval(arg, env, ctx))
                    .collect::<Result<_>>()?,
            },
            Expr::Some { value } => Val::Some(Box::new(self.eval(value, env, ctx)?)),
            Expr::List { elems } => Val::List(
                elems
                    .iter()
                    .map(|x| self.eval(x, env, ctx))
                    .collect::<Result<_>>()?,
            ),
            Expr::Cons { head, tail } => {
                let head = self.eval(head, env, ctx)?;
                match self.eval(tail, env, ctx)? {
                    Val::List(tail) => {
                        let mut values = Vec::with_capacity(tail.len() + 1);
                        values.push(head);
                        values.extend(tail);
                        Val::List(values)
                    }
                    Val::Unknown(p) => Val::Unknown(p),
                    other => return Err(Error::Type(format!("list cons onto {other:?}"))),
                }
            }
            Expr::Record { ty, fields } => Val::Record {
                ty: ty.clone(),
                fields: fields
                    .iter()
                    .map(|(k, x)| Ok((k.clone(), self.eval(x, env, ctx)?)))
                    .collect::<Result<_>>()?,
            },
            Expr::Lam { params, body } => Val::Closure {
                params: params.clone(),
                body: Rc::new((**body).clone()),
                env: env.clone(),
            },
            _ => unreachable!("handled by eval"),
        })
    }

    /// Apply a function value: bind its parameters in the environment it
    /// captured. Fewer arguments give a closure over the rest; more apply the
    /// result to the remainder.
    fn apply_closure(&self, f: Val, mut argv: Vec<Val>, ctx: &mut Ctx) -> Result<Val> {
        match f {
            Val::Closure {
                params,
                body,
                mut env,
            } => {
                if argv.len() < params.len() {
                    let n = argv.len();
                    env.extend(params.iter().cloned().zip(argv));
                    return Ok(Val::Closure {
                        params: params[n..].to_vec(),
                        body,
                        env,
                    });
                }
                let rest = argv.split_off(params.len());
                env.extend(params.iter().cloned().zip(argv));
                if ctx.depth >= MAX_DEPTH {
                    return Err(Error::Depth(MAX_DEPTH));
                }
                ctx.depth += 1;
                let r = self.eval(&body, &env, ctx);
                ctx.depth -= 1;
                let r = r?;
                if rest.is_empty() {
                    Ok(r)
                } else {
                    self.apply_closure(r, rest, ctx)
                }
            }
            Val::Unknown(_) => Ok(Val::Unknown(None)),
            other => Err(Error::Type(format!("applying {other:?} as a function"))),
        }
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

    fn unknown_pattern_bindings(pattern: &Pattern, bindings: &mut Env) {
        match pattern {
            Pattern::Any | Pattern::Nat { .. } | Pattern::Int { .. } | Pattern::Rat { .. } => {}
            Pattern::Bind { name } => bindings.push((name.clone(), Val::Unknown(None))),
            Pattern::Alias { name, pattern } => {
                bindings.push((name.clone(), Val::Unknown(None)));
                Self::unknown_pattern_bindings(pattern, bindings);
            }
            Pattern::Ctor { fields, .. } => {
                for field in fields {
                    Self::unknown_pattern_bindings(field, bindings);
                }
            }
        }
    }

    /// The fields of the structure whose constructor is `ctor`, in order.
    fn structure_fields(&self, ctor: &str) -> Option<Vec<String>> {
        if ctor == "Horei.Date.mk" {
            return Some(vec!["year".into(), "month".into(), "day".into()]);
        }
        let (ty, _) = ctor.rsplit_once('.')?;
        match &self.index.get(ty)?.ir {
            Some(Decl::Structure { fields, .. }) => {
                Some(fields.iter().map(|f| f.name.clone()).collect())
            }
            _ => None,
        }
    }

    /// Match the fields of a structure value (or of a structure that is
    /// unknown as a whole) against a constructor pattern's fields.
    fn match_fields(
        &self,
        patterns: &[Pattern],
        fields: &[Val],
    ) -> Result<Option<(Env, bool, Option<InputPath>)>> {
        let mut bindings = Vec::new();
        let mut unknown = false;
        let mut unknown_path = None;
        for (pattern, value) in patterns.iter().zip(fields) {
            let Some((more, unknown_here, path)) = self.match_pattern(pattern, value)? else {
                return Ok(None);
            };
            bindings.extend(more);
            unknown |= unknown_here;
            if unknown_path.is_none() {
                unknown_path = path;
            }
        }
        Ok(Some((bindings, unknown, unknown_path)))
    }

    /// `None` is a known mismatch. The Boolean records a match that depends on
    /// an unknown constructor or literal; its bindings then contain unknowns.
    fn match_pattern(
        &self,
        pattern: &Pattern,
        value: &Val,
    ) -> Result<Option<(Env, bool, Option<InputPath>)>> {
        if let Pattern::Alias { name, pattern } = pattern {
            let Some((mut bindings, unknown, path)) = self.match_pattern(pattern, value)? else {
                return Ok(None);
            };
            bindings.push((name.clone(), value.clone()));
            return Ok(Some((bindings, unknown, path)));
        }
        if let Val::Unknown(path) = value {
            // A structure has one constructor, so its pattern matches; its
            // fields are as unknown as the structure, each at its own path.
            if let Pattern::Ctor { name, fields } = pattern {
                if let Some(names) = self.structure_fields(name) {
                    if names.len() == fields.len() {
                        let values: Vec<Val> = names
                            .iter()
                            .map(|f| {
                                Val::Unknown(
                                    path.as_ref().map(|p| p.child(PathSeg::Field(f.clone()))),
                                )
                            })
                            .collect();
                        return self.match_fields(fields, &values);
                    }
                }
            }
            match pattern {
                Pattern::Any | Pattern::Bind { .. } => {
                    let mut bindings = Vec::new();
                    if let Pattern::Bind { name } = pattern {
                        bindings.push((name.clone(), value.clone()));
                    }
                    return Ok(Some((bindings, false, None)));
                }
                _ => {
                    let mut bindings = Vec::new();
                    Self::unknown_pattern_bindings(pattern, &mut bindings);
                    return Ok(Some((bindings, true, path.clone())));
                }
            }
        }
        match pattern {
            Pattern::Any => Ok(Some((vec![], false, None))),
            Pattern::Alias { .. } => unreachable!("handled above"),
            Pattern::Bind { name } => Ok(Some((vec![(name.clone(), value.clone())], false, None))),
            Pattern::Nat { value: expected } => match value {
                Val::Nat(actual) if actual == expected => Ok(Some((vec![], false, None))),
                Val::Nat(_) => Ok(None),
                other => Err(Error::Type(format!("Nat pattern against {other:?}"))),
            },
            Pattern::Int { value: expected } => match value {
                Val::Int(actual) if actual == expected => Ok(Some((vec![], false, None))),
                Val::Int(_) => Ok(None),
                other => Err(Error::Type(format!("Int pattern against {other:?}"))),
            },
            Pattern::Rat {
                numerator,
                denominator,
            } => match value {
                Val::Rat(actual) if actual == &Rat::new(numerator.clone(), denominator.clone()) => {
                    Ok(Some((vec![], false, None)))
                }
                Val::Rat(_) => Ok(None),
                other => Err(Error::Type(format!("Rat pattern against {other:?}"))),
            },
            Pattern::Ctor {
                name: expected,
                fields: patterns,
            } => {
                let (actual, fields) = match value {
                    Val::Bool(false) => ("Bool.false".to_string(), vec![]),
                    Val::Bool(true) => ("Bool.true".to_string(), vec![]),
                    Val::Nat(n) if n.is_zero() => ("Nat.zero".to_string(), vec![]),
                    Val::Nat(n) => (
                        "Nat.succ".to_string(),
                        vec![Val::Nat(Nat(n.0.clone() - num_bigint::BigUint::from(1u8)))],
                    ),
                    Val::None => ("Option.none".to_string(), vec![]),
                    Val::Some(value) => ("Option.some".to_string(), vec![(**value).clone()]),
                    Val::List(values) if values.is_empty() => ("List.nil".to_string(), vec![]),
                    Val::List(values) => (
                        "List.cons".to_string(),
                        vec![values[0].clone(), Val::List(values[1..].to_vec())],
                    ),
                    Val::Ctor { ty, name, args } => (format!("{ty}.{name}"), args.clone()),
                    Val::Date(d) => (
                        "Horei.Date.mk".to_string(),
                        vec![
                            Val::Nat(d.year.into()),
                            Val::Nat(d.month.into()),
                            Val::Nat(d.day.into()),
                        ],
                    ),
                    Val::Record { ty, fields } => {
                        // the structure's one constructor, fields in order
                        let names = self.structure_fields(expected).ok_or_else(|| {
                            Error::Type(format!("pattern {expected} against a {ty} record"))
                        })?;
                        let values = names
                            .iter()
                            .map(|f| fields.get(f).cloned().unwrap_or(Val::Unknown(None)))
                            .collect();
                        (expected.clone(), values)
                    }
                    other => return Err(Error::Type(format!("case analysis of {other:?}"))),
                };
                let expected_short = expected
                    .rsplit('.')
                    .next()
                    .unwrap_or(expected)
                    .trim_start_matches('«')
                    .trim_end_matches('»');
                let actual_short = actual
                    .rsplit('.')
                    .next()
                    .unwrap_or(&actual)
                    .trim_start_matches('«')
                    .trim_end_matches('»');
                if expected != &actual && expected_short != actual_short {
                    return Ok(None);
                }
                if patterns.len() != fields.len() {
                    return Err(Error::Arity {
                        fn_: format!("case pattern {expected}"),
                        expected: patterns.len(),
                        got: fields.len(),
                    });
                }
                self.match_fields(patterns, &fields)
            }
        }
    }

    fn cases(
        &self,
        targets: &[Expr],
        arms: &[(Vec<Pattern>, Expr)],
        env: &Env,
        ctx: &mut Ctx,
    ) -> Result<Val> {
        let mut target_values: Vec<Option<Val>> = vec![None; targets.len()];
        let mut possible = Vec::new();
        let mut first_unknown = None;
        for (patterns, body) in arms {
            if patterns.len() != targets.len() {
                return Err(Error::Arity {
                    fn_: "case arm".into(),
                    expected: targets.len(),
                    got: patterns.len(),
                });
            }
            let needed_before = ctx.needed.clone();
            let next_before = ctx.next.clone();
            let mut bindings = Vec::new();
            let mut unknown = false;
            let mut matches = true;
            for (i, pattern) in patterns.iter().enumerate() {
                if matches!(pattern, Pattern::Any) {
                    continue;
                }
                if target_values[i].is_none() {
                    target_values[i] = Some(self.eval(&targets[i], env, ctx)?);
                }
                let value = target_values[i].as_ref().expect("populated match target");
                if let Val::Unknown(path) = value {
                    ctx.unknown(path);
                }
                let Some((more, unknown_here, path)) = self.match_pattern(pattern, value)? else {
                    matches = false;
                    break;
                };
                if unknown_here {
                    ctx.unknown(&path);
                }
                bindings.extend(more);
                unknown |= unknown_here;
                if first_unknown.is_none() {
                    first_unknown = path;
                }
            }
            if !matches {
                ctx.needed = needed_before;
                ctx.next = next_before;
                continue;
            }
            let mut env2 = env.clone();
            env2.extend(bindings);
            if !unknown && possible.is_empty() {
                return self.eval(body, &env2, ctx);
            }
            ctx.blocked += 1;
            let value = self.eval(body, &env2, ctx);
            ctx.blocked -= 1;
            possible.push(value?);
            if !unknown {
                break;
            }
        }
        let Some(first) = possible.first() else {
            return Err(Error::Type("no possible case arm".into()));
        };
        if !matches!(first, Val::Unknown(_)) && possible.iter().skip(1).all(|value| value == first)
        {
            Ok(first.clone())
        } else {
            Ok(Val::Unknown(first_unknown))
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
            (Val::Int(a), Val::Int(b)) => Val::Bool(pred(a.cmp(&b))),
            (Val::Rat(a), Val::Rat(b)) => Val::Bool(pred(a.cmp(&b))),
            (Val::Date(a), Val::Date(b)) => Val::Bool(pred(a.key().cmp(&b.key()))),
            (Val::Unknown(_), _) | (_, Val::Unknown(_)) => Val::Unknown(None),
            (a, b) => return Err(Error::Type(format!("cannot order {a:?} and {b:?}"))),
        })
    }

    fn arithmetic(
        &self,
        left: &Expr,
        right: &Expr,
        env: &Env,
        ctx: &mut Ctx,
        op: &str,
    ) -> Result<Val> {
        let left = self.eval(left, env, ctx)?;
        let right = self.eval(right, env, ctx)?;
        Self::arithmetic_values(left, right, op)
    }

    #[inline(never)]
    fn arithmetic_values(left: Val, right: Val, op: &str) -> Result<Val> {
        match (left, right) {
            (Val::Nat(a), Val::Nat(b)) => Ok(Val::Nat(match op {
                "+" => Nat(a.0 + b.0),
                "-" if a < b => Nat::from(0u64),
                "-" => Nat(a.0 - b.0),
                "*" => Nat(a.0 * b.0),
                "/" if b.is_zero() => Nat::from(0u64),
                "/" => Nat(a.0 / b.0),
                "%" if b.is_zero() => a,
                "%" => Nat(a.0 % b.0),
                _ => return Err(Error::Type(format!("unknown Nat operation {op}"))),
            })),
            (Val::Int(a), Val::Int(b)) => Ok(Val::Int(match op {
                "+" => Int(a.0 + b.0),
                "-" => Int(a.0 - b.0),
                "*" => Int(a.0 * b.0),
                "/" if b.is_zero() => Int::from(0),
                "/" => Int(a.0.div_euclid(&b.0)),
                "%" if b.is_zero() => a,
                "%" => Int(a.0.rem_euclid(&b.0)),
                _ => return Err(Error::Type(format!("unknown Int operation {op}"))),
            })),
            (Val::Rat(a), Val::Rat(b)) => Ok(Val::Rat(match op {
                "+" => Rat(a.0 + b.0),
                "-" => Rat(a.0 - b.0),
                "*" => Rat(a.0 * b.0),
                "/" if b.is_zero() => Rat::default(),
                "/" => Rat(a.0 / b.0),
                _ => return Err(Error::Type(format!("unknown Rat operation {op}"))),
            })),
            (Val::Unknown(_), _) | (_, Val::Unknown(_)) => Ok(Val::Unknown(None)),
            (a, b) => Err(Error::Type(format!("cannot calculate {a:?} {op} {b:?}"))),
        }
    }

    fn power(&self, base: &Expr, exponent: &Expr, env: &Env, ctx: &mut Ctx) -> Result<Val> {
        let base = self.eval(base, env, ctx)?;
        let exponent = self.eval(exponent, env, ctx)?;
        let Val::Nat(exponent) = exponent else {
            return if is_unknown(&exponent) {
                Ok(Val::Unknown(None))
            } else {
                Err(Error::Type(format!("non-natural exponent {exponent:?}")))
            };
        };
        let Some(exponent) = exponent.to_u32() else {
            return Err(Error::Type(format!(
                "exponent is too large to evaluate: {exponent}"
            )));
        };
        match base {
            Val::Nat(base) => Ok(Val::Nat(Nat(num_traits::Pow::pow(base.0, exponent)))),
            Val::Int(base) => Ok(Val::Int(Int(num_traits::Pow::pow(base.0, exponent)))),
            Val::Rat(base) => Ok(Val::Rat(Rat(num_traits::Pow::pow(base.0, exponent)))),
            Val::Unknown(p) => Ok(Val::Unknown(p)),
            other => Err(Error::Type(format!("cannot exponentiate {other:?}"))),
        }
    }

    fn extreme(
        &self,
        left: &Expr,
        right: &Expr,
        env: &Env,
        ctx: &mut Ctx,
        minimum: bool,
    ) -> Result<Val> {
        let left = self.eval(left, env, ctx)?;
        let right = self.eval(right, env, ctx)?;
        macro_rules! choose {
            ($a:expr, $b:expr) => {{
                let take_left = if minimum { $a <= $b } else { $a >= $b };
                if take_left {
                    $a
                } else {
                    $b
                }
            }};
        }
        Ok(match (left, right) {
            (Val::Nat(a), Val::Nat(b)) => Val::Nat(choose!(a, b)),
            (Val::Int(a), Val::Int(b)) => Val::Int(choose!(a, b)),
            (Val::Rat(a), Val::Rat(b)) => Val::Rat(choose!(a, b)),
            (Val::Date(a), Val::Date(b)) => Val::Date(choose!(a, b)),
            (Val::Unknown(_), _) | (_, Val::Unknown(_)) => Val::Unknown(None),
            (a, b) => return Err(Error::Type(format!("cannot order {a:?} and {b:?}"))),
        })
    }

    fn map(&self, var: &str, over: &Expr, body: &Expr, env: &Env, ctx: &mut Ctx) -> Result<Val> {
        let values = match self.eval(over, env, ctx)? {
            Val::List(values) => values,
            Val::Unknown(_) => return Ok(Val::Unknown(None)),
            other => return Err(Error::Type(format!("List.map over {other:?}"))),
        };
        let mut out = Vec::with_capacity(values.len());
        for value in values {
            let mut env2 = env.clone();
            env2.push((var.to_string(), value));
            out.push(self.eval(body, &env2, ctx)?);
        }
        Ok(Val::List(out))
    }

    fn filter(&self, var: &str, over: &Expr, body: &Expr, env: &Env, ctx: &mut Ctx) -> Result<Val> {
        let values = match self.eval(over, env, ctx)? {
            Val::List(values) => values,
            Val::Unknown(_) => return Ok(Val::Unknown(None)),
            other => return Err(Error::Type(format!("List.filter over {other:?}"))),
        };
        let mut out = Vec::new();
        let mut unknown = false;
        for value in values {
            let mut env2 = env.clone();
            env2.push((var.to_string(), value.clone()));
            match self.truth(body, &env2, ctx)? {
                Some(true) => out.push(value),
                Some(false) => {}
                None => unknown = true,
            }
        }
        if unknown {
            Ok(Val::Unknown(None))
        } else {
            Ok(Val::List(out))
        }
    }

    fn fold(
        &self,
        binders: (&str, &str),
        init: &Expr,
        over: &Expr,
        body: &Expr,
        env: &Env,
        ctx: &mut Ctx,
    ) -> Result<Val> {
        let mut result = self.eval(init, env, ctx)?;
        let values = match self.eval(over, env, ctx)? {
            Val::List(values) => values,
            Val::Unknown(_) => return Ok(Val::Unknown(None)),
            other => return Err(Error::Type(format!("List.foldl over {other:?}"))),
        };
        for value in values {
            let mut env2 = env.clone();
            env2.push((binders.0.to_string(), result));
            env2.push((binders.1.to_string(), value));
            result = self.eval(body, &env2, ctx)?;
        }
        Ok(result)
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
        if !self.index.contains_key(fn_) {
            return self.builtin(fn_, argv, ctx);
        }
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
        // Lean's recursion terminates on known arguments. With unknown ones,
        // exploring the arms a value might take can revisit a call in
        // progress; that call says nothing new.
        let partial = !argv.iter().all(Val::is_known);
        let active = partial.then(|| (fn_.to_string(), argv.clone()));
        if let Some(active) = &active {
            if ctx.active.contains(active) {
                return Ok(Val::Unknown(None));
            }
        }
        ctx.consulted.insert(fn_.to_string());
        let env2: Env = params.iter().map(|p| p.name.clone()).zip(argv).collect();
        if let Some(active) = active {
            ctx.active.push(active);
        }
        ctx.depth += 1;
        let r = self.eval(body, &env2, ctx);
        ctx.depth -= 1;
        if partial {
            ctx.active.pop();
        }
        r
    }

    /// Library operations the interpreter implements natively. Kept out of
    /// `call` so that the frames of nested rule calls stay small.
    #[inline(never)]
    fn builtin(&self, fn_: &str, argv: Vec<Val>, ctx: &mut Ctx) -> Result<Val> {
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
            "Horei.notYetElapsedYears"
            | "Horei.withinPeriod"
            | "Horei.Period.endFrom"
            | "Horei.Period.lastDay"
            | "Horei.Date.addDays"
            | "Horei.Date.subDays"
            | "Horei.Date.addMonths"
            | "Horei.Date.addYears"
            | "Horei.Date.daysInMonth"
            | "Horei.Date.valid"
            | "Horei.Date.ofOrdinal"
            | "Horei.Date.weekday"
            | "Horei.Date.rollForward" => calendar(fn_, &argv),
            "Horei.withinDaysBefore" => {
                arity(3)?;
                Ok(match (&argv[0], &argv[1], &argv[2]) {
                    (Val::Date(r), Val::Nat(n), Val::Date(d)) => {
                        let ref_ordinal = Nat::from(r.ordinal());
                        let end = Nat(Nat::from(d.ordinal()).0 + n.0.clone());
                        Val::Bool(d.key() <= r.key() && ref_ordinal <= end)
                    }
                    (a, b, c) if is_unknown(a) || is_unknown(b) || is_unknown(c) => {
                        Val::Unknown(None)
                    }
                    (a, b, c) => {
                        return Err(Error::Type(format!("withinDaysBefore {a:?} {b:?} {c:?}")))
                    }
                })
            }
            "Horei.Date.ordinal" => {
                arity(1)?;
                Ok(match &argv[0] {
                    Val::Date(d) => Val::Nat(d.ordinal().into()),
                    a if is_unknown(a) => Val::Unknown(None),
                    a => return Err(Error::Type(format!("Date.ordinal {a:?}"))),
                })
            }
            "Horei.Date.key" => {
                arity(1)?;
                Ok(match &argv[0] {
                    Val::Date(d) => Val::Nat(d.key().into()),
                    a if is_unknown(a) => Val::Unknown(None),
                    a => return Err(Error::Type(format!("Date.key {a:?}"))),
                })
            }
            "Horei.Date.mk" => {
                arity(3)?;
                Ok(match (&argv[0], &argv[1], &argv[2]) {
                    (Val::Nat(y), Val::Nat(m), Val::Nat(d)) => Val::Date(Date {
                        year: y
                            .to_u64()
                            .ok_or_else(|| Error::Type(format!("invalid year {y}")))?,
                        month: m
                            .to_u64()
                            .ok_or_else(|| Error::Type(format!("invalid month {m}")))?,
                        day: d
                            .to_u64()
                            .ok_or_else(|| Error::Type(format!("invalid day {d}")))?,
                    }),
                    (a, b, c) if is_unknown(a) || is_unknown(b) || is_unknown(c) => {
                        Val::Unknown(None)
                    }
                    (a, b, c) => return Err(Error::Type(format!("Date.mk {a:?} {b:?} {c:?}"))),
                })
            }
            "Int.ofNat" => {
                arity(1)?;
                Ok(match &argv[0] {
                    Val::Nat(n) => Val::Int(n.clone().into()),
                    a if is_unknown(a) => Val::Unknown(None),
                    a => return Err(Error::Type(format!("Int.ofNat {a:?}"))),
                })
            }
            "Int.toNat" => {
                arity(1)?;
                Ok(match &argv[0] {
                    Val::Int(n) => Val::Nat(Nat(n.0.to_biguint().unwrap_or_default())),
                    a if is_unknown(a) => Val::Unknown(None),
                    a => return Err(Error::Type(format!("Int.toNat {a:?}"))),
                })
            }
            "Int.natAbs" => {
                arity(1)?;
                Ok(match &argv[0] {
                    Val::Int(n) => Val::Nat(Nat(n.0.abs().to_biguint().expect("absolute value"))),
                    a if is_unknown(a) => Val::Unknown(None),
                    a => return Err(Error::Type(format!("Int.natAbs {a:?}"))),
                })
            }
            "Rat.ofInt" => {
                arity(1)?;
                Ok(match &argv[0] {
                    Val::Int(n) => Val::Rat(n.clone().into()),
                    a if is_unknown(a) => Val::Unknown(None),
                    a => return Err(Error::Type(format!("Rat.ofInt {a:?}"))),
                })
            }
            "mkRat" => {
                arity(2)?;
                Ok(match (&argv[0], &argv[1]) {
                    (Val::Int(n), Val::Nat(d)) => Val::Rat(Rat::new(n.clone(), d.clone())),
                    (a, b) if is_unknown(a) || is_unknown(b) => Val::Unknown(None),
                    (a, b) => return Err(Error::Type(format!("mkRat {a:?} {b:?}"))),
                })
            }
            "Rat.divInt" => {
                arity(2)?;
                Ok(match (&argv[0], &argv[1]) {
                    (Val::Int(n), Val::Int(d)) => {
                        if d.is_zero() {
                            Val::Rat(Rat::default())
                        } else {
                            let negative = d.0 < num_bigint::BigInt::from(0);
                            let numerator = if negative {
                                Int(-n.0.clone())
                            } else {
                                n.clone()
                            };
                            let denominator = Nat(d.0.abs().to_biguint().expect("absolute value"));
                            Val::Rat(Rat::new(numerator, denominator))
                        }
                    }
                    (a, b) if is_unknown(a) || is_unknown(b) => Val::Unknown(None),
                    (a, b) => return Err(Error::Type(format!("Rat.divInt {a:?} {b:?}"))),
                })
            }
            "Rat.floor" | "Rat.ceil" => {
                arity(1)?;
                Ok(match &argv[0] {
                    Val::Rat(n) if fn_ == "Rat.floor" => Val::Int(n.floor()),
                    Val::Rat(n) => Val::Int(n.ceil()),
                    a if is_unknown(a) => Val::Unknown(None),
                    a => return Err(Error::Type(format!("{fn_} {a:?}"))),
                })
            }
            "Rat.abs" => {
                arity(1)?;
                Ok(match &argv[0] {
                    Val::Rat(n) if n.0 < num_rational::BigRational::default() => {
                        Val::Rat(Rat(-n.0.clone()))
                    }
                    Val::Rat(n) => Val::Rat(n.clone()),
                    a if is_unknown(a) => Val::Unknown(None),
                    a => return Err(Error::Type(format!("Rat.abs {a:?}"))),
                })
            }
            "Rat.ofScientific" => {
                arity(3)?;
                Ok(match (&argv[0], &argv[1], &argv[2]) {
                    (Val::Nat(m), Val::Bool(negative), Val::Nat(exponent)) => {
                        let exponent_u32 = exponent.to_u32().ok_or_else(|| {
                            Error::Type(format!("decimal exponent is too large: {exponent}"))
                        })?;
                        let power = Nat(num_bigint::BigUint::from(10u8).pow(exponent_u32));
                        let numerator = Int(num_bigint::BigInt::from(m.0.clone()));
                        if *negative {
                            Val::Rat(Rat::new(numerator, power))
                        } else {
                            Val::Rat(Rat::new(
                                Int(numerator.0 * num_bigint::BigInt::from(power.0)),
                                Nat::from(1u64),
                            ))
                        }
                    }
                    (a, b, c) if is_unknown(a) || is_unknown(b) || is_unknown(c) => {
                        Val::Unknown(None)
                    }
                    (a, b, c) => {
                        return Err(Error::Type(format!("Rat.ofScientific {a:?} {b:?} {c:?}")))
                    }
                })
            }
            "Option.getD" => {
                arity(2)?;
                Ok(match &argv[0] {
                    Val::None => argv[1].clone(),
                    Val::Some(value) => (**value).clone(),
                    Val::Unknown(p) => Val::Unknown(p.clone()),
                    other => return Err(Error::Type(format!("Option.getD {other:?}"))),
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
            "List.append" => {
                arity(2)?;
                Ok(match (&argv[0], &argv[1]) {
                    (Val::List(a), Val::List(b)) => {
                        Val::List(a.iter().chain(b.iter()).cloned().collect())
                    }
                    (a, b) if is_unknown(a) || is_unknown(b) => Val::Unknown(None),
                    (a, b) => return Err(Error::Type(format!("List.append {a:?} {b:?}"))),
                })
            }
            "List.getElem?" => {
                arity(2)?;
                Ok(match (&argv[0], &argv[1]) {
                    (Val::List(xs), Val::Nat(i)) => match i.to_usize().and_then(|i| xs.get(i)) {
                        Some(x) => Val::Some(Box::new(x.clone())),
                        None => Val::None,
                    },
                    (a, b) if is_unknown(a) || is_unknown(b) => Val::Unknown(None),
                    (a, b) => return Err(Error::Type(format!("List.getElem? {a:?} {b:?}"))),
                })
            }
            "List.range" => {
                arity(1)?;
                Ok(match &argv[0] {
                    Val::Nat(n) => {
                        let n = n
                            .to_usize()
                            .filter(|n| *n <= MAX_RANGE)
                            .ok_or_else(|| Error::Type(format!("List.range {n} is too long")))?;
                        Val::List((0..n).map(|i| Val::Nat(i.into())).collect())
                    }
                    a if is_unknown(a) => Val::Unknown(None),
                    a => return Err(Error::Type(format!("List.range {a:?}"))),
                })
            }
            "List.getElem" => {
                // `xs[i]'h`: Lean's proof keeps `i` in range
                arity(2)?;
                Ok(match (&argv[0], &argv[1]) {
                    (Val::List(xs), Val::Nat(i)) => match i.to_usize().and_then(|i| xs.get(i)) {
                        Some(x) => x.clone(),
                        None if ctx.blocked > 0 => Val::Unknown(None),
                        None => return Err(Error::Type(format!("index {i} out of range"))),
                    },
                    (a, b) if is_unknown(a) || is_unknown(b) => Val::Unknown(None),
                    (a, b) => return Err(Error::Type(format!("List.getElem {a:?} {b:?}"))),
                })
            }
            "%unreachable" => {
                // Lean proves this branch impossible. Exploring the arms an
                // unknown value might take can still reach it; that
                // possibility does not exist.
                if ctx.blocked > 0 {
                    Ok(Val::Unknown(None))
                } else {
                    Err(Error::Type(
                        "reached a branch Lean proves impossible".into(),
                    ))
                }
            }
            "List.length" => {
                arity(1)?;
                Ok(match &argv[0] {
                    Val::List(values) => Val::Nat(values.len().into()),
                    Val::Unknown(p) => Val::Unknown(p.clone()),
                    other => return Err(Error::Type(format!("List.length {other:?}"))),
                })
            }
            "List.sum" | "List.sumNat" | "List.sumInt" | "List.sumRat" => {
                arity(1)?;
                match &argv[0] {
                    Val::List(values) => {
                        let mut sum = match (fn_, values.first()) {
                            ("List.sumInt", None | Some(Val::Int(_))) => Val::Int(Int::from(0)),
                            ("List.sumRat", None | Some(Val::Rat(_))) => Val::Rat(Rat::default()),
                            ("List.sumNat", None | Some(Val::Nat(_))) => Val::Nat(Nat::from(0u64)),
                            ("List.sum", None | Some(Val::Nat(_))) => Val::Nat(Nat::from(0u64)),
                            (_, Some(Val::Int(_))) => Val::Int(Int::from(0)),
                            (_, Some(Val::Rat(_))) => Val::Rat(Rat::default()),
                            (_, Some(Val::Unknown(p))) => return Ok(Val::Unknown(p.clone())),
                            (_, Some(other)) => {
                                return Err(Error::Type(format!("List.sum element {other:?}")))
                            }
                            (_, None) => unreachable!(),
                        };
                        for value in values {
                            match (&mut sum, value) {
                                (Val::Nat(a), Val::Nat(b)) => a.0 += b.0.clone(),
                                (Val::Int(a), Val::Int(b)) => a.0 += b.0.clone(),
                                (Val::Rat(a), Val::Rat(b)) => a.0 += b.0.clone(),
                                (_, Val::Unknown(p)) => return Ok(Val::Unknown(p.clone())),
                                (_, other) => {
                                    return Err(Error::Type(format!("List.sum element {other:?}")))
                                }
                            }
                        }
                        Ok(sum)
                    }
                    Val::Unknown(p) => Ok(Val::Unknown(p.clone())),
                    other => Err(Error::Type(format!("List.sum {other:?}"))),
                }
            }
            _ => Err(Error::UnknownFunction(fn_.into())),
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

    /// The fields of constructor `ctor` of `ty` applied to the type
    /// arguments `args` (those of [`FieldKind::Enum`]).
    pub fn constructor_form(&self, ty: &str, args: &[Ty], ctor: &str) -> Result<Vec<FormField>> {
        let d = self
            .index
            .get(ty)
            .ok_or_else(|| Error::UnknownFunction(ty.into()))?;
        let Some(Decl::Enum { ctors, params }) = &d.ir else {
            return Err(Error::Type(format!("{ty} is not an inductive")));
        };
        let ctor = ctors
            .iter()
            .find(|c| c.name == ctor)
            .ok_or_else(|| Error::Type(format!("inductive {ty} has no constructor {ctor}")))?;
        ctor.fields
            .iter()
            .map(|p| {
                self.field(
                    &p.name,
                    None,
                    None,
                    &p.ty.subst(params, args),
                    &mut Vec::new(),
                )
            })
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
            Ty::Int => FieldKind::Int,
            Ty::Rat => FieldKind::Rat,
            Ty::Date => FieldKind::Date,
            Ty::Option { elem } => FieldKind::Option {
                inner: Box::new(self.field(name, None, None, elem, stack)?),
            },
            Ty::List { elem } => FieldKind::List {
                elem: Box::new(self.field(name, None, None, elem, stack)?),
            },
            Ty::Var { .. } | Ty::Fn { .. } => {
                return Err(Error::Type(format!(
                    "a form cannot ask for {name}, of type {ty:?}"
                )))
            }
            Ty::Named {
                name: ty_name,
                args,
            } => {
                let d = self
                    .index
                    .get(ty_name.as_str())
                    .ok_or_else(|| Error::UnknownFunction(ty_name.clone()))?;
                match &d.ir {
                    Some(Decl::Enum { ctors, params }) => FieldKind::Enum {
                        ty: ty_name.clone(),
                        args: args.clone(),
                        ctors: ctors
                            .iter()
                            .map(|c| Ctor {
                                fields: c
                                    .fields
                                    .iter()
                                    .map(|p| horei_api::Param {
                                        name: p.name.clone(),
                                        ty: p.ty.subst(params, args),
                                    })
                                    .collect(),
                                ..c.clone()
                            })
                            .collect(),
                    },
                    Some(Decl::Structure { fields, params }) => {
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
                                let ty = f.ty.subst(params, args);
                                self.field(&f.name, f.doc.as_deref(), Some(fact), &ty, stack)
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
            | Expr::IntLit { .. }
            | Expr::RatLit { .. }
            | Expr::Date { .. }
            | Expr::None => true,
            Expr::Ctor { args, .. } => args.iter().all(|arg| walk(arg, out)),
            Expr::Not { operand } | Expr::Neg { operand } => walk(operand, out),
            Expr::Some { value } => walk(value, out),
            Expr::And { left, right }
            | Expr::Or { left, right }
            | Expr::Iff { left, right }
            | Expr::Eq { left, right }
            | Expr::Lt { left, right }
            | Expr::Le { left, right }
            | Expr::Add { left, right }
            | Expr::Sub { left, right }
            | Expr::Mul { left, right }
            | Expr::Div { left, right }
            | Expr::Mod { left, right }
            | Expr::Min { left, right }
            | Expr::Max { left, right } => walk(left, out) && walk(right, out),
            Expr::Pow { base, exponent } => walk(base, out) && walk(exponent, out),
            Expr::Ite {
                condition,
                then_branch,
                else_branch,
            } => walk(condition, out) && walk(then_branch, out) && walk(else_branch, out),
            Expr::Implies {
                premise,
                conclusion,
            } => walk(premise, out) && walk(conclusion, out),
            Expr::Call { .. }
            | Expr::Exists { .. }
            | Expr::Forall { .. }
            | Expr::Map { .. }
            | Expr::Filter { .. }
            | Expr::Fold { .. }
            | Expr::OptionBind { .. }
            | Expr::Cases { .. }
            | Expr::List { .. }
            | Expr::Cons { .. }
            | Expr::Record { .. }
            | Expr::Lam { .. }
            | Expr::App { .. } => false,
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
            let Ty::Named { name, .. } = ty else {
                fact = None;
                break;
            };
            let Some(Decl::Structure { fields: schema, .. }) =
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

fn date_arg(fn_: &str, v: &Val) -> Result<Date> {
    match v {
        Val::Date(d) => Ok(*d),
        other => Err(Error::Type(format!(
            "{fn_}: expected a date, got {other:?}"
        ))),
    }
}

fn nat_arg<T: TryFrom<u128>>(fn_: &str, v: &Val) -> Result<T> {
    match v {
        Val::Nat(n) => n
            .to_u128()
            .and_then(|n| T::try_from(n).ok())
            .ok_or_else(|| Error::Type(format!("{fn_}: {n} does not fit the date representation"))),
        other => Err(Error::Type(format!(
            "{fn_}: expected a natural number, got {other:?}"
        ))),
    }
}

fn period_arg(fn_: &str, v: &Val) -> Result<Period> {
    match v {
        Val::Ctor { ty, name, args } if ty == "Horei.Period" && args.len() == 1 => {
            Ok(match name.as_str() {
                "days" => Period::Days(nat_arg(fn_, &args[0])?),
                "weeks" => Period::Weeks(nat_arg(fn_, &args[0])?),
                "months" => Period::Months(nat_arg(fn_, &args[0])?),
                "years" => Period::Years(nat_arg(fn_, &args[0])?),
                other => return Err(Error::Type(format!("{fn_}: unknown period {other}"))),
            })
        }
        other => Err(Error::Type(format!(
            "{fn_}: expected a period, got {other:?}"
        ))),
    }
}

/// The calendar builtins of `Horei.Date` (民法 第百四十条〜第百四十三条).
fn calendar(fn_: &str, argv: &[Val]) -> Result<Val> {
    let arity = match fn_ {
        "Horei.Date.daysInMonth"
        | "Horei.Date.addDays"
        | "Horei.Date.subDays"
        | "Horei.Date.addMonths"
        | "Horei.Date.addYears"
        | "Horei.Period.endFrom"
        | "Horei.Period.lastDay" => 2,
        "Horei.Date.valid" | "Horei.Date.ofOrdinal" | "Horei.Date.weekday" => 1,
        _ => 3,
    };
    if argv.len() != arity {
        return Err(Error::Arity {
            fn_: fn_.into(),
            expected: arity,
            got: argv.len(),
        });
    }
    if argv.iter().any(|v| !v.is_known()) {
        return Ok(Val::Unknown(None));
    }
    let a = &argv[0];
    Ok(match fn_ {
        "Horei.notYetElapsedYears" => {
            let last = Period::Years(nat_arg(fn_, &argv[1])?).last_day(date_arg(fn_, a)?);
            Val::Bool(date_arg(fn_, &argv[2])?.key() <= last.key())
        }
        "Horei.withinPeriod" => {
            let event = date_arg(fn_, a)?;
            let as_of = date_arg(fn_, &argv[2])?;
            let last = period_arg(fn_, &argv[1])?.last_day(event);
            Val::Bool(event.key() <= as_of.key() && as_of.key() <= last.key())
        }
        "Horei.Period.endFrom" => Val::Date(period_arg(fn_, &argv[1])?.end_from(date_arg(fn_, a)?)),
        "Horei.Period.lastDay" => Val::Date(period_arg(fn_, &argv[1])?.last_day(date_arg(fn_, a)?)),
        "Horei.Date.addDays" => Val::Date(date_arg(fn_, a)?.add_days(nat_arg(fn_, &argv[1])?)),
        "Horei.Date.subDays" => Val::Date(date_arg(fn_, a)?.sub_days(nat_arg(fn_, &argv[1])?)),
        "Horei.Date.addMonths" => Val::Date(date_arg(fn_, a)?.add_months(nat_arg(fn_, &argv[1])?)),
        "Horei.Date.addYears" => Val::Date(date_arg(fn_, a)?.add_years(nat_arg(fn_, &argv[1])?)),
        "Horei.Date.daysInMonth" => {
            Val::Nat(horei_api::days_in_month(nat_arg(fn_, a)?, nat_arg(fn_, &argv[1])?).into())
        }
        "Horei.Date.valid" => Val::Bool(date_arg(fn_, a)?.valid()),
        "Horei.Date.ofOrdinal" => Val::Date(Date::from_ordinal(nat_arg(fn_, a)?)),
        "Horei.Date.weekday" => Val::Nat(date_arg(fn_, a)?.weekday().into()),
        "Horei.Date.rollForward" => {
            let Val::List(holidays) = &argv[1] else {
                return Err(Error::Type(format!("{fn_}: expected a list of dates")));
            };
            let holidays = holidays
                .iter()
                .map(|h| date_arg(fn_, h))
                .collect::<Result<Vec<_>>>()?;
            let Val::Bool(weekends) = &argv[2] else {
                return Err(Error::Type(format!("{fn_}: expected a Bool")));
            };
            Val::Date(date_arg(fn_, a)?.roll_forward(&holidays, *weekends))
        }
        _ => return Err(Error::UnknownFunction(fn_.into())),
    })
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
    pub expected: String,
    pub got: String,
}

/// Run every exported vector; the result is empty when the interpreter agrees
/// with Lean on all of them.
pub fn check_vectors(export: &Export) -> Vec<Mismatch> {
    let interp = Interpreter::new(export);
    let mut out = Vec::new();
    for (i, v) in export.vectors.iter().enumerate() {
        let expected = match interp.eval(&v.expected, &Vec::new(), &mut Ctx::new()) {
            Ok(value) => value.to_value(),
            Err(e) => {
                out.push(Mismatch {
                    index: i,
                    fn_: v.fn_.clone(),
                    source: v.source.clone(),
                    expected: format!("{:?}", v.expected),
                    got: format!("invalid expected value: {e}"),
                });
                continue;
            }
        };
        let got = match interp.apply(&v.fn_, &v.args) {
            Ok(e) if e.value == expected => continue,
            Ok(e) => format!("{:?} (needed {:?})", e.value, e.needed),
            Err(e) => format!("error: {e}"),
        };
        out.push(Mismatch {
            index: i,
            fn_: v.fn_.clone(),
            source: v.source.clone(),
            expected: format!("{expected:?}"),
            got,
        });
    }
    out
}

/// Enumerate the constructors of an enumeration, for clients that need them
/// outside a form.
pub fn enum_ctors(export: &Export, ty: &str) -> Option<Vec<Ctor>> {
    match &export.decl(ty)?.ir {
        Some(Decl::Enum { ctors, .. }) => Some(ctors.clone()),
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
            ("年齢", Value::Nat(age.into())),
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
        inputs.insert("点".to_string(), Value::Nat(mark.into()));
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
                    if has_form(d) {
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
    fn applications_carry_their_readings() {
        let export = load_fixture();
        let d = export
            .decl("«試験法».«再受験者の年齢要件»")
            .expect("fixture 準用 declaration");
        let a = d.applies.as_ref().expect("applies record");
        assert_eq!(a.law_id, "FIXTURE0001");
        assert_eq!(a.path, "2/1/1");
        assert_eq!(
            a.readings,
            vec![("十八歳".to_string(), "二十歳".to_string())]
        );
    }

    #[test]
    fn vectors_agree_with_lean() {
        for export in [load(), load_fixture()] {
            assert!(!export.vectors.is_empty(), "no vectors exported");
            let bad = check_vectors(&export);
            assert!(
                bad.is_empty(),
                "{}",
                serde_json::to_string_pretty(&bad).unwrap()
            );
        }
    }

    #[test]
    fn every_function_has_a_form() {
        for export in [load(), load_fixture()] {
            let interp = Interpreter::new(&export);
            for d in export.decls.iter().filter(|d| has_form(d)) {
                interp
                    .form(&d.name)
                    .unwrap_or_else(|e| panic!("{}: {e}", d.name));
            }
        }
    }

    /// Whether a form can ask for `d`'s inputs: a function, not a helper
    /// (helpers are called by rules), and not over a function or a type
    /// parameter (such rules are called by other rules).
    fn has_form(d: &DeclExport) -> bool {
        fn askable(ty: &Ty) -> bool {
            match ty {
                Ty::Var { .. } | Ty::Fn { .. } => false,
                Ty::Option { elem } | Ty::List { elem } => askable(elem),
                Ty::Named { args, .. } => args.iter().all(askable),
                _ => true,
            }
        }
        match &d.ir {
            Some(Decl::Function { params, .. }) => {
                d.kind != "helper" && params.iter().all(|p| askable(&p.ty))
            }
            _ => false,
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
                    args: vec![],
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
                        args: vec![],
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

    #[test]
    fn cited_declarations_never_silently_lose_ir() {
        for export in [load(), load_fixture()] {
            let missing: Vec<(&str, &str)> = export
                .decls
                .iter()
                .filter_map(|d| d.ir_error.as_deref().map(|e| (d.name.as_str(), e)))
                .collect();
            assert!(missing.is_empty(), "declarations without IR: {missing:?}");
        }
    }

    #[test]
    fn conditional_values_short_circuit_and_order_questions() {
        let export = load_fixture();
        let interp = Interpreter::new(&export);
        let fee = "«試験法».«受験料»";
        let evaluate = |x: Value| {
            let mut inputs = BTreeMap::new();
            inputs.insert("x".to_string(), x);
            interp.evaluate(fee, &inputs).unwrap()
        };
        let child = rec(
            "«試験法».«受験者»",
            &[("年齢", Value::Nat(17u64.into())), ("欠格", Value::Unknown)],
        );
        let result = evaluate(child);
        assert_eq!(result.value, Value::None);
        assert!(result.needed.is_empty() && result.next.is_empty());

        let adult = rec(
            "«試験法».«受験者»",
            &[("年齢", Value::Nat(19u64.into())), ("欠格", Value::Unknown)],
        );
        let result = evaluate(adult);
        assert_eq!(
            result.value,
            Value::Some(Box::new(Value::Nat(1190u64.into())))
        );
        assert!(result.needed.is_empty() && result.next.is_empty());

        let unknown_age = rec("«試験法».«受験者»", &[("欠格", Value::Bool(false))]);
        let result = evaluate(unknown_age);
        assert_eq!(result.value, Value::Unknown);
        assert_eq!(names(&result.next), ["x.年齢"]);
    }

    #[test]
    fn exact_numbers_use_lossless_wire_values() {
        let export = load_fixture();
        let interp = Interpreter::new(&export);
        let evaluate = |fn_: &str, inputs: &[(&str, Value)]| {
            let inputs = inputs
                .iter()
                .map(|(name, value)| (name.to_string(), value.clone()))
                .collect();
            interp.evaluate(fn_, &inputs).unwrap()
        };

        let result = evaluate("«試験法».«大きな額»", &[("x", Value::Nat(2u64.into()))]);
        let expected: Nat = "1844674407370955161800000000000000000000".parse().unwrap();
        assert_eq!(result.value, Value::Nat(expected.clone()));
        assert_eq!(
            serde_json::to_value(&result.value).unwrap(),
            serde_json::json!({"nat": expected.to_string()})
        );
        assert_eq!(
            serde_json::from_str::<Value>("{\"nat\":5}").unwrap(),
            Value::Nat(5u64.into())
        );

        let result = evaluate(
            "«試験法».«議決権保有割合»",
            &[
                ("保有数", Value::Nat(1u64.into())),
                ("総数", Value::Nat(20u64.into())),
            ],
        );
        assert_eq!(result.value, Value::Rat("1/20".parse().unwrap()));

        let result = evaluate(
            "«試験法».«整数商»",
            &[("a", Value::Int((-12).into())), ("b", Value::Int(7.into()))],
        );
        assert_eq!(result.value, Value::Int((-2).into()));
    }

    #[test]
    fn constructor_cases_ask_only_for_the_selected_fields() {
        let export = load_fixture();
        let interp = Interpreter::new(&export);
        let evaluate = |value| {
            let mut inputs = BTreeMap::new();
            inputs.insert("x".to_string(), value);
            interp.evaluate("«試験法».«支払総額»", &inputs).unwrap()
        };
        let payment = |name: &str, args| Value::Ctor {
            ty: "«試験法».«支払い»".into(),
            name: name.into(),
            args,
        };

        let result = evaluate(payment(
            "分割",
            vec![Value::Nat(1200u64.into()), Value::Nat(3u64.into())],
        ));
        assert_eq!(
            result.value,
            Value::Some(Box::new(Value::Nat(3600u64.into())))
        );
        assert!(result.needed.is_empty());

        let result = evaluate(payment("非課税", vec![]));
        assert_eq!(result.value, Value::None);
        assert!(result.needed.is_empty() && result.next.is_empty());

        let result = evaluate(payment("現金", vec![]));
        assert_eq!(result.value, Value::Some(Box::new(Value::Unknown)));
        assert_eq!(names(&result.next), ["x[0]"]);

        let result = evaluate(Value::Unknown);
        assert_eq!(result.value, Value::Unknown);
        assert_eq!(names(&result.next), ["x"]);
    }

    #[test]
    fn ordered_matches_handle_defaults_multiple_targets_and_literals() {
        let export = load_fixture();
        let interp = Interpreter::new(&export);
        let payment = |name: &str, args| Value::Ctor {
            ty: "«試験法».«支払い»".into(),
            name: name.into(),
            args,
        };
        let evaluate = |fn_: &str, inputs: &[(&str, Value)]| {
            let inputs = inputs
                .iter()
                .map(|(name, value)| (name.to_string(), value.clone()))
                .collect();
            interp.evaluate(fn_, &inputs).unwrap()
        };

        let result = evaluate(
            "«試験法».«現金でなければゼロ»",
            &[("x", payment("分割", vec![]))],
        );
        assert_eq!(result.value, Value::Nat(0u64.into()));
        assert!(result.needed.is_empty() && result.next.is_empty());

        let result = evaluate(
            "«試験法».«支払条件»",
            &[
                ("x", payment("分割", vec![Value::Nat(1200u64.into())])),
                ("adult", Value::Unknown),
            ],
        );
        assert_eq!(result.value, Value::Nat(1200u64.into()));
        assert!(result.needed.is_empty() && result.next.is_empty());

        let result = evaluate(
            "«試験法».«支払条件»",
            &[("x", payment("非課税", vec![])), ("adult", Value::Unknown)],
        );
        assert_eq!(result.value, Value::Unknown);
        assert_eq!(names(&result.next), ["adult"]);

        let result = evaluate(
            "«試験法».«支払条件»",
            &[("x", Value::Unknown), ("adult", Value::Bool(false))],
        );
        assert_eq!(result.value, Value::Unknown);
        assert_eq!(names(&result.next), ["x"]);

        let result = evaluate(
            "«試験法».«入れ子の料金»",
            &[(
                "x",
                Value::Some(Box::new(Value::Some(Box::new(Value::Unknown)))),
            )],
        );
        assert_eq!(result.value, Value::Unknown);
        assert_eq!(names(&result.next), ["x??"]);

        let result = evaluate("«試験法».«数値の場合分け»", &[("x", Value::Unknown)]);
        assert_eq!(result.value, Value::Unknown);
        assert_eq!(names(&result.next), ["x"]);
    }

    #[test]
    fn recursion_terminates_on_known_and_partial_inputs() {
        let export = load_fixture();
        let interp = Interpreter::new(&export);
        let evaluate = |fn_: &str, value| {
            let mut inputs = BTreeMap::new();
            inputs.insert("x".to_string(), value);
            interp.evaluate(fn_, &inputs).unwrap()
        };

        let result = evaluate("«試験法».«階乗»", Value::Nat(6u64.into()));
        assert_eq!(result.value, Value::Nat(720u64.into()));
        assert!(result.needed.is_empty() && result.next.is_empty());

        let result = evaluate("«試験法».«階乗»", Value::Unknown);
        assert_eq!(result.value, Value::Unknown);
        assert_eq!(names(&result.next), ["x"]);

        let result = evaluate("«試験法».«偶数»", Value::Nat(9u64.into()));
        assert_eq!(result.value, Value::Bool(false));
        let result = evaluate("«試験法».«奇数»", Value::Unknown);
        assert_eq!(result.value, Value::Unknown);
        assert_eq!(names(&result.next), ["x"]);

        let result = evaluate("«試験法».«再帰合計»", Value::List(vec![]));
        assert_eq!(result.value, Value::Nat(0u64.into()));
        let result = evaluate("«試験法».«再帰合計»", Value::Unknown);
        assert_eq!(result.value, Value::Unknown);
        assert_eq!(names(&result.next), ["x"]);

        let result = evaluate(
            "«試験法».«存在する料金の合計»",
            Value::List(vec![Value::Some(Box::new(Value::Unknown)), Value::None]),
        );
        assert_eq!(result.value, Value::Unknown);
        assert_eq!(names(&result.next), ["x[0]?"]);

        let result = evaluate(
            "«試験法».«存在する料金の合計»",
            Value::List(vec![Value::Unknown, Value::None]),
        );
        assert_eq!(result.value, Value::Unknown);
        assert_eq!(names(&result.next), ["x[0]"]);
    }

    /// Lean writes the export format version this crate reads: bumping one
    /// without the other fails here.
    #[test]
    fn exports_are_in_the_format_this_crate_reads() {
        for export in [load(), load_fixture()] {
            assert_eq!(export.ir_version, horei_api::IR_VERSION);
        }
        let newer = format!(
            r#"{{"irVersion": {}, "decls": [{{"unknown": true}}]}}"#,
            horei_api::IR_VERSION + 1
        );
        assert!(matches!(
            Export::from_json(&newer),
            Err(horei_api::ExportError::Version { .. })
        ));
    }

    /// Every citation of the fixture, in the base and in every view, names an
    /// element of the snapshot of the revision that state of the law has (the
    /// check hourei-web's site generator makes).
    #[test]
    fn fixture_citations_resolve_in_its_snapshots() {
        let dir = std::env::var("HOREI_FIXTURE_SNAPSHOTS").unwrap_or_else(|_| {
            concat!(env!("CARGO_MANIFEST_DIR"), "/../../lean/Fixture/snapshots").into()
        });
        const CITABLE: [&str; 6] = [
            "Article",
            "Paragraph",
            "Item",
            "Subitem1",
            "Subitem2",
            "Subitem3",
        ];
        fn walk(n: roxmltree::Node, prefix: Option<&str>, out: &mut BTreeSet<String>) {
            let tag = n.tag_name().name();
            let path = match (CITABLE.contains(&tag), n.attribute("Num")) {
                (true, Some(num)) => Some(match prefix {
                    Some(p) if tag != "Article" => format!("{p}/{num}"),
                    _ => num.to_string(),
                }),
                _ => None,
            };
            if let Some(p) = &path {
                out.insert(p.clone());
            }
            for c in n.children().filter(|c| c.is_element()) {
                walk(c, path.as_deref().or(prefix), out);
            }
        }
        let elements = |law_id: &str, revision: &str| -> BTreeSet<String> {
            let file = format!("{dir}/{law_id}_{revision}.xml");
            let xml = std::fs::read_to_string(&file).unwrap_or_else(|e| panic!("{file}: {e}"));
            let doc = roxmltree::Document::parse(&xml).unwrap();
            let mut out = BTreeSet::new();
            if let Some(main) = doc.descendants().find(|d| d.has_tag_name("MainProvision")) {
                walk(main, None, &mut out);
            }
            out
        };
        let fixture = load_fixture();
        let mut states = vec![("base".to_string(), fixture.clone())];
        for v in &fixture.views {
            states.push((v.id.clone(), fixture.view(&v.id).unwrap()));
        }
        let mut missing = Vec::new();
        for (state, corpus) in &states {
            for d in &corpus.decls {
                let Some(p) = &d.provision else { continue };
                let Some(i) = corpus
                    .instruments
                    .iter()
                    .find(|i| i.law_id == p.instrument.law_id && !i.revision_id.is_empty())
                else {
                    continue; // a bill's law: no published text
                };
                if !elements(&i.law_id, &i.revision_id).contains(&p.path()) {
                    missing.push(format!("{state}: {} cites {}", d.name, p.path()));
                }
            }
        }
        assert!(
            missing.is_empty(),
            "citations without an element: {missing:#?}"
        );
    }

    /// Recursive helpers (compiled from library and uncited functions) run
    /// to the depth cap, stop cleanly beyond it, and terminate on unknowns.
    #[test]
    fn helpers_recurse_deeply_and_on_unknowns() {
        let export = load_fixture();
        let interp = Interpreter::new(&export);
        let deep = |n: u64| {
            interp.apply(
                "«試験法».«深い再帰»",
                &[Expr::NatLit {
                    value: Nat::from(n),
                }],
            )
        };
        let n = (MAX_DEPTH - 10) as u64;
        assert_eq!(
            deep(n).unwrap().value,
            Value::Nat(Nat::from(n * (n + 1) / 2))
        );
        assert!(matches!(
            deep(MAX_DEPTH as u64 + 10),
            Err(Error::Depth(MAX_DEPTH))
        ));

        let application = |scores: Value| {
            let mut inputs = BTreeMap::new();
            inputs.insert("x".to_string(), rec("«試験法».«申請»", &[("点数", scores)]));
            interp.evaluate("«試験法».«合格数»", &inputs).unwrap()
        };
        let r = application(Value::Unknown);
        assert_eq!(r.value, Value::Unknown);
        assert_eq!(names(&r.next), ["x.点数"]);
        let r = application(Value::List(vec![Value::Unknown, Value::Nat(70u64.into())]));
        assert_eq!(r.value, Value::Unknown);
        assert_eq!(names(&r.next), ["x.点数[0]"]);
        let r = application(Value::List(vec![
            Value::Nat(59u64.into()),
            Value::Nat(70u64.into()),
        ]));
        assert_eq!(r.value, Value::Nat(1u64.into()));
    }

    /// A structure pattern always matches, so on an unknown structure it
    /// asks for the fields the arm reads, not for the structure.
    #[test]
    fn structure_patterns_ask_for_fields() {
        let export = load_fixture();
        let interp = Interpreter::new(&export);
        let r = interp
            .evaluate("«試験法».«構造の件数»", &BTreeMap::new())
            .unwrap();
        assert_eq!(names(&r.next), ["x.件数"]);
        let mut inputs = BTreeMap::new();
        inputs.insert(
            "x".to_string(),
            rec("«試験法».«申請»", &[("件数", Value::Nat(4u64.into()))]),
        );
        let r = interp.evaluate("«試験法».«構造の件数»", &inputs).unwrap();
        assert_eq!(r.value, Value::Nat(4u64.into()));
    }

    /// Parameterized structures and inductives (and `Prod`) load from wire
    /// values and produce forms with their type arguments substituted.
    #[test]
    fn parameterized_types_load_and_have_forms() {
        let export = load_fixture();
        let interp = Interpreter::new(&export);
        let leaf = Value::Ctor {
            ty: "«試験法».«木»".into(),
            name: "葉".into(),
            args: vec![],
        };
        let tree = Value::Ctor {
            ty: "«試験法».«木»".into(),
            name: "節".into(),
            args: vec![leaf.clone(), Value::Nat(5u64.into()), leaf],
        };
        let mut inputs = BTreeMap::new();
        inputs.insert("x".to_string(), tree);
        let r = interp.evaluate("«試験法».«木の合計»", &inputs).unwrap();
        assert_eq!(r.value, Value::Nat(5u64.into()));

        let mut inputs = BTreeMap::new();
        inputs.insert(
            "x".to_string(),
            rec(
                "«試験法».«申請»",
                &[
                    (
                        "組",
                        rec("«試験法».«組»", &[("左", Value::Nat(3u64.into()))]),
                    ),
                    (
                        "対",
                        rec(
                            "Prod",
                            &[
                                ("fst", Value::Nat(2u64.into())),
                                (
                                    "snd",
                                    Value::Date(Date {
                                        year: 2026,
                                        month: 1,
                                        day: 9,
                                    }),
                                ),
                            ],
                        ),
                    ),
                ],
            ),
        );
        assert_eq!(
            interp.evaluate("«試験法».«組の左»", &inputs).unwrap().value,
            Value::Nat(3u64.into())
        );
        assert_eq!(
            interp.evaluate("«試験法».«対の和»", &inputs).unwrap().value,
            Value::Nat(11u64.into())
        );
        // A Bool where the type argument says Nat is rejected.
        let mut wrong = BTreeMap::new();
        wrong.insert(
            "x".to_string(),
            rec(
                "«試験法».«申請»",
                &[("組", rec("«試験法».«組»", &[("左", Value::Bool(true))]))],
            ),
        );
        assert!(interp.evaluate("«試験法».«組の左»", &wrong).is_err());

        let form = interp.form("«試験法».«組の左»").unwrap();
        let FieldKind::Record { fields, .. } = &form[0].kind else {
            panic!("not a record")
        };
        let field = |name: &str| fields.iter().find(|f| f.name == name).unwrap();
        let FieldKind::Record { fields: pair, .. } = &field("組").kind else {
            panic!("組 is not a record")
        };
        assert!(matches!(pair[0].kind, FieldKind::Nat));
        assert!(matches!(pair[1].kind, FieldKind::Bool));
        let FieldKind::Record { ty, fields: prod } = &field("対").kind else {
            panic!("対 is not a record")
        };
        assert_eq!(ty, "Prod");
        assert!(matches!(prod[1].kind, FieldKind::Date));
        let FieldKind::Enum { ty, args, ctors } = &field("木").kind else {
            panic!("木 is not an enum")
        };
        assert_eq!(args, &[Ty::Nat]);
        let node = ctors.iter().find(|c| c.name == "節").unwrap();
        assert_eq!(node.fields[1].ty, Ty::Nat);
        let fields = interp.constructor_form(ty, args, "節").unwrap();
        assert!(matches!(fields[1].kind, FieldKind::Nat));
        assert!(matches!(fields[0].kind, FieldKind::Enum { .. }));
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
