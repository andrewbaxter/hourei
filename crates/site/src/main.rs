//! `horei-site`: generate the explorer's data and publish it.

use anyhow::{Context, Result};
use clap::{Parser, Subcommand};
use horei_site::publish::{self, Published};
use horei_site::store::Store;
use std::path::PathBuf;

#[derive(Parser)]
#[command(
    name = "horei-site",
    about = "Generate the explorer's data from the corpus and the statute snapshots, and publish it"
)]
struct Cli {
    #[command(subcommand)]
    cmd: Cmd,
}

#[derive(Subcommand)]
enum Cmd {
    /// Write the data directory (corpus.json, index.json, law/, view/). Fails
    /// when a citation matches no element of its snapshot.
    Generate {
        /// corpus.json written by `#export_corpus`.
        #[arg(long, default_value = "lean/.lake/build/corpus.json")]
        corpus: PathBuf,
        /// Directory of e-Gov XML snapshots.
        #[arg(long, default_value = "snapshots")]
        snapshots: PathBuf,
        #[arg(long)]
        out: PathBuf,
    },
    /// Publish a generated data directory as the current version.
    Publish {
        /// The data directory `generate` wrote.
        #[arg(long)]
        data: PathBuf,
        /// `gs://<bucket>` or a directory.
        #[arg(long, env = "HOREI_CONTENT")]
        to: String,
        /// What the data was generated from (the commit).
        #[arg(long, env = "GITHUB_SHA", default_value = "")]
        source: String,
        /// Versions to keep, the new one included.
        #[arg(long, default_value_t = 10)]
        keep: usize,
    },
    /// Print the current manifest.
    Latest {
        /// `gs://<bucket>` or a directory.
        #[arg(long, env = "HOREI_CONTENT")]
        from: String,
    },
}

fn main() -> Result<()> {
    let cli = Cli::parse();
    let rt = tokio::runtime::Builder::new_current_thread()
        .enable_all()
        .build()
        .context("starting the async runtime")?;
    match cli.cmd {
        Cmd::Generate {
            corpus,
            snapshots,
            out,
        } => {
            horei_site::generate(&snapshots, &corpus, &out)?;
            println!("wrote {}", out.display());
        }
        Cmd::Publish {
            data,
            to,
            source,
            keep,
        } => {
            let store = Store::parse(&to)?;
            match rt.block_on(publish::publish(&store, &data, &source, keep))? {
                Published::Unchanged(m) => {
                    println!(
                        "{} already has these files as version {}",
                        store.describe(),
                        m.id
                    )
                }
                Published::New { manifest, pruned } => {
                    println!(
                        "published version {} ({} files, IR version {}) to {}",
                        manifest.id,
                        manifest.files.len(),
                        manifest.ir_version,
                        store.describe()
                    );
                    for p in pruned {
                        println!("pruned version {p}");
                    }
                }
            }
        }
        Cmd::Latest { from } => {
            let store = Store::parse(&from)?;
            match rt.block_on(publish::latest(&store))? {
                Some((m, _)) => println!("{}", serde_json::to_string_pretty(&m)?),
                None => anyhow::bail!("nothing is published in {}", store.describe()),
            }
        }
    }
    Ok(())
}
