mod number;

#[cfg(test)]
mod tests {
    use super::*;

    #[test]
    fn calendar_round_trips() {
        let mut expected = 1u128;
        for year in 1 ..= 2800 {
            for month in 1 ..= 12 {
                for day in 1 ..= days_in_month(year, month) {
                    let d = Date {
                        year: year,
                        month: month,
                        day: day,
                    };
                    assert!(d.valid());
                    assert_eq!(d.ordinal(), expected, "{d:?}");
                    assert_eq!(Date::from_ordinal(expected), d);
                    assert_eq!(d.weekday() as u128, expected % 7);
                    if expected > 1 {
                        assert_eq!(d.sub_days(1).add_days(1), d);
                    }
                    expected += 1;
                }
            }
        }
        assert!(!Date {
            year: 2023,
            month: 2,
            day: 29
        }.valid());
        assert!(!Date {
            year: 2024,
            month: 0,
            day: 1
        }.valid());
    }

    #[test]
    fn civil_code_periods() {
        let d = |year, month, day| Date {
            year: year,
            month: month,
            day: day,
        };
        assert_eq!(Period::Months(1).last_day(d(2026, 1, 31)), d(2026, 2, 28));
        assert_eq!(Period::Months(1).last_day(d(2026, 1, 30)), d(2026, 2, 28));
        assert_eq!(Period::Years(5).last_day(d(2021, 12, 4)), d(2026, 12, 4));
        assert_eq!(Period::Years(1).last_day(d(2024, 2, 29)), d(2025, 2, 28));
        assert_eq!(Period::Days(30).last_day(d(2026, 1, 1)), d(2026, 1, 31));
        assert_eq!(Period::Months(1).end_from(d(2026, 4, 1)), d(2026, 4, 30));
        assert_eq!(d(2026, 12, 5).roll_forward(&[], true), d(2026, 12, 7));
        assert_eq!(d(2026, 12, 5).roll_forward(&[d(2026, 12, 7)], true), d(2026, 12, 8));
    }
}

pub use number::{
    Int,
    Nat,
    Rat,
};
use {
    serde::{
        Deserialize,
        Serialize,
    },
    std::collections::BTreeMap,
};

pub const IR_VERSION: u32 = 4;
pub const SITE_VERSION: u32 = 2;

#[derive(Debug, Clone, PartialEq, Eq, Hash, PartialOrd, Ord, Serialize, Deserialize)]
#[serde(rename_all = "camelCase")]
pub enum AppArg {
    Ref(u64),
    Value(String),
}

impl std::fmt::Display for AppArg {
    fn fmt(&self, f: &mut std::fmt::Formatter<'_>) -> std::fmt::Result {
        return match self {
            AppArg::Ref(id) => write!(f, "{id}"),
            AppArg::Value(json) => f.write_str(json),
        };
    }
}

#[derive(Debug, Clone, PartialEq, Eq, Serialize, Deserialize)]
#[serde(rename_all = "camelCase")]
pub struct Application {
    pub law_id: String,
    pub path: String,
    #[serde(default)]
    pub readings: Vec<(String, String)>,
}

#[derive(Debug, Clone, PartialEq, Eq, Serialize, Deserialize)]
pub struct Conflict {
    pub members: Vec<String>,
    pub reason: String,
}

#[derive(Debug, Clone, PartialEq, Eq, Serialize, Deserialize)]
pub struct Ctor {
    #[serde(default)]
    pub doc: Option<String>,
    #[serde(default)]
    pub fields: Vec<Param>,
    pub name: String,
}

//# genemichaels-norm-skip
#[derive(Debug, Clone, Copy, PartialEq, Eq, PartialOrd, Ord, Hash, Serialize, Deserialize)]
pub struct Date {
    pub year: u64,
    pub month: u64,
    pub day: u64,
}

impl Date {
    pub fn add_days(self, n: u128) -> Date {
        return Date::from_ordinal(self.ordinal() + n);
    }

    pub fn add_months(self, n: u64) -> Date {
        let total = self.month.saturating_sub(1) + n;
        let year = self.year + total / 12;
        let month = total % 12 + 1;
        return Date {
            year: year,
            month: month,
            day: self.day.min(days_in_month(year, month)),
        };
    }

    pub fn add_years(self, n: u64) -> Date {
        return self.add_months(12 * n);
    }

