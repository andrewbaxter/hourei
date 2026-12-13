import Law
import Tests.Law.L336AC0000000159_Art35_19

open Horei «割賦販売法» «割賦販売法».«第五十三条の三» «割賦販売法第三十五条の十九のテスト»

namespace «割賦販売法第五十三条の三のテスト»

/-- 認定を受けていない社団の社員にすぎない割賦業者が、協会会員と誤認されるおそれのある文字を用いた。 -/
def «違反» : «第三十五条の十九».«第三項の名称を用いる者の事実» := ⟨«割賦業者», [«未認定の社団»], true⟩
/-- 認定割賦販売協会の会員が用いた。 -/
def «協会会員の使用» : «第三十五条の十九».«第三項の名称を用いる者の事実» := ⟨«割賦業者», [«協会A»], true⟩
/-- 加入していない者が誤認されるおそれのない名称を用いた。 -/
def «紛らわしくない» : «第三十五条の十九».«第三項の名称を用いる者の事実» := ⟨«割賦業者», [], false⟩

example : «第一項の罪» «違反» := by decide
example : «第一項の刑» «違反» = some (.criminal none (some 300000) false) := by decide
#vector «第一項の罪» «違反»
#vector «第一項の刑» «違反»

example : ¬ «第一項の罪» «協会会員の使用» := by decide
example : «第一項の刑» «協会会員の使用» = none := by decide
#vector «第一項の刑» «協会会員の使用»

example : ¬ «第一項の罪» «紛らわしくない» := by decide
#vector «第一項の罪» «紛らわしくない»

example : «法定刑» = .criminal none (some 300000) false := by decide
#vector «法定刑»

end «割賦販売法第五十三条の三のテスト»
