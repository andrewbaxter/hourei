//! Serde mirror of `lean/Horei/{Source,IR,Vectors,Export}.lean`.
//!
//! The JSON shapes are those produced by Lean's derived `ToJson`: structures are
//! objects, enumeration constructors without arguments are strings, and
//! constructors with arguments are `{"ctorName": {"field": ...}}`. Changing a Lean
//! type without changing this file breaks `horei check-vectors`, which is the
//! point.
use {
    serde::{
        Deserialize,
        Serialize,
    },
    std::collections::BTreeMap,
};

mod number;

pub use number::{
    Int,
    Nat,
    Rat,
};

/// The version of the export format (IR included) this crate reads; Lean's
/// `Horei.IR.version` writes it. Bump both together whenever the export gains
/// something an older reader cannot handle (a new expression, pattern or type
/// form, a new required field). A reader refuses a newer export with
/// [`ExportError::Version`] instead of misreading it; older exports stay readable.
pub const IR_VERSION: u32 = 2;

/// The version of the explorer's data format besides the export: the law trees,
/// indexes and views `horei-site generate` writes. Bump it whenever that output
/// changes in a way an older explorer cannot render (a field it needs renamed or
/// removed, a different file layout); additions an older explorer ignores need no
/// bump. Published content records it, and the site refuses a newer one, as with
/// [`IR_VERSION`].
pub const SITE_VERSION: u32 = 1;

/// Exports written before the version was recorded.
fn first_ir_version() -> u32 {
    return 1;
}

/// Why an export could not be read.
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

