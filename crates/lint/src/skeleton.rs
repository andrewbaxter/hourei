//! A Lean skeleton for an article, built from its parse: the facts structure, one
//! declaration per duty, prohibition, power, definition and penalty with its
//! citation and type, conditions composed from the clause frame and the items,
//! deadlines (holiday roll-forward included), checks of who a rule is about,
//! delegated terms, and pointers to the encoded provisions the text relies on.
//! What the parser cannot decide is a _leaf_: a cited `Prop` with a `sorry` body
//! and the words it stands for, for a model (or a person) to fill in.
#[cfg(test)]
mod tests {
    use super::*;

    #[test]
    fn labels() {
        assert_eq!(article_label("52_61_7"), "第五十二条の六十一の七");
        assert_eq!(path_label("52_61_7/1/2"), "第五十二条の六十一の七第一項第二号");
        assert_eq!(path_label("13_3/1/3/2"), "第十三条の三第一項第三号ロ");
        assert_eq!(kanji(120), "百二十");
        assert_eq!(kanji(1000), "千");
    }

    #[test]
    fn penalties() {
        assert_eq!(
            penalty("三年以下の拘禁刑若しくは三百万円以下の罰金に処し、又はこれを併科する。").as_deref(),
            Some(".criminal (some 36) (some 3000000) true")
        );
        assert_eq!(penalty("百万円以下の過料に処する。").as_deref(), Some(".administrativeFine 1000000"));
        assert_eq!(penalty("一年以下の拘禁刑又は三百万円以下の罰金に処する。").as_deref(), Some(".criminal (some 12) (some 3000000) false"));
    }

    #[test]
    fn splicing() {
        let sk = Skeleton {
            head: "import Horei\n/-! # ⟪SUMMARY⟫ -/\n".into(),
            fields: vec!["structure «事実» where\n".into()],
            parts: vec![Part {
                name: None,
                choice: Some("1/1#1".into()),
                text: "-- AMBIGUOUS 1/1#1: …\n".into(),
            }, Part {
                name: Some("A".into()),
                choice: None,
                text: "def «A» (x : «事実») : Prop :=\n  sorry /- L1: 「甲」 -/\n".into(),
            }, Part {
                name: Some("B".into()),
                choice: None,
                text: "/-- B -/\ndef «B» (x : «事実») : Prop :=\n  «A» x ∧ sorry /- L2: 「乙」 -/\n".into(),
            }],
            foot: "end\n".into(),
            holes: vec![Hole {
                id: "L1".into(),
                marker: "sorry /- L1: 「甲」 -/".into(),
                what: "「甲」".into(),
            }, Hole {
                id: "L2".into(),
                marker: "sorry /- L2: 「乙」 -/".into(),
                what: "「乙」".into(),
            }],
            choices: vec![Choice {
                id: "1/1#1".into(),
                needs_choice: true,
                readings: vec!["r0".into(), "r1".into()],
                default: Some(0),
            }],
            opens: "«法»".into(),
        };
        let cases = "case «甲» : 何もない\n  holds «A»\ncase «乙» from «甲» : p\n  «p» := true\n  «B» = true\n";
        let tests = tests_from_cases(&sk.opens, &["A".into()], cases).unwrap();
        assert!(tests.contains("def «乙» : «事実» :=\n  { «甲» with\n    «p» := true\n  }"), "{tests}");
        assert!(
            tests.contains("example : «A» «甲» := by decide") && tests.contains("example : «B» «乙» = true := by decide"),
            "{tests}"
        );
        assert!(tests.contains("#vector «A» «乙»"), "{tests}");
        assert!(sk.splice("```leaves\nL1 := x.«p»\n```").unwrap_err().contains("L2"));
        let out =
            sk
                .splice(
                    "```leaves\nL1 := x.«p» ∧\n  x.«q»\nL2 := True\nSUMMARY := s\n```\n```lean fields\n«p» : Bool\n«q» : Bool\n```\n\
```readings\n1/1#1: 1 because\n```\n```lean replace\n/-- B, fixed -/\ndef «B» (x : «事実») : Prop :=\n  «A» x\n\ninstance : True := trivial\n\ndef «C» (x : «事実») : Prop := True\n```\n",
                )
                .unwrap();
        assert!(out.contains("(x.«p» ∧\n      x.«q»)"), "{out}");
        assert!(out.contains("  «p» : Bool\n  «q» : Bool\n"), "{out}");
        assert!(out.contains("-- reading 1/1#1 = 1: r1 — because"), "{out}");
        assert!(out.contains("/-- B, fixed -/") && !out.contains("L2"), "{out}");
        assert!(out.contains("instance : True := trivial"), "{out}");
        assert!(out.find("«C»").unwrap() < out.find("def «A»").unwrap(), "{out}");
        assert!(out.contains("/-! # s -/"), "{out}");
        assert!(sk.splice("```leaves\nL1 := a\nL2 := b\n```\n```readings\n1/1#1: 5 no\n```").is_err());
    }
}

use {
    crate::{
        check::LawIndex,
        parse::{
            Coord,
            Modality,
            Role,
            SegmentKind,
            Sentence,
            Time,
            self,
        },
    },
    horei_api::{
        Decl,
        DeclExport,
        Export,
        Ty,
    },
    horei_site::generate::Node,
    serde::{
        Deserialize,
        Serialize,
    },
    std::collections::BTreeSet,
};

const DIGITS: [&str; 10] = ["〇", "一", "二", "三", "四", "五", "六", "七", "八", "九"];

/// `52_61_7` → 第五十二条の六十一の七.
pub fn article_label(article: &str) -> String {
    let mut parts = article.split('_');
    let mut s = format!("第{}条", kanji(parts.next().and_then(|p| p.parse().ok()).unwrap_or(0)));
    for p in parts {
        s.push('の');
        s.push_str(&kanji(p.parse().unwrap_or(0)));
    }
    return s;
}

/// 「三百万円」「三年」 and the like: kanji with 万/億.
pub fn big_number(s: &str) -> Option<u64> {
    let mut total = 0u64;
    let mut rest = s;
    for (mark, unit) in [("億", 100_000_000u64), ("万", 10_000)] {
        if let Some((head, tail)) = rest.split_once(mark) {
            total += parse::number(head).unwrap_or(1) * unit;
            rest = tail;
        }
    }
    if !rest.is_empty() {
        total += parse::number(rest)?;
    }
    return Some(total);
}

/// The text of a fenced block tagged `tag` (「`` ```leaves ``」 or 「`` ```lean leaves ``」).
fn block<'a>(text: &'a str, tag: &str) -> Option<&'a str> {
    let start =
        [format!("```{tag}"), format!("```lean {tag}")].iter().filter_map(|m| text.find(m.as_str())).min()?;
    let rest = &text[start..];
    let body = &rest[rest.find('\n')? + 1..];
    if body.starts_with("```") {
        return Some("");
    }
    let end = body.find("\n```").unwrap_or(body.len());
    return Some(&body[..end]);
}

struct Builder<'a> {
    /// Ambiguities per path so far, for their ids.
    ambiguity_count: std::collections::BTreeMap<String, usize>,
    choices: Vec<Choice>,
    decls: Vec<Part>,
    /// Declarations made so far, by the path they cite.
    defined_at: Vec<(String, String)>,
    export: &'a Export,
    facts: String,
    fields: Vec<Field>,
    holes: Vec<Hole>,
    imports: BTreeSet<String>,
    /// Corpus types the facts use, which get an `Inhabited` instance here so test
    /// cases can start from `default`.
    inhabit: BTreeSet<String>,
    /// Item definitions by paragraph path, for 「前項各号」.
    items_at: std::collections::BTreeMap<String, Vec<String>>,
    law: &'a LawIndex<'a>,
    module: String,
    names: BTreeSet<String>,
    /// The fields of structures the skeleton uses, for the tests.
    shapes: BTreeSet<String>,
}

