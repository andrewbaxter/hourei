import Horei
import Law.L323AC0000000120.Organs
import Law.L336AC0000000159.Art18_3

/-!
# 割賦販売法 第二十二条の二（営業保証金及び前受業務保証金の保管替え等） — 主たる営業所の移転による供託所の変更

* 許可割賦販売業者の主たる営業所の所在地の変更によりそのもよりの供託所が変更したときに、供託している営業保証金
  又は前受業務保証金の一件ごと（供託した者は許可割賦販売業者又は供託委託契約（第十八条の三第四項、
  `«第十八条の三».«有効な供託委託契約»`）の受託者）について判断する。
* 第一項: 金銭のみをもつて供託している場合、供託した者は、遅滞なく、費用を予納して、供託している供託所に対し
  保管替えを請求しなければならない。義務者は供託した者（許可割賦販売業者又は受託者）であり、一の定義
  `«第一項の義務»` とする。
* 第二項: 第十七条第二項に規定する有価証券（`«第十七条».«経済産業省令で定める有価証券»`）又はその有価証券及び金銭
  をもつて許可割賦販売業者が供託している場合、遅滞なく、同額を変更後の最寄りの供託所に供託しなければならない
  （新たな供託により充てた額が従前の額以上であることと読む。）。その供託をしたときは、法務省令・経済産業省令で
  定めるところにより（委任事項、入力）、従前の供託所の保証金を取り戻すことができる。
* 第三項: 第十七条第二項の準用（新たな供託に充てる有価証券と額）。
* 遅滞なくしたかは判断を要する事項として入力する。

読み方（関係による符号化。`Horei.Relation`）:

* 許可割賦販売業者と受託者は人（`Ref «民法».«人»`）であり、許可割賦販売業者であるかは第十五条の
  `«許可割賦販売業者»` で判断する。状況は第十八条の三の `«第十八条の三の事実»`（第十六条の供託、第十七条の供託物、
  供託委託契約を含む。）を拡張する。参照符号化の記録 `«事実»`（業者の記録を持つ。）・`«供託»`・`«供託した者»`
  （供託委託契約の記録を持つ。）は廃し、次の事実に分解した。
* 供託している営業保証金又は前受業務保証金の一件は、第十六条の供託の実体（`«第十六条».«営業保証金の供託»`）で
  あり（第十八条の三と同じ。）、供託物は第十六条の `«第十六条_供託物»`、供託した者は第十六条の `«第十六条_した供託»`
  （その者がした供託）による。受託者がした供託は、供託委託契約に基づく供託として、その契約を供託の事実
  （`«第二十二条の二_供託委託契約»`）とする（業者自らの供託では none）。
* 主たる営業所の所在地の変更によりもよりの供託所が変更したかは業者の事実、供託している供託所は供託の事実（行政
  機関。第一項の請求はこれに対して行う。）、保管替えの請求、費用の予納、取戻しは供託の事実である。
* 第二項の新たな供託は、それ自体第十六条の供託の実体（`«第二十二条の二_新たな供託»`）であり、供託した日と供託物は
  第十六条の事実で問う（参照符号化は従前の供託の記録に新たな供託の日と供託物を持たせていた。）。新たな供託が
  所在地変更後の主たる営業所の最寄りの供託所にされたことは、第十六条の `«第一項_もよりの供託所への供託»` で
  確かめる（参照符号化はこれを問うていなかつた。）。
* 受託者の供託が当該許可割賦販売業者のための供託委託契約によることは、規定が業者・受託者・供託を引数として
  受け取るときの前提とする（第十八条の三は契約の委託者を基準日ごとの事実としてのみ持つ。）。
-/

open Horei

namespace «割賦販売法»

instrument "336AC0000000159" "336AC0000000159_20250601_504AC0000000068" "法律" "割賦販売法"

namespace «第二十二条の二»

/-! ## 事実 -/

