import Lean
import Init.Data.Rat
import Horei.Attr
import Horei.Rule
import Horei.Date
import Horei.Duty
import Horei.Relation

/-!
# Intermediate representation

A small, first-order expression language that the encoded rules compile into.
Everything downstream that has to *run* a rule outside Lean (the browser forms,
the MCP server) interprets this IR; Lean remains the source of truth and the
differential tests (`#vector`) check the interpreter against Lean's reduction.

The IR covers propositional connectives, lazy conditionals, equality (and `==`
for lawful `BEq` instances) and order, arbitrary-precision natural, integer and
exact rational arithmetic, quantifiers bounded by a list, a natural bound, an
option or a finite type, list membership, map/filter/fold/sum/any/all/count/find
over lists, append and indexing, dynamic list construction, option computation,
ordered matches on multiple values (defaults, nested constructor, structure,
numeric and `n + 1` patterns, `x@p`, `match h : …`), structures and inductives
with type parameters (value parameters, indices and proof fields are erased),
dates and Civil Code periods, closures (lambdas, partial applications, function
parameters), and calls to other annotated rules or supported library
operations. Proofs are erased wherever they occur (`if h :`, subtypes,
`xs[i]'h`); a proof used as data is rejected. Cited direct and mutual recursion
is lowered from Lean's equational lemmas; an uncited recursive function (the
corpus's own or the library's, such as `List.take`) is lowered the same way into
an auxiliary function, specialised to the closed types and instances of each
use (and generic in a caller's type variables) and exported next to the rules (`compileDeclWithHelpers`). Non-recursive
helpers are inlined (binders they introduce are renamed apart from the caller's
variables). A declaration whose body falls outside this fragment is exported
with an `irError` and rejected by the ordinary corpus build. Test vectors use
Lean's compiled evaluation to obtain closed numeric results without exposing
implementation internals.
-/

open Lean Meta

namespace Horei.IR

/-- The version of the export format, the IR included, recorded in every
export as `irVersion`. Readers (`horei-api`'s `IR_VERSION`) refuse a newer
one rather than misread it. Bump it, and `IR_VERSION` with it, whenever the
export gains something an older reader cannot handle. Version 2 added type
parameters, closures, named patterns and recursive helpers. Version 3 cites
items and subitems by their number as written (strings, not integers) and
adds delegated definitions (`defines`). Version 4 adds the relational encoding:
situations and entity kinds (`situation`, `entity`), facts' argument names,
terms' `actor`, and the library types `Horei.Ref`, `Horei.Party`,
`Horei.Duty`; inputs gain tables and paths gain applications. Version 5 shares
repeated vector values: the top-level `values` array holds IR expressions that
vectors (and later entries) refer to as `{"ref": n}` (`Horei.ExportWrite`). -/
def version : Nat := 5

inductive Ty where
  | bool | nat | int | rat | date | prop
  | option (elem : Ty)
  | list (elem : Ty)
  /-- A structure or inductive declared in the corpus (or a library type such
  as `Prod`), by full name, applied to its type parameters. Value parameters
  and indices of an inductive family are erased. -/
  | named (name : String) (args : List Ty)
  /-- A type parameter of the enclosing declaration. -/
  | var (name : String)
  /-- A function: a closure passed to a helper or to a higher-order rule. -/
  | fn (params : List Ty) (ret : Ty)
  deriving Repr, BEq, Inhabited, ToJson, FromJson

inductive Pattern where
  | any
  | bind (name : String)
  | ctor (name : String) (fields : List Pattern)
  | nat (value : String)
  | int (value : String)
  | rat (numerator : String) (denominator : String)
  /-- `name@pattern`: bind the whole value and match it. -/
  | alias (name : String) (pattern : Pattern)
  deriving Repr, BEq, Inhabited, ToJson, FromJson

inductive Expr where
  | var (name : String)
  | boolLit (value : Bool)
  | natLit (value : String)
  | intLit (value : String)
  | ratLit (numerator : String) (denominator : String)
  /-- `Horei.Date.mk y m d` -/
  | date (year month day : Nat)
  | proj (target : Expr) (field : String)
  | ite (condition : Expr) (thenBranch elseBranch : Expr)
  | and (left right : Expr)
  | or (left right : Expr)
  | not (operand : Expr)
  | neg (operand : Expr)
  | implies (premise conclusion : Expr)
  | iff (left right : Expr)
  | eq (left right : Expr)
  | lt (left right : Expr)
  | le (left right : Expr)
  | add (left right : Expr)
  | sub (left right : Expr)
  | mul (left right : Expr)
  | div (left right : Expr)
  | mod (left right : Expr)
  | pow (base exponent : Expr)
  | min (left right : Expr)
  | max (left right : Expr)
  /-- Call of an annotated rule or a library builtin, with explicit arguments only. -/
  | call (fn : String) (args : List Expr)
  /-- `∃ var ∈ over, body` -/
  | exists (var : String) (over : Expr) (body : Expr)
  /-- `∀ var ∈ over, body` -/
  | forall (var : String) (over : Expr) (body : Expr)
  /-- `over.map fun var => body` -/
  | map (var : String) (over : Expr) (body : Expr)
  /-- `over.filter fun var => body` -/
  | filter (var : String) (over : Expr) (body : Expr)
  /-- `over.foldl (fun acc var => body) init` -/
  | fold (acc var : String) (init over : Expr) (body : Expr)
  /-- `value.bind fun var => body` -/
  | optionBind (var : String) (value : Expr) (body : Expr)
  /-- Ordered, non-dependent pattern matching. -/
  | cases (targets : List Expr) (arms : List (List Pattern × Expr))
  | ctor (ty : String) (name : String) (args : List Expr)
  | none
  | some (value : Expr)
  | list (elems : List Expr)
  | cons (head tail : Expr)
  /-- Structure instance. -/
  | record (ty : String) (fields : List (String × Expr))
  /-- `fun params => body`, a closure over the variables in scope. -/
  | lam (params : List String) (body : Expr)
  /-- Application of a closure. -/
  | app (fn : Expr) (args : List Expr)
  deriving Repr, BEq, Inhabited, ToJson, FromJson

structure Field where
  name : String
  ty : Ty
  doc : Option String
  /-- For a fact of a situation (a field of function type): the names its
  arguments are given in the encoding (`(«業者» «借主» : Ref «者») → …`), in
  order; empty when they are unnamed. -/
  args : List String := []
  deriving Repr, BEq, Inhabited, ToJson, FromJson

structure Param where
  name : String
  ty : Ty
  deriving Repr, BEq, Inhabited, ToJson, FromJson

structure Ctor where
  name : String
  doc : Option String
  fields : List Param := []
  deriving Repr, BEq, Inhabited, ToJson, FromJson

inductive Decl where
  /-- `params` are the type parameters field types refer to as `Ty.var`. -/
  | structure (fields : List Field) (params : List String)
  | enum (ctors : List Ctor) (params : List String)
  | function (params : List Param) (ret : Ty) (body : Expr)
  deriving Repr, BEq, Inhabited, ToJson, FromJson

/-- Library functions the interpreter implements natively. -/
def builtins : List Name :=
  [``Horei.unless', ``Horei.notYetElapsedYears, ``Horei.withinDaysBefore,
   ``Horei.withinPeriod, ``Horei.Period.endFrom, ``Horei.Period.lastDay,
   ``Horei.Date.addYears, ``Horei.Date.key, ``Horei.Date.ordinal,
   ``Horei.Date.addDays, ``Horei.Date.subDays, ``Horei.Date.addMonths,
   ``Horei.Date.daysInMonth, ``Horei.Date.valid, ``Horei.Date.ofOrdinal,
   ``Horei.Date.weekday, ``Horei.Date.rollForward,
   ``Option.toList, ``Option.getD, ``List.sum, ``List.length, ``List.range,
   ``mkRat, ``Rat.divInt, ``Rat.floor, ``Rat.ceil, ``Rat.abs,
   ``Rat.ofScientific, ``Rat.ofInt, ``Int.ofNat, ``Int.toNat, ``Int.natAbs]

/-- Library types that encodings use as plain data. They are exported with
the corpus (without a citation) so forms and the interpreter know their shape. -/
def libraryTypes : List Name :=
  [``Horei.Period, ``Horei.Deadline, ``Horei.Sanction, ``Prod, ``Horei.Ref, ``Horei.Party,
   ``Horei.Duty]

/-! ## Compiler -/

/-- Field, constructor, parameter and variable names are exported without
guillemets; only constant names keep Lean's escaped spelling. -/
private def rawName (n : Name) : String :=
  (n.toString (escape := false)).splitOn "._@." |>.head!

/-- Is a binder of type `ty` a type parameter (a type or a type former)?
`Prop` and predicates are data: they compile to Booleans and closures. -/
def isTypeBinder (ty : Lean.Expr) : MetaM Bool :=
  forallTelescopeReducing ty fun _ b => do
    match ← whnfR b with
    | .sort u => pure (u.normalize != .zero)
    | _ => pure false

partial def compileTy (e : Lean.Expr) : MetaM Ty := do
  let e ← whnfR e
  match e with
  | .sort .zero => pure .prop
  | .const ``Bool _ => pure .bool
  | .const ``Nat _ => pure .nat
  | .const ``Int _ => pure .int
  | .const ``Rat _ => pure .rat
  | .const ``Horei.Date _ => pure .date
  | .app (.const ``Option _) t => .option <$> compileTy t
  | .app (.const ``List _) t => .list <$> compileTy t
  | .fvar id =>
    if ← isTypeBinder (← id.getType) then pure (.var (rawName (← id.getUserName)))
    else throwError "unsupported type {e}"
  | .forallE .. =>
    let rec arrows (t : Lean.Expr) (acc : Array Ty) : MetaM Ty := do
      match t with
      | .forallE _ d b _ =>
        if b.hasLooseBVars then throwError "dependent function type is outside the IR: {e}"
        arrows b (acc.push (← compileTy d))
      | t => pure (.fn acc.toList (← compileTy t))
    arrows e #[]
  | _ =>
    match e.getAppFn with
    | .const n _ =>
      let some (.inductInfo ii) := (← getEnv).find? n | throwError "unsupported type {e}"
      -- type parameters are kept; value parameters and indices are erased
      let mut args := #[]
      for a in e.getAppArgs.extract 0 ii.numParams do
        if ← isTypeBinder (← inferType a) then args := args.push (← compileTy a)
      pure (.named n.toString args.toList)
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

/-- How an argument position appears in the IR. Explicit data is kept; types,
type formers, instances and other implicit arguments are erased, and so are
proofs. -/
inductive ArgKind where
  | data | proof | erased
  deriving BEq, Inhabited

/-- The kind of each of the first `n` argument positions of `fn` (positions
past its declared arity are data). -/
def argKinds (fn : Lean.Expr) (n : Nat) : MetaM (Array ArgKind) := do
  forallBoundedTelescope (← inferType fn) n fun xs _ => do
    let mut out := #[]
    for x in xs do
      let d ← x.fvarId!.getDecl
      let k ← if ← isProp d.type then pure ArgKind.proof
        else if !d.binderInfo.isExplicit || (← isTypeBinder d.type) then pure ArgKind.erased
        else pure ArgKind.data
      out := out.push k
    return out ++ Array.replicate (n - xs.size) ArgKind.data

/-- The arguments of an application that the IR keeps (see `ArgKind`). Calls,
constructors, constructor patterns and test vectors all use this, and
`compileDecl` drops the same parameters, so both sides agree. -/
def dataArgs (fn : Lean.Expr) (args : Array Lean.Expr) : MetaM (Array Lean.Expr) := do
  let kinds ← argKinds fn args.size
  let mut out := #[]
  for a in args, k in kinds do
    if k == .data then out := out.push a
  return out

/-- A binder name for the IR that no variable in scope already has. IR
variables are names, so a binder introduced while compiling (an inlined
helper's match fields or lambda, a bounded quantifier) must not reuse the name
of a variable its body can see, or it would capture it. -/
def freshBinder (n : Name) : MetaM Name := do
  let used := (← getLCtx).foldl (init := ({} : NameSet)) fun s d =>
    s.insert (Name.mkSimple (rawName d.userName))
  let base := rawName n
  if !used.contains (Name.mkSimple base) then return n
  let mut i := 1
  while used.contains (Name.mkSimple s!"{base}%{i}") do i := i + 1
  return Name.mkSimple s!"{base}%{i}"

/-- `lambdaTelescope` with binder names made fresh by `freshBinder`. -/
partial def lambdaTelescopeFresh {α} (e : Lean.Expr) (k : Array Lean.Expr → Lean.Expr → MetaM α)
    (acc : Array Lean.Expr := #[]) : MetaM α := do
  match e.consumeMData with
  | .lam n ty b bi =>
    withLocalDecl (← freshBinder n) bi (ty.instantiateRev acc) fun x =>
      lambdaTelescopeFresh b k (acc.push x)
  | e => k acc (e.instantiateRev acc)

/-- `forallTelescope` with fresh binder names, preferring `names` (by position). -/
partial def forallTelescopeFresh {α} (e : Lean.Expr) (names : Array Name)
    (k : Array Lean.Expr → Lean.Expr → MetaM α) (acc : Array Lean.Expr := #[]) : MetaM α := do
  match e.consumeMData with
  | .forallE n ty b bi =>
    withLocalDecl (← freshBinder (names.getD acc.size n)) bi (ty.instantiateRev acc) fun x =>
      forallTelescopeFresh b names k (acc.push x)
  | e => k acc (e.instantiateRev acc)

/-- Binder names of the leading lambdas of `e`. -/
partial def lambdaNames (e : Lean.Expr) (acc : Array Name := #[]) : Array Name :=
  match e.consumeMData with
  | .lam n _ b _ => lambdaNames b (acc.push n)
  | _ => acc

/-- Binder names of the leading foralls of `e`. -/
partial def forallNames (e : Lean.Expr) (acc : Array Name := #[]) : Array Name :=
  match e.consumeMData with
  | .forallE n _ b _ => forallNames b (acc.push n)
  | _ => acc

/-- Introduce the leading hypotheses (binders whose type is a proposition) of
`e` as locals. -/
partial def propTelescope {α} (e : Lean.Expr) (k : Array Lean.Expr → Lean.Expr → MetaM α)
    (acc : Array Lean.Expr := #[]) : MetaM α := do
  match e.consumeMData with
  | .forallE n t b bi =>
    if ← isProp t then
      withLocalDecl (← freshBinder n) bi t fun h => propTelescope (b.instantiate1 h) k (acc.push h)
    else k acc e
  | _ => k acc e

/-- The conjuncts of a right- or left-nested conjunction, in order. -/
partial def conjuncts (e : Lean.Expr) : List Lean.Expr :=
  match e.consumeMData.getAppFnArgs with
  | (``And, #[a, b]) => conjuncts a ++ conjuncts b
  | _ => [e]

private def fieldName (projFn : Name) : String :=
  match projFn with
  | .str _ s => s
  | n => rawName n

private def isMem (e : Lean.Expr) : Option (Lean.Expr × Lean.Expr) :=
  match e.consumeMData.getAppFnArgs with
  | (``Membership.mem, #[_, _, _, coll, x]) => some (coll, x)
  | _ => Option.none

private def natExpr (n : Nat) : Expr := .natLit (toString n)
private def intExpr (n : Int) : Expr := .intLit (toString n)

/-- Does `c`'s elaborated value recurse? Structural recursion elaborates to a
`brecOn`/`binductionOn` (or a recursor), well-founded recursion to
`WellFounded.fix` or a `_unary`/`_binary`/`_mutual` auxiliary. Auxiliary
matchers (`c.match_1`) and proofs (`c.proof_1`) share the name prefix but are
not recursion, so names alone do not decide it. -/
def isRecursiveValue (c : Name) (value : Lean.Expr) : MetaM Bool := do
  let env ← getEnv
  for u in value.getUsedConstants do
    if u == c || u == ``WellFounded.fix || u == ``WellFounded.fixF then return true
    if let some (.recInfo _) := env.find? u then return true
    if let .str _ s := u then
      if s == "brecOn" || s == "binductionOn" || s == "_unary" || s == "_binary" ||
          s == "_mutual" then
        return true
  return false

/-- `==` is equality only for a lawful `BEq` instance (`deriving DecidableEq`,
or the core instances of `Nat`, `Int`, `Bool`, …). A hand-written or derived
`BEq` without `LawfulBEq` could disagree with `=`, which is what the IR means. -/
def requireLawfulBEq (ty inst : Lean.Expr) (e : Lean.Expr) : MetaM Unit := do
  let lawful ← mkAppOptM ``LawfulBEq #[ty, inst]
  if (← synthInstance? lawful).isNone then
    throwError "`==` on a type without a lawful BEq instance is outside the IR (derive DecidableEq instead of BEq): {e}"

/-- Names the compiler introduces for bound variables. `%` cannot occur in a
Lean identifier, so these never capture a variable of the source. -/
def memberVar : String := "%member"
def elemVar : String := "%elem"
def accVar : String := "%acc"
/-- The call standing for a branch Lean proves impossible. -/
def unreachable : String := "%unreachable"

/-- The values of a finite type (`Bool`, or an inductive whose constructors
have no fields), for quantifiers over it. -/
def finiteValues (ty : Lean.Expr) : MetaM (Option Expr) := do
  match ← whnfR ty with
  | .const ``Bool _ => pure (some (.list [.boolLit false, .boolLit true]))
  | .const n _ =>
    let env ← getEnv
    let some (.inductInfo ii) := env.find? n | pure Option.none
    if ii.numParams != 0 || ii.numIndices != 0 || isStructure env n then return Option.none
    let mut out := #[]
    for c in ii.ctors do
      let some (.ctorInfo ci) := env.find? c | return Option.none
      if ci.numFields != 0 then return Option.none
      out := out.push (Expr.ctor n.toString (fieldName c) [])
    pure (some (.list out.toList))
  | _ => pure Option.none

/-! ### Recursive helpers

A recursive function that is not a cited rule (a library function such as
`List.take`, or an uncited helper of the corpus) is compiled from its
equational lemmas into an auxiliary IR function, specialised to the erased
arguments (types, instances) of each use. The export carries these functions
next to the cited ones. -/

/-- One use of a recursive helper, specialised to its erased arguments. -/
structure HelperRequest where
  /-- The IR name: the constant, with the erased arguments when there are any. -/
  key : String
  /-- The constant with its universe levels at this use. -/
  fn : Lean.Expr
  const : Name
  arity : Nat
  kinds : Array ArgKind
  /-- The (closed) erased arguments, by position; `none` for data and proofs. -/
  fixed : Array (Option Lean.Expr)

initialize helperRequests : IO.Ref (Array HelperRequest) ← IO.mkRef #[]

/-- The number of arguments the equational lemmas of `c` take. -/
def eqnArity (c : Name) : MetaM Nat := do
  let some eqns ← getEqnsFor? c | throwError "recursive helper {c} has no equational lemmas"
  let some eqn := eqns[0]? | throwError "recursive helper {c} has no equational lemmas"
  forallTelescope (← getConstInfo eqn).type fun _ body => do
    let some (_, lhs, _) := body.consumeMData.eq? | throwError "unsupported equation {eqn}"
    pure lhs.getAppNumArgs

/-- Recover a source-level pattern from an alternative's expected type. Lean's
matcher preserves these patterns even though the alternative's inferred type
has already reduced away the motive. -/
partial def compilePattern (e : Lean.Expr) (fields : Array Lean.Expr)
    (names : Array String) : MetaM Pattern := do
  let e := e.consumeMData
  if e.isFVar then
    if let some i := fields.findIdx? (· == e) then
      return .bind names[i]!
    else
      return .any
  match e with
  | .lit (.natVal n) => return .nat (toString n)
  | _ =>
    match e.getAppFnArgs with
    | (``OfNat.ofNat, #[ty, .lit (.natVal n), _]) =>
      match ← whnfR ty with
      | .const ``Nat _ => return .nat (toString n)
      | .const ``Int _ => return .int (toString n)
      | .const ``Rat _ => return .rat (toString n) "1"
      | ty => throwError "numeric match pattern of unsupported type {ty}"
    | (``Int.negSucc, #[.lit (.natVal n)]) => return .int (toString (-Int.ofNat (n + 1)))
    | (``HAdd.hAdd, #[ty, _, _, _, a, k]) =>
      -- `n + 2` (an index or equation pattern) is `Nat.succ (Nat.succ n)`
      let some k ← evalNat k | throwError "unsupported match pattern {e}"
      unless (← whnfR ty).isConstOf ``Nat do throwError "unsupported match pattern {e}"
      let mut p ← compilePattern a fields names
      for _ in [0:k] do p := .ctor (``Nat.succ).toString [p]
      return p
    | (``namedPattern, #[_, x, p, _]) =>
      let some i := fields.findIdx? (· == x) | throwError "unsupported named pattern {e}"
      return .alias names[i]! (← compilePattern p fields names)
    | _ =>
      match e.getAppFn with
      | .const c _ =>
        match (← getEnv).find? c with
        | some (.ctorInfo ci) =>
          let args := e.getAppArgs
          unless args.size == ci.numParams + ci.numFields do
            throwError "partial constructor in match pattern {e}"
          let fields ← (← dataArgs e.getAppFn args).mapM (compilePattern · fields names)
          return .ctor c.toString fields.toList
        | _ => throwError "unsupported match pattern {e}"
      | _ => throwError "unsupported match pattern {e}"

/-- Eta-expand a partial application and compile it as a closure. -/
def etaOrFail (e : Lean.Expr) (k : Lean.Expr → MetaM Expr) : MetaM Expr := do
  let e' ← etaExpand e
  unless e'.isLambda do throwError "partial application is outside the IR: {e}"
  k e'

/-- The number of arguments `fn` takes before its result (unfolding the result
type as far as it reduces to a function type). -/
def typeArity (fn : Lean.Expr) : MetaM Nat := do
  forallTelescopeReducing (← inferType fn) fun xs _ => pure xs.size

/-- `e` as a constructor application, if unfolding unannotated non-recursive helpers (typically the
`to<Parent>` projections Lean generates for structure parents) and taking fields of such values gets
there. Without this, `w.«toA».«toB».f` would inline the whole record for each field read of it, and
nested parents multiply that into an exponential IR. -/
initialize ctorAppCache : IO.Ref (Std.HashMap Lean.Expr (Option Lean.Expr)) ← IO.mkRef {}

private partial def ctorApp? (e : Lean.Expr) : MetaM (Option Lean.Expr) := do
  let e := e.headBeta
  -- A closed target (a test world built from other worlds) is unfolded once per process: every field
  -- read of it would otherwise redo the whole chain of `{ x with … }` definitions, multiplying at each layer.
  let closed := !e.hasFVar && !e.hasMVar && !e.hasLooseBVars
  if closed then
    if let some r := (← ctorAppCache.get).get? e then return r
  let r ← ctorAppCore e
  if closed then ctorAppCache.modify (·.insert e r)
  return r
where
  ctorAppCore (e : Lean.Expr) : MetaM (Option Lean.Expr) := do
  let env ← getEnv
  let fieldOf (target : Lean.Expr) (i : Nat) : MetaM (Option Lean.Expr) := do
    let some c ← ctorApp? target | return Option.none
    let .const n _ := c.getAppFn | return Option.none
    let some (.ctorInfo ci) := env.find? n | return Option.none
    return c.getAppArgs[ci.numParams + i]?
  match e with
  | .proj _ i x => do
    let some a ← fieldOf x i | return Option.none
    ctorApp? a
  | .mdata _ x => ctorApp? x
  -- `{ x with … }` elaborates to `let src := x; ⟨src.1, …⟩`
  | .letE _ _ v b _ => ctorApp? (b.instantiate1 v)
  | _ =>
    let fn := e.getAppFn
    let args := e.getAppArgs
    let .const c ls := fn | return Option.none
    if let some pinfo := env.getProjectionFnInfo? c then
      if args.size != pinfo.numParams + 1 then return Option.none
      let some a ← fieldOf args[pinfo.numParams]! pinfo.i | return Option.none
      return ← ctorApp? a
    match env.find? c with
    | some (.ctorInfo ci) =>
      if args.size != ci.numParams + ci.numFields then return Option.none
      return some e
    | some (.defnInfo di) =>
      if (provisionAttr.getParam? env c).isSome || builtins.contains c then return Option.none
      if ← isRecursiveValue c di.value then return Option.none
      if args.size != di.value.getNumHeadLambdas then return Option.none
      ctorApp? ((di.value.instantiateLevelParams di.levelParams ls).beta args)
    | _ => return Option.none

/-- The field arguments of `ctorApp? e`. -/
private def ctorFields? (e : Lean.Expr) : MetaM (Option (Array Lean.Expr)) := do
  let some c ← ctorApp? e | return Option.none
  let .const n _ := c.getAppFn | return Option.none
  let some (.ctorInfo ci) := (← getEnv).find? n | return Option.none
  let args := c.getAppArgs
  return some (args.extract ci.numParams args.size)

/-- Field `i` of a structure value reachable through generated parent projections (see
`ctorFields?`): the constructor argument itself, so that `w.«toParent».f` compiles to the one
field instead of inlining the whole parent record and then projecting it. -/
private def projOfUnfolded? (target : Lean.Expr) (i : Nat) : MetaM (Option Lean.Expr) := do
  -- a plain variable or a field read of one is already as small as it gets
  if target.getAppFn.isFVar then return Option.none
  let some fs ← ctorFields? target | return Option.none
  return fs[i]?

mutual

/-- The list of values a hypothesis bounds `x` to, if it does: `x ∈ xs`,
`o = some x`, `x = v`, or `x < n`/`x ≤ n` for a natural `x`. -/
partial def boundOf (x hyp : Lean.Expr) : MetaM (Option Expr) := do
  let fv := x.fvarId!
  let closed (b : Lean.Expr) := !b.containsFVar fv
  if let some (coll, m) := isMem hyp then
    if m.consumeMData == x && closed coll then return some (← compileExpr coll)
    return Option.none
  let natRange (ty a b : Lean.Expr) (inclusive : Bool) : MetaM (Option Expr) := do
    unless (← whnfR ty).isConstOf ``Nat && a.consumeMData == x && closed b do return Option.none
    let k ← compileExpr b
    return some (.call "List.range" [if inclusive then .add k (natExpr 1) else k])
  match hyp.consumeMData.getAppFnArgs with
  | (``Eq, #[ty, a, b]) =>
    let isSomeX (t : Lean.Expr) : Bool := match t.consumeMData.getAppFnArgs with
      | (``Option.some, #[_, v]) => v.consumeMData == x
      | _ => false
    if (← whnfR ty).isAppOf ``Option then
      if isSomeX b && closed a then return some (.call "Option.toList" [← compileExpr a])
      if isSomeX a && closed b then return some (.call "Option.toList" [← compileExpr b])
    if a.consumeMData == x && closed b then return some (.list [← compileExpr b])
    if b.consumeMData == x && closed a then return some (.list [← compileExpr a])
    return Option.none
  | (``LT.lt, #[ty, _, a, b]) => natRange ty a b false
  | (``LE.le, #[ty, _, a, b]) => natRange ty a b true
  | (``GT.gt, #[ty, _, a, b]) => natRange ty b a false
  | (``GE.ge, #[ty, _, a, b]) => natRange ty b a true
  | _ => return Option.none

/-- Split the hypotheses on `x` into the list of values one of them bounds `x`
to (or all values of a finite type) and the remaining hypotheses. -/
partial def bounded (x ty : Lean.Expr) (hyps : List Lean.Expr) (e : Lean.Expr) :
    MetaM (Expr × List Lean.Expr) := do
  for i in [0:hyps.length] do
    if let some over ← boundOf x hyps[i]! then
      return (over, hyps.eraseIdx i)
  if let some over ← finiteValues ty then return (over, hyps)
  throwError "unbounded quantifier over {ty} is outside the IR; bound the variable (x ∈ xs, x < n, o = some x, x = v) or quantify over a finite type: {e}"

partial def compileExpr (e : Lean.Expr) : MetaM Expr := do
  -- `(fun x => b) a` arises when a helper taking a function is inlined.
  let e := e.consumeMData.headBeta
  /- Compile `f x` for a fresh element `x` of type `ty`: a lambda keeps its
  binder name, any other function gets a name the source cannot use. -/
  let under (f ty : Lean.Expr) (fallback : String) : MetaM (String × Expr) := do
    match f.consumeMData with
    | .lam n _ body bi =>
      let n ← freshBinder n
      withLocalDecl n bi ty fun x => do
        pure (rawName n, ← compileExpr (body.instantiate1 x))
    | f =>
      let n ← freshBinder (Name.mkSimple fallback)
      withLocalDeclD n ty fun x => do
        pure (rawName n, ← compileExpr (mkApp f x).headBeta)
  let elemTy (list : Lean.Expr) : MetaM Lean.Expr := do
    match ← whnfR (← inferType list) with
    | .app (.const ``List _) t => pure t
    | .app (.const ``Option _) t => pure t
    | ty => throwError "expected a list or option, got {ty}: {e}"
  if let some m ← matchMatcherApp? e true then
    unless m.alts.size == m.altInfos.size do
      throwError "incomplete match is outside the IR: {e}"
    -- proof discriminants (`match n, h with`) are erased with their patterns
    let keep ← m.discrs.mapM fun d => return !(← isProof d)
    let targets ← (m.discrs.zip keep).toList.filterMapM fun (d, k) =>
      if k then some <$> compileExpr d else pure Option.none
    -- The matcher's type with its parameters instantiated: motive,
    -- discriminants, then one alternative per arm, whose type ends in the
    -- motive applied to the arm's patterns.
    let info ← getConstInfo m.matcherName
    let generic ← instantiateForall (info.type.instantiateLevelParams info.levelParams
      m.matcherLevels.toList) m.params
    let arms ← forallTelescope generic fun xs _ => do
      unless xs.size ≥ 1 + m.numDiscrs + m.alts.size do
        throwError "unexpected matcher type for {e}"
      let mut arms := []
      for i in [0:m.alts.size] do
        let alt := m.alts[i]!
        let altTy ← inferType xs[1 + m.numDiscrs + i]!
        -- Fields include proofs (`match h : …`, overlap hypotheses, named
        -- patterns); they are erased and an error if used as data.
        let arm ← forallTelescopeFresh altTy (lambdaNames alt) fun fields result => do
          let patterns := result.consumeMData.getAppArgs
          unless patterns.size == m.numDiscrs do
            throwError "cannot recover match patterns from {result}"
          let names ← fields.mapM fun x => rawName <$> x.fvarId!.getUserName
          let patterns ← (patterns.zip keep).toList.filterMapM fun (p, k) =>
            if k then some <$> compilePattern p fields names else pure Option.none
          -- arguments the match is applied to go to every arm
          let body ← compileExpr (mkAppN alt (fields ++ m.remaining)).headBeta
          pure (patterns, body)
        arms := arms ++ [arm]
      pure arms
    return .cases targets arms
  match e with
  | .fvar id =>
    if ← isProof e then
      throwError "proof {← id.getUserName} used as data is outside the IR: {e}"
    pure (.var (rawName (← id.getUserName)))
  | .lit (.natVal n) => pure (natExpr n)
  | .letE _ _ v b _ => compileExpr (b.instantiate1 v)
  | .lam .. =>
    lambdaTelescopeFresh e fun xs body => do
      let mut names := #[]
      for x in xs do
        let d ← x.fvarId!.getDecl
        if ← isProp d.type then continue
        if ← isTypeBinder d.type then throwError "type abstraction is outside the IR: {e}"
        names := names.push (rawName d.userName)
      pure (.lam names.toList (← compileExpr body))
  | .forallE n ty body bi =>
    if ← isProp ty then
      -- `p → q`, or `∀ h : p, q` with `h` used only as a proof
      let premise ← compileExpr ty
      let n ← freshBinder n
      return ← withLocalDecl n bi ty fun h => do
        pure (.implies premise (← compileExpr (body.instantiate1 h)))
    -- `∀ x, h₁ → … → q` with one hypothesis bounding `x`
    let n ← freshBinder n
    withLocalDecl n bi ty fun x => do
      propTelescope (body.instantiate1 x) fun hyps final => do
        let (over, rest) ← bounded x ty (← hyps.toList.mapM inferType) e
        let mut inner ← compileExpr final
        for h in rest.reverse do inner := .implies (← compileExpr h) inner
        pure (.forall (rawName n) over inner)
  | .proj s i x =>
    if let some a ← projOfUnfolded? x i then return ← compileExpr a
    let some info := getStructureInfo? (← getEnv) s | throwError "projection of non-structure {s}"
    pure (.proj (← compileExpr x) (fieldName info.fieldNames[i]!))
  | _ =>
    let fn := e.getAppFn
    let args := e.getAppArgs
    match fn with
    | .const c _ =>
      if c == ``OfScientific.ofScientific && args.size >= 3 then
        let ty ← whnfR (← inferType e)
        if ty.isConstOf ``Rat then
          let data := args.extract (args.size - 3) args.size
          return .call "Rat.ofScientific" [← compileExpr data[0]!,
            ← compileExpr data[1]!, ← compileExpr data[2]!]
      match c, args with
      | ``And, #[a, b] | ``Bool.and, #[a, b] => pure (.and (← compileExpr a) (← compileExpr b))
      | ``Or, #[a, b] | ``Bool.or, #[a, b] => pure (.or (← compileExpr a) (← compileExpr b))
      | ``Not, #[a] | ``Bool.not, #[a] => pure (.not (← compileExpr a))
      | ``Neg.neg, #[_, _, a] => pure (.neg (← compileExpr a))
      | ``Iff, #[a, b] => pure (.iff (← compileExpr a) (← compileExpr b))
      | ``Decidable.decide, #[p, _] => compileExpr p
      | ``Nat.decEq, #[a, b] | ``Int.decEq, #[a, b] =>
        pure (.eq (← compileExpr a) (← compileExpr b))
      | ``Nat.decLt, #[a, b] | ``Int.decLt, #[a, b] =>
        pure (.lt (← compileExpr a) (← compileExpr b))
      | ``Nat.decLe, #[a, b] | ``Int.decLe, #[a, b] =>
        pure (.le (← compileExpr a) (← compileExpr b))
      | ``Eq, #[_, a, .const ``Bool.true _] => compileExpr a
      | ``Eq, #[_, a, b] => pure (.eq (← compileExpr a) (← compileExpr b))
      | ``LT.lt, #[_, _, a, b] => pure (.lt (← compileExpr a) (← compileExpr b))
      | ``LE.le, #[_, _, a, b] => pure (.le (← compileExpr a) (← compileExpr b))
      | ``GT.gt, #[_, _, a, b] => pure (.lt (← compileExpr b) (← compileExpr a))
      | ``GE.ge, #[_, _, a, b] => pure (.le (← compileExpr b) (← compileExpr a))
      | ``ite, #[_, c, _, a, b] =>
        pure (.ite (← compileExpr c) (← compileExpr a) (← compileExpr b))
      | ``dite, #[_, c, _, a, b] =>
        -- Each branch takes a proof of the condition (or of its negation);
        -- the proof is erased, and an error if a branch uses it as data.
        let branch (f : Lean.Expr) : MetaM Expr := do
          forallBoundedTelescope (← inferType f) (some 1) fun hs _ =>
            compileExpr (mkAppN f hs).headBeta
        pure (.ite (← compileExpr c) (← branch a) (← branch b))
      | ``Nat.add, #[a, b] | ``Int.add, #[a, b] | ``Rat.add, #[a, b] |
        ``HAdd.hAdd, #[_, _, _, _, a, b] =>
        pure (.add (← compileExpr a) (← compileExpr b))
      | ``Nat.sub, #[a, b] | ``Int.sub, #[a, b] | ``Rat.sub, #[a, b] |
        ``HSub.hSub, #[_, _, _, _, a, b] =>
        pure (.sub (← compileExpr a) (← compileExpr b))
      | ``Nat.mul, #[a, b] | ``Int.mul, #[a, b] | ``Rat.mul, #[a, b] |
        ``HMul.hMul, #[_, _, _, _, a, b] =>
        pure (.mul (← compileExpr a) (← compileExpr b))
      | ``Nat.div, #[a, b] | ``Int.ediv, #[a, b] | ``Rat.div, #[a, b] |
        ``HDiv.hDiv, #[_, _, _, _, a, b] =>
        pure (.div (← compileExpr a) (← compileExpr b))
      | ``Nat.mod, #[a, b] | ``Int.emod, #[a, b] | ``HMod.hMod, #[_, _, _, _, a, b] =>
        pure (.mod (← compileExpr a) (← compileExpr b))
      | ``Nat.pow, #[a, b] | ``Int.pow, #[a, b] | ``Rat.pow, #[a, b] |
        ``HPow.hPow, #[_, _, _, _, a, b] =>
        pure (.pow (← compileExpr a) (← compileExpr b))
      | ``Min.min, #[_, _, a, b] => pure (.min (← compileExpr a) (← compileExpr b))
      | ``Max.max, #[_, _, a, b] => pure (.max (← compileExpr a) (← compileExpr b))
      | ``List.sum, #[ty, _, over] | ``List.sum, #[ty, _, _, over] =>
        let fn ← match ← whnfR ty with
          | .const ``Nat _ => pure "List.sumNat"
          | .const ``Int _ => pure "List.sumInt"
          | .const ``Rat _ => pure "List.sumRat"
          | ty => throwError "sum of unsupported list element type {ty}: {e}"
        pure (.call fn [← compileExpr over])
      | ``List.map, #[_, _, f, over] =>
        let (n, body) ← under f (← elemTy over) elemVar
        pure (.map n (← compileExpr over) body)
      | ``List.filter, #[_, f, over] =>
        let (n, body) ← under f (← elemTy over) elemVar
        pure (.filter n (← compileExpr over) body)
      | ``List.foldl, #[_, accTy, f, init, over] =>
        let (an, (n, body)) ← match f.consumeMData with
          | .lam an aty inner abi => do
            let an ← freshBinder an
            withLocalDecl an abi aty fun acc => do
              pure (rawName an, ← under (inner.instantiate1 acc) (← elemTy over) elemVar)
          | f => do
            let an ← freshBinder (Name.mkSimple accVar)
            withLocalDeclD an accTy fun acc => do
              pure (rawName an, ← under (mkApp f acc) (← elemTy over) elemVar)
        pure (.fold an n (← compileExpr init) (← compileExpr over) body)
      | ``Option.map, #[_, _, f, value] =>
        let (n, body) ← under f (← elemTy value) elemVar
        pure (.optionBind n (← compileExpr value) (.some body))
      | ``Option.bind, #[_, _, value, f] =>
        let (n, body) ← under f (← elemTy value) elemVar
        pure (.optionBind n (← compileExpr value) body)
      | ``List.any, #[_, over, f] =>
        let (n, body) ← under f (← elemTy over) elemVar
        pure (.exists n (← compileExpr over) body)
      | ``List.all, #[_, over, f] =>
        let (n, body) ← under f (← elemTy over) elemVar
        pure (.forall n (← compileExpr over) body)
      | ``List.countP, #[_, f, over] =>
        let (n, body) ← under f (← elemTy over) elemVar
        pure (.call "List.length" [.filter n (← compileExpr over) body])
      | ``List.find?, #[_, f, over] =>
        let (n, body) ← under f (← elemTy over) elemVar
        -- the first element satisfying `f`, as Lean's `find?`
        pure (.cases [.filter n (← compileExpr over) body]
          [([.ctor (``List.cons).toString [.bind memberVar, .any]], .some (.var memberVar)),
           ([.any], .none)])
      | ``List.elem, #[ty, inst, a, over] =>
        requireLawfulBEq ty inst e
        pure (.exists memberVar (← compileExpr over) (.eq (.var memberVar) (← compileExpr a)))
      | ``List.count, #[ty, inst, a, over] =>
        requireLawfulBEq ty inst e
        pure (.call "List.length"
          [.filter memberVar (← compileExpr over) (.eq (.var memberVar) (← compileExpr a))])
      | ``BEq.beq, #[ty, inst, a, b] =>
        requireLawfulBEq ty inst e
        pure (.eq (← compileExpr a) (← compileExpr b))
      | ``Membership.mem, #[_, coll, _, over, a] =>
        match ← whnfR coll with
        | .app (.const ``List _) _ =>
          pure (.exists memberVar (← compileExpr over) (.eq (.var memberVar) (← compileExpr a)))
        | coll => throwError "membership in {coll} is outside the IR; use a list: {e}"
      | ``List.append, #[_, a, b] => pure (.call "List.append" [← compileExpr a, ← compileExpr b])
      | ``HAppend.hAppend, #[ty, _, _, _, a, b] =>
        match ← whnfR ty with
        | .app (.const ``List _) _ => pure (.call "List.append" [← compileExpr a, ← compileExpr b])
        | ty => throwError "++ on {ty} is outside the IR: {e}"
      | ``GetElem?.getElem?, #[coll, idx, _, _, _, xs, i] =>
        match ← whnfR coll, ← whnfR idx with
        | .app (.const ``List _) _, .const ``Nat _ =>
          pure (.call "List.getElem?" [← compileExpr xs, ← compileExpr i])
        | coll, _ => throwError "indexing {coll} is outside the IR; use a list and a natural index: {e}"
      | ``GetElem.getElem, #[coll, idx, _, _, _, xs, i, _] =>
        -- `xs[i]'h`: the proof `h` keeps the index in range
        match ← whnfR coll, ← whnfR idx with
        | .app (.const ``List _) _, .const ``Nat _ =>
          pure (.call "List.getElem" [← compileExpr xs, ← compileExpr i])
        | coll, _ => throwError "indexing {coll} is outside the IR; use a list and a natural index: {e}"
      | ``OfNat.ofNat, #[ty, .lit (.natVal n), _] =>
        match ← whnfR ty with
        | .const ``Nat _ => pure (natExpr n)
        | .const ``Int _ => pure (intExpr n)
        | .const ``Rat _ => pure (.ratLit (toString n) "1")
        | ty => throwError "numeric literal of unsupported type {ty}: {e}"
      | ``Rat.ofScientific, #[m, s, exponent] |
        ``Rat.instOfScientific, #[m, s, exponent] =>
        pure (.call "Rat.ofScientific" [← compileExpr m, ← compileExpr s, ← compileExpr exponent])
      | ``OfScientific.ofScientific, #[ty, m, s, exponent] |
        ``OfScientific.ofScientific, #[ty, m, s, exponent, _] =>
        match ← whnfR ty with
        | .const ``Rat _ => pure (.call "Rat.ofScientific" [← compileExpr m, ← compileExpr s, ← compileExpr exponent])
        | ty => throwError "scientific literal of unsupported type {ty}: {e}"
      | ``NatCast.natCast, #[ty, _, a] | ``Nat.cast, #[ty, _, a] =>
        match ← whnfR ty with
        | .const ``Nat _ => compileExpr a
        | .const ``Int _ => pure (.call "Int.ofNat" [← compileExpr a])
        | .const ``Rat _ => pure (.call "Rat.ofInt" [.call "Int.ofNat" [← compileExpr a]])
        | ty => throwError "Nat cast to unsupported type {ty}: {e}"
      | ``IntCast.intCast, #[ty, _, a] | ``Int.cast, #[ty, _, a] =>
        match ← whnfR ty with
        | .const ``Int _ => compileExpr a
        | .const ``Rat _ => pure (.call "Rat.ofInt" [← compileExpr a])
        | ty => throwError "Int cast to unsupported type {ty}: {e}"
      | ``Int.ofNat, #[n] => pure (.call "Int.ofNat" [← compileExpr n])
      | ``Int.negSucc, #[n] =>
        match ← whnf n with
        | .lit (.natVal n) => pure (intExpr (-Int.ofNat (n + 1)))
        | _ => throwError "unreduced negative integer literal: {e}"
      | ``Rat.mk', #[num, den, _, _] =>
        match ← compileExpr num, ← compileExpr den with
        | .intLit n, .natLit d => pure (.ratLit n d)
        | .call "Int.ofNat" [.natLit n], .natLit d => pure (.ratLit n d)
        | _, _ => throwError "unreduced rational literal: {e}"
      | ``absurd, _ | ``False.elim, _ | ``False.rec, _ | ``False.casesOn, _ |
        ``Empty.elim, _ | ``Empty.rec, _ | ``Empty.casesOn, _ =>
        -- a branch Lean proves impossible (`absurd h h'`, `nomatch`)
        pure (.call unreachable [])
      | ``Nat.zero, #[] => pure (natExpr 0)
      | ``Nat.succ, #[n] =>
        -- `default : Nat` and other reduced values reach here as constructors
        match ← compileExpr n with
        | .natLit k => pure (natExpr (k.toNat! + 1))
        | n => pure (.ctor (``Nat).toString "succ" [n])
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
        | tail => pure (.cons h tail)
      | ``Horei.Date.mk, #[y, m, d] =>
        match ← compileExpr y, ← compileExpr m, ← compileExpr d with
        | .natLit y, .natLit m, .natLit d => pure (.date y.toNat! m.toNat! d.toNat!)
        | y, m, d => pure (.call "Horei.Date.mk" [y, m, d])
      | ``Exists, #[ty, p] =>
        let p ← if p.consumeMData.isLambda then pure p.consumeMData else etaExpand p
        let .lam n _ body bi := p | throwError "unsupported ∃: {e}"
        let n ← freshBinder n
        if ← isProp ty then
          -- `∃ h : p, q` with `h` used only as a proof
          return ← withLocalDecl n bi ty fun h => do
            pure (.and (← compileExpr ty) (← compileExpr (body.instantiate1 h)))
        -- `∃ x, c₁ ∧ … ∧ cₙ` with one conjunct bounding `x`
        withLocalDecl n bi ty fun x => do
          let (over, rest) ← bounded x ty (conjuncts (body.instantiate1 x)) e
          let inner ← match rest with
            | [] => pure (.boolLit true)
            | c :: cs => cs.foldlM (fun acc c => do pure (.and acc (← compileExpr c))) (← compileExpr c)
          pure (.exists (rawName n) over inner)
      | _, _ =>
        let env ← getEnv
        if let some pinfo := env.getProjectionFnInfo? c then
          if args.size > pinfo.numParams then
            let target := args[pinfo.numParams]!
            let rest := args.extract (pinfo.numParams + 1) args.size
            if let some a ← projOfUnfolded? target pinfo.i then
              let rest ← rest.filterM fun a => return !(← isProof a)
              return ← compileExpr (mkAppN a rest)
            let field := Expr.proj (← compileExpr target) (fieldName c)
            if rest.isEmpty then return field
            -- a field holding a function
            let rest ← rest.filterM fun a => return !(← isProof a)
            return .app field (← rest.toList.mapM compileExpr)
          else
            return ← etaOrFail e compileExpr
        match env.find? c with
        | some (.ctorInfo ci) =>
          if args.size < ci.numParams + ci.numFields then return ← etaOrFail e compileExpr
          let data ← dataArgs fn args
          if isStructure env ci.induct then
            let fields ← (getStructureFields env ci.induct).filterM fun f => do
              let some projFn := getProjFnForField? env ci.induct f | pure false
              -- proof fields are erased, as in the structure's schema
              forallTelescope (← inferType (mkConst projFn ((← getConstInfo projFn).levelParams.map mkLevelParam))) fun _ b => do
                pure !(← isProp b)
            if fields.size != data.size then throwError "partial structure constructor {e}"
            let mut fs := []
            for f in fields, a in data do
              fs := fs ++ [(rawName f, ← compileExpr a)]
            pure (.record ci.induct.toString fs)
          else
            pure (.ctor ci.induct.toString (fieldName c) (← data.toList.mapM compileExpr))
        | some (.defnInfo di) =>
          let annotated := (provisionAttr.getParam? env c).isSome
          if annotated || builtins.contains c then
            if args.size < (← typeArity fn) then return ← etaOrFail e compileExpr
            pure (.call c.toString (← (← dataArgs fn args).toList.mapM compileExpr))
          else if ← isRecursiveValue c di.value then
            compileHelperCall c fn args e
          else if args.size >= di.value.getNumHeadLambdas then do
            try compileExpr (di.value.instantiateLevelParams di.levelParams
                (fn.constLevels!) |>.beta args)
            catch ex => throwError "inlining helper {c} with arguments {args} failed: {← ex.toMessageData.toString}"
          else
            etaOrFail e compileExpr
        | some _ => throwError "call to unannotated, non-builtin constant {c}"
        | Option.none => throwError "unknown constant {c}"
    | .fvar _ | .proj .. =>
      -- a function held in a variable or a field: a closure
      let args ← args.filterM fun a => return !(← isProof a)
      pure (.app (← compileExpr fn) (← args.toList.mapM compileExpr))
    | _ => throwError "unsupported term {e}"

/-- A use of a recursive helper: call its specialisation to the erased
arguments of this use (see `HelperRequest`). -/
partial def compileHelperCall (c : Name) (fn : Lean.Expr) (args : Array Lean.Expr)
    (e : Lean.Expr) : MetaM Expr := do
  let arity ← eqnArity c
  if args.size < arity then return ← etaOrFail e compileExpr
  let kinds ← argKinds fn arity
  let mut fixed := #[]
  let mut data := #[]
  let mut shown := #[]
  for i in [0:arity] do
    let a ← instantiateMVars args[i]!
    match kinds[i]! with
    | .data => fixed := fixed.push Option.none; data := data.push a
    | .proof => fixed := fixed.push Option.none
    | .erased =>
      if a.hasFVar || a.hasMVar then
        -- A type variable of the caller: the IR is untyped, so the helper
        -- can stay generic in it. An instance or other implicit argument
        -- that is not closed cannot be erased this way.
        if (← whnfR (← inferType a)).isSort && !a.hasMVar then
          fixed := fixed.push Option.none
          shown := shown.push "_"
          continue
        throwError "recursive helper {c} is used at {a}, which is not closed; it can only be specialised to closed instances and implicit arguments (type variables are fine): {e}"
      fixed := fixed.push (some a)
      shown := shown.push (toString (← withOptions (pp.explicit.set · true) (ppExpr a)))
  let key := if shown.isEmpty then c.toString else s!"{c}[{", ".intercalate shown.toList}]"
  helperRequests.modify (·.push { key, fn, const := c, arity, kinds, fixed })
  let call := Expr.call key (← data.toList.mapM compileExpr)
  let extra ← (args.extract arity args.size).filterM fun a => return !(← isProof a)
  if extra.isEmpty then pure call else pure (.app call (← extra.toList.mapM compileExpr))

end

/-- Introduce the unassigned metavariables among `ms` as locals (named after
`names`), assigning each to its local, then run `k` on the locals. -/
partial def patternLocals {α} (ms : Array Lean.Expr) (names : Array Name)
    (k : Array Lean.Expr → Array String → MetaM α) (i : Nat := 0)
    (fields : Array Lean.Expr := #[]) : MetaM α := do
  if h : i < ms.size then
    let m := ms[i].mvarId!
    if ← m.isAssigned then return ← patternLocals ms names k (i + 1) fields
    let ty ← instantiateMVars (← m.getType)
    withLocalDeclD (← freshBinder (names.getD i `x)) ty fun x => do
      m.assign x
      patternLocals ms names k (i + 1) (fields.push x)
  else
    k fields (← fields.mapM fun x => rawName <$> x.fvarId!.getUserName)

/-- The parameters (data positions) and result type of a helper's
specialisation. -/
partial def helperSignature (r : HelperRequest) (ty : Lean.Expr) (i : Nat := 0)
    (params : Array Param := #[]) : MetaM (List Param × Ty) := do
  if i == r.arity then return (params.toList, ← compileTy ty)
  match ← whnf ty with
  | .forallE n d b bi =>
    match r.fixed[i]! with
    | some v => helperSignature r (b.instantiate1 v) (i + 1) params
    | Option.none =>
      withLocalDecl (← freshBinder n) bi d fun x => do
        let params ← if r.kinds[i]! == .data then
            pure (params.push { name := rawName (← x.fvarId!.getUserName), ty := ← compileTy d })
          else pure params
        helperSignature r (b.instantiate1 x) (i + 1) params
  | ty => throwError "recursive helper {r.const} takes fewer than {r.arity} arguments: {ty}"

/-- Compile a helper's specialisation from its equational lemmas: one arm per
equation, in order (later equations carry hypotheses that the earlier ones did
not match, which ordered matching provides). -/
def compileHelper (r : HelperRequest) : MetaM Decl := do
  let (params, ret) ← helperSignature r (← inferType r.fn)
  let some eqns ← getEqnsFor? r.const | throwError "recursive helper {r.const} has no equational lemmas"
  let targets := params.map fun p => Expr.var p.name
  let mut arms := []
  for eqn in eqns do
    let arm ← withNewMCtxDepth do
      let eqTy ← inferType (← mkConstWithFreshMVarLevels eqn)
      let (ms, _, body) ← forallMetaTelescope eqTy
      let some (_, lhs, rhs) := body.consumeMData.eq? | throwError "unsupported equation {eqn}"
      let largs := lhs.getAppArgs
      unless largs.size == r.arity do
        throwError "equation {eqn} has {largs.size} arguments, expected {r.arity}"
      unless ← isDefEq lhs.getAppFn r.fn do throwError "equation {eqn} is not for {r.fn}"
      for i in [0:r.arity] do
        if let some v := r.fixed[i]! then
          unless ← isDefEq largs[i]! v do
            throwError "equation {eqn} does not specialise to {r.key}"
      patternLocals ms (forallNames eqTy) fun fields names => do
        let largs ← largs.mapM instantiateMVars
        let rhs ← instantiateMVars rhs
        if rhs.hasMVar then throwError "equation {eqn} of {r.key} leaves {rhs} undetermined"
        let mut patterns := []
        for i in [0:r.arity] do
          if r.kinds[i]! == .data then
            patterns := patterns ++ [← compilePattern largs[i]! fields names]
        pure (patterns, ← compileExpr rhs)
    arms := arms ++ [arm]
  return .function params ret (.cases targets arms)

/-- Recursive definitions elaborate to `brecOn` or a well-founded fixed point.
Their equational lemmas retain the source calls and constructor patterns, which
are the executable representation we need. -/
def compileRecursiveBody (n : Name) (params : List Param) : MetaM Expr := do
  let some equations ← getEqnsFor? n |
    throwError "recursive definition {n} has no equational lemmas"
  let targets := params.map fun p => Expr.var p.name
  let mut arms : List (List Pattern × Expr) := []
  for equation in equations do
    let info ← getConstInfo equation
    let arm ← forallTelescope info.type fun fields result => do
      let names ← fields.mapM fun x => rawName <$> x.fvarId!.getUserName
      match result.getAppFnArgs with
      | (``Eq, #[_, lhs, rhs]) =>
        unless lhs.getAppFn.isConstOf n do
          throwError "equation {equation} is not for {n}"
        let args ← dataArgs lhs.getAppFn lhs.getAppArgs
        unless args.size == params.length do
          throwError "equation {equation} has {args.size} arguments, expected {params.length}"
        let patterns ← args.toList.mapM (compilePattern · fields names)
        pure (patterns, ← compileExpr rhs)
      | _ => throwError "unsupported equation for {n}: {result}"
    arms := arms ++ [arm]
  return .cases targets arms

/-- The type parameters among an inductive's parameters `ps`. -/
def typeParams (ps : Array Lean.Expr) : MetaM (List String) := do
  let mut out := []
  for p in ps do
    if ← isTypeBinder (← inferType p) then
      out := out ++ [rawName (← p.fvarId!.getUserName)]
  pure out

/-- Compile an annotated constant to IR. Structures and enumerations become
schemas, definitions become functions; theorems and everything else are `none`. -/
def compileDeclOnly (n : Name) : MetaM (Option Decl) := do
  let env ← getEnv
  let some ci := env.find? n | return Option.none
  match ci with
  | .inductInfo ii =>
    let indTy := mkConst n (ci.levelParams.map mkLevelParam)
    forallBoundedTelescope (← inferType indTy) ii.numParams fun ps _ => do
      let params ← typeParams ps
      if isStructure env n then
        let fields := getStructureFields env n
        let mut out := []
        for f in fields do
          let some projFn := getProjFnForField? env n f | throwError "no projection for {f}"
          let projInfo ← getConstInfo projFn
          let projTy ← instantiateForall
            (projInfo.type.instantiateLevelParams projInfo.levelParams (ci.levelParams.map mkLevelParam)) ps
          -- only the structure itself is bound: a field of function type (a fact of a
          -- situation) keeps its arguments
          let field ← forallBoundedTelescope projTy (some 1) fun _ body => do
            -- proof fields (invariants) are erased
            if ← isProp body then return Option.none
            let names := forallNames body
            let args := if names.any (fun n => n.isAnonymous || n.hasMacroScopes) then []
              else names.toList.map rawName
            pure (some { name := rawName f, ty := ← compileTy body, doc := ← findDocString? env projFn, args : Field })
          out := out ++ field.toList
        return some (.structure out params)
      else
        let mut ctors := []
        for c in ii.ctors do
          let cinfo ← getConstInfo c
          let cty ← instantiateForall
            (cinfo.type.instantiateLevelParams cinfo.levelParams (ci.levelParams.map mkLevelParam)) ps
          let fields ← forallTelescope cty fun xs _ => do
            let mut fields := []
            for x in xs do
              let d ← x.fvarId!.getDecl
              -- the same fields `dataArgs` keeps: explicit, not a type, not a proof
              if (← isProp d.type) || !d.binderInfo.isExplicit || (← isTypeBinder d.type) then
                continue
              fields := fields ++ [{ name := rawName d.userName, ty := ← compileTy d.type : Param }]
            pure fields
          let doc ← findDocString? env c
          ctors := ctors ++ [{ name := fieldName c, doc, fields : Ctor }]
        return some (.enum ctors params)
  | .defnInfo di =>
    lambdaTelescope (← etaExpand di.value) fun xs body => do
    -- Binders Lean leaves anonymous (`x✝` from `| 0, c => …` or `fun _ _ => …`)
    -- share one raw name; give each a distinct one so parameters don't shadow.
    let mut lctx ← getLCtx
    let mut used : List String := []
    for x in xs do
      let base := rawName (← x.fvarId!.getUserName)
      let mut name := base
      let mut k := 1
      while used.contains name do
        name := s!"{base}_{k}"
        k := k + 1
      used := used ++ [name]
      if name != base then lctx := lctx.setUserName x.fvarId! (Name.mkSimple name)
    withLCtx lctx (← getLocalInstances) do
      let mut params := []
      for x in xs do
        let d ← x.fvarId!.getDecl
        -- erased exactly as `dataArgs` erases them at call sites
        if (← isProp d.type) || (← isTypeBinder d.type) || d.binderInfo.isInstImplicit then
          continue
        unless d.binderInfo.isExplicit do
          throwError "implicit parameter {d.userName} of {n} is data; make it explicit"
        params := params ++ [{ name := rawName d.userName, ty := ← compileTy d.type : Param }]
      let ret ← compileTy (← inferType body)
      let recursive ← isRecursiveValue n di.value
      let body ← if recursive then compileRecursiveBody n params else compileExpr body
      return some (.function params ret body)
  | _ => return Option.none

/-- `compileDeclOnly`, together with the recursive helpers the declaration
uses (transitively), each compiled once: `(IR name, constant, IR)`. A helper
outside the IR makes the declaration fail. -/
def compileDeclWithHelpers (n : Name) : MetaM (Option Decl × Array (String × Name × Decl)) := do
  helperRequests.set #[]
  let d ← compileDeclOnly n
  let mut seen : NameSet := {}
  let mut out := #[]
  let mut i := 0
  repeat
    let reqs ← helperRequests.get
    let some r := reqs[i]? | break
    i := i + 1
    if seen.contains (Name.mkSimple r.key) then continue
    seen := seen.insert (Name.mkSimple r.key)
    let decl ← try compileHelper r
      catch ex => throwError "recursive helper {r.key} is outside the IR: {← ex.toMessageData.toString}"
    out := out.push (r.key, r.const, decl)
  return (d, out)

def compileDecl (n : Name) : MetaM (Option Decl) := (·.1) <$> compileDeclWithHelpers n

/-! ## Closed values

Test vectors need their arguments as literal IR. `reduceValue` normalises a
closed term of a first-order type to constructor form, after which
`compileExpr` produces literals. Constructor applications are descended;
projections and non-recursive helpers (a test's world, Lean's generated parent
projections) are unfolded structurally (`ctorApp?`), so a field read of a record
built from other records costs one lookup rather than a weak-head reduction of
the whole record per field; `whnf` is the fallback for anything else (`if`,
`match`, library functions). Identical closed subterms are reduced once. -/

private partial def reduceValueCore (cache : IO.Ref (Std.HashMap Lean.Expr Lean.Expr)) (e : Lean.Expr) :
    MetaM Lean.Expr := do
  if let some r := (← cache.get).get? e then return r
  let r ← go e
  cache.modify (·.insert e r)
  return r
where
  go (e : Lean.Expr) : MetaM Lean.Expr := do
    let ty ← whnfR (← inferType e)
    if ty.isConstOf ``Rat then return e
    let e ← match ← ctorApp? e with
      | some c => pure c
      | none => whnf e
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
          out := out.set! i (← reduceValueCore cache args[i]!)
        return mkAppN e.getAppFn out
      | _ => return e
    | _ => return e

def reduceValue (e : Lean.Expr) : MetaM Lean.Expr := do
  reduceValueCore (← IO.mkRef {}) e

end Horei.IR
