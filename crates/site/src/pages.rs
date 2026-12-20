use {
    anyhow::{
        Context,
        Result,
    },
    horei_api::{
        DeclExport,
        Definition,
        DefinitionRole,
        Export,
        SourceKind,
        TermStatus,
    },
    horei_search::{
        decls::PartOf,
        page::{
            ArticlePage,
            Card,
            EdgesPage,
            Gloss,
            LawPage,
            Pills,
            Place,
            Quote,
            Ref,
            Span,
            Step,
            Toc,
            Typed,
        },
        scope::Tree,
        tree::children,
    },
    serde_json::Value as Json,
    std::{
        collections::{
            BTreeMap,
            BTreeSet,
        },
        path::Path,
    },
};

struct Ctx<'e> {
    applied_by: BTreeMap<(&'e str, &'e str), Vec<&'e str>>,
    by_name: BTreeMap<&'e str, &'e DeclExport>,
    defined_by: BTreeMap<&'e str, Vec<(&'e str, &'e Definition)>>,
    places: BTreeMap<&'e str, Place>,
    terms: BTreeMap<char, Vec<(Vec<char>, &'e str)>>,
    vectors: BTreeMap<&'e str, usize>,
}

impl<'e> Ctx<'e> {
    fn r(&self, name: &str) -> Ref {
        return Ref {
            name: name.to_string(),
            place: self.places.get(name).cloned().unwrap_or_default(),
            term: self.by_name.get(name).and_then(|d| d.term.clone()),
        };
    }

    fn typed(&self, name: &str, def: &Definition) -> Typed {
        return Typed {
            part: def.part,
            r: self.r(name),
            role: def.role,
        };
    }
}

