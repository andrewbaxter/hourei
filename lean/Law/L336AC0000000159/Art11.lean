import Horei
import Law.L129AC0000000089.Persons
import Law.L129AC0000000089.Art141
import Law.L336AC0000000159.Art2
import Law.L336AC0000000159.Art8

/-!
# 割賦販売法 第十一条（前払式割賦販売業の許可） — 前払式割賦販売の定義、無許可営業の禁止とただし書

関係による符号化（`Horei.Relation`）。第二章第二節（前払式割賦販売、第十一条〜第二十九条）が共通に
用いる事実をここで置く。

* `«前払式割賦販売の事実»`（第八条の `«適用除外に係る事実»` を拡張する。）— 前払式割賦販売の契約は
  第二条の取引（`Ref «取引»`）であり、取引についての事実として商品を引き渡す日と、預金のうちから受領
  する方式の場合の受領の時期を問う。人についての事実として、第十一条の許可を受けているかを問う。
  `«前払式割賦販売»`（本条の定義語）は取引についての述語。第二章の各規定はこの状況（又はこれを拡張する
  状況）で、取引について `¬ «第八条の適用除外» w t` で限定する。参照符号化の
  `«前払式割賦販売の契約»`（取引と第八条の事実の組）と `«前払式割賦販売業者»`（`party` の記録）は
  廃し、前者は取引そのもの、後者はその人（`Ref «民法».«人»`）とその人の事実になった。後続の条文
  （第十二条以下）は、その者についての事実をこの状況を拡張して置く。
* `«第十一条の事実»`（`«前払式割賦販売の事実»` を拡張する。）— 本条の判断に必要な事実:
  その者が業として営むか、その者が営む割賦販売の契約（取引のすべて）、前払式割賦販売の方法による
  年間の販売額、指定商品ごとの事実（指定の時期、現に営んでいた者であるか、取引を結了する目的の範囲内
  で営むか）、第十二条第一項の許可の申請（申請書を提出した日、許可又は不許可の処分があつた日）。
* 実体の種類: `«指定商品の種類»`（政令で定める一の指定商品。取引の目的である指定商品がどれであるかは
  取引についての事実 `«取引の指定商品»`）、`«許可の申請»`（第十二条第一項の申請書による一の申請。
  第十二条はこれを使う。）。参照符号化では指定商品ごとの営業を記録の一覧とし、申請を新たな指定の
  記録の欄としていた。申請は人ごとに問い、同じ者の申請は指定商品が複数あつても一度問う。
* 第一号の政令で定める金額は誰についての事実でもないので、規則の引数（`«年間の販売額について政令で
  定める金額»`）とする。

読み方の判断:
* 「指定商品を引き渡すに先立つて購入者から二回以上にわたりその代金の全部又は一部を受領する」は、
  第二条第一項第一号の割賦販売で目的物が指定商品（指定権利・指定役務を除く。）であり、販売業者が
  代金を受領する各回の時期のうち商品を引き渡す日より前のものが二以上あることと読む。受領の時期は
  第二条の支払の条件の各回の時期による。同号括弧書の預金させた後その預金のうちから受領する方式では、
  預金の時期ではなく、販売業者が預金のうちから受領する時期による（その方式の場合に限り問う。）。
* 第一項第二号・第三号は指定商品ごとに判断する。第一号の年間の販売額は営業全体のもの。
* 第二号の「その定められた日から六月間」は定められた日（指定する政令の施行の日）の午前零時から
  始まる期間として初日を算入し（民法第百四十条ただし書）、六月の期間の末日（民法第百四十一条
  `«民法».«期間の末日»`）まで。
  括弧書は「六月間」を延長する（スケルトンの曖昧さの既定の読み方）:
  その期間内に第十二条第一項の申請書を提出した場合は、
  六月の末日と許可又は不許可の処分があつた日（処分の日を含む。）のいずれか遅い日まで（「含む」ので、
  処分が六月の末日より前にあつても期間は短くならない。）。処分がまだないときは期間は終わつていない。
  期間内の申請が複数あるときは、そのすべてについて処分があるまで（最も遅い処分の日まで）とする（参照
  符号化は申請を一つとしていた。）。第三十五条の三の六十一第一項第二号・第三号も同じ文言の期間を
  この定義（`«第二号の期間の末日以前»`。定められた日と、申請ごとの申請書を提出した日・処分の日の組を
  受け取る。）で判断する。
