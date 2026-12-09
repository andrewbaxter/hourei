//! Sentence structure of Japanese statutes, by the drafting conventions (法制執務):
//! parentheticals, the clause frame of a provision sentence (subject, conditions,
//! exclusions, manner, time, predicate), its modality, and the 及び/並びに/又は/若しくは
//! coordination of phrases.
//!
//! The parser never guesses: what it cannot classify is kept as
//! [`SegmentKind::Other`] and what is ambiguous is listed, so coverage can be
//! measured and the encoder told what to decide.
use serde::Serialize;

/// Kanji (or ASCII/full-width) numeral → number: 一, 十, 二十一, 百三十八, 千.
pub fn number(s: &str) -> Option<u64> {
    if s.is_empty() {
        return None;
    }
    if s.chars().all(|c| c.is_ascii_digit() || ('０' ..= '９').contains(&c)) {
        let ascii: String = s.chars().map(|c| {
            return if c.is_ascii_digit() {
                c
            } else {
                char::from_u32(c as u32 - '０' as u32 + '0' as u32).unwrap()
            };
        }).collect();
        return ascii.parse().ok();
    }
    let mut total = 0;
    let mut digit: Option<u64> = None;
    for c in s.chars() {
        let d = match c {
            '〇' | '零' => Some(0),
            '一' => Some(1),
            '二' => Some(2),
            '三' => Some(3),
            '四' => Some(4),
            '五' => Some(5),
            '六' => Some(6),
            '七' => Some(7),
            '八' => Some(8),
            '九' => Some(9),
            _ => None,
        };
        if let Some(d) = d {
            digit = Some(digit.unwrap_or(0) * 10 + d);
            continue;
        }
        let unit = match c {
            '十' => 10,
            '百' => 100,
            '千' => 1000,
            _ => return None,
        };
        total += digit.take().unwrap_or(1) * unit;
    }
    return Some(total + digit.unwrap_or(0));
}

pub fn is_numeral(c: char) -> bool {
    return "〇零一二三四五六七八九十百千".contains(c) || c.is_ascii_digit() || ('０' ..= '９').contains(&c);
}

/// The いろは order of 号 subdivisions (イ, ロ, ハ…).
pub const IROHA: &str = "イロハニホヘトチリヌルヲワカヨタレソツネナラムウヰノオクヤマケフコエテアサキユメミシヱヒモセス";

pub fn iroha(c: char) -> Option<u64> {
    return IROHA.chars().position(|x| x == c).map(|i| i as u64 + 1);
}

/// A sentence with its top-level parentheticals taken out.
#[derive(Debug, Clone, PartialEq, Eq, Serialize)]
pub struct Stripped {
    pub outer: String,
    pub parens: Vec<String>,
}

/// Removes top-level （…）, keeping their contents (nested ones included) in order.
/// 「…」 quotations stay in place.
pub fn strip_parens(s: &str) -> Stripped {
    let mut outer = String::new();
    let mut parens = Vec::new();
    let mut depth = 0usize;
    let mut current = String::new();
    for c in s.chars() {
        match c {
            '（' | '(' => {
                if depth > 0 {
                    current.push(c);
                }
                depth += 1;
            },
            '）' | ')' if depth > 0 => {
                depth -= 1;
                if depth == 0 {
                    parens.push(std::mem::take(&mut current));
                } else {
                    current.push(c);
                }
            },
            _ if depth > 0 => current.push(c),
            _ => outer.push(c),
        }
    }
    return Stripped {
        outer: outer,
        parens: parens,
    };
}

/// Splits on `sep` outside 「」 quotations (parentheticals already removed).
pub fn split_top(s: &str, sep: &str) -> Vec<String> {
    let mut out = Vec::new();
    let mut quote = 0usize;
    let mut start = 0;
    let mut i = 0;
    while i < s.len() {
        let rest = &s[i..];
        let c = rest.chars().next().unwrap();
        if c == '「' {
            quote += 1;
        } else if c == '」' {
            quote = quote.saturating_sub(1);
        } else if quote == 0 && rest.starts_with(sep) {
            out.push(s[start .. i].to_string());
            i += sep.len();
            start = i;
            continue;
        }
        i += c.len_utf8();
    }
    out.push(s[start..].to_string());
    return out;
}

/// What kind of choice an ambiguity leaves.
#[derive(Debug, Clone, Copy, PartialEq, Eq, Serialize)]
#[serde(rename_all = "camelCase")]
pub enum AmbiguityKind {
    /// 「不確実な事項について断定的判断を提供し、又は…」: a leading modifier before coordinated phrases.
    ModifierScope,
    /// 及び and 又は in one phrase without the 並びに/若しくは hierarchy.
    MixedConnectors,
    /// 「…譲渡をした個人又は法人」: a modifier before coordinated nouns.
    RelativeAttachment,
    /// What a 「（…を除く。）」「（…に限る。）」 narrows.
    ParenAttachment,
    /// 「…に関し」: a condition for the rule, or what it concerns.
    ConditionOrScope,
    /// 「…前に」: whether an earlier act on the same day counts.
    Before,
    /// 「Aその他のB」 (A is an example of B) and 「Aその他B」 (A and B are separate).
    Illustration,
}

