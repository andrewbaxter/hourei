import Horei
import Law.L129AC0000000089.Persons
import Law.L323AC0000000120.Organs
import Law.L336AC0000000159.Art2
import Law.L336AC0000000159.Art3
import Law.L336AC0000000159.Art29_2
import Law.L336AC0000000159.Art30
import Law.L336AC0000000159.Art35_3_2
import Law.L336AC0000000159.Art38

/-!
# 割賦販売法 第三十九条（信用情報の適正な使用等） — 事業者等の信用情報の目的外の依頼・使用・第三者提供の禁止、信用情報機関の目的外使用の禁止、正確な信用情報の提供の努力義務

第一項から第三項までを符号化する。罰則（第四十九条等）は本条の外にある。

関係による符号化（`Horei.Relation`）:

* 事業者、行為をした者（事業者自身、その役員又は職員）、信用情報機関、調査の対象となる者は人（`Ref «民法».«人»`）
  である。状況 `«第三十九条の事実»` は、第三条（`«割賦販売業者の事実»`）、第二十九条の二（`«ローン提携販売業者の
  事実»`）、第三十条（`«包括信用購入あつせん業者の事実»`）、第三十五条の三の二（`«個別信用購入あつせん業者の
  事実»`）、第三十八条（`«第三十八条の信用情報機関の事実»`）の状況を拡張する（第二条の取引・カード等の交付の
  事実と民法の人の事実を含む。）。
* 第一項の義務者（割賦販売業者、ローン提携販売業者、包括信用購入あつせん業者、個別信用購入あつせん業者）は、
  その者についてそれぞれの定義（第三条 `«割賦販売業者»`、第二十九条の二 `«ローン提携販売業者»`、第三十条
  `«包括信用購入あつせん業者»`、第三十五条の三の二 `«個別信用購入あつせん業者»`）のいずれかに当たるかで判断する
  （参照符号化は事業者の種類ごとの記録を構成子に持たせていた。一人の者が複数に当たることも、そのまま言える。）。
  同じ定義を第三項の提供先にも用いる。
* 信用情報に関する一の行為（依頼、使用、第三者への提供）は実体（`«第三十九条_信用情報に関する行為»`）であり、
  行為をした者、種類、目的、依頼の相手方又は提供元の信用情報機関、調査の対象となる者とその調査に係るカード等の
  交付又は付与・取引は、その行為の事実である。
* 「又はこれらの役員若しくは職員」: 行為をした者が事業者自身であるか、事業者の役員又は職員であるかは、両者の
  関係として判断する（参照符号化は行為をした者の別を入力し、規則で用いなかつた。）。本条（第三章の三）には
  「役員」の定義がない（第三十二条第一項第四号括弧書の定義は第三章第二節・第三節及び第三章の四第二節に限る。）
  ので、法人の役員の通常の意味（取締役、執行役、会計参与、監査役、理事、監事、業務を執行する社員その他これらに
  準ずる者）を、民法の共有の事実 `«就いている地位»` について定める。職員は共有の事実 `«法人の職員である»` による。
* 「利用者（第二条第一項第二号に規定する利用者及び同条第三項第一号に規定する利用者）」は第二条の `«第一項の利用者»`・
  `«第三項の利用者»` で、調査の対象となる者がその調査に係るカード等の交付又は付与について利用者であるかを判断する。
  購入者又は役務の提供を受ける者は、その調査に係る取引の購入者等（`«購入者等»`）であるかで判断する（参照
  符号化は購入者等であるかを選択肢として入力した。）。
* 「信用情報機関」は第三十八条の定義（`«第三十八条».«信用情報機関»`、以下同じ）による。「信用情報」は定義がなく、
  本条では行為の対象を述べるだけなので別に問わない。
* 第一項の「第三者に提供し」には目的の限定がない（信用情報機関から提供を受けた信用情報の第三者への提供は目的を
  問わず禁止）と読む。依頼と使用は支払能力に関する事項の調査以外の目的である場合に限る。
* 第二項の使用は、信用情報機関が自らした行為（種類 `«信用情報の使用»`）とする。
* 第三項の努力義務は、信用情報機関が第一項の事業者（提供先）に信用情報を提供する間の継続的な義務
  （`.continuing`）で、特定の者に対して負うものではない（第三十八条の努力義務と同じ）。努めたかは信用情報機関の
  事実とする。
