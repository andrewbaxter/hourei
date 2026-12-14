use {
    crate::decls::part_of,
    horei_api::{
        DeclExport,
        Export,
    },
    super::*,
};

#[test]
fn a_concept_spanning_laws_stays_with_its_declaration() {
    let e =
        export(
            vec![
                decl("壬", Some(("X", "3", Some(1))), false, &["癸"]),
                decl("癸", Some(("Y", "1", None)), false, &[]),
            ],
        );
    let d = find(&e, "壬");
    assert_eq!(placement_law(d.provision.as_ref(), false, &d.module, &parts(&e, "壬")).as_deref(), Some("X"));
    let e = export(vec![decl("子", None, false, &["癸"]), decl("癸", Some(("Y", "1", None)), false, &[])]);
    let d = find(&e, "子");
    assert_eq!(placement_law(d.provision.as_ref(), false, &d.module, &parts(&e, "子")).as_deref(), Some("Y"));
}

#[test]
fn a_definition_is_scoped_where_it_says() {
    let law = law();
    let tree = Tree::new(&law);
    let e =
        export(
            vec![
                decl("甲", Some(("X", "2", Some(1))), true, &[]),
                decl("丙", Some(("X", "2", Some(2))), true, &[]),
            ],
        );
    let tags = |name: &str| {
        let d = find(&e, name);
        return scope(&tree, "X", true, d.provision.as_ref(), &d.module, &parts(&e, name))
            .chain(&tree)
            .iter()
            .map(|n| n["tag"].as_str().unwrap().to_string())
            .collect::<Vec<_>>();
    };
    assert_eq!(tags("甲"), Vec::<String>::new());
    assert_eq!(tags("丙"), ["MainProvision", "Chapter"]);
}

#[test]
fn a_rule_is_placed_at_the_lowest_element_holding_what_it_is_part_of() {
    let law = law();
    let tree = Tree::new(&law);
    let e =
        export(
            vec![
                decl("戊", Some(("X", "3", Some(1))), false, &["庚", "甲"]),
                decl("庚", Some(("X", "3", Some(2))), false, &[]),
                decl("甲", Some(("X", "2", Some(1))), true, &[]),
            ],
        );
    let p = parts(&e, "戊");
    let cited: Vec<(&str, Option<&str>)> = p.iter().map(|p| (p.path.as_str(), p.via.as_deref())).collect();
    assert_eq!(cited, [("3/1", None), ("3/2", Some("庚"))]);
    let d = find(&e, "戊");
    let chain = scope(&tree, "X", false, d.provision.as_ref(), &d.module, &p).chain(&tree);
    assert_eq!(chain.last().and_then(|n| n.get("path")).and_then(|p| p.as_str()), Some("3"));
    let e =
        export(
            vec![
                decl("己", Some(("X", "3", Some(1))), false, &["癸"]),
                decl("癸", Some(("Y", "1", None)), false, &[]),
            ],
        );
    let d = find(&e, "己");
    let chain = scope(&tree, "X", false, d.provision.as_ref(), &d.module, &parts(&e, "己")).chain(&tree);
    assert_eq!(chain.last().and_then(|n| n.get("path")).and_then(|p| p.as_str()), Some("3/1"));
}

#[test]
fn a_term_stating_no_scope_stays_at_its_own_statement() {
    let law = law();
    let tree = Tree::new(&law);
    let e =
        export(
            vec![
                decl("辛", Some(("X", "3", Some(2))), true, &["乙", "癸"]),
                decl("乙", Some(("X", "2", Some(1))), false, &[]),
                decl("癸", Some(("Y", "1", None)), false, &[]),
            ],
        );
    let d = find(&e, "辛");
    let p = parts(&e, "辛");
    assert_eq!(p.len(), 3);
    assert_eq!(placement_law(d.provision.as_ref(), true, &d.module, &p).as_deref(), Some("X"));
    let chain = scope(&tree, "X", true, d.provision.as_ref(), &d.module, &p).chain(&tree);
    assert_eq!(chain.last().and_then(|n| n.get("path")).and_then(|p| p.as_str()), Some("3/2"));
}

fn decl(name: &str, cites: Option<(&str, &str, Option<u64>)>, term: bool, deps: &[&str]) -> DeclExport {
    let provision = cites.map(|(law, article, paragraph)| {
        return serde_json::json!({
            "instrument": {
                "kind": "act",
                "lawId": law,
                "revisionId": "r"
            },
            "article": article,
            "paragraph": paragraph,
        });
    });
    let term = term.then(|| serde_json::json!({
        "source": name,
        "status": "defined"
    }));
    return serde_json::from_value(serde_json::json!({
        "name": name,
        "module": "Law.LX.Art2",
        "kind": "def",
        "type": "Prop",
        "provision": provision,
        "term": term,
        "deps": deps,
    })).unwrap();
}

fn export(decls: Vec<DeclExport>) -> Export {
    return Export {
        decls: decls,
        ..Default::default()
    };
}

fn find<'e>(e: &'e Export, name: &str) -> &'e DeclExport {
    return e.decls.iter().find(|d| d.name == name).unwrap();
}

fn law() -> Json {
    let para = |path: &str, num: &str, text: &str| serde_json::json!({
        "tag": "Paragraph",
        "path": path,
        "num": num,
        "text": text,
    });
    return serde_json::json!({
        "root": {
            "tag": "LawBody",
            "children":[{
                "tag": "MainProvision",
                "children":[{
                    "tag": "Chapter",
                    "title": "第一章",
                    "children":[{
                        "tag": "Article",
                        "path": "2",
                        "title": "第二条",
                        "children":[para("2/1", "1", "この法律において「甲」とは、乙をいう。"), para("2/2", "2", "この章において「丙」とは、丁をいう。"),]
                    }, {
                        "tag": "Article",
                        "path": "3",
                        "title": "第三条",
                        "children":[para("3/1", "1", "戊は、己とする。"), para("3/2", "2", "庚は、辛とする。"),]
                    },]
                },]
            },]
        }
    });
}

fn parts(e: &Export, name: &str) -> Vec<PartOf> {
    let by_name: BTreeMap<&str, &DeclExport> = e.decls.iter().map(|d| (d.name.as_str(), d)).collect();
    return part_of(&by_name, by_name[name]);
}