/// Where a default reading comes from.
#[derive(Debug, Clone, Copy, PartialEq, Eq, Serialize)]
#[serde(rename_all = "camelCase")]
pub enum Basis {
    /// A drafting convention (法制執務) settles it; recorded for reference.
    Convention,
    /// The usual reading, but the text could mean otherwise: confirm it.
    Heuristic,
    /// Nothing settles it: choose, and say why.
    Open,
}

/// A point of the text with more than one reading.
#[derive(Debug, Clone, PartialEq, Eq, Serialize)]
pub struct Ambiguity {
    pub kind: AmbiguityKind,
    /// The words concerned.
    pub phrase: String,
    pub readings: Vec<String>,
    pub default: Option<usize>,
    pub basis: Basis,
}

impl Ambiguity {
    /// Whether someone has to choose a reading (a convention settles the rest).
    pub fn needs_choice(&self) -> bool {
        return self.basis != Basis::Convention;
    }

    pub fn describe(&self) -> String {
        let readings: Vec<String> = self.readings.iter().enumerate().map(|(i, r)| format!("{i}) {r}")).collect();
        let default = match (self.default, self.basis) {
            (Some(d), Basis::Convention) => format!("; by convention {d}"),
            (Some(d), Basis::Heuristic) => format!("; usually {d}"),
            (Some(d), Basis::Open) => format!("; unsettled (default {d})"),
            (None, _) => "; unsettled".into(),
        };
        format!("{:?} 「{}」: {}{default}", self.kind, self.phrase, readings.join(" "))
    }
}

/// The head noun of a phrase (「…譲渡をした個人」 → 個人): what follows its last particle or
/// verb ending.
fn head_noun(s: &str) -> &str {
    let cut =
        s
            .char_indices()
            .filter(|(_, c)| "たるのいがをにでとしは、".contains(*c))
            .map(|(i, c)| i + c.len_utf8())
            .next_back()
            .unwrap_or(0);
    return &s[cut..];
}

/// A phrase's coordination: 及び/並びに join (all), 又は/若しくは choose (any).
#[derive(Debug, Clone, PartialEq, Eq, Serialize)]
#[serde(rename_all = "camelCase")]
pub enum Coord {
    Leaf(String),
    All(Vec<Coord>),
    Any(Vec<Coord>),
}

impl Coord {
    pub fn leaves(&self) -> Vec<&str> {
        return match self {
            Coord::Leaf(s) => vec![s.as_str()],
            Coord::All(cs) | Coord::Any(cs) => cs.iter().flat_map(|c| c.leaves()).collect(),
        };
    }
}

