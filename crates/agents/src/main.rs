//! `horei-agents`: turns unencoded provisions into Lean with a model in a
//! checker loop. The model gets the guide, the vocabulary already defined for
//! the law, and the provision's text with citation paths; its answer is
//! written into the Lake project and built; errors and linter warnings go
//! back to it; on success the exported vectors are run through the Rust
//! interpreter as well. Everything it did is kept as a transcript for review.

use anyhow::{anyhow, bail, Context, Result};
use clap::{Parser, Subcommand};
use horei_api::Export;
use serde::{Deserialize, Serialize};
use serde_json::{json, Value};
use std::collections::BTreeMap;
use std::path::{Path, PathBuf};

mod claude;
use claude::{Backend, Client, Message};

#[derive(Parser)]
#[command(name = "horei-agents", about = "Encoding agents for the Horei corpus")]
struct Cli {
    /// Directory written by `horei site` (corpus.json, law/*.json).
    #[arg(long, env = "HOREI_DATA", default_value = "site/data")]
    data: PathBuf,
    /// The Lake project.
    #[arg(long, default_value = "lean")]
    lean: PathBuf,
    /// Where state, transcripts and the guide live.
    #[arg(long, default_value = "agents")]
    agents: PathBuf,
    #[command(subcommand)]
    cmd: Cmd,
}

#[derive(Subcommand)]
enum Cmd {
    /// List articles of a law that are not (fully) encoded, largest first.
    Plan {
        law: String,
        /// Only articles whose number starts with this.
        #[arg(long)]
        article: Option<String>,
    },
    /// Encode one article: prompt, build, feed back errors, record.
    Run {
        law: String,
        article: String,
        #[arg(long, default_value_t = 4)]
        attempts: usize,
        #[arg(long, env = "ANTHROPIC_MODEL", default_value = "claude-opus-5-5")]
        model: String,
        #[arg(long, env = "ANTHROPIC_API_KEY", hide_env_values = true)]
        api_key: Option<String>,
        #[arg(
            long,
            env = "ANTHROPIC_BASE_URL",
            default_value = "https://api.anthropic.com"
        )]
        base_url: String,
        /// Use this file as the model's answer instead of calling the API (for
        /// exercising the loop).
        #[arg(long)]
        fake_response: Option<PathBuf>,
        /// Skip the back-translation review pass.
        #[arg(long)]
        no_review: bool,
    },
    /// Encode every article of a law that still has unencoded elements, largest
    /// first, one at a time (Lake builds share one tree). Already recorded
    /// tasks are skipped unless --retry-failed.
    Queue {
        law: String,
        #[arg(long)]
        article: Option<String>,
        #[arg(long)]
        limit: Option<usize>,
        #[arg(long)]
        retry_failed: bool,
        #[arg(long, default_value_t = 4)]
        attempts: usize,
        #[arg(long, env = "ANTHROPIC_MODEL", default_value = "claude-opus-5-5")]
        model: String,
        #[arg(long, env = "ANTHROPIC_API_KEY", hide_env_values = true)]
        api_key: Option<String>,
        #[arg(
            long,
            env = "ANTHROPIC_BASE_URL",
            default_value = "https://api.anthropic.com"
        )]
        base_url: String,
        #[arg(long)]
        no_review: bool,
    },
    /// Print the prompt that `run` would send for an article, without calling anything.
    Prompt { law: String, article: String },
    /// Show recorded tasks.
    Status,
}

#[derive(Debug, Clone, Serialize, Deserialize)]
struct Task {
    law_id: String,
    article: String,
    module: String,
    status: String,
    attempts: usize,
    updated: String,
    note: String,
}

#[derive(Debug, Default, Serialize, Deserialize)]
struct State {
    tasks: Vec<Task>,
}

fn now() -> String {
    let secs = std::time::SystemTime::now()
        .duration_since(std::time::UNIX_EPOCH)
        .unwrap()
        .as_secs();
    format!("{secs}")
}

fn load_state(dir: &Path) -> State {
    std::fs::read_to_string(dir.join("state.json"))
        .ok()
        .and_then(|s| serde_json::from_str(&s).ok())
        .unwrap_or_default()
}

