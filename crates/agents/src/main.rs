mod claude;

#[cfg(test)]
mod tests {
    use super::*;

    #[test]
    fn blocked_tasks_resume_only_when_requested() {
        let task = Task {
            status: "blocked".into(),
            ..Default::default()
        };
        assert!(!should_run(Some(&task), false, false));
        assert!(!should_run(Some(&task), true, false));
        assert!(should_run(Some(&task), false, true));
        assert!(should_run(None, false, false));
    }

    #[test]
    fn capability_report_includes_ir_and_recorded_task_failures() {
        let export = Export {
            decls: vec![horei_api::DeclExport {
                name: "«法».«再帰»".into(),
                module: "Law.L1.Art1".into(),
                type_: "Nat".into(),
                kind: "def".into(),
                provision: None,
                term: None,
                applies: None,
                defines: vec![],
                doc: None,
                deps: vec![],
                invariant: false,
                ir: None,
                ir_error: Some("recursive helper «法».«再帰» is outside the IR".into()),
                party: false,
                parents: vec![],
                defaulted: vec![],
                entity: false,
                situation: false,
                range: None,
                source: None,
            }],
            ..Default::default()
        };
        let state = State { tasks: vec![Task {
            law_id: "1".into(),
            article: "1".into(),
            status: "blocked".into(),
            note: "recursive helper".into(),
            ..Default::default()
        }] };
        let report = capability_report(&export, &state);
        assert_eq!(report.declarations, 1);
        assert_eq!(report.ir_errors, 1);
        assert_eq!(report.issues[0].kind, Some("recursion"));
        assert_eq!(report.blocked_tasks.len(), 1);
        assert!(!report.known_limits.is_empty());
        assert!(serde_json::to_value(&report).unwrap()["note"].as_str().unwrap().contains("not a proof"));
        assert_eq!(capability_kind("unsupported match pattern Unit.unit"), Some("pattern-matching"));
    }

    #[test]
    fn module_names_of_tables_and_supplementary_provisions() {
        assert_eq!(module_name("52_61_5"), "Art52_61_5");
        assert_eq!(module_name("別表第三の二"), "Table3_2");
        assert_eq!(module_name("附則第二条の二"), "Suppl_2_2");
        assert_eq!(module_name("附則（令和八年七月二三日法律第六四号）第八十九条"), "SupplR8L64_89");
        assert_eq!(module_name("附則（昭和五八年一二月二日法律第七八号）"), "SupplS58L78");
        assert_eq!(module_name("附則（平成一〇年一二月一五日大蔵省令第一〇〇号）第二条"), "SupplH10M100_2");
    }

    #[test]
    fn ordinary_encoding_errors_still_retry() {
        for problems in [
            "error: unknown identifier «税額»",
            "`«税額»` does not compile to the IR: projection of non-structure Bad",
            "interpreter disagrees with Lean on #vector",
            "warning: Art3.lean:13:4: declaration uses `sorry`\nerror: Art3.lean:13:4: `«額»` does not compile to the IR, so it cannot be evaluated outside Lean: call to unannotated, non-builtin constant sorryAx",
        ] {
            assert_eq!(runtime_capability_block(problems), None);
        }
    }

    #[test]
    fn schedule_waits_for_earlier_groups() {
        let row = |a: &str, group: usize, needs: &[usize]| PlanRow {
            group: group,
            needs: needs.iter().copied().collect(),
            none: 1,
            title: String::new(),
            total: 1,
            unit: Unit {
                law_id: "L".into(),
                article: a.into(),
            },
            waits: vec![],
        };
        let s = Arc::new(Schedule::new(vec![row("2", 0, &[]), row("5", 1, &[0]), row("9", 2, &[])]));
        let first = s.take().unwrap();
        assert_eq!(first.unit.article, "2");
        assert_eq!(s.take().unwrap().unit.article, "9");
        let waiter = {
            let s = s.clone();
            std::thread::spawn(move || s.take().map(|r| r.unit.article))
        };
        std::thread::sleep(std::time::Duration::from_millis(50));
        assert!(!waiter.is_finished());
        s.finish(&first);
        assert_eq!(waiter.join().unwrap().as_deref(), Some("5"));
        assert!(s.take().is_none());
    }

    #[test]
    fn unsupported_ir_is_a_capability_block() {
        let problems = "error: Law/L1/Art1.lean:4:2: `«税額»` does not compile to the IR: unsupported type String";
        assert_eq!(
            runtime_capability_block(problems).as_deref(),
            Some(
                "blocked by runtime capability: error: Law/L1/Art1.lean:4:2: `«税額»` does not compile to the IR: unsupported type String"
            )
        );
    }
}

use {
    aargvark::{
        Aargvark,
        traits_impls::NotFlag,
    },
    anyhow::{
        Context,
        Result,
        anyhow,
        bail,
    },
    claude::{
        Backend,
        Client,
        Message,
        cached_block,
        tokens,
    },
    horei_api::Export,
    horei_lint::order::Unit,
    serde::{
        Deserialize,
        Serialize,
    },
    serde_json::{
        Value,
        json,
    },
    std::{
        collections::{
            BTreeMap,
            BTreeSet,
        },
        path::{
            Path,
            PathBuf,
        },
        sync::{
            Arc,
            Mutex,
        },
    },
};

fn add_import(file: &Path, line: &str) -> Result<()> {
    let s = std::fs::read_to_string(file).unwrap_or_default();
    if s.lines().any(|l| l.trim() == line) {
        return Ok(());
    }
    let mut lines: Vec<&str> = s.lines().collect();
    lines.push(line);
    let (mut imports, rest): (Vec<&str>, Vec<&str>) = lines.into_iter().partition(|l| l.starts_with("import "));
    imports.sort();
    imports.dedup();
    let mut out = imports.join("\n");
    if !rest.is_empty() {
        out.push('\n');
        out.push_str(&rest.join("\n"));
    }
    out.push('\n');
    std::fs::write(file, out)?;
    return Ok(());
}

//# genemichaels-norm-skip
/// Encoding agents for the Horei corpus.
#[derive(Aargvark)]
struct Args {
    /// corpus.json written by `#export_corpus` (`lake build` in the Lake project).
    /// [env: HOREI_CORPUS] [default: lean/.lake/build/corpus.json]
    corpus: Option<PathBuf>,
    /// Directory of e-Gov XML snapshots. [default: snapshots]
    snapshots: Option<PathBuf>,
    ext_snapshots: Option<PathBuf>,
    /// The Lake project. [default: lean]
    lean: Option<PathBuf>,
    /// Where state, transcripts and the guide live. [default: agents]
    agents: Option<PathBuf>,
    cmd: Cmd,
}

fn backend(m: &ModelOpts, fake_response: &Option<PathBuf>) -> Result<Backend> {
    return Ok(match fake_response {
        Some(f) => Backend::Fake {
            text: std::fs::read_to_string(f).with_context(|| format!("reading {}", f.display()))?,
        },
        None => Backend::Api {
            key: m.api_key.clone().ok_or_else(|| {
                anyhow!("set ANTHROPIC_API_KEY or --api-key (or use --fake-response)")
            })?,
            base: m.base_url.trim_end_matches('/').to_string(),
        },
    });
}

#[derive(Serialize)]
struct BlockedCapability {
    article: String,
    law_id: String,
    note: String,
}

fn capability_kind(diagnostic: &str) -> Option<&'static str> {
    return [
        ("recursive helper", "recursion"),
        ("unbounded quantifier", "unbounded-quantifier"),
        ("dependent function type", "runtime-type"),
        ("type abstraction", "higher-order-function"),
        ("partial application", "higher-order-function"),
        ("partial structure constructor", "higher-order-function"),
        ("match pattern", "pattern-matching"),
        ("match patterns from", "pattern-matching"),
        ("incomplete match", "pattern-matching"),
        ("unexpected matcher type", "pattern-matching"),
        ("call to unannotated, non-builtin constant", "library-operation"),
        ("unsupported type", "runtime-type"),
        ("unsupported term", "runtime-expression"),
        ("unreduced rational literal", "numeric-literal"),
    ]
        .iter()
        .find_map(|(needle, kind)| diagnostic.contains(needle).then_some(*kind));
}

