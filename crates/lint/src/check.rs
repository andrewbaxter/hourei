#[cfg(test)]
mod tests {
    use super::*;

    #[test]
    fn allow_lines_need_a_reason() {
        let a =
            allowances(
                "-- lint: allow coverage 52_61_6/2 the authority's own registration duty\n-- lint: allow reference 1/1\n",
            );
        assert_eq!(a[0].0, "coverage");
        assert_eq!(a[0].1, "52_61_6/2");
        assert!(!a[0].2.is_empty());
        assert_eq!(a[1].2, "");
    }

    #[test]
    fn party_mentions() {
        assert!(party_mention("内閣総理大臣は、当該電子決済等代行業者に対し、…命ずることができる。", "電子決済等代行業者"));
        assert!(party_mention("電子決済等代行業者が次の各号のいずれかに該当することとなつたときは", "電子決済等代行業者"));
        assert!(!party_mention("所属銀行が定める", "銀行"));
        assert!(!party_mention("電子決済等代行業者という。", "電子決済等代行業者"));
        assert!(!party_mention("銀行の業務", "銀行"));
    }

    #[test]
    fn references_in_text_become_links() {
        let dir = std::env::var("HOREI_FIXTURE_SNAPSHOTS").unwrap_or_else(|_| {
            return concat!(env!("CARGO_MANIFEST_DIR"), "/../../lean/Fixture/snapshots").to_string();
        });
        let xml = std::fs::read_to_string(format!("{dir}/FIXTURE0002_20200401_000000000000000.xml")).unwrap();
        let (mut file, _, _) = horei_site::law_file(&xml, &Export::default()).unwrap();
        link_references(&mut file, &Export::default());
        let mut todo = vec![&file.root];
        let mut found = None;
        while let Some(n) = todo.pop() {
            if n.path.as_deref() == Some("3/1") {
                found = Some(n);
            }
            todo.extend(n.children.iter());
        }
        let links = &found.unwrap().links;
        assert_eq!(links.len(), 1);
        assert_eq!(
            (links[0].law_id.as_str(), links[0].path.as_str(), links[0].start, links[0].len),
            ("FIXTURE0002", "2", 0, 3)
        );
    }

    #[test]
    fn short_names() {
        assert_eq!(short("«銀行法».«電子決済等代行業者»"), "電子決済等代行業者");
        assert_eq!(short("Horei.Date.rollForward"), "rollForward");
    }
}

use {
    crate::{
        parse::{
            Coord,
            Modality,
            ParenKind,
            Role,
            Time,
            self,
        },
        refs::{
            Context,
            Ref,
            self,
        },
    },
    horei_api::{
        Decl,
        DeclExport,
        Export,
        Ty,
    },
    horei_site::generate::{
        LawFile,
        Node,
    },
    serde::Serialize,
    serde_json::Value,
    std::collections::{
        BTreeMap,
        BTreeSet,
    },
};

fn allowances(source: &str) -> Vec<(String, String, String)> {
    return source.lines().filter_map(|l| {
        let rest = l.trim().strip_prefix("--")?.trim().strip_prefix("lint:")?.trim();
        let rest = rest.strip_prefix("allow")?.trim();
        let mut parts = rest.splitn(3, char::is_whitespace);
        let check = parts.next()?.to_owned();
        let provision = parts.next()?.to_owned();
        let reason = parts.next().unwrap_or("").trim().to_owned();
        return Some((check, provision, reason));
    }).collect();
}

fn body_key(params: &[horei_api::Param], ret: &Ty, body: &horei_api::Expr) -> u64 {
    use std::hash::{
        Hash,
        Hasher,
    };

    let names: BTreeMap<String, String> =
        params.iter().enumerate().map(|(i, p)| (p.name.clone(), format!("#{i}"))).collect();
    let mut b = serde_json::to_value(body).unwrap_or(Value::Null);
    let mut stack: Vec<&mut Value> = vec![&mut b];
    while let Some(v) = stack.pop() {
        match v {
            Value::Object(m) => {
                if let Some(Value::Object(var)) = m.get_mut("var") {
                    if let Some(Value::String(n)) = var.get_mut("name") {
                        if let Some(r) = names.get(n.as_str()) {
                            *n = r.clone();
                        }
                    }
                }
                stack.extend(m.values_mut());
            },
            Value::Array(xs) => stack.extend(xs.iter_mut()),
            _ => { },
        }
    }
    let normalized = serde_json::json!({
        "params": params.iter().map(|p| serde_json::to_value(&p.ty).unwrap_or(Value::Null)).collect::< Vec < _ >>(),
        "ret": serde_json:: to_value(ret).unwrap_or(Value::Null),
        "body": b,
    });
    let mut h = std::collections::hash_map::DefaultHasher::new();
    normalized.to_string().hash(&mut h);
    return h.finish();
}