-/


open Horei

namespace «割賦販売法»

instrument "336AC0000000159" "336AC0000000159_20250601_504AC0000000068" "法律" "割賦販売法"

/-! Declarations are named within the article: `«割賦販売法».«第三十九条».«第一項に違反する»`. -/
namespace «第三十九条»

/-! ## 事実 -/

/-- 第一項・第二項: 信用情報に関する行為の種類。 -/
@[provision "39/1", term "信用情報の提供の依頼をし、又は信用情報機関から提供を受けた信用情報を支払能力に関する事項の調査以外の目的に使用し、若しくは第三者に提供" en "kind of act: requesting the provision of credit information, using credit information received from one, or providing it to a third party"]
inductive «行為の種類» where
  /-- 信用情報機関に信用情報の提供の依頼をした。 -/
  | «信用情報機関への提供の依頼»
  /-- 信用情報機関から提供を受けた信用情報を使用した。 -/
  | «提供を受けた信用情報の使用»
  /-- 信用情報機関から提供を受けた信用情報を第三者に提供した。 -/
  | «提供を受けた信用情報の第三者への提供»
  /-- 第二項: 信用情報機関が信用情報を使用した。 -/
  | «信用情報の使用»
  deriving Repr, DecidableEq
attribute [provision "39/1", term "信用情報の提供の依頼" en "request for the provision of credit information"] «割賦販売法».«第三十九条».«行為の種類».«信用情報機関への提供の依頼»
attribute [provision "39/1", term "使用し" en "use"] «割賦販売法».«第三十九条».«行為の種類».«提供を受けた信用情報の使用»
attribute [provision "39/1", term "第三者に提供" en "provide to a third party"] «割賦販売法».«第三十九条».«行為の種類».«提供を受けた信用情報の第三者への提供»
attribute [provision "39/2", term "使用し" en "use"] «割賦販売法».«第三十九条».«行為の種類».«信用情報の使用»

/-- 第一項・第二項: 信用情報に関する一の行為（依頼、使用又は第三者への提供）。 -/
@[provision "39/1", term "信用情報機関に信用情報の提供の依頼をし、又は信用情報機関から提供を受けた信用情報を支払能力に関する事項の調査以外の目的に使用し、若しくは第三者に提供" en "an act of requesting credit information from a credit information agency, using credit information received from one, or providing it to a third party", entity]
structure «第三十九条_信用情報に関する行為» where
  deriving Repr, DecidableEq

/-- 第三十九条の判断に必要な、事業者（割賦販売業者等）、信用情報機関、その役員・職員と、信用情報に関する行為に
ついての事実（人ごと、行為ごと）。 -/
@[provision "39", situation]
structure «第三十九条の事実» extends «包括信用購入あつせん業者の事実», «個別信用購入あつせん業者の事実»,
    «割賦販売業者の事実», «ローン提携販売業者の事実», «第三十八条».«第三十八条の信用情報機関の事実» where
  /-- 第一項・第二項: その行為をした者。 -/
  «第三十九条_行為をした者» : Ref «第三十九条_信用情報に関する行為» → Ref «民法».«人»
  /-- 第一項・第二項: 行為の種類。 -/
  «第三十九条_行為の種類» : Ref «第三十九条_信用情報に関する行為» → «行為の種類»
  /-- 第一項: 依頼の相手方、又は提供を受けた信用情報の提供元（第三十八条の信用情報機関に当たるかを判断する。）。 -/
  «第三十九条_相手方» : Ref «第三十九条_信用情報に関する行為» → Ref «民法».«人»
  /-- 第一項・第二項: その行為が支払能力に関する事項の調査のためのものであるとき、その調査の対象となる者（調査の
  ためのものでなければ none）。 -/
  «第三十九条_支払能力に関する事項の調査の対象» : Ref «第三十九条_信用情報に関する行為» → Option (Ref «民法».«人»)
  /-- 第一項・第二項: その調査に係るカード等の交付又は付与（調査の対象となる者が利用者であるかを判断する。
  なければ none）。 -/
  «第三十九条_調査に係るカード等の交付又は付与» :
    Ref «第三十九条_信用情報に関する行為» → Option (Ref «カード等の交付又は付与»)
  /-- 第一項・第二項: その調査に係る取引（調査の対象となる者が購入者又は役務の提供を受ける者であるかを判断する。
  なければ none）。 -/
  «第三十九条_調査に係る取引» : Ref «第三十九条_信用情報に関する行為» → Option (Ref «取引»)
  /-- 第三項: その信用情報機関が、正確な信用情報を割賦販売業者、ローン提携販売業者、包括信用購入あつせん業者
  及び個別信用購入あつせん業者に提供するよう努めているか（判断を要する。）。 -/
  «第三十九条_正確な信用情報を提供するよう努めている» : Ref «民法».«人» → Bool
