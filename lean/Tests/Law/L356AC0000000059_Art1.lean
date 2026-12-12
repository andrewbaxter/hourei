import Law.L356AC0000000059.Art1

open Horei «銀行法»

namespace «Tests_Art1»

-- 第一項: 目的に適う／適わない。
example : «銀行法の目的に適う» ⟨true⟩ := by decide
example : ¬ «銀行法の目的に適う» ⟨false⟩ := by decide

-- 第二項: 配慮義務は運用の間を通じて継続する。
example : «第一条第二項の配慮義務» ⟨true⟩ = some .continuing := by decide
example : «第一条第二項の配慮義務を満たす» ⟨true⟩ := by decide
example : ¬ «第一条第二項の配慮義務を満たす» ⟨false⟩ := by decide

#vector «銀行法の目的に適う» ⟨true⟩
#vector «銀行法の目的に適う» ⟨false⟩
#vector «第一条第二項の配慮義務» ⟨false⟩
#vector «第一条第二項の配慮義務を満たす» ⟨true⟩
#vector «第一条第二項の配慮義務を満たす» ⟨false⟩

end «Tests_Art1»
