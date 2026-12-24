import Horei
import Law.L129AC0000000089.Art141
import Law.L129AC0000000089.Persons
import Law.L336AC0000000159.Art2
import Law.L336AC0000000159.Art3

/-!
# 割賦販売法 第五条（契約の解除等の制限） — 書面による催告を経ない解除等の禁止と反する特約の無効

第一項（賦払金（第二条第一項第二号の割賦販売では弁済金）の支払の遅滞を理由とする契約の解除と
期限前の賦払金の請求の制限）と第二項（前項の規定に反する特約の無効）を符号化する。

関係による符号化（`Horei.Relation`）:
* 割賦販売の契約は第二条の取引（`Ref «取引»`）である。木構造の `«割賦販売の契約»`（価格の組）は
  本条の判断に用いないので受け取らない。
* 割賦販売業者がする解除又は請求は実体 `«第五条の解除等»` とし、した者、した日、係る契約
  （取引）、遅滞を理由とするか、支払の義務が履行されていないかをその事実として問う（状況
  `«第五条の事実»`。第八条の `«適用除外に係る事実»` と第三条の `«割賦販売業者の事実»` を拡張する。）。
  第一項の規則は割賦販売業者（人）と解除等を受け取り、解除等をした者が割賦販売業者であつて、
  その契約の販売業者等であることを判断する。
* 書面による催告は実体 `«第五条の書面による催告»`、その事実（到達の日、定めた期間の日数、相当で
  あるか、期間内に履行されたか）は状況 `«第五条の書面による催告の事実»` に置く（契約の種類によらない
  ので、第三十条の二の四・第三十条の五の七・第三十五条の三の十七が同じ事実と定義を用いる。）。
  割賦販売の契約についてした催告は取引についての事実（催告の一覧）とする。木構造は解除等に
  催告を一つ持たせていたが、催告は契約について割賦販売業者がするものであるので、契約から辿る。
* 特約は実体 `«第五条の特約»`、その内容は状況 `«第五条の特約の事実»` に、
  どの契約の特約であるかは本条の状況に置く。

読み方の判断:
* 「二十日以上の相当な期間を定めてその支払を書面で催告し」の期間は、書面による催告が購入者等に
  到達した日（民法第九十七条第一項）から起算し、初日を算入せず（民法第百四十条）、定めた日数の
  期間の末日（民法第百四十一条 `«民法».«期間の末日»`）までとする。期間の日数が二十以上であることと、それが「相当な」
  期間であること（判断を要する事実、`status "open"`）を要する。
* 「その期間内にその義務が履行されないときでなければ…することができない」は、解除又は請求をした
  日が期間の末日の後で、期間内に義務が履行されなかつたときに限りすることができると読む。この
  要件を満たさない解除又は請求は禁止に当たる（`«第一項_することができない»`）。
* 第一項の割賦販売は第二条第一項の割賦販売（第一号・第二号。指定商品等であることを含む。）で、
  第二号の割賦販売では賦払金に代えて弁済金の支払の義務について判断する（括弧書。事実の入力は
  同じ欄で問う。）。
* 第二項の「前項の規定に反する特約」は、賦払金（弁済金）の支払の遅滞を理由とする解除又は期限前の請求についての
  特約で、書面による催告を要しないもの、催告の期間が二十日に満たないもの又は期間を定めないもの、期間内に履行
  されたときも解除等ができるものとする（`«前項の規定に反する»`）。特約の内容の欄は、比べる第一項の語句を引用する。
  期間が「相当」であるかは個々の催告について第一項で判断するので、特約については問わない。
* 割賦販売の契約についてした催告（関係）は、催告が契約の支払についてのものであることを言う「その支払」に置く。
* 特約が係る契約は第二項の「特約」に置く（状況は第一項・第二項の事実を持つので条を引用する。）。
* 解除又は請求の別（列挙型 `«解除等の行為»` と事実 `«行為»`）はどの規則も用いないので廃した。第一項の要件の
  組合せ（参照符号化の `«遅滞を理由とする解除等»`）は本文の語句を持たない補助であるので、`«第一項_することができない»`
  の本体に入れた。