attribute [provision "39/1", term "割賦販売業者、ローン提携販売業者、包括信用購入あつせん業者若しくは個別信用購入あつせん業者又はこれらの役員若しくは職員" en "the person who did the act (an installment seller, loan-tie-up seller, comprehensive or individual credit purchase intermediary, or an officer or employee of one)"] «割賦販売法».«第三十九条».«第三十九条の事実».«第三十九条_行為をした者»
attribute [provision "39/1", term "信用情報機関に信用情報の提供の依頼をし、又は信用情報機関から提供を受けた信用情報を支払能力に関する事項の調査以外の目的に使用し、若しくは第三者に提供" en "kind of act"] «割賦販売法».«第三十九条».«第三十九条の事実».«第三十九条_行為の種類»
attribute [provision "39/1", term "信用情報機関に" "信用情報機関から提供を受けた" en "the credit information agency requested, or from which the credit information was received"] «割賦販売法».«第三十九条».«第三十九条の事実».«第三十九条_相手方»
attribute [provision "39/1", term "支払能力に関する事項の調査" context "受ける者の支払能力に関する事項の調査以外の目的のために信用情報機関に" en "the person whose ability to pay the act investigates"] «割賦販売法».«第三十九条».«第三十九条の事実».«第三十九条_支払能力に関する事項の調査の対象»
attribute [provision "39/1", term "第二条第一項第二号に規定する利用者及び同条第三項第一号に規定する利用者" en "the card issuance with respect to which the person investigated may be a user under Article 2(1)(ii) or 2(3)(i)"] «割賦販売法».«第三十九条».«第三十九条の事実».«第三十九条_調査に係るカード等の交付又は付与»
attribute [provision "39/1", term "購入者若しくは役務の提供を受ける者" en "the transaction of which the person investigated may be the purchaser or service recipient"] «割賦販売法».«第三十九条».«第三十九条の事実».«第三十九条_調査に係る取引»
attribute [provision "39/3", term "提供するよう努め" en "endeavours to provide (accurate credit information)"] «割賦販売法».«第三十九条».«第三十九条の事実».«第三十九条_正確な信用情報を提供するよう努めている»

/-! ## 共通の定義 -/

/-- 第一項: 割賦販売業者、ローン提携販売業者、包括信用購入あつせん業者若しくは個別信用購入
あつせん業者である（いずれかに当たる。）。 -/
@[provision "39/1", term "割賦販売業者、ローン提携販売業者、包括信用購入あつせん業者若しくは個別信用購入あつせん業者" en "an installment seller, loan-tie-up seller, comprehensive credit purchase intermediary or individual credit purchase intermediary"]
def «第一項の事業者である» (w : «第三十九条の事実») («事業者» : Ref «民法».«人») : Prop :=
  «割賦販売業者» w.«to割賦販売業者の事実» «事業者» ∨
  «ローン提携販売業者» w.«toローン提携販売業者の事実» «事業者» ∨
  «包括信用購入あつせん業者» w.«to包括信用購入あつせん業者の事実» «事業者» ∨
  «個別信用購入あつせん業者» w.«to個別信用購入あつせん業者の事実» «事業者»

instance (w : «第三十九条の事実») (p : Ref «民法».«人») : Decidable («第一項の事業者である» w p) := by
  unfold «第一項の事業者である»; infer_instance

/-- 第一項: 「これらの役員」: その者がその事業者の役員（本条に定義はなく、法人の役員の通常の意味による。取締役、
執行役、会計参与、監査役、理事、監事、業務を執行する社員その他これらに準ずる者）の地位に就いている。 -/
@[provision "39/1", term "役員" en "officer (Article 39)"]
def «役員» (w : «第三十九条の事実») («事業者» «役員» : Ref «民法».«人») : Prop :=
  (w.«就いている地位» «事業者» «役員»).any (fun k => decide (k ∈
    [«民法».«法人における地位».«取締役», «民法».«法人における地位».«執行役»,
     «民法».«法人における地位».«会計参与», «民法».«法人における地位».«監査役»,
     «民法».«法人における地位».«理事», «民法».«法人における地位».«監事»,
     «民法».«法人における地位».«業務を執行する社員», «民法».«法人における地位».«これらに準ずる者»])) = true

