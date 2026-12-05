import Fixture.Licence

/-! Tests written against the statute as first encoded. Under later views
some stop holding, and from 2024 the applicants no longer elaborate at all. -/

open Horei «試験法»

def «十九歳» : «受験者» := { «年齢» := 19, «欠格» := false }
def «三十歳» : «受験者» := { «年齢» := 30, «欠格» := false }

example : «受験資格» «十九歳» := by decide
example : «合格» «三十歳» 65 := by decide

theorem «合格者は受験資格を有する» (x : «受験者») («点» : Nat) (h : «合格» x «点») : «受験資格» x := h.1

#vector «受験資格» «十九歳»
#vector «合格» «三十歳» 65
#vector «免許法».«免許を受けられる» { «受験者» := «三十歳», «点» := 65, «手数料納付» := true }
