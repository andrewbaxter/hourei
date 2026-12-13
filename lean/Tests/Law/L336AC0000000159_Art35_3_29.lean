import Law.L336AC0000000159.Art35_3_29

open Horei «割賦販売法»

namespace «割賦販売法第三十五条の三の二十九のテスト»

/-! # 割賦販売法 第三十五条の三の二十九 のテスト -/

example : «第三十五条の三の二十九の義務» ⟨true⟩ = some .continuing := by decide
/-- 閲覧に供している。 -/
example : «第三十五条の三の二十九の義務を満たす» ⟨true⟩ := by decide
/-- 閲覧に供していない。 -/
example : ¬ «第三十五条の三の二十九の義務を満たす» ⟨false⟩ := by decide

#vector «第三十五条の三の二十九の義務» ⟨true⟩
#vector «第三十五条の三の二十九の義務を満たす» ⟨true⟩
#vector «第三十五条の三の二十九の義務を満たす» ⟨false⟩

end «割賦販売法第三十五条の三の二十九のテスト»
