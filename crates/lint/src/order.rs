#[cfg(test)]
mod tests {
    use super::*;

    #[test]
    fn dependencies_first_and_cycles_grouped() {
        let mut deps: BTreeMap<Unit, BTreeSet<Unit>> = BTreeMap::new();
        deps.insert(u("5"), [u("2")].into());
        deps.insert(u("2"), [u("3")].into());
        deps.insert(u("3"), [u("2"), u("4")].into());
        deps.insert(u("4"), BTreeSet::new());
        deps.insert(u("9"), BTreeSet::new());
        let o = order(&deps, |x| x.article.clone());
        let flat: Vec<Vec<&str>> =
            o.groups.iter().map(|g| g.iter().map(|x| x.article.as_str()).collect()).collect();
        assert_eq!(flat, vec![vec!["4"], vec!["2", "3"], vec!["5"], vec!["9"]]);
        assert_eq!(o.needs[2], [0, 1].into());
        assert!(o.needs[3].is_empty());
    }

    fn u(a: &str) -> Unit {
        return Unit {
            law_id: "L".into(),
            article: a.into(),
        };
    }
}

use {
    crate::{
        check::LawIndex,
        parse::{
            Modality,
            ParenKind,
            self,
        },
    },
    std::collections::{
        BTreeMap,
        BTreeSet,
    },
};

pub fn article_of(path: &str) -> &str {
    return path.split('/').next().unwrap_or(path);
}

