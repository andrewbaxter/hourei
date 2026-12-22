import Horei
import Law.L323AC0000000120.Organs
import Law.L336AC0000000159.Art2
import Law.L336AC0000000159.Art30

/-!
# 割賦販売法 第三十条の五の二（業務の運営に関する措置）

包括信用購入あつせん業者が講ずべき措置（利用者等に関する情報の適正な取扱い、業務を第三者に委託
する場合の当該業務の適確な遂行、苦情の適切かつ迅速な処理のために必要な措置）の義務を符号化する。

* 措置の内容は経済産業省令・内閣府令が定め、その適否は評価を要するので、各措置を講じているかを
  入力とし、各措置を委任の語とする。
* 委託に係る措置は、業務を第三者に委託する場合に限り問う。
* 期限の定めのない、業務を行う間を通じた義務（`.continuing`）とする。

関係による符号化（`Horei.Relation`）:
* 包括信用購入あつせん業者は人（`Ref «民法».«人»`）であり、第三十条の `«包括信用購入あつせん業者»` で判断する。
  本条の状況 `«第三十条の五の二の事実»` は第三十条の `«包括信用購入あつせん業者の事実»` を拡張し、業務を第三者に
  委託しているか、各措置を講じているかをその者の事実とする。参照符号化は業者の記録と真偽値を一つの記録にしていた。
* 義務は包括信用購入あつせん業者が負い、特定の者に対して負うものではない（`.none`。利用者等の利益の保護は
  措置の目的であつて、措置は利用者等に対してするものではない。）。
-/


open Horei

namespace «割賦販売法»

instrument "336AC0000000159" "336AC0000000159_20250601_504AC0000000068" "法律" "割賦販売法"

/-- 第三十条の五の二の判断に必要な、包括信用購入あつせん業者の業務の運営に関する事実（人ごと）。 -/
@[provision "30_5_2/1", situation]
structure «第三十条の五の二の事実» extends «包括信用購入あつせん業者の事実» where
  /-- その者がその包括信用購入あつせんの業務を第三者に委託しているか。 -/
  «第三十条の五の二_業務を第三者に委託している» : Ref «民法».«人» → Bool
  /-- その者が、業務に関して取得した利用者又は購入者若しくは役務の提供を受ける者に関する情報の適正な取扱い
  のために、府令で定めるところにより必要な措置を講じているか。 -/
  «第三十条の五の二_情報の適正な取扱いのための措置を講じている» : Ref «民法».«人» → Bool
  /-- その者が、委託する業務の適確な遂行のために、府令で定めるところにより必要な措置を講じているか。 -/
  «第三十条の五の二_委託業務の適確な遂行のための措置を講じている» : Ref «民法».«人» → Bool
  /-- その者が、利用者又は購入者若しくは役務の提供を受ける者からの苦情の適切かつ迅速な処理のために、府令で
  定めるところにより必要な措置を講じているか。 -/
  «第三十条の五の二_苦情の適切かつ迅速な処理のための措置を講じている» : Ref «民法».«人» → Bool
attribute [provision "30_5_2/1", term "業務を第三者に委託する" en "outsources its business to a third party"] «割賦販売法».«第三十条の五の二の事実».«第三十条の五の二_業務を第三者に委託している»
attribute [provision "30_5_2/1", term "その包括信用購入あつせんの業務に関して取得した利用者又は購入者若しくは役務の提供を受ける者に関する情報の適正な取扱い" en "proper handling of information on users, purchasers or service recipients (measures taken)"] «割賦販売法».«第三十条の五の二の事実».«第三十条の五の二_情報の適正な取扱いのための措置を講じている»
attribute [provision "30_5_2/1", term "その包括信用購入あつせんの業務を第三者に委託する場合における当該業務の適確な遂行" en "proper performance of outsourced business (measures taken)"] «割賦販売法».«第三十条の五の二の事実».«第三十条の五の二_委託業務の適確な遂行のための措置を講じている»
attribute [provision "30_5_2/1", term "その利用者又は購入者若しくは役務の提供を受ける者からの苦情の適切かつ迅速な処理" en "appropriate and prompt handling of complaints (measures taken)"] «割賦販売法».«第三十条の五の二の事実».«第三十条の五の二_苦情の適切かつ迅速な処理のための措置を講じている»

/-- 包括信用購入あつせんの業務に関して取得した利用者又は購入者若しくは役務の提供を受ける者に関する
情報の適正な取扱いのために必要な措置（府令が定める）を講じている。 -/
@[provision "30_5_2/1", term "その包括信用購入あつせんの業務に関して取得した利用者又は購入者若しくは役務の提供を受ける者に関する情報の適正な取扱い" en "proper handling of information on users, purchasers or service recipients acquired in its comprehensive credit purchase intermediation business" status "delegated"]
def «情報の適正な取扱いのために必要な措置を講じている» (w : «第三十条の五の二の事実»)
    («包括信用購入あつせん業者» : Ref «民法».«人») : Prop :=
  w.«第三十条の五の二_情報の適正な取扱いのための措置を講じている» «包括信用購入あつせん業者» = true

