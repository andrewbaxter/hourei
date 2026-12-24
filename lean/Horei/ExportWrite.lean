import Std.Data.HashMap
import Horei.Export

/-!
# Writing the export

`#export_corpus "path.json"` builds the export (`Horei.Export`) and writes it as
compact JSON, one array element at a time, so the whole corpus is never held as
a single JSON tree or string.

Vectors carry whole test situations, and many vectors (and every view that
repeats them) share most of one, and some function bodies repeat the same
subexpressions millions of times, so both are hash-consed: every
subexpression of a vector's arguments or result, or of a declaration's
function body (in `decls` and in views' `decls`), whose JSON is at least
`sharedMinBytes` long and that occurs more than once is written once, in the
top-level `values` array, and referred to as `{"ref": n}` wherever it occurs.
An entry of `values` may itself refer to earlier entries, never to later ones.
Version 5 readers resolve `{"ref": n}` wherever an IR expression may occur,
so sharing declaration bodies needed no new version: no reader that resolved
only vectors' references was ever released.

This module is imported only by the modules that export, so changing how the
export is written does not rebuild the corpus.
-/

open Lean Elab Command

namespace Horei.ExportWrite

/-- Subexpressions whose JSON is shorter than this are written where they occur. -/
def sharedMinBytes : Nat := 48

/-- Distinct subexpressions seen so far, each as JSON whose own large
subexpressions are placeholders (`placeholder`) for earlier entries. -/
structure Table where
  index : Std.HashMap String Nat := {}
  nodes : Array Json := #[]

/-- Stands for entry `n` of the table while vectors are being hash-consed; a
variable name never starts with NUL. -/
def placeholder (n : Nat) : IR.Expr := .var ("\x00" ++ toString n)

def placeholderId? (j : Json) : Option Nat := do
  let .str s ← (j.getObjVal? "var" >>= (·.getObjVal? "name")).toOption | none
  unless s.startsWith "\x00" do none
  (s.drop 1).toString.toNat?

/-- Rebuilds an expression with each immediate subexpression replaced by `f` of it. -/
def mapChildren [Monad m] (f : IR.Expr → m IR.Expr) : IR.Expr → m IR.Expr
  | e@(.var _) | e@(.boolLit _) | e@(.natLit _) | e@(.intLit _) | e@(.ratLit _ _)
  | e@(.date _ _ _) | e@.none => pure e
  | .proj t fld => return .proj (← f t) fld
  | .ite c t e => return .ite (← f c) (← f t) (← f e)
  | .and a b => return .and (← f a) (← f b)
  | .or a b => return .or (← f a) (← f b)
  | .not a => return .not (← f a)
  | .neg a => return .neg (← f a)
  | .implies a b => return .implies (← f a) (← f b)
  | .iff a b => return .iff (← f a) (← f b)
  | .eq a b => return .eq (← f a) (← f b)
  | .lt a b => return .lt (← f a) (← f b)
  | .le a b => return .le (← f a) (← f b)
  | .add a b => return .add (← f a) (← f b)
  | .sub a b => return .sub (← f a) (← f b)
  | .mul a b => return .mul (← f a) (← f b)
  | .div a b => return .div (← f a) (← f b)
  | .mod a b => return .mod (← f a) (← f b)
  | .pow a b => return .pow (← f a) (← f b)
  | .min a b => return .min (← f a) (← f b)
  | .max a b => return .max (← f a) (← f b)
  | .call fn args => return .call fn (← args.mapM f)
  | .exists v o b => return .exists v (← f o) (← f b)
  | .forall v o b => return .forall v (← f o) (← f b)
  | .map v o b => return .map v (← f o) (← f b)
  | .filter v o b => return .filter v (← f o) (← f b)
  | .fold a v i o b => return .fold a v (← f i) (← f o) (← f b)
  | .optionBind v x b => return .optionBind v (← f x) (← f b)
  | .cases ts arms => return .cases (← ts.mapM f) (← arms.mapM fun (ps, b) => return (ps, ← f b))
  | .ctor ty n args => return .ctor ty n (← args.mapM f)
  | .some x => return .some (← f x)
  | .list xs => return .list (← xs.mapM f)
  | .cons h t => return .cons (← f h) (← f t)
  | .record ty fs => return .record ty (← fs.mapM fun (n, x) => return (n, ← f x))
  | .lam ps b => return .lam ps (← f b)
  | .app fn args => return .app (← f fn) (← args.mapM f)

/-- The expression with its large subexpressions (itself included) entered in
the table and replaced by placeholders. -/
partial def intern (e : IR.Expr) : StateM Table IR.Expr := do
  let e ← mapChildren intern e
  let j := toJson e
  let key := j.compress
  if key.utf8ByteSize < sharedMinBytes then return e
  if let some n := (← get).index[key]? then return placeholder n
  -- `modifyGet` keeps the table unshared, so it grows in place
  modifyGet fun t =>
    (placeholder t.nodes.size, { index := t.index.insert key t.nodes.size, nodes := t.nodes.push j })

def internVector (v : Vector) : StateM Table Vector :=
  return { v with args := ← v.args.mapM intern, expected := ← intern v.expected }

def internDecl (d : DeclExport) : StateM Table DeclExport :=
  match d.ir with
  | some (.function ps ret body) => return { d with ir := some (.function ps ret (← intern body)) }
  | _ => return d

partial def placeholders (j : Json) (out : Array Nat) : Array Nat :=
  match placeholderId? j with
  | some n => out.push n
  | none =>
    match j with
    | .arr xs => xs.foldl (fun out x => placeholders x out) out
    | .obj kvs => kvs.foldl (fun out _ v => placeholders v out) out
    | _ => out

/-- Replaces placeholders: an entry used more than once becomes `{"ref": k}`
(`ids` gives `k`), one used once is written in place. -/
partial def resolve (nodes : Array Json) (ids : Array (Option Nat)) (j : Json) : Json :=
  match placeholderId? j with
  | some n =>
    match ids[n]! with
    | some k => Json.mkObj [("ref", toJson k)]
    | none => resolve nodes ids nodes[n]!
  | none =>
    match j with
    | .arr xs => .arr (xs.map (resolve nodes ids))
    | .obj kvs => .obj (kvs.foldl (init := {}) fun m k v => m.insert k (resolve nodes ids v))
    | j => j

/-- Writes `out` with its vectors' values and declarations' bodies hash-consed. Returns the number of shared values. -/
def writeExport (path : String) (out : Export) : IO Nat := do
  let (out, table) := (do
      let decls ← out.decls.mapM internDecl
      let vectors ← out.vectors.mapM internVector
      let views ← out.views.mapM fun (v : ViewExport) =>
        return { v with decls := ← v.decls.mapM internDecl, vectors := ← v.vectors.mapM internVector }
      return { out with decls, vectors, views }).run {}
  let nodes := table.nodes
  -- How often each entry is used: by a declaration or vector, or by another entry.
  let mut uses : Array Nat := Array.replicate nodes.size 0
  let count (uses : Array Nat) (j : Json) : Array Nat :=
    (placeholders j #[]).foldl (fun u n => u.modify n (· + 1)) uses
  for j in nodes do
    uses := count uses j
  for d in out.decls do
    uses := count uses (toJson d)
  for v in out.vectors do
    uses := count uses (toJson v)
  for view in out.views do
    for d in view.decls do
      uses := count uses (toJson d)
    for v in view.vectors do
      uses := count uses (toJson v)
  let mut ids : Array (Option Nat) := #[]
  let mut shared := 0
  for u in uses do
    if u > 1 then
      ids := ids.push (some shared)
      shared := shared + 1
    else
      ids := ids.push none
  let h ← IO.FS.Handle.mk path .write
  let array {α} [ToJson α] (key : String) (xs : Array α) : IO Unit := do
    h.putStr ("," ++ (toJson key).compress ++ ":[")
    let mut first := true
    for x in xs do
      if !first then h.putStr ","
      first := false
      h.putStr (resolve nodes ids (toJson x)).compress
    h.putStr "]"
  h.putStr ("{" ++ (toJson "irVersion").compress ++ ":" ++ (toJson out.irVersion).compress)
  -- An entry is written as its own JSON with only its subexpressions resolved.
  let values := (nodes.zip ids).filterMap fun ((j, id) : Json × Option Nat) =>
    id.map fun _ => resolve nodes ids j
  array "values" values
  array "instruments" out.instruments
  array "decls" out.decls
  array "vectors" out.vectors
  array "views" out.views
  array "conflicts" out.conflicts
  h.putStr "}\n"
  h.flush
  return shared

syntax (name := exportCmd) "#export_corpus " str : command

@[command_elab exportCmd] def elabExport : CommandElab := fun stx => do
  match stx with
  | `(#export_corpus $path:str) =>
    let out ← buildExport
    let shared ← writeExport path.getString out
    logInfo m!"#export_corpus: wrote {out.decls.size} declarations, {out.instruments.size} instruments, {out.vectors.size} vectors, {out.views.size} views, {shared} shared values to {path.getString}"
  | _ => throwUnsupportedSyntax

/-!
## One module at a time

`#export_module "path.json" Law.X.Y` writes the part of the export that module
`Law.X.Y` contributes, so a dispatcher can export each module once, cache the
result against the module's build hash, and merge the parts: the module's own
annotated constants (with the helpers their IR calls and the library types),
the instruments registered in its import closure, and the `defines` edges its
declarations add to declarations of *other* modules (a declaration of a
superior instrument calling a subordinate instrument's definition: `fillIns`,
which the merge appends to the target's `defines`). Vectors and views are not
part of a `Law`-only export and are not written.

The file is one JSON object laid out so that it can be merged textually:

```
{"irVersion":5,"module":"Law.X.Y","instruments":[…],"fillIns":[…],"names":[…],"values":[
<value 0>
,<value 1>
],"decls":[
<decl 0>
,<decl 1>
]}
```

`names` lists the declarations' names in the order of `decls` (sorted). Shared
values are hash-consed within the module only; `{"ref": n}` indexes this file's
`values`, so a merge offsets `n` by the number of values written before.
-/

private def kindOf' : ConstantInfo → String
  | .defnInfo _ => "def"
  | .thmInfo _ => "theorem"
  | .inductInfo _ => "inductive"
  | .ctorInfo _ => "ctor"
  | .recInfo _ => "rec"
  | .axiomInfo _ => "axiom"
  | .opaqueInfo _ => "opaque"
  | .quotInfo _ => "quot"

/-- A context entry for `linkDefinitions`: just what it reads of a declaration
of another module (name, kind, provision). -/
private def stub (env : Environment) (n : Name) (p : Option Provision) : Option DeclExport := do
  let ci ← env.find? n
  return { name := n.toString, module := "", provision := p, term := none, type := "", doc := none,
           deps := #[], kind := kindOf' ci, ir := none, irError := none, range := none, source := none }

/-- The declarations module `mod` contributes, sorted by name, and the
`defines` edges they add to other modules' declarations. -/
def buildModuleExport (mod : Name) : CommandElabM (Export × Array DeclExport) := do
  let env ← getEnv
  let h ← History.getState
  let some idx := env.getModuleIdx? mod
    | throwError "#export_module: {mod} is not imported"
  let mine : NameSet := (env.header.moduleData[idx.toNat]!).constNames.foldl (init := {}) (·.insert ·)
  let consts := annotatedConstants env ++
    (IR.libraryTypes.toArray.map fun n => (n, (none : Option Provision), (none : Option Term)))
  let annotated : NameSet := consts.foldl (init := {}) fun s (n, _, _) => s.insert n
  let mut decls : Array DeclExport := #[]
  let mut others : Array DeclExport := #[]
  for (n, p, _) in consts do
    unless h.logical n == n do continue
    if mine.contains n || IR.libraryTypes.contains n then
      if let some (d, hs) ← exportDecl annotated n n then
        decls := hs.foldl (init := decls.push d) fun acc h' =>
          if acc.any (·.name == h'.name) then acc else acc.push h'
    else if let some s := stub env n p then
      others := others.push s
  let sorted := decls.qsort (fun a b => a.name < b.name)
  -- Stubs have no `deps`, so every edge found lands on a target called from this module.
  let linked ← linkDefinitions (sorted ++ others) (sorted ++ others)
  let fillIns := (linked.extract sorted.size linked.size).filter (·.defines.size > 0)
  return ({ instruments := registeredInstruments env, vectors := #[], views := #[], conflicts := #[]
            decls := linked.extract 0 sorted.size }, fillIns)

def writeModuleExport (path : String) (mod : Name) (out : Export) (fillIns : Array DeclExport) : IO Nat := do
  let (decls, table) := (out.decls.mapM internDecl).run {}
  let nodes := table.nodes
  let mut uses : Array Nat := Array.replicate nodes.size 0
  let count (uses : Array Nat) (j : Json) : Array Nat :=
    (placeholders j #[]).foldl (fun u n => u.modify n (· + 1)) uses
  for j in nodes do
    uses := count uses j
  for d in decls do
    uses := count uses (toJson d)
  let mut ids : Array (Option Nat) := #[]
  let mut shared := 0
  for u in uses do
    if u > 1 then
      ids := ids.push (some shared)
      shared := shared + 1
    else
      ids := ids.push none
  let h ← IO.FS.Handle.mk path .write
  let lines (xs : Array Json) : IO Unit := do
    let mut first := true
    for x in xs do
      h.putStr ((if first then "\n" else "\n,") ++ x.compress)
      first := false
    h.putStr "\n"
  h.putStr ("{" ++ (toJson "irVersion").compress ++ ":" ++ (toJson out.irVersion).compress ++
    "," ++ (toJson "module").compress ++ ":" ++ (toJson mod.toString).compress ++
    "," ++ (toJson "instruments").compress ++ ":" ++ (toJson out.instruments).compress ++
    "," ++ (toJson "fillIns").compress ++ ":" ++
      (toJson (fillIns.map fun d => Json.mkObj [("name", toJson d.name), ("defines", toJson d.defines)])).compress ++
    "," ++ (toJson "names").compress ++ ":" ++ (toJson (decls.map (·.name))).compress ++
    "," ++ (toJson "values").compress ++ ":[")
  lines ((nodes.zip ids).filterMap fun ((j, id) : Json × Option Nat) => id.map fun _ => resolve nodes ids j)
  h.putStr ("]," ++ (toJson "decls").compress ++ ":[")
  lines (decls.map fun d => resolve nodes ids (toJson d))
  h.putStr "]}\n"
  h.flush
  return shared

syntax (name := exportModuleCmd) "#export_module " str ident : command

@[command_elab exportModuleCmd] def elabExportModule : CommandElab := fun stx => do
  match stx with
  | `(#export_module $path:str $mod:ident) =>
    let (out, fillIns) ← buildModuleExport mod.getId
    let shared ← writeModuleExport path.getString mod.getId out fillIns
    logInfo m!"#export_module {mod.getId}: wrote {out.decls.size} declarations, {out.instruments.size} instruments, {fillIns.size} fill-in targets, {shared} shared values to {path.getString}"
  | _ => throwUnsupportedSyntax

end Horei.ExportWrite
