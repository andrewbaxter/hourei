import Horei
import Law.L129AC0000000089.Persons
import Law.L322AC0000000005.Organs
import Law.L323AC0000000120.Organs
import Law.L336AC0000000159.Art23

/-!
# 割賦販売法 第二十条の二（改善命令） — 財産の状況等が基準を下回る許可割賦販売業者への改善命令、計算方法の委任、内閣総理大臣との協議・意見

関係による符号化（`Horei.Relation`）:
* 許可割賦販売業者は人（`Ref «民法».«人»`）であり、許可割賦販売業者であるかは第十五条の `«許可割賦販売業者»` で
  判断する。改善命令の一件は第二十三条の実体 `«第二十三条».«第二十条の二第一項の命令»` であり、業者が受けた命令
  （命令をすることができるかを判断する命令を含む。）、命令の日（命令をしていなければ none）、第一項第三号に該当する
  か（財産の状況について・業務の運営について）は同条の事実（業者の事実・命令の事実）による（第二十三条第三項・第四項も
  同じ事実を読み、同じ事実を二度問わない。）。本条の状況 `«第二十条の二の事実»` は第二十三条の状況を拡張する。
  参照符号化の `«事実»`（業者の記録、財産の状況・率の記録、第二十三条の命令の記録を持つ。）、`«財産の状況»`、
  `«経済産業省令で定める率»` の記録は廃した。
* 第二項の収益の額・費用の額・流動資産の合計額・流動負債の合計額（一事業年度・直近の決算期のもの）は業者の事実
  とし、経済産業省令（割賦販売法施行規則）で定めるところにより計算したものを入力とする（`status "delegated"`）。
* 第一項第一号・第二号の「経済産業省令で定める率」は誰についての事実でもないので規則の引数とし、引数を返す一入力の
  定義（`status "delegated"`）で読む。「比率が率を下つた」は、収益の額（流動資産の合計額）が費用の額（流動負債の
  合計額）に率を乗じた額に満たないことと読む（分母が零のときは下らない。）。
* 「購入者の利益を保護するため必要かつ適当であると認める」（第一項、経済産業大臣）、「必要があると認める」（第四項、
  内閣総理大臣）は、その命令についての判断を要する事実（`status "open"`）。命令の内容（必要な措置）は裁量であり
  符号化しない。
* 第三項の協議の義務は、改善命令の権限（`«第二十条の二第一項の命令の権限»`）を第四十八条により行使する行政機関が
  内閣総理大臣に対して負い、期限は命令の日に先立つて（あらかじめ）。協議した日はその命令の事実とする。
* 第三項・第四項の「業務の運営が第一項第三号に該当する場合」は、第三号のうち業務の運営についての場合
  （`«業務の運営が第一項第三号に該当する»`）とする。
-/

open Horei

namespace «割賦販売法»

instrument "336AC0000000159" "336AC0000000159_20250601_504AC0000000068" "法律" "割賦販売法"

-- lint: allow duty-form 20_2/2 「計算しなければならない」は計算の方法を経済産業省令に委ねる規定で、義務者のある義務ではない（委任事項の定義とした。）
-- lint: allow obligors 20_2/2 収益の額・費用の額・流動資産の合計額・流動負債の合計額は計算の対象であつて義務者ではない（計算の方法を省令に委ねる規定。）

namespace «第二十条の二»

/-! ## 事実 -/

