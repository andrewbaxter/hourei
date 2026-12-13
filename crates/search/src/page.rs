#[cfg(test)]
mod tests;

use {
    crate::{
        decls::Root,
        deflate,
        inflate,
    },
    horei_api::{
        DefinitionRole,
        Term,
    },
    serde::{
        Deserialize,
        Serialize,
    },
};

pub const CARDS_PAGES: &str = "page/cards/pages.bin";
pub const CARDS_ROOT: &str = "page/cards/root.json";
pub const SHOWN: usize = 3;

pub fn article_file(law_id: &str, article: &str) -> String {
    return format!("page/law/{law_id}/{article}.json");
}

#[derive(Debug, Clone, PartialEq, Eq, Serialize, Deserialize)]
#[serde(rename_all = "camelCase")]
pub struct ArticlePage {
    pub crumbs: Vec<Step>,
    #[serde(default, skip_serializing_if = "Vec::is_empty")]
    pub glossary: Vec<Gloss>,
    pub law_id: String,
    pub law_num: String,
    pub root: serde_json::Value,
    pub search: (u32, u32),
    pub title: String,
}

#[derive(Debug, Clone, PartialEq, Eq, Serialize, Deserialize)]
#[serde(rename_all = "camelCase")]
pub struct Card {
    #[serde(default, skip_serializing_if = "Vec::is_empty")]
    pub defined_by: Vec<Typed>,
    #[serde(default, skip_serializing_if = "Vec::is_empty")]
    pub defines: Vec<Typed>,
    pub name: String,
    pub place: Place,
    #[serde(default, skip_serializing_if = "Vec::is_empty")]
    pub quotes: Vec<Quote>,
    #[serde(default, skip_serializing_if = "Option::is_none")]
    pub term: Option<Term>,
    #[serde(default, skip_serializing_if = "Vec::is_empty")]
    pub used_by: Vec<Ref>,
    #[serde(default, skip_serializing_if = "Vec::is_empty")]
    pub uses: Vec<Ref>,
}

pub fn card_in(page: &[u8], name: &str) -> Result<Option<Card>, String> {
    #[derive(Deserialize)]
    struct Head {
        name: String,
    }

    let json = inflate(page)?;
    for line in json.split(|b| *b == b'\n').filter(|l| !l.is_empty()) {
        let head: Head = serde_json::from_slice(line).map_err(|e| format!("{CARDS_PAGES}: {e}"))?;
        if head.name == name {
            return serde_json::from_slice(line).map(Some).map_err(|e| format!("card {name}: {e}"));
        }
    }
    return Ok(None);
}

pub fn cards(mut cards: Vec<Card>, page_bytes: usize) -> (Root, Vec<u8>) {
    cards.sort_by(|a, b| a.name.as_bytes().cmp(b.name.as_bytes()));
    let mut pages = Vec::new();
    let mut first = Vec::new();
    let mut sizes = Vec::new();
    let mut page: Vec<u8> = Vec::new();
    let mut page_first: Option<String> = None;
    let mut flush = |page: &mut Vec<u8>, page_first: &mut Option<String>| {
        let Some(name) = page_first.take() else {
            return;
        };
        let packed = deflate(page);
        first.push(name);
        sizes.push(packed.len() as u64);
        pages.extend_from_slice(&packed);
        page.clear();
    };
    let count = cards.len() as u32;
    for c in cards {
        let json = serde_json::to_vec(&c).expect("a card serializes");
        if page_first.is_some() && page.len() + json.len() > page_bytes {
            flush(&mut page, &mut page_first);
        }
        if page_first.is_none() {
            page_first = Some(c.name.clone());
        }
        page.extend_from_slice(&json);
        page.push(b'\n');
    }
    flush(&mut page, &mut page_first);
    let mut root = Root {
        format: crate::decls::FORMAT,
        count: count,
        first: first,
        sizes: sizes,
        offsets: Vec::new(),
    };
    root.locate();
    return (root, pages);
}

pub fn edges_file(law_id: &str, path: &str) -> String {
    return format!("page/edges/{law_id}/{path}.json");
}

#[derive(Debug, Clone, Default, PartialEq, Eq, Serialize, Deserialize)]
#[serde(rename_all = "camelCase")]
pub struct EdgesPage {
    #[serde(default, skip_serializing_if = "Vec::is_empty")]
    pub applied_by: Vec<Ref>,
    #[serde(default, skip_serializing_if = "Vec::is_empty")]
    pub part_of: Vec<Ref>,
}

#[derive(Debug, Clone, PartialEq, Eq, Serialize, Deserialize)]
pub struct Gloss {
    pub name: String,
    pub term: Term,
}

#[derive(Debug, Clone, PartialEq, Eq, Serialize, Deserialize)]
pub struct GlossGroup {
    pub entries: Vec<Gloss>,
    #[serde(default, skip_serializing_if = "Vec::is_empty")]
    pub steps: Vec<Step>,
}

fn is_false(b: &bool) -> bool {
    return !*b;
}

