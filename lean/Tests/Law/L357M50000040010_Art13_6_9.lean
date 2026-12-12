import Law.L357M50000040010.Art13_6_9
import Tests.Law.L356AC0000000059_Art2

open Horei «銀行法» «銀行法施行規則» «第二条のテスト»

namespace «Tests_L357M50000040010_Art13_6_9»

/-- 銀行A が顧客との間で電子決済手段の発行による為替取引を行う例。 -/
def «第十三条の六の九の取引例» («おそれ» «措置» : Bool) : «第十三条の六の九_発行による為替取引» :=
  ⟨«銀行A», ⟨true⟩, true, «おそれ», «措置»⟩

-- 義務が生ずる
example : «第十三条の六の九第一項の措置義務» («第十三条の六の九の取引例» false false) = some .continuing := by
  decide
-- 必要な措置を講じ、おそれのあるものを発行していない
example : «第十三条の六の九第一項の措置義務を満たす» («第十三条の六の九の取引例» false true) := by decide
-- 措置を講じていない
example : ¬ «第十三条の六の九第一項の措置義務を満たす» («第十三条の六の九の取引例» false false) := by decide
-- おそれがあると認められるものを発行した
example : ¬ «第十三条の六の九第一項の措置義務を満たす» («第十三条の六の九の取引例» true true) := by decide
-- 電子決済手段でないものの発行
example : «第十三条の六の九第一項の措置義務»
    { «第十三条の六の九の取引例» false false with «第十三条の六の九_発行するものの事実» := ⟨false⟩ } = none := by
  decide
-- 顧客との間で発行による為替取引を行わない
example : «第十三条の六の九第一項の措置義務»
    { «第十三条の六の九の取引例» false false with «第十三条の六の九_顧客との間で発行により為替取引を行う» := false } =
    none := by decide
-- 銀行でない者
example : «第十三条の六の九第一項の措置義務»
    { «第十三条の六の九の取引例» false false with «第十三条の六の九_為替取引を行う者» := «雛形» 9 } = none := by
  decide
-- 義務が生じなければ満たす
example : «第十三条の六の九第一項の措置義務を満たす»
    { «第十三条の六の九の取引例» true false with «第十三条の六の九_為替取引を行う者» := «雛形» 9 } := by decide

#vector «第十三条の六の九第一項の措置義務» («第十三条の六の九の取引例» false false)
#vector «第十三条の六の九第一項の措置義務を満たす» («第十三条の六の九の取引例» false true)
#vector «第十三条の六の九第一項の措置義務を満たす» («第十三条の六の九の取引例» false false)

end «Tests_L357M50000040010_Art13_6_9»
