import Lean
import Horei.Attr
import Horei.IR

/-!
# Checks

* Linter `linter.citationRequired`: in modules under `Law`, every `def`,
  `theorem`, `structure`, `inductive`, `abbrev`, `opaque` and `axiom` must carry
  a `provision` attribute, so nothing enters the corpus without a provision
  behind it. The only exception is `@[plumbing "why"]`: a declaration that
  states nothing of the law (wiring, an index, a value domain) says so and why,
  and may then cite nothing — but must not cite a provision or carry a term.
* Linter `linter.irRequired`: a cited `def`, `structure` or `inductive` whose
  body falls outside the IR fragment cannot be evaluated outside Lean; the
  ordinary build rejects it at the declaration instead of only exporting an error.
* `#check_decidable`: every cited `def` returning `Prop` must have a
  `Decidable` instance, or neither `decide` nor the forms can run it. (A
  command rather than a linter because the instance is declared after the
  definition it is for.)
* `#check_axioms`: every annotated constant must depend only on the three standard
  axioms, must not be `unsafe`, and must not be `implemented_by` or `extern`
  overridden. This is the backstop against making something typecheck without
  meaning it, which matters once agents write encodings.
-/

open Lean Elab Command Linter

namespace Horei

register_option linter.citationRequired : Bool := {
  defValue := true
  descr := "require a provision attribute on every declaration in Law.* modules"
}

register_option linter.irRequired : Bool := {
  defValue := true
  descr := "reject a cited definition that does not compile to the Horei IR"
}

/-- Declaration kinds that need a citation. Instances and examples do not. -/
private def needsCitation (declKind : Syntax) : Bool :=
  declKind.isOfKind ``Parser.Command.definition ||
  declKind.isOfKind ``Parser.Command.theorem ||
  declKind.isOfKind ``Parser.Command.structure ||
  declKind.isOfKind ``Parser.Command.inductive ||
  declKind.isOfKind ``Parser.Command.abbrev ||
  declKind.isOfKind ``Parser.Command.opaque ||
  declKind.isOfKind ``Parser.Command.axiom

def citationRequiredLinter : Linter where
  name := `citationRequired
  run := withSetOptionIn fun stx => do
    unless getLinterValue linter.citationRequired (← getLinterOptions) do return
    unless (← getEnv).mainModule.getRoot == `Law do return
    unless stx.isOfKind ``Parser.Command.declaration do return
    let decl := stx[1]
    unless needsCitation decl do return
    let some declId := stx.find? (·.isOfKind ``Parser.Command.declId) | return
    let id := declId[0].getId
    let env ← getEnv
    let resolved := (← resolveGlobalName id).map (·.1) |>.filter fun n => env.contains n
    let n ← match resolved with
      | n :: _ => pure n
      | [] => pure ((← getCurrNamespace) ++ id)
    unless env.contains n do return
    if (plumbingAttr.getParam? env n).isSome then
      if (provisionAttr.getParam? env n).isSome || (termAttr.getParam? env n).isSome then
        logErrorAt declId m!"`{n}` is `plumbing` and also cites a provision or carries a term; plumbing states nothing of the law."
      return
    if (provisionAttr.getParam? env n).isNone then
      logLint linter.citationRequired declId
        m!"`{n}` has no `@[provision \"…\"]` attribute. Every declaration in a Law module must cite the provision it implements."
      return
    let executable := decl.isOfKind ``Parser.Command.definition ||
      decl.isOfKind ``Parser.Command.structure || decl.isOfKind ``Parser.Command.inductive ||
      decl.isOfKind ``Parser.Command.abbrev
    unless executable do return
    if getLinterValue linter.irRequired (← getLinterOptions) then
      let r ← liftTermElabM <| try IR.compileDecl n *> pure none catch ex => pure (some (← ex.toMessageData.toString))
      if let some msg := r then
        logErrorAt declId
          m!"`{n}` does not compile to the IR, so it cannot be evaluated outside Lean: {msg}"

initialize addLinter citationRequiredLinter

register_option linter.shadowedSource : Bool := {
  defValue := true
  descr := "flag a structure-instance source none of whose fields are used, because earlier sources or explicit fields give them all"
}

/-- The structure a source term of a structure instance has, from the info tree of the command. -/
private def sourceStructure? (trees : PersistentArray InfoTree) (src : Syntax) : CommandElabM (Option Name) := do
  let some pos := src.getPos? | return none
  let some tail := src.getTailPos? | return none
  for t in trees do
    let found ← t.collectTermInfoM fun ctx ti => do
      unless ti.stx.getPos? == some pos && ti.stx.getTailPos? == some tail do return none
      let ty ← ctx.runMetaM ti.lctx do
        let ty ← instantiateMVars (← Meta.inferType ti.expr)
        Meta.whnfR ty
      return ty.getAppFn.constName?
    if let n :: _ := found then return some n
  return none