    pub fn from_ordinal(n: u128) -> Date {
        let days = n.saturating_sub(1);
        let c400 = days / 146097;
        let r = days % 146097;
        let c100 = (r / 36524).min(3);
        let r = r - c100 * 36524;
        let c4 = r / 1461;
        let r = r % 1461;
        let c1 = (r / 365).min(3);
        let day_of_year = r - c1 * 365;
        let year = (400 * c400 + 100 * c100 + 4 * c4 + c1 + 1) as u64;
        let month = (2 ..= 12).filter(|&m| days_before_month(year, m) <= day_of_year).count() as u64 + 1;
        return Date {
            year: year,
            month: month,
            day: (day_of_year - days_before_month(year, month) + 1) as u64,
        };
    }

    pub fn key(self) -> u64 {
        return self.year * 10000 + self.month * 100 + self.day;
    }

    pub fn ordinal(self) -> u128 {
        let y = self.year.saturating_sub(1) as u128;
        let days_before_year = y * 365 + y / 4 - y / 100 + y / 400;
        return days_before_year + days_before_month(self.year, self.month) + self.day as u128;
    }

    pub fn roll_forward(self, holidays: &[Date], weekends_closed: bool) -> Date {
        let closed = |d: Date| holidays.contains(&d) || (weekends_closed && matches!(d.weekday(), 0 | 6));
        let mut d = self;
        for _ in 0 .. 2 * holidays.len() + 3 {
            if !closed(d) {
                break;
            }
            d = d.add_days(1);
        }
        return d;
    }

    pub fn sub_days(self, n: u128) -> Date {
        return Date::from_ordinal(self.ordinal().saturating_sub(n));
    }

    pub fn valid(self) -> bool {
        return self.year >= 1 && self.day >= 1 && self.day <= days_in_month(self.year, self.month);
    }

    pub fn weekday(self) -> u64 {
        return (self.ordinal() % 7) as u64;
    }
}

fn days_before_month(year: u64, month: u64) -> u128 {
    let ordinary = [0, 31, 59, 90, 120, 151, 181, 212, 243, 273, 304, 334];
    let index = month.saturating_sub(1) as usize;
    return ordinary.get(index).copied().unwrap_or(0) as u128 + u128::from(month > 2 && is_leap_year(year));
}

pub fn days_in_month(year: u64, month: u64) -> u64 {
    return match month {
        2 if is_leap_year(year) => 29,
        2 => 28,
        4 | 6 | 9 | 11 => 30,
        1 ..= 12 => 31,
        _ => 0,
    };
}

#[derive(Debug, Clone, PartialEq, Eq, Serialize, Deserialize)]
#[serde(rename_all = "camelCase")]
pub enum Decl {
    Enum {
        ctors: Vec<Ctor>,
        #[serde(default)]
        params: Vec<String>,
    },
    Function {
        params: Vec<Param>,
        ret: Ty,
        body: Expr,
    },
    Structure {
        fields: Vec<Field>,
        #[serde(default)]
        params: Vec<String>,
    },
}

#[derive(Debug, Clone, PartialEq, Eq, Serialize, Deserialize)]
#[serde(rename_all = "camelCase")]
pub struct DeclExport {
    #[serde(default)]
    pub applies: Option<Application>,
    #[serde(default, skip_serializing_if = "Vec::is_empty")]
    pub aspects: Vec<String>,
    #[serde(default)]
    pub defines: Vec<Definition>,
    #[serde(default)]
    pub deps: Vec<String>,
    #[serde(default)]
    pub doc: Option<String>,
    #[serde(default, skip_serializing_if = "std::ops::Not::not")]
    pub entity: bool,
    #[serde(default)]
    pub ir: Option<Decl>,
    #[serde(default)]
    pub ir_error: Option<String>,
    pub kind: String,
    pub module: String,
    pub name: String,
    #[serde(default, skip_serializing_if = "Vec::is_empty")]
    pub parents: Vec<String>,
    #[serde(default, skip_serializing_if = "std::ops::Not::not")]
    pub party: bool,
    #[serde(default)]
    pub provision: Option<Provision>,
    #[serde(default)]
    pub range: Option<(u64, u64)>,
    #[serde(default, skip_serializing_if = "std::ops::Not::not")]
    pub situation: bool,
    #[serde(default)]
    pub source: Option<String>,
    #[serde(default)]
    pub term: Option<Term>,
    #[serde(rename = "type")]
    pub type_: String,
}