/-- 第二十二条の二の判断に必要な、許可割賦販売業者の主たる営業所の移転と、供託している営業保証金又は前受業務
保証金の保管替え・新たな供託・取戻しに関する事実。 -/
@[provision "22_2", situation]
structure «第二十二条の二の事実» extends «第十八条の三».«第十八条の三の事実» where
  /-- 第一項・第二項: その許可割賦販売業者の主たる営業所の所在地について変更があつたためそのもよりの供託所が
  変更したか。 -/
  «第二十二条の二_もよりの供託所が変更した» : Ref «民法».«人» → Bool
  /-- 第一項: その供託をした供託所（営業保証金又は前受業務保証金を供託している供託所）。 -/
  «第二十二条の二_供託している供託所» : Ref «第十六条».«営業保証金の供託» → Ref «国家行政組織法».«行政機関»
  /-- 第一項: その供託が供託委託契約の受託者による供託であるときは、その供託委託契約（許可割賦販売業者自らの
  供託であるときは none）。 -/
  «第二十二条の二_供託委託契約» :
    Ref «第十六条».«営業保証金の供託» → Option (Ref «第十八条の三».«第十八条の三の供託委託契約»)
  /-- 第一項: 従前の供託所に対しその保証金の保管替えを請求した日（請求していなければ none）。 -/
  «第二十二条の二_保管替えを請求した日» : Ref «第十六条».«営業保証金の供託» → Option Date
  /-- 第一項: 費用を予納したか。 -/
  «第二十二条の二_費用を予納した» : Ref «第十六条».«営業保証金の供託» → Bool
  /-- 第一項: 請求が遅滞なくされたか（判断を要する事項）。 -/
  «第二十二条の二_保管替えの請求が遅滞なくされた» : Ref «第十六条».«営業保証金の供託» → Bool
  /-- 第二項: その保証金と同額の保証金として所在地変更後の主たる営業所の最寄りの供託所にした供託（していなければ
  none）。 -/
  «第二十二条の二_新たな供託» :
    Ref «第十六条».«営業保証金の供託» → Option (Ref «第十六条».«営業保証金の供託»)
  /-- 第二項: 新たな供託が遅滞なくされたか（判断を要する事項）。 -/
  «第二十二条の二_新たな供託が遅滞なくされた» : Ref «第十六条».«営業保証金の供託» → Bool
  /-- 第二項: 従前の供託所の保証金の取戻しが法務省令・経済産業省令で定めるところによるか（委任事項）。 -/
  «第二十二条の二_従前の保証金の取戻しが省令で定めるところによる» : Ref «第十六条».«営業保証金の供託» → Bool
attribute [provision "22_2/2", term "法務省令・経済産業省令で定めるところ" en "as specified by Order of the Ministry of Justice and the Ministry of Economy, Trade and Industry (the recovery)" status "delegated"] «割賦販売法».«第二十二条の二».«第二十二条の二の事実».«第二十二条の二_従前の保証金の取戻しが省令で定めるところによる»
attribute [provision "22_2/1", term "主たる営業所の所在地について変更があつたためそのもよりの供託所が変更した" en "the nearest deposit office has changed because the location of the principal business office changed"] «割賦販売法».«第二十二条の二».«第二十二条の二の事実».«第二十二条の二_もよりの供託所が変更した»
attribute [provision "22_2/1", term "供託している供託所" en "deposit office at which the deposit is held"] «割賦販売法».«第二十二条の二».«第二十二条の二の事実».«第二十二条の二_供託している供託所»
attribute [provision "22_2/1", term "供託委託契約" en "deposit entrustment contract"] «割賦販売法».«第二十二条の二».«第二十二条の二の事実».«第二十二条の二_供託委託契約»
attribute [provision "22_2/1", term "保管替えを請求" en "request the transfer of custody (date)"] «割賦販売法».«第二十二条の二».«第二十二条の二の事実».«第二十二条の二_保管替えを請求した日»
attribute [provision "22_2/1", term "費用を予納" en "pay the expenses in advance"] «割賦販売法».«第二十二条の二».«第二十二条の二の事実».«第二十二条の二_費用を予納した»
attribute [provision "22_2/1", term "遅滞なく" en "without delay"] «割賦販売法».«第二十二条の二».«第二十二条の二の事実».«第二十二条の二_保管替えの請求が遅滞なくされた»
attribute [provision "22_2/2", term "同額の営業保証金又は前受業務保証金" en "business security deposit or advance business security deposit of the same amount"] «割賦販売法».«第二十二条の二».«第二十二条の二の事実».«第二十二条の二_新たな供託»
attribute [provision "22_2/2", term "遅滞なく" en "without delay"] «割賦販売法».«第二十二条の二».«第二十二条の二の事実».«第二十二条の二_新たな供託が遅滞なくされた»

/-! ## 共通 -/

