#[cfg(test)]
mod tests {
    use super::*;

    #[test]
    fn absolute_and_items() {
        assert_eq!(paths("第五十二条の六十一の三第一項各号に掲げる事項", "52_61_6/1"), [(Some("52_61_3/1".into()), None, true)]);
        assert_eq!(
            paths("第二条第二十一項各号に掲げる行為（同項に規定する内閣府令で定める行為を除く。）", "52_61_8/1"),
            [(Some("2/21".into()), None, true), (Some("2/21".into()), None, false)]
        );
    }

    #[test]
    fn continuation_and_subitems() {
        assert_eq!(
            paths("第五十二条の六十一の五第一項各号（第一号ロを除く。）", "52_61_3/2/1"),
            [(Some("52_61_5/1".into()), None, true), (Some("52_61_5/1/1/2".into()), None, false)]
        );
        assert_eq!(
            paths("第五十二条の六十一の三第一項及び第二項", "52_61_4/1"),
            [(Some("52_61_3/1".into()), None, false), (Some("52_61_3/2".into()), None, false)]
        );
    }

    fn ctx(here: &str) -> Context {
        return Context {
            law_id: "B".into(),
            here: here.into(),
            articles: ["2", "52_61_2", "52_61_3", "52_61_4", "52_61_5"].iter().map(|s| s.to_string()).collect(),
            titles: vec![("銀行法".into(), "B".into())],
            act: Some("B".into()),
            order: None,
        };
    }

    #[test]
    fn laws() {
        let r = refs("法第二条第二十一項", &ctx("3/1"));
        assert_eq!(r[0].path.as_deref(), Some("2/21"));
        let r = refs("行政手続法（平成五年法律第八十八号）第三章の規定は", &ctx("52_61_17/3"));
        assert_eq!(r[0].external.as_deref(), Some("行政手続法"));
        assert_eq!(r[0].path, None);
        let r = refs("銀行法第二条", &ctx("3/1"));
        assert_eq!(r[0].law_id.as_deref(), Some("B"));
    }

    fn paths(text: &str, here: &str) -> Vec<(Option<String>, Option<String>, bool)> {
        return refs(text, &ctx(here)).into_iter().map(|r| (r.path, r.through, r.each)).collect();
    }

    #[test]
    fn relative() {
        assert_eq!(paths("前条の登録", "52_61_3/1"), [(Some("52_61_2".into()), None, false)]);
        assert_eq!(paths("附則第二条の規定", "1/1"), [(Some("附則第二条".into()), None, false)]);
        assert_eq!(paths("第二条の二の規定", "附則第三条/1"), [(Some("附則第二条の二".into()), None, false)]);
        assert_eq!(
            paths("前項及び第二条の規定", "附則（令和八年七月二三日法律第六四号）第三条/2"),
            [
                (Some("附則（令和八年七月二三日法律第六四号）第三条/1".into()), None, false),
                (Some("附則（令和八年七月二三日法律第六四号）第二条".into()), None, false),
            ]
        );
        assert_eq!(paths("前項の規定による届出", "52_61_6/2"), [(Some("52_61_6/1".into()), None, false)]);
        assert_eq!(paths("前項各号のいずれか", "52_61_7/2"), [(Some("52_61_7/1".into()), None, true)]);
        assert_eq!(paths("前三号に掲げるもののほか", "13_3/1/4"), [(Some("13_3/1/1".into()), Some("13_3/1/3".into()), false)]);
    }

    #[test]
    fn same_paragraph_skips_article_level_items() {
        let p = paths("第五十二条の六十一の五第三項の規定による公告は、官報又は第二条第三十四号に規定する電子公告により行う。この場合において、同項の規定による掲示", "52_61_3/2");
        assert_eq!(p.last().map(|x| x.0.clone()), Some(Some("52_61_5/3".into())));
    }

    #[test]
    fn unread_unit_after_law_name_terminates() {
        let r = paths("民法（明治二十九年法律第八十九号）第三編第一章第七節第一款（指図証券）に規定する指図証券", "10/2/5_2");
        assert!(r.iter().all(|(p, _, _)| p.is_none()));
    }
}

