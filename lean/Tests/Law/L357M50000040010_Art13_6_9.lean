import Law.L357M50000040010.Art13_6_9
import Tests.Law.L357M50000040010_Art13_6_10

open Horei «銀行法» «銀行法施行規則»

namespace «Tests_L357M50000040010_Art13_6_9»

/-! # 銀行法施行規則 第十三条の六の九 のテスト

銀行A（第十一条のテストの銀行）が、顧客との間で、ステーブルコイン S（電子決済手段）の発行による為替取引を行う。
C は暗号等資産であつて電子決済手段でないもの（第十三条の六の十のテストの財産）。 -/

def «銀行A» : Ref «民法».«人» := «Tests_L357M50000040010_Art13_6_10».«銀行A»
def «非銀行» : Ref «民法».«人» := «Tests_L357M50000040010_Art13_6_10».«非銀行»
def «S» : Ref «第十三条の六の十の財産» := «Tests_L357M50000040010_Art13_6_10».«S»
def «SC» : Ref «第十三条の六の十の財産» := «Tests_L357M50000040010_Art13_6_10».«SC»
def «C» : Ref «第十三条の六の十の財産» := «Tests_L357M50000040010_Art13_6_10».«C»

/-- 銀行A 及び非銀行が S・SC・C の発行による為替取引を行う例。S・SC についておそれがあると認められるか oS・oSC、措置を講じているか b。 -/
def «取引例» (oS oSC b : Bool) : «第十三条の六の九の事実» :=
  { «Tests_L357M50000040010_Art13_6_10».«業務例» .«その他» [] [] false with
    «顧客との間で発行による為替取引を行う» := fun _ _ => true
    «支障を及ぼすおそれがあると認められる» := fun _ a => if a = «S» then oS else if a = «SC» then oSC else false
    «発行しないために必要な措置を講じている» := fun _ => b }

-- 義務が生ずる
example : «第十三条の六の九第一項の措置義務» («取引例» false false false) «銀行A» «S» =
    some { obligor := .person «銀行A», owedTo := .none, deadline := .continuing } := by decide
-- 必要な措置を講じ、おそれのあるものを発行していない
example : «第十三条の六の九第一項の措置義務を満たす» («取引例» false false true) «銀行A» «S» := by decide
-- 措置を講じていない
example : ¬ «第十三条の六の九第一項の措置義務を満たす» («取引例» false false false) «銀行A» «S» := by decide
-- おそれがあると認められるものを発行した
example : ¬ «第十三条の六の九第一項の措置義務を満たす» («取引例» true false true) «銀行A» «S» := by decide
-- 電子決済手段でないものの発行
example : «第十三条の六の九第一項の措置義務» («取引例» false false false) «銀行A» «C» = none := by decide
-- 顧客との間で発行による為替取引を行わない
example : «第十三条の六の九第一項の措置義務»
    { «取引例» false false false with «顧客との間で発行による為替取引を行う» := fun _ _ => false } «銀行A» «S» = none := by
  decide
-- 銀行でない者
example : «第十三条の六の九第一項の措置義務» («取引例» false false false) «非銀行» «S» = none := by decide
-- 義務が生じなければ満たす
example : «第十三条の六の九第一項の措置義務を満たす» («取引例» true false false) «非銀行» «S» := by decide
/-- 関係による符号化で言えること: 銀行A の講じた措置は発行するものごとに同じ事実であり、S は満たすが、おそれがあると
認められる SC の発行は満たさない。 -/
example : «第十三条の六の九第一項の措置義務を満たす» («取引例» false true true) «銀行A» «S» ∧
    ¬ «第十三条の六の九第一項の措置義務を満たす» («取引例» false true true) «銀行A» «SC» := by decide

#vector «第十三条の六の九第一項の措置義務» («取引例» false false false) «銀行A» «S»
#vector «第十三条の六の九第一項の措置義務を満たす» («取引例» false false true) «銀行A» «S»
#vector «第十三条の六の九第一項の措置義務を満たす» («取引例» false false false) «銀行A» «S»
#vector «第十三条の六の九第一項の措置義務を満たす» («取引例» false true true) «銀行A» «SC»
#vector «第十三条の六の九第一項の措置義務» («取引例» false false false) «非銀行» «S»

end «Tests_L357M50000040010_Art13_6_9»
