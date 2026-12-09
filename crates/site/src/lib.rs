//! The explorer's content: generated from the corpus export and the pinned statute
//! snapshots ([`generate`]), published as immutable versions behind a manifest
//! ([`publish`]) in a bucket or directory ([`store`]). hourei's CI publishes on
//! every change of the corpus; the web server reads the latest version, so the
//! site follows the corpus without being rebuilt.
pub mod generate;
pub mod publish;
pub mod store;

pub use generate::{
    generate,
    law_file,
    law_json,
    law_tree,
};