use {
    crate::parse::{
        iroha,
        is_numeral,
        number,
    },
    serde::Serialize,
};

#[derive(Debug, Clone)]
pub struct Context {
    pub act: Option<String>,
    pub articles: Vec<String>,
    pub here: String,
    pub law_id: String,
    pub order: Option<String>,
    pub titles: Vec<(String, String)>,
}

struct Cursor<'a> {
    chars: &'a [char],
    i: usize,
}

impl Cursor<'_> {
    fn article(&mut self) -> Option<String> {
        let n = self.nth("条")?;
        let mut parts = vec![n.to_string()];
        loop {
            let start = self.i;
            if self.eat("の") {
                if let Some(m) = self.numeral() {
                    parts.push(m.to_string());
                    continue;
                }
            }
            self.i = start;
            break;
        }
        return Some(parts.join("_"));
    }

    fn eat(&mut self, s: &str) -> bool {
        let pattern: Vec<char> = s.chars().collect();
        return if self.chars[self.i..].starts_with(&pattern) {
            self.i += pattern.len();
            true
        } else {
            false
        };
    }

    fn nth(&mut self, unit: &str) -> Option<u64> {
        let start = self.i;
        if self.eat("第") {
            if let Some(n) = self.numeral() {
                if self.eat(unit) {
                    return Some(n);
                }
            }
        }
        self.i = start;
        return None;
    }

    fn numeral(&mut self) -> Option<u64> {
        let start = self.i;
        while self.i < self.chars.len() && is_numeral(self.chars[self.i]) {
            self.i += 1;
        }
        let n = number(&self.chars[start .. self.i].iter().collect::<String>());
        if n.is_none() {
            self.i = start;
        }
        return n;
    }
}

#[derive(Debug, Clone, Default)]
struct Here {
    article: Option<String>,
    item: Option<u64>,
    paragraph: Option<u64>,
}

fn is_ideograph(c: char) -> bool {
    return ('\u{4E00}' ..= '\u{9FFF}').contains(&c) || c == '々';
}

#[derive(Debug, Clone, PartialEq, Eq, Serialize)]
pub struct Ref {
    pub each: bool,
    pub external: Option<String>,
    pub follows: String,
    pub law_id: Option<String>,
    pub path: Option<String>,
    #[serde(skip)]
    pub start: usize,
    pub text: String,
    pub through: Option<String>,
}

impl Ref {
    pub fn depends(&self) -> bool {
        if self.follows.contains("ほか") {
            return false;
        }
        return self.each ||
            ["に掲げる", "に規定する", "に定める", "の規定", "に該当", "のいずれか", "各号", "に基づ", "を準用"]
                .iter()
                .any(|m| self.follows.starts_with(m));
    }
}

