use super::*;

#[test]
fn a_place_is_grouped_by_its_article() {
    let step = |tag: &str, label: &str| Step {
        label: label.to_string(),
        path: None,
        tag: tag.to_string(),
    };
    let place = Place {
        law_id: "X".into(),
        order: vec![0, 2, 1, 0],
        steps: vec![
            step("MainProvision", ""),
            step("Chapter", "第一章"),
            step("Article", "第四条"),
            step("Paragraph", "第1項"),
        ],
    };
    let (order, steps) = place.article();
    assert_eq!(order, [0, 2, 1]);
    assert_eq!(steps.len(), 3);
}

#[test]
fn cards_are_found_by_name_across_pages() {
    let card = |name: &str| Card {
        defined_by: vec![],
        defines: vec![],
        name: name.to_string(),
        place: Place::default(),
        quotes: vec![],
        term: None,
        used_by: vec![],
        uses: vec![],
    };
    let names: Vec<String> = (0 .. 200).map(|i| format!("«法».«概念{i:03}»")).collect();
    let (root, pages) = cards(names.iter().rev().map(|n| card(n)).collect(), 512);
    assert!(root.first.len() > 1, "expected several pages");
    assert_eq!(root.count, 200);
    let root = Root::from_json(&serde_json::to_string(&root).unwrap()).unwrap();
    for n in &names {
        let p = root.page_of(n).unwrap();
        let (a, b) = root.range(p);
        assert_eq!(card_in(&pages[a as usize .. b as usize], n).unwrap(), Some(card(n)));
    }
    let (a, b) = root.range(0);
    assert_eq!(card_in(&pages[a as usize .. b as usize], "«法».«ない»").unwrap(), None);
}
