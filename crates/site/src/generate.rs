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
<SupplProvision><SupplProvisionLabel>附　則</SupplProvisionLabel><Article Num="1"><ArticleTitle>第一条</ArticleTitle><Paragraph Num="1"><ParagraphSentence><Sentence>施行する。</Sentence></ParagraphSentence></Paragraph></Article>
<Article Num="2_2"><ArticleTitle>第二条の二</ArticleTitle><Paragraph Num="1"><ParagraphSentence><Sentence>経過措置。</Sentence></ParagraphSentence></Paragraph></Article></SupplProvision>
<SupplProvision AmendLawNum="令和八年七月二三日法律第六四号" Extract="true"><SupplProvisionLabel>附　則</SupplProvisionLabel><Paragraph Num="1"><ParagraphSentence><Sentence>施行する。</Sentence></ParagraphSentence></Paragraph>
<Paragraph Num="2"><ParagraphSentence><Sentence>なお従前の例による。</Sentence></ParagraphSentence></Paragraph></SupplProvision>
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
        let suppl = find(&law.root, "附則").unwrap();
        assert_eq!(suppl.tag, "SupplProvision");
        assert_eq!(suppl.status, Some(Status::None));
        assert_eq!(find(&law.root, "附則第二条の二/1").unwrap().text, "経過措置。");
        assert!(find(&law.root, "附則第一条").is_some());
        let amended = find(&law.root, "附則（令和八年七月二三日法律第六四号）/2").unwrap();
        assert_eq!(amended.text, "なお従前の例による。");
        assert_eq!(find(&law.root, "附則（令和八年七月二三日法律第六四号）").unwrap().title.as_deref(), Some("附則（令和八年七月二三日法律第六四号）"));
    }
}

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

const APPENDICES: [&str; 6] = ["AppdxTable", "AppdxNote", "AppdxStyle", "AppdxFormat", "AppdxFig", "Appdx"];
const CITABLE: [&str; 6] = ["Article", "Paragraph", "Item", "Subitem1", "Subitem2", "Subitem3"];
pub const FORMAT: &str = "format.json";
pub const OUTLINE: &str = "outline.json";
pub type Annotate<'a> = &'a dyn Fn(&mut LawFile, &Export);

struct Builder<'a> {
    all_paths: BTreeSet<String>,
    cited: &'a BTreeMap<String, Vec<String>>,
}

impl Builder<'_> {
    fn build(&mut self, n: roxmltree::Node, prefix: Option<&str>) -> Node {
        let tag = n.tag_name().name().to_string();
        let num = n.attribute("Num").map(str::to_string);
        let citable = CITABLE.contains(&tag.as_str());
        let appendix = APPENDICES.contains(&tag.as_str());
        let path = if tag == "SupplProvision" {
            Some(match n.attribute("AmendLawNum") {
                Some(amend) => format!("附則（{amend}）"),
                None => "附則".to_string(),
            })
        } else if appendix && prefix.is_none() {
            child_text(n, &format!("{tag}Title")).map(|t| t.chars().filter(|c| !c.is_whitespace()).collect())
        } else if citable {
            num.as_ref().map(|num| match prefix {
                Some(p) if tag != "Article" => format!("{p}/{num}"),
                Some(p) if p.starts_with("附則") => {
                    let title: String =
                        child_text(n, "ArticleTitle")
                            .map(|t| t.chars().filter(|c| !c.is_whitespace()).collect())
                            .unwrap_or_else(|| format!("第{num}条"));
                    format!("{p}{title}")
                },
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
                children.push(self.build(c, child_prefix));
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
                            links: vec![],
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
                        links: vec![],
                        children: rows,
                    }
                });
            } else if ct.ends_with("Struct") || ct == "List" {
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
                        links: vec![],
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
                        links: vec![],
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
            links: vec![],
            children: children,
        };
    }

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
}

fn child_text(n: roxmltree::Node, tag: &str) -> Option<String> {
    return n.children().find(|c| c.has_tag_name(tag)).map(text_of).filter(|s| !s.is_empty());
}