instance (w : «第三十九条の事実») (c p : Ref «民法».«人») : Decidable («役員» w c p) := by
  unfold «役員»; infer_instance

/-- 第一項: その行為をした者が、事業者自身、又はその役員若しくは職員である。 -/
@[provision "39/1", term "割賦販売業者、ローン提携販売業者、包括信用購入あつせん業者若しくは個別信用購入あつせん業者又はこれらの役員若しくは職員" en "the business itself or an officer or employee of it"]
def «事業者又はその役員若しくは職員» (w : «第三十九条の事実») («事業者» : Ref «民法».«人»)
    («行為» : Ref «第三十九条_信用情報に関する行為») : Prop :=
  w.«第三十九条_行為をした者» «行為» = «事業者» ∨ «役員» w «事業者» (w.«第三十九条_行為をした者» «行為») ∨
    w.«法人の職員である» «事業者» (w.«第三十九条_行為をした者» «行為») = true

instance (w : «第三十九条の事実») (c : Ref «民法».«人») (a : Ref «第三十九条_信用情報に関する行為») :
    Decidable («事業者又はその役員若しくは職員» w c a) := by
  unfold «事業者又はその役員若しくは職員»; infer_instance

/-- 第一項括弧書: 利用者（第二条第一項第二号に規定する利用者及び同条第三項第一号に規定する利用者をいう。以下
この条において同じ。）: 調査の対象となる者が、その調査に係るカード等の交付又は付与について第二条第一項第二号又は
第三項第一号の利用者である。 -/
@[provision "39/1", term "利用者（第二条第一項第二号に規定する利用者及び同条第三項第一号に規定する利用者をいう。以下この条において同じ。）" en "user (meaning a user under Article 2(1)(ii) and a user under Article 2(3)(i); the same applies in this Article)"]
def «利用者» (w : «第三十九条の事実») («行為» : Ref «第三十九条_信用情報に関する行為»)
    («調査の対象となる者» : Ref «民法».«人») : Prop :=
  ∃ k ∈ (w.«第三十九条_調査に係るカード等の交付又は付与» «行為»).toList,
    «第一項の利用者» w.«toカード等の交付の事実» «調査の対象となる者» k ∨
    «第三項の利用者» w.«toカード等の交付の事実» «調査の対象となる者» k

instance (w : «第三十九条の事実») (a : Ref «第三十九条_信用情報に関する行為») (p : Ref «民法».«人») :
    Decidable («利用者» w a p) := by
  unfold «利用者»; infer_instance

/-- 第一項括弧書: 調査の対象となる者が、利用者（第二条第一項第二号に規定する利用者及び同条第三項第一号に規定する
利用者。その調査に係るカード等の交付又は付与について）又は購入者若しくは役務の提供を受ける者（その調査に係る
取引の購入者等）である。 -/
@[provision "39/1", term "利用者（第二条第一項第二号に規定する利用者及び同条第三項第一号に規定する利用者をいう。以下この条において同じ。）又は購入者若しくは役務の提供を受ける者" en "a user (as defined in Article 2(1)(ii) and 2(3)(i)), purchaser or service recipient"]
def «利用者又は購入者等» (w : «第三十九条の事実») («行為» : Ref «第三十九条_信用情報に関する行為»)
    («調査の対象となる者» : Ref «民法».«人») : Prop :=
  «利用者» w «行為» «調査の対象となる者» ∨
  (∃ t ∈ (w.«第三十九条_調査に係る取引» «行為»).toList, w.«購入者等» t = «調査の対象となる者»)

instance (w : «第三十九条の事実») (a : Ref «第三十九条_信用情報に関する行為») (p : Ref «民法».«人») :
    Decidable («利用者又は購入者等» w a p) := by
  unfold «利用者又は購入者等»; infer_instance

