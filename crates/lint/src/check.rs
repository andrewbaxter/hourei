#[cfg(test)]
mod tests {
    use super::*;

    #[test]
    fn a_situation_may_sit_above_the_provision_holding_its_facts() {
        let law = "FIXTURE0010";
        let xml = fixture_xml(law, &[("次に掲げる場合には、届け出る。", &["合併をした場合", "分割をした場合"])]);
        let m = format!("Law.L{law}.Art1");
        let situation = |name: &str, path: &str, field: &str| {
            return serde_json::json!([{
                "name": name,
                "module": m,
                "kind": "structure",
                "situation": true,
                "ir": {
                    "structure": {
                        "fields":[{
                            "name": field,
                            "ty": "bool"
                        }]
                    }
                },
                "provision": {
                    "path": path
                },
            }, {
                "name": format !("{name}.«{field}»"),
                "module": m,
                "ir": {
                    "function": {
                        "params":[],
                        "ret": "bool",
                        "body": {
                            "boolLit": {
                                "value": true
                            }
                        }
                    }
                },
                "provision": {
                    "path": "1/1/1"
                },
                "term": "合併をした",
            },]);
        };
        let above = fixture_export(law, situation("«法».«第一条の事実»", "1/1", "合併をした"));
        assert_eq!(findings(&above, &xml, &m, "situation-span"), Vec::<String>::new());
        let beside = fixture_export(law, situation("«法».«第一条の事実»", "1/1/2", "合併をした"));
        assert_eq!(findings(&beside, &xml, &m, "situation-span").len(), 1);
    }

    #[test]
    fn a_span_that_is_the_whole_element_is_located() {
        let text = "次に掲げる事項\n合併\n合併後存続する会社\n合併により設立される会社\n";
        let lead = "次に掲げる事項\n".len();
        assert!(own_line(text, lead, "合併"));
        assert!(!own_line(text, lead, "合併後"));
        assert!(!own_line(text, 0, "合併"));
    }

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
    fn checks_read_spans_at_their_located_occurrence() {
        let law = "FIXTURE0009";
        let xml =
            fixture_xml(
                law,
                &[
                    ("許可業者の事業の譲渡があつたときは、譲り受けた法人は、その地位を承継する。ただし、その法人が欠格事由に該当するときは、この限りでない。", &[]),
                    ("変更があつたときは、変更に係る事項を登録簿に記載する。大臣は、変更に係る事項及び登録年月日を登録簿に登録する。", &[]),
                    ("合併", &["合併後存続する会社", "合併により設立される会社"]),
                ],
            );
        let m1 = format!("Law.L{law}.Art1");
        let m2 = format!("Law.L{law}.Art2");
        let m3 = format!("Law.L{law}.Art3");
        let prop = serde_json::json!({
            "function": {
                "params":[],
                "ret": "prop",
                "body": {
                    "boolLit": {
                        "value": true
                    }
                }
            }
        });
        let export = fixture_export(law, serde_json::json!([{
            "name": "«法».«第一項_地位を承継する»",
            "module": m1,
            "ir": prop,
            "provision": {
                "path": "1/1"
            },
            "term": "譲り受けた法人は、その地位を承継する。ただし、その法人が欠格事由に該当するときは、この限りでない",
        }, {
            "name": "«法».«登録した»",
            "module": m2,
            "ir": prop,
            "provision": {
                "path": "2/1"
            },
            "term": {
                "source": "変更に係る事項を登録簿に登録",
                "spans":["変更に係る事項", "を登録簿に登録"],
                "context": "変更に係る事項及び登録年月日を登録簿に登録"
            },
        }, {
            "name": "«法».«合併»",
            "module": m3,
            "ir": prop,
            "provision": {
                "path": "3/1"
            },
            "term": "合併",
        },]));
        assert_eq!(findings(&export, &xml, &m1, "polarity"), Vec::<String>::new());
        assert_eq!(findings(&export, &xml, &m2, "term-text"), Vec::<String>::new());
        assert_eq!(findings(&export, &xml, &m3, "term-text"), Vec::<String>::new());
    }

    #[test]
    fn defines_signature_checks_only_stated_whole_edges() {
        let law = "FIXTURE0011";
        let xml = fixture_xml(law, &[("大臣は、内閣府令で定める事項を公示する。", &[])]);
        let m = "Law.LRULE.Art1".to_string();
        let export = |part: bool, called: bool| {
            return fixture_export(law, serde_json::json!([{
                "name": "«法».«内閣府令で定める事項»",
                "module": format !("Law.L{law}.Art1"),
                "ir": {
                    "function": {
                        "params":[],
                        "ret": "prop",
                        "body": {
                            "boolLit": {
                                "value": true
                            }
                        }
                    }
                },
                "provision": {
                    "path": "1/1"
                },
                "term": "内閣府令で定める事項",
                "deps":(if called {
                    vec!["«規則».«事項»"]
                } else {
                    vec![]
                }),
            }, {
                "name": "«規則».«事項»",
                "module": m,
                "ir": {
                    "function": {
                        "params":[{
                            "name": "n",
                            "ty": "nat"
                        }],
                        "ret": "prop",
                        "body": {
                            "boolLit": {
                                "value": true
                            }
                        }
                    }
                },
                "provision": {
                    "law": "RULE",
                    "path": "1/1"
                },
                "term": "事項",
                "defines":[{
                    "name": "«法».«内閣府令で定める事項»",
                    "part": part
                }],
            },]));
        };
        assert_eq!(findings(&export(false, false), &xml, &m, "defines-signature").len(), 1);
        assert_eq!(findings(&export(true, false), &xml, &m, "defines-signature"), Vec::<String>::new());
        assert_eq!(findings(&export(false, true), &xml, &m, "defines-signature"), Vec::<String>::new());
    }

    #[test]
    fn definition_sentences_name_their_definiendum() {
        let none = |_: &str| None;
        assert_eq!(definiendum("この法律において「銀行」とは、第四条第一項の内閣総理大臣の免許を受けて銀行業を営む者をいう。", none), Some("銀行".to_string()));
        assert_eq!(definiendum("銀行業の免許を受けた者", none), None);
        assert_eq!(definiendum("会社法第二条第三号に規定する子会社をいう", |s| {
            assert_eq!(s, "会社法第二条第三号に規定する子会社をいう");
            return Some("子会社".to_string());
        }), Some("子会社".to_string()));
    }

    fn findings(export: &Export, xml: &str, module: &str, check_name: &str) -> Vec<String> {
        let (file, _, _) = horei_site::law_file(xml, export).unwrap();
        let index = LawIndex::new(&file, export);
        return check(export, &index, module, "")
            .findings
            .into_iter()
            .filter(|f| f.check == check_name)
            .map(|f| f.message)
            .collect();
    }

    fn fixture_export(law_id: &str, decls: serde_json::Value) -> Export {
        let mut v = serde_json::json!({
            "decls": decls,
            "instruments":[{
                "kind": "act",
                "lawId": law_id,
                "revisionId": "r",
                "title": "架空法"
            }, {
                "kind": "rule",
                "lawId": "RULE",
                "revisionId": "r",
                "title": "架空規則"
            }],
        });
        for d in v["decls"].as_array_mut().unwrap() {
            let o = d.as_object_mut().unwrap();
            o.entry("kind").or_insert("def".into());
            o.entry("type").or_insert("Prop".into());
            o.entry("deps").or_insert(serde_json::json!([]));
            if let Some(p) = o.get_mut("provision") {
                let law = p["law"].as_str().unwrap_or(law_id).to_owned();
                let path = p["path"].as_str().unwrap().to_owned();
                let mut parts = path.split('/');
                *p = serde_json::json!({
                    "article": parts.next().unwrap(),
                    "paragraph": parts.next().map(|n| n.parse::<u64>().unwrap()),
                    "item": parts.next(),
                    "instrument": {
                        "kind": if law == "RULE" {
                            "rule"
                        }
                        else {
                            "act"
                        },
                        "lawId": law,
                        "revisionId": "r",
                        "title": ""
                    },
                });
            }
            if let Some(t) = o.get_mut("term") {
                if let Some(s) = t.as_str().map(str::to_owned) {
                    *t = serde_json::json!({
                        "source": s
                    });
                }
                let t = t.as_object_mut().unwrap();
                t.entry("status").or_insert("defined".into());
                t.entry("translations").or_insert(serde_json::json!([]));
            }
        }
        return serde_json::from_value(v).unwrap();
    }