#[derive(Debug, Clone, Copy, PartialEq, Eq, Hash, Serialize, Deserialize)]
#[serde(rename_all = "camelCase")]
pub enum SourceKind {
    Constitution,
    Act,
    CabinetOrder,
    Ordinance,
    Rule,
    PublicNotice,
    LocalOrdinance,
    AdminGuidance,
    CaseLaw,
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

#[derive(Debug, Clone, PartialEq, Eq, Hash, Serialize, Deserialize)]
pub struct Provision {
    pub instrument: Instrument,
    pub article: String,
    #[serde(default)]
    pub paragraph: Option<u64>,
    #[serde(default)]
    pub item: Option<u64>,
    #[serde(default)]
    pub subitems: Vec<u64>,
}

impl Provision {
    /// The `"52_61_5/1/1/3"` form used as an anchor everywhere.
    pub fn path(&self) -> String {
        let mut s = self.article.clone();
        for n in self.paragraph.iter().chain(self.item.iter()).chain(self.subitems.iter()) {
            s.push('/');
            s.push_str(&n.to_string());
        }
        return s;
    }
}

#[derive(Debug, Clone, Copy, PartialEq, Eq, Hash, Serialize, Deserialize)]
#[serde(rename_all = "camelCase")]
pub enum TermStatus {
    Defined,
    OpenTextured,
    Delegated,
    /// A term the using instrument borrows; declared in the module of the instrument
    /// that governs it, over an input, until that one is encoded.
    External,
}

#[derive(Debug, Clone, PartialEq, Eq, Serialize, Deserialize)]
pub struct Term {
    pub source: String,
    /// `(locale, text)` pairs.
    #[serde(default)]
    pub translations: Vec<(String, String)>,
    pub status: TermStatus,
}

/// `Horei.Application`: a provision applied (準用) with substituted wording.
#[derive(Debug, Clone, PartialEq, Eq, Serialize, Deserialize)]
#[serde(rename_all = "camelCase")]
pub struct Application {
    /// 法令ID of the applied provision.
    pub law_id: String,
    /// The applied provision's path (`"52_45/5"`).
    pub path: String,
    /// Each 「A」とあるのは「B」と読み替える, as `(A, B)`.
    #[serde(default)]
    pub readings: Vec<(String, String)>,
}

/// Types of the IR (`Horei.IR.Ty`).
#[derive(Debug, Clone, PartialEq, Eq, Serialize, Deserialize)]
#[serde(rename_all = "camelCase")]
pub enum Ty {
    Bool,
    Nat,
    Int,
    Rat,
    Date,
    Prop,
    Option {
        elem: Box<Ty>,
    },
    List {
        elem: Box<Ty>,
    },
    /// A structure or inductive, applied to its type parameters.
    Named {
        name: String,
        #[serde(default)]
        args: Vec<Ty>,
    },
    /// A type parameter of the enclosing declaration.
    Var {
        name: String,
    },
    /// A function (closures passed to helpers and higher-order rules).
    Fn {
        params: Vec<Ty>,
        ret: Box<Ty>,
    },
}

impl Ty {
    /// Replace type parameters by the types given for them.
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

/// Patterns of the IR (`Horei.IR.Pattern`).
#[derive(Debug, Clone, PartialEq, Eq, Serialize, Deserialize)]
#[serde(rename_all = "camelCase")]
pub enum Pattern {
    Any,
    Bind {
        name: String,
    },
    Ctor {
        name: String,
        fields: Vec<Pattern>,
    },
    Nat {
        value: Nat,
    },
    Int {
        value: Int,
    },
    Rat {
        numerator: Int,
        denominator: Nat,
    },
    /// `name@pattern`: bind the whole value and match it.
    Alias {
        name: String,
        pattern: Box<Pattern>,
    },
}

/// Expressions of the IR (`Horei.IR.Expr`).
#[derive(Debug, Clone, PartialEq, Eq, Serialize, Deserialize)]
#[serde(rename_all = "camelCase")]
pub enum Expr {
    Var {
        name: String,
    },
    BoolLit {
        value: bool,
    },
    NatLit {
        value: Nat,
    },
    IntLit {
        value: Int,
    },
    RatLit {
        numerator: Int,
        denominator: Nat,
    },
    Date {
        year: u64,
        month: u64,
        day: u64,
    },
    Proj {
        target: Box<Expr>,
        field: String,
    },
    Ite {
        condition: Box<Expr>,
        #[serde(rename = "thenBranch")]
        then_branch: Box<Expr>,
        #[serde(rename = "elseBranch")]
        else_branch: Box<Expr>,
    },
    And {
        left: Box<Expr>,
        right: Box<Expr>,
    },
    Or {
        left: Box<Expr>,
        right: Box<Expr>,
    },
    Not {
        operand: Box<Expr>,
    },
    Neg {
        operand: Box<Expr>,
    },
    Implies {
        premise: Box<Expr>,
        conclusion: Box<Expr>,
    },
    Iff {
        left: Box<Expr>,
        right: Box<Expr>,
    },
    Eq {
        left: Box<Expr>,
        right: Box<Expr>,
    },
    Lt {
        left: Box<Expr>,
        right: Box<Expr>,
    },
    Le {
        left: Box<Expr>,
        right: Box<Expr>,
    },
    Add {
        left: Box<Expr>,
        right: Box<Expr>,
    },
    Sub {
        left: Box<Expr>,
        right: Box<Expr>,
    },
    Mul {
        left: Box<Expr>,
        right: Box<Expr>,
    },
    Div {
        left: Box<Expr>,
        right: Box<Expr>,
    },
    Mod {
        left: Box<Expr>,
        right: Box<Expr>,
    },
    Pow {
        base: Box<Expr>,
        exponent: Box<Expr>,
    },
    Min {
        left: Box<Expr>,
        right: Box<Expr>,
    },
    Max {
        left: Box<Expr>,
        right: Box<Expr>,
    },
    Call {
        #[serde(rename = "fn")]
        fn_: String,
        args: Vec<Expr>,
    },
    Exists {
        var: String,
        over: Box<Expr>,
        body: Box<Expr>,
    },
    Forall {
        var: String,
        over: Box<Expr>,
        body: Box<Expr>,
    },
    Map {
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
    OptionBind {
        var: String,
        value: Box<Expr>,
        body: Box<Expr>,
    },
    Cases {
        targets: Vec<Expr>,
        arms: Vec<(Vec<Pattern>, Expr)>,
    },
    Ctor {
        ty: String,
        name: String,
        #[serde(default)]
        args: Vec<Expr>,
    },
    None,
    Some {
        value: Box<Expr>,
    },
    List {
        elems: Vec<Expr>,
    },
    Cons {
        head: Box<Expr>,
        tail: Box<Expr>,
    },
    Record {
        ty: String,
        fields: Vec<(String, Expr)>,
    },
    /// `fun params => body`, a closure over the variables in scope.
    Lam {
        params: Vec<String>,
        body: Box<Expr>,
    },
    /// Application of a closure.
    App {
        #[serde(rename = "fn")]
        fn_: Box<Expr>,
        args: Vec<Expr>,
    },
}

#[derive(Debug, Clone, PartialEq, Eq, Serialize, Deserialize)]
pub struct Field {
    pub name: String,
    pub ty: Ty,
    #[serde(default)]
    pub doc: Option<String>,
}

#[derive(Debug, Clone, PartialEq, Eq, Serialize, Deserialize)]
pub struct Param {
    pub name: String,
    pub ty: Ty,
}

#[derive(Debug, Clone, PartialEq, Eq, Serialize, Deserialize)]
pub struct Ctor {
    pub name: String,
    #[serde(default)]
    pub doc: Option<String>,
    #[serde(default)]
    pub fields: Vec<Param>,
}

#[derive(Debug, Clone, PartialEq, Eq, Serialize, Deserialize)]
#[serde(rename_all = "camelCase")]
pub enum Decl {
    /// `params` are the type parameters that field types refer to as [`Ty::Var`].
    Structure {
        fields: Vec<Field>,
        #[serde(default)]
        params: Vec<String>,
    },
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
}

#[derive(Debug, Clone, PartialEq, Eq, Serialize, Deserialize)]
#[serde(rename_all = "camelCase")]
pub struct DeclExport {
    pub name: String,
    pub module: String,
    #[serde(default)]
    pub provision: Option<Provision>,
    #[serde(default)]
    pub term: Option<Term>,
    /// 準用: the provision this declaration applies, with its 読み替え.
    #[serde(default)]
    pub applies: Option<Application>,
    #[serde(rename = "type")]
    pub type_: String,
    #[serde(default)]
    pub doc: Option<String>,
    #[serde(default)]
    pub deps: Vec<String>,
    pub kind: String,
    #[serde(default)]
    pub ir: Option<Decl>,
    #[serde(default)]
    pub ir_error: Option<String>,
    #[serde(default)]
    pub range: Option<(u64, u64)>,
    #[serde(default)]
    pub source: Option<String>,
}

#[derive(Debug, Clone, PartialEq, Eq, Serialize, Deserialize)]
pub struct Vector {
    #[serde(rename = "fn")]
    pub fn_: String,
    pub args: Vec<Expr>,
    pub expected: Expr,
    #[serde(default)]
    pub source: String,
}

/// A test that does not elaborate under a view, with Lean's reason.
#[derive(Debug, Clone, PartialEq, Eq, Serialize, Deserialize)]
pub struct FailedTest {
    pub source: String,
    pub reason: String,
}

/// The law with some change sets applied, stored as differences from the base: an
/// enacted amendment from its 施行日, a bill, or bills together. Declarations keep
/// the names they have in the base, so a declaration (and a fact asked about it)
/// is the same one in every view. Lean elaborated every view; [`Export::view`]
/// turns one into an ordinary corpus.
#[derive(Debug, Clone, PartialEq, Eq, Serialize, Deserialize)]
pub struct View {
    pub id: String,
    /// The amending act's 法令ID, or whatever identifies the bill.
    pub source: String,
    pub title: String,
    /// 施行日 as `YYYY-MM-DD`; absent for a bill.
    #[serde(default)]
    pub date: Option<String>,
    /// Ids of the change sets applied, earliest first.
    #[serde(default)]
    pub members: Vec<String>,
    /// For bills taken together: the bills.
    #[serde(default)]
    pub combines: Vec<String>,
    /// Every instrument at the revision this view has it.
    #[serde(default)]
    pub instruments: Vec<Instrument>,
    /// Declarations that differ from the base: replaced, added, or rebuilt because
    /// something they use changed.
    #[serde(default)]
    pub decls: Vec<DeclExport>,
    /// Base declarations that are not part of this view.
    #[serde(default)]
    pub removed: Vec<String>,
    #[serde(default)]
    pub vectors: Vec<Vector>,
    #[serde(default)]
    pub failed: Vec<FailedTest>,
}

impl View {
    /// A bill, or bills together: not in force on any date.
    pub fn is_pending(&self) -> bool {
        return self.date.is_none();
    }
}

/// Bills that cannot be taken together.
#[derive(Debug, Clone, PartialEq, Eq, Serialize, Deserialize)]
pub struct Conflict {
    pub members: Vec<String>,
    pub reason: String,
}

/// What a choice of bills comes to.
#[derive(Debug, Clone, Copy, PartialEq, Eq)]
pub enum Selection<'a> {
    /// No bills: enacted law.
    Enacted,
    View(&'a View),
    Conflict(&'a Conflict),
    /// Lean was not asked to build this combination.
    NotBuilt,
}

#[derive(Debug, Clone, PartialEq, Eq, Serialize, Deserialize)]
pub struct Export {
    /// The format version (see [`IR_VERSION`]).
    #[serde(rename = "irVersion", default = "first_ir_version")]
    pub ir_version: u32,
    #[serde(default)]
    pub instruments: Vec<Instrument>,
    #[serde(default)]
    pub decls: Vec<DeclExport>,
    #[serde(default)]
    pub vectors: Vec<Vector>,
    /// Other states of the law than the base. Empty in a corpus made by
    /// [`Export::view`], which already is one of them.
    #[serde(default)]
    pub views: Vec<View>,
    #[serde(default)]
    pub conflicts: Vec<Conflict>,
}

impl Default for Export {
    fn default() -> Self {
        return Export {
            ir_version: IR_VERSION,
            instruments: Vec::new(),
            decls: Vec::new(),
            vectors: Vec::new(),
            views: Vec::new(),
            conflicts: Vec::new(),
        };
    }
}

impl Export {
    /// Read an export, refusing one written in a newer format than this program knows.
    pub fn from_json(s: &str) -> Result<Self, ExportError> {
        #[derive(Deserialize)]
        struct Version {
            #[serde(rename = "irVersion", default = "first_ir_version")]
            ir_version: u32,
        }

        // The version first: a newer export may not parse as this format.
        let Version { ir_version } = serde_json::from_str(s)?;
        if ir_version > IR_VERSION {
            return Err(ExportError::Version {
                found: ir_version,
                supported: IR_VERSION,
            });
        }
        return Ok(serde_json::from_str(s)?);
    }

    pub fn decl(&self, name: &str) -> Option<&DeclExport> {
        return self.decls.iter().find(|d| d.name == name);
    }

    /// Name → declaration, for interpreters.
    pub fn index(&self) -> BTreeMap<&str, &DeclExport> {
        return self.decls.iter().map(|d| (d.name.as_str(), d)).collect();
    }

    /// The view in force on `date` (`YYYY-MM-DD`): the latest dated amendment that had
    /// taken effect. `None` is the base, the law as first encoded.
    pub fn in_force(&self, date: &str) -> Option<&View> {
        return self
            .views
            .iter()
            .filter(|v| v.date.as_deref().is_some_and(|d| d <= date))
            .max_by(|a, b| a.date.cmp(&b.date));
    }

    /// Bills: pending change sets, not combinations of them.
    pub fn bills(&self) -> impl Iterator<Item = &View> {
        return self.views.iter().filter(|v| v.is_pending() && v.combines.is_empty());
    }

    /// The view of the given bills applied together to enacted law.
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

                // A conflict among some of the bills rules out any larger choice.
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

    /// The corpus as view `id` has it: an ordinary corpus, with the view's
    /// declarations in place of the base's and every citation at the view's revision
    /// of its instrument.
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
            conflicts: Vec::new(),
        });
    }
}

/// A calendar date; ordering is the plain calendar order, as in `Horei.Date`.
#[derive(Debug, Clone, Copy, PartialEq, Eq, PartialOrd, Ord, Hash, Serialize, Deserialize)]
pub struct Date {
    pub year: u64,
    pub month: u64,
    pub day: u64,
}

/// `Horei.Date.isLeapYear`
pub fn is_leap_year(year: u64) -> bool {
    return year.is_multiple_of(4) && (!year.is_multiple_of(100) || year.is_multiple_of(400));
}

/// `Horei.Date.daysInMonth`: 0 for a month outside 1–12.
pub fn days_in_month(year: u64, month: u64) -> u64 {
    return match month {
        2 if is_leap_year(year) => 29,
        2 => 28,
        4 | 6 | 9 | 11 => 30,
        1 ..= 12 => 31,
        _ => 0,
    };
}

/// `Horei.Date.daysBeforeMonth`
fn days_before_month(year: u64, month: u64) -> u128 {
    let ordinary = [0, 31, 59, 90, 120, 151, 181, 212, 243, 273, 304, 334];
    let index = month.saturating_sub(1) as usize;
    return ordinary.get(index).copied().unwrap_or(0) as u128 + u128::from(month > 2 && is_leap_year(year));
}

impl Date {
    /// `Horei.Date.key`
    pub fn key(self) -> u64 {
        return self.year * 10000 + self.month * 100 + self.day;
    }