fn capability_report(export: &Export, state: &State) -> CapabilityReport {
    let issues: Vec<CapabilityIssue> = export.decls.iter().filter_map(|d| {
        let diagnostic = d.ir_error.as_ref()?;
        let provision = d.provision.as_ref();
        return Some(CapabilityIssue {
            declaration: d.name.clone(),
            law_id: provision.map(|p| p.instrument.law_id.clone()),
            provision: provision.map(|p| p.path()),
            kind: capability_kind(diagnostic),
            diagnostic: diagnostic.clone(),
        });
    }).collect();
    let blocked_tasks = state.tasks.iter().filter(|t| t.status == "blocked").map(|t| BlockedCapability {
        law_id: t.law_id.clone(),
        article: t.article.clone(),
        note: t.note.clone(),
    }).collect();
    let known_limits =
        [
            (
                "recursion",
                "Cited and uncited recursion is supported (uncited recursive functions, library ones included, become helpers specialised to their instances and generic in type variables); a recursive helper used at an open instance (`[BEq α]` of a polymorphic rule) is blocked; evaluation stops after 20,000 nested calls natively, 1,000 in the browser.",
            ),
            (
                "quantifiers",
                "Quantifiers need a bound: x ∈ xs, x < n, x ≤ n, o = some x, x = v, or a finite type (Bool, an enumeration); a quantifier over all naturals, integers or dates is blocked.",
            ),
            (
                "inductive-indices",
                "Indices of inductive families are erased: values and evaluation are exact, but a form offers every constructor whatever the index.",
            ),
            (
                "library-operations",
                "An unregistered library operation needs explicit, differentially tested semantics.",
            ),
            (
                "source-modeling",
                "Tables (in articles and 別表, whose rows are citable) reach the model row by row; figures and forms (様式) e-Gov publishes only as images or PDF have no text, so a document's conformity to one is an input.",
            ),
            (
                "calendar-periods",
                "Civil Code periods (民法 第百四十条〜第百四十三条), day/month/year arithmetic and holiday roll-forward are supported; time-of-day periods (hours) and holiday calendars as built-in data are not.",
            ),
            (
                "collections",
                "Only lists are supported; arrays, sets, maps, strings and List.Nodup-style predicates over Pairwise are not.",
            ),
        ]
            .into_iter()
            .map(|(capability, detail)| KnownLimit {
                capability: capability,
                detail: detail,
            })
            .collect();
    return CapabilityReport {
        declarations: export.decls.len(),
        ir_errors: issues.len(),
        issues: issues,
        blocked_tasks: blocked_tasks,
        known_limits: known_limits,
        note: "Observed failures and documented limits only; this is not a proof that every unencoded provision is supported.",
    };
}

#[derive(Serialize)]
struct CapabilityIssue {
    declaration: String,
    diagnostic: String,
    kind: Option<&'static str>,
    law_id: Option<String>,
    provision: Option<String>,
}

#[derive(Serialize)]
struct CapabilityReport {
    blocked_tasks: Vec<BlockedCapability>,
    declarations: usize,
    ir_errors: usize,
    issues: Vec<CapabilityIssue>,
    known_limits: Vec<KnownLimit>,
    note: &'static str,
}

//# genemichaels-norm-skip
struct Cli {
    corpus: PathBuf,
    snapshots: PathBuf,
    ext_snapshots: PathBuf,
    lean: PathBuf,
    agents: PathBuf,
}

//# genemichaels-norm-skip
#[derive(Aargvark)]
#[vark(break_help)]
enum Cmd {
    Plan {
        law: Vec<NotFlag>,
        article: Option<String>,
    },
    Capabilities {
        /// Emit the complete report as JSON instead of human-readable text.
        json: Option<()>,
    },
    Run {
        law: String,
        article: String,
        /// Attempts per model before escalating to the next one in the ladder. [default: 3]
        attempts: Option<usize>,
        /// Comma-separated ladder, cheapest first. [env: HOREI_MODELS] [default:
        /// claude-haiku-5-5,claude-sonnet-5-5,claude-opus-5-5]
        model: Option<String>,
        /// Model for the back-translation review; defaults to the last in the ladder.
        /// [env: HOREI_REVIEW_MODEL]
        review_model: Option<String>,
        /// [env: ANTHROPIC_API_KEY]
        api_key: Option<String>,
        /// [env: ANTHROPIC_BASE_URL] [default: https://api.anthropic.com]
        base_url: Option<String>,
        /// Skip the back-translation review pass.
        no_review: Option<()>,
        /// Use this file as the model's answer instead of calling the API.
        fake_response: Option<PathBuf>,
    },
    Queue {
        law: Vec<NotFlag>,
        article: Option<String>,
        limit: Option<usize>,
        retry_failed: Option<()>,
        /// Retry capability-blocked tasks after the required IR support lands.
        retry_blocked: Option<()>,
        /// Parallel workers, each with its own copy of the Lake tree under agents/work/.
        /// [default: 1]
        workers: Option<usize>,
        /// Attempts per model before escalating to the next one in the ladder. [default: 3]
        attempts: Option<usize>,
        /// Comma-separated ladder, cheapest first. [env: HOREI_MODELS] [default:
        /// claude-haiku-5-5,claude-sonnet-5-5,claude-opus-5-5]
        model: Option<String>,
        /// Model for the back-translation review; defaults to the last in the ladder.
        /// [env: HOREI_REVIEW_MODEL]
        review_model: Option<String>,
        /// [env: ANTHROPIC_API_KEY]
        api_key: Option<String>,
        /// [env: ANTHROPIC_BASE_URL] [default: https://api.anthropic.com]
        base_url: Option<String>,
        /// Skip the back-translation review pass.
        no_review: Option<()>,
        /// Canned answer for every task (exercises workers and integration without a key).
        fake_response: Option<PathBuf>,
    },
    Prompt {
        law: String,
        article: String,
    },
    Lint {
        law: String,
        article: Vec<NotFlag>,
    },
    Status,
}

struct Corpus {
    export: Export,
    law: Value,
    law_id: String,
}

impl Corpus {
    fn article_text(&self, article: &str) -> Result<String> {
        let node =
            Self::find(
                &self.law["root"],
                article,
            ).ok_or_else(|| anyhow!("no article {article} in {}", self.law_id))?;
        let mut text = String::new();
        Self::render(node, 0, &mut text);
        return Ok(text);
    }