/-- 許可割賦販売業者の主たる営業所の所在地について変更があつたためそのもよりの供託所が変更した。 -/
@[provision "22_2/1", term "許可割賦販売業者の主たる営業所の所在地について変更があつたためそのもよりの供託所が変更した" en "the nearest deposit office of the licensed instalment seller's principal business office has changed because its location changed"]
def «もよりの供託所が変更した» (w : «第二十二条の二の事実») («許可割賦販売業者» : Ref «民法».«人») : Prop :=
  «割賦販売法».«許可割賦販売業者» w.«to前払式割賦販売の事実» «許可割賦販売業者» ∧
  w.«第二十二条の二_もよりの供託所が変更した» «許可割賦販売業者» = true

instance (w : «第二十二条の二の事実») (p : Ref «民法».«人») : Decidable («もよりの供託所が変更した» w p) := by
  unfold «もよりの供託所が変更した»; infer_instance

/-- 供託物が第十七条第二項に規定する有価証券である。 -/
@[provision "22_2/2", term "第十七条第二項に規定する有価証券" en "securities prescribed in Article 17(2)"]
def «第十七条第二項に規定する有価証券である» (w : «第二十二条の二の事実») (m : Ref «第十七条».«供託物») : Prop :=
  w.«供託物の種類» m = .«有価証券» ∧ «第十七条».«経済産業省令で定める有価証券» w.«to第十七条の事実» m

instance (w : «第二十二条の二の事実») (m : Ref «第十七条».«供託物») :
    Decidable («第十七条第二項に規定する有価証券である» w m) := by
  unfold «第十七条第二項に規定する有価証券である»; infer_instance

/-- 第一項: 金銭のみをもつて供託している。 -/
@[provision "22_2/1", term "金銭のみをもつて営業保証金又は前受業務保証金を供託している" en "has deposited the business security deposit or advance business security deposit in money only"]
def «金銭のみをもつて供託している» (w : «第二十二条の二の事実») («供託» : Ref «第十六条».«営業保証金の供託») :
    Prop :=
  ∀ m ∈ w.«第十六条_供託物» «供託», w.«供託物の種類» m = .«金銭»

instance (w : «第二十二条の二の事実») (g : Ref «第十六条».«営業保証金の供託») :
    Decidable («金銭のみをもつて供託している» w g) := by
  unfold «金銭のみをもつて供託している»; infer_instance

/-- 第二項: 第十七条第二項に規定する有価証券又はその有価証券及び金銭をもつて供託している。 -/
@[provision "22_2/2", term "第十七条第二項に規定する有価証券又はその有価証券及び金銭をもつて営業保証金又は前受業務保証金を供託している" en "has deposited the business security deposit or advance business security deposit in securities prescribed in Article 17(2), or in such securities and money"]
def «有価証券をもつて供託している» (w : «第二十二条の二の事実») («供託» : Ref «第十六条».«営業保証金の供託») :
    Prop :=
  ∃ m ∈ w.«第十六条_供託物» «供託», «第十七条第二項に規定する有価証券である» w m

instance (w : «第二十二条の二の事実») (g : Ref «第十六条».«営業保証金の供託») :
    Decidable («有価証券をもつて供託している» w g) := by
  unfold «有価証券をもつて供託している»; infer_instance

/-- 許可割賦販売業者が自ら供託した保証金である（その者がした供託で、供託委託契約によるものでない。）。 -/
@[provision "22_2/1", term "許可割賦販売業者" context "許可割賦販売業者又は供託委託契約の受託者は" en "licensed instalment seller (that made the deposit itself)"]
def «許可割賦販売業者が供託した» (w : «第二十二条の二の事実») («許可割賦販売業者» : Ref «民法».«人»)
    («供託» : Ref «第十六条».«営業保証金の供託») : Prop :=
  «供託» ∈ w.«第十六条_した供託» «許可割賦販売業者» ∧ (w.«第二十二条の二_供託委託契約» «供託»).isNone = true

instance (w : «第二十二条の二の事実») (p : Ref «民法».«人») (g : Ref «第十六条».«営業保証金の供託») :
    Decidable («許可割賦販売業者が供託した» w p g) := by
  unfold «許可割賦販売業者が供託した»; infer_instance