#[derive(Debug, Clone, PartialEq, Eq, Serialize, Deserialize)]
pub struct Definition {
    pub name: String,
    #[serde(default)]
    pub part: bool,
    #[serde(default)]
    pub role: DefinitionRole,
}

#[derive(Debug, Clone, Copy, Default, PartialEq, Eq, Hash, Serialize, Deserialize)]
#[serde(rename_all = "camelCase")]
pub enum DefinitionRole {
    #[default]
    FillIn,
    Reading,
}

#[derive(Debug, Clone, PartialEq, Eq, Serialize, Deserialize)]
#[serde(rename_all = "camelCase")]
pub struct Evaluation {
    pub consulted: Vec<String>,
    pub needed: Vec<InputPath>,
    #[serde(default)]
    pub next: Vec<InputPath>,
    pub value: Value,
}

#[derive(Debug, Clone, PartialEq, Eq, Serialize, Deserialize)]
pub struct Export {
    #[serde(skip)]
    pub by_name: std::sync::OnceLock<std::collections::HashMap<String, usize>>,
    #[serde(default)]
    pub conflicts: Vec<Conflict>,
    #[serde(default)]
    pub decls: Vec<DeclExport>,
    #[serde(default)]
    pub instruments: Vec<Instrument>,
    #[serde(rename = "irVersion", default = "first_ir_version")]
    pub ir_version: u32,
    #[serde(default)]
    pub vectors: Vec<Vector>,
    #[serde(default)]
    pub views: Vec<View>,
}

impl Export {
    pub fn bills(&self) -> impl Iterator<Item = &View> {
        return self.views.iter().filter(|v| v.is_pending() && v.combines.is_empty());
    }

    pub fn decl(&self, name: &str) -> Option<&DeclExport> {
        let index = self.by_name.get_or_init(|| {
            let mut m = std::collections::HashMap::new();
            for (i, d) in self.decls.iter().enumerate() {
                m.entry(d.name.clone()).or_insert(i);
            }
            return m;
        });
        return index.get(name).map(|&i| &self.decls[i]);
    }

    pub fn from_json(s: &str) -> Result<Self, ExportError> {
        #[derive(Deserialize)]
        struct Version {
            #[serde(rename = "irVersion", default = "first_ir_version")]
            ir_version: u32,
        }

        let Version { ir_version } = serde_json::from_str(s)?;
        if ir_version > IR_VERSION {
            return Err(ExportError::Version {
                found: ir_version,
                supported: IR_VERSION,
            });
        }
        let mut de = serde_json::Deserializer::from_str(s);
        de.disable_recursion_limit();
        let out = Self::deserialize(&mut de)?;
        de.end()?;
        return Ok(out);
    }

    pub fn in_force(&self, date: &str) -> Option<&View> {
        return self
            .views
            .iter()
            .filter(|v| v.date.as_deref().is_some_and(|d| d <= date))
            .max_by(|a, b| a.date.cmp(&b.date));
    }

    pub fn index(&self) -> BTreeMap<&str, &DeclExport> {
        return self.decls.iter().map(|d| (d.name.as_str(), d)).collect();
    }

    pub fn outline(&self) -> Export {
        return Export {
            ir_version: self.ir_version,
            instruments: self.instruments.clone(),
            decls: Vec::new(),
            vectors: Vec::new(),
            views: self.views.iter().map(|v| View {
                decls: Vec::new(),
                vectors: Vec::new(),
                ..v.clone()
            }).collect(),
            by_name: Default::default(),
            conflicts: self.conflicts.clone(),
        };
    }

    pub fn view(&self, id: &str) -> Option<Export> {
        let view = self.views.iter().find(|v| v.id == id)?;
        let mut decls: BTreeMap<&str, DeclExport> =
            self
                .decls
                .iter()
                .filter(|d| !view.removed.contains(&d.name))
                .map(|d| (d.name.as_str(), d.clone()))
                .collect();
        for d in &view.decls {
            decls.insert(d.name.as_str(), d.clone());
        }
        let mut decls: Vec<DeclExport> = decls.into_values().collect();
        for d in &mut decls {
            if let Some(p) = &mut d.provision {
                if let Some(i) = view.instruments.iter().find(|i| i.law_id == p.instrument.law_id) {
                    p.instrument = i.clone();
                }
            }
        }
        return Some(Export {
            ir_version: self.ir_version,
            instruments: view.instruments.clone(),
            decls: decls,
            vectors: view.vectors.clone(),
            views: Vec::new(),
            by_name: Default::default(),
            conflicts: Vec::new(),
        });
    }

