import Horei
import Law.L129AC0000000089.Persons

/-! # 銀行法施行規則 第十四条の十一の十三（特定投資家として取り扱うよう申し出ることができる営業者等）

法第十三条の四において準用する金融商品取引法第三十四条の四第一項第一号の二つの委任事項を符号化する。
第一項は、匿名組合契約を締結した営業者である個人のうち申出をすることができる者から除かれる者（全ての
匿名組合員の同意を得ていない、又は出資の合計額が三億円未満）、第二項は、これに類する個人（民法上の組合の
業務執行組合員、有限責任事業組合の業務執行に関与し自ら執行する組合員で、他の全ての組合員の同意を得、出資の
合計額が三億円以上の者）である。

* 個人であるかは民法の `«民法».«個人»` による。
* 商法第五百三十五条の匿名組合契約、民法第六百六十七条第一項の組合契約、有限責任事業組合契約に関する法律
  第三条第一項の有限責任事業組合契約は未符号化の他の法律の定義であり、契約ごとの入力（各契約であるか）を
  読む外部の定義（PLACEHOLDER）とする。
* 法第十三条の四（金融商品取引法第三十四条の四の準用）は未符号化であり、本条は委任された二つの範囲だけを
  定める。「申出」は同条第一項の申出である。第一項の「内閣府令で定めるもの」は、同号の「匿名組合契約を
  締結した営業者である個人」から除かれるものなので、第一項の定義はその個人であること（個人であり、営業者
  として締結した匿名組合契約がある）を本文に含む。
* 第一項第二号の「その締結した…匿名組合契約に基づく出資の合計額」は、当該個人が営業者として締結した全ての
  匿名組合契約に基づく出資の合計額とする。第一号は、そのいずれかの契約について全ての匿名組合員の同意を
  得ていないことをいう。

関係による符号化（`Horei.Relation`）:
* 一の組合契約その他これに類する契約は実体（`«組合契約等の契約»`）であり、それがどの法律の契約であるかと
  出資の合計額はその契約の事実である。第一条の三（組合を成立させた契約）もこれを用いる。
* 申出をする者は `Ref «民法».«人»` であり、その者が締結した契約（`«締結した契約»`）、その者がその契約の営業者
  又は業務執行組合員であるか、申出についてその契約の全ての匿名組合員（又は他の全ての組合員）の同意を得て
  いるかは、その者とその契約の間の事実として問う。同じ契約について、ある者は営業者、ほかの者は匿名組合員で
  ありうる。 -/

open Horei

namespace «銀行法施行規則»

instrument "357M50000040010" "357M50000040010_20260930_508M60000002086" "府省令" "銀行法施行規則"

/-! ## 契約 -/

/-- 一の組合契約その他これに類する契約。 -/
@[provision "14_11_13/1/2", term "契約" en "contract", entity]
structure «組合契約等の契約» where
  deriving Repr, DecidableEq

/-! ## 事実 -/