impl Builder<'_> {
    /// Who the rule binds or is about, when the corpus has no definition for it: a
    /// leaf, so the rule still asks (「銀行は、…してはならない」 binds a bank only). Authorities
    /// and non-persons (「前項の契約には」) are skipped.
    fn actor(&mut self, path: &str, who: &str) -> Option<String> {
        let who = who.trim_start_matches("当該").trim_start_matches("その");
        if who.is_empty() || who.ends_with('に') || who.ends_with("には") ||
            ["内閣総理大臣", "大臣", "長官", "知事", "行政庁", "裁判所", "委員会", "市町村長"].iter().any(|a| who.ends_with(a)) {
            return None;
        }
        return Some(
            self.leaf(path, &format!("{who}である"), &format!("規定が及ぶのは「{who}」に限られる（その定義が符号化されていないため、事実として判断する）。")),
        );
    }

    /// Records an ambiguity: a choice for the model where nothing settles it.
    fn ambiguity(&mut self, path: &str, a: &parse::Ambiguity) {
        let k = self.ambiguity_count.entry(path.to_owned()).or_default();
        *k += 1;
        let id = format!("{path}#{k}");
        let head = if a.needs_choice() {
            "AMBIGUOUS"
        } else {
            "CONVENTION"
        };
        let text = format!("-- {head} {id}: {}\n", a.describe());
        self.choices.push(Choice {
            id: id.clone(),
            needs_choice: a.needs_choice(),
            readings: a.readings.clone(),
            default: a.default,
        });
        self.decls.push(Part {
            name: None,
            choice: Some(id),
            text: text,
        });
    }

    fn comment(&mut self, text: String) {
        self.decls.push(Part {
            name: None,
            choice: None,
            text: text,
        });
    }

    /// One condition segment as an expression.
    fn condition(&mut self, path: &str, text: &str, items: &Items) -> String {
        let mut parts = Vec::new();
        let core = parse::strip_parens(text).outer;

        // 「Xが次の各号のいずれかに該当することとなつたときは、当該各号に定める者は」: each item is its own duty's condition.
        if core.contains("各号") && !items.cases.is_empty() {
            return match core.split_once('が') {
                Some((who, _)) => self.participant(who, "").unwrap_or_else(|| "True".into()),
                None => "True".into(),
            };
        }

        // 「Xが次の各号のいずれかに該当するとき」
        if core.contains("各号") && !items.conditions.is_empty() {
            if let Some((who, _)) = core.split_once('が') {
                if let Some(p) = self.participant(who, "") {
                    parts.push(p);
                }
            }
            let calls: Vec<String> = items.conditions.iter().map(|n| format!("«{n}» x")).collect();
            let joined = if core.contains("いずれにも") {
                calls.join(" ∧ ")
            } else {
                calls.join(" ∨ ")
            };
            parts.push(format!("({joined})"));
            return parts.join(" ∧ ");
        }
        let delegated = 'delegated: {
            let words = ["内閣府令で定める", "政令で定める", "省令で定める", "規則で定める", "命令で定める"];
            let Some(w) = words.iter().find(|w| text.contains(*w)) else {
                break 'delegated None;
            };
            let core = name_from(text);

            // Only a bare delegated category (「内閣府令で定める場合」), not a clause that merely
            // mentions one.
            if !core.starts_with(w) || core.chars().count() > w.chars().count() + 6 {
                break 'delegated None;
            }
            let field = format!("{}の{core}に該当する", path_label(path));
            let by = match *w {
                "内閣府令で定める" => "Cabinet Office Ordinance",
                "政令で定める" => "Cabinet Order",
                "省令で定める" => "ministerial ordinance",
                _ => "subordinate rules",
            };
            let what = core[w.len()..].trim_start_matches('も').trim_start_matches('の');
            let what = if what.contains("場合") {
                "cases"
            } else if what.contains("事項") {
                "matters"
            } else if what.contains("行為") {
                "acts"
            } else if what.contains("者") {
                "persons"
            } else {
                "what is"
            };
            let en = format!("{what} specified by {by}");
            let access =
                self.field(
                    &field,
                    "Bool",
                    &format!("「{core}」に該当するか（{}の委任事項。定められるまでは入力）。", &w[..w.len() - "で定める".len()]),
                );
            let name =
                self.prop(
                    path,
                    &format!("term \"{core}\" en \"{en}\" status \"delegated\""),
                    &format!("{}_{core}", local_label(path)),
                    &format!("{}: 「{core}」（委任事項）。", local_label(path)),
                    &access,
                );
            break 'delegated Some(format!("«{name}» x"));
        };
        if let Some(d) = delegated {
            return d;
        }

        // 「前項各号のいずれかに該当する」: the items already defined.
        if core.contains("のいずれか") || core.contains("に該当") {
            let ctx_refs = crate::refs::refs(&core, &self.law.context(path));
            if let Some(defs) =
                ctx_refs
                    .iter()
                    .filter(|r| r.each && r.law_id.as_deref() == Some(self.law.law_id.as_str()))
                    .find_map(|r| self.items_at.get(r.path.as_deref()?).cloned()) {
                let mut parts = Vec::new();
                if let Some((who, _)) = core.split_once('が') {
                    if let Some(p) = self.participant(who, "") {
                        parts.push(p);
                    }
                }
                let calls: Vec<String> = defs.iter().map(|n| format!("«{n}» x")).collect();
                let joined = if core.contains("いずれにも") {
                    calls.join(" ∧ ")
                } else {
                    calls.join(" ∨ ")
                };
                parts.push(format!("({joined})"));
                return parts.join(" ∧ ");
            }
        }
        if let Some((who, _)) = core.split_once('が') {
            if let Some(p) = self.participant(who, "") {
                parts.push(p);
            }
        }
        parts.push(self.leaf(path, text, ""));
        return parts.join(" ∧ ");
    }

    fn field(&mut self, name: &str, ty: &str, doc: &str) -> String {
        if !self.fields.iter().any(|f| f.name == name) {
            self.fields.push(Field {
                name: name.into(),
                ty: ty.into(),
                doc: doc.into(),
            });
        }
        format!("x.«{name}»")
    }

    fn fresh(&mut self, base: &str) -> String {
        let mut name = base.to_owned();
        let mut k = 2;
        while !self.names.insert(name.clone()) {
            name = format!("{base}_{k}");
            k += 1;
        }
        return name;
    }

    /// A hole for the model: `sorry /- L3: what -/`.
    fn hole(&mut self, what: &str) -> String {
        let id = format!("L{}", self.holes.len() + 1);
        let marker = format!("sorry /- {id}: {} -/", what.replace("-/", "－/"));
        self.holes.push(Hole {
            id: id,
            marker: marker.clone(),
            what: what.to_owned(),
        });
        return marker;
    }

    fn import_of(&mut self, d: &DeclExport) {
        if d.module != self.module && d.module.starts_with("Law.") {
            self.imports.insert(d.module.clone());
        }
    }

    /// A leaf: what the parser leaves to judgment, as a cited `Prop` to fill in.
    fn leaf(&mut self, path: &str, text: &str, note: &str) -> String {
        let label = local_label(path);
        let base = format!("{label}_{}", name_from(text));
        let note = if note.is_empty() {
            String::new()
        } else {
            format!("\n{note}")
        };
        let hole = self.hole(&format!("「{}」", one_line(text)));
        let name = self.prop(path, "", &base, &format!("{label}: 「{}」{note}", one_line(text)), &hole);
        format!("«{name}» x")
    }

    /// A check that a person the clause names is what the term defines
    /// (「電子決済等代行業者が…」「電子決済等代行業者は」).
    fn participant(&mut self, word: &str, role: &str) -> Option<String> {
        let word = word.trim_start_matches("当該").trim_start_matches("その");
        let d = {
            let export: &Export = self.export;
            export.decls.iter().find(|d| {
                return d.provision.is_some() &&
                    (short(&d.name) == word || d.term.as_ref().is_some_and(|t| t.source == word)) &&
                    matches!(&d.ir, Some(Decl::Function {
                        ret: Ty::Prop | Ty::Bool,
                        params,
                        ..
                    }) if matches !(params.first().map(|p| &p.ty), Some(Ty::Named { .. })));
            })
        }?;
        let Some(Decl::Function { params, .. }) = &d.ir else {
            return None
        };
        let ty = lean_ty(&params[0].ty);
        let name = d.name.clone();
        self.import_of(d);
        let access =
            self.field(&format!("{role}{word}である者"), &ty, &format!("「{word}」とされる者（{}の定義で判断する）。", short(&name)));
        if let Ty::Named { name: tn, .. } = &params[0].ty {
            let shape = self.export.decls.iter().find(|x| &x.name == tn).and_then(|x| match &x.ir {
                Some(Decl::Structure { fields, .. }) => Some(
                    fields
                        .iter()
                        .map(|f| format!("«{}» : {}", short(&f.name), lean_ty(&f.ty)))
                        .collect::<Vec<_>>()
                        .join(", "),
                ),
                _ => None,
            });
            self.inhabit.insert(tn.clone());
            if let Some(shape) = shape {
                self.shapes.insert(format!("-- {tn} has the fields {shape} (build it with these in the tests)."));
            }
        }
        let extra = params.len().saturating_sub(1);
        let holes: String =
            (0 .. extra)
                .map(|_| format!(" ({})", self.hole(&format!("{}'s other argument", short(&name)))))
                .collect();
        return Some(format!("{name} {access}{holes}"));
    }

    fn prop(&mut self, path: &str, attrs: &str, name: &str, doc: &str, body: &str) -> String {
        let name = self.fresh(name);
        self.defined_at.push((path.to_owned(), name.clone()));
        let facts = &self.facts;
        let attrs = if attrs.is_empty() {
            String::new()
        } else {
            format!(", {attrs}")
        };
        let text =
            format!(
                "/-- {doc} -/\n@[provision \"{path}\"{attrs}]\ndef «{name}» (x : «{facts}») : Prop :=\n  {body}\n\n\
instance (x : «{facts}») : Decidable («{name}» x) := by\n  unfold «{name}»; infer_instance\n"
            );
        self.decls.push(Part {
            name: Some(name.clone()),
            choice: None,
            text: text,
        });
        return name;
    }
}

