#[cfg(test)]
mod tests {
    use {
        crate::write::build,
        horei_api::Export,
        serde_json::{
            Value as Json,
            json,
        },
        super::*,
    };

    fn export() -> Export {
        return Export::from_json(&json!({
            "irVersion": horei_api:: IR_VERSION,
            "decls":[{
                "name": "«銀行法».«登録義務»",
                "module": "M",
                "type": "Prop",
                "kind": "def",
                "doc": "登録を受けずに電子決済等代行業を営むことの禁止。",
                "provision": {
                    "instrument": {
                        "kind": "act",
                        "lawId": "L1",
                        "revisionId": "r"
                    },
                    "article": "52_61_2",
                    "paragraph": 1
                }
            }, {
                "name": "«民法».«人»",
                "module": "M",
                "type": "Type",
                "kind": "inductive",
                "term": {
                    "source": "人",
                    "translations":[["en", "person"]],
                    "status": "defined"
                }
            },]
        }).to_string()).unwrap();
    }

    #[test]
    fn finds_names_and_text_within_scope() {
        let law = law();
        let files = build(std::slice::from_ref(&law), &export());
        let all = (0, files.root.count);
        let labels = |hs: Vec<Hit>| hs.into_iter().map(|h| h.doc.label).collect::<Vec<_>>();
        assert_eq!(labels(search(&files, Kind::Names, "52条の61の3", all, 10)), ["第五十二条の六十一の三　（登録の申請）"]);
        assert_eq!(labels(search(&files, Kind::Names, "第五十二条の六十一", all, 10)).len(), 2);
        assert_eq!(labels(search(&files, Kind::Names, "銀行法", all, 10)), ["銀行法"]);
        assert_eq!(labels(search(&files, Kind::Names, "人", all, 10)), ["人"]);
        assert!(search(&files, Kind::Text, "人", all, 10).is_empty());
        assert_eq!(labels(search(&files, Kind::Names, "PERSON", all, 10)), ["人"]);
        let hits = search(&files, Kind::Text, "内閣総理大臣", all, 10);
        assert_eq!(hits.len(), 2);
        let h = &hits[0];
        assert_eq!(&h.field[h.mark.0 .. h.mark.1], "内閣総理大臣");
        assert!(search(&files, Kind::Text, "大臣の申請", all, 10).is_empty());
        let span = files.root.law("L1").unwrap();
        let scope = crate::tree::range(&law["root"], span.first, "52_61_3").unwrap();
        assert_eq!(search(&files, Kind::Text, "内閣総理大臣", scope, 10).len(), 1);
        let scope = crate::tree::range(&law["root"], span.first, "52_61_2").unwrap();
        let hits = search(&files, Kind::Text, "禁止", scope, 10);
        assert_eq!(hits.len(), 1);
        assert_eq!(hits[0].doc.decl, "«銀行法».«登録義務»");
        assert_eq!(hits[0].doc.context, ["銀行法", "第七章の六　電子決済等代行業", "第五十二条の六十一の二　（登録）", "１"]);
        let unplaced = files.root.laws.iter().find(|s| !s.tree).unwrap();
        assert_eq!(unplaced.end, files.root.count);
    }

    fn law() -> Json {
        json!({
            "law_id": "L1",
            "title": "銀行法",
            "law_num": "昭和五十六年法律第五十九号",
            "revision_id": "r",
            "root": {
                "tag": "LawBody",
                "title": "銀行法",
                "children":[{
                    "tag": "MainProvision",
                    "children":[{
                        "tag": "Chapter",
                        "title": "第七章の六　電子決済等代行業",
                        "children":[{
                            "tag": "Article",
                            "num": "52_61_2",
                            "path": "52_61_2",
                            "title": "第五十二条の六十一の二",
                            "caption": "（登録）",
                            "children":[{
                                "tag": "Paragraph",
                                "path": "52_61_2/1",
                                "title": "１",
                                "text": "電子決済等代行業は、内閣総理大臣の登録を受けた者でなければ、営むことができない。",
                                "decls":["«銀行法».«登録義務»"]
                            },]
                        }, {
                            "tag": "Article",
                            "num": "52_61_3",
                            "path": "52_61_3",
                            "title": "第五十二条の六十一の三",
                            "caption": "（登録の申請）",
                            "children":[{
                                "tag": "Paragraph",
                                "path": "52_61_3/1",
                                "title": "１",
                                "text": "前条の登録を受けようとする者は、申請書を内閣総理大臣に提出しなければならない。"
                            },]
                        },]
                    },]
                },]
            }
        })
    }