* 第三号の「取引を結了する目的の範囲内で営む」は判断を要する事実（入力）とし、その者が営む当該
  指定商品の前払式割賦販売のすべての契約が第二号の期間の末日までに締結されたものであることを併せて
  要件とする。
* 「年間の販売額が政令で定める金額に満たない」の政令の金額は委任事項（引数）。
* 「業として営む」は事実の入力。第一項の禁止は、許可を受けていない者が前払式割賦販売を業として営み、
  かつ、ただし書のいずれにも当たらないときに違反となる（営む前払式割賦販売の契約のいずれかについて、
  その指定商品についてただし書に当たらない。）。
* 第八条（適用除外）: 第二章の規定は第八条各号の割賦販売に適用されないので、第二章でいう前払式割賦
  販売にはその割賦販売を含まない。「前払式割賦販売を業として営む」かは、業者の営む契約のうち第八条の
  適用除外に当たらない前払式割賦販売について判断する（`«営む前払式割賦販売の契約である»`。第三号の「前払式割賦
  販売の契約」も同じ。）。例えば、営業のために購入する者（第一号）又は本邦外に在る者（第二号）との前払式
  割賦販売のみを営む者は、本条の許可を要しない。定義語 `«前払式割賦販売»` 自体は第八条を含めず、各規定
  の側で限定する。第一号の年間の販売額の入力も、第八条の適用除外に当たるものを除いた額とする。
* 参照符号化の `-- lint: allow duplicate-field 11/1/2`（第三十五条の四の受託事業の指定の申請の日との
  区別）は、同条が移行されていないので削除した。申請書を提出した日はここでは `«許可の申請»` の事実で
  あり、第三十五条の四の申請とは別の実体である。
-/


open Horei

namespace «割賦販売法»

instrument "336AC0000000159" "336AC0000000159_20250601_504AC0000000068" "法律" "割賦販売法"

/-! ## 前払式割賦販売（第二章第二節に共通） -/

/-- 割賦販売の契約が前払式割賦販売であるか、その者が許可を受けているかの判断に必要な事実（取引ごと、
人ごと）。第八条の適用除外に係る事実（取引の事実を含む。）を拡張する。 -/
@[provision "11/1", situation]
structure «前払式割賦販売の事実» extends «適用除外に係る事実» where
  /-- 商品を購入者に引き渡す日（引き渡した日又は引き渡すこととされている日）。 -/
  «商品を引き渡す日» : Ref «取引» → Date
  /-- 第二条第一項第一号括弧書の方式（購入者をして指定する預金の受入れを業とする者に預金させた
  後、その預金のうちから受領する。）による場合に限り問う: 販売業者がその預金のうちから代金の全部
  又は一部を受領する各回の時期。 -/
  «預金のうちから受領する時期» : Ref «取引» → List Date
  /-- その者が第十一条の経済産業大臣の許可を受けているか（現に効力を有する許可）。 -/
  «第十一条の許可を受けている» : Ref «民法».«人» → Bool
attribute [provision "11/1", term "引き渡す" en "deliver"] «割賦販売法».«前払式割賦販売の事実».«商品を引き渡す日»
attribute [provision "11/1", term "代金の全部又は一部を受領" en "receive all or part of the price (out of the deposit)"] «割賦販売法».«前払式割賦販売の事実».«預金のうちから受領する時期»
attribute [provision "11/1", term "経済産業大臣の許可を受けた" en "has obtained the permission of the Minister of Economy, Trade and Industry"] «割賦販売法».«前払式割賦販売の事実».«第十一条の許可を受けている»

namespace «第十一条»