    pub fn with_bills(&self, bills: &[&str]) -> Selection<'_> {
        let mut want: Vec<&str> = bills.to_vec();
        want.sort_unstable();
        want.dedup();
        let same = |members: &[String]| {
            let mut have: Vec<&str> = members.iter().map(String::as_str).collect();
            have.sort_unstable();
            return have == want;
        };
        return match want.as_slice() {
            [] => Selection::Enacted,
            [one] => match self.bills().find(|v| v.id == *one) {
                Some(v) => Selection::View(v),
                None => Selection::NotBuilt,
            },
            _ => {
                if let Some(v) = self.views.iter().find(|v| same(&v.combines)) {
                    return Selection::View(v);
                }
                let clash =
                    self
                        .conflicts
                        .iter()
                        .filter(|c| c.members.iter().all(|m| want.contains(&m.as_str())))
                        .min_by_key(|c| c.members.len());
                match clash {
                    Some(c) => Selection::Conflict(c),
                    None => Selection::NotBuilt,
                }
            },
        };
    }
}

impl Default for Export {
    fn default() -> Self {
        return Export {
            ir_version: IR_VERSION,
            instruments: Vec::new(),
            decls: Vec::new(),
            vectors: Vec::new(),
            views: Vec::new(),
            by_name: Default::default(),
            conflicts: Vec::new(),
        };
    }
}

#[derive(Debug, thiserror::Error)]
pub enum ExportError {
    #[error("not a corpus export of this format: {0}")]
    Json(
        #[from]
        serde_json::Error,
    ),
    #[error("the corpus uses IR version {found}, but this program reads up to version {supported}; \
         it must be rebuilt against the hourei that wrote the corpus")]
    Version {
        found: u32,
        supported: u32,
    },
}

#[derive(Debug, Clone, PartialEq, Eq, Serialize, Deserialize)]
#[serde(rename_all = "camelCase")]
pub enum Expr {
    Add {
        left: Box<Expr>,
        right: Box<Expr>,
    },
    And {
        left: Box<Expr>,
        right: Box<Expr>,
    },
    App {
        #[serde(rename = "fn")]
        fn_: Box<Expr>,
        args: Vec<Expr>,
    },
    BoolLit {
        value: bool,
    },
    Call {
        #[serde(rename = "fn")]
        fn_: String,
        args: Vec<Expr>,
    },
    Cases {
        targets: Vec<Expr>,
        arms: Vec<(Vec<Pattern>, Expr)>,
    },
    Cons {
        head: Box<Expr>,
        tail: Box<Expr>,
    },
    Ctor {
        ty: String,
        name: String,
        #[serde(default)]
        args: Vec<Expr>,
    },
    Date {
        year: u64,
        month: u64,
        day: u64,
    },
    Div {
        left: Box<Expr>,
        right: Box<Expr>,
    },
    Eq {
        left: Box<Expr>,
        right: Box<Expr>,
    },
    Exists {
        var: String,
        over: Box<Expr>,
        body: Box<Expr>,
    },
    Filter {
        var: String,
        over: Box<Expr>,
        body: Box<Expr>,
    },
    Fold {
        acc: String,
        var: String,
        init: Box<Expr>,
        over: Box<Expr>,
        body: Box<Expr>,
    },
    Forall {
        var: String,
        over: Box<Expr>,
        body: Box<Expr>,
    },
    Iff {
        left: Box<Expr>,
        right: Box<Expr>,
    },
    Implies {
        premise: Box<Expr>,
        conclusion: Box<Expr>,
    },
    IntLit {
        value: Int,
    },
    Ite {
        condition: Box<Expr>,
        #[serde(rename = "thenBranch")]
        then_branch: Box<Expr>,
        #[serde(rename = "elseBranch")]
        else_branch: Box<Expr>,
    },
    Lam {
        params: Vec<String>,
        body: Box<Expr>,
    },
    Le {
        left: Box<Expr>,
        right: Box<Expr>,
    },
    List {
        elems: Vec<Expr>,
    },
    Lt {
        left: Box<Expr>,
        right: Box<Expr>,
    },
    Map {
        var: String,
        over: Box<Expr>,
        body: Box<Expr>,
    },
    Max {
        left: Box<Expr>,
        right: Box<Expr>,
    },
    Min {
        left: Box<Expr>,
        right: Box<Expr>,
    },
    Mod {
        left: Box<Expr>,
        right: Box<Expr>,
    },
    Mul {
        left: Box<Expr>,
        right: Box<Expr>,
    },
    NatLit {
        value: Nat,
    },
    Neg {
        operand: Box<Expr>,
    },
    None,
    Not {
        operand: Box<Expr>,
    },
    OptionBind {
        var: String,
        value: Box<Expr>,
        body: Box<Expr>,
    },
    Or {
        left: Box<Expr>,
        right: Box<Expr>,
    },
    Pow {
        base: Box<Expr>,
        exponent: Box<Expr>,
    },
    Proj {
        target: Box<Expr>,
        field: String,
    },
    RatLit {
        numerator: Int,
        denominator: Nat,
    },
    Record {
        ty: String,
        fields: Vec<(String, Expr)>,
    },
    Some {
        value: Box<Expr>,
    },
    Sub {
        left: Box<Expr>,
        right: Box<Expr>,
    },
    Var {
        name: String,
    },
}