/-- 第二十条の二の判断に必要な、許可割賦販売業者の財産の状況と改善命令に関する事実（人ごと、命令ごと）。
業者が受けた命令、命令の日、第一項第三号に該当するかは第二十三条の事実による。 -/
@[provision "20_2", situation]
structure «第二十条の二の事実» extends «第二十三条».«第二十三条の事実» where
  /-- 第一項第一号・第二項: その者の一事業年度の収益の額（経済産業省令で定めるところにより計算したもの。円）。 -/
  «第二十条の二_経済産業省令で定めるところにより計算した収益の額» : Ref «民法».«人» → Nat
  /-- 第一項第一号・第二項: その者の一事業年度の費用の額（経済産業省令で定めるところにより計算したもの。円）。 -/
  «第二十条の二_経済産業省令で定めるところにより計算した費用の額» : Ref «民法».«人» → Nat
  /-- 第一項第二号・第二項: その者の流動資産の合計額（経済産業省令で定めるところにより計算したもの。円）。 -/
  «第二十条の二_経済産業省令で定めるところにより計算した流動資産の合計額» : Ref «民法».«人» → Nat
  /-- 第一項第二号・第二項: その者の流動負債の合計額（経済産業省令で定めるところにより計算したもの。円）。 -/
  «第二十条の二_経済産業省令で定めるところにより計算した流動負債の合計額» : Ref «民法».«人» → Nat
  /-- 第一項: 経済産業大臣が、その命令について、購入者の利益を保護するため必要かつ適当であると認めるか（判断を
  要する事項）。 -/
  «第二十条の二_購入者の利益を保護するため必要かつ適当であると認める» :
    Ref «第二十三条».«第二十条の二第一項の命令» → Bool
  /-- 第一項: その命令の日（命令をしていなければ none。第二十三条の事実から移した。）。 -/
  «第二十条の二_命令の日» : Ref «第二十三条».«第二十条の二第一項の命令» → Option Date
  /-- 第一項第三号: その命令について、購入者の利益を保護するため財産の状況につき是正を加えることが必要な場合として
  経済産業省令で定める場合に該当するか（委任事項。第二十三条の事実から移した。）。 -/
  «第二十条の二_財産の状況につき是正を加えることが必要な場合として経済産業省令で定める場合に該当する» :
    Ref «第二十三条».«第二十条の二第一項の命令» → Bool
  /-- 第三項: その命令について内閣総理大臣に協議した日（協議していなければ none）。 -/
  «第二十条の二_内閣総理大臣に協議した日» : Ref «第二十三条».«第二十条の二第一項の命令» → Option Date
  /-- 第四項: 内閣総理大臣が、その命令に関し、購入者の利益を保護するため必要があると認めるか（判断を要する
  事項）。 -/
  «第二十条の二_内閣総理大臣が購入者の利益を保護するため必要があると認める» :
    Ref «第二十三条».«第二十条の二第一項の命令» → Bool
attribute [provision "20_2/1/1", term "収益の額" en "amount of revenue"]
  «割賦販売法».«第二十条の二».«第二十条の二の事実».«第二十条の二_経済産業省令で定めるところにより計算した収益の額»
attribute [provision "20_2/1/1", term "費用の額" en "amount of expenses"]
  «割賦販売法».«第二十条の二».«第二十条の二の事実».«第二十条の二_経済産業省令で定めるところにより計算した費用の額»
attribute [provision "20_2/1/2", term "流動資産の合計額" en "total current assets"]
  «割賦販売法».«第二十条の二».«第二十条の二の事実».«第二十条の二_経済産業省令で定めるところにより計算した流動資産の合計額»
attribute [provision "20_2/1/2", term "流動負債の合計額" en "total current liabilities"]
  «割賦販売法».«第二十条の二».«第二十条の二の事実».«第二十条の二_経済産業省令で定めるところにより計算した流動負債の合計額»
attribute [provision "20_2/1", term "購入者の利益を保護するため必要かつ適当であると認める" actor "経済産業大臣" en "deems it necessary and appropriate for protecting the interests of purchasers" status "open"]
  «割賦販売法».«第二十条の二».«第二十条の二の事実».«第二十条の二_購入者の利益を保護するため必要かつ適当であると認める»
attribute [provision "20_2/1/3", term "財産の状況" "につき是正を加えることが必要な場合として経済産業省令で定める場合" en "a case specified by ministerial order where correction of the financial condition is necessary" status "delegated"]
  «割賦販売法».«第二十条の二».«第二十条の二の事実».«第二十条の二_財産の状況につき是正を加えることが必要な場合として経済産業省令で定める場合に該当する»
