import Law

open Horei «割賦販売法»

namespace «割賦販売法第三十五条の三の五十二のテスト»

open «割賦販売法».«第三十五条の三の五十二»

def «命令» : «改善命令の事実» :=
  ⟨⟨some ⟨2020, 4, 1⟩, []⟩, ⟨2026, 6, 1⟩, true, .«業務の運営», true, true⟩

example : «改善命令をすることができる» «命令» := by decide
example : «改善命令をすることができる» { «命令» with «対象» := .«財産の状況» } := by decide
example : ¬ «改善命令をすることができる» { «命令» with «適正かつ確実な遂行を確保するため必要があると認める» := false } := by
  decide
example : ¬ «改善命令をすることができる» { «命令» with «改善するため必要な措置である» := false } := by decide
example : ¬ «改善命令をすることができる» { «命令» with «必要の限度においてのものである» := false } := by decide
/-- 指定信用情報機関でない者には命じられない。 -/
example : ¬ «改善命令をすることができる» { «命令» with «機関» := ⟨none, []⟩ } := by decide
/-- 指定の前日。 -/
example : ¬ «改善命令をすることができる» { «命令» with «命令の日» := ⟨2020, 3, 31⟩ } := by decide

#vector «改善命令をすることができる» «命令»
#vector «改善命令をすることができる» { «命令» with «機関» := ⟨none, []⟩ }

end «割賦販売法第三十五条の三の五十二のテスト»