fn save_state(dir: &Path, st: &State) -> Result<()> {
    std::fs::create_dir_all(dir)?;
    std::fs::write(dir.join("state.json"), serde_json::to_string_pretty(st)?)?;
    Ok(())
}

fn upsert(st: &mut State, t: Task) {
    if let Some(e) = st
        .tasks
        .iter_mut()
        .find(|e| e.law_id == t.law_id && e.article == t.article)
    {
        *e = t;
    } else {
        st.tasks.push(t);
    }
}

struct Corpus {
    export: Export,
    law: Value,
    law_id: String,
}

impl Corpus {
    fn load(data: &Path, law_id: &str) -> Result<Self> {
        let export = Export::from_json(
            &std::fs::read_to_string(data.join("corpus.json")).context("corpus.json")?,
        )?;
        let law: Value = serde_json::from_str(
            &std::fs::read_to_string(data.join("law").join(format!("{law_id}.json")))
                .with_context(|| {
                    format!("no law {law_id} under {}; run `horei site`", data.display())
                })?,
        )?;
        Ok(Corpus {
            export,
            law,
            law_id: law_id.to_string(),
        })
    }

    fn find<'a>(n: &'a Value, path: &str) -> Option<&'a Value> {
        if n.get("path").and_then(|p| p.as_str()) == Some(path) {
            return Some(n);
        }
        n.get("children")?
            .as_array()?
            .iter()
            .find_map(|c| Self::find(c, path))
    }

    fn articles(&self) -> Vec<&Value> {
        fn walk<'a>(n: &'a Value, out: &mut Vec<&'a Value>) {
            if n.get("tag").and_then(|t| t.as_str()) == Some("Article") && n.get("path").is_some() {
                out.push(n);
                return;
            }
            if let Some(cs) = n.get("children").and_then(|c| c.as_array()) {
                cs.iter().for_each(|c| walk(c, out));
            }
        }
        let mut out = Vec::new();
        walk(&self.law["root"], &mut out);
        out
    }

    /// The provision as the model should see it: indented, every citable
    /// element prefixed with its path.
    fn render(n: &Value, depth: usize, out: &mut String) {
        let indent = "  ".repeat(depth);
        let path = n
            .get("path")
            .and_then(|p| p.as_str())
            .map(|p| format!("[{p}] "))
            .unwrap_or_default();
        let title = ["title", "caption"]
            .iter()
            .filter_map(|k| n.get(*k).and_then(|v| v.as_str()))
            .collect::<Vec<_>>()
            .join("　");
        let text = n.get("text").and_then(|t| t.as_str()).unwrap_or("");
        if !path.is_empty() || !title.is_empty() || !text.is_empty() {
            out.push_str(&format!(
                "{indent}{path}{title}{}{text}\n",
                if title.is_empty() { "" } else { "　" }
            ));
        }
        if let Some(cs) = n.get("children").and_then(|c| c.as_array()) {
            for c in cs {
                Self::render(c, depth + 1, out);
            }
        }
    }

    fn count(n: &Value, status: &str) -> usize {
        let me = usize::from(n.get("status").and_then(|s| s.as_str()) == Some(status));
        me + n
            .get("children")
            .and_then(|c| c.as_array())
            .map(|cs| cs.iter().map(|c| Self::count(c, status)).sum())
            .unwrap_or(0)
    }

    fn instrument_line(&self) -> String {
        if let Some(i) = self
            .export
            .instruments
            .iter()
            .find(|i| i.law_id == self.law_id)
        {
            let kw = kind_keyword(i.kind);
            return format!(
                "instrument \"{}\" \"{}\" \"{kw}\" \"{}\"",
                i.law_id, i.revision_id, i.title
            );
        }
        let kind: Option<horei_api::SourceKind> = self
            .law
            .get("kind")
            .and_then(|k| serde_json::from_value(k.clone()).ok());
        format!(
            "instrument \"{}\" \"{}\" \"{}\" \"{}\"",
            self.law_id,
            self.law["revision_id"].as_str().unwrap_or(""),
            kind.map(kind_keyword).unwrap_or("法律"),
            self.law["title"].as_str().unwrap_or("")
        )
    }

    fn namespace(&self) -> String {
        self.export
            .decls
            .iter()
            .find(|d| {
                d.provision
                    .as_ref()
                    .map(|p| p.instrument.law_id == self.law_id)
                    .unwrap_or(false)
            })
            .and_then(|d| d.name.rsplit_once('.').map(|(ns, _)| ns.to_string()))
            .unwrap_or_else(|| format!("«{}»", self.law["title"].as_str().unwrap_or("法")))
    }

    fn vocabulary(&self) -> (String, Vec<String>) {
        let mut lines = Vec::new();
        let mut modules = std::collections::BTreeSet::new();
        for d in &self.export.decls {
            let Some(p) = &d.provision else { continue };
            if p.instrument.law_id != self.law_id {
                continue;
            }
            modules.insert(d.module.clone());
            let doc = d.doc.as_deref().unwrap_or("").lines().next().unwrap_or("");
            lines.push(format!(
                "- `{}` : `{}`  — [{}] {}",
                d.name,
                d.type_,
                p.path(),
                doc
            ));
        }
        (lines.join("\n"), modules.into_iter().collect())
    }
}

