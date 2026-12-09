//! Minimal Messages API client over htwrap. There is no official Rust SDK, so this
//! is raw HTTP: one non-streaming request per turn with a long body timeout.
//! Replies are moderate (a Lean module), so this stays within request limits in
//! practice; switch to the SSE stream if modules get large.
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
        Uri,
    },
    serde::{
        Deserialize,
        Serialize,
    },
    serde_json::{
        Value,
        json,
    },
    std::time::Duration,
};

pub const API_VERSION: &str = "2023-06-01";

#[derive(Debug, Clone, Serialize, Deserialize)]
pub struct Message {
    pub role: String,
    pub content: Value,
}

#[derive(Debug, Deserialize)]
pub struct Reply {
    pub content: Vec<Value>,
    pub stop_reason: Option<String>,
    #[serde(default)]
    pub usage: Value,
}

impl Reply {
    pub fn text(&self) -> String {
        return self
            .content
            .iter()
            .filter(|b| b.get("type").and_then(|t| t.as_str()) == Some("text"))
            .filter_map(|b| b.get("text").and_then(|t| t.as_str()))
            .collect::<Vec<_>>()
            .join("");
    }
}

/// Where answers come from: the API, or a canned file for exercising the loop.
pub enum Backend {
    Api {
        key: String,
        base: String,
    },
    Fake {
        text: String,
    },
}

pub struct Client {
    pub backend: Backend,
    pub log: loga::Log,
}

/// A cacheable system block.
pub fn cached_block(text: &str) -> Value {
    json!({
        "type": "text",
        "text": text,
        "cache_control": {
            "type": "ephemeral"
        }
    })
}

/// Input/output token totals from a reply's `usage`, cache reads included in input.
pub fn tokens(usage: &Value) -> (u64, u64) {
    let g = |k: &str| usage.get(k).and_then(|v| v.as_u64()).unwrap_or(0);
    return (
        g("input_tokens") + g("cache_read_input_tokens") + g("cache_creation_input_tokens"),
        g("output_tokens"),
    );
}

impl Client {
    /// `system` is either a string or an array of text blocks (so stable prefixes can
    /// carry `cache_control`).
    pub async fn complete(&self, model: &str, system: &Value, messages: &[Message], max_tokens: u64) -> Result<Reply> {
        return match &self.backend {
            Backend::Fake { text } => Ok(Reply {
                content: vec![json!({
                    "type": "text",
                    "text": text
                })],
                stop_reason: Some("end_turn".into()),
                usage: Value::Null,
            }),
            Backend::Api { key, base } => {
                let body = json!({
                    "model": model,
                    "max_tokens": max_tokens,
                    "thinking": {
                        "type": "adaptive"
                    },
                    "system": system,
                    "messages": messages,
                });
                let url: Uri = format!("{base}/v1/messages").parse().context("api url")?;
                let mut headers = HeaderMap::new();
                headers.insert("x-api-key", HeaderValue::from_str(key)?);
                headers.insert("anthropic-version", HeaderValue::from_static(API_VERSION));
                headers.insert(http::header::CONTENT_TYPE, HeaderValue::from_static("application/json"));
                let limits =
                    htwrap::htreq::Limits::default()
                        .with_read_header_time(Duration::from_secs(600))
                        .with_read_body_time(Duration::from_secs(600))
                        .with_read_body_size(64 << 20);
                let mut conn = htwrap::htreq::connect(limits, &url).await.map_err(|e| anyhow!("connect: {e}"))?;
                let bytes =
                    htwrap::htreq::post(&self.log, limits, &mut conn, &url, &headers, serde_json::to_vec(&body)?)
                        .await
                        .map_err(|e| anyhow!("messages api: {e}"))?;
                let v: Value = serde_json::from_slice(&bytes).context("api response is not json")?;
                if v.get("type").and_then(|t| t.as_str()) == Some("error") {
                    bail!("api error: {}", v["error"]);
                }
                let reply: Reply = serde_json::from_value(v).context("unexpected api response shape")?;
                Ok(reply)
            },
        };
    }
}
