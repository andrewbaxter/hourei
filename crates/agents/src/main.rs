//! `horei-agents`: turns unencoded provisions into Lean with a model in a
//! checker loop. The model gets the guide, the vocabulary already defined for
//! the law, and the provision's text with citation paths; its answer is
//! written into a Lake project and built; errors and linter warnings go back
//! to it; on success the exported vectors are run through the Rust interpreter
//! as well. Everything it did is kept as a transcript for review.
//!
//! Cost control: the guide and the law's vocabulary are sent as cached system
//! blocks; `--model` takes a ladder (`claude-haiku-5-5,claude-sonnet-5-5`) and
//! a stronger model only takes over, with the whole conversation so far, after
//! the cheaper one has used its attempts; the review pass can use yet another
//! model. `queue --workers N` runs N articles at once, each in its own copy of
//! the Lake tree, and integrates each success into the main tree serially.

use anyhow::{anyhow, bail, Context, Result};
use clap::{Args, Parser, Subcommand};
use horei_api::Export;
use serde::{Deserialize, Serialize};
use serde_json::{json, Value};
use std::collections::BTreeMap;
use std::path::{Path, PathBuf};
use std::sync::{Arc, Mutex};

mod claude;
use claude::{cached_block, tokens, Backend, Client, Message};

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

#[derive(Args, Clone)]
struct ModelOpts {
    /// Attempts per model before escalating to the next one in the ladder.
    #[arg(long, default_value_t = 3)]
    attempts: usize,
    /// Comma-separated ladder, cheapest first.
    #[arg(
        long,
        env = "HOREI_MODELS",
        default_value = "claude-haiku-5-5,claude-sonnet-5-5,claude-opus-5-5"
    )]
    model: String,
    /// Model for the back-translation review; defaults to the last in the ladder.
    #[arg(long, env = "HOREI_REVIEW_MODEL")]
    review_model: Option<String>,
    #[arg(long, env = "ANTHROPIC_API_KEY", hide_env_values = true)]
    api_key: Option<String>,
    #[arg(
        long,
        env = "ANTHROPIC_BASE_URL",
        default_value = "https://api.anthropic.com"
    )]
    base_url: String,
    /// Skip the back-translation review pass.
    #[arg(long)]
    no_review: bool,
}

impl ModelOpts {
    fn ladder(&self) -> Vec<String> {
        self.model
            .split(',')
            .map(|s| s.trim().to_string())
            .filter(|s| !s.is_empty())
            .collect()
    }
    fn reviewer(&self) -> String {
        self.review_model
            .clone()
            .unwrap_or_else(|| self.ladder().last().cloned().unwrap_or_default())
    }
}

#[derive(Subcommand)]
enum Cmd {
    /// List articles of a law that are not (fully) encoded, largest first.
    Plan {
        law: String,
        #[arg(long)]
        article: Option<String>,
    },
    /// Encode one article: prompt, build, feed back errors, record.
    Run {
        law: String,
        article: String,
        #[command(flatten)]
        models: ModelOpts,
        /// Use this file as the model's answer instead of calling the API.
        #[arg(long)]
        fake_response: Option<PathBuf>,
    },
    /// Encode every article of a law that still has unencoded elements,
    /// largest first. Recorded tasks are skipped unless --retry-failed.
    Queue {
        law: String,
        #[arg(long)]
        article: Option<String>,
        #[arg(long)]
        limit: Option<usize>,
        #[arg(long)]
        retry_failed: bool,
        /// Parallel workers, each with its own copy of the Lake tree under agents/work/.
        #[arg(long, default_value_t = 1)]
        workers: usize,
        #[command(flatten)]
        models: ModelOpts,
        /// Canned answer for every task (exercises workers and integration without a key).
        #[arg(long)]
        fake_response: Option<PathBuf>,
    },
    /// Print the prompt that `run` would send for an article.
    Prompt { law: String, article: String },
    /// Show recorded tasks and token totals.
    Status,
}

#[derive(Debug, Clone, Serialize, Deserialize, Default)]
struct Task {
    law_id: String,
    article: String,
    module: String,
    status: String,
    attempts: usize,
    /// Model that produced the accepted answer (or the last one tried).
    model: String,
    input_tokens: u64,
    output_tokens: u64,
    updated: String,
    note: String,
}

