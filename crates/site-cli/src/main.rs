//! `horei-site`: generate the explorer's data and publish it.
use {
    aargvark::Aargvark,
    anyhow::{
        Context,
        Result,
        anyhow,
    },
    horei_site::{
        publish::{
            Published,
            self,
        },
        store::Store,
    },
    std::path::PathBuf,
};

//# genemichaels-norm-skip
/// Generate the explorer's data from the corpus and the statute snapshots, and
/// publish it.
#[derive(Aargvark)]
#[vark(break_help)]
enum Cmd {
    /// Write the data directory (corpus.json, index.json, law/, view/). Fails when a
    /// citation matches no element of its snapshot.
    Generate {
        /// corpus.json written by `#export_corpus`. [default: lean/.lake/build/corpus.json]
        corpus: Option<PathBuf>,
        /// Directory of e-Gov XML snapshots. [default: snapshots]
        snapshots: Option<PathBuf>,
        #[vark(flag = "--out")]
        out: PathBuf,
    },
    /// Publish a generated data directory as the current version.
    Publish {
        /// The data directory `generate` wrote.
        #[vark(flag = "--data")]
        data: PathBuf,
        /// `gs://<bucket>` or a directory. [env: HOREI_CONTENT]
        to: Option<String>,
        /// What the data was generated from (the commit). [env: GITHUB_SHA] [default: ""]
        source: Option<String>,
        /// Versions to keep, the new one included. [default: 10]
        keep: Option<usize>,
    },
    /// Print the current manifest.
    Latest {
        /// `gs://<bucket>` or a directory. [env: HOREI_CONTENT]
        from: Option<String>,
    },
}

fn flag_or_env(flag: Option<String>, env: &str) -> Result<Option<String>> {
    if flag.is_some() {
        return Ok(flag);
    }
    match std::env::var(env) {
        Ok(v) => return Ok(Some(v)),
        Err(std::env::VarError::NotPresent) => return Ok(None),
        Err(e) => return Err(anyhow!("${env}: {e}")),
    }
}

fn main() -> Result<()> {
    let cmd = aargvark::vark::<Cmd>();
    let rt =
        tokio::runtime::Builder::new_current_thread().enable_all().build().context("starting the async runtime")?;
    match cmd {
        Cmd::Generate { corpus, snapshots, out } => {
            let corpus =
                nonempty_path(
                    "--corpus",
                    corpus.unwrap_or_else(|| PathBuf::from("lean/.lake/build/corpus.json")),
                )?;
            let snapshots = nonempty_path("--snapshots", snapshots.unwrap_or_else(|| PathBuf::from("snapshots")))?;
            let out = nonempty_path("--out", out)?;
            horei_site::generate(&snapshots, &corpus, &out)?;
            println!("wrote {}", out.display());
        },
        Cmd::Publish { data, to, source, keep } => {
            let data = nonempty_path("--data", data)?;
            let to =
                flag_or_env(
                    to,
                    "HOREI_CONTENT",
                )?.ok_or_else(|| anyhow!("the following required arguments were not provided: --to <TO>"))?;
            let source = flag_or_env(source, "GITHUB_SHA")?.unwrap_or_default();
            let keep = keep.unwrap_or(10);
            let store = Store::parse(&to)?;
            match rt.block_on(publish::publish(&store, &data, &source, keep))? {
                Published::Unchanged(m) => {
                    println!("{} already has these files as version {}", store.describe(), m.id)
                },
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
                },
            }
        },
        Cmd::Latest { from } => {
            let from =
                flag_or_env(
                    from,
                    "HOREI_CONTENT",
                )?.ok_or_else(|| anyhow!("the following required arguments were not provided: --from <FROM>"))?;
            let store = Store::parse(&from)?;
            match rt.block_on(publish::latest(&store))? {
                Some((m, _)) => println!("{}", serde_json::to_string_pretty(&m)?),
                None => anyhow::bail!("nothing is published in {}", store.describe()),
            }
        },
    }
    return Ok(());
}

fn nonempty_path(flag: &str, path: PathBuf) -> Result<PathBuf> {
    if path.as_os_str().is_empty() {
        return Err(anyhow!("a value is required for '{flag}' but none was supplied"));
    }
    return Ok(path);
}