* 第八条（適用除外）: 本条は特定の割賦販売の契約の解除等と特約について定めるので、第一項・第二項を
  契約（取引）ごとに `¬ «第八条の適用除外»` で限定する。
* 参照符号化の `lint: allow duplicate-field 5/1`（第三十条の二の四の同名の解除等の事実は別の契約に
  ついての問い）は、同条が移行されていないので今は何も報告されず、削除した。同条の移行で必要なら戻す。
-/

open Horei

namespace «割賦販売法»

instrument "336AC0000000159" "336AC0000000159_20250601_504AC0000000068" "法律" "割賦販売法"

namespace «第五条»

/-! ## 書面による催告と特約（契約の種類によらない事実） -/

/-- 第一項: 支払の義務の履行を書面で求める一の催告。 -/
@[provision "5/1", term "その支払を書面で催告し" en "written demand for payment", entity]
structure «第五条の書面による催告» where
  deriving Repr, DecidableEq

/-- 第一項: 書面による催告についての事実（催告ごと）。 -/
@[provision "5/1", situation]
structure «第五条の書面による催告の事実» where
  /-- 書面による催告が購入者又は役務の提供を受ける者に到達した日。 -/
  «書面による催告が到達した日» : Ref «第五条の書面による催告» → Date
  /-- 催告に定めた支払の期間の日数。 -/
  «催告に定めた期間の日数» : Ref «第五条の書面による催告» → Nat
  /-- 定めた期間が相当な期間であるか（判断を要する事実）。 -/
  «定めた期間が相当である» : Ref «第五条の書面による催告» → Bool
  /-- その期間内に支払の義務が履行されたか。 -/
  «期間内に支払の義務が履行された» : Ref «第五条の書面による催告» → Bool
attribute [provision "5/1", term "その支払を書面で催告し" en "(date on which) the written demand for payment (arrived)"] «割賦販売法».«第五条».«第五条の書面による催告の事実».«書面による催告が到達した日»
attribute [provision "5/1", term "二十日以上の相当な期間を定めて" en "setting a reasonable period of twenty days or more (its number of days)"] «割賦販売法».«第五条».«第五条の書面による催告の事実».«催告に定めた期間の日数»
attribute [provision "5/1", term "その期間内にその義務が履行され" en "the obligation is performed within that period"] «割賦販売法».«第五条».«第五条の書面による催告の事実».«期間内に支払の義務が履行された»
attribute [provision "5/1", term "相当な期間" en "reasonable period" status "open"] «割賦販売法».«第五条».«第五条の書面による催告の事実».«定めた期間が相当である»

/-- 第二項: 割賦販売の契約の一の特約。 -/
@[provision "5/2", term "特約" en "special agreement", entity]
structure «第五条の特約» where
  deriving Repr, DecidableEq

/-- 第二項: 特約の内容についての事実（特約ごと）。前項の規定に反するかは、特約の内容を第一項の要件と比べて
判断する（`«前項の規定に反する»`）ので、内容の欄は第一項の語句を引用する。 -/
@[provision "5/1", situation]
structure «第五条の特約の事実» where
  /-- 賦払金（弁済金）の支払の遅滞を理由として、契約を解除し、又は支払時期の到来していない賦払金の
  支払を請求することについての特約か。 -/
  «遅滞を理由とする解除等についての特約である» : Ref «第五条の特約» → Bool
  /-- その特約が、解除又は請求の前に支払を書面で催告することを要するか。 -/
  «特約が書面で催告することを要する» : Ref «第五条の特約» → Bool
  /-- その特約が要する催告に定める期間の日数（期間を定めることを要しないときは none）。 -/
  «特約が要する期間の日数» : Ref «第五条の特約» → Option Nat
  /-- その特約が、その期間内に義務が履行されないときに限り解除又は請求をすることができるとするか。 -/
  «特約が期間内に履行されないときに限る» : Ref «第五条の特約» → Bool