/// Parses the coordination of a phrase (parentheticals removed), returning the
/// tree and what is ambiguous about it.
pub fn coord(s: &str) -> (Coord, Vec<Ambiguity>) {
    let mut notes = Vec::new();
    let and = ["並びに", "及び"].into_iter().find(|c| s.contains(c));
    let or = ["又は", "若しくは"].into_iter().find(|c| s.contains(c));
    if let (Some(and), Some(or)) = (and, or) {
        let show = |c: &str| {
            let parts = split_top(s, c);
            format!("{c} joins 「{}」", parts.join("」 and 「"))
        };
        notes.push(Ambiguity {
            kind: AmbiguityKind::MixedConnectors,
            phrase: s.to_owned(),
            readings: vec![show(or), show(and)],
            // The parser's guess was right only about a quarter of the time (agents/audit):
            // ask, without steering.
            default: None,
            basis: Basis::Open,
        });
    }
    let tree = coord_at(s, 0);
    if let Coord::All(parts) | Coord::Any(parts) = &tree {
        let texts: Vec<String> = parts.iter().map(|p| p.leaves().join("")).collect();
        let first = texts.first().cloned().unwrap_or_default();
        let earliest =
            ["について", "に関して", "に関し", "に係る", "に対して", "に対し"]
                .into_iter()
                .filter_map(|m| first.find(m).map(|at| (at, std::cmp::Reverse(m.len()), m)))
                .min();
        if let Some((marker, at)) = earliest.map(|(at, _, m)| (m, at)) {
            {
                let modifier = &first[..at + marker.len()];
                if texts[1..].iter().all(|p| !p.contains(marker)) {
                    let rest = &first[at + marker.len()..];
                    notes.push(Ambiguity {
                        kind: AmbiguityKind::ModifierScope,
                        phrase: modifier.to_owned(),
                        readings: vec![
                            format!("qualifies every alternative: 「{rest}」 and 「{}」", texts[1..].join("」 and 「")),
                            format!("qualifies only 「{rest}」"),
                        ],
                        default: None,
                        basis: Basis::Open,
                    });
                }
            }
        }

        // 「…譲渡をした個人又は法人」
        if texts.len() > 1 {
            let head = head_noun(&first);
            let leaves_only = parts[1..].iter().all(|p| matches!(p, Coord::Leaf(_)));
            let others_bare = leaves_only && texts[1..].iter().all(|t| {
                let n = t.chars().count();
                return n > 0 && n <= 6 && head_noun(t) == t.as_str();
            });
            let modifier = &first[..first.len() - head.len()];
            if others_bare && !head.is_empty() && modifier.chars().count() > 1 {
                notes.push(Ambiguity {
                    kind: AmbiguityKind::RelativeAttachment,
                    phrase: s.to_owned(),
                    readings: vec![
                        format!("「{modifier}」 describes 「{head}」 and 「{}」", texts[1..].join("」 and 「")),
                        format!("「{modifier}」 describes only 「{head}」"),
                    ],
                    default: Some(0),
                    basis: Basis::Heuristic,
                });
            }
        }
    }
    for (marker, example) in [("その他の", true), ("その他", false)] {
        if let Some(at) = s.find(marker) {
            let before = s[..at].rsplit('、').next().unwrap_or("");
            let mut after = &s[at + marker.len()..];
            if let Some(k) = after.rfind('を').or_else(|| after.rfind("により")) {
                after = &after[..k];
            }
            if before.is_empty() || after.is_empty() {
                break;
            }
            let reading = if example {
                format!("「{before}」 is an example within 「{after}」 (その他の)")
            } else {
                format!("「{before}」 and 「{after}」 are separate (その他)")
            };
            notes.push(Ambiguity {
                kind: AmbiguityKind::Illustration,
                phrase: s.to_owned(),
                readings: vec![reading, "a different relation (say which)".into()],
                default: Some(0),
                basis: Basis::Heuristic,
            });
            break;
        }
    }
    return (tree, notes);
}

fn coord_at(s: &str, level: usize) -> Coord {
    let s = s.trim_matches(|c| c == '、' || c == '，' || c == ' ' || c == '　');
    for (
        i,
        (connector, all),
    ) in [("並びに", true), ("又は", false), ("及び", true), ("若しくは", false)].iter().enumerate().skip(level) {
        // 「Aし、又はB」: a connector after a comma joins larger parts than the same connector
        // without one, so split there first.
        let with_comma = split_top(s, &format!("、{connector}"));
        let parts = if with_comma.len() >= 2 {
            with_comma
        } else {
            split_top(s, connector)
        };
        if parts.len() < 2 {
            continue;
        }
        let mut items = Vec::new();
        let last = parts.len() - 1;
        for (k, part) in parts.iter().enumerate() {
            // 「A、B及びC」: the earlier members are listed with 、.
            let members = if k < last && !part.contains("し、") && !part.contains("り、") {
                split_top(part, "、")
            } else {
                vec![part.clone()]
            };
            for m in members {
                let m = m.trim_matches(|c| c == '、' || c == ' ' || c == '　');
                if !m.is_empty() {
                    items.push(coord_at(m, i + 1));
                }
            }
        }
        return if *all {
            Coord::All(items)
        } else {
            Coord::Any(items)
        };
    }
    return Coord::Leaf(s.to_string());
}

#[derive(Debug, Clone, Copy, PartialEq, Eq, Serialize)]
#[serde(rename_all = "camelCase")]
pub enum Modality {
    /// しなければならない
    Duty,
    /// 努めなければならない
    Effort,
    /// してはならない
    Prohibition,
    /// することができない
    Inability,
    /// することができる
    Permission,
    /// この限りでない
    Exception,
    /// 適用しない
    NonApplication,
    /// 準用する
    Application,
    /// をいう
    Definition,
    /// とみなす
    Deeming,
    /// 効力を失う
    Lapse,
    /// に処する
    Penalty,
    /// とする / ものとする
    Stipulation,
    /// 〜で定める / 〜に委任する
    Delegation,
    /// 効力を生じない
    NoEffect,
    /// 〜を要しない
    Exemption,
    /// 責任を負う
    Liability,
    /// 〜で足りる
    Sufficiency,
    /// 〜を妨げない
    Saving,
    /// A legal effect: 効力を生ずる, 消滅する, 満了する, 承継する, その職を失う
    Effect,
    /// 権利を有する, 権限を有する, 議決権を有する (or not)
    Entitlement,
}

impl Modality {
    pub fn is_duty(self) -> bool {
        matches!(self, Modality::Duty | Modality::Effort | Modality::Prohibition)
    }
}