fn emit(
    export: &Export,
    snapshots: &[Snapshot],
    enacted: Option<&[horei_api::Instrument]>,
    out: &Path,
    annotate: Annotate<'_>,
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
    let mut trees = Vec::new();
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
            (None, None, [only]) => (
                *only,
                enacted.is_some() && wanted.is_some_and(|i| i.revision_id.is_empty()),
            ),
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
        let (mut law, counts, unknown) =
            law_file(&snapshot.xml, export).with_context(|| format!("in {}", snapshot.path.display()))?;
        if !enacted_text {
            for u in unknown {
                problems.push(format!("{}: {}: citation {u} matches no element", out.display(), law.law_id));
            }
        }
        seen.insert(law.law_id.clone());
        entries.push(IndexEntry {
            law_id: law.law_id.clone(),
            law_num: law.law_num.clone(),
            revision_id: law.revision_id.clone(),
            title: law.title.clone(),
            kind: law.kind,
            counts: counts,
            decls: cites(&law.law_id).len(),
            enacted_text: enacted_text,
        });
        sources.push(snapshot.path.display().to_string());
        annotate(&mut law, export);
        let json = serde_json::to_value(&law)?;
        std::fs::write(out.join("law").join(format!("{}.json", law.law_id)), serde_json::to_string(&json)?)?;
        trees.push(json);
    }
    let search = horei_search::write::build(&trees, export);
    search.write(out).with_context(|| format!("writing the search index in {}", out.display()))?;
    crate::pages::write(
        out,
        export,
        &trees,
        &search.root,
    ).with_context(|| format!("writing the explorer's pages in {}", out.display()))?;
    horei_search::decls::build(export, &horei_eval::facts(&export.decls))
        .write(out)
        .with_context(|| format!("writing the declarations in {}", out.display()))?;
    let mut unpinned = Vec::new();
    for i in &export.instruments {
        if seen.contains(&i.law_id) || by_law.contains_key(i.law_id.as_str()) {
            continue;
        }
        let decls = cites(&i.law_id);
        if i.revision_id.is_empty() {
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

#[derive(Debug, Clone, Copy, PartialEq, Eq, Serialize, serde::Deserialize)]
#[serde(rename_all = "camelCase")]
pub struct Format {
    pub site_version: u32,
}

pub fn generate(snapshots: &Path, corpus: &Path, out: &Path, annotate: Annotate<'_>) -> Result<()> {
    let text = std::fs::read_to_string(corpus).with_context(|| format!("reading {}", corpus.display()))?;
    let export = Export::from_json(&text).context("corpus.json does not match horei-api")?;
    std::fs::create_dir_all(out)?;
    std::fs::write(out.join(OUTLINE), serde_json::to_vec(&export.outline())?)?;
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
    let mut index = emit(&export, &parsed, None, out, annotate, &mut problems)?;
    for v in &export.views {
        let corpus = export.view(&v.id).with_context(|| format!("view {}", v.id))?;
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
        let view_index = emit(&corpus, &parsed, enacted, &dir, annotate, &mut problems)?;
        std::fs::write(dir.join("index.json"), serde_json::to_string_pretty(&view_index)?)?;
        let mut amended = Vec::new();
        let mut added = Vec::new();
        for d in &v.decls {
            match export.decl(&d.name) {
                Some(base) if base.source != d.source => amended.push(d.name.clone()),
                None => added.push(d.name.clone()),
                Some(_) => { },
            }
        }
        index.views.push(ViewEntry {
            id: v.id.clone(),
            source: v.source.clone(),
            title: v.title.clone(),
            date: v.date.clone(),
            combines: v.combines.clone(),
            changed: v.decls.len(),
            removed: v.removed.len(),
            failed: v.failed.len(),
            changed_decls: v.decls.iter().map(|d| d.name.clone()).collect(),
            amended: amended,
            added: added,
        });
    }
    index.conflicts = export.conflicts.clone();
    std::fs::write(out.join("index.json"), serde_json::to_string_pretty(&index)?)?;
    if !problems.is_empty() {
        bail!("{}", problems.join("\n"));
    }
    return Ok(());
}

#[derive(Debug, Serialize)]
pub struct IndexEntry {
    pub counts: BTreeMap<Status, usize>,
    pub decls: usize,
    #[serde(skip_serializing_if = "std::ops::Not::not")]
    pub enacted_text: bool,
    pub kind: Option<horei_api::SourceKind>,
    pub law_id: String,
    pub law_num: String,
    pub revision_id: String,
    pub title: String,
}

#[derive(Debug, Serialize)]
pub struct IndexFile {
    #[serde(skip_serializing_if = "Vec::is_empty")]
    pub conflicts: Vec<horei_api::Conflict>,
    pub decls: usize,
    pub generated_from: Vec<String>,
    pub instruments: Vec<IndexEntry>,
    pub unpinned: Vec<UnpinnedEntry>,
    pub vectors: usize,
    #[serde(skip_serializing_if = "Vec::is_empty")]
    pub views: Vec<ViewEntry>,
}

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
        if t == "MainProvision" || t == "SupplProvision" || APPENDICES.contains(&t) {
            children.push(b.build(c, None));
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
        links: vec![],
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

pub fn law_ids(snapshots: &Path) -> Result<Vec<String>> {
    let mut ids = BTreeSet::new();
    for path in walk_xml(snapshots)? {
        let xml = std::fs::read_to_string(&path).with_context(|| format!("reading {}", path.display()))?;
        let doc = roxmltree::Document::parse(&xml).with_context(|| format!("parsing {}", path.display()))?;
        let id =
            doc
                .descendants()
                .find(|d| d.has_tag_name("law_id"))
                .map(text_of)
                .with_context(|| format!("no law_id in {}", path.display()))?;
        ids.insert(id);
    }
    return Ok(ids.into_iter().collect());
}

pub fn law_json(snapshots: &Path, export: &Export, law_id: &str) -> Result<serde_json::Value> {
    let (law, path, unknown) = law_tree(snapshots, export, law_id)?;
    if !unknown.is_empty() {
        bail!("{law_id}: citations that match no element of {}: {}", path.display(), unknown.join(", "));
    }
    return Ok(serde_json::to_value(&law)?);
}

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

#[derive(Debug, Serialize)]
pub struct LawFile {
    pub kind: Option<horei_api::SourceKind>,
    pub law_id: String,
    pub law_num: String,
    pub revision_id: String,
    pub root: Node,
    pub title: String,
}

#[derive(Debug, Clone, Serialize)]
pub struct Link {
    pub law_id: String,
    pub len: usize,
    pub path: String,
    pub start: usize,
}

#[derive(Debug, Serialize)]
pub struct Node {
    #[serde(skip_serializing_if = "Option::is_none")]
    pub caption: Option<String>,
    #[serde(skip_serializing_if = "Vec::is_empty")]
    pub children: Vec<Node>,
    #[serde(skip_serializing_if = "Vec::is_empty")]
    pub decls: Vec<String>,
    #[serde(skip_serializing_if = "Vec::is_empty")]
    pub links: Vec<Link>,
    #[serde(skip_serializing_if = "Option::is_none")]
    pub num: Option<String>,
    #[serde(skip_serializing_if = "Option::is_none")]
    pub path: Option<String>,
    #[serde(skip_serializing_if = "Option::is_none")]
    pub status: Option<Status>,
    pub tag: String,
    #[serde(skip_serializing_if = "String::is_empty")]
    pub text: String,
    #[serde(skip_serializing_if = "Option::is_none")]
    pub title: Option<String>,
}

struct Snapshot {
    law_id: String,
    path: std::path::PathBuf,
    revision_id: String,
    xml: String,
}

//# genemichaels-norm-skip
#[derive(Debug, Clone, Copy, PartialEq, Eq, PartialOrd, Ord, Serialize)]
#[serde(rename_all = "lowercase")]
pub enum Status {
    Cited,
    Covered,
    Partial,
    None,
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

#[derive(Debug, Serialize)]
pub struct UnpinnedEntry {
    pub decls: usize,
    pub kind: horei_api::SourceKind,
    pub law_id: String,
    pub title: String,
}

#[derive(Debug, Clone, Serialize)]
pub struct ViewEntry {
    pub added: Vec<String>,
    pub amended: Vec<String>,
    pub changed: usize,
    pub changed_decls: Vec<String>,
    pub combines: Vec<String>,
    pub date: Option<String>,
    pub failed: usize,
    pub id: String,
    pub removed: usize,
    pub source: String,
    pub title: String,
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
