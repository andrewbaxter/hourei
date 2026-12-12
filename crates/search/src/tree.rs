#[cfg(test)]
mod tests {
    use {
        serde_json::json,
        super::*,
    };

    #[test]
    fn subtrees_are_ranges() {
        let root = json!({
            "tag": "LawBody",
            "children":[{
                "tag": "Article",
                "path": "1",
                "decls":["a", "b"],
                "children":[{
                    "tag": "Paragraph",
                    "path": "1/1"
                }, {
                    "tag": "Paragraph",
                    "path": "1/2",
                    "decls":["c"]
                },]
            }, {
                "tag": "Article",
                "path": "2"
            },]
        });
        assert_eq!(size(&root), 8);
        assert_eq!(range(&root, 10, "1"), Some((11, 17)));
        assert_eq!(range(&root, 10, "1/1"), Some((14, 15)));
        assert_eq!(range(&root, 10, "1/2"), Some((15, 17)));
        assert_eq!(range(&root, 10, "2"), Some((17, 18)));
        assert_eq!(range(&root, 10, "3"), None);
    }
}

use serde_json::Value as Json;

pub fn children(n: &Json) -> &[Json] {
    return n.get("children").and_then(|c| c.as_array()).map(Vec::as_slice).unwrap_or(&[]);
}

pub fn decls(n: &Json) -> Vec<&str> {
    return n
        .get("decls")
        .and_then(|d| d.as_array())
        .map(|a| a.iter().filter_map(|v| v.as_str()).collect())
        .unwrap_or_default();
}

pub fn range(root: &Json, first: u32, path: &str) -> Option<(u32, u32)> {
    fn go(n: &Json, id: u32, path: &str) -> Result<(u32, u32), u32> {
        let size = size(n);
        if n.get("path").and_then(|p| p.as_str()) == Some(path) {
            return Ok((id, id + size));
        }
        let mut next = id + 1 + decls(n).len() as u32;
        for c in children(n) {
            match go(c, next, path) {
                Ok(r) => return Ok(r),
                Err(after) => next = after,
            }
        }
        return Err(id + size);
    }

    return go(root, first, path).ok();
}

pub fn size(n: &Json) -> u32 {
    return 1 + decls(n).len() as u32 + children(n).iter().map(size).sum::<u32>();
}