fn kind_keyword(k: horei_api::SourceKind) -> &'static str {
    use horei_api::SourceKind::*;
    match k {
        Constitution => "憲法",
        Act => "法律",
        CabinetOrder => "政令",
        Ordinance => "府省令",
        Rule => "規則",
        PublicNotice => "告示",
        LocalOrdinance => "条例",
        AdminGuidance => "行政指導",
        CaseLaw => "判例",
    }
}

fn module_name(article: &str) -> String {
    format!("Art{}", article.replace(['-', '/'], "_"))
}

/// Pull the two fenced blocks out of the model's answer.
fn extract(text: &str) -> Result<(String, String)> {
    fn block(text: &str, tag: &str) -> Option<String> {
        let start = text.find(&format!("```lean {tag}"))?;
        let rest = &text[start..];
        let nl = rest.find('\n')?;
        let body = &rest[nl + 1..];
        let end = body.find("\n```")?;
        Some(body[..end].to_string())
    }
    let module =
        block(text, "module").ok_or_else(|| anyhow!("no ```lean module block in the answer"))?;
    let tests =
        block(text, "tests").ok_or_else(|| anyhow!("no ```lean tests block in the answer"))?;
    Ok((module, tests))
}

struct Placement {
    module_file: PathBuf,
    tests_file: PathBuf,
    law_import: String,
    tests_import: String,
}

fn placement(lean: &Path, law_id: &str, module: &str) -> Placement {
    Placement {
        module_file: lean
            .join("Law")
            .join(format!("L{law_id}"))
            .join(format!("{module}.lean")),
        tests_file: lean
            .join("Tests")
            .join("Agents")
            .join(format!("L{law_id}_{module}.lean")),
        law_import: format!("import Law.L{law_id}.{module}"),
        tests_import: format!("import Tests.Agents.L{law_id}_{module}"),
    }
}

fn add_import(file: &Path, line: &str) -> Result<()> {
    let s = std::fs::read_to_string(file).unwrap_or_default();
    if s.lines().any(|l| l.trim() == line) {
        return Ok(());
    }
    let mut lines: Vec<&str> = s.lines().collect();
    lines.push(line);
    // keep imports together and sorted at the top; comments stay where they are
    let (mut imports, rest): (Vec<&str>, Vec<&str>) =
        lines.into_iter().partition(|l| l.starts_with("import "));
    imports.sort();
    imports.dedup();
    let mut out = imports.join("\n");
    if !rest.is_empty() {
        out.push('\n');
        out.push_str(&rest.join("\n"));
    }
    out.push('\n');
    std::fs::write(file, out)?;
    Ok(())
}

