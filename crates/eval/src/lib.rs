#[cfg(test)]
mod tests {
    use {
        horei_api::{
            DefinitionRole,
            Selection,
        },
        super::*,
    };

    const APPLICANT: &str = "«銀行法».«登録申請者»";
    const REFUSAL: &str = "«銀行法».«登録拒否事由»";

    #[test]
    fn a_date_selects_the_law_in_force() {
        let export = load_fixture();
        assert!(!export.views.iter().all(|v| v.vectors.is_empty()));
        let id = |date: &str| export.in_force(date).map(|v| v.id.as_str());
        assert_eq!(id("2021-12-31"), None);
        assert_eq!(id("2022-04-01"), Some("令和四年改正"));
        assert_eq!(id("2024-03-31"), Some("令和四年改正"));
        assert_eq!(id("2030-01-01"), Some("令和六年改正"));
        let young = examinee(19, false, None);
        assert_eq!(passes(&export, young.clone(), 60), Value::Bool(true));
        let y2022 = export.view("令和四年改正").unwrap();
        assert_eq!(passes(&y2022, young, 60), Value::Bool(false));
        let y2024 = export.view("令和六年改正").unwrap();
        assert_eq!(passes(&y2024, examinee(30, false, None), 60), Value::Unknown);
        assert_eq!(passes(&y2024, examinee(30, false, Some(true)), 60), Value::Bool(true));
        let form = Interpreter::new(&y2024).form("«試験法».«合格»").unwrap();
        let facts = serde_json::to_string(&form).unwrap();
        assert!(facts.contains("講習修了"), "{facts}");
        let licence = y2024.decl("«免許法».«免許を受けられる»").unwrap();
        assert_eq!(licence.module, "Fixture.Licence");
        let revision = |c: &Export| {
            let d = c.decl("«試験法».«合格»").unwrap();
            return d.provision.as_ref().unwrap().instrument.revision_id.clone();
        };
        assert_eq!(revision(&export), "20200401_000000000000000");
        assert_eq!(revision(&y2024), "20240401_FIXTUREA002");
    }

    #[test]
    fn an_undecided_term_asks_one_question_of_its_own() {
        let decl = |name: &str, status: &str| {
            return serde_json::from_value::<DeclExport>(serde_json::json!({
                "name": name,
                "module": "M",
                "kind": "def",
                "type": "Prop",
                "term": {
                    "source": name,
                    "status": status
                },
            })).unwrap();
        };
        let decls = [decl("case", "external"), decl("rule", "defined")];
        let index: BTreeMap<&str, &DeclExport> = decls.iter().map(|d| (d.name.as_str(), d)).collect();
        let read = |body: serde_json::Value| undecided_read(&index, &serde_json::from_value(body).unwrap());
        let field = |v: &str, f: &str| serde_json::json!({
            "proj": {
                "target": {
                    "var": {
                        "name": v
                    }
                },
                "field": f
            }
        });
        let call = |f: &str, arg: serde_json::Value| serde_json::json!({
            "call": {
                "fn": f,
                "args":[arg]
            }
        });
        let and = |a, b| serde_json::json!({
            "and": {
                "left": a,
                "right": b
            }
        });
        let own = Some(Some(("c".to_string(), vec!["own".to_string()])));
        assert_eq!(read(and(call("case", field("c", "kind")), field("c", "own"))), own);
        assert_eq!(read(and(call("rule", serde_json::json!({
            "var": {
                "name": "c"
            }
        })), field("c", "own"))), own);
        assert_eq!(read(and(call("rule", field("c", "other")), field("c", "own"))), None);
        let list = Some(Some(("x".to_string(), vec!["list".to_string()])));
        assert_eq!(read(and(field("c", "番号"), field("x", "list"))), list);
        let exists = serde_json::json!({
            "exists": {
                "var": "e",
                "over": field("x", "list"),
                "body": field("e", "n")
            }
        });
        assert_eq!(read(exists), list);
        assert_eq!(read(and(field("c", "a"), field("c", "b"))), None);
    }

    #[test]
    fn applications_carry_their_readings() {
        let export = load_fixture();
        let d = export.decl("«試験法».«再受験者の年齢要件»").expect("fixture 準用 declaration");
        let a = d.applies.as_ref().expect("applies record");
        assert_eq!(a.law_id, "FIXTURE0001");
        assert_eq!(a.path, "2/1/1");
        assert_eq!(a.readings, vec![("十八歳".to_string(), "二十歳".to_string())]);
    }

    #[test]
    fn bills_combine_or_conflict() {
        let export = load_fixture();
        let bills: Vec<&str> = export.bills().map(|v| v.id.as_str()).collect();
        assert_eq!(bills.len(), 3, "{bills:?}");
        assert_eq!(export.with_bills(&[]), Selection::Enacted);
        let trained = examinee(30, false, Some(true));
        let barred = examinee(30, true, Some(true));
        let Selection::View(mark) = export.with_bills(&["合格点法案"]) else {
            panic!("the pass mark bill has a view")
        };
        let mark = export.view(&mark.id).unwrap();
        assert_eq!(passes(&mark, trained.clone(), 65), Value::Bool(false));
        assert_eq!(passes(&mark, barred.clone(), 70), Value::Bool(false));
        let Selection::View(both) = export.with_bills(&["欠格廃止法案", "合格点法案"]) else {
            panic!("independent bills combine")
        };
        assert!(both.removed.contains(&"«試験法».«欠格でない»".to_string()));
        let both = export.view(&both.id).unwrap();
        assert!(both.decl("«試験法».«欠格でない»").is_none());
        assert_eq!(passes(&both, barred.clone(), 65), Value::Bool(false));
        assert_eq!(passes(&both, barred, 70), Value::Bool(true));
        for choice in [vec!["合格点法案", "筆記免除法案"], vec!["合格点法案", "筆記免除法案", "欠格廃止法案"]] {
            let Selection::Conflict(c) = export.with_bills(&choice) else {
                panic!("{choice:?} should conflict")
            };
            assert!(c.reason.contains("合格"), "{}", c.reason);
        }
        assert_eq!(export.with_bills(&["no such bill"]), Selection::NotBuilt);
    }

    #[test]
    fn cited_declarations_never_silently_lose_ir() {
        for export in [load(), load_fixture()] {
            let missing: Vec<(&str, &str)> =
                export
                    .decls
                    .iter()
                    .filter_map(|d| d.ir_error.as_deref().map(|e| (d.name.as_str(), e)))
                    .collect();
            assert!(missing.is_empty(), "declarations without IR: {missing:?}");
        }
    }

    #[test]
    fn conditional_values_short_circuit_and_order_questions() {
        let export = load_fixture();
        let interp = Interpreter::new(&export);
        let fee = "«試験法».«受験料»";
        let evaluate = |x: Value| {
            let mut inputs = BTreeMap::new();
            inputs.insert("x".to_string(), x);
            return interp.evaluate(fee, &inputs).unwrap();
        };
        let child = rec("«試験法».«受験者»", &[("年齢", Value::Nat(17u64.into())), ("欠格", Value::Unknown)]);
        let result = evaluate(child);
        assert_eq!(result.value, Value::None);
        assert!(result.needed.is_empty() && result.next.is_empty());
        let adult = rec("«試験法».«受験者»", &[("年齢", Value::Nat(19u64.into())), ("欠格", Value::Unknown)]);
        let result = evaluate(adult);
        assert_eq!(result.value, Value::Some(Box::new(Value::Nat(1190u64.into()))));
        assert!(result.needed.is_empty() && result.next.is_empty());
        let unknown_age = rec("«試験法».«受験者»", &[("欠格", Value::Bool(false))]);
        let result = evaluate(unknown_age);
        assert_eq!(result.value, Value::Unknown);
        assert_eq!(names(&result.next), ["x.年齢"]);
    }

    #[test]
    fn constructor_cases_ask_only_for_the_selected_fields() {
        let export = load_fixture();
        let interp = Interpreter::new(&export);
        let evaluate = |value| {
            let mut inputs = BTreeMap::new();
            inputs.insert("x".to_string(), value);
            return interp.evaluate("«試験法».«支払総額»", &inputs).unwrap();
        };
        let payment = |name: &str, args| Value::Ctor {
            ty: "«試験法».«支払い»".into(),
            name: name.into(),
            args: args,
        };
        let result = evaluate(payment("分割", vec![Value::Nat(1200u64.into()), Value::Nat(3u64.into())]));
        assert_eq!(result.value, Value::Some(Box::new(Value::Nat(3600u64.into()))));
        assert!(result.needed.is_empty());
        let result = evaluate(payment("非課税", vec![]));
        assert_eq!(result.value, Value::None);
        assert!(result.needed.is_empty() && result.next.is_empty());
        let result = evaluate(payment("現金", vec![]));
        assert_eq!(result.value, Value::Some(Box::new(Value::Unknown)));
        assert_eq!(names(&result.next), ["x[0]"]);
        let result = evaluate(Value::Unknown);
        assert_eq!(result.value, Value::Unknown);
        assert_eq!(names(&result.next), ["x"]);
    }

    #[test]
    fn definitions_are_exported_stated_or_called_with_their_role() {
        let export = load_fixture();
        let defines = |n: &str| {
            let mut v: Vec<(String, bool)> =
                export.decl(n).unwrap().defines.iter().map(|d| (d.name.clone(), d.part)).collect();
            v.sort();
            return v;
        };
        assert_eq!(
            defines("«免許法施行令».«手数料の額»"),
            [("«免許法».«手数料»".to_string(), false), ("«免許法».«手数料を納付した»".to_string(), true)]
        );
        assert_eq!(defines("«免許法施行令».«現金で納付した»"), [("«免許法».«手数料を納付した»".to_string(), false)]);
        assert!(defines("«免許法».«手数料»").is_empty());
        let roles = |n: &str| export.decl(n).unwrap().defines.iter().map(|d| d.role).collect::<Vec<_>>();
        assert_eq!(roles("«免許法施行令».«現金で納付した»"), [DefinitionRole::FillIn]);
        assert_eq!(defines("«免許事務ガイドライン».«現金による納付»"), [("«免許法施行令».«現金で納付した»".to_string(), false)]);
        assert_eq!(roles("«免許事務ガイドライン».«現金による納付»"), [DefinitionRole::Reading]);
    }

    #[test]
    fn every_function_has_a_form() {
        for export in [load(), load_fixture()] {
            let interp = Interpreter::new(&export);
            for d in export.decls.iter().filter(|d| has_form(d)) {
                interp.form(&d.name).unwrap_or_else(|e| panic!("{}: {e}", d.name));
            }
        }
    }

    #[test]
    fn every_view_agrees_with_lean() {
        for export in [load(), load_fixture()] {
            for v in &export.views {
                let corpus = export.view(&v.id).unwrap();
                let bad = check_vectors(&corpus);
                assert!(bad.is_empty(), "{}: {}", v.id, serde_json::to_string_pretty(&bad).unwrap());
                let interp = Interpreter::new(&corpus);
                for d in &corpus.decls {
                    if has_form(d) {
                        interp.form(&d.name).unwrap_or_else(|e| panic!("{}: {}: {e}", v.id, d.name));
                    }
                    for dep in &d.deps {
                        assert!(
                            corpus.decl(dep).is_some(),
                            "{}: {} uses {dep}, which the view does not have",
                            v.id,
                            d.name
                        );
                    }
                }
            }
        }
    }

    #[test]
    fn exact_numbers_use_lossless_wire_values() {
        let export = load_fixture();
        let interp = Interpreter::new(&export);
        let evaluate = |fn_: &str, inputs: &[(&str, Value)]| {
            let inputs = inputs.iter().map(|(name, value)| (name.to_string(), value.clone())).collect();
            return interp.evaluate(fn_, &inputs).unwrap();
        };
        let result = evaluate("«試験法».«大きな額»", &[("x", Value::Nat(2u64.into()))]);
        let expected: Nat = "1844674407370955161800000000000000000000".parse().unwrap();
        assert_eq!(result.value, Value::Nat(expected.clone()));
        assert_eq!(serde_json::to_value(&result.value).unwrap(), serde_json::json!({
            "nat": expected.to_string()
        }));
        assert_eq!(serde_json::from_str::<Value>("{\"nat\":5}").unwrap(), Value::Nat(5u64.into()));
        let result =
            evaluate("«試験法».«議決権保有割合»", &[("保有数", Value::Nat(1u64.into())), ("総数", Value::Nat(20u64.into()))]);
        assert_eq!(result.value, Value::Rat("1/20".parse().unwrap()));
        let result = evaluate("«試験法».«整数商»", &[("a", Value::Int((-12).into())), ("b", Value::Int(7.into()))]);
        assert_eq!(result.value, Value::Int((-2).into()));
    }

    fn examinee(age: u64, disqualified: bool, trained: Option<bool>) -> Value {
        let mut fields = vec![("年齢", Value::Nat(age.into())), ("欠格", Value::Bool(disqualified))];
        if let Some(t) = trained {
            fields.push(("講習修了", Value::Bool(t)));
        }
        return rec("«試験法».«受験者»", &fields);
    }