    fn find<'a>(n: &'a Value, path: &str) -> Option<&'a Value> {
        if n.get("path").and_then(|p| p.as_str()) == Some(path) {
            return Some(n);
        }
        return n.get("children")?.as_array()?.iter().find_map(|c| Self::find(c, path));
    }

    fn instrument_line(&self) -> String {
        if let Some(i) = self.export.instruments.iter().find(|i| i.law_id == self.law_id) {
            return format!(
                "instrument \"{}\" \"{}\" \"{}\" \"{}\"",
                i.law_id,
                i.revision_id,
                kind_keyword(i.kind),
                i.title
            );
        }
        let kind: Option<horei_api::SourceKind> =
            self.law.get("kind").and_then(|k| serde_json::from_value(k.clone()).ok());
        format!(
            "instrument \"{}\" \"{}\" \"{}\" \"{}\"",
            self.law_id,
            self.law["revision_id"].as_str().unwrap_or(""),
            kind.map(kind_keyword).unwrap_or("法律"),
            self.law["title"].as_str().unwrap_or("")
        )
    }

    fn load(corpus: &Path, snapshots: &Path, law_id: &str) -> Result<Self> {
        let export =
            Export::from_json(
                &std::fs::read_to_string(corpus).with_context(|| format!("reading {}", corpus.display()))?,
            ).with_context(|| format!("reading {}", corpus.display()))?;
        let law = horei_site::law_json(snapshots, &export, law_id)?;
        return Ok(Corpus {
            export: export,
            law: law,
            law_id: law_id.to_string(),
        });
    }

    fn namespace(&self) -> String {
        return self
            .export
            .decls
            .iter()
            .find(|d| {
                return d.provision.as_ref().map(|p| p.instrument.law_id == self.law_id).unwrap_or(false);
            })
            .and_then(|d| d.name.rsplit_once('.').map(|(ns, _)| ns.to_string()))
            .unwrap_or_else(|| format!("«{}»", self.law["title"].as_str().unwrap_or("法")));
    }

    fn render(n: &Value, depth: usize, out: &mut String) {
        let indent = "  ".repeat(depth);
        let path = n.get("path").and_then(|p| p.as_str()).map(|p| format!("[{p}] ")).unwrap_or_default();
        let title =
            ["title", "caption"]
                .iter()
                .filter_map(|k| n.get(*k).and_then(|v| v.as_str()))
                .collect::<Vec<_>>()
                .join("　");
        let text = n.get("text").and_then(|t| t.as_str()).unwrap_or("");
        if !path.is_empty() || !title.is_empty() || !text.is_empty() {
            out.push_str(&format!("{indent}{path}{title}{}{text}\n", if title.is_empty() {
                ""
            } else {
                "　"
            }));
        }
        if let Some(cs) = n.get("children").and_then(|c| c.as_array()) {
            for c in cs {
                Self::render(c, depth + 1, out);
            }
        }
    }
}

fn flag_or_env(flag: Option<String>, env: &str) -> Result<Option<String>> {
    if flag.is_some() {
        return Ok(flag);
    }
    match std::env::var(env) {
        Ok(v) => return Ok(Some(v)),
        Err(std::env::VarError::NotPresent) => return Ok(None),
        Err(e) => return Err(anyhow!("${env}: {e}")),
    }
}

fn install(tree: &Path, p: &Placement, module: &str, tests: &str) -> Result<()> {
    let m = tree.join(&p.module_rel);
    let t = tree.join(&p.tests_rel);
    std::fs::create_dir_all(m.parent().unwrap())?;
    std::fs::create_dir_all(t.parent().unwrap())?;
    std::fs::write(&m, module)?;
    std::fs::write(&t, tests)?;
    add_import(&tree.join("Law.lean"), &p.law_import)?;
    add_import(&tree.join("Tests").join("Law.lean"), &p.tests_import)?;
    return Ok(());
}

fn kanji_numbers(s: &str) -> Vec<String> {
    return s.split(['第', 'の', '条']).filter(|s| !s.is_empty()).map(|s| {
        let (mut total, mut digit) = (0u64, 0u64);
        for c in s.chars() {
            if let Some(d) = "〇一二三四五六七八九".chars().position(|k| k == c) {
                digit = d as u64;
                continue;
            }
            let unit = match c {
                '十' => 10,
                '百' => 100,
                '千' => 1000,
                _ => return s.to_string(),
            };
            total += digit.max(1) * unit;
            digit = 0;
        }
        return (total + digit).to_string();
    }).collect();
}

fn kind_keyword(k: horei_api::SourceKind) -> &'static str {
    use horei_api::SourceKind::*;

    return match k {
        Constitution => "憲法",
        Act => "法律",
        CabinetOrder => "政令",
        Ordinance => "府省令",
        Rule => "規則",
        PublicNotice => "告示",
        LocalOrdinance => "条例",
        AdminGuidance => "行政指導",
        CaseLaw => "判例",
    };
}

#[derive(Serialize)]
struct KnownLimit {
    capability: &'static str,
    detail: &'static str,
}

fn lake_build(tree: &Path, p: &Placement) -> Result<String> {
    let out =
        std::process::Command::new("lake")
            .arg("build")
            .current_dir(tree)
            .output()
            .context("running lake (is it on PATH?)")?;
    let text = format!("{}{}", String::from_utf8_lossy(&out.stdout), String::from_utf8_lossy(&out.stderr));
    let mine = [p.module_rel.to_string_lossy().to_string(), p.tests_rel.to_string_lossy().to_string()];
    let mut keep = Vec::new();
    let mut capturing = false;
    for line in text.lines() {
        let is_diag =
            line.starts_with("error:") || line.starts_with("warning:") || line.contains(": error:") ||
                line.contains(": warning:");
        if is_diag {
            capturing =
                (line.starts_with("error") || line.contains(": error")) ||
                    mine.iter().any(|m| line.contains(m.as_str()));
            if line.starts_with("error: build failed") {
                capturing = false;
            }
        } else if line.starts_with('✔') || line.starts_with('ℹ') || line.starts_with('✖') ||
            line.starts_with("trace:") ||
            line.starts_with("Build completed") ||
            line.starts_with("Some required targets") ||
            line.starts_with("- ") {
            capturing = false;
        }
        if capturing {
            keep.push(line);
        }
    }
    if !out.status.success() && keep.is_empty() {
        keep.push("lake build failed:");
        keep.extend(text.lines().rev().take(30).collect::<Vec<_>>().into_iter().rev());
    }
    return Ok(keep.join("\n"));
}

fn load_state(dir: &Path) -> State {
    return std::fs::read_to_string(dir.join("state.json"))
        .ok()
        .and_then(|s| serde_json::from_str(&s).ok())
        .unwrap_or_default();
}