attribute [provision "5/1", term "賦払金の支払の遅滞を理由として、契約を解除し、又は支払時期の到来していない賦払金の支払を請求する" en "(special agreement about) cancelling the contract or claiming installment payments not yet due on the grounds of delay in payment"] «割賦販売法».«第五条».«第五条の特約の事実».«遅滞を理由とする解除等についての特約である»
attribute [provision "5/1", term "書面で催告" en "(the special agreement requires) a written demand"] «割賦販売法».«第五条».«第五条の特約の事実».«特約が書面で催告することを要する»
attribute [provision "5/1", term "二十日以上" en "(number of days of the period the special agreement requires, compared with) twenty days or more"] «割賦販売法».«第五条».«第五条の特約の事実».«特約が要する期間の日数»
attribute [provision "5/1", term "ときでなければ" en "(the special agreement allows it) only when (the obligation is not performed within that period)"] «割賦販売法».«第五条».«第五条の特約の事実».«特約が期間内に履行されないときに限る»

/-! ## 第一項 -/

/-- 第一項: 割賦販売の契約についてされる一の解除又は請求。 -/
@[provision "5/1", term "契約を解除し、又は支払時期の到来していない賦払金の支払を請求する" en "cancelling the contract or claiming installment payments not yet due", entity]
structure «第五条の解除等» where

/-- 第一項・第二項の判断に必要な、割賦販売の契約（取引）、その解除又は請求、催告及び特約に関する
事実。第八条の適用除外の事実（取引の事実を含む。）と割賦販売を業とするかの事実を拡張する。 -/
@[provision "5", situation]
structure «第五条の事実» extends «適用除外に係る事実», «割賦販売業者の事実»,
    «第五条の書面による催告の事実», «第五条の特約の事実» where
  /-- その解除又は請求が係る割賦販売の契約（取引）。 -/
  «解除等に係る契約» : Ref «第五条の解除等» → Ref «取引»
  /-- その解除又は請求をした者。 -/
  «解除又は請求をした者» : Ref «第五条の解除等» → Ref «民法».«人»
  /-- 解除又は請求をした日。 -/
  «解除又は請求をした日» : Ref «第五条の解除等» → Date
  /-- 賦払金（第二条第一項第二号の割賦販売の方法による契約にあつては弁済金）の支払の義務が履行
  されていないか（その解除又は請求に当たつて）。 -/
  «賦払金の支払の義務が履行されない» : Ref «第五条の解除等» → Bool
  /-- 賦払金（弁済金）の支払の遅滞を理由とするものか。 -/
  «賦払金の支払の遅滞を理由とする» : Ref «第五条の解除等» → Bool
  /-- その契約について割賦販売業者がした書面による催告（すべて）。 -/
  «契約についてした書面による催告» : Ref «取引» → List (Ref «第五条の書面による催告»)
  /-- その特約が定められた割賦販売の契約（取引）。 -/
  «特約に係る契約» : Ref «第五条の特約» → Ref «取引»
