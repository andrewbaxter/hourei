//! Cross-references in statute text (第五十二条の六十一の三第一項各号, 前条, 同項第二号ロ, 法第二条,
//! 行政手続法（…）第三章), resolved to citation paths (`52_61_3/1`) by the drafting
//! conventions.
use {
    crate::parse::{
        iroha,
        is_numeral,
        number,
    },
    serde::Serialize,
};

/// Where a reference is resolved from.
#[derive(Debug, Clone)]
pub struct Context {
    pub law_id: String,
    /// Citation path of the element the text belongs to (`52_61_8/1/2`).
    pub here: String,
    /// The law's articles in order (`52_61_2`, `52_61_3`, …).
    pub articles: Vec<String>,
    /// Laws by title, for 「銀行法第二条」 and for 法/令 in subordinate law.
    pub titles: Vec<(String, String)>,
    /// The Act a 施行令/施行規則 implements (what 「法」 means there).
    pub act: Option<String>,
    /// The 施行令 beside a 施行規則 (what 「令」 means there).
    pub order: Option<String>,
}

#[derive(Debug, Clone, PartialEq, Eq, Serialize)]
pub struct Ref {
    pub text: String,
    /// Law the target is in (None: a law not among the known titles).
    pub law_id: Option<String>,
    /// Law named but not known (`行政手続法`).
    pub external: Option<String>,
    /// Citation path; None for a chapter or section, or an unknown law.
    pub path: Option<String>,
    /// Last path of a range (前三項, 第一号から第三号まで).
    pub through: Option<String>,
    /// 各号: the target's items.
    pub each: bool,
    /// The text right after the reference (「に掲げる」, 「の規定により」, 「の登録」).
    pub follows: String,
    /// Character offset of the reference in the text.
    #[serde(skip)]
    pub start: usize,
}

impl Ref {
    /// The text relies on what the target says (「…に掲げる事項」, 「…の規定により」, 「…に該当する」),
    /// rather than naming a thing the target is about (「前項の登録申請書」).
    pub fn depends(&self) -> bool {
        // 「前三号に掲げるもののほか」: besides them, not relying on them.
        if self.follows.contains("ほか") {
            return false;
        }
        return self.each ||
            ["に掲げる", "に規定する", "に定める", "の規定", "に該当", "のいずれか", "各号", "に基づ", "を準用"]
                .iter()
                .any(|m| self.follows.starts_with(m));
    }
}

#[derive(Debug, Clone, Default)]
struct Here {
    article: Option<String>,
    paragraph: Option<u64>,
    item: Option<u64>,
}

fn here(path: &str) -> Here {
    let mut parts = path.split('/');
    return Here {
        article: parts.next().map(str::to_owned),
        paragraph: parts.next().and_then(|p| p.parse().ok()),
        item: parts.next().and_then(|p| p.parse().ok()),
    };
}

struct Cursor<'a> {
    chars: &'a [char],
    i: usize,
}

impl Cursor<'_> {
    fn eat(&mut self, s: &str) -> bool {
        let pattern: Vec<char> = s.chars().collect();
        return if self.chars[self.i..].starts_with(&pattern) {
            self.i += pattern.len();
            true
        } else {
            false
        };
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

    /// 「第N」 followed by `unit`.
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

    /// 「第N条(のM)*」 → `N_M…`.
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
}