fn is_zero(n: &usize) -> bool {
    return *n == 0;
}

pub fn law_file(law_id: &str) -> String {
    return format!("page/law/{law_id}.json");
}

#[derive(Debug, Clone, PartialEq, Eq, Serialize, Deserialize)]
#[serde(rename_all = "camelCase")]
pub struct LawPage {
    #[serde(default, skip_serializing_if = "Vec::is_empty")]
    pub glossary: Vec<GlossGroup>,
    pub law_id: String,
    pub law_num: String,
    pub revision_id: String,
    pub title: String,
    pub toc: Vec<Toc>,
}

#[derive(Debug, Clone, Default, PartialEq, Eq, Serialize, Deserialize)]
#[serde(rename_all = "camelCase")]
pub struct Pills {
    #[serde(default, skip_serializing_if = "Vec::is_empty")]
    pub applied_by: Vec<Ref>,
    #[serde(default, skip_serializing_if = "is_zero")]
    pub applied_by_more: usize,
    #[serde(default, skip_serializing_if = "Vec::is_empty")]
    pub defines: Vec<Typed>,
    #[serde(default, skip_serializing_if = "is_zero")]
    pub examples: usize,
    #[serde(default, skip_serializing_if = "String::is_empty")]
    pub examples_of: String,
    #[serde(default, skip_serializing_if = "Vec::is_empty")]
    pub filled: Vec<Typed>,
    #[serde(default, skip_serializing_if = "is_false")]
    pub open: bool,
    #[serde(default, skip_serializing_if = "Vec::is_empty")]
    pub part_of: Vec<Ref>,
    #[serde(default, skip_serializing_if = "is_zero")]
    pub part_of_more: usize,
}

impl Pills {
    pub fn is_empty(&self) -> bool {
        return *self == Pills::default();
    }
}

#[derive(Debug, Clone, Default, PartialEq, Eq, Serialize, Deserialize)]
#[serde(rename_all = "camelCase")]
pub struct Place {
    #[serde(default, skip_serializing_if = "String::is_empty")]
    pub law_id: String,
    #[serde(default, skip_serializing_if = "Vec::is_empty")]
    pub order: Vec<u32>,
    #[serde(default, skip_serializing_if = "Vec::is_empty")]
    pub steps: Vec<Step>,
}

impl Place {
    pub fn article(&self) -> (Vec<u32>, &[Step]) {
        let n = self.steps.iter().position(|s| s.tag == "Article").map(|i| i + 1).unwrap_or(self.steps.len());
        return (self.order.iter().take(n).copied().collect(), &self.steps[..n]);
    }

    pub fn path(&self) -> Option<&str> {
        return self.steps.iter().rev().find_map(|s| s.path.as_deref());
    }
}

#[derive(Debug, Clone, PartialEq, Eq, Serialize, Deserialize)]
#[serde(rename_all = "camelCase")]
pub struct Quote {
    pub law_id: String,
    pub path: String,
    #[serde(default, skip_serializing_if = "Option::is_none")]
    pub text: Option<String>,
    #[serde(default, skip_serializing_if = "Option::is_none")]
    pub via: Option<String>,
}

#[derive(Debug, Clone, PartialEq, Eq, Serialize, Deserialize)]
pub struct Ref {
    pub name: String,
    pub place: Place,
    #[serde(default, skip_serializing_if = "Option::is_none")]
    pub term: Option<Term>,
}

#[derive(Debug, Clone, PartialEq, Eq, Serialize, Deserialize)]
#[serde(rename_all = "camelCase")]
pub struct Span {
    #[serde(default, skip_serializing_if = "Vec::is_empty")]
    pub by: Vec<Ref>,
    #[serde(default, skip_serializing_if = "String::is_empty")]
    pub concept: String,
    #[serde(default, skip_serializing_if = "String::is_empty")]
    pub law_id: String,
    pub len: usize,
    #[serde(default, skip_serializing_if = "String::is_empty")]
    pub path: String,
    pub start: usize,
}

#[derive(Debug, Clone, PartialEq, Eq, PartialOrd, Ord, Serialize, Deserialize)]
pub struct Step {
    pub label: String,
    #[serde(default, skip_serializing_if = "Option::is_none")]
    pub path: Option<String>,
    pub tag: String,
}

#[derive(Debug, Clone, PartialEq, Eq, Serialize, Deserialize)]
pub struct Toc {
    #[serde(default, skip_serializing_if = "Vec::is_empty")]
    pub children: Vec<Toc>,
    pub label: String,
    #[serde(default, skip_serializing_if = "Option::is_none")]
    pub path: Option<String>,
    #[serde(default, skip_serializing_if = "Option::is_none")]
    pub status: Option<String>,
    pub tag: String,
}

#[derive(Debug, Clone, PartialEq, Eq, Serialize, Deserialize)]
pub struct Typed {
    #[serde(default, skip_serializing_if = "is_false")]
    pub part: bool,
    #[serde(flatten)]
    pub r: Ref,
    pub role: DefinitionRole,
}