#[derive(Debug, Clone, Copy, PartialEq, Eq, Serialize)]
#[serde(rename_all = "camelCase")]
pub enum SegmentKind {
    /// 〜は (the actor or topic)
    Subject,
    /// 〜とき(は), 〜場合(において/には/は), 〜に当たつては, 〜においては
    Condition,
    /// 〜でなければ
    NegativeCondition,
    /// 〜を除き, 〜を除くほか, 〜にかかわらず
    Exclusion,
    /// 〜により, 〜ところにより, 〜に従い
    Manner,
    /// 遅滞なく, あらかじめ, 〜以内に, 〜までに, 〜前に
    Time,
    /// 〜に対し
    Target,
    /// 〜のほか, 〜するほか, 〜とともに
    Besides,
    /// 〜ため, 〜よう
    Purpose,
    /// 〜であつて (a description the next clause continues)
    Qualifier,
    /// 「A」とあるのは「B」と (読み替え)
    Reading,
    /// 〜し、 (a verb the predicate continues: 「作成し、…提出しなければならない」)
    Action,
    Other,
}

#[derive(Debug, Clone, PartialEq, Eq, Serialize)]
pub struct Segment {
    pub kind: SegmentKind,
    pub text: String,
}

#[derive(Debug, Clone, Copy, PartialEq, Eq, Serialize)]
#[serde(rename_all = "camelCase")]
pub enum Role {
    Main,
    /// ただし、…
    Proviso,
    /// この場合において、… (後段)
    Latter,
}

/// A time expression of the predicate or its segments.
#[derive(Debug, Clone, PartialEq, Eq, Serialize)]
#[serde(rename_all = "camelCase")]
pub enum Time {
    WithoutDelay,
    Promptly,
    Immediately,
    InAdvance,
    Always,
    /// 「（from から）n unit 以内に」
    Within {
        from: Option<String>,
        n: u64,
        unit: String,
    },
    /// 「n unit を経過」: the period has passed (the day after its last day)
    Elapsed {
        n: u64,
        unit: String,
    },
    /// 「〜前に」
    Before(String),
    /// 「〜までに」
    By(String),
}

#[derive(Debug, Clone, PartialEq, Eq, Serialize)]
#[serde(rename_all = "camelCase")]
pub enum ParenKind {
    /// 以下「X」という / 「X」という
    Definition {
        term: String,
    },
    /// 〜を除く
    Exclusion,
    /// 〜を含む
    Inclusion,
    /// 以下…において同じ
    Scope,
    Gloss,
}

#[derive(Debug, Clone, PartialEq, Eq, Serialize)]
pub struct Paren {
    pub text: String,
    pub kind: ParenKind,
}

#[derive(Debug, Clone, PartialEq, Eq, Serialize)]
pub struct Sentence {
    pub role: Role,
    pub text: String,
    pub segments: Vec<Segment>,
    pub predicate: String,
    pub modality: Option<Modality>,
    pub subject: Option<Coord>,
    pub times: Vec<Time>,
    pub parens: Vec<Paren>,
    pub ambiguities: Vec<Ambiguity>,
}

/// Item text: a phrase, possibly in columns (a 号 with its 定める者).
#[derive(Debug, Clone, PartialEq, Eq, Serialize)]
pub struct Phrase {
    pub columns: Vec<Coord>,
    pub parens: Vec<Paren>,
    pub times: Vec<Time>,
    pub ambiguities: Vec<Ambiguity>,
}

/// What each 「（…を除く。）」「（…に限る。）」「（…を含む。）」 in `text` narrows: by convention the
/// words right before it.
fn paren_attachments(text: &str) -> Vec<Ambiguity> {
    let chars: Vec<char> = text.chars().collect();
    let mut out = Vec::new();
    let mut depth = 0usize;
    let mut open = 0usize;
    for (i, c) in chars.iter().enumerate() {
        match c {
            '（' => {
                if depth == 0 {
                    open = i;
                }
                depth += 1;
            },
            '）' if depth > 0 => {
                depth -= 1;
                if depth > 0 {
                    continue;
                }
                let inner: String = chars[open + 1 .. i].iter().collect();
                let t = inner.trim_end_matches('。');
                if !(t.ends_with("を除く") || t.ends_with("に限る") || t.ends_with("を含む")) {
                    continue;
                }

                // The noun phrase right before: back to a comma, without a leading connector.
                let before: String = strip_parens(&chars[..open].iter().collect::<String>()).outer;

                // 「Aし、又はBする行為（…を除く。）」: the phrase is the whole coordination, so go back over
                // commas followed by a connector.
                let connectors = ["又は", "若しくは", "及び", "並びに", "かつ"];
                let pieces: Vec<&str> = before.split('、').collect();
                let mut k = pieces.len().saturating_sub(1);
                while k > 0 && connectors.iter().any(|c| pieces[k].starts_with(c)) {
                    k -= 1;
                }
                let mut words = pieces[k..].join("、");
                for c in connectors {
                    if let Some(rest) = words.strip_prefix(c) {
                        words = rest.to_owned();
                    }
                }
                if words.is_empty() {
                    continue;
                }
                let readings =
                    vec![format!("narrows 「{words}」 (the words right before it)"), "limits the whole rule".into()];
                out.push(Ambiguity {
                    kind: AmbiguityKind::ParenAttachment,
                    phrase: format!("（{inner}）"),
                    readings: readings,
                    default: Some(0),
                    basis: Basis::Heuristic,
                });
            },
            _ => { },
        }
    }
    return out;
}