    fn fixture_xml(law_id: &str, articles: &[(&str, &[&str])]) -> String {
        let mut body = String::new();
        for (i, (para, items)) in articles.iter().enumerate() {
            body.push_str(
                &format!(
                    "<Article Num=\"{n}\"><ArticleTitle>第{n}条</ArticleTitle><Paragraph Num=\"1\"><ParagraphNum/><ParagraphSentence><Sentence>{para}</Sentence></ParagraphSentence>",
                    n = i + 1
                ),
            );
            for (k, it) in items.iter().enumerate() {
                body.push_str(
                    &format!(
                        "<Item Num=\"{k}\"><ItemTitle>{k}</ItemTitle><ItemSentence><Sentence>{it}</Sentence></ItemSentence></Item>",
                        k = k + 1
                    ),
                );
            }
            body.push_str("</Paragraph></Article>");
        }
        return format!(
            "<law_data_response><law_info><law_type>Act</law_type><law_id>{law_id}</law_id><law_num>架空</law_num></law_info><revision_info><law_revision_id>r</law_revision_id><law_title>架空法</law_title></revision_info><law_full_text><Law Lang=\"ja\" LawType=\"Act\"><LawNum>架空</LawNum><LawBody><LawTitle>架空法</LawTitle><MainProvision>{body}</MainProvision></LawBody></Law></law_full_text></law_data_response>"
        );
    }

    #[test]
    fn imports_follow_the_hierarchy_of_instruments() {
        let decl = |name: &str, module: &str, deps: &[&str]| {
            return serde_json::from_value::<DeclExport>(serde_json::json!({
                "name": name,
                "module": module,
                "kind": "def",
                "type": "Prop",
                "deps": deps,
            })).unwrap();
        };
        let instrument = |id: &str, title: &str| {
            return serde_json::from_value::<horei_api::Instrument>(serde_json::json!({
                "kind": "act",
                "lawId": id,
                "revisionId": "r",
                "title": title,
            })).unwrap();
        };
        let export = Export {
            decls: vec![
                decl("a", "Law.LACT.Art1", &["c"]),
                decl("b", "Law.LORDER.Art1", &["a"]),
                decl("c", "Law.LRULE.Art1", &["b"]),
            ],
            instruments: vec![
                instrument("ACT", "銀行法"),
                instrument("ORDER", "銀行法施行令"),
                instrument("RULE", "銀行法施行規則"),
            ],
            ..Default::default()
        };
        let m = imports(&export);
        assert!(m["RULE"].contains("ACT") && m["RULE"].contains("ORDER"));
        assert!(m["ORDER"].contains("ACT") && !m["ORDER"].contains("RULE"));
        assert!(!m["ACT"].contains("RULE") && !m["ACT"].contains("ORDER"));
    }

    #[test]
    fn party_mentions_are_located() {
        let mention = |t: &str, term: &str| party_mentions(t, term);
        assert!(mention("前条第一項第四号に規定する銀行代理業再委託者と銀行代理業再受託者との間の", "銀行代理業再委託者").is_empty());
        assert!(mention("子会社対象会社（前条第一項第十一号から第十四号までに掲げる会社を除く。）", "会社").is_empty());
        assert!(mention("その子会社等（当該認可により子会社等となる会社を除く。）", "会社").is_empty());
        assert_eq!(mention("会社を除く。", "会社"), vec![(0, false)]);
        assert_eq!(mention("内閣総理大臣は、当該電子決済等代行業者に対し、…命ずることができる。", "電子決済等代行業者"), vec![("内閣総理大臣は、当該".len(), true,)]);
        assert_eq!(mention("電子決済等代行業者が次の各号のいずれかに該当することとなつたときは", "電子決済等代行業者"), vec![(0, false)]);
        assert!(mention("所属銀行が定める", "銀行").is_empty());
        assert!(mention("電子決済等代行業者という。", "電子決済等代行業者").is_empty());
        assert!(mention("銀行の業務", "銀行").is_empty());
    }