fn remove_import(file: &Path, line: &str) -> Result<()> {
    let s = std::fs::read_to_string(file).unwrap_or_default();
    let out: Vec<&str> = s.lines().filter(|l| l.trim() != line).collect();
    std::fs::write(file, out.join("\n") + "\n")?;
    Ok(())
}

fn install(lean: &Path, p: &Placement, module: &str, tests: &str) -> Result<()> {
    std::fs::create_dir_all(p.module_file.parent().unwrap())?;
    std::fs::create_dir_all(p.tests_file.parent().unwrap())?;
    std::fs::write(&p.module_file, module)?;
    std::fs::write(&p.tests_file, tests)?;
    add_import(&lean.join("Law.lean"), &p.law_import)?;
    add_import(&lean.join("Tests").join("Agents.lean"), &p.tests_import)?;
    Ok(())
}

fn uninstall(lean: &Path, p: &Placement) -> Result<()> {
    let _ = std::fs::remove_file(&p.module_file);
    let _ = std::fs::remove_file(&p.tests_file);
    remove_import(&lean.join("Law.lean"), &p.law_import)?;
    remove_import(&lean.join("Tests").join("Agents.lean"), &p.tests_import)?;
    Ok(())
}

/// Run `lake build`; return the diagnostics that concern the new files (and
/// any error at all), or an empty string when the build is clean.
fn lake_build(lean: &Path, p: &Placement) -> Result<String> {
    let out = std::process::Command::new("lake")
        .arg("build")
        .current_dir(lean)
        .output()
        .context("running lake (is it on PATH?)")?;
    let text = format!(
        "{}{}",
        String::from_utf8_lossy(&out.stdout),
        String::from_utf8_lossy(&out.stderr)
    );
    let mine = [
        p.module_file
            .strip_prefix(lean)
            .unwrap()
            .to_string_lossy()
            .to_string(),
        p.tests_file
            .strip_prefix(lean)
            .unwrap()
            .to_string_lossy()
            .to_string(),
    ];
    let mut keep = Vec::new();
    let mut capturing = false;
    for line in text.lines() {
        let is_diag = line.starts_with("error:")
            || line.starts_with("warning:")
            || line.contains(": error:")
            || line.contains(": warning:");
        if is_diag {
            capturing = (line.starts_with("error") || line.contains(": error"))
                || mine.iter().any(|m| line.contains(m.as_str()));
            // lake's own summary lines are noise
            if line.starts_with("error: build failed")
                || line.contains("Some required targets logged failures")
            {
                capturing = false;
            }
        } else if line.starts_with('✔')
            || line.starts_with('ℹ')
            || line.starts_with('✖')
            || line.starts_with("trace:")
            || line.starts_with("Build completed")
            || line.starts_with("Some required targets")
            || line.starts_with("- ")
        {
            capturing = false;
        }
        if capturing {
            keep.push(line);
        }
    }
    if !out.status.success() && keep.is_empty() {
        keep.push("lake build failed:");
        keep.extend(
            text.lines()
                .rev()
                .take(30)
                .collect::<Vec<_>>()
                .into_iter()
                .rev(),
        );
    }
    Ok(keep.join("\n"))
}

/// After a clean build: the interpreter must agree with Lean on every vector,
/// and every new declaration must have IR.
fn post_checks(lean: &Path, module_file: &Path) -> Result<String> {
    let corpus = std::fs::read_to_string(lean.join(".lake/build/corpus.json"))
        .context("corpus.json after build")?;
    let export = Export::from_json(&corpus)?;
    let mut problems = Vec::new();
    let rel = module_file.strip_prefix(lean).unwrap().with_extension("");
    let module = rel.to_string_lossy().replace(['/', '\\'], ".");
    for d in export.decls.iter().filter(|d| d.module == module) {
        if let Some(e) = &d.ir_error {
            problems.push(format!("`{}` does not compile to the IR: {e}", d.name));
        }
    }
    for m in horei_eval::check_vectors(&export) {
        problems.push(format!("interpreter disagrees with Lean on `#vector {}` (expected {}, got {}); this usually means the rule uses a construct outside the IR fragment", m.source, m.expected, m.got));
    }
    Ok(problems.join("\n"))
}