pub fn paren_kind(p: &str) -> ParenKind {
    if let Some(end) = p.rfind("」という") {
        if let Some(start) = p[..end].rfind('「') {
            return ParenKind::Definition { term: p[start + '「'.len_utf8() .. end].to_string() };
        }
    }
    let p = p.trim_end_matches('。');
    return if p.ends_with("を除く") || p.ends_with("を除く。") {
        ParenKind::Exclusion
    } else if p.ends_with("を含む") {
        ParenKind::Inclusion
    } else if p.ends_with("同じ") {
        ParenKind::Scope
    } else {
        ParenKind::Gloss
    };
}

/// Time expressions in `s` (parentheticals removed).
pub fn times(s: &str) -> Vec<Time> {
    let mut out = Vec::new();
    for (
        word,
        t,
    ) in [
        ("遅滞なく", Time::WithoutDelay),
        ("速やかに", Time::Promptly),
        ("直ちに", Time::Immediately),
        ("あらかじめ", Time::InAdvance),
        ("常に", Time::Always),
    ] {
        if s.contains(word) {
            out.push(t);
        }
    }
    let chars: Vec<char> = s.chars().collect();
    for unit in ["日", "週間", "月", "年"] {
        for suffix in ["以内", "を経過"] {
            let pattern: Vec<char> = format!("{unit}{suffix}").chars().collect();
            let mut i = 0;
            while i + pattern.len() <= chars.len() {
                if chars[i .. i + pattern.len()] != pattern[..] {
                    i += 1;
                    continue;
                }
                let mut j = i;
                while j > 0 && is_numeral(chars[j - 1]) {
                    j -= 1;
                }

                // 「三月」: 月 after a numeral is months; 「この月」 is not.
                if j < i {
                    let n = number(&chars[j .. i].iter().collect::<String>());
                    if let Some(n) = n {
                        let unit = unit.to_string();
                        if suffix == "以内" {
                            let before: String = chars[..j].iter().collect();
                            let from = before.rfind("から").map(|k| {
                                let head = &before[..k];
                                let start = head.rfind(['、', '。']).map(|x| x + '、'.len_utf8()).unwrap_or(0);
                                return head[start..].to_string();
                            }).filter(|f| !f.is_empty());
                            out.push(Time::Within {
                                from: from,
                                n: n,
                                unit: unit,
                            });
                        } else {
                            out.push(Time::Elapsed {
                                n: n,
                                unit: unit,
                            });
                        }
                    }
                }
                i += pattern.len();
            }
        }
    }
    for (marker, by) in [("までに", true), ("前に", false)] {
        let mut rest = s;
        while let Some(at) = rest.find(marker) {
            let head = &rest[..at];
            let start = head.rfind('、').map(|x| x + '、'.len_utf8()).unwrap_or(0);
            let what = head[start..].to_string();
            if !what.is_empty() && !what.ends_with("以内") {
                out.push(if by {
                    Time::By(what)
                } else {
                    Time::Before(what)
                });
            }
            rest = &rest[at + marker.len()..];
        }
    }
    return out;
}