fn main() -> Result<()> {
    let args = aargvark::vark::<Args>();
    let cli = Arc::new(Cli {
        corpus: nonempty_path(
            "--corpus",
            args
                .corpus
                .or_else(|| std::env::var_os("HOREI_CORPUS").map(PathBuf::from))
                .unwrap_or_else(|| PathBuf::from("lean/nosync/build/corpus.json")),
        )?,
        snapshots: nonempty_path("--snapshots", args.snapshots.unwrap_or_else(|| PathBuf::from("snapshots")))?,
        ext_snapshots: nonempty_path(
            "--ext-snapshots",
            args
                .ext_snapshots
                .or_else(|| std::env::var_os("HOREI_EXT_SNAPSHOTS").map(PathBuf::from))
                .unwrap_or_else(|| PathBuf::from("/mnt/home-dev/r/finapi/tx/extorder/snapshots")),
        )?,
        lean: nonempty_path("--lean", args.lean.unwrap_or_else(|| PathBuf::from("lean")))?,
        agents: nonempty_path("--agents", args.agents.unwrap_or_else(|| PathBuf::from("agents")))?,
    });
    let shared = Shared {
        agents: cli.agents.clone(),
        lock: Mutex::new(()),
    };
    match &args.cmd {
        Cmd::Plan { law, article } => {
            let p = plan(&cli, law, article)?;
            println!("{} articles with unencoded elements", p.rows.len());
            for (i, r) in p.rows.iter().enumerate() {
                let cycle = if p.rows.iter().filter(|o| o.group == r.group).count() > 1 {
                    format!(" (cycle {})", r.group)
                } else {
                    String::new()
                };
                let waits =
                    r
                        .waits
                        .iter()
                        .map(|w| format!("{} {}", p.titles.get(&w.law_id).unwrap_or(&w.law_id), w.article))
                        .collect::<Vec<_>>()
                        .join(", ");
                println!(
                    "{:>4} {:>4}/{:<4} {} {} {}{cycle}{}",
                    i + 1,
                    r.none,
                    r.total,
                    p.titles.get(&r.unit.law_id).unwrap_or(&r.unit.law_id),
                    r.unit.article,
                    r.title,
                    if waits.is_empty() {
                        String::new()
                    } else {
                        format!(" ← {waits}")
                    }
                );
            }
        },
        Cmd::Capabilities { json } => {
            let export =
                Export::from_json(
                    &std::fs::read_to_string(
                        &cli.corpus,
                    ).with_context(|| format!("reading {}", cli.corpus.display()))?,
                ).with_context(|| format!("reading {}", cli.corpus.display()))?;
            let report = capability_report(&export, &load_state(&cli.agents));
            if json.is_some() {
                println!("{}", serde_json::to_string_pretty(&report)?);
            } else {
                println!(
                    "{} declarations; {} IR errors; {} blocked tasks",
                    report.declarations,
                    report.ir_errors,
                    report.blocked_tasks.len()
                );
                for issue in &report.issues {
                    println!(
                        "IR {:<24} {} {}{}",
                        issue.kind.unwrap_or("unclassified"),
                        issue.law_id.as_deref().unwrap_or(""),
                        issue.declaration,
                        issue.provision.as_deref().map(|p| format!(" [{p}]")).unwrap_or_default()
                    );
                    println!("  {}", issue.diagnostic);
                }
                for task in &report.blocked_tasks {
                    println!("BLOCKED {} {} — {}", task.law_id, task.article, task.note);
                }
                println!("Known remaining limits (not exhaustive):");
                for limit in &report.known_limits {
                    println!("- {}: {}", limit.capability, limit.detail);
                }
                println!("{}", report.note);
            }
        },
        Cmd::Lint { law, article } => {
            let cli: &Cli = &cli;
            let law_id: &str = law;
            if let Some(extra) = article.get(1) {
                bail!("unexpected argument '{}' found", extra.0);
            }
            let article: Option<&str> = article.first().map(|a| a.0.as_str());
            let export =
                Export::from_json(
                    &std::fs::read_to_string(
                        &cli.corpus,
                    ).with_context(|| format!("reading {}", cli.corpus.display()))?,
                ).with_context(|| format!("reading {}", cli.corpus.display()))?;
            let (law, _, _) = horei_site::law_tree(&cli.snapshots, &export, law_id)?;
            let others = other_laws(&cli, &export, law_id);
            let index = horei_lint::LawIndex::new(&law, &export).with_others(&others);
            if let Some(root) = article {
                for path in index.nodes.keys() {
                    if path == root || path.starts_with(&format!("{root}/")) ||
                        path.starts_with(&format!("{root}_")) {
                        println!("{}", serde_json::to_string_pretty(&horei_lint::explain(&index, path))?);
                    }
                }
            }
            if let Some(a) = article.filter(|a| index.nodes.get(*a).is_some_and(|n| n.tag == "Article")) {
                let corpus = Corpus::load(&cli.corpus, &cli.snapshots, law_id)?;
                let module = module_name(a);
                let (skeleton_law, _, _) = horei_site::law_tree(&cli.snapshots, &corpus.export, &corpus.law_id)?;
                let skeleton_index = horei_lint::LawIndex::new(&skeleton_law, &corpus.export);
                let text =
                    horei_lint::skeleton::skeleton(
                        &skeleton_index,
                        &corpus.export,
                        a,
                        &format!("Law.L{}.{module}", corpus.law_id),
                        &corpus.namespace(),
                        &corpus.instrument_line(),
                        &skeleton_law.title,
                    )
                        .with_context(|| format!("no article {a} in {}", corpus.law_id))?
                        .text();
                println!(
                    "## Skeleton\n\nThe parser built this skeleton of the module from the article's sentence structure. Start from it:\n\
- Keep its declarations, names, citations, types and how each body combines its parts; they follow the drafting conventions and the checks in the guide.\n\
- Fill in every `sorry` marked `LEAF` (each says which words it stands for), adding the plain facts the leaves need to the facts structure, and calling the encoded definitions the comments point to where the words rely on them.\n\
- Replace every `term \"?\"` with the statutory term (or drop the `term` where there is none), every `en \"?\"` with an English gloss, and the SUMMARY line.\n\
- Lines marked `AMBIGUOUS` are readings the parser could not settle: decide them from the text.\n\
- Where the skeleton misreads the text, correct it, and say in the module header what you changed and why.\n\n```lean\n{text}```\n"
                );
            }
            let c = horei_lint::coverage(&index, article);
            let pct = |a: usize, b: usize| if b == 0 {
                100.0
            } else {
                100.0 * a as f64 / b as f64
            };
            println!(
                "Parser coverage of {}{}: {} elements, {} sentences",
                law.title,
                article.map(|a| format!(" {a}")).unwrap_or_default(),
                c.elements,
                c.sentences
            );
            println!(
                "  modality recognised  {}/{} ({:.0}%)",
                c.with_modality,
                c.sentences,
                pct(c.with_modality, c.sentences)
            );
            println!(
                "  clauses classified   {}/{} ({:.0}%)",
                c.segments - c.other_segments,
                c.segments,
                pct(c.segments - c.other_segments, c.segments)
            );
            println!("  references resolved  {}/{} ({:.0}%)", c.resolved, c.references, pct(c.resolved, c.references));
            println!("  ambiguities flagged  {}", c.ambiguities);
            if !c.unknown_endings.is_empty() {
                println!(
                    "  unrecognised endings: {}",
                    c.unknown_endings.iter().map(|(e, n)| format!("…{e} ×{n}")).collect::<Vec<_>>().join(", ")
                );
            }
            for e in &c.unresolved_examples {
                println!("  unresolved: {e}");
            }
            let modules: std::collections::BTreeSet<String> = export.decls.iter().filter(|d| {
                return d.provision.as_ref().is_some_and(|p| {
                    return p.instrument.law_id == law_id && article.is_none_or(|a| {
                        let path = p.path();
                        return path == a || path.starts_with(&format!("{a}/")) || path.starts_with(&format!("{a}_"));
                    });
                });
            }).map(|d| d.module.clone()).collect();
            let mut modules = modules;
            if let Some(a) = article {
                let own = format!("Law.L{law_id}.{}", module_name(a));
                if cli.lean.join(own.replace('.', "/")).with_extension("lean").exists() {
                    modules.insert(own);
                }
            }
            let mut total = 0;
            for module in modules {
                let file = cli.lean.join(module.replace('.', "/")).with_extension("lean");
                let source = std::fs::read_to_string(&file).unwrap_or_default();
                let outcome = horei_lint::check(&export, &index, &module, &source);
                if outcome.findings.is_empty() && outcome.allowed.is_empty() {
                    continue;
                }
                println!("\n{module}");
                for f in &outcome.findings {
                    println!("  [{}] {}", f.check, f.message);
                }
                for (f, why) in &outcome.allowed {
                    println!("  allowed [{}] {}: {why}", f.check, f.provision);
                }
                total += outcome.findings.len();
            }
            println!("\n{total} finding(s)");
        },
        Cmd::Prompt { law, article } => {
            let c = Corpus::load(&cli.corpus, &cli.snapshots, law)?;
            let guide = std::fs::read_to_string(cli.agents.join("GUIDE.md")).context("agents/GUIDE.md")?;
            let (system, user) = task_prompt(&c, article, &module_name(article), &guide)?;
            println!("=== system\n{}\n=== user\n{user}", serde_json::to_string_pretty(&system)?);
        },
        Cmd::Status => {
            let st = load_state(&cli.agents);
            let mut counts: BTreeMap<&str, usize> = BTreeMap::new();
            let (mut i, mut o) = (0u64, 0u64);
            for t in &st.tasks {
                *counts.entry(t.status.as_str()).or_default() += 1;
                i += t.input_tokens;
                o += t.output_tokens;
            }
            println!(
                "{} tasks: {}; tokens in={} out={}",
                st.tasks.len(),
                counts.iter().map(|(k, v)| format!("{k}={v}")).collect::<Vec<_>>().join(", "),
                i,
                o
            );
            for t in &st.tasks {
                println!(
                    "{:<7} {:<16} {:<12} {:<18} attempts={} in={} out={} {}",
                    t.status,
                    t.law_id,
                    t.article,
                    t.model,
                    t.attempts,
                    t.input_tokens,
                    t.output_tokens,
                    t.note
                );
            }
        },
        Cmd::Run { law, article, attempts, model, review_model, api_key, base_url, no_review, fake_response } => {
            let models = &model_opts(attempts, model, review_model, api_key, base_url, no_review)?;
            let fake_response = &fake_response.clone().map(|p| nonempty_path("--fake-response", p)).transpose()?;
            let c = Corpus::load(&cli.corpus, &cli.snapshots, law)?;
            let client = Client {
                backend: backend(models, fake_response)?,
                log: loga::Log::new_root(loga::INFO),
            };
            let ctx = RunCtx {
                cli: &cli,
                shared: &shared,
                client: &client,
                models: models,
                tree: cli.lean.clone(),
                integrate_into: None,
            };
            let rt = tokio::runtime::Builder::new_multi_thread().enable_all().build()?;
            rt.block_on(run(&ctx, &c, article))?;
        },
        Cmd::Queue {
            law,
            article,
            limit,
            retry_failed,
            retry_blocked,
            workers,
            attempts,
            model,
            review_model,
            api_key,
            base_url,
            no_review,
            fake_response,
        } => {
            let models = model_opts(attempts, model, review_model, api_key, base_url, no_review)?;
            let fake_response = &fake_response.clone().map(|p| nonempty_path("--fake-response", p)).transpose()?;
            let state = load_state(&cli.agents);
            let todo: Vec<PlanRow> = plan(&cli, law, article)?.rows.into_iter().filter(|r| {
                return should_run(
                    state.tasks.iter().find(|t| t.law_id == r.unit.law_id && t.article == r.unit.article),
                    retry_failed.is_some(),
                    retry_blocked.is_some(),
                );
            }).take(limit.unwrap_or(usize::MAX)).collect();
            let mut corpora: BTreeMap<String, Arc<Corpus>> = BTreeMap::new();
            for r in &todo {
                if !corpora.contains_key(&r.unit.law_id) {
                    corpora.insert(
                        r.unit.law_id.clone(),
                        Arc::new(Corpus::load(&cli.corpus, &cli.snapshots, &r.unit.law_id)?),
                    );
                }
            }
            let workers = workers.unwrap_or(1).max(1).min(todo.len().max(1));
            eprintln!("queue: {} articles, {workers} worker(s), models {}", todo.len(), models.model);
            let client = Arc::new(Client {
                backend: backend(&models, fake_response)?,
                log: loga::Log::new_root(loga::INFO),
            });
            let queue = Arc::new(Schedule::new(todo));
            let corpora = Arc::new(corpora);
            let shared = Arc::new(shared);
            let cli = cli.clone();
            let models = Arc::new(models);
            let mut handles = Vec::new();
            for w in 0 .. workers {
                let (corpora, client, queue, shared, cli, models) =
                    (corpora.clone(), client.clone(), queue.clone(), shared.clone(), cli.clone(), models.clone());
                handles.push(std::thread::spawn(move || -> (usize, usize, usize) {
                    let (tree, integrate_into) = if workers == 1 {
                        (cli.lean.clone(), None)
                    } else {
                        let worker_tree: Result<PathBuf> = 'worker_tree: {
                            let dir = cli.agents.join("nosync").join("work").join(w.to_string());
                            let tree = dir.join("lean");
                            let _ = std::fs::remove_dir_all(&dir);
                            if let Err(e) = std::fs::create_dir_all(&dir) {
                                break 'worker_tree Err(e.into());
                            }
                            let st =
                                match std::process::Command::new("cp")
                                    .arg("-r")
                                    .arg(&cli.lean)
                                    .arg(&tree)
                                    .status()
                                    .context("cp -r of the Lake tree") {
                                    Ok(st) => st,
                                    Err(e) => break 'worker_tree Err(e),
                                };
                            if !st.success() {
                                break 'worker_tree Err(
                                    anyhow!("copying {} to {} failed", cli.lean.display(), tree.display()),
                                );
                            }
                            break 'worker_tree Ok(tree);
                        };
                        match worker_tree {
                            Ok(t) => (t, Some(cli.lean.clone())),
                            Err(e) => {
                                eprintln!("worker {w}: {e}");
                                return (0, 0, 0);
                            },
                        }
                    };
                    let rt = tokio::runtime::Builder::new_current_thread().enable_all().build().unwrap();
                    let ctx = RunCtx {
                        cli: &cli,
                        shared: &shared,
                        client: &client,
                        models: &models,
                        tree: tree,
                        integrate_into: integrate_into,
                    };
                    let (mut done, mut blocked, mut failed) = (0, 0, 0);
                    while let Some(r) = queue.take() {
                        let c = &corpora[&r.unit.law_id];
                        match rt.block_on(run(&ctx, c, &r.unit.article)) {
                            Ok(RunStatus::Done) => done += 1,
                            Ok(RunStatus::Blocked) => blocked += 1,
                            Err(e) => {
                                failed += 1;
                                eprintln!("[{} {}] {e}", c.law_id, r.unit.article);
                            },
                        }
                        queue.finish(&r);
                    }
                    return (done, blocked, failed);
                }));
            }
            let (mut done, mut blocked, mut failed) = (0, 0, 0);
            for h in handles {
                let (d, b, f) = h.join().map_err(|_| anyhow!("worker panicked"))?;
                done += d;
                blocked += b;
                failed += f;
            }
            println!("queue finished: {done} done, {blocked} blocked, {failed} failed");
        },
    }
    return Ok(());
}