attribute [provision "5/1", term "賦払金（第二条第一項第二号に規定する割賦販売の方法により指定商品若しくは指定権利を販売する契約又は指定役務を提供する契約にあつては、弁済金。以下この項において同じ。）の支払の義務が履行されない" en "the obligation to pay the installments (or, for paragraph (1)(ii) instalment sales, the repayments) is not performed"] «割賦販売法».«第五条».«第五条の事実».«賦払金の支払の義務が履行されない»
attribute [provision "5/1", term "契約を解除し、又は支払時期の到来していない賦払金の支払を請求する" en "(date of) cancelling the contract or claiming installment payments not yet due"] «割賦販売法».«第五条».«第五条の事実».«解除又は請求をした日»
attribute [provision "5/1", term "賦払金の支払の遅滞を理由として" en "is based on delay in payment of the installments"] «割賦販売法».«第五条».«第五条の事実».«賦払金の支払の遅滞を理由とする»
attribute [provision "5/1", term "割賦販売の方法により指定商品若しくは指定権利を販売する契約又は指定役務を提供する契約について" en "concerning a contract for selling designated goods or rights, or providing designated services, by the instalment-sale method"] «割賦販売法».«第五条».«第五条の事実».«解除等に係る契約»
attribute [provision "5/1", term "割賦販売業者" en "the instalment seller (who cancels the contract or claims the instalments)"] «割賦販売法».«第五条».«第五条の事実».«解除又は請求をした者»
attribute [provision "5/2", term "特約" en "(the instalment-sale contract of the) special agreement"] «割賦販売法».«第五条».«第五条の事実».«特約に係る契約»
attribute [provision "5/1", term "その支払" actor "割賦販売業者" en "(written demands made for) that payment (under the contract)"] «割賦販売法».«第五条».«第五条の事実».«契約についてした書面による催告»

/-- 第一項: 相当な期間（判断を要する。）。 -/
@[provision "5/1", term "相当な期間" en "reasonable period" status "open"]
def «相当な期間» (w : «第五条の書面による催告の事実») (m : Ref «第五条の書面による催告») : Prop :=
  w.«定めた期間が相当である» m = true

instance (w : «第五条の書面による催告の事実») (m : Ref «第五条の書面による催告») :
    Decidable («相当な期間» w m) := by
  unfold «相当な期間»; infer_instance

/-- 第一項: その期間内（催告に定めた期間の末日。到達の日の翌日から起算する。）。 -/
@[provision "5/1", term "その期間内" en "within that period (its last day)"]
def «期間の末日» (w : «第五条の書面による催告の事実») (m : Ref «第五条の書面による催告») : Date :=
  «民法».«期間の末日» { «期間» := .days (w.«催告に定めた期間の日数» m), «期間の初日» := w.«書面による催告が到達した日» m, «午前零時から始まる» := false }

/-- 第一項: 二十日以上の相当な期間を定めてその支払を書面で催告し、その期間内にその義務が履行
されない（その期間が経過した後に解除又は請求をする）とき。催告はその解除等が係る契約について
したものに限る。 -/
@[provision "5/1", term "二十日以上の相当な期間を定めてその支払を書面で催告し、その期間内にその義務が履行されない" en "a written demand for payment setting a reasonable period of twenty days or more has been made and the obligation is not performed within that period"]
def «催告を経て期間内に履行されない» (w : «第五条の事実») («解除等» : Ref «第五条の解除等») : Prop :=
  ∃ m ∈ w.«契約についてした書面による催告» (w.«解除等に係る契約» «解除等»),
    20 ≤ w.«催告に定めた期間の日数» m ∧ «相当な期間» w.«to第五条の書面による催告の事実» m ∧
    w.«期間内に支払の義務が履行された» m = false ∧
    «期間の末日» w.«to第五条の書面による催告の事実» m < w.«解除又は請求をした日» «解除等»

instance (w : «第五条の事実») (a : Ref «第五条の解除等») :
    Decidable («催告を経て期間内に履行されない» w a) := by
  unfold «催告を経て期間内に履行されない»; infer_instance