fn task_prompt(c: &Corpus, article: &str, module: &str, guide: &str) -> Result<(String, String)> {
    let node = Corpus::find(&c.law["root"], article)
        .ok_or_else(|| anyhow!("no article {article} in {}", c.law_id))?;
    let mut text = String::new();
    Corpus::render(node, 0, &mut text);
    let (vocab, modules) = c.vocabulary();
    let imports = modules
        .iter()
        .map(|m| format!("import {m}"))
        .collect::<Vec<_>>()
        .join("\n");
    let user = format!(
        "# Task\n\nEncode the following article of {title} ({law_id}) as the module `{module}` in namespace `{ns}`.\n\n\
## Instrument line to use verbatim\n\n```lean\n{instr}\n```\n\n\
## Existing definitions for this law (import and reuse; do not redefine)\n\n{imports_hint}\n{vocab}\n\n\
## The article (each element prefixed with its citation path)\n\n{text}\n\
## Deliver\n\nThe two fenced blocks described in the guide: ```lean module (file `lean/Law/L{law_id}/{module}.lean`) and ```lean tests (file `lean/Tests/Agents/L{law_id}_{module}.lean`). Cite with the paths shown in brackets.",
        title = c.law["title"].as_str().unwrap_or(""),
        law_id = c.law_id,
        ns = c.namespace(),
        instr = c.instrument_line(),
        imports_hint = if imports.is_empty() { "(none yet)".to_string() } else { format!("```lean\n{imports}\n```") },
        vocab = if vocab.is_empty() { "(none yet)".to_string() } else { vocab },
    );
    Ok((guide.to_string(), user))
}

