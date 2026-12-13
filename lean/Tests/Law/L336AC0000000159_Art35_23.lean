import Law

open Horei «割賦販売法» «割賦販売法».«第三十五条の二十三»

namespace «割賦販売法第三十五条の二十三のテスト»

/-- 内国法人。 -/
def «法人» : «民法».«人» := ⟨.«内国法人»⟩
/-- 認定割賦販売協会。 -/
def «協会A» : «協会の事実» := ⟨«法人», true, [], [], true⟩
/-- 認定を受けていない社団。 -/
def «未認定の社団» : «協会の事実» := ⟨«法人», true, [], [], false⟩

example : «定款に定める義務» ⟨«協会A», false⟩ = some .continuing := by decide
example : «定款に定める義務» ⟨«未認定の社団», false⟩ = none := by decide
example : «定款に定める義務を満たす» ⟨«協会A», true⟩ := by decide
example : ¬ «定款に定める義務を満たす» ⟨«協会A», false⟩ := by decide
example : «定款に定める義務を満たす» ⟨«未認定の社団», false⟩ := by decide

#vector «定款に定める義務» ⟨«協会A», false⟩
#vector «定款に定める義務» ⟨«未認定の社団», false⟩
#vector «定款に定める義務を満たす» ⟨«協会A», true⟩
#vector «定款に定める義務を満たす» ⟨«協会A», false⟩

end «割賦販売法第三十五条の二十三のテスト»