/// Parses a provision's sentence text (paragraph or article body) into its
/// sentences: the main one, a proviso (ただし), a latter part (この場合において).
pub fn sentences(text: &str) -> Vec<Sentence> {
    let stripped = strip_parens(text);

    // Split the original at the 。 that are outside parentheses.
    let mut out = Vec::new();
    let mut depth = 0usize;
    let mut quote = 0usize;
    let mut start = 0;
    for (i, c) in text.char_indices() {
        match c {
            '（' | '(' => depth += 1,
            '）' | ')' => depth = depth.saturating_sub(1),
            '「' => quote += 1,
            '」' => quote = quote.saturating_sub(1),
            '。' if depth == 0 && quote == 0 => {
                let s = &text[start .. i + c.len_utf8()];
                if !s.trim().is_empty() {
                    out.push(s.trim().to_string());
                }
                start = i + c.len_utf8();
            },
            _ => { },
        }
    }
    if !text[start..].trim().is_empty() {
        out.push(text[start..].trim().to_string());
    }
    let _ = stripped;
    return out.iter().map(|s| {
        let role = if s.starts_with("ただし") {
            Role::Proviso
        } else if s.starts_with("この場合において") {
            Role::Latter
        } else {
            Role::Main
        };
        let text: &str = s;
        let text: String = text.chars().filter(|c| !c.is_whitespace()).collect();
        let text = text.as_str();
        let stripped = strip_parens(text);
        let mut outer = stripped.outer.trim_end_matches('。').to_string();
        for prefix in ["ただし、", "この場合において、"] {
            if let Some(rest) = outer.strip_prefix(prefix) {
                outer = rest.to_string();
            }
        }
        let raw = split_top(&outer, "、");

        // A clause continued by a connector belongs to the clause before it.
        let mut parts: Vec<String> = Vec::new();
        for p in raw {
            let continues = ["又は", "若しくは", "及び", "並びに", "かつ"].iter().any(|c| p.starts_with(c));
            match parts.last_mut() {
                Some(last) if continues => {
                    last.push('、');
                    last.push_str(&p);
                },
                _ => parts.push(p),
            }
        }

        // Clauses ending in a verb's continuative form (「…し、」「…り、」) before the last are
        // part of the predicate unless they end a known frame.
        let predicate = parts.pop().unwrap_or_default();
        let mut segments = Vec::new();
        let mut subject = None;
        let mut ambiguities = Vec::new();
        for p in parts {
            let kind = {
                let seg: &str = &p;
                let have_subject = subject.is_some();
                let ends = |xs: &[&str]| xs.iter().any(|x| seg.ends_with(x));
                if ends(&["を除き", "を除くほか", "を除いて", "にかかわらず"]) {
                    SegmentKind::Exclusion
                } else if ends(&["でなければ"]) {
                    SegmentKind::NegativeCondition
                } else if ends(
                    &[
                        "場合において",
                        "場合には",
                        "場合は",
                        "ときは",
                        "とき",
                        "においては",
                        "に当たつては",
                        "に当たっては",
                        "にあつては",
                        "にあっては",
                        "については",
                        "ては",
                    ],
                ) {
                    SegmentKind::Condition
                } else if ends(&["遅滞なく", "あらかじめ", "直ちに", "速やかに", "以内に", "までに", "前に", "常に"]) {
                    SegmentKind::Time
                } else if ends(&["ところにより", "により", "に従い", "に従つて", "に従って", "によつて", "によって"]) {
                    SegmentKind::Manner
                } else if ends(&["に対し", "に対して"]) {
                    SegmentKind::Target
                } else if ends(&["のほか", "するほか", "とともに", "に加え", "に加えて"]) {
                    SegmentKind::Besides
                } else if ends(&["ため", "よう", "ように"]) {
                    SegmentKind::Purpose
                } else if ends(&["であつて", "であって"]) {
                    SegmentKind::Qualifier
                } else if seg.ends_with("」と") {
                    SegmentKind::Reading
                } else if !have_subject && seg.ends_with('は') {
                    SegmentKind::Subject
                } else if ends(&["ごとに", "の間は", "までの間", "を目途として", "において", "について", "に関し", "に関して"]) {
                    SegmentKind::Condition
                } else if ends(&["を勘案し", "とみなして", "みなして", "を付して", "を示して", "に応じ", "に応じて"]) {
                    SegmentKind::Manner
                } else if ends(&["し", "せ", "え", "て", "り", "け", "め", "ち", "き", "かつ"]) {
                    SegmentKind::Action
                } else {
                    SegmentKind::Other
                }
            };
            if kind == SegmentKind::Subject {
                let (tree, notes) = coord(p.trim_end_matches('は'));
                subject = Some(tree);
                ambiguities.extend(notes);
            }
            segments.push(Segment {
                kind: kind,
                text: p,
            });
        }
        let modality = |predicate: &str| -> Option<Modality> {
            let p = predicate.trim_end_matches('。');
            let ends = |xs: &[&str]| xs.iter().any(|x| p.ends_with(x));
            return Some(if ends(&["しなければならない", "なければならない", "責務を有する"]) {
                if p.contains("努め") {
                    Modality::Effort
                } else {
                    Modality::Duty
                }
            } else if ends(&["てはならない", "ではならない"]) {
                Modality::Prohibition
            } else if ends(&["ことができない", "ことはできない"]) {
                Modality::Inability
            } else if ends(&["ことができる", "差し支えない", "なくてもよい"]) {
                Modality::Permission
            } else if ends(&["この限りでない", "この限りではない"]) {
                Modality::Exception
            } else if ends(&["適用しない", "適用せず"]) {
                Modality::NonApplication
            } else if ends(&["準用する", "適用する"]) {
                Modality::Application
            } else if ends(&["をいう", "という"]) {
                Modality::Definition
            } else if ends(&["とみなす", "と推定する"]) {
                Modality::Deeming
            } else if ends(&["効力を失う"]) {
                Modality::Lapse
            } else if ends(&["に処する", "を科する", "を併科する", "追徴する", "没収する"]) {
                Modality::Penalty
            } else if ends(&["で定める", "に委任する", "が定める"]) {
                Modality::Delegation
            } else if ends(&["効力を生じない"]) {
                Modality::NoEffect
            } else if ends(&["を要しない"]) {
                Modality::Exemption
            } else if ends(
                &["責任を負う", "責任を負わない", "義務を負う", "義務を負わない", "責めに任じない", "責めに任ずる", "責に任ずる", "責めを負う", "責任を免れる", "責を免れる"],
            ) {
                Modality::Liability
            } else if ends(&["足りる"]) {
                Modality::Sufficiency
            } else if ends(&["を妨げない", "妨げるものではない", "影響されることはない", "変更されることはない"]) {
                Modality::Saving
            } else if ends(
                &[
                    "権利を有する",
                    "権利を有しない",
                    "権利義務を有する",
                    "代表権を有しない",
                    "権限を有する",
                    "権限を有しない",
                    "議決権を有する",
                    "議決権を有しない",
                    "受ける権利を有する",
                ],
            ) {
                Modality::Entitlement
            } else if ends(
                &[
                    "効力を生ずる",
                    "効力を生じる",
                    "効力を有する",
                    "効力を有しない",
                    "効力を妨げられない",
                    "消滅する",
                    "満了する",
                    "終了する",
                    "解散する",
                    "解散しない",
                    "承継する",
                    "職を失う",
                    "完成しない",
                    "帰属する",
                    "移転する",
                    "失効する",
                    "成立する",
                    "成立しない",
                    "となる",
                    "を取得する",
                    "取得しない",
                    "脱退する",
                    "無効とする",
                    "取り消すことができる",
                    "生ずる",
                    "存在する",
                    "回復する",
                ],
            ) {
                Modality::Effect
            } else if ends(&["罰する"]) {
                Modality::Penalty
            } else if ends(&["準ずる", "例による"]) {
                Modality::Application
            } else if ends(
                &[
                    "とする",
                    "ものとする",
                    "による",
                    "に限る",
                    "を含む",
                    "を除く",
                    "同じ",
                    "同様とする",
                    "同様である",
                    "に従う",
                    "算入しない",
                    "算入する",
                    "計算する",
                    "切り捨てる",
                    "通算する",
                    "これを定める",
                    "置く",
                    "任命する",
                    "選任する",
                    "充てる",
                    "決定する",
                    "総理する",
                    "属する",
                    "専属する",
                    "ことがない",
                    "行う",
                    "掲示する",
                    "公示する",
                    "公告する",
                    "確定する",
                    "起算する",
                    "控除する",
                    "代表する",
                    "招集する",
                    "組織する",
                    "掌理する",
                    "つかさどる",
                    "指揮監督する",
                    "決する",
                    "定める",
                    "充当する",
                    "始める",
                    "及ぶ",
                    "してする",
                    "制定する",
                ],
            ) {
                Modality::Stipulation
            } else {
                return None;
            });
        };

        // A subject can also open the predicate clause: 「Xは、…」 was split above;
        // 「Xは…しなければならない」 without a comma is left in it.
        let modality = modality(&predicate);
        let (_, notes) = coord(&predicate);
        ambiguities.extend(notes);
        for s in &segments {
            if matches!(s.kind, SegmentKind::Condition | SegmentKind::Other) {
                ambiguities.extend(coord(&s.text).1);
            }
        }
        let duty = matches!(modality, Some(Modality::Duty | Modality::Effort));
        let act = matches!(modality, Some(Modality::Prohibition | Modality::Inability));
        for s in &segments {
            if s.kind == SegmentKind::Condition && (duty || act) &&
                ["に関し", "に関して", "について"].iter().any(|e| s.text.ends_with(e)) {
                ambiguities.push(Ambiguity {
                    kind: AmbiguityKind::ConditionOrScope,
                    phrase: s.text.clone(),
                    readings: vec![
                        "says what the rule concerns; not a condition for it to apply".into(),
                        "a condition: the rule applies only to conduct in that connection".into(),
                    ],
                    default: Some(if duty {
                        0
                    } else {
                        1
                    }),
                    basis: Basis::Heuristic,
                });
            }
        }
        for t in times(&stripped.outer) {
            if let Time::Before(what) = t {
                ambiguities.push(Ambiguity {
                    kind: AmbiguityKind::Before,
                    phrase: format!("{what}前に"),
                    readings: vec![
                        "before the act, so an earlier act on the same day counts (Deadline.inAdvanceOf: on or before that day)".into(),
                        "no later than the day before the act".into(),
                    ],
                    default: Some(0),
                    basis: Basis::Open,
                });
            }
        }
        ambiguities.extend(paren_attachments(text));
        return Sentence {
            role: role,
            text: text.to_string(),
            times: times(&stripped.outer),
            parens: stripped.parens.iter().map(|p| Paren {
                kind: paren_kind(p),
                text: p.clone(),
            }).collect(),
            segments: segments,
            predicate: predicate,
            modality: modality,
            subject: subject,
            ambiguities: ambiguities,
        };
    }).collect();
}

