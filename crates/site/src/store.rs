//! Where published content lives: a GCS bucket in production, a directory for
//! local runs and tests. Both are a flat key → bytes space with the operations
//! publishing and serving need.
//!
//! GCS is reached through its JSON API with a bearer token: from
//! `GOOGLE_OAUTH_ACCESS_TOKEN` when set (CI asks `google-github-actions/auth` for
//! one; locally `gcloud auth print-access-token`), otherwise from the metadata
//! server (Cloud Run). `HOREI_GCS_ENDPOINT` points the client at another server
//! (tests).
use {
    anyhow::{
        Context,
        Result,
        anyhow,
        bail,
    },
    http::{
        HeaderMap,
        HeaderValue,
        Method,
        Request,
        StatusCode,
        Uri,
    },
    percent_encoding::{
        AsciiSet,
        NON_ALPHANUMERIC,
        utf8_percent_encode,
    },
    std::{
        path::{
            Component,
            Path,
            PathBuf,
        },
        sync::Mutex,
        time::{
            Duration,
            Instant,
        },
    },
};

fn encode(s: &str) -> String {
    return utf8_percent_encode(s, const {
        &NON_ALPHANUMERIC.remove(b'-').remove(b'.').remove(b'_').remove(b'~') as &AsciiSet
    }).to_string();
}

/// An object's version, for conditional writes: GCS's generation (`0` means "does
/// not exist"). A directory store has no versions and reports `0`.
#[derive(Debug, Clone, Copy, PartialEq, Eq)]
pub struct Generation(pub i64);

pub enum Store {
    Dir(PathBuf),
    Gcs(Gcs),
}

impl Store {
    /// `gs://bucket` or a directory (`file:///abs/dir`, or a plain path).
    pub fn parse(location: &str) -> Result<Store> {
        if let Some(bucket) = location.strip_prefix("gs://") {
            let bucket = bucket.trim_end_matches('/');
            if bucket.is_empty() || bucket.contains('/') {
                bail!("{location}: expected gs://<bucket> (content lives at the bucket's root)");
            }
            let endpoint =
                std::env::var("HOREI_GCS_ENDPOINT")
                    .ok()
                    .filter(|v| !v.is_empty())
                    .unwrap_or_else(|| "https://storage.googleapis.com".into());
            let auth = match std::env::var("GOOGLE_OAUTH_ACCESS_TOKEN") {
                Ok(t) if !t.is_empty() => Auth::Token(t),
                _ => Auth::Metadata(Mutex::new(None)),
            };
            return Ok(Store::Gcs(Gcs {
                bucket: bucket.into(),
                endpoint: endpoint.trim_end_matches('/').into(),
                auth: auth,
                log: loga::Log::new_root(loga::WARN),
            }));
        }
        let dir = location.strip_prefix("file://").unwrap_or(location);
        if dir.is_empty() {
            bail!("empty content location");
        }
        return Ok(Store::Dir(PathBuf::from(dir)));
    }

    pub fn describe(&self) -> String {
        return match self {
            Store::Dir(d) => d.display().to_string(),
            Store::Gcs(g) => format!("gs://{}", g.bucket),
        };
    }

    fn path(dir: &Path, key: &str) -> Result<PathBuf> {
        let rel = Path::new(key);
        if key.is_empty() || rel.components().any(|c| !matches!(c, Component::Normal(_))) {
            bail!("invalid object key {key:?}");
        }
        return Ok(dir.join(rel));
    }