/-- 供託委託契約の受託者が供託した保証金である（その者がした供託で、その者を受託者とする供託委託契約による
もの。）。 -/
@[provision "22_2/1", term "供託委託契約の受託者" en "trustee under a deposit entrustment contract (that made the deposit)"]
def «受託者が供託した» (w : «第二十二条の二の事実») («受託者» : Ref «民法».«人»)
    («供託» : Ref «第十六条».«営業保証金の供託») : Prop :=
  «供託» ∈ w.«第十六条_した供託» «受託者» ∧
  ∃ k ∈ (w.«第二十二条の二_供託委託契約» «供託»).toList,
    «第十八条の三».«有効な供託委託契約» w.«to第十八条の三の事実» k ∧ w.«第十八条の三_受託者» k = «受託者»

instance (w : «第二十二条の二の事実») (p : Ref «民法».«人») (g : Ref «第十六条».«営業保証金の供託») :
    Decidable («受託者が供託した» w p g) := by
  unfold «受託者が供託した»; infer_instance

/-! ## 第一項 -/

/-- 第一項: 保管替えの請求の義務が生ずる場合（金銭のみをもつて供託している場合において、もよりの供託所が変更した）。 -/
@[provision "22_2/1", term "金銭のみをもつて営業保証金又は前受業務保証金を供託している場合において、許可割賦販売業者の主たる営業所の所在地について変更があつたためそのもよりの供託所が変更したときは" en "where the deposit is made in money only and the nearest deposit office has changed because the location of the licensed instalment seller's principal business office changed"]
def «第一項の場合» (w : «第二十二条の二の事実») («許可割賦販売業者» : Ref «民法».«人»)
    («供託» : Ref «第十六条».«営業保証金の供託») : Prop :=
  «もよりの供託所が変更した» w «許可割賦販売業者» ∧ «金銭のみをもつて供託している» w «供託»

instance (w : «第二十二条の二の事実») (p : Ref «民法».«人») (g : Ref «第十六条».«営業保証金の供託») :
    Decidable («第一項の場合» w p g) := by
  unfold «第一項の場合»; infer_instance

/-- 第一項: 許可割賦販売業者又は供託委託契約の受託者は、金銭のみをもつて営業保証金又は前受業務保証金を供託している
場合において、…もよりの供託所が変更したときは、遅滞なく、営業保証金又は前受業務保証金を供託している供託所に対し、
費用を予納して、…保管替えを請求しなければならない（義務者はその供託をした者で、その供託所に対して負う。）。 -/
@[provision "22_2/1", term "許可割賦販売業者又は供託委託契約の受託者は、金銭のみをもつて営業保証金又は前受業務保証金を供託している場合において、許可割賦販売業者の主たる営業所の所在地について変更があつたためそのもよりの供託所が変更したときは、遅滞なく、営業保証金又は前受業務保証金を供託している供託所に対し、費用を予納して、所在地変更後の許可割賦販売業者の主たる営業所のもよりの供託所への営業保証金又は前受業務保証金の保管替えを請求しなければならない" en "a licensed instalment seller or the trustee under a deposit entrustment contract that has deposited in money only shall, without delay, request the deposit office to transfer custody of the deposit to the deposit office nearest to the new principal business office, paying the expenses in advance, where the nearest deposit office has changed"]
def «第一項の義務» (w : «第二十二条の二の事実») («許可割賦販売業者» «受託者» : Ref «民法».«人»)
    («供託» : Ref «第十六条».«営業保証金の供託») : Option (Duty «民法».«人» «国家行政組織法».«行政機関») :=
  if «第一項の場合» w «許可割賦販売業者» «供託» then
    if «許可割賦販売業者が供託した» w «許可割賦販売業者» «供託» then
      some { obligor := .person «許可割賦販売業者»
             owedTo := .organ (w.«第二十二条の二_供託している供託所» «供託»)
             deadline := .withoutDelay }
    else if «受託者が供託した» w «受託者» «供託» then
      some { obligor := .person «受託者»
             owedTo := .organ (w.«第二十二条の二_供託している供託所» «供託»)
             deadline := .withoutDelay }
    else none
  else none

/-- 第一項の義務が生じたときは、遅滞なく、費用を予納して保管替えを請求した。 -/
@[provision "22_2/1", term "費用を予納して、所在地変更後の許可割賦販売業者の主たる営業所のもよりの供託所への営業保証金又は前受業務保証金の保管替えを請求" en "has requested the transfer of custody to the deposit office nearest to the new principal business office, paying the expenses in advance (performing the duty)"]
def «第一項の義務を履行した» (w : «第二十二条の二の事実») («許可割賦販売業者» «受託者» : Ref «民法».«人»)
    («供託» : Ref «第十六条».«営業保証金の供託») : Prop :=
  ∀ d ∈ («第一項の義務» w «許可割賦販売業者» «受託者» «供託»).toList,
    (∃ f ∈ (w.«第二十二条の二_保管替えを請求した日» «供託»).toList,
      d.deadline.metBy f (w.«第二十二条の二_保管替えの請求が遅滞なくされた» «供託») = true) ∧
    w.«第二十二条の二_費用を予納した» «供託» = true