    #[test]
    fn pages_and_batches() {
        let articles: Vec<Json> = (1 ..= 3000).map(|i| json!({
            "tag": "Article",
            "path": i.to_string(),
            "title": format !("第{i}条"),
            "children":[{
                "tag": "Paragraph",
                "path": format !("{i}/1"),
                "text": format !("共通の文{i}。固有{}語", i * 7919 % 10007)
            }]
        })).collect();
        let law = json!({
            "law_id": "L",
            "title": "大法",
            "law_num": "",
            "root": {
                "tag": "LawBody",
                "children": articles
            }
        });
        let layout = crate::write::Layout {
            docs_per_page: 64,
            postings_page: 4 << 10,
        };
        let files = crate::write::build_with(std::slice::from_ref(&law), &Export::default(), layout);
        assert!(files.root.postings.first.len() > 4, "{} pages", files.root.postings.first.len());
        let all = (0, files.root.count);
        let hits = search(&files, Kind::Text, "共通の文", all, 5000);
        assert_eq!(hits.len(), 3000);
        assert!(hits.windows(2).all(|w| w[0].id < w[1].id));
        let mem = InMemory {
            root: &files.root,
            postings: &files.postings,
            docs: &files.docs,
        };
        let mut s = Search::new(&files.root, Kind::Text, "共通の文", all, 10);
        let mut pages = Pages::default();
        s.run(&files.root, &mut pages, |p, i| mem.fetch(p, i)).unwrap();
        assert_eq!(s.hits.len(), 10);
        s.want += 10;
        s.run(&files.root, &mut pages, |p, i| mem.fetch(p, i)).unwrap();
        assert_eq!(
            s.hits.iter().map(|h| h.id).collect::<Vec<_>>(),
            hits[..20].iter().map(|h| h.id).collect::<Vec<_>>()
        );
        let scope = crate::tree::range(&law["root"], 0, "2500").unwrap();
        let mut s = Search::new(&files.root, Kind::Text, "共通の文", scope, 10);
        let mut fetched = 0;
        let mut pages = Pages::default();
        s.run(&files.root, &mut pages, |p, i| {
            fetched += 1;
            return mem.fetch(p, i);
        }).unwrap();
        assert_eq!(s.hits.len(), 1);
        assert_eq!(s.hits[0].doc.path, "2500/1");
        assert!(fetched <= 6, "{fetched} pages fetched");
        let hits = search(&files, Kind::Names, "第25条", all, 10);
        assert_eq!(hits.iter().map(|h| h.doc.label.as_str()).collect::<Vec<_>>(), ["第25条"]);
    }

    fn search(files: &crate::write::Files, kind: Kind, q: &str, scope: (u32, u32), want: usize) -> Vec<Hit> {
        let mem = InMemory {
            root: &files.root,
            postings: &files.postings,
            docs: &files.docs,
        };
        let mut s = Search::new(&files.root, kind, q, scope, want);
        let mut pages = Pages::default();
        s.run(&files.root, &mut pages, |p, i| mem.fetch(p, i)).unwrap();
        return s.hits;
    }

    #[test]
    fn snippets_cut_with_ellipses() {
        let s = "あいうえおかきくけこ";
        let (a, m, b) = snippet(s, (9, 12), 2, 3);
        assert_eq!((a.as_str(), m.as_str(), b.as_str()), ("…いう", "え", "おかき…"));
    }
}

use {
    crate::{
        Doc,
        Group,
        Kind,
        Root,
        norm::{
            Normalized,
            normalize,
        },
        read_docs_page,
        read_postings_page,
    },
    std::collections::{
        BTreeMap,
        BTreeSet,
    },
};

#[derive(Debug, Clone, PartialEq, Eq)]
pub struct Hit {
    pub doc: Doc,
    pub field: String,
    pub id: u32,
    pub mark: (usize, usize),
}

pub struct InMemory<'a> {
    pub docs: &'a [u8],
    pub postings: &'a [u8],
    pub root: &'a Root,
}