    /// The object and its generation; `None` if it does not exist.
    pub async fn get(&self, key: &str) -> Result<Option<(Vec<u8>, Generation)>> {
        return match self {
            Store::Dir(d) => {
                let p = Self::path(d, key)?;
                match tokio::fs::read(&p).await {
                    Ok(b) => Ok(Some((b, Generation(0)))),
                    Err(e) if e.kind() == std::io::ErrorKind::NotFound => Ok(None),
                    Err(e) => Err(e).with_context(|| format!("reading {}", p.display())),
                }
            },
            Store::Gcs(g) => {
                let url = g.object_url(key, "?alt=media")?;
                match g.send_full(Method::GET, &url, g.authed().await?, vec![]).await {
                    Ok((headers, body)) => {
                        let generation =
                            headers
                                .get("x-goog-generation")
                                .and_then(|v| v.to_str().ok())
                                .and_then(|v| v.parse().ok())
                                .with_context(|| {
                                    format!("gs://{}/{key}: response without x-goog-generation", g.bucket)
                                })?;
                        Ok(Some((body, Generation(generation))))
                    },
                    Err(e) if e.status() == Some(StatusCode::NOT_FOUND) => Ok(None),
                    Err(e) => Err(anyhow!("reading gs://{}/{key}: {e}", g.bucket)),
                }
            },
        };
    }

    /// Write an object. With `if_generation`, only if the object is still at that
    /// generation (`Generation(0)`: only if it does not exist); a lost race is an
    /// error.
    pub async fn put(
        &self,
        key: &str,
        bytes: Vec<u8>,
        content_type: &str,
        if_generation: Option<Generation>,
    ) -> Result<()> {
        return match self {
            Store::Dir(d) => {
                let p = Self::path(d, key)?;
                if let Some(parent) = p.parent() {
                    tokio::fs::create_dir_all(parent)
                        .await
                        .with_context(|| format!("creating {}", parent.display()))?;
                }

                // Write then rename, so a reader never sees half a file.
                let tmp = p.with_extension("tmp-write");
                tokio::fs::write(&tmp, bytes).await.with_context(|| format!("writing {}", tmp.display()))?;
                tokio::fs::rename(&tmp, &p)
                    .await
                    .with_context(|| format!("renaming {} to {}", tmp.display(), p.display()))
            },
            Store::Gcs(g) => {
                let mut url =
                    format!(
                        "{}/upload/storage/v1/b/{}/o?uploadType=media&name={}",
                        g.endpoint,
                        encode(&g.bucket),
                        encode(key)
                    );
                if let Some(Generation(generation)) = if_generation {
                    url.push_str(&format!("&ifGenerationMatch={generation}"));
                }
                let url: Uri = url.parse().with_context(|| format!("upload url for {key}"))?;
                let mut headers = g.authed().await?;
                headers.insert(
                    http::header::CONTENT_TYPE,
                    HeaderValue::from_str(content_type).context("content type")?,
                );
                match g.send(Method::POST, &url, headers, bytes).await {
                    Ok(_) => Ok(()),
                    Err(e) if e.status() == Some(StatusCode::PRECONDITION_FAILED) => Err(
                        anyhow!(
                            "gs://{}/{key} changed while this was being written (another publish ran at the same time)",
                            g.bucket
                        ),
                    ),
                    Err(e) => Err(anyhow!("writing gs://{}/{key}: {e}", g.bucket)),
                }
            },
        };
    }

    /// Fails unless the store exists and can be read (a bucket that does not exist, or
    /// no permission to list it). A missing object is otherwise indistinguishable from
    /// a missing bucket.
    pub async fn check_readable(&self) -> Result<()> {
        return match self {
            Store::Dir(d) => {
                if !d.is_dir() {
                    bail!("{} is not a directory", d.display());
                }
                Ok(())
            },
            Store::Gcs(g) => {
                let url: Uri =
                    format!("{}/storage/v1/b/{}/o?maxResults=1&fields=items(name)", g.endpoint, encode(&g.bucket))
                        .parse()
                        .context("list url")?;
                g
                    .send(Method::GET, &url, g.authed().await?, vec![])
                    .await
                    .map(|_| ())
                    .map_err(|e| anyhow!("listing gs://{}: {e}", g.bucket))
            },
        };
    }

