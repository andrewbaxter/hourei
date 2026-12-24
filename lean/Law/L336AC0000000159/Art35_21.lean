import Horei
import Law.L129AC0000000089.Persons
import Law.L323AC0000000120.Organs
import Law.L336AC0000000159.Art30
import Law.L336AC0000000159.Art35_3_2
import Law.L336AC0000000159.Art35_17_2
import Law.L336AC0000000159.Art35_18
import Law.L336AC0000000159.Art35_20

/-!
# 割賦販売法 第三十五条の二十一（認定割賦販売協会による情報提供） — 会員の請求に応じた情報の提供義務

認定割賦販売協会（第三十五条の十八第二項の `«認定割賦販売協会»`）は、その保有する前条（第三十五条の二十）に規定する
情報について、会員（第三十五条の十八の `«会員»`）である包括信用購入あつせん業者、個別信用購入あつせん業者又は
クレジットカード番号等取扱契約締結事業者から提供の請求があつたときは、正当な理由がある場合を除き、当該情報を提供
しなければならない。

関係による符号化（`Horei.Relation`）:
* 一の提供の請求は実体（`«第三十五条の二十一の提供の請求»`）であり、請求をした者、請求を受けた協会、請求に係る情報、
  正当な理由があるか、提供したかをその事実とする（状況 `«第三十五条の二十一の事実»`。前条の `«第三十五条の二十の事実»`
  を拡張する。）。協会と請求をした会員は人（`Ref «民法».«人»`）であり、規定は協会、会員と請求を受け取る。参照符号化の
  `«提供の請求»`（協会と請求をした者の記録を持つ記録）と、前条の情報の取得の記録を持つ列挙型 `«請求に係る情報»` は
  廃した。
* 「前条に規定する情報」は、前条の実体 `«第三十五条の二十の情報»` について、同条第一項又は第二項に規定する情報
  （関係販売業者等に係る経済産業省令で定める情報）であることを同条の定義で判断する。第一項の関係販売業者等は請求を
  受けた協会の会員との契約で判断し、第二項の「そのクレジットカード番号等取扱契約を締結した」はその情報を取得した
  者（前条の事実）について判断する（参照符号化と同じ読み方）。協会がその情報を保有しているかは情報と協会の間の
  事実とする。
* 請求をした者が包括信用購入あつせん業者（第三十条）、個別信用購入あつせん業者（第三十五条の三の二）、クレジット
  カード番号等取扱契約締結事業者（第三十五条の十七の二）であるかは、その人について各条の定義で判断する。
* 「正当な理由」は判断を要する事項（`status "open"`）の請求の事実とする。提供の期限は定められていないので、請求により
  生じ提供するまで続く義務（`.continuing`）とする。義務は協会が請求をした会員に対して負う（参照符号化は義務の期限
  だけを返していた。）。
* 参照符号化の `lint: allow party-duplicate`（立替払取次ぎをする者の記録の欄）と `lint: allow field-is-defined`
  （請求の記録の「正当な理由がある」）は、記録がなくなり事実の名を本条に固有のものとしたので外した。
-/

open Horei

namespace «割賦販売法»

instrument "336AC0000000159" "336AC0000000159_20250601_504AC0000000068" "法律" "割賦販売法"

/-! ## 事実 -/

/-- 第一項: 会員が認定割賦販売協会にした一の提供の請求。 -/
@[provision "35_21/1", term "提供の請求" en "request for provision", entity]
structure «第三十五条の二十一の提供の請求» where
  deriving Repr, DecidableEq

/-- 本条の判断に必要な、提供の請求に関する事実。前条の情報の事実（会員が取得した情報、認定割賦販売協会と会員）を
拡張する。 -/
@[provision "35_21/1", situation]
structure «第三十五条の二十一の事実» extends «第三十五条の二十の事実» where
  /-- 請求をした者。 -/
  «第三十五条の二十一_請求をした者» : Ref «第三十五条の二十一の提供の請求» → Ref «民法».«人»
  /-- 請求を受けた協会。 -/
  «第三十五条の二十一_請求を受けた協会» : Ref «第三十五条の二十一の提供の請求» → Ref «民法».«人»
  /-- 請求に係る情報。 -/
  «第三十五条の二十一_請求に係る情報» : Ref «第三十五条の二十一の提供の請求» → Ref «第三十五条の二十の情報»
  /-- その協会がその情報を保有しているか。 -/
  «第三十五条の二十一_協会が保有している» :
    («情報» : Ref «第三十五条の二十の情報») → («認定割賦販売協会» : Ref «民法».«人») → Bool
  /-- その請求について、提供しないことに正当な理由があるか（判断を要する）。 -/
  «第三十五条の二十一_正当な理由がある» : Ref «第三十五条の二十一の提供の請求» → Bool
  /-- その請求について、協会が当該情報を提供したか。 -/
  «第三十五条の二十一_情報を提供した» : Ref «第三十五条の二十一の提供の請求» → Bool