    #[test]
    fn exports_are_in_the_format_this_crate_reads() {
        for export in [load(), load_fixture()] {
            assert_eq!(export.ir_version, horei_api::IR_VERSION);
        }
        let newer = format!(r#"{{"irVersion": {}, "decls": [{{"unknown": true}}]}}"#, horei_api::IR_VERSION + 1);
        assert!(matches!(Export::from_json(&newer), Err(horei_api::ExportError::Version { .. })));
    }

    #[test]
    fn fixture_citations_resolve_in_its_snapshots() {
        let dir = std::env::var("HOREI_FIXTURE_SNAPSHOTS").unwrap_or_else(|_| {
            return concat!(env!("CARGO_MANIFEST_DIR"), "/../../lean/Fixture/snapshots").into();
        });
        const CITABLE: [&str; 6] = ["Article", "Paragraph", "Item", "Subitem1", "Subitem2", "Subitem3"];

        fn walk(n: roxmltree::Node, prefix: Option<&str>, out: &mut BTreeSet<String>) {
            let tag = n.tag_name().name();
            let path = match (CITABLE.contains(&tag), n.attribute("Num")) {
                (true, Some(num)) => Some(match prefix {
                    Some(p) if tag != "Article" => format!("{p}/{num}"),
                    _ => num.to_string(),
                }),
                _ => None,
            };
            if let Some(p) = &path {
                out.insert(p.clone());
            }
            for c in n.children().filter(|c| c.is_element()) {
                walk(c, path.as_deref().or(prefix), out);
            }
        }

        let elements = |law_id: &str, revision: &str| -> BTreeSet<String> {
            let file = format!("{dir}/{law_id}_{revision}.xml");
            let xml = std::fs::read_to_string(&file).unwrap_or_else(|e| panic!("{file}: {e}"));
            let doc = roxmltree::Document::parse(&xml).unwrap();
            let mut out = BTreeSet::new();
            if let Some(main) = doc.descendants().find(|d| d.has_tag_name("MainProvision")) {
                walk(main, None, &mut out);
            }
            return out;
        };
        let fixture = load_fixture();
        let mut states = vec![("base".to_string(), fixture.clone())];
        for v in &fixture.views {
            states.push((v.id.clone(), fixture.view(&v.id).unwrap()));
        }
        let mut missing = Vec::new();
        for (state, corpus) in &states {
            for d in &corpus.decls {
                let Some(p) = &d.provision else {
                    continue
                };
                let Some(i) =
                    corpus
                        .instruments
                        .iter()
                        .find(|i| i.law_id == p.instrument.law_id && !i.revision_id.is_empty()) else {
                        continue;
                    };
                if !elements(&i.law_id, &i.revision_id).contains(&p.path()) {
                    missing.push(format!("{state}: {} cites {}", d.name, p.path()));
                }
            }
        }
        assert!(missing.is_empty(), "citations without an element: {missing:#?}");
    }

    #[test]
    fn form_fields_carry_facts_and_terms() {
        let export = load();
        let interp = Interpreter::new(&export);

        fn find<'f>(f: &'f FormField, path: &[&str]) -> &'f FormField {
            let Some((head, rest)) = path.split_first() else {
                return f;
            };
            let FieldKind::Record { fields, .. } = &f.kind else {
                panic!("{} is not a record", f.name)
            };
            return find(
                fields.iter().find(|x| x.name == *head).unwrap_or_else(|| panic!("no field {head} in {}", f.name)),
                rest,
            );
        }

        let form = interp.form(REFUSAL).unwrap();
        let x = form.iter().find(|f| f.name == "x").unwrap();
        let kind = find(x, &["人", "種別"]);
        let fact = kind.fact.as_ref().unwrap();
        assert_eq!(fact.to_string(), "«民法».«人».種別");
        let mut terms: Vec<&str> = kind.terms.iter().map(|t| t.term.source.as_str()).collect();
        terms.sort();
        assert_eq!(terms, ["個人", "外国法人", "法人"]);
        assert!(kind.terms.iter().all(|t| t.term.status == horei_api::TermStatus::External));
        let other = interp.form("«銀行法».«登録申請書が要件を満たす»").unwrap();
        let p = other.iter().find(|f| f.name == "p").unwrap();
        assert_eq!(find(p, &["種別"]).fact, kind.fact);
        let basis = find(x, &["内閣府令で定める基準に適合する財産的基礎を有する"]);
        assert_eq!(basis.terms.len(), 1);
        assert_eq!(basis.terms[0].decl, "«銀行法».«イ_財産的基礎を有する»");
        assert!(basis.terms[0].direct);
        assert_eq!(basis.terms[0].term.status, horei_api::TermStatus::Delegated);
        let false_statement = find(x, &["申請書等に重要事項の虚偽記載又は重要事実の記載欠落がある"]);
        assert_eq!(false_statement.terms.len(), 1);
        assert_eq!(false_statement.terms[0].decl, "«銀行法».«第五十二条の六十一の五_登録申請書等の重要な虚偽記載等»");
        assert_eq!(false_statement.terms[0].term.status, horei_api::TermStatus::OpenTextured);
        let revocations = find(x, &["受けた登録取消し処分"]);
        assert!(revocations.fact.is_some() && revocations.terms.is_empty());
    }

    fn has_form(d: &DeclExport) -> bool {
        fn askable(ty: &Ty) -> bool {
            return match ty {
                Ty::Var { .. } | Ty::Fn { .. } => false,
                Ty::Option { elem } | Ty::List { elem } => askable(elem),
                Ty::Named { args, .. } => args.iter().all(askable),
                _ => true,
            };
        }

        return match &d.ir {
            Some(Decl::Function { params, .. }) => {
                d.kind != "helper" && params.iter().all(|p| askable(&p.ty))
            },
            _ => false,
        };
    }

    #[test]
    fn helpers_recurse_deeply_and_on_unknowns() {
        let export = load_fixture();
        let interp = Interpreter::new(&export);
        let deep = |n: u64| {
            return interp.apply("«試験法».«深い再帰»", &[Expr::NatLit { value: Nat::from(n) }]);
        };
        let n = (MAX_DEPTH - 10) as u64;
        assert_eq!(deep(n).unwrap().value, Value::Nat(Nat::from(n * (n + 1) / 2)));
        assert!(matches!(deep(MAX_DEPTH as u64 + 10), Err(Error::Depth(MAX_DEPTH))));
        let application = |scores: Value| {
            let mut inputs = BTreeMap::new();
            inputs.insert("x".to_string(), rec("«試験法».«申請»", &[("点数", scores)]));
            return interp.evaluate("«試験法».«合格数»", &inputs).unwrap();
        };
        let r = application(Value::Unknown);
        assert_eq!(r.value, Value::Unknown);
        assert_eq!(names(&r.next), ["x.点数"]);
        let r = application(Value::List(vec![Value::Unknown, Value::Nat(70u64.into())]));
        assert_eq!(r.value, Value::Unknown);
        assert_eq!(names(&r.next), ["x.点数[0]"]);
        let r = application(Value::List(vec![Value::Nat(59u64.into()), Value::Nat(70u64.into())]));
        assert_eq!(r.value, Value::Nat(1u64.into()));
    }

    fn load() -> Export {
        let path = std::env::var("HOREI_CORPUS").unwrap_or_else(|_| {
            return concat!(env!("CARGO_MANIFEST_DIR"), "/../../lean/nosync/build/corpus.json").into();
        });
        let s = std::fs::read_to_string(&path).unwrap_or_else(|e| {
            panic!("cannot read corpus at {path}: {e}. Run `lake build` in lean/ or set HOREI_CORPUS.")
        });
        return Export::from_json(&s).expect("corpus.json does not match horei-api types");
    }

    fn load_fixture() -> Export {
        let path = match std::env::var("HOREI_CORPUS") {
            Ok(p) => std::path::Path::new(&p).with_file_name("fixture.json"),
            Err(_) => concat!(env!("CARGO_MANIFEST_DIR"), "/../../lean/nosync/build/fixture.json").into(),
        };
        let s = std::fs::read_to_string(&path).unwrap_or_else(|e| {
            panic!("cannot read {}: {e}. Run `lake build` in lean/.", path.display())
        });
        return Export::from_json(&s).expect("fixture.json does not match horei-api types");
    }

    fn names(paths: &[InputPath]) -> Vec<String> {
        return paths.iter().map(ToString::to_string).collect();
    }

    #[test]
    fn next_asks_conditions_before_what_they_guard() {
        let export = load();
        let interp = Interpreter::new(&export);
        let ask = |fields: &[(&str, Value)]| {
            let mut inputs = BTreeMap::new();
            inputs.insert("x".to_string(), rec(APPLICANT, fields));
            return interp.evaluate(REFUSAL, &inputs).unwrap();
        };
        let corporate = "x.法人としての事実.";
        let individual = "x.個人としての事実.";
        let r = ask(&[]);
        let (needed, next) = (names(&r.needed), names(&r.next));
        assert!(next.iter().any(|p| p == "x.人.種別"), "{next:?}");
        assert!(!next.iter().any(|p| p.starts_with(corporate) || p.starts_with(individual)), "{next:?}");
        assert!(needed.iter().any(|p| p.starts_with(corporate)), "{needed:?}");
        assert!(next.iter().all(|p| needed.contains(p)));
        let r = ask(&[("人", person("内国法人"))]);
        let (needed, next) = (names(&r.needed), names(&r.next));
        assert!(next.iter().any(|p| p == "x.法人としての事実.役員"), "{next:?}");
        assert!(!needed.iter().any(|p| p.starts_with(individual) || p == "x.法人としての事実.日本における代表者を定めている"), "{needed:?}");
        let next = names(&ask(&[("人", person("外国法人"))]).next);
        assert!(next.iter().any(|p| p == "x.法人としての事実.日本における代表者を定めている"), "{next:?}");
        let r = ask(&[("人", person("個人"))]);
        let (needed, next) = (names(&r.needed), names(&r.next));
        assert!(!needed.iter().any(|p| p.starts_with(corporate)), "{needed:?}");
        assert!(next.iter().any(|p| p == "x.個人としての事実.外国に住所を有する"), "{next:?}");
        let agent = "x.個人としての事実.日本における代理人を定めている";
        assert!(needed.iter().any(|p| p == agent), "{needed:?}");
        assert!(!next.iter().any(|p| p == agent), "{next:?}");
    }

    #[test]
    fn next_walks_a_conjunction_in_order() {
        let export = load();
        let interp = Interpreter::new(&export);
        let fn_ = "«銀行法».«第一号行為»";
        let r = interp.evaluate(fn_, &BTreeMap::new()).unwrap();
        assert_eq!(names(&r.next), ["x.委託者"]);
        let act = |fields: &[(&str, Value)]| {
            let mut all = vec![("委託者", Value::Ctor {
                ty: "«銀行法».«委託者»".into(),
                name: "預金者".into(),
                args: vec![],
            }), ("電子情報処理組織を使用する", Value::Bool(true)), ("為替取引の指図の伝達を受け銀行に伝達する", Value::Bool(true))];
            all.extend(fields.iter().cloned());
            let mut inputs = BTreeMap::new();
            inputs.insert("x".to_string(), rec("«銀行法».«行為»", &all));
            return interp.evaluate(fn_, &inputs).unwrap();
        };
        let r = act(&[]);
        assert_eq!(names(&r.next), ["x.指図の内容のみの伝達である"]);
        let r = act(&[("指図の内容のみの伝達である", Value::Bool(false))]);
        assert_eq!(r.value, Value::Bool(true));
        assert!(r.needed.is_empty());
        let r = act(&[("指図の内容のみの伝達である", Value::Bool(true))]);
        assert_eq!(names(&r.next), ["x.内容のみの伝達が内閣府令で定める方法による"]);
    }

    #[test]
    fn ordered_matches_handle_defaults_multiple_targets_and_literals() {
        let export = load_fixture();
        let interp = Interpreter::new(&export);
        let payment = |name: &str, args| Value::Ctor {
            ty: "«試験法».«支払い»".into(),
            name: name.into(),
            args: args,
        };
        let evaluate = |fn_: &str, inputs: &[(&str, Value)]| {
            let inputs = inputs.iter().map(|(name, value)| (name.to_string(), value.clone())).collect();
            return interp.evaluate(fn_, &inputs).unwrap();
        };
        let result = evaluate("«試験法».«現金でなければゼロ»", &[("x", payment("分割", vec![]))]);
        assert_eq!(result.value, Value::Nat(0u64.into()));
        assert!(result.needed.is_empty() && result.next.is_empty());
        let result =
            evaluate(
                "«試験法».«支払条件»",
                &[("x", payment("分割", vec![Value::Nat(1200u64.into())])), ("adult", Value::Unknown)],
            );
        assert_eq!(result.value, Value::Nat(1200u64.into()));
        assert!(result.needed.is_empty() && result.next.is_empty());
        let result = evaluate("«試験法».«支払条件»", &[("x", payment("非課税", vec![])), ("adult", Value::Unknown)]);
        assert_eq!(result.value, Value::Unknown);
        assert_eq!(names(&result.next), ["adult"]);
        let result = evaluate("«試験法».«支払条件»", &[("x", Value::Unknown), ("adult", Value::Bool(false))]);
        assert_eq!(result.value, Value::Unknown);
        assert_eq!(names(&result.next), ["x"]);
        let result =
            evaluate("«試験法».«入れ子の料金»", &[("x", Value::Some(Box::new(Value::Some(Box::new(Value::Unknown)))))]);
        assert_eq!(result.value, Value::Unknown);
        assert_eq!(names(&result.next), ["x??"]);
        let result = evaluate("«試験法».«数値の場合分け»", &[("x", Value::Unknown)]);
        assert_eq!(result.value, Value::Unknown);
        assert_eq!(names(&result.next), ["x"]);
    }

    #[test]
    fn parameterized_types_load_and_have_forms() {
        let export = load_fixture();
        let interp = Interpreter::new(&export);
        let leaf = Value::Ctor {
            ty: "«試験法».«木»".into(),
            name: "葉".into(),
            args: vec![],
        };
        let tree = Value::Ctor {
            ty: "«試験法».«木»".into(),
            name: "節".into(),
            args: vec![leaf.clone(), Value::Nat(5u64.into()), leaf],
        };
        let mut inputs = BTreeMap::new();
        inputs.insert("x".to_string(), tree);
        let r = interp.evaluate("«試験法».«木の合計»", &inputs).unwrap();
        assert_eq!(r.value, Value::Nat(5u64.into()));
        let mut inputs = BTreeMap::new();
        inputs.insert(
            "x".to_string(),
            rec(
                "«試験法».«申請»",
                &[
                    ("組", rec("«試験法».«組»", &[("左", Value::Nat(3u64.into()))])),
                    ("対", rec("Prod", &[("fst", Value::Nat(2u64.into())), ("snd", Value::Date(Date {
                        year: 2026,
                        month: 1,
                        day: 9,
                    }))])),
                ],
            ),
        );
        assert_eq!(interp.evaluate("«試験法».«組の左»", &inputs).unwrap().value, Value::Nat(3u64.into()));
        assert_eq!(interp.evaluate("«試験法».«対の和»", &inputs).unwrap().value, Value::Nat(11u64.into()));
        let mut wrong = BTreeMap::new();
        wrong.insert(
            "x".to_string(),
            rec("«試験法».«申請»", &[("組", rec("«試験法».«組»", &[("左", Value::Bool(true))]))]),
        );
        assert!(interp.evaluate("«試験法».«組の左»", &wrong).is_err());
        let form = interp.form("«試験法».«組の左»").unwrap();
        let FieldKind::Record { fields, .. } = &form[0].kind else {
            panic!("not a record")
        };
        let field = |name: &str| fields.iter().find(|f| f.name == name).unwrap();
        let FieldKind::Record { fields: pair, .. } = &field("組").kind else {
            panic!("組 is not a record")
        };
        assert!(matches!(pair[0].kind, FieldKind::Nat));
        assert!(matches!(pair[1].kind, FieldKind::Bool));
        let FieldKind::Record { ty, fields: prod, .. } = &field("対").kind else {
            panic!("対 is not a record")
        };
        assert_eq!(ty, "Prod");
        assert!(matches!(prod[1].kind, FieldKind::Date));
        let FieldKind::Enum { ty, args, ctors } = &field("木").kind else {
            panic!("木 is not an enum")
        };
        assert_eq!(args, &[Ty::Nat]);
        let node = ctors.iter().find(|c| c.name == "節").unwrap();
        assert_eq!(node.fields[1].ty, Ty::Nat);
        let fields = interp.constructor_form(ty, args, "節").unwrap();
        assert!(matches!(fields[1].kind, FieldKind::Nat));
        assert!(matches!(fields[0].kind, FieldKind::Enum { .. }));
    }

    #[test]
    fn partial_inputs_report_needed_paths() {
        let export = load();
        let interp = Interpreter::new(&export);
        let r = interp.evaluate(REFUSAL, &BTreeMap::new()).unwrap();
        assert_eq!(r.value, Value::Unknown);
        let needed = names(&r.needed);
        assert!(needed.iter().any(|p| p == "x.人.種別"), "{needed:?}");
        assert!(!needed.iter().any(|p| p == "x"), "root should be pruned: {needed:?}");
        assert!(needed.iter().any(|p| p == "基準日"), "{needed:?}");
        let round: InputPath = "x.役員[1].受けた罰金刑[0].執行終了等の日?".parse().unwrap();
        assert_eq!(round.to_string(), "x.役員[1].受けた罰金刑[0].執行終了等の日?");
        let mut inputs = BTreeMap::new();
        inputs.insert("x".to_string(), rec(APPLICANT, &[("申請書等に重要事項の虚偽記載又は重要事実の記載欠落がある", Value::Bool(true))]));
        let r = interp.evaluate(REFUSAL, &inputs).unwrap();
        assert_eq!(r.value, Value::Bool(true));
        assert!(r.needed.is_empty() && r.next.is_empty(), "{r:?}");
    }

    fn passes(corpus: &Export, x: Value, mark: u64) -> Value {
        let mut inputs = BTreeMap::new();
        inputs.insert("x".to_string(), x);
        inputs.insert("点".to_string(), Value::Nat(mark.into()));
        return Interpreter::new(corpus).evaluate("«試験法».«合格»", &inputs).unwrap().value;
    }

    fn person(kind: &str) -> Value {
        return rec("«民法».«人»", &[("種別", Value::Ctor {
            ty: "«民法».«人の種別»".into(),
            name: kind.into(),
            args: vec![],
        })]);
    }

    fn rec(ty: &str, fields: &[(&str, Value)]) -> Value {
        return Value::Record {
            ty: ty.into(),
            fields: fields.iter().map(|(k, v)| (k.to_string(), v.clone())).collect(),
        };
    }

    #[test]
    fn recursion_terminates_on_known_and_partial_inputs() {
        let export = load_fixture();
        let interp = Interpreter::new(&export);
        let evaluate = |fn_: &str, value| {
            let mut inputs = BTreeMap::new();
            inputs.insert("x".to_string(), value);
            return interp.evaluate(fn_, &inputs).unwrap();
        };
        let result = evaluate("«試験法».«階乗»", Value::Nat(6u64.into()));
        assert_eq!(result.value, Value::Nat(720u64.into()));
        assert!(result.needed.is_empty() && result.next.is_empty());
        let result = evaluate("«試験法».«階乗»", Value::Unknown);
        assert_eq!(result.value, Value::Unknown);
        assert_eq!(names(&result.next), ["x"]);
        let result = evaluate("«試験法».«偶数»", Value::Nat(9u64.into()));
        assert_eq!(result.value, Value::Bool(false));
        let result = evaluate("«試験法».«奇数»", Value::Unknown);
        assert_eq!(result.value, Value::Unknown);
        assert_eq!(names(&result.next), ["x"]);
        let result = evaluate("«試験法».«再帰合計»", Value::List(vec![]));
        assert_eq!(result.value, Value::Nat(0u64.into()));
        let result = evaluate("«試験法».«再帰合計»", Value::Unknown);
        assert_eq!(result.value, Value::Unknown);
        assert_eq!(names(&result.next), ["x"]);
        let result =
            evaluate("«試験法».«存在する料金の合計»", Value::List(vec![Value::Some(Box::new(Value::Unknown)), Value::None]));
        assert_eq!(result.value, Value::Unknown);
        assert_eq!(names(&result.next), ["x[0]?"]);
        let result = evaluate("«試験法».«存在する料金の合計»", Value::List(vec![Value::Unknown, Value::None]));
        assert_eq!(result.value, Value::Unknown);
        assert_eq!(names(&result.next), ["x[0]"]);
    }

    #[test]
    fn structure_patterns_ask_for_fields() {
        let export = load_fixture();
        let interp = Interpreter::new(&export);
        let r = interp.evaluate("«試験法».«構造の件数»", &BTreeMap::new()).unwrap();
        assert_eq!(names(&r.next), ["x.件数"]);
        let mut inputs = BTreeMap::new();
        inputs.insert("x".to_string(), rec("«試験法».«申請»", &[("件数", Value::Nat(4u64.into()))]));
        let r = interp.evaluate("«試験法».«構造の件数»", &inputs).unwrap();
        assert_eq!(r.value, Value::Nat(4u64.into()));
    }

    #[test]
    fn undecided_terms_read_one_input() {
        use horei_api::TermStatus::*;

        let export = load();
        let index = export.index();
        let mut wrong = Vec::new();
        for d in &export.decls {
            let (Some(term), Some(Decl::Function { body, .. })) = (&d.term, &d.ir) else {
                continue
            };
            if matches!(term.status, Delegated | External) && undecided_read(&index, body).is_none() {
                wrong.push(format!("{} ({:?})", d.name, term.status));
            }
        }
        assert!(wrong.is_empty(), "undecided terms reading more than one input:\n{}", wrong.join("\n"));
    }

    #[test]
    fn vectors_agree_with_lean() {
        for export in [load(), load_fixture()] {
            assert!(!export.vectors.is_empty(), "no vectors exported");
            let bad = check_vectors(&export);
            assert!(bad.is_empty(), "{}", serde_json::to_string_pretty(&bad).unwrap());
        }
    }
}

