import Lean.Data.Json

/-!
# Dates and periods

Statutes count periods in days, weeks, months and years from an event. This
module gives a decidable calendar date (proleptic Gregorian), calendar
arithmetic, and the period computation of the Civil Code (民法), which applies
to periods in statutes generally unless a statute provides otherwise:

* 第百四十条: a period counted in days, weeks, months or years does not count
  its first day (初日不算入), unless it begins at midnight.
* 第百四十一条: a period expires at the end of its last day.
* 第百四十二条: when the last day is a Sunday, a national holiday or another
  holiday, and it is the custom not to transact on that day, the period expires
  on the next day.
* 第百四十三条: weeks, months and years run by the calendar; a period not
  counted from the start of a week, month or year expires on the day before
  the day corresponding to the first day (応当日) in the last week, month or
  year; when the last month has no such day, it expires on the last day of
  that month.

Whether 第百四十二条 (or 行政機関の休日に関する法律 第二条 for filings to an
authority) applies, and which days are holidays, are facts of the case: they
are inputs (`Date.rollForward`), never built in.
-/

namespace Horei

structure Date where
  year : Nat
  month : Nat
  day : Nat
  deriving Repr, DecidableEq, Inhabited, Hashable, Lean.ToJson, Lean.FromJson

namespace Date

/-- Lexicographic key; valid for ordering real calendar dates. -/
def key (d : Date) : Nat := d.year * 10000 + d.month * 100 + d.day

instance : LT Date := ⟨fun a b => a.key < b.key⟩
instance : LE Date := ⟨fun a b => a.key ≤ b.key⟩
instance (a b : Date) : Decidable (a < b) := inferInstanceAs (Decidable (a.key < b.key))
instance (a b : Date) : Decidable (a ≤ b) := inferInstanceAs (Decidable (a.key ≤ b.key))

def isLeapYear (year : Nat) : Bool :=
  year % 4 == 0 && (year % 100 != 0 || year % 400 == 0)

/-- Days before 1 January of `year` in the proleptic Gregorian calendar. -/
def daysBeforeYear (year : Nat) : Nat :=
  let y := year - 1
  y * 365 + y / 4 - y / 100 + y / 400

/-- Days before the first day of `month` in `year`. -/
def daysBeforeMonth (year month : Nat) : Nat :=
  let ordinary := [0, 31, 59, 90, 120, 151, 181, 212, 243, 273, 304, 334]
  (ordinary.getD (month - 1) 0) +
    if month > 2 && isLeapYear year then 1 else 0

/-- One-based day number, suitable for exact differences between valid dates. -/
def ordinal (d : Date) : Nat :=
  daysBeforeYear d.year + daysBeforeMonth d.year d.month + d.day

/-- Days in `month` of `year`; 0 for a month outside 1–12. -/
def daysInMonth (year month : Nat) : Nat :=
  if month == 2 then (if isLeapYear year then 29 else 28)
  else if month == 4 || month == 6 || month == 9 || month == 11 then 30
  else if 1 ≤ month && month ≤ 12 then 31
  else 0

/-- A real calendar date: year at least 1, month 1–12, day within the month. -/
def valid (d : Date) : Bool :=
  1 ≤ d.year && 1 ≤ d.day && d.day ≤ daysInMonth d.year d.month

/-- The date with day number `n` (`ordinal` inverted; 0 is taken as 1). -/
def ofOrdinal (n : Nat) : Date :=
  let days := n - 1
  let c400 := days / 146097
  let r := days % 146097
  let c100 := min (r / 36524) 3
  let r := r - c100 * 36524
  let c4 := r / 1461
  let r := r % 1461
  let c1 := min (r / 365) 3
  let dayOfYear := r - c1 * 365
  let year := 400 * c400 + 100 * c100 + 4 * c4 + c1 + 1
  let month := ([2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12].filter
    fun m => daysBeforeMonth year m ≤ dayOfYear).length + 1
  { year, month, day := dayOfYear - daysBeforeMonth year month + 1 }

/-- `n` days later. -/
def addDays (d : Date) (n : Nat) : Date := ofOrdinal (d.ordinal + n)

/-- `n` days earlier (not before 1 January of year 1). -/
def subDays (d : Date) (n : Nat) : Date := ofOrdinal (d.ordinal - n)

/-- The same day `n` months later, or the last day of that month when it is
shorter (31 January + 1 month = 28 or 29 February). -/
def addMonths (d : Date) (n : Nat) : Date :=
  let total := (d.month - 1) + n
  let year := d.year + total / 12
  let month := total % 12 + 1
  { year, month, day := min d.day (daysInMonth year month) }

/-- The same day `n` years later, or 28 February for 29 February in a common year. -/
def addYears (d : Date) (n : Nat) : Date := d.addMonths (12 * n)

/-- Day of the week: 0 Sunday, 1 Monday, …, 6 Saturday. -/
def weekday (d : Date) : Nat := d.ordinal % 7