pub fn refs(text: &str, ctx: &Context) -> Vec<Ref> {
    let chars: Vec<char> = text.chars().collect();
    let me = {
        let mut parts = ctx.here.split('/');
        Here {
            article: parts.next().map(str::to_owned),
            paragraph: parts.next().and_then(|p| p.parse().ok()),
            item: parts.next().and_then(|p| p.parse().ok()),
        }
    };
    let article_index = |a: &str| ctx.articles.iter().position(|x| x == a);
    let mut out: Vec<Ref> = Vec::new();
    let mut last: Option<(Target, Option<String>, usize)> = None;
    let mut last_paragraph: Option<(Target, Option<String>, usize)> = None;
    let mut i = 0;
    while i < chars.len() {
        let mut c = Cursor {
            chars: &chars,
            i: i,
        };
        let start = i;
        let mut law: Option<String> = Some(ctx.law_id.clone());
        let mut external = None;
        let mut explicit_law = false;
        let mut suppl_prefix: Option<String> = None;
        if c.eat("この法律") {
            explicit_law = true;
        } else if let Some((title, id)) =
            ctx
                .titles
                .iter()
                .filter(|(t, _)| c.chars[c.i..].starts_with(&t.chars().collect::<Vec<_>>()))
                .max_by_key(|(t, _)| t.chars().count()) {
            let after = c.i + title.chars().count();
            let next = chars.get(after).copied();
            if matches!(next, Some('第') | Some('（')) {
                c.i = after;
                law = Some(id.clone());
                explicit_law = true;
            }
        } else if (chars[i] == '法' || chars[i] == '令') && chars.get(i + 1) == Some(&'第') &&
            (i == 0 || !is_ideograph(chars[i - 1])) {
            let target = if chars[i] == '法' {
                &ctx.act
            } else {
                &ctx.order
            };
            if let Some(t) = target {
                c.i += 1;
                law = Some(t.clone());
                explicit_law = true;
            }
        } else if is_ideograph(chars[i]) && chars[i] != '第' && (i == 0 || !is_ideograph(chars[i - 1])) {
            let mut j = i;
            while j < chars.len() && is_ideograph(chars[j]) {
                j += 1;
            }
            let name: String = chars[i .. j].iter().collect();
            if (name.ends_with('法') || name.ends_with('令') || name.ends_with("法律") || name.ends_with("規則")) &&
                chars.get(j) == Some(&'（') {
                let close = chars[j..].iter().position(|&x| x == '）').map(|k| j + k);
                if let Some(close) = close {
                    let inner: String = chars[j + 1 .. close].iter().collect();
                    if inner.contains("法律第") || inner.contains("政令第") || inner.contains("令第") {
                        c.i = close + 1;
                        law = None;
                        external = Some(name);
                        explicit_law = true;
                    }
                }
            }
        } else if chars[i] == '第' && i >= 2 {
            let suppl_here = chars[i - 2] == '附' && chars[i - 1] == '則';
            let i = if suppl_here {
                i - 2
            } else {
                i
            };
            let mut i = if i >= 1 && chars[i - 1] == '）' {
                let mut depth = 0;
                let mut k = i - 1;
                loop {
                    match chars[k] {
                        '）' => depth += 1,
                        '（' => {
                            depth -= 1;
                            if depth == 0 {
                                break k;
                            }
                        },
                        _ => { },
                    }
                    if k == 0 {
                        break i;
                    }
                    k -= 1;
                }
            } else {
                i
            };
            if i < 2 {
                i = i.max(2);
            }
            let before: String = chars[i.saturating_sub(2) .. i].iter().collect();
            let names_law =
                before == "法律" || before.ends_with("規則") || before == "政令" || before == "省令" || before == "府令" ||
                    (before.ends_with('法') && is_ideograph(chars[i - 2]));
            if names_law {
                let mut k = i;
                while k > 0 && (is_ideograph(chars[k - 1]) || "のにおよびする".contains(chars[k - 1])) && i - k < 40 {
                    k -= 1;
                }
                law = None;
                external = Some(chars[k .. i].iter().collect());
                explicit_law = true;
            } else if suppl_here {
                suppl_prefix = Some("附則".to_string());
            }
        }
        if explicit_law && chars.get(c.i) == Some(&'（') {
            if let Some(k) = chars[c.i..].iter().position(|&x| x == '）') {
                c.i += k + 1;
            }
        }
        let other_law = law.as_deref() != Some(ctx.law_id.as_str());
        let mut t = Target::default();
        let mut through: Option<Target> = None;
        let mut each = false;
        let mut matched = false;
        if let (false, Some((_, l, end))) = (explicit_law, last.as_ref()) {
            let connected =
                chars[*end .. start].iter().collect::<String>().chars().all(|ch| "及び又は若しくは並びに、から・（".contains(ch));
            if connected && l.as_deref() != Some(ctx.law_id.as_str()) {
                law = l.clone();
                if l.is_none() {
                    external = Some("同法".to_string());
                }
            }
        }
        let continues = last.as_ref().is_some_and(|(_, l, end)| {
            return !explicit_law && l.as_deref() == law.as_deref() &&
                chars[*end .. start].iter().collect::<String>().chars().all(|ch| "及び又は若しくは並びに、から・（".contains(ch));
        });
        let base = |t: &mut Target, level: usize| {
            let from = if continues {
                last.as_ref().map(|(lt, _, _)| lt.clone())
            } else if !other_law {
                Some(Target {
                    article: me.article.clone(),
                    paragraph: me.paragraph,
                    item: me.item,
                    subitems: vec![],
                })
            } else {
                None
            };
            if let Some(f) = from {
                if level >= 1 {
                    t.article = f.article;
                }
                if level >= 2 {
                    t.paragraph = f.paragraph;
                }
                if level >= 3 {
                    t.item = f.item;
                }
            }
        };
        if let Some(a) = c.article() {
            let prefix = suppl_prefix.clone().or_else(|| {
                if other_law {
                    return None;
                }
                let m = me.article.as_deref().filter(|m| m.starts_with("附則"))?;
                return Some(match m.find('）') {
                    Some(k) => m[..k + "）".len()].to_string(),
                    None => m.split('第').next().unwrap_or(m).to_string(),
                });
            });
            t.article = Some(match prefix {
                Some(p) => format!("{p}{}", crate::skeleton::article_label(&a)),
                None => a,
            });
            matched = true;
        } else if c.nth("章").is_some() || c.nth("節").is_some() || c.nth("款").is_some() {
            matched = true;
        } else if c.eat("前条") || c.eat("次条") {
            let prev = chars[c.i - 2] == '前';
            if let Some(k) = me.article.as_deref().and_then(article_index) {
                let k = if prev {
                    k.checked_sub(1)
                } else {
                    Some(k + 1)
                };
                t.article = k.and_then(|k| ctx.articles.get(k)).cloned();
            }
            matched = true;
        } else if c.eat("同条") {
            if let Some((_, ll, _)) = &last {
                law = ll.clone();
                if ll.is_none() {
                    external = Some("同法".to_string());
                }
            }
            t.article = last.as_ref().and_then(|(lt, _, _)| lt.article.clone());
            matched = true;
        } else if c.eat("本条") {
            t.article = me.article.clone();
            matched = true;
        } else if c.eat("前各項") {
            base(&mut t, 1);
            if let Some(p) = me.paragraph.filter(|p| *p > 1) {
                t.paragraph = Some(1);
                through = Some(Target {
                    paragraph: Some(p - 1),
                    ..t.clone()
                });
            }
            matched = true;
        } else if c.eat("前項") || c.eat("次項") {
            t.article = me.article.clone();
            let prev = chars[c.i - 2] == '前';
            t.paragraph = me.paragraph.and_then(|p| if prev {
                p.checked_sub(1)
            } else {
                Some(p + 1)
            });
            matched = true;
        } else if c.eat("同項") {
            if let Some((_, ll, _)) = &last_paragraph {
                law = ll.clone();
                if ll.is_none() {
                    external = Some("同法".to_string());
                }
            }
            if let Some((lt, _, _)) = &last_paragraph {
                t.article = lt.article.clone();
                t.paragraph = lt.paragraph;
            }
            matched = true;
        } else if c.eat("前各号") {
            t.article = me.article.clone();
            t.paragraph = me.paragraph;
            if let Some(n) = me.item.filter(|n| *n > 1) {
                t.item = Some(1);
                through = Some(Target {
                    item: Some(n - 1),
                    ..t.clone()
                });
            }
            matched = true;
        } else if c.eat("前号") || c.eat("次号") {
            t.article = me.article.clone();
            t.paragraph = me.paragraph;
            let prev = chars[c.i - 2] == '前';
            t.item = me.item.and_then(|n| if prev {
                n.checked_sub(1)
            } else {
                Some(n + 1)
            });
            matched = true;
        } else if c.eat("同号") {
            if let Some((_, ll, _)) = &last {
                law = ll.clone();
                if ll.is_none() {
                    external = Some("同法".to_string());
                }
            }
            if let Some((lt, _, _)) = &last {
                t = lt.clone();
            }
            matched = true;
        } else if c.eat("前") {
            if let Some(n) = c.numeral() {
                if c.eat("項") {
                    t.article = me.article.clone();
                    if let Some(p) = me.paragraph.filter(|p| *p > n) {
                        t.paragraph = Some(p - n);
                        through = Some(Target {
                            paragraph: Some(p - 1),
                            ..t.clone()
                        });
                    }
                    matched = true;
                } else if c.eat("号") {
                    t.article = me.article.clone();
                    t.paragraph = me.paragraph;
                    if let Some(k) = me.item.filter(|k| *k > n) {
                        t.item = Some(k - n);
                        through = Some(Target {
                            item: Some(k - 1),
                            ..t.clone()
                        });
                    }
                    matched = true;
                }
            }
        } else if let Some(p) = c.nth("項") {
            base(&mut t, 1);
            t.paragraph = Some(p);
            matched = true;
        } else if let Some(n) = c.nth("号") {
            base(&mut t, 2);
            t.item = Some(n);
            matched = true;
        } else if !explicit_law && c.eat("各号") {
            base(&mut t, 2);
            each = true;
            matched = true;
        }
        if !matched {
            if explicit_law && external.is_some() {
                out.push(Ref {
                    text: chars[start .. c.i].iter().collect(),
                    law_id: None,
                    external: external,
                    path: None,
                    through: None,
                    each: false,
                    follows: chars[c.i .. (c.i + 12).min(chars.len())].iter().collect(),
                    start: start,
                });
                i = c.i.max(start + 1);
                continue;
            }
            i += 1;
            continue;
        }
        loop {
            if let Some(p) = c.nth("項") {
                t.paragraph = Some(p);
            } else if let Some(n) = c.nth("号") {
                if t.paragraph.is_none() && t.article.is_some() {
                    t.paragraph = Some(1);
                }
                t.item = Some(n);
            } else if t.item.is_some() && c.i < chars.len() && iroha(chars[c.i]).is_some() &&
                !chars.get(c.i + 1).is_some_and(|n| iroha(*n).is_some() || ('ァ' ..= 'ヶ').contains(n)) {
                t.subitems.push(iroha(chars[c.i]).unwrap());
                c.i += 1;
            } else if c.eat("各号") {
                each = true;
            } else {
                break;
            }
        }
        let mut k = Cursor {
            chars: &chars,
            i: c.i,
        };
        if through.is_none() && k.eat("から") {
            let mut end = t.clone();
            let mut ok = false;
            if let Some(a) = k.article() {
                end = Target {
                    article: Some(a),
                    ..Target::default()
                };
                ok = true;
            }
            if let Some(p) = k.nth("項") {
                end.paragraph = Some(p);
                end.item = None;
                ok = true;
            }
            if let Some(n) = k.nth("号") {
                end.item = Some(n);
                ok = true;
            }
            if ok && k.eat("まで") {
                through = Some(end);
                c.i = k.i;
            }
        }
        let path = if t.article.is_some() {
            t.path()
        } else {
            None
        };
        out.push(Ref {
            text: chars[start .. c.i].iter().collect(),
            law_id: law.clone(),
            external: external.clone(),
            path: path,
            through: through.and_then(|x| x.path()),
            each: each,
            follows: chars[c.i .. (c.i + 12).min(chars.len())].iter().collect(),
            start: start,
        });
        if t.paragraph.is_some() && chars[start .. c.i].contains(&'項') {
            last_paragraph = Some((t.clone(), law.clone(), c.i));
        }
        last = Some((t, law, c.i));
        i = c.i.max(start + 1);
    }
    return out;
}

#[derive(Debug, Clone, Default)]
struct Target {
    article: Option<String>,
    item: Option<u64>,
    paragraph: Option<u64>,
    subitems: Vec<u64>,
}

impl Target {
    fn path(&self) -> Option<String> {
        let mut s = self.article.clone()?;
        if let Some(p) = self.paragraph {
            s.push_str(&format!("/{p}"));
            if let Some(i) = self.item {
                s.push_str(&format!("/{i}"));
                for x in &self.subitems {
                    s.push_str(&format!("/{x}"));
                }
            }
        }
        return Some(s);
    }
}