pub use horei_api;
use {
    horei_api::{
        Ctor,
        Date,
        Decl,
        DeclExport,
        Evaluation,
        Export,
        Expr,
        Fact,
        FieldKind,
        FieldTerm,
        FormField,
        InputPath,
        Int,
        Nat,
        PathSeg,
        Pattern,
        Period,
        Rat,
        Ty,
        Value,
    },
    num_traits::{
        Euclid,
        Signed,
        ToPrimitive,
        Zero,
    },
    std::{
        collections::{
            BTreeMap,
            BTreeSet,
        },
        rc::Rc,
    },
};

const MAX_DEPTH: usize = 20_000;
pub static NO_FACTS: Facts = BTreeMap::new();
const UNLESS: &str = "Horei.unless'";

struct Cases<'e> {
    arm: usize,
    arms: &'e [(Vec<Pattern>, Expr)],
    bindings: Env<'e>,
    env: Rc<Env<'e>>,
    first_unknown: Option<InputPath>,
    needed_before: BTreeSet<InputPath>,
    next_before: BTreeSet<InputPath>,
    pattern: usize,
    possible: Vec<Val<'e>>,
    target_values: Vec<Option<Val<'e>>>,
    targets: &'e [Expr],
    unknown: bool,
    waiting: Waiting,
}

pub fn check_vectors(export: &Export) -> Vec<Mismatch> {
    return check_vectors_where(export, |_| true);
}

pub fn check_vectors_where(export: &Export, keep: impl Fn(&str) -> bool) -> Vec<Mismatch> {
    let interp = Interpreter::new(export);
    let mut out = Vec::new();
    for (i, v) in export.vectors.iter().enumerate() {
        if !keep(&v.fn_) {
            continue;
        }
        let expected = match interp.run(&v.expected, Vec::new(), &mut Ctx::new()) {
            Ok(value) => value.to_value(),
            Err(e) => {
                out.push(Mismatch {
                    index: i,
                    fn_: v.fn_.clone(),
                    source: v.source.clone(),
                    expected: format!("{:?}", v.expected),
                    got: format!("invalid expected value: {e}"),
                });
                continue;
            },
        };
        let got = match interp.apply(&v.fn_, &v.args) {
            Ok(e) if e.value == expected => continue,
            Ok(e) => format!("{:?} (needed {:?})", e.value, e.needed),
            Err(e) => format!("error: {e}"),
        };
        out.push(Mismatch {
            index: i,
            fn_: v.fn_.clone(),
            source: v.source.clone(),
            expected: format!("{expected:?}"),
            got: got,
        });
    }
    return out;
}

fn conditional(e: &Expr) -> bool {
    return matches!(e, Expr::And { .. } | Expr::Implies { .. } | Expr::Call { .. });
}

struct Ctx<'e> {
    active: Vec<(String, Vec<Val<'e>>)>,
    blocked: usize,
    consulted: BTreeSet<String>,
    depth: usize,
    needed: BTreeSet<InputPath>,
    next: BTreeSet<InputPath>,
}

impl<'e> Ctx<'e> {
    fn new() -> Self {
        return Ctx {
            needed: BTreeSet::new(),
            next: BTreeSet::new(),
            blocked: 0,
            consulted: BTreeSet::new(),
            active: Vec::new(),
            depth: 0,
        };
    }

    fn unknown(&mut self, path: &Option<InputPath>) -> Val<'e> {
        if let Some(p) = path {
            self.needed.insert(p.clone());
            if self.blocked == 0 {
                self.next.insert(p.clone());
            }
        }
        return Val::Unknown(path.clone());
    }
}

fn date_arg(fn_: &str, v: &Val) -> Result<Date> {
    return match v {
        Val::Date(d) => Ok(*d),
        other => Err(Error::Type(format!("{fn_}: expected a date, got {other:?}"))),
    };
}

pub fn enum_ctors(export: &Export, ty: &str) -> Option<Vec<Ctor>> {
    return match &export.decl(ty)?.ir {
        Some(Decl::Enum { ctors, .. }) => Some(ctors.clone()),
        _ => None,
    };
}

type Env<'e> = Vec<(String, Val<'e>)>;

#[derive(Debug, thiserror::Error)]
pub enum Error {
    #[error("{fn_} expects {expected} arguments, got {got}")]
    Arity {
        fn_: String,
        expected: usize,
        got: usize,
    },
    #[error("evaluation nested deeper than {0} calls")]
    Depth(usize),
    #[error("record {ty} has no field {field}")]
    NoField {
        ty: String,
        field: String,
    },
    #[error("{name} has no executable IR{}", reason.as_deref().map(|e| format!(": {e}")).unwrap_or_default())]
    NoIr {
        name: String,
        reason: Option<String>,
    },
    #[error("{0} is not a function")]
    NotFunction(String),
    #[error("type error: {0}")]
    Type(String),
    #[error("unbound variable {0}")]
    Unbound(String),
    #[error("unknown function {0}")]
    UnknownFunction(String),
}

fn extended<'e>(env: &Env<'e>, bindings: impl IntoIterator<Item = (String, Val<'e>)>) -> Rc<Env<'e>> {
    let mut env = env.clone();
    env.extend(bindings);
    return Rc::new(env);
}

fn extreme<T: PartialOrd>(minimum: bool, a: T, b: T) -> T {
    let take_left = if minimum {
        a <= b
    } else {
        a >= b
    };
    return if take_left {
        a
    } else {
        b
    };
}

pub type Facts = BTreeMap<Fact, Vec<FieldTerm>>;

pub fn facts(decls: &[DeclExport]) -> Facts {
    let mut index = BTreeMap::new();
    for d in decls {
        index.insert(d.name.as_str(), d);
    }
    let mut out: Facts = BTreeMap::new();
    for d in decls {
        let (Some(term), Some(Decl::Function { params, body, .. })) = (&d.term, &d.ir) else {
            continue;
        };
        let direct = match body {
            Expr::Proj { .. } => true,
            Expr::Eq { left, right } => matches!(
                (&**left, &**right),
                (Expr::Proj { .. }, Expr::BoolLit { value: true }) | (Expr::BoolLit { value: true }, Expr::Proj { .. })
            ),
            _ => false,
        };
        let Some(Some((var, fields))) = undecided_read(&index, body) else {
            continue;
        };
        let Some(param) = params.iter().find(|p| p.name == var) else {
            continue;
        };
        let mut ty = &param.ty;
        let mut fact = None;
        for f in &fields {
            let Ty::Named { name, .. } = ty else {
                fact = None;
                break;
            };
            let Some(Decl::Structure { fields: schema, .. }) =
                index.get(name.as_str()).and_then(|d| d.ir.as_ref()) else {
                    fact = None;
                    break;
                };
            let Some(sf) = schema.iter().find(|sf| &sf.name == f) else {
                fact = None;
                break;
            };
            fact = Some(Fact {
                owner: name.clone(),
                field: f.clone(),
            });
            ty = &sf.ty;
        }
        if let Some(fact) = fact {
            out.entry(fact).or_default().push(FieldTerm {
                decl: d.name.clone(),
                direct: direct,
                term: term.clone(),
                provision: d.provision.clone(),
            });
        }
    }
    return out;
}

pub struct Interpreter<'a> {
    index: BTreeMap<&'a str, &'a DeclExport>,
    terms: std::borrow::Cow<'a, Facts>,
}

impl<'a> Interpreter<'a> {
    pub fn apply(&self, fn_: &str, args: &[Expr]) -> Result<Evaluation> {
        return self.evaluate(fn_, &self.inputs_of(fn_, args)?);
    }

