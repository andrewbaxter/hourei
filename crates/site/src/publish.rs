#[cfg(test)]
mod tests {
    use super::*;

    #[tokio::test]
    async fn a_newer_format_or_a_non_data_directory_is_not_published() {
        let tmp = tempdir();
        let store = Store::parse(tmp.join("bucket").to_str().unwrap()).unwrap();
        let dir = tmp.join("newer");
        data(&dir, &corpus(horei_api::IR_VERSION + 1), "{}");
        let e = publish(&store, &dir, "", 3).await.unwrap_err();
        assert!(format!("{e:#}").contains("IR version"), "{e:#}");
        let e = publish(&store, &tmp.join("missing"), "", 3).await.unwrap_err();
        assert!(format!("{e:#}").contains("missing"), "{e:#}");
        assert!(latest(&store).await.unwrap().is_none());
    }

    fn corpus(version: u32) -> String {
        format!(r#"{{"irVersion": {version}, "decls": []}}"#)
    }

    fn data(dir: &Path, corpus: &str, law: &str) {
        std::fs::create_dir_all(dir.join("law")).unwrap();
        std::fs::write(dir.join("outline.json"), corpus).unwrap();
        std::fs::write(dir.join("index.json"), "{}").unwrap();
        std::fs::write(dir.join("law/X.json"), law).unwrap();
        std::fs::write(
            dir.join("format.json"),
            format!(r#"{{"siteVersion": {}}}"#, horei_api::SITE_VERSION),
        ).unwrap();
    }

    #[tokio::test]
    async fn publishing_switches_versions_and_prunes() {
        let tmp = tempdir();
        let store = Store::parse(tmp.join("bucket").to_str().unwrap()).unwrap();
        assert!(latest(&store).await.unwrap().is_none());
        let mut ids: Vec<String> = Vec::new();
        for n in 0 .. 4 {
            let dir = tmp.join(format!("data{n}"));
            data(&dir, &corpus(horei_api::IR_VERSION), &format!("{{\"n\": {n}}}"));
            let Published::New { manifest, pruned } =
                publish(&store, &dir, &format!("commit{n}"), 2).await.unwrap() else {
                    panic!("expected a new version")
                };
            assert_eq!(manifest.files, ["format.json", "index.json", "law/X.json", "outline.json"]);
            assert_eq!(manifest.sizes["law/X.json"], format!("{{\"n\": {n}}}").len() as u64);
            assert_eq!(manifest.site_version, horei_api::SITE_VERSION);
            assert_eq!(version_manifest(&store, &manifest.id).await.unwrap().as_ref(), Some(&manifest));
            assert_eq!(manifest.source, format!("commit{n}"));
            assert_eq!(manifest.previous, ids.last().cloned().into_iter().collect::<Vec<_>>());
            if n >= 2 {
                assert_eq!(pruned, [ids[n - 2].clone()]);
                assert!(store.list(&format!("content/{}/", ids[n - 2])).await.unwrap().is_empty());
            }
            let fetched = fetch(&store, &manifest).await.unwrap();
            assert_eq!(fetched["law/X.json"], format!("{{\"n\": {n}}}").into_bytes());
            ids.push(manifest.id);
        }
        let again = tmp.join("data3");
        assert!(matches!(publish(&store, &again, "commit3", 2).await.unwrap(), Published::Unchanged(_)));
    }

    fn tempdir() -> std::path::PathBuf {
        let p =
            std
            ::env
            ::temp_dir().join(
                format!(
                    "horei-site-test-{}-{}",
                    std::process::id(),
                    version_id(&BTreeMap::from([(format!("{:?}", std::thread::current().id()), vec![])]))
                ),
            );
        match std::fs::remove_dir_all(&p) {
            Ok(()) => { },
            Err(e) if e.kind() == std::io::ErrorKind::NotFound => { },
            Err(e) => panic!("clearing {}: {e}", p.display()),
        }
        std::fs::create_dir_all(&p).unwrap();
        return p;
    }
}

use {
    anyhow::{
        Context,
        Result,
        bail,
    },
    crate::store::{
        Generation,
        Store,
    },
    futures::stream::{
        StreamExt,
        TryStreamExt,
        self,
    },
    horei_api::Export,
    serde::{
        Deserialize,
        Serialize,
    },
    std::{
        collections::BTreeMap,
        path::Path,
    },
};

const CONCURRENCY: usize = 32;
pub const MANIFEST: &str = "latest.json";

pub fn content_key(id: &str, file: &str) -> String {
    format!("content/{id}/{file}")
}

pub async fn fetch(store: &Store, manifest: &Manifest) -> Result<BTreeMap<String, Vec<u8>>> {
    let mut out = BTreeMap::new();
    for file in &manifest.files {
        let key = content_key(&manifest.id, file);
        let (bytes, _) = store.get(&key).await?.with_context(|| {
            format!("{}/{key} is missing (version {} is incomplete or was pruned)", store.describe(), manifest.id)
        })?;
        out.insert(file.clone(), bytes);
    }
    return Ok(out);
}

fn first_site_version() -> u32 {
    return 1;
}

pub async fn latest(store: &Store) -> Result<Option<(Manifest, Generation)>> {
    let Some((bytes, generation)) = store.get(MANIFEST).await? else {
        return Ok(None);
    };
    let manifest =
        serde_json::from_slice(
            &bytes,
        ).with_context(|| format!("{}/{MANIFEST} is not a manifest", store.describe()))?;
    return Ok(Some((manifest, generation)));
}

#[derive(Debug, Clone, PartialEq, Eq, Serialize, Deserialize)]
#[serde(rename_all = "camelCase")]
pub struct Manifest {
    pub files: Vec<String>,
    pub id: String,
    pub ir_version: u32,
    #[serde(default)]
    pub previous: Vec<String>,
    pub published: String,
    #[serde(default = "first_site_version")]
    pub site_version: u32,
    #[serde(default)]
    pub sizes: BTreeMap<String, u64>,
    pub source: String,
}

impl Manifest {
    pub fn unreadable(&self) -> Option<String> {
        let mut why = Vec::new();
        if self.ir_version > horei_api::IR_VERSION {
            why.push(
                format!("export format {} (this program reads up to {})", self.ir_version, horei_api::IR_VERSION),
            );
        }
        if self.site_version > horei_api::SITE_VERSION {
            why.push(
                format!("data format {} (this program reads up to {})", self.site_version, horei_api::SITE_VERSION),
            );
        }
        if self.site_version < horei_api::SITE_VERSION {
            why.push(
                format!(
                    "data format {}, older than this program's ({}); publish it again with the current generator",
                    self.site_version,
                    horei_api::SITE_VERSION
                ),
            );
        }
        return (!why.is_empty()).then(|| {
            format!("version {} (published {}) is in {}", self.id, self.published, why.join(" and "))
        });
    }
}

pub fn manifest_key(id: &str) -> String {
    return content_key(id, "manifest.json");
}

pub fn now_rfc3339() -> String {
    let secs =
        std::time::SystemTime::now().duration_since(std::time::UNIX_EPOCH).expect("clock after 1970").as_secs() as
            i64;
    let (days, rem) = (secs.div_euclid(86_400), secs.rem_euclid(86_400));
    let z = days + 719_468;
    let era = z.div_euclid(146_097);
    let doe = z.rem_euclid(146_097);
    let yoe = (doe - doe / 1_460 + doe / 36_524 - doe / 146_096) / 365;
    let doy = doe - (365 * yoe + yoe / 4 - yoe / 100);
    let mp = (5 * doy + 2) / 153;
    let d = doy - (153 * mp + 2) / 5 + 1;
    let m = if mp < 10 {
        mp + 3
    } else {
        mp - 9
    };
    let y = yoe + era * 400 + i64::from(m <= 2);
    format!("{y:04}-{m:02}-{d:02}T{:02}:{:02}:{:02}Z", rem / 3600, rem / 60 % 60, rem % 60)
}

pub async fn publish(store: &Store, dir: &Path, source: &str, keep: usize) -> Result<Published> {
    if keep == 0 {
        bail!("keep must be at least 1 (the version being published)");
    }
    let files = read_dir(dir)?;
    let outline = files.get(crate::generate::OUTLINE).with_context(|| {
        format!("{} has no {}; is it a generated data directory?", dir.display(), crate::generate::OUTLINE)
    })?;
    let export =
        Export::from_json(
            std::str::from_utf8(outline).with_context(|| format!("{} is not UTF-8", crate::generate::OUTLINE))?,
        ).context(crate::generate::OUTLINE)?;
    if !files.contains_key("index.json") {
        bail!("{} has no index.json; is it a generated data directory?", dir.display());
    }
    let format: crate::generate::Format =
        serde_json::from_slice(
            files
                .get(crate::generate::FORMAT)
                .with_context(|| format!("{} has no {}", dir.display(), crate::generate::FORMAT))?,
        ).context(crate::generate::FORMAT)?;
    if format.site_version != horei_api::SITE_VERSION {
        bail!(
            "{} is in data format {}, not this program's ({}); publish with the generator that wrote it",
            dir.display(),
            format.site_version,
            horei_api::SITE_VERSION
        );
    }
    let id = version_id(&files);
    let current = latest(store).await?;
    if let Some((m, _)) = &current {
        if m.id == id {
            return Ok(Published::Unchanged(m.clone()));
        }
    }
    stream::iter(files.iter().map(|(file, bytes)| {
        let id = &id;
        return async move {
            return store.put(&content_key(id, file), bytes.clone(), if file.ends_with(".json") {
                "application/json"
            } else {
                "application/octet-stream"
            }, None).await;
        };
    })).buffer_unordered(CONCURRENCY).try_collect::<()>().await?;
    let mut previous = Vec::new();
    if let Some((m, _)) = &current {
        previous.push(m.id.clone());
        previous.extend(m.previous.iter().cloned());
    }
    previous.retain(|p| p != &id);
    let dropped: Vec<String> = previous.split_off(previous.len().min(keep - 1));
    let manifest = Manifest {
        id: id.clone(),
        ir_version: export.ir_version,
        site_version: format.site_version,
        files: files.keys().cloned().collect(),
        sizes: files.iter().map(|(f, b)| (f.clone(), b.len() as u64)).collect(),
        source: source.into(),
        published: now_rfc3339(),
        previous: previous,
    };
    let body = serde_json::to_vec_pretty(&manifest)?;
    store.put(&manifest_key(&id), body.clone(), "application/json", None).await?;
    let generation = current.as_ref().map(|(_, g)| *g).unwrap_or(Generation(0));
    store.put(MANIFEST, body, "application/json", Some(generation)).await?;
    for old in &dropped {
        let keys = store.list(&format!("content/{old}/")).await?;
        stream::iter(keys.iter().map(|key| store.delete(key)))
            .buffer_unordered(CONCURRENCY)
            .try_collect::<()>()
            .await?;
    }
    return Ok(Published::New {
        manifest: manifest,
        pruned: dropped,
    });
}

#[derive(Debug, PartialEq, Eq)]
pub enum Published {
    New {
        manifest: Manifest,
        pruned: Vec<String>,
    },
    Unchanged(Manifest),
}

pub fn read_dir(dir: &Path) -> Result<BTreeMap<String, Vec<u8>>> {
    fn walk(root: &Path, dir: &Path, out: &mut BTreeMap<String, Vec<u8>>) -> Result<()> {
        for e in std::fs::read_dir(dir).with_context(|| format!("reading {}", dir.display()))? {
            let p = e.with_context(|| format!("reading {}", dir.display()))?.path();
            if p.is_dir() {
                walk(root, &p, out)?;
                continue;
            }
            let rel = p.strip_prefix(root).expect("walked under the root");
            let key =
                rel
                    .components()
                    .map(|c| c.as_os_str().to_str().map(str::to_string))
                    .collect::<Option<Vec<_>>>()
                    .with_context(|| format!("{} is not UTF-8", p.display()))?
                    .join("/");
            let bytes = std::fs::read(&p).with_context(|| format!("reading {}", p.display()))?;
            out.insert(key, bytes);
        }
        return Ok(());
    }

    let mut out = BTreeMap::new();
    walk(dir, dir, &mut out)?;
    return Ok(out);
}

pub fn version_id(files: &BTreeMap<String, Vec<u8>>) -> String {
    use sha2::Digest;

    let mut h = sha2::Sha256::new();
    for (path, bytes) in files {
        h.update((path.len() as u64).to_le_bytes());
        h.update(path.as_bytes());
        h.update((bytes.len() as u64).to_le_bytes());
        h.update(bytes);
    }
    return h.finalize().iter().take(10).map(|b| format!("{b:02x}")).collect();
}

pub async fn version_manifest(store: &Store, id: &str) -> Result<Option<Manifest>> {
    let key = manifest_key(id);
    let Some((bytes, _)) = store.get(&key).await? else {
        return Ok(None);
    };
    return Ok(Some(serde_json::from_slice(&bytes).with_context(|| {
        format!("{}/{key} is not a manifest", store.describe())
    })?));
}