pub fn check(export: &Export, law: &LawIndex<'_>, module: &str, source: &str) -> Outcome {
    let mine: Vec<&DeclExport> = export.decls.iter().filter(|d| d.module == module).collect();
    let cited: Vec<(&DeclExport, String)> = mine.iter().filter_map(|d| match rule_path(export, d) {
        Some((l, p)) if l == law.law_id => Some((*d, p)),
        _ => None,
    }).collect();
    let in_law = |d: &DeclExport, root: &str| {
        return rule_path(export, d).is_some_and(|(l, p)| l == law.law_id && within(&p, root));
    };
    let mut elements: BTreeSet<String> = BTreeSet::new();
    for (_, p) in &cited {
        let parts: Vec<&str> = p.split('/').collect();
        for k in 2 ..= parts.len() {
            elements.insert(parts[..k].join("/"));
        }
    }
    let users = |e: &str| -> Vec<&str> {
        return export.decls.iter().filter(|d| in_law(d, e)).map(|d| d.name.as_str()).collect();
    };
    let defined_articles: Vec<(String, String)> = mine.iter().flat_map(|d| d.defines.iter()).filter_map(|t| {
        return export.decl(&t.name).and_then(path_of);
    }).map(|(l, p)| (l, p.split('/').next().unwrap_or("").to_owned())).collect();
    let mut findings = Vec::new();
    let mut add = |check: &'static str, provision: &str, message: String| {
        findings.push(Finding {
            check: check,
            provision: provision.to_owned(),
            message: message,
        })
    };
    let mut articles: BTreeSet<String> =
        cited.iter().map(|(_, p)| p.split('/').next().unwrap_or("").to_owned()).collect();
    if let Some(own) = module.rsplit('.').next().and_then(|m| m.strip_prefix("Art")) {
        if module.contains(&format!("L{}.", law.law_id)) && law.nodes.contains_key(own) {
            articles.insert(own.to_owned());
        }
    }
    let own_article =
        module
            .rsplit('.')
            .next()
            .and_then(|m| m.strip_prefix("Art"))
            .filter(|a| module.contains(&format!("L{}.", law.law_id)) && law.nodes.contains_key(*a))
            .map(str::to_owned);
    for article in articles.iter().filter(|a| own_article.as_ref().is_none_or(|o| o == *a)) {
        let Some(node) = law.nodes.get(article) else {
            continue
        };
        let mut todo: Vec<&Node> = node.children.iter().collect();
        while let Some(n) = todo.pop() {
            todo.extend(n.children.iter());
            let Some(p) = &n.path else {
                continue
            };
            let text = n.text.trim();
            if text.is_empty() || text == "削除" {
                continue;
            }
            let parent_turns_on_items =
                p.rsplit_once('/').and_then(|(parent, _)| law.nodes.get(parent)).is_some_and(|parent| {
                    return parent.text.contains("各号のいずれか") || parent.text.contains("各号に該当") ||
                        parent.text.contains("各号に掲げる場合") ||
                        parent.text.contains("当該各号に定める");
                });
            let needed = n.tag == "Paragraph" || (n.tag == "Item" && parent_turns_on_items);
            if needed && !export.decls.iter().any(|d| in_law(d, p)) {
                add(
                    "coverage",
                    p,
                    format!(
                        "{p} is not cited by any declaration. Encode it; leaving a part out because it is procedural or an authority's duty is not allowed."
                    ),
                );
            }
        }
    }
    for e in &elements {
        let Some(node) = law.nodes.get(e) else {
            continue
        };
        let here_users = users(e);
        if here_users.is_empty() {
            continue;
        }
        let reach = closure(export, here_users.iter().copied());
        let mut seen = BTreeSet::new();
        let applies_here = here_users.iter().any(|n| export.decl(n).is_some_and(|d| d.applies.is_some()));
        for r in law.references(e).into_iter().filter(|_| !applies_here) {
            let (Some(target_law), Some(target)) = (&r.law_id, &r.path) else {
                continue
            };
            if !r.depends() {
                continue;
            }
            if target_law == &law.law_id && (within(e, target) || within(target, e)) {
                continue;
            }
            if !seen.insert((target_law.clone(), target.clone())) {
                continue;
            }
            let ordinance = law.law_id.contains("CO") || law.law_id.contains('M');
            if target_law != &law.law_id && node.text.find(r.text.as_str()).is_some_and(|i| {
                let after = &node.text[i + r.text.len()..];
                return after.chars().take(40).collect::<String>().contains("で定める") ||
                    (ordinance && after.starts_with("の規定により"));
            }) {
                continue;
            }
            if defined_articles
                .iter()
                .any(|(l, a)| l == target_law && target.split('/').next() == Some(a.as_str())) {
                continue;
            }
            if node.text.find(r.text.as_str()).is_some_and(|i| {
                let after = &node.text[i + r.text.len()..];
                return after.starts_with("に掲げる事項") || after.starts_with("各号に掲げる事項");
            }) {
                continue;
            }
            if node.text.find(r.text.as_str()).is_some_and(|i| {
                let after: String = node.text[i + r.text.len()..].chars().take(30).collect();
                let after: String = after.split(['、', '。']).next().unwrap_or("").to_string();
                return (after.starts_with("の規定による") || after.starts_with("の規定により") || after.starts_with("による") ||
                    after.starts_with("に規定する") ||
                    after.starts_with("の")) &&
                    [
                        "申請書",
                        "指定",
                        "認可",
                        "許可",
                        "登録",
                        "取消",
                        "取り消",
                        "命令",
                        "命じ",
                        "処分",
                        "承認",
                        "認定",
                        "免許",
                        "届出",
                        "受理",
                        "縦覧",
                        "報告書",
                        "公告",
                        "通知",
                        "求め",
                        "検査",
                        "質問",
                        "提出",
                    ]
                        .iter()
                        .any(|w| after.contains(w));
            }) {
                continue;
            }
            if node.text.find(r.text.as_str()).is_some_and(|i| {
                return node.text[i + r.text.len()..].split('。').next().unwrap_or("").contains("適用しない") ||
                    node.text[i + r.text.len()..].starts_with("の規定にかかわらず");
            }) {
                continue;
            }
            let last = r.through.clone();
            let targets: Vec<&str> = export.decls.iter().filter(|d| {
                return rule_path(export, d).is_some_and(|(l, p)| {
                    return &l == target_law &&
                        (within(&p, target) || last.as_deref().is_some_and(|t| within(&p, t)));
                });
            }).map(|d| d.name.as_str()).collect();
            let via_application = reach.iter().any(|n| {
                return export.decl(n).and_then(|d| d.applies.as_ref()).is_some_and(|a| {
                    return &a.law_id == target_law && (within(&a.path, target) || within(target, &a.path));
                });
            });
            if targets.is_empty() || via_application || targets.iter().any(|t| reach.contains(t)) {
                continue;
            }
            add(
                "reference",
                e,
                format!(
                    "{e} refers to 「{}」 ({target}), which is encoded as {}, but no declaration citing {e} uses them. Call the existing definitions instead of restating them as inputs.",
                    r.text,
                    names(&targets)
                ),
            );
        }
        if node.tag != "Paragraph" && node.tag != "Item" {
            continue;
        }
        let parent_text = if node.tag == "Item" {
            e.rsplit_once('/').and_then(|(p, _)| law.nodes.get(p)).map(|p| p.text.clone()).unwrap_or_default()
        } else {
            String::new()
        };
        let duty_subjects: BTreeSet<String> =
            parse::sentences(&node.text)
                .into_iter()
                .chain(parse::sentences(&parent_text))
                .collect::<Vec<_>>()
                .iter()
                .filter(|s| s.modality.is_some_and(|m| m.is_duty()))
                .filter_map(|s| s.subject.as_ref())
                .flat_map(leaves)
                .collect();
        let mut terms: BTreeMap<&str, Vec<&str>> = BTreeMap::new();
        for d in &export.decls {
            let Some(t) = d.term.as_ref().filter(|t| t.context.is_none()) else {
                continue
            };
            if rule_path(export, d).is_none() || !function(d).is_some_and(|(_, ret, _)| is_truth(ret)) ||
                in_law(d, e) {
                continue;
            }
            terms.entry(t.source.as_str()).or_default().push(d.name.as_str());
        }
        for (term, defs) in &terms {
            let person = ["者", "人", "銀行", "会社", "法人", "組合", "機関", "団体"].iter().any(|w| term.ends_with(w));
            let article = e.split('/').next().unwrap_or(e);
            let role = || export.decls.iter().any(|d| {
                return in_law(d, article) && function(d).is_some_and(|(params, _, _)| {
                    return params.iter().any(|p| {
                        return p.name == *term && matches!(&p.ty, Ty::Named { name, .. } if name == "Horei.Ref");
                    });
                });
            });
            let own = || export.decls.iter().any(|d| {
                return (short(&d.name) == *term || d.term.as_ref().is_some_and(|t| t.source == *term)) &&
                    in_law(d, article);
            });
            let ordinary = ["第三者", "当事者", "役員", "関係者", "利害関係人"].contains(term);
            if !person || ordinary || duty_subjects.contains(*term) || !party_mention(&node.text, term) || own() ||
                role() {
                continue;
            }
            if node.tag == "Item" && parent_text.contains(*term) {
                continue;
            }
            let prospective = node.text.match_indices(*term).all(|(i, _)| {
                let after: String = node.text[i + term.len()..].chars().take(14).collect();
                return after.contains("ようとする") || after.contains("こととなる");
            });
            if prospective {
                continue;
            }
            if defs.iter().any(|d| reach.contains(d)) || reach.iter().any(|r| short(r).ends_with(*term)) {
                continue;
            }
            add(
                "party",
                e,
                format!(
                    "{e} names a 「{term}」 (defined by {}), but no declaration citing {e} uses that definition. Check the person's status with it rather than assuming it or asking it as a separate input.",
                    names(defs)
                ),
            );
        }
        for s in parse::sentences(&node.text) {
            if s.role == Role::Proviso {
                continue;
            }
            let Some(m) = s.modality else {
                continue
            };
            if !m.is_duty() || s.text.contains("解してはならない") {
                continue;
            }
            let duties: Vec<&str> = here_users.iter().copied().filter(|n| {
                return export.decl(n).and_then(function).is_some_and(|(_, ret, _)| {
                    matches!(
                        ret,
                        Ty::Option { elem }
                        if matches !(
                            &**elem,
                            Ty::Named { name, .. }
                            if name.ends_with("Deadline") || name == "Horei.Duty"
                        )
                    )
                });
            }).collect();
            let requirement = s.text.trim_end_matches('。').ends_with("ものでなければならない");
            if matches!(m, Modality::Duty | Modality::Effort) && duties.is_empty() && !requirement {
                add(
                    "duty-form",
                    e,
                    format!(
                        "{e} states a duty (「…{}」) but no declaration citing it returns `Option Deadline` (or `Option (Duty …)`); encode the duty as one, and whether it was met as a separate `Prop`.",
                        tail(&s.predicate)
                    ),
                );
            }
            if let Some(subject) = &s.subject {
                let obligors = leaves(subject);
                let persons = obligors.iter().filter(|o| {
                    return !(o.starts_with('第') || o.starts_with("法第") || o.starts_with("同") ||
                        o.contains("の規定により"));
                }).count();
                let parametric = duties.iter().any(|n| {
                    return export.decl(n).and_then(function).is_some_and(|(params, _, _)| {
                        return params
                            .iter()
                            .any(|p| matches!(&p.ty, Ty::Named { name, .. } if name == "Horei.Ref"));
                    });
                });
                if matches!(subject, Coord::All(_)) && persons > 1 && duties.len() < obligors.len() && !parametric {
                    add(
                        "obligors",
                        e,
                        format!(
                            "{e} puts the duty on each of {}; encode a duty for each (or one taking which of them as an input), so one's performance does not discharge the other's.",
                            obligors.iter().map(|o| format!("「{o}」")).collect::<Vec<_>>().join(" and ")
                        ),
                    );
                }
                for o in obligors.iter().filter(|o| !["役員", "当事者", "第三者"].contains(&o.as_str())) {
                    let defs: Vec<&str> = export.decls.iter().filter(|d| {
                        return rule_path(export, d).is_some() &&
                            (short(&d.name) == o ||
                                d.term.as_ref().is_some_and(|t| &t.source == o && t.context.is_none())) &&
                            function(d).is_some_and(|(_, ret, _)| is_truth(ret));
                    }).map(|d| d.name.as_str()).collect();
                    if defs.is_empty() || defs.iter().any(|d| reach.contains(d)) {
                        continue;
                    }
                    add(
                        "subject",
                        e,
                        format!(
                            "the duty in {e} falls on 「{o}」, defined by {}, but no declaration citing {e} uses that definition, so the duty is not limited to a 「{o}」. Take the person and check the definition.",
                            names(&defs)
                        ),
                    );
                }
            }
            let filing = ["届け出", "提出", "申請", "報告"].iter().any(|v| s.predicate.contains(v));
            let authority = ["内閣総理大臣", "大臣", "長官", "知事", "行政庁"].iter().any(|a| s.text.contains(&format!("{a}に")));
            let days = s.times.iter().any(|t| matches!(t, Time::Within { unit, .. } if unit == "日"));
            if filing && authority && days && !duties.is_empty() {
                let rolls =
                    closure(export, duties.iter().copied())
                        .iter()
                        .any(|n| n.contains("rollForward") || n.contains("withinRolled")) ||
                        closure(export, duties.iter().copied()).into_iter().chain(duties.iter().copied()).any(|n| {
                            return export.decl(n).and_then(|d| d.ir.as_ref()).is_some_and(|ir| {
                                return {
                                    let j = serde_json::to_string(ir).unwrap_or_default();
                                    j.contains("rollForward") || j.contains("withinRolled")
                                };
                            });
                        });
                if !rolls {
                    add(
                        "holiday",
                        e,
                        format!(
                            "{e} is a filing with an authority within a number of days; under 行政機関の休日に関する法律 第二条 its last day moves off the authority's holidays. Use `Date.rollForward` with the holidays as an input."
                        ),
                    );
                }
            }
        }
    }
    let fields_all = law.fields_cache.get_or_init(|| {
        let mut m: FieldOwners = std::collections::HashMap::new();
        for d in &export.decls {
            if let Some(Decl::Structure { fields, .. }) = &d.ir {
                let inherited: BTreeSet<&str> =
                    d.parents.iter().filter_map(|p| match export.decl(p).and_then(|x| x.ir.as_ref()) {
                        Some(Decl::Structure { fields, .. }) => Some(fields.iter().map(|f| f.name.as_str())),
                        _ => None,
                    }).flatten().collect();
                for f in fields.iter().filter(|f| !inherited.contains(f.name.as_str())) {
                    m
                        .entry((f.name.clone(), serde_json::to_string(&f.ty).unwrap_or_default()))
                        .or_default()
                        .push((d.name.clone(), d.module.clone()));
                }
            }
        }
        return m;
    });
    let fields_elsewhere = |key: &(String, String)| -> Option<String> {
        return fields_all.get(key)?.iter().rev().find(|(_, m)| m != module).map(|(n, _)| n.clone());
    };
    let functions_all = law.functions_cache.get_or_init(|| {
        let mut m: std::collections::HashMap<u64, Vec<(String, String)>> = std::collections::HashMap::new();
        for d in export.decls.iter().filter(|d| {
            return d.applies.is_none() && rule_path(export, d).is_some_and(|(l, _)| l == law.law_id);
        }) {
            if let Some((p, r, b)) = function(d) {
                m.entry(body_key(p, r, b)).or_default().push((d.name.clone(), d.module.clone()));
            }
        }
        return m;
    });
    let functions_get = |params: &[horei_api::Param], ret: &Ty, body: &horei_api::Expr| -> Option<String> {
        return functions_all
            .get(&body_key(params, ret, body))?
            .iter()
            .rev()
            .find(|(_, m)| m != module)
            .map(|(n, _)| n.clone());
    };
    let at = |d: &DeclExport| path_of(d).map(|(_, p)| p).unwrap_or_else(|| module.to_owned());
    let is_situation =
        |ty: &Ty| matches!(ty, Ty::Named { name, .. } if export.decl(name).is_some_and(|x| x.situation));
    for d in mine.iter().filter(|d| !d.situation) {
        let tys: Vec<(&str, &Ty)> = match &d.ir {
            Some(Decl::Structure { fields, .. }) => fields.iter().map(|f| (f.name.as_str(), &f.ty)).collect(),
            Some(Decl::Enum { ctors, .. }) => ctors
                .iter()
                .flat_map(|c| c.fields.iter().map(|p| (p.name.as_str(), &p.ty)))
                .collect(),
            _ => continue,
        };
        for (field, ty) in tys {
            if let Some(p) = reaches_person(export, ty, false) {
                add(
                    "embedded-person",
                    &at(d),
                    format!(
                        "«{field}» of «{}» holds {p}, a person, as a value; a person is an entity: refer to them with `Ref` and state what is known of them as facts of a situation.",
                        short(&d.name)
                    ),
                );
            }
        }
    }
    for d in mine.iter() {
        let Some(Decl::Enum { ctors, .. }) = &d.ir else {
            continue
        };
        for c in ctors {
            for p in c.fields.iter().filter(|p| matches!(p.ty, Ty::Bool)) {
                add(
                    "ctor-judgement",
                    &at(d),
                    format!(
                        "constructor «{}» of «{}» carries «{}» : Bool; a constructor argument cannot carry a span, so a judgement there is legal content hidden in plumbing. A constructor carries only identity data (which officer, which company); state the condition as a fact of the entity (or event) with its own span.",
                        short(&c.name),
                        short(&d.name),
                        p.name
                    ),
                );
            }
        }
    }
    for d in mine.iter() {
        let Some((params, _, _)) = function(d) else {
            continue
        };
        for p in params.iter().filter(|p| is_truth(&p.ty)) {
            add(
                "param-judgement",
                &at(d),
                format!(
                    "«{}» takes «{}» : {}, a judgement its caller supplies; the text decides it, so compute it here from the facts (a situation and the entities), or ask it as a spanned fact of an entity in the situation.",
                    short(&d.name),
                    p.name,
                    if matches!(p.ty, Ty::Prop) {
                        "Prop"
                    } else {
                        "Bool"
                    }
                ),
            );
        }
    }
    for d in mine.iter() {
        let Some((params, _, _)) = function(d) else {
            continue
        };
        let mut kinds: Vec<&str> = Vec::new();
        for p in params.iter() {
            if let Ty::Named { name, .. } = &p.ty {
                if export.decl(name).is_some_and(|x| x.situation) && !kinds.contains(&name.as_str()) {
                    kinds.push(name);
                }
            }
        }
        let ancestors = |k: &str| -> Vec<String> {
            let mut out: Vec<String> = Vec::new();
            let mut todo: Vec<String> = vec![k.to_string()];
            while let Some(n) = todo.pop() {
                for p in export.decl(&n).map(|x| x.parents.clone()).unwrap_or_default() {
                    if !out.contains(&p) {
                        out.push(p.clone());
                        todo.push(p);
                    }
                }
            }
            return out;
        };
        let anc: Vec<Vec<String>> = kinds.iter().map(|k| ancestors(k)).collect();
        let kinds: Vec<&str> =
            kinds
                .iter()
                .enumerate()
                .filter(|(i, k)| !anc.iter().enumerate().any(|(j, a)| j != *i && a.iter().any(|x| x == *k)))
                .map(|(_, k)| *k)
                .collect();
        if kinds.len() > 1 {
            add(
                "many-situations",
                &at(d),
                format!(
                    "«{}» takes {} different situations ({}); a provision reads one situation, so declare one that `extends` these (rename any clashing fields at their source) and take that.",
                    short(&d.name),
                    kinds.len(),
                    kinds.iter().map(|k| format!("«{}»", short(k))).collect::<Vec<_>>().join(", ")
                ),
            );
        }
    }
    for d in mine.iter().filter(|d| d.situation) {
        let Some(Decl::Structure { fields, .. }) = &d.ir else {
            continue
        };
        for f in fields {
            let name = short(&f.name);
            match &f.ty {
                Ty::Fn { params, ret } => {
                    let people = params.iter().filter(|p| {
                        let Ty::Named { name, args } = p else {
                            return false;
                        };
                        return name == "Horei.Ref" &&
                            matches!(
                                args.first(),
                                Some(Ty::Named { name: k, .. }) if export.decl(k).is_some_and(|x| x.party)
                            );
                    }).count();
                    if let Some(p) = reaches_person(export, ret, params.len() == 1 && people == 1) {
                        add(
                            "embedded-person",
                            &at(d),
                            format!(
                                "fact «{name}» of «{}» holds {p}, a person, inside its value; a person is an entity: give the fact `Ref` to them and state what is known of them as facts of that `Ref`.",
                                short(&d.name)
                            ),
                        );
                    }
                },
                ty if is_situation(ty) => { },
                Ty::List { elem } if matches!(&**elem, Ty::Named { name, .. } if name == "Horei.Ref") => { },
                _ => add(
                    "situation-only-facts",
                    &at(d),
                    format!(
                        "field «{name}» of the situation «{}» is not a fact of any entity; a fact takes the entities it is about (`Ref K → …`), and a value about no one is a parameter of the rule.",
                        short(&d.name)
                    ),
                ),
            }
        }
    }
    for d in &mine {
        let Some((params, _, _)) = function(d) else {
            continue
        };
        if !params.iter().any(|p| is_situation(&p.ty)) {
            continue;
        }
        for p in params.iter().filter(|p| !is_situation(&p.ty)) {
            if let Some(person) = reaches_person(export, &p.ty, false) {
                add(
                    "situation-only-facts",
                    &at(d),
                    format!(
                        "«{}» takes the situation and also «{}», a value holding {person}, a person; take the person as `Ref` and the facts about them from the situation.",
                        short(&d.name),
                        p.name
                    ),
                );
            }
        }
    }
    for d in &mine {
        match &d.ir {
            Some(Decl::Structure { fields, .. }) => {
                let inherited: BTreeSet<&str> =
                    d.parents.iter().filter_map(|p| match export.decl(p).and_then(|x| x.ir.as_ref()) {
                        Some(Decl::Structure { fields, .. }) => Some(fields.iter().map(|f| f.name.as_str())),
                        _ => None,
                    }).flatten().collect();
                for f in fields.iter().filter(|f| !inherited.contains(f.name.as_str())) {
                    let name = short(&f.name);
                    let result = match &f.ty {
                        Ty::Fn { ret, .. } => &**ret,
                        ty => ty,
                    };
                    let truth = !matches!(f.ty, Ty::Fn { .. }) || matches!(result, Ty::Bool | Ty::Prop);
                    let defs: Vec<&str> = if !truth {
                        Vec::new()
                    } else {
                        export
                            .decls
                            .iter()
                            .filter(|x| x.module != module && x.provision.is_some() && short(&x.name) == name)
                            .filter(|x| {
                                return function(x).is_some_and(|(_, ret, body)| {
                                    return is_truth(ret) &&
                                        !matches!(
                                            body.unshared(),
                                            horei_api::Expr::Proj { field, .. }
                                            if short(field) == name
                                        );
                                });
                            })
                            .map(|x| x.name.as_str())
                            .collect()
                    };
                    if !defs.is_empty() {
                        add(
                            "field-is-defined",
                            &at(d),
                            format!(
                                "field «{name}» of «{}» asks for what {} decides; call the definition instead of asking for it.",
                                short(&d.name),
                                names(&defs)
                            ),
                        );
                    }
                    let plain = !matches!(&f.ty, Ty::Named { .. }) && !matches!(&f.ty, Ty::Option { elem } | Ty:: List {
                        elem
                    } if matches !(&**elem, Ty::Named { .. }));
                    let key = (f.name.clone(), serde_json::to_string(&f.ty).unwrap_or_default());
                    if let Some(other) = fields_elsewhere(&key).filter(|_| plain) {
                        add(
                            "duplicate-field",
                            &at(d),
                            format!(
                                "field «{name}» of «{}» is already a field of «{}»; take that structure as a field or parameter instead of asking the same question twice.",
                                short(&d.name),
                                short(&other)
                            ),
                        );
                    }
                }
            },
            Some(Decl::Function { params, ret, body }) if d.provision.is_some() => {
                if let Some(other) = functions_get(params, ret, body).filter(|_| {
                    let json = serde_json::to_string(body).unwrap_or_default();
                    let tiny = json.len() < 160 || json.starts_with("{\"call\":");
                    return !params.is_empty() && d.applies.is_none() && !tiny;
                }) {
                    add(
                        "duplicate-definition",
                        &at(d),
                        format!("«{}» is the same definition as «{}»; use that one.", short(&d.name), short(&other)),
                    );
                }
                if is_truth(ret) {
                    let vars: BTreeSet<&str> = params.iter().map(|p| p.name.as_str()).collect();
                    let body = serde_json::to_value(body).unwrap_or(Value::Null);
                    if !vars.is_empty() && !mentions_var(&body, &vars) {
                        add(
                            "constant",
                            &at(d),
                            format!(
                                "«{}» ignores its inputs, so it holds (or the duty arises) in every situation; make it depend on the facts the text names.",
                                short(&d.name)
                            ),
                        );
                    } else if vars.is_empty() && is_truth(ret) &&
                        matches!(body, Value:: Object(ref m) if m.contains_key("boolLit")) {
                        add(
                            "constant",
                            &at(d),
                            format!(
                                "«{}» is a constant; if the text limits when it applies (a paragraph, a kind of disposition), take those facts.",
                                short(&d.name)
                            ),
                        );
                    }
                }
            },
            _ => { },
        }
    }
    let spans_of = |t: &horei_api::Term| -> Vec<String> {
        return if t.spans.is_empty() {
            vec![t.source.clone()]
        } else {
            t.spans.clone()
        };
    };
    let in_order = |text: &str, spans: &[String]| -> bool {
        let mut from = 0;
        for (k, s) in spans.iter().enumerate() {
            let Some(i) = text[from..].find(s.as_str()) else {
                return false;
            };
            let gap = &text[from .. from + i];
            let coordinated =
                gap.chars().all(char::is_whitespace) ||
                    ["又は", "若しくは", "及び", "並びに", "とともに", "かつ"].iter().any(|c| gap.contains(c)) ||
                    (gap.contains('、') && (gap.chars().count() <= 20 || !{
                        let cs: Vec<char> = gap.replace("から", "").replace("まで", "").chars().collect();
                        let numeral = |c: char| "〇一二三四五六七八九十百千条項号".contains(c);
                        cs.iter().enumerate().any(|(i, &c)| {
                            if !('ぁ' ..= 'ゖ').contains(&c) {
                                return false;
                            }
                            let inside =
                                c == 'の' && i > 0 && numeral(cs[i - 1]) &&
                                    cs.get(i + 1).is_some_and(|&n| numeral(n));
                            return !inside;
                        })
                    }));
            if k > 0 && !coordinated {
                return false;
            }
            from += i + s.len();
        }
        return true;
    };
    let provision_text = |law_id: &str, path: &str| -> Option<String> {
        if law_id != law.law_id {
            return law.others.get(law_id)?.get(path).cloned();
        }
        let node = law.nodes.get(path)?;
        let mut out = String::new();
        let mut parent = path;
        while let Some((up, _)) = parent.rsplit_once('/') {
            parent = up;
            if let Some(n) = law.nodes.get(parent) {
                out.push_str(&n.text.lines().map(str::trim).collect::<String>());
                out.push('\n');
            }
        }
        let mut todo = vec![*node];
        while let Some(n) = todo.pop() {
            out.push_str(&n.text.lines().map(str::trim).collect::<String>());
            out.push('\n');
            todo.extend(n.children.iter().rev());
        }
        return Some(out);
    };
    let read_applied = |a: &horei_api::Application| -> Option<String> {
        let applied = provision_text(&a.law_id, &a.path)?;
        if a.readings.is_empty() {
            return Some(applied);
        }
        let mut read = String::new();
        let mut rest = applied.as_str();
        while let Some(c) = rest.chars().next() {
            let hit =
                a
                    .readings
                    .iter()
                    .filter(|(from, _)| !from.is_empty() && rest.starts_with(from.as_str()))
                    .max_by_key(|(from, _)| from.len());
            match hit {
                Some((from, to)) => {
                    let after = &rest[from.len()..];
                    read.push_str(if after.starts_with('者') {
                        from
                    } else {
                        to
                    });
                    rest = after;
                },
                None => {
                    read.push(c);
                    rest = &rest[c.len_utf8()..];
                },
            }
        }
        return Some(read);
    };
    let term_text = |d: &DeclExport| -> Option<String> {
        let (l, p) = path_of(d)?;
        let mut text = provision_text(&l, &p)?;
        if let Some(a) = &d.applies {
            text.push_str(&read_applied(a)?);
        }
        return Some(text);
    };
    let locate = |text: &str, t: &horei_api::Term| -> Result<Option<usize>, String> {
        let spans = spans_of(t);
        let s = spans[0].as_str();
        let Some(c) = &t.context else {
            return Ok(if text.matches(s).count() == 1 {
                text.find(s)
            } else {
                None
            });
        };
        if !text.contains(c.as_str()) {
            return Err(format!("its `context \"{c}\"` is not in the text"));
        }
        if text.matches(c.as_str()).count() > 1 {
            return Err(format!("its `context \"{c}\"` occurs more than once in the text"));
        }
        if c.matches(s).count() != 1 {
            return Err(format!("its `context \"{c}\"` does not contain the span 「{s}」 exactly once"));
        }
        return Ok(Some(text.find(c.as_str()).unwrap() + c.find(s).unwrap()));
    };
    let locate_all = |text: &str, t: &horei_api::Term| -> Option<Vec<(usize, usize)>> {
        let spans = spans_of(t);
        let first = locate(text, t).ok().flatten()?;
        let mut out = vec![(first, first + spans[0].len())];
        for s in &spans[1..] {
            let from = out.last().unwrap().1;
            let i = from + text[from..].find(s.as_str())?;
            out.push((i, i + s.len()));
        }
        return Some(out);
    };
    for d in &mine {
        let (Some(term), Some((l, p))) = (&d.term, path_of(d)) else {
            continue
        };
        if term.status == horei_api::TermStatus::External {
            continue;
        }
        let Some(own) = provision_text(&l, &p) else {
            continue
        };
        if let Some(a) = &d.applies {
            let applied = provision_text(&a.law_id, &a.path);
            for (from, to) in a.readings.iter().filter(|(f, t)| {
                return !own.contains(t.as_str()) || applied.as_ref().is_some_and(|x| !x.contains(f.as_str()));
            }) {
                add(
                    "term-text",
                    &p,
                    format!(
                        "the reading 「{from}」→「{to}」 of «{}» does not fit: 「{to}」 must be wording of {p} (a stated 読み替え, or what the 準用 applies the provision to) and 「{from}」 wording of the applied provision.",
                        short(&d.name)
                    ),
                );
            }
        }
        let Some(text) = term_text(d) else {
            continue
        };
        if let Err(e) = locate(&text, term) {
            add(
                "term-text",
                &p,
                format!(
                    "the term 「{}」 of «{}»: {e}. `context` locates which occurrence of the span is meant: copy the surrounding wording, unique in the provision, that contains the span once.",
                    term.source,
                    short(&d.name)
                ),
            );
        }
        let name = short(&d.name);
        let bare = name.rsplit_once('_').map_or(name, |(_, n)| n);
        if (["その他", "これら以外", "以外の"].iter().any(|w| bare.starts_with(w)) ||
            ["該当しない", "いずれにも該当しない", "なし"].contains(&bare)) &&
            !spans_of(term).iter().any(|s| ["その他", "以外", "ほか"].iter().any(|w| s.contains(w))) {
            add(
                "catch-all",
                &p,
                format!(
                    "«{name}» is a catch-all but its span 「{}」 has no 「その他」「以外」 wording; a catch-all exists only where the text says 「その他…」 (span those words). For a closed 「次に掲げる…」 list, ask whether the case is one of them (a fact spanning 「次に掲げる…」) and which one only behind it; never a constructor or `none` for \"none of these\".",
                    spans_of(term).join("…")
                ),
            );
        }
        if bare.ends_with("義務を満たす") {
            add(
                "duty-met-span",
                &p,
                format!(
                    "«{name}» checks whether a duty is met but has the term 「{}」; a duty-met check is a function of the duty, not wording of the text: drop its term (the duty's own declaration carries the span).",
                    spans_of(term).join("…")
                ),
            );
        }
        let article = p.split('/').next().unwrap_or(&p);
        let whole = provision_text(&l, article).unwrap_or_default();
        if let Some(actor) =
            term.actor.as_ref().filter(|a| !text.contains(a.as_str()) && !whole.contains(a.as_str())) {
            add(
                "term-text",
                &p,
                format!(
                    "the actor 「{actor}」 given for the term 「{}」 of «{}» is not in the text of article {article}; name the subject as the text does.",
                    term.source,
                    short(&d.name)
                ),
            );
        }
        let in_text = in_order(&text, &spans_of(term));
        if let Some(span) = term.paraphrase.as_ref().filter(|_| in_text) {
            add(
                "term-text",
                &p,
                format!(
                    "the term 「{}」 of «{}» is in the text, so drop its `paraphrase \"{span}\"`: a term is the cited text's own wording.",
                    term.source,
                    short(&d.name)
                ),
            );
        } else if !in_text {
            add(
                "term-text",
                &p,
                format!(
                    "the term 「{}」 of «{}» is not in the text of provision {p}; a term is a span of the cited text, copied exactly (a note telling two identical spans apart goes in `context \"…\"`, and `paraphrase` is not accepted; several spans may only skip coordinated alternatives, 「合併」「の認可」 over 「合併又は解散の認可」, never a modifier). If the text has no wording for it, it is invented: remodel it as what the text states, or remove it.",
                    term.source,
                    short(&d.name)
                ),
            );
        }
    }
    let facts = law.facts_cache.get_or_init(|| horei_eval::facts(&export.decls));
    let used: BTreeSet<&str> =
        export
            .decls
            .iter()
            .flat_map(|x| x.deps.iter().map(String::as_str).chain(x.defines.iter().map(|t| t.name.as_str())))
            .collect();
    for (fact, terms) in facts {
        for t in terms.iter().filter(|t| t.direct && !used.contains(t.decl.as_str())) {
            let Some(d) = mine.iter().find(|d| {
                return d.name == t.decl && d.defines.is_empty() &&
                    d.term.as_ref().is_none_or(|t| t.status == horei_api::TermStatus::Defined);
            }) else {
                continue
            };
            let Some((_, p)) = rule_path(export, d) else {
                continue
            };
            add(
                "pass-through",
                &p,
                format!(
                    "«{}» only restates the fact «{}» and nothing uses it; remove it (if the fact needs a name, put the term on the field: `attribute [provision …, term …] «{}».«{}»`).",
                    short(&d.name),
                    fact.field,
                    short(&fact.owner),
                    fact.field
                ),
            );
        }
    }
    let own_fields = |d: &DeclExport| -> Vec<String> {
        return match &d.ir {
            Some(Decl::Structure { fields, .. }) => {
                let inherited: BTreeSet<&str> =
                    d.parents.iter().filter_map(|p| export.decl(p)).flat_map(|p| match &p.ir {
                        Some(Decl::Structure { fields, .. }) => fields.iter().map(|f| f.name.as_str()).collect(),
                        _ => vec![],
                    }).collect();
                fields
                    .iter()
                    .filter(|f| !inherited.contains(f.name.as_str()))
                    .filter(|f| !d.parents.iter().any(|p| f.name == format!("to{}", short(p))))
                    .map(|f| f.name.clone())
                    .collect()
            },
            Some(Decl::Enum { ctors, .. }) => ctors.iter().map(|c| c.name.clone()).collect(),
            _ => vec![],
        };
    };
    let member = |d: &DeclExport, f: &str| export.decl(&format!("{}.«{f}»", d.name));
    let by_article = |d: &DeclExport| d.situation;
    let hint = |name: &str, home: Option<String>| -> String {
        let n = short(name);
        let n = match n.split_once('_') {
            Some((head, rest)) if head.starts_with('第') => rest,
            _ => n,
        };
        let Some(home) = home else {
            return String::new()
        };
        let found =
            law
                .nodes
                .range(home.clone()..)
                .take_while(|(k, _)| within(k, &home))
                .filter(|(_, x)| x.text.contains(n))
                .max_by_key(|(k, _)| k.matches('/').count());
        return match found {
            Some((k, _)) => format!(
                " Its name 「{n}」 is in the text of {k}, so `provision \"{k}\", term \"{n}\"` may be it."
            ),
            None => String::new(),
        };
    };
    for d in &mine {
        if rule_path(export, d).is_none() {
            continue;
        }
        let spanned_ctors =
            matches!(&d.ir, Some(Decl::Enum { .. })) && !own_fields(d).is_empty() &&
                own_fields(d).iter().all(|c| member(d, c).is_some_and(|m| m.term.is_some()));
        let duty_met = short(&d.name).ends_with("義務を満たす");
        if d.situation && d.term.is_some() {
            add(
                "situation-span",
                &at(d),
                format!(
                    "«{}» is a situation and carries a term; a situation is plumbing (a bundle of facts a provision reads) and never has a span of its own, whatever its name. Drop the `term` (keep the provision; its fields carry the spans).",
                    short(&d.name)
                ),
            );
        }
        if d.term.is_none() && !by_article(d) && !spanned_ctors && !duty_met {
            add(
                "term-missing",
                &at(d),
                format!(
                    "«{}» states something about the law but has no term; give it the span of the text it encodes (`term \"…\"`; wording that is not contiguous is several spans in text order). If no wording says it, it is invented: remodel it as what the text states, or remove it.{}",
                    short(&d.name),
                    hint(&d.name, path_of(d).map(|(_, p)| p))
                ),
            );
        }
        for f in own_fields(d) {
            if member(d, &f).is_some_and(|m| m.term.is_some()) {
                continue;
            }
            let kind_of_list = match &d.ir {
                Some(Decl::Structure { fields, .. }) => fields.iter().find(|x| x.name == f).is_some_and(|x| {
                    let mut ty = &x.ty;
                    loop {
                        match ty {
                            horei_api::Ty::Fn { ret, .. } => ty = ret,
                            horei_api::Ty::List { elem } => ty = elem,
                            _ => break,
                        }
                    }
                    let horei_api::Ty::Named { name, .. } = ty else {
                        return false
                    };
                    return export.decl(name).is_some_and(|e| {
                        return matches!(&e.ir, Some(Decl::Enum { .. })) && !own_fields(e).is_empty() &&
                            own_fields(e).iter().all(|c| member(e, c).is_some_and(|m| m.term.is_some()));
                    });
                }),
                _ => false,
            };
            if kind_of_list {
                continue;
            }
            add(
                "term-missing",
                &at(d),
                format!(
                    "«{f}» of «{}» has no term; give it the span of the text it encodes: `attribute [provision \"…\", term \"…\" en \"…\"] {}.«{f}»`. If no wording says it, it is invented: remodel it as what the text states, or remove it.{}",
                    short(&d.name),
                    d.name,
                    hint(&format!("«{f}»"), path_of(d).filter(|(l, _)| *l == law.law_id).map(|(_, p)| p))
                ),
            );
        }
        if !by_article(d) {
            continue;
        }
        let Some((_, home)) = path_of(d) else {
            continue
        };
        let cited: Vec<(String, String)> =
            own_fields(d)
                .into_iter()
                .filter_map(
                    |f| member(d, &f)
                        .and_then(path_of)
                        .filter(|(l, _)| *l == law.law_id)
                        .map(|(_, p)| (f, p)),
                )
                .collect();
        let article = home.split('/').next().unwrap_or(&home).to_owned();
        for (f, p) in cited.iter().filter(|(_, p)| !within(p, &article)) {
            add(
                "situation-span",
                &home,
                format!(
                    "«{f}» of «{}» cites {p}, outside article {article}; a situation holds the facts of its own provision, so declare it in the situation of {p}.",
                    short(&d.name)
                ),
            );
        }
        let inside: Vec<&str> = cited.iter().map(|(_, p)| p.as_str()).filter(|p| within(p, &article)).collect();
        if let Some(first) = inside.first() {
            let mut common: Vec<&str> = first.split('/').collect();
            for p in &inside[1..] {
                let parts: Vec<&str> = p.split('/').collect();
                let k = common.iter().zip(&parts).take_while(|(a, b)| a == b).count();
                common.truncate(k);
            }
            let exact = common.join("/");
            if exact != home {
                add(
                    "situation-span",
                    &home,
                    format!(
                        "«{}» cites {home}, but the provision holding all its facts is {exact}; cite {exact}.",
                        short(&d.name)
                    ),
                );
            }
        }
    }
    let spanned: Vec<(&DeclExport, String, Vec<String>)> = export.decls.iter().filter_map(|d| {
        let t = d.term.as_ref()?;
        let (_, p) = path_of(d).filter(|(l, _)| *l == law.law_id)?;
        return Some((d, p, spans_of(t)));
    }).collect();
    let positions: std::cell::RefCell<BTreeMap<String, Option<Vec<(usize, usize)>>>> = Default::default();
    let at_of = |d: &DeclExport| -> Option<Vec<(usize, usize)>> {
        if let Some(x) = positions.borrow().get(d.name.as_str()) {
            return x.clone();
        }
        let at = (|| {
            let (_, p) = path_of(d)?;
            let own = provision_text(&law.law_id, &p)?.len();
            return locate_all(&term_text(d)?, d.term.as_ref()?).filter(|r| r.iter().all(|(i, _)| *i < own));
        })();
        positions.borrow_mut().insert(d.name.clone(), at.clone());
        return at;
    };
    let projection = |d: &DeclExport| rule_path(export, d).is_none();
    for (i, (a, pa, sa)) in spanned.iter().enumerate() {
        if a.module != module {
            continue;
        }
        for (b, pb, sb) in &spanned[i + 1..] {
            if pa != pb {
                continue;
            }
            if projection(a) != projection(b) {
                if a.deps.contains(&b.name) || b.deps.contains(&a.name) {
                    continue;
                }
            }
            let (la, lb) = (at_of(a), at_of(b));
            let target = |d: &DeclExport| d.applies.as_ref().map(|x| (x.law_id.clone(), x.path.clone()));
            if target(a) != target(b) && (la.is_none() || lb.is_none()) {
                continue;
            }
            if sa == sb && !(la.is_some() && lb.is_some() && la != lb) {
                add(
                    "span-overlap",
                    pa,
                    format!(
                        "«{}» and «{}» both have the span 「{}」 in {pa}; one wording is one concept, so merge them. Only two occurrences of the same words may carry two declarations: give each a `context` (the surrounding wording, unique in the provision) locating its occurrence.",
                        short(&a.name),
                        short(&b.name),
                        sa.join("…")
                    ),
                );
                continue;
            }
            if sa == sb {
                continue;
            }
            let (Some(ra), Some(rb)) = (la, lb) else {
                continue
            };
            let crossing = ra.iter().zip(sa).find_map(|((i, ie), x)| {
                return rb.iter().zip(sb).find(|((j, je), _)| {
                    return (i < j && j < ie && ie < je) || (j < i && i < je && je < ie);
                }).map(|(_, y)| (x, y));
            });
            if let Some((x, y)) = crossing {
                add(
                    "span-overlap",
                    pa,
                    format!(
                        "the spans 「{x}」 of «{}» and 「{y}」 of «{}» cross in {pa}; spans nest (a definition's wording contains the wording of what it uses) and never cross.",
                        short(&a.name),
                        short(&b.name)
                    ),
                );
            }
        }
    }
    for article in articles.iter().filter(|a| own_article.as_ref().is_none_or(|o| o == *a)) {
        let Some(node) = law.nodes.get(article) else {
            continue
        };
        let mut todo: Vec<&Node> = node.children.iter().collect();
        while let Some(n) = todo.pop() {
            todo.extend(n.children.iter());
            let Some(p) = &n.path else {
                continue
            };
            let text = n.text.trim();
            if text.is_empty() || text == "削除" {
                continue;
            }
            let joined: String = text.lines().map(str::trim).collect();
            let body = match joined.find('　') {
                Some(i) if joined[..i].chars().count() <= 8 => &joined[i + '　'.len_utf8()..],
                _ => joined.as_str(),
            };
            if body.contains("準用") && export.decls.iter().any(|d| {
                return d.applies.is_some() && path_of(d).is_some_and(|(l, q)| l == law.law_id && q == *p);
            }) {
                continue;
            }
            let mut covered = vec![
                false;
                body.len()
            ];
            for (_, _, spans) in spanned.iter().filter(|(_, q, _)| within(q, p) || within(p, q)) {
                for s in spans.iter().filter(|s| !s.is_empty()) {
                    for (i, _) in body.match_indices(s.as_str()) {
                        covered[i .. i + s.len()].iter_mut().for_each(|c| *c = true);
                    }
                }
                let mut from = 0;
                for (k, s) in spans.iter().enumerate() {
                    let Some(i) = body[from..].find(s.as_str()) else {
                        break
                    };
                    if k > 0 {
                        let gap = &body[from .. from + i];
                        for c in ["又は", "若しくは", "及び", "並びに", "とともに", "かつ", "、"] {
                            for (j, _) in gap.match_indices(c) {
                                covered[from + j .. from + j + c.len()].iter_mut().for_each(|x| *x = true);
                            }
                        }
                    }
                    from += i + s.len();
                }
            }
            for c in ["又は", "若しくは", "及び", "並びに", "かつ"] {
                for (i, _) in body.match_indices(c) {
                    let before = body[..i].char_indices().next_back().is_some_and(|(j, _)| covered[j]);
                    let after = covered.get(i + c.len()).copied().unwrap_or(false);
                    if before && after {
                        covered[i .. i + c.len()].iter_mut().for_each(|x| *x = true);
                    }
                }
            }
            let mut gaps: Vec<String> = Vec::new();
            let mut run = String::new();
            for (i, ch) in body.char_indices() {
                if covered[i] || ch.is_whitespace() || "、。，．・（）()「」『』".contains(ch) {
                    if !run.is_empty() {
                        gaps.push(std::mem::take(&mut run));
                    }
                } else {
                    run.push(ch);
                }
            }
            if !run.is_empty() {
                gaps.push(run);
            }
            if !gaps.is_empty() {
                add(
                    "text-coverage",
                    p,
                    format!(
                        "wording of {p} that no declaration's span covers: {}. Every piece of the text is encoded; the span of the declaration that combines parts (a rule, a condition) covers the words joining them (「又は」「及び」「場合において」).",
                        gaps.iter().map(|g| format!("「{g}」")).collect::<Vec<_>>().join("")
                    ),
                );
            }
        }
    }
    for d in &mine {
        let Some(Decl::Structure { fields, .. }) = &d.ir else {
            continue
        };
        for f in fields {
            let mut ty = &f.ty;
            while let Ty::Option { elem } | Ty::List { elem } = ty {
                ty = elem;
            }
            let asked = match ty {
                Ty::Bool | Ty::Prop | Ty::Nat | Ty::Int | Ty::Rat | Ty::Date => true,
                Ty::Named { name, .. } => export.decl(name).is_some_and(|x| {
                    return matches!(x.ir, Some(Decl::Enum { .. })) &&
                        !(!own_fields(x).is_empty() &&
                            own_fields(x).iter().all(|c| member(x, c).is_some_and(|m| m.term.is_some())));
                }),
                _ => false,
            };
            let fact = horei_api::Fact {
                owner: d.name.clone(),
                field: f.name.clone(),
            };
            if asked && !facts.get(&fact).is_some_and(|ts| ts.iter().any(|t| t.direct)) {
                add(
                    "unnamed-question",
                    &at(d),
                    format!(
                        "field «{}» of «{}» is asked with no term, so a form can only show its Lean name; give it the term the text uses after the structure: `attribute [provision \"…\", term \"…\" en \"…\"] {}.«{}»`.",
                        f.name,
                        short(&d.name),
                        d.name,
                        f.name
                    ),
                );
            }
        }
    }
    let allowed_lines = allowances(source);
    let mut outcome = Outcome::default();
    for f in findings {
        match allowed_lines.iter().find(|(c, p, reason)| c == f.check && p == &f.provision && !reason.is_empty()) {
            Some((_, _, reason)) => outcome.allowed.push((f, reason.clone())),
            None => outcome.findings.push(f),
        }
    }
    for (c, p, _) in &allowed_lines {
        if !outcome.allowed.iter().any(|(f, _)| f.check == c && &f.provision == p) {
            outcome.findings.push(Finding {
                check: "unused-allow",
                message: format!(
                    "`-- lint: allow {c} {p}` silences nothing (the check no longer reports it there); delete the line."
                ),
                provision: p.clone(),
            });
        }
    }
    outcome.findings.dedup();
    return outcome;
}

