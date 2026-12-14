#[cfg(test)]
mod tests;

use {
    crate::decls::PartOf,
    horei_api::Provision,
    serde::{
        Deserialize,
        Serialize,
    },
    serde_json::Value as Json,
    std::collections::BTreeMap,
};

fn children(n: &Json) -> impl Iterator<Item = &Json> {
    return n.get("children").and_then(|c| c.as_array()).into_iter().flatten();
}

fn is_zero(n: &usize) -> bool {
    return *n == 0;
}

pub fn placement_law(
    provision: Option<&Provision>,
    is_term: bool,
    module: &str,
    parts: &[PartOf],
) -> Option<String> {
    if let Some(p) = provision.filter(|_| is_term) {
        return Some(p.instrument.law_id.clone());
    }
    if let Some(first) = parts.first() {
        if parts.iter().all(|p| p.law_id == first.law_id) {
            return Some(first.law_id.clone());
        }
    }
    if let Some(p) = provision {
        return Some(p.instrument.law_id.clone());
    }
    let rest = module.strip_prefix("Law.L")?;
    return rest.split('.').next().map(str::to_string);
}

#[derive(Debug, Clone, Default, PartialEq, Eq, Serialize, Deserialize)]
pub struct Scope {
    #[serde(default, skip_serializing_if = "Option::is_none")]
    pub anchor: Option<String>,
    #[serde(default, skip_serializing_if = "is_zero")]
    pub depth: usize,
}

impl Scope {
    pub fn chain<'a>(&self, tree: &Tree<'a>) -> Vec<&'a Json> {
        return self
            .anchor
            .as_deref()
            .and_then(|a| tree.chain(a))
            .map(|c| c[..self.depth.min(c.len())].to_vec())
            .unwrap_or_default();
    }
}

pub fn scope(
    tree: &Tree<'_>,
    law_id: &str,
    is_term: bool,
    provision: Option<&Provision>,
    module: &str,
    parts: &[PartOf],
) -> Scope {
    if is_term {
        if let Some(p) = provision.filter(|p| p.instrument.law_id == law_id) {
            let path = p.path();
            if let Some(chain) = tree.chain(&path) {
                for (i, n) in chain.iter().enumerate().rev() {
                    let s = n.get("text").and_then(|x| x.as_str()).unwrap_or("");
                    let found =
                        [
                            ("この法律において", None),
                            ("この政令において", None),
                            ("この府令において", None),
                            ("この省令において", None),
                            ("この命令において", None),
                            ("この規則において", None),
                            ("この編において", Some("Part")),
                            ("この章において", Some("Chapter")),
                            ("この節において", Some("Section")),
                            ("この款において", Some("Subsection")),
                            ("この目において", Some("Division")),
                            ("この条において", Some("Article")),
                            ("この項において", Some("Paragraph")),
                            ("この号において", Some("Item")),
                        ]
                            .iter()
                            .filter_map(|(phrase, tag)| s.find(phrase).map(|at| (at, *tag)))
                            .min_by_key(|(at, _)| *at);
                    if let Some((_, tag)) = found {
                        match tag {
                            None => return Scope::default(),
                            Some(tag) => {
                                if let Some(j) =
                                    chain[..=i]
                                        .iter()
                                        .rposition(|a| a.get("tag").and_then(|x| x.as_str()) == Some(tag)) {
                                    return Scope {
                                        anchor: Some(path),
                                        depth: j + 1,
                                    };
                                }
                            },
                        }
                        break;
                    }
                    if n.get("tag").and_then(|x| x.as_str()) == Some("Article") {
                        break;
                    }
                }
                return Scope {
                    anchor: Some(path),
                    depth: chain.len(),
                };
            }
        }
    }
    if parts.iter().any(|p| p.law_id == law_id) {
        let chains: Vec<(&str, &[&Json])> =
            parts
                .iter()
                .filter(|p| p.law_id == law_id)
                .filter_map(|p| tree.chain(&p.path).map(|c| (p.path.as_str(), c)))
                .collect();
        if let Some((anchor, first)) = chains.first() {
            let mut n = first.len();
            for (_, c) in &chains[1..] {
                n = n.min(first.iter().zip(c.iter()).take_while(|(a, b)| std::ptr::eq(**a, **b)).count());
            }
            return Scope {
                anchor: Some(anchor.to_string()),
                depth: n,
            };
        }
    }
    if parts.is_empty() {
        let article = module.rsplit('.').next().and_then(|m| m.strip_prefix("Art"));
        if let Some((a, chain)) = article.and_then(|a| tree.chain(a).map(|c| (a, c))) {
            return Scope {
                anchor: Some(a.to_string()),
                depth: chain.len(),
            };
        }
    }
    return Scope::default();
}

pub struct Tree<'a> {
    chains: BTreeMap<&'a str, Vec<&'a Json>>,
}

impl<'a> Tree<'a> {
    pub fn chain(&self, path: &str) -> Option<&[&'a Json]> {
        return self.chains.get(path).map(Vec::as_slice);
    }

    pub fn new(law: &'a Json) -> Self {
        fn walk<'a>(n: &'a Json, stack: &mut Vec<&'a Json>, out: &mut BTreeMap<&'a str, Vec<&'a Json>>) {
            stack.push(n);
            if let Some(p) = n.get("path").and_then(|p| p.as_str()) {
                out.insert(p, stack.clone());
            }
            for c in children(n) {
                walk(c, stack, out);
            }
            stack.pop();
        }

        let mut chains = BTreeMap::new();
        for c in children(&law["root"]) {
            walk(c, &mut Vec::new(), &mut chains);
        }
        return Tree { chains: chains };
    }
}