/// The target being built: article, paragraph, item, subitems.
#[derive(Debug, Clone, Default)]
struct Target {
    article: Option<String>,
    paragraph: Option<u64>,
    item: Option<u64>,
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

fn is_ideograph(c: char) -> bool {
    return ('\u{4E00}' ..= '\u{9FFF}').contains(&c) || c == '々';
}

/// All references in `text` (parenthetical contents included).
pub fn refs(text: &str, ctx: &Context) -> Vec<Ref> {
    let chars: Vec<char> = text.chars().collect();
    let me = here(&ctx.here);
    let article_index = |a: &str| ctx.articles.iter().position(|x| x == a);
    let mut out: Vec<Ref> = Vec::new();

    // The last target, for 同条/同項/同号 and for 「…第一項及び第二項」.
    let mut last: Option<(Target, Option<String>, usize)> = None;
    let mut i = 0;
    while i < chars.len() {
        let mut c = Cursor {
            chars: &chars,
            i: i,
        };
        let start = i;

        // Which law.
        let mut law: Option<String> = Some(ctx.law_id.clone());
        let mut external = None;
        let mut explicit_law = false;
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
        } else if is_ideograph(chars[i]) && (i == 0 || !is_ideograph(chars[i - 1])) {
            // An unknown law: 「行政手続法（平成五年法律第八十八号）第三章」.
            let mut j = i;
            while j < chars.len() && is_ideograph(chars[j]) {
                j += 1;
            }
            let name: String = chars[i .. j].iter().collect();
            if (name.ends_with('法') || name.ends_with('令')) && chars.get(j) == Some(&'（') {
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
        }
        if explicit_law && chars.get(c.i) == Some(&'（') {
            // 「銀行法（昭和五十六年法律第五十九号）第二条」
            if let Some(k) = chars[c.i..].iter().position(|&x| x == '）') {
                c.i += k + 1;
            }
        }
        let other_law = law.as_deref() != Some(ctx.law_id.as_str());
        let mut t = Target::default();
        let mut through: Option<Target> = None;
        let mut each = false;
        let mut matched = false;

        // Continuation of the previous reference: 「第一項及び第二項」.
        let continues = last.as_ref().is_some_and(|(_, l, end)| {
            return !explicit_law && l.as_deref() == law.as_deref() &&
                chars[*end .. start].iter().collect::<String>().chars().all(|ch| "及び又は若しくは並びに、から・（".contains(ch));
        });
        let base = |t: &mut Target, level: usize| {
            // level 1: inherit the article, 2: and paragraph, 3: and item.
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

        // Head.
        if let Some(a) = c.article() {
            t.article = Some(a);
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
            if let Some((lt, _, _)) = &last {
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
            if let Some((lt, _, _)) = &last {
                t = lt.clone();
            }
            matched = true;
        } else if c.eat("前") {
            // 前三項, 前二号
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
                i = c.i;
                continue;
            }
            i += 1;
            continue;
        }

        // Tail: 第N項, 第N号, イロハ, 各号.
        loop {
            if let Some(p) = c.nth("項") {
                t.paragraph = Some(p);
            } else if let Some(n) = c.nth("号") {
                if t.paragraph.is_none() && t.article.is_some() {
                    // 「第二条第一号」 of a single-paragraph article.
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

        // 「…から…まで」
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
        last = Some((t, law, c.i));
        i = c.i.max(start + 1);
    }
    return out;
}

#[cfg(test)]
mod tests {
    use super::*;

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

    fn paths(text: &str, here: &str) -> Vec<(Option<String>, Option<String>, bool)> {
        return refs(text, &ctx(here)).into_iter().map(|r| (r.path, r.through, r.each)).collect();
    }

    #[test]
    fn absolute_and_items() {
        assert_eq!(paths("第五十二条の六十一の三第一項各号に掲げる事項", "52_61_6/1"), [(Some("52_61_3/1".into()), None, true)]);
        assert_eq!(
            paths("第二条第二十一項各号に掲げる行為（同項に規定する内閣府令で定める行為を除く。）", "52_61_8/1"),
            [(Some("2/21".into()), None, true), (Some("2/21".into()), None, false)]
        );
    }

    #[test]
    fn relative() {
        assert_eq!(paths("前条の登録", "52_61_3/1"), [(Some("52_61_2".into()), None, false)]);
        assert_eq!(paths("前項の規定による届出", "52_61_6/2"), [(Some("52_61_6/1".into()), None, false)]);
        assert_eq!(paths("前項各号のいずれか", "52_61_7/2"), [(Some("52_61_7/1".into()), None, true)]);
        assert_eq!(paths("前三号に掲げるもののほか", "13_3/1/4"), [(Some("13_3/1/1".into()), Some("13_3/1/3".into()), false)]);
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
}
