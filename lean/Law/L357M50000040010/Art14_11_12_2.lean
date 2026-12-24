import Horei
import Law.L356AC0000000059.Art13_4

/-! # 銀行法施行規則 第十四条の十一の十二の二（特定投資家以外の顧客への復帰申出をした法人に交付する書面の記載事項）

法第十三条の四において準用する金融商品取引法第三十四条の三第十一項（銀行が、特定投資家として取り扱われている
法人から再び特定投資家以外の顧客として取り扱うよう申出（同条第九項）を受けてこれを承諾する場合に、あらかじめ、
承諾をする日その他の内閣府令で定める事項を記載した書面を交付する義務）の「内閣府令で定める事項」
（第一号〜第三号）を符号化する。

読み方（関係による符号化。`Horei.Relation`）:

* 申出は法第十三条の四（Art13_4）の実体 `«銀行法».«第十三条の四_特定投資家として取り扱う申出»` であり、その経過は
  `«銀行法».«第十三条の四_第三十四条の三の申出の事実»` の事実（申出ごと）である。第十一項の書面は一の申出（第九項の
  申出がされたもの）について一度交付されるものなので、書面の記載は申出の事実として問い、状況
  `«第十四条の十一の十二の二の書面の記載の事実»` が法第十三条の四の状況を拡張する（参照符号化では書面の記録が
  申出の記録を含んでいた。）。規定は状況 `w` と申出 `r` を受け取る。
* 第一号の承諾日（第三十四条の三第十項の規定により承諾をする日）は、法第十三条の四の
  `«第十三条の四_第三十四条の三第九項の申出を承諾した日»` を用い、承諾をする日と書面に記載した日を比べて判断する。
* 本条は法第十三条の四の `«銀行法».«第十三条の四_第三十四条の三第十一項の事項を記載した»`（委任事項）に答える
  （`defines`）。書面を交付する義務そのものは法第十三条の四で符号化されている。
* 「特定預金等契約」（法第十三条の四）、「対象契約」（金融商品取引法第三十四条の三第二項）及び「法人」は、
  書面に記載すべき旨の内容を示す語であり、本条はある契約や者がそれに当たるかを判断しない。申出をした者は申出の
  事実（`«第十三条の四の特定投資家として取り扱う申出»`）がたどる。
-/


open Horei «銀行法»

namespace «銀行法施行規則»

instrument "357M50000040010" "357M50000040010_20260930_508M60000002086" "府省令" "銀行法施行規則"

/-! ## 事実 -/

/-- 第十四条の十一の十二の二: 特定投資家以外の顧客への復帰申出をした法人に交付する書面の記載に関する事実（申出
ごと）。申出の経過は法第十三条の四の状況による。 -/
@[provision "14_11_12_2/1", situation]
structure «第十四条の十一の十二の二の書面の記載の事実» extends «第十三条の四_第三十四条の三の申出の事実» where
  /-- 第一号: その申出について交付する書面に承諾日として記載した日（記載していなければ none）。 -/
  «第十四条の十一の十二の二_書面に承諾日として記載した日» :
    Ref «第十三条の四_特定投資家として取り扱う申出» → Option Date
  /-- 第二号: その申出について交付する書面に、対象契約が特定預金等契約である旨を記載したか。 -/
  «第十四条の十一の十二の二_対象契約が特定預金等契約である旨を記載した» :
    Ref «第十三条の四_特定投資家として取り扱う申出» → Bool
  /-- 第三号: その申出について交付する書面に、承諾日以後に対象契約の締結の勧誘又は締結をする場合において、第三十
  四条の三第九項の規定による申出をした法人を再び特定投資家以外の顧客として取り扱う旨を記載したか。 -/
  «第十四条の十一の十二の二_承諾日以後に申出をした法人を再び特定投資家以外の顧客として取り扱う旨を記載した» :
    Ref «第十三条の四_特定投資家として取り扱う申出» → Bool
attribute [provision "14_11_12_2/1/1", term "法第十三条の四において準用する金融商品取引法第三十四条の三第十項の規定により承諾をする日" en "the date of consent under Article 34-3, paragraph 10 of the Financial Instruments and Exchange Act as applied mutatis mutandis under Article 13-4 of the Act (as stated in the document)"] «銀行法施行規則».«第十四条の十一の十二の二の書面の記載の事実».«第十四条の十一の十二の二_書面に承諾日として記載した日»
attribute [provision "14_11_12_2/1/2", term "対象契約が特定預金等契約である旨" en "that the target contract is a specified deposit contract (stated in the document)"] «銀行法施行規則».«第十四条の十一の十二の二の書面の記載の事実».«第十四条の十一の十二の二_対象契約が特定預金等契約である旨を記載した»
attribute [provision "14_11_12_2/1/3", term "承諾日以後に対象契約の締結の勧誘又は締結をする場合において、法第十三条の四において準用する金融商品取引法第三十四条の三第九項の規定による申出をした法人を再び特定投資家以外の顧客として取り扱う旨" en "that, when soliciting or concluding a target contract on or after the consent date, the bank will again treat the corporation that made the request under Article 34-3, paragraph 9 of that Act as a customer other than a professional investor (stated in the document)"] «銀行法施行規則».«第十四条の十一の十二の二の書面の記載の事実».«第十四条の十一の十二の二_承諾日以後に申出をした法人を再び特定投資家以外の顧客として取り扱う旨を記載した»

/-! ## 第一号 承諾日 -/