/// Parses an item's text: columns (separated by whitespace in the XML) as
/// coordinated phrases.
pub fn phrase(text: &str) -> Phrase {
    let stripped = strip_parens(text);
    let mut ambiguities = Vec::new();
    let columns = stripped.outer.split(|c: char| c.is_whitespace()).filter(|c| !c.is_empty()).map(|c| {
        let (tree, notes) = coord(c);
        ambiguities.extend(notes);
        return tree;
    }).collect();
    ambiguities.extend(paren_attachments(text));
    return Phrase {
        columns: columns,
        times: times(&stripped.outer),
        parens: stripped.parens.iter().map(|p| Paren {
            kind: paren_kind(p),
            text: p.clone(),
        }).collect(),
        ambiguities: ambiguities,
    };
}

#[cfg(test)]
mod tests {
    use super::*;

    #[test]
    fn numerals() {
        assert_eq!(number("一"), Some(1));
        assert_eq!(number("十"), Some(10));
        assert_eq!(number("二十一"), Some(21));
        assert_eq!(number("五十二"), Some(52));
        assert_eq!(number("百三十八"), Some(138));
        assert_eq!(number("三十"), Some(30));
        assert_eq!(number("１２"), Some(12));
        assert_eq!(number("条"), None);
    }

    #[test]
    fn parentheticals_and_definitions() {
        let s = strip_parens("前条の登録を受けようとする者（次条第二項において「登録申請者」という。）は、提出しなければならない。");
        assert_eq!(s.outer, "前条の登録を受けようとする者は、提出しなければならない。");
        assert_eq!(paren_kind(&s.parens[0]), ParenKind::Definition { term: "登録申請者".into() });
    }

