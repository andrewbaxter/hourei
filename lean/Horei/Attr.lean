import Lean
import Horei.Source

/-!
# Attributes and commands used by law modules

* `instrument "法令ID" "改正ID" "法律" "題名"` — once per file, names the
  instrument the following declarations encode. Recorded persistently (so the
  exporter lists it) and as the current instrument for `provision`. An empty
  改正ID marks an instrument that is not pinned to a snapshot yet: its module
  holds only `status "external"` placeholders for terms other instruments use.
* `@[provision "52_61_5/1/1/3/2"]` — the provision a declaration implements, as
  an e-Gov `Num` path: article / paragraph / item / subitems.
* `@[applies "52_45/5" reading "所属銀行の業務" "外国銀行代理業務"]` — 準用: the
  provision the declaration applies (prefix `"法令ID:"` across laws) and each
  読み替え stated by the applying provision. Used together with `provision`,
  which cites the applying provision.
* `@[term "電子決済等代行業" en "electronic payment intermediary services"]` —
  the source term and translations for a symbol. The term is a span of the
  cited text; wording that is not contiguous is several spans in text order
  (`term "合併" "の認可"`, shown 「合併…の認可」). Reserved key `status` with
  value `"open"` marks an open-textured term, `"delegated"` a delegated one and
  `"external"` a placeholder for a term another, not yet encoded, instrument
  governs. Reserved key `context` names what tells the term apart from another
  with the same wording (`term "会員" context "認定割賦販売協会"`),
  `paraphrase` is retired (a term is a span of the cited text; the lint
  rejects it), and `actor` names the term's
  grammatical subject in the statute when it is not the entity the term is
  asked of (`term "登録を拒否した" actor "内閣総理大臣"`: the applicant is refused).
* `@[party]` on a structure — the person kind (`«民法».«人»`): a `Ref` to it is
  a person or organization, a party of the rules that take one. See
  `Horei.Relation`.
* `@[entity]` on a fieldless structure — a kind of entity (a 調査, a カード等の
  交付等) that situations refer to with `Horei.Ref`. See `Horei.Relation`.
* `@[situation]` on a structure — its fields are facts: functions of entities
  (`Ref K → T`), each asked of the entities a rule holds.
* `@[invariant]` on a `def` — a well-formedness condition of a situation:
  `def «…» (w : S) (p : Ref K) … : Prop`. It states what the facts presuppose
  of one another (a registration is cancelled only after it was made; a
  person is not their own 役員). The forms check it for every entity they
  know of each kind and report a violation instead of a result. It cites the
  provision whose facts it constrains and needs no term.
* `@[defines «銀行法».«X», part «銀行法».«Y»]` — the delegated definitions a
  declaration supplies: it answers «X» whole and «Y» in part (several
  provisions filling one delegation together). Names are not resolved, so a
  政令 or 府令 can name the Act's placeholder it answers even when the Act cannot
  import it (an import cycle); the export checks that each exists. When the
  Act calls the filling declaration directly, no attribute is needed: the
  export records that link the same way.

Everything this library provides is named in English; everything that comes
from a statute is named in Japanese. Lean only accepts ASCII and Greek-like
letters in bare identifiers, so law modules write «guillemet-quoted» Japanese
identifiers. Attribute keywords must be identifier-like (Lean parses the first
keyword of an attribute as a non-reserved symbol), which rules out Japanese
attribute names outright.
-/

open Lean Elab Command

namespace Horei

/-- The instrument currently being encoded, set by `instrument`. Not persisted. -/
initialize currentInstrumentExt : EnvExtension (Option Instrument) ←
  registerEnvExtension (pure none)

