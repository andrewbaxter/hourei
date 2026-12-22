import Horei
import Law.L356AC0000000059.Art2
import Law.L356AC0000000059.Art52_60_35

/-! # 銀行法施行規則 第三十四条の六十三の六十八（認定電子決済等取扱事業者協会への情報提供）

法第五十二条の六十の三十五の「認定業務に資するものとして内閣府令で定める情報」を、第一号から第六号までの
情報として定める。

読み方（関係による符号化、`Horei.Relation`）:

* 提供しようとする情報は法第五十二条の六十の三十五の実体 `«銀行法».«第五十二条の六十の三十五の情報»` であり、
  本条の事実はその情報の事実とする（同条の事実 `«第五十二条の六十の三十五の情報提供の事実»` を拡張する。）。
  規定は状況とその情報を受け取る。
* 情報がどの号の情報に当たるかを列挙型の事実（情報ごと）とし、号ごとに一の定義を置いて、そのいずれかに当たる
  ことを内閣府令で定める情報とする。
* 第六号の「認定業務を適正に行うために金融庁長官が必要と認める」は不確定概念（`status "open"`）で、その情報の
  事実として問う（認めるのは金融庁長官であるので `actor` を付す。）。第一号から第五号までのいずれにも当たらない
  情報に限つて問う。
* 「認定業務」は法第五十二条の六十の二十五の `«取扱事業者協会の認定業務»` による（その範囲は法第五十二条の
  六十の三十五の事実が問う。）。
* 法第五十二条の六十の三十五の `«銀行法».«第五十二条の六十の三十五_認定業務に資するものとして内閣府令で定める情報»`
  が問う入力に答える定義を `defines` 属性で示す。
-/

open Horei «銀行法»

namespace «銀行法施行規則»

instrument "357M50000040010" "357M50000040010_20260930_508M60000002086" "府省令" "銀行法施行規則"

/-! ## 事実 -/

/-- 第一項: 提供する情報の種類（第一号から第六号までの別）。 -/
@[provision "34_63_68/1", term "次に掲げる情報" en "the information listed below"]
inductive «第三十四条の六十三の六十八_情報の種類» where
  /-- 第一号: 法の解釈に関する情報。 -/
  | «法の解釈に関する情報»
  /-- 第二号: 法に基づく報告若しくは資料の提出の求め又は質問若しくは立入検査の結果及びその内容に関する情報。 -/
  | «報告徴求又は立入検査等の結果及び内容に関する情報»
  /-- 第三号: 法若しくは法に基づく命令又はこれらに基づく処分の内容に関する情報。 -/
  | «法令又は処分の内容に関する情報»
  /-- 第四号: 電子決済等取扱業者の業務又は電子決済等取扱業に関する顧客からの苦情の内容及び処理内容に関する
  情報。 -/
  | «顧客からの苦情の内容及び処理内容に関する情報»
  /-- 第五号: 電子決済等取扱業者の業務及び電子決済等取扱業に関する統計情報並びにその基礎となる情報。 -/
  | «統計情報及びその基礎となる情報»
  /-- 第六号: その他認定業務を適正に行うために金融庁長官が必要と認める情報（金融庁長官が必要と認めるかは事実の
  判断による。）。 -/
  | «その他認定業務を適正に行うために金融庁長官が必要と認める情報»
  deriving Repr, DecidableEq
attribute [provision "34_63_68/1/1", term "法の解釈に関する情報" en "information on the interpretation of the Act"] «銀行法施行規則».«第三十四条の六十三の六十八_情報の種類».«法の解釈に関する情報»
attribute [provision "34_63_68/1/2", term "法に基づく報告若しくは資料の提出の求め又は質問若しくは立入検査の結果及びその内容に関する情報" en "information on the results and content of requests for reports or materials, questioning or on-site inspections under the Act"] «銀行法施行規則».«第三十四条の六十三の六十八_情報の種類».«報告徴求又は立入検査等の結果及び内容に関する情報»
attribute [provision "34_63_68/1/3", term "法若しくは法に基づく命令又はこれらに基づく処分の内容に関する情報" en "information on the content of the Act, orders under the Act, or dispositions based on them"] «銀行法施行規則».«第三十四条の六十三の六十八_情報の種類».«法令又は処分の内容に関する情報»
attribute [provision "34_63_68/1/4", term "電子決済等取扱業者の業務又は電子決済等取扱業に関する顧客からの苦情の内容及び処理内容に関する情報" en "information on the content and handling of customer complaints concerning the business of electronic payment handling service providers or electronic payment handling services"] «銀行法施行規則».«第三十四条の六十三の六十八_情報の種類».«顧客からの苦情の内容及び処理内容に関する情報»
attribute [provision "34_63_68/1/5", term "電子決済等取扱業者の業務及び電子決済等取扱業に関する統計情報並びにその基礎となる情報" en "statistical information on the business of electronic payment handling service providers and electronic payment handling services, and the underlying information"] «銀行法施行規則».«第三十四条の六十三の六十八_情報の種類».«統計情報及びその基礎となる情報»
attribute [provision "34_63_68/1/6", term "その他認定業務を適正に行うために金融庁長官が必要と認める情報" en "other information the Commissioner of the Financial Services Agency deems necessary for the proper conduct of the certified business"] «銀行法施行規則».«第三十四条の六十三の六十八_情報の種類».«その他認定業務を適正に行うために金融庁長官が必要と認める情報»