/-- 販売業者が購入者から代金の全部又は一部を受領する各回の時期。販売業者が受領する方式で
時期を定めて支払うときはその各回の時期、預金させた後その預金のうちから受領する方式のときは
預金のうちから受領する各回の時期。その他の方式では販売業者は時期を定めて受領しない。 -/
@[provision "11/1", term "その代金の全部又は一部を受領する" en "receives all or part of the price"]
def «代金を受領する時期» (w : «前払式割賦販売の事実») (t : Ref «取引») : List Date :=
  match w.«代金の支払» t with
  | .«販売業者等が受領する» (.«直接受領する» (.«時期を定めて支払う» ds)) => ds
  | .«販売業者等が受領する» (.«預金させた後その預金のうちから受領する» _) =>
      w.«預金のうちから受領する時期» t
  | _ => []

/-- 第一項: 商品を引き渡すに先立つて購入者から二回以上にわたりその代金の全部又は一部を受領する。 -/
@[provision "11/1", term "引き渡すに先立つて購入者から二回以上にわたりその代金の全部又は一部を受領する" en "receives all or part of the price from the purchaser in two or more instalments before delivering"]
def «引き渡すに先立つて二回以上にわたり受領する» (w : «前払式割賦販売の事実») (t : Ref «取引») :
    Prop :=
  2 ≤ ((«代金を受領する時期» w t).filter (fun d => decide (d < w.«商品を引き渡す日» t))).length

instance (w : «前払式割賦販売の事実») (t : Ref «取引») :
    Decidable («引き渡すに先立つて二回以上にわたり受領する» w t) := by
  unfold «引き渡すに先立つて二回以上にわたり受領する»; infer_instance

/-- 第一項: 目的物が指定商品である（指定権利、指定役務を除く。）。 -/
@[provision "11/1", term "指定商品" context "指定商品を引き渡すに先立つて" en "designated goods"]
def «指定商品を販売する» (m : «目的物») : Prop :=
  match m with
  | .«商品» g => «指定商品» g
  | _ => False

instance (m : «目的物») : Decidable («指定商品を販売する» m) := by
  unfold «指定商品を販売する»; split <;> infer_instance

end «第十一条»

/-- 第一項: 指定商品を引き渡すに先立つて購入者から二回以上にわたりその代金の全部又は一部を受領
する第二条第一項第一号に規定する割賦販売（以下「前払式割賦販売」という。）。取引 `t` について。 -/
@[provision "11/1", term "指定商品を引き渡すに先立つて購入者から二回以上にわたりその代金の全部又は一部を受領する第二条第一項第一号に規定する割賦販売（以下「前払式割賦販売」という。）" en "an instalment sale under Article 2(1)(i) in which all or part of the price of designated goods is received from the purchaser in two or more instalments before delivery (prepaid instalment sale)"]
def «前払式割賦販売» (w : «前払式割賦販売の事実») (t : Ref «取引») : Prop :=
  «割賦販売法».«第一項第一号» w.«to取引の事実» t ∧
  «第十一条».«指定商品を販売する» (w.«取引の目的物» t) ∧
  «第十一条».«引き渡すに先立つて二回以上にわたり受領する» w t

instance (w : «前払式割賦販売の事実») (t : Ref «取引») : Decidable («前払式割賦販売» w t) := by
  unfold «前払式割賦販売»; infer_instance

/-- 第一項: 経済産業大臣の許可（第十一条の許可）を受けた者である。 -/
@[provision "11/1", term "経済産業大臣の許可を受けた者" en "a person who has obtained the permission of the Minister of Economy, Trade and Industry"]
def «第十一条の許可を受けた者» (w : «前払式割賦販売の事実») («許可を受けた者» : Ref «民法».«人») :
    Prop :=
  w.«第十一条の許可を受けている» «許可を受けた者» = true

instance (w : «前払式割賦販売の事実») (p : Ref «民法».«人») :
    Decidable («第十一条の許可を受けた者» w p) := by
  unfold «第十一条の許可を受けた者»; infer_instance

/-! ## 第十一条 -/

namespace «第十一条»

/-- 政令で定める一の指定商品（商品の種類）。第二号・第三号は指定商品ごとに判断する。 -/
@[provision "11/1/2", term "指定商品" context "指定商品が新たに定められた" en "designated goods", entity]
structure «指定商品の種類» where
  deriving Repr, DecidableEq

