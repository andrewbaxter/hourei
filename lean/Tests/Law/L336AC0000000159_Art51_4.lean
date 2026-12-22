import Law.L336AC0000000159.Art51_4
import Tests.Law.L336AC0000000159_Art35_22

open Horei «割賦販売法» «割賦販売法».«第五十一条の四»

set_option maxRecDepth 20000

namespace «割賦販売法第五十一条の四のテスト»

open «割賦販売法第三十五条の十八のテスト» «割賦販売法第三十五条の二十二のテスト»
open «割賦販売法».«第三十五条の二十二»

/-- 第三十五条の二十二第一項違反: 協会A の職員が職務上知り得た秘密を漏らした。 -/
example : «第一項の罪» «漏えい» «職員X» «秘密S» := by decide
example : «第一項の刑» «漏えい» «職員X» «秘密S» = some (.criminal (some 12) (some 500000) false) := by
  decide
#vector «第一項の罪» «漏えい» «職員X» «秘密S»
#vector «第一項の刑» «漏えい» «職員X» «秘密S»

/-- 第三十五条の二十二第二項違反: 協会の認定業務以外の目的で利用した。 -/
def «目的外利用» : «第三十五条の二十二の事実» := «行為の状況» «役員Y» .«利用した» (some «その他業務»)
example : «第一項の罪» «目的外利用» «役員Y» «秘密S» := by decide
#vector «第一項の罪» «目的外利用» «役員Y» «秘密S»

/-- 違反がなければ罪とならない。 -/
example : ¬ «第一項の罪» «何もしない» «役員Y» «秘密S» := by decide
example : «第一項の刑» «何もしない» «役員Y» «秘密S» = none := by decide
#vector «第一項の刑» «何もしない» «役員Y» «秘密S»

/-- 協会の役職員等でない者が漏らしても本条の罪とならない。 -/
def «他人の漏えい» : «第三十五条の二十二の事実» := «行為の状況» «他人» .«漏らした» none
example : ¬ «第一項の罪» «他人の漏えい» «他人» «秘密S» := by decide
#vector «第一項の罪» «他人の漏えい» «他人» «秘密S»

/-- 処罰されるのは当該違反行為をした者（職員X）であり、同じ協会の役員Y ではない。 -/
example : «第一項の刑» «漏えい» «役員Y» «秘密S» = none := by decide
#vector «第一項の刑» «漏えい» «役員Y» «秘密S»

example : «法定刑» = .criminal (some 12) (some 500000) false := by decide
#vector «法定刑»

end «割賦販売法第五十一条の四のテスト»
