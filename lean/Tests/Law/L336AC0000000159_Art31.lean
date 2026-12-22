import Law.L336AC0000000159.Art31
import Tests.Law.L336AC0000000159_Art35_3_60

open Horei «割賦販売法» «割賦販売法第二条のテスト» «割賦販売法第八条のテスト»

namespace «割賦販売法第三十一条のテスト»

set_option maxRecDepth 20000

/-! # 割賦販売法 第三十一条 のテスト

第三十五条の三の六十のテストの包括信用購入あつせん（取引1。あつせん業者が代金に相当する額を交付する、個人Aへの
三月十六日払）を用いる。あつせん業者がこれを主体として行う。 -/

/-- あつせん業者が個人であるか `i`、包括信用購入あつせんを業として行うか `b`、登録簿に登録を受けているか `r`、
あつせん業者の別 `k`（第八条の次の団体の別。none は次の団体でない。）、あつせん業者が国又は地方公共団体であるか `g`。 -/
def «事実» (i b r : Bool) (k : Option «行う者の別») (g : Bool := false) : «包括信用購入あつせんの登録に関する事実» :=
  { «割賦販売法第三十五条の三の六十のテスト».«除外なし» «割賦販売法第三十五条の三の六十のテスト».«包括» with
    «人としての事実» := fun p =>
      if p = «個人A» ∨ p = «個人B» ∨ (i = true ∧ p = «あつせん業者») then ⟨.«個人»⟩ else ⟨.«内国法人»⟩
    «国又は地方公共団体である» := fun p => g && p == «あつせん業者»
    «次の団体である» := fun p => k.isSome && p == «あつせん業者»
    «団体の別» := fun _ => k.getD .«労働組合»
    «包括信用購入あつせんを業として行う» := fun p => b && p == «あつせん業者»
    «包括信用購入あつせんの主体として行う取引» := fun p => if p = «あつせん業者» then [«取引1»] else []
    «包括信用購入あつせん業者登録簿に登録を受けている» := fun p => r && p == «あつせん業者» }

/-- 労働組合（第三十五条の三の六十第一項第四号ハの団体）。 -/
def «労組» : Option «行う者の別» := some .«労働組合»

example : «包括信用購入あつせん業者» («事実» false true false none).«to包括信用購入あつせん業者の事実»
    «あつせん業者» := by decide

example : «登録包括信用購入あつせん業者» («事実» false true true none) «あつせん業者» := by decide
example : ¬ «登録包括信用購入あつせん業者» («事実» false true false none) «あつせん業者» := by decide
/-- 個人は登録包括信用購入あつせん業者でない。 -/
example : ¬ «登録包括信用購入あつせん業者» («事実» true true true none) «あつせん業者» := by decide

/-- 登録を受けずに業として営むと違反する。 -/
example : «第三十一条».«禁止に違反する» («事実» false true false none) «あつせん業者» := by decide
/-- 登録を受けていれば違反しない。 -/
example : ¬ «第三十一条».«禁止に違反する» («事実» false true true none) «あつせん業者» := by decide
/-- ただし書の団体は登録なしでも違反しない。 -/
example : ¬ «第三十一条».«禁止に違反する» («事実» false true false «労組») «あつせん業者» := by decide
/-- 業として営まなければ違反しない。 -/
example : ¬ «第三十一条».«禁止に違反する» («事実» false false false none) «あつせん業者» := by decide
/-- 個人が営むと（登録簿に記載があつても）違反する。 -/
example : «第三十一条».«禁止に違反する» («事実» true true true none) «あつせん業者» := by decide

example : «第三十一条».«ただし書» («事実» false true false «労組») «あつせん業者» := by decide
/-- 労働組合でも、構成員以外の者に対して行う包括信用購入あつせんがあれば包括信用購入あつせん業者に当たる（ただし書
で禁止が外れる。）。 -/
example : «包括信用購入あつせん業者» («事実» false true false «労組»).«to包括信用購入あつせん業者の事実»
    «あつせん業者» := by decide
example : ¬ «第三十一条».«ただし書» («事実» false true false none) «あつせん業者» := by decide
/-- 関係による符号化で言えること: ただし書の団体であるのはあつせん業者であり、同じ状況の販売店ではない。 -/
example : ¬ «第三十一条».«ただし書» («事実» false true false «労組») «販売店» := by decide
/-- 販売店は包括信用購入あつせんを主体として行わないので、登録がなくても違反しない。 -/
example : ¬ «第三十一条».«禁止に違反する» («事実» false true false none) «販売店» := by decide

/-! ## 第三十五条の三の六十第一項（適用除外） -/

/-- 地方公共団体があつせんをする包括信用購入あつせん（同項第三号）だけを業として行う者: 包括信用購入あつせん
業者に当たらず、登録を受けなくても禁止に違反しない。 -/
example : ¬ «包括信用購入あつせん業者»
    («事実» false true false none true).«to包括信用購入あつせん業者の事実» «あつせん業者» := by decide
example : ¬ «第三十一条».«禁止に違反する» («事実» false true false none true) «あつせん業者» := by decide

#vector «登録包括信用購入あつせん業者» («事実» false true true none) «あつせん業者»
#vector «登録包括信用購入あつせん業者» («事実» false true false none) «あつせん業者»
#vector «登録包括信用購入あつせん業者» («事実» true true true none) «あつせん業者»
#vector «第三十一条».«禁止に違反する» («事実» false true false none) «あつせん業者»
#vector «第三十一条».«禁止に違反する» («事実» false true true none) «あつせん業者»
#vector «第三十一条».«禁止に違反する» («事実» false true false «労組») «あつせん業者»
#vector «第三十一条».«禁止に違反する» («事実» false false false none) «あつせん業者»
#vector «第三十一条».«禁止に違反する» («事実» true true true none) «あつせん業者»
#vector «第三十一条».«ただし書» («事実» false true false «労組») «あつせん業者»

#vector «第三十一条».«禁止に違反する» («事実» false true false none true) «あつせん業者»
#vector «第三十一条».«ただし書» («事実» false true false «労組») «販売店»

end «割賦販売法第三十一条のテスト»