    pub fn constructor_form(&self, ty: &str, args: &[Ty], ctor: &str) -> Result<Vec<FormField>> {
        let d = self.index.get(ty).ok_or_else(|| Error::UnknownFunction(ty.into()))?;
        let Some(Decl::Enum { ctors, params }) = &d.ir else {
            return Err(Error::Type(format!("{ty} is not an inductive")));
        };
        let ctor =
            ctors
                .iter()
                .find(|c| c.name == ctor)
                .ok_or_else(|| Error::Type(format!("inductive {ty} has no constructor {ctor}")))?;
        return ctor.fields.iter().map(|p| {
            return self.field(&p.name, None, None, &p.ty.subst(params, args), &mut Vec::new());
        }).collect();
    }

    pub fn evaluate(&self, fn_: &str, inputs: &BTreeMap<String, Value>) -> Result<Evaluation> {
        let (params, body) = self.function(fn_)?;
        let mut env: Env = Vec::new();
        for p in params {
            let path = InputPath::root(&p.name);
            let v = match inputs.get(&p.name) {
                Some(v) => self.load_value(v, &p.ty, &path)?,
                None => Val::Unknown(Some(path)),
            };
            env.push((p.name.clone(), v));
        }
        let mut ctx = Ctx::new();
        ctx.consulted.insert(fn_.to_string());
        let v = self.run(body, env, &mut ctx)?;
        let (needed, next) = if v.is_known() {
            (vec![], vec![])
        } else {
            (most_specific(ctx.needed), most_specific(ctx.next))
        };
        return Ok(Evaluation {
            value: v.to_value(),
            needed: needed,
            next: next,
            consulted: ctx.consulted.into_iter().collect(),
        });
    }

    fn field(
        &self,
        name: &str,
        doc: Option<&str>,
        fact: Option<Fact>,
        ty: &Ty,
        stack: &mut Vec<String>,
    ) -> Result<FormField> {
        let kind = match ty {
            Ty::Bool | Ty::Prop => FieldKind::Bool,
            Ty::Nat => FieldKind::Nat,
            Ty::Int => FieldKind::Int,
            Ty::Rat => FieldKind::Rat,
            Ty::Date => FieldKind::Date,
            Ty::Option { elem } => FieldKind::Option {
                inner: Box::new(self.field(name, None, None, elem, stack)?),
            },
            Ty::List { elem } => FieldKind::List { elem: Box::new(self.field(name, None, None, elem, stack)?) },
            Ty::Var { .. } | Ty::Fn { .. } => {
                return Err(Error::Type(format!("a form cannot ask for {name}, of type {ty:?}")))
            },
            Ty::Named { name: ty_name, args } => {
                let d = self.index.get(ty_name.as_str()).ok_or_else(|| Error::UnknownFunction(ty_name.clone()))?;
                match &d.ir {
                    Some(Decl::Enum { ctors, params }) => FieldKind::Enum {
                        ty: ty_name.clone(),
                        args: args.clone(),
                        ctors: ctors.iter().map(|c| Ctor {
                            fields: c.fields.iter().map(|p| horei_api::Param {
                                name: p.name.clone(),
                                ty: p.ty.subst(params, args),
                            }).collect(),
                            ..c.clone()
                        }).collect(),
                    },
                    Some(Decl::Structure { fields, params }) => {
                        if stack.contains(ty_name) {
                            return Err(Error::Type(format!("recursive structure {ty_name}")));
                        }
                        stack.push(ty_name.clone());
                        let fs = fields.iter().map(|f| {
                            let fact = Fact {
                                owner: ty_name.clone(),
                                field: f.name.clone(),
                            };
                            let ty = f.ty.subst(params, args);
                            let mut out = self.field(&f.name, f.doc.as_deref(), Some(fact), &ty, stack)?;
                            out.aspect = d.aspects.contains(&f.name);
                            return Ok(out);
                        }).collect::<Result<_>>()?;
                        stack.pop();
                        FieldKind::Record {
                            ty: ty_name.clone(),
                            fields: fs,
                            party: d.party,
                            term: d.term.clone(),
                        }
                    },
                    Some(Decl::Function { .. }) => {
                        return Err(Error::Type(format!("{ty_name} is a function, not a type")))
                    },
                    None => {
                        return Err(Error::NoIr {
                            name: ty_name.clone(),
                            reason: d.ir_error.clone(),
                        })
                    },
                }
            },
        };
        return Ok(FormField {
            aspect: false,
            name: name.to_string(),
            doc: doc.map(str::to_string),
            kind: kind,
            terms: fact.as_ref().map(|f| self.terms_of(f).to_vec()).unwrap_or_default(),
            fact: fact,
        });
    }

    pub fn form(&self, fn_: &str) -> Result<Vec<FormField>> {
        let (params, _) = self.function(fn_)?;
        return params.iter().map(|p| self.field(&p.name, None, None, &p.ty, &mut Vec::new())).collect();
    }

    fn function(&self, name: &str) -> Result<(&'a [horei_api::Param], &'a Expr)> {
        let d = self.index.get(name).ok_or_else(|| Error::UnknownFunction(name.into()))?;
        return match &d.ir {
            Some(Decl::Function { params, body, .. }) => Ok((params, body)),
            Some(_) => Err(Error::NotFunction(name.into())),
            None => Err(Error::NoIr {
                name: name.into(),
                reason: d.ir_error.clone(),
            }),
        };
    }

    pub fn inputs_of(&self, fn_: &str, args: &[Expr]) -> Result<BTreeMap<String, Value>> {
        let (params, _) = self.function(fn_)?;
        if params.len() != args.len() {
            return Err(Error::Arity {
                fn_: fn_.into(),
                expected: params.len(),
                got: args.len(),
            });
        }
        let mut ctx = Ctx::new();
        let mut inputs = BTreeMap::new();
        for (p, a) in params.iter().zip(args) {
            let v = self.run(a, Vec::new(), &mut ctx)?;
            inputs.insert(p.name.clone(), v.to_value());
        }
        return Ok(inputs);
    }

    fn load_untyped<'e>(v: &Value, path: &InputPath) -> Val<'e> {
        return match v {
            Value::Unknown => Val::Unknown(Some(path.clone())),
            Value::Bool(b) => Val::Bool(*b),
            Value::Nat(n) => Val::Nat(n.clone()),
            Value::Int(n) => Val::Int(n.clone()),
            Value::Rat(n) => Val::Rat(n.clone()),
            Value::Date(d) => Val::Date(*d),
            Value::None => Val::None,
            Value::Some(x) => {
                Val::Some(Box::new(Self::load_untyped(x, &path.child(PathSeg::Some))))
            },
            Value::List(xs) => Val::List(
                xs
                    .iter()
                    .enumerate()
                    .map(|(i, x)| Self::load_untyped(x, &path.child(PathSeg::Index(i))))
                    .collect(),
            ),
            Value::Ctor { ty, name, args } => Val::Ctor {
                ty: ty.clone(),
                name: name.clone(),
                args: args
                    .iter()
                    .enumerate()
                    .map(|(i, x)| Self::load_untyped(x, &path.child(PathSeg::Index(i))))
                    .collect(),
            },
            Value::Record { ty, fields } => Val::Record {
                ty: ty.clone(),
                fields: fields.iter().map(|(k, x)| {
                    return (k.clone(), Self::load_untyped(x, &path.child(PathSeg::Field(k.clone()))));
                }).collect(),
            },
        };
    }

    fn load_value<'e>(&self, v: &Value, ty: &Ty, path: &InputPath) -> Result<Val<'e>> {
        let mismatch = |v: &Value| Error::Type(format!("{v:?} is not a {ty:?} (at {path})"));
        return Ok(match (v, ty) {
            (Value::Unknown, _) => Val::Unknown(Some(path.clone())),
            (Value::Bool(b), Ty::Bool | Ty::Prop) => Val::Bool(*b),
            (Value::Nat(n), Ty::Nat) => Val::Nat(n.clone()),
            (Value::Int(n), Ty::Int) => Val::Int(n.clone()),
            (Value::Rat(n), Ty::Rat) => Val::Rat(n.clone()),
            (Value::Date(d), Ty::Date) => Val::Date(*d),
            (Value::None, Ty::Option { .. }) => Val::None,
            (Value::Some(x), Ty::Option { elem }) => Val::Some(
                Box::new(self.load_value(x, elem, &path.child(PathSeg::Some))?),
            ),
            (Value::List(xs), Ty::List { elem }) => Val::List(
                xs
                    .iter()
                    .enumerate()
                    .map(|(i, x)| self.load_value(x, elem, &path.child(PathSeg::Index(i))))
                    .collect::<Result<_>>()?,
            ),
            (Value::Ctor { ty: cty, name, args }, Ty::Named { name: tn, args: targs }) if cty == tn => {
                let d = self.index.get(tn.as_str()).ok_or_else(|| Error::UnknownFunction(tn.clone()))?;
                let Some(Decl::Enum { ctors, params }) = &d.ir else {
                    return Err(Error::Type(format!("{tn} is not an inductive")));
                };
                let ctor = ctors.iter().find(|c| &c.name == name).ok_or_else(|| {
                    return Error::Type(format!("inductive {tn} has no constructor {name}"));
                })?;
                if args.len() > ctor.fields.len() {
                    return Err(Error::Arity {
                        fn_: format!("{tn}.{name}"),
                        expected: ctor.fields.len(),
                        got: args.len(),
                    });
                }
                let mut loaded = Vec::with_capacity(ctor.fields.len());
                for (i, field) in ctor.fields.iter().enumerate() {
                    let path = path.child(PathSeg::Index(i));
                    let value = match args.get(i) {
                        Some(value) => {
                            self.load_value(value, &field.ty.subst(params, targs), &path)?
                        },
                        None => Val::Unknown(Some(path)),
                    };
                    loaded.push(value);
                }
                Val::Ctor {
                    ty: cty.clone(),
                    name: name.clone(),
                    args: loaded,
                }
            },
            (Value::Record { ty: rty, fields }, Ty::Named { name: tn, args: targs }) if rty == tn => {
                let d = self.index.get(tn.as_str()).ok_or_else(|| Error::UnknownFunction(tn.clone()))?;
                let Some(Decl::Structure { fields: schema, params }) = &d.ir else {
                    return Err(Error::Type(format!("{tn} is not a structure")));
                };
                let mut out = BTreeMap::new();
                for f in schema {
                    let p = path.child(PathSeg::Field(f.name.clone()));
                    let v = match fields.get(&f.name) {
                        Some(x) => self.load_value(x, &f.ty.subst(params, targs), &p)?,
                        None => Val::Unknown(Some(p)),
                    };
                    out.insert(f.name.clone(), v);
                }
                for k in fields.keys() {
                    if !schema.iter().any(|f| &f.name == k) {
                        return Err(Error::NoField {
                            ty: tn.clone(),
                            field: k.clone(),
                        });
                    }
                }
                Val::Record {
                    ty: tn.clone(),
                    fields: out,
                }
            },
            (v, Ty::Var { .. }) => Self::load_untyped(v, path),
            (v, _) => return Err(mismatch(v)),
        });
    }