/-- Every structure instance in `stx`, outermost first. -/
private partial def structInsts (stx : Syntax) : Array Syntax :=
  let here := if stx.isOfKind ``Parser.Term.structInst then #[stx] else #[]
  stx.getArgs.foldl (fun acc a => acc ++ structInsts a) here

/-- `{ a, b with f := … }` takes each field from the first of `a`, `b` that has it; a source whose
every field is given by an earlier source or explicitly contributes nothing, which is at best dead and
at worst a merge that silently kept the other value. The lint holds in every module (tests build
worlds this way). -/
def shadowedSourceLinter : Linter where
  name := `shadowedSource
  run := withSetOptionIn fun stx => do
    unless getLinterValue linter.shadowedSource (← getLinterOptions) do return
    let env ← getEnv
    let trees ← getInfoTrees
    for inst in structInsts stx do
      let srcs := if inst[1].getNumArgs == 0 then #[] else inst[1][0].getSepArgs
      if srcs.size < 2 then continue
      -- explicit fields: `f := …`, `f`, `f.g := …` (only the head name matters)
      let mut given : Array Name := #[]
      for f in inst[2][0].getSepArgs do
        let head : Syntax := f[0][0]
        if head.isIdent then given := given.push head.getId.eraseMacroScopes
      let mut seen : Array Name := given
      for src in srcs do
        let some sName ← sourceStructure? trees src | continue
        unless isStructure env sName do continue
        let fields := getStructureFieldsFlattened env sName (includeSubobjectFields := false)
        if fields.isEmpty then continue
        if fields.all seen.contains then
          logLint linter.shadowedSource src
            m!"source `{src}` contributes nothing: every field of `{sName}` is given by an earlier source or explicitly. Drop it, or move it first if its values were meant to win."
        seen := seen ++ fields

initialize addLinter shadowedSourceLinter

/-- The only axioms an encoding may depend on. `Lean.ofReduceBool` (from
`native_decide`) is deliberately absent. -/
def allowedAxioms : List Name := [``propext, ``Classical.choice, ``Quot.sound]

/-- Check one constant; returns a list of problems. -/
def axiomProblems (env : Environment) (n : Name) : CoreM (List String) := do
  let mut problems : List String := []
  let axioms ← collectAxioms n
  for a in axioms do
    unless allowedAxioms.contains a do
      problems := problems ++ [s!"depends on axiom {a}"]
  if let some ci := env.find? n then
    if ci.isUnsafe then problems := problems ++ ["is unsafe"]
  if (Compiler.implementedByAttr.getParam? env n).isSome then
    problems := problems ++ ["has @[implemented_by]"]
  if (externAttr.getParam? env n).isSome then
    problems := problems ++ ["has @[extern]"]
  return problems

/-- Is `n` a proposition-valued definition without a `Decidable` instance? -/
def missingDecidable (n : Name) : TermElabM Bool := do
  let some (.defnInfo di) := (← getEnv).find? n | return false
  Meta.forallTelescope di.type fun xs body => do
    unless body.isProp do return false
    let app := mkAppN (mkConst n (di.levelParams.map .param)) xs
    return (← Meta.synthInstance? (mkApp (mkConst ``Decidable) app)).isNone

syntax (name := checkDecidableCmd) "#check_decidable" : command

@[command_elab checkDecidableCmd] def elabCheckDecidable : CommandElab := fun _ => do
  let env ← getEnv
  let mut bad : Nat := 0
  let mut props : Nat := 0
  for (n, _, _) in annotatedConstants env do
    if ← liftTermElabM (missingDecidable n) then
      bad := bad + 1
      logError m!"#check_decidable: `{n}` is a proposition without a `Decidable` instance; add `instance … : Decidable ({n} …) := by unfold {n}; infer_instance`."
    else if let some (.defnInfo di) := env.find? n then
      if ← liftTermElabM (Meta.forallTelescope di.type fun _ b => pure b.isProp) then props := props + 1
  if bad == 0 then
    logInfo m!"#check_decidable: {props} propositions, all decidable"

syntax (name := checkAxiomsCmd) "#check_axioms" : command

@[command_elab checkAxiomsCmd] def elabCheckAxioms : CommandElab := fun _ => do
  let env ← getEnv
  let consts := annotatedConstants env
  let mut bad := 0
  for (n, _, _) in consts do
    let problems ← liftCoreM (axiomProblems env n)
    unless problems.isEmpty do
      bad := bad + 1
      logError m!"{n}: {String.intercalate "; " problems}"
  if bad == 0 then
    logInfo m!"#check_axioms: {consts.size} annotated constants, all clean"

end Horei