/// An ambiguity, by id, with its readings.
#[derive(Debug, Clone, Serialize, Deserialize)]
pub struct Choice {
    pub default: Option<usize>,
    pub id: String,
    pub needs_choice: bool,
    pub readings: Vec<String>,
}

struct Field {
    doc: String,
    name: String,
    ty: String,
}

/// Something left to the model: `L…` an expression, `E…` a gloss, `SUMMARY`.
#[derive(Debug, Clone, Serialize, Deserialize)]
pub struct Hole {
    pub id: String,
    pub marker: String,
    pub what: String,
}

/// How a paragraph uses its items.
#[derive(Default)]
struct Items {
    /// For members: whether one suffices (行為 one may not do) or all are needed.
    any: bool,
    /// 「当該各号に定める者」: per item, its case's definition and the second column.
    cases: Vec<(String, String, String)>,
    /// Items that are alternative (or joint) conditions: their definitions.
    conditions: Vec<String>,
    /// Items listing what an act covers (事項, 行為, 書類): their definitions.
    members: Vec<String>,
}

pub fn kanji(mut n: u64) -> String {
    if n == 0 {
        return DIGITS[0].into();
    }
    let mut s = String::new();
    for (unit, name) in [(1000, "千"), (100, "百"), (10, "十")] {
        let d = n / unit;
        if d > 0 {
            if d > 1 {
                s.push_str(DIGITS[d as usize]);
            }
            s.push_str(name);
        }
        n %= unit;
    }
    if n > 0 {
        s.push_str(DIGITS[n as usize]);
    }
    return s;
}

fn lean_ty(ty: &Ty) -> String {
    return match ty {
        Ty::Bool => "Bool".into(),
        Ty::Nat => "Nat".into(),
        Ty::Int => "Int".into(),
        Ty::Rat => "Rat".into(),
        Ty::Date => "Date".into(),
        Ty::Prop => "Prop".into(),
        Ty::Option { elem } => format!("Option ({})", lean_ty(elem)),
        Ty::List { elem } => format!("List ({})", lean_ty(elem)),
        Ty::Named { name, args } if args.is_empty() => name.clone(),
        Ty::Named { name, args } => format!(
            "{name} {}",
            args.iter().map(|a| format!("({})", lean_ty(a))).collect::<Vec<_>>().join(" ")
        ),
        _ => "sorry".into(),
    };
}

/// The label within its article (第一項第二号), for names inside the article's namespace.
pub fn local_label(path: &str) -> String {
    let full = path_label(path);
    let art = article_label(path.split('/').next().unwrap_or(""));
    return match full.strip_prefix(&art) {
        Some(rest) if !rest.is_empty() => rest.to_owned(),
        _ => full,
    };
}

/// A name from statute words: particles that only join the clause dropped,
/// punctuation removed, kept short.
fn name_from(text: &str) -> String {
    let mut t: String = parse::strip_parens(text).outer;
    for end in [
        "ときは",
        "場合において",
        "場合には",
        "場合は",
        "については",
        "においては",
        "に当たつては",
        "でなければ",
        "を除き",
        "を除くほか",
        "にかかわらず",
        "とき",
        "は",
        "であつて",
        "に関し",
    ] {
        if let Some(x) = t.strip_suffix(end) {
            t = x.to_owned();
            break;
        }
    }
    let t: String = t.chars().filter(|c| !"、。 　「」".contains(*c) && *c != '«' && *c != '»').collect();
    return t.chars().take(16).collect();
}

fn one_line(s: &str) -> String {
    return s.split_whitespace().collect::<Vec<_>>().join(" ");
}

/// A piece of the module: a declaration (named), a choice (an ambiguity's line) or
/// a comment.
#[derive(Debug, Clone, Serialize, Deserialize)]
pub struct Part {
    pub choice: Option<String>,
    pub name: Option<String>,
    pub text: String,
}

