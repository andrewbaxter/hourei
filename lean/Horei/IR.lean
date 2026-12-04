import Lean
import Horei.Attr
import Horei.Rule
import Horei.Date

/-!
# Intermediate representation

A small, first-order expression language that the encoded rules compile into.
Everything downstream that has to *run* a rule outside Lean (the browser forms,
the MCP server) interprets this IR; Lean remains the source of truth and the
differential tests (`#vector`) check the interpreter against Lean's own `decide`.

The IR deliberately covers only what statutes need: propositional connectives,
equality and order, bounded quantification over lists, structure fields,
enumerations, options, dates, and calls to other annotated rules or to the few
library predicates in `Horei.Rule` / `Horei.Date`. A declaration whose body
falls outside this fragment is exported with an `irError` instead of IR, which
the explorer shows as "evaluation not available" and the linter can flag.
-/

open Lean Meta

namespace Horei.IR

inductive Ty where
  | bool | nat | date | prop
  | option (elem : Ty)
  | list (elem : Ty)
  /-- A structure or inductive declared in the corpus, by full name. -/
  | named (name : String)
  deriving Repr, BEq, Inhabited, ToJson, FromJson

inductive Expr where
  | var (name : String)
  | boolLit (value : Bool)
  | natLit (value : Nat)
  /-- `Horei.Date.mk y m d` -/
  | date (year month day : Nat)
  | proj (target : Expr) (field : String)
  | and (left right : Expr)
  | or (left right : Expr)
  | not (operand : Expr)
  | implies (premise conclusion : Expr)
  | iff (left right : Expr)
  | eq (left right : Expr)
  | lt (left right : Expr)
  | le (left right : Expr)
  /-- Call of an annotated rule or a library builtin (`Horei.unless'`,
  `Horei.notYetElapsedYears`, `Horei.withinDaysBefore`, `Horei.Date.addYears`,
  `Option.toList`), with explicit arguments only. -/
  | call (fn : String) (args : List Expr)
  /-- `∃ var ∈ over, body` -/
  | exists (var : String) (over : Expr) (body : Expr)
  /-- `∀ var ∈ over, body` -/
  | forall (var : String) (over : Expr) (body : Expr)
  /-- Constructor of an enumeration (`ty` is the inductive). -/
  | ctor (ty : String) (name : String)
  | none
  | some (value : Expr)
  | list (elems : List Expr)
  /-- Structure instance. -/
  | record (ty : String) (fields : List (String × Expr))
  deriving Repr, BEq, Inhabited, ToJson, FromJson

structure Field where
  name : String
  ty : Ty
  doc : Option String
  deriving Repr, BEq, Inhabited, ToJson, FromJson

structure Param where
  name : String
  ty : Ty
  deriving Repr, BEq, Inhabited, ToJson, FromJson

structure Ctor where
  name : String
  doc : Option String
  deriving Repr, BEq, Inhabited, ToJson, FromJson

inductive Decl where
  | structure (fields : List Field)
  | enum (ctors : List Ctor)
  | function (params : List Param) (ret : Ty) (body : Expr)
  deriving Repr, BEq, Inhabited, ToJson, FromJson

/-- Library functions the interpreter implements natively. -/
def builtins : List Name :=
  [``Horei.unless', ``Horei.notYetElapsedYears, ``Horei.withinDaysBefore,
   ``Horei.Date.addYears, ``Horei.Date.key, ``Option.toList]

/-! ## Compiler -/

partial def compileTy (e : Lean.Expr) : MetaM Ty := do
  let e ← whnfR e
  match e with
  | .sort .zero => pure .prop
  | .const ``Bool _ => pure .bool
  | .const ``Nat _ => pure .nat
  | .const ``Horei.Date _ => pure .date
  | .app (.const ``Option _) t => .option <$> compileTy t
  | .app (.const ``List _) t => .list <$> compileTy t
  | .const n _ =>
    if (← getEnv).contains n then pure (.named n.toString)
    else throwError "unsupported type {e}"
  | _ => throwError "unsupported type {e}"