impl InMemory<'_> {
    pub fn fetch(&self, postings: bool, page: usize) -> Result<Vec<u8>, String> {
        let (file, (a, b)) = if postings {
            (self.postings, self.root.postings_range(page))
        } else {
            (self.docs, self.root.docs_range(page))
        };
        return file
            .get(a as usize .. b as usize)
            .map(<[u8]>::to_vec)
            .ok_or_else(|| "search page out of range".to_string());
    }
}

struct Lookup {
    pages: Option<(usize, usize)>,
    token: String,
}

#[derive(Debug, Default, Clone, PartialEq, Eq)]
pub struct Need {
    pub docs: Vec<usize>,
    pub postings: Vec<usize>,
}

impl Need {
    fn is_empty(&self) -> bool {
        return self.postings.is_empty() && self.docs.is_empty();
    }
}

#[derive(Default)]
pub struct Pages {
    docs: BTreeMap<usize, Vec<Doc>>,
    postings: BTreeMap<usize, Vec<Group>>,
}

impl Pages {
    pub fn add_docs(&mut self, page: usize, bytes: &[u8]) -> Result<(), String> {
        self.docs.insert(page, read_docs_page(bytes)?);
        return Ok(());
    }

    pub fn add_postings(&mut self, page: usize, bytes: &[u8]) -> Result<(), String> {
        self.postings.insert(page, read_postings_page(bytes)?);
        return Ok(());
    }

    pub fn doc(&self, root: &Root, id: u32) -> Option<&Doc> {
        return self.docs.get(&root.doc_page(id))?.get((id % root.docs.per_page) as usize);
    }

    pub fn has_docs(&self, page: usize) -> bool {
        return self.docs.contains_key(&page);
    }

    pub fn has_postings(&self, page: usize) -> bool {
        return self.postings.contains_key(&page);
    }

    fn ids(&self, page: usize, kind: Kind, token: &str) -> Option<&[u32]> {
        let groups = self.postings.get(&page)?;
        return Some(
            groups
                .iter()
                .find(|g| g.kind == kind as u8 && g.token == token)
                .map(|g| g.ids.as_slice())
                .unwrap_or(&[]),
        );
    }
}

pub struct Search {
    cursor: (usize, u32),
    driver: Option<Lookup>,
    pub exhausted: bool,
    filter_ids: Option<Vec<BTreeSet<u32>>>,
    filters: Vec<Lookup>,
    pub hits: Vec<Hit>,
    pub kind: Kind,
    query: Vec<char>,
    scope: (u32, u32),
    pub skipped: Option<Skip>,
    pub want: usize,
}

impl Search {
    pub fn done(&self) -> bool {
        return self.exhausted || self.hits.len() >= self.want;
    }

    pub fn new(root: &Root, kind: Kind, query: &str, scope: (u32, u32), want: usize) -> Search {
        let query = normalize(query).chars;
        let mut s = Search {
            kind: kind,
            scope: scope,
            driver: None,
            filters: Vec::new(),
            filter_ids: None,
            cursor: (0, scope.0),
            want: want,
            hits: Vec::new(),
            exhausted: false,
            skipped: None,
            query: query,
        };
        let mut tokens = BTreeSet::new();
        match (s.query.len(), kind) {
            (0, _) => s.skipped = Some(Skip::Empty),
            (1, Kind::Names) => {
                tokens.insert(s.query[0].to_string());
            },
            (1, Kind::Text) => s.skipped = Some(Skip::TooShort),
            _ => crate::norm::tokens(&s.query, false, &mut tokens),
        }
        if s.skipped.is_some() {
            s.exhausted = true;
            return s;
        }
        let mut lookups: Vec<Lookup> = tokens.into_iter().map(|token| Lookup {
            pages: root.pages_for(kind, &token, scope.0, scope.1),
            token: token,
        }).collect();
        if lookups.iter().any(|l| l.pages.is_none()) {
            s.exhausted = true;
            return s;
        }
        let span = |l: &Lookup| l.pages.map(|(a, b)| b - a).unwrap_or(0);
        lookups.sort_by_key(|l| (span(l), std::cmp::Reverse(l.token.len())));
        let driver = lookups.remove(0);
        s.cursor = (driver.pages.expect("checked").0, scope.0);
        s.driver = Some(driver);
        s.filters = lookups.into_iter().filter(|l| span(l) == 0).take(4).collect();
        return s;
    }

