import Horei
import Law.L129AC0000000089.Persons
import Law.L129AC0000000089.InterestRate
import Law.L336AC0000000159.Art2
import Law.L336AC0000000159.Art3
import Law.L336AC0000000159.Art8

/-!
# 割賦販売法 第六条（契約の解除等に伴う損害賠償等の額の制限）

第一項（第二条第一項第一号の割賦販売の契約が解除された場合の請求の上限。第一号〜第六号）、
第二項（賦払金の支払の義務が履行されない場合の上限）、第三項（連鎖販売契約が特定商取引に関する
法律第四十条の二第一項により解除された場合。第一号イ・ロ、第二号）、第四項（同条第二項の
商品販売契約が解除された場合。第一号・第二号）を符号化する。

関係による符号化（`Horei.Relation`）:
* 割賦販売の契約は第二条の取引（`Ref «取引»`）であり、その販売業者等・購入者等・目的物は第二条の
  事実、価格は第三条の `«割賦販売の価格の事実»` と `«割賦販売価格»`・`«割賦提供価格»`・
  `«現金販売価格»`・`«現金提供価格»`、適用除外と連鎖販売取引は第八条の `«適用除外に係る事実»` に
  よる。本条の状況 `«第六条の事実»` はこれらと第三条の `«割賦販売業者の事実»` を拡張する。木構造の
  `«請求の事実»`（業・契約・場合・日付・請求額の記録）、`«解除の事実»`、`«連鎖販売契約の解除の事実»`、
  `«特定継続的役務の政令で定める額»` はなくなつた。
* 割賦販売業者がする一の金銭の支払の請求は実体 `«第六条の請求»` とし、請求に係る契約、請求をした者、
  請求の相手方、請求する額、遅延損害金を算定する遅延の日数、法定利率の判定をその
  事実とする（参照符号化の履行期と算定の基準日は、本文にない日付なので、第三十条の三と同じく遅延の
  日数一つに改めた。）。規則は割賦販売業者（人）と請求を受け取り、請求をした者が割賦販売を業とする者であつて
  その契約の販売業者等であること、請求の相手方がその契約の購入者等（購入者又は役務の提供を受ける者）
  であることを判断する（木構造では請求の相手方を問えなかつた。）。
* 契約が解除されたか、解除が特定商取引に関する法律第四十九条第一項・第四十条の二第一項・同条第二項の
  規定によるものか（参照符号化の列挙 `«解除の根拠»` の「その他」は本文になく、三つの真偽の事実に改めた。）、
  解除の時の返還等の状況、通常要する費用の額、特定継続的役務・商品
  販売契約に該当するか、政令で定める額、連鎖販売契約の解除の事実、賦払金の支払の義務が履行されないか、
  既に支払われた賦払金の額は、契約（取引）についての事実とする。木構造は解除の根拠の構成子に政令で
  定める額・連鎖販売契約の解除の事実を持たせていたが、取引の事実とし、根拠が当たる場合に限つて読む。
* 本文が名づけない補助定義（各項に共通の `«第一項の契約について請求する»`、遅延損害金を加算した金額、
  第一項第六号ロ・第三項第一号イ・ロの一つの入力を読むだけの定義、特定負担に係る役務の提供開始後の解除）は
  各規則・定義に畳み込んだ。
* 価格は第三条の定義を呼ぶ。目的物の種類に合わない場合（役務の契約で商品が返還された等）の上限は
  none（該当しない）とする。
* 法定利率は民法第四百四条の placeholder（`«民法».«法定利率»`）。遅延損害金は第三十条の三と同じく、
  上限の基礎となる額に、法定利率により、遅延の日数（履行期の翌日から算定の日まで）について一年を
  三百六十五日とする日割りで計算した額と読む。端数処理は法律に定めがないので行わない（有理数で
  比較する。第四項第一号の「十分の一」も同じ。）。
* 「損害賠償額の予定又は違約金の定めがあるときにおいても」は定めの有無にかかわらず上限が及ぶ
  ことをいい、別に問わない。
* 特定商取引に関する法律（昭和五十一年法律第五十七号）は符号化されていない。同法の語は
  `status "external"` の一つの入力を読む定義とした（PLACEHOLDER 行を付す。）: 特定継続的役務
  （同法第四十一条第二項）、商品販売契約（第四十条の二第二項）、同法第四十九条第二項第一号ロ・
  第二号の政令で定める額。連鎖販売契約（同法第三十七条第二項: 連鎖販売業を行う者が締結する連鎖
  販売取引についての契約）は、第八条の `«連鎖販売業に係る連鎖販売取引についての契約»` を同じ取引に
  ついて呼ぶ（第八条第一号イと同じ問いを二度問わない。）。解除の根拠（同法第四十九条第一項、
  第四十条の二第一項・第二項）は列挙の入力とする。
* 第三項第一号括弧書の「特定負担」（同法第三十三条第一項）と第一号ロの「特定利益」は本条で
  語を付す（第三十五条の三の十一・第三十五条の三の十四が用いる。）。いずれも同法の語であるので
  `status "external"` とし、特定負担に係る商品の引渡し・役務の提供開始の後であるかと、提供された
  特定利益その他の金品に相当する額を入力とする。
* 読み方: 第一項第三号・第五号の「（次号に掲げる場合を除く。）」は直前の場合を限定する。第一項の
  「（第三項及び第四項に規定する場合を除く。）」は解除された場合を限定する。第二項の「（契約が
  解除された場合を除く。）」は契約が解除されていないことで表す。第三項の「次の各号の
  いずれかに該当する場合」は、該当する号の額を加算する（両号に当たるときは両方を加算する。
  一の契約が両方に当たることは通常ない。）。第三項第一号の「特定負担に係る」は商品の引渡しと
  権利の移転の両方にかかる。
* 「請求することができない」は、請求する額が上限を超える請求をすること（禁止に当たること）の
  述語とする（第三十条の三と同じ書き方）。
* 第八条（適用除外）: 本条の各項は特定の割賦販売の契約についての請求を制限するので、各項に各項の
  規則を、請求に係る取引について `¬ «第八条の適用除外»` で限定する。
  第三項の連鎖販売契約は、連鎖販売個人契約であれば営業のためでも第八条第一号から除かれる（同号イ）
  ので、なお本条が適用される。
-/

open Horei
-- lint: allow party 6/1 請求の相手方が購入者又は役務の提供を受ける者であることは «第一項_請求することができない» が取引の事実の «購入者等»（その契約の購入者等）との一致で判断する。提案の «受領契約の購入者等» は第三十五条の三の十三が個別信用購入あつせん関係受領契約の事実について定める同条の当事者で、本条の割賦販売の契約には受領契約がない。
-- lint: allow party 6/2 第一項と同じ理由による（«第二項_請求することができない» が取引の事実の «購入者等» で判断する。）。
-- lint: allow party 6/3 第一項と同じ理由による（«第三項_請求することができない» が取引の事実の «購入者等» で判断する。）。

namespace «割賦販売法»

instrument "336AC0000000159" "336AC0000000159_20250601_504AC0000000068" "法律" "割賦販売法"

namespace «第六条»

/-! ## 事実 -/