/-- 第十四条の十一の十三の判断に必要な、申出をする者とその締結した契約に関する事実。 -/
@[provision "14_11_13", situation]
structure «第十四条の十一の十三の事実» extends «民法».«人の事実» where
  /-- その契約が商法第五百三十五条に規定する匿名組合契約であるか（同法の定義による。）。 -/
  «匿名組合契約である» : Ref «組合契約等の契約» → Bool
  /-- その契約が民法第六百六十七条第一項に規定する組合契約であるか（同法の定義による。）。 -/
  «民法第六百六十七条第一項に規定する組合契約である» : Ref «組合契約等の契約» → Bool
  /-- その契約が有限責任事業組合契約に関する法律第三条第一項に規定する有限責任事業組合契約であるか（同法の
  定義による。）。 -/
  «有限責任事業組合契約である» : Ref «組合契約等の契約» → Bool
  /-- その者が締結した組合契約その他これに類する契約（挙げたものがすべてである。）。 -/
  «締結した契約» : Ref «民法».«人» → List (Ref «組合契約等の契約»)
  /-- 第一項: 匿名組合契約にあつては、その者がその契約の営業者であるか。 -/
  «匿名組合契約の営業者である» : («締結した者» : Ref «民法».«人») → («契約» : Ref «組合契約等の契約») → Bool
  /-- 第二項第一号: 民法上の組合契約にあつては、その者が組合の業務の執行を委任された組合員であるか。 -/
  «組合の業務の執行を委任された組合員である» :
    («締結した者» : Ref «民法».«人») → («契約» : Ref «組合契約等の契約») → Bool
  /-- 第二項第二号: 有限責任事業組合契約にあつては、その者が組合の重要な業務の執行の決定に関与し、かつ、
  当該業務を自ら執行する組合員であるか。 -/
  «組合の重要な業務の執行の決定に関与し当該業務を自ら執行する組合員である» :
    («締結した者» : Ref «民法».«人») → («契約» : Ref «組合契約等の契約») → Bool
  /-- 第一項第一号: 申出（法第十三条の四において準用する金融商品取引法第三十四条の四第一項）を行うことに
  ついて、その者がその匿名組合契約の全ての匿名組合員の同意を得ているか。 -/
  «全ての匿名組合員の同意を得ている» :
    («申出をする者» : Ref «民法».«人») → («契約» : Ref «組合契約等の契約») → Bool
  /-- 第二項各号イ: 申出を行うことについて、その者がその組合契約（有限責任事業組合契約）の他の全ての組合員の
  同意を得ているか。 -/
  «他の全ての組合員の同意を得ている» :
    («申出をする者» : Ref «民法».«人») → («契約» : Ref «組合契約等の契約») → Bool
  /-- 第一項第二号・第二項各号ロ: その契約に基づく出資の合計額（円）。 -/
  «契約に基づく出資の合計額» : Ref «組合契約等の契約» → Nat
attribute [provision "14_11_13/1/2", term "商法（明治三十二年法律第四十八号）第五百三十五条に規定する匿名組合契約" en "silent partnership agreement provided for in Article 535 of the Commercial Code (Act No. 48 of 1899)"] «銀行法施行規則».«第十四条の十一の十三の事実».«匿名組合契約である»
attribute [provision "14_11_13/2/1", term "民法第六百六十七条第一項に規定する組合契約" en "partnership agreement provided for in Article 667(1) of the Civil Code"] «銀行法施行規則».«第十四条の十一の十三の事実».«民法第六百六十七条第一項に規定する組合契約である»
attribute [provision "14_11_13/2/2", term "有限責任事業組合契約に関する法律（平成十七年法律第四十号）第三条第一項に規定する有限責任事業組合契約" en "limited liability partnership agreement provided for in Article 3(1) of the Act on Limited Liability Partnership Agreements (Act No. 40 of 2005)"] «銀行法施行規則».«第十四条の十一の十三の事実».«有限責任事業組合契約である»
attribute [provision "14_11_13/1/2", term "その締結した" en "concluded by that person"] «銀行法施行規則».«第十四条の十一の十三の事実».«締結した契約»
attribute [provision "14_11_13/1/2", term "その締結した商法（明治三十二年法律第四十八号）第五百三十五条に規定する匿名組合契約" en "silent partnership agreement under Article 535 of the Commercial Code concluded by that person (as operator)"] «銀行法施行規則».«第十四条の十一の十三の事実».«匿名組合契約の営業者である»
attribute [provision "14_11_13/2/1", term "組合の業務の執行を委任された組合員である" en "is a partner entrusted with the execution of the partnership's business"] «銀行法施行規則».«第十四条の十一の十三の事実».«組合の業務の執行を委任された組合員である»
attribute [provision "14_11_13/2/2", term "組合の重要な業務の執行の決定に関与し、かつ、当該業務を自ら執行する組合員である" en "is a partner who participates in decisions on the execution of important partnership business and executes that business personally"] «銀行法施行規則».«第十四条の十一の十三の事実».«組合の重要な業務の執行の決定に関与し当該業務を自ら執行する組合員である»
attribute [provision "14_11_13/1/1", term "申出を行うことについて全ての匿名組合員の同意を得てい" en "has obtained the consent of all silent partners to making the request"] «銀行法施行規則».«第十四条の十一の十三の事実».«全ての匿名組合員の同意を得ている»
attribute [provision "14_11_13/2/1/1", term "申出を行うことについて他の全ての組合員の同意を得ている" en "has obtained the consent of all other partners to making the request"] «銀行法施行規則».«第十四条の十一の十三の事実».«他の全ての組合員の同意を得ている»
attribute [provision "14_11_13/2/1/2", term "当該組合契約に基づく出資の合計額" en "total amount of contributions under the partnership agreement"] «銀行法施行規則».«第十四条の十一の十三の事実».«契約に基づく出資の合計額»