instance (w : «第二十二条の二の事実») (p q : Ref «民法».«人») (g : Ref «第十六条».«営業保証金の供託») :
    Decidable («第一項の義務を履行した» w p q g) := by
  unfold «第一項の義務を履行した»; infer_instance

/-! ## 第二項・第三項 -/

/-- 第三項: 第十七条第二項の規定は、前項の規定により供託する場合に準用する。新たな供託の供託物により充てた額
（新たな供託がなければ零）。 -/
@[provision "22_2/3", applies "17/2", term "第十七条第二項の規定は、前項の規定により供託する場合に準用する" en "Article 17(2) applies mutatis mutandis to a deposit under the preceding paragraph (amount applied by the new deposit)"]
def «第三項_第十七条第二項の準用» (w : «第二十二条の二の事実») («供託» : Ref «第十六条».«営業保証金の供託») :
    Nat :=
  match w.«第二十二条の二_新たな供託» «供託» with
  | some n => «第十七条».«供託物により充てた額» w.«to第十七条の事実» (w.«第十六条_供託物» n)
  | none => 0

/-- 第二項: 許可割賦販売業者が、有価証券又はその有価証券及び金銭をもつて供託している場合において、もよりの供託所が
変更した。 -/
@[provision "22_2/2", term "第十七条第二項に規定する有価証券又はその有価証券及び金銭をもつて営業保証金又は前受業務保証金を供託している場合において、主たる営業所の所在地について変更があつたためその最寄りの供託所が変更したときは" en "where the deposit is made in securities prescribed in Article 17(2), or in such securities and money, and the nearest deposit office has changed because the location of the principal business office changed"]
def «第二項の場合» (w : «第二十二条の二の事実») («許可割賦販売業者» : Ref «民法».«人»)
    («供託» : Ref «第十六条».«営業保証金の供託») : Prop :=
  «もよりの供託所が変更した» w «許可割賦販売業者» ∧
  «許可割賦販売業者が供託した» w «許可割賦販売業者» «供託» ∧
  «有価証券をもつて供託している» w «供託»

instance (w : «第二十二条の二の事実») (p : Ref «民法».«人») (g : Ref «第十六条».«営業保証金の供託») :
    Decidable («第二項の場合» w p g) := by
  unfold «第二項の場合»; infer_instance

/-- 第二項: …遅滞なく、当該営業保証金又は前受業務保証金の額と同額の営業保証金又は前受業務保証金を所在地変更後の
主たる営業所の最寄りの供託所に供託しなければならない（特定の者に対して負うものではない。）。 -/
@[provision "22_2/2", term "許可割賦販売業者は、第十七条第二項に規定する有価証券又はその有価証券及び金銭をもつて営業保証金又は前受業務保証金を供託している場合において、主たる営業所の所在地について変更があつたためその最寄りの供託所が変更したときは、遅滞なく、当該営業保証金又は前受業務保証金の額と同額の営業保証金又は前受業務保証金を所在地変更後の主たる営業所の最寄りの供託所に供託しなければならない" en "a licensed instalment seller that has deposited in securities shall, where the nearest deposit office has changed, deposit without delay a security deposit of the same amount at the deposit office nearest to the new principal business office"]
def «第二項の義務» (w : «第二十二条の二の事実») («許可割賦販売業者» : Ref «民法».«人»)
    («供託» : Ref «第十六条».«営業保証金の供託») : Option (Duty «民法».«人» «国家行政組織法».«行政機関») :=
  if «第二項の場合» w «許可割賦販売業者» «供託» then
    some { obligor := .person «許可割賦販売業者», owedTo := .none, deadline := .withoutDelay }
  else none