/-- 解除の時における商品・権利の返還又は引渡し・役務の提供の状況（各号に掲げる場合）。 -/
@[provision "6/4", term "次の各号に掲げる場合" en "the cases listed in the following items"]
inductive «返還等の状況» where
  /-- 第一項第一号・第四項第一号: 当該商品又は当該権利が返還された。当該商品の通常の使用料の
  額又は当該権利の行使により通常得られる利益に相当する額（円）と、返還された時における価額（円）。 -/
  | «商品又は権利が返還された» («通常の使用料の額又は通常得られる利益に相当する額» : Nat)
      («返還された時における価額» : Nat)
  /-- 第一項第二号・第四項第二号: 当該商品又は当該権利が返還されない。 -/
  | «商品又は権利が返還されない»
  /-- 第一項第三号・第四号・第四項第一号: 解除が商品の引渡し若しくは権利の移転又は役務の提供の
  開始前である。 -/
  | «引渡し等の前に解除された»
  /-- 第一項第五号・第六号: 解除が役務の提供の開始後である。提供された当該役務の対価に相当する額
  （円）。 -/
  | «役務の提供の開始後に解除された» («提供された役務の対価に相当する額» : Nat)
  deriving Repr, DecidableEq
attribute [provision "6/1/1", term "当該商品又は当該権利が返還された" en "the goods or rights have been returned"] «割賦販売法».«第六条».«返還等の状況».«商品又は権利が返還された»
attribute [provision "6/1/2", term "当該商品又は当該権利が返還されない" en "the goods or rights are not returned"] «割賦販売法».«第六条».«返還等の状況».«商品又は権利が返還されない»
attribute [provision "6/1/3", term "解除が当該商品の引渡し若しくは当該権利の移転又は当該役務の提供の開始前である" en "the cancellation is before delivery of the goods, transfer of the rights or start of the services"] «割賦販売法».«第六条».«返還等の状況».«引渡し等の前に解除された»
attribute [provision "6/1/5", term "当該役務を提供する契約の解除が当該役務の提供の開始後である" en "the cancellation of the service contract is after the start of the services"] «割賦販売法».«第六条».«返還等の状況».«役務の提供の開始後に解除された»

/-- 割賦販売業者が購入者又は役務の提供を受ける者に対してする一の金銭の支払の請求。 -/
@[provision "6/1", term "金銭の支払を購入者又は役務の提供を受ける者に対して請求"
    en "claim for payment of money against the purchaser or service recipient", entity]
structure «第六条の請求» where

/-- 第六条の判断に必要な、割賦販売の契約（取引）、その解除又は賦払金の不履行、及び割賦販売業者による
金銭の支払の請求に関する事実。第八条の適用除外の事実（取引の事実を含む。）、割賦販売を業とするかの
事実、第三条の価格の事実を拡張する。 -/
@[provision "6", situation]
structure «第六条の事実» extends «適用除外に係る事実», «割賦販売業者の事実», «割賦販売の価格の事実» where
  /-- その請求が係る割賦販売の契約（取引）。 -/
  «請求に係る契約» : Ref «第六条の請求» → Ref «取引»
  /-- その請求をした者。 -/
  «請求をした者» : Ref «第六条の請求» → Ref «民法».«人»
  /-- その請求の相手方（支払を請求された者）。 -/
  «請求の相手方» : Ref «第六条の請求» → Ref «民法».«人»
  /-- 支払を請求する金銭の額（円）。 -/
  «請求する額» : Ref «第六条の請求» → Nat
  /-- 遅延損害金を算定する遅延の日数（履行期の翌日から算定の日まで）。 -/
  «遅延の日数» : Ref «第六条の請求» → Nat
  /-- 民法第四百四条の法定利率を定めるための事実。 -/
  «遅延損害金の法定利率の判定» : Ref «第六条の請求» → «民法».«法定利率の判定»
  /-- その契約が解除されたか。 -/
  «契約が解除された» : Ref «取引» → Bool
  /-- 第一項第四号・第六号: その解除が特定商取引に関する法律第四十九条第一項の規定に基づく解除であるか。 -/
  «同法第四十九条第一項の規定に基づく解除» : Ref «取引» → Bool
  /-- 第三項: その契約が同法第四十条の二第一項の規定により解除されたか。 -/
  «同法第四十条の二第一項の規定により解除された» : Ref «取引» → Bool
  /-- 第四項: その契約が同法第四十条の二第二項の規定により解除されたか。 -/
  «同法第四十条の二第二項の規定により解除された» : Ref «取引» → Bool
  /-- 解除の時における返還又は引渡し・提供の状況（解除された場合に限り問う。）。 -/
  «解除の時の返還等の状況» : Ref «取引» → «返還等の状況»
  /-- 契約の締結及び履行のために通常要する費用の額（円）。 -/
  «契約の締結及び履行のために通常要する費用の額» : Ref «取引» → Nat
  /-- 当該役務が特定商取引に関する法律第四十一条第二項に規定する特定継続的役務に該当するか。 -/
  «特定商取引に関する法律第四十一条第二項の特定継続的役務に該当する» : Ref «取引» → Bool
  /-- 当該契約が特定商取引に関する法律第四十条の二第二項に規定する商品販売契約に該当するか。 -/
  «特定商取引に関する法律第四十条の二第二項の商品販売契約に該当する» : Ref «取引» → Bool
  /-- 第一項第四号: 契約の締結及び履行のために通常要する費用の額として当該役務ごとに特定商取引に関する
  法律第四十九条第二項第二号の政令で定める額（円。同法施行令が符号化されるまでは入力）。 -/
  «特定継続的役務の第四十九条第二項第二号の政令で定める額» : Ref «取引» → Nat
  /-- 第一項第六号ロ: 当該役務を提供する契約の解除によつて通常生ずる損害の額として当該役務ごとに同条
  第二項第一号ロの政令で定める額（円。同法施行令が符号化されるまでは入力）。 -/
  «特定継続的役務の第四十九条第二項第一号ロの政令で定める額» : Ref «取引» → Nat
  /-- 第三項第一号: 解除が当該連鎖販売取引に伴う特定負担に係る商品の引渡し又は権利の移転後であるか。 -/
  «特定負担に係る商品の引渡し又は権利の移転後の解除である» : Ref «取引» → Bool
  /-- 第三項第一号イ: 引渡しがされた当該商品又は移転がされた当該権利（当該連鎖販売契約に基づき販売が
  行われたものに限り、同法第四十条の二第二項により商品販売契約が解除されたものを除く。）の割賦
  販売価格に相当する額（円）。 -/
  «引渡しがされた商品又は移転がされた権利の割賦販売価格に相当する額» : Ref «取引» → Nat
  /-- 第三項第一号ロ: 提供された特定利益その他の金品（同法第四十条の二第二項により解除された商品販売
  契約に係る商品又は権利に係るものに限る。）に相当する額（円）。 -/
  «提供された特定利益その他の金品に相当する額» : Ref «取引» → Nat
  /-- 第三項第二号: 解除が当該連鎖販売取引に伴う特定負担に係る役務の提供開始後であるか。 -/
  «特定負担に係る役務の提供開始後の解除である» : Ref «取引» → Bool
  /-- 第三項第二号: 提供された当該役務（当該連鎖販売契約に基づき提供されたものに限る。）の対価に相当
  する額（円）。 -/
  «連鎖販売契約に基づき提供された役務の対価に相当する額» : Ref «取引» → Nat
  /-- 第二項: その契約について賦払金の支払の義務が履行されないか。 -/
  «契約について賦払金の支払の義務が履行されない» : Ref «取引» → Bool
  /-- 第二項: 既に支払われた賦払金の額（円）。 -/
  «既に支払われた賦払金の額» : Ref «取引» → Nat