/-- 第一項括弧書: 利用者（第二条第一項第二号に規定する利用者及び同条第三項第一号に規定する利用者を
いう。以下この条において同じ。）又は購入者若しくは役務の提供を受ける者の支払能力に関する事項の
調査の目的である。 -/
@[provision "39/1", term "利用者（第二条第一項第二号に規定する利用者及び同条第三項第一号に規定する利用者をいう。以下この条において同じ。）又は購入者若しくは役務の提供を受ける者の支払能力に関する事項の調査"
    en "investigation of matters relating to the ability to pay of a user, purchaser or service recipient"]
def «支払能力に関する事項の調査の目的» (w : «第三十九条の事実») («行為» : Ref «第三十九条_信用情報に関する行為») :
    Prop :=
  ∃ p ∈ (w.«第三十九条_支払能力に関する事項の調査の対象» «行為»).toList, «利用者又は購入者等» w «行為» p

instance (w : «第三十九条の事実») (a : Ref «第三十九条_信用情報に関する行為») :
    Decidable («支払能力に関する事項の調査の目的» w a) := by
  unfold «支払能力に関する事項の調査の目的»; infer_instance

/-! ## 第一項 -/

/-- 第一項: 禁止される行為。支払能力に関する事項の調査以外の目的のために信用情報機関に信用情報の
提供の依頼をし、又は信用情報機関から提供を受けた信用情報を支払能力に関する事項の調査以外の目的に
使用し、若しくは第三者に提供する（第三者への提供は目的を問わない。相手方は信用情報機関に限る。）。 -/
@[provision "39/1", term "利用者（第二条第一項第二号に規定する利用者及び同条第三項第一号に規定する利用者をいう。以下この条において同じ。）又は購入者若しくは役務の提供を受ける者の支払能力に関する事項の調査以外の目的のために信用情報機関に信用情報の提供の依頼をし、又は信用情報機関から提供を受けた信用情報を支払能力に関する事項の調査以外の目的に使用し、若しくは第三者に提供" en "requesting credit information from a credit information agency for a purpose other than investigating the ability to pay of a user, purchaser or service recipient, using credit information received from one for such another purpose, or providing it to a third party"]
def «第一項の禁止される行為» (w : «第三十九条の事実») («行為» : Ref «第三十九条_信用情報に関する行為») : Prop :=
  «第三十八条».«信用情報機関» w.«to第三十八条の信用情報機関の事実» (w.«第三十九条_相手方» «行為») ∧
  match w.«第三十九条_行為の種類» «行為» with
  | .«信用情報機関への提供の依頼» => ¬ «支払能力に関する事項の調査の目的» w «行為»
  | .«提供を受けた信用情報の使用» => ¬ «支払能力に関する事項の調査の目的» w «行為»
  | .«提供を受けた信用情報の第三者への提供» => True
  | .«信用情報の使用» => False

instance (w : «第三十九条の事実») (a : Ref «第三十九条_信用情報に関する行為») :
    Decidable («第一項の禁止される行為» w a) := by
  unfold «第一項の禁止される行為»; split <;> infer_instance

/-- 第一項: 割賦販売業者、ローン提携販売業者、包括信用購入あつせん業者若しくは個別信用購入あつせん
業者又はこれらの役員若しくは職員は、利用者又は購入者若しくは役務の提供を受ける者の支払能力に関する
事項の調査以外の目的のために信用情報機関に信用情報の提供の依頼をし、又は信用情報機関から提供を受けた
信用情報を支払能力に関する事項の調査以外の目的に使用し、若しくは第三者に提供してはならない（事業者自身
又はその役員若しくは職員がした行為がこれに違反する）。 -/
@[provision "39/1", term "割賦販売業者、ローン提携販売業者、包括信用購入あつせん業者若しくは個別信用購入あつせん業者又はこれらの役員若しくは職員は、利用者（第二条第一項第二号に規定する利用者及び同条第三項第一号に規定する利用者をいう。以下この条において同じ。）又は購入者若しくは役務の提供を受ける者の支払能力に関する事項の調査以外の目的のために信用情報機関に信用情報の提供の依頼をし、又は信用情報機関から提供を受けた信用情報を支払能力に関する事項の調査以外の目的に使用し、若しくは第三者に提供してはならない" en "installment sellers, loan-tie-up sellers, comprehensive or individual credit purchase intermediaries and their officers or employees must not request credit information from a credit information agency for a purpose other than investigating the ability to pay of a user, purchaser or service recipient, use credit information received from one for such another purpose, or provide it to a third party"]
def «第一項に違反する» (w : «第三十九条の事実») («事業者» «行為をした者» : Ref «民法».«人»)
    («行為» : Ref «第三十九条_信用情報に関する行為») : Prop :=
  «第一項の事業者である» w «事業者» ∧
  w.«第三十九条_行為をした者» «行為» = «行為をした者» ∧
  «事業者又はその役員若しくは職員» w «事業者» «行為» ∧
  «第一項の禁止される行為» w «行為»

