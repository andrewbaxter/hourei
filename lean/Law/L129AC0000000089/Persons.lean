import Horei

/-!
# 民法 — 人（個人・法人・外国法人）: placeholder

民法 is not encoded yet and has no pinned snapshot (the instrument below has an
empty revision). This module exists because other instruments use 法人, 外国法人
and 個人 without defining them: the terms are declared here, where their
encoding belongs, as `status "external"` definitions over one input (`«人».«種別»`).

Rules in other instruments call `«民法».«法人»` and friends and never hold a
"法人である" input of their own. When 民法 (and 会社法 and the other laws under
which juridical persons are formed) is encoded, `«人»` gains the facts those
laws decide on and the bodies below become the real definitions; every rule
that uses the terms, and every form generated from them, then asks the finer
questions without being edited.

The article numbers (第三十三条 法人の成立等, 第三十五条 外国法人) name where the
terms are governed; they have not been checked against a snapshot.
-/

open Horei

namespace «民法»

instrument "129AC0000000089" "" "法律" "民法"

/-- 権利義務の主体の別。個人（自然人）、日本の法令により成立した法人、外国法人の
いずれか一つ。 -/
@[provision "33"]
inductive «人の種別» where
  /-- 個人（自然人）。 -/
  | «個人»
  /-- 法人（外国法人を除く。）。 -/
  | «内国法人»
  /-- 外国法人（外国の法令に準拠して設立された法人）。 -/
  | «外国法人»
  deriving Repr, DecidableEq

/-- 権利義務の主体である一人の者（個人又は法人）に関する事実。他の法令の規律は、
対象となる者をこの構造で受け取る。 -/
@[provision "33", party]
structure «人» where
  /-- 個人、法人（外国法人を除く。）、外国法人の別。 -/
  «種別» : «人の種別»
  deriving Repr, DecidableEq

/-- 法人（外国法人を含む。）である。 -/
@[provision "33", term "法人" en "juridical person" status "external"]
def «法人» (p : «人») : Prop :=
  p.«種別» = «人の種別».«内国法人» ∨ p.«種別» = «人の種別».«外国法人»

instance (p : «人») : Decidable («法人» p) := by
  unfold «法人»; infer_instance

/-- 外国法人である。 -/
@[provision "35", term "外国法人" en "foreign juridical person" status "external"]
def «外国法人» (p : «人») : Prop :=
  p.«種別» = «人の種別».«外国法人»

instance (p : «人») : Decidable («外国法人» p) := by
  unfold «外国法人»; infer_instance

/-- 個人（自然人）である。 -/
@[provision "33", term "個人" en "individual" status "external"]
def «個人» (p : «人») : Prop :=
  p.«種別» = «人の種別».«個人»

instance (p : «人») : Decidable («個人» p) := by
  unfold «個人»; infer_instance

end «民法»
