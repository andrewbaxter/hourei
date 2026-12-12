import Law.L357CO0000000040.Art16_11
import Tests.Law.L356AC0000000059_Art52_61_21

open Horei «銀行法» «銀行法施行令»

namespace «Tests_L357CO0000000040_Art16_11»

open «Tests_Art52_61_21»

/-- 第一項: いずれの認定も受けていない。 -/
def «認定なし» : «第十六条の十一第一項_認定の状況» := ⟨false, false, false, false, false, false⟩
/-- 第二項: いずれの協会の社員でもない。 -/
def «社員でない» : «第十六条の十一第二項_社員の状況» := ⟨false, false, false, false, false, false⟩

-- 第一項: 各号の認定一つで足り、いずれもなければ当たらない。
example : ¬ «第十六条の十一第一項の政令で定めるもの» «認定なし» := by decide
example : «第十六条の十一第一項の政令で定めるもの» ⟨true, false, false, false, false, false⟩ := by decide
example : «第十六条の十一第一項の政令で定めるもの» ⟨false, true, false, false, false, false⟩ := by decide
example : «第十六条の十一第一項の政令で定めるもの» ⟨false, false, true, false, false, false⟩ := by decide
example : «第十六条の十一第一項の政令で定めるもの» ⟨false, false, false, true, false, false⟩ := by decide
example : «第十六条の十一第一項の政令で定めるもの» ⟨false, false, false, false, true, false⟩ := by decide
example : «第十六条の十一第一項の政令で定めるもの» ⟨false, false, false, false, false, true⟩ := by decide

-- 第二項: 各号の協会一つの社員で足り、いずれでもなければ当たらない。
example : ¬ «第十六条の十一第二項の政令で定めるもの» «社員でない» := by decide
example : «第十六条の十一第二項の政令で定めるもの» ⟨true, false, false, false, false, false⟩ := by decide
example : «第十六条の十一第二項の政令で定めるもの» ⟨false, true, false, false, false, false⟩ := by decide
example : «第十六条の十一第二項の政令で定めるもの» ⟨false, false, true, false, false, false⟩ := by decide
example : «第十六条の十一第二項の政令で定めるもの» ⟨false, false, false, true, false, false⟩ := by decide
example : «第十六条の十一第二項の政令で定めるもの» ⟨false, false, false, false, true, false⟩ := by decide
example : «第十六条の十一第二項の政令で定めるもの» ⟨false, false, false, false, false, true⟩ := by decide

-- 法第五十二条の六十一の二十一第二項: 認定を受けていない会社C は違反し、労働金庫法の認定を受けていれば違反しない。
example : «第十六条の十一第一項_法第五十二条の六十一の二十一第二項違反» «名称C» «認定なし» := by decide
example : ¬ «第十六条の十一第一項_法第五十二条の六十一の二十一第二項違反» «名称C»
    ⟨false, false, false, true, false, false⟩ := by decide

-- 法第五十二条の六十一の二十一第三項: 会員でない者は違反し、農林中央金庫法の協会の社員であれば違反しない。
example : «第十六条の十一第二項_法第五十二条の六十一の二十一第三項違反» «名称無登録» «社員でない» := by decide
example : ¬ «第十六条の十一第二項_法第五十二条の六十一の二十一第三項違反» «名称無登録»
    ⟨false, false, false, false, true, false⟩ := by decide

#vector «第十六条の十一第一項の政令で定めるもの» «認定なし»
#vector «第十六条の十一第一項の政令で定めるもの» ⟨false, false, false, false, false, true⟩
#vector «第十六条の十一第二項の政令で定めるもの» ⟨true, false, false, false, false, false⟩
#vector «第十六条の十一第一項_法第五十二条の六十一の二十一第二項違反» «名称C» «認定なし»
#vector «第十六条の十一第二項_法第五十二条の六十一の二十一第三項違反» «名称無登録» ⟨false, false, false, false, true, false⟩

end «Tests_L357CO0000000040_Art16_11»