fn model_opts(
    attempts: &Option<usize>,
    model: &Option<String>,
    review_model: &Option<String>,
    api_key: &Option<String>,
    base_url: &Option<String>,
    no_review: &Option<()>,
) -> Result<ModelOpts> {
    return Ok(ModelOpts {
        attempts: attempts.unwrap_or(3),
        model: flag_or_env(
            model.clone(),
            "HOREI_MODELS",
        )?.unwrap_or_else(|| "claude-haiku-5-5,claude-sonnet-5-5,claude-opus-5-5".to_string()),
        review_model: flag_or_env(review_model.clone(), "HOREI_REVIEW_MODEL")?,
        api_key: flag_or_env(api_key.clone(), "ANTHROPIC_API_KEY")?,
        base_url: flag_or_env(
            base_url.clone(),
            "ANTHROPIC_BASE_URL",
        )?.unwrap_or_else(|| "https://api.anthropic.com".to_string()),
        no_review: no_review.is_some(),
    });
}

//# genemichaels-norm-skip
struct ModelOpts {
    attempts: usize,
    model: String,
    review_model: Option<String>,
    api_key: Option<String>,
    base_url: String,
    no_review: bool,
}

impl ModelOpts {
    fn ladder(&self) -> Vec<String> {
        return self.model.split(',').map(|s| s.trim().to_string()).filter(|s| !s.is_empty()).collect();
    }
}