/-- 第一項: 割賦販売業者は、割賦販売の方法により指定商品若しくは指定権利を販売する契約又は指定
役務を提供する契約について賦払金（第二条第一項第二号に規定する割賦販売の方法による契約にあつては
弁済金）の支払の義務が履行されない場合において、二十日以上の相当な期間を定めてその支払を書面で
催告し、その期間内にその義務が履行されないときでなければ、賦払金の支払の遅滞を理由として、契約を
解除し、又は支払時期の到来していない賦払金の支払を請求することができない。その要件を欠く解除又は
請求をする（禁止に当たる）。 -/
@[provision "5/1", term "割賦販売業者は、割賦販売の方法により指定商品若しくは指定権利を販売する契約又は指定役務を提供する契約について賦払金（第二条第一項第二号に規定する割賦販売の方法により指定商品若しくは指定権利を販売する契約又は指定役務を提供する契約にあつては、弁済金。以下この項において同じ。）の支払の義務が履行されない場合において、二十日以上の相当な期間を定めてその支払を書面で催告し、その期間内にその義務が履行されないときでなければ、賦払金の支払の遅滞を理由として、契約を解除し、又は支払時期の到来していない賦払金の支払を請求することができない" en "an instalment seller may not, on the grounds of delay in payment, cancel a contract for selling designated goods or rights or providing designated services by the instalment-sale method, or claim installment payments not yet due, unless the obligation to pay the installments (repayments) is not performed, the seller has demanded payment in writing setting a reasonable period of twenty days or more, and the obligation is not performed within that period"]
def «第一項_することができない» (w : «第五条の事実») («割賦販売業者» : Ref «民法».«人»)
    («解除等» : Ref «第五条の解除等») : Prop :=
  ¬ «第八条の適用除外» w.«to適用除外に係る事実» (w.«解除等に係る契約» «解除等») ∧
  «割賦販売法».«割賦販売業者» w.«to割賦販売業者の事実» «割賦販売業者» ∧
  w.«解除又は請求をした者» «解除等» = «割賦販売業者» ∧
  w.«販売業者等» (w.«解除等に係る契約» «解除等») = «割賦販売業者» ∧
  «割賦販売» w.«to取引の事実» (w.«解除等に係る契約» «解除等») ∧
  w.«賦払金の支払の義務が履行されない» «解除等» = true ∧
  w.«賦払金の支払の遅滞を理由とする» «解除等» = true ∧
  ¬ «催告を経て期間内に履行されない» w «解除等»

instance (w : «第五条の事実») (p : Ref «民法».«人») (a : Ref «第五条の解除等») :
    Decidable («第一項_することができない» w p a) := by
  unfold «第一項_することができない»; infer_instance

/-! ## 第二項 -/

/-- 第二項: 前項の規定に反する（特約が、遅滞を理由とする解除又は請求について、第一項の要件（書面による催告、
二十日以上の期間、期間内に履行されないこと）のいずれかを要しないとする）。期間が「相当」であるかは個々の催告に
ついて第一項（`«相当な期間»`）で判断するので、特約については問わない。 -/
@[provision "5/2", term "前項の規定に反する" en "contrary to the preceding paragraph"]
def «前項の規定に反する» (w : «第五条の特約の事実») («特約» : Ref «第五条の特約») : Prop :=
  w.«遅滞を理由とする解除等についての特約である» «特約» = true ∧
  (w.«特約が書面で催告することを要する» «特約» = false ∨
    (match w.«特約が要する期間の日数» «特約» with
      | none => True
      | some n => n < 20) ∨
    w.«特約が期間内に履行されないときに限る» «特約» = false)

instance (w : «第五条の特約の事実») (k : Ref «第五条の特約») : Decidable («前項の規定に反する» w k) := by
  unfold «前項の規定に反する»; split <;> infer_instance

/-- 第二項: 前項の規定に反する特約は、無効とする（第八条の適用除外に当たる割賦販売の契約の特約を
除く。）。 -/
@[provision "5/2", term "前項の規定に反する特約は、無効とする" en "a special agreement contrary to the preceding paragraph is void"]
def «第二項_無効» (w : «第五条の事実») («特約» : Ref «第五条の特約») : Prop :=
  ¬ «第八条の適用除外» w.«to適用除外に係る事実» (w.«特約に係る契約» «特約») ∧
  «割賦販売» w.«to取引の事実» (w.«特約に係る契約» «特約») ∧
  «前項の規定に反する» w.«to第五条の特約の事実» «特約»

instance (w : «第五条の事実») (k : Ref «第五条の特約») : Decidable («第二項_無効» w k) := by
  unfold «第二項_無効»; infer_instance

end «第五条»

end «割賦販売法»