/-- 第十二条第一項の申請書による、第十一条の許可の一の申請。 -/
@[provision "11/1/2", term "申請" context "その申請につき" en "application", entity]
structure «許可の申請» where
  deriving Repr, DecidableEq

/-- 第十一条の判断に必要な、前払式割賦販売を営む者とその営業に関する事実（人ごと、取引ごと、指定商品
ごと、人と指定商品の間、申請ごと）。 -/
@[provision "11/1", situation]
structure «第十一条の事実» extends «前払式割賦販売の事実» where
  /-- その者が割賦販売を業として営むか。 -/
  «業として営む» : Ref «民法».«人» → Bool
  /-- その者が販売業者として営む割賦販売の契約（すべて）。 -/
  «営む割賦販売の契約» : Ref «民法».«人» → List (Ref «取引»)
  /-- 第二号・第三号: 取引の目的である指定商品（目的物が指定商品であるときに限り問う。）。 -/
  «取引の指定商品» : Ref «取引» → Ref «指定商品の種類»
  /-- 第二号: その指定商品が新たに定められたものであるときは、その定められた日（新たに定められたもので
  ないときは none）。 -/
  «当該商品の指定の時期» : Ref «指定商品の種類» → Option Date
  /-- 第二号: その者が、その指定商品が定められた日に、現に当該指定商品を前払式割賦販売の方法により
  販売することを業として営んでいた者であるか。 -/
  «現に前払式割賦販売の方法により販売することを業として営んでいた» :
    («業者» : Ref «民法».«人») → («指定商品» : Ref «指定商品の種類») → Bool
  /-- 第三号: その者が、その指定商品についての取引を結了する目的の範囲内で営んでいるか（判断を
  要する事実）。 -/
  «取引を結了する目的の範囲内で営む» :
    («業者» : Ref «民法».«人») → («指定商品» : Ref «指定商品の種類») → Bool
  /-- 第二号括弧書: その者が第十二条第一項の申請書を提出してした許可の申請（すべて）。 -/
  «提出した許可の申請» : Ref «民法».«人» → List (Ref «許可の申請»)
  /-- 第二号括弧書: その申請の申請書を提出した日。 -/
  «申請書を提出した日» : Ref «許可の申請» → Date
  /-- 第二号括弧書: その申請につき許可又は不許可の処分があつた日（処分がなければ none）。 -/
  «許可又は不許可の処分があつた日» : Ref «許可の申請» → Option Date
  /-- 第一号: その者の指定商品の前払式割賦販売の方法による年間の販売額（円。第八条の適用除外に
  当たる割賦販売を除く。）。 -/
  «前払式割賦販売の方法による年間の販売額» : Ref «民法».«人» → Nat
attribute [provision "11/1", term "業として営" context "業として営んではならない" en "carry on as a business"] «割賦販売法».«第十一条».«第十一条の事実».«業として営む»
attribute [provision "11/1/2", term "その定められた日" en "the date on which the goods were designated (if newly designated)"] «割賦販売法».«第十一条».«第十一条の事実».«当該商品の指定の時期»
attribute [provision "11/1/2", term "現に当該指定商品を前払式割賦販売の方法により販売することを業として営んでいる" en "has actually been carrying on the business of selling the designated goods by prepaid installment sale as of the date of designation"] «割賦販売法».«第十一条».«第十一条の事実».«現に前払式割賦販売の方法により販売することを業として営んでいた»
attribute [provision "11/1/3", term "取引を結了する目的の範囲内で営む" en "carries on the business only within the scope of completing the transactions"] «割賦販売法».«第十一条».«第十一条の事実».«取引を結了する目的の範囲内で営む»
attribute [provision "11/1/2", term "申請書を提出した" en "submitted the application form"] «割賦販売法».«第十一条».«第十一条の事実».«申請書を提出した日»
attribute [provision "11/1/2", term "許可又は不許可の処分がある" actor "経済産業大臣" en "date of the disposition granting or refusing permission"] «割賦販売法».«第十一条».«第十一条の事実».«許可又は不許可の処分があつた日»
attribute [provision "11/1/3", term "契約" en "contracts (the person carries on)"] «割賦販売法».«第十一条».«第十一条の事実».«営む割賦販売の契約»
attribute [provision "11/1/3", term "同号の指定商品" en "the designated goods of that item"] «割賦販売法».«第十一条».«第十一条の事実».«取引の指定商品»
attribute [provision "11/1/2", term "次条第一項の申請書を提出した" en "submitted the application form under Article 12(1)"] «割賦販売法».«第十一条».«第十一条の事実».«提出した許可の申請»
attribute [provision "11/1/1", term "前払式割賦販売の方法による年間の販売額" en "annual sales amount by prepaid installment sale"] «割賦販売法».«第十一条».«第十一条の事実».«前払式割賦販売の方法による年間の販売額»

