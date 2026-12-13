import Law

open Horei «割賦販売法» «割賦販売法».«第三十五条の十七の七»

namespace «割賦販売法第三十五条の十七の七のテスト»

/-- 閲覧に供している。 -/
def «供している» : «第三十五条の十七の七の事実» := ⟨true⟩
/-- 閲覧に供していない。 -/
def «供していない» : «第三十五条の十七の七の事実» := ⟨false⟩

example : «閲覧の義務» «供している» = some .continuing := by decide
example : «閲覧の義務を満たす» «供している» := by decide
example : ¬ «閲覧の義務を満たす» «供していない» := by decide

#vector «閲覧の義務» «供している»
#vector «閲覧の義務を満たす» «供している»
#vector «閲覧の義務を満たす» «供していない»

end «割賦販売法第三十五条の十七の七のテスト»