    /// `Horei.Date.ordinal`
    pub fn ordinal(self) -> u128 {
        let y = self.year.saturating_sub(1) as u128;
        let days_before_year = y * 365 + y / 4 - y / 100 + y / 400;
        return days_before_year + days_before_month(self.year, self.month) + self.day as u128;
    }

    /// `Horei.Date.ofOrdinal`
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

    /// `Horei.Date.valid`
    pub fn valid(self) -> bool {
        return self.year >= 1 && self.day >= 1 && self.day <= days_in_month(self.year, self.month);
    }

    /// `Horei.Date.addDays`
    pub fn add_days(self, n: u128) -> Date {
        return Date::from_ordinal(self.ordinal() + n);
    }

    /// `Horei.Date.subDays`
    pub fn sub_days(self, n: u128) -> Date {
        return Date::from_ordinal(self.ordinal().saturating_sub(n));
    }

    /// `Horei.Date.addMonths`: the same day, or the month's last day.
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

    /// `Horei.Date.addYears`
    pub fn add_years(self, n: u64) -> Date {
        return self.add_months(12 * n);
    }

    /// `Horei.Date.weekday`: 0 Sunday … 6 Saturday.
    pub fn weekday(self) -> u64 {
        return (self.ordinal() % 7) as u64;
    }

