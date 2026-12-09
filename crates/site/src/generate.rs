//! The explorer's data: turns pinned e-Gov XML snapshots plus the corpus export
//! into JSON the browser renders (and the MCP server answers from).
//!
//! Output layout (under `--out`):
//!
//! ```text
//! index.json          instruments with coverage counts, unpinned instruments,
//!                     and the views (amendments, bills) the corpus has
//! corpus.json         the Lean export, verbatim
//! law/<lawId>.json    the statute as a tree of elements with coverage status
//! view/<id>/…         index.json and law/ again, for the law as that view has it
//! ```
//!
//! A view is the law from an amendment's 施行日, or with bills applied. Its statute
//! text is the snapshot of the revision the view names. A bill has no e-Gov text,
//! so its laws are shown over the enacted text and its citations are not checked.
//!
//! Coverage follows `tools/coverage.py`: an element is `cited` when a declaration
//! cites it exactly, `covered` when an ancestor is cited, `partial` when a
//! descendant is cited, otherwise `none`.
use {
    anyhow::{
        Context,
        Result,
        bail,
    },
    horei_api::Export,
    serde::Serialize,
    std::{
        collections::{
            BTreeMap,
            BTreeSet,
        },
        path::Path,
    },
};

const CITABLE: [&str; 6] = ["Article", "Paragraph", "Item", "Subitem1", "Subitem2", "Subitem3"];

/// Appendices of the main provision (別表, 別記, 様式, 書式, 別図, 付録), citable by their
/// title (`別表第一`); a 別表's rows by number (`別表第一/3`).
const APPENDICES: [&str; 6] = ["AppdxTable", "AppdxNote", "AppdxStyle", "AppdxFormat", "AppdxFig", "Appdx"];

#[derive(Debug, Clone, Copy, PartialEq, Eq, PartialOrd, Ord, Serialize)]
#[serde(rename_all = "lowercase")]
pub enum Status {
    Cited,
    Covered,
    Partial,
    None,
}

#[derive(Debug, Serialize)]
pub struct Node {
    pub tag: String,
    #[serde(skip_serializing_if = "Option::is_none")]
    pub num: Option<String>,
    /// Citation path (`52_61_5/1/1/3`) for citable elements of the main provision.
    #[serde(skip_serializing_if = "Option::is_none")]
    pub path: Option<String>,
    #[serde(skip_serializing_if = "Option::is_none")]
    pub title: Option<String>,
    #[serde(skip_serializing_if = "Option::is_none")]
    pub caption: Option<String>,
    /// The element's own sentence text (children's text is in the children).
    #[serde(skip_serializing_if = "String::is_empty")]
    pub text: String,
    #[serde(skip_serializing_if = "Option::is_none")]
    pub status: Option<Status>,
    /// Declarations citing exactly this element.
    #[serde(skip_serializing_if = "Vec::is_empty")]
    pub decls: Vec<String>,
    #[serde(skip_serializing_if = "Vec::is_empty")]
    pub children: Vec<Node>,
}

#[derive(Debug, Serialize)]
pub struct LawFile {
    pub law_id: String,
    pub revision_id: String,
    pub law_num: String,
    pub title: String,
    /// e-Gov `LawType`, mapped onto `SourceKind` where it fits.
    pub kind: Option<horei_api::SourceKind>,
    pub root: Node,
}

#[derive(Debug, Serialize)]
pub struct IndexEntry {
    pub law_id: String,
    pub revision_id: String,
    pub title: String,
    pub kind: Option<horei_api::SourceKind>,
    pub counts: BTreeMap<Status, usize>,
    pub decls: usize,
    /// The text is the enacted revision's, standing in for a bill's: the view changes
    /// this law but nobody has published the changed text.
    #[serde(skip_serializing_if = "std::ops::Not::not")]
    pub enacted_text: bool,
}

/// One state of the law other than the base, for the explorer's selector.
#[derive(Debug, Clone, Serialize)]
pub struct ViewEntry {
    pub id: String,
    pub source: String,
    pub title: String,
    pub date: Option<String>,
    pub combines: Vec<String>,
    /// Declarations that differ from the base, and tests that stopped holding.
    pub changed: usize,
    pub removed: usize,
    pub failed: usize,
}