/-! ## 契約の種類（他の法律の定義） -/

-- PLACEHOLDER 132AC0000000048:535 «商法第五百三十五条の匿名組合契約»
/-- 商法第五百三十五条に規定する匿名組合契約（同法が符号化されるまでは契約ごとの入力とする。）。 -/
@[provision "14_11_13/1/2", term "商法（明治三十二年法律第四十八号）第五百三十五条に規定する匿名組合契約"
    en "silent partnership agreement provided for in Article 535 of the Commercial Code (Act No. 48 of 1899)" status "external"]
def «商法第五百三十五条の匿名組合契約» (w : «第十四条の十一の十三の事実») (c : Ref «組合契約等の契約») : Prop :=
  w.«匿名組合契約である» c = true

instance (w : «第十四条の十一の十三の事実») (c : Ref «組合契約等の契約») :
    Decidable («商法第五百三十五条の匿名組合契約» w c) := by
  unfold «商法第五百三十五条の匿名組合契約»; infer_instance

-- PLACEHOLDER 129AC0000000089:667/1 «民法第六百六十七条第一項の組合契約»
/-- 民法第六百六十七条第一項に規定する組合契約（同条が符号化されるまでは契約ごとの入力とする。）。 -/
@[provision "14_11_13/2/1", term "民法第六百六十七条第一項に規定する組合契約"
    en "partnership agreement provided for in Article 667(1) of the Civil Code" status "external"]
def «民法第六百六十七条第一項の組合契約» (w : «第十四条の十一の十三の事実») (c : Ref «組合契約等の契約») : Prop :=
  w.«民法第六百六十七条第一項に規定する組合契約である» c = true

instance (w : «第十四条の十一の十三の事実») (c : Ref «組合契約等の契約») :
    Decidable («民法第六百六十七条第一項の組合契約» w c) := by
  unfold «民法第六百六十七条第一項の組合契約»; infer_instance

-- PLACEHOLDER 417AC0000000040:3/1 «有限責任事業組合契約に関する法律第三条第一項の有限責任事業組合契約»
/-- 有限責任事業組合契約に関する法律第三条第一項に規定する有限責任事業組合契約（同法が符号化されるまでは
契約ごとの入力とする。）。 -/
@[provision "14_11_13/2/2", term "有限責任事業組合契約に関する法律（平成十七年法律第四十号）第三条第一項に規定する有限責任事業組合契約"
    en "limited liability partnership agreement provided for in Article 3(1) of the Act on Limited Liability Partnership Agreements (Act No. 40 of 2005)"
    status "external"]
def «有限責任事業組合契約に関する法律第三条第一項の有限責任事業組合契約» (w : «第十四条の十一の十三の事実»)
    (c : Ref «組合契約等の契約») : Prop :=
  w.«有限責任事業組合契約である» c = true

instance (w : «第十四条の十一の十三の事実») (c : Ref «組合契約等の契約») :
    Decidable («有限責任事業組合契約に関する法律第三条第一項の有限責任事業組合契約» w c) := by
  unfold «有限責任事業組合契約に関する法律第三条第一項の有限責任事業組合契約»; infer_instance

/-- 第一項第二号・第二項各号ロ: 三億円。 -/
@[provision "14_11_13/1/2", term "三億円" en "300 million yen"]
def «第十四条の十一の十三_三億円» : Nat := 300000000

/-! ## 第一項 -/

/-- 第一項第二号: 契約 c が、その者が（営業者として）締結した商法第五百三十五条に規定する匿名組合契約である。 -/
@[provision "14_11_13/1/2", term "その締結した商法（明治三十二年法律第四十八号）第五百三十五条に規定する匿名組合契約"
    en "silent partnership agreement under Article 535 of the Commercial Code concluded by that person (as operator)"]
def «第十四条の十一の十三_営業者として締結した匿名組合契約» (w : «第十四条の十一の十三の事実»)
    («営業者等» : Ref «民法».«人») (c : Ref «組合契約等の契約») : Prop :=
  «商法第五百三十五条の匿名組合契約» w c ∧
  w.«匿名組合契約の営業者である» «営業者等» c = true

