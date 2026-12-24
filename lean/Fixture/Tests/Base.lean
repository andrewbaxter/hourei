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
#vector «受験料» «十九歳»
#vector «受験料» { «年齢» := 17, «欠格» := false }
#vector «算術例» 10 2

def «甲» : Ref «者» := ⟨0⟩
def «乙» : Ref «者» := ⟨1⟩
def «与信» : «与信の事実» where
  «年収» := fun p => if p = «甲» then 900 else 0
  «貸付業者である» := fun p => p = «乙»
  «した審査» := fun b a => if b = «乙» ∧ a = «甲» then [⟨0⟩] else []
  «審査で得た額» := fun _ => 250
  «登録を受けていた» := fun p d => p = «乙» ∧ d ≥ ⟨2020, 4, 1⟩

example : «貸付可能額» «与信» «甲» = 300 := by decide
example : «審査済み» «与信» «乙» «甲» := by decide
example : ¬ «審査済み» «与信» «甲» «乙» := by decide
example : («審査義務» «与信» «乙» «甲»).isSome ∧ («審査義務» «与信» «甲» «乙»).isNone := by decide
#vector «貸付可能額» «与信» «甲»
#vector «審査済み» «与信» «乙» «甲»
#vector «審査済み» «与信» «甲» «乙»
#vector «審査義務» «与信» «乙» «甲»
#vector «貸付の日に登録を受けていた» «与信» «乙» ⟨2021, 1, 1⟩
#vector «貸付の日に登録を受けていた» «与信» «乙» ⟨2019, 1, 1⟩
example : «自らを審査しない» «与信» «甲» := by decide
#vector «自らを審査しない» «与信» «甲»
#vector «算術例» 2 10
#vector «ゼロ除算例» 37
#vector «料金又はゼロ» «十九歳»
#vector «料金又はゼロ» { «年齢» := 17, «欠格» := false }
#vector «半額の受験料» «十九歳»
#vector «半額の受験料» { «年齢» := 17, «欠格» := false }
#vector «合計年齢» [«十九歳», «三十歳»]
#vector «合計年齢» []
#vector «成年の合計年齢» [«十九歳», { «年齢» := 17, «欠格» := false }, «三十歳»]
#vector «年齢の畳み込み» [«十九歳», «三十歳»]
#vector «三十日以内» ⟨2026, 3, 31⟩ ⟨2026, 3, 1⟩
#vector «三十日以内» ⟨2026, 3, 31⟩ ⟨2026, 2, 28⟩
#vector «三十日以内» ⟨2024, 3, 31⟩ ⟨2024, 3, 1⟩
#vector «三十日以内» ⟨2024, 3, 30⟩ ⟨2024, 2, 29⟩
#vector «大きな額» 2
#vector «整数商» (-12) 7
#vector «整数商» 12 (-7)
#vector «整数商» (-12) (-7)
#vector «整数商» 12 0
#vector «整数剰余» (-12) 7
#vector «整数剰余» 12 (-7)
#vector «整数剰余» 12 0
#vector «整数の絶対値» (-184467440737095516160)
#vector «議決権保有割合» 1 20
#vector «議決権保有割合» 1 0
#vector «百分の五を超える» ((1 : Rat) / 20)
#vector «百分の五を超える» ((1 : Rat) / 19)
#vector «小数計算» 2
#vector «切り捨て» ((-7 : Rat) / 3)
#vector «切り上げ» ((-7 : Rat) / 3)
#vector «税込み» 100
#vector «支払総額» («支払い».«現金» 1200)
#vector «支払総額» («支払い».«分割» 1200 3)
#vector «支払総額» «支払い».«非課税»
#vector «料金二倍» (some 1200)
#vector «料金二倍» none
#vector «先頭を付ける» 3 [1, 2]
#vector «先頭» [3, 2, 1]
#vector «先頭» []
#vector «整数の合計» [2, -7, 4]
#vector «整数の合計» []
#vector «有理数の合計» [(1 : Rat) / 3, 0.05, -2]
#vector «有理数の合計» []
#vector «現金でなければゼロ» («支払い».«現金» 1200)
#vector «現金でなければゼロ» («支払い».«分割» 1200 3)
#vector «現金でなければゼロ» «支払い».«非課税»
#vector «支払条件» («支払い».«現金» 1200) true
#vector «支払条件» («支払い».«分割» 1200 3) false
#vector «支払条件» («支払い».«非課税») false
#vector «支払条件» («支払い».«非課税») true
#vector «入れ子の料金» (some (some 1200))
#vector «入れ子の料金» (some none)
#vector «入れ子の料金» none
#vector «数値の場合分け» 0
#vector «数値の場合分け» 1
#vector «数値の場合分け» 7
#vector «階乗» 0
#vector «階乗» 1
#vector «階乗» 6
#vector «偶数» 0
#vector «偶数» 9
#vector «奇数» 9
#vector «再帰合計» []
#vector «再帰合計» [3, 5, 8, 13, 21]
#vector «再帰合計» (List.replicate 100 1)
#vector «存在する料金の合計» [some 100, none, some 250]
#vector «存在する料金の合計» [none, none]
#vector «甲又は乙» «区分».«乙»
#vector «甲又は乙» «区分».«丙»
#vector «甲を含む» [«区分».«乙», «区分».«甲»]
#vector «甲を含む» []
#vector «甲である» «区分».«甲»
#vector «甲である» «区分».«丙»
#vector «いずれかが十八以上» [3, 18]
#vector «いずれかが十八以上» [3, 17]
#vector «いずれかが十八以上» []
#vector «全てが十八以上» [18, 40]
#vector «全てが十八以上» [18, 4]
#vector «全てが十八以上» []
#vector «乙を含む» [«区分».«甲», «区分».«乙»]
#vector «乙を含む» [«区分».«甲»]
#vector «十八以上の数» [17, 18, 19, 2]
#vector «乙の数» [«区分».«乙», «区分».«甲», «区分».«乙»]
#vector «最初の十八以上» [3, 20, 19]
#vector «最初の十八以上» [3]
#vector «最大» [3, 20, 19]
#vector «最大» []
#vector «最小» [3, -20, 19]
#vector «連結» [1, 2] [3]
#vector «連結» [] []
#vector «二番目» [1, 2, 3]
#vector «二番目» [1]
#vector «値がある» (some 3)
#vector «値がある» none
#vector «値がない» none
#vector «値がない» (some 1)
#vector «値が十八以上» (some 18)
#vector «値が十八以上» (some 17)
#vector «値が十八以上» none
#vector «値が無いか十八以上» none
#vector «値が無いか十八以上» (some 17)
#vector «年齢がある» [«三十歳», «十九歳»]
#vector «年齢がある» [«三十歳»]
#vector «一を引く» 5
#vector «一を引く» 0
#vector «成年の受験者» [«三十歳», { «年齢» := 17, «欠格» := false }, «十九歳»]
#vector «空でない» [1]
#vector «空でない» []
#vector «日後» ⟨2024, 2, 28⟩ 1
#vector «日後» ⟨2023, 12, 31⟩ 1
#vector «日後» ⟨2024, 3, 1⟩ 366
#vector «日後» ⟨2000, 2, 28⟩ 1
#vector «日後» ⟨1900, 2, 28⟩ 1
#vector «日前» ⟨2024, 3, 1⟩ 1
#vector «日前» ⟨2024, 1, 1⟩ 1
#vector «月後» ⟨2024, 1, 31⟩ 1
#vector «月後» ⟨2023, 1, 31⟩ 1
#vector «月後» ⟨2024, 11, 30⟩ 3
#vector «月後» ⟨2024, 3, 31⟩ 1
#vector «年後» ⟨2024, 2, 29⟩ 1
#vector «年後» ⟨2024, 2, 29⟩ 4
#vector «有効な日» ⟨2023, 2, 29⟩
#vector «有効な日» ⟨2024, 2, 29⟩
#vector «有効な日» ⟨2024, 13, 1⟩
#vector «有効な日» ⟨2024, 4, 31⟩
#vector «曜日» ⟨2026, 12, 5⟩
#vector «曜日» ⟨2026, 12, 6⟩
#vector «曜日» ⟨1, 1, 1⟩
#vector «期間の末日» ⟨2026, 1, 31⟩ (.months 1)
#vector «期間の末日» ⟨2026, 1, 30⟩ (.months 1)
#vector «期間の末日» ⟨2026, 1, 15⟩ (.months 1)
#vector «期間の末日» ⟨2026, 3, 31⟩ (.months 1)
#vector «期間の末日» ⟨2026, 3, 31⟩ (.days 30)
#vector «期間の末日» ⟨2024, 2, 29⟩ (.years 1)
#vector «期間の末日» ⟨2026, 12, 25⟩ (.weeks 1)
#vector «午前零時からの期間の末日» ⟨2026, 4, 1⟩ (.months 1)
#vector «午前零時からの期間の末日» ⟨2026, 1, 31⟩ (.months 1)
#vector «午前零時からの期間の末日» ⟨2026, 1, 31⟩ (.days 1)
#vector «期間内» ⟨2026, 1, 1⟩ (.days 30) ⟨2026, 1, 31⟩
#vector «期間内» ⟨2026, 1, 1⟩ (.days 30) ⟨2026, 2, 1⟩
#vector «期間内» ⟨2026, 1, 1⟩ (.days 30) ⟨2025, 12, 31⟩
#vector «五年を経過しない» ⟨2021, 12, 4⟩ ⟨2026, 12, 4⟩
#vector «五年を経過しない» ⟨2021, 12, 4⟩ ⟨2026, 12, 5⟩
#vector «五年を経過しない» ⟨2020, 2, 29⟩ ⟨2025, 2, 28⟩
#vector «五年を経過しない» ⟨2020, 2, 29⟩ ⟨2025, 3, 1⟩
#vector «休日明け» ⟨2026, 12, 5⟩ []
#vector «休日明け» ⟨2026, 12, 5⟩ [⟨2026, 12, 7⟩]
#vector «休日明け» ⟨2026, 12, 31⟩ [⟨2026, 12, 31⟩, ⟨2027, 1, 1⟩, ⟨2027, 1, 2⟩, ⟨2027, 1, 3⟩]
#vector «休日明け» ⟨2026, 12, 8⟩ [⟨2026, 12, 7⟩]
#vector «通日から» 0
#vector «通日から» 1
#vector «通日から» 739590
#vector «通日から» 146097
#vector «通日から» 146098
#vector «通日から» 36524
#vector «通日から» 1461
#vector «通日» ⟨2024, 12, 31⟩
#vector «通日» ⟨2000, 12, 31⟩
#vector «月の日数» 2100 2
#vector «月の日数» 2000 2
#vector «月の日数» 2026 13
#vector «三十日以内の届出義務» { «変更の日» := some ⟨2026, 1, 31⟩, «届出日» := none, «遅滞なく届け出た» := false }
#vector «三十日以内の届出義務» { «変更の日» := none, «届出日» := none, «遅滞なく届け出た» := false }
#vector «届出義務を履行した» { «変更の日» := some ⟨2026, 1, 31⟩, «届出日» := some ⟨2026, 3, 2⟩, «遅滞なく届け出た» := false }
#vector «届出義務を履行した» { «変更の日» := some ⟨2026, 1, 31⟩, «届出日» := some ⟨2026, 3, 3⟩, «遅滞なく届け出た» := true }
#vector «届出義務を履行した» { «変更の日» := some ⟨2026, 1, 31⟩, «届出日» := none, «遅滞なく届け出た» := true }
#vector «届出義務を履行した» { «変更の日» := none, «届出日» := none, «遅滞なく届け出た» := false }
#vector «遅滞なき届出を履行した» { «変更の日» := some ⟨2026, 1, 31⟩, «届出日» := some ⟨2026, 9, 1⟩, «遅滞なく届け出た» := true }
#vector «遅滞なき届出を履行した» { «変更の日» := some ⟨2026, 1, 31⟩, «届出日» := some ⟨2026, 2, 1⟩, «遅滞なく届け出た» := false }
#vector «罰則» true
#vector «罰則» false
#vector «過料»
#vector «業務停止の上限»
#vector «期限内» ⟨2026, 3, 2⟩ (.onOrBefore ⟨2026, 3, 1⟩)
#vector «期限内» ⟨2026, 3, 1⟩ (.onOrBefore ⟨2026, 3, 1⟩)
#vector «期限内» ⟨2026, 3, 1⟩ .withoutDelay
#vector «期限内» ⟨2026, 3, 1⟩ .continuing
#vector «免許法».«免許を受けられる» { «受験者» := «三十歳», «点» := 65, «手数料納付» := true }