attribute [provision "20_2/4", term "購入者の利益を保護するため必要があると認める" actor "内閣総理大臣" en "deems it necessary for protecting the interests of purchasers" status "open"]
  «割賦販売法».«第二十条の二».«第二十条の二の事実».«第二十条の二_内閣総理大臣が購入者の利益を保護するため必要があると認める»
attribute [provision "20_2/3", term "同項の規定による命令" en "the order under that paragraph (recorded by the date it is given)"]
  «割賦販売法».«第二十条の二».«第二十条の二の事実».«第二十条の二_命令の日»
attribute [provision "20_2/3", term "内閣総理大臣に協議" actor "経済産業大臣"
    en "consult the Prime Minister (recorded by the date of consultation)"]
  «割賦販売法».«第二十条の二».«第二十条の二の事実».«第二十条の二_内閣総理大臣に協議した日»

/-- 第一項: 改善命令（財産の状況又は前払式割賦販売に係る業務の運営を改善するため必要な措置をとるべきことを命ずる
こと）の権限。 -/
@[provision "20_2/1", term "財産の状況又は前払式割賦販売に係る業務の運営を改善するため必要な措置をとるべきことを命ずる"
    en "order the taking of measures necessary to improve the financial condition or the operation of the prepaid installment sale business"]
def «第二十条の二第一項の命令の権限» : Ref «第四十八条の権限» := named% "割賦販売法第二十条の二第一項の命令"

/-! ## 第二項（計算の方法の委任） -/

/-- 第二項: 前項第一号の収益の額及び費用の額並びに同項第二号の流動資産の合計額及び流動負債の合計額は、
経済産業省令で定めるところにより計算しなければならない（計算の方法は経済産業省令に委ねる。計算したものを
（収益の額, 費用の額, 流動資産の合計額, 流動負債の合計額）の組とする。）。 -/
@[provision "20_2/2", term "前項第一号の収益の額及び費用の額並びに同項第二号の流動資産の合計額及び流動負債の合計額は、経済産業省令で定めるところにより計算しなければならない"
    en "the amount of revenue and the amount of expenses in item (i) of the preceding paragraph and the total current assets and total current liabilities in item (ii) of that paragraph must be calculated as specified by ministerial order"
    status "delegated"]
def «第二項の計算» (w : «第二十条の二の事実») («許可割賦販売業者» : Ref «民法».«人») : Nat × Nat × Nat × Nat :=
  (w.«第二十条の二_経済産業省令で定めるところにより計算した収益の額» «許可割賦販売業者»,
   w.«第二十条の二_経済産業省令で定めるところにより計算した費用の額» «許可割賦販売業者»,
   w.«第二十条の二_経済産業省令で定めるところにより計算した流動資産の合計額» «許可割賦販売業者»,
   w.«第二十条の二_経済産業省令で定めるところにより計算した流動負債の合計額» «許可割賦販売業者»)

/-- 第二項: 前項第一号の収益の額（経済産業省令で定めるところにより計算したもの）。 -/
@[provision "20_2/2", term "収益の額" en "amount of revenue"]
def «収益の額» (w : «第二十条の二の事実») («許可割賦販売業者» : Ref «民法».«人») : Nat :=
  («第二項の計算» w «許可割賦販売業者»).1

/-- 第二項: 前項第一号の費用の額（経済産業省令で定めるところにより計算したもの）。 -/
@[provision "20_2/2", term "費用の額" en "amount of expenses"]
def «費用の額» (w : «第二十条の二の事実») («許可割賦販売業者» : Ref «民法».«人») : Nat :=
  («第二項の計算» w «許可割賦販売業者»).2.1

/-- 第二項: 同項第二号の流動資産の合計額（経済産業省令で定めるところにより計算したもの）。 -/
@[provision "20_2/2", term "流動資産の合計額" en "total current assets"]
def «流動資産の合計額» (w : «第二十条の二の事実») («許可割賦販売業者» : Ref «民法».«人») : Nat :=
  («第二項の計算» w «許可割賦販売業者»).2.2.1

