import Law.L357M50000040010.Art34_64_24
import Tests.Law.L356AC0000000059_Art2

open Horei «銀行法» «銀行法施行規則» «第二条のテスト»

namespace «Tests_L357M50000040010_Art34_64_24»

/-- 協会F（認定電子決済等代行事業者協会）が会員名簿を事務所に備え置き、縦覧に供している。 -/
def «第三十四条の六十四の二十四の協会F» : «第三十四条の六十四の二十四の事実» := ⟨⟨«協会F», true⟩, true⟩

example : «第三十四条の六十四の二十四_会員名簿の備置き及び縦覧義務» «第三十四条の六十四の二十四の協会F» =
    some .continuing := by decide
example : «第三十四条の六十四の二十四_会員名簿の備置き及び縦覧義務» ⟨⟨«会社C», false⟩, false⟩ = none := by
  decide
example : «第三十四条の六十四の二十四の義務を満たす» «第三十四条の六十四の二十四の協会F» := by decide
-- 事務所に備え置いていない。
example : ¬ «第三十四条の六十四の二十四の義務を満たす» ⟨⟨«協会F», true⟩, false⟩ := by decide
-- 公衆の縦覧に供していない。
example : ¬ «第三十四条の六十四の二十四の義務を満たす» ⟨⟨«協会F», false⟩, true⟩ := by decide
-- 協会でない者には義務が生じない。
example : «第三十四条の六十四の二十四の義務を満たす» ⟨⟨«会社C», false⟩, false⟩ := by decide

#vector «第三十四条の六十四の二十四_会員名簿の備置き及び縦覧義務» «第三十四条の六十四の二十四の協会F»
#vector «第三十四条の六十四の二十四_会員名簿の備置き及び縦覧義務» ⟨⟨«会社C», false⟩, false⟩
#vector «第三十四条の六十四の二十四の義務を満たす» «第三十四条の六十四の二十四の協会F»
#vector «第三十四条の六十四の二十四の義務を満たす» ⟨⟨«協会F», true⟩, false⟩
#vector «第三十四条の六十四の二十四の義務を満たす» ⟨⟨«協会F», false⟩, true⟩

end «Tests_L357M50000040010_Art34_64_24»
