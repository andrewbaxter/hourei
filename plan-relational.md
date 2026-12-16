# Plan: relational encoding of situations

Status: design, with the pilot (step 1) implemented on 2026-12-16 — see
"Pilot" at the end for what was built and what it changed in this plan.

## Why

Law draws boundaries **around** parties (what a person is, has, did: 個人である,
登録を受けた, 年収) and **between** them (who did what to whom: 交付した,
親会社である, a duty owed by one to another). The encoding today describes a
situation as a **tree** of nested Lean structures, one tree per rule input.
A tree can say "around" (fields under a node) but not "between": anything two
facts share must be copied into both branches or owned by one side. So:

- **Identity is lost.** The same person appears as «民法».«人» under
  `行為 › 交付等 › 交付又は付与 › 交付又は付与を受けた者` and again, implicitly,
  as the owner of `調査 › 調査により得られた事項` (第三十条の二). Nothing says
  they are one person, and nothing could: paths do not carry identity.
- **Facts about a person float free.** A fact bundle about one person
  («包括支払可能見込額の算定の基礎») sits under a transaction, so its questions
  have no subject ("What is the 生活維持費?" — whose?).
- **The explorer guesses.** Party lists, letters, "about" lines and the
  shown-party filter (`Interpreter::read_fields`, matched by field name) are
  all inferred from tree shape after the fact. `@[party]`/`@[aspect]` and the
  `party-duplicate` check are patches on the same gap.

The fix is to encode the situation the way the law describes it: a set of
entities, the facts about each, and the relations among them, with each rule
a condition over that structure whose free variables are its parties. Then
every question names whom it is about because the encoding says so, and the
explorer infers nothing.

## The model

A **situation** is a first-order structure:

1. **Entities**, each of a **kind**. The person kind is «民法».«人» (people
   and organizations alike: the kind is "legal subject"; 個人/法人 is an
   attribute). Other kinds are the things the text treats as individuals that
   can be mentioned more than once: カード等, 契約, 調査, 交付等, 信用情報,
   登録, 処分 … An entity has no content of its own; it is an identity.
2. **Attributes**: facts about one entity — functions `Ref K → T`
   (年収 of a person, 交付又は付与の日 of a 交付等, 種別 of a person).
3. **Relations**: facts about several entities — functions
   `Ref K₁ → Ref K₂ → … → T` (親会社である: 人 → 人 → Bool,
   密接な関係: 人 → 人 → Bool).
4. **Events and acts** that can happen more than once between the same
   participants are entities themselves (a 交付等, a 調査, a 届出), with
   attribute functions for their participants (`交付をする者 : Ref 交付等 →
   Ref 人`) and their details (date, 極度額). A relation function returning
   a list introduces them: `交付等 : Ref 人 → Ref 人 → List (Ref 交付等)`
   ("each 交付等 by B to A").
5. **Time**: a fact that holds over a period takes the date as an argument
   (`指定を受けている : Ref 人 → Date → Bool`) or is an event with dates, as
   the text frames it. Either way the date is explicit in the fact.

**Roles are not kinds.** 利用者, 包括信用購入あつせん業者, 銀行, 役員 are
defined terms: predicates over a person in a situation (第二条 defines 利用者
by a 交付 relation). A party is a `Ref «人»`; its role is the rule
parameter's term plus the definition the rule checks (the `subject` and
`party` checks already require calling it). So «銀行法».«主体»,
«登録申請者», «金銭を預け入れた者» and the like dissolve into attributes of
a person; `@[party]` and `@[aspect]` go away.

A **rule** takes the situation and its parties:

```lean
def «第一項の義務» (w : «第三十条の二の事実»)
    («包括信用購入あつせん業者» «利用者» : Ref «民法».«人»)
    (a : Ref «カード等の交付等又は極度額の増額») : Option Duty
```

Its parties are exactly its `Ref «人»` parameters, plus persons it reaches
through list-valued facts ("each 役員 of A"), which the form introduces as
the user lists them. Every fact the rule reads is an application of a
situation function to entities it holds, so the question is that application:
`w.«年収» A` is "What is A's 年収?", `w.«親会社である» A B` is "Is A B's
親会社?".

**Outputs** are relational too. A duty names its obligor and to whom it is
owed:

```lean
structure Horei.Duty where
  obligor : Ref «民法».«人»
  owedTo : Horei.Counterparty     -- a person (Ref), an authority (named constant), or none
  deadline : Deadline
```

The result reads "B must … to A by 2026-12-31" instead of "a duty arises".
This replaces the docstring-only statement of obligor/obligee in
`Horei/Duty.lean`.