/-- Every instrument registered with `instrument`, persisted across imports. -/
initialize instrumentsExt : SimplePersistentEnvExtension Instrument (Array Instrument) ←
  registerSimplePersistentEnvExtension {
    addEntryFn := fun arr l => if arr.contains l then arr else arr.push l
    addImportedFn := fun arrs =>
      arrs.foldl (init := #[]) fun acc a =>
        a.foldl (init := acc) fun acc l => if acc.contains l then acc else acc.push l
  }

/-- Inside an amendment: the revisions it gives the laws it amends. `instrument`
adds to this instead of to the corpus-wide list while it is set. -/
initialize revisingExt : EnvExtension (Option (Array Instrument)) ←
  registerEnvExtension (pure none)

def SourceKind.ofKeyword? (s : String) : Option SourceKind :=
  match s with
  | "憲法" => some .constitution
  | "法律" => some .act
  | "政令" => some .cabinetOrder
  | "府省令" => some .ordinance
  | "規則" => some .rule
  | "告示" => some .publicNotice
  | "条例" => some .localOrdinance
  | "行政指導" => some .adminGuidance
  | "判例" => some .caseLaw
  | _ => none

syntax (name := registerInstrumentCmd) "instrument " str str str (str)? : command

@[command_elab registerInstrumentCmd] def elabRegisterInstrument : CommandElab := fun stx => do
  match stx with
  | `(instrument $id:str $rev:str $kind:str $[$title:str]?) =>
    let some k := SourceKind.ofKeyword? kind.getString
      | throwErrorAt kind "unknown source kind {kind.getString}; expected one of 憲法 法律 政令 府省令 規則 告示 条例 行政指導 判例"
    let inst : Instrument := { kind := k, lawId := id.getString, revisionId := rev.getString,
                               title := (title.map (·.getString)).getD "" }
    modifyEnv fun env =>
      let env := currentInstrumentExt.setState env (some inst)
      match revisingExt.getState env with
      | some revised => revisingExt.setState env (some ((revised.filter (·.lawId != inst.lawId)).push inst))
      | none => instrumentsExt.addEntry env inst
  | _ => throwUnsupportedSyntax

/-- All registered instruments, imported and local. -/
def registeredInstruments (env : Environment) : Array Instrument :=
  let local_ := instrumentsExt.getState env
  (instrumentsExt.getEntries env).foldl (init := local_) fun acc l =>
    if acc.contains l then acc else acc.push l

syntax (name := provision) "provision " str : attr

initialize provisionAttr : ParametricAttribute Provision ←
  registerParametricAttribute {
    name := `provision
    descr := "the provision (article/paragraph/item/subitems, e-Gov Num values) this declaration implements"
    getParam := fun _ stx => do
      match stx with
      | `(attr| provision $path:str) =>
        let some inst := currentInstrumentExt.getState (← getEnv)
          | throwError "provision: no current instrument; put `instrument \"法令ID\" \"改正ID\" \"法律\"` at the top of the file"
        match Provision.parsePath inst path.getString with
        | .ok p => pure p
        | .error e => throwErrorAt path "provision: {e}"
      | _ => throwError "unexpected provision attribute syntax"
  }

syntax (name := term) "term " str+ (ident str)* : attr

initialize termAttr : ParametricAttribute Term ←
  registerParametricAttribute {
    name := `term
    descr := "source term, translations by locale, and term status (status \"open\" | \"delegated\" | \"external\" | \"defined\")"
    getParam := fun _ stx => do
      match stx with
      | `(attr| term $[$srcs:str]* $[$keys:ident $vals:str]*) =>
        let parts := srcs.toList.map (·.getString)
        let mut t : Term := { source := "…".intercalate parts, spans := if parts.length > 1 then parts else [] }
        for k in keys, v in vals do
          if k.getId == `context then
            t := { t with context := some v.getString }
          else if k.getId == `paraphrase then
            t := { t with paraphrase := some v.getString }
          else if k.getId == `actor then
            t := { t with actor := some v.getString }
          else if k.getId == `status then
            match v.getString with
            | "open" => t := { t with status := .openTextured }
            | "delegated" => t := { t with status := .delegated }
            | "external" => t := { t with status := .external }
            | "defined" => t := { t with status := .defined }
            | other => throwErrorAt v "term status: unknown status {other}; expected open, delegated, external or defined"
          else
            t := { t with translations := t.translations ++ [(k.getId.toString, v.getString)] }
        pure t
      | _ => throwError "unexpected term attribute syntax"
  }

