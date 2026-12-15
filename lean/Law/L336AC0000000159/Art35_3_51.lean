import Horei
import Law.L336AC0000000159.Art30_2

/-!
# 割賦販売法 第三十五条の三の五十一（業務及び財産に関する報告書の提出）

第一項（指定信用情報機関の、事業年度ごとの業務及び財産に関する報告書の作成・経済産業大臣への提出義務）と
第二項（報告書の記載事項、提出期日その他必要な事項の経済産業省令への委任）を符号化する。

* 一の指定信用情報機関の一の事業年度について判断する。指定信用情報機関であるかは第三十条の二第三項の
  `«指定信用情報機関»` で、当該事業年度の末日に判断する。
* 第二項の記載事項・提出期日・その他必要な事項は経済産業省令に委ねられており、それぞれ `status "delegated"` の
  入力とする。報告書の作成及び提出は一の行為として扱い、提出した日を問う。義務の期限は経済産業省令で定める
  提出期日に対する `Deadline.onOrBefore` とする（銀行法第五十二条の八十と同じ扱い）。
* 報告書が「当該事業年度に係る業務及び財産に関する」ものであることは報告書の内容であり、経済産業省令で定める
  記載事項を記載したかの入力で問う。
-/

open Horei

namespace «割賦販売法»

instrument "336AC0000000159" "336AC0000000159_20250601_504AC0000000068" "法律" "割賦販売法"

namespace «第三十五条の三の五十一»

-- lint: allow duplicate-field 35_3_51/1 指定信用情報機関の事業年度の末日であり、第三十五条の八の受託機関（指定受託機関）の事業年度の末日とは別の者についての問いである。

/-! ## 事実 -/

/-- 一の指定信用情報機関の一の事業年度について、業務及び財産に関する報告書の作成・提出に関する事実。 -/
@[provision "35_3_51/1"]
structure «報告書の事実» where
  /-- 報告書を作成し提出する機関（指定を受けた日、受けた指定の取消し）。 -/
  «機関» : «信用情報機関»
  /-- 当該事業年度の末日。 -/
  «事業年度の末日» : Date
  /-- 第二項: 当該事業年度に係る報告書について経済産業省令で定める提出期日（委任事項）。 -/
  «経済産業省令で定める提出期日» : Date
  /-- 第二項: 報告書に、経済産業省令で定める記載事項を記載したか（委任事項）。 -/
  «経済産業省令で定める記載事項を記載した» : Bool
  /-- 第二項: 報告書に関するその他必要な事項として経済産業省令で定める事項に従つたか（委任事項）。 -/
  «経済産業省令で定めるその他必要な事項に従つた» : Bool
  /-- 報告書を作成し経済産業大臣に提出した日（提出していなければ none）。 -/
  «提出した日» : Option Date
  deriving Repr, DecidableEq
attribute [provision "35_3_51/1", term "当該事業年度の末日" paraphrase "当該事業年度" en "last day of the business year"] «割賦販売法».«第三十五条の三の五十一».«報告書の事実».«事業年度の末日»
attribute [provision "35_3_51/1", term "経済産業大臣に提出した日" paraphrase "経済産業大臣に提出しなければならない" en "date of submission to the Minister"] «割賦販売法».«第三十五条の三の五十一».«報告書の事実».«提出した日»

/-! ## 第二項 -/

/-- 第二項: 前項の報告書の提出期日は、経済産業省令で定める（委任事項）。 -/
@[provision "35_3_51/2", term "提出期日" context "指定信用情報機関" en "due date of the business and financial report (designated credit information agency)" status "delegated"]
def «提出期日» (x : «報告書の事実») : Date := x.«経済産業省令で定める提出期日»

/-- 第二項: 前項の報告書に関する記載事項は、経済産業省令で定める（委任事項）。報告書にその記載事項を記載した。 -/
@[provision "35_3_51/2", term "前項の報告書に関する記載事項" context "指定信用情報機関" en "matters to be stated in the business and financial report (designated credit information agency)" status "delegated"]
def «記載事項を記載した» (x : «報告書の事実») : Prop :=
  x.«経済産業省令で定める記載事項を記載した» = true

instance (x : «報告書の事実») : Decidable («記載事項を記載した» x) := by
  unfold «記載事項を記載した»; infer_instance

/-- 第二項: 前項の報告書に関するその他必要な事項は、経済産業省令で定める（委任事項）。報告書がその事項に従う。 -/
@[provision "35_3_51/2", term "その他必要な事項" context "指定信用情報機関" en "other necessary matters concerning the business and financial report (designated credit information agency)" status "delegated"]
def «その他必要な事項に従う» (x : «報告書の事実») : Prop :=
  x.«経済産業省令で定めるその他必要な事項に従つた» = true

instance (x : «報告書の事実») : Decidable («その他必要な事項に従う» x) := by
  unfold «その他必要な事項に従う»; infer_instance

/-! ## 第一項 -/

/-- 第一項: 指定信用情報機関は、事業年度ごとに、当該事業年度に係る業務及び財産に関する報告書を作成し、経済産業
大臣に提出しなければならない。期限は次項により経済産業省令で定める提出期日。 -/
@[provision "35_3_51/1", term "業務及び財産に関する報告書を作成し、経済産業大臣に提出しなければならない" context "指定信用情報機関" en "business and financial report of a designated credit information agency"]
def «第一項の提出義務» (x : «報告書の事実») : Option Deadline :=
  if «指定信用情報機関» x.«事業年度の末日» x.«機関» then some (.onOrBefore («提出期日» x)) else none

/-- 第一項の義務を満たす: 経済産業省令で定める記載事項を記載し、その他必要な事項に従つて作成した報告書を、提出
期日までに経済産業大臣に提出した。 -/
@[provision "35_3_51/1"]
def «第一項の提出義務を満たす» (x : «報告書の事実») : Prop :=
  ∀ d ∈ («第一項の提出義務» x).toList,
    «記載事項を記載した» x ∧ «その他必要な事項に従う» x ∧
    ∃ f ∈ x.«提出した日».toList, d.metBy f false = true

instance (x : «報告書の事実») : Decidable («第一項の提出義務を満たす» x) := by
  unfold «第一項の提出義務を満たす»; infer_instance

end «第三十五条の三の五十一»

end «割賦販売法»
