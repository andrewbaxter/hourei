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

## Style

- Two-space indentation, one field per line, docstrings on everything.
- Group with `/-! ## 第…条 -/` section comments per article.
- Keep lines under 100 columns where the Japanese allows.
