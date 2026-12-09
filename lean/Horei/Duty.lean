import Horei.Date

/-!
# Duties, deadlines and sanctions

Vocabulary for the procedural and penal parts of a statute, so every encoding
states them the same way.

**Duties.** A provision imposing a duty (「…しなければならない」) is encoded as a
cited definition from the facts to `Option Deadline`: `none` when the duty does
not arise, `some d` when it does, with the time limit `d`. Who owes the duty, to
whom, and what act it requires are fixed by the provision and stated in its
docstring and `@[term]`; they are not runtime data. Whether a duty was met is a
separate cited `Prop`, usually `Deadline.metBy` on the date of performance.
A duty with no time limit (「…に当たつては」) is `some .continuing`.

**Sanctions.** A penal provision is encoded as a cited `Prop` saying the
offence is made out, and a cited definition returning the `Sanction` it carries
(often guarded: `if «違反» x then some … else none`). Corporate liability
(両罰規定, e.g. 銀行法 第六十四条) is its own cited definition returning the
sanction on the corporation.
-/

namespace Horei

/-- When a duty must be performed. -/
inductive Deadline where
  /-- By the end of `last`, with no earliest day (a fixed date: 「…までに」). -/
  | onOrBefore (last : Date)
  /-- From the triggering event on `first` to the end of `last`
  (「…から三十日以内に」): an act before the event does not perform the duty. -/
  | between (first last : Date)
  /-- 「あらかじめ」: no later than the day of the act or event on `event`. -/
  | inAdvanceOf (event : Date)
  /-- 「遅滞なく」: without unreasonable delay (open-textured). -/
  | withoutDelay
  /-- 「速やかに」: promptly (open-textured; stricter than 遅滞なく). -/
  | promptly
  /-- 「直ちに」: immediately (open-textured; strictest). -/
  | immediately
  /-- A standing duty with no time limit, observed throughout the situation it
  governs (「この法律の運用に当たつては、…配慮しなければならない」, 「常に」).
  Whether it was observed is a judgment, an input. -/
  | continuing
  deriving Repr, DecidableEq, Inhabited

namespace Deadline

/-- 「eventから p 以内に」: on or after the event, by the period's last day. -/
def within (event : Date) (p : Period) : Deadline := .between event (Period.lastDay event p)

/-- 「eventから p 以内に」 for a filing whose last day moves off `holidays`
(民法 第百四十二条, 行政機関の休日に関する法律 第二条). -/
def withinRolled (event : Date) (p : Period) (holidays : List Date) : Deadline :=
  .between event (Date.rollForward (Period.lastDay event p) holidays true)

/-- Was the duty performed on `performed` in time? For the open-textured limits
the answer is the judgment `timely`, an input; for dated limits it is computed
and `timely` is not consulted. -/
def metBy (d : Deadline) (performed : Date) (timely : Bool) : Bool :=
  match d with
  | .onOrBefore last => decide (performed ≤ last)
  | .between first last => decide (first ≤ performed ∧ performed ≤ last)
  | .inAdvanceOf event => decide (performed ≤ event)
  | .withoutDelay => timely
  | .promptly => timely
  | .immediately => timely
  | .continuing => timely

end Deadline

/-- The penalty a provision attaches to an offence, as statutory maxima.
Imprisonment is in months (三年 = 36). -/
inductive Sanction where
  /-- 刑: 拘禁刑 up to `imprisonmentMaxMonths` and/or a 罰金 up to `fineMaxYen`.
  With both, `cumulative` is 「又はこれを併科する」 (both may be imposed); without
  it they are alternatives (「若しくは」). -/
  | criminal (imprisonmentMaxMonths : Option Nat) (fineMaxYen : Option Nat) (cumulative : Bool)
  /-- 過料: a non-criminal administrative fine up to `maxYen`. -/
  | administrativeFine (maxYen : Nat)
  deriving Repr, DecidableEq, Inhabited

end Horei