    fn match_fields<
        'e,
    >(&self, patterns: &[Pattern], fields: &[Val<'e>]) -> Result<Option<(Env<'e>, bool, Option<InputPath>)>> {
        let mut bindings = Vec::new();
        let mut unknown = false;
        let mut unknown_path = None;
        for (pattern, value) in patterns.iter().zip(fields) {
            let Some((more, unknown_here, path)) = self.match_pattern(pattern, value)? else {
                return Ok(None);
            };
            bindings.extend(more);
            unknown |= unknown_here;
            if unknown_path.is_none() {
                unknown_path = path;
            }
        }
        return Ok(Some((bindings, unknown, unknown_path)));
    }

    fn match_pattern<
        'e,
    >(&self, pattern: &Pattern, value: &Val<'e>) -> Result<Option<(Env<'e>, bool, Option<InputPath>)>> {
        if let Pattern::Alias { name, pattern } = pattern {
            let Some((mut bindings, unknown, path)) = self.match_pattern(pattern, value)? else {
                return Ok(None);
            };
            bindings.push((name.clone(), value.clone()));
            return Ok(Some((bindings, unknown, path)));
        }
        if let Val::Unknown(path) = value {
            if let Pattern::Ctor { name, fields } = pattern {
                if let Some(names) = self.structure_fields(name) {
                    if names.len() == fields.len() {
                        let values: Vec<Val> = names.iter().map(|f| {
                            return Val::Unknown(path.as_ref().map(|p| p.child(PathSeg::Field(f.clone()))));
                        }).collect();
                        return self.match_fields(fields, &values);
                    }
                }
            }
            match pattern {
                Pattern::Any | Pattern::Bind { .. } => {
                    let mut bindings = Vec::new();
                    if let Pattern::Bind { name } = pattern {
                        bindings.push((name.clone(), value.clone()));
                    }
                    return Ok(Some((bindings, false, None)));
                },
                _ => {
                    let mut bindings = Vec::new();
                    Self::unknown_pattern_bindings(pattern, &mut bindings);
                    return Ok(Some((bindings, true, path.clone())));
                },
            }
        }
        return match pattern {
            Pattern::Any => Ok(Some((vec![], false, None))),
            Pattern::Alias { .. } => unreachable!("handled above"),
            Pattern::Bind { name } => Ok(Some((vec![(name.clone(), value.clone())], false, None))),
            Pattern::Nat { value: expected } => match value {
                Val::Nat(actual) if actual == expected => Ok(Some((vec![], false, None))),
                Val::Nat(_) => Ok(None),
                other => Err(Error::Type(format!("Nat pattern against {other:?}"))),
            },
            Pattern::Int { value: expected } => match value {
                Val::Int(actual) if actual == expected => Ok(Some((vec![], false, None))),
                Val::Int(_) => Ok(None),
                other => Err(Error::Type(format!("Int pattern against {other:?}"))),
            },
            Pattern::Rat { numerator, denominator } => match value {
                Val::Rat(actual) if actual == &Rat::new(numerator.clone(), denominator.clone()) => {
                    Ok(Some((vec![], false, None)))
                },
                Val::Rat(_) => Ok(None),
                other => Err(Error::Type(format!("Rat pattern against {other:?}"))),
            },
            Pattern::Ctor { name: expected, fields: patterns } => {
                let (actual, fields) = match value {
                    Val::Bool(false) => ("Bool.false".to_string(), vec![]),
                    Val::Bool(true) => ("Bool.true".to_string(), vec![]),
                    Val::Nat(n) if n.is_zero() => ("Nat.zero".to_string(), vec![]),
                    Val::Nat(n) => (
                        "Nat.succ".to_string(),
                        vec![Val::Nat(Nat(n.0.clone() - num_bigint::BigUint::from(1u8)))],
                    ),
                    Val::None => ("Option.none".to_string(), vec![]),
                    Val::Some(value) => ("Option.some".to_string(), vec![(**value).clone()]),
                    Val::List(values) if values.is_empty() => ("List.nil".to_string(), vec![]),
                    Val::List(values) => (
                        "List.cons".to_string(),
                        vec![values[0].clone(), Val::List(values[1..].to_vec())],
                    ),
                    Val::Ctor { ty, name, args } => (format!("{ty}.{name}"), args.clone()),
                    Val::Date(d) => (
                        "Horei.Date.mk".to_string(),
                        vec![Val::Nat(d.year.into()), Val::Nat(d.month.into()), Val::Nat(d.day.into())],
                    ),
                    Val::Record { ty, fields } => {
                        let names = self.structure_fields(expected).ok_or_else(|| {
                            return Error::Type(format!("pattern {expected} against a {ty} record"));
                        })?;
                        let values =
                            names.iter().map(|f| fields.get(f).cloned().unwrap_or(Val::Unknown(None))).collect();
                        (expected.clone(), values)
                    },
                    other => return Err(Error::Type(format!("case analysis of {other:?}"))),
                };
                let expected_short =
                    expected.rsplit('.').next().unwrap_or(expected).trim_start_matches('«').trim_end_matches('»');
                let actual_short =
                    actual.rsplit('.').next().unwrap_or(&actual).trim_start_matches('«').trim_end_matches('»');
                if expected != &actual && expected_short != actual_short {
                    return Ok(None);
                }
                if patterns.len() != fields.len() {
                    return Err(Error::Arity {
                        fn_: format!("case pattern {expected}"),
                        expected: patterns.len(),
                        got: fields.len(),
                    });
                }
                self.match_fields(patterns, &fields)
            },
        };
    }

    pub fn new(export: &'a Export) -> Self {
        let mut i = Interpreter::with_decls(&export.decls, &NO_FACTS);
        i.terms = std::borrow::Cow::Owned(facts(&export.decls));
        return i;
    }

    fn run<'e>(&self, e: &'e Expr, env: Env<'e>, ctx: &mut Ctx<'e>) -> Result<Val<'e>>
    where
        'a: 'e {
        let mut work = vec![Work::Eval(e, Rc::new(env))];
        let mut values: Vec<Val<'e>> = Vec::new();
        while let Some(item) = work.pop() {
            match item {
                Work::Eval(e, env) => match e {
                    Expr::Var { name } => {
                        let v =
                            env
                                .iter()
                                .rev()
                                .find(|(n, _)| n == name)
                                .map(|(_, v)| v)
                                .ok_or_else(|| Error::Unbound(name.to_string()))?
                                .clone();
                        if let Val::Unknown(p) = &v {
                            ctx.unknown(p);
                        }
                        values.push(v);
                    },
                    Expr::BoolLit { value } => values.push(Val::Bool(*value)),
                    Expr::None => values.push(Val::None),
                    Expr::NatLit { value } => values.push(Val::Nat(value.clone())),
                    Expr::IntLit { value } => values.push(Val::Int(value.clone())),
                    Expr::RatLit { numerator, denominator } => {
                        values.push(Val::Rat(Rat::new(numerator.clone(), denominator.clone())))
                    },
                    Expr::Date { year, month, day } => values.push(Val::Date(Date {
                        year: *year,
                        month: *month,
                        day: *day,
                    })),
                    Expr::Lam { params, body } => values.push(Val::Closure {
                        params: params,
                        body: body,
                        env: env,
                    }),
                    Expr::Call { fn_, args } if fn_ == UNLESS => {
                        if args.len() != 2 {
                            return Err(Error::Arity {
                                fn_: fn_.into(),
                                expected: 2,
                                got: args.len(),
                            });
                        }
                        work.push(Work::Then(e, env.clone()));
                        work.push(Work::Eval(&args[0], env));
                    },
                    Expr::Cases { targets, arms } => work.push(Work::Cases(Box::new(Cases {
                        arm: 0,
                        arms: arms,
                        bindings: Vec::new(),
                        env: env,
                        first_unknown: None,
                        needed_before: BTreeSet::new(),
                        next_before: BTreeSet::new(),
                        pattern: 0,
                        possible: Vec::new(),
                        target_values: vec![
                            None;
                            targets.len()
                        ],
                        targets: targets,
                        unknown: false,
                        waiting: Waiting::Arm,
                    }))),
                    Expr::Ite { condition: first, .. } |
                    Expr::And { left: first, .. } |
                    Expr::Or { left: first, .. } |
                    Expr::Implies { premise: first, .. } |
                    Expr::Iff { left: first, .. } |
                    Expr::OptionBind { value: first, .. } |
                    Expr::Map { over: first, .. } |
                    Expr::Filter { over: first, .. } |
                    Expr::Exists { over: first, .. } |
                    Expr::Forall { over: first, .. } => {
                        work.push(Work::Then(e, env.clone()));
                        work.push(Work::Eval(first, env));
                    },
                    Expr::Fold { init, over, .. } => {
                        work.push(Work::Then(e, env.clone()));
                        work.push(Work::Eval(over, env.clone()));
                        work.push(Work::Eval(init, env));
                    },
                    Expr::Add { left, right } |
                    Expr::Sub { left, right } |
                    Expr::Mul { left, right } |
                    Expr::Div { left, right } |
                    Expr::Mod { left, right } |
                    Expr::Min { left, right } |
                    Expr::Max { left, right } |
                    Expr::Lt { left, right } |
                    Expr::Le { left, right } |
                    Expr::Eq { left, right } |
                    Expr::Pow { base: left, exponent: right } |
                    Expr::Cons { head: left, tail: right } => {
                        work.push(Work::Finish(e));
                        work.push(Work::Eval(right, env.clone()));
                        work.push(Work::Eval(left, env));
                    },
                    Expr::Not { operand } |
                    Expr::Neg { operand } |
                    Expr::Some { value: operand } |
                    Expr::Proj { target: operand, .. } => {
                        work.push(Work::Finish(e));
                        work.push(Work::Eval(operand, env));
                    },
                    Expr::Call { args: operands, .. } |
                    Expr::Ctor { args: operands, .. } |
                    Expr::List { elems: operands } => {
                        work.push(Work::Finish(e));
                        work.extend(operands.iter().rev().map(|x| {
                            return Work::Eval(x, env.clone());
                        }));
                    },
                    Expr::Record { fields, .. } => {
                        work.push(Work::Finish(e));
                        work.extend(fields.iter().rev().map(|(_, x)| {
                            return Work::Eval(x, env.clone());
                        }));
                    },
                    Expr::App { fn_, args } => {
                        work.push(Work::Finish(e));
                        work.extend(args.iter().rev().map(|x| {
                            return Work::Eval(x, env.clone());
                        }));
                        work.push(Work::Eval(fn_, env));
                    },
                },
                Work::Then(e, env) => match e {
                    Expr::Ite { then_branch, else_branch, .. } => match truth(&operand(&mut values))? {
                        Some(true) => work.push(Work::Eval(then_branch, env)),
                        Some(false) => work.push(Work::Eval(else_branch, env)),
                        None => {
                            ctx.blocked += 1;
                            work.push(Work::Finish(e));
                            work.push(Work::Eval(else_branch, env.clone()));
                            work.push(Work::Eval(then_branch, env));
                        },
                    },
                    Expr::And { .. } |
                    Expr::Or { .. } |
                    Expr::Implies { .. } |
                    Expr::Iff { .. } |
                    Expr::Call { .. } => {
                        let left = truth(values.last().expect("an operand on the value stack"))?;
                        let decided = match (e, left) {
                            (Expr::And { .. } | Expr::Call { .. }, Some(false)) => Some(false),
                            (Expr::Or { .. }, Some(true)) | (Expr::Implies { .. }, Some(false)) => Some(true),
                            _ => None,
                        };
                        if let Some(b) = decided {
                            operand(&mut values);
                            values.push(Val::Bool(b));
                            continue;
                        }
                        if left.is_none() && conditional(e) {
                            ctx.blocked += 1;
                        }
                        let right: &Expr = match e {
                            Expr::And { right, .. } | Expr::Or { right, .. } | Expr::Iff { right, .. } => right,
                            Expr::Implies { conclusion, .. } => conclusion,
                            Expr::Call { args, .. } => &args[1],
                            _ => unreachable!("a connective"),
                        };
                        work.push(Work::Finish(e));
                        work.push(Work::Eval(right, env));
                    },
                    Expr::OptionBind { var, body, .. } => match operand(&mut values) {
                        Val::None => values.push(Val::None),
                        Val::Some(value) => work.push(Work::Eval(body, extended(&env, [(var.clone(), *value)]))),
                        Val::Unknown(_) => values.push(Val::Unknown(None)),
                        other => return Err(Error::Type(format!("Option.bind on {other:?}"))),
                    },
                    Expr::Map { var, body, .. } |
                    Expr::Filter { var, body, .. } |
                    Expr::Exists { var, body, .. } |
                    Expr::Forall { var, body, .. } |
                    Expr::Fold { var, body, .. } => match operand(
                        &mut values,
                    ) {
                        Val::List(list) => work.push(Work::Loop(Box::new(Loop {
                            body: body,
                            env: env,
                            kept: Vec::new(),
                            node: e,
                            started: false,
                            unknown: false,
                            values: list.into_iter(),
                            var: var,
                        }))),
                        Val::Unknown(_) => {
                            if let Expr::Fold { .. } = e {
                                operand(&mut values);
                            }
                            values.push(Val::Unknown(None));
                        },
                        other => {
                            return Err(Error::Type(match e {
                                Expr::Map { .. } => format!("List.map over {other:?}"),
                                Expr::Filter { .. } => format!("List.filter over {other:?}"),
                                Expr::Fold { .. } => format!("List.foldl over {other:?}"),
                                _ => format!("quantification over {other:?}"),
                            }));
                        },
                    },
                    _ => unreachable!("no continuation after the first operand"),
                },
                Work::Loop(mut l) => {
                    if l.started {
                        match l.node {
                            Expr::Fold { .. } => { },
                            Expr::Map { .. } => l.kept.push(operand(&mut values)),
                            Expr::Filter { .. } => match truth(&operand(&mut values))? {
                                Some(true) => { },
                                Some(false) => {
                                    l.kept.pop();
                                },
                                None => {
                                    l.kept.pop();
                                    l.unknown = true;
                                },
                            },
                            _ => match truth(&operand(&mut values))? {
                                Some(b) if b == matches!(l.node, Expr::Exists { .. }) => {
                                    values.push(Val::Bool(b));
                                    continue;
                                },
                                Some(_) => { },
                                None => l.unknown = true,
                            },
                        }
                    }
                    let Some(value) = l.values.next() else {
                        match l.node {
                            Expr::Fold { .. } => { },
                            Expr::Map { .. } => values.push(Val::List(l.kept)),
                            _ if l.unknown => values.push(Val::Unknown(None)),
                            Expr::Filter { .. } => values.push(Val::List(l.kept)),
                            _ => values.push(Val::Bool(!matches!(l.node, Expr::Exists { .. }))),
                        }
                        continue;
                    };
                    let acc = match l.node {
                        Expr::Fold { acc, .. } => Some((acc.clone(), operand(&mut values))),
                        _ => None,
                    };
                    if let Expr::Filter { .. } = l.node {
                        l.kept.push(value.clone());
                    }
                    let env = extended(&l.env, acc.into_iter().chain([(l.var.to_string(), value)]));
                    let body = l.body;
                    l.started = true;
                    work.push(Work::Loop(l));
                    work.push(Work::Eval(body, env));
                },
                Work::Cases(mut c) => {
                    let mut resumed = false;
                    match std::mem::replace(&mut c.waiting, Waiting::Arm) {
                        Waiting::Arm => { },
                        Waiting::Target => {
                            c.target_values[c.pattern] = Some(operand(&mut values));
                            resumed = true;
                        },
                        Waiting::Body => {
                            ctx.blocked -= 1;
                            c.possible.push(operand(&mut values));
                            c.arm = if c.unknown {
                                c.arm + 1
                            } else {
                                c.arms.len()
                            };
                        },
                    }
                    let arms = c.arms;
                    let targets = c.targets;
                    'arms : loop {
                        let Some((patterns, body)) = arms.get(c.arm) else {
                            let Some(first) = c.possible.first() else {
                                return Err(Error::Type("no possible case arm".into()));
                            };
                            values.push(
                                if !matches!(first, Val::Unknown(_)) &&
                                    c.possible.iter().skip(1).all(|value| value == first) {
                                    first.clone()
                                } else {
                                    Val::Unknown(c.first_unknown)
                                },
                            );
                            break 'arms;
                        };
                        if !resumed {
                            if patterns.len() != targets.len() {
                                return Err(Error::Arity {
                                    fn_: "case arm".into(),
                                    expected: targets.len(),
                                    got: patterns.len(),
                                });
                            }
                            c.needed_before = ctx.needed.clone();
                            c.next_before = ctx.next.clone();
                            c.bindings = Vec::new();
                            c.unknown = false;
                            c.pattern = 0;
                        }
                        resumed = false;
                        let mut matches = true;
                        while let Some(pattern) = patterns.get(c.pattern) {
                            let i = c.pattern;
                            c.pattern += 1;
                            if matches!(pattern, Pattern::Any) {
                                continue;
                            }
                            let Some(value) = &c.target_values[i] else {
                                c.pattern = i;
                                c.waiting = Waiting::Target;
                                let target = &targets[i];
                                let env = c.env.clone();
                                work.push(Work::Cases(c));
                                work.push(Work::Eval(target, env));
                                break 'arms;
                            };
                            if let Val::Unknown(path) = value {
                                ctx.unknown(path);
                            }
                            let Some((more, unknown_here, path)) = self.match_pattern(pattern, value)? else {
                                matches = false;
                                break;
                            };
                            if unknown_here {
                                ctx.unknown(&path);
                            }
                            c.bindings.extend(more);
                            c.unknown |= unknown_here;
                            if c.first_unknown.is_none() {
                                c.first_unknown = path;
                            }
                        }
                        if !matches {
                            ctx.needed = std::mem::take(&mut c.needed_before);
                            ctx.next = std::mem::take(&mut c.next_before);
                            c.arm += 1;
                            continue;
                        }
                        let env = extended(&c.env, std::mem::take(&mut c.bindings));
                        if !c.unknown && c.possible.is_empty() {
                            work.push(Work::Eval(body, env));
                            break 'arms;
                        }
                        ctx.blocked += 1;
                        c.waiting = Waiting::Body;
                        work.push(Work::Cases(c));
                        work.push(Work::Eval(body, env));
                        break 'arms;
                    }
                },
                Work::Apply(mut argv) => match operand(&mut values) {
                    Val::Closure { params, body, env } => {
                        if argv.len() < params.len() {
                            let n = argv.len();
                            values.push(Val::Closure {
                                params: &params[n..],
                                body: body,
                                env: extended(&env, params.iter().cloned().zip(argv)),
                            });
                            continue;
                        }
                        let rest = argv.split_off(params.len());
                        let env = extended(&env, params.iter().cloned().zip(argv));
                        if ctx.depth >= MAX_DEPTH {
                            return Err(Error::Depth(MAX_DEPTH));
                        }
                        ctx.depth += 1;
                        work.push(Work::Return {
                            partial: false,
                            rest: rest,
                        });
                        work.push(Work::Eval(body, env));
                    },
                    Val::Unknown(_) => values.push(Val::Unknown(None)),
                    other => return Err(Error::Type(format!("applying {other:?} as a function"))),
                },
                Work::Return { partial, rest } => {
                    ctx.depth -= 1;
                    if partial {
                        ctx.active.pop();
                    }
                    if !rest.is_empty() {
                        work.push(Work::Apply(rest));
                    }
                },
                Work::Finish(e) => {
                    let value = match e {
                        Expr::Call { fn_, args } if fn_ != UNLESS => {
                            let argv = values.split_off(values.len() - args.len());
                            if !self.index.contains_key(fn_.as_str()) {
                                let fn_ = fn_.as_str();
                                let arity = |n: usize| -> Result<()> {
                                    return if argv.len() == n {
                                        Ok(())
                                    } else {
                                        Err(Error::Arity {
                                            fn_: fn_.into(),
                                            expected: n,
                                            got: argv.len(),
                                        })
                                    };
                                };
                                let result: Result<Val<'e>> = 'builtin: {
                                    match fn_ {
                                        "Horei.notYetElapsedYears" |
                                        "Horei.withinPeriod" |
                                        "Horei.Period.endFrom" |
                                        "Horei.Period.lastDay" |
                                        "Horei.Date.addDays" |
                                        "Horei.Date.subDays" |
                                        "Horei.Date.addMonths" |
                                        "Horei.Date.addYears" |
                                        "Horei.Date.daysInMonth" |
                                        "Horei.Date.valid" |
                                        "Horei.Date.ofOrdinal" |
                                        "Horei.Date.weekday" |
                                        "Horei.Date.rollForward" => {
                                            let argv: &[Val] = &argv;
                                            let arity = match fn_ {
                                                "Horei.Date.daysInMonth" |
                                                "Horei.Date.addDays" |
                                                "Horei.Date.subDays" |
                                                "Horei.Date.addMonths" |
                                                "Horei.Date.addYears" |
                                                "Horei.Period.endFrom" |
                                                "Horei.Period.lastDay" => 2,
                                                "Horei.Date.valid" |
                                                "Horei.Date.ofOrdinal" |
                                                "Horei.Date.weekday" => 1,
                                                _ => 3,
                                            };
                                            if argv.len() != arity {
                                                return Err(Error::Arity {
                                                    fn_: fn_.into(),
                                                    expected: arity,
                                                    got: argv.len(),
                                                });
                                            }
                                            if argv.iter().any(|v| !v.is_known()) {
                                                break 'builtin Ok(Val::Unknown(None));
                                            }
                                            let a = &argv[0];
                                            break 'builtin Ok(match fn_ {
                                                "Horei.notYetElapsedYears" => {
                                                    let last =
                                                        Period::Years(
                                                            nat_arg(fn_, &argv[1])?,
                                                        ).last_day(date_arg(fn_, a)?);
                                                    Val::Bool(date_arg(fn_, &argv[2])?.key() <= last.key())
                                                },
                                                "Horei.withinPeriod" => {
                                                    let event = date_arg(fn_, a)?;
                                                    let as_of = date_arg(fn_, &argv[2])?;
                                                    let last = period_arg(fn_, &argv[1])?.last_day(event);
                                                    Val::Bool(event.key() <= as_of.key() && as_of.key() <= last.key())
                                                },
                                                "Horei.Period.endFrom" => Val::Date(
                                                    period_arg(fn_, &argv[1])?.end_from(date_arg(fn_, a)?),
                                                ),
                                                "Horei.Period.lastDay" => Val::Date(
                                                    period_arg(fn_, &argv[1])?.last_day(date_arg(fn_, a)?),
                                                ),
                                                "Horei.Date.addDays" => Val::Date(
                                                    date_arg(fn_, a)?.add_days(nat_arg(fn_, &argv[1])?),
                                                ),
                                                "Horei.Date.subDays" => Val::Date(
                                                    date_arg(fn_, a)?.sub_days(nat_arg(fn_, &argv[1])?),
                                                ),
                                                "Horei.Date.addMonths" => Val::Date(
                                                    date_arg(fn_, a)?.add_months(nat_arg(fn_, &argv[1])?),
                                                ),
                                                "Horei.Date.addYears" => Val::Date(
                                                    date_arg(fn_, a)?.add_years(nat_arg(fn_, &argv[1])?),
                                                ),
                                                "Horei.Date.daysInMonth" => {
                                                    Val::Nat(
                                                        horei_api::days_in_month(
                                                            nat_arg(fn_, a)?,
                                                            nat_arg(fn_, &argv[1])?,
                                                        ).into(),
                                                    )
                                                },
                                                "Horei.Date.valid" => Val::Bool(date_arg(fn_, a)?.valid()),
                                                "Horei.Date.ofOrdinal" => Val::Date(
                                                    Date::from_ordinal(nat_arg(fn_, a)?),
                                                ),
                                                "Horei.Date.weekday" => Val::Nat(date_arg(fn_, a)?.weekday().into()),
                                                "Horei.Date.rollForward" => {
                                                    let Val::List(holidays) = &argv[1] else {
                                                        return Err(
                                                            Error::Type(format!("{fn_}: expected a list of dates")),
                                                        );
                                                    };
                                                    let holidays =
                                                        holidays
                                                            .iter()
                                                            .map(|h| date_arg(fn_, h))
                                                            .collect::<Result<Vec<_>>>()?;
                                                    let Val::Bool(weekends) = &argv[2] else {
                                                        return Err(Error::Type(format!("{fn_}: expected a Bool")));
                                                    };
                                                    Val::Date(date_arg(fn_, a)?.roll_forward(&holidays, *weekends))
                                                },
                                                _ => return Err(Error::UnknownFunction(fn_.into())),
                                            });
                                        },
                                        "Horei.withinDaysBefore" => {
                                            arity(3)?;
                                            Ok(match (&argv[0], &argv[1], &argv[2]) {
                                                (Val::Date(r), Val::Nat(n), Val::Date(d)) => {
                                                    let ref_ordinal = Nat::from(r.ordinal());
                                                    let end = Nat(Nat::from(d.ordinal()).0 + n.0.clone());
                                                    Val::Bool(d.key() <= r.key() && ref_ordinal <= end)
                                                },
                                                (a, b, c) if is_unknown(a) || is_unknown(b) || is_unknown(c) => {
                                                    Val::Unknown(None)
                                                },
                                                (a, b, c) => {
                                                    return Err(
                                                        Error::Type(format!("withinDaysBefore {a:?} {b:?} {c:?}")),
                                                    )
                                                },
                                            })
                                        },
                                        "Horei.Date.ordinal" => {
                                            arity(1)?;
                                            Ok(match &argv[0] {
                                                Val::Date(d) => Val::Nat(d.ordinal().into()),
                                                a if is_unknown(a) => Val::Unknown(None),
                                                a => return Err(Error::Type(format!("Date.ordinal {a:?}"))),
                                            })
                                        },
                                        "Horei.Date.key" => {
                                            arity(1)?;
                                            Ok(match &argv[0] {
                                                Val::Date(d) => Val::Nat(d.key().into()),
                                                a if is_unknown(a) => Val::Unknown(None),
                                                a => return Err(Error::Type(format!("Date.key {a:?}"))),
                                            })
                                        },
                                        "Horei.Date.mk" => {
                                            arity(3)?;
                                            Ok(match (&argv[0], &argv[1], &argv[2]) {
                                                (Val::Nat(y), Val::Nat(m), Val::Nat(d)) => Val::Date(Date {
                                                    year: y
                                                        .to_u64()
                                                        .ok_or_else(|| Error::Type(format!("invalid year {y}")))?,
                                                    month: m
                                                        .to_u64()
                                                        .ok_or_else(|| Error::Type(format!("invalid month {m}")))?,
                                                    day: d
                                                        .to_u64()
                                                        .ok_or_else(|| Error::Type(format!("invalid day {d}")))?,
                                                }),
                                                (a, b, c) if is_unknown(a) || is_unknown(b) || is_unknown(c) => {
                                                    Val::Unknown(None)
                                                },
                                                (a, b, c) => return Err(
                                                    Error::Type(format!("Date.mk {a:?} {b:?} {c:?}")),
                                                ),
                                            })
                                        },
                                        "Int.ofNat" => {
                                            arity(1)?;
                                            Ok(match &argv[0] {
                                                Val::Nat(n) => Val::Int(n.clone().into()),
                                                a if is_unknown(a) => Val::Unknown(None),
                                                a => return Err(Error::Type(format!("Int.ofNat {a:?}"))),
                                            })
                                        },
                                        "Int.toNat" => {
                                            arity(1)?;
                                            Ok(match &argv[0] {
                                                Val::Int(n) => Val::Nat(Nat(n.0.to_biguint().unwrap_or_default())),
                                                a if is_unknown(a) => Val::Unknown(None),
                                                a => return Err(Error::Type(format!("Int.toNat {a:?}"))),
                                            })
                                        },
                                        "Int.natAbs" => {
                                            arity(1)?;
                                            Ok(match &argv[0] {
                                                Val::Int(n) => Val::Nat(
                                                    Nat(n.0.abs().to_biguint().expect("absolute value")),
                                                ),
                                                a if is_unknown(a) => Val::Unknown(None),
                                                a => return Err(Error::Type(format!("Int.natAbs {a:?}"))),
                                            })
                                        },
                                        "Rat.ofInt" => {
                                            arity(1)?;
                                            Ok(match &argv[0] {
                                                Val::Int(n) => Val::Rat(n.clone().into()),
                                                a if is_unknown(a) => Val::Unknown(None),
                                                a => return Err(Error::Type(format!("Rat.ofInt {a:?}"))),
                                            })
                                        },
                                        "mkRat" => {
                                            arity(2)?;
                                            Ok(match (&argv[0], &argv[1]) {
                                                (Val::Int(n), Val::Nat(d)) => Val::Rat(
                                                    Rat::new(n.clone(), d.clone()),
                                                ),
                                                (a, b) if is_unknown(a) || is_unknown(b) => Val::Unknown(None),
                                                (a, b) => return Err(Error::Type(format!("mkRat {a:?} {b:?}"))),
                                            })
                                        },
                                        "Rat.divInt" => {
                                            arity(2)?;
                                            Ok(match (&argv[0], &argv[1]) {
                                                (Val::Int(n), Val::Int(d)) => {
                                                    if d.is_zero() {
                                                        Val::Rat(Rat::default())
                                                    } else {
                                                        let negative = d.0 < num_bigint::BigInt::from(0);
                                                        let numerator = if negative {
                                                            Int(-n.0.clone())
                                                        } else {
                                                            n.clone()
                                                        };
                                                        let denominator =
                                                            Nat(d.0.abs().to_biguint().expect("absolute value"));
                                                        Val::Rat(Rat::new(numerator, denominator))
                                                    }
                                                },
                                                (a, b) if is_unknown(a) || is_unknown(b) => Val::Unknown(None),
                                                (a, b) => return Err(
                                                    Error::Type(format!("Rat.divInt {a:?} {b:?}")),
                                                ),
                                            })
                                        },
                                        "Rat.floor" | "Rat.ceil" => {
                                            arity(1)?;
                                            Ok(match &argv[0] {
                                                Val::Rat(n) if fn_ == "Rat.floor" => Val::Int(n.floor()),
                                                Val::Rat(n) => Val::Int(n.ceil()),
                                                a if is_unknown(a) => Val::Unknown(None),
                                                a => return Err(Error::Type(format!("{fn_} {a:?}"))),
                                            })
                                        },
                                        "Rat.abs" => {
                                            arity(1)?;
                                            Ok(match &argv[0] {
                                                Val::Rat(n) if n.0 < num_rational::BigRational::default() => {
                                                    Val::Rat(Rat(-n.0.clone()))
                                                },
                                                Val::Rat(n) => Val::Rat(n.clone()),
                                                a if is_unknown(a) => Val::Unknown(None),
                                                a => return Err(Error::Type(format!("Rat.abs {a:?}"))),
                                            })
                                        },
                                        "Rat.ofScientific" => {
                                            arity(3)?;
                                            Ok(match (&argv[0], &argv[1], &argv[2]) {
                                                (Val::Nat(m), Val::Bool(negative), Val::Nat(exponent)) => {
                                                    let exponent_u32 = exponent.to_u32().ok_or_else(|| {
                                                        return Error::Type(
                                                            format!("decimal exponent is too large: {exponent}"),
                                                        );
                                                    })?;
                                                    let power =
                                                        Nat(num_bigint::BigUint::from(10u8).pow(exponent_u32));
                                                    let numerator = Int(num_bigint::BigInt::from(m.0.clone()));
                                                    if *negative {
                                                        Val::Rat(Rat::new(numerator, power))
                                                    } else {
                                                        Val::Rat(
                                                            Rat::new(
                                                                Int(numerator.0 * num_bigint::BigInt::from(power.0)),
                                                                Nat::from(1u64),
                                                            ),
                                                        )
                                                    }
                                                },
                                                (a, b, c) if is_unknown(a) || is_unknown(b) || is_unknown(c) => {
                                                    Val::Unknown(None)
                                                },
                                                (a, b, c) => {
                                                    return Err(
                                                        Error::Type(format!("Rat.ofScientific {a:?} {b:?} {c:?}")),
                                                    )
                                                },
                                            })
                                        },
                                        "Option.getD" => {
                                            arity(2)?;
                                            Ok(match &argv[0] {
                                                Val::None => argv[1].clone(),
                                                Val::Some(value) => (**value).clone(),
                                                Val::Unknown(p) => Val::Unknown(p.clone()),
                                                other => return Err(Error::Type(format!("Option.getD {other:?}"))),
                                            })
                                        },
                                        "Option.toList" => {
                                            arity(1)?;
                                            Ok(match &argv[0] {
                                                Val::None => Val::List(vec![]),
                                                Val::Some(x) => Val::List(vec![(**x).clone()]),
                                                Val::Unknown(p) => Val::Unknown(p.clone()),
                                                a => return Err(Error::Type(format!("Option.toList {a:?}"))),
                                            })
                                        },
                                        "List.append" => {
                                            arity(2)?;
                                            Ok(match (&argv[0], &argv[1]) {
                                                (Val::List(a), Val::List(b)) => {
                                                    Val::List(a.iter().chain(b.iter()).cloned().collect())
                                                },
                                                (a, b) if is_unknown(a) || is_unknown(b) => Val::Unknown(None),
                                                (a, b) => return Err(
                                                    Error::Type(format!("List.append {a:?} {b:?}")),
                                                ),
                                            })
                                        },
                                        "List.getElem?" => {
                                            arity(2)?;
                                            Ok(match (&argv[0], &argv[1]) {
                                                (Val::List(xs), Val::Nat(i)) => match i
                                                    .to_usize()
                                                    .and_then(|i| xs.get(i)) {
                                                    Some(x) => Val::Some(Box::new(x.clone())),
                                                    None => Val::None,
                                                },
                                                (a, b) if is_unknown(a) || is_unknown(b) => Val::Unknown(None),
                                                (a, b) => return Err(
                                                    Error::Type(format!("List.getElem? {a:?} {b:?}")),
                                                ),
                                            })
                                        },
                                        "List.range" => {
                                            arity(1)?;
                                            Ok(match &argv[0] {
                                                Val::Nat(n) => {
                                                    let n =
                                                        n
                                                            .to_usize()
                                                            .filter(|n| *n <= 10_000_000)
                                                            .ok_or_else(
                                                                || Error::Type(format!("List.range {n} is too long")),
                                                            )?;
                                                    Val::List((0 .. n).map(|i| Val::Nat(i.into())).collect())
                                                },
                                                a if is_unknown(a) => Val::Unknown(None),
                                                a => return Err(Error::Type(format!("List.range {a:?}"))),
                                            })
                                        },
                                        "List.getElem" => {
                                            arity(2)?;
                                            Ok(match (&argv[0], &argv[1]) {
                                                (Val::List(xs), Val::Nat(i)) => match i
                                                    .to_usize()
                                                    .and_then(|i| xs.get(i)) {
                                                    Some(x) => x.clone(),
                                                    None if ctx.blocked > 0 => Val::Unknown(None),
                                                    None => return Err(
                                                        Error::Type(format!("index {i} out of range")),
                                                    ),
                                                },
                                                (a, b) if is_unknown(a) || is_unknown(b) => Val::Unknown(None),
                                                (a, b) => return Err(
                                                    Error::Type(format!("List.getElem {a:?} {b:?}")),
                                                ),
                                            })
                                        },
                                        "%unreachable" => {
                                            if ctx.blocked > 0 {
                                                Ok(Val::Unknown(None))
                                            } else {
                                                Err(Error::Type("reached a branch Lean proves impossible".into()))
                                            }
                                        },
                                        "List.length" => {
                                            arity(1)?;
                                            Ok(match &argv[0] {
                                                Val::List(values) => Val::Nat(values.len().into()),
                                                Val::Unknown(p) => Val::Unknown(p.clone()),
                                                other => return Err(Error::Type(format!("List.length {other:?}"))),
                                            })
                                        },
                                        "List.sum" | "List.sumNat" | "List.sumInt" | "List.sumRat" => {
                                            arity(1)?;
                                            match &argv[0] {
                                                Val::List(values) => {
                                                    let mut sum = match (fn_, values.first()) {
                                                        ("List.sumInt", None | Some(Val::Int(_))) => Val::Int(
                                                            Int::from(0),
                                                        ),
                                                        ("List.sumRat", None | Some(Val::Rat(_))) => Val::Rat(
                                                            Rat::default(),
                                                        ),
                                                        ("List.sumNat", None | Some(Val::Nat(_))) => Val::Nat(
                                                            Nat::from(0u64),
                                                        ),
                                                        ("List.sum", None | Some(Val::Nat(_))) => Val::Nat(
                                                            Nat::from(0u64),
                                                        ),
                                                        (_, Some(Val::Int(_))) => Val::Int(Int::from(0)),
                                                        (_, Some(Val::Rat(_))) => Val::Rat(Rat::default()),
                                                        (_, Some(Val::Unknown(p))) => break 'builtin Ok(
                                                            Val::Unknown(p.clone()),
                                                        ),
                                                        (_, Some(other)) => {
                                                            return Err(
                                                                Error::Type(format!("List.sum element {other:?}")),
                                                            )
                                                        },
                                                        (_, None) => unreachable!(),
                                                    };
                                                    for value in values {
                                                        match (&mut sum, value) {
                                                            (Val::Nat(a), Val::Nat(b)) => a.0 += b.0.clone(),
                                                            (Val::Int(a), Val::Int(b)) => a.0 += b.0.clone(),
                                                            (Val::Rat(a), Val::Rat(b)) => a.0 += b.0.clone(),
                                                            (_, Val::Unknown(p)) => break 'builtin Ok(
                                                                Val::Unknown(p.clone()),
                                                            ),
                                                            (_, other) => {
                                                                return Err(
                                                                    Error::Type(format!("List.sum element {other:?}")),
                                                                )
                                                            },
                                                        }
                                                    }
                                                    Ok(sum)
                                                },
                                                Val::Unknown(p) => Ok(Val::Unknown(p.clone())),
                                                other => Err(Error::Type(format!("List.sum {other:?}"))),
                                            }
                                        },
                                        _ => Err(Error::UnknownFunction(fn_.into())),
                                    }
                                };
                                result?
                            } else {
                                let (params, body) = self.function(fn_)?;
                                if params.len() != argv.len() {
                                    return Err(Error::Arity {
                                        fn_: fn_.into(),
                                        expected: params.len(),
                                        got: argv.len(),
                                    });
                                }
                                if ctx.depth >= MAX_DEPTH {
                                    return Err(Error::Depth(MAX_DEPTH));
                                }
                                let partial = !argv.iter().all(Val::is_known);
                                if partial && ctx.active.iter().any(|(f, a)| f == fn_ && a == &argv) {
                                    Val::Unknown(None)
                                } else {
                                    ctx.consulted.insert(fn_.to_string());
                                    if partial {
                                        ctx.active.push((fn_.to_string(), argv.clone()));
                                    }
                                    let env: Env = params.iter().map(|p| p.name.clone()).zip(argv).collect();
                                    ctx.depth += 1;
                                    work.push(Work::Return {
                                        partial: partial,
                                        rest: Vec::new(),
                                    });
                                    work.push(Work::Eval(body, Rc::new(env)));
                                    continue;
                                }
                            }
                        },
                        Expr::And { .. } |
                        Expr::Or { .. } |
                        Expr::Implies { .. } |
                        Expr::Iff { .. } |
                        Expr::Call { .. } => {
                            let right = operand(&mut values);
                            let left = truth(&operand(&mut values))?;
                            if left.is_none() && conditional(e) {
                                ctx.blocked -= 1;
                            }
                            match (e, left, truth(&right)?) {
                                (Expr::And { .. }, _, Some(false)) | (Expr::Call { .. }, _, Some(true)) => Val
                                ::Bool(
                                    false,
                                ),
                                (Expr::And { .. }, Some(true), Some(true)) |
                                (Expr::Call { .. }, Some(true), Some(false)) => {
                                    Val::Bool(true)
                                },
                                (Expr::Or { .. } | Expr::Implies { .. }, _, Some(true)) => Val::Bool(true),
                                (Expr::Or { .. }, Some(false), Some(false)) |
                                (Expr::Implies { .. }, Some(true), Some(false)) => Val
                                ::Bool(
                                    false,
                                ),
                                (Expr::Iff { .. }, Some(a), Some(b)) => Val::Bool(a == b),
                                _ => Val::Unknown(None),
                            }
                        },
                        Expr::Ite { .. } => {
                            ctx.blocked -= 1;
                            let else_value = operand(&mut values);
                            let then_value = operand(&mut values);
                            if then_value == else_value && !matches!(then_value, Val::Unknown(_)) {
                                then_value
                            } else {
                                Val::Unknown(None)
                            }
                        },
                        Expr::App { args, .. } => {
                            let argv = values.split_off(values.len() - args.len());
                            work.push(Work::Apply(argv));
                            continue;
                        },
                        Expr::Proj { field, .. } => match operand(&mut values) {
                            Val::Unknown(p) => {
                                let child = p.map(|p| p.child(PathSeg::Field(field.clone())));
                                ctx.unknown(&child)
                            },
                            Val::Record { ty, fields } => match fields.get(field) {
                                Some(Val::Unknown(p)) => ctx.unknown(p),
                                Some(v) => v.clone(),
                                None => {
                                    return Err(Error::NoField {
                                        ty: ty,
                                        field: field.clone(),
                                    })
                                },
                            },
                            Val::Date(d) => match field.as_str() {
                                "year" => Val::Nat(d.year.into()),
                                "month" => Val::Nat(d.month.into()),
                                "day" => Val::Nat(d.day.into()),
                                _ => {
                                    return Err(Error::NoField {
                                        ty: "Horei.Date".into(),
                                        field: field.clone(),
                                    })
                                },
                            },
                            other => return Err(Error::Type(format!("projection .{field} of {other:?}"))),
                        },
                        Expr::Not { .. } => match truth(&operand(&mut values))? {
                            Some(b) => Val::Bool(!b),
                            None => Val::Unknown(None),
                        },
                        Expr::Neg { .. } => match operand(&mut values) {
                            Val::Int(n) => Val::Int(Int(-n.0)),
                            Val::Rat(n) => Val::Rat(Rat(-n.0)),
                            Val::Unknown(p) => Val::Unknown(p),
                            other => return Err(Error::Type(format!("cannot negate {other:?}"))),
                        },
                        Expr::Some { .. } => Val::Some(Box::new(operand(&mut values))),
                        Expr::Ctor { ty, name, args } => Val::Ctor {
                            ty: ty.clone(),
                            name: name.clone(),
                            args: values.split_off(values.len() - args.len()),
                        },
                        Expr::List { elems } => Val::List(values.split_off(values.len() - elems.len())),
                        Expr::Record { ty, fields } => {
                            let field_values = values.split_off(values.len() - fields.len());
                            Val::Record {
                                ty: ty.clone(),
                                fields: fields.iter().map(|(k, _)| k.clone()).zip(field_values).collect(),
                            }
                        },
                        Expr::Cons { .. } => {
                            let tail = operand(&mut values);
                            let head = operand(&mut values);
                            match tail {
                                Val::List(tail) => {
                                    let mut list = Vec::with_capacity(tail.len() + 1);
                                    list.push(head);
                                    list.extend(tail);
                                    Val::List(list)
                                },
                                Val::Unknown(p) => Val::Unknown(p),
                                other => return Err(Error::Type(format!("list cons onto {other:?}"))),
                            }
                        },
                        Expr::Eq { .. } => {
                            let r = operand(&mut values);
                            let l = operand(&mut values);
                            let mut unknowns = Vec::new();
                            l.unknowns(&mut unknowns);
                            r.unknowns(&mut unknowns);
                            if unknowns.is_empty() {
                                Val::Bool(l == r)
                            } else {
                                for u in unknowns {
                                    ctx.unknown(&u);
                                }
                                Val::Unknown(None)
                            }
                        },
                        Expr::Lt { .. } | Expr::Le { .. } => {
                            let r = operand(&mut values);
                            let l = operand(&mut values);
                            let ordering = match (l, r) {
                                (Val::Nat(a), Val::Nat(b)) => a.cmp(&b),
                                (Val::Int(a), Val::Int(b)) => a.cmp(&b),
                                (Val::Rat(a), Val::Rat(b)) => a.cmp(&b),
                                (Val::Date(a), Val::Date(b)) => a.key().cmp(&b.key()),
                                (Val::Unknown(_), _) | (_, Val::Unknown(_)) => {
                                    values.push(Val::Unknown(None));
                                    continue;
                                },
                                (a, b) => return Err(Error::Type(format!("cannot order {a:?} and {b:?}"))),
                            };
                            Val::Bool(if let Expr::Lt { .. } = e {
                                ordering.is_lt()
                            } else {
                                ordering.is_le()
                            })
                        },
                        Expr::Min { .. } | Expr::Max { .. } => {
                            let minimum = matches!(e, Expr::Min { .. });
                            let right = operand(&mut values);
                            let left = operand(&mut values);
                            match (left, right) {
                                (Val::Nat(a), Val::Nat(b)) => Val::Nat(extreme(minimum, a, b)),
                                (Val::Int(a), Val::Int(b)) => Val::Int(extreme(minimum, a, b)),
                                (Val::Rat(a), Val::Rat(b)) => Val::Rat(extreme(minimum, a, b)),
                                (Val::Date(a), Val::Date(b)) => Val::Date(extreme(minimum, a, b)),
                                (Val::Unknown(_), _) | (_, Val::Unknown(_)) => Val::Unknown(None),
                                (a, b) => return Err(Error::Type(format!("cannot order {a:?} and {b:?}"))),
                            }
                        },
                        Expr::Pow { .. } => {
                            let exponent = operand(&mut values);
                            let base = operand(&mut values);
                            let Val::Nat(exponent) = exponent else {
                                if is_unknown(&exponent) {
                                    values.push(Val::Unknown(None));
                                    continue;
                                }
                                return Err(Error::Type(format!("non-natural exponent {exponent:?}")));
                            };
                            let Some(exponent) = exponent.to_u32() else {
                                return Err(Error::Type(format!("exponent is too large to evaluate: {exponent}")));
                            };
                            match base {
                                Val::Nat(base) => Val::Nat(Nat(num_traits::Pow::pow(base.0, exponent))),
                                Val::Int(base) => Val::Int(Int(num_traits::Pow::pow(base.0, exponent))),
                                Val::Rat(base) => Val::Rat(Rat(num_traits::Pow::pow(base.0, exponent))),
                                Val::Unknown(p) => Val::Unknown(p),
                                other => return Err(Error::Type(format!("cannot exponentiate {other:?}"))),
                            }
                        },
                        Expr::Add { .. } |
                        Expr::Sub { .. } |
                        Expr::Mul { .. } |
                        Expr::Div { .. } |
                        Expr::Mod { .. } => {
                            let op = match e {
                                Expr::Add { .. } => "+",
                                Expr::Sub { .. } => "-",
                                Expr::Mul { .. } => "*",
                                Expr::Div { .. } => "/",
                                _ => "%",
                            };
                            let right = operand(&mut values);
                            let left = operand(&mut values);
                            match (left, right) {
                                (Val::Nat(a), Val::Nat(b)) => Val::Nat(match op {
                                    "+" => Nat(a.0 + b.0),
                                    "-" if a < b => Nat::from(0u64),
                                    "-" => Nat(a.0 - b.0),
                                    "*" => Nat(a.0 * b.0),
                                    "/" if b.is_zero() => Nat::from(0u64),
                                    "/" => Nat(a.0 / b.0),
                                    "%" if b.is_zero() => a,
                                    "%" => Nat(a.0 % b.0),
                                    _ => return Err(Error::Type(format!("unknown Nat operation {op}"))),
                                }),
                                (Val::Int(a), Val::Int(b)) => Val::Int(match op {
                                    "+" => Int(a.0 + b.0),
                                    "-" => Int(a.0 - b.0),
                                    "*" => Int(a.0 * b.0),
                                    "/" if b.is_zero() => Int::from(0),
                                    "/" => Int(a.0.div_euclid(&b.0)),
                                    "%" if b.is_zero() => a,
                                    "%" => Int(a.0.rem_euclid(&b.0)),
                                    _ => return Err(Error::Type(format!("unknown Int operation {op}"))),
                                }),
                                (Val::Rat(a), Val::Rat(b)) => Val::Rat(match op {
                                    "+" => Rat(a.0 + b.0),
                                    "-" => Rat(a.0 - b.0),
                                    "*" => Rat(a.0 * b.0),
                                    "/" if b.is_zero() => Rat::default(),
                                    "/" => Rat(a.0 / b.0),
                                    _ => return Err(Error::Type(format!("unknown Rat operation {op}"))),
                                }),
                                (Val::Unknown(_), _) | (_, Val::Unknown(_)) => Val::Unknown(None),
                                (a, b) => return Err(Error::Type(format!("cannot calculate {a:?} {op} {b:?}"))),
                            }
                        },
                        _ => unreachable!("no operands to finish"),
                    };
                    values.push(value);
                },
            }
        }
        return Ok(operand(&mut values));
    }

    fn structure_fields(&self, ctor: &str) -> Option<Vec<String>> {
        if ctor == "Horei.Date.mk" {
            return Some(vec!["year".into(), "month".into(), "day".into()]);
        }
        let (ty, _) = ctor.rsplit_once('.')?;
        return match &self.index.get(ty)?.ir {
            Some(Decl::Structure { fields, .. }) => {
                Some(fields.iter().map(|f| f.name.clone()).collect())
            },
            _ => None,
        };
    }

    pub fn terms_of(&self, fact: &Fact) -> &[FieldTerm] {
        return self.terms.get(fact).map(Vec::as_slice).unwrap_or(&[]);
    }

    fn unknown_pattern_bindings<'e>(pattern: &Pattern, bindings: &mut Env<'e>) {
        match pattern {
            Pattern::Any | Pattern::Nat { .. } | Pattern::Int { .. } | Pattern::Rat { .. } => { },
            Pattern::Bind { name } => bindings.push((name.clone(), Val::Unknown(None))),
            Pattern::Alias { name, pattern } => {
                bindings.push((name.clone(), Val::Unknown(None)));
                Self::unknown_pattern_bindings(pattern, bindings);
            },
            Pattern::Ctor { fields, .. } => {
                for field in fields {
                    Self::unknown_pattern_bindings(field, bindings);
                }
            },
        }
    }

    pub fn with_decls(decls: impl IntoIterator<Item = &'a DeclExport>, facts: &'a Facts) -> Self {
        let mut index = BTreeMap::new();
        for d in decls {
            index.insert(d.name.as_str(), d);
        }
        return Interpreter {
            terms: std::borrow::Cow::Borrowed(facts),
            index: index,
        };
    }
}

