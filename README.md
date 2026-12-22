# 法令 in Lean

Japanese law encoded in Lean 4, one provision at a time, with every definition
tied to the exact element of the official e-Gov text it implements. The Lean
environment is the single source of truth; the explorer, forms, translations and
progress reports are all derived from it by export.

This repository holds the law and produces the site's content: the Lean
library and encodings, the pinned statute snapshots, the IR contract
(`horei-api`), the reference interpreter (`horei-eval`, checked against Lean),
the content generator and publisher (`horei-site`) and the encoding agents.
The explorer, the MCP server and the deployment live in
[hourei-web](https://github.com/andrewbaxter/hourei-web), which builds its
interpreter from these crates (this repository is its `laws/` submodule) and
shows whatever this repository last published, so a change to the corpus
reaches the site without a web deploy.

Status: library, first encoding (Banking Act, Chapter 7-6 registration rules),
IR export, Rust interpreter checked against Lean, agent runner with a
compile-and-feed-back loop (tested with canned answers; not yet run against
the API).

## Layout

```
lean/                 Lake project
  Horei/              the library (English identifiers)
    Source.lean       SourceKind, Instrument, Provision, Term
    Attr.lean         `instrument` command, @[provision], @[term], @[applies], @[defines]
    Rule.lean         unless' / anyOf / allOf — labelled rule shapes
    Date.lean         Date, calendar arithmetic, Civil Code periods
    Duty.lean         Deadline (duties) and Sanction (penalties)
    IR.lean           the first-order IR and the compiler from elaborated terms
    Vectors.lean      `#vector` — concrete cases recorded for differential tests
    Check.lean        linters (citation, IR), #check_axioms, #check_decidable
    Export.lean       what corpus.json holds
    ExportWrite.lean  #export_corpus → corpus.json, repeated vector values shared
  Law/                encodings, one Lake module per article group
    L356AC0000000059/ 銀行法 (e-Gov law ID)
  Tests/              cases decided by `decide`, theorems, vectors, checks, export
crates/
  api/                serde mirror of the export: the contract with everything downstream
  eval/               IR interpreter (partial inputs → needed inputs), forms, vector check
  site/               `horei-site`: the explorer's data from the export and the snapshots,
                      citation checks, publishing to the content bucket
  agents/             `horei-agents`: encoding agents — prompt, build, feed back, record
agents/               GUIDE.md (the agents' instructions); state.json and nosync/transcripts/ are generated
snapshots/<lawId>/    pinned e-Gov XML the encodings were written against
default.nix           Lean build and corpus export (corpus), the site data (site-data),
                      crane builds, checks; plain Nix pinning nixpkgs and crane (no flake:
                      the repository is SHA-256, which flakes' git fetcher cannot read)
shell.nix             the development shell
```

## How it fits together

1. **Lean** holds the law. `@[provision "52_61_5/1/1/3"]` ties each declaration
   to an e-Gov element; `@[term …]` records the source term, translations and
   whether it is open-textured or delegated. Concrete cases are `example … := by
   decide`; general properties are theorems.
2. **IR.** `Horei.IR.compileDecl` lowers each cited definition to a small
   language (connectives, equality and order, arithmetic, bounded
   quantification and list operations, structures and inductives with type
   parameters, options, matches, dates and periods, closures, calls). Proofs
   are erased. Uncited recursive functions, the library's included, become
   auxiliary functions specialised to the types they are used at and are
   exported next to the rules. What does not fit is exported with an
   `irError` and flagged by the `linter.irRequired` linter.
3. **Vectors.** `#vector «登録を拒否されない» «基準日» «清廉な法人»` records the
   rule, its arguments as literal IR, and the truth value Lean computes.
4. **Export.** `#export_corpus` writes `corpus.json`: instruments, declarations
   (citation, term, type, docstring, source lines, dependencies, IR), vectors.
   Values that recur across vectors are written once, in `values`, and
   referred to as `{"ref": n}`; `horei-api` shares them on load.
5. **Rust.** `horei-eval` interprets the IR. Inputs may be unknown; connectives
   short-circuit around unknowns and the result lists exactly the inputs that
   still matter, which is what the forms ask for next. `cargo test` (and
   `nix-build -A checks`) fails if the interpreter disagrees
   with Lean on any vector.
6. **Agents.** `horei-agents plan [<lawId>…]` lists articles with unencoded
   elements (of every snapshot law when none is named) in dependency order:
   an article comes after the articles it relies on, found by horei-lint from
   cross-references (「…に規定する」, 「…の規定により」, 「法第二条」, across the
   Act, its 施行令 and 施行規則) and from uses of terms defined law-wide
   (「この法律において「X」とは」, 「（以下「X」という。）」). Articles that rely
   on each other are listed together as a cycle, the most-used first; otherwise
   larger articles go first. `← …` names the unencoded articles each one waits
   on. `horei-agents run <lawId> <article>` sends the guide, the law's
   existing vocabulary and the article text (every element prefixed with its
   citation path) to a model, writes the two files it returns into the Lake
   project, runs `lake build`, and sends compiler errors and linter warnings
   back until the build is clean; then the exported vectors are run through the
   interpreter and any new declaration without IR is sent back too. A final
   pass asks the model to translate the Lean back into Japanese prose and list
   where it is narrower or broader than the statute, saved with the transcript
   for the human reviewer. Failed attempts are rolled out of the tree. There is
   no official Rust SDK, so the Messages API is called over plain HTTP.
   `--fake-response FILE` exercises the loop without a key; `queue <lawId>…`
   works through every article with unencoded elements in that order; with
   `--workers N`, a worker only starts an article once everything it waits on
   has finished (done, blocked or failed).
   Cost: the guide and the law's vocabulary go as cached system blocks;
   `--model` is a ladder (default `claude-haiku-5-5,claude-sonnet-5-5,claude-opus-5-5`)
   and a stronger model takes over the same conversation only after the cheaper
   one has spent its `--attempts`; `--review-model` picks who writes the
   back-translation review (default: top of the ladder). `--workers N` runs N
   articles at once, each in its own copy of the Lake tree under `agents/nosync/work/`,
   and integrates each success into the main tree one at a time, rebuilding
   there so two workers cannot land clashing names. Token use is recorded per
   task and summed by `status`. The article text comes from the snapshots
   (`--snapshots`) and the corpus from the Lake build, and a citation that
   names no element of the snapshot goes back to the model like a build error.
7. **Content.** `horei-site generate` writes the explorer's data: the export,
   each law's tree with coverage per element, and the same for every view;
   tables are rows of cells and appendices (別表, 様式) are citable. It fails
   when a citation matches no element of its snapshot (`checks.site` runs it on
   the corpus, `checks.views` on the fixture's history). On `main`, CI then
   runs `horei-site publish`: the files go to `content/<id>/` in the content
   bucket (`id` hashes them, so a version never changes) and `latest.json`
   names the new version last, with a generation precondition, so the site
   switches atomically and two publishes cannot overwrite each other unseen.
   Pushes to `main` run one at a time, newest waiting run first, so an older
   commit never replaces a newer one. The ten newest versions are kept.
   hourei-web's server follows `latest.json` within a minute. Each version
   also keeps its own manifest (`content/<id>/manifest.json`) and records two
   format versions: the export's (`irVersion`; `Horei.IR.version` and
   `horei_api::IR_VERSION`, bumped together and checked by a test) and the
   rest of the data's (`siteVersion`, `horei_api::SITE_VERSION`, written to
   the data directory's `format.json`; bump it when the law trees or indexes
   change in a way an older explorer cannot render). A site refuses a version
   newer than it reads and shows the newest kept version it can read, with
   the reason on every page, so an IR or data format change appears once
   hourei-web is deployed against it; until then the site stays on the last
   version it reads (as long as publishing keeps that version).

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
[hourei-web](https://github.com/andrewbaxter/hourei-web) rejects citations that match no element of the snapshot.
Appendices are cited by title (`別表第一`), a 別表's rows by number
(`別表第一/3`). The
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

**Delegations.** The instrument answering a delegated term says so with
`@[defines «銀行法».«X»]` on the declaration that answers it (`defines part`
when several provisions answer it together), or the delegating term's body
calls that declaration directly. Either way the export links the two, so the
explorer shows the delegated term as filled in and where. On administrative
guidance or case law the same link is recorded as that authority's reading.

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

**Duties, periods and penalties** use the library vocabulary in
`Horei/Date.lean` and `Horei/Duty.lean`: Civil Code periods (民法 第百四十条〜
第百四十三条), duties as `Option Deadline`, penalties as `Sanction`. **準用** is
encoded by calling the applied provision's definitions, with
`@[applies "52_45/5" reading "A" "B"]` recording the 読み替え.

## Build

```sh
nix-shell                        # Lean, Rust
cd lean && lake build            # library, encodings, tests, checks, nosync/build/corpus.json
cd .. && cargo test              # interpreter vs Lean vectors (reads lean/nosync/build/corpus.json)
cargo run -p horei-agents -- plan 356AC0000000059 --article 52_61    # what is left to encode
ANTHROPIC_API_KEY=… cargo run -p horei-agents -- run 356AC0000000059 52_61_7
nix-build -A corpus              # the export
nix-build -A site-data           # the explorer's data (fails on a citation with no element)
cargo run -p horei-site -- generate --out /tmp/data               # the same, from the local build
cargo run -p horei-site -- publish --data /tmp/data --to /tmp/content   # a local content store
nix-build -A checks              # Lean build, site data, views, differential tests, fmt
nix-build -A checks.views        # one of them
```

Fetching a snapshot:

```sh
curl 'https://laws.e-gov.go.jp/api/2/law_data/<law_revision_id>?response_format=xml' -o snapshots/<lawId>/<law_revision_id>.xml
```

## License

0BSD. Statute text is not subject to copyright (著作権法 第十三条).
