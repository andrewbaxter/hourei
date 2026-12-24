import Lean.Data.Json

/-!
# Dates and periods

This module is calendar plumbing: a decidable calendar date and arithmetic on
it. It carries no rule of law about how a period runs.

## The calendar

The calendar is the solar (Gregorian) calendar adopted by 改暦ノ布告
(明治五年太政官布告第三百三十七号, snapshot `snapshots/105DF0000000337/`):
a year of 365 days in twelve months with the month lengths of its 別表
(`daysInMonth`), and one intercalary day every fourth year (別紙第二号
「一ケ年三百六十五日十二ケ月ニ分チ四年毎ニ一日ノ閏ヲ置候事」). The century
rule (`isLeapYear`: no leap day in a year divisible by 100 unless by 400) is
閏年ニ関スル件 (明治三十一年勅令第九十号), not in the snapshots. Dates are
proleptic: the same rules are applied before 明治六年一月一日 (1873-01-01), the
day the 布告 made the calendar take effect. Day-of-week (`weekday`) is the
seven-day week the 布告 presupposes; the statutes name the Sunday.

## Periods are legal content, stated in 民法

How a period stated as 「n日」「n週間」「nか月」「n年」 runs is the law of
民法 第百三十八条〜第百四十三条, encoded with its text spans in
`Law/L129AC0000000089/Art138.lean` … `Art143.lean`:

| rule                                           | 民法 definition                                      |
|------------------------------------------------|------------------------------------------------------|
| first day not counted; counted from midnight   | 第百四十条 `«民法».«期間の起算日»`                    |
| last day; expiry at the end of the last day    | 第百四十一条 `«民法».«期間の末日»`, `«期間が満了した»` |
| last day on a holiday → next day               | 第百四十二条 `«民法».«期間の満了日»`                  |
| weeks/months/years by the calendar, 応当日      | 第百四十三条 `«民法».«暦による期間の末日»`            |
| periods in hours run from the instant          | 第百三十九条 `«民法».«時間による期間に属する»`        |

Those definitions call only the calendar primitives of this module
(`Date.addDays`, `Date.subDays`, `Date.addMonths`, `Date.daysInMonth`,
`Date.weekday`, `Date.ordinal`).

## Compatibility functions

`Period.endFrom`, `Period.lastDay`, `withinPeriod`, `notYetElapsedYears` and
`withinDaysBefore` below predate the 民法 modules and are what the existing
corpus calls (`Horei` cannot import `Law`, so they cannot delegate). They are
kept with their names and signatures for those callers and are *not* the
statement of the rule: `Period.lastDay` restates 第百四十条 (first day not
counted) and `Period.endFrom` the 応当日 arithmetic of 第百四十三条. Their
agreement with the 民法 definitions is checked in
`Tests/Law/L129AC0000000089_Art141.lean`. New encodings call the 民法
definitions; a caller that needs the rule should migrate (see the list in
`nosync/period-callers.txt`), after which these functions go.

Which days are holidays, and whether 第百四十二条 (or 行政機関の休日に関する法律
第二条 for filings with an authority) applies, are facts of the case supplied
by the encoding; `Date.rollForward` is the calendar primitive that finds the
next open day.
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

/-- A leap year: every fourth year (改暦ノ布告 別紙第二号), except a century year
not divisible by 400 (閏年ニ関スル件). -/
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

/-- Days in `month` of `year` (改暦ノ布告 別表: 大の月 31 days, 小の月 30 days,
February 28 or 29 in a leap year); 0 for a month outside 1–12. -/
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
shorter (31 January + 1 month = 28 or 29 February). Calendar arithmetic only:
whether a period ends on this day or the day before is 民法 第百四十三条. -/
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

/-- The first day on or after `d` that is not closed. A calendar primitive:
which days are closed (`holidays`, `weekendsClosed`) and whether a deadline
moves at all (民法 第百四十二条 `«民法».«期間の満了日»`, 行政機関の休日に関する法律
第二条) are the encoding's facts and rules. A run of closed days is at most
`2 * holidays.length + 2` long, so the bound never cuts a run short. -/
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

/-- A period as a statute states it: 「n日」「n週間」「nか月」「n年」. Data only;
how it runs is 民法 第百四十条〜第百四十三条 (`Law/L129AC0000000089/`). -/
inductive Period where
  | days (n : Nat)
  | weeks (n : Nat)
  | months (n : Nat)
  | years (n : Nat)
  deriving Repr, DecidableEq, Inhabited, BEq, Hashable, Lean.ToJson, Lean.FromJson

namespace Period

/-- Compatibility (see the module header). The last day of a span of `p`
beginning on `first`, `first` counted: days and weeks count whole days; months
and years end the day before the same day-of-month in the target month, or on
the target month's last day when it has no such day. This is the arithmetic of
民法 第百四十三条, whose statement with its span is
`«民法».«暦による期間の末日»` (and `«民法».«期間の末日»` for a period with
`«午前零時から始まる» := true`). -/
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

/-- Compatibility (see the module header). The last day of `p` counted from an
event during the day `event`, the first day not counted. This is 民法 第百四十条
+ 第百四十一条, stated with their spans as `«民法».«期間の末日»` of
`{ «期間» := p, «期間の初日» := event, «午前零時から始まる» := false }`. -/
def lastDay (event : Date) (p : Period) : Date := endFrom (event.addDays 1) p

end Period

/-- Compatibility (see the module header). 「eventから p 以内」 judged on
`asOf`: from the event's day to the end of the period's last day. In 民法 terms:
`event ≤ asOf ∧ ¬ «民法».«期間が満了した» … asOf`. -/
def withinPeriod (event : Date) (p : Period) (asOf : Date) : Prop :=
  event ≤ asOf ∧ asOf ≤ Period.lastDay event p

instance (event : Date) (p : Period) (asOf : Date) : Decidable (withinPeriod event p asOf) := by
  unfold withinPeriod; infer_instance

/-- Compatibility (see the module header). 「from_ から n 年を経過しない」 judged
on `asOf`: the period counted from an event on `from_` has not expired. In 民法
terms: `¬ «民法».«期間が満了した» { «期間» := .years n, «期間の初日» := from_, … } asOf`. -/
def notYetElapsedYears (from_ : Date) (n : Nat) (asOf : Date) : Prop :=
  asOf ≤ Period.lastDay from_ (.years n)

instance (from_ : Date) (n : Nat) (asOf : Date) :
    Decidable (notYetElapsedYears from_ n asOf) := by
  unfold notYetElapsedYears; infer_instance

/-- Compatibility (see the module header). `d` is no later than `ref` and `ref`
lies within n days counted from `d` (first day not counted): 「d から n 日以内に
ref」. Equivalently `d` lies in the n days before `ref`, `ref` itself included.
In 民法 terms: `withinPeriod d (.days n) ref`. -/
def withinDaysBefore (ref : Date) (n : Nat) (d : Date) : Prop :=
  d ≤ ref ∧ ref.ordinal ≤ d.ordinal + n

instance (ref : Date) (n : Nat) (d : Date) : Decidable (withinDaysBefore ref n d) := by
  unfold withinDaysBefore; infer_instance

end Horei
