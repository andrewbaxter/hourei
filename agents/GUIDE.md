# Encoding guide for agents

You translate one article (or article group) of a Japanese statute into Lean 4
for this repository. Read the whole guide; every rule here is checked by tooling
and a violation means your output is rejected and sent back to you with the
errors.

## What you produce

Two fenced blocks and nothing else outside them:

1. ` ```lean module ` — the complete contents of `lean/Law/L<lawId>/<Module>.lean`.
2. ` ```lean tests ` — the complete contents of `lean/Tests/Agents/<Module>.lean`.

## The module

```lean
import Horei
import Law.L356AC0000000059.Art2        -- any existing modules whose definitions you use

/-! # <law> <article range> — one line on what this covers, and what is deliberately left out -/

open Horei

namespace «銀行法»                        -- the namespace other modules of this law use

instrument "<lawId>" "<revisionId>" "<法律|政令|府省令|…>" "<title>"

...declarations...

end «銀行法»
```

Rules:

- **Citations.** Every `def`, `structure`, `inductive` carries
  `@[provision "<article>/<paragraph>/<item>/<subitem>…"]` using e-Gov `Num`
  values exactly as given in the task (`52_61_5/1/1/3`). Cite the narrowest
  element that the declaration implements. A declaration with no citation is
  rejected. Appendices are cited by their title (`別表第一`), a 別表's rows by
  number as shown in the task (`別表第一/3`; the heading row is 1).
- **附則 are text and are cited like the main body.** The original
  supplementary provisions are the article `附則`; those of an amending act
  carry its law number: `附則（令和八年七月二三日法律第六四号）`. An article in
  them is cited with its title, `附則第二条/1`,
  `附則（令和八年七月二三日法律第六四号）第八十九条/1`; a 附則 that has only
  paragraphs is cited as `附則（昭和五八年一二月二日法律第七八号）/2`. Their
  modules are `Suppl_2`, `SupplR8L64_89`, `SupplS58L78`. 施行期日 and
  経過措置 decide which rule applies to whom and from when, so they are
  encoded, with their spans, like any other provision: a transitional rule is
  a rule over the situation (the dates of the acts it names are facts), and a
  施行期日 is a cited `Date` constant. Inside a 附則, 「第二条」 means its own
  第二条; the main body is 「新法」「改正後の…」.
- **Names.** Statute content is Japanese in «guillemets»: `«登録申請者»`,
  `«第一号該当»`. Field names, binders and hypothesis names too. Library names
  (`Date`, `unless'`, `notYetElapsedYears`) are English. Never invent English
  names for statutory concepts.
- **Facts are structures of plain data.** Model the facts a decision needs as a
  `structure` with `Bool`, `Nat`, `Int`, `Rat`, `Date`, `Option _`, `List _`,
  pairs `α × β` and inductive fields, each with a docstring quoting the
  statutory language it stands for. Inductive constructors may carry plain-data
  arguments; put mutually exclusive alternatives in one inductive. Structures
  and inductives may take type parameters (`structure «組» (α β : Type)`). No
  functions in fields (except the facts of a situation: see **Persons, organs
  and the situation**), no `String`, no `Prop` fields (a proof field stating an
  invariant is allowed but never asked). Indices of an indexed family are
  erased from the forms, which then offer every constructor; prefer a
  parameter or a plain field.
- **Fields are leaves.** A field is a question put to a person, and their
  answers are kept and reused across rules, so every field must be a fact
  that nothing encoded decides and that no other field decides:
  - *Never a field for a term that has a definition.* If a cited definition
    decides it, call the definition. A form built from your structure then asks
    what the definition asks.
  - *Never a second field for a fact that already has one.* A fact about a
    person, an act or a document is a fact of that entity in a situation
    (below), declared once; extend the situation that has it instead of
    restating `«法人である» : Bool` in yours. The same fact of the same entity
    is the same question wherever it is asked.
  - *No two fields that can contradict each other.* Alternatives that exclude
    one another are one enumeration field (`個人 | 内国法人 | 外国法人`), not
    several `Bool`s, so an impossible combination cannot be entered.
  - *Facts that matter only in one case sit behind that case.* Guard every
    use with the case (`«民法».«法人» (w.«人としての事実» p) ∧ …`). They are
    then neither asked nor able to change the result when the case does not
    apply. Do not
    use `Option.none` as a false predicate. A value calculation may return
    `none` when the encoded provision defines a known absent/N/A result.
