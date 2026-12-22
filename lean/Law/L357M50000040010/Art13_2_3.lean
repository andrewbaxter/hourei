import Horei
import Law.L356AC0000000059.Art10

/-! # 銀行法施行規則 第十三条の二の三（金融等デリバティブ取引）

法第十条第二項第十四号・第十五号が内閣府令に委ねる三つの事項を定める。

* 第一項: 第十四号の「類似する取引であつて内閣府令で定めるもの」（第一号 商品デリバティブ取引、第二号 国際協力
  排出削減量に係る取引、第三号 前二号の取引を成立させる権利の付与（オプション））。法第十条第二項第十四号に規定する
  取引（指標の数値の差に基づいて算出される金銭の授受を約する取引）であるか、又は本項の取引であるかを
  `«第十三条の二の三_金融等デリバティブ取引»` で示し、これを法第十条の `«金融等デリバティブ取引»` の defines と
  する。
* 第二項: 第十四号の「銀行の経営の健全性を損なうおそれがないと認められる取引として内閣府令で定めるもの」は前項
  各号に掲げるもの（defines `«健全性を損なうおそれがない取引»`）。
* 第三項: 第十五号の「内閣府令で定めるもの」（除外される媒介、取次ぎ又は代理）。defines `«第十五号の内閣府令で
  定める除外»`。

読み方（関係による符号化。`Horei.Relation`）:

* 取引は法第十条の実体 `«取引»`（`Ref «取引»`）であり、本条が問う事実はその取引についての事実である（状況
  `«第十三条の二の三の事実»` は `«第十条の事実»` を拡張する。）。第三号の取引については、権利を付与し対価を支払う
  ことを約する取引であるかを問い、成立させることができる取引も一の取引（実体）として、その取引について第一号・
  第二号を判断する。
* 第一号・第二号の本文（当事者が数量を定めた商品又は国際協力排出削減量について相場に基づき金銭の支払を相互に約する
  取引その他これに類似する取引であるか）、売買取引であるか、決済の終了後に保有することとならないか、保管又は運搬に
  伴い発生しうる危険を負担しないかは、各号の文言ごとに取引についての事実として問う。差金の授受によつて決済されるかは
  法第十条第二項第十六号のために同条の状況が問う事実（`«差金の授受によつて決済される»`）であり、本条の
  第一号イ・第二号イもこれを読む。
* 第二項は前項各号に掲げる取引とする（前項各号の取引はいずれも金融等デリバティブ取引である。）。
* 第三項は、金融等デリバティブ取引の媒介、取次ぎ又は代理の業務（法第十条の実体 `«業務»`）について、その業務に
  係る取引（`«業務に係る取引»`）の事実で判断する。
* 未符号化の他の法律の概念（PLACEHOLDER）: 商品先物取引法の上場商品構成物品等（第十五条第一項第一号。現行の同法
  では「上場商品構成品等」）、商品市場（第二条第九項）、同条第十四項各号の取引。地球温暖化対策の推進に関する法律
  第二条第八項の国際協力排出削減量は、第二号本文の事実の問いに含める。
-/


open Horei «銀行法»

namespace «銀行法施行規則»

instrument "357M50000040010" "357M50000040010_20260930_508M60000002086" "府省令" "銀行法施行規則"

/-! ## 事実 -/

