import Law.L129AC0000000089.Art141

open Horei «民法»

namespace «Tests_L129AC0000000089_Art141»

/-! # 民法 第百四十一条 のテスト -/

/-- 事由の日 d の日中に生じた事由からの期間 p。 -/
def «期間» (d : Date) (p : Period) : «日、週、月又は年によって定めた期間» :=
  { «期間» := p, «期間の初日» := d, «午前零時から始まる» := false }

/-- 日 d の午前零時から始まる期間 p。 -/
def «午前零時からの期間» (d : Date) (p : Period) : «日、週、月又は年によって定めた期間» :=
  { «期間» := p, «期間の初日» := d, «午前零時から始まる» := true }

-- 日による期間: 四月一日の事由から十日、起算日四月二日、末日四月十一日。
example : «期間の末日» («期間» ⟨2026, 4, 1⟩ (.days 10)) = ⟨2026, 4, 11⟩ := by decide
-- 午前零時から始まれば初日を算入し、末日は四月十日。
example : «期間の末日» («午前零時からの期間» ⟨2026, 4, 1⟩ (.days 10)) = ⟨2026, 4, 10⟩ := by decide
-- 月による期間は第百四十三条による。
example : «期間の末日» («期間» ⟨2026, 1, 30⟩ (.months 1)) = ⟨2026, 2, 28⟩ := by decide
example : «期間の末日» («期間» ⟨2026, 3, 31⟩ (.years 1)) = ⟨2027, 3, 31⟩ := by decide
-- 末日の終了をもって満了する: 末日の日中はまだ満了せず、その翌日に満了している。
example : ¬ «期間が満了した» («期間» ⟨2026, 4, 1⟩ (.days 10)) ⟨2026, 4, 11⟩ := by decide
example : «期間が満了した» («期間» ⟨2026, 4, 1⟩ (.days 10)) ⟨2026, 4, 12⟩ := by decide
example : ¬ «期間が満了した» («期間» ⟨2026, 4, 1⟩ (.days 10)) ⟨2026, 4, 1⟩ := by decide

/-! ## `Horei.Period` との一致

`Horei.Period.lastDay`・`Period.endFrom` は既存の符号化が用いる互換の計算であり、本条・第百四十条・第百四十三条の
定義と一致する（`lastDay` は初日不算入、`endFrom` は午前零時から始まる期間）。 -/

example : «期間の末日» («期間» ⟨2026, 4, 1⟩ (.days 10)) = Period.lastDay ⟨2026, 4, 1⟩ (.days 10) := by decide
example : «期間の末日» («期間» ⟨2026, 1, 30⟩ (.months 1)) = Period.lastDay ⟨2026, 1, 30⟩ (.months 1) := by decide
example : «期間の末日» («期間» ⟨2026, 1, 14⟩ (.months 1)) = Period.lastDay ⟨2026, 1, 14⟩ (.months 1) := by decide
example : «期間の末日» («期間» ⟨2024, 2, 28⟩ (.years 1)) = Period.lastDay ⟨2024, 2, 28⟩ (.years 1) := by decide
example : «期間の末日» («期間» ⟨2026, 4, 1⟩ (.weeks 2)) = Period.lastDay ⟨2026, 4, 1⟩ (.weeks 2) := by decide
example : «期間の末日» («午前零時からの期間» ⟨2026, 3, 1⟩ (.months 1)) = Period.endFrom ⟨2026, 3, 1⟩ (.months 1) := by
  decide
example : «期間の末日» («午前零時からの期間» ⟨2026, 1, 31⟩ (.months 1)) = Period.endFrom ⟨2026, 1, 31⟩ (.months 1) := by
  decide
example : «期間の末日» («午前零時からの期間» ⟨2026, 4, 1⟩ (.days 10)) = Period.endFrom ⟨2026, 4, 1⟩ (.days 10) := by
  decide
-- `withinPeriod`・`notYetElapsedYears` は「まだ満了していない」と一致する。
example : ∀ d ∈ [⟨2026, 4, 1⟩, ⟨2026, 4, 11⟩, ⟨2026, 4, 12⟩],
    (withinPeriod ⟨2026, 4, 1⟩ (.days 10) d ↔
      ⟨2026, 4, 1⟩ ≤ d ∧ ¬ «期間が満了した» («期間» ⟨2026, 4, 1⟩ (.days 10)) d) := by decide
example : ∀ d ∈ [⟨2029, 2, 28⟩, ⟨2029, 3, 1⟩],
    (notYetElapsedYears ⟨2024, 2, 29⟩ 5 d ↔ ¬ «期間が満了した» («期間» ⟨2024, 2, 29⟩ (.years 5)) d) := by decide

#vector «期間の末日» («期間» ⟨2026, 4, 1⟩ (.days 10))
#vector «期間の末日» («午前零時からの期間» ⟨2026, 4, 1⟩ (.days 10))
#vector «期間の末日» («期間» ⟨2026, 1, 30⟩ (.months 1))
#vector «期間が満了した» («期間» ⟨2026, 4, 1⟩ (.days 10)) ⟨2026, 4, 11⟩
#vector «期間が満了した» («期間» ⟨2026, 4, 1⟩ (.days 10)) ⟨2026, 4, 12⟩

end «Tests_L129AC0000000089_Art141»