/// An instrument the corpus names without pinning a revision: the home of
/// placeholder definitions for terms other instruments borrow. It has no snapshot,
/// so no statute text and no coverage.
#[derive(Debug, Serialize)]
pub struct UnpinnedEntry {
    pub law_id: String,
    pub title: String,
    pub kind: horei_api::SourceKind,
    pub decls: usize,
}

#[derive(Debug, Serialize)]
pub struct IndexFile {
    pub generated_from: Vec<String>,
    pub instruments: Vec<IndexEntry>,
    pub unpinned: Vec<UnpinnedEntry>,
    pub decls: usize,
    pub vectors: usize,
    /// In the top-level index: every view. In a view's index: empty.
    #[serde(skip_serializing_if = "Vec::is_empty")]
    pub views: Vec<ViewEntry>,
    #[serde(skip_serializing_if = "Vec::is_empty")]
    pub conflicts: Vec<horei_api::Conflict>,
}

fn text_of(n: roxmltree::Node) -> String {
    let mut s = String::new();
    for d in n.descendants() {
        if d.is_text() {
            s.push_str(d.text().unwrap_or(""));
        }
    }
    return s.trim().to_string();
}

fn child_text(n: roxmltree::Node, tag: &str) -> Option<String> {
    return n.children().find(|c| c.has_tag_name(tag)).map(text_of).filter(|s| !s.is_empty());
}

struct Builder<'a> {
    cited: &'a BTreeMap<String, Vec<String>>,
    all_paths: BTreeSet<String>,
}