/-- 第二項: 同項第二号の流動負債の合計額（経済産業省令で定めるところにより計算したもの）。 -/
@[provision "20_2/2", term "流動負債の合計額" en "total current liabilities"]
def «流動負債の合計額» (w : «第二十条の二の事実») («許可割賦販売業者» : Ref «民法».«人») : Nat :=
  («第二項の計算» w «許可割賦販売業者»).2.2.2

/-! ## 第一項 -/

/-- 第一項第一号: 経済産業省令で定める率（割賦販売法施行規則が定める。誰についての事実でもないので規則の
引数とする。）。 -/
@[provision "20_2/1/1", term "経済産業省令で定める率" en "ratio of revenue to expenses specified by ministerial order" status "delegated"]
def «第一号の率» («収益の額の費用の額に対する比率について経済産業省令で定める率» : Rat) : Rat :=
  «収益の額の費用の額に対する比率について経済産業省令で定める率»

/-- 第一項第二号: 経済産業省令で定める率（割賦販売法施行規則が定める。規則の引数とする。）。 -/
@[provision "20_2/1/2", term "経済産業省令で定める率" en "ratio of current assets to current liabilities specified by ministerial order" status "delegated"]
def «第二号の率» («流動資産の合計額の流動負債の合計額に対する比率について経済産業省令で定める率» : Rat) : Rat :=
  «流動資産の合計額の流動負債の合計額に対する比率について経済産業省令で定める率»

/-- 第一項第一号: 一事業年度の収益の額の費用の額に対する比率が経済産業省令で定める率を下つた場合
（収益の額 < 率 × 費用の額）。 -/
@[provision "20_2/1/1", term "一事業年度の収益の額の費用の額に対する比率が経済産業省令で定める率を下つた場合"
    en "where the ratio of revenue to expenses for a business year falls below the rate specified by ministerial order"]
def «第一項第一号» («収益の額の費用の額に対する比率について経済産業省令で定める率» : Rat)
    (w : «第二十条の二の事実») («許可割賦販売業者» : Ref «民法».«人») : Prop :=
  ((«収益の額» w «許可割賦販売業者» : Nat) : Rat) <
    «第一号の率» «収益の額の費用の額に対する比率について経済産業省令で定める率» *
      ((«費用の額» w «許可割賦販売業者» : Nat) : Rat)

instance (r : Rat) (w : «第二十条の二の事実») (p : Ref «民法».«人») : Decidable («第一項第一号» r w p) := by
  unfold «第一項第一号»; infer_instance

/-- 第一項第二号: 流動資産の合計額の流動負債の合計額に対する比率が経済産業省令で定める率を下つた場合
（流動資産の合計額 < 率 × 流動負債の合計額）。 -/
@[provision "20_2/1/2", term "流動資産の合計額の流動負債の合計額に対する比率が経済産業省令で定める率を下つた場合"
    en "where the ratio of total current assets to total current liabilities falls below the rate specified by ministerial order"]
def «第一項第二号» («流動資産の合計額の流動負債の合計額に対する比率について経済産業省令で定める率» : Rat)
    (w : «第二十条の二の事実») («許可割賦販売業者» : Ref «民法».«人») : Prop :=
  ((«流動資産の合計額» w «許可割賦販売業者» : Nat) : Rat) <
    «第二号の率» «流動資産の合計額の流動負債の合計額に対する比率について経済産業省令で定める率» *
      ((«流動負債の合計額» w «許可割賦販売業者» : Nat) : Rat)

instance (r : Rat) (w : «第二十条の二の事実») (p : Ref «民法».«人») : Decidable («第一項第二号» r w p) := by
  unfold «第一項第二号»; infer_instance

