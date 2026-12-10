#[cfg(test)]
mod tests {
    use super::*;

    #[test]
    fn exact_numbers_round_trip_without_json_floats() {
        let n: Nat = "184467440737095516160000000000000000000".parse().unwrap();
        let encoded = serde_json::to_string(&n).unwrap();
        assert_eq!(encoded, "\"184467440737095516160000000000000000000\"");
        assert_eq!(serde_json::from_str::<Nat>(&encoded).unwrap(), n);
        assert_eq!(serde_json::from_str::<Nat>("42").unwrap(), Nat::from(42u64));
        for (text, canonical) in [("0.05", "1/20"), ("-2.50", "-5/2"), ("6/8", "3/4"), ("17", "17")] {
            let r: Rat = text.parse().unwrap();
            assert_eq!(r.to_string(), canonical);
            assert_eq!(serde_json::from_str::<Rat>(&serde_json::to_string(&r).unwrap()).unwrap(), r);
        }
    }

    #[test]
    fn rational_rounding_matches_lean_floor_and_ceiling() {
        for (text, floor, ceil) in [("7/3", "2", "3"), ("-7/3", "-3", "-2"), ("2", "2", "2")] {
            let r: Rat = text.parse().unwrap();
            assert_eq!(r.floor().to_string(), floor);
            assert_eq!(r.ceil().to_string(), ceil);
        }
    }
}

use {
    num_bigint::{
        BigInt,
        BigUint,
    },
    num_rational::BigRational,
    num_traits::{
        Euclid,
        Zero,
    },
    serde::{
        Deserialize,
        Deserializer,
        Serialize,
        Serializer,
        de,
    },
    std::{
        fmt,
        ops::Deref,
        str::FromStr,
    },
};

macro_rules! int_from{
    ($($t: ty), * $(,) ?) => {
        $(impl From <$t > for Int {
            fn from(value: $t) -> Self {
                Self(BigInt::from(value))
            }
        }) *
    };
}

macro_rules! nat_from{
    ($($t: ty), * $(,) ?) => {
        $(impl From <$t > for Nat {
            fn from(value: $t) -> Self {
                Self(BigUint::from(value))
            }
        }) *
    };
}

int_from!(i8, i16, i32, i64, i128, isize, u8, u16, u32, u64, u128, usize);

nat_from!(u8, u16, u32, u64, u128, usize);

//# genemichaels-norm-skip
#[derive(Debug, Clone, Default, PartialEq, Eq, PartialOrd, Ord, Hash)]
pub struct Int(pub BigInt);

impl Deref for Int {
    type Target = BigInt;

    fn deref(&self) -> &Self::Target {
        return &self.0;
    }
}

impl fmt::Display for Int {
    fn fmt(&self, f: &mut fmt::Formatter<'_>) -> fmt::Result {
        return self.0.fmt(f);
    }
}

impl From<Nat> for Int {
    fn from(value: Nat) -> Self {
        return Self(BigInt::from(value.0));
    }
}

impl FromStr for Int {
    type Err = <BigInt as FromStr>::Err;

    fn from_str(s: &str) -> Result<Self, Self::Err> {
        return s.parse().map(Self);
    }
}

impl Serialize for Int {
    fn serialize<S: Serializer>(&self, s: S) -> Result<S::Ok, S::Error> {
        return s.collect_str(self);
    }
}

impl<'de> Deserialize<'de> for Int {
    fn deserialize<D: Deserializer<'de>>(d: D) -> Result<Self, D::Error> {
        return d.deserialize_any(IntVisitor);
    }
}
struct IntVisitor;

impl de::Visitor<'_> for IntVisitor {
    type Value = Int;

    fn expecting(&self, f: &mut fmt::Formatter<'_>) -> fmt::Result {
        return f.write_str("a decimal integer string");
    }

    fn visit_i64<E: de::Error>(self, v: i64) -> Result<Int, E> {
        return Ok(Int::from(v));
    }

    fn visit_str<E: de::Error>(self, v: &str) -> Result<Int, E> {
        return v.parse().map_err(E::custom);
    }

    fn visit_string<E: de::Error>(self, v: String) -> Result<Int, E> {
        return self.visit_str(&v);
    }

    fn visit_u64<E: de::Error>(self, v: u64) -> Result<Int, E> {
        return Ok(Int::from(v));
    }
}

//# genemichaels-norm-skip
#[derive(Debug, Clone, Default, PartialEq, Eq, PartialOrd, Ord, Hash)]
pub struct Nat(pub BigUint);

impl Deref for Nat {
    type Target = BigUint;

    fn deref(&self) -> &Self::Target {
        return &self.0;
    }
}

impl fmt::Display for Nat {
    fn fmt(&self, f: &mut fmt::Formatter<'_>) -> fmt::Result {
        return self.0.fmt(f);
    }
}

impl FromStr for Nat {
    type Err = <BigUint as FromStr>::Err;

    fn from_str(s: &str) -> Result<Self, Self::Err> {
        return s.parse().map(Self);
    }
}

impl Serialize for Nat {
    fn serialize<S: Serializer>(&self, s: S) -> Result<S::Ok, S::Error> {
        return s.collect_str(self);
    }
}

impl<'de> Deserialize<'de> for Nat {
    fn deserialize<D: Deserializer<'de>>(d: D) -> Result<Self, D::Error> {
        return d.deserialize_any(NatVisitor);
    }
}
struct NatVisitor;