fn is_unknown(v: &Val) -> bool {
    matches!(v, Val::Unknown(_))
}

struct Loop<'e> {
    body: &'e Expr,
    env: Rc<Env<'e>>,
    kept: Vec<Val<'e>>,
    node: &'e Expr,
    started: bool,
    unknown: bool,
    values: std::vec::IntoIter<Val<'e>>,
    var: &'e str,
}

#[derive(Debug, Clone, PartialEq, Eq, serde::Serialize)]
pub struct Mismatch {
    pub expected: String,
    pub fn_: String,
    pub got: String,
    pub index: usize,
    pub source: String,
}

fn most_specific(paths: BTreeSet<InputPath>) -> Vec<InputPath> {
    let all: Vec<InputPath> = paths.into_iter().collect();
    return all.iter().filter(|p| !all.iter().any(|q| q != *p && q.starts_with(p))).cloned().collect();
}

fn nat_arg<T: TryFrom<u128>>(fn_: &str, v: &Val) -> Result<T> {
    return match v {
        Val::Nat(n) => n
            .to_u128()
            .and_then(|n| T::try_from(n).ok())
            .ok_or_else(|| Error::Type(format!("{fn_}: {n} does not fit the date representation"))),
        other => Err(Error::Type(format!("{fn_}: expected a natural number, got {other:?}"))),
    };
}

