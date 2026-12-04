# 法令 in Lean

Japanese law encoded in Lean 4, one provision at a time, with every definition
tied to the exact element of the official e-Gov text it implements. The Lean
environment is the single source of truth; the explorer, forms, translations and
progress reports are all derived from it by export.

This repository holds the law: the Lean library and encodings, the pinned
statute snapshots, the IR contract (`horei-api`), the reference interpreter
(`horei-eval`, checked against Lean) and the encoding agents. The explorer, the
MCP server and the deployment live in
[hourei-web](https://github.com/andrewbaxter/hourei-web), which takes this
repository as a flake input (corpus, snapshots, and the two crates by path).

Status: library, first encoding (Banking Act, Chapter 7-6 registration rules),
IR export, Rust interpreter checked against Lean, agent runner with a
compile-and-feed-back loop (tested with canned answers; not yet run against
the API).

## Layout

```
lean/                 Lake project
  Horei/              the library (English identifiers)
    Source.lean       SourceKind, Instrument, Provision, Term
    Attr.lean         `instrument` command, @[provision], @[term]
    Rule.lean         unless' / anyOf / allOf — labelled rule shapes
    Date.lean         Date and statutory period predicates
    IR.lean           the first-order IR and the compiler from elaborated terms
    Vectors.lean      `#vector` — concrete cases recorded for differential tests
    Check.lean        linters (citation, IR), #check_axioms, #check_decidable
    Export.lean       #export_corpus → corpus.json
  Law/                encodings, one Lake module per article group
    L356AC0000000059/ 銀行法 (e-Gov law ID)
  Tests/              cases decided by `decide`, theorems, vectors, checks, export
crates/
  api/                serde mirror of the export: the contract with everything downstream
  eval/               IR interpreter (partial inputs → needed inputs), forms, vector check
  agents/             `horei-agents`: encoding agents — prompt, build, feed back, record
agents/               GUIDE.md (the agents' instructions); state.json and transcripts/ are generated
snapshots/<lawId>/    pinned e-Gov XML the encodings were written against
flake.nix             Lean build and corpus export (packages.corpus), crane build, checks
```

## How it fits together

1. **Lean** holds the law. `@[provision "52_61_5/1/1/3"]` ties each declaration
   to an e-Gov element; `@[term …]` records the source term, translations and
   whether it is open-textured or delegated. Concrete cases are `example … := by
   decide`; general properties are theorems.
2. **IR.** `Horei.IR.compileDecl` lowers each cited definition to a small
   first-order language (connectives, equality and order, `∃ x ∈ list`,
   structure fields, enumerations, options, dates, calls). What does not fit is
   exported with an `irError` and flagged by the `linter.irRequired` linter.
3. **Vectors.** `#vector «登録を拒否されない» «基準日» «清廉な法人»` records the
   rule, its arguments as literal IR, and the truth value Lean computes.
4. **Export.** `#export_corpus` writes `corpus.json`: instruments, declarations
   (citation, term, type, docstring, source lines, dependencies, IR), vectors.
5. **Rust.** `horei-eval` interprets the IR. Inputs may be unknown; connectives
   short-circuit around unknowns and the result lists exactly the inputs that
   still matter, which is what the forms ask for next. `cargo test` (and
   `nix flake check`) fails if the interpreter disagrees
   with Lean on any vector.
6. **Agents.** `horei-agents plan <lawId>` lists articles with unencoded
   elements. `horei-agents run <lawId> <article>` sends the guide, the law's
   existing vocabulary and the article text (every element prefixed with its
   citation path) to a model, writes the two files it returns into the Lake
   project, runs `lake build`, and sends compiler errors and linter warnings
   back until the build is clean; then the exported vectors are run through the
   interpreter and any new declaration without IR is sent back too. A final
   pass asks the model to translate the Lean back into Japanese prose and list
   where it is narrower or broader than the statute, saved with the transcript
   for the human reviewer. Failed attempts are rolled out of the tree. There is
   no official Rust SDK, so the Messages API is called over plain HTTP.
   `--fake-response FILE` exercises the loop without a key; `queue <lawId>`
   works through every article with unencoded elements, largest first.
   Cost: the guide and the law's vocabulary go as cached system blocks;
   `--model` is a ladder (default `claude-haiku-5-5,claude-sonnet-5-5,claude-opus-5-5`)
   and a stronger model takes over the same conversation only after the cheaper
   one has spent its `--attempts`; `--review-model` picks who writes the
   back-translation review (default: top of the ladder). `--workers N` runs N
   articles at once, each in its own copy of the Lake tree under `agents/work/`,
   and integrates each success into the main tree one at a time, rebuilding
   there so two workers cannot land clashing names. Token use is recorded per
   task and summed by `status`.

## Conventions

**Names.** Everything the library provides is English (`Date`, `provision`,
`#check_axioms`). Everything that comes from a statute is Japanese, written as
«guillemet-quoted» identifiers because Lean only accepts ASCII and Greek-like
letters in bare identifiers: `«登録申請者»`, `«第一号該当»`. Attribute keywords
cannot be Japanese at all (Lean parses them as identifier-like symbols), so the
split is a rule, not a preference.

**Citations.** Every `def`, `theorem`, `structure` and `inductive` in a `Law`
module carries `@[provision "52_61_5/1/1/3"]`: article, paragraph, item and
subitems as e-Gov `Num` values. The linter rejects uncited declarations and
the site generator in
[hourei-web](https://github.com/andrewbaxter/hourei-web) rejects citations that match no element of the snapshot. The
instrument is named once per file:

```lean
instrument "356AC0000000059" "356AC0000000059_20260812_508AC0000000064" "法律" "銀行法"
```

**Terms.** `@[term "電子決済等代行業" en "electronic payment intermediary services"]`
records the source term and translations. `status "open"` marks open-textured
terms (「適切」), `status "delegated"` marks terms another instrument defines
(「内閣府令で定める」). Both are exposed as inputs until that other source is
encoded; when it is, its reading is a separately cited definition that refines
the leaf. Nothing is ever edited to absorb another authority's interpretation.

**Source tiers.** `SourceKind` distinguishes statute, cabinet orders,
ordinances, public notices, local ordinances, administrative guidance and case
law. Administrative guidance (FSA Supervisory Guidelines and the like) is not
law: it records how one authority reads a term when it is the one applying it,
and is encoded as that authority's qualified reading, never merged into the
statute tier.

**Rules are decidable and executable.** Every predicate has a `Decidable`
instance (`#check_decidable` enforces it) so concrete cases run with `decide`,
and every cited definition compiles to the IR so the same rule runs in the
browser. The two evaluators are kept honest by the vectors.

**Procedural duties** of authorities (notify within N days, keep a register) are
not encoded yet; the explorer shows them as not yet encoded rather than hiding
them.

## Build

```sh
nix develop                      # Lean, Rust
cd lean && lake build            # library, encodings, tests, checks, .lake/build/corpus.json
cd .. && cargo test              # interpreter vs Lean vectors (reads lean/.lake/build/corpus.json)
cargo run -p horei-agents -- plan 356AC0000000059 --article 52_61    # what is left to encode
ANTHROPIC_API_KEY=… cargo run -p horei-agents -- run 356AC0000000059 52_61_7
nix build .#corpus               # the export, as hourei-web consumes it
nix flake check                  # Lean build, differential tests, clippy, fmt
```

Fetching a snapshot:

```sh
curl 'https://laws.e-gov.go.jp/api/2/law_data/<law_revision_id>?response_format=xml' -o snapshots/<lawId>/<law_revision_id>.xml
```

## License

0BSD. Statute text is not subject to copyright (著作権法 第十三条).