/-- The explicit arguments of an application of `fn`, dropping implicit,
instance-implicit and strict-implicit ones. -/
def explicitArgs (fn : Name) (args : Array Lean.Expr) : MetaM (Array Lean.Expr) := do
  let info ← getConstInfo fn
  forallBoundedTelescope info.type args.size fun xs _ => do
    let mut out := #[]
    for x in xs, a in args do
      if (← x.fvarId!.getBinderInfo).isExplicit then out := out.push a
    -- arguments beyond the declared arity are explicit
    return out ++ args.extract xs.size args.size

/-- Field, constructor, parameter and variable names are exported without
guillemets; only constant names keep Lean's escaped spelling. -/
private def rawName (n : Name) : String := n.toString (escape := false)

private def fieldName (projFn : Name) : String :=
  match projFn with
  | .str _ s => s
  | n => rawName n

private def isMem (e : Lean.Expr) : Option (Lean.Expr × Lean.Expr) :=
  match e.getAppFnArgs with
  | (``Membership.mem, #[_, _, _, coll, x]) => some (coll, x)
  | _ => Option.none

partial def compileExpr (e : Lean.Expr) : MetaM Expr := do
  let e := e.consumeMData
  match e with
  | .fvar id => pure (.var (rawName (← id.getUserName)))
  | .lit (.natVal n) => pure (.natLit n)
  | .letE _ _ v b _ => compileExpr (b.instantiate1 v)
  | .forallE n ty body bi =>
    -- `∀ x ∈ l, p` is `∀ x, x ∈ l → p`
    if let .forallE _ hyp inner _ := body then
      if let some (coll, .bvar 0) := isMem hyp then
        if !coll.hasLooseBVars then
          return ← withLocalDecl n bi ty fun x => do
            let inner := (inner.instantiate1 (mkBVar 0)).instantiate1 x -- hyp proof unused
            pure (.forall (rawName n) (← compileExpr coll) (← compileExpr inner))
    if body.hasLooseBVars then throwError "dependent ∀ is outside the IR: {e}"
    pure (.implies (← compileExpr ty) (← compileExpr body))
  | .proj s i x =>
    let some info := getStructureInfo? (← getEnv) s | throwError "projection of non-structure {s}"
    pure (.proj (← compileExpr x) (fieldName info.fieldNames[i]!))
  | _ =>
    let fn := e.getAppFn
    let args := e.getAppArgs
    match fn with
    | .const c _ =>
      match c, args with
      | ``And, #[a, b] => pure (.and (← compileExpr a) (← compileExpr b))
      | ``Or, #[a, b] => pure (.or (← compileExpr a) (← compileExpr b))
      | ``Not, #[a] => pure (.not (← compileExpr a))
      | ``Iff, #[a, b] => pure (.iff (← compileExpr a) (← compileExpr b))
      | ``Eq, #[_, a, .const ``Bool.true _] => compileExpr a
      | ``Eq, #[_, a, b] => pure (.eq (← compileExpr a) (← compileExpr b))
      | ``LT.lt, #[_, _, a, b] => pure (.lt (← compileExpr a) (← compileExpr b))
      | ``LE.le, #[_, _, a, b] => pure (.le (← compileExpr a) (← compileExpr b))
      | ``GT.gt, #[_, _, a, b] => pure (.lt (← compileExpr b) (← compileExpr a))
      | ``GE.ge, #[_, _, a, b] => pure (.le (← compileExpr b) (← compileExpr a))
      | ``OfNat.ofNat, #[_, .lit (.natVal n), _] => pure (.natLit n)
      | ``Bool.true, #[] => pure (.boolLit true)
      | ``Bool.false, #[] => pure (.boolLit false)
      | ``True, #[] => pure (.boolLit true)
      | ``False, #[] => pure (.boolLit false)
      | ``Option.none, #[_] => pure .none
      | ``Option.some, #[_, v] => pure (.some (← compileExpr v))
      | ``List.nil, #[_] => pure (.list [])
      | ``List.cons, #[_, h, t] => do
        let h ← compileExpr h
        match ← compileExpr t with
        | .list rest => pure (.list (h :: rest))
        | _ => throwError "non-literal list tail: {e}"
      | ``Horei.Date.mk, #[y, m, d] =>
        match ← compileExpr y, ← compileExpr m, ← compileExpr d with
        | .natLit y, .natLit m, .natLit d => pure (.date y m d)
        | y, m, d => pure (.call "Horei.Date.mk" [y, m, d])
      | ``Exists, #[_, .lam n ty body bi] =>
        withLocalDecl n bi ty fun x => do
          let body := body.instantiate1 x
          match body.getAppFnArgs with
          | (``And, #[hyp, inner]) =>
            match isMem hyp with
            | some (coll, x') =>
              if x' != x then throwError "∃ bound variable not the member: {e}"
              pure (.exists (rawName n) (← compileExpr coll) (← compileExpr inner))
            | Option.none => throwError "∃ without membership bound is outside the IR: {e}"
          | _ => throwError "∃ without membership bound is outside the IR: {e}"
      | _, _ =>
        let env ← getEnv
        if let some pinfo := env.getProjectionFnInfo? c then
          if args.size > pinfo.numParams then
            let target := args[pinfo.numParams]!
            let rest := args.extract (pinfo.numParams + 1) args.size
            if rest.isEmpty then
              return .proj (← compileExpr target) (fieldName c)
            else throwError "applied projection result is outside the IR: {e}"
        match env.find? c with
        | some (.ctorInfo ci) =>
          let explicit ← explicitArgs c args
          if isStructure env ci.induct then
            let fields := getStructureFields env ci.induct
            if fields.size != explicit.size then throwError "partial structure constructor {e}"
            let mut fs := []
            for f in fields, a in explicit do
              fs := fs ++ [(rawName f, ← compileExpr a)]
            pure (.record ci.induct.toString fs)
          else if explicit.isEmpty then
            pure (.ctor ci.induct.toString (fieldName c))
          else throwError "constructor with arguments is outside the IR: {e}"
        | some _ =>
          let annotated := (provisionAttr.getParam? env c).isSome
          if annotated || builtins.contains c then
            pure (.call c.toString (← (← explicitArgs c args).toList.mapM compileExpr))
          else throwError "call to unannotated, non-builtin constant {c}"
        | Option.none => throwError "unknown constant {c}"
    | _ => throwError "unsupported term {e}"

/-- Compile an annotated constant to IR. Structures and enumerations become
schemas, definitions become functions; theorems and everything else are `none`. -/
def compileDecl (n : Name) : MetaM (Option Decl) := do
  let env ← getEnv
  let some ci := env.find? n | return Option.none
  match ci with
  | .inductInfo ii =>
    if isStructure env n then
      let fields := getStructureFields env n
      let mut out := []
      for f in fields do
        let some projFn := getProjFnForField? env n f | throwError "no projection for {f}"
        let projInfo ← getConstInfo projFn
        let ty ← forallTelescope projInfo.type fun _ body => compileTy body
        out := out ++ [{ name := rawName f, ty, doc := ← findDocString? env projFn : Field }]
      return some (.structure out)
    else
      let mut ctors := []
      for c in ii.ctors do
        let cinfo ← getConstInfo c
        unless (← forallTelescope cinfo.type fun xs _ => pure (xs.size == ii.numParams)) do
          throwError "inductive {n} has constructors with arguments; only enumerations are in the IR"
        ctors := ctors ++ [{ name := fieldName c, doc := ← findDocString? env c : Ctor }]
      return some (.enum ctors)
  | .defnInfo di =>
    lambdaTelescope di.value fun xs body => do
      let mut params := []
      for x in xs do
        params := params ++ [{ name := rawName (← x.fvarId!.getUserName), ty := ← compileTy (← inferType x) : Param }]
      let ret ← compileTy (← inferType body)
      return some (.function params ret (← compileExpr body))
  | _ => return Option.none

/-! ## Closed values

Test vectors need their arguments as literal IR. `reduceValue` normalises a
closed term of a first-order type to constructor form by weak-head reduction at
every node, after which `compileExpr` produces literals. -/

partial def reduceValue (e : Lean.Expr) : MetaM Lean.Expr := do
  let e ← whnf e
  match e.getAppFn with
  | .const c _ =>
    match (← getEnv).find? c with
    | some (.ctorInfo ci) =>
      let args := e.getAppArgs
      let mut out := args
      for i in [ci.numParams:args.size] do
        let ty ← inferType args[i]!
        -- leave proofs and types alone, reduce data
        if (← isProp ty) || (← isType args[i]!) then continue
        out := out.set! i (← reduceValue args[i]!)
      return mkAppN e.getAppFn out
    | _ => return e
  | _ => return e

end Horei.IR