fn module_name(article: &str) -> String {
    if let Some(rest) = article.strip_prefix("別表") {
        let numbers = kanji_numbers(rest);
        return format!("Table{}", if numbers.is_empty() {
            "1".to_string()
        } else {
            numbers.join("_")
        });
    }
    if let Some(rest) = article.strip_prefix("附則") {
        let (amendment, article) = match rest.strip_prefix('（').and_then(|r| r.split_once('）')) {
            Some((a, rest)) => (Some(a), rest),
            None => (None, rest),
        };
        let mut name = "Suppl".to_string();
        if let Some(law_num) = amendment {
            let digits = |s: &str| -> String {
                return s
                    .chars()
                    .filter_map(|c| "〇一二三四五六七八九".chars().position(|k| k == c))
                    .map(|d| d.to_string())
                    .collect();
            };
            let era = match law_num.chars().take(2).collect::<String>().as_str() {
                "明治" => "M",
                "大正" => "T",
                "昭和" => "S",
                "平成" => "H",
                "令和" => "R",
                _ => "X",
            };
            let year = law_num.split('年').next().map(digits).unwrap_or_default();
            let tail = law_num.split('日').next_back().unwrap_or(law_num);
            let (kind, number) = tail.split_once('第').unwrap_or((tail, ""));
            let kind = if kind == "法律" {
                "L"
            } else if kind == "政令" {
                "CO"
            } else if kind.ends_with("府令") || kind.ends_with("省令") {
                "M"
            } else {
                "X"
            };
            name.push_str(&format!("{era}{year}{kind}{}", digits(number)));
        }
        let numbers = kanji_numbers(article);
        if !numbers.is_empty() {
            name.push('_');
            name.push_str(&numbers.join("_"));
        }
        return name;
    }
    format!("Art{}", article.replace(['-', '/', ':'], "_"))
}

fn nonempty_path(flag: &str, path: PathBuf) -> Result<PathBuf> {
    if path.as_os_str().is_empty() {
        return Err(anyhow!("a value is required for '{flag}' but none was supplied"));
    }
    return Ok(path);
}

fn now() -> String {
    return std::time::SystemTime::now().duration_since(std::time::UNIX_EPOCH).unwrap().as_secs().to_string();
}

fn other_laws(cli: &Cli, export: &Export, law_id: &str) -> Vec<horei_site::generate::LawFile> {
    let mut out: Vec<horei_site::generate::LawFile> = Vec::new();
    for id in horei_site::law_ids(&cli.snapshots).unwrap_or_default() {
        if id == law_id {
            continue;
        }
        match horei_site::law_tree(&cli.snapshots, export, &id) {
            Ok((f, _, _)) => out.push(f),
            Err(e) => eprintln!("warning: snapshot of law {id} not loaded: {e:#}"),
        }
    }
    let Ok(dirs) = std::fs::read_dir(&cli.ext_snapshots) else {
        return out;
    };
    let mut files: Vec<PathBuf> = dirs.filter_map(|e| e.ok()).filter(|e| e.path().is_dir()).filter_map(|e| {
        let name = e.file_name();
        return Some(e.path().join(&name).with_extension("xml")).filter(|p| p.is_file());
    }).collect();
    files.sort();
    for path in files {
        let id = path.file_stem().map(|x| x.to_string_lossy().into_owned()).unwrap_or_default();
        if id == law_id || out.iter().any(|f| f.law_id == id) {
            continue;
        }
        let loaded =
            std::fs::read_to_string(&path)
                .with_context(|| format!("reading {}", path.display()))
                .and_then(|xml| horei_site::law_file(&xml, export));
        match loaded {
            Ok((f, _, _)) if f.law_id == id => out.push(f),
            Ok((f, _, _)) => eprintln!("warning: {} is a snapshot of law {}, not {id}", path.display(), f.law_id),
            Err(e) => eprintln!("warning: snapshot {} not loaded: {e:#}", path.display()),
        }
    }
    return out;
}

struct Placement {
    law_import: String,
    module_rel: PathBuf,
    tests_import: String,
    tests_rel: PathBuf,
}

fn plan(cli: &Cli, laws: &[NotFlag], prefix: &Option<String>) -> Result<Plan> {
    let export =
        Export::from_json(
            &std::fs::read_to_string(&cli.corpus).with_context(|| format!("reading {}", cli.corpus.display()))?,
        ).with_context(|| format!("reading {}", cli.corpus.display()))?;
    let all = horei_site::law_ids(&cli.snapshots)?;
    let chosen: Vec<String> = if laws.is_empty() {
        all.clone()
    } else {
        laws.iter().map(|l| l.0.clone()).collect()
    };
    if let Some(missing) = chosen.iter().find(|l| !all.contains(l)) {
        bail!("no snapshot of law {missing} under {}", cli.snapshots.display());
    }
    let mut files = Vec::new();
    for id in &all {
        files.push(horei_site::law_tree(&cli.snapshots, &export, id)?.0);
    }
    let known: Vec<(String, String)> = files.iter().map(|f| (f.title.clone(), f.law_id.clone())).collect();
    let indexes: Vec<horei_lint::LawIndex> =
        files.iter().map(|f| horei_lint::LawIndex::with_titles(f, &export, &known)).collect();
    let deps = horei_lint::order::dependencies(&indexes);
    let mut info: BTreeMap<Unit, (usize, usize, usize, String)> = BTreeMap::new();
    for f in &files {
        let mut stack = vec![&f.root];
        let mut tops = Vec::new();
        while let Some(n) = stack.pop() {
            if matches!(n.tag.as_str(), "Article" | "AppdxTable") && n.path.is_some() {
                tops.push(n);
                continue;
            }
            if n.tag == "SupplProvision" && n.path.is_some() && !n.children.iter().any(|c| c.tag == "Article") {
                tops.push(n);
                continue;
            }
            stack.extend(n.children.iter().rev());
        }
        for a in tops {
            let (mut none, mut total) = (0, 0);
            let mut stack = vec![a];
            while let Some(n) = stack.pop() {
                if let Some(st) = n.status {
                    total += 1;
                    none += usize::from(st == horei_site::generate::Status::None);
                }
                stack.extend(n.children.iter());
            }
            let title = [&a.title, &a.caption].into_iter().flatten().cloned().collect::<Vec<_>>().join("　");
            info.insert(Unit {
                law_id: f.law_id.clone(),
                article: a.path.clone().unwrap_or_default(),
            }, (none, total, info.len(), title));
        }
    }
    let order = horei_lint::order::order(&deps, |u| {
        let (none, _, position, _) = info.get(u).cloned().unwrap_or((0, 0, usize::MAX, String::new()));
        return (std::cmp::Reverse(none), position);
    });
    let mut rows = Vec::new();
    for (group, units) in order.groups.iter().enumerate() {
        for u in units {
            let Some((none, total, _, title)) = info.get(u) else {
                continue
            };
            if *none == 0 || !chosen.contains(&u.law_id) ||
                prefix.as_ref().is_some_and(|p| !u.article.starts_with(p.as_str())) {
                continue;
            }
            rows.push(PlanRow {
                unit: u.clone(),
                none: *none,
                total: *total,
                title: title.clone(),
                group: group,
                needs: order.needs[group].clone(),
                waits: vec![],
            });
        }
    }
    let todo: BTreeSet<Unit> = rows.iter().map(|r| r.unit.clone()).collect();
    for r in &mut rows {
        r.waits = deps[&r.unit].iter().filter(|d| todo.contains(*d)).cloned().collect();
    }
    return Ok(Plan {
        rows: rows,
        titles: files.iter().map(|f| (f.law_id.clone(), f.title.clone())).collect(),
    });
}

struct Plan {
    rows: Vec<PlanRow>,
    titles: BTreeMap<String, String>,
}

struct PlanRow {
    group: usize,
    needs: BTreeSet<usize>,
    none: usize,
    title: String,
    total: usize,
    unit: Unit,
    waits: Vec<Unit>,
}