/-- 第一項第三号のうち財産の状況についての場合: 購入者の利益を保護するため財産の状況につき是正を加えることが
必要な場合として経済産業省令で定める場合（割賦販売法施行規則が定める。その命令についての第二十三条の事実。）。 -/
@[provision "20_2/1/3", term "財産の状況" "につき是正を加えることが必要な場合として経済産業省令で定める場合" en "cases specified by ministerial order where correction of the financial condition is necessary" status "delegated"]
def «財産の状況が第一項第三号に該当する» (w : «第二十条の二の事実») («命令» : Ref «第二十三条».«第二十条の二第一項の命令») :
    Prop :=
  w.«第二十条の二_財産の状況につき是正を加えることが必要な場合として経済産業省令で定める場合に該当する» «命令» = true

instance (w : «第二十条の二の事実») (o : Ref «第二十三条».«第二十条の二第一項の命令») :
    Decidable («財産の状況が第一項第三号に該当する» w o) := by
  unfold «財産の状況が第一項第三号に該当する»; infer_instance

/-- 第一項第三号のうち業務の運営についての場合: 購入者の利益を保護するため前払式割賦販売に係る業務の運営に
つき是正を加えることが必要な場合として経済産業省令で定める場合（割賦販売法施行規則が定める。）。第三項・
第四項もこれによる。 -/
@[provision "20_2/1/3", term "前払式割賦販売に係る業務の運営"
    en "the operation of the prepaid installment sale business (in a case specified by ministerial order where its correction is necessary)"
    status "delegated"]
def «業務の運営が第一項第三号に該当する» (w : «第二十条の二の事実») («命令» : Ref «第二十三条».«第二十条の二第一項の命令») :
    Prop :=
  w.«第二十三条_業務の運営につき是正を加えることが必要な場合として経済産業省令で定める場合に該当する» «命令» = true

instance (w : «第二十条の二の事実») (o : Ref «第二十三条».«第二十条の二第一項の命令») :
    Decidable («業務の運営が第一項第三号に該当する» w o) := by
  unfold «業務の運営が第一項第三号に該当する»; infer_instance

/-- 第一項第三号: 前二号に掲げる場合のほか、購入者の利益を保護するため財産の状況又は前払式割賦販売に
係る業務の運営につき是正を加えることが必要な場合として経済産業省令で定める場合。 -/
@[provision "20_2/1/3", term "前二号に掲げる場合のほか、購入者の利益を保護するため財産の状況又は前払式割賦販売に係る業務の運営につき是正を加えることが必要な場合として経済産業省令で定める場合"
    en "besides the cases in the preceding two items, cases specified by ministerial order where correction of the financial condition or the operation of the prepaid installment sale business is necessary to protect the interests of purchasers"]
def «第一項第三号» (w : «第二十条の二の事実») («命令» : Ref «第二十三条».«第二十条の二第一項の命令») : Prop :=
  «財産の状況が第一項第三号に該当する» w «命令» ∨ «業務の運営が第一項第三号に該当する» w «命令»

instance (w : «第二十条の二の事実») (o : Ref «第二十三条».«第二十条の二第一項の命令») :
    Decidable («第一項第三号» w o) := by
  unfold «第一項第三号»; infer_instance

/-- 第一項: 購入者の利益を保護するため必要かつ適当であると認めるとき（判断を要する事項）。 -/
@[provision "20_2/1", term "購入者の利益を保護するため必要かつ適当であると認めるとき" actor "経済産業大臣"
    en "when deemed necessary and appropriate for protecting purchasers" status "open"]
def «第一項_必要かつ適当であると認める» (w : «第二十条の二の事実»)
    («命令» : Ref «第二十三条».«第二十条の二第一項の命令») : Prop :=
  w.«第二十条の二_購入者の利益を保護するため必要かつ適当であると認める» «命令» = true

instance (w : «第二十条の二の事実») (o : Ref «第二十三条».«第二十条の二第一項の命令») :
    Decidable («第一項_必要かつ適当であると認める» w o) := by
  unfold «第一項_必要かつ適当であると認める»; infer_instance