attribute [provision "6/1", term "指定商品若しくは指定権利を販売する契約又は指定役務を提供する契約" en "contract for the sale of designated goods or rights or the provision of designated services (to which the claim relates)"] «割賦販売法».«第六条».«第六条の事実».«請求に係る契約»
attribute [provision "6/1", term "割賦販売業者" en "installment seller (who made the claim)"] «割賦販売法».«第六条».«第六条の事実».«請求をした者»
attribute [provision "6/1", term "購入者又は役務の提供を受ける者" en "purchaser or service recipient (against whom the claim is made)"] «割賦販売法».«第六条».«第六条の事実».«請求の相手方»
attribute [provision "6/1", term "金銭の支払" en "payment of money (amount claimed)"] «割賦販売法».«第六条».«第六条の事実».«請求する額»
attribute [provision "6/1", term "遅延" en "delay (number of days of delay for the damages)"] «割賦販売法».«第六条».«第六条の事実».«遅延の日数»
attribute [provision "6/1", term "法定利率" en "statutory interest rate (facts determining it)"] «割賦販売法».«第六条».«第六条の事実».«遅延損害金の法定利率の判定»
attribute [provision "6/1", term "解除された" en "has been cancelled"] «割賦販売法».«第六条».«第六条の事実».«契約が解除された»
attribute [provision "6/1/4", term "当該役務を提供する契約の同法第四十九条第一項の規定に基づく解除" en "cancellation of the service contract under Article 49(1) of that Act"] «割賦販売法».«第六条».«第六条の事実».«同法第四十九条第一項の規定に基づく解除»
attribute [provision "6/3", term "当該契約が同法第四十条の二第一項の規定により解除され" en "the contract has been cancelled under Article 40-2(1) of that Act"] «割賦販売法».«第六条».«第六条の事実».«同法第四十条の二第一項の規定により解除された»
attribute [provision "6/4", term "当該契約が同項の規定により解除され" en "the contract has been cancelled under that paragraph"] «割賦販売法».«第六条».«第六条の事実».«同法第四十条の二第二項の規定により解除された»
attribute [provision "6/1", term "次の各号に掲げる場合" en "which of the cases listed in the items applies"] «割賦販売法».«第六条».«第六条の事実».«解除の時の返還等の状況»
attribute [provision "6/1/3", term "契約の締結及び履行のために通常要する費用の額" en "amount of expenses normally required for concluding and performing the contract"] «割賦販売法».«第六条».«第六条の事実».«契約の締結及び履行のために通常要する費用の額»
attribute [provision "6/1/4", term "特定継続的役務" en "specified continuous service"] «割賦販売法».«第六条».«第六条の事実».«特定商取引に関する法律第四十一条第二項の特定継続的役務に該当する»
attribute [provision "6/4", term "商品販売契約" en "goods sales contract"] «割賦販売法».«第六条».«第六条の事実».«特定商取引に関する法律第四十条の二第二項の商品販売契約に該当する»
attribute [provision "6/1/4", term "契約の締結及び履行のために通常要する費用の額として当該役務ごとに同条第二項第二号の政令で定める額" en "amount specified for each service by Cabinet Order under paragraph (2)(ii) of that Article as the expenses normally required for concluding and performing the contract"] «割賦販売法».«第六条».«第六条の事実».«特定継続的役務の第四十九条第二項第二号の政令で定める額»
attribute [provision "6/1/6/2", term "当該役務を提供する契約の解除によつて通常生ずる損害の額として当該役務ごとに同条第二項第一号ロの政令で定める額" en "amount specified for each service by Cabinet Order under paragraph (2)(i)(b) of that Article as the damage normally arising from cancellation of the service contract"] «割賦販売法».«第六条».«第六条の事実».«特定継続的役務の第四十九条第二項第一号ロの政令で定める額»
attribute [provision "6/3/1", term "当該連鎖販売契約の解除が当該連鎖販売取引に伴う特定商取引に関する法律第三十三条第一項に規定する特定負担（次号、第三十五条の三の十一及び第三十五条の三の十四において「特定負担」という。）に係る商品の引渡し又は権利の移転後である" en "the cancellation of the multilevel marketing contract is after delivery of goods or transfer of rights involved in the specified burden"] «割賦販売法».«第六条».«第六条の事実».«特定負担に係る商品の引渡し又は権利の移転後の解除である»
attribute [provision "6/3/1/1", term "引渡しがされた当該商品又は移転がされた当該権利（当該連鎖販売契約に基づき販売が行われた商品又は権利に限り、特定商取引に関する法律第四十条の二第二項の規定により当該商品又は当該権利に係る同項に規定する商品販売契約が解除されたものを除く。）の割賦販売価格に相当する額" en "installment sale price of the goods delivered or rights transferred (limited to those sold under the multilevel marketing contract, excluding those whose goods sales contract was cancelled)"] «割賦販売法».«第六条».«第六条の事実».«引渡しがされた商品又は移転がされた権利の割賦販売価格に相当する額»
attribute [provision "6/3/1/2", term "提供された特定商取引に関する法律第三十三条第一項に規定する特定利益（第三十五条の三の十四において「特定利益」という。）その他の金品（同法第四十条の二第二項の規定により解除された同項に規定する商品販売契約に係る商品又は権利に係るものに限る。）に相当する額" en "value of the specified profit and other money or goods provided (limited to those relating to goods or rights of a cancelled goods sales contract)"] «割賦販売法».«第六条».«第六条の事実».«提供された特定利益その他の金品に相当する額»
attribute [provision "6/3/2", term "当該連鎖販売契約の解除が当該連鎖販売取引に伴う特定負担に係る役務の提供開始後である" en "the cancellation of the multilevel marketing contract is after the start of the services involved in the specified burden"] «割賦販売法».«第六条».«第六条の事実».«特定負担に係る役務の提供開始後の解除である»
attribute [provision "6/3/2", term "提供された当該役務（当該連鎖販売契約に基づき提供されたものに限る。）の対価に相当する額" en "value of the services provided (limited to those provided under the multilevel marketing contract)"] «割賦販売法».«第六条».«第六条の事実».«連鎖販売契約に基づき提供された役務の対価に相当する額»
attribute [provision "6/2", term "賦払金の支払の義務が履行されない" en "the obligation to pay the installments is not performed"] «割賦販売法».«第六条».«第六条の事実».«契約について賦払金の支払の義務が履行されない»
attribute [provision "6/2", term "既に支払われた賦払金の額" en "amount of installments already paid"] «割賦販売法».«第六条».«第六条の事実».«既に支払われた賦払金の額»

/-! ## 特定商取引に関する法律の語（placeholder） -/

-- PLACEHOLDER 351AC0000000057:41/2 «特定継続的役務»
/-- 特定商取引に関する法律第四十一条第二項に規定する特定継続的役務。同法が符号化されるまでは
入力による。 -/
@[provision "6/1/4", term "特定継続的役務" en "specified continuous service" status "external"]
def «特定継続的役務» (w : «第六条の事実») (t : Ref «取引») : Prop :=
  w.«特定商取引に関する法律第四十一条第二項の特定継続的役務に該当する» t = true

instance (w : «第六条の事実») (t : Ref «取引») : Decidable («特定継続的役務» w t) := by
  unfold «特定継続的役務»; infer_instance

-- PLACEHOLDER 351AC0000000057:40_2/2 «商品販売契約»
/-- 特定商取引に関する法律第四十条の二第二項に規定する商品販売契約。同法が符号化されるまでは
入力による。 -/
@[provision "6/4", term "商品販売契約" en "goods sales contract (multilevel marketing)"
  status "external"]
def «商品販売契約» (w : «第六条の事実») (t : Ref «取引») : Prop :=
  w.«特定商取引に関する法律第四十条の二第二項の商品販売契約に該当する» t = true

instance (w : «第六条の事実») (t : Ref «取引») : Decidable («商品販売契約» w t) := by
  unfold «商品販売契約»; infer_instance

