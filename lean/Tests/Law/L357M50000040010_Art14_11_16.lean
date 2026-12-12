import Law.L357M50000040010.Art14_11_16

open Horei «銀行法» «銀行法施行規則»

namespace «Tests_L357M50000040010_Art14_11_16»

/-! # 銀行法施行規則 第十四条の十一の十六 のテスト -/

/-- 特定投資家として取り扱うよう申し出た個人が同意を行う書面。すべての事項を記載している。 -/
def «第十四条の十一の十六の書面例» : «第十四条の十一の十六の同意を行う書面» := ⟨true, true, true, true⟩

-- 第一項: 第四十五条各号の規定が適用されない旨を記載している。
example : «第十四条の十一の十六第一項の事項を記載した» «第十四条の十一の十六の書面例» := by decide
example : ¬ «第十四条の十一の十六第一項の事項を記載した» ⟨false, true, true, true⟩ := by decide

-- 第二項: 第一号から第三号までをすべて記載している。
example : «第十四条の十一の十六第二項の事項をすべて記載した» «第十四条の十一の十六の書面例» := by decide
-- 第一項の事項の記載がなくても第二項には影響しない。
example : «第十四条の十一の十六第二項の事項をすべて記載した» ⟨false, true, true, true⟩ := by decide
-- 第二項第一号だけを欠く。
example : ¬ «第十四条の十一の十六第二項の事項をすべて記載した» ⟨true, false, true, true⟩ := by decide
example : ¬ «第十四条の十一の十六第二項第一号の事項を記載した» ⟨true, false, true, true⟩ := by decide
-- 第二項第二号だけを欠く。
example : ¬ «第十四条の十一の十六第二項の事項をすべて記載した» ⟨true, true, false, true⟩ := by decide
example : ¬ «第十四条の十一の十六第二項第二号の事項を記載した» ⟨true, true, false, true⟩ := by decide
-- 第二項第三号だけを欠く。
example : ¬ «第十四条の十一の十六第二項の事項をすべて記載した» ⟨true, true, true, false⟩ := by decide
example : ¬ «第十四条の十一の十六第二項第三号の事項を記載した» ⟨true, true, true, false⟩ := by decide

#vector «第十四条の十一の十六第一項の事項を記載した» «第十四条の十一の十六の書面例»
#vector «第十四条の十一の十六第二項の事項をすべて記載した» «第十四条の十一の十六の書面例»
#vector «第十四条の十一の十六第二項の事項をすべて記載した»
  (⟨true, true, false, true⟩ : «第十四条の十一の十六の同意を行う書面»)

end «Tests_L357M50000040010_Art14_11_16»