/-- 本条の判断に必要な、取引（法第十条の `«取引»`）についての事実。 -/
@[provision "13_2_3", situation]
structure «第十三条の二の三の事実» extends «第十条の事実» where
  /-- 第一項（法第十条第二項第十四号）: 同号に規定する取引（金利、通貨の価格、商品の価格、国際協力排出削減量の価格
  その他の指標の数値としてあらかじめ当事者間で約定された数値と将来の一定の時期における現実の当該指標の数値の差に
  基づいて算出される金銭の授受を約する取引）であるか。 -/
  «第十三条の二の三_指標の数値の差に基づいて算出される金銭の授受を約する取引である» : Ref «取引» → Bool
  /-- 第一項第三号: 権利を相手方が当事者の一方に付与し、当事者の一方がこれに対して対価を支払うことを約する取引その他
  これに類似する取引であるか。 -/
  «第十三条の二の三_権利を付与し対価を支払うことを約する取引である» : Ref «取引» → Bool
  /-- 第一項第三号: 権利の行使により当事者間において成立させることができる取引（権利を付与する取引である場合に
  限つて問う。）。 -/
  «第十三条の二の三_成立させることができる取引» : Ref «取引» → Ref «取引»
  /-- 第一項第一号: 当事者が数量を定めた商品について当該当事者間で取り決めた商品相場に基づき金銭の支払を相互に約する
  取引その他これに類似する取引であるか。 -/
  «第十三条の二の三_相場に基づき金銭の支払を相互に約する取引又はこれに類似する取引である» : Ref «取引» → Bool
  /-- 第一項第二号: 当事者が数量を定めた国際協力排出削減量について当該当事者間で取り決めた国際協力排出削減量の相場に
  基づき金銭の支払を相互に約する取引その他これに類似する取引であるか。 -/
  «第十三条の二の三_国際協力排出削減量の相場に基づき金銭の支払を相互に約する取引又はこれに類似する取引である» :
    Ref «取引» → Bool
  /-- 第一項第一号ロ: 商品及びその対価の授受を約する売買取引であるか。 -/
  «第十三条の二の三_対象及びその対価の授受を約する売買取引である» : Ref «取引» → Bool
  /-- 第一項第一号ロ(1): 当該売買取引に係る商品を決済の終了後に保有することとならないか（売買取引である場合に限つて
  問う。）。 -/
  «第十三条の二の三_決済の終了後に保有することとならない» : Ref «取引» → Bool
  /-- 第一項第一号ロ(2): 当該売買取引に係る商品の保管又は運搬に伴い発生しうる危険を負担しないか（売買取引で
  ある場合に限つて問う。）。 -/
  «第十三条の二の三_保管又は運搬に伴い発生しうる危険を負担しない» : Ref «取引» → Bool
  /-- 第一項第二号ロ: 国際協力排出削減量及びその対価の授受を約する売買取引であるか。 -/
  «第十三条の二の三_国際協力排出削減量及びその対価の授受を約する売買取引である» : Ref «取引» → Bool
  /-- 第一項第二号ロ: 当該売買取引に係る国際協力排出削減量を決済の終了後に保有することとならないか（売買取引である
  場合に限つて問う。）。 -/
  «第十三条の二の三_国際協力排出削減量を決済の終了後に保有することとならない» : Ref «取引» → Bool
  /-- 第三項: 取引の対象が上場商品構成物品等（商品先物取引法第十五条第一項第一号に規定する上場商品構成物品等）
  であるか。 -/
  «第十三条の二の三_上場商品構成物品等について行う» : Ref «取引» → Bool
  /-- 第三項: 商品市場（同法第二条第九項に規定する商品市場）における相場を利用して行う取引であるか。 -/
  «第十三条の二の三_商品市場における相場を利用して行う» : Ref «取引» → Bool
  /-- 第三項: 同法第二条第十四項第一号から第三号まで及び第四号（ニを除く。）に掲げる取引であるか。 -/
  «第十三条の二の三_商品先物取引法第二条第十四項第一号から第三号まで及び第四号に掲げる取引である» : Ref «取引» → Bool
