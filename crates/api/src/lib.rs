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

    #[test]
    fn shared_values_load_once_and_write_in_place() {
        let one = r#"{"natLit":{"value":"1"}}"#;
        let pair = format!(r#"{{"list":{{"elems":[{one},{{"ref":0}}]}}}}"#);
        let json =
            format!(
                r#"{{"irVersion":{IR_VERSION},"values":[{one},{pair}],"vectors":[{{"fn":"f","args":[{{"ref":1}},{{"ref":1}}],"expected":{{"ref":0}}}}]}}"#
            );
        let export = Export::from_json(&json).unwrap();
        let v = &export.vectors[0];
        let (Expr::Shared(a), Expr::Shared(b)) = (&v.args[0], &v.args[1]) else {
            panic!("arguments are not shared: {v:?}");
        };
        assert!(std::sync::Arc::ptr_eq(a, b));
        let inline: Expr = serde_json::from_str(&format!(r#"{{"list":{{"elems":[{one},{one}]}}}}"#)).unwrap();
        assert_eq!(v.args[0], inline);
        assert_eq!(serde_json::to_value(&v.args[0]).unwrap(), serde_json::to_value(&inline).unwrap());
        assert!(export.values.is_empty());
        let mut page = export.vectors.clone();
        let values = hash_cons_values(page.iter_mut().flat_map(Vector::exprs_mut));
        assert_eq!(serde_json::to_value(&values).unwrap(), serde_json::to_value([&inline]).unwrap());
        assert_eq!(serde_json::to_value(&page[0]).unwrap(), serde_json::json!({
            "fn": "f",
            "args":[{
                "ref": 0
            }, {
                "ref": 0
            }],
            "expected": {
                "natLit": {
                    "value": "1"
                }
            },
            "source": ""
        }));
        resolve_values(values, page.iter_mut().flat_map(Vector::exprs_mut)).unwrap();
        assert_eq!(page, export.vectors);
        let field = r#"{"proj":{"field":"a field long enough to share","target":{"var":{"name":"w"}}}}"#;
        let mut body: Expr =
            serde_json::from_str(
                &format!(r#"{{"and":{{"left":{field},"right":{{"not":{{"operand":{field}}}}}}}}}"#),
            ).unwrap();
        let tree = body.clone();
        let values = hash_cons_values([&mut body]);
        assert_eq!(
            serde_json::to_value(&values).unwrap(),
            serde_json::from_str::<serde_json::Value>(&format!("[{field}]")).unwrap()
        );
        assert_eq!(serde_json::to_value(&body).unwrap(), serde_json::json!({
            "and": {
                "left": {
                    "ref": 0
                },
                "right": {
                    "not": {
                        "operand": {
                            "ref": 0
                        }
                    }
                }
            }
        }));
        resolve_values(values, [&mut body]).unwrap();
        assert_eq!(body, tree);
        let forward = format!(r#"{{"irVersion":{IR_VERSION},"values":[{{"ref":0}}]}}"#);
        assert!(matches!(Export::from_json(&forward), Err(ExportError::Ref(0))));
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
    std::collections::{
        BTreeMap,
        BTreeSet,
    },
};

pub const IR_VERSION: u32 = 5;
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
    pub defaulted: Vec<String>,
    #[serde(default)]
    pub defines: Vec<Definition>,
    #[serde(default)]
    pub deps: Vec<String>,
    #[serde(default)]
    pub doc: Option<String>,
    #[serde(default, skip_serializing_if = "std::ops::Not::not")]
    pub entity: bool,
    #[serde(default, skip_serializing_if = "std::ops::Not::not")]
    pub invariant: bool,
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

impl DeclExport {
    pub fn body_mut(&mut self) -> Option<&mut Expr> {
        return match &mut self.ir {
            Some(Decl::Function { body, .. }) => Some(body),
            _ => None,
        };
    }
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
    #[serde(default, skip_serializing)]
    pub values: Vec<Expr>,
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
        let mut out = Self::deserialize(&mut de)?;
        de.end()?;
        let values = std::mem::take(&mut out.values);
        let bodies = out.decls.iter_mut().filter_map(DeclExport::body_mut);
        let vectors = out.vectors.iter_mut().flat_map(Vector::exprs_mut);
        let views = out.views.iter_mut().flat_map(|v| {
            return v
                .decls
                .iter_mut()
                .filter_map(DeclExport::body_mut)
                .chain(v.vectors.iter_mut().flat_map(Vector::exprs_mut));
        });
        resolve_values(values, bodies.chain(vectors).chain(views))?;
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
            values: Vec::new(),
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
            values: Vec::new(),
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
            values: Vec::new(),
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
    #[error("a value refers to shared value {0}, which is not before it in the export")]
    Ref(usize),
    #[error("the corpus uses IR version {found}, but this program reads up to version {supported}; \
         it must be rebuilt against the hourei that wrote the corpus")]
    Version {
        found: u32,
        supported: u32,
    },
}

#[derive(Debug, Clone, Serialize, Deserialize)]
#[serde(rename_all = "camelCase", remote = "Self")]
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
    Ref(usize),
    #[serde(skip)]
    Shared(std::sync::Arc<Expr>),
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

impl Expr {
    pub fn children(&self) -> Vec<&Expr> {
        return match self {
            Expr::Var { .. } |
            Expr::BoolLit { .. } |
            Expr::NatLit { .. } |
            Expr::IntLit { .. } |
            Expr::RatLit { .. } |
            Expr::Date { .. } |
            Expr::None |
            Expr::Ref(_) |
            Expr::Shared(_) => vec![
            ],
            Expr::Proj { target, .. } => vec![&**target],
            Expr::Not { operand } | Expr::Neg { operand } => vec![&**operand],
            Expr::Some { value } => vec![&**value],
            Expr::Ite { condition, then_branch, else_branch } => {
                vec![&**condition, &**then_branch, &**else_branch]
            },
            Expr::Add { left, right } |
            Expr::And { left, right } |
            Expr::Div { left, right } |
            Expr::Eq { left, right } |
            Expr::Iff { left, right } |
            Expr::Le { left, right } |
            Expr::Lt { left, right } |
            Expr::Max { left, right } |
            Expr::Min { left, right } |
            Expr::Mod { left, right } |
            Expr::Mul { left, right } |
            Expr::Or { left, right } |
            Expr::Sub { left, right } => vec![
                &**left,
                &**right,
            ],
            Expr::Implies { premise, conclusion } => vec![&**premise, &**conclusion],
            Expr::Pow { base, exponent } => vec![&**base, &**exponent],
            Expr::Cons { head, tail } => vec![&**head, &**tail],
            Expr::Exists { over, body, .. } |
            Expr::Forall { over, body, .. } |
            Expr::Map { over, body, .. } |
            Expr::Filter { over, body, .. } => vec![
                &**over,
                &**body,
            ],
            Expr::Fold { init, over, body, .. } => vec![&**init, &**over, &**body],
            Expr::OptionBind { value, body, .. } => vec![&**value, &**body],
            Expr::Lam { body, .. } => vec![&**body],
            Expr::Call { args, .. } | Expr::Ctor { args, .. } => args.iter().collect(),
            Expr::List { elems } => elems.iter().collect(),
            Expr::App { fn_, args } => std::iter::once(&**fn_).chain(args.iter()).collect(),
            Expr::Cases { targets, arms } => targets.iter().chain(arms.iter().map(|(_, e)| e)).collect(),
            Expr::Record { fields, .. } => fields.iter().map(|(_, e)| e).collect(),
        };
    }

    pub fn children_mut(&mut self) -> Vec<&mut Expr> {
        return match self {
            Expr::Var { .. } |
            Expr::BoolLit { .. } |
            Expr::NatLit { .. } |
            Expr::IntLit { .. } |
            Expr::RatLit { .. } |
            Expr::Date { .. } |
            Expr::None |
            Expr::Ref(_) |
            Expr::Shared(_) => vec![
            ],
            Expr::Proj { target, .. } => vec![&mut **target],
            Expr::Not { operand } | Expr::Neg { operand } => vec![&mut **operand],
            Expr::Some { value } => vec![&mut **value],
            Expr::Ite { condition, then_branch, else_branch } => {
                vec![&mut **condition, &mut **then_branch, &mut **else_branch]
            },
            Expr::Add { left, right } |
            Expr::And { left, right } |
            Expr::Div { left, right } |
            Expr::Eq { left, right } |
            Expr::Iff { left, right } |
            Expr::Le { left, right } |
            Expr::Lt { left, right } |
            Expr::Max { left, right } |
            Expr::Min { left, right } |
            Expr::Mod { left, right } |
            Expr::Mul { left, right } |
            Expr::Or { left, right } |
            Expr::Sub { left, right } => vec![
                &mut **left,
                &mut **right,
            ],
            Expr::Implies { premise, conclusion } => vec![&mut **premise, &mut **conclusion],
            Expr::Pow { base, exponent } => vec![&mut **base, &mut **exponent],
            Expr::Cons { head, tail } => vec![&mut **head, &mut **tail],
            Expr::Exists { over, body, .. } |
            Expr::Forall { over, body, .. } |
            Expr::Map { over, body, .. } |
            Expr::Filter { over, body, .. } => vec![
                &mut **over,
                &mut **body,
            ],
            Expr::Fold { init, over, body, .. } => vec![&mut **init, &mut **over, &mut **body],
            Expr::OptionBind { value, body, .. } => vec![&mut **value, &mut **body],
            Expr::Lam { body, .. } => vec![&mut **body],
            Expr::Call { args, .. } | Expr::Ctor { args, .. } => args.iter_mut().collect(),
            Expr::List { elems } => elems.iter_mut().collect(),
            Expr::App { fn_, args } => std::iter::once(&mut **fn_).chain(args.iter_mut()).collect(),
            Expr::Cases { targets, arms } => targets.iter_mut().chain(arms.iter_mut().map(|(_, e)| e)).collect(),
            Expr::Record { fields, .. } => fields.iter_mut().map(|(_, e)| e).collect(),
        };
    }

    fn same_children(&self, other: &Expr) -> bool {
        let (a, b) = (self.children(), other.children());
        return a.len() == b.len() && a.iter().zip(b).all(|(x, y)| *x == y);
    }

    fn share(&mut self, values: &[std::sync::Arc<Expr>]) -> Result<(), ExportError> {
        let mut pending = vec![self];
        while let Some(e) = pending.pop() {
            if let Expr::Ref(n) = *e {
                *e = Expr::Shared(values.get(n).ok_or(ExportError::Ref(n))?.clone());
                continue;
            }
            pending.extend(e.children_mut());
        }
        return Ok(());
    }

    pub fn unshared(&self) -> &Expr {
        let mut e = self;
        while let Expr::Shared(inner) = e {
            e = inner;
        }
        return e;
    }
}

impl Eq for Expr { }

impl PartialEq for Expr {
    fn eq(&self, other: &Expr) -> bool {
        return match (self, other) {
            (Expr::Shared(a), Expr::Shared(b)) if std::sync::Arc::ptr_eq(a, b) => true,
            (Expr::Shared(a), b) => **a == *b,
            (a, Expr::Shared(b)) => *a == **b,
            (Expr::Var { name: a }, Expr::Var { name: b }) => a == b,
            (Expr::BoolLit { value: a }, Expr::BoolLit { value: b }) => a == b,
            (Expr::NatLit { value: a }, Expr::NatLit { value: b }) => a == b,
            (Expr::IntLit { value: a }, Expr::IntLit { value: b }) => a == b,
            (Expr::RatLit { numerator: n, denominator: d }, Expr::RatLit { numerator: m, denominator: e }) => n ==
                m &&
                d == e,
            (Expr::Date { year: y, month: m, day: d }, Expr::Date { year: z, month: n, day: e }) => y == z &&
                m == n &&
                d == e,
            (Expr::None, Expr::None) => true,
            (Expr::Ref(a), Expr::Ref(b)) => a == b,
            (Expr::Proj { target: a, field: f }, Expr::Proj { target: b, field: g }) => f == g && a == b,
            (Expr::Call { fn_: f, args: a }, Expr::Call { fn_: g, args: b }) => f == g && a == b,
            (Expr::Ctor { ty: t, name: n, args: a }, Expr::Ctor { ty: u, name: m, args: b }) => {
                t == u && n == m && a == b
            },
            (Expr::Record { ty: t, fields: a }, Expr::Record { ty: u, fields: b }) => t == u && a == b,
            (Expr::Lam { params: p, body: a }, Expr::Lam { params: q, body: b }) => p == q && a == b,
            (Expr::Cases { targets: t, arms: a }, Expr::Cases { targets: u, arms: b }) => t == u && a == b,
            (Expr::Exists { var: v, .. }, Expr::Exists { var: w, .. }) |
            (Expr::Forall { var: v, .. }, Expr::Forall { var: w, .. }) |
            (Expr::Map { var: v, .. }, Expr::Map { var: w, .. }) |
            (Expr::Filter { var: v, .. }, Expr::Filter { var: w, .. }) |
            (Expr::OptionBind { var: v, .. }, Expr::OptionBind { var: w, .. }) => {
                v == w && self.same_children(other)
            },
            (Expr::Fold { acc: a, var: v, .. }, Expr::Fold { acc: b, var: w, .. }) => {
                a == b && v == w && self.same_children(other)
            },
            (a, b) => std::mem::discriminant(a) == std::mem::discriminant(b) && a.same_children(b),
        };
    }
}

impl Serialize for Expr {
    fn serialize<S: serde::Serializer>(&self, s: S) -> Result<S::Ok, S::Error> {
        return match self {
            Expr::Shared(e) => Serialize::serialize(&**e, s),
            e => Expr::serialize(e, s),
        };
    }
}

impl<'de> Deserialize<'de> for Expr {
    fn deserialize<D: serde::Deserializer<'de>>(d: D) -> Result<Self, D::Error> {
        return Expr::deserialize(d);
    }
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
        #[serde(default, skip_serializing_if = "Option::is_none")]
        term: Option<Term>,
    },
    Ref {
        kind: String,
        #[serde(default, skip_serializing_if = "std::ops::Not::not")]
        party: bool,
    },
    Sum {
        left: Box<FormField>,
        right: Box<FormField>,
    },
    Table {
        args: Vec<FormField>,
        value: Box<FormField>,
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
    #[serde(default)]
    pub doc: Option<String>,
    #[serde(default, skip_serializing_if = "Option::is_none")]
    pub fact: Option<Fact>,
    pub kind: FieldKind,
    pub name: String,
    #[serde(default, skip_serializing_if = "Vec::is_empty")]
    pub terms: Vec<FieldTerm>,
}

pub fn hash_cons_values<'e>(exprs: impl IntoIterator<Item = &'e mut Expr>) -> Vec<Expr> {
    enum Work {
        Enter(Expr),
        Exit(Expr, usize),
        Shared(std::sync::Arc<Expr>),
    }

    let mut roots: Vec<&mut Expr> = exprs.into_iter().collect();
    let mut ids: std::collections::HashMap<String, usize> = std::collections::HashMap::new();
    let mut by_arc: std::collections::HashMap<*const Expr, usize> = std::collections::HashMap::new();
    let mut kept = Vec::new();
    let mut shells: Vec<(Expr, Vec<usize>)> = Vec::new();
    let mut uses: Vec<usize> = Vec::new();
    let mut sizes: Vec<usize> = Vec::new();
    let mut root_ids = Vec::with_capacity(roots.len());
    for root in &mut roots {
        let mut done: Vec<usize> = Vec::new();
        let mut work = vec![Work::Enter(std::mem::replace(&mut **root, Expr::None))];
        while let Some(w) = work.pop() {
            match w {
                Work::Enter(Expr::Shared(a)) => match by_arc.get(&std::sync::Arc::as_ptr(&a)) {
                    Some(&id) => done.push(id),
                    None => {
                        let inner = (*a).clone();
                        work.push(Work::Shared(a));
                        work.push(Work::Enter(inner));
                    },
                },
                Work::Enter(mut e) => {
                    let kids: Vec<Expr> =
                        e.children_mut().into_iter().map(|c| std::mem::replace(c, Expr::None)).collect();
                    work.push(Work::Exit(e, kids.len()));
                    work.extend(kids.into_iter().rev().map(Work::Enter));
                },
                Work::Exit(mut e, n) => {
                    let kids = done.split_off(done.len() - n);
                    let mut size = 0;
                    for (c, &k) in e.children_mut().into_iter().zip(&kids) {
                        *c = Expr::Ref(k);
                        size += sizes[k];
                    }
                    let key = serde_json::to_string(&e).expect("IR serializes");
                    let id = match ids.get(&key) {
                        Some(&id) => id,
                        None => {
                            for &k in &kids {
                                uses[k] += 1;
                            }
                            let id = shells.len();
                            sizes.push(size + key.len());
                            uses.push(0);
                            shells.push((e, kids));
                            ids.insert(key, id);
                            id
                        },
                    };
                    done.push(id);
                },
                Work::Shared(a) => {
                    by_arc.insert(std::sync::Arc::as_ptr(&a), *done.last().expect("a shared value was interned"));
                    kept.push(a);
                },
            }
        }
        let id = done.pop().expect("a root was interned");
        uses[id] += 1;
        root_ids.push(id);
    }
    let mut values = Vec::new();
    let mut table: Vec<Option<usize>> = vec![
        None;
        shells.len()
    ];
    let mut built: Vec<Option<Expr>> = (0 .. shells.len()).map(|_| None).collect();
    let take = |k: usize, table: &[Option<usize>], built: &mut [Option<Expr>]| {
        return match table[k] {
            Some(n) => Expr::Ref(n),
            None if uses[k] == 1 => built[k].take().expect("a value is used once"),
            None => built[k].clone().expect("a value is built before its users"),
        };
    };
    for (id, (mut e, kids)) in shells.into_iter().enumerate() {
        for (c, k) in e.children_mut().into_iter().zip(kids) {
            *c = take(k, &table, &mut built);
        }
        if uses[id] > 1 && sizes[id] >= 48 {
            table[id] = Some(values.len());
            values.push(e);
        } else {
            built[id] = Some(e);
        }
    }
    for (root, id) in roots.into_iter().zip(root_ids) {
        *root = take(id, &table, &mut built);
    }
    return values;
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

pub fn resolve_values<
    'e,
>(values: Vec<Expr>, exprs: impl IntoIterator<Item = &'e mut Expr>) -> Result<(), ExportError> {
    let mut shared = Vec::with_capacity(values.len());
    for mut v in values {
        v.share(&shared)?;
        shared.push(std::sync::Arc::new(v));
    }
    for e in exprs {
        e.share(&shared)?;
    }
    return Ok(());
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
    #[serde(default, skip_serializing_if = "Vec::is_empty")]
    pub spans: Vec<String>,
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

pub fn undecided_read<
    'b,
>(index: &BTreeMap<&str, &DeclExport>, body: &'b Expr) -> Option<Option<(String, Vec<String>)>> {
    let mut bound: BTreeSet<&str> = BTreeSet::new();
    let mut reads: BTreeSet<(String, Vec<String>)> = BTreeSet::new();
    let mut pending = vec![body];
    let mut patterns: Vec<&Pattern> = Vec::new();
    let mut applied: Vec<((String, Vec<String>), Vec<&str>)> = Vec::new();
    let parent = |field: &str| {
        return field.strip_prefix("to").is_some_and(|rest| {
            let tail = format!("«{rest}»");
            return index.values().any(|d| d.parents.iter().any(|p| p.ends_with(&tail)));
        });
    };
    let path = |e: &'b Expr| -> std::result::Result<Option<(String, Vec<String>)>, &'b Expr> {
        let mut fields = Vec::new();
        let mut target = e.unshared();
        while let Expr::Proj { target: inner, field } = target {
            fields.push(field.clone());
            target = inner.unshared();
        }
        let Expr::Var { name } = target else {
            return Err(target);
        };
        fields.reverse();
        while fields.last().is_some_and(|f| parent(f)) {
            fields.pop();
        }
        if fields.is_empty() {
            return Ok(None);
        }
        return Ok(Some((name.clone(), fields)));
    };
    while let Some(e) = pending.pop() {
        match e {
            Expr::Var { .. } | Expr::Ref(_) => { },
            Expr::Shared(inner) => pending.push(inner),
            Expr::Proj { .. } => match path(e) {
                Ok(read) => reads.extend(read),
                Err(other) => pending.push(other),
            },
            Expr::BoolLit { .. } |
            Expr::NatLit { .. } |
            Expr::IntLit { .. } |
            Expr::RatLit { .. } |
            Expr::Date { .. } |
            Expr::None => {
            },
            Expr::Call { fn_, args } => {
                let undecided =
                    index
                        .get(fn_.as_str())
                        .and_then(|g| g.term.as_ref())
                        .is_some_and(|t| t.status != TermStatus::Defined);
                if !undecided {
                    pending.extend(args);
                }
            },
            Expr::Ctor { args, .. } | Expr::List { elems: args } => pending.extend(args),
            Expr::Record { fields, .. } => pending.extend(fields.iter().map(|(_, v)| v)),
            Expr::Not { operand } | Expr::Neg { operand } | Expr::Some { value: operand } => pending.push(operand),
            Expr::And { left, right } |
            Expr::Or { left, right } |
            Expr::Iff { left, right } |
            Expr::Eq { left, right } |
            Expr::Lt { left, right } |
            Expr::Le { left, right } |
            Expr::Add { left, right } |
            Expr::Sub { left, right } |
            Expr::Mul { left, right } |
            Expr::Div { left, right } |
            Expr::Mod { left, right } |
            Expr::Min { left, right } |
            Expr::Max { left, right } |
            Expr::Cons { head: left, tail: right } |
            Expr::Pow { base: left, exponent: right } |
            Expr::Implies { premise: left, conclusion: right } => {
                pending.push(left);
                pending.push(right);
            },
            Expr::Ite { condition, then_branch, else_branch } => {
                pending.push(condition);
                pending.push(then_branch);
                pending.push(else_branch);
            },
            Expr::Exists { var, over, body } |
            Expr::Forall { var, over, body } |
            Expr::Map { var, over, body } |
            Expr::Filter { var, over, body } => {
                bound.insert(var);
                pending.push(over);
                pending.push(body);
            },
            Expr::Fold { acc, var, init, over, body } => {
                bound.insert(acc);
                bound.insert(var);
                pending.push(init);
                pending.push(over);
                pending.push(body);
            },
            Expr::OptionBind { var, value, body } => {
                bound.insert(var);
                pending.push(value);
                pending.push(body);
            },
            Expr::Cases { targets, arms } => {
                pending.extend(targets);
                for (ps, arm) in arms {
                    patterns.extend(ps);
                    pending.push(arm);
                }
            },
            Expr::Lam { params, body } => {
                bound.extend(params.iter().map(String::as_str));
                pending.push(body);
            },
            Expr::App { fn_, args } => {
                match (fn_.unshared(), path(fn_)) {
                    (Expr::Proj { .. }, Ok(Some(read))) => {
                        let vars = args.iter().filter_map(|a| match a.unshared() {
                            Expr::Var { name } => Some(name.as_str()),
                            _ => None,
                        }).collect();
                        applied.push((read, vars));
                    },
                    _ => pending.push(fn_),
                }
                pending.extend(args);
            },
        }
    }
    while let Some(p) = patterns.pop() {
        match p {
            Pattern::Bind { name } => {
                bound.insert(name);
            },
            Pattern::Alias { name, pattern } => {
                bound.insert(name);
                patterns.push(pattern);
            },
            Pattern::Ctor { fields, .. } => patterns.extend(fields),
            Pattern::Any | Pattern::Int { .. } | Pattern::Nat { .. } | Pattern::Rat { .. } => { },
        }
    }
    reads.extend(
        applied.into_iter().filter(|(_, vars)| !vars.iter().any(|v| bound.contains(v))).map(|(read, _)| read),
    );
    reads.retain(
        |(var, fields)| !bound.contains(var.as_str()) && fields.last().map(String::as_str) != Some("番号"),
    );
    if reads.len() > 1 {
        return None;
    }
    return Some(reads.into_iter().next());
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

impl Vector {
    pub fn exprs_mut(&mut self) -> impl Iterator<Item = &mut Expr> {
        return self.args.iter_mut().chain(std::iter::once(&mut self.expected));
    }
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
