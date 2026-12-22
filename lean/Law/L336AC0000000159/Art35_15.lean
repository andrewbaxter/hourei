import Horei

/-!
# 割賦販売法 第三十五条の十五（経済産業省令への委任） — 指定並びに指定受託機関の業務、財務及び会計に関し必要な事項の経済産業省令への委任

この章（第三章の四）に定めるもののほか、指定並びに指定受託機関の業務、財務及び会計に関し必要な
事項は、経済産業省令で定める。

* 委任の範囲（指定、指定受託機関の業務・財務・会計に関する事項で、この章に定めるもの以外のもの）
  を事項についての事実として問い、経済産業省令で定める事項であるかは `status "delegated"` の入力とする。
  割賦販売法施行規則が符号化されたときは、その定義が本条の語を `defines` で埋める。

関係による符号化（`Horei.Relation`）: 一の事項は実体（`«第三十五条の十五の事項»`）であり、それが指定並びに
指定受託機関の業務、財務及び会計に関するものであるか、この章に定めるものであるか及び経済産業省令で定める必要な事項であるかは、その事項についての事実
（`«第三十五条の十五の事項の事実»`）として問う。規定は事項を `«事項»` として受け取る。本条はどの指定受託機関の事項であるかを判断に用いないので、
指定受託機関（人）との関係は置かない。
-/

open Horei

namespace «割賦販売法»

instrument "336AC0000000159" "336AC0000000159_20250601_504AC0000000068" "法律" "割賦販売法"

/-! ## 第三十五条の十五 -/

/-- 第三十五条の十五: 経済産業省令で定めるかが問われる一の事項。 -/
@[provision "35_15/1", term "事項" en "matter", entity]
structure «第三十五条の十五の事項» where
  deriving Repr, DecidableEq

/-- 第三十五条の十五: 事項に関する事実。 -/
@[provision "35_15/1", situation]
structure «第三十五条の十五の事項の事実» where
  /-- その事項がこの章（第三章の四）に定めるものであるか。 -/
  «この章に定めるもの» : Ref «第三十五条の十五の事項» → Bool
  /-- その事項が指定並びに指定受託機関の業務、財務及び会計に関するものであるか。 -/
  «指定並びに指定受託機関の業務、財務及び会計に関し» : Ref «第三十五条の十五の事項» → Bool
  /-- その事項が経済産業省令で定める必要な事項であるか（委任事項）。 -/
  «経済産業省令で定める必要な事項である» : Ref «第三十五条の十五の事項» → Bool
attribute [provision "35_15/1", term "この章に定めるもの" en "what is provided for in this Chapter"] «割賦販売法».«第三十五条の十五の事項の事実».«この章に定めるもの»
attribute [provision "35_15/1", term "指定並びに指定受託機関の業務、財務及び会計に関し" en "concerning designation and the business, finance and accounting of designated trust institutions"] «割賦販売法».«第三十五条の十五の事項の事実».«指定並びに指定受託機関の業務、財務及び会計に関し»
attribute [provision "35_15/1", term "指定並びに指定受託機関の業務、財務及び会計に関し必要な事項" en "necessary matters concerning designation and the business, finance and accounting of designated trust institutions"] «割賦販売法».«第三十五条の十五の事項の事実».«経済産業省令で定める必要な事項である»

/-- 第三十五条の十五: 経済産業省令で定める必要な事項（委任事項。施行規則が符号化されるまでは入力。）。 -/
@[provision "35_15/1", term "指定並びに指定受託機関の業務、財務及び会計に関し必要な事項" en "necessary matters concerning designation and the business, finance and accounting of designated trust institutions" status "delegated"]
def «第三十五条の十五_経済産業省令で定める事項» (w : «第三十五条の十五の事項の事実»)
    («事項» : Ref «第三十五条の十五の事項») : Prop :=
  w.«経済産業省令で定める必要な事項である» «事項» = true

instance (w : «第三十五条の十五の事項の事実») (m : Ref «第三十五条の十五の事項») :
    Decidable («第三十五条の十五_経済産業省令で定める事項» w m) := by
  unfold «第三十五条の十五_経済産業省令で定める事項»; infer_instance

/-- 第三十五条の十五: この章に定めるもののほか、指定並びに指定受託機関の業務、財務及び会計に関し
必要な事項は、経済産業省令で定める（その事項は委任の範囲にあり、経済産業省令で定められている。）。 -/
@[provision "35_15/1", term "この章に定めるもののほか、指定並びに指定受託機関の業務、財務及び会計に関し必要な事項は、経済産業省令で定める" en "beyond what is provided for in this Chapter, necessary matters concerning designation and the business, finance and accounting of designated trust institutions are specified by Order of the Ministry of Economy, Trade and Industry"]
def «第三十五条の十五により経済産業省令で定める事項» (w : «第三十五条の十五の事項の事実»)
    («事項» : Ref «第三十五条の十五の事項») : Prop :=
  w.«この章に定めるもの» «事項» = false ∧
  w.«指定並びに指定受託機関の業務、財務及び会計に関し» «事項» = true ∧
  «第三十五条の十五_経済産業省令で定める事項» w «事項»

instance (w : «第三十五条の十五の事項の事実») (m : Ref «第三十五条の十五の事項») :
    Decidable («第三十五条の十五により経済産業省令で定める事項» w m) := by
  unfold «第三十五条の十五により経済産業省令で定める事項»; infer_instance

end «割賦販売法»