impl Builder<'_> {
    fn mark(&mut self, path: &Option<String>) -> (Option<Status>, Vec<String>) {
        return match path {
            Some(p) => {
                self.all_paths.insert(p.clone());
                (Some({
                    let path: &str = p;
                    if self.cited.contains_key(path) {
                        Status::Cited
                    } else if self.cited.keys().any(|c| path.starts_with(&format!("{c}/"))) {
                        Status::Covered
                    } else if self.cited.keys().any(|c| c.starts_with(&format!("{path}/"))) {
                        Status::Partial
                    } else {
                        Status::None
                    }
                }), self.cited.get(p).cloned().unwrap_or_default())
            },
            None => (None, vec![]),
        };
    }

    fn build(&mut self, n: roxmltree::Node, prefix: Option<&str>, in_main: bool) -> Node {
        let tag = n.tag_name().name().to_string();
        let num = n.attribute("Num").map(str::to_string);
        let citable = CITABLE.contains(&tag.as_str());
        let appendix = APPENDICES.contains(&tag.as_str());
        let path = if appendix && in_main {
            // cited by title: 別表第一
            child_text(n, &format!("{tag}Title")).map(|t| t.chars().filter(|c| !c.is_whitespace()).collect())
        } else if citable && in_main {
            num.as_ref().map(|num| match prefix {
                Some(p) if tag != "Article" => format!("{p}/{num}"),
                _ => num.clone(),
            })
        } else {
            None
        };
        let title = child_text(n, &format!("{tag}Title")).or_else(|| {
            return if tag == "Paragraph" {
                child_text(n, "ParagraphNum")
            } else {
                None
            };
        }).or_else(|| n.attribute("AmendLawNum").map(|s| format!("附則（{s}）")));
        let caption = child_text(n, &format!("{tag}Caption")).or_else(|| {
            return appendix.then(|| child_text(n, "RelatedArticleNum")).flatten();
        });
        let text = child_text(n, &format!("{tag}Sentence")).unwrap_or_default();
        let mut children = Vec::new();
        let child_prefix = path.as_deref().or(prefix);
        for c in n.children().filter(|c| c.is_element()) {
            let ct = c.tag_name().name();
            if CITABLE.contains(&ct) ||
                [
                    "Part",
                    "Chapter",
                    "Section",
                    "Subsection",
                    "Division",
                    "MainProvision",
                    "SupplProvision",
                ].contains(&ct) {
                children.push(self.build(c, child_prefix, in_main));
            } else if ct == "TableStruct" {
                let rows = if appendix {
                    path.as_deref()
                } else {
                    None
                };
                children.push({
                    let n = c;
                    let prefix = rows;
                    let is_row =
                        |d: &roxmltree::Node| d.has_tag_name("TableRow") || d.has_tag_name("TableHeaderRow");
                    let is_cell = |d: &roxmltree::Node| {
                        return d.has_tag_name("TableColumn") || d.has_tag_name("TableHeaderColumn");
                    };
                    let span = |d: roxmltree::Node, a: &str| {
                        return d.attribute(a).and_then(|v| v.parse::<usize>().ok()).unwrap_or(1).max(1);
                    };

                    // Per column: the text of a cell spanning down, and the rows it still covers.
                    let mut spans: Vec<(String, usize)> = Vec::new();
                    let mut rows = Vec::new();
                    for (i, row) in n.descendants().filter(is_row).enumerate() {
                        let mut cells = Vec::new();
                        let mut own = row.children().filter(is_cell);
                        let mut col = 0;
                        loop {
                            if col < spans.len() && spans[col].1 > 0 {
                                spans[col].1 -= 1;
                                cells.push(spans[col].0.clone());
                                col += 1;
                                continue;
                            }
                            let Some(cell) = own.next() else {
                                break
                            };
                            let text = {
                                let n = cell;
                                let parts: Vec<String> = n.descendants().filter(|d| {
                                    return d.is_element() && {
                                        let t = d.tag_name().name();
                                        t == "Sentence" || t.ends_with("Title")
                                    };
                                }).map(text_of).filter(|t| !t.is_empty()).collect();
                                if parts.is_empty() {
                                    text_of(n)
                                } else {
                                    parts.join("　")
                                }
                            };
                            for k in 0 .. span(cell, "colspan") {
                                let t = if k == 0 {
                                    text.clone()
                                } else {
                                    String::new()
                                };
                                if spans.len() <= col {
                                    spans.resize(col + 1, (String::new(), 0));
                                }
                                spans[col] = (t.clone(), span(cell, "rowspan") - 1);
                                cells.push(t);
                                col += 1;
                            }
                        }
                        for carried in spans.iter_mut().skip(col) {
                            if carried.1 > 0 {
                                carried.1 -= 1;
                                cells.push(carried.0.clone());
                            }
                        }
                        let num = (i + 1).to_string();
                        let path = prefix.map(|p| format!("{p}/{num}"));
                        let (status, decls) = self.mark(&path);
                        rows.push(Node {
                            tag: "TableRow".into(),
                            num: Some(num),
                            path: path,
                            title: None,
                            caption: None,
                            text: cells.join(" ｜ "),
                            status: status,
                            decls: decls,
                            children: vec![],
                        });
                    }
                    Node {
                        tag: "Table".into(),
                        num: None,
                        path: None,
                        title: child_text(n, "TableStructTitle"),
                        caption: None,
                        text: String::new(),
                        status: None,
                        decls: vec![],
                        children: rows,
                    }
                });
            } else if ct.ends_with("Struct") || ct == "List" {
                // lists, figures, forms: their text as an untyped child, and a note for content
                // that exists only as an image or PDF
                for fig in c.descendants().filter(|d| d.has_tag_name("Fig")) {
                    children.push(Node {
                        tag: "Fig".into(),
                        num: None,
                        path: None,
                        title: None,
                        caption: None,
                        text: match fig.attribute("src").filter(|s| !s.is_empty()) {
                            Some(src) => format!("［図・様式：本文データなし（{src}）］"),
                            None => "［図・様式：本文データなし（PDF のみ）］".to_string(),
                        },
                        status: None,
                        decls: vec![],
                        children: vec![],
                    });
                }
                let t = text_of(c);
                if !t.is_empty() {
                    children.push(Node {
                        tag: ct.to_string(),
                        num: None,
                        path: None,
                        title: None,
                        caption: None,
                        text: t,
                        status: None,
                        decls: vec![],
                        children: vec![],
                    });
                }
            }
        }
        let (status, decls) = self.mark(&path);
        return Node {
            tag: tag,
            num: num,
            path: path,
            title: title,
            caption: caption,
            text: text,
            status: status,
            decls: decls,
            children: children,
        };
    }
}

