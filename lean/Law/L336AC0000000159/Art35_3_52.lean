import Horei
import Law.L336AC0000000159.Art30_2

/-!
# 割賦販売法 第三十五条の三の五十二（改善命令）

第一項（経済産業大臣が、指定信用情報機関に対し、財産の状況又は業務の運営を改善するため必要な措置をとるべきことを
命ずることができる場合）を符号化する。

* 指定信用情報機関であるかは第三十条の二第三項の `«指定信用情報機関»`（命令の日に判断）。

読み方（銀行法第五十二条の八十二第一項と同じ扱い）:
* 「特定信用情報提供等業務の適正かつ確実な遂行を確保するため必要があると認めるとき」「その必要の限度において」
  「改善するため必要な措置」は判断を要する事項（`status "open"`）。
-/

open Horei

namespace «割賦販売法»

instrument "336AC0000000159" "336AC0000000159_20250601_504AC0000000068" "法律" "割賦販売法"

namespace «第三十五条の三の五十二»

-- lint: allow duplicate-field 35_3_52/1 第三十五条の三の五十二の改善命令の日であり、廃止命令（別の処分）の日とは別の問いである。

/-! ## 事実 -/

/-- 改善を命ずる対象。 -/
@[provision "35_3_52/1"]
inductive «改善の対象» where
  /-- 財産の状況。 -/
  | «財産の状況»
  /-- 業務の運営。 -/
  | «業務の運営»
  deriving Repr, DecidableEq

/-- 一の改善命令とその判断に要する事実。 -/
@[provision "35_3_52/1"]
structure «改善命令の事実» where
  /-- 命令を受ける機関（指定を受けた日、受けた指定の取消し）。 -/
  «機関» : «信用情報機関»
  /-- 命令の日。 -/
  «命令の日» : Date
  /-- 特定信用情報提供等業務の運営に関し、その適正かつ確実な遂行を確保するため必要があると認めるか（判断を要する
  事項）。 -/
  «適正かつ確実な遂行を確保するため必要があると認める» : Bool
  /-- 改善を命ずる対象。 -/
  «対象» : «改善の対象»
  /-- 命ずる措置が、その対象を改善するため必要な措置であるか（判断を要する事項）。 -/
  «改善するため必要な措置である» : Bool
  /-- 命令がその必要の限度においてのものであるか（判断を要する事項）。 -/
  «必要の限度においてのものである» : Bool
  deriving Repr, DecidableEq
attribute [provision "35_3_52/1", term "命令の日" paraphrase "命ずることができる" en "date of the order"] «割賦販売法».«第三十五条の三の五十二».«改善命令の事実».«命令の日»
attribute [provision "35_3_52/1", term "改善を命ずる対象" paraphrase "財産の状況又はその業務の運営" en "subject of the improvement order"] «割賦販売法».«第三十五条の三の五十二».«改善命令の事実».«対象»

/-! ## 第一項 -/

/-- 第一項: 特定信用情報提供等業務の適正かつ確実な遂行を確保するため必要があると認めるとき（判断を要する事項）。 -/
@[provision "35_3_52/1", term "特定信用情報提供等業務の適正かつ確実な遂行を確保するため必要があると認めるとき"
    en "when necessary to ensure proper and secure conduct of the specified credit information provision business"
    status "open"]
def «必要があると認める» (x : «改善命令の事実») : Prop :=
  x.«適正かつ確実な遂行を確保するため必要があると認める» = true

instance (x : «改善命令の事実») : Decidable («必要があると認める» x) := by
  unfold «必要があると認める»; infer_instance

/-- 第一項: 財産の状況又はその業務の運営を改善するため必要な措置（判断を要する事項）。 -/
@[provision "35_3_52/1", term "財産の状況又はその業務の運営を改善するため必要な措置" context "指定信用情報機関" en "measures necessary to improve the financial condition or business operation" status "open"]
def «改善するため必要な措置» (x : «改善命令の事実») : Prop := x.«改善するため必要な措置である» = true

instance (x : «改善命令の事実») : Decidable («改善するため必要な措置» x) := by
  unfold «改善するため必要な措置»; infer_instance

/-- 第一項: その必要の限度において（判断を要する事項）。 -/
@[provision "35_3_52/1", term "その必要の限度において" context "指定信用情報機関の改善命令"
    en "to the extent necessary" status "open"]
def «必要の限度において» (x : «改善命令の事実») : Prop := x.«必要の限度においてのものである» = true

instance (x : «改善命令の事実») : Decidable («必要の限度において» x) := by
  unfold «必要の限度において»; infer_instance

/-- 第一項: 経済産業大臣は、指定信用情報機関の特定信用情報提供等業務の運営に関し、特定信用情報提供等業務の適正かつ
確実な遂行を確保するため必要があると認めるときは、その必要の限度において、当該指定信用情報機関に対し、財産の状況
又はその業務の運営を改善するため必要な措置をとるべきことを命ずることができる。 -/
@[provision "35_3_52/1", term "必要な措置をとるべきことを命ずることができる" context "指定信用情報機関" en "improvement order to a designated credit information agency"]
def «改善命令をすることができる» (x : «改善命令の事実») : Prop :=
  «指定信用情報機関» x.«命令の日» x.«機関» ∧
  «必要があると認める» x ∧
  «改善するため必要な措置» x ∧
  «必要の限度において» x

instance (x : «改善命令の事実») : Decidable («改善命令をすることができる» x) := by
  unfold «改善命令をすることができる»; infer_instance

end «第三十五条の三の五十二»

end «割賦販売法»