attribute [provision "35_21/1", term "会員である包括信用購入あつせん業者、個別信用購入あつせん業者又はクレジットカード番号等取扱契約締結事業者から" en "from a member comprehensive credit purchase intermediary, individual credit purchase intermediary or credit card number handling contract concluding business operator (the person who made the request)"] «割賦販売法».«第三十五条の二十一の事実».«第三十五条の二十一_請求をした者»
attribute [provision "35_21/1", term "認定割賦販売協会" en "certified installment sales association (to which the request was made)"] «割賦販売法».«第三十五条の二十一の事実».«第三十五条の二十一_請求を受けた協会»
attribute [provision "35_21/1", term "前条に規定する情報について" en "the information prescribed in the preceding Article that the request concerns"] «割賦販売法».«第三十五条の二十一の事実».«第三十五条の二十一_請求に係る情報»
attribute [provision "35_21/1", term "保有する" en "hold (whether the association holds the information)"] «割賦販売法».«第三十五条の二十一の事実».«第三十五条の二十一_協会が保有している»
attribute [provision "35_21/1", term "正当な理由がある" en "there are justifiable grounds (for not providing it)" status "open"] «割賦販売法».«第三十五条の二十一の事実».«第三十五条の二十一_正当な理由がある»
attribute [provision "35_21/1", term "提供し" actor "認定割賦販売協会" en "provide (whether the association has provided the information)"] «割賦販売法».«第三十五条の二十一の事実».«第三十五条の二十一_情報を提供した»

namespace «第三十五条の二十一»

/-! ## 第一項 -/

/-- 第一項: 前条に規定する情報である（前条第一項の関係販売業者等に係る経済産業省令で定める情報、又は前条第二項の
その情報を取得した者がクレジットカード番号等取扱契約を締結した関係販売業者等に係る経済産業省令で定める情報）。
第一項の関係販売業者等は、その協会の会員との契約で判断する。 -/
@[provision "35_21/1", term "前条に規定する情報"
    en "information prescribed in the preceding Article"]
def «前条に規定する情報» (w : «第三十五条の二十一の事実») («認定割賦販売協会» : Ref «民法».«人»)
    («情報» : Ref «第三十五条の二十の情報») : Prop :=
  («第三十五条の二十».«情報に係る者が関係販売業者等である» w.«to第三十五条の二十の事実» «認定割賦販売協会» «情報» ∧
      «第三十五条の二十».«第一項の経済産業省令で定める情報» w.«to第三十五条の二十の事実» «情報») ∨
    («第三十五条の二十».«その契約を締結した関係販売業者等» w.«to第三十五条の二十の事実»
        (w.«第三十五条の二十_情報を取得した者» «情報») «情報» ∧
      «第三十五条の二十».«第二項の経済産業省令で定める情報» w.«to第三十五条の二十の事実» «情報»)

instance (w : «第三十五条の二十一の事実») (a : Ref «民法».«人») (x : Ref «第三十五条の二十の情報») :
    Decidable («前条に規定する情報» w a x) := by
  unfold «前条に規定する情報»; infer_instance

/-- 第一項: その者が、その協会の会員である包括信用購入あつせん業者、個別信用購入あつせん業者又はクレジットカード
番号等取扱契約締結事業者である。 -/
@[provision "35_21/1", term "会員である包括信用購入あつせん業者、個別信用購入あつせん業者又はクレジットカード番号等取扱契約締結事業者"
    en "comprehensive credit purchase intermediary, individual credit purchase intermediary or credit card number handling contract concluding business operator that is a member"]
def «請求をすることができる会員» (w : «第三十五条の二十一の事実») («認定割賦販売協会» «会員» : Ref «民法».«人») :
    Prop :=
  «割賦販売法».«会員» w.«to認定割賦販売協会の事実» «認定割賦販売協会» «会員» ∧
    («割賦販売法».«包括信用購入あつせん業者» w.«to割賦販売業者等の事実».«to包括信用購入あつせん業者の事実» «会員» ∨
      «個別信用購入あつせん業者» w.«to個別信用購入あつせん業者の事実» «会員» ∨
      «クレジットカード番号等取扱契約締結事業者» w.«to第三十五条の十七の二の事実» «会員»)

instance (w : «第三十五条の二十一の事実») (a m : Ref «民法».«人») : Decidable («請求をすることができる会員» w a m) := by
  unfold «請求をすることができる会員»; infer_instance

