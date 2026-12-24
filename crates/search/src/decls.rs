#[cfg(test)]
mod tests;

use {
    crate::{
        deflate,
        inflate,
        offsets,
    },
    horei_api::{
        Decl,
        DeclExport,
        Export,
        Fact,
        FieldTerm,
        Term,
        Vector,
    },
    serde::{
        Deserialize,
        Serialize,
    },
    std::{
        collections::{
            BTreeMap,
            BTreeSet,
        },
        sync::{
            Arc,
            OnceLock,
        },
    },
};

pub const FACTS: &str = "decls/facts.json";
pub const FORMAT: u32 = 3;
pub const INVARIANTS: &str = "decls/invariants.json";
pub const PAGE_BYTES: usize = 64 << 10;
pub const PAGES: &str = "decls/pages.bin";
pub const ROOT: &str = "decls/root.json";
pub const RULES: &str = "decls/rules.jsonl";
pub const TERMS: &str = "decls/terms.json";

pub fn build(export: &Export, facts: &BTreeMap<Fact, Vec<FieldTerm>>) -> Files {
    return build_with(export, facts, PAGE_BYTES);
}

pub fn build_with(export: &Export, facts: &BTreeMap<Fact, Vec<FieldTerm>>, page_bytes: usize) -> Files {
    let mut by_name: BTreeMap<&str, &DeclExport> = BTreeMap::new();
    for d in &export.decls {
        by_name.insert(d.name.as_str(), d);
    }
    let mut used_by: BTreeMap<&str, Vec<String>> = BTreeMap::new();
    for d in &export.decls {
        for dep in &d.deps {
            used_by.entry(dep.as_str()).or_default().push(d.name.clone());
        }
    }
    let mut vectors: BTreeMap<&str, Vec<Vector>> = BTreeMap::new();
    for v in &export.vectors {
        vectors.entry(v.fn_.as_str()).or_default().push(v.clone());
    }
    let mut pages = Vec::new();
    let mut first = Vec::new();
    let mut sizes = Vec::new();
    let mut page: Vec<u8> = Vec::new();
    let mut page_first: Option<&str> = None;
    let mut flush = |page: &mut Vec<u8>, page_first: &mut Option<&str>| {
        let Some(name) = page_first.take() else {
            return;
        };
        let packed = deflate(page);
        first.push(name.to_string());
        sizes.push(packed.len() as u64);
        pages.extend_from_slice(&packed);
        page.clear();
    };
    for (&name, &d) in &by_name {
        let mut stored = Stored {
            refs: Vec::new(),
            used_by: used_by.get(name).cloned().unwrap_or_default(),
            values: Vec::new(),
            vectors: vectors.get(name).cloned().unwrap_or_default(),
            decl: d.clone(),
        };
        stored.values = horei_api::hash_cons_values(stored.exprs_mut());
        stored.refs = {
            let ir = serde_json::to_value(&stored.decl.ir).expect("IR serializes");
            let values: Vec<serde_json::Value> =
                stored.values.iter().map(|v| serde_json::to_value(v).expect("IR serializes")).collect();
            let mut found = BTreeSet::new();
            let mut seen = BTreeSet::new();
            let mut pending = vec![&ir];
            while let Some(v) = pending.pop() {
                match v {
                    serde_json::Value::String(s) => {
                        found.insert(s.as_str());
                    },
                    serde_json::Value::Array(a) => pending.extend(a),
                    serde_json::Value::Object(o) => match (o.len(), o.get("ref").and_then(|n| n.as_u64())) {
                        (1, Some(n)) => {
                            if seen.insert(n) {
                                pending.extend(values.get(n as usize));
                            }
                        },
                        _ => pending.extend(o.values()),
                    },
                    _ => { },
                }
            }
            found.extend(d.deps.iter().map(String::as_str));
            found
                .into_iter()
                .filter(|n| *n != d.name && by_name.contains_key(n))
                .map(str::to_string)
                .collect::<Vec<_>>()
        };
        let json = serde_json::to_vec(&stored).expect("a record serializes");
        if page_first.is_some() && page.len() + json.len() > page_bytes {
            flush(&mut page, &mut page_first);
        }
        if page_first.is_none() {
            page_first = Some(name);
        }
        page.extend_from_slice(&json);
        page.push(b'\n');
    }
    flush(&mut page, &mut page_first);
    let mut root = Root {
        format: FORMAT,
        count: by_name.len() as u32,
        first: first,
        sizes: sizes,
        offsets: Vec::new(),
    };
    root.locate();
    let rules = by_name.values().filter(|d| matches!(d.ir, Some(Decl::Function { .. }))).map(|d| Rule {
        name: d.name.clone(),
        provision: d.provision.as_ref().map(|p| Citation {
            law_id: p.instrument.law_id.clone(),
            path: p.path(),
        }),
        term: d.term.clone(),
        doc: d.doc.clone(),
    }).collect();
    let mut terms: Vec<(String, String)> =
        by_name.values().filter_map(|d| d.term.as_ref().map(|t| (t.source.clone(), d.name.clone()))).collect();
    terms.sort_by_key(|(s, _)| std::cmp::Reverse(s.chars().count()));
    let mut invariants: BTreeMap<String, Vec<String>> = BTreeMap::new();
    for d in by_name.values().filter(|d| d.invariant) {
        if let Some(Decl::Function { params, .. }) = &d.ir {
            if let Some(horei_api::Ty::Named { name, .. }) = params.first().map(|p| &p.ty) {
                invariants.entry(name.clone()).or_default().push(d.name.clone());
            }
        }
    }
    return Files {
        root: root,
        pages: pages,
        facts: facts.iter().map(|(f, ts)| (f.clone(), ts.clone())).collect(),
        invariants: invariants.into_iter().collect(),
        rules: rules,
        terms: terms,
    };
}