pub fn dependencies(laws: &[LawIndex<'_>]) -> BTreeMap<Unit, BTreeSet<Unit>> {
    let mut deps: BTreeMap<Unit, BTreeSet<Unit>> = BTreeMap::new();
    for law in laws {
        for path in law.nodes.keys() {
            let from = Unit {
                law_id: law.law_id.clone(),
                article: article_of(path).to_owned(),
            };
            let mut targets = BTreeSet::new();
            for r in law.references(path) {
                let (Some(target_law), Some(target)) = (&r.law_id, &r.path) else {
                    continue
                };
                if !r.depends() {
                    continue;
                }
                let Some(to_law) = laws.iter().find(|l| &l.law_id == target_law) else {
                    continue
                };
                let first = article_of(target);
                let last = r.through.as_deref().map(article_of).unwrap_or(first);
                let articles = &to_law.base.articles;
                let span =
                    match (articles.iter().position(|a| a == first), articles.iter().position(|a| a == last)) {
                        (Some(i), Some(j)) if i < j => articles[i ..= j].to_vec(),
                        _ => vec![first.to_owned()],
                    };
                for article in span {
                    if !to_law.nodes.contains_key(&article) {
                        continue;
                    }
                    let to = Unit {
                        law_id: to_law.law_id.clone(),
                        article: article,
                    };
                    if to != from {
                        targets.insert(to.clone());
                        deps.entry(to).or_default();
                    }
                }
            }
            deps.entry(from).or_default().extend(targets);
        }
    }
    let mut defined: BTreeMap<(String, String), BTreeSet<Unit>> = BTreeMap::new();
    for law in laws {
        for (path, node) in &law.nodes {
            let unit = Unit {
                law_id: law.law_id.clone(),
                article: article_of(path).to_owned(),
            };
            for s in parse::sentences(&node.text) {
                let mut terms = Vec::new();
                if s.modality == Some(Modality::Definition) {
                    if let Some((before, rest)) = s.text.split_once('「') {
                        if ["この法律において", "この政令において", "この府令において", "この命令において", "この省令において"]
                            .iter()
                            .any(|p| before.ends_with(p)) {
                            terms.extend(rest.split_once('」').map(|(t, _)| t.to_owned()));
                        }
                    }
                }
                for p in &s.parens {
                    if let ParenKind::Definition { term } = &p.kind {
                        if p.text.trim_start_matches('（').starts_with("以下「") {
                            terms.push(term.clone());
                        }
                    }
                }
                for t in terms.into_iter().filter(|t| t.chars().count() >= 2) {
                    defined.entry((law.law_id.clone(), t)).or_default().insert(unit.clone());
                }
            }
        }
    }
    let mut terms: Vec<(&str, &str, &Unit)> =
        defined
            .iter()
            .filter(|(_, units)| units.len() == 1)
            .map(|((law, term), units)| (law.as_str(), term.as_str(), units.first().unwrap()))
            .collect();
    terms.sort_by_key(|(_, t, _)| std::cmp::Reverse(t.chars().count()));
    for law in laws {
        let visible = |l: &str| {
            return l == law.law_id || law.base.act.as_deref() == Some(l) || law.base.order.as_deref() == Some(l);
        };
        for (path, node) in &law.nodes {
            let from = Unit {
                law_id: law.law_id.clone(),
                article: article_of(path).to_owned(),
            };
            let mut text = node.text.clone();
            for (l, term, to) in &terms {
                if !visible(l) || !text.contains(term) {
                    continue;
                }
                text = text.replace(term, "〓");
                if **to != from {
                    deps.entry(from.clone()).or_default().insert((*to).clone());
                }
            }
        }
    }
    return deps;
}

pub struct Order {
    pub groups: Vec<Vec<Unit>>,
    pub needs: Vec<BTreeSet<usize>>,
}

pub fn order<K: Ord + Clone>(deps: &BTreeMap<Unit, BTreeSet<Unit>>, rank: impl Fn(&Unit) -> K) -> Order {
    let units: Vec<&Unit> = deps.keys().collect();
    let id: BTreeMap<&Unit, usize> = units.iter().enumerate().map(|(i, u)| (*u, i)).collect();
    let adj: Vec<Vec<usize>> = units.iter().map(|u| deps[*u].iter().map(|t| id[t]).collect()).collect();
    let n = units.len();
    let mut index = vec![
        usize::MAX;
        n
    ];
    let mut low = vec![
        0;
        n
    ];
    let mut on_stack = vec![
        false;
        n
    ];
    let mut stack = Vec::new();
    let mut comp = vec![
        0;
        n
    ];
    let mut comps: Vec<Vec<usize>> = Vec::new();
    let mut counter = 0;
    for s in 0 .. n {
        if index[s] != usize::MAX {
            continue;
        }
        let mut work = vec![(s, 0usize)];
        while let Some((v, i)) = work.pop() {
            if i == 0 {
                index[v] = counter;
                low[v] = counter;
                counter += 1;
                stack.push(v);
                on_stack[v] = true;
            }
            if let Some(&w) = adj[v].get(i) {
                work.push((v, i + 1));
                if index[w] == usize::MAX {
                    work.push((w, 0));
                } else if on_stack[w] {
                    low[v] = low[v].min(index[w]);
                }
                continue;
            }
            if low[v] == index[v] {
                let mut members = Vec::new();
                while let Some(w) = stack.pop() {
                    on_stack[w] = false;
                    comp[w] = comps.len();
                    members.push(w);
                    if w == v {
                        break;
                    }
                }
                comps.push(members);
            }
            if let Some(&(u, _)) = work.last() {
                low[u] = low[u].min(low[v]);
            }
        }
    }
    let mut needs_direct: Vec<BTreeSet<usize>> = vec![
        BTreeSet::new();
        comps.len()
    ];
    let mut dependents: Vec<Vec<usize>> = vec![
        Vec::new();
        comps.len()
    ];
    for v in 0 .. n {
        for &w in &adj[v] {
            if comp[v] != comp[w] && needs_direct[comp[v]].insert(comp[w]) {
                dependents[comp[w]].push(comp[v]);
            }
        }
    }
    let mut used_by = vec![
        0usize;
        n
    ];
    for targets in &adj {
        for &w in targets {
            used_by[w] += 1;
        }
    }
    let key = |c: usize| comps[c].iter().map(|&v| rank(units[v])).min().unwrap();
    let mut waiting: Vec<usize> = needs_direct.iter().map(|d| d.len()).collect();
    let mut ready: BTreeSet<(K, usize)> =
        (0 .. comps.len()).filter(|&c| waiting[c] == 0).map(|c| (key(c), c)).collect();
    let mut position = vec![
        0;
        comps.len()
    ];
    let mut groups = Vec::new();
    let mut needs: Vec<BTreeSet<usize>> = Vec::new();
    while let Some((_, c)) = ready.pop_first() {
        position[c] = groups.len();
        let mut all = BTreeSet::new();
        for &d in &needs_direct[c] {
            all.insert(position[d]);
            all.extend(needs[position[d]].iter().copied());
        }
        needs.push(all);
        let mut members: Vec<&Unit> = comps[c].iter().map(|&v| units[v]).collect();
        members.sort_by_key(|u| (std::cmp::Reverse(used_by[id[*u]]), rank(u)));
        groups.push(members.into_iter().cloned().collect());
        for &d in &dependents[c] {
            waiting[d] -= 1;
            if waiting[d] == 0 {
                ready.insert((key(d), d));
            }
        }
    }
    return Order {
        groups: groups,
        needs: needs,
    };
}

#[derive(Debug, Clone, PartialEq, Eq, PartialOrd, Ord)]
pub struct Unit {
    pub article: String,
    pub law_id: String,
}
