import Horei
import Law.L336AC0000000159.Art35_4
import Law.L336AC0000000159.Art35_5

/-!
# 割賦販売法 第三十五条の八（事業計画書等の提出） — 指定受託機関の事業計画書の提出（第一項）、その変更の届出（第二項）、事業報告書の提出（第三項）

* 指定受託機関は第三十五条の五の `«指定受託機関»` による。
* 第一項「毎事業年度開始前に」: 事業年度の初日の前日までに（`.onOrBefore`）。
* 第二項「遅滞なく」: 判断を要する期限（`.withoutDelay`）。届け出たことと、それが遅滞なくで
  あつたかを変更ごとに問う。
* 第三項「毎事業年度経過後三月以内に」: 事業年度の末日の翌日から起算して三月の期間の末日まで
  （民法第百四十条・第百四十三条）。経済産業大臣への提出であり、末日が行政機関の休日に当たるときは
  その翌日に延びる（行政機関の休日に関する法律第二条。休日の一覧は入力。）。
-/

-- lint: allow duplicate-field 35_8/2 «変更を遅滞なく届け出た» は指定受託機関の事業計画書の記載事項の変更の届出についての問いであり、第十九条・第三十五条の三の五十の «変更» は別の者の別の届出についての問いである。
-- lint: allow duplicate-field 35_8 «事業年度の末日» は指定受託機関の事業年度の末日であり、第三十五条の三の五十一の «報告書の事実» は指定信用情報機関（別の者）の事業年度の末日である。

open Horei

namespace «割賦販売法»

instrument "336AC0000000159" "336AC0000000159_20250601_504AC0000000068" "法律" "割賦販売法"

/-! ## 事実 -/

/-- 第二項: 事業計画書に記載した事項の一の変更。 -/
@[provision "35_8/2"]
structure «事業計画書の記載事項の変更» where
  /-- 変更した日。 -/
  «変更した日» : Date
  /-- その旨を経済産業大臣に届け出た日。届け出ていなければ none。 -/
  «変更を届け出た日» : Option Date
  /-- 届出が遅滞なくされたか（判断を要する事項）。 -/
  «変更を遅滞なく届け出た» : Bool
  deriving Repr, DecidableEq
attribute [provision "35_8/2", term "変更した日" paraphrase "事業計画書に記載した事項を変更したとき" en "date of the change"] «割賦販売法».«事業計画書の記載事項の変更».«変更した日»
attribute [provision "35_8/2", term "その旨を経済産業大臣に届け出た日" paraphrase "その旨を経済産業大臣に届け出なければならない" en "date of notification to the Minister"] «割賦販売法».«事業計画書の記載事項の変更».«変更を届け出た日»
attribute [provision "35_8/2", term "遅滞なく、その旨を経済産業大臣に届け出た" paraphrase "遅滞なく、その旨を経済産業大臣に届け出なければならない" en "has notified the Minister without delay"] «割賦販売法».«事業計画書の記載事項の変更».«変更を遅滞なく届け出た»

/-- 第三十五条の八: 指定受託機関の一の事業年度に関する事実。 -/
@[provision "35_8"]
structure «受託機関の事業年度の事実» where
  /-- 指定受託機関。 -/
  «受託機関» : «受託機関»
  /-- 事業年度の初日。 -/
  «事業年度の初日» : Date
  /-- 事業年度の末日。 -/
  «事業年度の末日» : Date
  /-- 第一項: その事業年度の事業計画書を作成し、経済産業大臣に提出した日。提出していなければ none。 -/
  «事業計画書を提出した日» : Option Date
  /-- 第二項: 事業計画書に記載した事項の変更。 -/
  «事業計画書の変更» : List «事業計画書の記載事項の変更»
  /-- 第三項: その事業年度の事業報告書を作成し、経済産業大臣に提出した日。提出していなければ none。 -/
  «事業報告書を提出した日» : Option Date
  /-- 第三項: 行政機関の休日（行政機関の休日に関する法律第一条。土曜日・日曜日を除く。）。 -/
  «事業報告書の提出期限に係る行政機関の休日» : List Date
  deriving Repr, DecidableEq
attribute [provision "35_8/1", term "事業年度の初日" paraphrase "毎事業年度開始前" en "first day of the business year"] «割賦販売法».«受託機関の事業年度の事実».«事業年度の初日»
attribute [provision "35_8/3", term "事業年度の末日" paraphrase "毎事業年度経過後三月以内" en "last day of the business year"] «割賦販売法».«受託機関の事業年度の事実».«事業年度の末日»
attribute [provision "35_8/1", term "事業計画書を提出した日" paraphrase "その事業年度の事業計画書を作成し、経済産業大臣に提出しなければならない" en "date on which the business plan was submitted"] «割賦販売法».«受託機関の事業年度の事実».«事業計画書を提出した日»
attribute [provision "35_8/3", term "事業報告書を提出した日" paraphrase "その事業年度の事業報告書を作成し、経済産業大臣に提出しなければならない" en "date on which the business report was submitted"] «割賦販売法».«受託機関の事業年度の事実».«事業報告書を提出した日»
attribute [provision "35_8/3", term "行政機関の休日" paraphrase "毎事業年度経過後三月以内" en "holidays of administrative organs (for the business report deadline)"] «割賦販売法».«受託機関の事業年度の事実».«事業報告書の提出期限に係る行政機関の休日»