#[derive(Debug, Clone, PartialEq, Eq, Serialize, Deserialize)]
pub struct Citation {
    pub law_id: String,
    pub path: String,
}

struct Entry {
    full: OnceLock<Result<Arc<Record>, String>>,
    name: String,
    refs: Vec<String>,
    span: (usize, usize),
}

pub fn facts_from_json(s: &str) -> Result<BTreeMap<Fact, Vec<FieldTerm>>, String> {
    let pairs: Vec<(Fact, Vec<FieldTerm>)> = serde_json::from_str(s).map_err(|e| format!("{FACTS}: {e}"))?;
    return Ok(pairs.into_iter().collect());
}

pub struct Files {
    pub facts: Vec<(Fact, Vec<FieldTerm>)>,
    pub invariants: Vec<(String, Vec<String>)>,
    pub pages: Vec<u8>,
    pub root: Root,
    pub rules: Vec<Rule>,
    pub terms: Vec<(String, String)>,
}

impl Files {
    pub fn write(&self, dir: &std::path::Path) -> std::io::Result<()> {
        std::fs::create_dir_all(dir.join("decls"))?;
        std::fs::write(dir.join(ROOT), serde_json::to_vec(&self.root).expect("root serializes"))?;
        std::fs::write(dir.join(PAGES), &self.pages)?;
        std::fs::write(dir.join(FACTS), serde_json::to_vec(&self.facts).expect("facts serialize"))?;
        std::fs::write(dir.join(INVARIANTS), serde_json::to_vec(&self.invariants).expect("invariants serialize"))?;
        let mut rules = Vec::new();
        for r in &self.rules {
            serde_json::to_writer(&mut rules, r).expect("rules serialize");
            rules.push(b'\n');
        }
        std::fs::write(dir.join(RULES), rules)?;
        std::fs::write(dir.join(TERMS), serde_json::to_vec(&self.terms).expect("terms serialize"))?;
        return Ok(());
    }
}

pub fn invariants_from_json(s: &str) -> Result<BTreeMap<String, Vec<String>>, String> {
    let pairs: Vec<(String, Vec<String>)> = serde_json::from_str(s).map_err(|e| format!("{INVARIANTS}: {e}"))?;
    return Ok(pairs.into_iter().collect());
}

#[derive(Default)]
pub struct Loaded {
    pages: BTreeMap<usize, PageData>,
}