instance (w : «第十四条の十一の十三の事実») (p : Ref «民法».«人») (c : Ref «組合契約等の契約») :
    Decidable («第十四条の十一の十三_営業者として締結した匿名組合契約» w p c) := by
  unfold «第十四条の十一の十三_営業者として締結した匿名組合契約»; infer_instance

/-- 第一項第一号: 申出を行うことについて全ての匿名組合員の同意を得ていないこと（営業者として締結した匿名
組合契約のいずれかについて同意を得ていない。）。 -/
@[provision "14_11_13/1/1", term "法第十三条の四において準用する金融商品取引法第三十四条の四第一項の規定による申出を行うことについて全ての匿名組合員の同意を得ていないこと"
    en "not having obtained the consent of all silent partners to making the request under FIEA Article 34-4(1) as applied by Article 13-4 of the Act"]
def «第十四条の十一の十三第一項第一号» (w : «第十四条の十一の十三の事実») («営業者等» : Ref «民法».«人») : Prop :=
  ∃ c ∈ w.«締結した契約» «営業者等»,
    «第十四条の十一の十三_営業者として締結した匿名組合契約» w «営業者等» c ∧
    w.«全ての匿名組合員の同意を得ている» «営業者等» c = false

instance (w : «第十四条の十一の十三の事実») (p : Ref «民法».«人») :
    Decidable («第十四条の十一の十三第一項第一号» w p) := by
  unfold «第十四条の十一の十三第一項第一号»; infer_instance

/-- 第一項第二号: その締結した匿名組合契約に基づく出資の合計額（円）。 -/
@[provision "14_11_13/1/2", term "その締結した商法（明治三十二年法律第四十八号）第五百三十五条に規定する匿名組合契約に基づく出資の合計額"
    en "total amount of contributions under the silent partnership agreements concluded by that person"]
def «第十四条の十一の十三_匿名組合契約に基づく出資の合計額» (w : «第十四条の十一の十三の事実»)
    («営業者等» : Ref «民法».«人») : Nat :=
  (((w.«締結した契約» «営業者等»).filter fun c =>
      decide («第十四条の十一の十三_営業者として締結した匿名組合契約» w «営業者等» c)).map fun c =>
    w.«契約に基づく出資の合計額» c).sum

/-- 第一項第二号: その締結した匿名組合契約に基づく出資の合計額が三億円未満であること。 -/
@[provision "14_11_13/1/2", term "その締結した商法（明治三十二年法律第四十八号）第五百三十五条に規定する匿名組合契約に基づく出資の合計額が三億円未満であること"
    en "the total amount of contributions under the silent partnership agreements concluded by that person is less than 300 million yen"]
def «第十四条の十一の十三第一項第二号» (w : «第十四条の十一の十三の事実») («営業者等» : Ref «民法».«人») : Prop :=
  «第十四条の十一の十三_匿名組合契約に基づく出資の合計額» w «営業者等» < «第十四条の十一の十三_三億円»

instance (w : «第十四条の十一の十三の事実») (p : Ref «民法».«人») :
    Decidable («第十四条の十一の十三第一項第二号» w p) := by
  unfold «第十四条の十一の十三第一項第二号»; infer_instance

/-- 第一項: 法第十三条の四において準用する金融商品取引法第三十四条の四第一項第一号に規定する内閣府令で定める
もの（匿名組合契約を締結した営業者である個人から除かれるもの）は、次に掲げる要件のいずれかに該当するもの
とする。 -/
@[provision "14_11_13/1", term "法第十三条の四において準用する金融商品取引法第三十四条の四第一項第一号に規定する内閣府令で定めるものは、次に掲げる要件のいずれかに該当するものとする"
    en "those specified by Cabinet Office Ordinance under FIEA Article 34-4(1)(i) as applied by Article 13-4 of the Act are those meeting any of the following requirements"]
def «第十四条の十一の十三第一項_除かれる営業者» (w : «第十四条の十一の十三の事実») («営業者等» : Ref «民法».«人») :
    Prop :=
  «民法».«個人» (w.«人としての事実» «営業者等») ∧
  (∃ c ∈ w.«締結した契約» «営業者等», «第十四条の十一の十三_営業者として締結した匿名組合契約» w «営業者等» c) ∧
  («第十四条の十一の十三第一項第一号» w «営業者等» ∨ «第十四条の十一の十三第一項第二号» w «営業者等»)