    /// Keys starting with `prefix`.
    pub async fn list(&self, prefix: &str) -> Result<Vec<String>> {
        return match self {
            Store::Dir(d) => {
                let mut out = Vec::new();
                walk(d, d, &mut out)?;
                out.retain(|k| k.starts_with(prefix));
                out.sort();
                Ok(out)
            },
            Store::Gcs(g) => {
                #[derive(serde::Deserialize)]
                #[serde(rename_all = "camelCase")]
                struct Page {
                    #[serde(default)]
                    items: Vec<Item>,
                    next_page_token: Option<String>,
                }

                #[derive(serde::Deserialize)]
                struct Item {
                    name: String,
                }

                let mut out = Vec::new();
                let mut token: Option<String> = None;
                loop {
                    let mut url =
                        format!(
                            "{}/storage/v1/b/{}/o?prefix={}&fields=items(name),nextPageToken",
                            g.endpoint,
                            encode(&g.bucket),
                            encode(prefix)
                        );
                    if let Some(t) = &token {
                        url.push_str(&format!("&pageToken={}", encode(t)));
                    }
                    let url: Uri = url.parse().context("list url")?;
                    let body =
                        g
                            .send(Method::GET, &url, g.authed().await?, vec![])
                            .await
                            .map_err(|e| anyhow!("listing gs://{}/{prefix}: {e}", g.bucket))?;
                    let page: Page =
                        serde_json::from_slice(
                            &body,
                        ).with_context(|| format!("listing gs://{}/{prefix}", g.bucket))?;
                    out.extend(page.items.into_iter().map(|i| i.name));
                    match page.next_page_token {
                        Some(t) => token = Some(t),
                        None => break,
                    }
                }
                out.sort();
                Ok(out)
            },
        };
    }

    /// Delete an object. Deleting one that is already gone succeeds: the caller wants
    /// it absent.
    pub async fn delete(&self, key: &str) -> Result<()> {
        return match self {
            Store::Dir(d) => {
                let p = Self::path(d, key)?;
                match tokio::fs::remove_file(&p).await {
                    Ok(()) => Ok(()),
                    Err(e) if e.kind() == std::io::ErrorKind::NotFound => Ok(()),
                    Err(e) => Err(e).with_context(|| format!("deleting {}", p.display())),
                }
            },
            Store::Gcs(g) => {
                let url = g.object_url(key, "")?;
                match g.send(Method::DELETE, &url, g.authed().await?, vec![]).await {
                    Ok(_) => Ok(()),
                    Err(e) if e.status() == Some(StatusCode::NOT_FOUND) => Ok(()),
                    Err(e) => Err(anyhow!("deleting gs://{}/{key}: {e}", g.bucket)),
                }
            },
        };
    }
}

fn walk(root: &Path, dir: &Path, out: &mut Vec<String>) -> Result<()> {
    let entries = match std::fs::read_dir(dir) {
        Ok(e) => e,
        Err(e) if e.kind() == std::io::ErrorKind::NotFound && dir == root => return Ok(()),
        Err(e) => return Err(e).with_context(|| format!("reading {}", dir.display())),
    };
    for e in entries {
        let p = e.with_context(|| format!("reading {}", dir.display()))?.path();
        if p.is_dir() {
            walk(root, &p, out)?;
        } else {
            let rel = p.strip_prefix(root).expect("walked under the root");
            let key =
                rel
                    .components()
                    .map(|c| c.as_os_str().to_str().map(str::to_string))
                    .collect::<Option<Vec<_>>>()
                    .with_context(|| format!("{} is not UTF-8", p.display()))?
                    .join("/");
            out.push(key);
        }
    }
    return Ok(());
}

/// A bucket over the GCS JSON API.
pub struct Gcs {
    pub bucket: String,
    endpoint: String,
    auth: Auth,
    log: loga::Log,
}

enum Auth {
    Token(String),
    /// Tokens from the metadata server, cached until shortly before expiry.
    Metadata(Mutex<Option<(String, Instant)>>),
}

