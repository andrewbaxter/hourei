import Horei
import Law.L129AC0000000089.Persons
import Law.L323AC0000000120.Organs
import Law.L336AC0000000159.Art15

/-!
# 割賦販売法 第十九条の二（帳簿の備付け） — 許可割賦販売業者の帳簿の備付け・記載・保存

許可割賦販売業者は、経済産業省令で定めるところにより、帳簿を備え、前払式割賦販売の契約について経済産業省令で
定める事項を記載し、保存しなければならない。期限の定めがないので、許可割賦販売業者である間、継続して負う義務
（`Deadline.continuing`）であり、特定の者に対して負うものではない（`owedTo := .none`）。帳簿の様式・保存期間等
（経済産業省令で定めるところ）と記載すべき事項は委任事項（割賦販売法施行規則）であり、帳簿がそれに従うかを
入力とする。

関係による符号化（`Horei.Relation`）:
* 帳簿は実体 `«第十九条の二の帳簿»` とする。その者が前払式割賦販売の契約について備える帳簿は人の事実
  `«前払式割賦販売の契約について備える帳簿»`（備えていなければ none）であり、「帳簿を備えている」はその帳簿が
  あることとする（その人の事実の名「帳簿を備え」）。記載・保存・省令どおりであるかは帳簿の事実とする（状況 `«第十九条の二の事実»`。第十一条の
  `«前払式割賦販売の事実»` を拡張する。）。参照符号化の `«事実»`（`«前払式割賦販売業者»` の記録と帳簿の記録の組）
  と `«帳簿»` の記録は廃した。
* 規則はその者（`Ref «民法».«人»`）を受け取る。許可割賦販売業者であるかは第十五条の `«許可割賦販売業者»` による。
* 義務の内容（帳簿を備え、記載し、保存している）は主体の地位を問わない定義
  `«帳簿を備え記載し保存している»` とし、第三十五条の三の六十二の準用（前払式特定取引業者）が同じ帳簿の実体と
  事実を用いることができるようにした（同条の移行では、前払式特定取引の契約について備える帳簿の人の事実を置き、
  この定義の帳簿についての部分 `«経済産業省令で定めるところによる»`・`«帳簿が記載し保存されている»` を呼ぶこと。）。
* 用語の移行（文言の範囲）: 参照符号化の `«帳簿を備えている»`（帳簿があることを言い換えただけで、どこからも
  用いられない。）は削除した。
* 参照符号化の `lint: allow field-is-defined`・`duplicate-field`（帳簿の記録の欄と第二十四条・第三十五条の三の
  四十二の同名の欄の区別）は、欄の名を本条の帳簿の事実として改めたので削除した。
-/

open Horei

namespace «割賦販売法»

instrument "336AC0000000159" "336AC0000000159_20250601_504AC0000000068" "法律" "割賦販売法"

namespace «第十九条の二»

/-! ## 事実 -/

/-- 第十九条の二: 許可割賦販売業者が備える一の帳簿。 -/
@[provision "19_2/1", term "帳簿" en "books", entity]
structure «第十九条の二の帳簿» where
  deriving Repr, DecidableEq

/-- 第十九条の二の判断に必要な、許可割賦販売業者が備える帳簿に関する事実（人ごと、帳簿ごと）。許可を受けて
いるかは第十一条の事実による。 -/
@[provision "19_2/1", situation]
structure «第十九条の二の事実» extends «前払式割賦販売の事実» where
  /-- その者が前払式割賦販売の契約について備えている帳簿（備えていなければ none）。 -/
  «前払式割賦販売の契約について備える帳簿» : Ref «民法».«人» → Option (Ref «第十九条の二の帳簿»)
  /-- その帳簿に前払式割賦販売の契約について経済産業省令で定める事項を記載しているか（委任事項）。 -/
  «帳簿に経済産業省令で定める事項を記載している» : Ref «第十九条の二の帳簿» → Bool
  /-- その帳簿を保存しているか。 -/
  «帳簿を保存している» : Ref «第十九条の二の帳簿» → Bool
  /-- その帳簿の備付け・記載・保存が経済産業省令で定めるところによるか（委任事項）。 -/
  «帳簿が経済産業省令で定めるところによる» : Ref «第十九条の二の帳簿» → Bool
attribute [provision "19_2/1", term "帳簿を備え" en "keep books"] «割賦販売法».«第十九条の二».«第十九条の二の事実».«前払式割賦販売の契約について備える帳簿»
attribute [provision "19_2/1", term "前払式割賦販売の契約について経済産業省令で定める事項を記載し" en "has entered the matters specified by Order of the Ministry of Economy, Trade and Industry concerning prepaid installment sale contracts"] «割賦販売法».«第十九条の二».«第十九条の二の事実».«帳簿に経済産業省令で定める事項を記載している»
attribute [provision "19_2/1", term "経済産業省令で定めるところにより" en "as specified by Order of the Ministry of Economy, Trade and Industry"] «割賦販売法».«第十九条の二».«第十九条の二の事実».«帳簿が経済産業省令で定めるところによる»
attribute [provision "19_2/1", term "これを保存" en "preserve them"] «割賦販売法».«第十九条の二».«第十九条の二の事実».«帳簿を保存している»

/-! ## 委任事項 -/

/-- 前払式割賦販売の契約について経済産業省令で定める事項（割賦販売法施行規則が定める。）を記載している。 -/
@[provision "19_2/1", term "前払式割賦販売の契約について経済産業省令で定める事項を記載し" en "enter the matters specified by Order of the Ministry of Economy, Trade and Industry concerning prepaid installment sale contracts" status "delegated"]
def «経済産業省令で定める事項を記載している» (w : «第十九条の二の事実»)
    («帳簿» : Ref «第十九条の二の帳簿») : Prop :=
  w.«帳簿に経済産業省令で定める事項を記載している» «帳簿» = true