//# genemichaels-norm-skip
#[derive(Debug, Clone, PartialEq, Eq, Hash, PartialOrd, Ord, Serialize, Deserialize)]
#[serde(rename_all = "camelCase")]
pub struct Fact {
    pub owner: String,
    pub field: String,
}

impl std::fmt::Display for Fact {
    fn fmt(&self, f: &mut std::fmt::Formatter<'_>) -> std::fmt::Result {
        write!(f, "{}.{}", self.owner, self.field)
    }
}

#[derive(Debug, Clone, PartialEq, Eq, Serialize, Deserialize)]
#[serde(rename_all = "camelCase")]
pub struct FactQuestion {
    pub arg_names: Vec<Option<String>>,
    pub args: Vec<(AppArg, Option<String>)>,
    pub field: FormField,
    pub records: Vec<String>,
}

#[derive(Debug, Clone, PartialEq, Eq, Serialize, Deserialize)]
pub struct FailedTest {
    pub reason: String,
    pub source: String,
}

#[derive(Debug, Clone, PartialEq, Eq, Serialize, Deserialize)]
pub struct Field {
    #[serde(default, skip_serializing_if = "Vec::is_empty")]
    pub args: Vec<String>,
    #[serde(default)]
    pub doc: Option<String>,
    pub name: String,
    pub ty: Ty,
}

#[derive(Debug, Clone, PartialEq, Eq, Serialize, Deserialize)]
#[serde(rename_all = "camelCase")]
pub enum FieldKind {
    Bool,
    Date,
    Enum {
        ty: String,
        #[serde(default, skip_serializing_if = "Vec::is_empty")]
        args: Vec<Ty>,
        ctors: Vec<Ctor>,
    },
    Int,
    List {
        elem: Box<FormField>,
    },
    Nat,
    Option {
        inner: Box<FormField>,
    },
    Rat,
    Record {
        ty: String,
        fields: Vec<FormField>,
        #[serde(default, skip_serializing_if = "std::ops::Not::not")]
        party: bool,
        #[serde(default, skip_serializing_if = "Option::is_none")]
        term: Option<Term>,
    },
    Ref {
        kind: String,
        #[serde(default, skip_serializing_if = "std::ops::Not::not")]
        party: bool,
    },
}

#[derive(Debug, Clone, PartialEq, Eq, Serialize, Deserialize)]
#[serde(rename_all = "camelCase")]
pub struct FieldTerm {
    pub decl: String,
    #[serde(default, skip_serializing_if = "std::ops::Not::not")]
    pub direct: bool,
    #[serde(default)]
    pub provision: Option<Provision>,
    pub term: Term,
}

fn first_ir_version() -> u32 {
    return 1;
}

#[derive(Debug, Clone, PartialEq, Eq, Serialize, Deserialize)]
#[serde(rename_all = "camelCase")]
pub struct FormField {
    #[serde(default, skip_serializing_if = "std::ops::Not::not")]
    pub aspect: bool,
    #[serde(default)]
    pub doc: Option<String>,
    #[serde(default, skip_serializing_if = "Option::is_none")]
    pub fact: Option<Fact>,
    pub kind: FieldKind,
    pub name: String,
    #[serde(default, skip_serializing_if = "Vec::is_empty")]
    pub terms: Vec<FieldTerm>,
}