/-- 第二項・第三項: 新たな供託が所在地変更後の主たる営業所の最寄りの供託所にされ、その供託物により充てた額が
従前の供託物により充てた額以上である（同額の供託）。 -/
@[provision "22_2/2", term "当該営業保証金又は前受業務保証金の額と同額の営業保証金又は前受業務保証金を所在地変更後の主たる営業所の最寄りの供託所に供託" en "deposited a security deposit of the same amount as that deposit at the deposit office nearest to the new principal business office"]
def «同額を供託した» (w : «第二十二条の二の事実») («供託» : Ref «第十六条».«営業保証金の供託») : Prop :=
  (∃ n ∈ (w.«第二十二条の二_新たな供託» «供託»).toList,
    «第十六条».«第一項_もよりの供託所への供託» w.«to第十六条の事実» n) ∧
  «第十七条».«供託物により充てた額» w.«to第十七条の事実» (w.«第十六条_供託物» «供託») ≤
    «第三項_第十七条第二項の準用» w «供託»

instance (w : «第二十二条の二の事実») (g : Ref «第十六条».«営業保証金の供託») :
    Decidable («同額を供託した» w g) := by
  unfold «同額を供託した»; infer_instance

/-- 第二項の義務が生じたときは、遅滞なく、同額を新たに供託した。 -/
@[provision "22_2/2", term "遅滞なく、当該営業保証金又は前受業務保証金の額と同額の営業保証金又は前受業務保証金を所在地変更後の主たる営業所の最寄りの供託所に供託" en "has deposited the same amount at the new nearest deposit office without delay (performing the duty)"]
def «第二項の義務を履行した» (w : «第二十二条の二の事実») («許可割賦販売業者» : Ref «民法».«人»)
    («供託» : Ref «第十六条».«営業保証金の供託») : Prop :=
  ∀ d ∈ («第二項の義務» w «許可割賦販売業者» «供託»).toList,
    (∃ n ∈ (w.«第二十二条の二_新たな供託» «供託»).toList,
      d.deadline.metBy (w.«第十六条_供託の日» n) (w.«第二十二条の二_新たな供託が遅滞なくされた» «供託») = true) ∧
    «同額を供託した» w «供託»

instance (w : «第二十二条の二の事実») (p : Ref «民法».«人») (g : Ref «第十六条».«営業保証金の供託») :
    Decidable («第二項の義務を履行した» w p g) := by
  unfold «第二項の義務を履行した»; infer_instance

/-- 第二項後段: 取戻しが法務省令・経済産業省令で定めるところによる（委任事項）。 -/
@[provision "22_2/2", term "法務省令・経済産業省令で定めるところ" en "as specified by Order of the Ministry of Justice and the Ministry of Economy, Trade and Industry" status "delegated"]
def «第二項_省令で定めるところによる» (w : «第二十二条の二の事実») («供託» : Ref «第十六条».«営業保証金の供託») :
    Prop :=
  w.«第二十二条の二_従前の保証金の取戻しが省令で定めるところによる» «供託» = true

instance (w : «第二十二条の二の事実») (g : Ref «第十六条».«営業保証金の供託») :
    Decidable («第二項_省令で定めるところによる» w g) := by
  unfold «第二項_省令で定めるところによる»; infer_instance

/-- 第二項後段: その供託をしたときは、法務省令・経済産業省令で定めるところにより、所在地変更前の主たる営業所の
最寄りの供託所に供託した営業保証金又は前受業務保証金を取り戻すことができる。 -/
@[provision "22_2/2", term "その供託をしたときは、法務省令・経済産業省令で定めるところにより、所在地変更前の主たる営業所の最寄りの供託所に供託した営業保証金又は前受業務保証金を取り戻すことができる" en "once that deposit is made, may recover the deposit made at the deposit office nearest to the former principal business office, as specified by Ordinance"]
def «第二項_取り戻すことができる» (w : «第二十二条の二の事実») («許可割賦販売業者» : Ref «民法».«人»)
    («供託» : Ref «第十六条».«営業保証金の供託») : Prop :=
  «第二項の場合» w «許可割賦販売業者» «供託» ∧
  (w.«第二十二条の二_新たな供託» «供託»).isSome = true ∧
  «同額を供託した» w «供託» ∧
  «第二項_省令で定めるところによる» w «供託»

instance (w : «第二十二条の二の事実») (p : Ref «民法».«人») (g : Ref «第十六条».«営業保証金の供託») :
    Decidable («第二項_取り戻すことができる» w p g) := by
  unfold «第二項_取り戻すことができる»; infer_instance

end «第二十二条の二»

end «割賦販売法»