attribute [provision "13_2_3/1", term "法第十条第二項第十四号に規定する" en "is a transaction provided for in Article 10(2)(xiv) of the Act (promising payment of money calculated from the difference between agreed and actual values of an index)"] «銀行法施行規則».«第十三条の二の三の事実».«第十三条の二の三_指標の数値の差に基づいて算出される金銭の授受を約する取引である»
attribute [provision "13_2_3/1/3", term "権利を相手方が当事者の一方に付与し、当事者の一方がこれに対して対価を支払うことを約する取引その他これに類似する取引" en "a transaction in which the counterparty grants one party the right and that party promises to pay consideration for it, or a similar transaction"] «銀行法施行規則».«第十三条の二の三の事実».«第十三条の二の三_権利を付与し対価を支払うことを約する取引である»
attribute [provision "13_2_3/1/3", term "当事者の一方の意思表示により当事者間において前二号に掲げる取引を成立させることができる" en "the transaction under the preceding two items that can be brought into existence between the parties by the declaration of intention of one party"] «銀行法施行規則».«第十三条の二の三の事実».«第十三条の二の三_成立させることができる取引»
attribute [provision "13_2_3/1/1", term "当事者が数量を定めた商品について当該当事者間で取り決めた商品相場に基づき金銭の支払を相互に約する取引その他これに類似する取引" en "a transaction in which the parties mutually promise to pay money based on a commodity price agreed between them for a commodity whose quantity they have fixed, or a similar transaction"] «銀行法施行規則».«第十三条の二の三の事実».«第十三条の二の三_相場に基づき金銭の支払を相互に約する取引又はこれに類似する取引である»
attribute [provision "13_2_3/1/2", term "当事者が数量を定めた国際協力排出削減量（地球温暖化対策の推進に関する法律（平成十年法律第百十七号）第二条第八項に規定する国際協力排出削減量その他これに類似するものをいう。以下同じ。）について当該当事者間で取り決めた国際協力排出削減量の相場に基づき金銭の支払を相互に約する取引その他これに類似する取引" en "a transaction in which the parties mutually promise to pay money based on a market price of international cooperative emission reductions (as defined in Article 2(8) of the Act on Promotion of Global Warming Countermeasures, or similar) agreed between them for a quantity they have fixed, or a similar transaction"] «銀行法施行規則».«第十三条の二の三の事実».«第十三条の二の三_国際協力排出削減量の相場に基づき金銭の支払を相互に約する取引又はこれに類似する取引である»
attribute [provision "13_2_3/1/1/2", term "商品及びその対価の授受を約する売買取引" en "a sale promising delivery of the commodity and payment of its price"] «銀行法施行規則».«第十三条の二の三の事実».«第十三条の二の三_対象及びその対価の授受を約する売買取引である»
attribute [provision "13_2_3/1/1/2/1", term "当該売買取引に係る商品を決済の終了後に保有することとならないこと" en "that the commodity of the sale will not be held after settlement"] «銀行法施行規則».«第十三条の二の三の事実».«第十三条の二の三_決済の終了後に保有することとならない»
attribute [provision "13_2_3/1/1/2/2", term "当該売買取引に係る商品の保管又は運搬に伴い発生しうる危険を負担しないこと" en "that the risks that may arise from storage or transport of the commodity of the sale are not borne"] «銀行法施行規則».«第十三条の二の三の事実».«第十三条の二の三_保管又は運搬に伴い発生しうる危険を負担しない»
attribute [provision "13_2_3/1/2/2", term "国際協力排出削減量及びその対価の授受を約する売買取引" en "a sale promising delivery of international cooperative emission reductions and payment of their price"] «銀行法施行規則».«第十三条の二の三の事実».«第十三条の二の三_国際協力排出削減量及びその対価の授受を約する売買取引である»
attribute [provision "13_2_3/1/2/2", term "当該売買取引に係る国際協力排出削減量を決済の終了後に保有することとならない" en "does not result in holding the emission reductions of the sale after settlement"] «銀行法施行規則».«第十三条の二の三の事実».«第十三条の二の三_国際協力排出削減量を決済の終了後に保有することとならない»
attribute [provision "13_2_3/3", term "上場商品構成物品等（商品先物取引法（昭和二十五年法律第二百三十九号）第十五条第一項第一号に規定する上場商品構成物品等をいう。）について" en "concerning listed commodity components (as provided in Article 15(1)(i) of the Commodity Derivatives Act)"] «銀行法施行規則».«第十三条の二の三の事実».«第十三条の二の三_上場商品構成物品等について行う»
attribute [provision "13_2_3/3", term "商品市場（同法第二条第九項に規定する商品市場をいう。）における相場を利用して行う" en "carried out using quotations on a commodity market (as provided in Article 2(9) of that Act)"] «銀行法施行規則».«第十三条の二の三の事実».«第十三条の二の三_商品市場における相場を利用して行う»
attribute [provision "13_2_3/3", term "同法第二条第十四項第一号から第三号まで及び第四号（ニを除く。）に掲げる取引" en "transactions listed in Article 2(14)(i) to (iii) and (iv) (excluding (d)) of that Act"] «銀行法施行規則».«第十三条の二の三の事実».«第十三条の二の三_商品先物取引法第二条第十四項第一号から第三号まで及び第四号に掲げる取引である»

