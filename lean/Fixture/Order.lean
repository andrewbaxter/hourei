import Horei

/-! A cabinet order filling in what 免許法 delegates: its fee is called by the
Act directly, and its manner of payment names what it answers with
`defines`, as an order the Act cannot import would. -/

open Horei

instrument "FIXTURE0003" "20200401_000000000000000" "政令" "免許法施行令"

namespace «免許法施行令»

@[provision "1"]
def «手数料の額» : Nat := 1000

@[provision "2", defines «免許法».«手数料を納付した»]
def «現金で納付した» (cash : Bool) : Prop := cash = true

instance (cash : Bool) : Decidable («現金で納付した» cash) := by unfold «現金で納付した»; infer_instance

end «免許法施行令»
