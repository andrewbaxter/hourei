import Fixture.Order

/-! Administrative guidance reading a term of the cabinet order. Guidance is
not law: its `defines` records the authority's reading, not an answer to a
delegation. -/

open Horei

instrument "FIXTURE0004" "20200401_000000000000000" "行政指導" "免許事務ガイドライン"

namespace «免許事務ガイドライン»

@[provision "1", defines «免許法施行令».«現金で納付した»]
def «現金による納付» (cash transfer : Bool) : Prop := cash = true ∨ transfer = true

instance (cash transfer : Bool) : Decidable («現金による納付» cash transfer) := by
  unfold «現金による納付»; infer_instance

end «免許事務ガイドライン»