/-- Is the office closed on `d`: a listed holiday, or a Saturday or Sunday when
`weekendsClosed`. -/
def closedOn (d : Date) (holidays : List Date) (weekendsClosed : Bool) : Bool :=
  holidays.contains d || (weekendsClosed && (d.weekday == 0 || d.weekday == 6))

def rollForwardFrom : Nat → Date → List Date → Bool → Date
  | 0, d, _, _ => d
  | fuel + 1, d, holidays, weekendsClosed =>
    if closedOn d holidays weekendsClosed then
      rollForwardFrom fuel (d.addDays 1) holidays weekendsClosed
    else d

/-- The first day on or after `d` that is not closed (民法 第百四十二条,
行政機関の休日に関する法律 第二条). `holidays` and `weekendsClosed` are facts the
encoding supplies. A run of closed days is at most `2 * holidays.length + 2`
long, so the bound never cuts a run short. -/
def rollForward (d : Date) (holidays : List Date) (weekendsClosed : Bool) : Date :=
  rollForwardFrom (2 * holidays.length + 3) d holidays weekendsClosed

def addCountedDaysFrom : Nat → Date → Nat → List Date → Bool → Date
  | 0, d, _, _, _ => d
  | _ + 1, d, 0, _, _ => d
  | fuel + 1, d, n + 1, holidays, sundays =>
    let next := d.addDays 1
    if holidays.contains next || (sundays && next.weekday == 0) then
      addCountedDaysFrom fuel next (n + 1) holidays sundays
    else addCountedDaysFrom fuel next n holidays sundays

/-- The last day of a period of `n` days after `d` (the first day not counted) in
which Sundays (when `sundays`) and the listed `holidays` are not counted
(「五日（日曜日その他政令で定める休日の日数は、算入しない。）以内に」). -/
def addCountedDays (d : Date) (n : Nat) (holidays : List Date) (sundays : Bool) : Date :=
  addCountedDaysFrom (2 * n + holidays.length + 8) d n holidays sundays

end Date

/-- A period as a statute states it: 「n日」「n週間」「nか月」「n年」. -/
inductive Period where
  | days (n : Nat)
  | weeks (n : Nat)
  | months (n : Nat)
  | years (n : Nat)
  deriving Repr, DecidableEq, Inhabited, BEq, Hashable, Lean.ToJson, Lean.FromJson

namespace Period

/-- The last day of period `p` whose first counted day (起算日) is `first`
(民法 第百四十三条): days and weeks count whole days; months and years end the
day before the 応当日, or on the last day of the final month when it has no
応当日. -/
def endFrom (first : Date) (p : Period) : Date :=
  let byMonths (n : Nat) : Date :=
    let target := first.addMonths n
    if first.day ≤ Date.daysInMonth target.year target.month then target.subDays 1
    else target
  match p with
  | .days n => first.addDays n |>.subDays 1
  | .weeks n => first.addDays (7 * n) |>.subDays 1
  | .months n => byMonths n
  | .years n => byMonths (12 * n)

/-- The last day of period `p` counted from an event on `event` that happened
during the day: the first day is not counted (民法 第百四十条), so counting
starts the next day. For a period that begins at midnight use `endFrom`. -/
def lastDay (event : Date) (p : Period) : Date := endFrom (event.addDays 1) p

end Period

/-- 「eventから p 以内」 judged on `asOf`: from the event's day to the end of the
period's last day (民法 第百四十条, 第百四十一条, 第百四十三条). -/
def withinPeriod (event : Date) (p : Period) (asOf : Date) : Prop :=
  event ≤ asOf ∧ asOf ≤ Period.lastDay event p

instance (event : Date) (p : Period) (asOf : Date) : Decidable (withinPeriod event p asOf) := by
  unfold withinPeriod; infer_instance

/-- 「from_ から n 年を経過しない」 judged on `asOf`: the period counted from an
event on `from_` (first day not counted, 民法 第百四十条) has not expired, so
`asOf` is no later than its last day, the anniversary itself
(民法 第百四十一条, 第百四十三条). An event on 29 February ends on 28 February
in a common year. -/
def notYetElapsedYears (from_ : Date) (n : Nat) (asOf : Date) : Prop :=
  asOf ≤ Period.lastDay from_ (.years n)

instance (from_ : Date) (n : Nat) (asOf : Date) :
    Decidable (notYetElapsedYears from_ n asOf) := by
  unfold notYetElapsedYears; infer_instance

/-- `d` is no later than `ref` and `ref` lies within n days counted from `d`
(first day not counted, 民法 第百四十条): 「d から n 日以内に ref」. Equivalently
`d` lies in the n days before `ref`, `ref` itself included. -/
def withinDaysBefore (ref : Date) (n : Nat) (d : Date) : Prop :=
  d ≤ ref ∧ ref.ordinal ≤ d.ordinal + n

instance (ref : Date) (n : Nat) (d : Date) : Decidable (withinDaysBefore ref n d) := by
  unfold withinDaysBefore; infer_instance

end Horei
