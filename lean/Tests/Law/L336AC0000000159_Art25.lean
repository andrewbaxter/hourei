import Law

open Horei «割賦販売法» «割賦販売法».«第二十五条»

namespace «割賦販売法第二十五条のテスト»

def «許可業者» : «前払式割賦販売業者» := ⟨⟨.«内国法人»⟩, true⟩
def «無許可業者» : «前払式割賦販売業者» := ⟨⟨.«内国法人»⟩, false⟩

example : «許可が効力を失う» «許可業者» ⟨true⟩ := by decide
example : ¬ «許可が効力を失う» «許可業者» ⟨false⟩ := by decide
/-- 許可割賦販売業者でない者の廃止には効果がない。 -/
example : ¬ «許可が効力を失う» «無許可業者» ⟨true⟩ := by decide

#vector «許可が効力を失う» «許可業者» ⟨true⟩
#vector «許可が効力を失う» «許可業者» ⟨false⟩

end «割賦販売法第二十五条のテスト»