//# genemichaels-norm-skip
#[derive(Debug, Clone, PartialEq, Eq, Hash, PartialOrd, Ord, Default)]
pub struct InputPath(pub Vec<PathSeg>);

impl InputPath {
    pub fn child(&self, seg: PathSeg) -> Self {
        let mut v = self.0.clone();
        v.push(seg);
        return InputPath(v);
    }

    pub fn root(param: &str) -> Self {
        return InputPath(vec![PathSeg::Field(param.to_string())]);
    }

    pub fn starts_with(&self, prefix: &InputPath) -> bool {
        return self.0.len() >= prefix.0.len() && self.0[..prefix.0.len()] == prefix.0[..];
    }
}

impl Serialize for InputPath {
    fn serialize<S: serde::Serializer>(&self, s: S) -> std::result::Result<S::Ok, S::Error> {
        return s.collect_str(self);
    }
}

impl std::fmt::Display for InputPath {
    fn fmt(&self, f: &mut std::fmt::Formatter<'_>) -> std::fmt::Result {
        for (i, seg) in self.0.iter().enumerate() {
            match seg {
                PathSeg::Field(s) => {
                    if i > 0 {
                        f.write_str(".")?;
                    }
                    f.write_str(s)?;
                },
                PathSeg::Index(n) => write!(f, "[{n}]")?,
                PathSeg::Some => f.write_str("?")?,
                PathSeg::App(args) => {
                    let args: Vec<String> = args.iter().map(ToString::to_string).collect();
                    write!(f, "({})", args.join(","))?
                },
            }
        }
        return Ok(());
    }
}

impl std::str::FromStr for InputPath {
    type Err = String;

    fn from_str(s: &str) -> std::result::Result<Self, String> {
        let mut segs = Vec::new();
        let mut parts = Vec::new();
        let (mut depth, mut quoted, mut escaped, mut start) = (0i32, false, false, 0usize);
        for (i, c) in s.char_indices() {
            if quoted {
                match (escaped, c) {
                    (true, _) => escaped = false,
                    (false, '\\') => escaped = true,
                    (false, '"') => quoted = false,
                    _ => { },
                }
                continue;
            }
            match c {
                '"' => quoted = true,
                '(' => depth += 1,
                ')' => depth -= 1,
                '.' if depth == 0 => {
                    parts.push(&s[start .. i]);
                    start = i + 1;
                },
                _ => { },
            }
        }
        parts.push(&s[start..]);
        for part in parts {
            let mut rest = part;
            let cut = rest.find(['[', '?', '(']).unwrap_or(rest.len());
            if cut > 0 {
                segs.push(PathSeg::Field(rest[..cut].to_string()));
            } else if part.is_empty() {
                return Err(format!("empty segment in {s:?}"));
            }
            rest = &rest[cut..];
            while !rest.is_empty() {
                if let Some(r) = rest.strip_prefix('?') {
                    segs.push(PathSeg::Some);
                    rest = r;
                } else if let Some(r) = rest.strip_prefix('(') {
                    let (mut depth, mut quoted, mut escaped, mut start, mut end) =
                        (0i32, false, false, 0usize, None);
                    let mut args = Vec::new();
                    for (i, c) in r.char_indices() {
                        if quoted {
                            match (escaped, c) {
                                (true, _) => escaped = false,
                                (false, '\\') => escaped = true,
                                (false, '"') => quoted = false,
                                _ => { },
                            }
                            continue;
                        }
                        match c {
                            '"' => quoted = true,
                            '{' | '[' => depth += 1,
                            '}' | ']' => depth -= 1,
                            ',' | ')' if depth == 0 => {
                                let a = &r[start .. i];
                                if !a.is_empty() {
                                    args.push(match a.parse::<u64>() {
                                        Ok(id) => AppArg::Ref(id),
                                        Err(_) => AppArg::Value(a.to_string()),
                                    });
                                }
                                start = i + 1;
                                if c == ')' {
                                    end = Some(i);
                                    break;
                                }
                            },
                            _ => { },
                        }
                    }
                    let end = end.ok_or_else(|| format!("unclosed ( in {s:?}"))?;
                    segs.push(PathSeg::App(args));
                    rest = &r[end + 1..];
                } else if let Some(r) = rest.strip_prefix('[') {
                    let end = r.find(']').ok_or_else(|| format!("unclosed [ in {s:?}"))?;
                    let n: usize = r[..end].parse().map_err(|e| format!("{e} in {s:?}"))?;
                    segs.push(PathSeg::Index(n));
                    rest = &r[end + 1..];
                } else {
                    return Err(format!("unexpected {rest:?} in {s:?}"));
                }
            }
        }
        return Ok(InputPath(segs));
    }
}

