import Fixture.Amend2

/-! A bill that also rewrites the pass rule, so it cannot be combined with the
pass mark bill. -/

open Horei

amendment «筆記免除法案» "FIXTUREB00C" "" "試験法の一部を改正する法律案（筆記免除）"
instrument "FIXTURE0001" "" "法律" "試験法"

namespace «筆記免除法案».«試験法»

@[provision "3"]
def «合格» (x : «受験者») («点» : Nat) : Prop := «受験資格» x ∧ (60 ≤ «点» ∨ 40 ≤ x.«年齢»)

instance (x : «受験者») («点» : Nat) : Decidable («合格» x «点») := by unfold «合格»; infer_instance

end «筆記免除法案».«試験法»

end_amendment