fn post_checks(tree: &Path, p: &Placement, cli: &Cli, law_id: &str, lint: bool) -> Result<String> {
    let snapshots = &cli.snapshots;
    let corpus = std::fs::read_to_string(tree.join("nosync/build/corpus.json")).context("corpus.json after build")?;
    let export = Export::from_json(&corpus)?;
    let module = p.module_rel.with_extension("").to_string_lossy().replace(['/', '\\'], ".");
    let mut problems = Vec::new();
    for d in export.decls.iter().filter(|d| d.module == module) {
        if let Some(e) = &d.ir_error {
            problems.push(format!("`{}` does not compile to the IR: {e}", d.name));
        }
    }
    let (law, snapshot, unknown) = horei_site::law_tree(snapshots, &export, law_id)?;
    for path in unknown {
        problems.push(
            format!(
                "citation `@[provision \"{path}\"]` matches no element of {} (use a path shown in the task)",
                snapshot.display()
            ),
        );
    }
    let own: BTreeSet<&str> =
        export.decls.iter().filter(|d| d.module == module).map(|d| d.name.as_str()).collect();
    for m in horei_eval::check_vectors_where(&export, |f| own.contains(f)) {
        problems.push(
            format!(
                "interpreter disagrees with Lean on `#vector {}` (expected {}, got {}); this usually means the rule uses a construct outside the IR fragment",
                m.source,
                m.expected,
                m.got
            ),
        );
    }
    if lint && problems.is_empty() {
        let source = std::fs::read_to_string(tree.join(&p.module_rel)).unwrap_or_default();
        let others = other_laws(cli, &export, law_id);
        let index = horei_lint::LawIndex::new(&law, &export).with_others(&others);
        for f in horei_lint::check(&export, &index, &module, &source).findings {
            problems.push(
                format!(
                    "[{}] {} (if this is wrong for this text, add the line `-- lint: allow {} {} <why>` to the module)",
                    f.check,
                    f.message,
                    f.check,
                    f.provision
                ),
            );
        }
    }
    return Ok(problems.join("\n"));
}

fn record(shared: &Shared, t: Task) -> Result<()> {
    let _g = shared.lock.lock().unwrap();
    let mut st = load_state(&shared.agents);
    if let Some(e) = st.tasks.iter_mut().find(|e| e.law_id == t.law_id && e.article == t.article) {
        *e = t;
    } else {
        st.tasks.push(t);
    }
    std::fs::create_dir_all(&shared.agents)?;
    std::fs::write(shared.agents.join("state.json"), serde_json::to_string_pretty(&st)?)?;
    return Ok(());
}

fn remove_import(file: &Path, line: &str) -> Result<()> {
    let s = std::fs::read_to_string(file).unwrap_or_default();
    let out: Vec<&str> = s.lines().filter(|l| l.trim() != line).collect();
    std::fs::write(file, out.join("\n") + "\n")?;
    return Ok(());
}

async fn run(ctx: &RunCtx<'_>, c: &Corpus, article: &str) -> Result<RunStatus> {
    let law = c.law_id.as_str();
    let module = module_name(article);
    let guide = std::fs::read_to_string(ctx.cli.agents.join("GUIDE.md")).context("agents/GUIDE.md")?;
    let (system, user) = task_prompt(c, article, &module, &guide)?;
    let p = Placement {
        module_rel: Path::new("Law").join(format!("L{law}")).join(format!("{module}.lean")),
        tests_rel: Path::new("Tests").join("Law").join(format!("L{law}_{module}.lean")),
        law_import: format!("import Law.L{law}.{module}"),
        tests_import: format!("import Tests.Law.L{law}_{module}"),
    };
    let ladder = ctx.models.ladder();
    if ladder.is_empty() {
        bail!("empty model ladder");
    }
    let mut task = Task {
        law_id: law.into(),
        article: article.into(),
        module: module.clone(),
        status: "running".into(),
        updated: now(),
        ..Default::default()
    };
    record(ctx.shared, task.clone())?;
    let mut messages = vec![Message {
        role: "user".into(),
        content: json!(user),
    }];
    let mut transcript = json!({
        "law_id": law,
        "article": article,
        "module": module,
        "system": system,
        "turns":[]
    });
    let mut outcome = Err(anyhow!("no attempts"));
    let mut last_problems = String::new();
    let mut capability_block = None;
    'ladder: for model in &ladder {
        task.model = model.clone();
        for attempt in 1 ..= ctx.models.attempts {
            task.attempts += 1;
            eprintln!("[{law} {article}] {model} attempt {attempt}/{} (total {})", ctx.models.attempts, task.attempts);
            let reply = ctx.client.complete(model, &system, &messages, 32000).await?;
            let (i, o) = tokens(&reply.usage);
            task.input_tokens += i;
            task.output_tokens += o;
            let text = reply.text();
            transcript["turns"].as_array_mut().unwrap().push(json!({
                "model": model,
                "request_last": messages.last(),
                "reply": text,
                "stop_reason": reply.stop_reason,
                "usage": reply.usage
            }));
            messages.push(Message {
                role: "assistant".into(),
                content: json!(text),
            });
            if reply.stop_reason.as_deref() == Some("max_tokens") {
                messages.push(Message {
                    role: "user".into(),
                    content: json!(
                        "Your answer was cut off at max_tokens. Resend both complete blocks, more concisely."
                    ),
                });
                continue;
            }
            let extracted: Result<(String, String)> = 'extract: {
                fn block(text: &str, tag: &str) -> Option<String> {
                    let start = text.find(&format!("```lean {tag}"))?;
                    let rest = &text[start..];
                    let nl = rest.find('\n')?;
                    let body = &rest[nl + 1..];
                    let end = body.find("\n```")?;
                    return Some(body[..end].to_string());
                }

                let Some(module) = block(&text, "module") else {
                    break 'extract Err(anyhow!("no ```lean module block in the answer"));
                };
                let Some(tests) = block(&text, "tests") else {
                    break 'extract Err(anyhow!("no ```lean tests block in the answer"));
                };
                break 'extract Ok((module, tests));
            };
            let (module_src, tests_src) = match extracted {
                Ok(x) => x,
                Err(e) => {
                    messages.push(Message {
                        role: "user".into(),
                        content: json!(
                            format!(
                                "{e}. Resend exactly two fenced blocks, ```lean module and ```lean tests, complete."
                            )
                        ),
                    });
                    continue;
                },
            };
            install(&ctx.tree, &p, &module_src, &tests_src)?;
            eprintln!("[{law} {article}] lake build in {}", ctx.tree.display());
            let diags = lake_build(&ctx.tree, &p)?;
            let problems = if diags.is_empty() {
                post_checks(&ctx.tree, &p, &ctx.cli, law, true)?
            } else {
                diags
            };
            if problems.is_empty() {
                outcome = Ok((module_src, tests_src));
                break 'ladder;
            }
            eprintln!("[{law} {article}] {} lines of problems:\n{problems}", problems.lines().count());
            last_problems = problems.clone();
            uninstall(&ctx.tree, &p)?;
            if let Some(blocked) = runtime_capability_block(&problems) {
                capability_block = Some(blocked);
                break 'ladder;
            }
            messages.push(Message {
                role: "user".into(),
                content: json!(
                    format!("The build reported:\n```\n{problems}\n```\nFix these and resend both complete blocks.")
                ),
            });
        }
        if ladder.len() > 1 {
            eprintln!("[{law} {article}] escalating past {model}");
        }
    }
    if let (Ok((module_src, tests_src)), Some(main)) = (&outcome, &ctx.integrate_into) {
        let _g = ctx.shared.lock.lock().unwrap();
        install(main, &p, module_src, tests_src)?;
        eprintln!("[{law} {article}] integrating into {}", main.display());
        let diags = lake_build(main, &p)?;
        let problems = if diags.is_empty() {
            post_checks(main, &p, &ctx.cli, law, true)?
        } else {
            diags
        };
        if !problems.is_empty() {
            uninstall(main, &p)?;
            capability_block = runtime_capability_block(&problems);
            last_problems = format!("integration into the main tree failed:\n{problems}");
            eprintln!("[{law} {article}] {last_problems}");
            outcome = Err(anyhow!("integration failed"));
        }
    }
    match &outcome {
        Ok(_) => {
            task.status = "done".into();
            task.note = format!("{} installed", p.module_rel.display());
            if !ctx.models.no_review {
                let reviewer =
                    ctx
                        .models
                        .review_model
                        .clone()
                        .unwrap_or_else(|| ctx.models.ladder().last().cloned().unwrap_or_default());
                eprintln!("[{law} {article}] review pass with {reviewer}");
                let module_src =
                    std::fs::read_to_string(
                        ctx.integrate_into.as_deref().unwrap_or(&ctx.tree).join(&p.module_rel),
                    )?;
                let text = c.article_text(article)?;
                let q =
                    format!(
                        "Below is a Lean encoding and the statute text it claims to encode.\n\n1. Translate the Lean back into plain Japanese legal prose, definition by definition.\n2. Then list every point where the Lean is narrower, broader, or silent compared with the statute text, citing paths. Say 相違なし if none.\n\n## Lean\n```lean\n{module_src}\n```\n\n## Statute\n{text}"
                    );
                let r =
                    ctx
                        .client
                        .complete(
                            &reviewer,
                            &json!("You review formalisations of Japanese statutes. Be exact and terse."),
                            &[Message {
                                role: "user".into(),
                                content: json!(q),
                            }],
                            16000,
                        )
                        .await?;
                let (i, o) = tokens(&r.usage);
                task.input_tokens += i;
                task.output_tokens += o;
                transcript["review"] = json!({
                    "model": reviewer,
                    "text": r.text()
                });
            }
        },
        Err(e) => {
            if let Some(blocked) = &capability_block {
                task.status = "blocked".into();
                task.note = blocked.clone();
                transcript["capability_block"] = json!(blocked);
            } else {
                task.status = "failed".into();
                task.note = if last_problems.is_empty() {
                    e.to_string()
                } else {
                    last_problems.lines().next().unwrap_or("").to_string()
                };
            }
        },
    }
    task.updated = now();
    std::fs::create_dir_all(ctx.cli.agents.join("nosync").join("transcripts"))?;
    let tpath = ctx.cli.agents.join("nosync").join("transcripts").join(format!("{law}-{article}.json"));
    transcript["status"] = json!(task.status);
    transcript["tokens"] = json!({
        "input": task.input_tokens,
        "output": task.output_tokens
    });
    std::fs::write(&tpath, serde_json::to_string_pretty(&transcript)?)?;
    record(ctx.shared, task.clone())?;
    eprintln!(
        "[{law} {article}] {} ({} in / {} out tokens) — transcript {}",
        task.status,
        task.input_tokens,
        task.output_tokens,
        tpath.display()
    );
    if capability_block.is_some() {
        return Ok(RunStatus::Blocked);
    }
    if task.status != "done" {
        bail!("task failed after {} attempts", task.attempts);
    }
    return Ok(RunStatus::Done);
}

