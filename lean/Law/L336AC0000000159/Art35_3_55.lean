import Horei
import Law.L356AC0000000059.Art52_84
import Law.L336AC0000000159.Art30_2
import Law.L336AC0000000159.Art35_3_36
import Law.L336AC0000000159.Art35_3_53
import Law.L336AC0000000159.Art35_3_54

/-!
# 割賦販売法 第三十五条の三の五十五（特定信用情報提供等業務移転命令）

第一項（経済産業大臣が指定信用情報機関に特定信用情報提供等業務の全部又は一部を他の指定信用情報機関に
行わせることを命ずることができる場合、第一号〜第四号）、第二項（命令の官報公示の義務）を符号化する。

* 指定信用情報機関であるかは第三十条の二第三項の `«指定信用情報機関»`（命令の日に判断）。
* 第一号は第三十五条の三の五十四の `«処分をすることができる»` を、同時にする指定の取消し又は業務の停止の
  命令に適用して判定する（前条の事実 `«第三十五条の三の五十四».«事実»` を受け取る。）。

* 第二号: 同時にする第三十五条の三の五十三第一項の認可の対象（同条の `«業務の休廃止»`）が、同項の認可を要する
  休止又は廃止（`«認可を要する休止又は廃止»`）であること。

読み方:
* 第三号「おそれがあると認められるとき」は判断を要する事項（`status "open"`）。第四号「天災その他の事由に
  より…困難となつたとき」も事実の判断であり入力とする。
* 「他の指定信用情報機関」: 業務を行わせる相手が命令の日に指定信用情報機関であること。
* 第二項の公示には期限の定めがないので `.continuing` とする。
-/

-- lint: allow duplicate-field 35_3_55/2 «官報で公示した日» は第三十五条の三の三十六第二項（指定）・第三十五条の三の五十四第二項（指定の取消し）の公示の日であり、本条は移転命令（別の処分）の公示の日を問う。

open Horei

namespace «割賦販売法»

instrument "336AC0000000159" "336AC0000000159_20250601_504AC0000000068" "法律" "割賦販売法"

namespace «第三十五条の三の五十五»

/-! ## 事実 -/

/-- 第三十五条の三の五十五の判断に要する、一の指定信用情報機関に関する事実。 -/
@[provision "35_3_55/1"]
structure «事実» where
  /-- 当該指定信用情報機関と、前条（第三十五条の三の五十四）の判断に要する事実。 -/
  «前条の事実» : «第三十五条の三の五十四».«事実»
  /-- 第一号: 同時にする前条第一項の処分。しなければ none。 -/
  «前条第一項の処分» : Option «第三十五条の三の五十四».«処分»
  /-- 第二号: 同時にする第三十五条の三の五十三第一項の認可の対象である休止又は廃止。しなければ none。 -/
  «同時にする第三十五条の三の五十三第一項の認可» : Option «第三十五条の三の五十三».«業務の休廃止»
  /-- 第三号: 弁済期にある債務の弁済が特定信用情報提供等業務の継続に著しい支障を来すこととなる事態又は
  破産手続開始の原因となる事実が生ずるおそれがあると認められるか（判断を要する事項）。 -/
  «債務の弁済が業務の継続に著しい支障を来す事態又は破産手続開始の原因となる事実が生ずるおそれがある» : Bool
  /-- 第四号: 天災その他の事由により特定信用情報提供等業務の全部又は一部を実施することが困難となつたか。 -/
  «天災その他の事由により業務を実施することが困難となつた» : Bool
  deriving Repr, DecidableEq
attribute [provision "35_3_55/1/1", term "前条第一項の規定による指定の取消し又は業務の停止の命令" paraphrase "前条第一項の規定により第三十五条の三の三十六第一項の規定による指定を取り消し、又は特定信用情報提供等業務の全部若しくは一部の停止を命ずる" en "disposition under paragraph 1 of the preceding Article (revocation of designation or order to suspend business)"] «割賦販売法».«第三十五条の三の五十五».«事実».«前条第一項の処分»
attribute [provision "35_3_55/1/4", term "天災その他の事由により特定信用情報提供等業務の全部又は一部を実施することが困難となつた" en "has become unable to carry out all or part of the specified credit information provision business due to a natural disaster or other cause"] «割賦販売法».«第三十五条の三の五十五».«事実».«天災その他の事由により業務を実施することが困難となつた»