/-! ## 他の法律の概念 -/

-- PLACEHOLDER 325AC0000000239:15/1/1 «第十三条の二の三_上場商品構成物品等»
/-- 第三項: 上場商品構成物品等（商品先物取引法第十五条第一項第一号。同法は未符号化であり、入力による。）について
行う。 -/
@[provision "13_2_3/3", term "上場商品構成物品等（商品先物取引法（昭和二十五年法律第二百三十九号）第十五条第一項第一号に規定する上場商品構成物品等をいう。）について"
    en "concerning listed commodity components" status "external"]
def «第十三条の二の三_上場商品構成物品等» (w : «第十三条の二の三の事実») (t : Ref «取引») : Prop :=
  w.«第十三条の二の三_上場商品構成物品等について行う» t = true

instance (w : «第十三条の二の三の事実») (t : Ref «取引») : Decidable («第十三条の二の三_上場商品構成物品等» w t) := by
  unfold «第十三条の二の三_上場商品構成物品等»; infer_instance

-- PLACEHOLDER 325AC0000000239:2/9 «第十三条の二の三_商品市場における相場を利用して行う»
/-- 第三項: 商品市場（商品先物取引法第二条第九項。同法は未符号化であり、入力による。）における相場を利用して
行う。 -/
@[provision "13_2_3/3", term "商品市場（同法第二条第九項に規定する商品市場をいう。）における相場を利用して行う"
    en "carried out using quotations on a commodity market" status "external"]
def «第十三条の二の三_商品市場における相場を利用して行う» (w : «第十三条の二の三の事実») (t : Ref «取引») : Prop :=
  w.«第十三条の二の三_商品市場における相場を利用して行う» t = true

instance (w : «第十三条の二の三の事実») (t : Ref «取引») :
    Decidable («第十三条の二の三_商品市場における相場を利用して行う» w t) := by
  unfold «第十三条の二の三_商品市場における相場を利用して行う»; infer_instance

-- PLACEHOLDER 325AC0000000239:2/14 «第十三条の二の三_商品先物取引法第二条第十四項第一号から第三号まで及び第四号の取引»
/-- 第三項: 商品先物取引法第二条第十四項第一号から第三号まで及び第四号（ニを除く。）に掲げる取引（同法は未符号化
であり、入力による。）。 -/
@[provision "13_2_3/3", term "同法第二条第十四項第一号から第三号まで及び第四号（ニを除く。）に掲げる取引"
    en "transactions in Commodity Derivatives Act Art. 2(14)(i)-(iii) and (iv) (excluding (d))" status "external"]
def «第十三条の二の三_商品先物取引法第二条第十四項第一号から第三号まで及び第四号の取引»
    (w : «第十三条の二の三の事実») (t : Ref «取引») : Prop :=
  w.«第十三条の二の三_商品先物取引法第二条第十四項第一号から第三号まで及び第四号に掲げる取引である» t = true

instance (w : «第十三条の二の三の事実») (t : Ref «取引») :
    Decidable («第十三条の二の三_商品先物取引法第二条第十四項第一号から第三号まで及び第四号の取引» w t) := by
  unfold «第十三条の二の三_商品先物取引法第二条第十四項第一号から第三号まで及び第四号の取引»; infer_instance

/-! ## 第一項第一号 商品デリバティブ取引 -/

/-- 第一項第一号イ: 差金の授受によつて決済される取引（法第十条第二項第十六号のために問う同じ取引の事実による。）。 -/
@[provision "13_2_3/1/1/1", term "差金の授受によつて決済される取引" en "transactions settled by payment of the difference"]
def «第十三条の二の三第一項第一号イ» (w : «第十三条の二の三の事実») (t : Ref «取引») : Prop :=
  w.«差金の授受によつて決済される» t = true

instance (w : «第十三条の二の三の事実») (t : Ref «取引») : Decidable («第十三条の二の三第一項第一号イ» w t) := by
  unfold «第十三条の二の三第一項第一号イ»; infer_instance

