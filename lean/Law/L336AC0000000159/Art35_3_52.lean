import Horei
import Law.L323AC0000000120.Organs
import Law.L336AC0000000159.Art30_2
import Law.L336AC0000000159.Art48

/-!
# 割賦販売法 第三十五条の三の五十二（改善命令）

第一項（経済産業大臣が、指定信用情報機関に対し、財産の状況又は業務の運営を改善するため必要な措置をとるべきことを
命ずることができる場合）を符号化する。

* 指定信用情報機関であるかは第三十条の二第三項の `«指定信用情報機関»`（命令の日に判断）。

読み方（銀行法第五十二条の八十二第一項と同じ扱い）:
* 「特定信用情報提供等業務の適正かつ確実な遂行を確保するため必要があると認めるとき」「その必要の限度において」
  「改善するため必要な措置」は判断を要する事項（`status "open"`）。

関係による符号化（`Horei.Relation`）:
* 一の改善命令は実体（`«改善命令»`）であり、命令の日、経済産業大臣の認定、必要な措置であるか、
  必要の限度においてのものであるかはその命令の事実（`«第三十五条の三の五十二の事実»`）として問う。命令を受ける指定信用情報機関は
  人（`Ref «民法».«人»`）であり、規定はその人と命令を受け取る（旧符号化では命令の事実の中に機関の記録
  `«信用情報機関»` を持つていた。）。指定を受けた日と指定の取消しは第三十条の二の `«指定信用情報機関の事実»` の
  その人の事実である。
* 本条は経済産業大臣の権限（「できる」）である。命令の権限は定数（`«改善命令の権限»`、
  `named% "割賦販売法第三十五条の三の五十二第一項の命令"`）とし、命令をする行政機関は第四十八条により
  （政令で地方支分部局の長に行わせる場合はその長）`«第四十八条_行使者»` で定める（`«命令をする行政機関»`）。
* 旧符号化の `lint: allow duplicate-field`（命令の日と廃止命令の日の区別）は、命令の日が本条の命令の実体の事実と
  なつたので要しない。
-/

open Horei

namespace «割賦販売法»

instrument "336AC0000000159" "336AC0000000159_20250601_504AC0000000068" "法律" "割賦販売法"

namespace «第三十五条の三の五十二»

/-! ## 事実 -/

/-- 第一項: 経済産業大臣が指定信用情報機関に対してする一の改善命令。 -/
@[provision "35_3_52/1", term "命ずる" actor "経済産業大臣" en "order (one order)", entity]
structure «改善命令» where
  deriving Repr, DecidableEq

/-- 第一項の判断に必要な、改善命令に関する事実。指定信用情報機関であるかは第三十条の二の事実で、命令をする
行政機関は第四十八条の事実で判断する。 -/
@[provision "35_3_52/1", situation]
structure «第三十五条の三の五十二の事実» extends «指定信用情報機関の事実», «第四十八条の権限の事実» where
  /-- 命令の日。 -/
  «命令の日» : Ref «改善命令» → Date
  /-- 経済産業大臣が、命令の相手方の特定信用情報提供等業務の運営に関し、その適正かつ確実な遂行を確保するため
  必要があると認めたか（判断を要する事項）。 -/
  «適正かつ確実な遂行を確保するため必要があると認める» : Ref «改善命令» → Bool
  /-- 命ずる措置が、その対象を改善するため必要な措置であるか（判断を要する事項）。 -/
  «改善するため必要な措置である» : Ref «改善命令» → Bool
  /-- 命令がその必要の限度においてのものであるか（判断を要する事項）。 -/
  «必要の限度においてのものである» : Ref «改善命令» → Bool
attribute [provision "35_3_52/1", term "命ずる" en "order (date the order is given)"] «割賦販売法».«第三十五条の三の五十二».«第三十五条の三の五十二の事実».«命令の日»
attribute [provision "35_3_52/1", term "指定信用情報機関の特定信用情報提供等業務の運営に関し、特定信用情報提供等業務の適正かつ確実な遂行を確保するため必要があると認めるとき" en "when finding it necessary, in relation to the operation of the agency's specified credit information provision business, to ensure the proper and secure conduct of that business" status "open"] «割賦販売法».«第三十五条の三の五十二».«第三十五条の三の五十二の事実».«適正かつ確実な遂行を確保するため必要があると認める»
attribute [provision "35_3_52/1", term "財産の状況又はその業務の運営を改善するため必要な措置" en "measures necessary to improve the financial condition or business operation (whether the measures ordered are such)" status "open"] «割賦販売法».«第三十五条の三の五十二».«第三十五条の三の五十二の事実».«改善するため必要な措置である»
attribute [provision "35_3_52/1", term "その必要の限度において" en "to the extent necessary (whether the order is within it)" status "open"] «割賦販売法».«第三十五条の三の五十二».«第三十五条の三の五十二の事実».«必要の限度においてのものである»

/-! ## 第一項 -/