instance (w : «第三十条の五の二の事実») (p : Ref «民法».«人») :
    Decidable («情報の適正な取扱いのために必要な措置を講じている» w p) := by
  unfold «情報の適正な取扱いのために必要な措置を講じている»; infer_instance

/-- 包括信用購入あつせんの業務を第三者に委託する場合における当該業務の適確な遂行のために必要な
措置（府令が定める）を講じている。委託している場合に限り問う（`«第三十条の五の二の義務を守っている»`）。 -/
@[provision "30_5_2/1", term "その包括信用購入あつせんの業務を第三者に委託する場合における当該業務の適確な遂行" en "proper performance of its comprehensive credit purchase intermediation business where it is outsourced to a third party" status "delegated"]
def «委託業務の適確な遂行のために必要な措置を講じている» (w : «第三十条の五の二の事実»)
    («包括信用購入あつせん業者» : Ref «民法».«人») : Prop :=
  w.«第三十条の五の二_委託業務の適確な遂行のための措置を講じている» «包括信用購入あつせん業者» = true

instance (w : «第三十条の五の二の事実») (p : Ref «民法».«人») :
    Decidable («委託業務の適確な遂行のために必要な措置を講じている» w p) := by
  unfold «委託業務の適確な遂行のために必要な措置を講じている»; infer_instance

/-- 利用者又は購入者若しくは役務の提供を受ける者からの苦情の適切かつ迅速な処理のために必要な措置
（府令が定める）を講じている。 -/
@[provision "30_5_2/1", term "その利用者又は購入者若しくは役務の提供を受ける者からの苦情の適切かつ迅速な処理"
    en "appropriate and prompt handling of complaints from its users, purchasers or service recipients" status "delegated"]
def «苦情の適切かつ迅速な処理のために必要な措置を講じている» (w : «第三十条の五の二の事実»)
    («包括信用購入あつせん業者» : Ref «民法».«人») : Prop :=
  w.«第三十条の五の二_苦情の適切かつ迅速な処理のための措置を講じている» «包括信用購入あつせん業者» = true

instance (w : «第三十条の五の二の事実») (p : Ref «民法».«人») :
    Decidable («苦情の適切かつ迅速な処理のために必要な措置を講じている» w p) := by
  unfold «苦情の適切かつ迅速な処理のために必要な措置を講じている»; infer_instance

/-- 第一項: 包括信用購入あつせん業者は、利用者又は購入者若しくは役務の提供を受ける者の利益の
保護を図るため、府令で定めるところにより、情報の適正な取扱い、業務を第三者に委託する場合における
当該業務の適確な遂行及び苦情の適切かつ迅速な処理のために必要な措置を講じなければならない
（期限の定めのない継続的な義務。特定の者に対して負うものではない。）。 -/
@[provision "30_5_2/1", term "包括信用購入あつせん業者は、利用者又は購入者若しくは役務の提供を受ける者の利益の保護を図るため、経済産業省令・内閣府令で定めるところにより、その包括信用購入あつせんの業務に関して取得した利用者又は購入者若しくは役務の提供を受ける者に関する情報の適正な取扱い、その包括信用購入あつせんの業務を第三者に委託する場合における当該業務の適確な遂行及びその利用者又は購入者若しくは役務の提供を受ける者からの苦情の適切かつ迅速な処理のために必要な措置を講じなければならない" en "A comprehensive credit purchase intermediary must, to protect the interests of users, purchasers or service recipients and as provided by METI/Cabinet Office ordinance, take the measures necessary for the proper handling of information, the proper performance of outsourced business and the appropriate and prompt handling of complaints"]
def «第三十条の五の二の義務» (w : «第三十条の五の二の事実») («包括信用購入あつせん業者» : Ref «民法».«人») :
    Option (Duty «民法».«人» «国家行政組織法».«行政機関») :=
  if «割賦販売法».«包括信用購入あつせん業者» w.«to包括信用購入あつせん業者の事実» «包括信用購入あつせん業者» then
    some { obligor := .person «包括信用購入あつせん業者», owedTo := .none, deadline := .continuing }
  else none

/-- 第一項の義務が生じているときは、各措置を講じている。 -/
@[provision "30_5_2/1", term "必要な措置を講じ" en "take the necessary measures"]
def «第三十条の五の二の義務を守っている» (w : «第三十条の五の二の事実»)
    («包括信用購入あつせん業者» : Ref «民法».«人») : Prop :=
  ∀ _d ∈ («第三十条の五の二の義務» w «包括信用購入あつせん業者»).toList,
    «情報の適正な取扱いのために必要な措置を講じている» w «包括信用購入あつせん業者» ∧
    (w.«第三十条の五の二_業務を第三者に委託している» «包括信用購入あつせん業者» = true →
      «委託業務の適確な遂行のために必要な措置を講じている» w «包括信用購入あつせん業者») ∧
    «苦情の適切かつ迅速な処理のために必要な措置を講じている» w «包括信用購入あつせん業者»

instance (w : «第三十条の五の二の事実») (p : Ref «民法».«人») :
    Decidable («第三十条の五の二の義務を守っている» w p) := by
  unfold «第三十条の五の二の義務を守っている»; infer_instance

end «割賦販売法»
