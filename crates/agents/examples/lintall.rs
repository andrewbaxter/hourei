fn main() {
    let a: Vec<String> = std::env::args().collect();
    let export = horei_api::Export::from_json(&std::fs::read_to_string(&a[1]).unwrap()).unwrap();
    let (law, _, _) = horei_site::law_tree(std::path::Path::new(&a[2]), &export, &a[4]).unwrap();
    let index = horei_lint::LawIndex::new(&law, &export);
    let mut modules: Vec<&str> =
        export
            .decls
            .iter()
            .filter(|d| d.provision.as_ref().is_some_and(|p| p.instrument.law_id == a[4]))
            .map(|d| d.module.as_str())
            .collect();
    modules.sort();
    modules.dedup();
    for m in modules {
        let path = format!("{}/{}.lean", a[3], m.replace('.', "/"));
        let source = std::fs::read_to_string(&path).unwrap_or_default();
        for f in horei_lint::check(&export, &index, m, &source).findings {
            println!("{m}\t{}\t{}\t{}", f.check, f.provision, f.message);
        }
    }
}
