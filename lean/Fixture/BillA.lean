import Fixture.Amend2

/-! A bill: the pass mark rises to seventy. -/

open Horei

amendment «合格点法案» "FIXTUREB00A" "" "試験法の一部を改正する法律案（合格点）"
instrument "FIXTURE0001" "" "法律" "試験法"

namespace «合格点法案».«試験法»

@[provision "3"]
def «合格» (x : «受験者») («点» : Nat) : Prop := «受験資格» x ∧ 70 ≤ «点»

instance (x : «受験者») («点» : Nat) : Decidable («合格» x «点») := by unfold «合格»; infer_instance

end «合格点法案».«試験法»

end_amendment
