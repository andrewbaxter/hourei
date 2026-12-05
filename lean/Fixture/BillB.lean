import Fixture.Amend2

/-! A bill: the disqualification ground is repealed. Independent of the pass
mark bill, so the two combine. -/

open Horei

amendment «欠格廃止法案» "FIXTUREB00B" "" "試験法の一部を改正する法律案（欠格事由の廃止）"
instrument "FIXTURE0001" "" "法律" "試験法"

repeal «試験法».«欠格でない»

namespace «欠格廃止法案».«試験法»

@[provision "2"]
def «受験資格» (x : «受験者») : Prop := «年齢要件» x ∧ «講習要件» x

instance (x : «受験者») : Decidable («受験資格» x) := by unfold «受験資格»; infer_instance

end «欠格廃止法案».«試験法»

end_amendment