/// `52_61_7/1/2` → 第五十二条の六十一の七第一項第二号.
pub fn path_label(path: &str) -> String {
    let parts: Vec<&str> = path.split('/').collect();
    let mut s = article_label(parts[0]);
    if let Some(p) = parts.get(1) {
        s.push_str(&format!("第{}項", kanji(p.parse().unwrap_or(0))));
    }
    if let Some(i) = parts.get(2) {
        let mut it = i.split('_');
        s.push_str(&format!("第{}号", kanji(it.next().and_then(|x| x.parse().ok()).unwrap_or(0))));
        for x in it {
            s.push('の');
            s.push_str(&kanji(x.parse().unwrap_or(0)));
        }
    }
    for (k, sub) in parts.iter().skip(3).enumerate() {
        let n: usize = sub.parse().unwrap_or(0);
        if k == 0 {
            if let Some(c) = "イロハニホヘトチリヌルヲワカヨタレソツネナラムウヰノオクヤマケフコエテアサキユメミシヱヒモセス".chars().nth(n.saturating_sub(1)) {
                s.push(c);
                continue;
            }
        }
        s.push_str(&format!("（{n}）"));
    }
    return s;
}

fn penalty(text: &str) -> Option<String> {
    let t = parse::strip_parens(text).outer;
    let grab = |marker: &str| -> Option<(String, String)> {
        let i = t.find(marker)?;
        let head: String =
            t[..i]
                .chars()
                .rev()
                .take_while(|c| parse::is_numeral(*c) || *c == '万' || *c == '億')
                .collect::<Vec<_>>()
                .into_iter()
                .rev()
                .collect();
        return Some((head, t[i..].to_owned()));
    };
    if t.contains("過料") {
        let (n, _) = grab("円以下の過料")?;
        return Some(format!(".administrativeFine {}", big_number(&n)?));
    }
    let months =
        grab("年以下の拘禁刑")
            .or_else(|| grab("年以下の懲役"))
            .and_then(|(n, _)| big_number(&n).map(|y| y * 12))
            .or_else(|| grab("月以下の拘禁刑").and_then(|(n, _)| big_number(&n)));
    let fine = grab("円以下の罰金").and_then(|(n, _)| big_number(&n));
    if months.is_none() && fine.is_none() {
        return None;
    }
    let opt = |v: Option<u64>| v.map(|v| format!("(some {v})")).unwrap_or_else(|| "none".into());
    return Some(format!(".criminal {} {} {}", opt(months), opt(fine), t.contains("併科")));
}

fn segments_of(s: &Sentence, kinds: &[SegmentKind]) -> Vec<String> {
    return s.segments.iter().filter(|x| kinds.contains(&x.kind)).map(|x| x.text.clone()).collect();
}

fn short(name: &str) -> &str {
    return match name.rfind('«') {
        Some(i) => name[i..].trim_start_matches('«').trim_end_matches('»'),
        None => name.rsplit('.').next().unwrap_or(name),
    };
}

/// A module with holes, and how to fill them.
#[derive(Debug, Clone, Serialize, Deserialize)]
pub struct Skeleton {
    pub choices: Vec<Choice>,
    /// The facts structure's fields as generated.
    pub fields: Vec<String>,
    pub foot: String,
    /// Imports to the facts structure's header line.
    pub head: String,
    pub holes: Vec<Hole>,
    /// `«銀行法» «銀行法».«第…条»`: what the tests open.
    #[serde(default)]
    pub opens: String,
    pub parts: Vec<Part>,
}

impl Skeleton {
    fn render(&self, fields: &[String], declarations: &str, field_marker: &str, parts: &[Part]) -> String {
        let mut out = self.head.clone();
        out.push_str(declarations);
        for f in fields {
            out.push_str(f);
        }
        out.push_str(field_marker);
        out.push_str("  deriving Repr, DecidableEq, Inhabited\n\n");
        for p in parts {
            out.push_str(&p.text);
            out.push('\n');
        }
        out.push_str(&self.foot);
        return out;
    }

    /// The rules the parser built (not leaves): what every test case records for the
    /// interpreter.
    pub fn rules(&self) -> Vec<String> {
        return self
            .parts
            .iter()
            .filter(|p| !p.text.contains("sorry /- L") && p.text.contains("def «"))
            .filter_map(|p| p.name.clone())
            .collect();
    }

    /// The module from an answer giving the holes (`` ```leaves ``), and optionally
    /// new types (`` ```lean declarations ``), fields (`` ```lean fields ``), whole
    /// declarations to replace or add (`` ```lean replace ``) and readings
    /// (`` ```readings ``). Errors say what to resend.
    pub fn splice(&self, answer: &str) -> Result<String, String> {
        let leaves = block(answer, "leaves").ok_or("no ```leaves block in the answer")?;
        let mut values: Vec<(String, String)> = Vec::new();
        for line in leaves.lines() {
            let t = line.trim_start();
            let id_end = t.find(|c: char| !(c.is_ascii_alphanumeric())).unwrap_or(t.len());
            let id = &t[..id_end];
            let rest = t[id_end..].trim_start();
            let is_entry =
                !id.is_empty() &&
                    (id == "SUMMARY" ||
                        ((id.starts_with('L') || id.starts_with('E')) &&
                            id[1..].chars().all(|c| c.is_ascii_digit()) &&
                            id.len() > 1)) &&
                    (rest.starts_with(":=") || rest.starts_with(':'));
            if is_entry && line.len() - t.len() == 0 {
                let value = rest.trim_start_matches(":=").trim_start_matches(':').trim();
                values.push((id.to_owned(), value.to_owned()));
            } else if let Some(last) = values.last_mut() {
                last.1.push('\n');
                last.1.push_str(line);
            }
        }

        // Values for holes that do not exist are ignored.
        let get = |id: &str| values.iter().find(|(i, _)| i == id).map(|(_, v)| v.trim().to_owned());
        let missing: Vec<&str> =
            self.holes.iter().map(|h| h.id.as_str()).filter(|i| get(i).is_none_or(|v| v.is_empty())).collect();
        if !missing.is_empty() {
            return Err(format!("```leaves has no value for {}", missing.join(", ")));
        }
        let fill = |text: &str| -> String {
            let mut t = text.to_owned();
            for h in &self.holes {
                let v = get(&h.id).unwrap_or_default();
                let v = if h.id.starts_with('E') {
                    v.trim_matches('"').replace('"', "'")
                } else {
                    format!("({})", v.lines().collect::<Vec<_>>().join("\n    "))
                };
                t = t.replace(&h.marker, &v);
            }
            return t;
        };

        // Readings.
        let mut chosen: Vec<(String, usize, String)> = Vec::new();
        if let Some(r) = block(answer, "readings") {
            for line in r.lines().filter(|l| !l.trim().is_empty()) {
                let line = line.trim().trim_start_matches("-- ").trim_start_matches("reading ");
                let Some(c) =
                    self
                        .choices
                        .iter()
                        .filter(|c| line.starts_with(c.id.as_str()))
                        .max_by_key(|c| c.id.len()) else {
                        continue;
                    };
                let id = c.id.as_str();
                let rest = line[id.len()..].trim_start_matches([':', ' ', '=']).trim();
                let n_end = rest.find(|c: char| !c.is_ascii_digit()).unwrap_or(rest.len());
                let n: usize =
                    rest[..n_end].parse().map_err(|_| format!("```readings: no reading number for {id}"))?;
                let why = rest[n_end..].trim_start_matches([':', ' ', '—', '-', ')']).trim();
                if n >= c.readings.len() {
                    return Err(format!("```readings: {id} has readings 0–{}", c.readings.len() - 1));
                }
                chosen.push((id.to_owned(), n, why.to_owned()));
            }
        }

        // Whole declarations to replace, and new ones.
        let replacements = block(answer, "replace").map(|src| {
            let mut out: Vec<(Option<String>, String)> = Vec::new();
            for para in src.split("\n\n") {
                if para.trim().is_empty() {
                    continue;
                }
                let name = para.lines().find_map(|l| {
                    let l = l.trim_start();
                    let rest =
                        ["def ", "theorem ", "abbrev ", "structure ", "inductive "]
                            .iter()
                            .find_map(|k| l.strip_prefix(k))?;
                    let a = rest.find('«')?;
                    let z = rest[a..].find('»')? + a;
                    return Some(rest[a + '«'.len_utf8() .. z].to_owned());
                });
                let starts_instance =
                    para.trim_start().starts_with("instance") || para.trim_start().starts_with("deriving");
                match out.last_mut() {
                    Some(last) if
                        starts_instance ||
                            name.is_none() && !para.trim_start().starts_with("/-") &&
                                !para.trim_start().starts_with("@[") => {
                        last.1.push_str("\n\n");
                        last.1.push_str(para);
                    },
                    _ => out.push((name, para.to_owned())),
                }
            }
            return out;
        }).unwrap_or_default();
        let mut used = BTreeSet::new();
        let mut parts = Vec::new();
        for p in &self.parts {
            if let Some(id) = &p.choice {
                let c = self.choices.iter().find(|c| &c.id == id).unwrap();
                let line = match chosen.iter().find(|(i, _, _)| i == id) {
                    Some((_, n, why)) => format!("-- reading {id} = {n}: {} — {why}\n", c.readings[*n]),
                    None if c.needs_choice => match c.default {
                        Some(d) => format!("-- reading {id} = {d} (default, not confirmed): {}\n", c.readings[d]),
                        None => format!("-- reading {id}: unsettled\n"),
                    },
                    None => format!(
                        "-- convention {id}: {}\n",
                        c.default.map(|d| c.readings[d].clone()).unwrap_or_default()
                    ),
                };
                parts.push(Part {
                    name: None,
                    choice: None,
                    text: line,
                });
                continue;
            }
            if let Some(name) = &p.name {
                if let Some((_, r)) = replacements.iter().find(|(n, _)| n.as_deref() == Some(name.as_str())) {
                    used.insert(name.clone());
                    parts.push(Part {
                        name: p.name.clone(),
                        choice: None,
                        text: format!("{}\n", r.trim_end()),
                    });
                    continue;
                }
            }
            parts.push(Part {
                name: p.name.clone(),
                choice: None,
                text: fill(&p.text),
            });
        }

        // New definitions over the facts go right after the structure.
        let extra: Vec<Part> =
            replacements
                .iter()
                .filter(|(n, _)| n.as_ref().is_none_or(|n| !used.contains(n)))
                .map(|(_, t)| Part {
                    name: None,
                    choice: None,
                    text: format!("{}\n", t.trim_end()),
                })
                .collect();
        let parts: Vec<Part> = extra.into_iter().chain(parts).collect();
        let mut fields = self.fields.clone();
        if let Some(f) = block(answer, "fields") {
            let mut add = String::new();
            for l in f.lines() {
                if l.trim().is_empty() || l.trim_start().starts_with("deriving") ||
                    l.trim_start().starts_with("structure") {
                    continue;
                }
                add.push_str(&format!("  {}\n", l.trim_start()));
            }
            fields.push(add);
        }
        let declarations =
            block(answer, "declarations").map(|d| format!("{}\n\n", d.trim_end())).unwrap_or_default();
        let mut out = self.render(&fields, &declarations, "", &parts);
        out = out.replace("⟪SUMMARY⟫", &get("SUMMARY").unwrap_or_else(|| "(no summary)".into()));
        return Ok(fill(&out));
    }

