import Fixture.Base

/-! 2022: the age requirement rises to twenty. One definition replaced. -/

open Horei

amendment «令和四年改正» "FIXTUREA001" "2022-04-01" "試験法の一部を改正する法律"
instrument "FIXTURE0001" "20220401_FIXTUREA001" "法律" "試験法"

namespace «令和四年改正».«試験法»

@[provision "2/1/1"]
def «年齢要件» (x : «受験者») : Prop := 20 ≤ x.«年齢»

instance (x : «受験者») : Decidable («年齢要件» x) := by unfold «年齢要件»; infer_instance

end «令和四年改正».«試験法»

end_amendment
