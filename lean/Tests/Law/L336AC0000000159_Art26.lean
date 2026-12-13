import Law

open Horei «割賦販売法» «割賦販売法».«第二十六条»

namespace «割賦販売法第二十六条のテスト»

def «許可業者» : «前払式割賦販売業者» := ⟨⟨.«内国法人»⟩, true⟩
def «無許可業者» : «前払式割賦販売業者» := ⟨⟨.«内国法人»⟩, false⟩

def «事実A» : «事実» := {
  «業者» := «許可業者»
  «営業の廃止» := ⟨true⟩
  «廃止の届出の日» := some ⟨2026, 6, 3⟩
  «廃止の届出が遅滞なくされた» := true
  «廃止の届出の公示» := some ⟨⟨2026, 6, 10⟩, true⟩ }

example : «第一項の義務» «事実A» = some .withoutDelay := by decide
example : «第一項の義務» { «事実A» with «営業の廃止» := ⟨false⟩ } = none := by decide
example : «第一項の義務» { «事実A» with «業者» := «無許可業者» } = none := by decide
example : «第一項の義務を履行した» «事実A» := by decide
example : ¬ «第一項の義務を履行した» { «事実A» with «廃止の届出の日» := none } := by decide
example : ¬ «第一項の義務を履行した» { «事実A» with «廃止の届出が遅滞なくされた» := false } := by decide

example : «第二項_第二十四条の準用» «事実A» = some .continuing := by decide
/-- 届出がなければ公示の義務は生じない。 -/
example : «第二項_第二十四条の準用» { «事実A» with «廃止の届出の日» := none } = none := by decide
example : «第二項の義務を履行した» «事実A» := by decide
example : ¬ «第二項の義務を履行した» { «事実A» with «廃止の届出の公示» := none } := by decide
example : ¬ «第二項の義務を履行した» { «事実A» with «廃止の届出の公示» := some ⟨⟨2026, 6, 10⟩, false⟩ } := by
  decide

#vector «第一項の義務» «事実A»
#vector «第一項の義務» { «事実A» with «業者» := «無許可業者» }
#vector «第一項の義務を履行した» «事実A»
#vector «第一項の義務を履行した» { «事実A» with «廃止の届出の日» := none }
#vector «第二項_第二十四条の準用» «事実A»
#vector «第二項_第二十四条の準用» { «事実A» with «廃止の届出の日» := none }
#vector «第二項の義務を履行した» «事実A»
#vector «第二項の義務を履行した» { «事実A» with «廃止の届出の公示» := none }

end «割賦販売法第二十六条のテスト»
