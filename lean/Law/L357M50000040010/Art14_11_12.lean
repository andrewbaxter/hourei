import Horei
import Law.L129AC0000000089.Art141
import Law.L356AC0000000059.Art13_4

/-! # 銀行法施行規則 第十四条の十一の十二（申出をした特定投資家以外の顧客である法人が更新申出をするために必要な期間）

法第十三条の四において準用する金融商品取引法第三十四条の三第七項の「内閣府令で定める期間」（第一項）と、同条
第八項の更新申出の場合の読替え（第二項）を符号化する。

読み方（関係による符号化。`Horei.Relation`）:

* 申出は法第十三条の四（Art13_4）の実体 `«第十三条の四_特定投資家として取り扱う申出»` であり、その経過は
  `«第十三条の四_第三十四条の三の申出の事実»` の事実（申出ごと）である。第一項・第二項の規定は状況 `w`、申出 `r`
  （更新申出の前提となる（前回の）申出）及びその承諾日 `a` を受け取り、委任事項に答える定義は申出だけを受け取つて
  承諾日を申出の事実 `«第十三条の四_特定投資家として取り扱う申出を承諾した日»` から読む（承諾していなければ各号の
  場合は生じないので本文の十一月）。期限日は同条の `«第十三条の四_第三十四条の三の期限日とすべき日»` で求める。
* 第一項は起算日（承諾日）と期限日の二つの日付の上で定め（人を含まない。）、第二項の読替え（「承諾日」→
  「前回の期限日の翌日」）は、金融商品取引法第三十四条の三第八項の読替えと同じく、Art13_4 の
  `«第十三条の四_第三十四条の三の起算日»` を起算日として第一項を呼ぶ。
* 「承諾日から期限日までの期間」は起算日から期限日までの（両端を含む。）期間とし、「一年に満たない」は期限日が
  起算日から起算して一年を経過する日より前であること、「一月を超えない」は期限日が起算日から起算して一月を経過
  する日以前であることとする（経過する日は民法第百四十条・第百四十一条の `«民法».«期間の末日»`、初日を算入する。）。第一号の「当該期間から一月を控除した期間」は、期限日の翌日の一月前の応当日
  （応当日がなければその月の末日）の前日に満了する期間とし、起算日からその日までの日数で表す。
* 本条の期間 `«第十四条の十一の十二_内閣府令で定める期間»` は、Art13_4 が申出の事実として読む
  `«第十三条の四_第三十四条の三第七項の内閣府令で定める期間»` に答える（`defines`）。
-/

open Horei «銀行法»

namespace «銀行法施行規則»

instrument "357M50000040010" "357M50000040010_20260930_508M60000002086" "府省令" "銀行法施行規則"

/-! ## 第一項 -/

/-- 第一項第二号: 承諾日 s から期限日 e までの期間が一月を超えない（期限日が承諾日から起算して一月を経過する日
以前である）場合。 -/
@[provision "14_11_12/1/2", term "承諾日から期限日までの期間が一月を超えない場合" en "where the period from the consent date to the expiry date does not exceed one month"]
def «第十四条の十一の十二第一項第二号の場合» (s e : Date) : Prop :=
  e ≤ «民法».«期間の末日» { «期間» := .months 1, «期間の初日» := s, «午前零時から始まる» := true }

instance (s e : Date) : Decidable («第十四条の十一の十二第一項第二号の場合» s e) := by
  unfold «第十四条の十一の十二第一項第二号の場合»; infer_instance

/-- 第一項第一号: 承諾日 s から期限日 e までの期間が一年に満たない（期限日が承諾日から起算して一年を経過する日
より前である）場合（次号に掲げる場合を除く。）。 -/
@[provision "14_11_12/1/1", term "承諾日から期限日までの期間が一年に満たない場合（次号に掲げる場合を除く。）" en "where the period from the consent date to the expiry date is less than one year (excluding the case in the following item)"]
def «第十四条の十一の十二第一項第一号の場合» (s e : Date) : Prop :=
  unless' (e < «民法».«期間の末日» { «期間» := .years 1, «期間の初日» := s, «午前零時から始まる» := true })
    («第十四条の十一の十二第一項第二号の場合» s e)

instance (s e : Date) : Decidable («第十四条の十一の十二第一項第一号の場合» s e) := by
  unfold «第十四条の十一の十二第一項第一号の場合»; infer_instance

/-- 第一項第一号: 当該期間（承諾日 s から期限日 e までの期間）から一月を控除した期間。期限日の翌日の一月前の
応当日の前日に満了する期間として、起算日からその日までの日数（両端を含む。）で表す。 -/
@[provision "14_11_12/1/1", term "当該期間から一月を控除した期間" en "that period less one month"]
def «第十四条の十一の十二第一項第一号の期間» (s e : Date) : Period :=
  let d := e.addDays 1
  -- d の一月前の応当日（その月に応当日がなければその月の末日）。
  let m : Date :=
    if d.month ≤ 1 then
      { year := d.year - 1, month := 12, day := min d.day (Date.daysInMonth (d.year - 1) 12) }
    else
      { year := d.year, month := d.month - 1, day := min d.day (Date.daysInMonth d.year (d.month - 1)) }
  .days (m.ordinal - s.ordinal)