## Encoding in Lean

### References

```lean
/-- An entity of kind `K`. Equality is identity. -/
structure Horei.Ref (K : Type) where
  id : Nat
  deriving Repr, DecidableEq, Ord
```

`K` is a marker type per kind (`@[kind] structure «民法».«人»` with no
fields; `@[kind, party]` marks kinds whose entities are legal subjects, which
the form letters A, B, …; other kinds are labelled by their term and a number,
"カード等 1").

### Situation signatures

Facts are fields of **situation structures** whose fields are functions of
entities. Each fact is declared once, in the module of the provision that
first needs it, with its term (as today, `attribute [provision …, term …]`):

```lean
/-- 第二項: 包括支払可能見込額の算定に関する事実。 -/
@[situation]
structure «包括支払可能見込額の事実» where
  «調査の対象» : Ref «包括支払可能見込額の調査» → Ref «民法».«人»
  «調査により得られた資産によらない支払可能額» : Ref «包括支払可能見込額の調査» → Nat
  «調査により得られた生活維持費» : Ref «包括支払可能見込額の調査» → Nat
```

Rules that need facts from several places take a situation that `extends`
them (Lean 4 structures allow several parents with shared ancestors), and
pass the parent projection to callees:

```lean
@[situation]
structure «第三十条の二の事実» extends «包括支払可能見込額の事実», «カード等の交付等の事実» where
  «調査» : Ref «民法».«人» → Ref «民法».«人» → List (Ref «包括支払可能見込額の調査»)
  «調査をした日» : Ref «包括支払可能見込額の調査» → Option Date
  …
```

Plain records stay for **values** that are not about anyone (an amount with
its currency, a Deadline, an address); a record may not contain a
`Ref`-free copy of an entity or a person, and may not contain a fact about a
person. That is what the checks below enforce.

### Rules and definitions

Rules take `(w : S)` plus `Ref` parameters, named by their role term. A
defined role is a predicate on a person in a situation:

```lean
@[provision "2/1/2", term "利用者" en "user"]
def «第一項の利用者» (w : «カード等の交付の事実») (p : Ref «民法».«人») : Prop :=
  ∃ k ∈ w.«交付又は付与を受けた» p, «第一項のカード等» w (w.«物又は符号» k) ∧ w.«購入等をしようとする» k
```

Tests build a concrete situation with functions (`{ «年収» := fun | ⟨0⟩ => 3000000 | _ => 0, … }`)
and `decide` as now.

## Worked example: 第三十条の二

Today: `«調査に基づく包括支払可能見込額» (s : «包括支払可能見込額の調査»)`
asks "What is the 府令で定める資産によらずに…の見込額?" and "What is the
生活維持費…?" with no subject, while the rule of 第一項 lists the credit
agency and the information's 本人 as parties but not the 利用者 (who is
inside an enum constructor argument).

Relational:

- Kinds: «民法».«人» (party), «包括支払可能見込額の調査», «カード等の交付等又は極度額の増額»,
  «信用情報», «カード等».
- `«調査に基づく包括支払可能見込額» (w : «包括支払可能見込額の事実») (c : Ref «包括支払可能見込額の調査») : Nat`
  — it is a property of an investigation, as the text says
  (「調査により得られた事項を基礎として算定した」). Its form shows
  "A — 利用者 (調査の対象 of 調査 1)" and asks "What amount did 調査 1 find
  A could pay without 府令で定める資産?" — subject explicit.
- `«包括支払可能見込額» (w) (利用者 : Ref 人) : Nat` is the person's actual
  amount, distinct from what an investigation found; the two were conflated
  in one record before.
- 第一項: `(w : «第三十条の二の事実») (業者 利用者 : Ref 人) (a : Ref «交付等又は増額»)`.
  The 交付等 refers to both persons (`w.«交付等をする者» a = 業者`, checked
  by the rule); the investigation is found with `w.«調査» 業者 利用者`. The
  person appears once; 調査, 交付等 and 信用情報 all point at that one Ref.
- 第三項: `w.«保有する者» u` returns the credit agency's Ref, so the agency is
  a party ("C — 指定信用情報機関"), and `w.«本人» i = 利用者` states that the
  information is about the 利用者, which the tree could not say at all.
- Duty output: `obligor := 業者, owedTo := .none` (第一項: the duty is not owed
  to the 利用者 as a claim) — the form shows "B must investigate A's … before
  the 交付等".

## Changes by component

**Horei (Lean library).** `Ref`, `@[kind]`, `@[kind, party]`, `@[situation]`,
`Duty`/`Counterparty`; export of kinds and situation signatures (each field
with its argument kinds and term); remove `@[party]`, `@[aspect]`.

