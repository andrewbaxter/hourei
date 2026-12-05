import Fixture.Amend2
import Fixture.Licence

/-! Tests written inside the 2024 view; the bills built on it inherit them. -/

open Horei «試験法»

in_view «令和六年改正»

namespace «令和六年改正».Tests

def «修了者» : «受験者» := { «年齢» := 30, «欠格» := false, «講習修了» := true }
def «欠格者» : «受験者» := { «修了者» with «欠格» := true }

example : «受験資格» «修了者» := by decide
example : ¬ «受験資格» «欠格者» := by decide

#vector «受験資格» «修了者»
#vector «受験資格» «欠格者»
#vector «合格» «修了者» 65
#vector «免許法».«免許を受けられる» { «受験者» := «修了者», «点» := 65, «手数料納付» := true }

end «令和六年改正».Tests

end_view
