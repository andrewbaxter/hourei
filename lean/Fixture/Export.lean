import Fixture.Guidance
import Fixture.BillA
import Fixture.BillB
import Fixture.BillC
import Fixture.Tests.Base
import Fixture.Tests.Amend2
import Horei.ExportWrite

/-! Finishes the fixture's views, states a few things about them, and writes
them out for the Rust tests. -/

open Horei «試験法»

#build_views

-- Both bills at once: no disqualification ground, pass mark seventy. Neither
-- bill's module says this; it holds of the two rebuilt together.
in_view «合格点法案+欠格廃止法案»
namespace «合格点法案+欠格廃止法案».Tests
example : «受験資格» «欠格者» ∧ ¬ «合格» «修了者» 65 ∧ «合格» «修了者» 70 := by decide
example : «免許法».«免許を受けられる» { «受験者» := «欠格者», «点» := 70, «手数料納付» := true } := by decide
end «合格点法案+欠格廃止法案».Tests
end_view

-- The 2022 view shares everything the 2022 amendment did not reach.
in_view «令和四年改正»
namespace «令和四年改正».Tests
example : ¬ «受験資格» «十九歳» ∧ «合格» «三十歳» 65 := by decide
end «令和四年改正».Tests
end_view
#check_axioms
#check_decidable
#export_corpus "nosync/build/fixture.json"