**IR, export, evaluator** (`crates/api`, `crates/eval`).
- `Ty::Ref { kind }`, `Value::Ref(u32)`; situation types export as records of
  `Ty::Fn` fields (already in the IR).
- Inputs: a situation value is a set of **tables**, fact → (argument refs →
  value), plus the entity list with kinds. Unknowns are keyed by
  `(fact, args)` instead of a field path, so `next` yields applications
  ("年収 of A") and the form asks exactly those.
- A list-valued fact answered by the user introduces new entities (the form
  allocates ids). Well-formedness: every Ref in the inputs names a listed
  entity of the right kind; the evaluator rejects anything else. In the form
  this holds by construction (refs are chosen, never typed).
- `FormField`/`FieldKind::Record.party/term`, `aspect`, `facts()`'s
  "direct" machinery are replaced by the situation signature: each fact has
  its term, argument kinds and argument role names.

**Explorer.**
- Parties panel = the rule's `Ref «人»` parameters (named by their terms),
  then persons introduced by list answers ("B1 — 役員 of A").
- A question is generated from the fact's term and its arguments' letters:
  one argument "A's 年収"; several arguments list each role slot by the
  fact's parameter names ("交付する — 交付をする者: B, 交付を受けた者: A"),
  never by guessing particles.
- "This is me" binds a party parameter to the profile's person; the profile
  is attributes of that person by fact name, so it carries over to every rule
  that reads the same facts (today it is per structure type).
- Delete the party scan, path-template lettering, aspect handling and
  `read_fields` (added 2026-12-16 as a stopgap).
- Inputs in the URL become the tables (same `in=` parameter; old links stop
  resolving, acceptable).

**Lint (`crates/lint`) and the guide (`agents/GUIDE.md`).**
- `embedded-person` (mechanical): no structure other than a situation has a
  field whose type mentions «民法».«人» or a party kind except through `Ref`.
- `situation-only-facts` (mechanical): a rule parameter is a situation, a
  `Ref`, or a value type (Date, Nat, enum…); fact bundles as parameters are
  gone.
- `fact-subject` (heuristic, review): a fact taking no person argument whose
  term or docstring names a defined person term (「利用者の…」) is flagged; the
  encoder fixes it or allows it with a reason. Inference happens here, once,
  and its outcome is recorded in the encoding — never at display.
- `party-duplicate`, `party`-the-attribute logic: removed (a person can no
  longer arrive by two paths); the `party` *check* (a named counterparty is
  checked with its definition) stays.
- `unnamed-question` becomes "every situation fact has a term"; `term-text`
  unchanged.

## Migration

Scale (2026-12-16): about 2,150 structures, 1,000 inductives and 15,800
definitions across 割賦販売法, 銀行法, 銀行法施行令 and 銀行法施行規則, 200
person-typed fields, 83 `party` and 50 `aspect` marks, and their tests.

1. **Pilot** (one person, not workers): Horei + IR + evaluator + explorer on
   第三十条の二, 第三十条の二の二, 第三十五条の三の三 (shared 生活維持費) and the
   銀行法 52_61 cluster (the earlier party pilot). Must show: decide-based
   tests on function-valued situations stay fast; `#vector` exports
   situations (argument values with `Lam`); the form asks with subjects for
   every fact; duty results name obligor and counterparty. Anything that fails
   here changes this plan before step 2.
2. **Guide, brief and checks** written from the pilot's actual code.
3. **Worker migration** by law in dependency order (民法 kinds → 割賦販売法 →
   銀行法 → 施行令 → 施行規則), in the existing tx/migrate harness: per scope,
   build situations, convert rules and tests, keep vectors and test results
   identical, bring the new checks to zero. One full corpus rebuild per law.
4. **Cleanup**: remove the old attributes, checks and explorer code; bump
   `IR_VERSION` and the decls format (old readers cannot read `Ref`).

## Decisions for review

- **Situation-of-functions** (above) over the alternatives:
  - *Tree plus references* (keep records, replace embedded persons with
    `Ref` fields): references inside records keep "between" facts owned by
    one side, and each rule must check by hand that a record's refs are its
    parties — forgetting is a silent misencoding.
  - *Relations indexed by entities at the type level* (`«交付» g u` as a
    dependent type): exact for fixed parties, but lists ("each 役員") and
    existentials need dependent functions the IR and evaluator cannot carry.
- **Roles are predicates, persons are one kind.** A party is never typed by
  its role; the role is the parameter's term and the definition it checks.
- **Events are entities** when they can recur between the same participants;
  a plain relation (Bool/value function) otherwise.