/-- 第一号: 年間の販売額について政令で定める金額（割賦販売法施行令が定める。誰についての事実でも
ないので規則の引数とする。）。 -/
@[provision "11/1/1", term "政令で定める金額" en "amount specified by Cabinet Order for annual sales by prepaid installment sale" status "delegated"]
def «政令で定める金額» («年間の販売額について政令で定める金額» : Nat) : Nat :=
  «年間の販売額について政令で定める金額»

/-- 第一項第一号: 指定商品の前払式割賦販売の方法による年間の販売額が政令で定める金額に満たない
場合。 -/
@[provision "11/1/1", term "指定商品の前払式割賦販売の方法による年間の販売額が政令で定める金額に満たない場合" en "where the annual sales by prepaid instalment sale of designated goods are less than the amount specified by Cabinet Order"]
def «第一項第一号» («年間の販売額について政令で定める金額» : Nat) (w : «第十一条の事実»)
    («業者» : Ref «民法».«人») : Prop :=
  w.«前払式割賦販売の方法による年間の販売額» «業者» < «政令で定める金額» «年間の販売額について政令で定める金額»

instance (a : Nat) (w : «第十一条の事実») (p : Ref «民法».«人») : Decidable («第一項第一号» a w p) := by
  unfold «第一項第一号»; infer_instance

/-- 第二号: その定められた日から六月間の末日（午前零時から始まる期間として初日を算入する。民法第百四十条
ただし書・第百四十一条）。 -/
@[provision "11/1/2", term "その定められた日から六月間" en "six months from the date of designation"]
def «六月の末日» («定められた日» : Date) : Date :=
  «民法».«期間の末日» { «期間» := .months 6, «期間の初日» := «定められた日», «午前零時から始まる» := true }

/-- 第二号括弧書: 申請書を提出した日 `s` が、その期間（定められた日から六月間）内である。 -/
@[provision "11/1/2", term "その期間内に次条第一項の申請書を提出した" en "submitted the application form under Article 12(1) within that period"]
def «期間内に申請書を提出した» («定められた日» : Date) (s : Date) : Prop :=
  «定められた日» ≤ s ∧ s ≤ «六月の末日» «定められた日»

instance (d s : Date) : Decidable («期間内に申請書を提出した» d s) := by
  unfold «期間内に申請書を提出した»; infer_instance

/-- 第二号の期間の末日: 六月の末日。ただし、その期間内に申請書を提出した場合は、六月の末日と許可又は
不許可の処分があつた日のいずれか遅い日（括弧書は六月間に処分があるまでの間を「含む」もので、六月間を
短くしない。）。期間内の申請のいずれかに処分がまだないときは期間は終わつていない（none）。`«申請»` は
申請ごとの、申請書を提出した日と処分があつた日（処分がなければ none）の組。 -/
@[provision "11/1/2", term "その定められた日から六月間（その期間内に次条第一項の申請書を提出した場合には、その申請につき許可又は不許可の処分があるまでの間を含む。）" en "six months from the date of designation (including, where the application was submitted within that period, the time until the disposition on it)"]
def «第二号の期間の末日» («定められた日» : Date) («申請» : List (Date × Option Date)) : Option Date :=
  if («申請».filter (fun a => decide («期間内に申請書を提出した» «定められた日» a.1))).all
      (fun a => a.2.isSome) then
    some ((«申請».filter (fun a => decide («期間内に申請書を提出した» «定められた日» a.1))).foldl
      (fun e a => match a.2 with
        | some p => if e ≤ p then p else e
        | none => e)
      («六月の末日» «定められた日»))
  else none