fn closure<'a>(export: &'a Export, names: impl IntoIterator<Item = &'a str>) -> BTreeSet<&'a str> {
    let mut seen = BTreeSet::new();
    let mut todo: Vec<&str> = names.into_iter().collect();
    while let Some(n) = todo.pop() {
        if !seen.insert(n) {
            continue;
        }
        if let Some(d) = export.decl(n) {
            todo.extend(d.deps.iter().map(String::as_str));
        }
    }
    return seen;
}

#[derive(Debug, Default, Serialize)]
pub struct Coverage {
    pub ambiguities: usize,
    pub elements: usize,
    pub other_segments: usize,
    pub references: usize,
    pub resolved: usize,
    pub segments: usize,
    pub sentences: usize,
    pub unknown_endings: Vec<(String, usize)>,
    pub unresolved_examples: Vec<String>,
    pub with_modality: usize,
}

pub fn coverage(law: &LawIndex<'_>, prefix: Option<&str>) -> Coverage {
    let mut c = Coverage::default();
    let mut endings: BTreeMap<String, usize> = BTreeMap::new();
    for (path, node) in &law.nodes {
        if prefix.is_some_and(|p| !within(path, p) && !path.starts_with(&format!("{p}_"))) {
            continue;
        }
        let text = node.text.trim();
        if text.is_empty() || text == "削除" {
            continue;
        }
        c.elements += 1;
        for r in law.references(path) {
            c.references += 1;
            let division = ["章", "節", "款"].iter().any(|u| r.text.ends_with(u));
            if r.path.is_some() || r.external.is_some() || division {
                c.resolved += 1;
            } else if c.unresolved_examples.len() < 20 {
                c.unresolved_examples.push(format!("{path}: {}", r.text));
            }
        }
        if node.tag == "Paragraph" || node.tag == "Article" {
            for s in parse::sentences(text) {
                c.sentences += 1;
                c.segments += s.segments.len() + 1;
                c.other_segments += s.segments.iter().filter(|x| x.kind == parse::SegmentKind::Other).count();
                c.ambiguities += s.ambiguities.len();
                if s.modality.is_some() {
                    c.with_modality += 1;
                } else {
                    *endings.entry(tail(s.predicate.trim_end_matches('。'))).or_default() += 1;
                }
            }
        } else {
            c.ambiguities += parse::phrase(text).ambiguities.len();
        }
    }
    let mut endings: Vec<(String, usize)> = endings.into_iter().collect();
    endings.sort_by_key(|e| std::cmp::Reverse(e.1));
    endings.truncate(15);
    c.unknown_endings = endings;
    return c;
}