#[derive(Debug, Default, Serialize, Deserialize)]
struct State {
    tasks: Vec<Task>,
}

fn now() -> String {
    std::time::SystemTime::now()
        .duration_since(std::time::UNIX_EPOCH)
        .unwrap()
        .as_secs()
        .to_string()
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

/// Read-modify-write under the shared lock so workers do not clobber each other.
fn record(shared: &Shared, t: Task) -> Result<()> {
    let _g = shared.lock.lock().unwrap();
    let mut st = load_state(&shared.agents);
    if let Some(e) = st
        .tasks
        .iter_mut()
        .find(|e| e.law_id == t.law_id && e.article == t.article)
    {
        *e = t;
    } else {
        st.tasks.push(t);
    }
    save_state(&shared.agents, &st)
}

struct Shared {
    agents: PathBuf,
    /// Serialises writes to the main Lake tree and to state.json.
    lock: Mutex<()>,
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

    fn article_text(&self, article: &str) -> Result<String> {
        let node = Self::find(&self.law["root"], article)
            .ok_or_else(|| anyhow!("no article {article} in {}", self.law_id))?;
        let mut text = String::new();
        Self::render(node, 0, &mut text);
        Ok(text)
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
            return format!(
                "instrument \"{}\" \"{}\" \"{}\" \"{}\"",
                i.law_id,
                i.revision_id,
                kind_keyword(i.kind),
                i.title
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

/// Where a module's files go in a Lake tree, and the import lines that wire it in.
struct Placement {
    module_rel: PathBuf,
    tests_rel: PathBuf,
    law_import: String,
    tests_import: String,
}

fn placement(law_id: &str, module: &str) -> Placement {
    Placement {
        module_rel: Path::new("Law")
            .join(format!("L{law_id}"))
            .join(format!("{module}.lean")),
        tests_rel: Path::new("Tests")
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

fn install(tree: &Path, p: &Placement, module: &str, tests: &str) -> Result<()> {
    let m = tree.join(&p.module_rel);
    let t = tree.join(&p.tests_rel);
    std::fs::create_dir_all(m.parent().unwrap())?;
    std::fs::create_dir_all(t.parent().unwrap())?;
    std::fs::write(&m, module)?;
    std::fs::write(&t, tests)?;
    add_import(&tree.join("Law.lean"), &p.law_import)?;
    add_import(&tree.join("Tests").join("Agents.lean"), &p.tests_import)?;
    Ok(())
}

fn uninstall(tree: &Path, p: &Placement) -> Result<()> {
    let _ = std::fs::remove_file(tree.join(&p.module_rel));
    let _ = std::fs::remove_file(tree.join(&p.tests_rel));
    remove_import(&tree.join("Law.lean"), &p.law_import)?;
    remove_import(&tree.join("Tests").join("Agents.lean"), &p.tests_import)?;
    Ok(())
}

/// Run `lake build`; return the diagnostics that concern the new files (and
/// any error at all), or an empty string when the build is clean.
fn lake_build(tree: &Path, p: &Placement) -> Result<String> {
    let out = std::process::Command::new("lake")
        .arg("build")
        .current_dir(tree)
        .output()
        .context("running lake (is it on PATH?)")?;
    let text = format!(
        "{}{}",
        String::from_utf8_lossy(&out.stdout),
        String::from_utf8_lossy(&out.stderr)
    );
    let mine = [
        p.module_rel.to_string_lossy().to_string(),
        p.tests_rel.to_string_lossy().to_string(),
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
            if line.starts_with("error: build failed") {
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
fn post_checks(tree: &Path, p: &Placement) -> Result<String> {
    let corpus = std::fs::read_to_string(tree.join(".lake/build/corpus.json"))
        .context("corpus.json after build")?;
    let export = Export::from_json(&corpus)?;
    let module = p
        .module_rel
        .with_extension("")
        .to_string_lossy()
        .replace(['/', '\\'], ".");
    let mut problems = Vec::new();
    for d in export.decls.iter().filter(|d| d.module == module) {
        if let Some(e) = &d.ir_error {
            problems.push(format!("`{}` does not compile to the IR: {e}", d.name));
        }
    }
    for m in horei_eval::check_vectors(&export) {
        problems.push(format!(
            "interpreter disagrees with Lean on `#vector {}` (expected {}, got {}); this usually means the rule uses a construct outside the IR fragment",
            m.source, m.expected, m.got
        ));
    }
    Ok(problems.join("\n"))
}

/// System blocks (cached: the guide, then the law's vocabulary) and the user
/// message for one article.
fn task_prompt(c: &Corpus, article: &str, module: &str, guide: &str) -> Result<(Value, String)> {
    let text = c.article_text(article)?;
    let (vocab, modules) = c.vocabulary();
    let imports = modules
        .iter()
        .map(|m| format!("import {m}"))
        .collect::<Vec<_>>()
        .join("\n");
    let law_block = format!(
        "# Law: {title} ({law_id})\n\nNamespace: `{ns}`\n\nInstrument line to use verbatim:\n```lean\n{instr}\n```\n\n\
## Existing definitions for this law (import and reuse; do not redefine)\n\n{imports_hint}\n{vocab}\n",
        title = c.law["title"].as_str().unwrap_or(""),
        law_id = c.law_id,
        ns = c.namespace(),
        instr = c.instrument_line(),
        imports_hint = if imports.is_empty() { "(none yet)".to_string() } else { format!("```lean\n{imports}\n```") },
        vocab = if vocab.is_empty() { "(none yet)".to_string() } else { vocab },
    );
    let user = format!(
        "# Task\n\nEncode the following article as the module `{module}`.\n\n\
## The article (each element prefixed with its citation path)\n\n{text}\n\
## Deliver\n\nThe two fenced blocks described in the guide: ```lean module (file `lean/Law/L{law_id}/{module}.lean`) and ```lean tests (file `lean/Tests/Agents/L{law_id}_{module}.lean`). Cite with the paths shown in brackets.",
        law_id = c.law_id,
    );
    Ok((json!([cached_block(guide), cached_block(&law_block)]), user))
}

struct RunCtx<'a> {
    cli: &'a Cli,
    shared: &'a Shared,
    client: &'a Client,
    models: &'a ModelOpts,
    /// Lake tree to build in (a worker copy or the main tree).
    tree: PathBuf,
    /// When building in a copy: the main tree to integrate successes into.
    integrate_into: Option<PathBuf>,
}

async fn run(ctx: &RunCtx<'_>, c: &Corpus, article: &str) -> Result<()> {
    let law = c.law_id.as_str();
    let module = module_name(article);
    let guide =
        std::fs::read_to_string(ctx.cli.agents.join("GUIDE.md")).context("agents/GUIDE.md")?;
    let (system, user) = task_prompt(c, article, &module, &guide)?;
    let p = placement(law, &module);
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
    let mut transcript =
        json!({"law_id": law, "article": article, "module": module, "system": system, "turns": []});
    let mut outcome = Err(anyhow!("no attempts"));
    let mut last_problems = String::new();
    'ladder: for model in &ladder {
        task.model = model.clone();
        for attempt in 1..=ctx.models.attempts {
            task.attempts += 1;
            eprintln!(
                "[{law} {article}] {model} attempt {attempt}/{} (total {})",
                ctx.models.attempts, task.attempts
            );
            let reply = ctx
                .client
                .complete(model, &system, &messages, 32000)
                .await?;
            let (i, o) = tokens(&reply.usage);
            task.input_tokens += i;
            task.output_tokens += o;
            let text = reply.text();
            transcript["turns"].as_array_mut().unwrap().push(json!({"model": model, "request_last": messages.last(), "reply": text, "stop_reason": reply.stop_reason, "usage": reply.usage}));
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
            install(&ctx.tree, &p, &module_src, &tests_src)?;
            eprintln!("[{law} {article}] lake build in {}", ctx.tree.display());
            let diags = lake_build(&ctx.tree, &p)?;
            let problems = if diags.is_empty() {
                post_checks(&ctx.tree, &p)?
            } else {
                diags
            };
            if problems.is_empty() {
                outcome = Ok((module_src, tests_src));
                break 'ladder;
            }
            eprintln!(
                "[{law} {article}] {} lines of problems",
                problems.lines().count()
            );
            last_problems = problems.clone();
            uninstall(&ctx.tree, &p)?;
            messages.push(Message { role: "user".into(), content: json!(format!("The build reported:\n```\n{problems}\n```\nFix these and resend both complete blocks.")) });
        }
        if ladder.len() > 1 {
            eprintln!("[{law} {article}] escalating past {model}");
        }
    }

    // Integrate a worker-tree success into the main tree, serially, and
    // confirm it builds there too (another worker may have landed a clash).
    if let (Ok((module_src, tests_src)), Some(main)) = (&outcome, &ctx.integrate_into) {
        let _g = ctx.shared.lock.lock().unwrap();
        install(main, &p, module_src, tests_src)?;
        eprintln!("[{law} {article}] integrating into {}", main.display());
        let diags = lake_build(main, &p)?;
        let problems = if diags.is_empty() {
            post_checks(main, &p)?
        } else {
            diags
        };
        if !problems.is_empty() {
            uninstall(main, &p)?;
            last_problems = format!("integration into the main tree failed:\n{problems}");
            outcome = Err(anyhow!("integration failed"));
        }
    }

    match &outcome {
        Ok(_) => {
            task.status = "done".into();
            task.note = format!("{} installed", p.module_rel.display());
            if !ctx.models.no_review {
                let reviewer = ctx.models.reviewer();
                eprintln!("[{law} {article}] review pass with {reviewer}");
                let module_src = std::fs::read_to_string(
                    ctx.integrate_into
                        .as_deref()
                        .unwrap_or(&ctx.tree)
                        .join(&p.module_rel),
                )?;
                let text = c.article_text(article)?;
                let q = format!("Below is a Lean encoding and the statute text it claims to encode.\n\n1. Translate the Lean back into plain Japanese legal prose, definition by definition.\n2. Then list every point where the Lean is narrower, broader, or silent compared with the statute text, citing paths. Say 相違なし if none.\n\n## Lean\n```lean\n{module_src}\n```\n\n## Statute\n{text}");
                let r = ctx
                    .client
                    .complete(
                        &reviewer,
                        &json!(
                            "You review formalisations of Japanese statutes. Be exact and terse."
                        ),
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
                transcript["review"] = json!({"model": reviewer, "text": r.text()});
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
    std::fs::create_dir_all(ctx.cli.agents.join("transcripts"))?;
    let tpath = ctx
        .cli
        .agents
        .join("transcripts")
        .join(format!("{law}-{article}.json"));
    transcript["status"] = json!(task.status);
    transcript["tokens"] = json!({"input": task.input_tokens, "output": task.output_tokens});
    std::fs::write(&tpath, serde_json::to_string_pretty(&transcript)?)?;
    record(ctx.shared, task.clone())?;
    eprintln!(
        "[{law} {article}] {} ({} in / {} out tokens) — transcript {}",
        task.status,
        task.input_tokens,
        task.output_tokens,
        tpath.display()
    );
    if task.status != "done" {
        bail!("task failed after {} attempts", task.attempts);
    }
    Ok(())
}

fn backend(m: &ModelOpts, fake_response: &Option<PathBuf>) -> Result<Backend> {
    Ok(match fake_response {
        Some(f) => Backend::Fake {
            text: std::fs::read_to_string(f).with_context(|| format!("reading {}", f.display()))?,
        },
        None => Backend::Api {
            key: m.api_key.clone().ok_or_else(|| {
                anyhow!("set ANTHROPIC_API_KEY or --api-key (or use --fake-response)")
            })?,
            base: m.base_url.trim_end_matches('/').to_string(),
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

/// A fresh copy of the main Lake tree (build cache included) for one worker.
fn worker_tree(agents: &Path, main: &Path, i: usize) -> Result<PathBuf> {
    let dir = agents.join("work").join(i.to_string());
    let tree = dir.join("lean");
    let _ = std::fs::remove_dir_all(&dir);
    std::fs::create_dir_all(&dir)?;
    let st = std::process::Command::new("cp")
        .arg("-r")
        .arg(main)
        .arg(&tree)
        .status()
        .context("cp -r of the Lake tree")?;
    if !st.success() {
        bail!("copying {} to {} failed", main.display(), tree.display());
    }
    Ok(tree)
}

fn main() -> Result<()> {
    let cli = Arc::new(Cli::parse());
    let shared = Shared {
        agents: cli.agents.clone(),
        lock: Mutex::new(()),
    };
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
        Cmd::Prompt { law, article } => {
            let c = Corpus::load(&cli.data, law)?;
            let guide =
                std::fs::read_to_string(cli.agents.join("GUIDE.md")).context("agents/GUIDE.md")?;
            let (system, user) = task_prompt(&c, article, &module_name(article), &guide)?;
            println!(
                "=== system\n{}\n=== user\n{user}",
                serde_json::to_string_pretty(&system)?
            );
        }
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
                counts
                    .iter()
                    .map(|(k, v)| format!("{k}={v}"))
                    .collect::<Vec<_>>()
                    .join(", "),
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
        }
        Cmd::Run {
            law,
            article,
            models,
            fake_response,
        } => {
            let c = Corpus::load(&cli.data, law)?;
            let client = Client {
                backend: backend(models, fake_response)?,
                log: loga::Log::new_root(loga::INFO),
            };
            let ctx = RunCtx {
                cli: &cli,
                shared: &shared,
                client: &client,
                models,
                tree: cli.lean.clone(),
                integrate_into: None,
            };
            let rt = tokio::runtime::Builder::new_multi_thread()
                .enable_all()
                .build()?;
            rt.block_on(run(&ctx, &c, article))?;
        }
        Cmd::Queue {
            law,
            article,
            limit,
            retry_failed,
            workers,
            models,
            fake_response,
        } => {
            let c = Arc::new(Corpus::load(&cli.data, law)?);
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
            let workers = (*workers).max(1).min(todo.len().max(1));
            eprintln!(
                "queue: {} articles, {workers} worker(s), models {}",
                todo.len(),
                models.model
            );
            let client = Arc::new(Client {
                backend: backend(models, fake_response)?,
                log: loga::Log::new_root(loga::INFO),
            });
            let queue = Arc::new(Mutex::new(std::collections::VecDeque::from(todo)));
            let shared = Arc::new(shared);
            let cli = cli.clone();
            let models = Arc::new(models.clone());
            let mut handles = Vec::new();
            for w in 0..workers {
                let (c, client, queue, shared, cli, models) = (
                    c.clone(),
                    client.clone(),
                    queue.clone(),
                    shared.clone(),
                    cli.clone(),
                    models.clone(),
                );
                handles.push(std::thread::spawn(move || -> (usize, usize) {
                    let (tree, integrate_into) = if workers == 1 {
                        (cli.lean.clone(), None)
                    } else {
                        match worker_tree(&cli.agents, &cli.lean, w) {
                            Ok(t) => (t, Some(cli.lean.clone())),
                            Err(e) => {
                                eprintln!("worker {w}: {e}");
                                return (0, 0);
                            }
                        }
                    };
                    let rt = tokio::runtime::Builder::new_current_thread()
                        .enable_all()
                        .build()
                        .unwrap();
                    let ctx = RunCtx {
                        cli: &cli,
                        shared: &shared,
                        client: &client,
                        models: &models,
                        tree,
                        integrate_into,
                    };
                    let (mut done, mut failed) = (0, 0);
                    loop {
                        let next = queue.lock().unwrap().pop_front();
                        let Some(path) = next else { break };
                        match rt.block_on(run(&ctx, &c, &path)) {
                            Ok(()) => done += 1,
                            Err(e) => {
                                failed += 1;
                                eprintln!("[{} {path}] {e}", c.law_id);
                            }
                        }
                    }
                    (done, failed)
                }));
            }
            let (mut done, mut failed) = (0, 0);
            for h in handles {
                let (d, f) = h.join().map_err(|_| anyhow!("worker panicked"))?;
                done += d;
                failed += f;
            }
            println!("queue finished: {done} done, {failed} failed");
        }
    }
    Ok(())
}
