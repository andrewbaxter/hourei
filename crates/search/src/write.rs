use {
    crate::{
        Doc,
        DocKind,
        DocPages,
        FORMAT,
        Group,
        Key,
        Kind,
        PostingPages,
        Root,
        Span,
        deflate,
        norm::{
            normalize,
            tokens,
        },
        put_varint,
        tree::{
            children,
            decls,
        },
    },
    horei_api::{
        DeclExport,
        Export,
    },
    serde_json::Value as Json,
    std::collections::{
        BTreeMap,
        BTreeSet,
    },
};

pub const LAYOUT: Layout = Layout {
    docs_per_page: 128,
    postings_page: 64 << 10,
};

pub fn build(laws: &[Json], export: &Export) -> Files {
    return build_with(laws, export, LAYOUT);
}

pub fn build_with(laws: &[Json], export: &Export, layout: Layout) -> Files {
    let mut b = Builder {
        by_name: export.decls.iter().map(|d| (d.name.as_str(), d)).collect(),
        docs: Vec::new(),
        keys: BTreeSet::new(),
        placed: BTreeSet::new(),
    };
    let mut spans = Vec::new();
    for law in laws {
        let law_id = str_of(law, "law_id");
        let title = str_of(law, "title");
        let root = &law["root"];
        let first = b.docs.len() as u32;
        b.push(Doc {
            kind: DocKind::Law,
            law_id: law_id.to_string(),
            path: String::new(),
            decl: String::new(),
            tag: str_of(root, "tag").to_string(),
            label: title.to_string(),
            context: vec![],
            names: vec![title.to_string(), str_of(law, "law_num").to_string(), law_id.to_string()],
            text: String::new(),
        });
        let mut context = vec![title.to_string()];
        for name in decls(root) {
            if let Some(d) = b.by_name.get(name).copied() {
                b.placed.insert(&d.name);
                b.decl(d, law_id, "", context.clone());
            }
        }
        for c in children(root) {
            b.element(c, law_id, &mut context);
        }
        spans.push(Span {
            law_id: law_id.to_string(),
            title: title.to_string(),
            first: first,
            end: b.docs.len() as u32,
            tree: true,
        });
    }
    let mut rest: BTreeMap<String, Vec<&DeclExport>> = BTreeMap::new();
    for d in &export.decls {
        if !b.placed.contains(d.name.as_str()) {
            let law = d.provision.as_ref().map(|p| p.instrument.law_id.clone()).unwrap_or_default();
            rest.entry(law).or_default().push(d);
        }
    }
    for (law_id, ds) in rest {
        let title =
            export.instruments.iter().find(|i| i.law_id == law_id).map(|i| i.title.clone()).unwrap_or_default();
        let first = b.docs.len() as u32;
        for d in ds {
            let path = d.provision.as_ref().map(|p| p.path()).unwrap_or_default();
            let context = if title.is_empty() {
                vec![]
            } else {
                vec![title.clone()]
            };
            b.decl(d, &law_id, &path, context);
        }
        spans.push(Span {
            law_id: law_id,
            title: title,
            first: first,
            end: b.docs.len() as u32,
            tree: false,
        });
    }
    let mut docs = Vec::new();
    let mut doc_sizes = Vec::new();
    for chunk in b.docs.chunks(layout.docs_per_page as usize) {
        let page = deflate(&serde_json::to_vec(chunk).expect("docs serialize"));
        doc_sizes.push(page.len() as u64);
        docs.extend(page);
    }
    let mut postings = Vec::new();
    let mut sizes = Vec::new();
    let mut first = Vec::new();
    let mut page: Vec<Group> = Vec::new();
    let mut size = 0usize;
    let mut flush = |page: &mut Vec<Group>, size: &mut usize| {
        if page.is_empty() {
            return;
        }
        let mut out = Vec::new();
        for g in page.iter() {
            out.push(g.kind);
            put_varint(&mut out, g.token.len() as u64);
            out.extend_from_slice(g.token.as_bytes());
            put_varint(&mut out, g.ids.len() as u64);
            let mut prev = 0u32;
            for &id in &g.ids {
                put_varint(&mut out, u64::from(id - prev));
                prev = id;
            }
        }
        let bytes = deflate(&out);
        sizes.push(bytes.len() as u64);
        postings.extend(bytes);
        page.clear();
        *size = 0;
    };
    for (kind, token, id) in std::mem::take(&mut b.keys) {
        let same = page.last().is_some_and(|g| g.kind == kind && g.token == token);
        if (!same && size >= layout.postings_page) || size >= 2 * layout.postings_page {
            flush(&mut page, &mut size);
        }
        if page.is_empty() {
            first.push(Key(kind, token.clone(), id));
        }
        match page.last_mut() {
            Some(g) if g.kind == kind && g.token == token => {
                g.ids.push(id);
                size += 3;
            },
            _ => {
                size += token.len() + 4;
                page.push(Group {
                    kind: kind,
                    token: token,
                    ids: vec![id],
                });
            },
        }
    }
    flush(&mut page, &mut size);
    let mut root = Root {
        format: FORMAT,
        count: b.docs.len() as u32,
        laws: spans,
        docs: DocPages {
            per_page: layout.docs_per_page,
            sizes: doc_sizes,
            offsets: Vec::new(),
        },
        postings: PostingPages {
            sizes: sizes,
            first: first,
            offsets: Vec::new(),
        },
    };
    root.locate();
    return Files {
        root: root,
        postings: postings,
        docs: docs,
    };
}

