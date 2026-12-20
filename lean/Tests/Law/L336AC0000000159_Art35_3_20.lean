import Law.L336AC0000000159.Art35_3_20
import Tests.Law.L336AC0000000159_Art35_3_2

open Horei «割賦販売法» «割賦販売法第二条のテスト» «割賦販売法第三十五条の三の二のテスト»

namespace «割賦販売法第三十五条の三の二十のテスト»

set_option maxRecDepth 20000

/-! # 割賦販売法 第三十五条の三の二十 のテスト

第三十五条の三の二のテストの状況（あつせん業者が取引1・取引4 の個別信用購入あつせんを業として行い、他の者は
一括払のあつせん（取引2）だけをする。）を用いる。 -/

/-- あつせん業者が個別信用購入あつせんを業として行うか `b`、委託しているか `i`、各措置を講じているか（情報 `j`、
委託業務 `k`、適切な業務の実施 `a`、苦情 `c`）。 -/
def «事実» (b i j k a c : Bool) : «第三十五条の三の二十の事実» :=
  { «基本».«to個別信用購入あつせん業者の事実» with
    «個別信用購入あつせんとして業として行う取引» := fun p =>
      if b && p == «あつせん業者» then [«取引1», «取引4»] else if p = «他の者» then [«取引2»] else []
    «第三十五条の三の二十_個別信用購入あつせんの業務を第三者に委託している» := fun p => i && p == «あつせん業者»
    «第三十五条の三の二十_購入者等に関する情報の適正な取扱いのための措置を講じている» := fun p =>
      j && p == «あつせん業者»
    «第三十五条の三の二十_個別信用購入あつせんの委託業務の適確な遂行のための措置を講じている» := fun p =>
      k && p == «あつせん業者»
    «第三十五条の三の二十_知識経験財産の状況及び契約締結の目的に照らして適切な業務の実施のための措置を講じている» :=
      fun p => a && p == «あつせん業者»
    «第三十五条の三の二十_購入者等からの苦情の適切かつ迅速な処理のための措置を講じている» := fun p =>
      c && p == «あつせん業者» }

/-- あつせん業者が負う、特定の者に対するものでない継続的な義務。 -/
def «あつせん業者の義務» : Duty «民法».«人» «国家行政組織法».«行政機関» :=
  { obligor := .person «あつせん業者», owedTo := .none, deadline := .continuing }

/-- 業務を委託し、すべての措置を講じている業者。 -/
example : «第三十五条の三の二十».«義務» («事実» true true true true true true) «あつせん業者» =
    some «あつせん業者の義務» := by decide
example : «第三十五条の三の二十».«義務を守っている» («事実» true true true true true true) «あつせん業者» := by
  decide
/-- 個別信用購入あつせんを業としない者には義務はない。 -/
example : «第三十五条の三の二十».«義務» («事実» false true true true true true) «あつせん業者» = none := by
  decide
/-- 情報の適正な取扱いの措置を欠く。 -/
example : ¬ «第三十五条の三の二十».«義務を守っている» («事実» true true false true true true) «あつせん業者» := by
  decide
/-- 委託しているのに委託業務の措置を欠く。 -/
example : ¬ «第三十五条の三の二十».«義務を守っている» («事実» true true true false true true) «あつせん業者» := by
  decide
/-- 委託していなければ委託業務の措置は問わない。 -/
example : «第三十五条の三の二十».«義務を守っている» («事実» true false true false true true) «あつせん業者» := by
  decide
/-- 適切な業務の実施の措置を欠く。 -/
example : ¬ «第三十五条の三の二十».«義務を守っている» («事実» true true true true false true) «あつせん業者» := by
  decide
/-- 苦情処理の措置を欠く。 -/
example : ¬ «第三十五条の三の二十».«義務を守っている» («事実» true true true true true false) «あつせん業者» := by
  decide
/-- 業としない者は措置を欠いても違反しない。 -/
example : «第三十五条の三の二十».«義務を守っている» («事実» false true true true true false) «あつせん業者» := by
  decide
/-- 関係による符号化で言えること: 同じ状況で、一括払のあつせんだけをする他の者には義務が生じない
（措置を講じていなくても守っている。）。 -/
example : «第三十五条の三の二十».«義務» («事実» true true true true true true) «他の者» = none := by decide
example : «第三十五条の三の二十».«義務を守っている» («事実» true true true true true true) «他の者» := by decide

#vector «第三十五条の三の二十».«義務» («事実» true true true true true true) «あつせん業者»
#vector «第三十五条の三の二十».«義務を守っている» («事実» true true true true true true) «あつせん業者»
#vector «第三十五条の三の二十».«義務を守っている» («事実» true true true true false true) «あつせん業者»
#vector «第三十五条の三の二十».«義務» («事実» false true true true true true) «あつせん業者»
#vector «第三十五条の三の二十».«委託業務の適確な遂行のために必要な措置を講じている»
  («事実» true false true false true true) «あつせん業者»
#vector «第三十五条の三の二十».«義務» («事実» true true true true true true) «他の者»

end «割賦販売法第三十五条の三の二十のテスト»