/// Parse one snapshot and attach coverage from the export.
pub fn law_file(xml: &str, export: &Export) -> Result<(LawFile, BTreeMap<Status, usize>, Vec<String>)> {
    let doc = roxmltree::Document::parse(xml).context("parsing e-Gov XML")?;
    let root = doc.root_element();
    let find = |tag: &str| root.descendants().find(|d| d.has_tag_name(tag));
    let law_id = find("law_id").map(text_of).context("no law_id in snapshot")?;
    let revision_id =
        find("law_revision_id")
            .map(text_of)
            .with_context(|| format!("no law_revision_id in the snapshot of {law_id}"))?;
    let law_num = find("LawNum").map(text_of).with_context(|| format!("no LawNum in the snapshot of {law_id}"))?;
    let title = find("LawTitle").map(text_of).with_context(|| format!("no LawTitle in the snapshot of {law_id}"))?;
    let body = find("LawBody").context("no LawBody")?;
    let kind = export.instruments.iter().find(|i| i.law_id == law_id).map(|i| i.kind).or_else(|| {
        return find("Law").and_then(|l| l.attribute("LawType")).and_then(|law_type| {
            use horei_api::SourceKind::*;

            return Some(match law_type {
                "Constitution" => Constitution,
                "Act" => Act,
                "CabinetOrder" => CabinetOrder,
                "ImperialOrder" => CabinetOrder,
                "MinisterialOrdinance" => Ordinance,
                "Rule" => Rule,
                "Misc" => PublicNotice,
                _ => return None,
            });
        });
    });
    let mut cited: BTreeMap<String, Vec<String>> = BTreeMap::new();
    for d in &export.decls {
        if let Some(p) = &d.provision {
            if p.instrument.law_id == law_id {
                cited.entry(p.path()).or_default().push(d.name.clone());
            }
        }
    }
    let mut b = Builder {
        cited: &cited,
        all_paths: BTreeSet::new(),
    };
    let mut children = Vec::new();
    for c in body.children().filter(|c| c.is_element()) {
        let t = c.tag_name().name();
        if t == "MainProvision" || APPENDICES.contains(&t) {
            children.push(b.build(c, None, true));
        } else if t == "SupplProvision" {
            children.push(b.build(c, None, false));
        }
    }
    let root_node = Node {
        tag: "LawBody".into(),
        num: None,
        path: None,
        title: Some(title.clone()),
        caption: None,
        text: String::new(),
        status: None,
        decls: vec![],
        children: children,
    };
    let mut counts = BTreeMap::new();

    fn count(n: &Node, counts: &mut BTreeMap<Status, usize>) {
        if let Some(s) = n.status {
            *counts.entry(s).or_default() += 1;
        }
        n.children.iter().for_each(|c| count(c, counts));
    }

    count(&root_node, &mut counts);
    let unknown: Vec<String> = cited.keys().filter(|c| !b.all_paths.contains(*c)).cloned().collect();
    return Ok((LawFile {
        law_id: law_id,
        revision_id: revision_id,
        law_num: law_num,
        title: title,
        kind: kind,
        root: root_node,
    }, counts, unknown));
}

struct Snapshot {
    path: std::path::PathBuf,
    xml: String,
    law_id: String,
    revision_id: String,
}