- **Definitions may return propositions or plain values.** Build them from
  `∧ ∨ ¬ →`, `if` (also `if h : …`), `=`, `≠`, `<`, `≤`, `==`/`!=` on types
  with `deriving DecidableEq` (never `deriving BEq` alone: a non-lawful `==` is
  rejected), `Nat`/`Int`/`Rat` `+ - * / %`, natural-number exponentiation,
  `min`, `max`, negation, field access, and calls to other cited definitions.
  Proofs (`h` in `if h : …`, `match h : …`, `xs[i]'h`, `∀ h : p, q`) are
  erased; using one as data is rejected.
  **Quantifiers** need a bound the interpreter can enumerate: `∀ x ∈ xs, …`
  and `∃ x ∈ xs, …`; `∀ i < n, …`/`∃ i, i ≤ n ∧ …` over naturals;
  `∀ v, o = some v → …`/`∃ v, o = some v ∧ …` over an option; `∃ x, x = v ∧ …`;
  or a finite type (`∀ b : Bool`, `∀ k : «区分»` over an enumeration whose
  constructors carry no data; core Lean has no `Fintype`, so give its
  `Decidable` instance with `decidable_of_iff` over the listed constructors).
  A quantifier over all naturals, integers or dates is a capability error.
  **Lists:** membership `x ∈ [a, b]` and `x ∈ xs` (the natural reading of
  「次の各号のいずれかに該当する」 over an enumeration), `map`, `filter`,
  `foldl`, `foldr`, `sum`, `length`, `isEmpty`, `any`, `all`, `contains`,
  `count`, `countP`, `find?`, `head?`, `getLast?`, `max?`, `min?`, `++`,
  `xs[i]?`, `xs[i]'h`, `reverse`, `take`, `drop`, `takeWhile`, `zip`,
  `lookup`, `filterMap`, `flatMap`, `replicate`, `eraseDups`, `mergeSort`,
  `List.range`, `List.range'` and other library functions defined by
  recursion. **Options:** `map`, `bind`, `getD`, `toList`, `isSome`, `isNone`,
  `any`, `all`. Only lists are supported as collections (no `Array`, sets,
  maps or strings).
  **Functions** may be passed as lambdas, cited definitions or partial
  applications (`«二度適用» («件数を足す» x) 1`), and a cited definition may
  take a function parameter (it is then called by other rules, never asked
  in a form).
  **Matches** are ordered (the first matching arm wins, as in Lean) on one or
  more values, with nested constructor, structure (`⟨a, _⟩`), pair, numeric
  literal and `n + 1` patterns, wildcards, `x@p` and `match h : e with`.
  **Recursion:** cited direct and mutual recursion compile through Lean's
  equational lemmas; an uncited recursive helper (yours or the library's) is
  compiled the same way, specialised to the instances it is used at (it may
  stay generic in a type variable, but not in an instance such as `[BEq α]`). Evaluation stops after 20,000 nested
  calls (1,000 in the browser); prefer folds for very long lists.
  Speculative recursion on an unknown input stops conservatively at a
  repeated call instead of looping. Dates and periods: see **Dates, periods,
  duties and sanctions** below. Never use `Float`.
- **Numbers are exact and arbitrary precision.** Natural subtraction truncates at
  zero. Signed `/` and `%` use Lean's Euclidean convention. Rational division by
  zero is zero. Use exact decimal syntax (`0.05`), fractions, casts,
  `Rat.floor`, `Rat.ceil`, `Rat.abs`, `mkRat`, `Rat.divInt`, `Int.toNat` and
  `Int.natAbs` as appropriate. Encode every statutory rounding rule explicitly;
  do not assume a display or currency convention. Nothing outside the supported
  fragment compiles to the IR; the build rejects a cited declaration that strays.
- **Every `Prop` definition gets a `Decidable` instance** right after it:
  `instance (x : «T») : Decidable («P» x) := by unfold «P»; infer_instance`.
- **Terms.** On the definition that introduces a statutory term add
  `@[term "<日本語>" en "<English>"]`. Add `status "open"` when the statute
  leaves the meaning to judgment (「適切」「相当」「必要と認められる」) and
  `status "delegated"` when another instrument defines it (「内閣府令で定める」
  「政令で定める」). Both stay plain-data inputs of the appropriate type with a
  docstring saying which instrument will refine them. Never resolve them yourself.
  All attributes of a declaration go in **one** `@[…]`, comma-separated, and
  `status` belongs to `term` (no comma before it):
  `@[provision "52_61_6/3", term "遅滞なく" en "without delay" status "open"]`.
  Two `@[…]` blocks on one declaration, `, status "open"` and a bare `"open"`
  do not parse.
- **A term is a span of the cited text.** The Japanese term is copied exactly
  from the provision the declaration cites, or from the sentence that
  introduces it (a paragraph's lead-in for its items), after any 読み替え.
  Never reword, shorten into a label, negate or conjugate it: encode the
  concept the way the text states it (if the text says 「有しない」, the
  definition is the 「有しない」 one and its term is 「有しない」). One occurrence
  of wording is one declaration. Only when the same words occur more than once
  in the provision may each occurrence carry its own declaration; then
  `context "…"` is the surrounding wording, copied exactly, that occurs once in
  the provision and contains the span once (never a label or a note). A check
  that a duty was met is a function of the duty, not a second declaration on
  its span. A catch-all exists only where the text says 「その他」: 「Aその他のB」
  is one concept B with A as one case of it; 「A、Bその他C」 has a constructor
  spanning 「その他C」; a closed 「次に掲げる…」 list has none (ask whether the
  case is one of them, and which one only behind that; the "which one" field
  takes no span of its own when each kind spans its own item, so never trim or
  pad wording to make room for it). 「Aその他のB」 means A is one of the Bs: where
  the text asks whether something is a B, permits a B, or makes the Bs the
  means of something else (「…その他の方法により」), A is enough; where
  it imposes a duty to do the Bs, A is always required, together with the
  other Bs that apply (a fact true when there are none). Wording that is not contiguous (the 合併 approval in
  「銀行業の廃止、合併又は解散の認可」) is several spans in text order:
  `term "合併" "の認可"`. Every declaration exists because the text says it, so
  its span exists; if you cannot find one, the declaration is invented: remodel
  it as what the text states, or remove it. Four consequences: a participant
  the text never names (the applicant, an order's addressee) is a rule
  parameter, never a field with a borrowed span, and is tied to the act only
  where the text names them; a list is one kind per case (an enum) only where
  the text partitions (「…区分に応じ、当該各号に定める…」) or lists events, since
  exclusivity is legal content, and otherwise its items are independent facts
  or a list of kinds; an event and the item that states it are one declaration
  (「とき」 is not content), and a constructor argument carries only identity
  data, never a `Bool` judgement (state that as a spanned fact of the entity);
  and a situation, being a bundle of facts, cites the provision holding them
  and carries no span of its own, whatever its name. A span must carry the
  content the declaration stands for: 「とき」「があつた」「その旨」「係る」「当該」
  「者」 alone name nothing, so a declaration left with such a span is an
  invented concept — most often an event's date, which is a fact of the event
  (an `Option Date` field spanning the event's words, 「承継があつた」), or a
  relation that should span the relation phrase. Polarity is the text's: a
  definition named positively never spans 「…することができない」; name it as the
  text does and let callers negate. An open-textured judgement (「必要かつ適切」,
  「著しいおそれ」) always carries `status "open"` on the field or definition
  that asks it. Two corollaries: a cited
  definition never takes a truth value (`Bool`/`Prop`) as a parameter, since
  that lets the caller decide what the text decides; it computes the judgement
  from the situation or asks it as a spanned fact (a `Bool` that only selects a
  variant is two declarations or a kind). A cited definition takes one
  situation: where it reads several provisions' facts it takes a situation that
  `extends` theirs (field names are article-prefixed so unions never clash; a
  before/after pair is one type twice or the later type extending the earlier).
  `extends` is for facts the text needs *together*. Where the text lists
  provisions as alternatives (a penalty's 「各号に掲げる規定」, a lead-in's 「次の
  各号のいずれかに該当する場合」), the facts needed are those of the one
  provision in question, not of all of them: encode the list as an inductive
  with one constructor per listed provision, each carrying that provision's
  situation as its single argument (identity `Ref`s may join it) and spanning
  the item's reference wording (「第三条第一項」); the rule takes the article's
  own situation and one value of that index. Never invent intermediate
  situations (「…までの事実」) to fit a flattened product under the
  structure-field limit; the limit is a sign the product is wrong.
- **A term nothing encoded decides is a definition over one input.** For a
  delegated term, write the cited definition that reads the input and nothing
  else (`def «除外行為» (x : «行為») : Prop := x.«内閣府令で定める除外行為に該当する»`)
  and use the definition, never the field, in rules (the lint
  `undecided-reads-many` rejects a delegated or external definition reading
  more than one asked input: that is reasoning the text delegated elsewhere, or
  a composite of the text's own that must lose the status). The forms label the input
  with the term, and encoding the ordinance later means replacing that one
  body. It may first call the undecided term for the case it exists in
  (`def «公開会社» (c : «会社») : Prop := «株式会社» c ∧ c.«譲渡制限のない株式を発行している»`);
  that input belongs to the case's term. When the statute's term mixes what
  it states itself with what it delegates (「無人の営業所その他の内閣府令で定める
  営業所」), the delegated part is its own term over its one input and the
  statute's term is a definition calling it.
- **Filling a delegation.** When you encode the instrument a delegated term
  points to (the 政令 or 府令 answering 「政令で定める」), record which
  declaration answers which term. If the delegating instrument can import
  yours, make its term's body call your declaration; the export sees the call
  and links them. Usually it cannot (your module imports its types), so put
  `defines` on your declaration, naming the term fully qualified:
  `@[provision "34_64_6/1", defines «銀行法».«イ_財産的基礎を有しない»]`. When
  several provisions answer one term together, each says `defines part «…»`.
  A guidance instrument (`行政指導`) uses the same attribute: the export
  records it as that authority's reading of the term, not as the answer.
  The names are not resolved when your module compiles; the export fails on
  one that does not exist.
- **Terms the statute borrows.** 法人, 外国法人, 個人 and the like are not
  defined by the statute you are encoding. Use the definitions in the module
  of the instrument that governs them (`«民法».«法人»`,
  `Law/L129AC0000000089/Persons.lean`), which are `status "external"`
  placeholders over an input until that instrument is encoded. If the term you
  need has no placeholder yet, do not add a field for it: say so in the module
  header and stop, so the placeholder is added once, in the right module.
  `status "external"` says the wording that defines the term is not in the
  corpus; once the defining article is encoded and the declaration spans it (an
  organ its law establishes, an entity its law names), the status goes. It
  stays on a leaf whose definition lives in text still outside the corpus
  (信託業法's 信託会社, 国籍法's requirements in its later articles).
- **Conditions first.** In `A ∧ B`, `A → B` and `if A then … else …` put the
  condition that decides whether the rest applies (「法人である場合において」)
  first. The forms ask `A` before facts used only in the guarded calculation.
- **Mirror the statute's structure.** One definition per 号/イロハ where that is
  how the text is organised; a 項 that lists alternatives becomes a disjunction
  of the item definitions. Keep the docstring of each definition a faithful
  paraphrase of the provision, in Japanese.
- **Plumbing.** Every declaration in a `Law` module cites a provision (the
  build's `citationRequired` linter). The one exception is
  `@[plumbing "why"]`: a declaration that states nothing of the law — wiring
  that only combines two paragraphs' declarations, an index whose span another
  declaration holds, a value domain such as a list of prefectures. It cites no
  provision and carries no term, and the string says why no wording is behind
  it. Plumbing is exported like a cited declaration (a form needs the value
  domain a parameter ranges over), only without a citation. If a sentence of
  the text says what the declaration says, it is not plumbing: cite and span
  it. A constant naming one organ or person is `named%` (the eval checks that
  named entities are distinct); 「Xの長は、Yとする」 is a predicate over an
  organ (`(o : Ref …) : Prop := o = «Y»`), not a second constant for Y.
- **Purpose clauses** (「この法律は、…を目的とする。」) are text, so they are
  encoded like any other: the purpose is one entity the law names
  (`@[provision "1/1", term "目的" …, entity] structure «目的»` and
  `@[provision "1/1", term "<the whole sentence>" …] def «この法律の目的» : Ref «目的» := named% "…"`).
  It guides how the rest is read and decides nothing from facts, so no rule
  computes with it. Encode only what the text states; nothing is added in
  case a later provision might refer to it.
- **Scope.** Encode the whole assigned article: substantive conditions, amounts,
  procedural duties (including duties of authorities), and penalties, using the
  vocabulary in **Dates, periods, duties and sanctions**. Do not
  silently omit a part because it is procedural or monetary. If the available
  types or operations cannot represent it faithfully, leave that diagnostic in
  the build; the runner records a resumable capability block instead of accepting
  an approximation.
- **準用 (applying other provisions).** When a provision says 「第X条の規定は、
  Yについて準用する。この場合において、「A」とあるのは「B」と読み替える」:
  - Use the applied provision's existing definitions; do not copy their text
    into new definitions. If they are not encoded yet, say so in the module
    header and stop at the 準用 provision rather than encoding them here.
  - Write one cited definition per applied provision, citing the 準用 provision
    with `provision` and naming the applied one with `applies`:
    `@[provision "52_2_10/1", applies "52_45/5" reading "所属銀行の業務" "外国銀行代理業務"]`.
    List every 読み替え the text states, in order, and also the readings the
    準用 itself implies: applying a provision to Y reads its subject
    (「当該銀行」) as Y (`reading "当該銀行" "当該銀行持株会社"`). The replacement is
    always wording of the applying provision, so the applied rule fits Y
    instead of never applying. Across laws, prefix the
    法令ID: `applies "335AC0000000025:209_4/3"`.
  - Its body calls the applied definition with Y's facts. When Y's facts have a
    different structure from the original subject's, build the original
    structure from Y's facts in that body (a structure literal with each field
    read from Y), so the applied rule runs unchanged.
  - When a 読み替え changes a number or a condition the applied definition
    hard-codes, the applied definition cannot simply be called: write the
    applied rule over the substituted wording, still citing it with `applies`,
    and keep it next to the 準用 provision.
  - 「必要な技術的読替えは、政令で定める」 is a delegated term: a `status
    "delegated"` placeholder, like any other delegation.
- **Tables, figures and forms.** A table in the task text is shown row by row,
  cells separated by ` ｜ ` (a cell spanning several rows is repeated in each).
  Encode a table's content as data or as one definition per row, citing the
  rows of a 別表. A figure or form (様式) e-Gov publishes only as an image or
  PDF is shown as `［図・様式：本文データなし…］`: its content is not
  available, so whether a document follows the form is a `Bool` input whose
  docstring names the form; never guess its content.
- **Do not edit other modules.** If you need a fact that an existing structure
  lacks, define a new structure in your module and say so in the header.
- **No `sorry`, no `native_decide`, no `axiom`, no `unsafe`, no `partial`.**

## Persons, organs and the situation

Law draws boundaries around persons (what one is, has, did) and between them
(who did what to whom). Encode the situation the way the text describes it: a
set of **entities**, the **facts** about each, and the **relations** among them.
Never put a person inside another value. (Background: `plan-relational.md`.)

- **Entities are references.** A person is `Ref «民法».«人»` (people and
  organizations alike; 個人/法人 is a fact about them). Other things the text
  treats as individuals that can recur between the same persons — an
  application, an examination, a 処分, an office — are kinds of their own: a
  fieldless structure marked `@[entity]`, referred to as `Ref «K»`. An organ
  that acts (内閣総理大臣, 金融庁長官, a 財務局長) is `Ref «国家行政組織法».«行政機関»`;
  an organ is not a person.
- **Named entities are constants.** What a statute names — an organ, a power
  (権限) it confers — is a cited constant with its term:
  `@[provision "52_61_5/1", term "登録を拒否する権限" …] def «…の権限» : Ref «権限» := named% "銀行法第五十二条の六十一の五第一項の登録の拒否"`.
  `named%` gives it the same identity in every situation. An organ is declared
  in the module of the law that establishes it (a placeholder module like
  `Law/L322AC0000000005/Organs.lean` until that law is encoded).
- **Facts live in a situation.** A `@[situation]` structure's fields are facts,
  each a function of the entities it is about: about one person
  (`«財産的基礎を有する» : Ref «民法».«人» → Bool`), between several
  (`«親会社である» : Ref 人 → Ref 人 → Bool`), introducing others
  (`«役員» : Ref 人 → List (Ref 人)`: the complete set, as the text means it),
  or of a person at a time (`«登録を受けていた» : Ref 人 → Date → Bool`). Name
  the arguments when a fact has several (`(«権限» : Ref «権限») → («権限に係る者» : Ref 人) → …`);
  the forms show the names. A fact may return a record describing the one
  person it is about if the record holds no other person (`Ref 人 → «自然人»`);
  any other person inside a value is an error. A value about no one (a date the
  rule is judged at, a ratio the minister sets) is not a fact: it is a rule
  parameter. A fact must not share its name with a kind used in the same
  situation.
- **A fact without a date is a fact at the evaluation date.** `«登録を受けている» : Ref 人 → Bool`
  is asked as it stands when the rule is judged (the 基準日 the rule takes). A
  fact takes a `Date` argument only where the text asks about a time other
  than that one (「…の日において」「…の日前三十日以内に」). Do not add dates to
  facts the text does not date.
- **Situations compose.** A rule that needs the facts of several provisions
  takes a situation that `extends` theirs and passes the parent on
  (`w.«to登録の申請に関する事実»`). Declare each fact once, in the module of
  the provision that first needs it.
- **Situations have invariants.** What the facts presuppose of one another is
  stated once, as an `@[invariant]` definition over the situation and the
  entities it ranges over:
  `@[provision "52_61_17/1", invariant] def «取消しは登録の後» (w : «第五十二条の六十一の十七の事実») (p : Ref «民法».«人») : Prop := …`.
  The forms check every invariant of the situation (and of the situations it
  extends) for every entity they know of each kind, and report a violation
  instead of a result. An invariant cites the provision whose facts it
  constrains and needs no term; it carries no legal content, only what the
  facts' wording presupposes (a 取消し presupposes a 登録; 役員 of A are not A).
  It is a `Prop` with a `Decidable` instance like any rule, and may take the
  same value parameters as the rules (a 基準日), which the forms bind from
  the rule's own inputs.
- **Rules take the situation and the entities they are about.**
  `def «登録拒否事由» («基準日» : Date) (w : «登録の申請に関する事実») («登録申請者» : Ref «民法».«人») : Prop`.
  Name an entity parameter by its role's term: the forms list it as a party
  (「A — 登録申請者」) and the `party` check accepts it. A role is a definition
  the rule checks of a person, never a type. Reach other persons through facts
  (`∃ r ∈ w.«役員» p, «役員の欠格» 基準日 (w.«自然人としての事実» r)`). An
  inductive that names an event of another provision carries the entity
  (`| «停止命令» («業者» : Ref «民法».«人») …`), not that provision's facts.
- **Parameter order.** A rule's own judgement day (`基準日`, `判断の日` — a day
  the text does not state) comes first, then the situation, then the entities
  the rule is about, then the dates and lists the text states (a stated date
  bound by the duty, a holiday list). A delegated definition keeps the order of
  the Act declaration it fills (`defines-signature` compares them).
- **Who does what.** When the term of a fact or definition has a statutory
  subject other than the entity it is asked of, record it:
  `term "登録を拒否した" actor "内閣総理大臣"` (asked of the applicant; the
  minister refuses). The forms then ask 「Aについて、内閣総理大臣が登録を拒否したか。」.
- **Deadlines come from the text.** 「Xしようとするときは、…届け出なければならない」
  requires filing before X when X is an act of the subject with its own date
  (変更, 合併): keep X's date, spanned on X's verb, with `.inAdvanceOf`. When X
  is obtaining the approval applied for (「認可を受けようとするときは、申請書を…提出」),
  there is no time limit: no intended-date field, and nothing can be filed
  late. Other deadlines exist only where stated (「あらかじめ」「遅滞なく」「…以内に」).
- **Duties name both sides.** A duty is `Option (Duty «民法».«人» «国家行政組織法».«行政機関»)`:
  `some { obligor, owedTo, deadline }`, each side `.person r`, `.organ o` or
  `.none` (owed to no one in particular). The obligor of a power the 行政庁
  exercises is the organ competent for it, from the rules on delegation
  (銀行法 第五十九条: `«権限を行う行政機関» w «…の権限» 申請者`), not the organ the
  sentence names.
- **Tests** build a situation with functions and decide as before:
  `def «申請者» : Ref «民法».«人» := ⟨0⟩`,
  `def «清廉な法人» : «登録の申請に関する事実» where «役員» := fun p => if p = «申請者» then [⟨1⟩] else [] …`,
  variants with `{ w with «f» := fun … }`. Vectors take the same arguments.

## Dates, periods, duties and sanctions

Periods follow the Civil Code (民法 第百三十八条〜第百四十三条) unless the statute
says otherwise. Those articles are encoded, with their spans, in
`Law/L129AC0000000089/Art138.lean`…`Art143.lean`: a rule that computes a
period's end calls «民法».«期間の末日» / «期間が満了した» / «期間の満了日» (142,
holidays) with a «日、週、月又は年によって定めた期間» value (期間, 初日,
午前零時から始まる). The Horei helpers below are calendar arithmetic only
(改暦ノ布告); `Period.lastDay`, `Period.endFrom`, `withinPeriod`,
`notYetElapsedYears`, `withinDaysBefore`, `Deadline.within` and `withinRolled`
restate 140–143 without a span and are deprecated: do not use them in new code.

- `Date.addDays`, `Date.subDays`, `Date.addMonths`, `Date.addYears` (both clamp
  to the month's last day), `Date.daysInMonth`, `Date.valid`, `Date.weekday`
  (0 Sunday … 6 Saturday), `Date.ordinal` (day number, for differences).
- `Period`: `.days n`, `.weeks n`, `.months n`, `.years n` (「三月」 is
  `.months 3`, 「六月以内の期間」 is a cited `def … : Period := .months 6`).
- `Period.lastDay event p`: the last day of 「eventから p」 (first day not counted).
  `Period.endFrom first p` when the period starts at midnight on `first`
  (「施行の日から」 and the like, where the first day counts).
- `withinPeriod event p asOf`: 「eventから p 以内」 on `asOf`, both ends included.
  `notYetElapsedYears event n asOf`: 「eventから n 年を経過しない」.
  `withinDaysBefore`: 「dから n 日以内に ref」.
- `Date.rollForward d holidays weekendsClosed`: the first open day on or after
  `d`. Use it only where the statute (or 民法 第百四十二条, or
  行政機関の休日に関する法律 第二条 for filings with an authority) moves a
  deadline off a holiday; the holiday list is an input on the facts structure.

**Duties** (「…しなければならない」) are cited definitions from the situation and
its parties to `Option (Duty «民法».«人» «国家行政組織法».«行政機関»)` (see **Persons,
organs and the situation**): `none` when the duty does not arise, `some` with the
obligor, the one it is owed to and the deadline when it does. What act it
requires is in the citation, `@[term]` and docstring. Deadlines:

- `Deadline.within event p` — 「…の日から三十日以内に」 (`.days 30`): performed
  on or after the event and by the period's last day; an act before the event
  does not perform the duty. `Deadline.withinRolled event p holidays` when the
  last day moves off holidays. `.between first last` for other windows,
  `.onOrBefore date` for a fixed last day with no earliest day (「…までに」).
- `.inAdvanceOf event` — 「あらかじめ」.
- `.withoutDelay` 「遅滞なく」, `.promptly` 「速やかに」, `.immediately` 「直ちに」 —
  open-textured: whether they were met is a `Bool` input with a docstring
  saying so, never computed.
- `.continuing` — a standing duty with no time limit, owed throughout the
  situation the text names (「この法律の運用に当たつては、…配慮しなければならない」).
  Do not invent a deadline the text does not state.

A duty to endeavour (「…するよう努めなければならない」「努めるものとする」) is a
duty like any other, with the deadline the text gives (「一月以内に…するよう努める」
is `Deadline.within received (.months 1)`); its docstring says it is a duty to
endeavour. What it requires (「配慮」「努力」) is open-textured: whether it was
met is a `Bool` input.

Whether a duty was met is a separate cited `Prop`, typically
`∀ d ∈ («届出義務» x).toList, ∃ f ∈ x.«届出日».toList, d.metBy f x.«遅滞なく届け出た» = true`.

**Sanctions.** A penal provision (罰則) is a cited `Prop` saying the offence is
made out, and a cited definition returning the `Sanction` it carries:
`.criminal (imprisonmentMaxMonths) (fineMaxYen) (cumulative)` with months
(三年 = 36), yen, and `cumulative := true` for 「又はこれを併科する」, or
`.administrativeFine maxYen` for 過料. 「三年以下の拘禁刑若しくは三百万円以下の罰金に処し、
又はこれを併科する」 (銀行法 第六十一条) is `.criminal (some 36) (some 3000000) true`.
Corporate liability (両罰規定, 銀行法 第六十四条第一項: 「その行為者を罰するほか、
その法人に対して…罰金刑を科する」) is its own cited definition returning the
sanction on the corporation.

## The tests

```lean
import Law

open Horei «銀行法»

-- concrete cases, each with a docstring saying which provision it exercises
def «申請者» : Ref «民法».«人» := ⟨0⟩
def «清廉な法人» : «登録の申請に関する事実» where
  «人としての事実» := fun _ => { «種別» := .«内国法人» }
  … -- every fact, as a function of the persons
example : ¬ «登録拒否事由» ⟨2026, 12, 4⟩ «清廉な法人» «申請者» := by decide
example : «登録拒否事由» ⟨2026, 12, 4⟩
    { «清廉な法人» with «受けた罰金刑» := fun _ => [⟨⟨2024, 1, 1⟩⟩] } «申請者» := by decide

-- the same cases recorded for the interpreter
#vector «登録拒否事由» ⟨2026, 12, 4⟩ «清廉な法人» «申請者»
```

Rules: at least one positive and one negative case per top-level predicate; one
case per 号 showing that it alone triggers the rule; boundary cases for every
period and amount (the period's last day and the day after, month ends,
29 February). Use `#vector` for calculated values and N/A cases too. Cases
must be fully determined literals (no free variables) so Lean can reduce them.

## When the law changes

A module is the law as it stood at the revision in its `instrument` line.
Editing a declaration in place says **the encoding was wrong**. A change in the
law itself is never an edit: it is a new module beside the law, a *change
set*, holding only what one amending act replaces, adds or repeals on one
施行日. Git history plays no part in this; it records the encoding being
developed.

```lean
import Law.L356AC0000000059.Art52_61      -- and the previous amendment's module, if there is one
open Horei

amendment «令和九年法律第十二号» "509AC0000000012" "2027-04-01" "銀行法等の一部を改正する法律"
instrument "356AC0000000059" "20270401_509AC0000000012" "法律" "銀行法"

namespace «令和九年法律第十二号».«銀行法»

@[provision "52_61_5/1/1/1"]
def «イ_財産的基礎を有しない» (x : «登録申請者») : Prop := …

end «令和九年法律第十二号».«銀行法»

repeal «銀行法».«ロ_体制の整備が行われていない»
end_amendment
```

- **Name and place.** `Law/L<amending act's 法令ID>/….lean`. The first argument
  of `amendment` is the change set's namespace; `«改正».«銀行法».«X»` replaces
  `«銀行法».«X»` if it exists and adds it otherwise. Keep the name of what you
  replace: the name is the declaration's identity across time, and stored
  answers and links follow it.
- **Date.** The 施行日 as `YYYY-MM-DD`. An act that takes effect in stages is
  one change set per date. A bill has `""`, and its `instrument` line has an
  empty 改正ID; when it is enacted, fill both in.
- **Only what the text changes.** Do not copy declarations whose text is the
  same. Everything that uses a replaced declaration is elaborated again
  against the new one by the framework, with its own source. If that fails,
  the amendment has to replace that declaration too, and the error says so.
- **Order.** Write replacements in dependency order, as in any Lean file: a
  structure before the rules that take it.
- **A new fact** is a new field, so the structure is replaced. Follow the field
  rules above; the facts already asked keep their names.
- **One line of history.** A dated amendment imports the dated amendment before
  it (across the whole corpus, not only the same law). A bill imports the
  latest dated amendment.
- **Tests.** Tests written for an earlier state are replayed under every later
  one; those that stop holding are listed, not errors, because an amendment is
  allowed to change outcomes. State what the amendment is meant to do in a
  test file of its own:

  ```lean
  open Horei «銀行法»
  in_view «令和九年法律第十二号»
  namespace «令和九年法律第十二号».Tests
  example : … := by decide
  #vector …
  end «令和九年法律第十二号».Tests
  end_view
  ```

`lean/Fixture` is a made-up statute with two amendments and three bills, kept
as a working example and as the test of this machinery.

## Mechanical checks

After a clean build, the module is checked against the parsed statute and the
rest of the corpus (`horei-agents lint <lawId> [article]` runs the same checks
and shows the parse). Each finding is reported as a build problem:

- `coverage` — every paragraph of the article (purpose clauses too), and every item of a paragraph
  whose rule turns on its items (「次の各号のいずれかに該当する」「当該各号に定める」),
  is cited by some declaration (a situation's field cited there counts: a
  paragraph that states one asked fact is encoded by that fact). Completeness (`coverage`, `text-coverage`) and
  what the cited text demands of its encoding (`reference`, `party`,
  `duty-form`, `obligors`, `subject`, `holiday`) are asked of a law's own
  modules (`Law.L<lawId>.*`); a module of another law citing a provision here
  (an external term, exact in its span) points at it and does not translate
  it, and only its spans are checked. Every cited law has a pinned snapshot
  and is linted.
- `invariant-form` — an `@[invariant]` definition takes a situation first,
  then entities and values, and returns `Prop` with IR.
- `reference` — where the text relies on another provision (「第二条第二十一項各号に掲げる行為」,
  「前項の規定により」, 「前項各号のいずれかに該当する」) and that provision is
  encoded, a declaration citing this element (or one placed at its paragraph or
  article) uses what it encodes: a definition, an entity or a fact it asks.
  Only definitions the citing module could call count (the definer's module must
  not import this one, and every situation it needs must be in reach), so a
  provision encoded the other way round (the cited module reads this one) is
  not demanded twice. A reference that only names the subject matter — a
  document's contents 「…に掲げる事項」, a disposition 「…の規定による命令」, a
  thing 「…に規定する業務」 encoded there as an entity, a 準用 lead-in, a
  delegation 「…で定める」, a suspicion 「…に該当する事由があると疑うに足りる」,
  a sentence that only delegates — is exempt.
- `subject` — a duty whose subject is a defined term (「電子決済等代行業者は、…」)
  depends on that term's definition, so it binds only such a person. A
  requirement (「…でなければならない」), a computation (算定し, 算出し) or a right
  as subject is not a duty on a person.
- `party` — a person the text names by a defined term as counterparty,
  addressee or the one affected (「電子決済等代行業者と」「…に対し」) is checked
  with that definition by some declaration citing the provision. Only terms
  defined in the text (「X」とは…) whose definer this module could call count;
  a term inside parentheses, after 「に係る」/「において準用する」, or describing
  a document's contents is a mention, not a party.
- `obligors` — a duty on several persons (「銀行及び電子決済等代行業者は」) is a
  duty for each.
- `duty-form` — a 「…しなければならない」 provision has a cited definition
  returning `Option (Duty …)` (a requirement — 「…でなければならない」, or
  「…となるには、…なければならない」 stating what a status takes — is a `Prop`).
- `embedded-person` — no structure or inductive holds a person as a value
  (a person's own `@[party]` record holding no other person may be a fact of
  that person alone).
- `situation-only-facts` — every field of a situation is a fact of some entity
  (a function of `Ref`s), and a rule that takes a situation takes persons only
  as `Ref`, never inside another parameter.
- `field-default` — no field has a default value (`:= …`): a field is a
  question, and a default is an answer nobody gave. Tests set every field.
- `term-text` — a term is a span of the cited provision (with its lead-in),
  copied exactly; its `actor` is in the article.
- `term-missing` — every declaration, field and constructor that states
  something about the law has a term. A situation named after its provision
  (「第二十五条の事実」) is tied by its `provision` instead; one named after a
  concept has the concept's term.
- `situation-span` — a situation named after its provision cites exactly the
  provision whose facts it holds, and its own fields cite provisions inside it.
- `span-overlap` — spans nest and never cross; two declarations do not share
  one span in one provision (unless `context` tells the meanings apart).
- `text-coverage` — the spans of the declarations citing a provision cover
  all its wording; the declaration that combines parts (a rule, a condition)
  has the span that covers the words joining them (「又は」「及び」「場合において」).
- `pass-through` — a definition that only restates one fact is used by some
  other declaration (or answers a delegation); otherwise it adds nothing and
  is removed. A definition whose span is the text's own sentence around the
  fact (「Xとは、…をいう」, 「…は、…しない」) states that sentence and stays.
- `holiday` — a filing with an authority within a number of days rolls its
  last day off the authority's holidays (`Date.rollForward`), unless the text
  says the days are not counted (「算入しない」).
- `field-is-defined`, `duplicate-field`, `duplicate-definition` — a field
  does not ask for what an existing definition decides or a plain fact a
  situation already asks (two records of different things may ask alike); a
  definition does not repeat another it could call (two delegated or external
  stubs over one input are two delegations, not one definition).
- `constant` — a `Prop` does not ignore its inputs or stand as a bare
  `True`/`False` when the text limits when it applies.

The checks follow the drafting conventions and can be wrong for an unusual
text. When one is, do not bend the encoding, and do not silence the finding
first: a class of false findings is a lint refinement (the checks above list
the exemptions added so far). Only for a text whose reading no rule captures
add a line to the module, `-- lint: allow <check> <provision> <why this text
is different>`, stating the legal reason a reviewer can verify against the
text; `unused-allow` reports an allow line that silences nothing, and the
corpus carries about twenty.

## Capability blocks

`horei-agents capabilities` reports declarations without IR, tasks already
blocked by missing runtime support, and the documented remaining limits. Add
`--json` for automation. This inventory is not a pre-translation proof for
unencoded provisions: previously unseen constructs can still block.

A capability diagnostic is not an invitation to simplify the law. Stop with the
diagnostic intact. The runner stops the model ladder, records a resumable
`blocked` task and skips it on later queues. After the IR or legal model gains
the required capability, `queue --retry-blocked` resumes it. Ordinary encoding
errors still go back to the model normally.

## Style

- Two-space indentation, one field per line, docstrings on everything.
- Group with `/-! ## 第…条 -/` section comments per article.
- Keep lines under 100 columns where the Japanese allows.
