//! Serde mirror of `lean/Horei/{Source,IR,Vectors,Export}.lean`.
//!
//! The JSON shapes are those produced by Lean's derived `ToJson`: structures
//! are objects, enumeration constructors without arguments are strings, and
//! constructors with arguments are `{"ctorName": {"field": ...}}`. Changing a
//! Lean type without changing this file breaks `horei check-vectors`, which is
//! the point.

use serde::{Deserialize, Serialize};
use std::collections::BTreeMap;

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
        for n in self
            .paragraph
            .iter()
            .chain(self.item.iter())
            .chain(self.subitems.iter())
        {
            s.push('/');
            s.push_str(&n.to_string());
        }
        s
    }
}

#[derive(Debug, Clone, Copy, PartialEq, Eq, Hash, Serialize, Deserialize)]
#[serde(rename_all = "camelCase")]
pub enum TermStatus {
    Defined,
    OpenTextured,
    Delegated,
    /// A term the using instrument borrows; declared in the module of the
    /// instrument that governs it, over an input, until that one is encoded.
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

/// Types of the IR (`Horei.IR.Ty`).
#[derive(Debug, Clone, PartialEq, Eq, Serialize, Deserialize)]
#[serde(rename_all = "camelCase")]
pub enum Ty {
    Bool,
    Nat,
    Date,
    Prop,
    Option { elem: Box<Ty> },
    List { elem: Box<Ty> },
    Named { name: String },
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
        value: u64,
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
    Ctor {
        ty: String,
        name: String,
    },
    None,
    Some {
        value: Box<Expr>,
    },
    List {
        elems: Vec<Expr>,
    },
    Record {
        ty: String,
        fields: Vec<(String, Expr)>,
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
}

#[derive(Debug, Clone, PartialEq, Eq, Serialize, Deserialize)]
#[serde(rename_all = "camelCase")]
pub enum Decl {
    Structure {
        fields: Vec<Field>,
    },
    Enum {
        ctors: Vec<Ctor>,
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
    pub expected: bool,
    #[serde(default)]
    pub source: String,
}

#[derive(Debug, Clone, PartialEq, Eq, Serialize, Deserialize, Default)]
pub struct Export {
    #[serde(default)]
    pub instruments: Vec<Instrument>,
    #[serde(default)]
    pub decls: Vec<DeclExport>,
    #[serde(default)]
    pub vectors: Vec<Vector>,
}

impl Export {
    pub fn from_json(s: &str) -> serde_json::Result<Self> {
        serde_json::from_str(s)
    }

    pub fn decl(&self, name: &str) -> Option<&DeclExport> {
        self.decls.iter().find(|d| d.name == name)
    }

    /// Name → declaration, for interpreters.
    pub fn index(&self) -> BTreeMap<&str, &DeclExport> {
        self.decls.iter().map(|d| (d.name.as_str(), d)).collect()
    }
}

/// A calendar date; ordering is the plain calendar order, as in `Horei.Date`.
#[derive(Debug, Clone, Copy, PartialEq, Eq, PartialOrd, Ord, Hash, Serialize, Deserialize)]
pub struct Date {
    pub year: u64,
    pub month: u64,
    pub day: u64,
}

impl Date {
    /// `Horei.Date.key`
    pub fn key(self) -> u64 {
        self.year * 10000 + self.month * 100 + self.day
    }
    /// `Horei.Date.addYears`
    pub fn add_years(self, n: u64) -> Date {
        Date {
            year: self.year + n,
            ..self
        }
    }
}

/// A runtime value, also the wire format for form inputs. `Unknown` is an input
/// the user has not supplied yet; evaluation reports which unknowns block a
/// result so a form can ask for exactly those.
#[derive(Debug, Clone, PartialEq, Eq, Serialize, Deserialize)]
#[serde(rename_all = "camelCase")]
pub enum Value {
    Unknown,
    Bool(bool),
    Nat(u64),
    Date(Date),
    None,
    Some(Box<Value>),
    List(Vec<Value>),
    Ctor {
        ty: String,
        name: String,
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

/// Serialized as its display form, `x.役員[1].受けた罰金刑[0].執行終了等の日`, so
/// clients can use it as a key.
#[derive(Debug, Clone, PartialEq, Eq, Hash, PartialOrd, Ord, Default)]
pub struct InputPath(pub Vec<PathSeg>);

impl InputPath {
    pub fn root(param: &str) -> Self {
        InputPath(vec![PathSeg::Field(param.to_string())])
    }
    pub fn child(&self, seg: PathSeg) -> Self {
        let mut v = self.0.clone();
        v.push(seg);
        InputPath(v)
    }
    pub fn starts_with(&self, prefix: &InputPath) -> bool {
        self.0.len() >= prefix.0.len() && self.0[..prefix.0.len()] == prefix.0[..]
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
        Ok(InputPath(segs))
    }
}

impl Serialize for InputPath {
    fn serialize<S: serde::Serializer>(&self, s: S) -> std::result::Result<S::Ok, S::Error> {
        s.collect_str(self)
    }
}

impl<'de> Deserialize<'de> for InputPath {
    fn deserialize<D: serde::Deserializer<'de>>(d: D) -> std::result::Result<Self, D::Error> {
        let s = String::deserialize(d)?;
        s.parse().map_err(serde::de::Error::custom)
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
                }
                PathSeg::Index(n) => write!(f, "[{n}]")?,
                PathSeg::Some => f.write_str("?")?,
            }
        }
        Ok(())
    }
}

/// What a form has to render for one input, derived from the IR types.
#[derive(Debug, Clone, PartialEq, Eq, Serialize, Deserialize)]
#[serde(rename_all = "camelCase")]
pub enum FieldKind {
    Bool,
    Nat,
    Date,
    Enum { ty: String, ctors: Vec<Ctor> },
    Option { inner: Box<FormField> },
    List { elem: Box<FormField> },
    Record { ty: String, fields: Vec<FormField> },
}

#[derive(Debug, Clone, PartialEq, Eq, Serialize, Deserialize)]
#[serde(rename_all = "camelCase")]
pub struct FormField {
    pub name: String,
    #[serde(default)]
    pub doc: Option<String>,
    pub kind: FieldKind,
    /// What this input is, independent of the rule being asked: the
    /// structure that owns it and its field name. Two inputs with the same
    /// fact about the same subject are the same question.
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
    /// The structure declaring the field, by full name. Its provision is the
    /// input's citation.
    pub owner: String,
    pub field: String,
}

impl std::fmt::Display for Fact {
    fn fmt(&self, f: &mut std::fmt::Formatter<'_>) -> std::fmt::Result {
        write!(f, "{}.{}", self.owner, self.field)
    }
}

/// A term whose definition reads one input and nothing else, so that asking
/// the input is asking about the term. This is how a term that is open,
/// delegated or external (not decided by anything encoded) shows up in a
/// form; once its definition is encoded it reads finer inputs and attaches to
/// those instead.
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
    /// Inputs that were consulted and found unknown, most specific only (a
    /// record is not listed when one of its fields is). Empty when `value` is known.
    pub needed: Vec<InputPath>,
    /// The subset of `needed` to ask now: inputs not sitting behind a
    /// condition that is itself still unknown. In `A ∧ B` and `A → B` with
    /// `A` unknown, `B`'s inputs wait until `A` is answered (if `A` turns out
    /// false they are never asked); alternatives (`∨`, list elements) are
    /// asked side by side.
    #[serde(default)]
    pub next: Vec<InputPath>,
    /// Rules (annotated constants) consulted along the way, for citation.
    pub consulted: Vec<String>,
}
