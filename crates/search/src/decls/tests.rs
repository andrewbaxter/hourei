use {
    horei_eval::{
        Interpreter,
        facts,
    },
    super::*,
};

fn agrees_with_the_whole_export(export: &Export, page_bytes: usize, fetch_each: bool) {
    let facts = facts(&export.decls);
    let files = build_with(export, &facts, page_bytes);
    assert!(files.root.first.len() > 1, "expected several pages");
    let whole = Interpreter::new(export);
    let known: BTreeSet<&str> = export.decls.iter().map(|d| d.name.as_str()).collect();
    let mut all = Loaded::default();
    if !fetch_each {
        load(&files, &mut all, &known.iter().copied().collect::<Vec<_>>(), false);
    }
    let loaded_for = |roots: &[&str]| {
        let mut loaded = Loaded::default();
        load(&files, &mut loaded, roots, true);
        return loaded;
    };
    for d in export.decls.iter().filter(|d| matches!(d.ir, Some(Decl::Function { .. }))) {
        let fresh;
        let loaded = if fetch_each {
            fresh = loaded_for(&[&d.name]);
            &fresh
        } else {
            &all
        };
        let part = Interpreter::with_decls(loaded.closure(&files.root, &[&d.name]).unwrap(), &facts);
        assert_eq!(
            format!("{:?}", part.form(&d.name)),
            format!("{:?}", whole.form(&d.name)),
            "form of {} from its closure",
            d.name
        );
    }
    for v in &export.vectors {
        let mut roots = BTreeSet::from([v.fn_.clone()]);
        names_in(&serde_json::to_value(&v.args).unwrap(), &known, &mut roots);
        names_in(&serde_json::to_value(&v.expected).unwrap(), &known, &mut roots);
        let roots: Vec<&str> = roots.iter().map(String::as_str).collect();
        let fresh;
        let loaded = if fetch_each {
            fresh = loaded_for(&roots);
            &fresh
        } else {
            &all
        };
        let part = Interpreter::with_decls(loaded.closure(&files.root, &roots).unwrap(), &facts);
        assert_eq!(
            format!("{:?}", part.apply(&v.fn_, &v.args)),
            format!("{:?}", whole.apply(&v.fn_, &v.args)),
            "vector {} from its closure",
            v.source
        );
    }
}

fn corpus(file: &str) -> Option<Export> {
    let path = match std::env::var("HOREI_CORPUS") {
        Ok(p) => std::path::Path::new(&p).with_file_name(file),
        Err(_) => std::path::Path::new(env!("CARGO_MANIFEST_DIR")).join("../../lean/nosync/build").join(file),
    };
    let s = std::fs::read_to_string(&path).ok()?;
    return Some(Export::from_json(&s).expect("the export matches horei-api"));
}

#[test]
fn every_declaration_is_found_with_its_users() {
    let export = corpus("fixture.json").expect("fixture.json: run `lake build` in lean/ or set HOREI_CORPUS");
    let files = build_with(&export, &BTreeMap::new(), 4 << 10);
    let root = Root::from_json(&serde_json::to_string(&files.root).unwrap()).unwrap();
    assert_eq!(root.count as usize, export.decls.len());
    let names: Vec<&str> = export.decls.iter().map(|d| d.name.as_str()).collect();
    let mut loaded = Loaded::default();
    load(&files, &mut loaded, &names, false);
    for d in &export.decls {
        let r = loaded.get(&root, &d.name).unwrap().unwrap_or_else(|| panic!("{} is not in the pages", d.name));
        assert_eq!(&r.decl, d);
        let users: Vec<&str> =
            export.decls.iter().filter(|u| u.deps.contains(&d.name)).map(|u| u.name.as_str()).collect();
        assert_eq!(r.used_by, users, "users of {}", d.name);
        let vectors: Vec<&Vector> = export.vectors.iter().filter(|v| v.fn_ == d.name).collect();
        assert_eq!(r.vectors.iter().collect::<Vec<_>>(), vectors, "vectors of {}", d.name);
        assert!(!r.refs.contains(&d.name));
    }
    assert!(loaded.get(&root, "«no such».«declaration»").unwrap().is_none());
    assert_eq!(Loaded::default().missing(&root, &["\u{0}before everything"], true), Vec::<usize>::new());
}

fn load(files: &Files, loaded: &mut Loaded, names: &[&str], closure: bool) {
    loop {
        let missing = loaded.missing(&files.root, names, closure);
        if missing.is_empty() {
            return;
        }
        for p in missing {
            let (a, b) = files.root.range(p);
            loaded.add(p, &files.pages[a as usize .. b as usize]).unwrap();
        }
    }
}

fn names_in(v: &serde_json::Value, known: &BTreeSet<&str>, out: &mut BTreeSet<String>) {
    match v {
        serde_json::Value::String(s) if known.contains(s.as_str()) => {
            out.insert(s.clone());
        },
        serde_json::Value::Array(a) => {
            for x in a {
                names_in(x, known, out);
            }
        },
        serde_json::Value::Object(o) => {
            for x in o.values() {
                names_in(x, known, out);
            }
        },
        _ => { },
    }
}

#[test]
fn rules_are_listed_a_page_at_a_time() {
    let export = corpus("fixture.json").expect("fixture.json: run `lake build` in lean/ or set HOREI_CORPUS");
    let files = build_with(&export, &BTreeMap::new(), 4 << 10);
    let dir = std::env::temp_dir().join(format!("horei-rules-{}", std::process::id()));
    files.write(&dir).unwrap();
    let bytes = std::fs::read(dir.join(RULES)).unwrap();
    let (total, all) = rules_page(&bytes, None, 0, usize::MAX).unwrap();
    assert_eq!(total, files.rules.len());
    assert_eq!(all, files.rules);
    let (_, page) = rules_page(&bytes, None, 1, 2).unwrap();
    assert_eq!(page, files.rules[1 .. 3.min(total)]);
    let law = files.rules.iter().find_map(|r| r.provision.as_ref()).unwrap().law_id.clone();
    let (in_law, listed) = rules_page(&bytes, Some(&law), 0, usize::MAX).unwrap();
    assert_eq!(in_law, listed.len());
    assert!(listed.iter().all(|r| r.provision.as_ref().unwrap().law_id == law));
    assert_eq!(rules_page(&bytes, Some("no such law"), 0, 10).unwrap(), (0, vec![]));
    std::fs::remove_dir_all(&dir).unwrap();
}

#[test]
fn the_corpus_evaluates_from_closures() {
    let export = corpus("corpus.json").expect("corpus.json: run `lake build` in lean/ or set HOREI_CORPUS");
    agrees_with_the_whole_export(&export, PAGE_BYTES, false);
}

#[test]
fn the_fixture_evaluates_from_closures() {
    let export = corpus("fixture.json").expect("fixture.json: run `lake build` in lean/ or set HOREI_CORPUS");
    agrees_with_the_whole_export(&export, 4 << 10, true);
    for v in &export.views {
        agrees_with_the_whole_export(&export.view(&v.id).unwrap(), 4 << 10, true);
    }
}
