import Lean.Data.Json

/-!
# Dates

Statutes count periods in days, months and years from an event. This module
gives a decidable calendar date and the period predicates statutes use.

Period computation under the Civil Code (民法 第百三十八条〜第百四十三条) has
rules about whether the first day counts. `notYetElapsedYears` below uses the
plain anniversary reading; it is the natural refinement point once the Civil
Code articles are encoded, and nothing here should be read as settling that.
-/

namespace Horei

structure Date where
  year : Nat
  month : Nat
  day : Nat
  deriving Repr, DecidableEq, Inhabited, BEq, Hashable, Lean.ToJson, Lean.FromJson

namespace Date

/-- Lexicographic key; valid for ordering real calendar dates. -/
def key (d : Date) : Nat := d.year * 10000 + d.month * 100 + d.day

instance : LT Date := ⟨fun a b => a.key < b.key⟩
instance : LE Date := ⟨fun a b => a.key ≤ b.key⟩
instance (a b : Date) : Decidable (a < b) := inferInstanceAs (Decidable (a.key < b.key))
instance (a b : Date) : Decidable (a ≤ b) := inferInstanceAs (Decidable (a.key ≤ b.key))

def addYears (d : Date) (n : Nat) : Date := { d with year := d.year + n }

end Date

/-- 「起算日から n 年を経過しない」 judged on `asOf`. -/
def notYetElapsedYears (from_ : Date) (n : Nat) (asOf : Date) : Prop :=
  asOf < from_.addYears n

instance (from_ : Date) (n : Nat) (asOf : Date) :
    Decidable (notYetElapsedYears from_ n asOf) := by
  unfold notYetElapsedYears; infer_instance

/-- 「起算日前 n 日以内」: the n days ending on `ref`. The key-difference
approximation is wrong across month boundaries; it is kept as one named leaf so
the refinement happens in a single place. -/
def withinDaysBefore (ref : Date) (n : Nat) (d : Date) : Prop :=
  d ≤ ref ∧ ref.key ≤ d.key + n

instance (ref : Date) (n : Nat) (d : Date) : Decidable (withinDaysBefore ref n d) := by
  unfold withinDaysBefore; infer_instance

end Horei
