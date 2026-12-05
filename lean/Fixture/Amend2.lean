import Fixture.Amend1

/-! 2024: a training course becomes a requirement. The structure gains a
field, so everything that takes it is rebuilt. -/

open Horei

amendment «令和六年改正» "FIXTUREA002" "2024-04-01" "試験法の一部を改正する法律"
instrument "FIXTURE0001" "20240401_FIXTUREA002" "法律" "試験法"

namespace «令和六年改正».«試験法»

@[provision "1"]
structure «受験者» where
  «年齢» : Nat
  «欠格» : Bool
  «講習修了» : Bool
  deriving DecidableEq, Repr

@[provision "2/1/3"]
def «講習要件» (x : «受験者») : Prop := x.«講習修了» = true

instance (x : «受験者») : Decidable («講習要件» x) := by unfold «講習要件»; infer_instance

@[provision "2"]
def «受験資格» (x : «受験者») : Prop := «年齢要件» x ∧ «欠格でない» x ∧ «講習要件» x

instance (x : «受験者») : Decidable («受験資格» x) := by unfold «受験資格»; infer_instance

end «令和六年改正».«試験法»

end_amendment