impl Loaded {
    pub fn add(&mut self, page: usize, bytes: &[u8]) -> Result<(), String> {
        #[derive(Deserialize)]
        struct Head {
            decl: Name,
            #[serde(default)]
            refs: Vec<String>,
        }

        #[derive(Deserialize)]
        struct Name {
            name: String,
        }

        let json = inflate(bytes)?;
        let mut entries = Vec::new();
        let mut at = 0;
        for line in json.split(|b| *b == b'\n') {
            let span = (at, at + line.len());
            at += line.len() + 1;
            if line.is_empty() {
                continue;
            }
            let mut de = serde_json::Deserializer::from_slice(line);
            de.disable_recursion_limit();
            let head = Head::deserialize(&mut de).map_err(|e| format!("declarations page: {e}"))?;
            entries.push(Entry {
                full: OnceLock::new(),
                name: head.decl.name,
                refs: head.refs,
                span: span,
            });
        }
        self.pages.insert(page, PageData {
            entries: entries,
            json: json,
        });
        return Ok(());
    }

    pub fn closure(&self, root: &Root, names: &[&str]) -> Result<Vec<&DeclExport>, String> {
        let mut found = Vec::new();
        self.walk(root, names, true, |p, e| found.push((p, e)), |_| { });
        return found.into_iter().map(|(p, e)| p.record(e).map(|r| &r.decl)).collect();
    }

    pub fn get(&self, root: &Root, name: &str) -> Result<Option<&Arc<Record>>, String> {
        let Some(page) = root.page_of(name).and_then(|p| self.pages.get(&p)) else {
            return Ok(None);
        };
        let Some(e) = page.entry(name) else {
            return Ok(None);
        };
        return page.record(e).map(Some);
    }

    pub fn missing(&self, root: &Root, names: &[&str], closure: bool) -> Vec<usize> {
        let mut missing = BTreeSet::new();
        self.walk(root, names, closure, |_, _| { }, |p| {
            missing.insert(p);
        });
        return missing.into_iter().collect();
    }

    fn walk<
        's,
    >(
        &'s self,
        root: &Root,
        names: &[&str],
        closure: bool,
        mut found: impl FnMut(&'s PageData, &'s Entry),
        mut absent: impl FnMut(usize),
    ) {
        let mut seen: BTreeSet<String> = BTreeSet::new();
        let mut todo: Vec<String> = names.iter().map(|n| n.to_string()).collect();
        while let Some(name) = todo.pop() {
            if !seen.insert(name.clone()) {
                continue;
            }
            let Some(page) = root.page_of(&name) else {
                continue;
            };
            let Some(data) = self.pages.get(&page) else {
                absent(page);
                continue;
            };
            let Some(e) = data.entry(&name) else {
                continue;
            };
            found(data, e);
            if closure {
                todo.extend(e.refs.iter().filter(|n| !seen.contains(*n)).cloned());
            }
        }
    }
}

struct PageData {
    entries: Vec<Entry>,
    json: Vec<u8>,
}

impl PageData {
    fn entry(&self, name: &str) -> Option<&Entry> {
        let i = self.entries.binary_search_by(|e| e.name.as_bytes().cmp(name.as_bytes())).ok()?;
        return Some(&self.entries[i]);
    }

    fn record<'e>(&self, e: &'e Entry) -> Result<&'e Arc<Record>, String> {
        return e.full.get_or_init(|| {
            let mut de = serde_json::Deserializer::from_slice(&self.json[e.span.0 .. e.span.1]);
            de.disable_recursion_limit();
            let mut stored = Stored::deserialize(&mut de).map_err(|err| format!("declaration {}: {err}", e.name))?;
            let values = std::mem::take(&mut stored.values);
            horei_api::resolve_values(
                values,
                stored.exprs_mut(),
            ).map_err(|err| format!("declaration {}: {err}", e.name))?;
            return Ok(Arc::new(Record {
                decl: stored.decl,
                refs: stored.refs,
                used_by: stored.used_by,
                vectors: stored.vectors,
            }));
        }).as_ref().map_err(String::clone);
    }
}

pub fn part_of(by_name: &BTreeMap<&str, &DeclExport>, decl: &DeclExport) -> Vec<PartOf> {
    let mut out: Vec<PartOf> = Vec::new();
    let mut add = |p: &horei_api::Provision, via: Option<&String>| {
        let path = p.path();
        if !out.iter().any(|o| o.law_id == p.instrument.law_id && o.path == path) {
            out.push(PartOf {
                law_id: p.instrument.law_id.clone(),
                path: path,
                via: via.cloned(),
            });
        }
    };
    if let Some(p) = &decl.provision {
        add(p, None);
    }
    for dep in &decl.deps {
        let Some(x) = by_name.get(dep.as_str()) else {
            continue
        };
        if x.term.is_some() || x.situation || x.entity || x.party {
            continue;
        }
        if let Some(p) = &x.provision {
            add(p, Some(dep));
        }
    }
    return out;
}

