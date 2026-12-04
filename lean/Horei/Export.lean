import Lean
import Horei.Attr

/-!
# Export

`#export_corpus "path.json"` writes everything downstream tools need: the registered
instruments, and for every annotated constant its citation, term record, type,
docstring, module, declaration kind, and the annotated constants it depends on
(through its type and its body). This file is the contract between the Lean
corpus and the explorer, the forms, and the agent dashboard.
-/

open Lean Elab Command Meta

namespace Horei

structure DeclExport where
  name : String
  module : String
  provision : Option Provision
  term : Option Term
  type : String
  doc : Option String
  /-- Annotated constants this one uses, sorted. -/
  deps : Array String
  /-- def, theorem, inductive, ctor, … -/
  kind : String
  deriving Lean.ToJson, Lean.FromJson

structure Export where
  instruments : Array Instrument
  decls : Array DeclExport
  deriving Lean.ToJson, Lean.FromJson

private def kindOf : ConstantInfo → String
  | .defnInfo _ => "def"
  | .thmInfo _ => "theorem"
  | .inductInfo _ => "inductive"
  | .ctorInfo _ => "ctor"
  | .recInfo _ => "rec"
  | .axiomInfo _ => "axiom"
  | .opaqueInfo _ => "opaque"
  | .quotInfo _ => "quot"

def buildExport : CommandElabM Export := do
  let env ← getEnv
  let consts := annotatedConstants env
  let annotated : NameSet := consts.foldl (init := {}) fun s (n, _, _) => s.insert n
  let mut decls : Array DeclExport := #[]
  for (n, p, t) in consts do
    let some ci := env.find? n | continue
    let used := ci.type.getUsedConstants ++ (ci.value?.map (·.getUsedConstants)).getD #[]
    let deps := used.foldl (init := (#[] : Array Name)) fun acc d =>
      if d != n && annotated.contains d && !acc.contains d then acc.push d else acc
    let ty ← liftTermElabM do
      let fmt ← ppExpr ci.type
      pure fmt.pretty
    let doc ← findDocString? env n
    let modName := match env.getModuleIdxFor? n with
      | some idx => env.header.moduleNames[idx.toNat]!.toString
      | none => env.mainModule.toString
    decls := decls.push {
      name := n.toString, module := modName, provision := p, term := t, type := ty,
      doc, deps := (deps.map (·.toString)).qsort (· < ·), kind := kindOf ci }
  return { instruments := registeredInstruments env,
           decls := decls.qsort (fun a b => a.name < b.name) }

syntax (name := exportCmd) "#export_corpus " str : command

@[command_elab exportCmd] def elabExport : CommandElab := fun stx => do
  match stx with
  | `(#export_corpus $path:str) =>
    let out ← buildExport
    IO.FS.writeFile path.getString (toJson out).pretty
    logInfo m!"#export_corpus: wrote {out.decls.size} declarations, {out.instruments.size} instruments to {path.getString}"
  | _ => throwUnsupportedSyntax

end Horei
