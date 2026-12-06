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

**Sanctions.** A penal provision is encoded as a cited `Prop` saying the
offence is made out, and a cited definition returning the `Sanction` it carries
(often guarded: `if «違反» x then some … else none`). Corporate liability
(両罰規定, e.g. 銀行法 第六十四条) is its own cited definition returning the
sanction on the corporation.
-/

namespace Horei

/-- When a duty must be performed. -/
inductive Deadline where
  /-- By the end of `last` (「…から三十日以内に」 gives `Period.lastDay`). -/
  | onOrBefore (last : Date)
  /-- 「あらかじめ」: no later than the day of the act or event on `event`. -/
  | inAdvanceOf (event : Date)
  /-- 「遅滞なく」: without unreasonable delay (open-textured). -/
  | withoutDelay
  /-- 「速やかに」: promptly (open-textured; stricter than 遅滞なく). -/
  | promptly
  /-- 「直ちに」: immediately (open-textured; strictest). -/
  | immediately
  deriving Repr, DecidableEq, Inhabited

namespace Deadline

/-- 「eventから p 以内に」. -/
def within (event : Date) (p : Period) : Deadline := .onOrBefore (Period.lastDay event p)

/-- Was the duty performed on `performed` in time? For the open-textured limits
the answer is the judgment `timely`, an input; for dated limits it is computed
and `timely` is not consulted. -/
def metBy (d : Deadline) (performed : Date) (timely : Bool) : Bool :=
  match d with
  | .onOrBefore last => decide (performed ≤ last)
  | .inAdvanceOf event => decide (performed ≤ event)
  | .withoutDelay => timely
  | .promptly => timely
  | .immediately => timely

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