/-- 第一項: 内閣総理大臣が認定電子決済等取扱事業者協会に提供しようとする情報についての事実（法第五十二条の
六十の三十五の事実を拡張する。）。 -/
@[provision "34_63_68/1", situation]
structure «第三十四条の六十三の六十八の事実» extends «銀行法».«第五十二条の六十の三十五の情報提供の事実» where
  /-- その情報が、次に掲げる情報のいずれかとして提供されるものであるか。 -/
  «第三十四条の六十三の六十八_次に掲げる情報である» : Ref «銀行法».«第五十二条の六十の三十五の情報» → Bool
  /-- その情報の種類（`«第三十四条の六十三の六十八_次に掲げる情報である»` が成り立つときに限つて読む。）。 -/
  «第三十四条の六十三の六十八_情報の種類» :
    Ref «銀行法».«第五十二条の六十の三十五の情報» → «銀行法施行規則».«第三十四条の六十三の六十八_情報の種類»
  /-- 第六号: その情報が、認定業務を適正に行うために金融庁長官が必要と認める情報であるか（判断に委ねられる。
  種類が第六号の情報であるときに限つて問う。）。 -/
  «第三十四条の六十三の六十八_認定業務を適正に行うために金融庁長官が必要と認める» :
    Ref «銀行法».«第五十二条の六十の三十五の情報» → Bool
attribute [provision "34_63_68/1", term "次に掲げる" en "is one of those listed below"] «銀行法施行規則».«第三十四条の六十三の六十八の事実».«第三十四条の六十三の六十八_次に掲げる情報である»
attribute [provision "34_63_68/1", term "次に掲げる情報" en "which of the listed kinds of information it is"] «銀行法施行規則».«第三十四条の六十三の六十八の事実».«第三十四条の六十三の六十八_情報の種類»
attribute [provision "34_63_68/1/6", term "認定業務を適正に行うために金融庁長官が必要と認める" actor "金融庁長官" en "is deemed necessary by the Commissioner of the Financial Services Agency for the proper conduct of the certified business"] «銀行法施行規則».«第三十四条の六十三の六十八の事実».«第三十四条の六十三の六十八_認定業務を適正に行うために金融庁長官が必要と認める»

/-! ## 第一項 柱書 -/

/-- 第一項: 法第五十二条の六十の三十五に規定する内閣府令で定める情報は、次に掲げる情報（第一号から第六号まで
のいずれか）とする。 -/
@[provision "34_63_68/1", term "法第五十二条の六十の三十五に規定する内閣府令で定める情報は、次に掲げる情報とする"
    en "the information specified by Cabinet Office Order under Article 52-60-35 of the Act is the information listed below", defines «銀行法».«第五十二条の六十の三十五_認定業務に資するものとして内閣府令で定める情報»]
def «第三十四条の六十三の六十八_内閣府令で定める情報» (w : «第三十四条の六十三の六十八の事実»)
    («情報» : Ref «銀行法».«第五十二条の六十の三十五の情報») : Prop :=
  w.«第三十四条の六十三の六十八_次に掲げる情報である» «情報» = true ∧
    (w.«第三十四条の六十三の六十八_情報の種類» «情報» = .«その他認定業務を適正に行うために金融庁長官が必要と認める情報» →
      w.«第三十四条の六十三の六十八_認定業務を適正に行うために金融庁長官が必要と認める» «情報» = true)

instance (w : «第三十四条の六十三の六十八の事実») (i : Ref «銀行法».«第五十二条の六十の三十五の情報») :
    Decidable («第三十四条の六十三の六十八_内閣府令で定める情報» w i) := by
  unfold «第三十四条の六十三の六十八_内閣府令で定める情報»; infer_instance

end «銀行法施行規則»
