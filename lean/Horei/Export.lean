import Lean
import Horei.Attr
import Horei.IR
import Horei.Vectors
import Horei.History

/-!
# Export

`#export_corpus "path.json"` writes everything downstream tools need: the registered
instruments, and for every annotated constant its citation, term record, type,
docstring, module, declaration kind, and the annotated constants it depends on
(through its type and its body). Then, for every view built by `Horei.History`
(the law from an amendment's 施行日, with a bill, with several bills), the
declarations that differ from the base, under the names they have in the base.
This file is the contract between the Lean corpus and the explorer, the forms,
and the agent dashboard.
-/

open Lean Elab Command Meta

namespace Horei

structure DeclExport where
  name : String
  module : String
  provision : Option Provision
  term : Option Term
  /-- 準用: the provision this declaration applies, with its 読み替え. -/
  applies : Option Application := none
  /-- The delegated definitions this one supplies: stated with `@[defines]`,
  or found where a superior instrument's declaration calls this one directly. -/
  defines : Array Definition := #[]
  /-- A structure marked `@[party]`: a value of it is one person or organization. -/
  party : Bool := false
  /-- Fields marked `@[aspect …]`: they describe the enclosing party itself. -/
  aspects : Array String := #[]
  /-- A structure marked `@[entity]`: a kind of entity referred to by `Horei.Ref`. -/
  entity : Bool := false
  /-- A structure marked `@[situation]`: its fields are facts about entities. -/
  situation : Bool := false
  /-- For a structure: every structure it extends, transitively (their fields are copied, not its own). -/
  parents : Array String := #[]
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

/-- A test that does not elaborate under a view. -/
structure FailedTest where
  source : String
  reason : String
  deriving Lean.ToJson, Lean.FromJson

/-- The law with some change sets applied, as differences from the base: an
enacted amendment from its 施行日, a bill, or several bills together. Names
are the base's names, so a declaration is the same declaration in every view. -/
structure ViewExport where
  id : String
  /-- The amending act's 法令ID, or whatever identifies the bill. -/
  source : String
  title : String
  /-- 施行日 (`YYYY-MM-DD`); absent for a bill. -/
  date : Option String
  /-- Ids of the change sets applied, earliest first. -/
  members : Array String
  /-- For bills taken together: the bills. -/
  combines : Array String
  /-- Every instrument at the revision this view has it. -/
  instruments : Array Instrument
  /-- Declarations that differ from the base: replaced, added, or rebuilt
  because something they use changed. -/
  decls : Array DeclExport
  /-- Base declarations that are not part of this view. -/
  removed : Array String
  /-- Every vector that holds for this view. -/
  vectors : Array Vector
  failed : Array FailedTest
  deriving Lean.ToJson, Lean.FromJson

/-- Bills that cannot be taken together. -/
structure ConflictExport where
  members : Array String
  reason : String
  deriving Lean.ToJson, Lean.FromJson

structure Export where
  /-- `IR.version`: readers refuse an export newer than they know. -/
  irVersion : Nat := IR.version
  instruments : Array Instrument
  decls : Array DeclExport
  vectors : Array Vector
  views : Array ViewExport
  conflicts : Array ConflictExport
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

/-- A recursive helper's specialisation, exported next to the declarations that
call it (without a citation, like the library types). -/
def helperExport (key : String) (c : Name) (ir : IR.Decl) : CommandElabM DeclExport := do
  let env ← getEnv
  let mod := match env.getModuleIdxFor? c with
    | some idx => env.header.moduleNames[idx.toNat]!
    | none => env.mainModule
  let ty ← liftTermElabM do
    pure (← ppExpr (← getConstInfo c).type).pretty
  return {
    name := key, module := mod.toString, provision := none, term := none, type := ty,
    doc := ← findDocString? env c, deps := #[], kind := "helper", ir := some ir,
    irError := none, range := none, source := none }

/-- Export one annotated constant, with the recursive helpers its IR calls.
`origin` is the constant as it was written: a declaration rebuilt for a view
has its source where the original is. -/
def exportDecl (annotated : NameSet) (n origin : Name) :
    CommandElabM (Option (DeclExport × Array DeclExport)) := do
  let env ← getEnv
  let some ci := env.find? n | return none
  let p := provisionAttr.getParam? env n
  let t := termAttr.getParam? env n
  let used := ci.type.getUsedConstants ++ (ci.value?.map (·.getUsedConstants)).getD #[]
  let deps := used.foldl (init := (#[] : Array Name)) fun acc d =>
    if d != n && annotated.contains d && !acc.contains d then acc.push d else acc
  let ty ← liftTermElabM do
    let fmt ← ppExpr ci.type
    pure fmt.pretty
  let doc ← findDocString? env origin
  let mod := match env.getModuleIdxFor? origin with
    | some idx => env.header.moduleNames[idx.toNat]!
    | none => env.mainModule
  let (ir, irError, helpers) ← liftTermElabM do
    try
      let (ir, helpers) ← IR.compileDeclWithHelpers n
      pure (ir, none, helpers)
    catch ex =>
      pure (none, some (← ex.toMessageData.toString), #[])
  let helpers ← helpers.mapM fun (key, c, ir) => helperExport key c ir
  let parents ← if isStructure env n then pure ((← getAllParentStructures n).map (·.toString)) else pure #[]
  let ranges ← findDeclarationRanges? origin
  let range := ranges.map fun r => (r.range.pos.line, r.range.endPos.line)
  let source ← match range with
    | some (a, b) => sourceLines mod a b
    | none => pure none
  return some ({
    name := n.toString, module := mod.toString, provision := p, term := t,
    applies := appliesAttr.getParam? env n, type := ty,
    defines := (definesAttr.getParam? env n).getD #[],
    party := partyAttr.hasTag env n, aspects := (aspectAttr.getParam? env n).getD #[],
    entity := entityAttr.hasTag env n, situation := situationAttr.hasTag env n,
    parents := parents,
    doc, deps := (deps.map (·.toString)).qsort (· < ·), kind := kindOf ci,
    ir, irError, range, source }, helpers)

/-- Add helpers not yet present (by name). -/
private def addHelpers (decls : Array DeclExport) (helpers : Array DeclExport) : Array DeclExport :=
  helpers.foldl (init := decls) fun acc h =>
    if acc.any (·.name == h.name) then acc else acc.push h

/-- Rank of an instrument kind in the delegation chain: an instrument fills in
what one of a lower rank delegates. Kinds outside the chain have none. -/
private def delegationRank : SourceKind → Option Nat
  | .constitution => some 0
  | .act => some 1
  | .cabinetOrder => some 2
  | .ordinance | .rule => some 3
  | .publicNotice => some 4
  | _ => none

/-- The body of a definition under its leading binders. -/
private partial def lambdaBody : Expr → Expr
  | .lam _ _ b _ => lambdaBody b
  | .mdata _ e => lambdaBody e
  | e => e

/-- Complete the `defines` edges of `decls`, looking declarations up in
`context` (which includes `decls`): check that every stated target exists,
give each its role (a reading when the supplying instrument is guidance or
case law), and add the edge for a fill-in wired directly, where a
declaration of a superior instrument calls a definition of a subordinate
instrument (types it merely mentions do not count). Such a call answers the
caller whole when the caller's body is that call, in part otherwise. -/
def linkDefinitions (decls context : Array DeclExport) : CommandElabM (Array DeclExport) := do
  let env ← getEnv
  let byName : Std.HashMap String DeclExport :=
    context.foldl (init := {}) fun m d => m.insert d.name d
  let instrumentOf (n : String) : Option Instrument :=
    (byName.get? n).bind (·.provision.map (·.instrument))
  -- Direct fill-ins, by the subordinate declaration: (caller, part).
  let mut direct : Std.HashMap String (Array (String × Bool)) := {}
  for a in context do
    let some ia := a.provision.map (·.instrument) | continue
    let some ra := delegationRank ia.kind | continue
    let fillers := a.deps.filter fun b =>
      (byName.get? b).any (·.kind == "def") &&
      match instrumentOf b with
      | some ib => ib.lawId != ia.lawId && (delegationRank ib.kind).any (· > ra)
      | none => false
    -- Whole when the caller's body is nothing but the call (under its binders).
    let head : Option Name := do
      let n ← Syntax.decodeNameLit ("`" ++ a.name)
      let v ← (env.find? n).bind (·.value?)
      (lambdaBody v).getAppFn.constName?
    for b in fillers do
      let whole := head.any (·.toString == b)
      direct := direct.insert b (((direct.get? b).getD #[]).push (a.name, !whole))
  decls.mapM fun d => do
    let role : DefinitionRole := match d.provision.map (·.instrument.kind) with
      | some SourceKind.adminGuidance | some SourceKind.caseLaw => .reading
      | _ => .fillIn
    for t in d.defines do
      let some n := Syntax.decodeNameLit ("`" ++ t.name)
        | throwError "export: {d.name}: defines {t.name}: not a name"
      unless env.contains n do
        throwError "export: {d.name}: defines {t.name}, which does not exist"
    let stated := d.defines.map fun t => { t with role }
    let found := ((direct.get? d.name).getD #[]).filterMap fun (a, part) =>
      if stated.any (·.name == a) then none else some { name := a, part, role : Definition }
    return { d with defines := stated ++ found }

/-- Remove change-set namespaces from every string of a JSON value, so that a
view's declarations carry the names they have in the base. -/
partial def stripPrefixes (prefixes : Array String) : Json → Json
  | .str s => .str (prefixes.foldl (fun s p => s.replace p "") s)
  | .arr xs => .arr (xs.map (stripPrefixes prefixes))
  | .obj kvs => .obj (kvs.foldl (init := {}) fun m k v => m.insert k (stripPrefixes prefixes v))
  | j => j

private def renamed [ToJson α] [FromJson α] (prefixes : Array String) (x : α) : CommandElabM α :=
  match fromJson? (stripPrefixes prefixes (toJson x)) with
  | .ok y => pure y
  | .error e => throwError "export: renaming failed: {e}"

def buildExport : CommandElabM Export := do
  let env ← getEnv
  let h ← History.getState
  let consts := annotatedConstants env ++
    (IR.libraryTypes.toArray.map fun n => (n, (none : Option Provision), (none : Option Term)))
  let annotated : NameSet := consts.foldl (init := {}) fun s (n, _, _) => s.insert n
  -- The base: everything not written in, or rebuilt for, a change set.
  let mut decls : Array DeclExport := #[]
  for (n, _, _) in consts do
    unless h.logical n == n do continue
    if let some (d, hs) ← exportDecl annotated n n then
      decls := addHelpers (decls.push d) hs
  let mut vectors : Array Vector := #[]
  for rid in h.order do
    if let some r := h.recs.find? rid then
      if r.view.isAnonymous then
        if let some b := h.original rid then vectors := vectors ++ b.vectors
  decls ← linkDefinitions decls decls
  let instruments := registeredInstruments env
  let prefixes := h.viewNamespaces.map fun ns => ns.toString ++ "."
  let label (ns : Name) : String := ns.toString (escape := false)
  let mut views : Array ViewExport := #[]
  for c in h.sets do
    let v := h.view c.ns
    let mut changed : Array DeclExport := #[]
    let mut provided : NameSet := {}
    let mut vs : Array Vector := #[]
    for rid in h.order do
      let some r := h.recs.find? rid | continue
      unless h.inForce v r do continue
      if v.failed.contains rid then continue
      let some b := h.buildOf v r | continue
      vs := vs ++ b.vectors
      for n in b.declares do
        provided := provided.insert n
        if b.view.isAnonymous then continue
        unless annotated.contains (b.view ++ n) do continue
        if let some (d, hs) ← exportDecl annotated (b.view ++ n) (r.view ++ n) then
          changed := addHelpers (changed.push d) hs
    let removed := decls.filterMap fun d =>
      if provided.contains d.name.toName || IR.libraryTypes.contains d.name.toName ||
          d.kind == "helper" then none
      else some d.name
    let failed := v.failed.foldl (init := #[]) fun acc rid reason =>
      match h.recs.find? rid with
      | some r => acc.push { source := (r.stx.reprint.getD "").trimAscii.toString, reason : FailedTest }
      | none => acc
    let view : ViewExport := {
      id := label c.ns, source := c.id, title := c.title
      date := if c.date.isEmpty then none else some c.date
      members := v.members.map label
      combines := c.combines.map label
      instruments := h.instruments v instruments
      decls := changed.qsort (fun a b => a.name < b.name)
      removed, vectors := vs
      failed := failed.qsort (fun a b => a.source < b.source) }
    let view ← renamed prefixes view
    let context := view.decls ++ decls.filter fun d => !view.decls.any (·.name == d.name)
    views := views.push { view with decls := ← linkDefinitions view.decls context }
  let conflicts := h.conflicts.map fun (members, reason) =>
    { members := members.map label, reason := prefixes.foldl (fun s p => s.replace p "") reason : ConflictExport }
  return { instruments, vectors, views, conflicts
           decls := decls.qsort (fun a b => a.name < b.name) }

syntax (name := exportCmd) "#export_corpus " str : command

@[command_elab exportCmd] def elabExport : CommandElab := fun stx => do
  match stx with
  | `(#export_corpus $path:str) =>
    let out ← buildExport
    IO.FS.writeFile path.getString (toJson out).pretty
    logInfo m!"#export_corpus: wrote {out.decls.size} declarations, {out.instruments.size} instruments, {out.vectors.size} vectors, {out.views.size} views to {path.getString}"
  | _ => throwUnsupportedSyntax

end Horei