pub fn explain(law: &LawIndex<'_>, path: &str) -> Value {
    let Some(node) = law.nodes.get(path) else {
        return Value::Null;
    };
    let parsed = if node.tag == "Paragraph" || node.tag == "Article" {
        serde_json::to_value(parse::sentences(&node.text)).unwrap_or(Value::Null)
    } else {
        serde_json::to_value(parse::phrase(&node.text)).unwrap_or(Value::Null)
    };
    serde_json::json!({
        "path": path,
        "text": node.text,
        "parse": parsed,
        "references": law.references(path),
    })
}

pub type FieldOwners = std::collections::HashMap<(String, String), Vec<(String, String)>>;

#[derive(Debug, Clone, PartialEq, Eq, Serialize)]
pub struct Finding {
    pub check: &'static str,
    pub message: String,
    pub provision: String,
}

fn function(d: &DeclExport) -> Option<(&Vec<horei_api::Param>, &Ty, &horei_api::Expr)> {
    return match &d.ir {
        Some(Decl::Function { params, ret, body }) => Some((params, ret, body)),
        _ => None,
    };
}

fn is_truth(ty: &Ty) -> bool {
    matches!(ty, Ty::Prop | Ty::Bool)
}

pub struct LawIndex<'a> {
    pub base: Context,
    pub facts_cache: std::sync::OnceLock<horei_eval::Facts>,
    pub fields_cache: std::sync::OnceLock<FieldOwners>,
    pub functions_cache: std::sync::OnceLock<std::collections::HashMap<u64, Vec<(String, String)>>>,
    pub law_id: String,
    pub nodes: BTreeMap<String, &'a Node>,
    pub others: BTreeMap<String, BTreeMap<String, String>>,
}