/-- 第一号: 「承諾日」とは、法第十三条の四において準用する金融商品取引法第三十四条の三第十項の規定により承諾を
する日をいう（第三号において同じ。）。申出 r について承諾をしていなければ none。 -/
@[provision "14_11_12_2/1/1", term "法第十三条の四において準用する金融商品取引法第三十四条の三第十項の規定により承諾をする日（第三号において「承諾日」という"
    en "the date of consent under Article 34-3, paragraph 10 of the Financial Instruments and Exchange Act as applied mutatis mutandis under Article 13-4 of the Act (referred to in item 3 as the \"consent date\")"]
def «第十四条の十一の十二の二の承諾日» (w : «第十四条の十一の十二の二の書面の記載の事実»)
    (r : Ref «第十三条の四_特定投資家として取り扱う申出») : Option Date :=
  w.«第十三条の四_第三十四条の三第九項の申出を承諾した日» r

/-- 第一号: 承諾日を記載した（承諾をする日があり、書面に記載した日がその日である。）。 -/
@[provision "14_11_12_2/1/1", term "法第十三条の四において準用する金融商品取引法第三十四条の三第十項の規定により承諾をする日" en "the date of consent under Article 34-3, paragraph 10 of the Financial Instruments and Exchange Act as applied mutatis mutandis under Article 13-4 of the Act (stated in the document)"]
def «第十四条の十一の十二の二第一号の事項を記載した» (w : «第十四条の十一の十二の二の書面の記載の事実»)
    (r : Ref «第十三条の四_特定投資家として取り扱う申出») : Prop :=
  ∃ a, «第十四条の十一の十二の二の承諾日» w r = some a ∧
    w.«第十四条の十一の十二の二_書面に承諾日として記載した日» r = some a

instance (w : «第十四条の十一の十二の二の書面の記載の事実») (r : Ref «第十三条の四_特定投資家として取り扱う申出») :
    Decidable («第十四条の十一の十二の二第一号の事項を記載した» w r) := by
  unfold «第十四条の十一の十二の二第一号の事項を記載した»; infer_instance

/-! ## 第二号・第三号 -/

/-- 第二号: 対象契約が特定預金等契約である旨を記載した。 -/
@[provision "14_11_12_2/1/2", term "対象契約が特定預金等契約である旨" en "that the target contract is a specified deposit contract (stated in the document)"]
def «第十四条の十一の十二の二第二号の事項を記載した» (w : «第十四条の十一の十二の二の書面の記載の事実»)
    (r : Ref «第十三条の四_特定投資家として取り扱う申出») : Prop :=
  w.«第十四条の十一の十二の二_対象契約が特定預金等契約である旨を記載した» r = true

instance (w : «第十四条の十一の十二の二の書面の記載の事実») (r : Ref «第十三条の四_特定投資家として取り扱う申出») :
    Decidable («第十四条の十一の十二の二第二号の事項を記載した» w r) := by
  unfold «第十四条の十一の十二の二第二号の事項を記載した»; infer_instance

/-- 第三号: 承諾日以後に対象契約の締結の勧誘又は締結をする場合において、法第十三条の四において準用する金融商品
取引法第三十四条の三第九項の規定による申出をした法人を再び特定投資家以外の顧客として取り扱う旨を記載した。 -/
@[provision "14_11_12_2/1/3", term "承諾日以後に対象契約の締結の勧誘又は締結をする場合において、法第十三条の四において準用する金融商品取引法第三十四条の三第九項の規定による申出をした法人を再び特定投資家以外の顧客として取り扱う旨" en "that, when soliciting or concluding a target contract on or after the consent date, the bank will again treat the corporation that made the request under Article 34-3, paragraph 9 of that Act as a customer other than a professional investor (stated in the document)"]
def «第十四条の十一の十二の二第三号の事項を記載した» (w : «第十四条の十一の十二の二の書面の記載の事実»)
    (r : Ref «第十三条の四_特定投資家として取り扱う申出») : Prop :=
  w.«第十四条の十一の十二の二_承諾日以後に申出をした法人を再び特定投資家以外の顧客として取り扱う旨を記載した» r =
    true

instance (w : «第十四条の十一の十二の二の書面の記載の事実») (r : Ref «第十三条の四_特定投資家として取り扱う申出») :
    Decidable («第十四条の十一の十二の二第三号の事項を記載した» w r) := by
  unfold «第十四条の十一の十二の二第三号の事項を記載した»; infer_instance

/-! ## 第一項 -/

/-- 第一項: 法第十三条の四において準用する金融商品取引法第三十四条の三第十一項に規定する内閣府令で定める事項
は、次に掲げる事項とする。申出 r について交付する書面に第一号から第三号までの事項をすべて記載した。 -/
@[provision "14_11_12_2/1", term "法第十三条の四において準用する金融商品取引法第三十四条の三第十一項に規定する内閣府令で定める事項は、次に掲げる事項とする" en "the matters specified by Cabinet Office Order under Article 34-3, paragraph 11 of the Financial Instruments and Exchange Act as applied mutatis mutandis under Article 13-4 of the Act are the following", defines «銀行法».«第十三条の四_第三十四条の三第十一項の事項を記載した»]
def «第十四条の十一の十二の二の内閣府令で定める事項をすべて記載した»
    (w : «第十四条の十一の十二の二の書面の記載の事実»)
    (r : Ref «第十三条の四_特定投資家として取り扱う申出») : Prop :=
  «第十四条の十一の十二の二第一号の事項を記載した» w r ∧
  «第十四条の十一の十二の二第二号の事項を記載した» w r ∧
  «第十四条の十一の十二の二第三号の事項を記載した» w r

instance (w : «第十四条の十一の十二の二の書面の記載の事実») (r : Ref «第十三条の四_特定投資家として取り扱う申出») :
    Decidable («第十四条の十一の十二の二の内閣府令で定める事項をすべて記載した» w r) := by
  unfold «第十四条の十一の十二の二の内閣府令で定める事項をすべて記載した»; infer_instance

end «銀行法施行規則»
