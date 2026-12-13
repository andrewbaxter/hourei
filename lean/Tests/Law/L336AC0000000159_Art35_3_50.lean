import Law

open Horei «割賦販売法»

namespace «割賦販売法第三十五条の三の五十のテスト»

open «割賦販売法».«第三十五条の三の五十»

def «機関» : «信用情報機関» := ⟨some ⟨2020, 4, 1⟩, []⟩

def «届出A» : «届出» := ⟨⟨2026, 6, 3⟩, true, some ⟨2026, 6, 10⟩⟩

/-- 2026-06-01 に商号を変更し、2026-06-03 に届け出た。 -/
def «商号変更» : «変更» := ⟨«機関», ⟨2026, 6, 1⟩, .«商号又は名称», some «届出A»⟩
def «役員変更» : «変更» := ⟨«機関», ⟨2026, 6, 1⟩, .«役員の氏名又は商号若しくは名称», some «届出A»⟩
def «その他変更» : «変更» := ⟨«機関», ⟨2026, 6, 1⟩, .«その他の事項», none⟩

example : «第一項の届出義務» «商号変更» = some .withoutDelay := by decide
example : «第一項の届出義務» «役員変更» = some .withoutDelay := by decide
example : «第一項の届出義務» { «商号変更» with «事項» := .«その他の営業所又は事務所の名称及び所在地» }
    = some .withoutDelay := by decide
example : «第一項の届出義務» «その他変更» = none := by decide
/-- 指定信用情報機関でなければ義務は生じない。 -/
example : «第一項の届出義務» { «商号変更» with «機関» := ⟨none, []⟩ } = none := by decide

example : «第一項の届出義務を満たす» «商号変更» := by decide
example : ¬ «第一項の届出義務を満たす» { «商号変更» with «届出» := none } := by decide
/-- 遅滞して届け出た。 -/
example : ¬ «第一項の届出義務を満たす» { «商号変更» with «届出» := some { «届出A» with «遅滞なく届け出た» := false } } := by
  decide
/-- 変更の前日の届出は履行に当たらない。 -/
example : ¬ «第一項の届出義務を満たす»
    { «商号変更» with «届出» := some { «届出A» with «届け出た日» := ⟨2026, 5, 31⟩ } } := by decide
example : «第一項の届出義務を満たす» «その他変更» := by decide

example : «第二項の公示義務» «商号変更» = some .continuing := by decide
example : «第二項の公示義務» { «商号変更» with «事項» := .«主たる営業所又は事務所の所在地» } = some .continuing := by
  decide
/-- 役員の変更は公示を要しない。 -/
example : «第二項の公示義務» «役員変更» = none := by decide
/-- 届出がなければ公示義務は生じない。 -/
example : «第二項の公示義務» { «商号変更» with «届出» := none } = none := by decide
example : «第二項の公示義務を満たす» «商号変更» := by decide
example : ¬ «第二項の公示義務を満たす»
    { «商号変更» with «届出» := some { «届出A» with «官報で公示した日» := none } } := by decide

#vector «第一項の届出義務» «商号変更»
#vector «第一項の届出義務» «その他変更»
#vector «第一項の届出義務を満たす» «商号変更»
#vector «第一項の届出義務を満たす» { «商号変更» with «届出» := none }
#vector «第二項の公示義務» «商号変更»
#vector «第二項の公示義務» «役員変更»
#vector «第二項の公示義務を満たす» «商号変更»

end «割賦販売法第三十五条の三の五十のテスト»
