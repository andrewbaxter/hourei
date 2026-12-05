import Lean
import Horei.IR

/-!
# Test vectors

`#vector «登録を拒否されない» «基準日» «清廉な法人»` records one concrete case:
the rule, its arguments as literal IR, and the truth value Lean computes by
reduction. The export carries every vector so an external interpreter of the IR
can be checked against Lean on exactly the cases the corpus authors wrote.
-/

open Lean Meta Elab Command

namespace Horei

structure Vector where
  fn : String
  args : List IR.Expr
  expected : Bool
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

/-- Registered in `Horei.History`, which records the command before running it. -/
def elabVector : CommandElab := fun stx => do
  match stx with
  | `(#vector $t:term) =>
    let v ← liftTermElabM do
      let p ← Term.elabTerm t (some (mkSort .zero))
      Term.synthesizeSyntheticMVarsNoPostponing
      let p ← instantiateMVars p
      let fn := p.getAppFn
      let .const c _ := fn | throwError "#vector: expected an application of an annotated rule, got {p}"
      unless (provisionAttr.getParam? (← getEnv) c).isSome do
        throwError "#vector: {c} carries no @[provision] attribute"
      let args ← (← IR.explicitArgs c p.getAppArgs).toList.mapM fun a => do
        IR.compileExpr (← IR.reduceValue a)
      let inst ← synthInstance (mkApp (mkConst ``Decidable) p)
      let r ← whnf (mkApp2 (mkConst ``Decidable.decide) p inst)
      let expected ← match r with
        | .const ``Bool.true _ => pure true
        | .const ``Bool.false _ => pure false
        | _ => throwError "#vector: could not decide {p} by reduction (got {r})"
      pure { fn := c.toString, args, expected, source := (t.raw.reprint.getD "").trimAscii.toString : Vector }
    modifyEnv (vectorsExt.addEntry · v)
    logInfo m!"#vector: {v.fn} ↦ {v.expected}"
  | _ => throwUnsupportedSyntax

end Horei
