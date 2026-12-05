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
  rejected.
- **Names.** Statute content is Japanese in «guillemets»: `«登録申請者»`,
  `«第一号該当»`. Field names, binders and hypothesis names too. Library names
  (`Date`, `unless'`, `notYetElapsedYears`) are English. Never invent English
  names for statutory concepts.
- **Facts are structures of plain data.** Model the facts a decision needs as a
  `structure` with `Bool`, `Nat`, `Date`, `Option _`, `List _` and enumeration
  fields, each with a docstring quoting the statutory language it stands for.
  Enumerations are `inductive` with argument-less constructors. No functions in
  fields, no `String`, no `Prop` fields.
- **Fields are leaves.** A field is a question put to a person, and their
  answers are kept and reused across rules, so every field must be a fact
  that nothing encoded decides and that no other field decides:
  - *Never a field for a term that has a definition.* If a cited definition
    decides it, call the definition. A form built from your structure then asks
    what the definition asks.
  - *Never a second field for a fact that already has one.* A fact about a
    person, an act or a document belongs to the structure for that subject.
    Take the existing structure as a parameter or a field (`«人» : «民法».«人»`)
    instead of restating `«法人である» : Bool` in yours; the same field of the
    same structure is the same question wherever it is asked.
  - *No two fields that can contradict each other.* Alternatives that exclude
    one another are one enumeration field (`個人 | 内国法人 | 外国法人`), not
    several `Bool`s, so an impossible combination cannot be entered.
  - *Facts that matter only in one case sit behind that case.* Group them in
    their own structure (`«法人としての事実»`, `«個人としての事実»`) and guard
    every use with the case (`«民法».«法人» x.«人» ∧ …`). They are then neither
    asked nor able to change the result when the case does not apply. Do not
    use `Option` for "does not apply": `none` would silently pass.
- **Rules are `Prop`-valued `def`s** over those structures, built only from
  `∧ ∨ ¬ →`, `∃ x ∈ list, …`, `∀ x ∈ list, …`, `=`, `<`, `≤`, field access,
  `unless'`, `notYetElapsedYears`, `withinDaysBefore`, `Option.toList` and
  calls to other cited definitions. Nothing else compiles to the IR; the
  linter tells you when you stray.
- **Every `Prop` definition gets a `Decidable` instance** right after it:
  `instance (x : «T») : Decidable («P» x) := by unfold «P»; infer_instance`.
- **Terms.** On the definition that introduces a statutory term add
  `@[term "<日本語>" en "<English>"]`. Add `status "open"` when the statute
  leaves the meaning to judgment (「適切」「相当」「必要と認められる」) and
  `status "delegated"` when another instrument defines it (「内閣府令で定める」
  「政令で定める」). Both stay a Bool input on the facts structure with a docstring
  saying which instrument will refine it. Never resolve them yourself.
- **A term nothing encoded decides is a definition over one input.** For a
  delegated term, write the cited definition that reads the input and nothing
  else (`def «除外行為» (x : «行為») : Prop := x.«内閣府令で定める除外行為に該当する»`)
  and use the definition, never the field, in rules. The forms label the input
  with the term, and encoding the ordinance later means replacing that one
  body.
- **Terms the statute borrows.** 法人, 外国法人, 個人 and the like are not
  defined by the statute you are encoding. Use the definitions in the module
  of the instrument that governs them (`«民法».«法人»`,
  `Law/L129AC0000000089/Persons.lean`), which are `status "external"`
  placeholders over an input until that instrument is encoded. If the term you
  need has no placeholder yet, do not add a field for it: say so in the module
  header and stop, so the placeholder is added once, in the right module.
- **Conditions first.** In `A ∧ B` and `A → B` put the condition that decides
  whether the rest applies (「法人である場合において」) on the left. The forms
  ask `A` first and ask for `B`'s facts only if `A` leaves the matter open.
- **Mirror the statute's structure.** One definition per 号/イロハ where that is
  how the text is organised; a 項 that lists alternatives becomes a disjunction
  of the item definitions. Keep the docstring of each definition a faithful
  paraphrase of the provision, in Japanese.
- **Scope.** Encode substantive conditions (who may, who must, what disqualifies).
  Do not encode procedural duties of the authority (notify within N days,
  publish, keep a register) or penalties; say in the module header that they are
  left out so the coverage report shows them as not encoded.
- **Do not edit other modules.** If you need a fact that an existing structure
  lacks, define a new structure in your module and say so in the header.
- **No `sorry`, no `native_decide`, no `axiom`, no `unsafe`, no `partial`.**

## The tests

```lean
import Law

open Horei «銀行法»

-- concrete cases, each with a docstring saying which provision it exercises
def «…» : «登録申請者» := { … }
example : «登録拒否事由» ⟨2026, 12, 4⟩ «…» := by decide
example : ¬ «登録拒否事由» ⟨2026, 12, 4⟩ «…» := by decide

-- the same cases recorded for the interpreter
#vector «登録拒否事由» ⟨2026, 12, 4⟩ «…»
```

Rules: at least one positive and one negative case per top-level rule; one
case per 号 showing that it alone triggers the rule; boundary cases for every
period (the day the period ends and the day after). Cases must be fully
determined literals (no free variables), so `decide` can run them.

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

## Style

- Two-space indentation, one field per line, docstrings on everything.
- Group with `/-! ## 第…条 -/` section comments per article.
- Keep lines under 100 columns where the Japanese allows.
