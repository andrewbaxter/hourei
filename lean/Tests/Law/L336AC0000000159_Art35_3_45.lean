import Law

open Horei «割賦販売法»

namespace «割賦販売法第三十五条の三の四十五のテスト»

open «割賦販売法».«第三十五条の三の四十五»

def «機関» : «信用情報機関» := ⟨some ⟨2020, 4, 1⟩, []⟩
def «日» : Date := ⟨2026, 6, 1⟩

def «保存あり» : «記録の事実» := ⟨«機関», true⟩
def «保存なし» : «記録の事実» := ⟨«機関», false⟩

example : «記録の保存義務» «日» «保存あり» = some .continuing := by decide
example : «記録の保存義務» «日» ⟨⟨none, []⟩, false⟩ = none := by decide
/-- 指定の前日には義務は生じない。 -/
example : «記録の保存義務» ⟨2020, 3, 31⟩ «保存なし» = none := by decide
example : «記録の保存義務» ⟨2020, 4, 1⟩ «保存なし» = some .continuing := by decide
/-- 取り消された後は義務は生じない。 -/
example : «記録の保存義務» «日»
    ⟨⟨some ⟨2020, 4, 1⟩, [⟨.«第三十五条の三の五十四第一項», ⟨2026, 1, 1⟩⟩]⟩, false⟩ = none := by decide
example : «記録の保存義務を満たす» «日» «保存あり» := by decide
example : ¬ «記録の保存義務を満たす» «日» «保存なし» := by decide

#vector «記録の保存義務» «日» «保存あり»
#vector «記録の保存義務» ⟨2020, 3, 31⟩ «保存なし»
#vector «記録の保存義務を満たす» «日» «保存あり»
#vector «記録の保存義務を満たす» «日» «保存なし»

end «割賦販売法第三十五条の三の四十五のテスト»