    #[test]
    fn duty_frame() {
        let s =
            &sentences(
                "電子決済等代行業者は、第五十二条の六十一の三第一項各号に掲げる事項について変更があつたときは、内閣府令で定める場合を除き、内閣府令で定めるところにより、その日から三十日以内に、その旨を内閣総理大臣に届け出なければならない。",
            )[0];
        assert_eq!(s.modality, Some(Modality::Duty));
        assert_eq!(s.subject, Some(Coord::Leaf("電子決済等代行業者".into())));
        let kinds: Vec<SegmentKind> = s.segments.iter().map(|x| x.kind).collect();
        assert_eq!(
            kinds,
            [
                SegmentKind::Subject,
                SegmentKind::Condition,
                SegmentKind::Exclusion,
                SegmentKind::Manner,
                SegmentKind::Time
            ]
        );
        assert!(s.times.contains(&Time::Within {
            from: Some("その日".into()),
            n: 30,
            unit: "日".into()
        }));
    }

    #[test]
    fn two_obligors() {
        let s = &sentences("銀行及び電子決済等代行業者は、前項の契約を締結したときは、遅滞なく、公表しなければならない。")[0];
        assert_eq!(s.subject, Some(Coord::All(vec![Coord::Leaf("銀行".into()), Coord::Leaf("電子決済等代行業者".into())])));
        assert!(s.times.contains(&Time::WithoutDelay));
    }

    #[test]
    fn proviso_is_its_own_sentence() {
        let s = sentences("届け出なければならない。ただし、内閣府令で定める場合は、この限りでない。");
        assert_eq!(s.len(), 2);
        assert_eq!(s[1].role, Role::Proviso);
        assert_eq!(s[1].modality, Some(Modality::Exception));
    }

    #[test]
    fn coordination_levels() {
        let (c, notes) = coord("商号、名称又は氏名");
        assert_eq!(c, Coord::Any(vec![Coord::Leaf("商号".into()), Coord::Leaf("名称".into()), Coord::Leaf("氏名".into())]));
        assert!(notes.is_empty());
        let (c, _) = coord("A及びB並びにC");
        assert_eq!(
            c,
            Coord::All(
                vec![Coord::All(vec![Coord::Leaf("A".into()), Coord::Leaf("B".into())]), Coord::Leaf("C".into())]
            )
        );
    }

    #[test]
    fn leading_modifier_is_flagged() {
        let (_, notes) = coord("不確実な事項について断定的判断を提供し、又は確実であると誤認させるおそれのあることを告げる行為");
        assert!(notes.iter().any(|n| n.kind == AmbiguityKind::ModifierScope && n.phrase.contains("不確実な事項について")));
    }

    #[test]
    fn elapsed_and_before() {
        let t = times("公告の日から三十日を経過しても申出がないとき");
        assert!(t.contains(&Time::Elapsed {
            n: 30,
            unit: "日".into()
        }));
        let t = times("当該行為を行う前に、契約を締結し");
        assert!(t.contains(&Time::Before("当該行為を行う".into())));
    }
}