impl<'a> LawIndex<'a> {
    pub fn context(&self, here: &str) -> Context {
        return Context {
            here: here.to_owned(),
            ..self.base.clone()
        };
    }

    pub fn new(file: &'a LawFile, export: &Export) -> Self {
        return Self::with_titles(file, export, &[]);
    }

    pub fn references(&self, path: &str) -> Vec<Ref> {
        let Some(node) = self.nodes.get(path) else {
            return vec![];
        };
        let chars: Vec<char> = node.text.chars().collect();
        let mut skipped: Vec<(usize, usize)> = Vec::new();
        let mut depth = 0usize;
        let mut open = 0usize;
        for (i, c) in chars.iter().enumerate() {
            match c {
                '（' | '(' => {
                    if depth == 0 {
                        open = i;
                    }
                    depth += 1;
                },
                '）' | ')' if depth > 0 => {
                    depth -= 1;
                    if depth == 0 {
                        let inner: String = chars[open + 1 .. i].iter().collect();
                        if matches!(parse::paren_kind(&inner), ParenKind::Definition { .. } | ParenKind::Scope) {
                            skipped.push((open, i));
                        }
                    }
                },
                _ => { },
            }
        }
        return refs::refs(&node.text, &self.context(path))
            .into_iter()
            .filter(|r| !skipped.iter().any(|(a, b)| *a < r.start && r.start < *b))
            .collect();
    }

