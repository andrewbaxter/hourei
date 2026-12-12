import Fixture.Base
import Fixture.Order

/-! A second statute that borrows from the first. No amendment module imports
it, so its declarations are rebuilt by `#build_views`. -/

open Horei

instrument "FIXTURE0002" "20200401_000000000000000" "法律" "免許法"

namespace «免許法»

@[provision "1"]
structure «申請者» where
  «受験者» : «試験法».«受験者»
  «点» : Nat
  «手数料納付» : Bool

@[provision "2"]
def «免許を受けられる» (x : «申請者») : Prop :=
  «試験法».«合格» x.«受験者» x.«点» ∧ x.«手数料納付» = true

instance (x : «申請者») : Decidable («免許を受けられる» x) := by unfold «免許を受けられる»; infer_instance

@[provision "3"]
def «手数料» : Nat := «免許法施行令».«手数料の額»

@[provision "3"]
def «手数料を納付した» (paid : Nat) : Prop := «免許法施行令».«手数料の額» ≤ paid

instance (paid : Nat) : Decidable («手数料を納付した» paid) := by unfold «手数料を納付した»; infer_instance

end «免許法»