struct Builder<'a> {
    by_name: BTreeMap<&'a str, &'a DeclExport>,
    docs: Vec<Doc>,
    keys: BTreeSet<(u8, String, u32)>,
    placed: BTreeSet<&'a str>,
}

impl<'a> Builder<'a> {
    fn decl(&mut self, d: &DeclExport, law_id: &str, path: &str, context: Vec<String>) {
        let mut label = short(&d.name).trim_matches(['«', '»']).to_string();
        let mut names = vec![label.clone()];
        if let Some(t) = &d.term {
            names.push(t.source.clone());
            names.extend(t.translations.iter().map(|(_, s)| s.clone()));
            label = t.source.clone();
        }
        self.push(Doc {
            kind: DocKind::Decl,
            law_id: law_id.to_string(),
            path: path.to_string(),
            decl: d.name.clone(),
            tag: String::new(),
            label: label,
            context: context,
            names: names,
            text: d.doc.clone().unwrap_or_default(),
        });
    }

    fn element(&mut self, n: &'a Json, law_id: &str, context: &mut Vec<String>) {
        let tag = str_of(n, "tag");
        let label = label(n);
        let path = first_path(n).unwrap_or("").to_string();
        let names =
            if [
                "Part",
                "Chapter",
                "Section",
                "Subsection",
                "Division",
                "SupplProvision",
                "Article",
            ].contains(&tag) ||
                tag.starts_with("Appdx") {
                let mut v = vec![label.clone()];
                if let Some(p) = n.get("path").and_then(|p| p.as_str()) {
                    v.push(p.to_string());
                }
                v
            } else {
                vec![]
            };
        self.push(Doc {
            kind: DocKind::Element,
            law_id: law_id.to_string(),
            path: path.clone(),
            decl: String::new(),
            tag: tag.to_string(),
            label: label.clone(),
            context: context.clone(),
            names: names,
            text: str_of(n, "text").to_string(),
        });
        let heading = !label.is_empty();
        if heading {
            context.push(label);
        }
        let own_path = n.get("path").and_then(|p| p.as_str()).unwrap_or("");
        for name in decls(n) {
            match self.by_name.get(name).copied() {
                Some(d) => {
                    self.placed.insert(&d.name);
                    self.decl(d, law_id, own_path, context.clone());
                },
                None => self.push(Doc {
                    kind: DocKind::Decl,
                    law_id: law_id.to_string(),
                    path: own_path.to_string(),
                    decl: name.to_string(),
                    tag: String::new(),
                    label: short(name).to_string(),
                    context: context.clone(),
                    names: vec![],
                    text: String::new(),
                }),
            }
        }
        for c in children(n) {
            self.element(c, law_id, context);
        }
        if heading {
            context.pop();
        }
    }

    fn push(&mut self, doc: Doc) {
        let id = self.docs.len() as u32;
        let mut ts = BTreeSet::new();
        for n in &doc.names {
            tokens(&normalize(n).chars, true, &mut ts);
        }
        for t in std::mem::take(&mut ts) {
            self.keys.insert((Kind::Names as u8, t, id));
        }
        tokens(&normalize(&doc.text).chars, false, &mut ts);
        for t in ts {
            self.keys.insert((Kind::Text as u8, t, id));
        }
        self.docs.push(doc);
    }
}

pub struct Files {
    pub docs: Vec<u8>,
    pub postings: Vec<u8>,
    pub root: Root,
}

impl Files {
    pub fn write(&self, dir: &std::path::Path) -> std::io::Result<()> {
        let d = dir.join("search");
        std::fs::create_dir_all(&d)?;
        std::fs::write(dir.join(crate::ROOT), serde_json::to_vec(&self.root).expect("root serializes"))?;
        std::fs::write(dir.join(crate::POSTINGS), &self.postings)?;
        std::fs::write(dir.join(crate::DOCS), &self.docs)?;
        return Ok(());
    }
}

fn first_path(n: &Json) -> Option<&str> {
    return n.get("path").and_then(|p| p.as_str()).or_else(|| children(n).iter().find_map(first_path));
}

pub fn label(n: &Json) -> String {
    return ["title", "caption"]
        .iter()
        .map(|k| str_of(n, k))
        .filter(|s| !s.is_empty())
        .collect::<Vec<_>>()
        .join("　");
}

#[derive(Debug, Clone, Copy)]
pub struct Layout {
    pub docs_per_page: u32,
    pub postings_page: usize,
}

fn short(name: &str) -> &str {
    return name.rsplit('.').next().unwrap_or(name);
}

fn str_of<'a>(n: &'a Json, k: &str) -> &'a str {
    return n.get(k).and_then(|v| v.as_str()).unwrap_or("");
}
