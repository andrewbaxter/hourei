import Horei

/-!
# 割賦販売法 第三十五条の十五（経済産業省令への委任） — 指定並びに指定受託機関の業務、財務及び会計に関し必要な事項の経済産業省令への委任

この章（第三章の四）に定めるもののほか、指定並びに指定受託機関の業務、財務及び会計に関し必要な
事項は、経済産業省令で定める。

* 委任の範囲（指定、指定受託機関の業務・財務・会計に関する事項で、この章に定めるもの以外のもの）
  を事項の別として問い、経済産業省令で定める事項であるかは `status "delegated"` の入力とする。
  割賦販売法施行規則が符号化されたときは、その定義が本条の語を `defines` で埋める。
-/

open Horei

namespace «割賦販売法»

instrument "336AC0000000159" "336AC0000000159_20250601_504AC0000000068" "法律" "割賦販売法"

/-! ## 第三十五条の十五 -/

/-- 第三十五条の十五: 事項が関する対象。 -/
@[provision "35_15/1"]
inductive «第三十五条の十五の事項の対象» where
  /-- 指定。 -/
  | «指定»
  /-- 指定受託機関の業務。 -/
  | «指定受託機関の業務»
  /-- 指定受託機関の財務。 -/
  | «指定受託機関の財務»
  /-- 指定受託機関の会計。 -/
  | «指定受託機関の会計»
  /-- その他。 -/
  | «その他»
  deriving Repr, DecidableEq

/-- 第三十五条の十五: 一の事項に関する事実。 -/
@[provision "35_15/1"]
structure «第三十五条の十五の事項» where
  /-- その事項が関する対象。 -/
  «対象» : «第三十五条の十五の事項の対象»
  /-- この章（第三章の四）に定めるものであるか。 -/
  «この章に定めるものである» : Bool
  /-- 経済産業省令で定める必要な事項であるか（委任事項）。 -/
  «経済産業省令で定める必要な事項である» : Bool
  deriving Repr, DecidableEq
attribute [provision "35_15/1", term "対象" paraphrase "指定並びに指定受託機関の業務、財務及び会計に関し" en "subject matter"] «割賦販売法».«第三十五条の十五の事項».«対象»
attribute [provision "35_15/1", term "この章に定めるものである" paraphrase "この章に定めるもの" en "is provided for in this Chapter"] «割賦販売法».«第三十五条の十五の事項».«この章に定めるものである»

/-- 第三十五条の十五: 経済産業省令で定める必要な事項（委任事項。施行規則が符号化されるまでは入力。）。 -/
@[provision "35_15/1", term "指定並びに指定受託機関の業務、財務及び会計に関し必要な事項" en "necessary matters concerning designation and the business, finance and accounting of designated trust institutions" status "delegated"]
def «第三十五条の十五_経済産業省令で定める事項» (m : «第三十五条の十五の事項») : Prop :=
  m.«経済産業省令で定める必要な事項である» = true

instance (m : «第三十五条の十五の事項») : Decidable («第三十五条の十五_経済産業省令で定める事項» m) := by
  unfold «第三十五条の十五_経済産業省令で定める事項»; infer_instance

/-- 第三十五条の十五: この章に定めるもののほか、指定並びに指定受託機関の業務、財務及び会計に関し
必要な事項は、経済産業省令で定める（その事項は委任の範囲にあり、経済産業省令で定められている。）。 -/
@[provision "35_15/1", term "経済産業省令への委任" context "指定受託機関" paraphrase "経済産業省令で定める" en "delegation to Ordinance of METI (designated trust institutions)"]
def «第三十五条の十五により経済産業省令で定める事項» (m : «第三十五条の十五の事項») : Prop :=
  m.«この章に定めるものである» = false ∧ m.«対象» ≠ .«その他» ∧
  «第三十五条の十五_経済産業省令で定める事項» m

instance (m : «第三十五条の十五の事項») : Decidable («第三十五条の十五により経済産業省令で定める事項» m) := by
  unfold «第三十五条の十五により経済産業省令で定める事項»; infer_instance

end «割賦販売法»
