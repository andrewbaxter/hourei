import Lean
import Horei.Attr
import Horei.Vectors

/-!
# Legal history: amendments and views

The corpus holds the law as first encoded (the *base*) and, beside it, one
module per *change set*: the declarations one amending act replaces, adds or
repeals on one enforcement date. A bill is a change set with no date. Git
history plays no part: it tracks the encoding being developed, while change
sets track the law changing.

A *view* is the law with some change sets applied: the base, then every dated
change set up to some date, then optionally bills. Lean binds a definition to
its callees for good, so a view cannot be had by swapping one definition: each
declaration that depends on a changed one is elaborated again, from the source
text it was first written with, against the view's versions of what it uses.
Declarations nothing reaches are shared between views. Every view is therefore
ordinary checked Lean, and its export is derived from that.

## Writing a change set

```
import Law.L356AC0000000059.Art52_61      -- and the previous amendment, if any
open Horei

amendment «令和九年法律第十二号» "509AC0000000012" "2027-04-01" "銀行法等の一部を改正する法律"
instrument "356AC0000000059" "20270401_509AC0000000012" "法律" "銀行法"

namespace «令和九年法律第十二号».«銀行法»
@[provision "52_61_5/1/1/1"]
def «イ_財産的基礎を有しない» (x : «登録申請者») : Prop := …   -- replaces «銀行法».«イ_財産的基礎を有しない»
end «令和九年法律第十二号».«銀行法»

repeal «銀行法».«ロ_体制の整備が行われていない»
end_amendment
```

* The first argument names the change set's namespace. A declaration
  `«改正».«銀行法».«X»` replaces `«銀行法».«X»` if there is one and adds it
  otherwise. Inside that namespace every name means its version in this view.
* The date is the 施行日, or `""` for a bill. An act that takes effect in
  stages is one change set per date.
* `instrument` inside an amendment gives the amended law's new revision.
* Declare replacements in dependency order, as in any Lean file. Unchanged
  declarations in between are rebuilt when something first needs them.
* A dated amendment imports the dated amendment before it, so dated views form
  one line. A bill imports the latest dated amendment.

`in_view «改正»` … `end_view` puts a test file inside a view, to state things
about it. `#build_views` (in the last module of a library) finishes every view
over the declarations no change set module could see, builds the combinations
of bills, and replays the tests under each view.

## How it works

Every declaration command in a corpus module is recorded with its syntax and
scope (`Rec`). A `Build` is one elaboration of a record, identified by the
versions of the dependencies it was elaborated against; the original
elaboration is a build against the base. A view chooses one build per record
in force, and a record is rebuilt exactly when no existing build matches the
versions the view has for its dependencies.
-/

open Lean Elab Command

namespace Horei.History

/-- One recorded command of a corpus module. Names are *logical*: the name a
declaration has in the base, with any change-set namespace removed. -/
structure Rec where
  id : Name
  stx : Syntax
  ns : Name
  openDecls : List OpenDecl
  inst : Option Instrument
  declares : Array Name
  /-- Corpus declarations this command refers to. -/
  uses : Array Name
  /-- From a test module: may stop holding under a view without that being an error. -/
  test : Bool
  /-- The change set it was written in; anonymous for the base. -/
  view : Name
  /-- For an instance: the corpus declarations its type is about. -/
  about : Array Name
  deriving Inhabited

/-- One elaboration of a record. -/
structure Build where
  record : Name
  /-- Namespace prefix of the constants; anonymous for the base. -/
  view : Name
  /-- The dependencies that were not the base's, with the constant used. -/
  against : Array (Name × Name)
  declares : Array Name
  vectors : Array Vector
  deriving Inhabited

structure ChangeSet where
  ns : Name
  id : String
  /-- 施行日 as `YYYY-MM-DD`; empty for a bill or a combination of bills. -/
  date : String
  title : String
  parent : Name
  /-- For a combination: the bills combined. -/
  combines : Array Name := #[]
  /-- Records this change set replaced or repealed in its parent. -/
  supersedes : Array Name := #[]
  revised : Array Instrument := #[]
  deriving Inhabited

structure View where
  ns : Name
  /-- Change sets applied, earliest first. -/
  members : Array Name := #[]
  superseded : NameSet := {}
  /-- Record ↦ build, where it is not the base's own. -/
  chosen : NameMap Build := {}
  /-- Logical name ↦ constant, where it is not the base's own. -/
  current : NameMap Name := {}
  revised : Array Instrument := #[]
  /-- Test records that do not elaborate under this view, with the reason. -/
  failed : NameMap String := {}
  deriving Inhabited