/-- 特定商取引に関する法律第三十七条第二項に規定する連鎖販売契約（連鎖販売業に係る連鎖販売取引
についての契約。第八条の定義を同じ取引について呼ぶ。）。 -/
@[provision "6/3", term "特定商取引に関する法律第三十七条第二項に規定する連鎖販売契約" en "multilevel marketing contract under Article 37(2) of the Act on Specified Commercial Transactions"]
def «連鎖販売契約» (w : «第六条の事実») (t : Ref «取引») : Prop :=
  «連鎖販売業に係る連鎖販売取引についての契約» w.«to適用除外に係る事実» t

instance (w : «第六条の事実») (t : Ref «取引») : Decidable («連鎖販売契約» w t) := by
  unfold «連鎖販売契約»; infer_instance

-- PLACEHOLDER 351AC0000000057:49/2 «第四十九条第二項第二号の政令で定める額»
/-- 第一項第四号: 契約の締結及び履行のために通常要する費用の額として当該役務ごとに特定商取引に
関する法律第四十九条第二項第二号の政令で定める額。 -/
@[provision "6/1/4", term "契約の締結及び履行のために通常要する費用の額として当該役務ごとに同条第二項第二号の政令で定める額"
  en "amount specified for each service by Cabinet Order under Art. 49(2)(ii) of the Specified Commercial Transactions Act as the expenses normally required for concluding and performing the contract"
  status "external"]
def «第四十九条第二項第二号の政令で定める額» (w : «第六条の事実») (t : Ref «取引») : Nat :=
  w.«特定継続的役務の第四十九条第二項第二号の政令で定める額» t

-- PLACEHOLDER 351AC0000000057:49/2/1 «第四十九条第二項第一号ロの政令で定める額»
/-- 第一項第六号ロ: 当該役務を提供する契約の解除によつて通常生ずる損害の額として当該役務ごとに
特定商取引に関する法律第四十九条第二項第一号ロの政令で定める額。 -/
@[provision "6/1/6/2", term "当該役務を提供する契約の解除によつて通常生ずる損害の額として当該役務ごとに同条第二項第一号ロの政令で定める額"
  en "amount specified for each service by Cabinet Order under Art. 49(2)(i)(b) of the Specified Commercial Transactions Act as the damage normally arising from cancellation of the service contract"
  status "external"]
def «第四十九条第二項第一号ロの政令で定める額» (w : «第六条の事実») (t : Ref «取引») : Nat :=
  w.«特定継続的役務の第四十九条第二項第一号ロの政令で定める額» t

-- PLACEHOLDER 351AC0000000057:33/1 «特定負担»
/-- 第三項第一号: 当該連鎖販売取引に伴う特定商取引に関する法律第三十三条第一項に規定する特定負担
（次号、第三十五条の三の十一及び第三十五条の三の十四において「特定負担」という。）に係る商品の
引渡し又は権利の移転後の解除である。 -/
@[provision "6/3/1", term "当該連鎖販売契約の解除が当該連鎖販売取引に伴う特定商取引に関する法律第三十三条第一項に規定する特定負担（次号、第三十五条の三の十一及び第三十五条の三の十四において「特定負担」という。）に係る商品の引渡し又は権利の移転後である" en "the cancellation of the multilevel marketing contract is after delivery of goods or transfer of rights involved in the specified burden" status "external"]
def «特定負担に係る商品の引渡し又は権利の移転後の解除» (w : «第六条の事実») (t : Ref «取引») : Prop :=
  w.«特定負担に係る商品の引渡し又は権利の移転後の解除である» t = true

instance (w : «第六条の事実») (t : Ref «取引») :
    Decidable («特定負担に係る商品の引渡し又は権利の移転後の解除» w t) := by
  unfold «特定負担に係る商品の引渡し又は権利の移転後の解除»; infer_instance

-- PLACEHOLDER 351AC0000000057:33/1 «特定利益»
/-- 第三項第一号ロ: 提供された特定商取引に関する法律第三十三条第一項に規定する特定利益（第三十五条
の三の十四において「特定利益」という。）その他の金品に相当する額。 -/
@[provision "6/3/1/2", term "提供された特定商取引に関する法律第三十三条第一項に規定する特定利益（第三十五条の三の十四において「特定利益」という。）その他の金品（同法第四十条の二第二項の規定により解除された同項に規定する商品販売契約に係る商品又は権利に係るものに限る。）に相当する額" en "value of the specified profit and other money or goods provided (limited to those relating to goods or rights of a cancelled goods sales contract)" status "external"]
def «提供された特定利益その他の金品に相当する額» (w : «第六条の事実») (t : Ref «取引») : Nat :=
  w.«提供された特定利益その他の金品に相当する額» t

/-! ## 遅延損害金 -/

/-- 額 `a` に対する法定利率による遅延損害金の額（請求について、遅延の日数、一年を三百六十五日とする
日割り）。 -/
@[provision "6/1", term "法定利率による遅延損害金の額" en "amount of delay damages at the statutory interest rate"]
def «法定利率による遅延損害金の額» (w : «第六条の事実») (r : Ref «第六条の請求») (a : Rat) : Rat :=
  a * «民法».«法定利率» (w.«遅延損害金の法定利率の判定» r) * (((w.«遅延の日数» r : Nat) : Rat) / 365)

/-! ## 第三項・第四項に規定する場合 -/

/-- 第三項に規定する場合: 当該契約が特定商取引に関する法律第三十七条第二項に規定する連鎖販売契約
に該当する場合であつて、同法第四十条の二第一項の規定により解除された。 -/
@[provision "6/3", term "第二条第一項第一号に規定する割賦販売の方法により指定商品若しくは指定権利を販売する契約又は指定役務を提供する契約が特定商取引に関する法律第三十七条第二項に規定する連鎖販売契約に該当する場合であつて、当該契約が同法第四十条の二第一項の規定により解除された場合" en "where the contract is a multilevel marketing contract and has been cancelled under Article 40-2(1) of that Act"]
def «第三項に規定する場合» (w : «第六条の事実») (t : Ref «取引») : Prop :=
  w.«契約が解除された» t = true ∧ «連鎖販売契約» w t ∧
  w.«同法第四十条の二第一項の規定により解除された» t = true

instance (w : «第六条の事実») (t : Ref «取引») : Decidable («第三項に規定する場合» w t) := by
  unfold «第三項に規定する場合»; infer_instance

/-- 目的物が指定商品又は指定権利である（第四項）。 -/
@[provision "6/4", term "指定商品又は指定権利を販売する" en "selling designated goods or designated rights"]
def «指定商品又は指定権利を販売する» (m : «目的物») : Prop :=
  match m with
  | .«役務» _ => False
  | _ => «指定商品若しくは指定権利又は指定役務» m

instance (m : «目的物») : Decidable («指定商品又は指定権利を販売する» m) := by
  unfold «指定商品又は指定権利を販売する»; split <;> infer_instance

/-- 第四項に規定する場合: 指定商品又は指定権利を販売する契約が特定商取引に関する法律第四十条の二
第二項に規定する商品販売契約に該当する場合であつて、同項の規定により解除された。 -/
@[provision "6/4", term "第二条第一項第一号に規定する割賦販売の方法により指定商品又は指定権利を販売する契約が特定商取引に関する法律第四十条の二第二項に規定する商品販売契約に該当する場合であつて、当該契約が同項の規定により解除された場合" en "where the contract for the sale of designated goods or rights is a goods sales contract and has been cancelled under that paragraph"]
def «第四項に規定する場合» (w : «第六条の事実») (t : Ref «取引») : Prop :=
  w.«契約が解除された» t = true ∧
  «指定商品又は指定権利を販売する» (w.«取引の目的物» t) ∧ «商品販売契約» w t ∧
  w.«同法第四十条の二第二項の規定により解除された» t = true

