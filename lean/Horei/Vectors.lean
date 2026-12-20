import Lean
import Horei.IR

/-!
# Test vectors

`#vector «登録を拒否されない» «基準日» «清廉な法人»` records one concrete case:
the definition, its arguments as literal IR, and the Boolean, numeric, optional,
or other plain value Lean computes. The export carries every vector
so an external interpreter can be checked on exactly the cases authors wrote.
-/

open Lean Meta Elab Command

namespace Horei

structure Vector where
  fn : String
  args : List IR.Expr
  /-- The closed result Lean computes, including non-propositional values. -/
  expected : IR.Expr
  /-- The source text of the case, for reports. -/
  source : String
  deriving Repr, BEq, Inhabited, ToJson, FromJson

initialize vectorsExt : SimplePersistentEnvExtension Vector (Array Vector) ←
  registerSimplePersistentEnvExtension {
    addEntryFn := Array.push
    addImportedFn := fun as => as.flatten }

def registeredVectors (env : Environment) : Array Vector :=
  vectorsExt.getState env

syntax (name := vectorCmd) "#vector " term : command

/-- Evaluate closed numeric subterms with Lean's compiled semantics, then put
its canonical literal back into the expression. This is test-vector
infrastructure only; rule bodies are still lowered without evaluation. -/
unsafe def normalizeClosedNumbers (e : Lean.Expr) : TermElabM Lean.Expr := do
  let e := e.consumeMData
  if !e.hasFVar && !e.hasLooseBVars then
    let ty ← whnfR (← inferType e)
    if ty.isConstOf ``Nat then
      let n ← evalExpr Nat (mkConst ``Nat) e
      return toExpr n
    if ty.isConstOf ``Int then
      let n ← evalExpr Int (mkConst ``Int) e
      return toExpr n
    if ty.isConstOf ``Rat then
      let r ← evalExpr Rat (mkConst ``Rat) e
      return toExpr r
  match e with
  | .app f a => return mkApp (← normalizeClosedNumbers f) (← normalizeClosedNumbers a)
  | .proj s i x => return .proj s i (← normalizeClosedNumbers x)
  | .mdata m x => return .mdata m (← normalizeClosedNumbers x)
  | _ => return e

unsafe def compileVectorValue (e : Lean.Expr) : TermElabM IR.Expr := do
  let e ← normalizeClosedNumbers e
  -- reducing exposes constructors (`some r`) whose numeric arguments are only then closed
  IR.compileExpr (← normalizeClosedNumbers (← IR.reduceValue e))

/-- Registered in `Horei.History`, which records the command before running it. -/
unsafe def elabVector : CommandElab := fun stx => do
  match stx with
  | `(#vector $t:term) =>
    let v ← liftTermElabM do
      let p ← Term.elabTerm t none
      Term.synthesizeSyntheticMVarsNoPostponing
      let p ← instantiateMVars p
      let fn := p.getAppFn
      let .const c _ := fn | throwError "#vector: expected an application of an annotated rule, got {p}"
      unless (provisionAttr.getParam? (← getEnv) c).isSome do
        throwError "#vector: {c} carries no @[provision] attribute"
      let args ← (← IR.dataArgs fn p.getAppArgs).toList.mapM compileVectorValue
      let expected ← if (← inferType p).isProp then
        let inst ← synthInstance (mkApp (mkConst ``Decidable) p)
        let r ← evalExpr Bool (mkConst ``Bool) (mkApp2 (mkConst ``Decidable.decide) p inst)
        pure (.boolLit r)
      else
        compileVectorValue p
      pure { fn := c.toString, args, expected, source := (t.raw.reprint.getD "").trimAscii.toString : Vector }
    modifyEnv (vectorsExt.addEntry · v)
    logInfo m!"#vector: {v.fn} ↦ {repr v.expected}"
  | _ => throwUnsupportedSyntax

end Horei