/-- 第一項第一号ロ: 商品及びその対価の授受を約する売買取引であつて、(1)及び(2)の要件の全てを満たすもの。 -/
@[provision "13_2_3/1/1/2", term "商品及びその対価の授受を約する売買取引であつて、次に掲げる要件の全てを満たすもの"
    en "sales promising delivery of the commodity and payment of its price that satisfy all of the following requirements"]
def «第十三条の二の三第一項第一号ロ» (w : «第十三条の二の三の事実») (t : Ref «取引») : Prop :=
  w.«第十三条の二の三_対象及びその対価の授受を約する売買取引である» t = true ∧
  w.«第十三条の二の三_決済の終了後に保有することとならない» t = true ∧
  w.«第十三条の二の三_保管又は運搬に伴い発生しうる危険を負担しない» t = true

instance (w : «第十三条の二の三の事実») (t : Ref «取引») : Decidable («第十三条の二の三第一項第一号ロ» w t) := by
  unfold «第十三条の二の三第一項第一号ロ»; infer_instance

/-- 第一項第一号: 当事者が数量を定めた商品について当該当事者間で取り決めた商品相場に基づき金銭の支払を相互に約する
取引その他これに類似する取引（イ又はロに掲げる取引に限る。）。「商品デリバティブ取引」という。 -/
@[provision "13_2_3/1/1", term "当事者が数量を定めた商品について当該当事者間で取り決めた商品相場に基づき金銭の支払を相互に約する取引その他これに類似する取引（次に掲げる取引に限る。以下「商品デリバティブ取引」という"
    en "transactions in which the parties mutually promise to pay money based on an agreed commodity price for a commodity whose quantity they have fixed, or similar transactions (limited to the following; \"commodity derivative transactions\")"]
def «第十三条の二の三_商品デリバティブ取引» (w : «第十三条の二の三の事実») (t : Ref «取引») : Prop :=
  w.«第十三条の二の三_相場に基づき金銭の支払を相互に約する取引又はこれに類似する取引である» t = true ∧
  («第十三条の二の三第一項第一号イ» w t ∨ «第十三条の二の三第一項第一号ロ» w t)

instance (w : «第十三条の二の三の事実») (t : Ref «取引») : Decidable («第十三条の二の三_商品デリバティブ取引» w t) := by
  unfold «第十三条の二の三_商品デリバティブ取引»; infer_instance

/-! ## 第一項第二号 国際協力排出削減量に係る取引 -/

/-- 第一項第二号イ: 差金の授受によつて決済される取引（第一号イと同じ取引の事実による。）。 -/
@[provision "13_2_3/1/2/1", term "差金の授受によつて決済される取引" en "transactions settled by payment of the difference"]
def «第十三条の二の三第一項第二号イ» (w : «第十三条の二の三の事実») (t : Ref «取引») : Prop :=
  w.«差金の授受によつて決済される» t = true

instance (w : «第十三条の二の三の事実») (t : Ref «取引») : Decidable («第十三条の二の三第一項第二号イ» w t) := by
  unfold «第十三条の二の三第一項第二号イ»; infer_instance

/-- 第一項第二号ロ: 国際協力排出削減量及びその対価の授受を約する売買取引であつて、当該売買取引に係る国際協力排出
削減量を決済の終了後に保有することとならないもの（危険の負担は問わない。）。 -/
@[provision "13_2_3/1/2/2", term "国際協力排出削減量及びその対価の授受を約する売買取引であつて、当該売買取引に係る国際協力排出削減量を決済の終了後に保有することとならないもの"
    en "sales promising delivery of emission reductions and payment of their price that do not result in holding them after settlement"]
def «第十三条の二の三第一項第二号ロ» (w : «第十三条の二の三の事実») (t : Ref «取引») : Prop :=
  w.«第十三条の二の三_国際協力排出削減量及びその対価の授受を約する売買取引である» t = true ∧
  w.«第十三条の二の三_国際協力排出削減量を決済の終了後に保有することとならない» t = true

instance (w : «第十三条の二の三の事実») (t : Ref «取引») : Decidable («第十三条の二の三第一項第二号ロ» w t) := by
  unfold «第十三条の二の三第一項第二号ロ»; infer_instance

