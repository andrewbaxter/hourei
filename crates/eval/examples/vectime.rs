use std::io::Write;

fn main() {
    let p = std::env::args().nth(1).unwrap();
    let e = horei_api::Export::from_json(&std::fs::read_to_string(p).unwrap()).unwrap();
    let module = std::env::args().nth(2);
    let own: std::collections::BTreeSet<&str> =
        e
            .decls
            .iter()
            .filter(|d| module.as_deref().is_none_or(|m| d.module == m))
            .map(|d| d.name.as_str())
            .collect();
    let interp = horei_eval::Interpreter::new(&e);
    let t0 = std::time::Instant::now();
    for v in e.vectors.iter().filter(|v| own.contains(v.fn_.as_str())) {
        println!("START {}", v.source);
        std::io::stdout().flush().unwrap();
        let t = std::time::Instant::now();
        let _ = interp.apply(&v.fn_, &v.args);
        let d = t.elapsed().as_secs_f64();
        if d > 5.0 {
            println!("SLOW {d:.1}s {}", v.source);
        }
    }
    println!("TOTAL {:.1}s for {} vectors", t0.elapsed().as_secs_f64(), e.vectors.len());
}
