import Law.L336AC0000000159.Art38
import Tests.Law.L336AC0000000159_Art2

open Horei «割賦販売法» «割賦販売法».«第三十八条» «割賦販売法第二条のテスト»

namespace «割賦販売法第三十八条のテスト»

set_option maxRecDepth 20000

/-! # 割賦販売法 第三十八条 のテスト -/

example : «信用情報機関» ⟨true, true⟩ := by decide
example : ¬ «信用情報機関» ⟨true, false⟩ := by decide
example : ¬ «信用情報機関» ⟨false, true⟩ := by decide

/-- 支払能力を超えると認められる割賦販売（購入者）で、行わないよう努めた。 -/
def «超過割賦» : «割賦販売等» := ⟨«割賦», .«購入者又は役務の提供を受ける者», true, true⟩
/-- 同じだが、努めなかつた。 -/
def «超過割賦怠り» : «割賦販売等» := { «超過割賦» with «行わないよう努めた» := false }
/-- 支払能力を超えない割賦販売（努めなかつた）。 -/
def «適正割賦» : «割賦販売等» := { «超過割賦怠り» with «賦払金等が支払能力を超えると認められる» := false }
/-- 利用者でない者（購入等に使えない会員証の交付を受けた者）を相手方とする。 -/
def «非利用者» : «割賦販売等» := { «超過割賦怠り» with «相手方» := .«カード等の交付又は付与を受けた者» «会員証交付» }
/-- 利用者を相手方とする。 -/
def «利用者» : «割賦販売等» := { «超過割賦怠り» with «相手方» := .«カード等の交付又は付与を受けた者» «カード交付» }
/-- 支払能力を超えると認められるローン提携販売で、努めなかつた。 -/
def «超過ローン怠り» : «割賦販売等» := { «超過割賦怠り» with «取引» := «ローン» }

example : «支払能力を超えると認められる割賦販売» «超過割賦» := by decide
example : ¬ «支払能力を超えると認められる割賦販売» «適正割賦» := by decide
example : ¬ «支払能力を超えると認められる割賦販売» «非利用者» := by decide
example : «支払能力を超えると認められる割賦販売» «利用者» := by decide
example : ¬ «支払能力を超えると認められる割賦販売» «超過ローン怠り» := by decide
example : «支払能力を超えると認められるローン提携販売» «超過ローン怠り» := by decide

example : «割賦販売業者の努力義務» ⟨true⟩ = some .continuing := by decide
example : «割賦販売業者の努力義務» ⟨false⟩ = none := by decide
example : «割賦販売業者の努力義務を守っている» ⟨true⟩ [«超過割賦», «適正割賦», «超過ローン怠り»] := by decide
example : ¬ «割賦販売業者の努力義務を守っている» ⟨true⟩ [«超過割賦怠り»] := by decide
example : «割賦販売業者の努力義務を守っている» ⟨false⟩ [«超過割賦怠り»] := by decide

example : «ローン提携販売業者の努力義務» ⟨true⟩ = some .continuing := by decide
example : «ローン提携販売業者の努力義務» ⟨false⟩ = none := by decide
example : ¬ «ローン提携販売業者の努力義務を守っている» ⟨true⟩ [«超過ローン怠り»] := by decide
example : «ローン提携販売業者の努力義務を守っている» ⟨true⟩ [«超過割賦怠り»] := by decide
example : «ローン提携販売業者の努力義務を守っている» ⟨false⟩ [«超過ローン怠り»] := by decide

#vector «信用情報機関» ⟨true, true⟩
#vector «信用情報機関» ⟨true, false⟩
#vector «割賦販売業者の努力義務» ⟨true⟩
#vector «割賦販売業者の努力義務» ⟨false⟩
#vector «割賦販売業者の努力義務を守っている» ⟨true⟩ [«超過割賦怠り»]
#vector «割賦販売業者の努力義務を守っている» ⟨true⟩ [«超過割賦», «適正割賦»]
#vector «ローン提携販売業者の努力義務» ⟨true⟩
#vector «ローン提携販売業者の努力義務を守っている» ⟨true⟩ [«超過ローン怠り»]
#vector «ローン提携販売業者の努力義務を守っている» ⟨false⟩ [«超過ローン怠り»]

end «割賦販売法第三十八条のテスト»