fn operand<'e>(values: &mut Vec<Val<'e>>) -> Val<'e> {
    return values.pop().expect("an operand on the value stack");
}

fn period_arg(fn_: &str, v: &Val) -> Result<Period> {
    return match v {
        Val::Ctor { ty, name, args } if ty == "Horei.Period" && args.len() == 1 => {
            Ok(match name.as_str() {
                "days" => Period::Days(nat_arg(fn_, &args[0])?),
                "weeks" => Period::Weeks(nat_arg(fn_, &args[0])?),
                "months" => Period::Months(nat_arg(fn_, &args[0])?),
                "years" => Period::Years(nat_arg(fn_, &args[0])?),
                other => return Err(Error::Type(format!("{fn_}: unknown period {other}"))),
            })
        },
        other => Err(Error::Type(format!("{fn_}: expected a period, got {other:?}"))),
    };
}

pub type Result<T> = std::result::Result<T, Error>;

fn truth(v: &Val) -> Result<Option<bool>> {
    return match v {
        Val::Bool(b) => Ok(Some(*b)),
        Val::Unknown(_) => Ok(None),
        other => Err(Error::Type(format!("expected a proposition, got {other:?}"))),
    };
}

fn undecided_read(index: &BTreeMap<&str, &DeclExport>, body: &Expr) -> Option<Option<(String, Vec<String>)>> {
    let mut bound: BTreeSet<&str> = BTreeSet::new();
    let mut reads: BTreeSet<(String, Vec<String>)> = BTreeSet::new();
    let mut pending = vec![body];
    let mut patterns: Vec<&Pattern> = Vec::new();
    while let Some(e) = pending.pop() {
        match e {
            Expr::Var { .. } => { },
            Expr::Proj { .. } => {
                let mut fields = Vec::new();
                let mut target = e;
                while let Expr::Proj { target: inner, field } = target {
                    fields.push(field.clone());
                    target = inner;
                }
                match target {
                    Expr::Var { name } => {
                        fields.reverse();
                        reads.insert((name.clone(), fields));
                    },
                    other => pending.push(other),
                }
            },
            Expr::BoolLit { .. } |
            Expr::NatLit { .. } |
            Expr::IntLit { .. } |
            Expr::RatLit { .. } |
            Expr::Date { .. } |
            Expr::None => {
            },
            Expr::Call { fn_, args } => {
                let undecided =
                    index
                        .get(fn_.as_str())
                        .and_then(|g| g.term.as_ref())
                        .is_some_and(|t| t.status != horei_api::TermStatus::Defined);
                if !undecided {
                    pending.extend(args);
                }
            },
            Expr::Ctor { args, .. } | Expr::List { elems: args } => pending.extend(args),
            Expr::Record { fields, .. } => pending.extend(fields.iter().map(|(_, v)| v)),
            Expr::Not { operand } | Expr::Neg { operand } | Expr::Some { value: operand } => pending.push(operand),
            Expr::And { left, right } |
            Expr::Or { left, right } |
            Expr::Iff { left, right } |
            Expr::Eq { left, right } |
            Expr::Lt { left, right } |
            Expr::Le { left, right } |
            Expr::Add { left, right } |
            Expr::Sub { left, right } |
            Expr::Mul { left, right } |
            Expr::Div { left, right } |
            Expr::Mod { left, right } |
            Expr::Min { left, right } |
            Expr::Max { left, right } |
            Expr::Cons { head: left, tail: right } |
            Expr::Pow { base: left, exponent: right } |
            Expr::Implies { premise: left, conclusion: right } => {
                pending.push(left);
                pending.push(right);
            },
            Expr::Ite { condition, then_branch, else_branch } => {
                pending.push(condition);
                pending.push(then_branch);
                pending.push(else_branch);
            },
            Expr::Exists { var, over, body } |
            Expr::Forall { var, over, body } |
            Expr::Map { var, over, body } |
            Expr::Filter { var, over, body } => {
                bound.insert(var);
                pending.push(over);
                pending.push(body);
            },
            Expr::Fold { acc, var, init, over, body } => {
                bound.insert(acc);
                bound.insert(var);
                pending.push(init);
                pending.push(over);
                pending.push(body);
            },
            Expr::OptionBind { var, value, body } => {
                bound.insert(var);
                pending.push(value);
                pending.push(body);
            },
            Expr::Cases { targets, arms } => {
                pending.extend(targets);
                for (ps, arm) in arms {
                    patterns.extend(ps);
                    pending.push(arm);
                }
            },
            Expr::Lam { params, body } => {
                bound.extend(params.iter().map(String::as_str));
                pending.push(body);
            },
            Expr::App { fn_, args } => {
                pending.push(fn_);
                pending.extend(args);
            },
        }
    }
    while let Some(p) = patterns.pop() {
        match p {
            Pattern::Bind { name } => {
                bound.insert(name);
            },
            Pattern::Alias { name, pattern } => {
                bound.insert(name);
                patterns.push(pattern);
            },
            Pattern::Ctor { fields, .. } => patterns.extend(fields),
            Pattern::Any | Pattern::Int { .. } | Pattern::Nat { .. } | Pattern::Rat { .. } => { },
        }
    }
    reads.retain(
        |(var, fields)| !bound.contains(var.as_str()) && fields.last().map(String::as_str) != Some("番号"),
    );
    if reads.len() > 1 {
        return None;
    }
    return Some(reads.into_iter().next());
}

