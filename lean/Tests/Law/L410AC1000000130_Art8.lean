import Law.L410AC1000000130.Art8
import Law.L410AC1000000130.Organs

open Horei «金融庁設置法»

namespace «Tests_金融庁設置法_Art8»

/-- 金融商品取引法の規定により委員会の権限に属させられた事項。 -/
def «検査» : Ref «第八条_事項» := ⟨0⟩
/-- 委員会の権限に属さない事項。 -/
def «他の事項» : Ref «第八条_事項» := ⟨1⟩

def «事例» : «第八条の事実» where
  «第八条_委員会が処理する事項である» := fun j => j = «検査»

/-- 第八条第一項「証券取引等監視委員会（以下「委員会」という。）は、…その権限に属させられた事項を処理する」。 -/
example : «事例».«第八条_委員会が処理する事項である» «検査» = true := by decide
example : «事例».«第八条_委員会が処理する事項である» «他の事項» = false := by decide
example : «証券取引等監視委員会» ≠ «金融庁» := by decide

end «Tests_金融庁設置法_Art8»
