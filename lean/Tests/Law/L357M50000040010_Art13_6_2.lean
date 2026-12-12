import Law.L357M50000040010.Art13_6_2
import Tests.Law.L356AC0000000059_Art2

open Horei «銀行法» «銀行法施行規則» «第二条のテスト»

namespace «Tests_L357M50000040010_Art13_6_2»

-- 第一項: 業務の事実（業務を営む者、電子計算機を利用するか、措置を講じているか）
def «第十三条の六の二の業務例» (p : «主体») (online measures : Bool) : «第十三条の六の二の業務の事実» :=
  ⟨p, online, measures⟩

-- 電子計算機を利用して業務を営む銀行には義務が生じる
example : «第十三条の六の二第一項の誤認防止措置義務» («第十三条の六の二の業務例» «銀行A» true false) =
    some .continuing := by decide
-- 措置を講じていれば満たす
example : «第十三条の六の二第一項の誤認防止措置義務を満たす» («第十三条の六の二の業務例» «銀行A» true true) := by
  decide
-- 措置を講じていなければ満たさない
example : ¬ «第十三条の六の二第一項の誤認防止措置義務を満たす»
    («第十三条の六の二の業務例» «銀行A» true false) := by decide
-- 電子計算機を利用しない場合は義務が生じない
example : «第十三条の六の二第一項の誤認防止措置義務» («第十三条の六の二の業務例» «銀行A» false false) = none := by
  decide
example : «第十三条の六の二第一項の誤認防止措置義務を満たす» («第十三条の六の二の業務例» «銀行A» false false) := by
  decide
-- 銀行でない者には義務が生じない
example : «第十三条の六の二第一項の誤認防止措置義務» («第十三条の六の二の業務例» («雛形» 9) true false) = none := by
  decide

#vector «第十三条の六の二第一項の誤認防止措置義務» («第十三条の六の二の業務例» «銀行A» true false)
#vector «第十三条の六の二第一項の誤認防止措置義務» («第十三条の六の二の業務例» «銀行A» false false)
#vector «第十三条の六の二第一項の誤認防止措置義務を満たす» («第十三条の六の二の業務例» «銀行A» true true)
#vector «第十三条の六の二第一項の誤認防止措置義務を満たす» («第十三条の六の二の業務例» «銀行A» true false)

end «Tests_L357M50000040010_Art13_6_2»