/-- 第一項第二号: 当事者が数量を定めた国際協力排出削減量について当該当事者間で取り決めた国際協力排出削減量の相場に
基づき金銭の支払を相互に約する取引その他これに類似する取引（イ又はロに掲げる取引に限る。）。 -/
@[provision "13_2_3/1/2", term "当事者が数量を定めた国際協力排出削減量（地球温暖化対策の推進に関する法律（平成十年法律第百十七号）第二条第八項に規定する国際協力排出削減量その他これに類似するものをいう。以下同じ。）について当該当事者間で取り決めた国際協力排出削減量の相場に基づき金銭の支払を相互に約する取引その他これに類似する取引（次に掲げる取引に限る。）"
    en "transactions in which the parties mutually promise to pay money based on an agreed market price of emission reductions whose quantity they have fixed, or similar transactions (limited to the following)"]
def «第十三条の二の三第一項第二号の取引» (w : «第十三条の二の三の事実») (t : Ref «取引») : Prop :=
  w.«第十三条の二の三_国際協力排出削減量の相場に基づき金銭の支払を相互に約する取引又はこれに類似する取引である» t =
    true ∧
  («第十三条の二の三第一項第二号イ» w t ∨ «第十三条の二の三第一項第二号ロ» w t)

instance (w : «第十三条の二の三の事実») (t : Ref «取引») :
    Decidable («第十三条の二の三第一項第二号の取引» w t) := by
  unfold «第十三条の二の三第一項第二号の取引»; infer_instance

/-! ## 第一項第三号 -/

/-- 第一項第三号: 当事者の一方の意思表示により当事者間において前二号に掲げる取引を成立させることができる権利を
相手方が当事者の一方に付与し、当事者の一方がこれに対して対価を支払うことを約する取引その他これに類似する取引
（成立させることができる取引について前二号を判断する。）。 -/
@[provision "13_2_3/1/3", term "当事者の一方の意思表示により当事者間において前二号に掲げる取引を成立させることができる権利を相手方が当事者の一方に付与し、当事者の一方がこれに対して対価を支払うことを約する取引その他これに類似する取引"
    en "transactions in which the counterparty grants one party a right to bring a transaction under the preceding two items into existence between them by that party's declaration of intention, and that party promises to pay consideration for it, or similar transactions"]
def «第十三条の二の三第一項第三号の取引» (w : «第十三条の二の三の事実») (t : Ref «取引») : Prop :=
  w.«第十三条の二の三_権利を付与し対価を支払うことを約する取引である» t = true ∧
  («第十三条の二の三_商品デリバティブ取引» w (w.«第十三条の二の三_成立させることができる取引» t) ∨
    «第十三条の二の三第一項第二号の取引» w (w.«第十三条の二の三_成立させることができる取引» t))

instance (w : «第十三条の二の三の事実») (t : Ref «取引») :
    Decidable («第十三条の二の三第一項第三号の取引» w t) := by
  unfold «第十三条の二の三第一項第三号の取引»; infer_instance

/-! ## 第一項 -/

/-- 第一項: 法第十条第二項第十四号に規定する類似する取引であつて内閣府令で定めるものは、次に掲げるものとする。 -/
@[provision "13_2_3/1", term "法第十条第二項第十四号に規定する類似する取引であつて内閣府令で定めるものは、次に掲げるものとする"
    en "the similar transactions specified by Cabinet Office Ordinance under Article 10(2)(xiv) of the Act are the following"]
def «第十三条の二の三第一項の取引» (w : «第十三条の二の三の事実») (t : Ref «取引») : Prop :=
  «第十三条の二の三_商品デリバティブ取引» w t ∨ «第十三条の二の三第一項第二号の取引» w t ∨
    «第十三条の二の三第一項第三号の取引» w t

instance (w : «第十三条の二の三の事実») (t : Ref «取引») : Decidable («第十三条の二の三第一項の取引» w t) := by
  unfold «第十三条の二の三第一項の取引»; infer_instance