instance (w : «第三十九条の事実») (c p : Ref «民法».«人») (a : Ref «第三十九条_信用情報に関する行為») :
    Decidable («第一項に違反する» w c p a) := by
  unfold «第一項に違反する»; infer_instance

/-! ## 第二項 -/

/-- 第二項: 信用情報機関は、信用情報を利用者又は購入者若しくは役務の提供を受ける者の支払能力に関する
事項の調査以外の目的のために使用してはならない（その信用情報機関がした使用で、調査以外の目的のものが
これに違反する）。 -/
@[provision "39/2", term "信用情報機関は、信用情報を利用者又は購入者若しくは役務の提供を受ける者の支払能力に関する事項の調査以外の目的のために使用してはならない" en "a credit information agency must not use credit information for a purpose other than investigating the ability to pay of a user, purchaser or service recipient"]
def «第二項に違反する» (w : «第三十九条の事実») («信用情報機関» : Ref «民法».«人»)
    («行為» : Ref «第三十九条_信用情報に関する行為») : Prop :=
  «第三十八条».«信用情報機関» w.«to第三十八条の信用情報機関の事実» «信用情報機関» ∧
  w.«第三十九条_行為をした者» «行為» = «信用情報機関» ∧
  w.«第三十九条_行為の種類» «行為» = .«信用情報の使用» ∧
  ¬ «支払能力に関する事項の調査の目的» w «行為»

instance (w : «第三十九条の事実») (p : Ref «民法».«人») (a : Ref «第三十九条_信用情報に関する行為») :
    Decidable («第二項に違反する» w p a) := by
  unfold «第二項に違反する»; infer_instance

/-! ## 第三項 -/

/-- 第三項: 信用情報機関は、正確な信用情報を割賦販売業者、ローン提携販売業者、包括信用購入あつせん
業者及び個別信用購入あつせん業者に提供するよう努めなければならない（努力義務。提供先がこれらの
事業者であるとき、継続的に生じる。特定の者に対して負うものではない。）。 -/
@[provision "39/3", term "信用情報機関は、正確な信用情報を割賦販売業者、ローン提携販売業者、包括信用購入あつせん業者及び個別信用購入あつせん業者に提供するよう努めなければならない" en "a credit information agency must endeavour to provide accurate credit information to installment sellers, loan-tie-up sellers, comprehensive credit purchase intermediaries and individual credit purchase intermediaries"]
def «第三項の努力義務» (w : «第三十九条の事実») («信用情報機関» «提供先» : Ref «民法».«人») :
    Option (Duty «民法».«人» «国家行政組織法».«行政機関») :=
  if «第三十八条».«信用情報機関» w.«to第三十八条の信用情報機関の事実» «信用情報機関» ∧
      «第一項の事業者である» w «提供先» then
    some { obligor := .person «信用情報機関», owedTo := .none, deadline := .continuing }
  else none

/-- 第三項の努力義務が生じているときは、それを守つている。 -/
@[provision "39/3", term "正確な信用情報を割賦販売業者、ローン提携販売業者、包括信用購入あつせん業者及び個別信用購入あつせん業者に提供するよう努め" en "endeavour to provide accurate credit information to installment sellers, loan-tie-up sellers, comprehensive credit purchase intermediaries and individual credit purchase intermediaries"]
def «第三項の努力義務を守っている» (w : «第三十九条の事実») («信用情報機関» «提供先» : Ref «民法».«人») : Prop :=
  ∀ _d ∈ («第三項の努力義務» w «信用情報機関» «提供先»).toList,
    w.«第三十九条_正確な信用情報を提供するよう努めている» «信用情報機関» = true

instance (w : «第三十九条の事実») (p q : Ref «民法».«人») :
    Decidable («第三項の努力義務を守っている» w p q) := by
  unfold «第三項の努力義務を守っている»; infer_instance

end «第三十九条»

end «割賦販売法»
