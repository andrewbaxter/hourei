pub mod decls;
pub mod norm;
pub mod page;
pub mod query;
pub mod scope;
pub mod tree;
pub mod write;

use {
    serde::{
        Deserialize,
        Serialize,
    },
    std::cmp::Ordering,
};

pub const DOCS: &str = "search/docs.bin";
pub const FORMAT: u32 = 1;
pub const POSTINGS: &str = "search/postings.bin";
pub const ROOT: &str = "search/root.json";

fn deflate(bytes: &[u8]) -> Vec<u8> {
    return miniz_oxide::deflate::compress_to_vec(bytes, 9);
}

#[derive(Debug, Clone, PartialEq, Eq, Serialize, Deserialize)]
pub struct Doc {
    #[serde(default, skip_serializing_if = "Vec::is_empty")]
    pub context: Vec<String>,
    #[serde(default, skip_serializing_if = "String::is_empty")]
    pub decl: String,
    pub kind: DocKind,
    pub label: String,
    #[serde(default, skip_serializing_if = "String::is_empty")]
    pub law_id: String,
    #[serde(default, skip_serializing_if = "Vec::is_empty")]
    pub names: Vec<String>,
    #[serde(default, skip_serializing_if = "String::is_empty")]
    pub path: String,
    #[serde(default, skip_serializing_if = "String::is_empty")]
    pub tag: String,
    #[serde(default, skip_serializing_if = "String::is_empty")]
    pub text: String,
}

#[derive(Debug, Clone, Copy, PartialEq, Eq, Serialize, Deserialize)]
#[serde(rename_all = "lowercase")]
pub enum DocKind {
    Decl,
    Element,
    Law,
}

#[derive(Debug, Clone, PartialEq, Eq, Serialize, Deserialize)]
pub struct DocPages {
    #[serde(skip)]
    pub offsets: Vec<u64>,
    pub per_page: u32,
    pub sizes: Vec<u64>,
}

fn get_varint(buf: &[u8], at: &mut usize) -> Result<u64, String> {
    let mut v = 0u64;
    for shift in (0 .. 64).step_by(7) {
        let b = *buf.get(*at).ok_or("truncated postings page")?;
        *at += 1;
        v |= u64::from(b & 0x7f) << shift;
        if b & 0x80 == 0 {
            return Ok(v);
        }
    }
    return Err("bad varint in postings page".into());
}

#[derive(Debug, Clone, PartialEq, Eq)]
pub struct Group {
    pub ids: Vec<u32>,
    pub kind: u8,
    pub token: String,
}

fn inflate(bytes: &[u8]) -> Result<Vec<u8>, String> {
    return miniz_oxide::inflate::decompress_to_vec_with_limit(
        bytes,
        16 << 20,
    ).map_err(|e| format!("inflating a search page: {e:?}"));
}

#[derive(Debug, Clone, PartialEq, Eq, Serialize, Deserialize)]
pub struct Key(pub u8, pub String, pub u32);

impl Ord for Key {
    fn cmp(&self, o: &Self) -> Ordering {
        return (self.0, self.1.as_bytes(), self.2).cmp(&(o.0, o.1.as_bytes(), o.2));
    }
}

impl PartialOrd for Key {
    fn partial_cmp(&self, o: &Self) -> Option<Ordering> {
        return Some(self.cmp(o));
    }
}

#[derive(Debug, Clone, Copy, PartialEq, Eq, PartialOrd, Ord, Hash)]
#[repr(u8)]
pub enum Kind {
    Names = 0,
    Text = 1,
}

fn offsets(sizes: &[u64]) -> Vec<u64> {
    return std::iter::once(0).chain(sizes.iter().scan(0, |at, s| {
        *at += s;
        return Some(*at);
    })).collect();
}

#[derive(Debug, Clone, PartialEq, Eq, Serialize, Deserialize)]
pub struct PostingPages {
    pub first: Vec<Key>,
    #[serde(skip)]
    pub offsets: Vec<u64>,
    pub sizes: Vec<u64>,
}

