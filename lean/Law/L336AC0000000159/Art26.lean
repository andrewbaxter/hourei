import Horei
import Law.L323AC0000000120.Organs
import Law.L336AC0000000159.Art24
import Law.L336AC0000000159.Art25

/-!
# 割賦販売法 第二十六条（廃止の届出） — 前払式割賦販売の営業の廃止の届出と、その公示（第二十四条の準用）

* 第一項: 営業を廃止したかは第二十五条の事実 `«前払式割賦販売の営業を廃止した»` による。許可割賦販売業者は、
  遅滞なく、その旨を経済産業大臣に届け出なければならない（遅滞なく届け出たかは判断を要する事項として入力。）。
* 第二項: 第二十四条の準用。第二十四条の公示の原因（第二十条・第二十三条の処分）が前項の届出に置き換わるため、
  同条の `«公示の義務»` はそのまま呼べず、届出があつたときの公示の義務をここで書く（`applies "24/1"`）。
  公示は第二十四条の実体 `«第二十四条».«第二十四条の公示»` で、経済産業省令で定めるところによるかは
  `«第二十四条».«経済産業省令で定めるところによる»` による。

読み方（関係による符号化。`Horei.Relation`）:

* 許可割賦販売業者は人（`Ref «民法».«人»`）であり、規定はこれを `«許可割賦販売業者»` として受け取る。状況
  `«第二十六条の事実»` は第二十五条の事実（許可を受けているか、営業を廃止したか）、第二十四条の公示の事実（公示の
  日と方法）及び第四十八条の権限の事実を拡張する。届出の日、遅滞なく届け出たか、届出についてした公示（すべて）は
  その者の事実である。参照符号化の `«事実»`（業者の記録、廃止の記録、公示の記録を値として持つもの）は廃した。
* 第一項の届出は経済産業大臣に対するものであり、届出を受ける権限（`«第二十六条第一項の届出の受理の権限»`、
  `named% "割賦販売法第二十六条第一項の届出の受理"`）を第四十八条により行使する行政機関（`«第四十八条_行使者»`）に
  対して負う。第二項の公示の義務は、準用する第二十四条の公示の権限（`«第二十六条第二項の公示の権限»`、
  `named% "割賦販売法第二十六条第二項において準用する第二十四条の公示"`）を第四十八条により行使する行政機関が負い、
  特定の者に対して負うものではない（期限の定めはない。）。
* 参照符号化の `lint: allow duplicate-field`（第三十五条の三の三十三の届出の事実との重複）は、同条が移行されて
  いないので外した（本条の事実は `«第二十六条_…»` の名を持つ。）。
-/

open Horei

namespace «割賦販売法»

instrument "336AC0000000159" "336AC0000000159_20250601_504AC0000000068" "法律" "割賦販売法"

namespace «第二十六条»

/-! ## 権限と事実 -/

/-- 第一項: 営業の廃止の届出を受ける経済産業大臣の権限。 -/
@[provision "26/1", term "経済産業大臣"
    en "Minister of Economy, Trade and Industry (authority to receive the notification of discontinuance)"]
def «第二十六条第一項の届出の受理の権限» : Ref «第四十八条の権限» := named% "割賦販売法第二十六条第一項の届出の受理"

/-- 第二項: 前項の規定による届出があつた場合に準用する第二十四条の公示の権限。 -/
@[provision "26/2", applies "24/1", term "公示し" en "give public notice (of the notified discontinuance)"]
def «第二十六条第二項の公示の権限» : Ref «第四十八条の権限» :=
  named% "割賦販売法第二十六条第二項において準用する第二十四条の公示"

/-- 第二十六条の判断に必要な、許可割賦販売業者の営業の廃止とその届出・公示に関する事実（人ごと）。 -/
@[provision "26", situation]
structure «第二十六条の事実» extends «第二十五条».«第二十五条の事実», «第二十四条».«第二十四条の公示の事実»,
    «第四十八条の権限の事実» where
  /-- 第一項: 廃止の旨を経済産業大臣に届け出た日（届け出ていなければ none）。 -/
  «第二十六条_廃止の届出の日» : Ref «民法».«人» → Option Date
  /-- 第一項: 届出が遅滞なくされたか（判断を要する事項）。 -/
  «第二十六条_廃止の届出が遅滞なくされた» : Ref «民法».«人» → Bool
  /-- 第二項: その者の届出についてした公示（すべて）。 -/
  «第二十六条_廃止の届出の公示» : Ref «民法».«人» → List (Ref «第二十四条».«第二十四条の公示»)
attribute [provision "26/1", term "その旨を経済産業大臣に届け出" en "date of notifying the Minister of Economy, Trade and Industry of the discontinuance"] «割賦販売法».«第二十六条».«第二十六条の事実».«第二十六条_廃止の届出の日»
attribute [provision "26/1", term "遅滞なく" en "without delay (whether the notification was made without delay)" status "open"] «割賦販売法».«第二十六条».«第二十六条の事実».«第二十六条_廃止の届出が遅滞なくされた»
attribute [provision "26/2", applies "24/1", term "その旨を公示し" actor "経済産業大臣" en "public notices given of the notified discontinuance"] «割賦販売法».«第二十六条».«第二十六条の事実».«第二十六条_廃止の届出の公示»

/-! ## 第一項 -/

/-- 第一項: 許可割賦販売業者が、前払式割賦販売の営業を廃止した。 -/
@[provision "26/1", term "許可割賦販売業者は、前払式割賦販売の営業を廃止したときは"
    en "when a licensed installment seller has discontinued the prepaid installment sale business"]
