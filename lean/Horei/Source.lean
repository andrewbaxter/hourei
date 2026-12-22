import Lean.Data.Json

/-!
# Source references

Every encoded rule points at the exact element of a legal text it implements.
References use e-Gov's own `Num` attributes (for example article `"52_61_5"`,
paragraph `1`, item `1`, subitems `[3, 2]`), so a reference resolves to one XML
element in the pinned snapshot without any character offsets.
-/

namespace Horei

/-- The tier of authority a source has. Statute binds everyone; administrative
guidance records how one authority reads a term when it is the one applying it;
case law and local ordinances are included so references can be qualified now. -/
inductive SourceKind where
  | constitution      -- 憲法
  | act               -- 法律
  | cabinetOrder      -- 政令
  | ordinance         -- 府省令
  | rule              -- 規則
  | publicNotice      -- 告示
  | localOrdinance    -- 条例
  | adminGuidance     -- 行政指導 (監督指針、ガイドライン、パブコメ回答 …)
  | caseLaw           -- 判例
  deriving Repr, DecidableEq, Inhabited, BEq, Hashable, Lean.ToJson, Lean.FromJson

/-- A legal instrument, identified the way e-Gov identifies it. `revisionId` pins
the exact revision the encoding was written against. -/
structure Instrument where
  kind : SourceKind
  lawId : String
  revisionId : String
  title : String := ""
  deriving Repr, DecidableEq, Inhabited, BEq, Hashable, Lean.ToJson, Lean.FromJson

/-- A reference to one element of a legal text: article, then optionally
paragraph, item and nested subitems, all as e-Gov `Num` values. Items and
subitems keep e-Gov's spelling, which includes branch numbers (`"5_2"` for
五の二). -/
structure Provision where
  instrument : Instrument
  article : String
  paragraph : Option Nat := none
  item : Option String := none
  subitems : List String := []
  deriving Repr, DecidableEq, Inhabited, BEq, Hashable, Lean.ToJson, Lean.FromJson

/-- Parse `"52_61_5/1/1/3/2"` into article, paragraph, item and subitems. -/
def Provision.parsePath (instrument : Instrument) (path : String) : Except String Provision := do
  match path.splitOn "/" with
  | [] => throw "empty provision path"
  | article :: rest =>
    if article.isEmpty then throw "empty article number"
    let nums ← rest.mapM fun s =>
      let parts := s.splitOn "_"
      if parts.all (fun p => !p.isEmpty && p.all Char.isDigit) then pure s
      else throw s!"not a number in provision path: {s}"
    match nums with
    | [] => pure { instrument, article }
    | paragraph :: more =>
      match paragraph.toNat? with
      | none => throw s!"a paragraph has no branch number: {paragraph}"
      | some p =>
        match more with
        | [] => pure { instrument, article, paragraph := some p }
        | item :: subitems =>
          pure { instrument, article, paragraph := some p, item := some item, subitems }

/-- Render back to the `"52_61_5/1/1/3/2"` form. -/
def Provision.path (p : Provision) : String :=
  let tail := p.paragraph.toList.map toString ++ p.item.toList ++ p.subitems
  String.intercalate "/" (p.article :: tail)

/-- 準用: the declaration applies another provision to a different subject,
with the substituted wording (読み替え) the applying provision states. The
applied provision's definitions are called with the substituted subject; this
record says which provision that is and how its wording reads here, so the
explorer can show the applied text as it reads. -/
structure Application where
  /-- 法令ID of the applied provision (the declaration's own instrument unless
  the 準用 crosses laws). -/
  lawId : String
  /-- The applied provision, as a `Provision.path` (`"52_45/5"`). -/
  path : String
  /-- Each 「A」とあるのは「B」と読み替える, as `(A, B)`, in the order stated. -/
  readings : List (String × String) := []
  deriving Repr, DecidableEq, Inhabited, BEq, Hashable, Lean.ToJson, Lean.FromJson

/-- How a definition relates to the definition it supplies. -/
inductive DefinitionRole where
  /-- A subordinate instrument fills in what a superior one delegates
  (「政令で定める」「内閣府令で定める」…). Law. -/
  | fillIn
  /-- An authority's reading of a term (guidance, case law): how that authority
  applies it, not law. -/
  | reading
  deriving Repr, DecidableEq, Inhabited, BEq, Hashable, Lean.ToJson, Lean.FromJson

/-- A definition this declaration supplies for another one (`@[defines …]`):
the delegated definition it answers, whether it answers it whole or only in
part (several provisions filling one delegation together), and the role. -/
structure Definition where
  /-- The supplied declaration's full name, as the export writes names. -/
  name : String
  part : Bool := false
  role : DefinitionRole := .fillIn
  deriving Repr, DecidableEq, Inhabited, BEq, Hashable, Lean.ToJson, Lean.FromJson

/-- Status of a term. -/
inductive TermStatus where
  /-- An ordinary term defined (or used with its plain meaning) in the source. -/
  | defined
  /-- Open-textured (「適切」「相当」…): the source leaves it to judgment. The
  encoding exposes it as an input until some authority's reading is encoded. -/
  | openTextured
  /-- Delegated (「内閣府令で定める」…): defined by another instrument that is
  not yet encoded. -/
  | delegated
  /-- External: a term this instrument uses but does not define (「法人」
  「外国法人」…), declared in the module of the instrument that governs it as
  a placeholder over an input. Encoding that instrument replaces the
  placeholder's body, and every rule using the term follows. -/
  | external
  deriving Repr, DecidableEq, Inhabited, BEq, Hashable, Lean.ToJson, Lean.FromJson

/-- A term record attached to a symbol: the Japanese term as it appears in the
source, translations keyed by locale, and the term's status. `context`
tells apart two terms with the same wording (「会員」 of different
associations) and is shown with it. `source` is a span of the cited text;
wording that is not contiguous is several `spans` in text order, and `source`
joins them with 「…」 for display;
`paraphrase` is retired and rejected by the lint. `actor`
names the grammatical subject of the term in the statute when that is not the
entity a question asks the term of: 「登録を拒否した」 is asked of the applicant,
but the 内閣総理大臣 refuses (`actor "内閣総理大臣"`), so the form asks
「Aについて、内閣総理大臣が登録を拒否したか。」, never "did A refuse". -/
structure Term where
  source : String
  spans : List String := []
  translations : List (String × String) := []
  status : TermStatus := .defined
  context : Option String := none
  paraphrase : Option String := none
  actor : Option String := none
  deriving Repr, DecidableEq, Inhabited, BEq, Hashable, Lean.ToJson, Lean.FromJson

end Horei