/-- 第二号: 日 `d` が第二号の期間（括弧書による延長を含む。）の末日以前である。 -/
@[provision "11/1/2", term "その定められた日から六月間（その期間内に次条第一項の申請書を提出した場合には、その申請につき許可又は不許可の処分があるまでの間を含む。）当該商品を販売する" en "sells the goods during six months from the date of designation (extended until the disposition on an application submitted within it)"]
def «第二号の期間の末日以前» («定められた日» : Date) («申請» : List (Date × Option Date)) (d : Date) :
    Prop :=
  ∀ e ∈ («第二号の期間の末日» «定められた日» «申請»).toList, d ≤ e

instance (n : Date) (l : List (Date × Option Date)) (d : Date) :
    Decidable («第二号の期間の末日以前» n l d) := by
  unfold «第二号の期間の末日以前»; infer_instance

/-- 第二号括弧書: その者がした許可の申請ごとの、申請書を提出した日と許可又は不許可の処分があつた日。 -/
@[provision "11/1/2", term "その申請につき許可又は不許可の処分がある" en "the disposition granting or refusing permission on that application"]
def «申請の日と処分の日» (w : «第十一条の事実») («業者» : Ref «民法».«人») :
    List (Date × Option Date) :=
  (w.«提出した許可の申請» «業者»).map
    (fun a => (w.«申請書を提出した日» a, w.«許可又は不許可の処分があつた日» a))

/-- 第一項第二号: 指定商品が新たに定められた場合において、現に当該指定商品を前払式割賦販売の方法に
より販売することを業として営んでいる者が、その定められた日から六月間（その期間内に次条第一項の
申請書を提出した場合には、その申請につき許可又は不許可の処分があるまでの間を含む。）当該商品を
販売するとき。 -/
@[provision "11/1/2", term "指定商品が新たに定められた場合において、現に当該指定商品を前払式割賦販売の方法により販売することを業として営んでいる者が、その定められた日から六月間（その期間内に次条第一項の申請書を提出した場合には、その申請につき許可又は不許可の処分があるまでの間を含む。）当該商品を販売するとき" en "where designated goods are newly designated and a person actually carrying on the business of selling them by prepaid instalment sale sells them during six months from the date of designation (extended until the disposition on an application submitted within it)"]
def «第一項第二号» («日» : Date) (w : «第十一条の事実») («業者» : Ref «民法».«人»)
    («指定商品» : Ref «指定商品の種類») : Prop :=
  match w.«当該商品の指定の時期» «指定商品» with
  | some n =>
      w.«現に前払式割賦販売の方法により販売することを業として営んでいた» «業者» «指定商品» = true ∧
      n ≤ «日» ∧ «第二号の期間の末日以前» n («申請の日と処分の日» w «業者») «日»
  | none => False

instance («日» : Date) (w : «第十一条の事実») (p : Ref «民法».«人») (g : Ref «指定商品の種類») :
    Decidable («第一項第二号» «日» w p g) := by
  unfold «第一項第二号»; split <;> infer_instance

/-- 第一項: その者が営む前払式割賦販売（第八条の適用除外に当たる割賦販売は、第二章の前払式割賦販売に
含まない。）の契約である。 -/
@[provision "11/1/3", term "前払式割賦販売の契約" en "contract of prepaid instalment sale"]
def «営む前払式割賦販売の契約である» (w : «第十一条の事実») (t : Ref «取引») : Prop :=
  ¬ «第八条の適用除外» w.«to適用除外に係る事実» t ∧ «前払式割賦販売» w.«to前払式割賦販売の事実» t

instance (w : «第十一条の事実») (t : Ref «取引») : Decidable («営む前払式割賦販売の契約である» w t) := by
  unfold «営む前払式割賦販売の契約である»; infer_instance

