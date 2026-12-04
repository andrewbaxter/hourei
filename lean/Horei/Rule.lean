/-!
# Rule shapes

Small, semantically labelled combinators. They add nothing logically over `∧`,
`∨` and `¬`, but because they are named constants the exporter and linters can
recognise the legal shape of a rule (a general rule with an exception, a list
of alternative grounds, and so on) from the elaborated term.
-/

namespace Horei

/-- A general rule that applies unless an exception holds
(「…。ただし、…を除く。」). -/
def unless' (rule exception : Prop) : Prop := rule ∧ ¬ exception

instance (rule exception : Prop) [Decidable rule] [Decidable exception] :
    Decidable (unless' rule exception) := by
  unfold unless'; infer_instance

/-- Any one of several grounds suffices (「次の各号のいずれかに該当する」). -/
def anyOf (grounds : List Prop) : Prop := ∃ g ∈ grounds, g

/-- All of several conditions must hold (「次に掲げる要件のすべてに該当する」). -/
def allOf (conds : List Prop) : Prop := ∀ c ∈ conds, c

end Horei