impl de::Visitor<'_> for NatVisitor {
    type Value = Nat;

    fn expecting(&self, f: &mut fmt::Formatter<'_>) -> fmt::Result {
        return f.write_str("a nonnegative decimal integer string");
    }

    fn visit_i64<E: de::Error>(self, v: i64) -> Result<Nat, E> {
        return u64::try_from(v).map(Nat::from).map_err(|_| E::custom("a natural number cannot be negative"));
    }

    fn visit_str<E: de::Error>(self, v: &str) -> Result<Nat, E> {
        return v.parse().map_err(E::custom);
    }

    fn visit_string<E: de::Error>(self, v: String) -> Result<Nat, E> {
        return self.visit_str(&v);
    }

    fn visit_u64<E: de::Error>(self, v: u64) -> Result<Nat, E> {
        return Ok(Nat::from(v));
    }
}

//# genemichaels-norm-skip
#[derive(Debug, Clone, Default, PartialEq, Eq, PartialOrd, Ord, Hash)]
pub struct Rat(pub BigRational);

impl Rat {
    pub fn ceil(&self) -> Int {
        let floor = self.floor();
        return if self.0.is_integer() {
            floor
        } else {
            Int(floor.0 + 1)
        };
    }

    pub fn denominator(&self) -> Nat {
        return Nat(self.0.denom().to_biguint().expect("positive denominator"));
    }

    pub fn floor(&self) -> Int {
        return Int(self.0.numer().div_euclid(self.0.denom()));
    }

    pub fn new(numerator: Int, denominator: Nat) -> Self {
        return if denominator.is_zero() {
            Self(BigRational::zero())
        } else {
            Self(BigRational::new(numerator.0, BigInt::from(denominator.0)))
        };
    }

    pub fn numerator(&self) -> Int {
        return Int(self.0.numer().clone());
    }
}

impl Deref for Rat {
    type Target = BigRational;

    fn deref(&self) -> &Self::Target {
        return &self.0;
    }
}

impl fmt::Display for Rat {
    fn fmt(&self, f: &mut fmt::Formatter<'_>) -> fmt::Result {
        return if self.0.is_integer() {
            self.0.numer().fmt(f)
        } else {
            write!(f, "{}/{}", self.0.numer(), self.0.denom())
        };
    }
}

impl From<Int> for Rat {
    fn from(value: Int) -> Self {
        return Self(BigRational::from_integer(value.0));
    }
}

impl From<Nat> for Rat {
    fn from(value: Nat) -> Self {
        return Self(BigRational::from_integer(BigInt::from(value.0)));
    }
}

impl FromStr for Rat {
    type Err = String;

    fn from_str(s: &str) -> Result<Self, Self::Err> {
        if let Some((n, d)) = s.split_once('/') {
            if d.contains('/') {
                return Err("a rational has only one '/'".into());
            }
            let n: Int = n.parse().map_err(|e| format!("invalid numerator: {e}"))?;
            let d: Nat = d.parse().map_err(|e| format!("invalid denominator: {e}"))?;
            if d.is_zero() {
                return Err("a rational denominator must be positive".into());
            }
            return Ok(Self::new(n, d));
        }
        let (negative, unsigned) =
            s.strip_prefix('-').map(|s| (true, s)).unwrap_or((false, s.strip_prefix('+').unwrap_or(s)));
        return if let Some((whole, fraction)) = unsigned.split_once('.') {
            if whole.is_empty() && fraction.is_empty() || fraction.contains('.') ||
                !whole.bytes().all(|b| b.is_ascii_digit()) ||
                !fraction.bytes().all(|b| b.is_ascii_digit()) {
                return Err(format!("invalid exact decimal {s:?}"));
            }
            let digits = format!("{whole}{fraction}");
            let numerator: Int = digits.parse().map_err(|e| format!("invalid decimal: {e}"))?;
            let numerator = if negative {
                Int(-numerator.0)
            } else {
                numerator
            };
            let denominator = Nat(BigUint::from(10u8).pow(fraction.len() as u32));
            Ok(Self::new(numerator, denominator))
        } else {
            let value: Int = s.parse().map_err(|e| format!("invalid rational: {e}"))?;
            Ok(value.into())
        };
    }
}

impl Serialize for Rat {
    fn serialize<S: Serializer>(&self, s: S) -> Result<S::Ok, S::Error> {
        return s.collect_str(self);
    }
}

impl<'de> Deserialize<'de> for Rat {
    fn deserialize<D: Deserializer<'de>>(d: D) -> Result<Self, D::Error> {
        return d.deserialize_any(RatVisitor);
    }
}
struct RatVisitor;

impl de::Visitor<'_> for RatVisitor {
    type Value = Rat;

    fn expecting(&self, f: &mut fmt::Formatter<'_>) -> fmt::Result {
        return f.write_str("an exact integer, decimal, or numerator/denominator string");
    }

    fn visit_i64<E: de::Error>(self, v: i64) -> Result<Rat, E> {
        return Ok(Rat::from(Int::from(v)));
    }

    fn visit_str<E: de::Error>(self, v: &str) -> Result<Rat, E> {
        return v.parse().map_err(E::custom);
    }

    fn visit_string<E: de::Error>(self, v: String) -> Result<Rat, E> {
        return self.visit_str(&v);
    }

    fn visit_u64<E: de::Error>(self, v: u64) -> Result<Rat, E> {
        return Ok(Rat::from(Int::from(v)));
    }
}