/-- 第一項: 正当な理由がある場合（評価を要する概念）。 -/
@[provision "35_21/1", term "正当な理由がある場合"
    en "where there are justifiable grounds (for not providing the information)"
    status "open"]
def «正当な理由» (w : «第三十五条の二十一の事実») («請求» : Ref «第三十五条の二十一の提供の請求») : Prop :=
  w.«第三十五条の二十一_正当な理由がある» «請求» = true

instance (w : «第三十五条の二十一の事実») (r : Ref «第三十五条の二十一の提供の請求») : Decidable («正当な理由» w r) := by
  unfold «正当な理由»; infer_instance

/-- 第一項: その協会がその会員から、その保有する前条に規定する情報について提供の請求を受けた。 -/
@[provision "35_21/1", term "その保有する前条に規定する情報について会員である包括信用購入あつせん業者、個別信用購入あつせん業者又はクレジットカード番号等取扱契約締結事業者から提供の請求があつた"
    en "a member comprehensive credit purchase intermediary, individual credit purchase intermediary or credit card number handling contract concluding business operator has requested the provision of information prescribed in the preceding Article held by the association"]
def «保有する前条に規定する情報について提供の請求があつた» (w : «第三十五条の二十一の事実»)
    («認定割賦販売協会» «会員» : Ref «民法».«人») («請求» : Ref «第三十五条の二十一の提供の請求») : Prop :=
  w.«第三十五条の二十一_請求を受けた協会» «請求» = «認定割賦販売協会» ∧
  w.«第三十五条の二十一_請求をした者» «請求» = «会員» ∧
  w.«第三十五条の二十一_協会が保有している» (w.«第三十五条の二十一_請求に係る情報» «請求») «認定割賦販売協会» = true ∧
  «前条に規定する情報» w «認定割賦販売協会» (w.«第三十五条の二十一_請求に係る情報» «請求»)

instance (w : «第三十五条の二十一の事実») (a m : Ref «民法».«人») (r : Ref «第三十五条の二十一の提供の請求») :
    Decidable («保有する前条に規定する情報について提供の請求があつた» w a m r) := by
  unfold «保有する前条に規定する情報について提供の請求があつた»; infer_instance

/-- 第一項: 認定割賦販売協会は、その保有する前条に規定する情報について会員である包括信用購入あつせん業者、個別信用
購入あつせん業者又はクレジットカード番号等取扱契約締結事業者から提供の請求があつたときは、正当な理由がある場合を
除き、当該情報を提供しなければならない（期限の定めはない。協会が請求をした会員に対して負う。）。 -/
@[provision "35_21/1", term "認定割賦販売協会は、その保有する前条に規定する情報について会員である包括信用購入あつせん業者、個別信用購入あつせん業者又はクレジットカード番号等取扱契約締結事業者から提供の請求があつたときは、正当な理由がある場合を除き、当該情報を提供しなければならない"
    en "when a member comprehensive credit purchase intermediary, individual credit purchase intermediary or credit card number handling contract concluding business operator requests the provision of information prescribed in the preceding Article held by a certified installment sales association, the association shall provide the information unless there are justifiable grounds"]
def «提供の義務» (w : «第三十五条の二十一の事実») («認定割賦販売協会» «会員» : Ref «民法».«人»)
    («請求» : Ref «第三十五条の二十一の提供の請求») : Option (Duty «民法».«人» «国家行政組織法».«行政機関») :=
  if «割賦販売法».«認定割賦販売協会» w.«to認定割賦販売協会の事実» «認定割賦販売協会» ∧
      «保有する前条に規定する情報について提供の請求があつた» w «認定割賦販売協会» «会員» «請求» ∧
      «請求をすることができる会員» w «認定割賦販売協会» «会員» ∧ ¬ «正当な理由» w «請求» then
    some { obligor := .person «認定割賦販売協会», owedTo := .person «会員», deadline := .continuing }
  else none

/-- 第一項: 義務が生じているときは、当該情報を提供した。 -/
@[provision "35_21/1"]
def «提供の義務を満たす» (w : «第三十五条の二十一の事実») («認定割賦販売協会» «会員» : Ref «民法».«人»)
    («請求» : Ref «第三十五条の二十一の提供の請求») : Prop :=
  ∀ _d ∈ («提供の義務» w «認定割賦販売協会» «会員» «請求»).toList,
    w.«第三十五条の二十一_情報を提供した» «請求» = true

instance (w : «第三十五条の二十一の事実») (a m : Ref «民法».«人») (r : Ref «第三十五条の二十一の提供の請求») :
    Decidable («提供の義務を満たす» w a m r) := by
  unfold «提供の義務を満たす»; infer_instance

end «第三十五条の二十一»

end «割賦販売法»