/-! Provision 11. -/

def «申請甲» : «申請» :=
  { «件数» := 3, «期限» := some 20, «種別» := .«乙», «点数» := [0, 72, 1, 2, 72, 45, 100]
    «対» := (5, ⟨2026, 4, 9⟩), «組» := ⟨8, true⟩
    «木» := .«節» (.«節» .«葉» 1 .«葉») 2 (.«節» .«葉» 3 .«葉») }
def «申請乙» : «申請» :=
  { «件数» := 0, «期限» := none, «種別» := .«丙», «点数» := []
    «対» := (0, ⟨2024, 2, 29⟩), «組» := ⟨0, false⟩, «木» := .«葉» }
def «申請丙» : «申請» :=
  { «申請甲» with «件数» := 2, «期限» := some 45, «種別» := .«甲», «点数» := [61, 40, 3, 59, 99, 1] }

#vector «組の左» «申請甲»
#vector «木の根» (.«節» .«葉» 4 .«葉»)
#vector «木の根» .«葉»
#vector «木の合計» (.«節» (.«節» .«葉» 1 .«葉») 2 (.«節» .«葉» 3 .«葉»))
#vector «申請の木の合計» «申請甲»
#vector «正の数の値» ⟨3, by decide⟩
#vector «長さ付きの先頭» 2 (.«追加» 7 (.«追加» 8 .«空»))
#vector «長さ付きの先頭» 0 .«空»
#vector «対の和» «申請甲»
#vector «日付の年» ⟨2026, 1, 2⟩
#vector «構造の件数» «申請丙»
#vector «期限の別名» «申請甲»
#vector «期限の別名» «申請乙»
#vector «期限の等式» «申請甲»
#vector «期限の等式» «申請乙»
#vector «一つ前» 0
#vector «一つ前» 5
#vector «期限は三十日以内» «申請甲»
#vector «期限は三十日以内» «申請乙»
#vector «期限は三十日以内» «申請丙»
#vector «期限が長い» «申請甲»
#vector «期限が長い» «申請丙»
#vector «番号が揃う» «申請甲»
#vector «番号が揃う» «申請乙»
#vector «番号が揃う» «申請丙»
#vector «番号がある» «申請甲»
#vector «番号がある» «申請乙»
#vector «番号がある» «申請丙»
#vector «他の区分は甲» «申請甲»
#vector «他の区分は甲» «申請丙»
#vector «丙以外の区分» «申請甲»
#vector «丙以外の区分» «申請乙»
#vector «先頭が五十以上» «申請甲»
#vector «先頭が五十以上» «申請乙»
#vector «先頭が五十以上» «申請丙»
#vector «全ての番号の点» «申請甲»
#vector «全ての番号の点» { «申請甲» with «点数» := [3, 101] }
#vector «件数が正で三がある» «申請甲»
#vector «件数が正で三がある» «申請乙»
#vector «件数が正で三がある» «申請丙»
#vector «逆順» «申請甲»
#vector «逆順» «申請乙»
#vector «上位二つ» «申請甲»
#vector «上位二つ» «申請丙»
#vector «上位二つ» «申請乙»
#vector «三つ目以降» «申請甲»
#vector «三つ目以降» «申請乙»
#vector «重複除去» «申請甲»
#vector «番号付け» «申請丙»
#vector «右畳み込み» «申請甲»
#vector «右畳み込み» «申請乙»
#vector «対応表» «申請甲»
#vector «対応表» { «申請乙» with «件数» := 2 }
#vector «繰り返し» «申請甲»
#vector «合格点の超過分» «申請甲»
#vector «二重化» «申請丙»
#vector «先頭の不合格» «申請甲»
#vector «先頭の不合格» «申請丙»
#vector «最後の点» «申請甲»
#vector «最後の点» «申請乙»
#vector «範囲和» «申請甲»
#vector «合格数» «申請甲»
#vector «合格数» «申請丙»
#vector «深い再帰» 3000
#vector «閉包の適用» «申請甲»
#vector «部分適用» «申請甲»
#vector «先頭又は既定» [4, 5] 9
#vector «先頭又は既定» ([] : List Nat) 9
#vector «正の数の前» 5 (by decide)
#vector «場合分けの適用» 0 7
#vector «場合分けの適用» 2 7
#vector «重なる場合» 0 0
#vector «重なる場合» 4 0
#vector «重なる場合» 4 4
#vector «逆順の汎用» [1, 2, 3]
#vector «点数を逆順に» «申請甲»