    pub fn with_others<'b>(mut self, files: impl IntoIterator<Item = &'b LawFile>) -> Self {
        for f in files {
            if f.law_id != self.law_id {
                self.others.entry(f.law_id.clone()).or_insert_with(|| provision_texts(f));
            }
        }
        return self;
    }

    pub fn with_titles(file: &'a LawFile, export: &Export, known: &[(String, String)]) -> Self {
        fn walk<'a>(n: &'a Node, nodes: &mut BTreeMap<String, &'a Node>, articles: &mut Vec<String>) {
            if let Some(p) = &n.path {
                nodes.insert(p.clone(), n);
                if n.tag == "Article" {
                    articles.push(p.clone());
                }
            }
            for c in &n.children {
                walk(c, nodes, articles);
            }
        }

        let mut nodes = BTreeMap::new();
        let mut articles = Vec::new();
        walk(&file.root, &mut nodes, &mut articles);
        let mut titles: Vec<(String, String)> =
            export.instruments.iter().map(|i| (i.title.clone(), i.law_id.clone())).collect();
        titles.push((file.title.clone(), file.law_id.clone()));
        titles.extend(known.iter().cloned());
        titles.sort();
        titles.dedup();
        let find = |t: &str| titles.iter().find(|(x, _)| x == t).map(|(_, id)| id.clone());
        let (act, order) = if let Some(stem) = file.title.strip_suffix("施行令") {
            (find(stem), None)
        } else if let Some(stem) = file.title.strip_suffix("施行規則") {
            (find(stem), find(&format!("{stem}施行令")))
        } else {
            (None, None)
        };
        return LawIndex {
            law_id: file.law_id.clone(),
            nodes: nodes,
            others: Default::default(),
            functions_cache: Default::default(),
            fields_cache: Default::default(),
            facts_cache: Default::default(),
            base: Context {
                law_id: file.law_id.clone(),
                here: String::new(),
                articles: articles,
                titles: titles,
                act: act,
                order: order,
            },
        };
    }
}