initialize partyAttr : TagAttribute ←
  registerTagAttribute `party "the person kind: a `Ref` to this structure is one person or organization (a party)"

initialize entityAttr : TagAttribute ←
  registerTagAttribute `entity "a kind of entity: a fieldless structure whose individuals a situation refers to with `Ref`"

initialize situationAttr : TagAttribute ←
  registerTagAttribute `situation "a situation: a structure whose fields are facts, functions of entities (`Ref`)"

initialize invariantAttr : TagAttribute ←
  registerTagAttribute `invariant "an invariant of a situation: a proposition of the situation and the entities it ranges over that every well-formed situation satisfies; the forms check it over the entities they know"

/-- `@[plumbing "why"]`: a declaration that states nothing of the law — it only combines, indexes or
enumerates what cited declarations already say (wiring between two paragraphs' declarations, an index
whose span another declaration holds, a value domain). It cites no provision and carries no term; the
reason says why no wording is behind it. -/
syntax (name := plumbing) "plumbing " str : attr

initialize plumbingAttr : ParametricAttribute String ←
  registerParametricAttribute {
    name := `plumbing
    descr := "plumbing: a declaration with no legal content of its own (the string says why)"
    getParam := fun _ stx => match stx with
      | `(attr| plumbing $why:str) => pure why.getString
      | _ => throwError "unexpected plumbing attribute syntax"
  }

syntax (name := applies) "applies " str ("reading " str str)* : attr

initialize appliesAttr : ParametricAttribute Application ←
  registerParametricAttribute {
    name := `applies
    descr := "準用: the provision this declaration applies (\"52_45/5\", or \"法令ID:52_45/5\" across laws) and its 読み替え (reading \"A\" \"B\")"
    getParam := fun _ stx => do
      match stx with
      | `(attr| applies $target:str $[reading $froms:str $tos:str]*) =>
        let some inst := currentInstrumentExt.getState (← getEnv)
          | throwError "applies: no current instrument; put `instrument \"法令ID\" \"改正ID\" \"法律\"` at the top of the file"
        let (lawId, path) := match target.getString.splitOn ":" with
          | [lawId, path] => (lawId, path)
          | _ => (inst.lawId, target.getString)
        if lawId.isEmpty then throwErrorAt target "applies: empty 法令ID"
        if let .error e := Provision.parsePath inst path then throwErrorAt target "applies: {e}"
        let readings := (froms.zip tos).toList.map fun (a, b) => (a.getString, b.getString)
        for (a, b) in readings do
          if a.isEmpty || b.isEmpty || a == b then
            throwErrorAt target "applies: a reading replaces a non-empty wording with a different one"
        pure { lawId, path, readings }
      | _ => throwError "unexpected applies attribute syntax"
  }

syntax definesTarget := (&"part")? ident
syntax (name := defines) "defines " definesTarget,+ : attr

initialize definesAttr : ParametricAttribute (Array Definition) ←
  registerParametricAttribute {
    name := `defines
    descr := "the delegated definitions this declaration supplies (defines «法».«X», part «法».«Y»)"
    getParam := fun _ stx => do
      let targets := stx[1].getSepArgs
      if targets.isEmpty then throwError "defines: name at least one definition"
      targets.mapM fun t => do
        let name := t[1].getId
        if name.isAnonymous then throwErrorAt t "defines: expected a declaration name"
        pure { name := name.toString, part := !t[0].isNone : Definition }
  }

/-- Every constant in the environment carrying a `provision`, `term` or `defines` attribute. -/
def annotatedConstants (env : Environment) : Array (Name × Option Provision × Option Term) :=
  env.constants.fold (init := #[]) fun acc n _ =>
    let p := provisionAttr.getParam? env n
    let t := termAttr.getParam? env n
    if p.isSome || t.isSome || (definesAttr.getParam? env n).isSome || (plumbingAttr.getParam? env n).isSome then
      acc.push (n, p, t)
    else acc

end Horei