async fn run(
    cli: &Cli,
    law: &str,
    article: &str,
    attempts: usize,
    client: Client,
    review: bool,
) -> Result<()> {
    let c = Corpus::load(&cli.data, law)?;
    let module = module_name(article);
    let guide = std::fs::read_to_string(cli.agents.join("GUIDE.md")).context("agents/GUIDE.md")?;
    let (system, user) = task_prompt(&c, article, &module, &guide)?;
    let p = placement(&cli.lean, law, &module);
    let mut state = load_state(&cli.agents);
    let mut task = Task {
        law_id: law.into(),
        article: article.into(),
        module: module.clone(),
        status: "running".into(),
        attempts: 0,
        updated: now(),
        note: String::new(),
    };
    upsert(&mut state, task.clone());
    save_state(&cli.agents, &state)?;

    let mut messages = vec![Message {
        role: "user".into(),
        content: json!(user),
    }];
    let mut transcript =
        json!({"law_id": law, "article": article, "module": module, "system": system, "turns": []});
    let mut outcome = Err(anyhow!("no attempts"));
    let mut last_problems = String::new();
    for attempt in 1..=attempts {
        task.attempts = attempt;
        eprintln!(
            "[{law} {article}] attempt {attempt}/{attempts}: asking {}",
            client.model
        );
        let reply = client.complete(&system, &messages, 32000).await?;
        let text = reply.text();
        transcript["turns"].as_array_mut().unwrap().push(json!({"request_last": messages.last(), "reply": text, "stop_reason": reply.stop_reason, "usage": reply.usage}));
        messages.push(Message {
            role: "assistant".into(),
            content: json!(text),
        });
        if reply.stop_reason.as_deref() == Some("max_tokens") {
            messages.push(Message { role: "user".into(), content: json!("Your answer was cut off at max_tokens. Resend both complete blocks, more concisely.") });
            continue;
        }
        let (module_src, tests_src) = match extract(&text) {
            Ok(x) => x,
            Err(e) => {
                messages.push(Message { role: "user".into(), content: json!(format!("{e}. Resend exactly two fenced blocks, ```lean module and ```lean tests, complete.")) });
                continue;
            }
        };
        install(&cli.lean, &p, &module_src, &tests_src)?;
        eprintln!("[{law} {article}] lake build");
        let diags = lake_build(&cli.lean, &p)?;
        let problems = if diags.is_empty() {
            post_checks(&cli.lean, &p.module_file)?
        } else {
            diags
        };
        if problems.is_empty() {
            outcome = Ok(());
            break;
        }
        eprintln!(
            "[{law} {article}] {} lines of problems",
            problems.lines().count()
        );
        last_problems = problems.clone();
        uninstall(&cli.lean, &p)?;
        messages.push(Message { role: "user".into(), content: json!(format!("The build reported:\n```\n{problems}\n```\nFix these and resend both complete blocks.")) });
    }

    match outcome {
        Ok(()) => {
            task.status = "done".into();
            task.note = format!("{} installed", p.module_file.display());
            if review {
                eprintln!("[{law} {article}] review pass");
                let module_src = std::fs::read_to_string(&p.module_file)?;
                let node = Corpus::find(&c.law["root"], article).unwrap();
                let mut text = String::new();
                Corpus::render(node, 0, &mut text);
                let q = format!("Below is a Lean encoding and the statute text it claims to encode.\n\n1. Translate the Lean back into plain Japanese legal prose, definition by definition.\n2. Then list every point where the Lean is narrower, broader, or silent compared with the statute text, citing paths. Say 相違なし if none.\n\n## Lean\n```lean\n{module_src}\n```\n\n## Statute\n{text}");
                let r = client
                    .complete(
                        "You review formalisations of Japanese statutes. Be exact and terse.",
                        &[Message {
                            role: "user".into(),
                            content: json!(q),
                        }],
                        16000,
                    )
                    .await?;
                transcript["review"] = json!(r.text());
            }
        }
        Err(e) => {
            task.status = "failed".into();
            task.note = if last_problems.is_empty() {
                e.to_string()
            } else {
                last_problems.lines().next().unwrap_or("").to_string()
            };
        }
    }
    task.updated = now();
    std::fs::create_dir_all(cli.agents.join("transcripts"))?;
    let tpath = cli
        .agents
        .join("transcripts")
        .join(format!("{law}-{article}.json"));
    transcript["status"] = json!(task.status);
    std::fs::write(&tpath, serde_json::to_string_pretty(&transcript)?)?;
    upsert(&mut state, task.clone());
    save_state(&cli.agents, &state)?;
    eprintln!(
        "[{law} {article}] {} — transcript {}",
        task.status,
        tpath.display()
    );
    if task.status != "done" {
        bail!("task failed after {} attempts", task.attempts);
    }
    Ok(())
}

fn backend(
    api_key: &Option<String>,
    base_url: &str,
    fake_response: &Option<PathBuf>,
) -> Result<Backend> {
    Ok(match fake_response {
        Some(f) => Backend::Fake {
            text: std::fs::read_to_string(f).with_context(|| format!("reading {}", f.display()))?,
        },
        None => Backend::Api {
            key: api_key.clone().ok_or_else(|| {
                anyhow!("set ANTHROPIC_API_KEY or --api-key (or use --fake-response)")
            })?,
            base: base_url.trim_end_matches('/').to_string(),
        },
    })
}

/// Articles with unencoded elements, most unencoded first: `(none, total, path, title)`.
fn plan(c: &Corpus, prefix: &Option<String>) -> Vec<(usize, usize, String, String)> {
    let mut rows: Vec<(usize, usize, String, String)> = c
        .articles()
        .into_iter()
        .filter(|a| {
            prefix
                .as_ref()
                .map(|p| a["path"].as_str().unwrap_or("").starts_with(p.as_str()))
                .unwrap_or(true)
        })
        .map(|a| {
            let none = Corpus::count(a, "none");
            let total = ["cited", "covered", "partial", "none"]
                .iter()
                .map(|s| Corpus::count(a, s))
                .sum::<usize>();
            let title = ["title", "caption"]
                .iter()
                .filter_map(|k| a.get(*k).and_then(|v| v.as_str()))
                .collect::<Vec<_>>()
                .join("　");
            (
                none,
                total,
                a["path"].as_str().unwrap_or("").to_string(),
                title,
            )
        })
        .filter(|(none, _, _, _)| *none > 0)
        .collect();
    rows.sort_by_key(|a| std::cmp::Reverse(a.0));
    rows
}