fn element(
    ctx: &Ctx<'_>,
    law_id: &str,
    n: &Json,
    trees: &BTreeMap<&str, (&Json, Tree<'_>)>,
    edges: &mut Vec<(String, EdgesPage)>,
) -> Json {
    let mut out = serde_json::Map::new();
    for key in ["tag", "num", "title", "caption", "path", "status", "text", "decls"] {
        if let Some(v) = n.get(key) {
            out.insert(key.to_string(), v.clone());
        }
    }
    let own: Vec<String> =
        n
            .get("decls")
            .and_then(|x| x.as_array())
            .map(|a| a.iter().filter_map(|v| v.as_str().map(str::to_string)).collect())
            .unwrap_or_default();
    let text: Vec<char> = str_of(n, "text").chars().collect();
    let mut spans: Vec<Span> = Vec::new();
    if !text.is_empty() {
        for l in n.get("links").and_then(|l| l.as_array()).into_iter().flatten() {
            let (Some(start), Some(len)) =
                (l.get("start").and_then(|x| x.as_u64()), l.get("len").and_then(|x| x.as_u64())) else {
                    continue
                };
            spans.push(Span {
                by: vec![],
                concept: String::new(),
                law_id: str_of(l, "law_id").to_string(),
                len: len as usize,
                path: str_of(l, "path").to_string(),
                start: start as usize,
            });
        }
        let delegated: Vec<Span> = 'delegations: {
            let own: &[String] = &own;
            let chars: &[char] = &text;
            let links: &[Span] = &spans;

            struct Filled {
                by: Vec<Ref>,
                cabinet: Vec<bool>,
                source: Vec<char>,
                target: (String, String, String),
                words: Vec<char>,
            }

            let mut phrases: Vec<(usize, usize, bool)> = Vec::new();
            let mut at = 0;
            while at < chars.len() {
                let rest: String = chars[at..].iter().collect();
                match ["内閣府令・財務省令", "主務省令", "内閣府令", "財務省令", "政令", "省令"]
                    .iter()
                    .find(|x| rest.starts_with(&format!("{x}で定める"))) {
                    Some(x) => {
                        let len = x.chars().count() + 4;
                        phrases.push((at, len, *x == "政令"));
                        at += len;
                    },
                    None => at += 1,
                }
            }
            if phrases.is_empty() {
                break 'delegations vec![];
            }
            let mut filled: Vec<Filled> = Vec::new();
            for o in own {
                let suppliers: Vec<&str> =
                    ctx
                        .defined_by
                        .get(o.as_str())
                        .map(Vec::as_slice)
                        .unwrap_or_default()
                        .iter()
                        .filter(|(_, def)| def.role == DefinitionRole::FillIn)
                        .map(|(s, _)| *s)
                        .collect();
                let places: BTreeSet<(String, String, bool)> =
                    suppliers
                        .iter()
                        .filter_map(|s| ctx.by_name.get(s)?.provision.as_ref())
                        .map(
                            |p| (
                                p.instrument.law_id.clone(),
                                p.path(),
                                p.instrument.kind == SourceKind::CabinetOrder,
                            ),
                        )
                        .collect();
                if places.is_empty() {
                    continue;
                }
                let target = match places.iter().next() {
                    Some((law_id, path, _)) if places.len() == 1 && trees.contains_key(law_id.as_str()) => (
                        law_id.clone(),
                        path.clone(),
                        String::new(),
                    ),
                    _ => (String::new(), String::new(), o.clone()),
                };
                let mut seen = BTreeSet::new();
                filled.push(Filled {
                    by: suppliers.iter().filter(|s| seen.insert(**s)).map(|s| ctx.r(s)).collect(),
                    cabinet: places.iter().map(|x| x.2).collect(),
                    source: ctx
                        .by_name
                        .get(o.as_str())
                        .and_then(|d| d.term.as_ref())
                        .map(|t| t.source.chars().collect())
                        .unwrap_or_default(),
                    target: target,
                    words: std::iter::once(o.as_str())
                        .chain(suppliers.iter().copied())
                        .map(|n| n.rsplit('.').next().unwrap_or(n))
                        .collect::<Vec<_>>()
                        .join("|")
                        .chars()
                        .collect(),
                });
            }
            let mut owner: Vec<Option<usize>> = vec![
                None;
                phrases.len()
            ];
            for (k, f) in filled.iter().enumerate() {
                let source = &f.source;
                if source.is_empty() || source.len() > chars.len() {
                    continue;
                }
                for start in 0 ..= chars.len().saturating_sub(source.len()) {
                    if chars[start .. start + source.len()] != source[..] {
                        continue;
                    }
                    for (j, (at, len, _)) in phrases.iter().enumerate() {
                        if *at >= start && at + len <= start + source.len() {
                            owner[j] = Some(k);
                        }
                    }
                }
            }
            let claimed = owner.clone();
            for (j, (at, len, cabinet)) in phrases.iter().enumerate() {
                if owner[j].is_some() {
                    continue;
                }
                let candidates: Vec<usize> =
                    (0 .. filled.len()).filter(|k| filled[*k].cabinet.contains(cabinet)).collect();
                let after = &chars[at + len .. (at + len + 20).min(chars.len())];
                let score = |k: usize| {
                    let words = &filled[k].words;
                    return (1 ..= after.len())
                        .take_while(|n| words.windows(*n).any(|w| w == &after[..*n]))
                        .last()
                        .unwrap_or(0);
                };
                let best = candidates.iter().map(|k| score(*k)).max().unwrap_or(0);
                let top: Vec<usize> = candidates.iter().copied().filter(|k| score(*k) == best).collect();
                let unclaimed: Vec<usize> =
                    candidates.iter().copied().filter(|k| !claimed.contains(&Some(*k))).collect();
                owner[j] = match (&top[..], &unclaimed[..]) {
                    ([k], _) if best >= 2 => Some(*k),
                    (_, [k]) => Some(*k),
                    _ => None,
                };
            }
            let mut out = Vec::new();
            for (j, (at, len, _)) in phrases.iter().enumerate() {
                let Some(k) = owner[j] else {
                    continue
                };
                if links.iter().all(|x| x.start + x.len <= *at || at + len <= x.start) {
                    let (law_id, path, concept) = filled[k].target.clone();
                    out.push(Span {
                        by: filled[k].by.clone(),
                        concept: concept,
                        law_id: law_id,
                        len: *len,
                        path: path,
                        start: *at,
                    });
                }
            }
            out
        };
        spans.extend(delegated);
        spans.sort_by_key(|s| s.start);
        let terms: Vec<Span> = {
            let chars: &[char] = &text;
            let spans: &[Span] = &spans;
            let mut out = Vec::new();
            let mut i = 0;
            let mut r = 0;
            while i < chars.len() {
                while r < spans.len() && spans[r].start < i {
                    r += 1;
                }
                if let Some(s) = spans.get(r).filter(|s| s.start == i && s.len > 0) {
                    i = s.start + s.len;
                    r += 1;
                    continue;
                }
                let found =
                    ctx.terms.get(&chars[i]).and_then(|v| v.iter().find(|(t, _)| chars[i..].starts_with(t)));
                if let Some((t, name)) = found {
                    let end = i + t.len();
                    let inner = spans[r..].iter().take_while(|x| x.start < end).count();
                    if spans[r .. r + inner].iter().all(|x| x.start + x.len <= end) {
                        out.push(Span {
                            by: vec![],
                            concept: name.to_string(),
                            law_id: String::new(),
                            len: t.len(),
                            path: String::new(),
                            start: i,
                        });
                        i = end;
                        r += inner;
                        continue;
                    }
                }
                i += 1;
            }
            out
        };
        out.insert("spans".into(), serde_json::to_value(&spans).expect("spans serialize"));
        if !terms.is_empty() {
            out.insert("terms".into(), serde_json::to_value(&terms).expect("terms serialize"));
        }
    }
    if let Some(path) = n.get("path").and_then(|p| p.as_str()) {
        let shown = horei_search::page::SHOWN;
        let mut pills = Pills::default();
        let mut full = EdgesPage::default();
        let applied: Vec<Ref> =
            ctx
                .applied_by
                .get(&(law_id, path))
                .map(|v| v.iter().map(|u| ctx.r(u)).collect())
                .unwrap_or_default();
        pills.applied_by = applied.iter().take(shown).cloned().collect();
        pills.applied_by_more = applied.len().saturating_sub(shown);
        if pills.applied_by_more > 0 {
            full.applied_by = applied;
        }
        for o in &own {
            let Some(d) = ctx.by_name.get(o.as_str()) else {
                continue
            };
            let into = ctx.defined_by.get(o.as_str()).map(Vec::as_slice).unwrap_or_default();
            pills.filled.extend(into.iter().map(|(s, def)| ctx.typed(s, def)));
            pills.open |= into.is_empty() && d.term.as_ref().is_some_and(|t| t.status == TermStatus::Delegated);
            pills.defines.extend(d.defines.iter().map(|def| ctx.typed(&def.name, def)));
            let v = ctx.vectors.get(o.as_str()).copied().unwrap_or(0);
            if v > 0 && pills.examples_of.is_empty() {
                pills.examples_of = o.clone();
            }
            pills.examples += v;
        }
        if full != EdgesPage::default() {
            edges.push((path.to_string(), full));
        }
        if !pills.is_empty() {
            out.insert("pills".into(), serde_json::to_value(&pills).expect("pills serialize"));
        }
    }
    let kids: Vec<Json> = children(n).iter().map(|c| element(ctx, law_id, c, trees, edges)).collect();
    if !kids.is_empty() {
        out.insert("children".into(), Json::Array(kids));
    }
    return Json::Object(out);
}