/-- 第一項第三号: 前号の期間が経過した後において、その期間の末日までに締結した同号の指定商品の
前払式割賦販売の契約に基づく取引を結了する目的の範囲内で営む場合。 -/
@[provision "11/1/3", term "前号の期間が経過した後において、その期間の末日までに締結した同号の指定商品の前払式割賦販売の契約に基づく取引を結了する目的の範囲内で営む場合" en "where, after the period in item (ii) has elapsed, the person carries on business only within the scope of completing transactions under contracts of prepaid instalment sale of those designated goods concluded by the last day of that period"]
def «第一項第三号» («日» : Date) (w : «第十一条の事実») («業者» : Ref «民法».«人»)
    («指定商品» : Ref «指定商品の種類») : Prop :=
  match w.«当該商品の指定の時期» «指定商品» with
  | some n =>
      w.«現に前払式割賦販売の方法により販売することを業として営んでいた» «業者» «指定商品» = true ∧
      ∃ e ∈ («第二号の期間の末日» n («申請の日と処分の日» w «業者»)).toList,
        e < «日» ∧
        (∀ c ∈ w.«営む割賦販売の契約» «業者», «営む前払式割賦販売の契約である» w c →
          w.«取引の指定商品» c = «指定商品» → w.«契約を締結した日» c ≤ e) ∧
        w.«取引を結了する目的の範囲内で営む» «業者» «指定商品» = true
  | none => False

instance («日» : Date) (w : «第十一条の事実») (p : Ref «民法».«人») (g : Ref «指定商品の種類») :
    Decidable («第一項第三号» «日» w p g) := by
  unfold «第一項第三号»; split <;> infer_instance

/-- 第一項ただし書: ただし、次の場合は、この限りでない（第一号は営業全体について、第二号・
第三号は指定商品ごとに判断する。）。 -/
@[provision "11/1", term "ただし、次の場合は、この限りでない" en "provided that this does not apply in the following cases"]
def «第一項ただし書» («日» : Date) («年間の販売額について政令で定める金額» : Nat) (w : «第十一条の事実»)
    («業者» : Ref «民法».«人») («指定商品» : Ref «指定商品の種類») : Prop :=
  «第一項第一号» «年間の販売額について政令で定める金額» w «業者» ∨
  «第一項第二号» «日» w «業者» «指定商品» ∨ «第一項第三号» «日» w «業者» «指定商品»

instance («日» : Date) (a : Nat) (w : «第十一条の事実») (p : Ref «民法».«人») (g : Ref «指定商品の種類») :
    Decidable («第一項ただし書» «日» a w p g) := by
  unfold «第一項ただし書»; infer_instance

/-- 第一項: 前払式割賦販売は、経済産業大臣の許可を受けた者でなければ、業として営んではならない。
ただし、次の場合は、この限りでない。「日」において、許可を受けていない者が、ただし書に当たらない
前払式割賦販売を業として営む（第一項に違反する）。営む前払式割賦販売の契約のいずれかについて、その
指定商品についてただし書に当たらない。 -/
@[provision "11/1", term "指定商品を引き渡すに先立つて購入者から二回以上にわたりその代金の全部又は一部を受領する第二条第一項第一号に規定する割賦販売（以下「前払式割賦販売」という。）は、経済産業大臣の許可を受けた者でなければ、業として営んではならない" en "a prepaid instalment sale ... shall not be carried on as a business except by a person who has obtained the permission of the Minister of Economy, Trade and Industry"]
def «第一項の禁止に違反する» («日» : Date) («年間の販売額について政令で定める金額» : Nat)
    (w : «第十一条の事実») («業者» : Ref «民法».«人») : Prop :=
  w.«業として営む» «業者» = true ∧
  ¬ «第十一条の許可を受けた者» w.«to前払式割賦販売の事実» «業者» ∧
  ∃ c ∈ w.«営む割賦販売の契約» «業者», «営む前払式割賦販売の契約である» w c ∧
    ¬ «第一項ただし書» «日» «年間の販売額について政令で定める金額» w «業者» (w.«取引の指定商品» c)

instance («日» : Date) (a : Nat) (w : «第十一条の事実») (p : Ref «民法».«人») :
    Decidable («第一項の禁止に違反する» «日» a w p) := by
  unfold «第一項の禁止に違反する»; infer_instance

end «第十一条»

end «割賦販売法»