    #[test]
    fn polarity_reads_the_main_clause_before_a_proviso() {
        assert_eq!(main_clause("譲り受けた法人は、その地位を承継する。ただし、欠格事由に該当するときは、この限りでない"), "譲り受けた法人は、その地位を承継する");
        assert_eq!(main_clause("届け出なければならない"), "届け出なければならない");
        assert_eq!(main_clause("ただし、この限りでない"), "ただし、この限りでない");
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

    #[test]
    fn spans_in_order_try_every_occurrence_of_the_first() {
        let text = "変更に係る事項を登録簿に記載する。変更に係る事項及び登録年月日を登録簿に登録しなければならない。";
        let spans = vec!["変更に係る事項".to_string(), "を登録簿に登録".to_string()];
        assert!(in_order(text, &spans, None).is_ok());
        let second = text.rfind("変更に係る事項").unwrap();
        assert!(in_order(text, &spans, Some(second)).is_ok());
        assert_eq!(in_order(text, &spans, Some(0)), Err(Some("を登録簿に記載する。変更に係る事項及び登録年月日".to_string())));
        assert_eq!(in_order(text, &["登録年月日".to_string(), "記載".to_string()], None), Err(None));
    }

    #[test]
    fn spans_introduced_by_reference_define_nothing_here() {
        let term = |source: &str, context: Option<&str>| {
            return serde_json::from_value::<horei_api::Term>(serde_json::json!({
                "source": source,
                "context": context,
                "status": "external",
            })).unwrap();
        };
        let text = "それぞれ障害者の雇用の促進等に関する法律第四十四条第一項、第四十五条第一項又は第四十五条の二第一項に規定する子会社、関係会社又は関係子会社をいう。";
        assert!(by_reference(text, &term("子会社", Some("に規定する子会社、関係会社"))));
        assert!(by_reference(text, &term("関係子会社", None)));
        assert!(!by_reference("第二条に規定する銀行及び当該銀行の子会社をいう", &term("子会社", None)));
        assert!(by_reference("会社法第二条第三号に定める子会社をいう", &term("子会社", None)));
        assert!(!by_reference("この法律において「子会社」とは、会社がその総株主の議決権の過半数を保有する他の会社をいう。", &term("子会社", None)));
        assert!(!by_reference("子会社（会社法に規定する子会社をいう。）", &term("子会社", None)));
        assert!(!by_reference("子会社（会社法に規定する子会社をいう。）", &term("子会社", Some("子会社（会社法"))));
    }

    #[test]
    fn thin_spans_carry_no_content() {
        assert!(thin("とき"));
        assert!(thin("その旨"));
        assert!(thin("により"));
        assert!(!thin("届け出なければならない"));
        assert!(!thin("銀行"));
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

fn by_reference(text: &str, term: &horei_api::Term) -> bool {
    let span = term.spans.first().unwrap_or(&term.source).as_str();
    let at = match &term.context {
        Some(c) => text.find(c.as_str()).and_then(|i| c.find(span).map(|j| i + j)),
        None => {
            let mut hits = text.match_indices(span);
            let first = hits.next().map(|(i, _)| i);
            if hits.next().is_some() {
                return false;
            }
            first
        },
    };
    let Some(at) = at else {
        return false;
    };
    let mut before = &text[..at];
    while let Some(b) = ["、", "又は", "若しくは", "及び", "並びに"].iter().find_map(|c| before.strip_suffix(c)) {
        before = b.trim_end_matches(is_word);
    }
    return ["に規定する", "に定める"].iter().any(|q| before.ends_with(q));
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
    let importable = law.imports_cache.get_or_init(|| imports(export));
    let empty = BTreeSet::new();
    let reachable = importable.get(&law.law_id).unwrap_or(&empty);
    let lower: BTreeSet<&str> =
        importable
            .iter()
            .filter(|(m, s)| **m != law.law_id && s.contains(&law.law_id) && !reachable.contains(*m))
            .map(|(m, _)| m.as_str())
            .collect();
    let rank = |d: &DeclExport| -> Option<bool> {
        let l = law_of(d)?;
        if l == law.law_id || reachable.contains(l) {
            return Some(true);
        }
        return lower.contains(l).then_some(false);
    };
    let law_title = |id: &str| -> String {
        return law
            .base
            .titles
            .iter()
            .find(|(_, x)| x == id)
            .map(|(t, _)| t.clone())
            .unwrap_or_else(|| id.to_owned());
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
    let sentence_defs = law.sentences_cache.get_or_init(|| {
        let mut sentence_defs: BTreeMap<String, Vec<String>> = BTreeMap::new();
        for d in &export.decls {
            let Some(t) = d.term.as_ref() else {
                continue
            };
            let Some((l, p)) = rule_path(export, d) else {
                continue
            };
            if !function(d).is_some_and(|(_, ret, _)| is_truth(ret)) {
                continue;
            }
            let paren = |s: &str| -> Option<String> {
                let text = provision_text(&l, &p)?;
                let i = text.find(&format!("（{s}"))?;
                let head: String =
                    text[..i]
                        .chars()
                        .rev()
                        .take_while(|c| is_word(*c))
                        .collect::<Vec<char>>()
                        .into_iter()
                        .rev()
                        .collect();
                return Some(head).filter(|h| !h.is_empty());
            };
            if let Some(a) = definiendum(&t.source, paren) {
                sentence_defs.entry(a).or_default().push(d.name.clone());
            }
        }
        return sentence_defs;
    });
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
    let module_deps_direct: std::collections::HashMap<&str, BTreeSet<&str>> = {
        let mut m: std::collections::HashMap<&str, BTreeSet<&str>> = Default::default();
        for d in &export.decls {
            let e = m.entry(d.module.as_str()).or_default();
            for n in d.deps.iter().chain(d.parents.iter()) {
                if let Some(x) = export.decl(n) {
                    if x.module != d.module {
                        e.insert(x.module.as_str());
                    }
                }
            }
        }
        m
    };
    let module_imports = |from: &str, to: &str| -> bool {
        if from == to {
            return false;
        }
        let mut seen: BTreeSet<&str> = BTreeSet::new();
        let mut todo: Vec<&str> = vec![from];
        while let Some(m) = todo.pop() {
            if !seen.insert(m) {
                continue;
            }
            if let Some(ds) = module_deps_direct.get(m) {
                if ds.contains(to) {
                    return true;
                }
                todo.extend(ds.iter().copied());
            }
        }
        return false;
    };
    let situations_in_scope = |names: &[&str]| -> BTreeSet<String> {
        let mut out: BTreeSet<String> = BTreeSet::new();
        let mut todo: Vec<String> = Vec::new();
        for n in names {
            let Some(d) = export.decl(n) else {
                continue
            };
            if d.situation {
                todo.push(d.name.clone());
            }
            if let Some((params, _, _)) = function(d) {
                for p in params {
                    if let Ty::Named { name, .. } = &p.ty {
                        todo.push(name.clone());
                    }
                }
            }
        }
        while let Some(t) = todo.pop() {
            if !out.insert(t.clone()) {
                continue;
            }
            if let Some(d) = export.decl(&t) {
                todo.extend(d.parents.iter().cloned());
            }
        }
        return out;
    };
    let callable_from = |d: &DeclExport, citing: &[&str], scope: &BTreeSet<String>| -> bool {
        if citing.iter().any(|n| export.decl(n).is_some_and(|c| module_imports(&d.module, &c.module))) {
            return false;
        }
        if module_imports(&d.module, module) {
            return false;
        }
        if let Some((params, _, _)) = function(d) {
            for p in params {
                if let Ty::Named { name, .. } = &p.ty {
                    if export.decl(name).is_some_and(|x| x.situation) && !scope.contains(name) {
                        return false;
                    }
                }
            }
        }
        return true;
    };

    fn ref_at(text: &str, r: &crate::refs::Ref) -> Option<usize> {
        let b = text.char_indices().nth(r.start).map(|(b, _)| b);
        return b.filter(|&b| text[b..].starts_with(r.text.as_str())).or_else(|| text.find(r.text.as_str()));
    }

    fn after_named(clause: &str) -> Option<&str> {
        let r = clause.strip_prefix("に規定する")?;
        let i = r.char_indices().find(|(_, c)| "をがのにはと、。".contains(*c)).map(|(i, _)| i)?;
        return (i > 0).then(|| &r[i..]);
    }

    let descriptive_after = |after: &str| -> bool {
        let outer = parse::strip_parens(after).outer;
        let clause: String = outer.chars().take(60).collect();
        let clause = clause.split('。').next().unwrap_or("");
        let head: String = clause.chars().take(30).collect();
        let starts =
            [
                "に関する事項",
                "の規定に関する事項",
                "に掲げる書類",
                "に掲げる書面",
                "に規定する書面",
                "に規定する書類",
                "に準じて",
                "に準ずる",
                "に類する",
                "と同等以上",
                "に反する特約",
                "の規定に反する",
                "の規定による審査",
                "に該当することを誓約",
                "に該当しないことを誓約",
                "の制定又は改廃",
                "の適用に関し必要な事項",
                "に規定する方法に準じ",
                "の規定による延長",
                "に掲げる事項",
                "各号に掲げる事項",
                "のいずれかに掲げる事項",
                "各号の事項",
                "に該当する事由があると疑うに足りる",
                "の規定の適用については",
                "において準用する",
            ];
        if starts.iter().any(|x| head.starts_with(x)) {
            return true;
        }
        if after_named(clause).is_some_and(|rest| {
            return rest.starts_with("とは") || rest.starts_with("をいう") || rest.starts_with("をいい") ||
                rest.starts_with("により") ||
                (rest.starts_with("にあつては") && clause.contains("に限る")) ||
                starts.iter().any(|x| rest.starts_with(x));
        }) {
            return true;
        }
        if clause.starts_with("に掲げる") && clause.contains("を除く") {
            return true;
        }
        if ["議事録", "書面", "書類", "写し", "謄本"].iter().any(|x| clause.trim_end_matches('。').ends_with(x)) {
            return true;
        }
        if after.starts_with("に規定する") && after.contains("をいう。") &&
            after_named(after.split("をいう。").next().unwrap_or("")).is_some() {
            return true;
        }
        let within =
            [
                "ため必要があると認め",
                "協議し",
                "を記載した",
                "を記載し",
                "である旨",
                "旨の",
                "旨を",
                "旨並びに",
                "旨及び",
                "その他の理由",
                "であることその他",
                "誓約する書面",
                "誓約した書面",
            ];
        if within.iter().any(|x| clause.contains(x)) {
            return true;
        }
        let first: &str = clause.split('、').next().unwrap_or("");
        let ends = ["旨", "書面", "書類", "体制", "方針", "事項", "基準", "符号"];
        return ends.iter().any(|x| first.ends_with(x)) && !first.contains("しなければならない");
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
    for article in articles
        .iter()
        .filter(|a| own_article.as_ref().is_none_or(|o| o == *a))
        .filter(|_| module.contains(&format!("L{}.", law.law_id))) {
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
            let field_cites = |d: &DeclExport| {
                return path_of(d).is_some_and(|(l, q)| l == law.law_id && within(&q, p)) &&
                    d.name.rsplit_once('.').is_some_and(|(owner, _)| export.decl(owner).is_some());
            };
            if needed && !export.decls.iter().any(|d| in_law(d, p) || field_cites(d)) {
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
    let own_module = module.contains(&format!("L{}.", law.law_id));
    for e in elements.iter().filter(|_| own_module) {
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
        let delegates_all =
            parse::sentences(&node.text).iter().all(|s| matches!(s.modality, Some(Modality::Delegation)));
        let scope_types = situations_in_scope(&here_users);
        let parent_users: Vec<&str> = e.rsplit_once('/').map(|(p, _)| users(p)).unwrap_or_default();
        let parent_reach = closure(export, parent_users.iter().copied());
        for r in law.references(e).into_iter().filter(|_| !applies_here && !delegates_all) {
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
            if ref_at(&node.text, &r).is_some_and(|i| {
                let after = &node.text[i + r.text.len()..];
                let near: String = after.chars().take(40).collect();
                let delegated = near.contains("で定める") || near.contains("が定める");
                return (target_law != &law.law_id && (delegated || (ordinance && after.starts_with("の規定により")))) ||
                    (delegated &&
                        (near.contains("として") || near.contains("準ずる") || near.contains("類する") ||
                            near.contains("同等")));
            }) {
                continue;
            }
            if ref_at(&node.text, &r).is_some_and(|i| {
                let before = &node.text[..i];
                let after = &node.text[i + r.text.len()..];
                return before.ends_with("において準用する") || descriptive_after(after);
            }) {
                continue;
            }
            if defined_articles
                .iter()
                .any(|(l, a)| l == target_law && target.split('/').next() == Some(a.as_str())) {
                continue;
            }
            if ref_at(&node.text, &r).is_some_and(|i| {
                let after = &node.text[i + r.text.len()..];
                return after.starts_with("に掲げる事項") || after.starts_with("各号に掲げる事項");
            }) {
                continue;
            }
            if ref_at(&node.text, &r).is_some_and(|i| {
                let after: String = node.text[i + r.text.len()..].chars().take(30).collect();
                let after: String = after.split(['、', '。']).next().unwrap_or("").to_string();
                let act: String = node.text[i + r.text.len()..].chars().take(80).collect();
                let act = act.split('。').next().unwrap_or("");
                let act = act.find("とき").map(|k| &act[..k]).unwrap_or(act);
                if (act.starts_with("の規定により") || act.starts_with("の規定による")) &&
                    ["を命じ", "を命ぜ", "を取り消され", "を取り消し", "を受け", "を停止され", "を解任され", "の処分を"]
                        .iter()
                        .any(|w| act.contains(w)) {
                    return true;
                }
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
                        "延長",
                        "申請",
                        "交付",
                        "支払",
                        "徴収",
                        "選任",
                        "解任",
                        "停止",
                        "廃止",
                        "取消",
                    ]
                        .iter()
                        .any(|w| after.contains(w));
            }) {
                continue;
            }
            if ref_at(&node.text, &r).is_some_and(|i| {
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
            let used: Vec<&str> = export.decls.iter().filter(|d| {
                return path_of(d).is_some_and(|(l, p)| {
                    return &l == target_law &&
                        (within(&p, target) || last.as_deref().is_some_and(|t| within(&p, t)));
                });
            }).map(|d| d.name.as_str()).collect();
            if targets.is_empty() || via_application ||
                used.iter().any(|t| reach.contains(t) || parent_reach.contains(t)) {
                continue;
            }
            if ref_at(&node.text, &r).is_some_and(|i| {
                let clause: String = node.text[i + r.text.len()..].chars().take(60).collect();
                let Some(rest) = after_named(&clause) else {
                    return false
                };
                let noun = &clause["に規定する".len() .. clause.len() - rest.len()];
                return targets.iter().any(|t| {
                    return export.decl(t).is_some_and(|d| {
                        return !matches!(d.ir, Some(Decl::Function { .. })) &&
                            d
                                .term
                                .as_ref()
                                .is_some_and(|x| x.source == noun || x.spans.iter().any(|s| s == noun));
                    });
                });
            }) {
                continue;
            }
            let callable: Vec<&str> = targets.iter().copied().filter(|t| {
                return export.decl(t).is_some_and(|d| callable_from(d, &here_users, &scope_types));
            }).collect();
            if callable.is_empty() ||
                callable.iter().all(|t| export.decl(t).is_some_and(|d| function(d).is_none())) {
                continue;
            }
            let target_reach = closure(export, callable.iter().copied());
            if here_users.iter().any(|u| target_reach.contains(u)) {
                continue;
            }
            let linked = here_users.iter().any(|u| {
                return export
                    .decl(u)
                    .is_some_and(|d| d.defines.iter().any(|t| callable.contains(&t.name.as_str())));
            }) || callable.iter().any(|t| {
                return export
                    .decl(t)
                    .is_some_and(|d| d.defines.iter().any(|x| here_users.contains(&x.name.as_str())));
            });
            if linked {
                continue;
            }
            let targets = callable;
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
        let article = e.split('/').next().unwrap_or(e);
        let preceding = law.nodes.get(article).map(|a| {
            let mut out = String::new();
            let mut todo: Vec<&Node> = vec![a];
            while let Some(n) = todo.pop() {
                if n.path.as_deref() == Some(e) {
                    break;
                }
                out.push_str(&n.text);
                out.push('\n');
                todo.extend(n.children.iter().rev());
            }
            return out;
        }).unwrap_or_default();
        let refs_here: std::cell::OnceCell<Vec<Ref>> = Default::default();
        let scope_of = |term: &str| -> Option<(String, String)> {
            let anaphoric =
                ["前各号", "前号", "次に掲げる", "次の各号", "前項", "同項", "同号", "同条", "前条", "次条", "当該", "で定める"]
                    .iter()
                    .any(|m| term.contains(m)) ||
                    (term.starts_with("その") && !term.starts_with("その他"));
            if !anaphoric {
                return None;
            }
            let by_ref = refs_here.get_or_init(|| law.references(e)).iter().find_map(|r| {
                return match (&r.law_id, &r.path) {
                    (Some(l), Some(p)) if term.contains(r.text.as_str()) => Some((l.clone(), p.clone())),
                    _ => None,
                };
            });
            return Some(by_ref.unwrap_or_else(|| (law.law_id.clone(), article.to_owned())));
        };
        let in_scope = |d: &DeclExport, scope: &Option<(String, String)>| {
            return scope.as_ref().is_none_or(|(l, root)| {
                return rule_path(export, d).is_some_and(|(dl, p)| &dl == l && within(&p, root));
            });
        };
        let mut terms: BTreeMap<&str, Vec<&str>> = BTreeMap::new();
        for d in &export.decls {
            let Some(t) = d.term.as_ref() else {
                continue
            };
            let Some((l, p)) = rule_path(export, d) else {
                continue
            };
            if !function(d).is_some_and(|(_, ret, _)| is_truth(ret)) || in_law(d, e) {
                continue;
            }
            if provision_text(&l, &p).is_some_and(|text| by_reference(&text, t)) {
                continue;
            }
            if !provision_text(&l, &p).is_some_and(|text| text.contains(&format!("「{}」", t.source))) {
                continue;
            }
            terms.entry(t.source.as_str()).or_default().push(d.name.as_str());
        }
        for (a, defs) in sentence_defs {
            for d in defs.iter().filter(|n| export.decl(n).is_some_and(|d| !in_law(d, e))) {
                let list = terms.entry(a.as_str()).or_default();
                if !list.contains(&d.as_str()) {
                    list.push(d.as_str());
                }
            }
        }
        let delegated_content = node.text.split("は、").next().is_some_and(|h| h.contains("で定める"));
        for (term, defs) in &terms {
            if delegated_content {
                continue;
            }
            let person = ["者", "人", "銀行", "会社", "法人", "組合", "機関", "団体"].iter().any(|w| term.ends_with(w));
            let scope = scope_of(term);
            let scope_types = situations_in_scope(&here_users);
            let usable = |n: &str| -> bool {
                return export.decl(n).is_some_and(|d| {
                    return callable_from(d, &here_users, &scope_types) &&
                        !(d.term.as_ref().is_some_and(|t| matches!(t.status, horei_api::TermStatus::External)) &&
                            law_of(d) != Some(law.law_id.as_str()));
                });
            };
            let placed: Vec<(&str, Option<bool>)> =
                defs
                    .iter()
                    .filter(|n| usable(n))
                    .map(|n| (*n, export.decl(n).filter(|d| in_scope(d, &scope)).and_then(rank)))
                    .collect();
            let defs: Vec<&str> = placed.iter().filter(|(_, r)| *r == Some(true)).map(|(n, _)| *n).collect();
            let below: Vec<&str> = placed.iter().filter(|(n, r)| {
                return *r == Some(false) && export.decl(n).is_some_and(|d| d.defines.is_empty());
            }).map(|(n, _)| *n).collect();
            if defs.is_empty() && below.is_empty() {
                continue;
            }
            if mine.iter().flat_map(|d| d.defines.iter()).any(|t| {
                return export.decl(&t.name).and_then(|d| d.term.as_ref()).is_some_and(|x| x.source == *term);
            }) {
                continue;
            }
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
            let party_text = parse::strip_parens(&node.text).outer;
            let mentioned = party_mentions(&party_text, term).into_iter().any(|(start, qualified)| {
                let before = &party_text[..start];
                let after = &party_text[start + term.len()..];
                if before.ends_with("に係る") || before.ends_with("において準用する") {
                    return false;
                }
                if after.starts_with("であること") || after.starts_with("に係るものにあつては") || descriptive_after(after) {
                    return false;
                }
                if after.starts_with("を子会社とする") || after.starts_with("としての") || before.ends_with("いずれの") ||
                    before.ends_with("各号の") {
                    return false;
                }
                let clause = after.split('。').next().unwrap_or("");
                if clause.find("で定めるもの").is_some_and(|k| clause[..k].contains("として")) {
                    return false;
                }
                return !qualified ||
                    !(before.contains(term) || parent_text.contains(term) || preceding.contains(term));
            });
            if !person || ordinary || duty_subjects.contains(*term) || !mentioned || own() || role() {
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
            if defs.is_empty() {
                add(
                    "party",
                    e,
                    format!(
                        "{e} names a 「{term}」, defined only by {} in {}, which this law cannot import; that declaration must say `defines «…».«…»`, naming the term this law declares (`status \"delegated\"`) for it, and a declaration citing {e} must check the person with that term.",
                        names(&below),
                        below.first().and_then(|n| export.decl(n)).and_then(law_of).map(law_title).unwrap_or_default()
                    ),
                );
                continue;
            }
            add(
                "party",
                e,
                format!(
                    "{e} names a 「{term}」 (defined by {}), but no declaration citing {e} uses that definition. Check the person's status with it rather than assuming it or asking it as a separate input.",
                    names(&defs)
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
            let requirement =
                s.text.trim_end_matches('。').ends_with("でなければならない") || s.text.contains("となるには") ||
                    s.text.contains("するには、") ||
                    s.predicate.contains("計算し") ||
                    s.predicate.contains("算出し") ||
                    s.predicate.contains("算定し") ||
                    s.subject.as_ref().is_some_and(|c| leaves(c).iter().any(|o| o.ends_with("権利")));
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
                if matches!(subject, Coord::All(_)) && persons > 1 && duties.len() < obligors.len() && !parametric &&
                    !requirement {
                    add(
                        "obligors",
                        e,
                        format!(
                            "{e} puts the duty on each of {}; encode a duty for each (or one taking which of them as an input), so one's performance does not discharge the other's.",
                            obligors.iter().map(|o| format!("「{o}」")).collect::<Vec<_>>().join(" and ")
                        ),
                    );
                }
                let earlier = &node.text[..node.text.find(s.text.as_str()).unwrap_or(0)];
                let computation =
                    s.predicate.contains("計算し") || s.predicate.contains("算出し") || s.predicate.contains("算定し");
                let scope_types = situations_in_scope(&here_users);
                for raw in subject.leaves() {
                    let o = raw.trim_start_matches("当該").trim_start_matches("その");
                    if o.is_empty() || ["役員", "当事者", "第三者"].contains(&o) {
                        continue;
                    }
                    if o.starts_with('第') || o.starts_with("法第") || o.starts_with("同") || o.ends_with("権利") ||
                        computation {
                        continue;
                    }
                    if o != raw && (earlier.contains(o) || parent_text.contains(o) || preceding.contains(o)) {
                        continue;
                    }
                    let scope = scope_of(o);
                    let placed: Vec<(&str, Option<bool>)> = export.decls.iter().filter(|d| {
                        return rule_path(export, d).is_some() &&
                            (short(&d.name) == o || d.term.as_ref().is_some_and(|t| t.source == o) ||
                                d
                                    .term
                                    .as_ref()
                                    .is_some_and(
                                        |t| t.source.starts_with(&format!("{o}（")) && t.source.contains("をいう"),
                                    ) ||
                                sentence_defs.get(o).is_some_and(|ds| ds.contains(&d.name))) &&
                            function(d).is_some_and(|(_, ret, _)| is_truth(ret)) &&
                            in_scope(d, &scope) &&
                            callable_from(d, &here_users, &scope_types);
                    }).map(|d| (d.name.as_str(), rank(d))).collect();
                    let defs: Vec<&str> =
                        placed.iter().filter(|(_, r)| *r == Some(true)).map(|(n, _)| *n).collect();
                    let below: Vec<&str> = placed.iter().filter(|(n, r)| {
                        return *r == Some(false) && export.decl(n).is_some_and(|d| d.defines.is_empty());
                    }).map(|(n, _)| *n).collect();
                    if defs.iter().any(|d| reach.contains(d)) {
                        continue;
                    }
                    if defs.is_empty() && !below.is_empty() {
                        add(
                            "subject",
                            e,
                            format!(
                                "the duty in {e} falls on 「{o}」, defined only by {} in {}, which this law cannot import; that declaration must say `defines «…».«…»`, naming the term this law declares (`status \"delegated\"`) for it, and a declaration citing {e} must limit the duty with that term.",
                                names(&below),
                                below
                                    .first()
                                    .and_then(|n| export.decl(n))
                                    .and_then(law_of)
                                    .map(law_title)
                                    .unwrap_or_default()
                            ),
                        );
                        continue;
                    }
                    if defs.is_empty() {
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
            let counted_out = node.text.contains("算入しない") || parent_text.contains("算入しない");
            if filing && authority && days && !duties.is_empty() && !counted_out {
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
    for d in mine.iter().filter(|d| !d.defaulted.is_empty()) {
        for f in &d.defaulted {
            add(
                "field-default",
                &at(d),
                format!(
                    "field «{f}» of «{}» has a default value; a field is a question and a default is an answer nobody gave: remove the default and set the field in every test.",
                    short(&d.name)
                ),
            );
        }
    }
    for d in mine.iter().filter(|d| !d.situation) {
        let tys: Vec<(&str, &Ty)> = match &d.ir {
            Some(Decl::Structure { fields, .. }) => fields.iter().map(|f| (f.name.as_str(), &f.ty)).collect(),
            Some(Decl::Enum { ctors, .. }) => ctors
                .iter()
                .flat_map(
                    |c| c.fields.iter().filter(|p| !is_situation(&p.ty)).map(|p| (p.name.as_str(), &p.ty)),
                )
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
    let index = export.index();
    for d in mine.iter() {
        let (Some(term), Some((_, _, body))) = (&d.term, function(d)) else {
            continue
        };
        if !matches!(term.status, horei_api::TermStatus::Delegated | horei_api::TermStatus::External) ||
            horei_api::undecided_read(&index, body).is_some() {
            continue;
        }
        add(
            "undecided-reads-many",
            &at(d),
            format!(
                "«{}» is {} but its body reads more than one asked input; what combines them is reasoning this law does (hidden under the {} label). Either make it a spanned computed definition over one asked leaf (the input that stands for what is left undecided), or read one input.",
                short(&d.name),
                match term.status {
                    horei_api::TermStatus::External => "an external term",
                    _ => "a delegated term",
                },
                match term.status {
                    horei_api::TermStatus::External => "external",
                    _ => "delegated",
                }
            ),
        );
    }
    for d in mine.iter() {
        let Some((params, ret, _)) = function(d) else {
            continue
        };
        for t in &d.defines {
            let Some(target) = export.decl(&t.name) else {
                continue
            };
            if t.part || target.deps.contains(&d.name) {
                continue;
            }
            let Some((target_params, target_ret, _)) = function(target) else {
                continue
            };
            let rest = |ps: &[horei_api::Param]| -> Vec<Ty> {
                return ps.iter().map(|p| p.ty.clone()).filter(|ty| !is_situation(ty)).collect();
            };
            if rest(params) != rest(target_params) || ret != target_ret {
                add(
                    "defines-signature",
                    &at(d),
                    format!(
                        "«{}» says it defines «{}», but their types differ: after the situation it takes ({}) and returns {}, where the term takes ({}) and returns {}. A `defines` answers the term as declared, so take the same entities in the same order and return the same type.",
                        short(&d.name),
                        short(&t.name),
                        rest(params).iter().map(ty_text).collect::<Vec<_>>().join(", "),
                        ty_text(ret),
                        rest(target_params).iter().map(ty_text).collect::<Vec<_>>().join(", "),
                        ty_text(target_ret)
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
                    "«{}» takes {} different situations ({}); a provision reads one situation, so declare one that `extends` these (rename any clashing fields at their source) and take that. When the text lists provisions as alternatives (「次の各号に掲げる規定」: one of them applies, not all), declare instead an inductive whose constructors each name one listed provision and carry that provision's situation as their one argument (with the identity `Ref`s), and take that.",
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
                    if let Some(other) = fields_elsewhere(&key).filter(|o| {
                        return plain && (d.situation || export.decl(o).is_some_and(|x| x.situation));
                    }) {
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
                let stub = |x: &DeclExport| {
                    return x.term.as_ref().is_some_and(|t| {
                        matches!(t.status, horei_api::TermStatus::Delegated | horei_api::TermStatus::External)
                    });
                };
                if let Some(other) = functions_get(params, ret, body).filter(|other| {
                    let json = serde_json::to_string(body).unwrap_or_default();
                    let tiny = json.len() < 160 || json.starts_with("{\"call\":");
                    let o = export.decl(other);
                    let stubs = stub(d) || o.is_some_and(stub);
                    let other_imports_me = o.is_some_and(|x| module_imports(&x.module, module));
                    return !params.is_empty() && d.applies.is_none() && !tiny && !stubs && !other_imports_me;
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
                    let compound = ["者", "再委託", "再受託", "務"].iter().any(|x| after.starts_with(x));
                    read.push_str(if compound {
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
    let lead_len = |law_id: &str, path: &str| -> usize {
        if law_id != law.law_id {
            return 0;
        }
        let mut n = 0;
        let mut parent = path;
        while let Some((up, _)) = parent.rsplit_once('/') {
            parent = up;
            if let Some(x) = law.nodes.get(parent) {
                n += x.text.lines().map(str::trim).map(str::len).sum::<usize>() + 1;
            }
        }
        return n;
    };
    let locate = |text: &str, lead: usize, t: &horei_api::Term| -> Result<Option<usize>, String> {
        let spans = spans_of(t);
        let s = spans[0].as_str();
        let Some(c) = &t.context else {
            let body = text.get(lead..).unwrap_or("");
            return Ok(if text.matches(s).count() == 1 {
                text.find(s)
            } else if body.matches(s).count() == 1 {
                body.find(s).map(|i| lead + i)
            } else if own_line(text, lead, s) {
                Some(lead)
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
    let locate_all = |text: &str, lead: usize, t: &horei_api::Term| -> Option<Vec<(usize, usize)>> {
        let spans = spans_of(t);
        let first = locate(text, lead, t).ok().flatten()?;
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
        let Some(own) = provision_text(&l, &p) else {
            continue
        };
        if let Some(a) = &d.applies {
            let applied = provision_text(&a.law_id, &a.path);
            let applying: Vec<String> = if l == law.law_id {
                law.references(&p).into_iter().filter(|r| r.follows.starts_with("において準用")).filter_map(|r| {
                    return provision_text(r.law_id.as_deref()?, r.path.as_deref()?);
                }).collect()
            } else {
                Vec::new()
            };
            for (from, to) in a.readings.iter().filter(|(f, t)| {
                return !(own.contains(t.as_str()) || applying.iter().any(|x| x.contains(t.as_str()))) ||
                    applied.as_ref().is_some_and(|x| !x.contains(f.as_str()));
            }) {
                add(
                    "term-text",
                    &p,
                    format!(
                        "the reading 「{from}」→「{to}」 of «{}» does not fit: 「{to}」 must be wording of {p} or of the provision it cites as stating the 準用 (a stated 読み替え, or what the 準用 applies the provision to) and 「{from}」 wording of the applied provision.",
                        short(&d.name)
                    ),
                );
            }
        }
        let Some(text) = term_text(d) else {
            continue
        };
        let lead = lead_len(&l, &p);
        if let Err(e) = locate(&text, lead, term) {
            add(
                "term-text",
                &p,
                format!(
                    "the term 「{}」 of «{}»: {e}. `context` locates which occurrence of the span is meant: copy the surrounding wording, unique in the provision, that contains the span once.",
                    term.source,
                    short(&d.name)
                ),
            );
        } else if term.context.is_none() && text[lead..].matches(spans_of(term)[0].as_str()).count() > 1 &&
            !own_line(&text, lead, spans_of(term)[0].as_str()) {
            add(
                "term-text",
                &p,
                format!(
                    "the span 「{}」 of «{}» occurs {} times in the text of {p}, so which occurrence it is stays open (and its crossings go unchecked); add `context \"…\"`: the surrounding wording, unique in the provision, that contains the span once.",
                    spans_of(term)[0],
                    short(&d.name),
                    text[lead..].matches(spans_of(term)[0].as_str()).count()
                ),
            );
        }
        let name = short(&d.name);
        let bare = name.rsplit_once('_').map_or(name, |(_, n)| n);
        if spans_of(term).iter().all(|s| thin(s.trim())) {
            add(
                "thin-span",
                &p,
                format!(
                    "the term 「{}」 of «{name}» has no content of its own: a declaration means what its span says, so this one says nothing. An event's date is an `Option Date` fact of the event spanning the event's words; a relation spans the relation phrase; a condition spans the words that state it.",
                    spans_of(term).join("…")
                ),
            );
        }
        if !d.situation {
            let last = spans_of(term).last().map(|s| s.trim().to_owned()).unwrap_or_default();
            let last = main_clause(&last).to_owned();
            let negative_name = ["ない", "できない", "しない"].iter().any(|w| bare.ends_with(w));
            let positive_name =
                !negative_name && ["できる", "である", "する", "した", "有する"].iter().any(|w| bare.ends_with(w)) &&
                    !["違反する", "違反した", "反する"].iter().any(|w| bare.ends_with(w)) &&
                    !bare.contains("ない") &&
                    !bare.contains("ずに");
            let negative_span =
                ["ない", "できない", "ず"].iter().any(|w| last.ends_with(w)) && !last.ends_with("なければならない");
            let any_negative = spans_of(term).iter().any(|s| s.contains("ない") || s.contains("ず"));
            if positive_name && negative_span {
                add(
                    "polarity",
                    &p,
                    format!(
                        "«{name}» is named as holding (…{}) but its span 「{last}」 states the negation; name the declaration as the text states it (or span the words whose polarity the name has).",
                        bare.chars().rev().take(4).collect::<Vec<char>>().into_iter().rev().collect::<String>()
                    ),
                );
            } else if negative_name && !any_negative {
                add(
                    "polarity",
                    &p,
                    format!(
                        "«{name}» is named as a negation but no span of its term 「{}」 has 「ない」「ず」; name the declaration as the text states it (or span the words that state the negation).",
                        spans_of(term).join("…")
                    ),
                );
            }
        }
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
        let in_text = in_order(&text, &spans_of(term), locate(&text, lead, term).ok().flatten());
        if let Some(span) = term.paraphrase.as_ref().filter(|_| in_text.is_ok()) {
            add(
                "term-text",
                &p,
                format!(
                    "the term 「{}」 of «{}» is in the text, so drop its `paraphrase \"{span}\"`: a term is the cited text's own wording.",
                    term.source,
                    short(&d.name)
                ),
            );
        } else if let Err(gap) = in_text {
            add(
                "term-text",
                &p,
                format!(
                    "the term 「{}」 of «{}» is not in the text of provision {p}{}; a term is a span of the cited text, copied exactly (a note telling two identical spans apart goes in `context \"…\"`, and `paraphrase` is not accepted; several spans may only skip coordinated alternatives, 「合併」「の認可」 over 「合併又は解散の認可」, never a modifier or a long stretch that merely contains a coordinator). If the text has no wording for it, it is invented: remodel it as what the text states, or remove it.",
                    term.source,
                    short(&d.name),
                    gap
                        .map(|g| format!(" (its spans skip 「{g}」, which is not a coordinated alternative)"))
                        .unwrap_or_default()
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
            let frames_the_fact =
                export
                    .decl(&format!("{}.«{}»", fact.owner, fact.field))
                    .and_then(|m| m.term.as_ref())
                    .zip(d.term.as_ref())
                    .is_some_and(
                        |(ft, dt)| dt.source.len() > ft.source.len() && dt.source.contains(ft.source.as_str()),
                    );
            if frames_the_fact {
                continue;
            }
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
    for d in mine.iter().filter(|d| d.invariant) {
        let situation_first = function(d).is_some_and(|(params, ret, _)| {
            let is_sit =
                |p: &horei_api::Param| matches!(
                    &p.ty,
                    Ty::Named { name, .. }
                    if export.decl(name).is_some_and(|x| x.situation)
                );
            return params.first().is_some_and(is_sit) && !params.iter().skip(1).any(is_sit) && is_truth(ret);
        });
        if !situation_first {
            add(
                "invariant-form",
                &at(d),
                format!(
                    "«{}» is marked `invariant` but is not a proposition of a situation: an invariant takes the situation first, then the entities (`Ref`) and values it ranges over, and returns `Prop`, with IR.",
                    short(&d.name)
                ),
            );
        }
    }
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
        if d.term.is_none() && !by_article(d) && !spanned_ctors && !duty_met && !d.invariant {
            add(
                "term-missing",
                &at(d),
                format!(
                    "«{}» states something about the law but has no term; give it the span of the text it encodes (`term \"…\"`; wording that is not contiguous is several spans in text order). If no wording says it, it is invented: remodel it as what the text states, or remove it.{}",
                    short(&d.name),
                    hint(&d.name, path_of(d).filter(|(l, _)| *l == law.law_id).map(|(_, p)| p))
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
        let Some((home_law, home)) = path_of(d) else {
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
        if home_law != law.law_id {
            for (f, p) in &cited {
                add(
                    "situation-span",
                    p,
                    format!(
                        "«{f}» of «{}» cites {p} of this law, but the situation is declared at {home} of {home_law}; a situation holds the facts of its own provision, so declare this fact in a situation of this law (cited at {p}) and let the borrowing situation extend it.",
                        short(&d.name)
                    ),
                );
            }
            continue;
        }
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
            if !within(&exact, &home) {
                add(
                    "situation-span",
                    &home,
                    format!(
                        "«{}» cites {home}, but the provision holding all its facts is {exact}; cite {exact} (or a provision containing it).",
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
            let (l, p) = path_of(d)?;
            let own = provision_text(&law.law_id, &p)?.len();
            return locate_all(
                &term_text(d)?,
                lead_len(&l, &p),
                d.term.as_ref()?,
            ).filter(|r| r.iter().all(|(i, _)| *i < own));
        })();
        positions.borrow_mut().insert(d.name.clone(), at.clone());
        return at;
    };
    let projection = |d: &DeclExport| rule_path(export, d).is_none();
    let module_depends = |from: &str, to: &str| -> bool {
        return export.decls.iter().filter(|d| d.module == from).any(|d| {
            return d
                .deps
                .iter()
                .chain(d.parents.iter())
                .any(|n| export.decl(n).is_some_and(|x| x.module == to));
        });
    };
    let route = |d: &DeclExport| -> BTreeSet<(String, String)> {
        let Some(t) = &d.applies else {
            return BTreeSet::new();
        };
        return d.deps.iter().filter_map(|n| export.decl(n)).filter(|x| {
            return x.applies.as_ref().is_some_and(|y| y.law_id == t.law_id && y.path == t.path);
        }).filter_map(path_of).filter(|p| Some(p) != path_of(d).as_ref()).collect();
    };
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
                let (field, decl) = if projection(a) {
                    (a, b)
                } else {
                    (b, a)
                };
                if field.module != decl.module && module_depends(&decl.module, &field.module) {
                    continue;
                }
            }
            let (la, lb) = (at_of(a), at_of(b));
            let target = |d: &DeclExport| d.applies.as_ref().map(|x| (x.law_id.clone(), x.path.clone()));
            if target(a) != target(b) && (la.is_none() || lb.is_none()) {
                continue;
            }
            if target(a).is_some() && target(a) == target(b) && route(a) != route(b) {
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
    for article in articles
        .iter()
        .filter(|a| own_article.as_ref().is_none_or(|o| o == *a))
        .filter(|_| module.contains(&format!("L{}.", law.law_id))) {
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

fn definiendum(source: &str, paren: impl FnOnce(&str) -> Option<String>) -> Option<String> {
    let s = source.trim().trim_end_matches('。');
    if !s.ends_with("をいう") {
        return None;
    }
    let Some(i) = s.find("とは") else {
        return paren(s);
    };
    let head = &s[..i];
    let head = head.rsplit('、').next().unwrap_or(head);
    let head = head.rsplit("において").next().unwrap_or(head);
    let head = head.trim_matches(|c| c == '「' || c == '」');
    return Some(head.to_owned()).filter(|h| !h.is_empty());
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

fn imports(export: &Export) -> BTreeMap<String, BTreeSet<String>> {
    let mut hierarchy: BTreeMap<String, BTreeSet<String>> = BTreeMap::new();
    let find = |title: &str| export.instruments.iter().find(|i| i.title == title).map(|i| i.law_id.clone());
    for i in &export.instruments {
        let above: Vec<Option<String>> = if let Some(stem) = i.title.strip_suffix("施行令") {
            vec![find(stem)]
        } else if let Some(stem) = i.title.strip_suffix("施行規則") {
            vec![find(stem), find(&format!("{stem}施行令"))]
        } else {
            vec![]
        };
        hierarchy.entry(i.law_id.clone()).or_default().extend(above.into_iter().flatten());
    }
    let mut direct = hierarchy.clone();
    for d in &export.decls {
        let Some(l) = law_of(d) else {
            continue
        };
        for m in d.deps.iter().filter_map(|x| export.decl(x)).filter_map(law_of).filter(|m| *m != l) {
            direct.entry(l.to_owned()).or_default().insert(m.to_owned());
        }
    }
    let close = |graph: &BTreeMap<String, BTreeSet<String>>, from: &str| -> BTreeSet<String> {
        let mut seen: BTreeSet<String> = BTreeSet::new();
        let mut todo: Vec<&str> = vec![from];
        while let Some(n) = todo.pop() {
            for m in graph.get(n).into_iter().flatten() {
                if seen.insert(m.clone()) {
                    todo.push(m);
                }
            }
        }
        seen.remove(from);
        return seen;
    };
    let mut out: BTreeMap<String, BTreeSet<String>> = BTreeMap::new();
    for l in direct.keys() {
        let mut reach = close(&direct, l);
        reach.retain(|m| !close(&hierarchy, m).contains(l));
        out.insert(l.clone(), reach);
    }
    return out;
}

fn in_order(text: &str, spans: &[String], start: Option<usize>) -> Result<(), Option<String>> {
    let Some(first) = spans.first() else {
        return Ok(());
    };
    let starts: Vec<usize> = match start {
        Some(i) if text.get(i..).is_some_and(|t| t.starts_with(first.as_str())) => vec![i],
        _ => text.match_indices(first.as_str()).map(|(i, _)| i).collect(),
    };
    if starts.is_empty() {
        return Err(None);
    }
    let mut outcome = Ok(());
    for (n, at) in starts.iter().enumerate() {
        let r = 'from: {
            let mut from = *at;
            for (k, s) in spans.iter().enumerate() {
                let Some(i) = text[from..].find(s.as_str()) else {
                    break 'from Err(None);
                };
                let gap = parse::strip_parens(&text[from .. from + i]).outer;
                let gap = gap.as_str();
                let coordinators = ["又は", "若しくは", "及び", "並びに", "とともに", "かつ"];
                let edge = gap.trim().trim_matches('、');
                let coordinated =
                    gap.chars().all(char::is_whitespace) ||
                        coordinators.iter().any(|c| edge.starts_with(c) || edge.ends_with(c)) ||
                        ((coordinators.iter().any(|c| gap.contains(c)) || gap.contains('、')) &&
                            (gap.chars().count() <= 20 || !{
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
                    break 'from Err(Some(text[from .. from + i].to_owned()));
                }
                from += i + s.len();
            }
            Ok(())
        };
        if r.is_ok() {
            return r;
        }
        if n == 0 {
            outcome = r;
        }
    }
    return outcome;
}

fn is_truth(ty: &Ty) -> bool {
    matches!(ty, Ty::Prop | Ty::Bool)
}

fn is_word(c: char) -> bool {
    return matches!(c, '\u{4E00}'..= '\u{9FFF}' | '\u{30A0}'..= '\u{30FF}' | '々');
}

fn law_of(d: &DeclExport) -> Option<&str> {
    return match d.module.strip_prefix("Law.L").and_then(|m| m.split('.').next()) {
        Some(id) if !id.is_empty() => Some(id),
        _ => d.provision.as_ref().map(|p| p.instrument.law_id.as_str()),
    };
}

pub struct LawIndex<'a> {
    pub base: Context,
    pub facts_cache: std::sync::OnceLock<horei_eval::Facts>,
    pub fields_cache: std::sync::OnceLock<FieldOwners>,
    pub functions_cache: std::sync::OnceLock<std::collections::HashMap<u64, Vec<(String, String)>>>,
    pub imports_cache: std::sync::OnceLock<BTreeMap<String, BTreeSet<String>>>,
    pub law_id: String,
    pub nodes: BTreeMap<String, &'a Node>,
    pub others: BTreeMap<String, BTreeMap<String, String>>,
    pub sentences_cache: std::sync::OnceLock<BTreeMap<String, Vec<String>>>,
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
            imports_cache: Default::default(),
            sentences_cache: Default::default(),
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

fn main_clause(span: &str) -> &str {
    return match span.find("。ただし、") {
        Some(i) if i > 0 => &span[..i],
        _ => span,
    };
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

fn own_line(text: &str, lead: usize, s: &str) -> bool {
    return text.get(lead..).and_then(|b| b.lines().next()).is_some_and(|line| line == s);
}

fn party_mentions(text: &str, term: &str) -> Vec<(usize, bool)> {
    let mut out = Vec::new();
    let mut from = 0;
    while let Some(i) = text[from..].find(term) {
        let start = from + i;
        let end = start + term.len();
        from = end;
        let before = &text[..start];
        let qualified = ["当該", "その", "同号の", "同項の"].iter().any(|q| before.ends_with(q));
        if !qualified && before.chars().next_back().is_some_and(is_word) {
            continue;
        }
        if ["に規定する", "に定める", "に掲げる", "となる"].iter().any(|q| before.ends_with(q)) {
            continue;
        }
        let rest = &text[end..];
        if ["は", "が", "と", "に対し", "から", "を", "に係る", "である"].iter().any(|p| rest.starts_with(p)) &&
            !rest.starts_with("とする") &&
            !rest.starts_with("という") {
            out.push((start, qualified));
        }
    }
    return out;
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
                if d.is_some_and(|x| x.situation) || !seen.insert(name.clone()) {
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

fn thin(span: &str) -> bool {
    if ["とき", "があつた", "その旨", "係る", "当該", "を行う", "に対する", "者", "を", "に", "の", "日", "あらかじめ"].contains(&span) {
        return true;
    }
    let n = span.chars().count();
    return n > 0 && n <= 4 && span.chars().all(|c| ('ぁ' ..= 'ゖ').contains(&c) || c == 'ー');
}

fn ty_text(ty: &Ty) -> String {
    return match ty {
        Ty::Bool => "Bool".to_owned(),
        Ty::Date => "Date".to_owned(),
        Ty::Int => "Int".to_owned(),
        Ty::Nat => "Nat".to_owned(),
        Ty::Prop => "Prop".to_owned(),
        Ty::Rat => "Rat".to_owned(),
        Ty::Var { name } => name.clone(),
        Ty::Option { elem } => format!("Option ({})", ty_text(elem)),
        Ty::List { elem } => format!("List ({})", ty_text(elem)),
        Ty::Fn { params, ret } => format!(
            "{} → {}",
            params.iter().map(ty_text).collect::<Vec<_>>().join(" → "),
            ty_text(ret)
        ),
        Ty::Named { name, args } => {
            let mut s = short(name).to_owned();
            if name == "Horei.Ref" {
                s = "Ref".to_owned();
            }
            for a in args {
                s.push(' ');
                s.push_str(&ty_text(a));
            }
            s
        },
    };
}

fn within(path: &str, root: &str) -> bool {
    return path == root || path.starts_with(&format!("{root}/"));
}