fn node_label(n: &Json) -> String {
    return ["title", "caption"]
        .iter()
        .map(|k| str_of(n, k))
        .filter(|s| !s.is_empty())
        .collect::<Vec<_>>()
        .join("　");
}

fn node_text(n: &Json) -> String {
    let own = str_of(n, "text");
    if !own.is_empty() {
        return own.to_string();
    }
    return children(n).iter().map(node_text).filter(|s| !s.is_empty()).collect::<Vec<_>>().join("\n");
}

fn step(n: &Json) -> Step {
    let (tag, title, num) = (str_of(n, "tag"), str_of(n, "title"), str_of(n, "num"));
    let label = match tag {
        "Paragraph" => format!("第{num}項"),
        "Item" if !title.is_empty() => format!("第{title}号"),
        "MainProvision" => String::new(),
        _ if !title.is_empty() => title.to_string(),
        _ => node_label(n),
    };
    return Step {
        label: label,
        path: n.get("path").and_then(|p| p.as_str()).map(str::to_string),
        tag: tag.to_string(),
    };
}

fn str_of<'j>(n: &'j Json, key: &str) -> &'j str {
    return n.get(key).and_then(|x| x.as_str()).unwrap_or("");
}

pub fn write(out: &Path, export: &Export, laws: &[Json], search: &horei_search::Root) -> Result<()> {
    let by_name: BTreeMap<&str, &DeclExport> = export.decls.iter().map(|d| (d.name.as_str(), d)).collect();
    let trees: BTreeMap<&str, (&Json, Tree<'_>)> =
        laws.iter().map(|l| (str_of(l, "law_id"), (l, Tree::new(l)))).collect();
    let mut parts: BTreeMap<&str, Vec<PartOf>> = BTreeMap::new();
    let mut ctx = Ctx {
        applied_by: BTreeMap::new(),
        by_name: by_name.clone(),
        defined_by: BTreeMap::new(),
        places: BTreeMap::new(),
        terms: BTreeMap::new(),
        vectors: BTreeMap::new(),
    };
    let mut used_by: BTreeMap<&str, Vec<&str>> = BTreeMap::new();
    for d in &export.decls {
        let p = horei_search::decls::part_of(&by_name, d);
        let place = match horei_search::scope::placement_law(d.provision.as_ref(), d.term.is_some(), &d.module, &p) {
            None => Place::default(),
            Some(law_id) => match trees.get(law_id.as_str()) {
                Some((law, tree)) => {
                    let chain =
                        horei_search::scope::scope(
                            tree,
                            &law_id,
                            d.term.is_some(),
                            d.provision.as_ref(),
                            &d.module,
                            &p,
                        ).chain(tree);
                    {
                        let mut order = Vec::new();
                        let mut parent = &law["root"];
                        for n in chain.iter().copied() {
                            order.push(
                                children(parent).iter().position(|c| std::ptr::eq(c, n)).unwrap_or(0) as u32,
                            );
                            parent = n;
                        }
                        Place {
                            law_id: law_id.clone(),
                            order: order,
                            steps: chain.iter().map(|n| step(n)).collect(),
                        }
                    }
                },
                None => Place {
                    law_id: law_id,
                    ..Default::default()
                },
            },
        };
        ctx.places.insert(&d.name, place);
        parts.insert(&d.name, p);
        for dep in &d.deps {
            used_by.entry(dep).or_default().push(&d.name);
        }
        for def in &d.defines {
            ctx.defined_by.entry(&def.name).or_default().push((&d.name, def));
        }
        if let Some(a) = &d.applies {
            ctx.applied_by.entry((&a.law_id, &a.path)).or_default().push(&d.name);
        }
        if let Some(t) = &d.term {
            let chars: Vec<char> = t.source.chars().collect();
            if let Some(c) = chars.first() {
                ctx.terms.entry(*c).or_default().push((chars, &d.name));
            }
        }
    }
    for v in ctx.terms.values_mut() {
        v.sort_by_key(|(c, _)| std::cmp::Reverse(c.len()));
    }
    for v in &export.vectors {
        *ctx.vectors.entry(&v.fn_).or_default() += 1;
    }
    let mut cards = Vec::new();
    for d in &export.decls {
        let p = &parts[d.name.as_str()];
        let folded: BTreeSet<&str> = p.iter().filter_map(|x| x.via.as_deref()).collect();
        let mut quotes: Vec<Quote> = Vec::new();
        let mut add = |law_id: &str, path: &str, via: Option<&str>| {
            if quotes.iter().any(|q| q.law_id == law_id && q.path == path) {
                return;
            }
            quotes.push(Quote {
                law_id: law_id.to_string(),
                path: path.to_string(),
                text: trees
                    .get(law_id)
                    .and_then(|(_, tree)| tree.chain(path))
                    .and_then(|c| c.last().map(|n| node_text(n)))
                    .filter(|s| !s.is_empty()),
                via: via.map(str::to_string),
            });
        };
        for x in p {
            add(&x.law_id, &x.path, x.via.as_deref());
        }
        for (filler, def) in ctx.defined_by.get(d.name.as_str()).map(Vec::as_slice).unwrap_or_default() {
            if def.role != DefinitionRole::FillIn {
                continue;
            }
            if let Some(p) = ctx.by_name.get(filler).and_then(|f| f.provision.as_ref()) {
                add(&p.instrument.law_id, &p.path(), Some(filler));
            }
        }
        cards.push(Card {
            defined_by: ctx
                .defined_by
                .get(d.name.as_str())
                .map(|v| v.iter().map(|(s, def)| ctx.typed(s, def)).collect())
                .unwrap_or_default(),
            defines: d.defines.iter().map(|def| ctx.typed(&def.name, def)).collect(),
            name: d.name.clone(),
            place: ctx.places[d.name.as_str()].clone(),
            quotes: quotes,
            term: d.term.clone(),
            used_by: used_by
                .get(d.name.as_str())
                .map(|v| v.iter().map(|u| ctx.r(u)).collect())
                .unwrap_or_default(),
            uses: d
                .deps
                .iter()
                .filter(|x| !folded.contains(x.as_str()))
                .filter(
                    |x| ctx
                        .by_name
                        .get(x.as_str())
                        .is_some_and(|x| !x.situation && !x.module.starts_with("Horei")),
                )
                .map(|x| ctx.r(x))
                .collect(),
        });
    }
    let (root, pages) = horei_search::page::cards(cards, horei_search::decls::PAGE_BYTES);
    std::fs::create_dir_all(out.join("page/cards"))?;
    std::fs::write(out.join(horei_search::page::CARDS_ROOT), serde_json::to_vec(&root)?)?;
    std::fs::write(out.join(horei_search::page::CARDS_PAGES), pages)?;
    for (law_id, (law, tree)) in &trees {
        let law_id: &str = law_id;
        let mut outline_terms: BTreeMap<Vec<u32>, Vec<Gloss>> = BTreeMap::new();
        let mut article_glossary: BTreeMap<String, Vec<Gloss>> = BTreeMap::new();
        for d in &export.decls {
            let (Some(term), place) = (&d.term, &ctx.places[d.name.as_str()]) else {
                continue
            };
            if place.law_id != law_id {
                continue;
            }
            let entry = Gloss {
                name: d.name.clone(),
                term: term.clone(),
            };
            match place.steps.iter().position(|s| s.tag == "Article") {
                Some(i) => {
                    if let Some(a) = &place.steps[i].path {
                        article_glossary.entry(a.clone()).or_default().push(entry);
                    }
                },
                None => outline_terms.entry(place.order.clone()).or_default().push(entry),
            }
        }

        fn sorted(mut v: Vec<Gloss>) -> Vec<Gloss> {
            v.sort_by(|a, b| a.term.source.cmp(&b.term.source));
            return v;
        }

        fn claim(terms: &mut BTreeMap<Vec<u32>, Vec<Gloss>>, at: &[u32]) -> Vec<Gloss> {
            let keys: Vec<Vec<u32>> =
                terms
                    .range(at.to_vec()..)
                    .take_while(|(k, _)| k.starts_with(at))
                    .map(|(k, _)| k.clone())
                    .collect();
            return sorted(keys.iter().flat_map(|k| terms.remove(k).unwrap_or_default()).collect());
        }

        fn toc(n: &Json, at: Vec<u32>, terms: &mut BTreeMap<Vec<u32>, Vec<Gloss>>) -> Toc {
            let tag = str_of(n, "tag");
            let label = match node_label(n) {
                l if l.is_empty() => tag.to_string(),
                l => l,
            };
            if tag == "Article" || tag.starts_with("Appdx") {
                return Toc {
                    children: vec![],
                    label: label,
                    path: n.get("path").and_then(|p| p.as_str()).map(str::to_string),
                    status: Some(n.get("status").and_then(|s| s.as_str()).unwrap_or("none").to_string()),
                    tag: tag.to_string(),
                    terms: claim(terms, &at),
                };
            }
            let kids =
                children(n)
                    .iter()
                    .enumerate()
                    .filter(|(_, c)| str_of(c, "tag") != "Paragraph")
                    .map(|(i, c)| toc(c, at.iter().copied().chain([i as u32]).collect(), terms))
                    .collect();
            return Toc {
                children: kids,
                label: label,
                path: None,
                status: None,
                tag: tag.to_string(),
                terms: claim(terms, &at),
            };
        }

        let mut outline: Vec<Toc> =
            children(&law["root"])
                .iter()
                .enumerate()
                .map(|(i, c)| toc(c, vec![i as u32], &mut outline_terms))
                .collect();
        let mut law_terms: Vec<Gloss> = outline_terms.into_values().flatten().collect();
        for n in outline.iter_mut().filter(|n| n.tag == "MainProvision") {
            law_terms.append(&mut n.terms);
        }
        let page = LawPage {
            law_id: law_id.to_string(),
            law_num: str_of(law, "law_num").to_string(),
            revision_id: str_of(law, "revision_id").to_string(),
            terms: sorted(law_terms),
            title: str_of(law, "title").to_string(),
            toc: outline,
        };
        let file = out.join(horei_search::page::law_file(law_id));
        std::fs::create_dir_all(file.parent().expect("under page/law"))?;
        std::fs::write(&file, serde_json::to_vec(&page)?)?;
        let first = search.law(law_id).map(|s| s.first).unwrap_or(0);
        let mut units = Vec::new();
        let mut todo: Vec<&Json> = vec![&law["root"]];
        while let Some(n) = todo.pop() {
            match n.get("path").and_then(|p| p.as_str()) {
                Some(p) if !p.contains('/') => units.push((p, n)),
                _ => todo.extend(children(n)),
            }
        }
        for (article, n) in units {
            let mut edges: Vec<(String, EdgesPage)> = Vec::new();
            let root = element(&ctx, law_id, n, &trees, &mut edges);
            let page = ArticlePage {
                crumbs: tree.chain(article).map(|c| c.iter().map(|n| step(n)).collect()).unwrap_or_default(),
                glossary: sorted(article_glossary.remove(article).unwrap_or_default()),
                law_id: law_id.to_string(),
                law_num: str_of(law, "law_num").to_string(),
                root: root,
                search: horei_search::tree::range(&law["root"], first, article).unwrap_or((first, first)),
                title: str_of(law, "title").to_string(),
            };
            let file = out.join(horei_search::page::article_file(law_id, article));
            std::fs::create_dir_all(file.parent().expect("under page/law"))?;
            std::fs::write(
                &file,
                serde_json::to_vec(&page)?,
            ).with_context(|| format!("writing {}", file.display()))?;
            for (path, e) in edges {
                let file = out.join(horei_search::page::edges_file(law_id, &path));
                std::fs::create_dir_all(file.parent().expect("under page/edges"))?;
                std::fs::write(&file, serde_json::to_vec(&e)?)?;
            }
        }
    }
    return Ok(());
}