instance (w : «第六条の事実») (t : Ref «取引») : Decidable («第四項に規定する場合» w t) := by
  unfold «第四項に規定する場合»; infer_instance

/-! ## 第一項 -/

/-- 第一項第四号・第六号: 当該役務が特定継続的役務に該当する場合であつて、当該役務を提供する契約の
特定商取引に関する法律第四十九条第一項の規定に基づく解除である。 -/
@[provision "6/1/4", term "当該役務が特定商取引に関する法律（昭和五十一年法律第五十七号）第四十一条第二項に規定する特定継続的役務に該当する場合であつて、当該役務を提供する契約の同法第四十九条第一項の規定に基づく解除" en "the services are specified continuous services and the service contract is cancelled under Article 49(1) of that Act"]
def «特定継続的役務の第四十九条第一項の解除» (w : «第六条の事実») (t : Ref «取引») : Prop :=
  «割賦販売の目的物が役務である» w.«to取引の事実» t ∧
  w.«同法第四十九条第一項の規定に基づく解除» t = true ∧
  «特定継続的役務» w t

instance (w : «第六条の事実») (t : Ref «取引») :
    Decidable («特定継続的役務の第四十九条第一項の解除» w t) := by
  unfold «特定継続的役務の第四十九条第一項の解除»; infer_instance

/-- 第一項第一号: 当該商品又は当該権利が返還された場合: 当該商品の通常の使用料の額又は当該権利の
行使により通常得られる利益に相当する額（当該商品又は当該権利の割賦販売価格に相当する額から返還
された時における価額を控除した額がそれを超えるときは、その額）。この場合でなければ none。 -/
@[provision "6/1/1", term "当該商品又は当該権利が返還された場合当該商品の通常の使用料の額又は当該権利の行使により通常得られる利益に相当する額（当該商品又は当該権利の割賦販売価格に相当する額から当該商品又は当該権利の返還された時における価額を控除した額が通常の使用料の額又は当該権利の行使により通常得られる利益に相当する額を超えるときは、その額）" en "where the goods or rights have been returned: the normal usage fee or the profit normally obtained by exercising the rights (or, if larger, the installment sale price less the value at return)"]
def «第一項第一号» (w : «第六条の事実») (t : Ref «取引») : Option Nat :=
  match w.«解除の時の返還等の状況» t with
  | .«商品又は権利が返還された» u v =>
      («割賦販売価格» w.«to割賦販売の価格の事実» t).map (fun p => max u (p - v))
  | _ => none

/-- 第一項第二号: 当該商品又は当該権利が返還されない場合: 当該商品又は当該権利の割賦販売価格に
相当する額。この場合でなければ none。 -/
@[provision "6/1/2", term "当該商品又は当該権利が返還されない場合当該商品又は当該権利の割賦販売価格に相当する額" en "where the goods or rights are not returned: the installment sale price of the goods or rights"]
def «第一項第二号» (w : «第六条の事実») (t : Ref «取引») : Option Nat :=
  match w.«解除の時の返還等の状況» t with
  | .«商品又は権利が返還されない» => «割賦販売価格» w.«to割賦販売の価格の事実» t
  | _ => none

/-- 第一項第四号: 当該役務が特定継続的役務に該当する場合であつて、同法第四十九条第一項の規定に
基づく解除が当該役務の提供の開始前である場合: 契約の締結及び履行のために通常要する費用の額として
当該役務ごとに同条第二項第二号の政令で定める額。この場合でなければ none。 -/
@[provision "6/1/4", term "当該役務が特定商取引に関する法律（昭和五十一年法律第五十七号）第四十一条第二項に規定する特定継続的役務に該当する場合であつて、当該役務を提供する契約の同法第四十九条第一項の規定に基づく解除が当該役務の提供の開始前である場合契約の締結及び履行のために通常要する費用の額として当該役務ごとに同条第二項第二号の政令で定める額" en "where specified continuous services are cancelled under Article 49(1) before they start: the amount specified by Cabinet Order as the expenses normally required for concluding and performing the contract"]
def «第一項第四号» (w : «第六条の事実») (t : Ref «取引») : Option Nat :=
  if «特定継続的役務の第四十九条第一項の解除» w t then
    match w.«解除の時の返還等の状況» t with
    | .«引渡し等の前に解除された» => some («第四十九条第二項第二号の政令で定める額» w t)
    | _ => none
  else none

/-- 第一項第三号: 解除が当該商品の引渡し若しくは当該権利の移転又は当該役務の提供の開始前である場合
（次号に掲げる場合を除く。）: 契約の締結及び履行のために通常要する費用の額。この場合でなければ
none。 -/
@[provision "6/1/3", term "当該商品又は当該権利を販売する契約又は当該役務を提供する契約の解除が当該商品の引渡し若しくは当該権利の移転又は当該役務の提供の開始前である場合（次号に掲げる場合を除く。）契約の締結及び履行のために通常要する費用の額" en "where the contract is cancelled before delivery, transfer or start of the services (except the next item): the expenses normally required for concluding and performing the contract"]
def «第一項第三号» (w : «第六条の事実») (t : Ref «取引») : Option Nat :=
  match w.«解除の時の返還等の状況» t with
  | .«引渡し等の前に解除された» =>
      if («第一項第四号» w t).isNone then some (w.«契約の締結及び履行のために通常要する費用の額» t)
      else none
  | _ => none

/-- 第一項第六号イ: 提供された当該役務の対価に相当する額 `a` に、当該役務の割賦提供価格に相当する
額から当該役務の現金提供価格に相当する額を控除した額を加算した額。 -/
@[provision "6/1/6/1", term "提供された当該役務の対価に相当する額に、当該役務の割賦提供価格に相当する額から当該役務の現金提供価格に相当する額を控除した額を加算した額" en "the value of the services provided plus the installment service price less the cash service price"]
def «第一項第六号イ» (w : «第六条の事実») (t : Ref «取引») (a : Nat) : Option Nat :=
  («割賦提供価格» w.«to割賦販売の価格の事実» t).bind
    (fun p => («現金提供価格» w.«to割賦販売の価格の事実» t).map (fun q => a + (p - q)))

/-- 第一項第六号: 当該役務が特定継続的役務に該当する場合であつて、同法第四十九条第一項の規定に
基づく解除が当該役務の提供の開始後である場合: イ及びロの額を合算した額。この場合でなければ none。 -/
@[provision "6/1/6", term "当該役務が特定商取引に関する法律第四十一条第二項に規定する特定継続的役務に該当する場合であつて、当該役務を提供する契約の同法第四十九条第一項の規定に基づく解除が当該役務の提供の開始後である場合次の額を合算した額" en "where specified continuous services are cancelled under Article 49(1) after they start: the sum of the following amounts"]
def «第一項第六号» (w : «第六条の事実») (t : Ref «取引») : Option Nat :=
  if «特定継続的役務の第四十九条第一項の解除» w t then
    match w.«解除の時の返還等の状況» t with
    | .«役務の提供の開始後に解除された» a =>
        («第一項第六号イ» w t a).map (fun i => i + «第四十九条第二項第一号ロの政令で定める額» w t)
    | _ => none
  else none