def «許可割賦販売業者が営業を廃止した» (w : «第二十六条の事実») («許可割賦販売業者» : Ref «民法».«人») : Prop :=
  «割賦販売法».«許可割賦販売業者» w.«to前払式割賦販売の事実» «許可割賦販売業者» ∧
  w.«前払式割賦販売の営業を廃止した» «許可割賦販売業者» = true

instance (w : «第二十六条の事実») (p : Ref «民法».«人») :
    Decidable («許可割賦販売業者が営業を廃止した» w p) := by
  unfold «許可割賦販売業者が営業を廃止した»; infer_instance

/-- 第一項: 許可割賦販売業者は、前払式割賦販売の営業を廃止したときは、遅滞なく、その旨を経済産業大臣に届け出なければ
ならない（届出を受ける権限を第四十八条により行使する行政機関に対して負う。）。 -/
@[provision "26/1", term "許可割賦販売業者は、前払式割賦販売の営業を廃止したときは、遅滞なく、その旨を経済産業大臣に届け出なければならない"
    en "when a licensed installment seller has discontinued the prepaid installment sale business, it must notify the Minister of Economy, Trade and Industry thereof without delay"]
def «第一項の義務» (w : «第二十六条の事実») («許可割賦販売業者» : Ref «民法».«人») :
    Option (Duty «民法».«人» «国家行政組織法».«行政機関») :=
  if «許可割賦販売業者が営業を廃止した» w «許可割賦販売業者» then
    some { obligor := .person «許可割賦販売業者»
           owedTo := .organ («第四十八条_行使者» w.«to第四十八条の権限の事実»
             «第二十六条第一項の届出の受理の権限» «許可割賦販売業者»)
           deadline := .withoutDelay }
  else none

/-- 第一項の義務が生じたときは、遅滞なく届け出た。 -/
@[provision "26/1", term "遅滞なく、その旨を経済産業大臣に届け出"
    en "notified the Minister of Economy, Trade and Industry thereof without delay"]
def «第一項の義務を履行した» (w : «第二十六条の事実») («許可割賦販売業者» : Ref «民法».«人») : Prop :=
  ∀ d ∈ («第一項の義務» w «許可割賦販売業者»).toList,
    ∃ f ∈ (w.«第二十六条_廃止の届出の日» «許可割賦販売業者»).toList,
      d.deadline.metBy f (w.«第二十六条_廃止の届出が遅滞なくされた» «許可割賦販売業者») = true

instance (w : «第二十六条の事実») (p : Ref «民法».«人») : Decidable («第一項の義務を履行した» w p) := by
  unfold «第一項の義務を履行した»; infer_instance

/-! ## 第二項 -/

/-- 第二項: 前項の規定による届出があつた。 -/
@[provision "26/2", term "前項の規定による届出があつた" en "the notification under the preceding paragraph has been made"]
def «前項の規定による届出があつた» (w : «第二十六条の事実») («許可割賦販売業者» : Ref «民法».«人») : Prop :=
  «許可割賦販売業者が営業を廃止した» w «許可割賦販売業者» ∧
  (w.«第二十六条_廃止の届出の日» «許可割賦販売業者»).isSome = true

instance (w : «第二十六条の事実») (p : Ref «民法».«人») : Decidable («前項の規定による届出があつた» w p) := by
  unfold «前項の規定による届出があつた»; infer_instance

/-- 第二項: 第二十四条の規定は、前項の規定による届出があつた場合に準用する。経済産業大臣は、届出があつたときは、
経済産業省令で定めるところにより、その旨を公示しなければならない（公示の権限を第四十八条により行使する行政機関が
負う。期限の定めはなく、特定の者に対して負うものではない。）。 -/
@[provision "26/2", applies "24/1", term "第二十四条の規定は、前項の規定による届出があつた場合に準用する"
    en "Article 24 applies mutatis mutandis where the notification under the preceding paragraph has been made (duty of public notice)"]
def «第二項_第二十四条の準用» (w : «第二十六条の事実») («許可割賦販売業者» : Ref «民法».«人») :
    Option (Duty «民法».«人» «国家行政組織法».«行政機関») :=
  if «前項の規定による届出があつた» w «許可割賦販売業者» then
    some { obligor := .organ («第四十八条_行使者» w.«to第四十八条の権限の事実»
             «第二十六条第二項の公示の権限» «許可割賦販売業者»)
           owedTo := .none
           deadline := .continuing }
  else none

/-- 第二項の義務が生じたときは、経済産業省令で定めるところにより公示した。 -/
@[provision "26/2", applies "24/1", term "経済産業省令で定めるところにより、その旨を公示し"
    en "gave public notice thereof as prescribed by Order of the Ministry of Economy, Trade and Industry"]
def «第二項の義務を履行した» (w : «第二十六条の事実») («許可割賦販売業者» : Ref «民法».«人») : Prop :=
  ∀ _d ∈ («第二項_第二十四条の準用» w «許可割賦販売業者»).toList,
    ∃ k ∈ w.«第二十六条_廃止の届出の公示» «許可割賦販売業者»,
      «第二十四条».«経済産業省令で定めるところによる» w.«to第二十四条の公示の事実» k

instance (w : «第二十六条の事実») (p : Ref «民法».«人») : Decidable («第二項の義務を履行した» w p) := by
  unfold «第二項の義務を履行した»; infer_instance

end «第二十六条»

end «割賦販売法»
