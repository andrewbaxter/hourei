import Lean
import Horei.Attr

/-!
# Checks

* Linter `linter.citationRequired`: in modules under `Law`, every `def`,
  `theorem`, `structure`, `inductive`, `abbrev`, `opaque` and `axiom` must carry
  a `provision` attribute, so nothing enters the corpus without a provision
  behind it.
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
    if (provisionAttr.getParam? env n).isNone then
      logLint linter.citationRequired declId
        m!"`{n}` has no `@[provision \"…\"]` attribute. Every declaration in a Law module must cite the provision it implements."

initialize addLinter citationRequiredLinter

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