/// Write `index.json` and `law/` for one state of the law. `enacted` gives, for a
/// view with bills, the revisions enacted law has: a law the bills revise has no
/// snapshot of its own and is shown over that text.
fn emit(
    export: &Export,
    snapshots: &[Snapshot],
    enacted: Option<&[horei_api::Instrument]>,
    out: &Path,
    problems: &mut Vec<String>,
) -> Result<IndexFile> {
    std::fs::create_dir_all(out.join("law"))?;
    let mut by_law: BTreeMap<&str, Vec<&Snapshot>> = BTreeMap::new();
    for s in snapshots {
        by_law.entry(s.law_id.as_str()).or_default().push(s);
    }
    let cites = |law_id: &str| {
        return export.decls.iter().filter(|d| {
            return d.provision.as_ref().map(|p| p.instrument.law_id == law_id).unwrap_or(false);
        }).collect::<Vec<_>>();
    };
    let mut entries = Vec::new();
    let mut sources = Vec::new();
    let mut seen = BTreeSet::new();
    for (law_id, candidates) in &by_law {
        let wanted = export.instruments.iter().find(|i| i.law_id == *law_id);
        let exact = wanted.and_then(|i| candidates.iter().find(|s| s.revision_id == i.revision_id));
        let standing_in =
            enacted
                .filter(|_| wanted.is_some_and(|i| i.revision_id.is_empty()))
                .and_then(|e| e.iter().find(|i| i.law_id == *law_id))
                .and_then(|i| candidates.iter().find(|s| s.revision_id == i.revision_id));
        let (snapshot, enacted_text) = match (exact, standing_in, candidates.as_slice()) {
            (Some(s), _, _) => (*s, false),
            (None, Some(s), _) => (*s, true),
            // One snapshot and no better match: the law as pinned, as before there were
            // revisions to choose between.
            (None, None, [only]) => (*only, enacted.is_some() && wanted.is_some_and(|i| i.revision_id.is_empty())),
            (None, None, _) => {
                problems.push(
                    format!(
                        "{}: {} snapshots for law {law_id}, none of revision {:?}",
                        out.display(),
                        candidates.len(),
                        wanted.map(|i| i.revision_id.as_str()).unwrap_or("")
                    ),
                );
                continue;
            },
        };
        let (law, counts, unknown) =
            law_file(&snapshot.xml, export).with_context(|| format!("in {}", snapshot.path.display()))?;
        if !enacted_text {
            for u in unknown {
                problems.push(format!("{}: {}: citation {u} matches no element", out.display(), law.law_id));
            }
        }
        seen.insert(law.law_id.clone());
        entries.push(IndexEntry {
            law_id: law.law_id.clone(),
            revision_id: law.revision_id.clone(),
            title: law.title.clone(),
            kind: law.kind,
            counts: counts,
            decls: cites(&law.law_id).len(),
            enacted_text: enacted_text,
        });
        sources.push(snapshot.path.display().to_string());
        std::fs::write(out.join("law").join(format!("{}.json", law.law_id)), serde_json::to_string(&law)?)?;
    }

    // Instruments the corpus cites but has no snapshot for are a problem too, unless
    // they are declared unpinned (empty revision): those only hold placeholders for
    // borrowed terms, and their citations cannot be checked.
    let mut unpinned = Vec::new();
    for i in &export.instruments {
        if seen.contains(&i.law_id) || by_law.contains_key(i.law_id.as_str()) {
            continue;
        }
        let decls = cites(&i.law_id);
        if i.revision_id.is_empty() {
            // Anything but structures and external terms would be an encoding of a statute
            // nobody can read here.
            for d in &decls {
                let placeholder = match &d.term {
                    Some(t) => t.status == horei_api::TermStatus::External,
                    None => !matches!(d.ir, Some(horei_api::Decl::Function { .. })),
                };
                if !placeholder && enacted.is_none() {
                    problems.push(
                        format!(
                            "{}: instrument {} ({}) is unpinned, so its rules must be `status \"external\"` terms",
                            d.name,
                            i.law_id,
                            i.title
                        ),
                    );
                }
            }
            unpinned.push(UnpinnedEntry {
                law_id: i.law_id.clone(),
                title: i.title.clone(),
                kind: i.kind,
                decls: decls.len(),
            });
        } else {
            problems.push(format!("{}: instrument {} ({}) has no snapshot", out.display(), i.law_id, i.title));
        }
    }
    let index = IndexFile {
        generated_from: sources,
        instruments: entries,
        unpinned: unpinned,
        decls: export.decls.len(),
        vectors: export.vectors.len(),
        views: Vec::new(),
        conflicts: Vec::new(),
    };
    return Ok(index);
}