/-- 第一項（法第十条第二項第十四号）: 金融等デリバティブ取引。同号に規定する指標の数値の差に基づいて算出される金銭の
授受を約する取引、又はこれに類似する取引であつて本項各号に掲げるもの。 -/
@[provision "13_2_3/1", term "法第十条第二項第十四号に規定する類似する取引であつて内閣府令で定めるもの"
    en "transactions under Article 10(2)(xiv) of the Act, including the similar transactions specified by Cabinet Office Ordinance (financial and other derivatives)", defines «銀行法».«金融等デリバティブ取引»]
def «第十三条の二の三_金融等デリバティブ取引» (w : «第十三条の二の三の事実») (t : Ref «取引») : Prop :=
  w.«第十三条の二の三_指標の数値の差に基づいて算出される金銭の授受を約する取引である» t = true ∨
  «第十三条の二の三第一項の取引» w t

instance (w : «第十三条の二の三の事実») (t : Ref «取引») :
    Decidable («第十三条の二の三_金融等デリバティブ取引» w t) := by
  unfold «第十三条の二の三_金融等デリバティブ取引»; infer_instance

/-! ## 第二項 -/

/-- 第二項: 法第十条第二項第十四号に規定する銀行の経営の健全性を損なうおそれがないと認められる取引として内閣府令で
定めるもの（金融等デリバティブ取引のうちのもの）は、前項各号に掲げるものとする。 -/
@[provision "13_2_3/2", term "法第十条第二項第十四号に規定する銀行の経営の健全性を損なうおそれがないと認められる取引として内閣府令で定めるものは、前項各号に掲げるものとする"
    en "the transactions specified by Cabinet Office Ordinance as not likely to impair the soundness of bank management under Article 10(2)(xiv) of the Act are those listed in the items of the preceding paragraph", defines «銀行法».«健全性を損なうおそれがない取引»]
def «第十三条の二の三第二項の取引» (w : «第十三条の二の三の事実») (t : Ref «取引») : Prop :=
  «第十三条の二の三_金融等デリバティブ取引» w t ∧ «第十三条の二の三第一項の取引» w t

instance (w : «第十三条の二の三の事実») (t : Ref «取引») : Decidable («第十三条の二の三第二項の取引» w t) := by
  unfold «第十三条の二の三第二項の取引»; infer_instance

/-! ## 第三項 -/

/-- 第三項: 法第十条第二項第十五号に規定する内閣府令で定めるもの（金融等デリバティブ取引の媒介、取次ぎ又は代理から
除かれるもの）は、上場商品構成物品等について商品市場における相場を利用して行う商品先物取引法第二条第十四項第一号
から第三号まで及び第四号（ニを除く。）に掲げる取引の媒介、取次ぎ又は代理とする（その業務に係る取引について
判断する。）。 -/
@[provision "13_2_3/3", term "法第十条第二項第十五号に規定する内閣府令で定めるものは、上場商品構成物品等（商品先物取引法（昭和二十五年法律第二百三十九号）第十五条第一項第一号に規定する上場商品構成物品等をいう。）について商品市場（同法第二条第九項に規定する商品市場をいう。）における相場を利用して行う同法第二条第十四項第一号から第三号まで及び第四号（ニを除く。）に掲げる取引の媒介、取次ぎ又は代理とする"
    en "the intermediation, brokerage or agency specified by Cabinet Office Ordinance under Article 10(2)(xv) of the Act is intermediation, brokerage or agency for transactions listed in Article 2(14)(i) to (iii) and (iv) (excluding (d)) of the Commodity Derivatives Act carried out using quotations on a commodity market concerning listed commodity components", defines «銀行法».«第十五号の内閣府令で定める除外»]
def «第十三条の二の三第三項の媒介等» (w : «第十三条の二の三の事実») (u : Ref «業務») : Prop :=
  «第十三条の二の三_上場商品構成物品等» w (w.«業務に係る取引» u) ∧
  «第十三条の二の三_商品市場における相場を利用して行う» w (w.«業務に係る取引» u) ∧
  «第十三条の二の三_商品先物取引法第二条第十四項第一号から第三号まで及び第四号の取引» w (w.«業務に係る取引» u)

instance (w : «第十三条の二の三の事実») (u : Ref «業務») : Decidable («第十三条の二の三第三項の媒介等» w u) := by
  unfold «第十三条の二の三第三項の媒介等»; infer_instance

end «銀行法施行規則»