impl<'de> Deserialize<'de> for InputPath {
    fn deserialize<D: serde::Deserializer<'de>>(d: D) -> std::result::Result<Self, D::Error> {
        let s = String::deserialize(d)?;
        return s.parse().map_err(serde::de::Error::custom);
    }
}

#[derive(Debug, Clone, PartialEq, Eq, Hash, Serialize, Deserialize)]
#[serde(rename_all = "camelCase")]
pub struct Instrument {
    pub kind: SourceKind,
    pub law_id: String,
    pub revision_id: String,
    #[serde(default)]
    pub title: String,
}

pub fn is_leap_year(year: u64) -> bool {
    return year.is_multiple_of(4) && (!year.is_multiple_of(100) || year.is_multiple_of(400));
}

#[derive(Debug, Clone, PartialEq, Eq, Serialize, Deserialize)]
pub struct Param {
    pub name: String,
    pub ty: Ty,
}

//# genemichaels-norm-skip
#[derive(Debug, Clone, PartialEq, Eq, Hash, PartialOrd, Ord, Serialize, Deserialize)]
#[serde(rename_all = "camelCase")]
pub enum PathSeg {
    App(Vec<AppArg>),
    Field(String),
    Index(usize),
    Some,
}

#[derive(Debug, Clone, PartialEq, Eq, Serialize, Deserialize)]
#[serde(rename_all = "camelCase")]
pub enum Pattern {
    Alias {
        name: String,
        pattern: Box<Pattern>,
    },
    Any,
    Bind {
        name: String,
    },
    Ctor {
        name: String,
        fields: Vec<Pattern>,
    },
    Int {
        value: Int,
    },
    Nat {
        value: Nat,
    },
    Rat {
        numerator: Int,
        denominator: Nat,
    },
}

#[derive(Debug, Clone, Copy, PartialEq, Eq)]
pub enum Period {
    Days(u128),
    Months(u64),
    Weeks(u128),
    Years(u64),
}

impl Period {
    pub fn end_from(self, first: Date) -> Date {
        let by_months = |n: u64| {
            let target = first.add_months(n);
            return if first.day <= days_in_month(target.year, target.month) {
                target.sub_days(1)
            } else {
                target
            };
        };
        return match self {
            Period::Days(n) => first.add_days(n).sub_days(1),
            Period::Weeks(n) => first.add_days(7 * n).sub_days(1),
            Period::Months(n) => by_months(n),
            Period::Years(n) => by_months(12 * n),
        };
    }

    pub fn last_day(self, event: Date) -> Date {
        return self.end_from(event.add_days(1));
    }
}

#[derive(Debug, Clone, PartialEq, Eq, Hash, Serialize, Deserialize)]
pub struct Provision {
    pub article: String,
    pub instrument: Instrument,
    #[serde(default)]
    pub item: Option<String>,
    #[serde(default)]
    pub paragraph: Option<u64>,
    #[serde(default)]
    pub subitems: Vec<String>,
}

impl Provision {
    pub fn path(&self) -> String {
        let mut s = self.article.clone();
        for n in self
            .paragraph
            .iter()
            .map(|p| p.to_string())
            .chain(self.item.iter().cloned())
            .chain(self.subitems.iter().cloned()) {
            s.push('/');
            s.push_str(&n);
        }
        return s;
    }
}

#[derive(Debug, Clone, PartialEq, Eq, Serialize, Deserialize)]
#[serde(rename_all = "camelCase")]
pub enum RelParam {
    Entity {
        name: String,
        kind: String,
        party: bool,
    },
    Situation {
        name: String,
        ty: String,
    },
    Value {
        field: Box<FormField>,
    },
}