/-- 第一項第五号: 当該役務を提供する契約の解除が当該役務の提供の開始後である場合（次号に掲げる
場合を除く。）: 提供された当該役務の対価に相当する額に、当該役務の割賦提供価格に相当する額から
当該役務の現金提供価格に相当する額を控除した額を加算した額。この場合でなければ none。 -/
@[provision "6/1/5", term "当該役務を提供する契約の解除が当該役務の提供の開始後である場合（次号に掲げる場合を除く。）提供された当該役務の対価に相当する額に、当該役務の割賦提供価格に相当する額から当該役務の現金提供価格に相当する額を控除した額を加算した額" en "where the service contract is cancelled after the services start (except the next item): the value of the services provided plus the installment service price less the cash service price"]
def «第一項第五号» (w : «第六条の事実») (t : Ref «取引») : Option Nat :=
  match w.«解除の時の返還等の状況» t with
  | .«役務の提供の開始後に解除された» a =>
      if («第一項第六号» w t).isNone then
        («割賦提供価格» w.«to割賦販売の価格の事実» t).bind
          (fun p => («現金提供価格» w.«to割賦販売の価格の事実» t).map (fun q => a + (p - q)))
      else none
  | _ => none

/-- 第一項: 次の各号に掲げる場合に応じ当該各号に定める額（当たる号の額）。場合が目的物に合わない
ときは none。 -/
@[provision "6/1", term "次の各号に掲げる場合に応じ当該各号に定める額" en "the amount specified in each item for the case listed in it"]
def «第一項の各号に定める額» (w : «第六条の事実») (t : Ref «取引») : Option Nat :=
  ((((«第一項第一号» w t).orElse fun _ => «第一項第二号» w t).orElse fun _ => «第一項第三号» w t).orElse
    fun _ => «第一項第四号» w t).orElse fun _ =>
      («第一項第五号» w t).orElse fun _ => «第一項第六号» w t

/-- 第一項: 第二条第一項第一号に規定する割賦販売の方法による契約が解除された場合（第三項及び第四項
に規定する場合を除く。）に、各号に定める額にこれに対する法定利率による遅延損害金の額を加算した
金額（上限）。該当しないときは none。 -/
@[provision "6/1", term "第二条第一項第一号に規定する割賦販売の方法により指定商品若しくは指定権利を販売する契約又は指定役務を提供する契約が解除された場合（第三項及び第四項に規定する場合を除く。）には、損害賠償額の予定又は違約金の定めがあるときにおいても、次の各号に掲げる場合に応じ当該各号に定める額にこれに対する法定利率による遅延損害金の額を加算した金額" en "where the contract is cancelled (other than in the cases of paragraphs (3) and (4)), even if liquidated damages or a penalty are agreed, the amount specified in the items plus delay damages on it at the statutory rate"]
def «第一項の上限額» (w : «第六条の事実») («請求» : Ref «第六条の請求») : Option Rat :=
  if w.«契約が解除された» (w.«請求に係る契約» «請求») = true ∧
      ¬ «第三項に規定する場合» w (w.«請求に係る契約» «請求») ∧
      ¬ «第四項に規定する場合» w (w.«請求に係る契約» «請求») then
    («第一項の各号に定める額» w (w.«請求に係る契約» «請求»)).map
      (fun a => (Nat.cast a : Rat) + «法定利率による遅延損害金の額» w «請求» (Nat.cast a))
  else none

/-- 第一項: 割賦販売業者は、第二条第一項第一号に規定する割賦販売の方法により指定商品若しくは指定
権利を販売する契約又は指定役務を提供する契約（その者が販売業者等であるもの。第八条の適用除外に当たる
ものを除く。）が解除された場合（第三項及び第四項に規定する場合を除く。）には、損害賠償額の予定又は
違約金の定めがあるときにおいても、次の各号に掲げる場合に応じ当該各号に定める額にこれに対する法定
利率による遅延損害金の額を加算した金額を超える額の金銭の支払を購入者又は役務の提供を受ける者（その
契約の購入者等）に対して請求することができない。請求する額がその金額を超える（禁止に当たる）。 -/
@[provision "6/1", term "割賦販売業者は、第二条第一項第一号に規定する割賦販売の方法により指定商品若しくは指定権利を販売する契約又は指定役務を提供する契約が解除された場合（第三項及び第四項に規定する場合を除く。）には、損害賠償額の予定又は違約金の定めがあるときにおいても、次の各号に掲げる場合に応じ当該各号に定める額にこれに対する法定利率による遅延損害金の額を加算した金額を超える額の金銭の支払を購入者又は役務の提供を受ける者に対して請求することができない" en "where an installment sale contract is cancelled, the installment seller may not claim from the purchaser or service recipient more than the amount specified in the items plus delay damages at the statutory rate, even if liquidated damages or a penalty are agreed"]
def «第一項_請求することができない» (w : «第六条の事実») («割賦販売業者» : Ref «民法».«人»)
    («請求» : Ref «第六条の請求») : Prop :=
  ¬ «第八条の適用除外» w.«to適用除外に係る事実» (w.«請求に係る契約» «請求») ∧
  «割賦販売法».«割賦販売業者» w.«to割賦販売業者の事実» «割賦販売業者» ∧
  w.«請求をした者» «請求» = «割賦販売業者» ∧
  w.«販売業者等» (w.«請求に係る契約» «請求») = «割賦販売業者» ∧
  «割賦販売法».«第一項第一号» w.«to取引の事実» (w.«請求に係る契約» «請求») ∧
  w.«請求の相手方» «請求» = w.«購入者等» (w.«請求に係る契約» «請求») ∧
  ∃ m ∈ («第一項の上限額» w «請求»).toList, m < ((w.«請求する額» «請求» : Nat) : Rat)

instance (w : «第六条の事実») (p : Ref «民法».«人») (r : Ref «第六条の請求») :
    Decidable («第一項_請求することができない» w p r) := by
  unfold «第一項_請求することができない»; infer_instance

/-! ## 第二項 -/

/-- 第二項: 当該商品若しくは当該権利の割賦販売価格又は当該役務の割賦提供価格に相当する額。 -/
@[provision "6/2", term "当該商品若しくは当該権利の割賦販売価格又は当該役務の割賦提供価格に相当する額" en "the installment sale price of the goods or rights or the installment service price of the services"]
def «割賦販売価格又は割賦提供価格» (w : «第六条の事実») (t : Ref «取引») : Nat :=
  match «割賦販売価格» w.«to割賦販売の価格の事実» t, «割賦提供価格» w.«to割賦販売の価格の事実» t with
  | some p, _ => p
  | none, some p => p
  | none, none => 0

/-- 第二項: 前項の契約について賦払金の支払の義務が履行されない場合（契約が解除された場合を
除く。）に、割賦販売価格又は割賦提供価格に相当する額から既に支払われた賦払金の額を控除した額に
これに対する法定利率による遅延損害金の額を加算した金額（上限）。該当しないときは none。 -/
@[provision "6/2", term "前項の契約について賦払金の支払の義務が履行されない場合（契約が解除された場合を除く。）には、損害賠償額の予定又は違約金の定めがあるときにおいても、当該商品若しくは当該権利の割賦販売価格又は当該役務の割賦提供価格に相当する額から既に支払われた賦払金の額を控除した額にこれに対する法定利率による遅延損害金の額を加算した金額" en "where the installments under the contract are not paid (the contract not being cancelled), even if liquidated damages or a penalty are agreed, the installment price less the installments already paid plus delay damages on it at the statutory rate"]
def «第二項の上限額» (w : «第六条の事実») («請求» : Ref «第六条の請求») : Option Rat :=
  if w.«契約が解除された» (w.«請求に係る契約» «請求») = false ∧
      w.«契約について賦払金の支払の義務が履行されない» (w.«請求に係る契約» «請求») = true then
    some (((«割賦販売価格又は割賦提供価格» w (w.«請求に係る契約» «請求») -
        w.«既に支払われた賦払金の額» (w.«請求に係る契約» «請求») : Nat) : Rat) +
      «法定利率による遅延損害金の額» w «請求»
        ((«割賦販売価格又は割賦提供価格» w (w.«請求に係る契約» «請求») -
          w.«既に支払われた賦払金の額» (w.«請求に係る契約» «請求») : Nat) : Rat))
  else none