instance (w : «第十九条の二の事実») (b : Ref «第十九条の二の帳簿») :
    Decidable («経済産業省令で定める事項を記載している» w b) := by
  unfold «経済産業省令で定める事項を記載している»; infer_instance

/-- 経済産業省令で定めるところ（帳簿の備付け・保存の方法、期間。割賦販売法施行規則が定める。）による。 -/
@[provision "19_2/1", term "経済産業省令で定めるところにより" en "as specified by Order of the Ministry of Economy, Trade and Industry" status "delegated"]
def «経済産業省令で定めるところによる» (w : «第十九条の二の事実»)
    («帳簿» : Ref «第十九条の二の帳簿») : Prop :=
  w.«帳簿が経済産業省令で定めるところによる» «帳簿» = true

instance (w : «第十九条の二の事実») (b : Ref «第十九条の二の帳簿») :
    Decidable («経済産業省令で定めるところによる» w b) := by
  unfold «経済産業省令で定めるところによる»; infer_instance

/-! ## 第一項 -/

/-- 第十九条の二: その帳簿に、前払式割賦販売の契約について経済産業省令で定める事項を記載し、これを保存して
いる。 -/
@[provision "19_2/1", term "前払式割賦販売の契約について経済産業省令で定める事項を記載し、これを保存"
    en "enter the matters specified by Order of the Ministry of Economy, Trade and Industry concerning prepaid installment sale contracts and preserve them"]
def «帳簿が記載し保存されている» (w : «第十九条の二の事実») («帳簿» : Ref «第十九条の二の帳簿») : Prop :=
  «経済産業省令で定める事項を記載している» w «帳簿» ∧
  w.«帳簿を保存している» «帳簿» = true

instance (w : «第十九条の二の事実») (b : Ref «第十九条の二の帳簿») :
    Decidable («帳簿が記載し保存されている» w b) := by
  unfold «帳簿が記載し保存されている»; infer_instance

/-- 第十九条の二: 義務の内容（主体の地位を問わない）。経済産業省令で定めるところにより、帳簿を備え、前払式
割賦販売の契約について経済産業省令で定める事項を記載し、これを保存している（帳簿を備えていなければ
該当しない。）。 -/
@[provision "19_2/1", term "経済産業省令で定めるところにより、帳簿を備え、前払式割賦販売の契約について経済産業省令で定める事項を記載し、これを保存"
    en "keep books, enter in them the matters specified by Order of the Ministry of Economy, Trade and Industry concerning prepaid installment sale contracts and preserve them, as specified by Order of the Ministry of Economy, Trade and Industry"]
def «帳簿を備え記載し保存している» (w : «第十九条の二の事実») («帳簿を備える者» : Ref «民法».«人») :
    Prop :=
  match w.«前払式割賦販売の契約について備える帳簿» «帳簿を備える者» with
  | some «帳簿» => «経済産業省令で定めるところによる» w «帳簿» ∧ «帳簿が記載し保存されている» w «帳簿»
  | none => False

instance (w : «第十九条の二の事実») (p : Ref «民法».«人») :
    Decidable («帳簿を備え記載し保存している» w p) := by
  unfold «帳簿を備え記載し保存している»
  split <;> infer_instance

/-- 第十九条の二: 許可割賦販売業者は、経済産業省令で定めるところにより、帳簿を備え、前払式割賦販売の契約について
経済産業省令で定める事項を記載し、これを保存しなければならない（期限の定めがないので継続して負い、特定の者に
対して負うものではない。）。 -/
@[provision "19_2/1", term "許可割賦販売業者は、経済産業省令で定めるところにより、帳簿を備え、前払式割賦販売の契約について経済産業省令で定める事項を記載し、これを保存しなければならない"
    en "a licensed installment seller must keep books, enter in them the matters specified by Order of the Ministry of Economy, Trade and Industry concerning prepaid installment sale contracts and preserve them, as specified by Order of the Ministry of Economy, Trade and Industry"]
def «帳簿の備付けの義務» (w : «第十九条の二の事実») («許可割賦販売業者» : Ref «民法».«人») :
    Option (Duty «民法».«人» «国家行政組織法».«行政機関») :=
  if «割賦販売法».«許可割賦販売業者» w.«to前払式割賦販売の事実» «許可割賦販売業者» then
    some { obligor := .person «許可割賦販売業者», owedTo := .none, deadline := .continuing }
  else none

/-- 第十九条の二: 義務が生じるときは、経済産業省令で定めるところにより、帳簿を備え、省令で定める事項を記載し、
保存している。 -/
@[provision "19_2/1", term "経済産業省令で定めるところにより、帳簿を備え、前払式割賦販売の契約について経済産業省令で定める事項を記載し、これを保存しなければならない"
    en "must keep books, enter the prescribed matters and preserve them, as specified by Order of the Ministry of Economy, Trade and Industry"]
def «帳簿の備付けの義務を履行している» (w : «第十九条の二の事実»)
    («許可割賦販売業者» : Ref «民法».«人») : Prop :=
  ∀ _d ∈ («帳簿の備付けの義務» w «許可割賦販売業者»).toList,
    «帳簿を備え記載し保存している» w «許可割賦販売業者»

instance (w : «第十九条の二の事実») (p : Ref «民法».«人») :
    Decidable («帳簿の備付けの義務を履行している» w p) := by
  unfold «帳簿の備付けの義務を履行している»; infer_instance

end «第十九条の二»

end «割賦販売法»