fn main() -> Result<()> {
    let cli = Cli::parse();
    match &cli.cmd {
        Cmd::Plan { law, article } => {
            let c = Corpus::load(&cli.data, law)?;
            let rows = plan(&c, article);
            println!(
                "{} articles with unencoded elements in {}",
                rows.len(),
                c.law["title"].as_str().unwrap_or("")
            );
            for (none, total, path, title) in rows {
                println!("{none:>4}/{total:<4} {path:<14} {title}");
            }
        }
        Cmd::Queue {
            law,
            article,
            limit,
            retry_failed,
            attempts,
            model,
            api_key,
            base_url,
            no_review,
        } => {
            let c = Corpus::load(&cli.data, law)?;
            let state = load_state(&cli.agents);
            let todo: Vec<String> = plan(&c, article)
                .into_iter()
                .map(|(_, _, path, _)| path)
                .filter(|path| {
                    match state
                        .tasks
                        .iter()
                        .find(|t| &t.law_id == law && &t.article == path)
                    {
                        None => true,
                        Some(t) => t.status == "failed" && *retry_failed,
                    }
                })
                .take(limit.unwrap_or(usize::MAX))
                .collect();
            eprintln!("queue: {} articles", todo.len());
            let rt = tokio::runtime::Builder::new_multi_thread()
                .enable_all()
                .build()?;
            let mut done = 0;
            let mut failed = 0;
            for path in todo {
                let client = Client {
                    model: model.clone(),
                    backend: backend(api_key, base_url, &None)?,
                    log: loga::Log::new_root(loga::INFO),
                };
                match rt.block_on(run(&cli, law, &path, *attempts, client, !*no_review)) {
                    Ok(()) => done += 1,
                    Err(e) => {
                        failed += 1;
                        eprintln!("[{law} {path}] {e}");
                    }
                }
            }
            println!("queue finished: {done} done, {failed} failed");
        }
        Cmd::Prompt { law, article } => {
            let c = Corpus::load(&cli.data, law)?;
            let guide =
                std::fs::read_to_string(cli.agents.join("GUIDE.md")).context("agents/GUIDE.md")?;
            let (system, user) = task_prompt(&c, article, &module_name(article), &guide)?;
            println!(
                "=== system ({} chars)\n{system}\n=== user\n{user}",
                system.len()
            );
        }
        Cmd::Status => {
            let st = load_state(&cli.agents);
            let mut counts: BTreeMap<&str, usize> = BTreeMap::new();
            for t in &st.tasks {
                *counts.entry(t.status.as_str()).or_default() += 1;
            }
            println!(
                "{} tasks: {}",
                st.tasks.len(),
                counts
                    .iter()
                    .map(|(k, v)| format!("{k}={v}"))
                    .collect::<Vec<_>>()
                    .join(", ")
            );
            for t in &st.tasks {
                println!(
                    "{:<7} {:<16} {:<12} attempts={} {}",
                    t.status, t.law_id, t.article, t.attempts, t.note
                );
            }
        }
        Cmd::Run {
            law,
            article,
            attempts,
            model,
            api_key,
            base_url,
            fake_response,
            no_review,
        } => {
            let backend = match fake_response {
                Some(f) => Backend::Fake {
                    text: std::fs::read_to_string(f)
                        .with_context(|| format!("reading {}", f.display()))?,
                },
                None => Backend::Api {
                    key: api_key.clone().ok_or_else(|| {
                        anyhow!("set ANTHROPIC_API_KEY or --api-key (or use --fake-response)")
                    })?,
                    base: base_url.trim_end_matches('/').to_string(),
                },
            };
            let client = Client {
                model: model.clone(),
                backend,
                log: loga::Log::new_root(loga::INFO),
            };
            let rt = tokio::runtime::Builder::new_multi_thread()
                .enable_all()
                .build()?;
            rt.block_on(run(&cli, law, article, *attempts, client, !*no_review))?;
        }
    }
    Ok(())
}