- **Duties carry obligor and counterparty** as data.

## Pilot (2026-12-16)

### Built

- **Horei** (`Horei/Relation.lean`): `Ref K`, `Party P` (`person r` /
  `authority` / `none`), `Duty P` with `obligor : Party P`, `owedTo : Party P`
  and `deadline`. Attributes `@[entity]` (a kind) and `@[situation]` (a
  structure of facts), exported as `entity` / `situation` flags. `Ref`, `Party`
  and `Duty` are library types: no new IR type was needed (`Ref K` exports as
  the structure `Horei.Ref` applied to the kind).
- **IR**: a structure field of function type now exports as `fn` (the field
  type telescope used to swallow the function's own arguments: a latent bug no
  existing structure hit). Fields carry `args`, the fact's argument names when
  the encoding names them.
- **Evaluator**: `PathSeg::App(ids)` (`w.年収(0)`), `Value::Table` (rows of
  argument ids → value). An unknown fact applied to known entities is the
  question `path(ids)`; a table without the row is the same question. Test
  vectors are run with their arguments as written, so a situation written
  with `fun` is applied as a closure. `relational(fn)` describes a rule's
  parameters (situation / entity / value), `question(fn, path)` resolves a
  question to its fact, entities and answer control, `situation_facts(ty)`
  lists a situation's facts for the profile. `FieldKind::Ref` is the control
  for an entity answer. The term index sees through applications, so
  `def X (w) (p) := w.f p = true` gives `f` its term as before.
- **Explorer** (`crates/explorer/src/app/relational.rs`): parties are the
  rule's entity parameters (A, B, …) and persons introduced by answers
  ("C — 役員 of A"); questions appear as the evaluator asks for them, each
  with its subject; an entity answer picks a known entity or a new one; the
  URL carries the tables (`in=`) and the entity kinds (`ent=`); "this is me"
  stores answers about the bound person by fact and fills them into any rule
  reading the same fact; a duty result names who owes it to whom.
- **Encodings**: 銀行法 第五十二条の六十一の五 (refusal of registration: the
  applicant and each 役員), 第五十二条の六十一の四 (registration and notice),
  第五十二条の六十一の十七 (cancellation), and the constructors of 第五十二条の
  六十一の十八 and 第六十二条 that referred to 第五十二条の六十一の十七; their
  tests. Fixture law 試験法 第十二条 exercises the same in the Rust tests.

### What the pilot changed in this plan

- **Not 第三十条の二 first.** Its 包括信用購入あつせん業者 and 利用者 rest on
  第二条's 取引 records, which embed 購入者 and 販売業者: a faithful
  relational 第三十条の二 needs 第二条 relational first. The migration order is
  by definitions, not by article number: the defining articles (第二条 of each
  law) go first, then their users.
- **Attach, don't dissolve, shared person-free records.** A record that
  describes one person and mentions no other (`«銀行法».«自然人»`,
  `«民法».«人»`, `«個人である申請者の事実»`) becomes the value of one fact
  (`«自然人としての事実» : Ref 人 → «自然人»`). Its rules and the delegated
  definitions filled on it (施行規則) stay as they are. Only records that hold
  other persons or between-facts must be dissolved.
- **Self-copies are not read.** A record with a copy of its own person
  (`«個人である申請者の事実».«本人»`, the old `aspect`) can be attached only if
  no rule reads the copy; the check below enforces it.
- **Enums carrying fact records** (a penalty's violations, the causes of a
  deletion) carry the entity (`Ref`) instead; the rule over them takes the
  situation. Expect this wherever a provision enumerates events of other
  provisions (罰則, 抹消, 取消し).
- **Obligors can be authorities.** `Duty.obligor` is a `Party`, not a `Ref`:
  most duties in the corpus are the 行政庁's.
- **Name clash:** a fact may not share its name with a kind in the same
  situation (the field shadows the type in later field types).
- **Facts that take non-entity arguments** (a date) are evaluated but cannot
  be asked yet (`App` holds entity ids only); the pilot has none.

### Step 2 (done 2026-12-16): guide and checks

`agents/GUIDE.md` has a section **Persons, organs and the situation** and the
rules it changes (fields, duties, checks). Checks in `crates/lint`:
`embedded-person` (no person inside a fact's value, except the one person's own
record for a fact about them alone; this subsumes the planned `self-copy-read`),
`situation-only-facts` (a situation's fields are facts of entities; a rule
taking a situation takes persons only as `Ref`), `term-text` on `actor`.
`fact-subject` is not a separate check: a fact must take an entity argument
(`situation-only-facts`), so a fact without a subject cannot be written.
`party-duplicate`, `@[party]`'s lettering and `@[aspect]` stay until the
migration removes the last tree-shaped party.