fn limits() -> htwrap::htreq::Limits {
    return htwrap::htreq::Limits::default()
        .with_read_header_time(Duration::from_secs(60))
        .with_read_body_time(Duration::from_secs(300))
        .with_read_body_size(256 << 20);
}

impl Gcs {
    async fn send(
        &self,
        method: Method,
        url: &Uri,
        headers: HeaderMap,
        body: Vec<u8>,
    ) -> std::result::Result<Vec<u8>, htwrap::htreq::Error> {
        return Ok(self.send_full(method, url, headers, body).await?.1);
    }

    /// Send a request; non-2xx statuses are `Error::Status`.
    async fn send_full(
        &self,
        method: Method,
        url: &Uri,
        headers: HeaderMap,
        body: Vec<u8>,
    ) -> std::result::Result<(HeaderMap, Vec<u8>), htwrap::htreq::Error> {
        let mut conn = {
            let (scheme, host, port) = htwrap::htreq::uri_parts(url)?;
            match host {
                htwrap::htreq::Host::Ip(ip) => {
                    htwrap::htreq::connect_ips(
                        limits(),
                        ip.into(),
                        htwrap::htreq::default_tls(),
                        scheme,
                        host,
                        port,
                    ).await
                },
                htwrap::htreq::Host::Name(_) => htwrap::htreq::connect(limits(), url).await,
            }
        }?;
        let mut req =
            Request::builder()
                .method(method)
                .uri(url.clone())
                .body(http_body_util::Full::new(bytes::Bytes::from(body)))
                .map_err(|e| htwrap::htreq::Error::InvalidRequest(e.to_string()))?;
        *req.headers_mut() = headers;
        let (status, headers, rest) = htwrap::htreq::send(&self.log, limits(), &mut conn, req).await?;
        let body = htwrap::htreq::receive(limits(), rest).await?;
        if !status.is_success() {
            return Err(htwrap::htreq::Error::Status {
                status: status,
                headers: headers,
                body: body,
            });
        }
        return Ok((headers, body));
    }

    async fn authed(&self) -> Result<HeaderMap> {
        let token = 'token: {
            let cache = match &self.auth {
                Auth::Token(t) => break 'token t.clone(),
                Auth::Metadata(cache) => cache,
            };
            if let Some((t, until)) = &*cache.lock().expect("token cache") {
                if Instant::now() < *until {
                    break 'token t.clone();
                }
            }

            #[derive(serde::Deserialize)]
            struct Token {
                access_token: String,
                expires_in: u64,
            }

            // `service-accounts`, plural: GCE's metadata server also answers the singular
            // alias, but Cloud Run's answers only the documented plural path (404 else).
            let url: Uri =
                "http://metadata.google.internal/computeMetadata/v1/instance/service-accounts/default/token"
                    .parse()
                    .expect("metadata url");
            let mut headers = HeaderMap::new();
            headers.insert("Metadata-Flavor", HeaderValue::from_static("Google"));
            let body = self.send(Method::GET, &url, headers, vec![]).await.map_err(|e| {
                anyhow!("no Google credentials: GOOGLE_OAUTH_ACCESS_TOKEN is unset and the metadata server \
                         (present only on Google Cloud) gave no token: {e}")
            })?;
            let t: Token = serde_json::from_slice(&body).context("metadata server token response")?;
            let until = Instant::now() + Duration::from_secs(t.expires_in.saturating_sub(60));
            *cache.lock().expect("token cache") = Some((t.access_token.clone(), until));
            break 'token t.access_token;
        };
        let mut h = HeaderMap::new();
        h.insert(
            http::header::AUTHORIZATION,
            HeaderValue::from_str(&format!("Bearer {}", token)).context("access token is not a valid header value")?,
        );
        return Ok(h);
    }

    fn object_url(&self, key: &str, query: &str) -> Result<Uri> {
        return format!("{}/storage/v1/b/{}/o/{}{query}", self.endpoint, encode(&self.bucket), encode(key))
            .parse()
            .with_context(|| format!("object url for {key}"));
    }
}
