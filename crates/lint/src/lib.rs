//! Statute sentence parsing ([`parse`], [`refs`]) and the mechanical checks built
//! on it ([`check`]): an encoding must cover its provision, use what the text
//! refers to, put duties on whom the text names, and not restate what the corpus
//! already defines.
pub mod check;
pub mod parse;
pub mod refs;
pub mod skeleton;

pub use check::{
    check,
    coverage,
    explain,
    Coverage,
    Finding,
    LawIndex,
    Outcome,
};