instance (w : «第十四条の十一の十三の事実») (p : Ref «民法».«人») :
    Decidable («第十四条の十一の十三第一項_除かれる営業者» w p) := by
  unfold «第十四条の十一の十三第一項_除かれる営業者»; infer_instance

/-! ## 第二項 -/

/-- 第二項第一号イ: 申出を行うことについて他の全ての組合員の同意を得ていること。 -/
@[provision "14_11_13/2/1/1", term "法第十三条の四において準用する金融商品取引法第三十四条の四第一項の規定による申出を行うことについて他の全ての組合員の同意を得ていること"
    en "having obtained the consent of all other partners to making the request under FIEA Article 34-4(1) as applied by Article 13-4 of the Act"]
def «第十四条の十一の十三第二項第一号イ» (w : «第十四条の十一の十三の事実») («営業者等» : Ref «民法».«人»)
    (c : Ref «組合契約等の契約») : Prop :=
  w.«他の全ての組合員の同意を得ている» «営業者等» c = true

instance (w : «第十四条の十一の十三の事実») (p : Ref «民法».«人») (c : Ref «組合契約等の契約») :
    Decidable («第十四条の十一の十三第二項第一号イ» w p c) := by
  unfold «第十四条の十一の十三第二項第一号イ»; infer_instance

/-- 第二項第一号ロ: 当該組合契約に基づく出資の合計額が三億円以上であること。 -/
@[provision "14_11_13/2/1/2", term "当該組合契約に基づく出資の合計額が三億円以上であること"
    en "the total amount of contributions under the partnership agreement is 300 million yen or more"]
def «第十四条の十一の十三第二項第一号ロ» (w : «第十四条の十一の十三の事実») (c : Ref «組合契約等の契約») : Prop :=
  «第十四条の十一の十三_三億円» ≤ w.«契約に基づく出資の合計額» c

instance (w : «第十四条の十一の十三の事実») (c : Ref «組合契約等の契約») :
    Decidable («第十四条の十一の十三第二項第一号ロ» w c) := by
  unfold «第十四条の十一の十三第二項第一号ロ»; infer_instance

/-- 第二項第一号: 民法第六百六十七条第一項に規定する組合契約を締結して組合の業務の執行を委任された組合員で
ある個人（イ及びロの要件の全てに該当する者に限る。）。 -/
@[provision "14_11_13/2/1", term "民法第六百六十七条第一項に規定する組合契約を締結して組合の業務の執行を委任された組合員である個人（次に掲げる要件の全てに該当する者に限る。）"
    en "an individual who has concluded a partnership agreement under Article 667(1) of the Civil Code and is a partner entrusted with the execution of the partnership's business (limited to one meeting all of the following requirements)"]
def «第十四条の十一の十三第二項第一号» (w : «第十四条の十一の十三の事実») («営業者等» : Ref «民法».«人») : Prop :=
  «民法».«個人» (w.«人としての事実» «営業者等») ∧
  ∃ c ∈ w.«締結した契約» «営業者等»,
    «民法第六百六十七条第一項の組合契約» w c ∧
    w.«組合の業務の執行を委任された組合員である» «営業者等» c = true ∧
    «第十四条の十一の十三第二項第一号イ» w «営業者等» c ∧ «第十四条の十一の十三第二項第一号ロ» w c

instance (w : «第十四条の十一の十三の事実») (p : Ref «民法».«人») :
    Decidable («第十四条の十一の十三第二項第一号» w p) := by
  unfold «第十四条の十一の十三第二項第一号»; infer_instance

/-- 第二項第二号イ: 申出を行うことについて他の全ての組合員の同意を得ていること。 -/
@[provision "14_11_13/2/2/1", term "法第十三条の四において準用する金融商品取引法第三十四条の四第一項の規定による申出を行うことについて他の全ての組合員の同意を得ていること"
    en "having obtained the consent of all other partners to making the request under FIEA Article 34-4(1) as applied by Article 13-4 of the Act"]