/-! ## 第一項 -/

/-- 第一項: 指定受託機関は、毎事業年度開始前に、その事業年度の事業計画書を作成し、経済産業大臣に
提出しなければならない。 -/
@[provision "35_8/1", term "事業計画書の提出" context "指定受託機関" paraphrase "その事業年度の事業計画書を作成し、経済産業大臣に提出しなければならない" en "submission of the business plan (designated trust institution)"]
def «受託機関の事業計画書提出義務» (x : «受託機関の事業年度の事実») : Option Deadline :=
  if «指定受託機関» x.«受託機関» then some (.onOrBefore (x.«事業年度の初日».subDays 1)) else none

/-- 第一項の義務を満たす。 -/
@[provision "35_8/1"]
def «受託機関の事業計画書提出義務を満たす» (x : «受託機関の事業年度の事実») : Prop :=
  ∀ d ∈ («受託機関の事業計画書提出義務» x).toList,
    ∃ f ∈ x.«事業計画書を提出した日».toList, d.metBy f false = true

instance (x : «受託機関の事業年度の事実») : Decidable («受託機関の事業計画書提出義務を満たす» x) := by
  unfold «受託機関の事業計画書提出義務を満たす»; infer_instance

/-! ## 第二項 -/

/-- 第二項: 指定受託機関は、事業計画書に記載した事項を変更したときは、遅滞なく、その旨を経済産業
大臣に届け出なければならない（変更ごとの義務）。 -/
@[provision "35_8/2", term "事業計画書の変更の届出" context "指定受託機関" paraphrase "事業計画書に記載した事項を変更したときは、遅滞なく、その旨を経済産業大臣に届け出なければならない" en "notification of changes to the business plan (designated trust institution)"]
def «受託機関の事業計画書変更届出義務» (x : «受託機関の事業年度の事実»)
    (_c : «事業計画書の記載事項の変更») : Option Deadline :=
  if «指定受託機関» x.«受託機関» then some .withoutDelay else none

/-- 第二項の義務を満たす: 変更のすべてについて、遅滞なく届け出た。 -/
@[provision "35_8/2"]
def «受託機関の事業計画書変更届出義務を満たす» (x : «受託機関の事業年度の事実») : Prop :=
  ∀ c ∈ x.«事業計画書の変更», ∀ d ∈ («受託機関の事業計画書変更届出義務» x c).toList,
    ∃ f ∈ c.«変更を届け出た日».toList, c.«変更した日» ≤ f ∧ d.metBy f c.«変更を遅滞なく届け出た» = true

instance (x : «受託機関の事業年度の事実») :
    Decidable («受託機関の事業計画書変更届出義務を満たす» x) := by
  unfold «受託機関の事業計画書変更届出義務を満たす»; infer_instance

/-! ## 第三項 -/

/-- 第三項: 毎事業年度経過後三月以内（事業報告書の提出の期間）。 -/
@[provision "35_8/3"]
def «事業報告書の提出期間» : Period := .months 3

/-- 第三項: 指定受託機関は、毎事業年度経過後三月以内に、その事業年度の事業報告書を作成し、経済産業
大臣に提出しなければならない。 -/
@[provision "35_8/3", term "事業報告書の提出" context "指定受託機関" paraphrase "その事業年度の事業報告書を作成し、経済産業大臣に提出しなければならない" en "submission of the business report (designated trust institution)"]
def «受託機関の事業報告書提出義務» (x : «受託機関の事業年度の事実») : Option Deadline :=
  if «指定受託機関» x.«受託機関» then
    some (Deadline.withinRolled x.«事業年度の末日» «事業報告書の提出期間» x.«事業報告書の提出期限に係る行政機関の休日»)
  else none

/-- 第三項の義務を満たす。 -/
@[provision "35_8/3"]
def «受託機関の事業報告書提出義務を満たす» (x : «受託機関の事業年度の事実») : Prop :=
  ∀ d ∈ («受託機関の事業報告書提出義務» x).toList,
    ∃ f ∈ x.«事業報告書を提出した日».toList, d.metBy f false = true

instance (x : «受託機関の事業年度の事実») : Decidable («受託機関の事業報告書提出義務を満たす» x) := by
  unfold «受託機関の事業報告書提出義務を満たす»; infer_instance

end «割賦販売法»