    /// `Horei.Date.rollForward`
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
}

/// `Horei.Period`
#[derive(Debug, Clone, Copy, PartialEq, Eq)]
pub enum Period {
    Days(u128),
    Weeks(u128),
    Months(u64),
    Years(u64),
}

impl Period {
    /// `Horei.Period.endFrom`: the last day of the period whose first counted day is
    /// `first`.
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

    /// `Horei.Period.lastDay`: counted from an event during `event`'s day.
    pub fn last_day(self, event: Date) -> Date {
        return self.end_from(event.add_days(1));
    }
}

/// A runtime value, also the wire format for form inputs. `Unknown` is an input
/// the user has not supplied yet; evaluation reports which unknowns block a result
/// so a form can ask for exactly those.
#[derive(Debug, Clone, PartialEq, Eq, Serialize, Deserialize)]
#[serde(rename_all = "camelCase")]
pub enum Value {
    Unknown,
    Bool(bool),
    Nat(Nat),
    Int(Int),
    Rat(Rat),
    Date(Date),
    None,
    Some(Box<Value>),
    List(Vec<Value>),
    Ctor {
        ty: String,
        name: String,
        #[serde(default)]
        args: Vec<Value>,
    },
    Record {
        ty: String,
        fields: BTreeMap<String, Value>,
    },
}

/// Where an input lives, as a path from a function parameter:
/// `x.役員[1].受けた罰金刑[0].執行終了等の日`.
#[derive(Debug, Clone, PartialEq, Eq, Hash, PartialOrd, Ord, Serialize, Deserialize)]
#[serde(rename_all = "camelCase")]
pub enum PathSeg {
    Field(String),
    Index(usize),
    /// Inside an `Option` that is `some`.
    Some,
}

/// Serialized as its display form, `x.役員[1].受けた罰金刑[0].執行終了等の日`, so clients can use
/// it as a key.
#[derive(Debug, Clone, PartialEq, Eq, Hash, PartialOrd, Ord, Default)]
pub struct InputPath(pub Vec<PathSeg>);

impl InputPath {
    pub fn root(param: &str) -> Self {
        return InputPath(vec![PathSeg::Field(param.to_string())]);
    }