def «第十四条の十一の十三第二項第二号イ» (w : «第十四条の十一の十三の事実») («営業者等» : Ref «民法».«人»)
    (c : Ref «組合契約等の契約») : Prop :=
  w.«他の全ての組合員の同意を得ている» «営業者等» c = true

instance (w : «第十四条の十一の十三の事実») (p : Ref «民法».«人») (c : Ref «組合契約等の契約») :
    Decidable («第十四条の十一の十三第二項第二号イ» w p c) := by
  unfold «第十四条の十一の十三第二項第二号イ»; infer_instance

/-- 第二項第二号ロ: 当該有限責任事業組合契約に基づく出資の合計額が三億円以上であること。 -/
@[provision "14_11_13/2/2/2", term "当該有限責任事業組合契約に基づく出資の合計額が三億円以上であること"
    en "the total amount of contributions under the limited liability partnership agreement is 300 million yen or more"]
def «第十四条の十一の十三第二項第二号ロ» (w : «第十四条の十一の十三の事実») (c : Ref «組合契約等の契約») : Prop :=
  «第十四条の十一の十三_三億円» ≤ w.«契約に基づく出資の合計額» c

instance (w : «第十四条の十一の十三の事実») (c : Ref «組合契約等の契約») :
    Decidable («第十四条の十一の十三第二項第二号ロ» w c) := by
  unfold «第十四条の十一の十三第二項第二号ロ»; infer_instance

/-- 第二項第二号: 有限責任事業組合契約に関する法律第三条第一項に規定する有限責任事業組合契約を締結して組合の
重要な業務の執行の決定に関与し、かつ、当該業務を自ら執行する組合員である個人（イ及びロの要件の全てに該当
する者に限る。）。 -/
@[provision "14_11_13/2/2", term "有限責任事業組合契約に関する法律（平成十七年法律第四十号）第三条第一項に規定する有限責任事業組合契約を締結して組合の重要な業務の執行の決定に関与し、かつ、当該業務を自ら執行する組合員である個人（次に掲げる要件の全てに該当する者に限る。）"
    en "an individual who has concluded a limited liability partnership agreement and participates in decisions on the execution of important partnership business and executes that business personally (limited to one meeting all of the following requirements)"]
def «第十四条の十一の十三第二項第二号» (w : «第十四条の十一の十三の事実») («営業者等» : Ref «民法».«人») : Prop :=
  «民法».«個人» (w.«人としての事実» «営業者等») ∧
  ∃ c ∈ w.«締結した契約» «営業者等»,
    «有限責任事業組合契約に関する法律第三条第一項の有限責任事業組合契約» w c ∧
    w.«組合の重要な業務の執行の決定に関与し当該業務を自ら執行する組合員である» «営業者等» c = true ∧
    «第十四条の十一の十三第二項第二号イ» w «営業者等» c ∧ «第十四条の十一の十三第二項第二号ロ» w c

instance (w : «第十四条の十一の十三の事実») (p : Ref «民法».«人») :
    Decidable («第十四条の十一の十三第二項第二号» w p) := by
  unfold «第十四条の十一の十三第二項第二号»; infer_instance

/-- 第二項: 法第十三条の四において準用する金融商品取引法第三十四条の四第一項第一号に規定する内閣府令で定める
個人（匿名組合契約を締結した営業者である個人に類するもの）は、次に掲げる者とする。 -/
@[provision "14_11_13/2", term "法第十三条の四において準用する金融商品取引法第三十四条の四第一項第一号に規定する内閣府令で定める個人は、次に掲げる者とする"
    en "the individuals specified by Cabinet Office Ordinance under FIEA Article 34-4(1)(i) as applied by Article 13-4 of the Act are the following persons"]
def «第十四条の十一の十三第二項_内閣府令で定める個人» (w : «第十四条の十一の十三の事実») («営業者等» : Ref «民法».«人») :
    Prop :=
  «第十四条の十一の十三第二項第一号» w «営業者等» ∨ «第十四条の十一の十三第二項第二号» w «営業者等»

instance (w : «第十四条の十一の十三の事実») (p : Ref «民法».«人») :
    Decidable («第十四条の十一の十三第二項_内閣府令で定める個人» w p) := by
  unfold «第十四条の十一の十三第二項_内閣府令で定める個人»; infer_instance

end «銀行法施行規則»