#[derive(Debug, Clone, Copy, PartialEq, Eq)]
pub enum Selection<'a> {
    Conflict(&'a Conflict),
    Enacted,
    NotBuilt,
    View(&'a View),
}

#[derive(Debug, Clone, Copy, PartialEq, Eq, Hash, Serialize, Deserialize)]
#[serde(rename_all = "camelCase")]
pub enum SourceKind {
    Act,
    AdminGuidance,
    CabinetOrder,
    CaseLaw,
    Constitution,
    LocalOrdinance,
    Ordinance,
    PublicNotice,
    Rule,
}

#[derive(Debug, Clone, PartialEq, Eq, Serialize, Deserialize)]
pub struct TableRow {
    pub args: Vec<AppArg>,
    pub value: Value,
}

#[derive(Debug, Clone, PartialEq, Eq, Serialize, Deserialize)]
pub struct Term {
    #[serde(default, skip_serializing_if = "Option::is_none")]
    pub actor: Option<String>,
    #[serde(default, skip_serializing_if = "Option::is_none")]
    pub context: Option<String>,
    #[serde(default, skip_serializing_if = "Option::is_none")]
    pub paraphrase: Option<String>,
    pub source: String,
    pub status: TermStatus,
    #[serde(default)]
    pub translations: Vec<(String, String)>,
}

#[derive(Debug, Clone, Copy, PartialEq, Eq, Hash, Serialize, Deserialize)]
#[serde(rename_all = "camelCase")]
pub enum TermStatus {
    Defined,
    Delegated,
    External,
    OpenTextured,
}

#[derive(Debug, Clone, PartialEq, Eq, Serialize, Deserialize)]
#[serde(rename_all = "camelCase")]
pub enum Ty {
    Bool,
    Date,
    Fn {
        params: Vec<Ty>,
        ret: Box<Ty>,
    },
    Int,
    List {
        elem: Box<Ty>,
    },
    Named {
        name: String,
        #[serde(default)]
        args: Vec<Ty>,
    },
    Nat,
    Option {
        elem: Box<Ty>,
    },
    Prop,
    Rat,
    Var {
        name: String,
    },
}

impl Ty {
    pub fn subst(&self, params: &[String], args: &[Ty]) -> Ty {
        return match self {
            Ty::Var { name } => params
                .iter()
                .position(|p| p == name)
                .and_then(|i| args.get(i))
                .cloned()
                .unwrap_or_else(|| self.clone()),
            Ty::Option { elem } => Ty::Option { elem: Box::new(elem.subst(params, args)) },
            Ty::List { elem } => Ty::List { elem: Box::new(elem.subst(params, args)) },
            Ty::Named { name, args: inner } => Ty::Named {
                name: name.clone(),
                args: inner.iter().map(|t| t.subst(params, args)).collect(),
            },
            Ty::Fn { params: ps, ret } => Ty::Fn {
                params: ps.iter().map(|t| t.subst(params, args)).collect(),
                ret: Box::new(ret.subst(params, args)),
            },
            _ => self.clone(),
        };
    }
}

#[derive(Debug, Clone, PartialEq, Eq, Serialize, Deserialize)]
#[serde(rename_all = "camelCase")]
pub enum Value {
    Bool(bool),
    Ctor {
        ty: String,
        name: String,
        #[serde(default)]
        args: Vec<Value>,
    },
    Date(Date),
    Int(Int),
    List(Vec<Value>),
    Nat(Nat),
    None,
    Rat(Rat),
    Record {
        ty: String,
        fields: BTreeMap<String, Value>,
    },
    Some(Box<Value>),
    Table {
        rows: Vec<TableRow>,
    },
    Unknown,
}

#[derive(Debug, Clone, PartialEq, Eq, Serialize, Deserialize)]
pub struct Vector {
    pub args: Vec<Expr>,
    pub expected: Expr,
    #[serde(rename = "fn")]
    pub fn_: String,
    #[serde(default)]
    pub source: String,
}

#[derive(Debug, Clone, PartialEq, Eq, Serialize, Deserialize)]
pub struct View {
    #[serde(default)]
    pub combines: Vec<String>,
    #[serde(default)]
    pub date: Option<String>,
    #[serde(default)]
    pub decls: Vec<DeclExport>,
    #[serde(default)]
    pub failed: Vec<FailedTest>,
    pub id: String,
    #[serde(default)]
    pub instruments: Vec<Instrument>,
    #[serde(default)]
    pub members: Vec<String>,
    #[serde(default)]
    pub removed: Vec<String>,
    pub source: String,
    pub title: String,
    #[serde(default)]
    pub vectors: Vec<Vector>,
}

impl View {
    pub fn is_pending(&self) -> bool {
        return self.date.is_none();
    }
}