/-- 第一項: 命令の内容。 -/
@[provision "35_3_55/1"]
structure «移転命令» where
  /-- 他の指定信用情報機関に行わせる特定信用情報提供等業務の範囲（全部又は一部）。 -/
  «範囲» : «銀行法».«停止の範囲»
  /-- 業務を行わせる他の指定信用情報機関。 -/
  «他の指定信用情報機関» : «信用情報機関»
  deriving Repr, DecidableEq
attribute [provision "35_3_55/1", term "特定信用情報提供等業務の全部又は一部" en "scope (all or part) of the specified credit information provision business to be transferred"] «割賦販売法».«第三十五条の三の五十五».«移転命令».«範囲»

/-! ## 第一項各号 -/

/-- 第一号: 前条第一項の処分のうち、指定の取消し又は特定信用情報提供等業務の全部若しくは一部の停止の命令。 -/
@[provision "35_3_55/1/1"]
def «指定の取消し又は業務の停止の命令» (s : «第三十五条の三の五十四».«処分») : Prop :=
  match s with
  | .«指定の取消し» => True
  | .«業務の停止の命令» _ _ _ => True
  | _ => False

instance (s : «第三十五条の三の五十四».«処分») : Decidable («指定の取消し又は業務の停止の命令» s) := by
  unfold «指定の取消し又は業務の停止の命令»; split <;> infer_instance

/-- 第一号: 前条第一項の規定により第三十五条の三の三十六第一項の規定による指定を取り消し、又は特定信用
情報提供等業務の全部若しくは一部の停止を命ずるとき（同項によりその処分をすることができるとき）。 -/
@[provision "35_3_55/1/1"]
def «第一号» («基準日» : Date) (x : «事実») : Prop :=
  ∃ s ∈ x.«前条第一項の処分».toList,
    «指定の取消し又は業務の停止の命令» s ∧
    «第三十五条の三の五十四».«処分をすることができる» «基準日» x.«前条の事実» s

instance («基準日» : Date) (x : «事実») : Decidable («第一号» «基準日» x) := by
  unfold «第一号»; infer_instance

/-- 第二号: 第三十五条の三の五十三第一項の認可をするとき（同項の認可を要する休止又は廃止について認可をする。）。 -/
@[provision "35_3_55/1/2"]
def «第二号» (x : «事実») : Prop :=
  ∃ y ∈ x.«同時にする第三十五条の三の五十三第一項の認可».toList,
    «第三十五条の三の五十三».«認可を要する休止又は廃止» x.«前条の事実».«機関» y

instance (x : «事実») : Decidable («第二号» x) := by
  unfold «第二号»; infer_instance

/-- 第三号: 弁済期にある債務の弁済が特定信用情報提供等業務の継続に著しい支障を来すこととなる事態又は破産
手続開始の原因となる事実が生ずるおそれがあると認められるとき（判断を要する事項）。 -/
@[provision "35_3_55/1/3", term "特定信用情報提供等業務の継続に著しい支障を来すこととなる事態又は破産手続開始の原因となる事実が生ずるおそれがある" en "is at risk of a situation in which repayment of debts due would seriously hinder the continuation of the business, or of facts constituting grounds for commencing bankruptcy proceedings" status "open"]
def «第三号» (x : «事実») : Prop :=
  x.«債務の弁済が業務の継続に著しい支障を来す事態又は破産手続開始の原因となる事実が生ずるおそれがある» = true

instance (x : «事実») : Decidable («第三号» x) := by
  unfold «第三号»; infer_instance