fn leaves(c: &Coord) -> Vec<String> {
    return c
        .leaves()
        .into_iter()
        .map(|l| l.trim_start_matches("当該").trim_start_matches("その").to_owned())
        .filter(|l| !l.is_empty())
        .collect();
}

pub fn link_references(file: &mut LawFile, export: &Export) {
    fn assign(n: &mut Node, found: &mut BTreeMap<String, Vec<horei_site::generate::Link>>) {
        if let Some(links) = n.path.as_ref().and_then(|p| found.remove(p)) {
            n.links = links;
        }
        for c in &mut n.children {
            assign(c, found);
        }
    }

    let mut found = BTreeMap::new();
    {
        let index = LawIndex::new(file, export);
        for path in index.nodes.keys() {
            let mut links: Vec<horei_site::generate::Link> = Vec::new();
            for r in index.references(path) {
                let (Some(law_id), Some(target)) = (r.law_id, r.path) else {
                    continue
                };
                if links.last().is_some_and(|l| r.start < l.start + l.len) {
                    continue;
                }
                links.push(horei_site::generate::Link {
                    law_id: law_id,
                    len: r.text.chars().count(),
                    path: target,
                    start: r.start,
                });
            }
            if !links.is_empty() {
                found.insert(path.clone(), links);
            }
        }
    }
    assign(&mut file.root, &mut found);
}