    pub fn run(
        &mut self,
        root: &Root,
        pages: &mut Pages,
        mut fetch: impl FnMut(bool, usize) -> Result<Vec<u8>, String>,
    ) -> Result<(), String> {
        while let Some(need) = self.step(root, pages) {
            for p in need.postings {
                let bytes = fetch(true, p)?;
                pages.add_postings(p, &bytes)?;
            }
            for p in need.docs {
                let bytes = fetch(false, p)?;
                pages.add_docs(p, &bytes)?;
            }
        }
        return Ok(());
    }

    pub fn step(&mut self, root: &Root, pages: &Pages) -> Option<Need> {
        if self.done() {
            return None;
        }
        let driver = self.driver.as_ref().expect("a search that is not exhausted has a driver");
        let last_page = driver.pages.expect("checked").1;
        if self.filter_ids.is_none() {
            let mut need = Need::default();
            for f in &self.filters {
                let (a, b) = f.pages.expect("checked");
                need.postings.extend((a ..= b).filter(|p| !pages.has_postings(*p)));
            }
            if !pages.has_postings(self.cursor.0) {
                need.postings.push(self.cursor.0);
            }
            if !need.is_empty() {
                need.postings.sort();
                need.postings.dedup();
                return Some(need);
            }
            let sets = self.filters.iter().map(|f| {
                let (a, b) = f.pages.expect("checked");
                return (a ..= b)
                    .flat_map(|p| pages.ids(p, self.kind, &f.token).unwrap_or(&[]))
                    .copied()
                    .filter(|id| *id >= self.scope.0 && *id < self.scope.1)
                    .collect();
            }).collect();
            self.filter_ids = Some(sets);
        }
        loop {
            let (page, next) = self.cursor;
            if page > last_page || next >= self.scope.1 {
                self.exhausted = true;
                return None;
            }
            let driver = self.driver.as_ref().expect("driver");
            let Some(ids) = pages.ids(page, self.kind, &driver.token) else {
                return Some(Need {
                    postings: vec![page],
                    docs: vec![],
                });
            };
            let filters = self.filter_ids.as_ref().expect("built above");
            let candidates: Vec<u32> =
                ids
                    .iter()
                    .copied()
                    .filter(|id| *id >= next && *id < self.scope.1)
                    .filter(|id| filters.iter().all(|f| f.contains(id)))
                    .collect();
            let budget = (self.want - self.hits.len()) * 2 + 8;
            let batch = &candidates[..budget.min(candidates.len())];
            let mut need = Need::default();
            for id in batch {
                let p = root.doc_page(*id);
                if !pages.has_docs(p) && !need.docs.contains(&p) {
                    need.docs.push(p);
                }
            }
            if !need.is_empty() {
                return Some(need);
            }
            for &id in batch {
                self.cursor.1 = id + 1;
                let Some(doc) = pages.doc(root, id) else {
                    continue;
                };
                let found = |field: &str| -> Option<(usize, usize)> {
                    let n: Normalized = normalize(field);
                    let (a, b) = n.find(&self.query)?;
                    return Some(n.source_range(a, b));
                };
                let hit = match self.kind {
                    Kind::Names => doc.names.iter().find_map(|f| found(f).map(|m| (f.clone(), m))),
                    Kind::Text => found(&doc.text).map(|m| (doc.text.clone(), m)),
                };
                if let Some((field, mark)) = hit {
                    self.hits.push(Hit {
                        id: id,
                        doc: doc.clone(),
                        field: field,
                        mark: mark,
                    });
                    if self.hits.len() >= self.want {
                        return None;
                    }
                }
            }
            if batch.len() == candidates.len() {
                self.cursor.0 += 1;
            }
        }
    }
}

#[derive(Debug, Clone, Copy, PartialEq, Eq)]
pub enum Skip {
    Empty,
    TooShort,
}

pub fn snippet(field: &str, mark: (usize, usize), before: usize, after: usize) -> (String, String, String) {
    let pre = &field[..mark.0];
    let post = &field[mark.1..];
    let pre_n = pre.chars().count();
    let pre = if pre_n > before {
        format!("…{}", pre.chars().skip(pre_n - before).collect::<String>())
    } else {
        pre.to_string()
    };
    let post = if post.chars().count() > after {
        format!("{}…", post.chars().take(after).collect::<String>())
    } else {
        post.to_string()
    };
    return (pre, field[mark.0 .. mark.1].to_string(), post);
}
