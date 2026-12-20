import Law.L336AC0000000159.Art35_17_15
import Tests.Law.L336AC0000000159_Art35_16

open Horei «割賦販売法» «割賦販売法».«第三十五条の十七の十五» «割賦販売法第二条のテスト»

namespace «割賦販売法第三十五条の十七の十五のテスト»

/-! 第三十五条の十六のテストの状況: 販売店は二月払購入あつせんに係る商品の販売をする関係販売業者、役務事業者は
関係役務提供事業者。`a`・`b` はそれぞれ販売店・役務事業者の講ずる措置が経済産業省令で定める基準に適合しているか。 -/

def «状況» (a b : Bool) : «第三十五条の十七の十五の事実» :=
  { «割賦販売法第三十五条の十六のテスト».«状況» with
    «不正な利用を防止するための措置が経済産業省令で定める基準に適合している» := fun p =>
      (p == «販売店» && a) || (p == «役務事業者» && b) }

/-- カード等を利用しない販売のみの販売店（いずれでもない販売業者）。 -/
def «非加盟店» : «第三十五条の十七の十五の事実» :=
  { «割賦販売法第三十五条の十六のテスト».«非加盟店» with
    «不正な利用を防止するための措置が経済産業省令で定める基準に適合している» := fun _ => false }

def «販売店の義務» : Duty «民法».«人» «国家行政組織法».«行政機関» :=
  { obligor := .person «販売店», owedTo := .none, deadline := .continuing }
def «役務事業者の義務» : Duty «民法».«人» «国家行政組織法».«行政機関» :=
  { obligor := .person «役務事業者», owedTo := .none, deadline := .continuing }

example : «関係販売業者の措置の義務» («状況» false false) «販売店» = some «販売店の義務» := by decide
example : «関係販売業者の措置の義務» («状況» false false) «役務事業者» = none := by decide
example : «関係役務提供事業者の措置の義務» («状況» false false) «役務事業者» = some «役務事業者の義務» := by decide
example : «関係役務提供事業者の措置の義務» («状況» false false) «販売店» = none := by decide
example : «関係販売業者の措置の義務» «非加盟店» «販売店» = none := by decide

example : «措置の義務を満たす» («状況» true false) «販売店» := by decide
example : ¬ «措置の義務を満たす» («状況» false false) «販売店» := by decide
example : ¬ «措置の義務を満たす» («状況» false false) «役務事業者» := by decide
example : «措置の義務を満たす» «非加盟店» «販売店» := by decide
/-- 関係による符号化: 措置の適合はその者の事実であり、同じ状況で販売店が講じていても役務事業者の義務は満たされない。 -/
example : ¬ «措置の義務を満たす» («状況» true false) «役務事業者» := by decide
example : «措置の義務を満たす» («状況» true true) «役務事業者» := by decide

#vector «関係販売業者の措置の義務» («状況» false false) «販売店»
#vector «関係販売業者の措置の義務» «非加盟店» «販売店»
#vector «関係役務提供事業者の措置の義務» («状況» false false) «役務事業者»
#vector «関係役務提供事業者の措置の義務» («状況» false false) «販売店»
#vector «措置の義務を満たす» («状況» true false) «販売店»
#vector «措置の義務を満たす» («状況» false false) «販売店»
#vector «措置の義務を満たす» («状況» false false) «役務事業者»
#vector «措置の義務を満たす» «非加盟店» «販売店»
#vector «不正な利用を防止するための基準に適合する措置» («状況» true false) «販売店»

end «割賦販売法第三十五条の十七の十五のテスト»
