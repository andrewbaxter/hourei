import Horei.Date
import Horei.Duty
import Lean

/-!
# Entities, situations and duties between parties

The relational encoding (`plan-relational.md`). A situation is a set of
entities and the facts about them, rather than a tree of records:

* An **entity** of kind `K` is a `Ref K`: an identity and nothing else. The
  person kind is `«民法».«人»` (a `@[party]` structure; people and
  organizations alike); other kinds are structures marked `@[entity]`
  (a 調査, a カード等の交付等), with no fields.
* A **fact** is a field of a structure marked `@[situation]` whose type is a
  function of entities: `«年収» : Ref «民法».«人» → Nat` (about one entity),
  `«親会社である» : Ref «民法».«人» → Ref «民法».«人» → Bool` (between
  several), `«調査» : Ref «民法».«人» → List (Ref «調査»)` (introducing
  entities). A fact may return a plain record, provided the record mentions
  no person and no entity (it is then a bundle of facts about its arguments).
* A **rule** takes the situation and the entities it is about:
  `(w : S) («業者» «利用者» : Ref «民法».«人»)`. Its parties are its
  `Ref «民法».«人»` parameters; a role (利用者, 業者) is a definition the rule
  checks of a person, never a type.

Every question a form asks is then a fact applied to entities (「A の年収」),
and nothing about who a question concerns is inferred after the fact.
-/

namespace Horei

/-- An entity of kind `K` in a situation. Two references are the same entity
exactly when their ids are equal; the id carries no other meaning. -/
structure Ref (K : Type) where
  id : Nat
  deriving Repr, DecidableEq, Inhabited

/-- `named% "内閣総理大臣"`: the entity a statute names, the same in every situation
(a rigid designator). Its id is fixed by the name, above the ids a situation
gives its own entities, so a form or a test never collides with it. -/
syntax (name := namedRef) "named% " str : term

open Lean Elab Term in
@[term_elab namedRef] def elabNamedRef : TermElab := fun stx expected? => do
  match stx with
  | `(named% $s:str) =>
    let id := 2 ^ 48 + s.getString.hash.toNat % 2 ^ 40
    elabTerm (← `(Horei.Ref.mk $(Lean.quote id))) expected?
  | _ => throwUnsupportedSyntax

/-- Who owes a duty, or to whom it is owed: a person (kind `P`, «民法».«人»), an
organ of the state or of a local public body (kind `O`, «行政機関»), or no one. -/
inductive Party (P O : Type) where
  /-- A particular person of the situation. -/
  | person (p : Ref P)
  /-- An organ (内閣総理大臣, 金融庁長官, a 財務局長 …): the statute names it, or the
  rules on competence (権限の委任) decide which. -/
  | organ (o : Ref O)
  /-- No one in particular: a duty of public law owed to no identified
  person (an investigation before issuing a card). -/
  | none
  deriving Repr, DecidableEq

/-- A duty that has arisen: who owes it (`obligor`), to whom (`owedTo`), and
by when. A rule imposing a duty returns `Option (Duty P O)`: `none` when the
duty does not arise. The act the duty requires is fixed by the provision and
stated in its `@[term]`. -/
structure Duty (P O : Type) where
  obligor : Party P O
  owedTo : Party P O
  deadline : Deadline
  deriving Repr, DecidableEq

end Horei