/-- 第一項: 経済産業大臣は、許可割賦販売業者の財産の状況又は前払式割賦販売に係る業務の運営が次の各号の
いずれかに該当する場合において、購入者の利益を保護するため必要かつ適当であると認めるときは、その必要の
限度において、当該許可割賦販売業者に対し、財産の状況又は前払式割賦販売に係る業務の運営を改善するため
必要な措置をとるべきことを命ずることができる（その命令は当該許可割賦販売業者が受けるもの。）。 -/
@[provision "20_2/1", term "経済産業大臣は、許可割賦販売業者の財産の状況又は前払式割賦販売に係る業務の運営が次の各号のいずれかに該当する場合において、購入者の利益を保護するため必要かつ適当であると認めるときは、その必要の限度において、当該許可割賦販売業者に対し、財産の状況又は前払式割賦販売に係る業務の運営を改善するため必要な措置をとるべきことを命ずることができる"
    en "where the financial condition or the operation of the prepaid installment sale business of a licensed installment seller falls under any of the following items and the Minister of Economy, Trade and Industry deems it necessary and appropriate to protect purchasers, the Minister may, to the extent necessary, order it to take measures necessary to improve them"]
def «第一項の命令をすることができる» («収益の額の費用の額に対する比率について経済産業省令で定める率» : Rat)
    («流動資産の合計額の流動負債の合計額に対する比率について経済産業省令で定める率» : Rat)
    (w : «第二十条の二の事実») («許可割賦販売業者» : Ref «民法».«人»)
    («命令» : Ref «第二十三条».«第二十条の二第一項の命令») : Prop :=
  «割賦販売法».«許可割賦販売業者» w.«to前払式割賦販売の事実» «許可割賦販売業者» ∧
  «命令» ∈ w.«第二十三条_受けた第二十条の二第一項の命令» «許可割賦販売業者» ∧
  («第一項第一号» «収益の額の費用の額に対する比率について経済産業省令で定める率» w «許可割賦販売業者» ∨
    «第一項第二号» «流動資産の合計額の流動負債の合計額に対する比率について経済産業省令で定める率» w
      «許可割賦販売業者» ∨
    «第一項第三号» w «命令») ∧
  «第一項_必要かつ適当であると認める» w «命令»

instance (r s : Rat) (w : «第二十条の二の事実») (p : Ref «民法».«人») (o : Ref «第二十三条».«第二十条の二第一項の命令») :
    Decidable («第一項の命令をすることができる» r s w p o) := by
  unfold «第一項の命令をすることができる»; infer_instance

/-! ## 第三項・第四項 -/

/-- 第三項: 経済産業大臣は、許可割賦販売業者の前払式割賦販売に係る業務の運営が第一項第三号に該当する
場合において、同項の規定による命令をしようとするときは、あらかじめ、内閣総理大臣に協議しなければなら
ない（改善命令の権限を第四十八条により行使する行政機関が、内閣総理大臣に対して、命令の日に先立つて）。 -/
@[provision "20_2/3", term "経済産業大臣は、許可割賦販売業者の前払式割賦販売に係る業務の運営が第一項第三号に該当する場合において、同項の規定による命令をしようとするときは、あらかじめ、内閣総理大臣に協議しなければならない"
    en "where the operation of the prepaid installment sale business of a licensed installment seller falls under paragraph (1)(iii), the Minister of Economy, Trade and Industry must consult the Prime Minister in advance before issuing the order under that paragraph"]
def «第三項の義務» (w : «第二十条の二の事実») («許可割賦販売業者» : Ref «民法».«人»)
    («命令» : Ref «第二十三条».«第二十条の二第一項の命令») : Option (Duty «民法».«人» «国家行政組織法».«行政機関») :=
  if «割賦販売法».«許可割賦販売業者» w.«to前払式割賦販売の事実» «許可割賦販売業者» ∧
      «命令» ∈ w.«第二十三条_受けた第二十条の二第一項の命令» «許可割賦販売業者» ∧
      «業務の運営が第一項第三号に該当する» w «命令» then
    (w.«第二十条の二_命令の日» «命令»).map fun d =>
      { obligor := .organ («第四十八条_行使者» w.«to第四十八条の権限の事実» «第二十条の二第一項の命令の権限»
          «許可割賦販売業者»)
        owedTo := .organ «内閣法».«内閣総理大臣»
        deadline := .inAdvanceOf d }
  else none