fn put_varint(out: &mut Vec<u8>, mut v: u64) {
    loop {
        let b = (v & 0x7f) as u8;
        v >>= 7;
        if v == 0 {
            out.push(b);
            return;
        }
        out.push(b | 0x80);
    }
}

pub fn read_docs_page(bytes: &[u8]) -> Result<Vec<Doc>, String> {
    return serde_json::from_slice(&inflate(bytes)?).map_err(|e| format!("search docs page: {e}"));
}

pub fn read_postings_page(bytes: &[u8]) -> Result<Vec<Group>, String> {
    let buf = &inflate(bytes)?;
    let mut at = 0;
    let mut out = Vec::new();
    while at < buf.len() {
        let kind = buf[at];
        at += 1;
        let len = get_varint(buf, &mut at)? as usize;
        let token =
            std::str::from_utf8(buf.get(at .. at + len).ok_or("truncated postings page")?)
                .map_err(|e| e.to_string())?
                .to_string();
        at += len;
        let n = get_varint(buf, &mut at)? as usize;
        let mut ids = Vec::with_capacity(n.min(1 << 16));
        let mut prev = 0u64;
        for _ in 0 .. n {
            prev += get_varint(buf, &mut at)?;
            ids.push(u32::try_from(prev).map_err(|_| "id out of range")?);
        }
        out.push(Group {
            kind: kind,
            token: token,
            ids: ids,
        });
    }
    return Ok(out);
}

#[derive(Debug, Clone, PartialEq, Eq, Serialize, Deserialize)]
pub struct Root {
    pub count: u32,
    pub docs: DocPages,
    pub format: u32,
    pub laws: Vec<Span>,
    pub postings: PostingPages,
}

impl Root {
    pub fn doc_page(&self, id: u32) -> usize {
        return (id / self.docs.per_page) as usize;
    }

    pub fn docs_range(&self, i: usize) -> (u64, u64) {
        return (self.docs.offsets[i], self.docs.offsets[i + 1]);
    }

    pub fn from_json(s: &str) -> Result<Root, String> {
        let mut r: Root = serde_json::from_str(s).map_err(|e| format!("search root: {e}"))?;
        if r.format != FORMAT {
            return Err(format!("search index format {} (this program reads {FORMAT})", r.format));
        }
        if r.postings.sizes.len() != r.postings.first.len() || r.docs.per_page == 0 {
            return Err("search root: inconsistent page tables".into());
        }
        r.locate();
        return Ok(r);
    }

    pub fn law(&self, law_id: &str) -> Option<&Span> {
        return self.laws.iter().find(|s| s.law_id == law_id);
    }

    pub fn locate(&mut self) {
        self.docs.offsets = offsets(&self.docs.sizes);
        self.postings.offsets = offsets(&self.postings.sizes);
    }

    pub fn pages_for(&self, kind: Kind, token: &str, lo: u32, hi: u32) -> Option<(usize, usize)> {
        if lo >= hi || self.postings.first.is_empty() {
            return None;
        }
        let lo_key = Key(kind as u8, token.to_string(), lo);
        let hi_key = Key(kind as u8, token.to_string(), hi);
        let first = &self.postings.first;
        let below_hi = first.partition_point(|k| *k < hi_key);
        if below_hi == 0 {
            return None;
        }
        let at_most_lo = first.partition_point(|k| *k <= lo_key);
        return Some((at_most_lo.saturating_sub(1), below_hi - 1));
    }

    pub fn postings_range(&self, i: usize) -> (u64, u64) {
        return (self.postings.offsets[i], self.postings.offsets[i + 1]);
    }
}

#[derive(Debug, Clone, PartialEq, Eq, Serialize, Deserialize)]
pub struct Span {
    pub end: u32,
    pub first: u32,
    pub law_id: String,
    pub title: String,
    pub tree: bool,
}