/// Generate the whole data directory. Fails when a citation matches no element of
/// its snapshot, since that means an encoding points at nothing.
pub fn generate(snapshots: &Path, corpus: &Path, out: &Path) -> Result<()> {
    let text = std::fs::read_to_string(corpus).with_context(|| format!("reading {}", corpus.display()))?;
    let export = Export::from_json(&text).context("corpus.json does not match horei-api")?;
    std::fs::create_dir_all(out)?;
    std::fs::write(out.join("corpus.json"), &text)?;

    // The data format this generator writes, for readers to check.
    std::fs::write(
        out.join(FORMAT),
        serde_json::to_string_pretty(&Format { site_version: horei_api::SITE_VERSION })?,
    )?;
    let mut files: Vec<_> = walk_xml(snapshots)?;
    files.sort();
    let mut parsed = Vec::new();
    for path in files {
        let xml = std::fs::read_to_string(&path)?;
        let (law_id, revision_id) = {
            let doc = roxmltree::Document::parse(&xml).with_context(|| format!("parsing {}", path.display()))?;
            let find = |tag: &str| doc.descendants().find(|d| d.has_tag_name(tag)).map(text_of);
            (
                find("law_id").with_context(|| format!("no law_id in {}", path.display()))?,
                find("law_revision_id").with_context(|| format!("no law_revision_id in {}", path.display()))?,
            )
        };
        if parsed.iter().any(|s: &Snapshot| s.law_id == law_id && s.revision_id == revision_id) {
            bail!("two snapshots of law {law_id} at revision {revision_id}");
        }
        parsed.push(Snapshot {
            path: path,
            xml: xml,
            law_id: law_id,
            revision_id: revision_id,
        });
    }
    let mut problems = Vec::new();
    let mut index = emit(&export, &parsed, None, out, &mut problems)?;
    for v in &export.views {
        let corpus = export.view(&v.id).with_context(|| format!("view {}", v.id))?;

        // What enacted law looks like under a view with bills: the latest dated amendment
        // it is built on, or the base.
        let enacted = v.is_pending().then(|| {
            return v
                .members
                .iter()
                .rev()
                .filter_map(|m| export.views.iter().find(|w| &w.id == m))
                .find(|w| !w.is_pending())
                .map(|w| w.instruments.as_slice())
                .unwrap_or(export.instruments.as_slice());
        });
        let dir = out.join("view").join(&v.id);
        let view_index = emit(&corpus, &parsed, enacted, &dir, &mut problems)?;
        std::fs::write(dir.join("index.json"), serde_json::to_string_pretty(&view_index)?)?;
        index.views.push(ViewEntry {
            id: v.id.clone(),
            source: v.source.clone(),
            title: v.title.clone(),
            date: v.date.clone(),
            combines: v.combines.clone(),
            changed: v.decls.len(),
            removed: v.removed.len(),
            failed: v.failed.len(),
        });
    }
    index.conflicts = export.conflicts.clone();
    std::fs::write(out.join("index.json"), serde_json::to_string_pretty(&index)?)?;
    if !problems.is_empty() {
        bail!("{}", problems.join("\n"));
    }
    return Ok(());
}

/// One law as `law/<lawId>.json` has it in the base, read from the snapshot of the
/// revision the corpus pins (or the only snapshot of an unpinned law). Fails,
/// listing them, when a citation of the law matches no element.
pub fn law_json(snapshots: &Path, export: &Export, law_id: &str) -> Result<serde_json::Value> {
    let (law, path, unknown) = law_tree(snapshots, export, law_id)?;
    if !unknown.is_empty() {
        bail!("{law_id}: citations that match no element of {}: {}", path.display(), unknown.join(", "));
    }
    return Ok(serde_json::to_value(&law)?);
}

/// The law's tree, the snapshot it was read from, and the citations of the law
/// that match no element of it.
pub fn law_tree(
    snapshots: &Path,
    export: &Export,
    law_id: &str,
) -> Result<(LawFile, std::path::PathBuf, Vec<String>)> {
    let pinned =
        export
            .instruments
            .iter()
            .find(|i| i.law_id == law_id)
            .map(|i| i.revision_id.clone())
            .filter(|r| !r.is_empty());
    let mut candidates = Vec::new();
    for path in walk_xml(snapshots)? {
        let xml = std::fs::read_to_string(&path).with_context(|| format!("reading {}", path.display()))?;
        let doc = roxmltree::Document::parse(&xml).with_context(|| format!("parsing {}", path.display()))?;
        let find = |tag: &str| doc.descendants().find(|d| d.has_tag_name(tag)).map(text_of);
        if find("law_id").as_deref() != Some(law_id) {
            continue;
        }
        let revision = find("law_revision_id").with_context(|| format!("no law_revision_id in {}", path.display()))?;
        candidates.push((revision, path, xml));
    }
    let chosen = match (&pinned, candidates.len()) {
        (Some(r), _) => candidates.into_iter().find(|(rev, _, _)| rev == r),
        (None, 1) => candidates.into_iter().next(),
        _ => None,
    };
    let Some((_, path, xml)) = chosen else {
        bail!(
            "no snapshot of law {law_id}{} under {}",
            pinned.map(|r| format!(" at revision {r}")).unwrap_or_default(),
            snapshots.display()
        );
    };
    let (law, _, unknown) = law_file(&xml, export).with_context(|| format!("reading {}", path.display()))?;
    return Ok((law, path, unknown));
}

