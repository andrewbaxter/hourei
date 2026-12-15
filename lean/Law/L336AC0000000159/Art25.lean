import Horei
import Law.L336AC0000000159.Art15

/-!
# 割賦販売法 第二十五条（許可の失効） — 前払式割賦販売の営業の廃止による許可の失効

営業を廃止したかは `«第二十五条».«営業の廃止»` の入力とし、効果（許可が効力を失う）は業者
（`«前払式割賦販売業者»`）と組み合わせた述語とする。第二十七条第一項第四号が用いる。
-/

open Horei

namespace «割賦販売法»

instrument "336AC0000000159" "336AC0000000159_20250601_504AC0000000068" "法律" "割賦販売法"

namespace «第二十五条»

/-- 前払式割賦販売の営業の廃止に関する事実。 -/
@[provision "25/1"]
structure «営業の廃止» where
  /-- 前払式割賦販売の営業を廃止したか。 -/
  «前払式割賦販売の営業を廃止した» : Bool
  deriving Repr, DecidableEq
attribute [provision "25/1", term "前払式割賦販売の営業を廃止した" en "has discontinued the prepaid installment sale business"] «割賦販売法».«第二十五条».«営業の廃止».«前払式割賦販売の営業を廃止した»

/-- 第二十五条: 許可割賦販売業者が前払式割賦販売の営業を廃止したときは、許可は、その効力を失う。 -/
@[provision "25/1", term "許可の失効" paraphrase "許可は、その効力を失う" en "lapse of permission"]
def «許可が効力を失う» (x : «前払式割賦販売業者») (h : «営業の廃止») : Prop :=
  «許可割賦販売業者» x ∧ h.«前払式割賦販売の営業を廃止した» = true

instance (x : «前払式割賦販売業者») (h : «営業の廃止») : Decidable («許可が効力を失う» x h) := by
  unfold «許可が効力を失う»; infer_instance

end «第二十五条»

end «割賦販売法»
