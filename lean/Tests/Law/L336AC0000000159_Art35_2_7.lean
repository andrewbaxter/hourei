import Law

open Horei «割賦販売法»

namespace «割賦販売法第三十五条の二の七のテスト»

open «割賦販売法».«第三十五条の二の七»

def «カード会社» : «包括信用購入あつせんをする者» := ⟨⟨.«内国法人»⟩, .«その他», [], true⟩

def «事実» : «報告の事実» := ⟨⟨«カード会社», true⟩, true⟩

example : «第一項の報告義務» «事実» = some .continuing := by decide
example : «第一項の報告義務» { «事実» with «登録» := ⟨«カード会社», false⟩ } = none := by decide
example : «第一項の報告義務を満たす» «事実» := by decide
example : ¬ «第一項の報告義務を満たす»
    { «事実» with «登録少額業者が府令で定めるところにより定期的に報告している» := false } := by decide
/-- 登録を受けていなければ報告していなくても満たす。 -/
example : «第一項の報告義務を満たす» ⟨⟨«カード会社», false⟩, false⟩ := by decide

#vector «第一項の報告義務» «事実»
#vector «第一項の報告義務を満たす» «事実»
#vector «第一項の報告義務を満たす» ⟨⟨«カード会社», true⟩, false⟩

end «割賦販売法第三十五条の二の七のテスト»