    /// The tests: generated from a `` ```cases `` block, or a `` ```lean tests `` block as written.
    pub fn tests(&self, answer: &str) -> Result<String, String> {
        if let Some(c) = block(answer, "cases") {
            return tests_from_cases(&self.opens, &self.rules(), c);
        }
        return block(answer, "tests").map(str::to_owned).ok_or_else(|| "no ```cases block in the answer".into());
    }

    /// The module with its holes, as shown to the model.
    pub fn text(&self) -> String {
        return self.render(
            &self.fields,
            "-- DECLARATIONS: types the facts need go here\n",
            "  -- FIELDS: add the plain facts the leaves need\n",
            &self.parts,
        );
    }
}

/// The skeleton of `article`'s module, or None when the article is unknown.
pub fn skeleton(
    law: &LawIndex<'_>,
    export: &Export,
    article: &str,
    module: &str,
    namespace: &str,
    instrument_line: &str,
    title: &str,
) -> Option<Skeleton> {
    let node = *law.nodes.get(article)?;
    let label = article_label(article);
    let facts = "事実".to_owned();
    let mut b = Builder {
        law: law,
        export: export,
        facts: facts.clone(),
        fields: vec![],
        imports: BTreeSet::new(),
        decls: vec![],
        holes: vec![],
        choices: vec![],
        ambiguity_count: Default::default(),
        names: BTreeSet::new(),
        module: module.to_owned(),
        items_at: Default::default(),
        defined_at: Vec::new(),
        shapes: BTreeSet::new(),
        inhabit: BTreeSet::new(),
    };
    let mut notes: Vec<String> = Vec::new();
    for p in node.children.iter().filter(|c| c.tag == "Paragraph") {
        let Some(path) = p.path.clone() else {
            continue
        };
        let plabel = local_label(&path);
        let text = p.text.trim();
        if text.is_empty() || text == "削除" {
            continue;
        }
        b.comment(format!("/-! ## {plabel}\n\n{} -/\n", one_line(text)));

        // What the text relies on that is already encoded.
        let mut seen = BTreeSet::new();
        for r in b.law.references(&path) {
            let (Some(target_law), Some(target)) = (&r.law_id, &r.path) else {
                continue
            };
            if !r.depends() || !seen.insert((target_law.clone(), target.clone())) {
                continue;
            }
            let defs: Vec<&DeclExport> = export.decls.iter().filter(|d| {
                return d.provision.as_ref().is_some_and(|pr| {
                    let p = pr.path();
                    return &pr.instrument.law_id == target_law &&
                        (p == *target || p.starts_with(&format!("{target}/")));
                }) && d.module != module;
            }).collect();
            let here: Vec<String> = if target_law == &b.law.law_id {
                b
                    .defined_at
                    .iter()
                    .filter(|(p, _)| p == target || p.starts_with(&format!("{target}/")))
                    .map(|(_, n)| format!("«{n}»"))
                    .collect()
            } else {
                vec![]
            };
            if !here.is_empty() {
                b.comment(
                    format!(
                        "-- 「{}」 ({target}) is defined above: {}. Use these in the leaves below.\n",
                        r.text,
                        here.join(", ")
                    ),
                );
            }
            if defs.is_empty() {
                continue;
            }
            let shown: Vec<String> = defs.iter().take(8).map(|d| d.name.clone()).collect();
            for d in &defs {
                b.import_of(d);
            }
            b.comment(
                format!(
                    "-- 「{}」 ({target}) is encoded: {}{}. Use these in the leaves below instead of restating them.\n",
                    r.text,
                    shown.join(", "),
                    if defs.len() > 8 {
                        format!(" … ({} in all)", defs.len())
                    } else {
                        String::new()
                    }
                ),
            );
        }
        let items = 'items: {
            let mut out = Items::default();
            let item_nodes: Vec<&Node> = p.children.iter().filter(|c| c.tag == "Item").collect();
            if item_nodes.is_empty() {
                break 'items out;
            }
            let text = parse::strip_parens(&p.text).outer;
            let per_item = text.contains("当該各号に定める") || text.contains("それぞれ当該各号");
            let conditional = text.contains("各号のいずれか") || text.contains("各号に該当") || text.contains("各号に掲げる場合");
            let mut earlier: Vec<String> = Vec::new();
            for it in item_nodes {
                let Some(path) = it.path.clone() else {
                    continue
                };
                let columns: Vec<String> =
                    it
                        .text
                        .split(['\n', '　'])
                        .map(str::trim)
                        .filter(|c| !c.is_empty())
                        .map(str::to_owned)
                        .collect();
                let first = columns.first().cloned().unwrap_or_default();
                let label = local_label(&path);
                let subitems: Vec<String> =
                    it
                        .children
                        .iter()
                        .filter_map(|s| Some(format!("{} {}", s.path.clone()?, one_line(&s.text))))
                        .collect();
                let note = if subitems.is_empty() {
                    String::new()
                } else {
                    format!("細分: {}", subitems.join(" / "))
                };
                let body = b.hole(&format!("「{}」{}", one_line(&first), if note.is_empty() {
                    String::new()
                } else {
                    format!(" ({note})")
                }));
                for a in parse::phrase(&it.text).ambiguities {
                    b.ambiguity(&path, &a);
                }
                let residual = first.starts_with('前') && first.contains("に掲げるもののほか");
                let body = if residual && !earlier.is_empty() {
                    let prev: Vec<String> = earlier.iter().map(|n| format!("«{n}» x")).collect();
                    format!("¬ ({}) ∧\n  {body}", prev.join(" ∨ "))
                } else {
                    body
                };
                let name = b.prop(&path, "", &label, &format!("{label}: 「{}」", one_line(&it.text)), &body);
                earlier.push(name.clone());
                if per_item && columns.len() > 1 {
                    out.cases.push((path.clone(), name, columns[1..].join(" ")));
                } else if conditional || per_item {
                    out.conditions.push(name);
                } else {
                    out.members.push(name);
                }
            }
            out.any = text.contains("行為") && !text.contains("事項");
            break 'items out;
        };
        let defined: Vec<String> =
            items.conditions.iter().cloned().chain(items.cases.iter().map(|(_, n, _)| n.clone())).collect();
        if !defined.is_empty() {
            b.items_at.insert(path.clone(), defined);
        }
        let sentences = parse::sentences(text);

        // Items listing what a duty covers (「次に掲げる事項を…しなければならない」).
        let mut members: Option<String> = None;
        if !items.members.is_empty() &&
            !sentences.iter().any(|s| matches!(s.modality, Some(Modality::Prohibition | Modality::Inability))) {
            let calls: Vec<String> = items.members.iter().map(|n| format!("«{n}» x")).collect();
            let joined = calls.join(if items.any {
                " ∨ "
            } else {
                " ∧ "
            });
            members =
                Some(
                    b.prop(
                        &path,
                        "",
                        &format!("{plabel}各号に掲げるもの"),
                        &format!("{plabel}: 次に掲げるもの（各号）について、{}。", if items.any {
                            "いずれかに当たる"
                        } else {
                            "すべてを満たす"
                        }),
                        &joined,
                    ),
                );
        }

        // A proviso first, so the main rule can exclude it.
        let mut proviso: Option<String> = None;
        for s in sentences.iter().filter(|s| s.role == Role::Proviso) {
            let conds = segments_of(s, &[SegmentKind::Condition, SegmentKind::Qualifier]);
            let mut parts: Vec<String> = conds.iter().map(|c| b.condition(&path, c, &items)).collect();
            if parts.is_empty() {
                parts.push(b.leaf(&path, &s.text, "ただし書が除く場合"));
            }
            let name =
                b.prop(
                    &path,
                    "",
                    &format!("{plabel}ただし書"),
                    &format!("{plabel}ただし書: {}", one_line(&s.text)),
                    &parts.join(" ∧ "),
                );
            proviso = Some(name);
        }
        for s in sentences.iter().filter(|s| s.role != Role::Proviso) {
            for a in &s.ambiguities {
                notes.push(format!("{path}: {}", a.describe()));
                b.ambiguity(&path, a);
            }
            let mut guard: Vec<String> = Vec::new();
            let duty = matches!(s.modality, Some(Modality::Duty | Modality::Effort));
            for c in segments_of(s, &[SegmentKind::Condition, SegmentKind::Qualifier]) {
                if duty && ["に関し", "に関して", "について"].iter().any(|e| c.ends_with(e)) {
                    // Read as scope by default (an ambiguity records the choice).
                    continue;
                }
                guard.push(b.condition(&path, &c, &items));
            }
            for c in segments_of(s, &[SegmentKind::NegativeCondition]) {
                guard.push(format!("¬ ({})", b.condition(&path, &c, &items)));
            }
            for c in segments_of(s, &[SegmentKind::Exclusion]) {
                guard.push(format!("¬ ({})", b.condition(&path, &c, &items)));
            }
            if let Some(p) = &proviso {
                guard.push(format!("¬ «{p}» x"));
            }
            let doc = format!("{plabel}: {}", one_line(&s.text));
            let Some(m) = s.modality else {
                let body = if guard.is_empty() {
                    b.leaf(&path, &s.text, "")
                } else {
                    guard.join(" ∧\n  ")
                };
                b.prop(&path, "", &format!("{plabel}の規定"), &format!("{doc}\n（文末を解析できなかった規定。）"), &body);
                continue;
            };
            match m {
                Modality::Duty | Modality::Effort => {
                    let effort = if m == Modality::Effort {
                        "努力"
                    } else {
                        ""
                    };

                    // Who owes it: per item (「当該各号に定める者」), or each obligor.
                    let mut duties: Vec<(String, String, Vec<String>, String)> = Vec::new();
                    if !items.cases.is_empty() {
                        for (ipath, case, who) in &items.cases {
                            let mut g = guard.clone();
                            g.retain(|x| x != "True");
                            g.insert(0, format!("«{case}» x"));
                            duties.push((ipath.clone(), local_label(ipath), g, who.clone()));
                        }
                    } else {
                        let obligors: Vec<String> = match &s.subject {
                            Some(Coord::All(xs)) if xs.len() > 1 => {
                                s
                                    .subject
                                    .as_ref()
                                    .unwrap()
                                    .leaves()
                                    .iter()
                                    .map(|x| x.trim_end_matches('は').to_owned())
                                    .collect()
                            },
                            Some(c) => vec![c.leaves().join("").trim_end_matches('は').to_owned()],
                            None => vec![String::new()],
                        };
                        let many = obligors.len() > 1;
                        for o in obligors {
                            let mut g = guard.clone();
                            if let Some(check) = b.participant(&o, "").or_else(|| b.actor(&path, &o)) {
                                g.insert(0, check);
                            }
                            let suffix = if many {
                                format!("の{o}")
                            } else {
                                String::new()
                            };
                            duties.push((path.clone(), format!("{plabel}{suffix}"), g, o));
                        }
                    }
                    for (dpath, dlabel, g, who) in duties {
                        let (deadline, open, start): (String, bool, Option<String>) = 'deadline: {
                            let path: &str = &dpath;
                            let label: &str = &dlabel;
                            let filing = ["届け出", "提出", "申請", "報告"].iter().any(|v| s.predicate.contains(v));
                            let authority =
                                ["内閣総理大臣", "大臣", "長官", "知事", "行政庁"]
                                    .iter()
                                    .any(|a| s.text.contains(&format!("{a}に")));
                            for t in &s.times {
                                match t {
                                    Time::WithoutDelay => break 'deadline (".withoutDelay".into(), true, None),
                                    Time::Promptly => break 'deadline (".promptly".into(), true, None),
                                    Time::Immediately => break 'deadline (".immediately".into(), true, None),
                                    Time::Always => break 'deadline (".continuing".into(), true, None),
                                    Time::InAdvance => {
                                        break 'deadline (
                                            format!(
                                                ".inAdvanceOf ({})",
                                                b.hole("the date of the act this must precede")
                                            ),
                                            false,
                                            None,
                                        )
                                    },
                                    Time::Before(what) => {
                                        break 'deadline (
                                            format!(".inAdvanceOf ({})", b.hole(&format!("the date of 「{what}」"))),
                                            false,
                                            None,
                                        )
                                    },
                                    Time::By(what) => break 'deadline (
                                        format!(".onOrBefore ({})", b.hole(&format!("the date 「{what}」"))),
                                        false,
                                        None,
                                    ),
                                    Time::Within { from, n, unit } => {
                                        let period = match unit.as_str() {
                                            "日" => format!(".days {n}"),
                                            "週" | "週間" => format!(".weeks {n}"),
                                            "月" | "箇月" | "か月" | "ヶ月" => format!(".months {n}"),
                                            "年" => format!(".years {n}"),
                                            _ => continue,
                                        };
                                        let from = from.clone().unwrap_or_else(|| "the event".into());
                                        let start = b.fresh(&format!("{label}の起算日"));
                                        let hole = b.hole(&format!("the date of 「{from}」"));
                                        let facts = &b.facts;
                                        let text =
                                            format!(
                                                "/-- {label}: 期間の起算点となる日（「{from}」）。 -/\n@[provision \"{path}\"]\ndef «{start}» (x : «{facts}») : Date :=\n  {hole}\n"
                                            );
                                        b.decls.push(Part {
                                            name: Some(start.clone()),
                                            choice: None,
                                            text: text,
                                        });
                                        let start = format!("«{start}» x");
                                        let last = format!("(Period.lastDay ({start}) ({period}))");
                                        if filing && authority && unit == "日" {
                                            let holidays =
                                                b.field(
                                                    "行政機関の休日",
                                                    "List Date",
                                                    "提出先の行政機関の休日（行政機関の休日に関する法律第一条。期限の末日が休日に当たるときは翌開庁日に延びる。同法第二条）。",
                                                );
                                            break 'deadline (
                                                format!(".between ({start}) (Date.rollForward {last} {holidays} true)"),
                                                false,
                                                Some(start),
                                            );
                                        }
                                        break 'deadline (format!(".between ({start}) {last}"), false, Some(start));
                                    },
                                    Time::Elapsed { .. } => { },
                                }
                            }
                            let _ = path;
                            break 'deadline (".continuing".into(), true, None);
                        };
                        let standing = deadline == ".continuing";
                        let flabel =
                            format!(
                                "{}{}",
                                path_label(&dpath),
                                dlabel.strip_prefix(&local_label(&dpath)).unwrap_or("")
                            );
                        let cond = if g.is_empty() {
                            "True".to_owned()
                        } else {
                            g.join(" ∧\n    ")
                        };
                        let duty = b.fresh(&format!("{dlabel}の{effort}義務"));
                        let facts = &b.facts;
                        let text = format!("/-- {dlabel}の義務。義務者: {who}。義務が生じないときは none。 -/\n@[provision \"{dpath}\"]\n\
def «{duty}» (x : «{facts}») : Option Deadline :=\n  if {cond}\n  then some ({deadline})\n  else none\n");
                        b.decls.push(Part {
                            name: Some(duty.clone()),
                            choice: None,
                            text: text,
                        });
                        if standing {
                            let kept =
                                b.field(
                                    &format!("{flabel}の義務を守っている"),
                                    "Bool",
                                    &format!("{dlabel}の義務を（継続して）守っているか（判断を入力する）。"),
                                );
                            let also = members.as_ref().map(|m| format!(" ∧ «{m}» x")).unwrap_or_default();
                            b.prop(
                                &dpath,
                                "",
                                &format!("{dlabel}の{effort}義務を守っている"),
                                &format!("{dlabel}の義務が生じているときは、それを守っている。"),
                                &format!("∀ _d ∈ («{duty}» x).toList, {kept} = true{also}"),
                            );
                            continue;
                        }
                        let done =
                            b.field(
                                &format!("{flabel}の履行日"),
                                "Option Date",
                                &format!("{dlabel}の義務を履行した日。履行していなければ none。"),
                            );
                        let timely = if open {
                            b.field(
                                &format!("{flabel}の義務を期限内に履行した"),
                                "Bool",
                                &format!("{dlabel}の義務を期限内に履行したか（「遅滞なく」等は不確定概念であり判断を入力する）。"),
                            )
                        } else {
                            "false".to_owned()
                        };
                        let (also, also_doc) = match &members {
                            Some(m) => (format!(" ∧\n  «{m}» x"), "、その内容は各号に掲げるものを満たす"),
                            None => (String::new(), ""),
                        };
                        b.prop(
                            &dpath,
                            "",
                            &format!("{dlabel}の{effort}義務を履行した"),
                            &format!("{dlabel}の義務が生じたときは、{}期限内に履行した{also_doc}。", if start.is_some() {
                                "起算日以後、"
                            } else {
                                ""
                            }),
                            &match &start {
                                Some(st) => format!(
                                    "∀ d ∈ («{duty}» x).toList, ∃ f ∈ {done}.toList, {st} ≤ f ∧ d.metBy f {timely} = true{also}"
                                ),
                                None => format!(
                                    "∀ d ∈ («{duty}» x).toList, ∃ f ∈ {done}.toList, d.metBy f {timely} = true{also}"
                                ),
                            },
                        );
                    }
                },
                Modality::Prohibition | Modality::Inability => {
                    let mut g = guard.clone();
                    if let Some(subject) = &s.subject {
                        let who = subject.leaves().join("").trim_end_matches('は').to_owned();
                        if let Some(c) = b.participant(&who, "").or_else(|| b.actor(&path, &who)) {
                            g.insert(0, c);
                        }
                    }
                    if !items.members.is_empty() {
                        let calls: Vec<String> = items.members.iter().map(|n| format!("«{n}» x")).collect();
                        g.push(format!("({})", calls.join(" ∨ ")));
                    } else {
                        g.push(b.leaf(&path, &s.predicate, "禁止される行為をしたこと"));
                    }
                    let what = if m == Modality::Prohibition {
                        "禁止に違反する"
                    } else {
                        "ことができない場合に当たる"
                    };
                    b.prop(&path, "", &format!("{plabel}の{what}"), &doc, &g.join(" ∧\n  "));
                },
                Modality::Permission => {
                    let body = if guard.is_empty() {
                        b.leaf(&path, &s.text, "")
                    } else {
                        guard.join(" ∧\n  ")
                    };
                    b.prop(
                        &path,
                        "",
                        &format!("{plabel}の処分等をすることができる"),
                        &format!("{doc}\nできる場合に当たるか（するかどうかは裁量）。"),
                        &body,
                    );
                },
                Modality::Definition => {
                    let t = &s.text;
                    let term =
                        t
                            .find('「')
                            .and_then(|a| Some(t[a + '「'.len_utf8() .. t[a..].find('」')? + a].to_owned()))
                            .unwrap_or_else(|| name_from(t));
                    let body = b.leaf(&path, &s.text, "定義の内容");
                    let en = {
                        let what: &str = &format!("English gloss of 「{term}」");
                        let id = format!("E{}", b.holes.len() + 1);
                        let marker = format!("⟪{id}⟫");
                        b.holes.push(Hole {
                            id: id,
                            marker: marker.clone(),
                            what: what.to_owned(),
                        });
                        marker
                    };
                    b.prop(&path, &format!("term \"{term}\" en \"{en}\""), &term, &doc, &body);
                },
                Modality::Penalty => {
                    let offence = b.leaf(&path, &s.text, "罰則の構成要件");
                    let name = b.prop(&path, "", &format!("{plabel}の罪"), &doc, &offence);
                    let sanction = match penalty(&s.text) {
                        Some(x) => x,
                        None => b.hole("the sanction"),
                    };
                    let sname = b.fresh(&format!("{plabel}の刑"));
                    let facts = &b.facts;
                    let text =
                        format!(
                            "/-- {doc} -/\n@[provision \"{path}\"]\ndef «{sname}» (x : «{facts}») : Option Sanction :=\n  if «{name}» x then some ({sanction}) else none\n"
                        );
                    b.decls.push(Part {
                        name: Some(sname.clone()),
                        choice: None,
                        text: text,
                    });
                },
                other => {
                    let body = if guard.is_empty() {
                        b.leaf(&path, &s.text, "")
                    } else {
                        guard.join(" ∧\n  ")
                    };
                    let (what, effect) = match other {
                        Modality::Lapse => ("の失効事由に当たる", "効力を失う"),
                        Modality::Effect => ("の効果が生ずる", "法律効果が生ずる"),
                        Modality::Entitlement => ("の権利等を有する", "権利・権限を有する"),
                        Modality::Liability => ("の責任を負う", "責任を負う"),
                        Modality::NonApplication => ("の適用除外に当たる", "規定を適用しない"),
                        Modality::Application => ("の準用", "他の規定を準用・適用する（`applies` を付け、準用される定義を呼ぶ）"),
                        Modality::Deeming => ("のみなし", "とみなす・推定する"),
                        Modality::Exemption => ("の免除", "を要しない"),
                        Modality::Exception => ("の例外に当たる", "この限りでない"),
                        Modality::NoEffect => ("の無効事由に当たる", "効力を生じない"),
                        Modality::Delegation => ("の委任", "下位法令で定める"),
                        Modality::Sufficiency => ("で足りる", "で足りる"),
                        Modality::Saving => ("の妨げない", "を妨げない"),
                        _ => ("の規定", "定める"),
                    };
                    b.prop(&path, "", &format!("{plabel}{what}"), &format!("{doc}\n（{effect}場合に当たるための条件。）"), &body);
                },
            }
        }
    }
    let mut head = String::new();
    head.push_str("import Horei\n");
    for m in &b.imports {
        head.push_str(&format!("import {m}\n"));
    }
    head.push_str(
        &format!(
            "\n/-! # {title} {label} — ⟪SUMMARY⟫ -/\n\nopen Horei\n\nnamespace {namespace}\n\n{instrument_line}\n\n/-! Declarations are named within the article: `{namespace}.«{label}».«第一項の義務»`. -/\nnamespace «{label}»\n\n"
        ),
    );
    for shape in &b.shapes {
        head.push_str(shape);
        head.push('\n');
    }
    for t in &b.inhabit {
        head.push_str(&format!("deriving instance Inhabited for {t}\n"));
    }
    if !b.inhabit.is_empty() {
        head.push('\n');
    }
    let fields: Vec<String> =
        b.fields.iter().map(|f| format!("  /-- {} -/\n  «{}» : {}\n", f.doc, f.name, f.ty)).collect();
    let mut sk = Skeleton {
        head: head,
        fields: fields,
        parts: b.decls,
        foot: format!("end «{label}»\n\nend {namespace}\n"),
        holes: b.holes,
        choices: b.choices,
        opens: format!("{namespace} {namespace}.«{label}»"),
    };

    // The structure header goes after the declarations marker: keep it as the first
    // field line's prefix.
    let header = format!("/-- {label}の判断に必要な事実。 -/\n@[provision \"{article}\"]\nstructure «{facts}» where\n");
    sk.fields.insert(0, header);
    let _ = notes;
    return Some(sk);
}

