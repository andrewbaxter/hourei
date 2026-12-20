import Law.L336AC0000000159.Art30_5_2
import Tests.Law.L336AC0000000159_Art35_3_60

open Horei «割賦販売法» «割賦販売法第二条のテスト»

namespace «割賦販売法第三十条の五の二のテスト»

set_option maxRecDepth 20000

/-! # 割賦販売法 第三十条の五の二 のテスト

第三十五条の三の六十のテストの包括信用購入あつせん（取引1。あつせん業者が代金に相当する額を交付する。）を用い、
あつせん業者（カード会社）がこれを業として主体として行う。 -/

/-- カード会社（あつせん業者）が業として行うか `b`、委託しているか `i`、各措置を講じているか（情報 `j`、委託業務
`k`、苦情 `c`）。 -/
def «事実» (b i j k c : Bool) : «第三十条の五の二の事実» :=
  { «割賦販売法第三十五条の三の六十のテスト».«除外なし» «割賦販売法第三十五条の三の六十のテスト».«包括» with
    «包括信用購入あつせんを業として行う» := fun p => b && p == «あつせん業者»
    «包括信用購入あつせんの主体として行う取引» := fun p => if p = «あつせん業者» then [«取引1»] else []
    «第三十条の五の二_業務を第三者に委託している» := fun p => i && p == «あつせん業者»
    «第三十条の五の二_情報の適正な取扱いのための措置を講じている» := fun p => j && p == «あつせん業者»
    «第三十条の五の二_委託業務の適確な遂行のための措置を講じている» := fun p => k && p == «あつせん業者»
    «第三十条の五の二_苦情の適切かつ迅速な処理のための措置を講じている» := fun p => c && p == «あつせん業者» }

/-- カード会社が負う、特定の者に対するものでない継続的な義務。 -/
def «カード会社の義務» : Duty «民法».«人» «国家行政組織法».«行政機関» :=
  { obligor := .person «あつせん業者», owedTo := .none, deadline := .continuing }

example : «第三十条の五の二の義務» («事実» true true true true true) «あつせん業者» = some «カード会社の義務» := by
  decide
example : «第三十条の五の二の義務» («事実» false true true true true) «あつせん業者» = none := by decide
example : «第三十条の五の二の義務を守っている» («事実» true true true true true) «あつせん業者» := by decide
/-- 情報の取扱いの措置を欠く。 -/
example : ¬ «第三十条の五の二の義務を守っている» («事実» true true false true true) «あつせん業者» := by decide
/-- 委託しているのに委託業務の措置を欠く。 -/
example : ¬ «第三十条の五の二の義務を守っている» («事実» true true true false true) «あつせん業者» := by decide
/-- 委託していなければ委託業務の措置は問わない。 -/
example : «第三十条の五の二の義務を守っている» («事実» true false true false true) «あつせん業者» := by decide
/-- 苦情処理の措置を欠く。 -/
example : ¬ «第三十条の五の二の義務を守っている» («事実» true true true true false) «あつせん業者» := by decide
/-- 関係による符号化で言えること: 同じ状況で、包括信用購入あつせんを行わない販売店には義務が生じない
（措置を講じていなくても守っている。）。 -/
example : «第三十条の五の二の義務» («事実» true true true true true) «販売店» = none := by decide
example : «第三十条の五の二の義務を守っている» («事実» true true true true true) «販売店» := by decide

#vector «第三十条の五の二の義務» («事実» true true true true true) «あつせん業者»
#vector «第三十条の五の二の義務» («事実» false true true true true) «あつせん業者»
#vector «第三十条の五の二の義務を守っている» («事実» true true true true true) «あつせん業者»
#vector «第三十条の五の二の義務を守っている» («事実» true true true true false) «あつせん業者»
#vector «委託業務の適確な遂行のために必要な措置を講じている» («事実» true false true false true) «あつせん業者»
#vector «第三十条の五の二の義務» («事実» true true true true true) «販売店»

end «割賦販売法第三十条の五の二のテスト»