/-- 第三項の義務が生じたときは、命令の日以前に協議した。 -/
@[provision "20_2/3", term "あらかじめ、内閣総理大臣に協議" en "consult the Prime Minister in advance"]
def «第三項の義務を履行した» (w : «第二十条の二の事実») («許可割賦販売業者» : Ref «民法».«人»)
    («命令» : Ref «第二十三条».«第二十条の二第一項の命令») : Prop :=
  ∀ d ∈ («第三項の義務» w «許可割賦販売業者» «命令»).toList,
    ∃ f ∈ (w.«第二十条の二_内閣総理大臣に協議した日» «命令»).toList, d.deadline.metBy f false = true

instance (w : «第二十条の二の事実») (p : Ref «民法».«人») (o : Ref «第二十三条».«第二十条の二第一項の命令») :
    Decidable («第三項の義務を履行した» w p o) := by
  unfold «第三項の義務を履行した»; infer_instance

/-- 第四項: 購入者の利益を保護するため必要があると認めるとき（判断を要する事項）。 -/
@[provision "20_2/4", term "購入者の利益を保護するため必要があると認める" actor "内閣総理大臣" en "deems it necessary for protecting the interests of purchasers" status "open"]
def «第四項_必要があると認める» (w : «第二十条の二の事実») («命令» : Ref «第二十三条».«第二十条の二第一項の命令») :
    Prop :=
  w.«第二十条の二_内閣総理大臣が購入者の利益を保護するため必要があると認める» «命令» = true

instance (w : «第二十条の二の事実») (o : Ref «第二十三条».«第二十条の二第一項の命令») :
    Decidable («第四項_必要があると認める» w o) := by
  unfold «第四項_必要があると認める»; infer_instance

/-- 第四項: 内閣総理大臣は、許可割賦販売業者の前払式割賦販売に係る業務の運営が第一項第三号に該当する
場合において、購入者の利益を保護するため必要があると認めるときは、経済産業大臣に対し、同項の規定による
命令に関し、必要な意見を述べることができる。 -/
@[provision "20_2/4", term "内閣総理大臣は、許可割賦販売業者の前払式割賦販売に係る業務の運営が第一項第三号に該当する場合において、購入者の利益を保護するため必要があると認めるときは、経済産業大臣に対し、同項の規定による命令に関し、必要な意見を述べることができる"
    en "where the operation of the prepaid installment sale business of a licensed installment seller falls under paragraph (1)(iii) and the Prime Minister deems it necessary to protect purchasers, the Prime Minister may state necessary opinions to the Minister of Economy, Trade and Industry on the order under that paragraph"]
def «第四項_意見を述べることができる» (w : «第二十条の二の事実») («許可割賦販売業者» : Ref «民法».«人»)
    («命令» : Ref «第二十三条».«第二十条の二第一項の命令») : Prop :=
  «割賦販売法».«許可割賦販売業者» w.«to前払式割賦販売の事実» «許可割賦販売業者» ∧
  «命令» ∈ w.«第二十三条_受けた第二十条の二第一項の命令» «許可割賦販売業者» ∧
  «業務の運営が第一項第三号に該当する» w «命令» ∧ «第四項_必要があると認める» w «命令»

instance (w : «第二十条の二の事実») (p : Ref «民法».«人») (o : Ref «第二十三条».«第二十条の二第一項の命令») :
    Decidable («第四項_意見を述べることができる» w p o) := by
  unfold «第四項_意見を述べることができる»; infer_instance

end «第二十条の二»

end «割賦販売法»
