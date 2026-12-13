import Law

open Horei «割賦販売法»

namespace «割賦販売法第三十五条の二の十三のテスト»

open «割賦販売法».«第三十五条の二の十三»

def «カード会社» : «包括信用購入あつせんをする者» := ⟨⟨.«内国法人»⟩, .«その他», [], true⟩
def «登録» : «少額包括信用購入あつせんの登録に関する事実» := ⟨«カード会社», true⟩
def «未登録» : «少額包括信用購入あつせんの登録に関する事実» := ⟨«カード会社», false⟩

def «完全な添付» : «登録申請書の添付書類» :=
  { «定款の添付» := .«書面»
    «定款の記録» := ⟨false⟩
    «添付した電磁的記録が経済産業省令で定めるものに該当する» := false
    «登記事項証明書を添付した» := true
    «登記事項証明書の添付を省略できる経済産業省令で定める場合に該当する» := false
    «経済産業省令で定める書類を添付した» := true }

def «定款なし» : «登録申請書の添付書類» := { «完全な添付» with «定款の添付» := .«添付しない» }

/-- 名称の変更を遅滞なく届け出た（完全な添付書類）。 -/
def «適法な届出» : «事実» := ⟨«登録», [.«名称»], .«届出あり» true «完全な添付», true⟩
def «届出なし» : «事実» := ⟨«登録», [.«役員の氏名»], .«届出なし», false⟩

/-! ### 第一項 -/

example : «第一項の義務» «適法な届出» = some .withoutDelay := by decide
example : «第一項の義務» { «適法な届出» with «変更があつた事項» := [] } = none := by decide
example : «第一項の義務» { «適法な届出» with «登録» := «未登録» } = none := by decide
example : «第一項の義務を満たす» «適法な届出» := by decide
example : ¬ «第一項の義務を満たす» «届出なし» := by decide
example : ¬ «第一項の義務を満たす» { «適法な届出» with «届出» := .«届出あり» false «完全な添付» } := by decide

/-! ### 第二項 -/

example : «第二項の義務» «適法な届出» = some .continuing := by decide
example : «第二項の義務» «届出なし» = none := by decide
example : «第二項の義務を満たす» «適法な届出» := by decide
example : ¬ «第二項の義務を満たす»
    { «適法な届出» with «届出があつた事項を少額包括信用購入あつせん業者登録簿に登録した» := false } := by decide

/-! ### 第三項 -/

example : «第三項_第三十五条の二の九第二項の準用» «完全な添付» := by decide
example : ¬ «第三項_第三十五条の二の九第二項の準用» «定款なし» := by decide
example : ¬ «第三項_第三十五条の二の九第三項の準用» «完全な添付» := by decide
example : «第三項の義務» «適法な届出» = some .continuing := by decide
example : «第三項の義務» «届出なし» = none := by decide
example : «第三項の義務を満たす» «適法な届出» := by decide
example : ¬ «第三項の義務を満たす» { «適法な届出» with «届出» := .«届出あり» true «定款なし» } := by decide

#vector «第一項の義務» «適法な届出»
#vector «第一項の義務を満たす» «届出なし»
#vector «第二項の義務» «適法な届出»
#vector «第三項の義務を満たす» «適法な届出»

end «割賦販売法第三十五条の二の十三のテスト»
