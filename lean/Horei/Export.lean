import Lean
import Horei.Attr
import Horei.IR
import Horei.Vectors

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
  /-- Executable form, when the body lies in the IR fragment. -/
  ir : Option IR.Decl
  /-- Why there is no IR, when there is none and the kind would admit one. -/
  irError : Option String
  /-- First and last line of the declaration in `module`'s source file. -/
  range : Option (Nat × Nat)
  /-- The declaration's source text (docstring included), for display. -/
  source : Option String
  deriving Lean.ToJson, Lean.FromJson

structure Export where
  instruments : Array Instrument
  decls : Array DeclExport
  vectors : Array Vector
  deriving Lean.ToJson, Lean.FromJson

/-- Lines `[first, last]` (1-based, inclusive) of a module's source file. -/
def sourceLines (mod : Name) (first last : Nat) : CommandElabM (Option String) := do
  -- Lake exports LEAN_SRC_PATH during builds; the current directory covers
  -- plain `lean` runs from the package root.
  let sp : SearchPath := (← getSrcSearchPath) ++ [⟨"."⟩]
  let some path ← sp.findWithExt "lean" mod | return none
  let contents ← IO.FS.readFile path
  let lines := contents.splitOn "\n"
  return some (String.intercalate "\n" ((lines.drop (first - 1)).take (last - first + 1)))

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
    let mod := match env.getModuleIdxFor? n with
      | some idx => env.header.moduleNames[idx.toNat]!
      | none => env.mainModule
    let (ir, irError) ← liftTermElabM do
      try
        pure (← IR.compileDecl n, none)
      catch ex =>
        pure (none, some (← ex.toMessageData.toString))
    let ranges ← findDeclarationRanges? n
    let range := ranges.map fun r => (r.range.pos.line, r.range.endPos.line)
    let source ← match range with
      | some (a, b) => sourceLines mod a b
      | none => pure none
    decls := decls.push {
      name := n.toString, module := mod.toString, provision := p, term := t, type := ty,
      doc, deps := (deps.map (·.toString)).qsort (· < ·), kind := kindOf ci,
      ir, irError, range, source }
  return { instruments := registeredInstruments env,
           decls := decls.qsort (fun a b => a.name < b.name),
           vectors := registeredVectors env }

syntax (name := exportCmd) "#export_corpus " str : command

@[command_elab exportCmd] def elabExport : CommandElab := fun stx => do
  match stx with
  | `(#export_corpus $path:str) =>
    let out ← buildExport
    IO.FS.writeFile path.getString (toJson out).pretty
    logInfo m!"#export_corpus: wrote {out.decls.size} declarations, {out.instruments.size} instruments, {out.vectors.size} vectors to {path.getString}"
  | _ => throwUnsupportedSyntax

end Horei
