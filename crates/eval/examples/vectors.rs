fn main() {
    let p = std::env::args().nth(1).unwrap();
    let e = horei_api::Export::from_json(&std::fs::read_to_string(p).unwrap()).unwrap();
    for m in horei_eval::check_vectors(&e) {
        println!("{} expected {} got {}", m.source, m.expected, m.got);
    }
}