inductive Entry where
  | record (r : Rec)
  | build (b : Build)
  | set (c : ChangeSet)
  | view (v : View)
  | conflict (members : Array Name) (reason : String)
  deriving Inhabited

structure State where
  recs : NameMap Rec := {}
  order : Array Name := #[]
  /-- Constant as first declared ↦ its record. -/
  origin : NameMap Name := {}
  /-- Every logical name some record declares. -/
  known : NameSet := {}
  builds : NameMap (Array Build) := {}
  sets : Array ChangeSet := #[]
  views : NameMap View := {}
  conflicts : Array (Array Name × String) := #[]
  /-- Entries added by this module. -/
  fresh : Array Entry := #[]
  /-- The view the following commands are written in. -/
  inView : Option Name := none
  amending : Bool := false
  counter : Nat := 0
  /-- Constants of this module already attributed to a command. -/
  seen : NameSet := {}
  deriving Inhabited

def State.add (s : State) : Entry → State
  | .record r =>
    { s with
      recs := s.recs.insert r.id r
      order := s.order.push r.id
      origin := r.declares.foldl (fun m n => m.insert (r.view ++ n) r.id) s.origin
      known := r.declares.foldl (fun m n => m.insert n) s.known }
  | .build b => { s with builds := s.builds.insert b.record ((s.builds.getD b.record #[]).push b) }
  | .set c => { s with sets := (s.sets.filter (·.ns != c.ns)).push c }
  | .view v => { s with views := s.views.insert v.ns v }
  | .conflict m r => { s with conflicts := s.conflicts.push (m, r) }

initialize historyExt : PersistentEnvExtension Entry Entry State ←
  registerPersistentEnvExtension {
    mkInitial := pure {}
    addImportedFn := fun ess => pure (ess.foldl (fun s es => es.foldl State.add s) {})
    addEntryFn := fun s e => { s.add e with fresh := s.fresh.push e }
    exportEntriesFn := fun s => s.fresh
  }

def getState : CommandElabM State := return historyExt.getState (← getEnv)
def modifyState (f : State → State) : CommandElabM Unit := modifyEnv (historyExt.modifyState · f)
def addEntry (e : Entry) : CommandElabM Unit := modifyEnv (historyExt.addEntry · e)

/-- The namespaces of all change sets. -/
def State.viewNamespaces (s : State) : Array Name := s.sets.map (·.ns)

/-- Remove a change set's namespace from a constant's name. -/
def State.logical (s : State) (n : Name) : Name :=
  match s.sets.find? (·.ns.isPrefixOf n) with
  | some c => n.replacePrefix c.ns .anonymous
  | none => n

def State.view (s : State) (v : Name) : View := s.views.getD v { ns := v }

/-- The record in force for a logical name under a view. -/
def State.provider (s : State) (v : View) (n : Name) : Option Name := Id.run do
  for c in v.members.reverse do
    if let some r := s.origin.find? (c ++ n) then
      unless v.superseded.contains r do return some r
  match s.origin.find? n with
  | some r => if v.superseded.contains r then none else some r
  | none => none

/-- Is a record part of the law (or its tests) under a view? -/
def State.inForce (_s : State) (v : View) (r : Rec) : Bool :=
  !v.superseded.contains r.id && (r.view.isAnonymous || v.members.contains r.view)

/-- The record's first elaboration. -/
def State.original (s : State) (r : Name) : Option Build := (s.builds.getD r #[])[0]?

/-- The build a view uses for a record, if it has settled on one. -/
def State.buildOf (s : State) (v : View) (r : Rec) : Option Build :=
  match v.chosen.find? r.id with
  | some b => some b
  | none => if r.view.isAnonymous then s.original r.id else none

/-! ## Name resolution inside a view -/

private def setAlias (env : Environment) (a : Name) (target : Option Name) : Environment :=
  aliasExtension.modifyState env fun s =>
    let s : AliasState := { s with map₁ := s.map₁.erase a, map₂ := s.map₂.erase a }
    match target with
    | some t => s.insert a [t]
    | none => s

/-- Point a logical name at a constant in a view. Names built elsewhere (the
base or another view) are reached through a local alias in the view's
namespace, which is never exported. -/
def setCurrent (v : Name) (n : Name) (actual : Option Name) : CommandElabM Unit := do
  modifyState fun s =>
    let view := s.view v
    let current := match actual with
      | some a => if a == n then view.current.erase n else view.current.insert n a
      | none => view.current.erase n
    { s with views := s.views.insert v { view with current } }
  let alias := match actual with
    | some a => if a == v ++ n || a == n then none else some a
    | none => none
  modifyEnv (setAlias · (v ++ n) alias)

/-- Install the aliases of a view built in an imported module. -/
def resume (v : Name) : CommandElabM Unit := do
  let view := (← getState).view v
  for (n, a) in view.current do
    unless a == v ++ n do modifyEnv (setAlias · (v ++ n) (some a))

/-- Logical names that no longer mean their base constant under a view. -/
def State.shadowed (s : State) (v : View) : Array Name := Id.run do
  let mut out := v.current.foldl (fun acc n _ => acc.push n) #[]
  for r in v.superseded do
    if let some old := s.recs.find? r then
      if old.view.isAnonymous then
        for n in old.declares do
          unless v.current.contains n do out := out.push n
  return out

/-- The `open`s under which a command written in logical namespace `ns` with
`opens` reads names as the view has them: each opened namespace is opened in
the view first, then in the base with every shadowed name hidden. -/
def State.viewOpens (s : State) (v : View) (ns : Name) (opens : List OpenDecl) : List OpenDecl := Id.run do
  let shadowed := s.shadowed v
  let hide (q : Name) : List Name :=
    shadowed.toList.filterMap fun n =>
      if q.isPrefixOf n && n != q then some (n.replacePrefix q .anonymous) else none
  let mut out : List OpenDecl := []
  let mut p := ns
  while !p.isAnonymous do
    out := out ++ [.simple p (hide p)]
    p := p.getPrefix
  for o in opens do
    match o with
    | .simple q ex =>
      -- An `open` written inside the view's namespace resolved to the view's copy.
      let q := s.logical q
      out := out ++ [.simple (v.ns ++ q) ex, .simple q (ex ++ hide q)]
    | .explicit id n =>
      out := out ++ [.explicit id ((v.current.find? (s.logical n)).getD n)]
  return out

/-! ## Elaborating and recording -/

private def rawOption : Name := `horei.raw

/-- Constants this module has added since the last call. -/
def takeNewConstants : CommandElabM (Array Name) := do
  let env ← getEnv
  let seen := (← getState).seen
  let new := env.constants.map₂.foldl (init := #[]) fun acc n _ => if seen.contains n then acc else acc.push n
  modifyState fun s => { s with seen := new.foldl (fun m n => m.insert n) s.seen }
  return new

private def rawScope (s : Scope) : Scope :=
  { s with opts := (s.opts.setBool rawOption true).setBool `Elab.async false }

/-- Corpus declarations a command's constants and identifiers refer to. -/
def usesOf (stx : Syntax) (declared : Array Name) (ns : Name) (opens : List OpenDecl) :
    CommandElabM (Array Name) := do
  let env ← getEnv
  let s ← getState
  let opts ← getOptions
  let mut found : NameSet := {}
  for c in declared do
    if let some ci := env.find? c then
      let used := ci.type.getUsedConstants ++ (ci.value?.map (·.getUsedConstants)).getD #[]
      for u in used do found := found.insert (s.logical u)
  let mut idents : Array Name := #[]
  for t in stx.topDown do
    if t.isIdent then idents := idents.push t.getId
  for id in idents do
    for (n, _) in ResolveName.resolveGlobalName env opts ns opens id do
      found := found.insert (s.logical n)
  let own : NameSet := declared.foldl (fun m n => m.insert (s.logical n)) {}
  return found.foldl (init := #[]) fun acc n =>
    if s.known.contains n && !own.contains n then acc.push n else acc

/-- For an instance command, the corpus declarations in its type. -/
def aboutOf (stx : Syntax) (declared : Array Name) : CommandElabM (Array Name) := do
  unless stx.isOfKind ``Parser.Command.declaration && stx[1].isOfKind ``Parser.Command.instance do return #[]
  let env ← getEnv
  let s ← getState
  let mut found : NameSet := {}
  for c in declared do
    if let some ci := env.find? c then
      for u in ci.type.getUsedConstants do
        let l := s.logical u
        if s.known.contains l then found := found.insert l
  return found.foldl (init := #[]) fun acc n => acc.push n

private def isTestModule (m : Name) : Bool := m.components.contains `Tests

/-- Run a recorded command under a view, in the view's namespace. On failure
the environment is left as it was. Messages never reach the log: their
positions belong to another file. -/
def replay (v : Name) (r : Rec) (against : Array (Name × Name)) : CommandElabM (Except String Build) := do
  let s ← getState
  let view := s.view v
  discard takeNewConstants
  let env0 ← getEnv
  let messages0 := (← get).messages
  let vectors0 := (vectorsExt.getState env0).size
  -- The amendment being written has its revisions in `revisingExt` until it ends.
  let live := if s.inView == some v && s.amending then (revisingExt.getState env0).getD #[] else #[]
  let revised := r.inst.map fun i =>
    ((live.find? (·.lawId == i.lawId)).orElse fun _ => view.revised.find? (·.lawId == i.lawId)).getD i
  let previous := currentInstrumentExt.getState env0
  modifyEnv (currentInstrumentExt.setState · revised)
  modify fun st => { st with messages := {} }
  let scope (sc : Scope) : Scope := rawScope
    { sc with currNamespace := v ++ r.ns, openDecls := s.viewOpens view r.ns r.openDecls,
              varDecls := #[], varUIds := #[], levelNames := [], includedVars := [] }
  let thrown ← try
      -- Positions in the syntax are positions in the file it was written in.
      let source := match r.stx.getHeadInfo with
        | .original leading .. => some leading.str
        | _ => none
      let there (ctx : Context) : Context := match source with
        | some text => { ctx with fileMap := FileMap.ofString text }
        | none => ctx
      withReader there (withScope scope (withEnableInfoTree false (elabCommand r.stx)))
      pure none
    catch ex => pure (some (← ex.toMessageData.toString))
  let produced := (← get).messages
  modify fun st => { st with messages := messages0 }
  let mut errors : Array String := thrown.toArray
  for m in produced.toList do
    if m.severity == .error then errors := errors.push (← m.data.toString)
  unless errors.isEmpty do
    -- Keep this module's history state; drop everything the command added.
    let st ← getState
    setEnv (historyExt.modifyState env0 fun _ => st)
    return .error (String.intercalate "\n" errors.toList)
  modifyEnv (currentInstrumentExt.setState · previous)
  let declared ← takeNewConstants
  let vectors := (vectorsExt.getState (← getEnv)).extract vectors0
  return .ok { record := r.id, view := v, against, vectors,
               declares := declared.map (·.replacePrefix v .anonymous) }

/-- Make a view use a build. -/
def choose (v : Name) (b : Build) : CommandElabM Unit := do
  modifyState fun s =>
    let view := s.view v
    let chosen := if b.view.isAnonymous then view.chosen.erase b.record else view.chosen.insert b.record b
    { s with views := s.views.insert v { view with chosen, failed := view.failed.erase b.record } }
  for n in b.declares do setCurrent v n (some (b.view ++ n))

private def cascadeMark : String := "which does not hold under this view"

private def fail (v : Name) (r : Rec) (reason : String) : CommandElabM Unit :=
  modifyState fun s =>
    let view := s.view v
    { s with views := s.views.insert v { view with failed := view.failed.insert r.id reason } }

/-- Bring one record up to date under a view: rebuild what it uses first, then
find or make the build that matches. Returns whether the record now holds; the
reason it does not is left in the view's `failed`. -/
partial def ensure (v : Name) (rid : Name) : StateT (NameMap (Option Bool)) CommandElabM Bool := do
  -- `none` while the record is being worked on: a cycle through it is not followed.
  if let some ok := (← get).find? rid then return ok.getD true
  modify (·.insert rid none)
  let finish (ok : Bool) : StateT (NameMap (Option Bool)) CommandElabM Bool := do
    modify (·.insert rid (some ok)); return ok
  let some r := (← getState).recs.find? rid | return true
  let mut broken : Option Name := none
  for u in r.uses do
    let s ← getState
    if let some p := s.provider (s.view v) u then
      if p != rid then
        unless (← ensure v p) do broken := some u
  if let some u := broken then
    fail v r s!"uses {u}, {cascadeMark}"
    return (← finish false)
  let s ← getState
  let view := s.view v
  let want := (r.uses.filterMap fun u =>
      match view.current.find? u with
      | some a => some (u, a)
      | none => if (s.provider view u).isNone then some (u, Name.anonymous) else none).qsort
    fun a b => a.1.toString < b.1.toString
  if let some b := s.buildOf view r then
    if b.against == want then return (← finish true)
  if let some b := (s.builds.getD rid #[]).find? (·.against == want) then
    choose v b
    return (← finish true)
  if let some (u, _) := want.find? (·.2.isAnonymous) then
    fail v r s!"uses {u}, which this view repeals"
    return (← finish false)
  if let some n := r.declares[0]? then
    if (← getEnv).contains (v ++ n) then
      let changed := want.filter fun (u, a) =>
        !((s.buildOf view r).map (·.against.contains (u, a))).getD false
      let names := String.intercalate ", " (changed.map (·.1.toString)).toList
      fail v r s!"was built before the amendment replaced {names}; declare the replacement earlier, above whatever first needs this"
      return (← finish false)
  match ← replay v r want with
  | .error e =>
    fail v r e
    finish false
  | .ok b =>
    addEntry (.build b)
    choose v b
    modify (·.insert rid (some true))
    -- Instances are found by type, not by name: rebuild the ones about what just changed.
    let s ← getState
    for q in s.order do
      if let some qr := s.recs.find? q then
        if s.inForce (s.view v) qr && qr.about.any r.declares.contains then
          -- Not while something it uses is still being rebuilt: that rebuild reaches it.
          let busy := (← get)
          let waiting := qr.uses.any fun u =>
            match s.provider (s.view v) u with
            | some p => (busy.find? p) == some none
            | none => false
          unless waiting do discard (ensure v q)
    finish true

/-- Bring every record in force up to date. Returns the records that failed. -/
def ensureAll (v : Name) (tests : Bool) : CommandElabM (Array (Rec × String)) := do
  modifyState fun s => { s with views := s.views.insert v { s.view v with failed := {} } }
  let s ← getState
  let mut memo : NameMap (Option Bool) := {}
  for rid in s.order do
    let s ← getState
    let some r := s.recs.find? rid | continue
    unless s.inForce (s.view v) r do continue
    if r.test && !tests then continue
    let (_, m) ← (ensure v rid).run memo
    memo := m
  let s ← getState
  let view := s.view v
  return view.failed.foldl (init := #[]) fun acc rid reason =>
    match s.recs.find? rid with
    | some r => if r.test && !tests then acc else acc.push (r, reason)
    | none => acc

/-- A short label for a record in messages. -/
def Rec.label (r : Rec) : String :=
  match r.declares[0]? with
  | some n => s!"{n}"
  | none => ((r.stx.reprint.getD "").trimAscii.toString.take 80).toString

/-- Constants a view uses must be the view's own: a declaration still bound to
a constant the view replaced means name resolution went past the view. -/
def staleUses (v : Name) : CommandElabM (Array String) := do
  let s ← getState
  let env ← getEnv
  let view := s.view v
  let mut out := #[]
  for (rid, b) in view.chosen do
    unless b.view == v do continue
    let some r := s.recs.find? rid | continue
    for n in b.declares do
      let some ci := env.find? (b.view ++ n) | continue
      let used := ci.type.getUsedConstants ++ (ci.value?.map (·.getUsedConstants)).getD #[]
      for u in used do
        let l := s.logical u
        unless s.known.contains l do continue
        let expected := match view.current.find? l with
          | some a => some a
          | none => if (s.provider view l).isSome then some l else none
        unless expected == some u do
          let m := s!"{r.label} still uses {u}, which is not part of this view"
          unless out.contains m do out := out.push m
  return out

/-- Elaborate a declaration command as written, and record it. -/
def elabAndRecord (stx : Syntax) : CommandElabM Unit := do
  let s ← getState
  let scope ← getScope
  let env ← getEnv
  let module := env.mainModule
  let ns := scope.currNamespace
  discard takeNewConstants
  let vectors0 := (vectorsExt.getState env).size
  let id := module ++ Name.mkNum .anonymous s.counter
  modifyState fun s => { s with counter := s.counter + 1 }
  match s.inView with
  | none =>
    if s.viewNamespaces.any (·.isPrefixOf ns) then
      throwError "this namespace belongs to a change set; write `in_view` or `amendment` first"
    let errorsBefore := (← get).messages.hasErrors
    withScope rawScope (elabCommand stx)
    if !errorsBefore && (← get).messages.hasErrors then return
    let declared ← takeNewConstants
    let uses ← usesOf stx declared ns scope.openDecls
    let about ← aboutOf stx declared
    let vectors := (vectorsExt.getState (← getEnv)).extract vectors0
    addEntry (.record {
      id, stx, ns, uses
      openDecls := scope.openDecls
      declares := declared
      inst := currentInstrumentExt.getState env
      test := isTestModule module
      view := .anonymous
      about })
    addEntry (.build { record := id, view := .anonymous, against := #[], declares := declared, vectors })
  | some v =>
    unless v.isPrefixOf ns do
      throwError "declarations here must be inside `namespace {v}.…`: this file is written in that view"
    let logicalNs := ns.replacePrefix v .anonymous
    -- Bring what the command refers to up to date before it is elaborated.
    let opens := s.viewOpens (s.view v) logicalNs scope.openDecls
    let mut memo : NameMap (Option Bool) := {}
    let mentioned ← usesOf stx #[] ns opens
    -- Not what the command itself declares: that is about to be replaced, not used.
    let declaring := (stx.find? (·.isOfKind ``Parser.Command.declId)).map fun d => logicalNs ++ d[0].getId
    for u in mentioned do
      if some u == declaring then continue
      let s ← getState
      if let some p := s.provider (s.view v) u then
        let (_, m) ← (ensure v p).run memo
        memo := m
    let s ← getState
    for (p, reason) in (s.view v).failed do
      if let some r := s.recs.find? p then
        if !r.test && s.inForce (s.view v) r then
          logError m!"{v}: {r.label} could not be rebuilt for this view:\n{reason}"
    let s ← getState
    let view := s.view v
    let opens := s.viewOpens view logicalNs scope.openDecls
    let errorsBefore := (← get).messages.hasErrors
    withScope (fun sc => rawScope { sc with openDecls := opens }) (elabCommand stx)
    if !errorsBefore && (← get).messages.hasErrors then return
    let declared ← takeNewConstants
    let declares := declared.map (·.replacePrefix v .anonymous)
    let uses ← usesOf stx declared ns opens
    let about ← aboutOf stx declared
    let vectors := (vectorsExt.getState (← getEnv)).extract vectors0
    -- What this replaces stops being part of the view.
    let mut superseded : Array Name := #[]
    for n in declares do
      if let some p := s.provider view n then
        unless superseded.contains p do superseded := superseded.push p
    unless superseded.isEmpty || s.amending do
      throwError "{declares} is already declared; only an amendment can replace a declaration"
    for p in superseded do
      if let some old := s.recs.find? p then
        for n in old.declares do setCurrent v n none
    modifyState fun s =>
      let view := s.view v
      let view := { view with
        superseded := superseded.foldl (fun m p => m.insert p) view.superseded
        chosen := superseded.foldl (fun m p => m.erase p) view.chosen }
      { s with
        views := s.views.insert v view
        sets := s.sets.map fun c => if c.ns == v && s.amending then { c with supersedes := c.supersedes ++ superseded } else c }
    let s ← getState
    let against := (uses.filterMap fun u => ((s.view v).current.find? u).map (u, ·)).qsort
      fun a b => a.1.toString < b.1.toString
    addEntry (.record {
      id, stx, declares, uses
      ns := logicalNs
      openDecls := scope.openDecls
      inst := currentInstrumentExt.getState env
      test := isTestModule module
      view := v
      about })
    let b : Build := { record := id, view := v, against, declares, vectors }
    addEntry (.build b)
    choose v b

private def intercept : CommandElab := fun stx => do
  if (← getScope).opts.getBool rawOption then throwUnsupportedSyntax
  if (← getEnv).mainModule.getRoot == `Horei then throwUnsupportedSyntax
  elabAndRecord stx

@[command_elab Lean.Parser.Command.declaration] def interceptDeclaration : CommandElab := intercept
@[command_elab Lean.Parser.Command.mutual] def interceptMutual : CommandElab := intercept
@[command_elab Horei.vectorCmd] unsafe def interceptVector : CommandElab := fun stx => do
  if (← getScope).opts.getBool rawOption || (← getEnv).mainModule.getRoot == `Horei then elabVector stx
  else elabAndRecord stx

/-! ## Commands -/

private def validDate (d : String) : Bool :=
  let cs := d.toList
  cs.length == 10 && (cs.zipIdx.all fun (c, i) => if i == 4 || i == 7 then c == '-' else c.isDigit)

/-- The latest dated change set in scope: the head of enacted law. -/
def State.head (s : State) : Name :=
  let dated := s.sets.filter (!·.date.isEmpty)
  (dated.foldl (init := (none : Option ChangeSet)) fun best c =>
    match best with
    | some b => if c.date >= b.date then some c else some b
    | none => some c).map (·.ns) |>.getD .anonymous

syntax (name := amendmentCmd) "amendment " ident str str str : command
syntax (name := endAmendmentCmd) "end_amendment" : command
syntax (name := repealCmd) "repeal " ident : command
syntax (name := inViewCmd) "in_view " ident : command
syntax (name := endViewCmd) "end_view" : command
syntax (name := buildViewsCmd) "#build_views" : command

/-- Write the view (and its change set) into this module's export. -/
private def saveView (v : Name) : CommandElabM Unit := do
  let s ← getState
  if let some c := s.sets.find? (·.ns == v) then addEntry (.set c)
  addEntry (.view (s.view v))

@[command_elab amendmentCmd] def elabAmendment : CommandElab := fun stx => do
  match stx with
  | `(amendment $ns:ident $id:str $date:str $title:str) =>
    let s ← getState
    if s.inView.isSome then throwError "already inside a view; close it with `end_amendment` or `end_view` first"
    let v := ns.getId
    if s.sets.any (·.ns == v) then throwErrorAt ns "a change set named {v} already exists"
    let d := date.getString
    unless d.isEmpty || validDate d do
      throwErrorAt date "the 施行日 is written YYYY-MM-DD; leave it empty for a bill"
    let parent := s.head
    if let some p := s.sets.find? (·.ns == parent) then
      if !d.isEmpty && d < p.date then
        throwErrorAt date "{p.ns} takes effect on {p.date}, after this; an amendment imports only earlier ones, and later ones import it"
    let base := s.view parent
    let view : View := { base with ns := v, members := base.members.push v }
    let set : ChangeSet := { ns := v, id := id.getString, date := d, title := title.getString, parent }
    modifyState fun s =>
      { s with sets := s.sets.push set, views := s.views.insert v view, inView := some v, amending := true }
    modifyEnv (revisingExt.setState · (some #[]))
    resume v
  | _ => throwUnsupportedSyntax

@[command_elab repealCmd] def elabRepeal : CommandElab := fun stx => do
  match stx with
  | `(repeal $n:ident) =>
    let s ← getState
    let some v := s.inView | throwError "`repeal` belongs inside an amendment"
    unless s.amending do throwError "`repeal` belongs inside an amendment"
    let some p := s.provider (s.view v) n.getId
      | throwErrorAt n "{n.getId} is not a declaration of this view; write its full name, as in the base"
    let some old := s.recs.find? p | return
    -- Instances about a repealed declaration go with it.
    let mut gone := #[p]
    for q in s.order do
      if let some qr := s.recs.find? q then
        if s.inForce (s.view v) qr && qr.about.any old.declares.contains then gone := gone.push q
    for g in gone do
      if let some r := s.recs.find? g then
        for d in r.declares do setCurrent v d none
    modifyState fun s =>
      let view := s.view v
      { s with
        views := s.views.insert v { view with
          superseded := gone.foldl (fun m g => m.insert g) view.superseded
          chosen := gone.foldl (fun m g => m.erase g) view.chosen }
        sets := s.sets.map fun c => if c.ns == v then { c with supersedes := c.supersedes ++ gone } else c }
  | _ => throwUnsupportedSyntax

private def describe (n : Name) : String := if n.isAnonymous then "the law as first encoded" else n.toString

private def reportLaw (v : Name) (failed : Array (Rec × String)) : CommandElabM Bool := do
  let law := failed.filter (!·.1.test)
  -- A declaration that fails only because one it uses failed adds nothing.
  let roots := law.filter fun (_, reason) => !reason.endsWith cascadeMark
  for (r, reason) in (if roots.isEmpty then law else roots) do
    logError m!"{v}: {r.label} does not elaborate under this view:\n{reason}"
  return law.isEmpty

@[command_elab endAmendmentCmd] def elabEndAmendment : CommandElab := fun _ => do
  let s ← getState
  let some v := s.inView | throwError "no amendment is open"
  unless s.amending do throwError "no amendment is open; close `in_view` with `end_view`"
  let revised := (revisingExt.getState (← getEnv)).getD #[]
  modifyEnv (revisingExt.setState · none)
  modifyEnv (currentInstrumentExt.setState · none)
  let failed ← ensureAll v (tests := true)
  discard (reportLaw v failed)
  for m in ← staleUses v do logError m!"{v}: {m}"
  modifyState fun s =>
    let view := s.view v
    let kept := view.revised.filter fun i => !revised.any (·.lawId == i.lawId)
    { s with
      sets := s.sets.map fun c => if c.ns == v then { c with revised } else c
      views := s.views.insert v { view with revised := kept ++ revised } }
  saveView v
  modifyState fun s => { s with inView := none, amending := false }

@[command_elab inViewCmd] def elabInView : CommandElab := fun stx => do
  match stx with
  | `(in_view $ns:ident) =>
    let s ← getState
    if s.inView.isSome then throwError "already inside a view; close it with `end_amendment` or `end_view` first"
    unless s.sets.any (·.ns == ns.getId) do throwErrorAt ns "no change set named {ns.getId} is imported"
    modifyState fun s => { s with inView := some ns.getId, amending := false }
    resume ns.getId
  | _ => throwUnsupportedSyntax

@[command_elab endViewCmd] def elabEndView : CommandElab := fun _ => do
  let s ← getState
  let some v := s.inView | throwError "no view is open"
  if s.amending then throwError "an amendment is open; close it with `end_amendment`"
  saveView v
  modifyState fun s => { s with inView := none }

/-- Instruments as a view has them: revised laws at their new revision. -/
def State.instruments (_s : State) (v : View) (base : Array Instrument) : Array Instrument :=
  let replaced := base.map fun i => (v.revised.find? (·.lawId == i.lawId)).getD i
  v.revised.foldl (init := replaced) fun acc i => if acc.any (·.lawId == i.lawId) then acc else acc.push i

private def combinationName (members : Array ChangeSet) : Name :=
  Name.mkSimple (String.intercalate "+" (members.map (·.ns.toString (escape := false))).toList)

/-- Build the view of several bills together, on the head of enacted law. A
combination that cannot be built is recorded as a conflict, not an error:
bills contradicting each other is a fact about the bills. -/
def combine (members : Array ChangeSet) : CommandElabM Unit := do
  let s ← getState
  let v := combinationName members
  let names := members.map (·.ns)
  if s.sets.any (·.ns == v) || s.conflicts.any (·.1 == names) then return
  let head := s.head
  let mut view : View := { s.view head with ns := v }
  let mut clash : Option String := none
  for c in members do
    view := { view with members := view.members.push c.ns }
    for p in c.supersedes do
      if view.superseded.contains p && clash.isNone then
        clash := some s!"more than one of these replaces {((s.recs.find? p).map (·.label)).getD ""}"
      view := { view with superseded := view.superseded.insert p, chosen := view.chosen.erase p }
    view := { view with revised := (view.revised.filter fun i => !c.revised.any (·.lawId == i.lawId)) ++ c.revised }
  if let some reason := clash then
    addEntry (.conflict names reason)
    return
  let set : ChangeSet := { ns := v, id := String.intercalate "+" (members.map (·.id)).toList, date := "",
                           title := String.intercalate "、" (members.map (·.title)).toList,
                           parent := head, combines := names }
  modifyState fun s => { s with sets := s.sets.push set, views := s.views.insert v view }
  resume v
  -- Names the bills replaced no longer mean the head's constants.
  for c in members do
    for p in c.supersedes do
      if let some old := s.recs.find? p then
        for n in old.declares do setCurrent v n none
  let failed := (← ensureAll v (tests := false)).filter (!·.1.test)
  let stale ← staleUses v
  if failed.isEmpty && stale.isEmpty then
    saveView v
  else
    let reason := String.intercalate "\n" ((failed.map fun (x : Rec × String) => s!"{x.1.label}: {x.2}") ++ stale).toList
    modifyState fun s => { s with sets := s.sets.filter (·.ns != v), views := s.views.erase v }
    addEntry (.conflict names reason)

private def subsets (xs : List α) : List (List α) :=
  xs.foldr (fun x acc => acc ++ acc.map (x :: ·)) [[]]

@[command_elab buildViewsCmd] def elabBuildViews : CommandElab := fun _ => do
  let s ← getState
  if s.inView.isSome then throwError "close the open view first"
  -- Dated change sets form one line; bills sit on its end.
  let dated := (s.sets.filter (!·.date.isEmpty)).qsort fun a b => a.date < b.date
  let mut previous := Name.anonymous
  for c in dated do
    unless c.parent == previous do
      logError m!"{c.ns} ({c.date}) is built on {describe c.parent}, but what precedes it is {describe previous}: import that amendment's module"
    previous := c.ns
  let bills := s.sets.filter fun c => c.date.isEmpty && c.combines.isEmpty
  for c in bills do
    unless c.parent == previous do
      logError m!"the bill {c.ns} is built on {describe c.parent}, but enacted law now ends at {describe previous}: import that amendment's module"
  -- Every combination of a few bills, pairs only once there are many.
  let groups := if bills.size <= 4 then subsets bills.toList else
    bills.toList.flatMap fun a => (bills.toList.filter fun b => a.ns.toString < b.ns.toString).map fun b => [a, b]
  for g in (groups.filter (·.length >= 2)).toArray.qsort (fun a b => a.length < b.length) do
    combine g.toArray
  let mut broken := 0
  let mut rebuilt := 0
  for c in (← getState).sets do
    let before := ((← getState).builds.foldl (fun n _ bs => n + bs.size) 0)
    resume c.ns
    let failed ← ensureAll c.ns (tests := true)
    discard (reportLaw c.ns failed)
    for m in ← staleUses c.ns do logError m!"{c.ns}: {m}"
    broken := broken + (failed.filter (·.1.test)).size
    rebuilt := rebuilt + ((← getState).builds.foldl (fun n _ bs => n + bs.size) 0) - before
    saveView c.ns
  let s ← getState
  logInfo m!"#build_views: {s.sets.size} views, {s.conflicts.size} conflicting combinations, {rebuilt} declarations rebuilt, {broken} tests that do not hold under some view"

end Horei.History
