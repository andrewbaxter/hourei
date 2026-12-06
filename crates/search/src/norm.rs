#[cfg(test)]
mod tests {
    use super::*;

    fn n(s: &str) -> String {
        return normalize(s).chars.into_iter().collect();
    }

    #[test]
    fn numerals_width_case_and_space() {
        assert_eq!(n("第五十二条の六十一の五"), "第52条の61の5");
        assert_eq!(n("第５２条の６１の５"), "第52条の61の5");
        assert_eq!(n("千二百三十四"), "1234");
        assert_eq!(n("三万五千"), "35000");
        assert_eq!(n("二〇二四年"), "2024年");
        assert_eq!(n("第十条"), "第10条");
        assert_eq!(n("百条"), "100条");
        assert_eq!(n("«銀行法».«Bank Act»"), "銀行法.bankact");
        assert_eq!(n("第七章の六　電子決済等代行業"), "第7章の6電子決済等代行業");
    }

    #[test]
    fn spans_map_back_to_the_source() {
        let s = "第五十二条";
        let m = normalize(s);
        let (a, b) = m.find(&['5', '2']).unwrap();
        let (x, y) = m.source_range(a, b);
        assert_eq!(&s[x .. y], "五十二");
        let (a, b) = m.find(&['条']).unwrap();
        let (x, y) = m.source_range(a, b);
        assert_eq!(&s[x .. y], "条");
    }
}

fn kanji_digit(c: char) -> Option<u64> {
    return Some(match c {
        '〇' | '零' => 0,
        '一' => 1,
        '二' => 2,
        '三' => 3,
        '四' => 4,
        '五' => 5,
        '六' => 6,
        '七' => 7,
        '八' => 8,
        '九' => 9,
        _ => return None,
    });
}

fn kanji_unit(c: char) -> Option<u64> {
    return Some(match c {
        '十' => 10,
        '百' => 100,
        '千' => 1000,
        '万' => 10_000,
        _ => return None,
    });
}

pub fn normalize(s: &str) -> Normalized {
    let mut out = Normalized::default();
    let mut it = s.char_indices().peekable();
    while let Some((i, c)) = it.next() {
        if kanji_digit(c).is_some() || kanji_unit(c).is_some() {
            let mut run = vec![c];
            let mut end = i + c.len_utf8();
            while let Some(&(j, d)) = it.peek() {
                if kanji_digit(d).is_some() || kanji_unit(d).is_some() {
                    run.push(d);
                    end = j + d.len_utf8();
                    it.next();
                } else {
                    break;
                }
            }
            let value = if run.iter().all(|c| kanji_digit(*c).is_some()) {
                run.iter().fold(0u64, |v, c| v.saturating_mul(10).saturating_add(kanji_digit(*c).unwrap()))
            } else {
                let (mut total, mut section, mut digit) = (0u64, 0u64, None::<u64>);
                for &c in &run {
                    if let Some(d) = kanji_digit(c) {
                        digit = Some(digit.map_or(d, |p| p.saturating_mul(10).saturating_add(d)));
                    } else if c == '万' {
                        total =
                            total.saturating_add(
                                section.saturating_add(digit.unwrap_or(0)).max(1).saturating_mul(10_000),
                            );
                        section = 0;
                        digit = None;
                    } else if let Some(u) = kanji_unit(c) {
                        section = section.saturating_add(digit.unwrap_or(1).saturating_mul(u));
                        digit = None;
                    }
                }
                total.saturating_add(section).saturating_add(digit.unwrap_or(0))
            };
            for digit in value.to_string().chars() {
                out.chars.push(digit);
                out.spans.push((i, end));
            }
            continue;
        }
        let n = match c {
            '\u{FF01}' ..= '\u{FF5E}' => char::from_u32(c as u32 - 0xFEE0).unwrap_or(c),
            _ => c,
        };
        if !(n.is_whitespace() || n == '«' || n == '»') {
            out.chars.push(n.to_ascii_lowercase());
            out.spans.push((i, i + c.len_utf8()));
        }
    }
    return out;
}

#[derive(Debug, Clone, Default, PartialEq, Eq)]
pub struct Normalized {
    pub chars: Vec<char>,
    pub spans: Vec<(usize, usize)>,
}

impl Normalized {
    pub fn find(&self, needle: &[char]) -> Option<(usize, usize)> {
        if needle.is_empty() || needle.len() > self.chars.len() {
            return None;
        }
        return self.chars.windows(needle.len()).position(|w| w == needle).map(|i| (i, i + needle.len()));
    }

    pub fn source_range(&self, start: usize, end: usize) -> (usize, usize) {
        return (self.spans[start].0, self.spans[end - 1].1);
    }
}

pub fn tokens(chars: &[char], single: bool, out: &mut std::collections::BTreeSet<String>) {
    for w in chars.windows(2) {
        out.insert(w.iter().collect());
    }
    if single {
        for c in chars {
            out.insert(c.to_string());
        }
    }
}