    pub fn child(&self, seg: PathSeg) -> Self {
        let mut v = self.0.clone();
        v.push(seg);
        return InputPath(v);
    }

    pub fn starts_with(&self, prefix: &InputPath) -> bool {
        return self.0.len() >= prefix.0.len() && self.0[..prefix.0.len()] == prefix.0[..];
    }
}

impl std::str::FromStr for InputPath {
    type Err = String;

    fn from_str(s: &str) -> std::result::Result<Self, String> {
        let mut segs = Vec::new();
        for part in s.split('.') {
            let mut rest = part;

            // field name runs up to the first `[` or `?`
            let cut = rest.find(['[', '?']).unwrap_or(rest.len());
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

impl Serialize for InputPath {
    fn serialize<S: serde::Serializer>(&self, s: S) -> std::result::Result<S::Ok, S::Error> {
        return s.collect_str(self);
    }
}

impl<'de> Deserialize<'de> for InputPath {
    fn deserialize<D: serde::Deserializer<'de>>(d: D) -> std::result::Result<Self, D::Error> {
        let s = String::deserialize(d)?;
        return s.parse().map_err(serde::de::Error::custom);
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
            }
        }
        return Ok(());
    }
}

/// What a form has to render for one input, derived from the IR types.
#[derive(Debug, Clone, PartialEq, Eq, Serialize, Deserialize)]
#[serde(rename_all = "camelCase")]
pub enum FieldKind {
    Bool,
    Nat,
    Int,
    Rat,
    Date,
    /// `ctors` have their field types instantiated with `args`.
    Enum {
        ty: String,
        #[serde(default, skip_serializing_if = "Vec::is_empty")]
        args: Vec<Ty>,
        ctors: Vec<Ctor>,
    },
    Option {
        inner: Box<FormField>,
    },
    List {
        elem: Box<FormField>,
    },
    Record {
        ty: String,
        fields: Vec<FormField>,
    },
}

#[derive(Debug, Clone, PartialEq, Eq, Serialize, Deserialize)]
#[serde(rename_all = "camelCase")]
pub struct FormField {
    pub name: String,
    #[serde(default)]
    pub doc: Option<String>,
    pub kind: FieldKind,
    /// What this input is, independent of the rule being asked: the structure that
    /// owns it and its field name. Two inputs with the same fact about the same
    /// subject are the same question.
    #[serde(default, skip_serializing_if = "Option::is_none")]
    pub fact: Option<Fact>,
    /// Terms decided by this input alone (see [`FieldTerm`]).
    #[serde(default, skip_serializing_if = "Vec::is_empty")]
    pub terms: Vec<FieldTerm>,
}

/// The identity of a leaf input: a field of a facts structure.
#[derive(Debug, Clone, PartialEq, Eq, Hash, PartialOrd, Ord, Serialize, Deserialize)]
#[serde(rename_all = "camelCase")]
pub struct Fact {
    /// The structure declaring the field, by full name. Its provision is the input's
    /// citation.
    pub owner: String,
    pub field: String,
}

impl std::fmt::Display for Fact {
    fn fmt(&self, f: &mut std::fmt::Formatter<'_>) -> std::fmt::Result {
        write!(f, "{}.{}", self.owner, self.field)
    }
}

/// A term whose definition reads one input and nothing else, so that asking the
/// input is asking about the term. This is how a term that is open, delegated or
/// external (not decided by anything encoded) shows up in a form; once its
/// definition is encoded it reads finer inputs and attaches to those instead.
#[derive(Debug, Clone, PartialEq, Eq, Serialize, Deserialize)]
#[serde(rename_all = "camelCase")]
pub struct FieldTerm {
    /// The declaration carrying the term.
    pub decl: String,
    pub term: Term,
    #[serde(default)]
    pub provision: Option<Provision>,
}

/// The result of evaluating a rule with possibly incomplete inputs.
#[derive(Debug, Clone, PartialEq, Eq, Serialize, Deserialize)]
#[serde(rename_all = "camelCase")]
pub struct Evaluation {
    /// The value, or `Unknown` when inputs are missing.
    pub value: Value,
    /// Inputs that were consulted and found unknown, most specific only (a record is
    /// not listed when one of its fields is). Empty when `value` is known.
    pub needed: Vec<InputPath>,
    /// The subset of `needed` to ask now: inputs not sitting behind a condition that
    /// is itself still unknown. In `A ∧ B` and `A → B` with `A` unknown, `B`'s inputs
    /// wait until `A` is answered (if `A` turns out false they are never asked);
    /// alternatives (`∨`, list elements) are asked side by side.
    #[serde(default)]
    pub next: Vec<InputPath>,
    /// Rules (annotated constants) consulted along the way, for citation.
    pub consulted: Vec<String>,
}

#[cfg(test)]
mod tests {
    use super::*;