fn mentions_var(v: &Value, names: &BTreeSet<&str>) -> bool {
    return match v {
        Value::Object(m) => {
            if let Some(Value::Object(var)) = m.get("var") {
                if var.get("name").and_then(Value::as_str).is_some_and(|n| names.contains(n)) {
                    return true;
                }
            }
            m.values().any(|x| mentions_var(x, names))
        },
        Value::Array(xs) => xs.iter().any(|x| mentions_var(x, names)),
        _ => false,
    };
}

fn names(decls: &[&str]) -> String {
    let mut shown: Vec<String> = decls.iter().take(4).map(|d| format!("«{}»", short(d))).collect();
    if decls.len() > 4 {
        shown.push(format!("… ({} in all)", decls.len()));
    }
    return shown.join(", ");
}

#[derive(Debug, Default, Serialize)]
pub struct Outcome {
    pub allowed: Vec<(Finding, String)>,
    pub findings: Vec<Finding>,
}

fn party_mention(text: &str, term: &str) -> bool {
    let word = |c: char| {
        matches!(c, '\u{4E00}'..= '\u{9FFF}' | '\u{30A0}'..= '\u{30FF}' | '々')
    };
    let mut from = 0;
    while let Some(i) = text[from..].find(term) {
        let start = from + i;
        let end = start + term.len();
        from = end;
        let before = &text[..start];
        let qualified = ["当該", "その", "同号の", "同項の"].iter().any(|q| before.ends_with(q));
        if !qualified && before.chars().next_back().is_some_and(word) {
            continue;
        }
        let rest = &text[end..];
        if ["は", "が", "と", "に対し", "から", "を", "に係る", "である"].iter().any(|p| rest.starts_with(p)) &&
            !rest.starts_with("とする") &&
            !rest.starts_with("という") {
            return true;
        }
    }
    return false;
}

fn path_of(d: &DeclExport) -> Option<(String, String)> {
    return d.provision.as_ref().map(|p| (p.instrument.law_id.clone(), p.path()));
}

pub fn provision_texts(file: &LawFile) -> BTreeMap<String, String> {
    fn line(n: &Node) -> String {
        let mut s: String = n.text.lines().map(str::trim).collect();
        s.push('\n');
        return s;
    }

    fn walk(n: &Node, above: &str, out: &mut BTreeMap<String, String>) {
        if let Some(p) = &n.path {
            let mut text = above.to_owned();
            let mut todo = vec![n];
            while let Some(m) = todo.pop() {
                text.push_str(&line(m));
                todo.extend(m.children.iter().rev());
            }
            out.insert(p.clone(), text);
        }
        let below = match &n.path {
            Some(_) => format!("{above}{}", line(n)),
            None => above.to_owned(),
        };
        for c in &n.children {
            walk(c, &below, out);
        }
    }

    let mut out = BTreeMap::new();
    walk(&file.root, "", &mut out);
    return out;
}

fn reaches_person(export: &Export, ty: &Ty, top_ok: bool) -> Option<String> {
    let mut todo: Vec<(&Ty, bool)> = vec![(ty, top_ok)];
    let mut seen: BTreeSet<String> = BTreeSet::new();
    while let Some((t, top)) = todo.pop() {
        match t {
            Ty::Option { elem } | Ty::List { elem } => todo.push((elem, false)),
            Ty::Fn { params, ret } => {
                todo.extend(params.iter().map(|p| (p, false)));
                todo.push((ret, false));
            },
            Ty::Named { name, args } => {
                if name == "Horei.Ref" {
                    continue;
                }
                if name != "Horei.Duty" && name != "Horei.Party" {
                    todo.extend(args.iter().map(|a| (a, false)));
                }
                let d = export.decl(name);
                if d.is_some_and(|x| x.party) && !top {
                    return Some(name.clone());
                }
                if !seen.insert(name.clone()) {
                    continue;
                }
                match d.and_then(|x| x.ir.as_ref()) {
                    Some(Decl::Structure { fields, .. }) => todo.extend(fields.iter().map(|f| (&f.ty, false))),
                    Some(Decl::Enum { ctors, .. }) => {
                        todo.extend(ctors.iter().flat_map(|c| c.fields.iter().map(|p| (&p.ty, false))))
                    },
                    _ => { },
                }
            },
            _ => { },
        }
    }
    return None;
}

fn rule_path(export: &Export, d: &DeclExport) -> Option<(String, String)> {
    let projection = d.name.rsplit_once(".«").is_some_and(|(owner, field)| {
        return export.decl(owner).is_some_and(|o| match &o.ir {
            Some(Decl::Structure { fields, .. }) => fields.iter().any(|f| f.name == field.trim_end_matches('»')),
            _ => false,
        });
    });
    if projection {
        return None;
    }
    return path_of(d);
}

fn short(name: &str) -> &str {
    return match name.rfind('«') {
        Some(i) => name[i..].trim_start_matches('«').trim_end_matches('»'),
        None => name.rsplit('.').next().unwrap_or(name),
    };
}

fn tail(predicate: &str) -> String {
    let chars: Vec<char> = predicate.chars().collect();
    return chars[chars.len().saturating_sub(16)..].iter().collect();
}

fn within(path: &str, root: &str) -> bool {
    return path == root || path.starts_with(&format!("{root}/"));
}
