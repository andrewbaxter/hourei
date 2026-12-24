import Horei
import Law.L129AC0000000089.Art140
import Law.L129AC0000000089.Art141

/-! # 民法 第百四十二条（期間の満了日の休日への繰下げ）

期間の末日が日曜日、国民の祝日に関する法律（昭和二十三年法律第百七十八号）に規定する休日その他の休日に当たる
ときは、その日に取引をしない慣習がある場合に限り、期間は、その翌日に満了する。

* 日曜日は暦（`Date.weekday`）から定める。国民の祝日に関する法律に規定する休日は同法が定める（snapshot がなく
  未符号化）ので、本条が `status "external"` の定義 `«国民の祝日に関する法律に規定する休日»`（同法の休日の一覧
  `«国民の祝日に関する法律の休日の一覧»` を入力とする。）として置く。その一覧は誰についての事実でもない値なので、規定の引数とする。同じ休日を読む
  下位法令（銀行法施行令第五条・第十五条の二など）はこの定義を呼ぶ（同じことを二度問わない。民法は銀行法系の
  法令を import しない。）。その他の休日、及びその日に取引をしない慣習があるかは事実として問う。
* 「その翌日に満了する」は文言どおり一日だけ繰り下げる。翌日もまた休日に当たるときに本条を再び適用するかは
  解釈に委ねられており、ここでは符号化しない。
* 行政機関に対する手続の期限（行政機関の休日に関する法律第二条）はこの条によらない（`Date.rollForward` を
  用いる各法令の符号化による。）。
-/

open Horei

namespace «民法»

instrument "129AC0000000089" "129AC0000000089_20260624_508AC0000000045" "法律" "民法"

/-! ## 国民の祝日に関する法律 -/

/-- 国民の祝日に関する法律に規定する休日の一覧（同法が符号化されるまでの入力。誰についての事実でもない値
なので、下位法令の規定ではその引数とする。）。 -/
@[provision "142/1", term "国民の祝日に関する法律（昭和二十三年法律第百七十八号）"
    en "Act on National Holidays (the holidays it provides, as input)"]
structure «国民の祝日に関する法律の休日の一覧» where
  /-- 国民の祝日に関する法律第三条により休日とされる日（国民の祝日、振替休日及び国民の休日）。 -/
  «国民の祝日に関する法律により休日とされる日» : List Date
  deriving Repr, DecidableEq
attribute [provision "142/1", term "国民の祝日に関する法律（昭和二十三年法律第百七十八号）に規定する休日" en "holidays under the Act on National Holidays"] «民法».«国民の祝日に関する法律の休日の一覧».«国民の祝日に関する法律により休日とされる日»

-- PLACEHOLDER 323AC1000000178:3 «国民の祝日に関する法律に規定する休日»
/-- 国民の祝日に関する法律（昭和二十三年法律第百七十八号）第三条に規定する休日（同法が符号化されるまでは
一覧を入力とする。）。 -/
@[provision "142/1", term "国民の祝日に関する法律（昭和二十三年法律第百七十八号）に規定する休日"
    en "holiday under the Act on National Holidays" status "external"]
def «国民の祝日に関する法律に規定する休日» (h : «国民の祝日に関する法律の休日の一覧») (d : Date) : Prop :=
  d ∈ h.«国民の祝日に関する法律により休日とされる日»

instance (h : «国民の祝日に関する法律の休日の一覧») (d : Date) :
    Decidable («国民の祝日に関する法律に規定する休日» h d) := by
  unfold «国民の祝日に関する法律に規定する休日»; infer_instance

/-! ## 本条 -/

/-- 第百四十二条: 期間（第百四十条）と、その末日が休日に当たるかに関する事実。 -/
@[provision "142/1", term "期間の末日が日曜日、国民の祝日に関する法律（昭和二十三年法律第百七十八号）に規定する休日その他の休日に当たる" en "the last day of the period falls on a Sunday, a holiday under the Act on National Holidays or another holiday"]
structure «期間の末日の休日に関する事実» extends «日、週、月又は年によって定めた期間» where
  /-- その他の休日（日曜日・国民の祝日に関する法律に規定する休日以外の休日）。 -/
  «その他の休日» : List Date
  /-- 期間の末日に当たる休日に取引をしない慣習があるか。 -/
  «その日に取引をしない慣習がある» : Bool
  deriving Repr, DecidableEq
attribute [provision "142/1", term "その他の休日" en "other holidays"] «民法».«期間の末日の休日に関する事実».«その他の休日»
attribute [provision "142/1", term "その日に取引をしない慣習がある" en "there is a custom of not transacting on that day"] «民法».«期間の末日の休日に関する事実».«その日に取引をしない慣習がある»

/-- 第百四十二条: 日曜日（暦による。`Date.weekday` の 0）。 -/
@[provision "142/1", term "日曜日" en "Sunday"]
def «日曜日» («日» : Date) : Prop := «日».weekday = 0

instance («日» : Date) : Decidable («日曜日» «日») := by unfold «日曜日»; infer_instance

/-- 第百四十二条: 日 `«日»` が日曜日、（国民の祝日に関する法律の休日の一覧 `h` のもとで）国民の祝日に関する法律に規定する休日その他の休日に当たる。 -/
@[provision "142/1", term "日曜日、国民の祝日に関する法律（昭和二十三年法律第百七十八号）に規定する休日その他の休日に当たる" en "falls on a Sunday, a holiday under the Act on National Holidays or another holiday"]
def «休日に当たる» (h : «国民の祝日に関する法律の休日の一覧») (x : «期間の末日の休日に関する事実») («日» : Date) : Prop :=
  «日曜日» «日» ∨ «国民の祝日に関する法律に規定する休日» h «日» ∨
    «日» ∈ x.«その他の休日»

instance (h : «国民の祝日に関する法律の休日の一覧») (x : «期間の末日の休日に関する事実») («日» : Date) : Decidable («休日に当たる» h x «日») := by
  unfold «休日に当たる»; infer_instance

/-- 第百四十二条: 期間の満了日。期間の末日（第百四十一条）が休日に当たるときは、その日に取引をしない慣習がある
場合に限り、その翌日。そうでなければ末日。 -/
@[provision "142/1", term "期間の末日が日曜日、国民の祝日に関する法律（昭和二十三年法律第百七十八号）に規定する休日その他の休日に当たるときは、その日に取引をしない慣習がある場合に限り、期間は、その翌日に満了する" en "when the last day of the period falls on a Sunday, a holiday under the Act on National Holidays or another holiday, the period expires on the following day, but only where there is a custom of not transacting on that day"]
def «期間の満了日» (h : «国民の祝日に関する法律の休日の一覧») (x : «期間の末日の休日に関する事実») : Date :=
  let «末日» := «期間の末日» x.«to日、週、月又は年によって定めた期間»
  if «休日に当たる» h x «末日» ∧ x.«その日に取引をしない慣習がある» = true then «末日».addDays 1 else «末日»

end «民法»
