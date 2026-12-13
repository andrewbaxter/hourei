import Law.L336AC0000000159.Art1

open Horei «割賦販売法».«第一条»

namespace «割賦販売法第一条のテスト»

/-- 第一項: 目的に適う／適わない。 -/
example : «この法律の目的に適う» ⟨true⟩ := by decide
example : ¬ «この法律の目的に適う» ⟨false⟩ := by decide

/-- 第二項: 留意義務は運用の間を通じて継続する。 -/
example : «第二項の留意義務» ⟨true⟩ = some .continuing := by decide
example : «第二項の留意義務を満たす» ⟨true⟩ := by decide
example : ¬ «第二項の留意義務を満たす» ⟨false⟩ := by decide

#vector «この法律の目的に適う» ⟨true⟩
#vector «この法律の目的に適う» ⟨false⟩
#vector «第二項の留意義務» ⟨false⟩
#vector «第二項の留意義務を満たす» ⟨true⟩
#vector «第二項の留意義務を満たす» ⟨false⟩

end «割賦販売法第一条のテスト»