/// The data directory's format file.
pub const FORMAT: &str = "format.json";

/// What `format.json` says: the data format version (`horei_api::SITE_VERSION`) of
/// the files beside it.
#[derive(Debug, Clone, Copy, PartialEq, Eq, Serialize, serde::Deserialize)]
#[serde(rename_all = "camelCase")]
pub struct Format {
    pub site_version: u32,
}

fn walk_xml(dir: &Path) -> Result<Vec<std::path::PathBuf>> {
    let mut out = Vec::new();
    for e in std::fs::read_dir(dir).with_context(|| format!("reading {}", dir.display()))? {
        let p = e?.path();
        if p.is_dir() {
            out.extend(walk_xml(&p)?);
        } else if p.extension().map(|x| x == "xml").unwrap_or(false) {
            out.push(p);
        }
    }
    return Ok(out);
}

#[cfg(test)]
mod tests {
    use super::*;

    const LAW: &str =
        r#"<Law><law_id>X1</law_id><law_revision_id>r</law_revision_id><LawNum>n</LawNum><LawTitle>t</LawTitle><LawBody>
<MainProvision><Article Num="1"><ArticleTitle>第一条</ArticleTitle><Paragraph Num="1"><ParagraphSentence><Sentence>次の表のとおり。</Sentence></ParagraphSentence>
<TableStruct><Table>
<TableRow><TableColumn rowspan="2"><Sentence>甲</Sentence></TableColumn><TableColumn colspan="2"><Sentence>乙</Sentence></TableColumn></TableRow>
<TableRow><TableColumn><Sentence>丙</Sentence></TableColumn><TableColumn><Sentence>丁</Sentence><Sentence>戊</Sentence></TableColumn></TableRow>
</Table></TableStruct></Paragraph></Article></MainProvision>
<AppdxTable><AppdxTableTitle>別表第一</AppdxTableTitle><RelatedArticleNum>（第一条関係）</RelatedArticleNum>
<TableStruct><Table><TableRow><TableColumn><Sentence>区分</Sentence></TableColumn><TableColumn><Sentence>金額</Sentence></TableColumn></TableRow>
<TableRow><TableColumn><Sentence>一般</Sentence></TableColumn><TableColumn><Sentence>千円</Sentence></TableColumn></TableRow></Table></TableStruct></AppdxTable>
<AppdxStyle><AppdxStyleTitle>別紙様式第１号</AppdxStyleTitle><StyleStruct><Style><Fig src=""/></Style></StyleStruct></AppdxStyle>
</LawBody></Law>"#;

    fn find<'n>(n: &'n Node, path: &str) -> Option<&'n Node> {
        if n.path.as_deref() == Some(path) {
            return Some(n);
        }
        return n.children.iter().find_map(|c| find(c, path));
    }

    #[test]
    fn tables_keep_rows_and_cells_and_appendices_are_citable() {
        let export: Export = serde_json::from_value(serde_json::json!({
            "instruments":[],
            "decls":[],
            "vectors":[],
            "views":[],
            "conflicts":[]
        })).unwrap();
        let (law, _, _) = law_file(LAW, &export).unwrap();
        let article = find(&law.root, "1/1").unwrap();
        let table = article.children.iter().find(|c| c.tag == "Table").unwrap();
        let rows: Vec<&str> = table.children.iter().map(|r| r.text.as_str()).collect();

        // 甲 spans two rows, 乙 two columns; a cell's sentences stay apart
        assert_eq!(rows, ["甲 ｜ 乙 ｜ ", "甲 ｜ 丙 ｜ 丁　戊"]);
        assert!(table.children.iter().all(|r| r.path.is_none()));
        let appendix = find(&law.root, "別表第一").unwrap();
        assert_eq!(appendix.caption.as_deref(), Some("（第一条関係）"));
        let row = find(&law.root, "別表第一/2").unwrap();
        assert_eq!(row.text, "一般 ｜ 千円");
        assert_eq!(row.status, Some(Status::None));
        let style = find(&law.root, "別紙様式第１号").unwrap();
        assert_eq!(style.children[0].tag, "Fig");
        assert!(style.children[0].text.contains("PDF"));
    }
}