/-- 第一項第二号: 一日。 -/
@[provision "14_11_12/1/2", term "一日" en "one day"]
def «第十四条の十一の十二第一項第二号の期間» : Period := .days 1

/-- 第一項本文: 十一月。 -/
@[provision "14_11_12/1", term "十一月" en "eleven months"]
def «第十四条の十一の十二第一項の原則の期間» : Period := .months 11

/-- 第一項: 承諾日 s、期限日 e のときの期間。十一月（次の各号に掲げる場合にあつては、当該各号に定める期間）。 -/
@[provision "14_11_12/1", term "十一月（次の各号に掲げる場合にあつては、当該各号に定める期間）" en "eleven months (or, in the cases listed in the following items, the period specified in each item)"]
def «第十四条の十一の十二第一項の期間» (s e : Date) : Period :=
  if «第十四条の十一の十二第一項第二号の場合» s e then «第十四条の十一の十二第一項第二号の期間»
  else if «第十四条の十一の十二第一項第一号の場合» s e then «第十四条の十一の十二第一項第一号の期間» s e
  else «第十四条の十一の十二第一項の原則の期間»

/-! ## 第二項 更新申出の場合の読替え -/

/-- 第二項: 金融商品取引法第三十四条の三第八項に規定する場合（申出が更新申出によるものである場合）における
前項の規定の適用については、同項各号中「承諾日」とあるのは「前回の期限日の翌日」とする。r は申出、a はその
承諾日。起算日は Art13_4 の `«第十三条の四_第三十四条の三の起算日»`（前回の期限日の翌日）による。 -/
@[provision "14_11_12/2", term "法第十三条の四において準用する金融商品取引法第三十四条の三第八項に規定する場合における前項の規定の適用については、同項各号中「承諾日」とあるのは、「前回の期限日の翌日」とする" en "for the application of the preceding paragraph in the case under Article 34-3, paragraph 8 of the Financial Instruments and Exchange Act as applied mutatis mutandis under Article 13-4 of the Act, \"consent date\" in its items reads as \"the day after the previous expiry date\""]
def «第十四条の十一の十二第二項_更新申出の場合の期間» (w : «第十三条の四_第三十四条の三の申出の事実»)
    («銀行» : Ref «民法».«人») (r : Ref «第十三条の四_特定投資家として取り扱う申出») (a : Date) : Period :=
  «第十四条の十一の十二第一項の期間» («第十三条の四_第三十四条の三の起算日» w r a)
    («第十三条の四_第三十四条の三の期限日とすべき日» w «銀行» r a)

/-! ## 法第十三条の四（金融商品取引法第三十四条の三第七項）の期間 -/

/-- 第一項・第二項: 法第十三条の四において準用する金融商品取引法第三十四条の三第七項に規定する内閣府令で定める
期間。申出が更新申出によるもの（前回の期限日がある）であれば第二項の読替えにより（起算日は前回の期限日の翌日で、
承諾日によらない。）、そうでなければその申出の承諾日から起算して第一項による。承諾していなければ承諾日がなく各号の
場合は生じないので、本文の十一月。 -/
@[provision "14_11_12/1", term "法第十三条の四において準用する金融商品取引法第三十四条の三第七項に規定する内閣府令で定める期間は、十一月（次の各号に掲げる場合にあつては、当該各号に定める期間）とする"
    en "the period specified by Cabinet Office Order under Article 34-3, paragraph 7 of the Financial Instruments and Exchange Act as applied mutatis mutandis under Article 13-4 of the Act is eleven months (or, in the cases listed in the following items, the period specified in each item)",
  defines «銀行法».«第十三条の四_第三十四条の三の申出の事実».«第十三条の四_第三十四条の三第七項の内閣府令で定める期間»]
def «第十四条の十一の十二_内閣府令で定める期間» (w : «第十三条の四_第三十四条の三の申出の事実»)
    («銀行» : Ref «民法».«人») (r : Ref «第十三条の四_特定投資家として取り扱う申出») : Period :=
  match w.«第十三条の四_更新申出に係る前回の期限日» r, w.«第十三条の四_特定投資家として取り扱う申出を承諾した日» r with
  | some e, _ => «第十四条の十一の十二第二項_更新申出の場合の期間» w «銀行» r (e.addDays 1)
  | none, some a => «第十四条の十一の十二第一項の期間» a («第十三条の四_第三十四条の三の期限日とすべき日» w «銀行» r a)
  | none, none => «第十四条の十一の十二第一項の原則の期間»

end «銀行法施行規則»