struct RunCtx<'a> {
    cli: &'a Cli,
    client: &'a Client,
    integrate_into: Option<PathBuf>,
    models: &'a ModelOpts,
    shared: &'a Shared,
    tree: PathBuf,
}

#[derive(Debug, Clone, Copy, PartialEq, Eq)]
enum RunStatus {
    Blocked,
    Done,
}

fn runtime_capability_block(problems: &str) -> Option<String> {
    if ["sorry", "native_decide", "axiom", "unsafe"].iter().any(|word| problems.contains(word)) {
        return None;
    }
    return problems
        .lines()
        .find(|line| line.contains("IR") && capability_kind(line).is_some())
        .map(|line| format!("blocked by runtime capability: {}", line.trim()));
}

struct Schedule {
    state: Mutex<(Vec<PlanRow>, BTreeMap<usize, usize>)>,
    wake: std::sync::Condvar,
}

impl Schedule {
    fn finish(&self, r: &PlanRow) {
        let mut st = self.state.lock().unwrap();
        if let Some(n) = st.1.get_mut(&r.group) {
            *n -= 1;
            if *n == 0 {
                st.1.remove(&r.group);
            }
        }
        self.wake.notify_all();
    }

    fn new(rows: Vec<PlanRow>) -> Self {
        let mut busy = BTreeMap::new();
        for r in &rows {
            *busy.entry(r.group).or_insert(0) += 1;
        }
        return Schedule {
            state: Mutex::new((rows, busy)),
            wake: std::sync::Condvar::new(),
        };
    }

    fn take(&self) -> Option<PlanRow> {
        let mut st = self.state.lock().unwrap();
        loop {
            if st.0.is_empty() {
                return None;
            }
            let busy = &st.1;
            if let Some(i) = st.0.iter().position(|r| !r.needs.iter().any(|g| busy.contains_key(g))) {
                return Some(st.0.remove(i));
            }
            st = self.wake.wait(st).unwrap();
        }
    }
}

struct Shared {
    agents: PathBuf,
    lock: Mutex<()>,
}

fn should_run(task: Option<&Task>, retry_failed: bool, retry_blocked: bool) -> bool {
    return match task {
        None => true,
        Some(task) => {
            (task.status == "failed" && retry_failed) || (task.status == "blocked" && retry_blocked)
        },
    };
}

#[derive(Debug, Default, Serialize, Deserialize)]
struct State {
    tasks: Vec<Task>,
}

#[derive(Debug, Clone, Serialize, Deserialize, Default)]
struct Task {
    article: String,
    attempts: usize,
    input_tokens: u64,
    law_id: String,
    model: String,
    module: String,
    note: String,
    output_tokens: u64,
    status: String,
    updated: String,
}

fn task_prompt(c: &Corpus, article: &str, module: &str, guide: &str) -> Result<(Value, String)> {
    let text = c.article_text(article)?;
    let mut lines = Vec::new();
    let mut modules = std::collections::BTreeSet::new();
    for d in &c.export.decls {
        let Some(p) = &d.provision else {
            continue
        };
        if p.instrument.law_id != c.law_id {
            continue;
        }
        modules.insert(d.module.clone());
        let doc = d.doc.as_deref().unwrap_or("").lines().next().unwrap_or("");
        lines.push(format!("- `{}` : `{}`  — [{}] {}", d.name, d.type_, p.path(), doc));
    }
    let vocab = lines.join("\n");
    let imports = modules.iter().map(|m| format!("import {m}")).collect::<Vec<_>>().join("\n");
    let law_block =
        format!(
            "# Law: {title} ({law_id})\n\nNamespace: `{ns}`\n\nInstrument line to use verbatim:\n```lean\n{instr}\n```\n\n\
## Existing definitions for this law (import and reuse; do not redefine)\n\n{imports_hint}\n{vocab}\n",
            title = c.law["title"].as_str().unwrap_or(""),
            law_id = c.law_id,
            ns = c.namespace(),
            instr = c.instrument_line(),
            imports_hint = if imports.is_empty() {
                "(none yet)".to_string()
            } else {
                format!("```lean\n{imports}\n```")
            },
            vocab = if vocab.is_empty() {
                "(none yet)".to_string()
            } else {
                vocab
            },
        );
    let user =
        format!(
            "# Task\n\nEncode the following article as the module `{module}`.\n\n\
## The article (each element prefixed with its citation path)\n\n{text}\n\
## Deliver\n\nThe two fenced blocks described in the guide: ```lean module (file `lean/Law/L{law_id}/{module}.lean`) and ```lean tests (file `lean/Tests/Law/L{law_id}_{module}.lean`). Cite with the paths shown in brackets.",
            law_id = c.law_id,
        );
    return Ok((json!([cached_block(guide), cached_block(&law_block)]), user));
}

fn uninstall(tree: &Path, p: &Placement) -> Result<()> {
    let _ = std::fs::remove_file(tree.join(&p.module_rel));
    let _ = std::fs::remove_file(tree.join(&p.tests_rel));
    remove_import(&tree.join("Law.lean"), &p.law_import)?;
    remove_import(&tree.join("Tests").join("Law.lean"), &p.tests_import)?;
    return Ok(());
}