/-- 第四号: 指定信用情報機関が天災その他の事由により特定信用情報提供等業務の全部又は一部を実施することが
困難となつたとき。 -/
@[provision "35_3_55/1/4"]
def «第四号» (x : «事実») : Prop := x.«天災その他の事由により業務を実施することが困難となつた» = true

instance (x : «事実») : Decidable («第四号» x) := by
  unfold «第四号»; infer_instance

/-- 第一項: 指定信用情報機関が次の各号のいずれかに該当する（基準日は命令の日）。 -/
@[provision "35_3_55/1"]
def «各号のいずれかに該当する» («基準日» : Date) (x : «事実») : Prop :=
  «指定信用情報機関» «基準日» x.«前条の事実».«機関» ∧
  («第一号» «基準日» x ∨ «第二号» x ∨ «第三号» x ∨ «第四号» x)

instance («基準日» : Date) (x : «事実») : Decidable («各号のいずれかに該当する» «基準日» x) := by
  unfold «各号のいずれかに該当する»; infer_instance

/-- 第一項: 経済産業大臣は、指定信用情報機関が次の各号のいずれかに該当するときは、当該指定信用情報機関に
対し、特定信用情報提供等業務の全部又は一部を他の指定信用情報機関に行わせることを命ずることができる。
基準日は命令の日。 -/
@[provision "35_3_55/1", term "特定信用情報提供等業務移転命令" paraphrase "他の指定信用情報機関に行わせることを命ずることができる" en "order to transfer the specified credit information provision business"]
def «移転命令をすることができる» («基準日» : Date) (x : «事実») (m : «移転命令») : Prop :=
  «各号のいずれかに該当する» «基準日» x ∧ «指定信用情報機関» «基準日» m.«他の指定信用情報機関»

instance («基準日» : Date) (x : «事実») (m : «移転命令») :
    Decidable («移転命令をすることができる» «基準日» x m) := by
  unfold «移転命令をすることができる»; infer_instance

/-! ## 第二項 -/

/-- 第二項: した命令とその公示に関する事実。 -/
@[provision "35_3_55/2"]
structure «命令と公示» where
  /-- した命令。 -/
  «命令» : «移転命令»
  /-- 命令をした日。 -/
  «命令をした日» : Date
  /-- その旨を官報で公示した日。公示していなければ none。 -/
  «官報で公示した日» : Option Date
  deriving Repr, DecidableEq
attribute [provision "35_3_55/2", term "命令をした日" paraphrase "前項の規定による命令をしたとき" en "date of the order"] «割賦販売法».«第三十五条の三の五十五».«命令と公示».«命令をした日»
attribute [provision "35_3_55/2", term "官報で公示した日" paraphrase "その旨を官報で公示しなければならない" en "date of public notice in the Official Gazette"] «割賦販売法».«第三十五条の三の五十五».«命令と公示».«官報で公示した日»

/-- 第二項: 経済産業大臣は、前項の規定による命令をしたときは、その旨を官報で公示しなければならない。
指定信用情報機関に対して命令をしたときに生ずる。期限の定めはない。 -/
@[provision "35_3_55/2", term "特定信用情報提供等業務移転命令の公示" paraphrase "その旨を官報で公示しなければならない" en "public notice of an order to transfer the specified credit information provision business"]
def «公示義務» (x : «事実») (p : «命令と公示») : Option Deadline :=
  if «指定信用情報機関» p.«命令をした日» x.«前条の事実».«機関» then some .continuing else none

/-- 第二項の義務を満たす: その旨を官報で公示した。 -/
@[provision "35_3_55/2"]
def «公示義務を満たす» (x : «事実») (p : «命令と公示») : Prop :=
  ∀ d ∈ («公示義務» x p).toList, ∃ f ∈ p.«官報で公示した日».toList, d.metBy f true = true

instance (x : «事実») (p : «命令と公示») : Decidable («公示義務を満たす» x p) := by
  unfold «公示義務を満たす»; infer_instance

end «第三十五条の三の五十五»

end «割賦販売法»