#[derive(Debug, Clone, PartialEq, Eq, Serialize, Deserialize)]
#[serde(rename_all = "camelCase")]
pub struct PartOf {
    pub law_id: String,
    pub path: String,
    #[serde(default, skip_serializing_if = "Option::is_none")]
    pub via: Option<String>,
}

#[derive(Debug, Clone, PartialEq, Eq, Serialize, Deserialize)]
#[serde(rename_all = "camelCase")]
pub struct Record {
    pub decl: DeclExport,
    #[serde(default, skip_serializing_if = "Vec::is_empty")]
    pub refs: Vec<String>,
    #[serde(default, skip_serializing_if = "Vec::is_empty")]
    pub used_by: Vec<String>,
    #[serde(default, skip_serializing_if = "Vec::is_empty")]
    pub vectors: Vec<Vector>,
}

#[derive(Debug, Clone, PartialEq, Eq, Serialize, Deserialize)]
pub struct Root {
    pub count: u32,
    pub first: Vec<String>,
    pub format: u32,
    #[serde(skip)]
    pub offsets: Vec<u64>,
    pub sizes: Vec<u64>,
}

impl Root {
    pub fn from_json(s: &str) -> Result<Root, String> {
        let mut r: Root = serde_json::from_str(s).map_err(|e| format!("{ROOT}: {e}"))?;
        if r.format != FORMAT {
            return Err(format!("declarations format {} (this program reads {FORMAT})", r.format));
        }
        if r.first.len() != r.sizes.len() {
            return Err(format!("{ROOT}: inconsistent page table"));
        }
        r.locate();
        return Ok(r);
    }

    pub fn locate(&mut self) {
        self.offsets = offsets(&self.sizes);
    }

    pub fn page_of(&self, name: &str) -> Option<usize> {
        let after = self.first.partition_point(|f| f.as_bytes() <= name.as_bytes());
        return after.checked_sub(1);
    }

    pub fn range(&self, page: usize) -> (u64, u64) {
        return (self.offsets[page], self.offsets[page + 1]);
    }
}

#[derive(Debug, Clone, PartialEq, Eq, Serialize, Deserialize)]
pub struct Rule {
    pub doc: Option<String>,
    pub name: String,
    pub provision: Option<Citation>,
    pub term: Option<Term>,
}

pub fn rules_page(
    bytes: &[u8],
    law_id: Option<&str>,
    offset: usize,
    limit: usize,
) -> Result<(usize, Vec<Rule>), String> {
    let mut total = 0;
    let mut out = Vec::new();
    for line in bytes.split(|b| *b == b'\n').filter(|l| !l.is_empty()) {
        let rule: Rule = serde_json::from_slice(line).map_err(|e| format!("{RULES}: {e}"))?;
        if law_id.is_some_and(|l| rule.provision.as_ref().map(|p| p.law_id.as_str()) != Some(l)) {
            continue;
        }
        if total >= offset && out.len() < limit {
            out.push(rule);
        }
        total += 1;
    }
    return Ok((total, out));
}

#[derive(Serialize, Deserialize)]
#[serde(rename_all = "camelCase")]
struct Stored {
    decl: DeclExport,
    #[serde(default, skip_serializing_if = "Vec::is_empty")]
    refs: Vec<String>,
    #[serde(default, skip_serializing_if = "Vec::is_empty")]
    used_by: Vec<String>,
    #[serde(default, skip_serializing_if = "Vec::is_empty")]
    values: Vec<horei_api::Expr>,
    #[serde(default, skip_serializing_if = "Vec::is_empty")]
    vectors: Vec<Vector>,
}

impl Stored {
    fn exprs_mut(&mut self) -> impl Iterator<Item = &mut horei_api::Expr> {
        return self.decl.body_mut().into_iter().chain(self.vectors.iter_mut().flat_map(Vector::exprs_mut));
    }
}