/-- 第二項: 割賦販売業者は、前項の契約について賦払金の支払の義務が履行されない場合（契約が解除
された場合を除く。）には、損害賠償額の予定又は違約金の定めがあるときにおいても、当該商品若しくは
当該権利の割賦販売価格又は当該役務の割賦提供価格に相当する額から既に支払われた賦払金の額を控除
した額にこれに対する法定利率による遅延損害金の額を加算した金額を超える額の金銭の支払を購入者又は
役務の提供を受ける者に対して請求することができない。 -/
@[provision "6/2", term "割賦販売業者は、前項の契約について賦払金の支払の義務が履行されない場合（契約が解除された場合を除く。）には、損害賠償額の予定又は違約金の定めがあるときにおいても、当該商品若しくは当該権利の割賦販売価格又は当該役務の割賦提供価格に相当する額から既に支払われた賦払金の額を控除した額にこれに対する法定利率による遅延損害金の額を加算した金額を超える額の金銭の支払を購入者又は役務の提供を受ける者に対して請求することができない" en "where the installments are not paid (the contract not being cancelled), the installment seller may not claim more than the installment price less the installments paid plus delay damages at the statutory rate, even if liquidated damages or a penalty are agreed"]
def «第二項_請求することができない» (w : «第六条の事実») («割賦販売業者» : Ref «民法».«人»)
    («請求» : Ref «第六条の請求») : Prop :=
  ¬ «第八条の適用除外» w.«to適用除外に係る事実» (w.«請求に係る契約» «請求») ∧
  «割賦販売法».«割賦販売業者» w.«to割賦販売業者の事実» «割賦販売業者» ∧
  w.«請求をした者» «請求» = «割賦販売業者» ∧
  w.«販売業者等» (w.«請求に係る契約» «請求») = «割賦販売業者» ∧
  «割賦販売法».«第一項第一号» w.«to取引の事実» (w.«請求に係る契約» «請求») ∧
  w.«請求の相手方» «請求» = w.«購入者等» (w.«請求に係る契約» «請求») ∧
  ∃ m ∈ («第二項の上限額» w «請求»).toList, m < ((w.«請求する額» «請求» : Nat) : Rat)

instance (w : «第六条の事実») (p : Ref «民法».«人») (r : Ref «第六条の請求») :
    Decidable («第二項_請求することができない» w p r) := by
  unfold «第二項_請求することができない»; infer_instance

/-! ## 第三項 -/

/-- 第三項第一号: 当該連鎖販売契約の解除が特定負担に係る商品の引渡し又は権利の移転後である場合:
イ及びロの額を合算した額。該当しないときは零。 -/
@[provision "6/3/1", term "当該連鎖販売契約の解除が当該連鎖販売取引に伴う特定商取引に関する法律第三十三条第一項に規定する特定負担（次号、第三十五条の三の十一及び第三十五条の三の十四において「特定負担」という。）に係る商品の引渡し又は権利の移転後である場合次の額を合算した額" en "where the cancellation is after delivery of goods or transfer of rights involved in the specified burden: the sum of the following amounts"]
def «第三項第一号» (w : «第六条の事実») (t : Ref «取引») : Nat :=
  if «特定負担に係る商品の引渡し又は権利の移転後の解除» w t then
    w.«引渡しがされた商品又は移転がされた権利の割賦販売価格に相当する額» t +
      «提供された特定利益その他の金品に相当する額» w t
  else 0

/-- 第三項第二号: 当該連鎖販売契約の解除が特定負担に係る役務の提供開始後である場合: 提供された
当該役務の対価に相当する額に、当該役務の割賦提供価格に相当する額から現金提供価格に相当する額を
控除した額を加算した額。該当しないときは零。 -/
@[provision "6/3/2", term "当該連鎖販売契約の解除が当該連鎖販売取引に伴う特定負担に係る役務の提供開始後である場合提供された当該役務（当該連鎖販売契約に基づき提供されたものに限る。）の対価に相当する額に、当該役務の割賦提供価格に相当する額から当該役務の現金提供価格に相当する額を控除した額を加算した額" en "where the cancellation is after the start of the services involved in the specified burden: the value of the services provided plus the installment service price less the cash service price"]
def «第三項第二号» (w : «第六条の事実») (t : Ref «取引») : Nat :=
  if w.«特定負担に係る役務の提供開始後の解除である» t = true then
    w.«連鎖販売契約に基づき提供された役務の対価に相当する額» t +
      ((«割賦提供価格» w.«to割賦販売の価格の事実» t).getD 0 -
        («現金提供価格» w.«to割賦販売の価格の事実» t).getD 0)
  else 0

/-- 第三項: 連鎖販売契約が同法第四十条の二第一項の規定により解除された場合に、契約の締結及び履行の
ために通常要する費用の額（次の各号のいずれかに該当する場合にあつては、当該額に当該各号に定める額を
加算した額）にこれに対する法定利率による遅延損害金の額を加算した金額（上限）。該当しないときは
none。 -/
@[provision "6/3", term "第二条第一項第一号に規定する割賦販売の方法により指定商品若しくは指定権利を販売する契約又は指定役務を提供する契約が特定商取引に関する法律第三十七条第二項に規定する連鎖販売契約に該当する場合であつて、当該契約が同法第四十条の二第一項の規定により解除された場合には、損害賠償額の予定又は違約金の定めがあるときにおいても、契約の締結及び履行のために通常要する費用の額（次の各号のいずれかに該当する場合にあつては、当該額に当該各号に掲げる場合に応じ当該各号に定める額を加算した額）にこれに対する法定利率による遅延損害金の額を加算した金額" en "where a multilevel marketing contract is cancelled under Article 40-2(1), even if liquidated damages or a penalty are agreed, the normal expenses (plus the amount of the applicable item) plus delay damages on it at the statutory rate"]
def «第三項の上限額» (w : «第六条の事実») («請求» : Ref «第六条の請求») : Option Rat :=
  if «第三項に規定する場合» w (w.«請求に係る契約» «請求») then
    some (((w.«契約の締結及び履行のために通常要する費用の額» (w.«請求に係る契約» «請求») +
        «第三項第一号» w (w.«請求に係る契約» «請求») +
        «第三項第二号» w (w.«請求に係る契約» «請求») : Nat) : Rat) +
      «法定利率による遅延損害金の額» w «請求»
        ((w.«契約の締結及び履行のために通常要する費用の額» (w.«請求に係る契約» «請求») +
          «第三項第一号» w (w.«請求に係る契約» «請求») +
          «第三項第二号» w (w.«請求に係る契約» «請求») : Nat) : Rat))
  else none