/// Test cases from a fenced `cases` block:
///
/// ```text
/// case «三十日目» : 第一項: 起算日から三十日目に届出
///   «届出日» := some ⟨2026, 1, 31⟩
///   holds «第一項の義務を履行した»
///   fails «第二項の失効事由に当たる»
///   «第一項の義務» = some (.onOrBefore ⟨2026, 1, 31⟩)
/// case «三十一日目» from «三十日目» : the day after
///   …
/// ```
pub fn tests_from_cases(opens: &str, rules: &[String], cases: &str) -> Result<String, String> {
    struct Case {
        checks: Vec<String>,
        doc: String,
        fields: Vec<String>,
        from: Option<String>,
        name: String,
    }

    let mut all: Vec<Case> = Vec::new();
    for line in cases.lines() {
        if line.trim().is_empty() || line.trim_start().starts_with("--") {
            continue;
        }
        if let Some(rest) = line.strip_prefix("case ") {
            let (head, doc) = rest.split_once(" : ").or_else(|| rest.split_once(':')).unwrap_or((rest, ""));
            let (name, from) = match head.split_once(" from ") {
                Some((n, f)) => (n.trim().to_owned(), Some(f.trim().to_owned())),
                None => (head.trim().to_owned(), None),
            };
            if !name.starts_with('«') {
                return Err(format!("```cases: a case name is «…»: {line}"));
            }
            all.push(Case {
                name: name,
                from: from,
                doc: doc.trim().to_owned(),
                fields: vec![],
                checks: vec![],
            });
            continue;
        }
        let Some(case) = all.last_mut() else {
            return Err(format!("```cases: a line before the first `case`: {line}"));
        };
        let t = line.trim();
        if let Some(rule) = t.strip_prefix("holds ") {
            case.checks.push(format!("example : {} {} := by decide", rule.trim(), case.name));
        } else if let Some(rule) = t.strip_prefix("fails ") {
            case.checks.push(format!("example : ¬ {} {} := by decide", rule.trim(), case.name));
        } else if t.starts_with('«') && t.contains(":=") {
            case.fields.push(t.to_owned());
        } else if t.starts_with('«') && t.contains(" = ") {
            let (rule, value) = t.split_once(" = ").unwrap();
            case.checks.push(format!("example : {} {} = {} := by decide", rule.trim(), case.name, value.trim()));
        } else if let Some(last) = case.fields.last_mut() {
            last.push(' ');
            last.push_str(t);
        } else {
            return Err(format!("```cases: unreadable line: {line}"));
        }
    }
    if all.is_empty() {
        return Err("```cases has no `case`".into());
    }
    let mut out = format!("import Law\n\nopen Horei {opens}\n\n");
    for c in &all {
        let base = c.from.clone().unwrap_or_else(|| "(default : «事実»)".into());
        out.push_str(&format!("/-- {} -/\ndef {} : «事実» :=\n  {{ {base} with\n", c.doc, c.name));
        for (i, f) in c.fields.iter().enumerate() {
            let sep = if i + 1 < c.fields.len() {
                ","
            } else {
                ""
            };
            out.push_str(&format!("    {f}{sep}\n"));
        }
        out.push_str("  }\n\n");
        for e in &c.checks {
            out.push_str(e);
            out.push('\n');
        }
        for r in rules {
            out.push_str(&format!("#vector «{r}» {}\n", c.name));
        }
        out.push('\n');
    }
    return Ok(out);
}
