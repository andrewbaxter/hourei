import Law

open Horei «割賦販売法»

namespace «割賦販売法第三十五条の三の五十一のテスト»

open «割賦販売法».«第三十五条の三の五十一»

/-- 2026-03-31 に終わる事業年度、提出期日 2026-06-30、2026-06-30 に提出。 -/
def «報告» : «報告書の事実» :=
  ⟨⟨some ⟨2020, 4, 1⟩, []⟩, ⟨2026, 3, 31⟩, ⟨2026, 6, 30⟩, true, true, some ⟨2026, 6, 30⟩⟩

example : «第一項の提出義務» «報告» = some (.onOrBefore ⟨2026, 6, 30⟩) := by decide
/-- 指定信用情報機関でなければ義務は生じない。 -/
example : «第一項の提出義務» { «報告» with «機関» := ⟨none, []⟩ } = none := by decide
/-- 事業年度の末日より後に指定を受けた機関には、その事業年度の義務は生じない。 -/
example : «第一項の提出義務» { «報告» with «機関» := ⟨some ⟨2026, 4, 1⟩, []⟩ } = none := by decide

example : «第一項の提出義務を満たす» «報告» := by decide
/-- 提出期日の翌日の提出。 -/
example : ¬ «第一項の提出義務を満たす» { «報告» with «提出した日» := some ⟨2026, 7, 1⟩ } := by decide
example : ¬ «第一項の提出義務を満たす» { «報告» with «提出した日» := none } := by decide
example : ¬ «第一項の提出義務を満たす» { «報告» with «経済産業省令で定める記載事項を記載した» := false } := by
  decide
example : ¬ «第一項の提出義務を満たす» { «報告» with «経済産業省令で定めるその他必要な事項に従つた» := false } := by
  decide
example : «第一項の提出義務を満たす» { «報告» with «機関» := ⟨none, []⟩, «提出した日» := none } := by decide

#vector «第一項の提出義務» «報告»
#vector «第一項の提出義務» { «報告» with «機関» := ⟨none, []⟩ }
#vector «第一項の提出義務を満たす» «報告»
#vector «第一項の提出義務を満たす» { «報告» with «提出した日» := some ⟨2026, 7, 1⟩ }
#vector «提出期日» «報告»

end «割賦販売法第三十五条の三の五十一のテスト»