### Decisions after the pilot (2026-12-16)

The rule is the theoretical model wherever expressivity differs. That settled:

- **Organs are entities** (`«国家行政組織法».«行政機関»`), statute-named ones are
  constants (`named%`), powers are entities named by the provisions conferring
  them, and competence is computed (銀行法 第五十九条 `«権限を行う行政機関»`). A
  duty's obligor is the competent organ (`Party.organ`). The 政令's choices stay
  delegated facts of the power until the 政令 is migrated.
- **Facts take values as arguments** (`Ref 人 → Date → Bool`): question keys and
  table rows hold `AppArg` (an entity id or a value's JSON).
- **List facts are complete sets**; the forms say so (「挙げたものがすべてであると
  して判断します」).
- **Identity:** each `Ref` is one entity; the forms offer existing entities
  (and the named ones of the kind) before a new one.
- **Multi-argument facts** name their arguments; the forms label each.
- **Situation scope:** a rule takes the situation that extends everything it
  reaches, even if most of it is unread for a given case (第六十二条).
- **Export format** version 4 (`IR_VERSION`), declarations format 2.

Known hybrid edges, each a `lint: allow` naming the article whose migration
removes it: `«個人である申請者の事実»` (holds its person's `«自然人»`; seven
articles of 施行令・施行規則 and 法第五十二条の六十一の三十 take it),
第五十二条の六十一の十八 (廃業等の事実 of 第五十二条の六十一の七), 第六十二条 (the
violations of eight other articles). The bureau heads (財務局長 …) are not yet
constants: 施行令 第十七条の二 enumerates them and is migrated with the 政令.

### Verified (2026-12-16)

Full `lake build` (all 7,364 corpus vectors and the fixture's agree with the
interpreter, closures included); every Rust test in `laws/`; the lint checks on
the converted modules show no finding the pilot introduced (`duty-form` now
accepts `Option (Duty …)`, `party` accepts a rule's entity parameter named by
the term, `field-is-defined` applies to truth-valued facts only). In the
explorer: the 登録拒否事由 form lists A — 登録申請者, then B — 役員 of A once
A's officers are answered, and asks B's disqualification facts of B; the
第二項 notice form reports "the authority owes it to A".

### Open from the pilot

- **Question wording (resolved 2026-12-16).** A fact is asked of the entity it
  is about, but that entity is not always the term's grammatical subject:
  「登録を拒否した」 is asked of the applicant while the 内閣総理大臣 refuses.
  The term records its statutory subject when it is someone else
  (`term "登録を拒否した" actor "内閣総理大臣"`), and the form then asks with
  the entity as topic: 「Aについて、内閣総理大臣が登録を拒否したか。」 /
  "Regarding A: is it true that 内閣総理大臣 refused the registration?".
  `term-text` checks that the actor is named in the cited article. Marked in
  the pilot: the authority's acts and judgments in 第五十二条の六十一の四・五・十七
  (14 terms). The guide says so; the actor itself is modelled as an organ entity
  (see "Decisions after the pilot").
- A fact read through a person-free record (`«人としての事実»` › 種別) is asked
  under "About: 人としての事実 of A"; acceptable, but the record's own label is
  encoding vocabulary, not statute.

## Step 3: the migration (started 2026-12-16)

Converting in place breaks every user of a converted record at once (the pilot
had to pull in four other articles for one). So the corpus is **re-encoded
into a parallel tree**, article by article in dependency order, the way it was
first translated:

- `lean/LawR/` (library `LawR`) and `lean/TestsR/` hold the new encoding; the
  old `lean/Law/` keeps building and serving until the new tree is complete.
  Placeholders (民法 persons, organs) and the pilot modules are copied in first.
- Each task is one module of the old tree, re-encoded per the guide's
  **Persons, organs and the situation**, with the old module as the reference
  for readings, terms and citations, and its tests ported (every case and
  vector kept). Cross-module structures dissolve into situation facts declared
  once, in the module of the provision that first needs them.
- The dispatcher (`tx/rel.py`, brief `tx/WORKER-REL.md`) orders tasks by the
  old import graph (definitions first), with the placeholder mechanism for
  cycles, per-worker build trees, and check/integrate against `LawR`.
- When every task is integrated: delete `lean/Law`, rename `LawR`→`Law` and
  `TestsR`→`Tests`, remove `@[party]`/`@[aspect]`/`party-duplicate` and the
  explorer's tree-form party code, rebuild, regenerate content.