/-- 第三項: 割賦販売業者は、第二条第一項第一号に規定する割賦販売の方法により指定商品若しくは指定
権利を販売する契約又は指定役務を提供する契約が特定商取引に関する法律第三十七条第二項に規定する
連鎖販売契約に該当する場合であつて、当該契約が同法第四十条の二第一項の規定により解除された場合
には、…上限の金額を超える額の金銭の支払を購入者又は役務の提供を受ける者に対して請求することが
できない。 -/
@[provision "6/3", term "割賦販売業者は、第二条第一項第一号に規定する割賦販売の方法により指定商品若しくは指定権利を販売する契約又は指定役務を提供する契約が特定商取引に関する法律第三十七条第二項に規定する連鎖販売契約に該当する場合であつて、当該契約が同法第四十条の二第一項の規定により解除された場合には、損害賠償額の予定又は違約金の定めがあるときにおいても、契約の締結及び履行のために通常要する費用の額（次の各号のいずれかに該当する場合にあつては、当該額に当該各号に掲げる場合に応じ当該各号に定める額を加算した額）にこれに対する法定利率による遅延損害金の額を加算した金額を超える額の金銭の支払を購入者又は役務の提供を受ける者に対して請求することができない" en "where a multilevel marketing contract is cancelled under Article 40-2(1), the installment seller may not claim more than the normal expenses (plus the amount of the applicable item) plus delay damages at the statutory rate, even if liquidated damages or a penalty are agreed"]
def «第三項_請求することができない» (w : «第六条の事実») («割賦販売業者» : Ref «民法».«人»)
    («請求» : Ref «第六条の請求») : Prop :=
  ¬ «第八条の適用除外» w.«to適用除外に係る事実» (w.«請求に係る契約» «請求») ∧
  «割賦販売法».«割賦販売業者» w.«to割賦販売業者の事実» «割賦販売業者» ∧
  w.«請求をした者» «請求» = «割賦販売業者» ∧
  w.«販売業者等» (w.«請求に係る契約» «請求») = «割賦販売業者» ∧
  «割賦販売法».«第一項第一号» w.«to取引の事実» (w.«請求に係る契約» «請求») ∧
  w.«請求の相手方» «請求» = w.«購入者等» (w.«請求に係る契約» «請求») ∧
  ∃ m ∈ («第三項の上限額» w «請求»).toList, m < ((w.«請求する額» «請求» : Nat) : Rat)

instance (w : «第六条の事実») (p : Ref «民法».«人») (r : Ref «第六条の請求») :
    Decidable («第三項_請求することができない» w p r) := by
  unfold «第三項_請求することができない»; infer_instance

/-! ## 第四項 -/

/-- 第四項第一号: 当該商品若しくは当該権利が返還された場合又は当該商品販売契約の解除が当該商品の
引渡し若しくは当該権利の移転前である場合: 現金販売価格の十分の一に相当する額に、割賦販売価格に
相当する額から現金販売価格に相当する額を控除した額を加算した額。 -/
@[provision "6/4/1", term "当該商品若しくは当該権利が返還された場合又は当該商品販売契約の解除が当該商品の引渡し若しくは当該権利の移転前である場合当該商品又は当該権利の現金販売価格の十分の一に相当する額に、当該商品又は当該権利の割賦販売価格に相当する額から当該商品又は当該権利の現金販売価格に相当する額を控除した額を加算した額" en "where the goods or rights have been returned or the goods sales contract is cancelled before delivery or transfer: one tenth of the cash sale price plus the installment sale price less the cash sale price"]
def «第四項第一号» (w : «第六条の事実») (t : Ref «取引») : Option Rat :=
  match «現金販売価格» w.«to割賦販売の価格の事実» t, «割賦販売価格» w.«to割賦販売の価格の事実» t with
  | some q, some p => some ((Nat.cast q : Rat) / 10 + (Nat.cast (p - q) : Rat))
  | _, _ => none

/-- 第四項第二号: 当該商品又は当該権利が返還されない場合: 割賦販売価格に相当する額。 -/
@[provision "6/4/2", term "当該商品又は当該権利が返還されない場合当該商品又は当該権利の割賦販売価格に相当する額" en "where the goods or rights are not returned: the installment sale price of the goods or rights"]
def «第四項第二号» (w : «第六条の事実») (t : Ref «取引») : Option Rat :=
  match «割賦販売価格» w.«to割賦販売の価格の事実» t with
  | some p => some (Nat.cast p)
  | none => none

/-- 第四項: 商品販売契約が同項の規定により解除された場合に、次の各号に掲げる場合に応じ当該各号に
定める額にこれに対する法定利率による遅延損害金の額を加算した金額（上限）。該当しないときは none。 -/
@[provision "6/4", term "第二条第一項第一号に規定する割賦販売の方法により指定商品又は指定権利を販売する契約が特定商取引に関する法律第四十条の二第二項に規定する商品販売契約に該当する場合であつて、当該契約が同項の規定により解除された場合には、損害賠償額の予定又は違約金の定めがあるときにおいても、次の各号に掲げる場合に応じ当該各号に定める額にこれに対する法定利率による遅延損害金の額を加算した金額" en "where a goods sales contract is cancelled under that paragraph, even if liquidated damages or a penalty are agreed, the amount specified in the items plus delay damages on it at the statutory rate"]
def «第四項の上限額» (w : «第六条の事実») («請求» : Ref «第六条の請求») : Option Rat :=
  if «第四項に規定する場合» w (w.«請求に係る契約» «請求») then
    (match w.«解除の時の返還等の状況» (w.«請求に係る契約» «請求») with
      | .«商品又は権利が返還された» _ _ => «第四項第一号» w (w.«請求に係る契約» «請求»)
      | .«引渡し等の前に解除された» => «第四項第一号» w (w.«請求に係る契約» «請求»)
      | .«商品又は権利が返還されない» => «第四項第二号» w (w.«請求に係る契約» «請求»)
      | .«役務の提供の開始後に解除された» _ => none).map
      (fun a => a + «法定利率による遅延損害金の額» w «請求» a)
  else none

/-- 第四項: 割賦販売業者は、第二条第一項第一号に規定する割賦販売の方法により指定商品又は指定権利を
販売する契約が特定商取引に関する法律第四十条の二第二項に規定する商品販売契約に該当する場合であつ
て、当該契約が同項の規定により解除された場合には、…上限の金額を超える額の金銭の支払を購入者に
対して請求することができない。 -/
@[provision "6/4", term "割賦販売業者は、第二条第一項第一号に規定する割賦販売の方法により指定商品又は指定権利を販売する契約が特定商取引に関する法律第四十条の二第二項に規定する商品販売契約に該当する場合であつて、当該契約が同項の規定により解除された場合には、損害賠償額の予定又は違約金の定めがあるときにおいても、次の各号に掲げる場合に応じ当該各号に定める額にこれに対する法定利率による遅延損害金の額を加算した金額を超える額の金銭の支払を購入者に対して請求することができない" en "where a goods sales contract is cancelled under that paragraph, the installment seller may not claim from the purchaser more than the amount specified in the items plus delay damages at the statutory rate, even if liquidated damages or a penalty are agreed"]
def «第四項_請求することができない» (w : «第六条の事実») («割賦販売業者» : Ref «民法».«人»)
    («請求» : Ref «第六条の請求») : Prop :=
  ¬ «第八条の適用除外» w.«to適用除外に係る事実» (w.«請求に係る契約» «請求») ∧
  «割賦販売法».«割賦販売業者» w.«to割賦販売業者の事実» «割賦販売業者» ∧
  w.«請求をした者» «請求» = «割賦販売業者» ∧
  w.«販売業者等» (w.«請求に係る契約» «請求») = «割賦販売業者» ∧
  «割賦販売法».«第一項第一号» w.«to取引の事実» (w.«請求に係る契約» «請求») ∧
  w.«請求の相手方» «請求» = w.«購入者等» (w.«請求に係る契約» «請求») ∧
  ∃ m ∈ («第四項の上限額» w «請求»).toList, m < ((w.«請求する額» «請求» : Nat) : Rat)

instance (w : «第六条の事実») (p : Ref «民法».«人») (r : Ref «第六条の請求») :
    Decidable («第四項_請求することができない» w p r) := by
  unfold «第四項_請求することができない»; infer_instance

end «第六条»

end «割賦販売法»