/-- 第一項: 指定信用情報機関に対し改善のため必要な措置をとるべきことを命ずる経済産業大臣の権限。 -/
@[provision "35_3_52/1", term "財産の状況又はその業務の運営を改善するため必要な措置をとるべきことを命ずることができる"
    actor "経済産業大臣"
    en "may order it to take measures necessary to improve its financial condition or business operation"]
def «改善命令の権限» : Ref «第四十八条の権限» := named% "割賦販売法第三十五条の三の五十二第一項の命令"

/-- 第一項: 特定信用情報提供等業務の適正かつ確実な遂行を確保するため必要があると認めるとき（判断を要する事項）。 -/
@[provision "35_3_52/1", term "指定信用情報機関の特定信用情報提供等業務の運営に関し、特定信用情報提供等業務の適正かつ確実な遂行を確保するため必要があると認めるとき"
    actor "経済産業大臣"
    en "when finding it necessary, in relation to the operation of the agency's specified credit information provision business, to ensure the proper and secure conduct of that business"
    status "open"]
def «必要があると認める» (w : «第三十五条の三の五十二の事実») («命令» : Ref «改善命令») : Prop :=
  w.«適正かつ確実な遂行を確保するため必要があると認める» «命令» = true

instance (w : «第三十五条の三の五十二の事実») (o : Ref «改善命令») : Decidable («必要があると認める» w o) := by
  unfold «必要があると認める»; infer_instance

/-- 第一項: 財産の状況又はその業務の運営を改善するため必要な措置（判断を要する事項）。 -/
@[provision "35_3_52/1", term "財産の状況又はその業務の運営を改善するため必要な措置" en "measures necessary to improve the financial condition or business operation" status "open"]
def «改善するため必要な措置» (w : «第三十五条の三の五十二の事実») («命令» : Ref «改善命令») : Prop :=
  w.«改善するため必要な措置である» «命令» = true

instance (w : «第三十五条の三の五十二の事実») (o : Ref «改善命令») : Decidable («改善するため必要な措置» w o) := by
  unfold «改善するため必要な措置»; infer_instance

/-- 第一項: その必要の限度において（判断を要する事項）。 -/
@[provision "35_3_52/1", term "その必要の限度において"
    en "to the extent necessary" status "open"]
def «必要の限度において» (w : «第三十五条の三の五十二の事実») («命令» : Ref «改善命令») : Prop :=
  w.«必要の限度においてのものである» «命令» = true

instance (w : «第三十五条の三の五十二の事実») (o : Ref «改善命令») : Decidable («必要の限度において» w o) := by
  unfold «必要の限度において»; infer_instance

/-- 第一項: 経済産業大臣は、指定信用情報機関の特定信用情報提供等業務の運営に関し、特定信用情報提供等業務の適正かつ
確実な遂行を確保するため必要があると認めるときは、その必要の限度において、当該指定信用情報機関に対し、財産の状況
又はその業務の運営を改善するため必要な措置をとるべきことを命ずることができる。命令の相手方は命令の日に指定信用情報
機関である者である。 -/
@[provision "35_3_52/1", term "経済産業大臣は、指定信用情報機関の特定信用情報提供等業務の運営に関し、特定信用情報提供等業務の適正かつ確実な遂行を確保するため必要があると認めるときは、その必要の限度において、当該指定信用情報機関に対し、財産の状況又はその業務の運営を改善するため必要な措置をとるべきことを命ずることができる" en "The Minister of Economy, Trade and Industry may, when finding it necessary, in relation to the operation of a designated credit information agency's specified credit information provision business, to ensure the proper and secure conduct of that business, order that agency, to the extent necessary, to take measures necessary to improve its financial condition or business operation"]
def «改善命令をすることができる» (w : «第三十五条の三の五十二の事実») («指定信用情報機関» : Ref «民法».«人»)
    («命令» : Ref «改善命令») : Prop :=
  «割賦販売法».«指定信用情報機関» (w.«命令の日» «命令») w.«to指定信用情報機関の事実» «指定信用情報機関» ∧
  «必要があると認める» w «命令» ∧
  «改善するため必要な措置» w «命令» ∧
  «必要の限度において» w «命令»

instance (w : «第三十五条の三の五十二の事実») (p : Ref «民法».«人») (o : Ref «改善命令») :
    Decidable («改善命令をすることができる» w p o) := by
  unfold «改善命令をすることができる»; infer_instance

/-- 第一項: 命令をする行政機関（第四十八条により、この権限を当該指定信用情報機関について行う行政機関。経済産業
大臣、又は政令で行わせることとされた地方支分部局の長）。 -/
@[provision "35_3_52/1", term "経済産業大臣" en "the Minister of Economy, Trade and Industry"]
def «命令をする行政機関» (w : «第三十五条の三の五十二の事実») («指定信用情報機関» : Ref «民法».«人») :
    Ref «国家行政組織法».«行政機関» :=
  «第四十八条_行使者» w.«to第四十八条の権限の事実» «改善命令の権限» «指定信用情報機関»

end «第三十五条の三の五十二»

end «割賦販売法»