#[derive(Debug, Clone, PartialEq, Eq)]
enum Val<'e> {
    Bool(bool),
    Closure {
        params: &'e [String],
        body: &'e Expr,
        env: Rc<Env<'e>>,
    },
    Ctor {
        ty: String,
        name: String,
        args: Vec<Val<'e>>,
    },
    Date(Date),
    Int(Int),
    List(Vec<Val<'e>>),
    Nat(Nat),
    None,
    Rat(Rat),
    Record {
        ty: String,
        fields: BTreeMap<String, Val<'e>>,
    },
    Some(Box<Val<'e>>),
    Unknown(Option<InputPath>),
}

impl<'e> Val<'e> {
    fn is_known(&self) -> bool {
        let mut unknowns = Vec::new();
        self.unknowns(&mut unknowns);
        return unknowns.is_empty();
    }

    fn to_value(&self) -> Value {
        return match self {
            Val::Unknown(_) => Value::Unknown,
            Val::Bool(b) => Value::Bool(*b),
            Val::Nat(n) => Value::Nat(n.clone()),
            Val::Int(n) => Value::Int(n.clone()),
            Val::Rat(n) => Value::Rat(n.clone()),
            Val::Date(d) => Value::Date(*d),
            Val::None => Value::None,
            Val::Some(x) => Value::Some(Box::new(x.to_value())),
            Val::List(xs) => Value::List(xs.iter().map(Val::to_value).collect()),
            Val::Ctor { ty, name, args } => Value::Ctor {
                ty: ty.clone(),
                name: name.clone(),
                args: args.iter().map(Val::to_value).collect(),
            },
            Val::Record { ty, fields } => Value::Record {
                ty: ty.clone(),
                fields: fields.iter().map(|(k, v)| (k.clone(), v.to_value())).collect(),
            },
            Val::Closure { .. } => Value::Unknown,
        };
    }

    fn unknowns(&self, out: &mut Vec<Option<InputPath>>) {
        let mut pending = vec![self];
        while let Some(v) = pending.pop() {
            match v {
                Val::Unknown(p) => out.push(p.clone()),
                Val::Some(x) => pending.push(x),
                Val::List(xs) | Val::Ctor { args: xs, .. } => pending.extend(xs.iter().rev()),
                Val::Record { fields, .. } => pending.extend(fields.values().rev()),
                _ => { },
            }
        }
    }
}

enum Waiting {
    Arm,
    Body,
    Target,
}

enum Work<'e> {
    Apply(Vec<Val<'e>>),
    Cases(Box<Cases<'e>>),
    Eval(&'e Expr, Rc<Env<'e>>),
    Finish(&'e Expr),
    Loop(Box<Loop<'e>>),
    Return {
        partial: bool,
        rest: Vec<Val<'e>>,
    },
    Then(&'e Expr, Rc<Env<'e>>),
}