    /// Every valid date from year 1 to 2800 (seven 400-year cycles): day numbers are
    /// consecutive, `from_ordinal` inverts `ordinal`, adding a day steps to the next
    /// valid date, and weekdays cycle.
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

        // 民法 第百四十条・第百四十三条: from an event on 31 January, one month runs from 1 February
        // and ends the day before 1 March.
        assert_eq!(Period::Months(1).last_day(d(2026, 1, 31)), d(2026, 2, 28));

        // No 応当日 (31 February): the last day of February.
        assert_eq!(Period::Months(1).last_day(d(2026, 1, 30)), d(2026, 2, 28));
        assert_eq!(Period::Years(5).last_day(d(2021, 12, 4)), d(2026, 12, 4));
        assert_eq!(Period::Years(1).last_day(d(2024, 2, 29)), d(2025, 2, 28));
        assert_eq!(Period::Days(30).last_day(d(2026, 1, 1)), d(2026, 1, 31));
        assert_eq!(Period::Months(1).end_from(d(2026, 4, 1)), d(2026, 4, 30));

        // Saturday 5 December 2026 rolls to Monday 7 December, or past it.
        assert_eq!(d(2026, 12, 5).roll_forward(&[], true), d(2026, 12, 7));
        assert_eq!(d(2026, 12, 5).roll_forward(&[d(2026, 12, 7)], true), d(2026, 12, 8));
    }
}
