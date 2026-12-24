import Horei
import Law.L356AC0000000059.Art2
import Law.L356AC0000000059.Art52_45

/-! # 銀行法施行規則 第三十四条の五十三（銀行代理業に係る禁止行為）

法第五十二条の四十五第五号の「顧客の保護に欠け、又は所属銀行の業務の健全かつ適切な遂行に支障を及ぼす
おそれがあるものとして内閣府令で定める行為」（第一号〜第六号）を定める。同号の委任事項
`«銀行法».«第五十二条の四十五第五号_内閣府令で定める行為»` に答える（defines）。

読み方（関係による符号化。`Horei.Relation`）:

* 行為は法第五十二条の四十五の実体 `«第五十二条の四十五の行為»` であり、行為をした者（銀行代理業者）、行為が係る
  代理又は媒介、代理又は媒介する契約は同条の事実による。本条の状況は同条の状況を拡張し、各号に必要な事実を
  行為の事実として加える。参照符号化は同条の行為の記録を本条の行為の記録に持たせ、人を番号で指していた。
* 第二号・第四号の「自己の指定する事業者」は、銀行代理業者とその者の間の関係
  （`«第三十四条の五十三_銀行代理業者の指定する事業者である»`）とした。「自己」は行為をした銀行代理業者である。
* 第二号の「自己又は自己の指定する事業者と取引を行うことを条件として」の相手は、法第五十二条の四十五第三号と同じく
  行為の事実 `«第五十二条の四十五_条件とした取引に係る業務を営む者»`（条件とした取引の相手のすべて）による。
  第四号の「自己又は自己の指定する事業者と取引をする」の取引をした者は行為の事実
  `«第三十四条の五十三_代理又は媒介を行うことを条件として顧客と取引をした者»` とした。
* 第二号・第四号の「法第二条第十四項各号に規定する契約の締結の代理又は媒介」は、行為が係る代理又は媒介について
  法第二条の `«銀行のために行う第十四項各号の行為»`、第二号の除外（法第五十二条の四十五第三号に掲げるもの）は同条の
  `«第五十二条の四十五第三号_密接関係者との取引を条件とする貸付け等の代理又は媒介»`、第六号の所属銀行は同条の
  `«行為が係る所属銀行がある»`（代理又は媒介する契約の当事者である銀行が所属銀行である）による。
* 「重要な事項」「誤解させるおそれ」「不当に」「優越的地位を不当に利用」は判断を要する（`status "open"`）
  ので、そのような行為をしたかを号ごとの行為の事実とし、一つの入力を読む定義とする。
* 第五号の「兼業業務」（銀行代理業及び銀行代理業に付随する業務以外の業務、本府令第三十四条の三十七
  第三号）は入力の文言に含めて問う。
* `«第三十四条の五十三を適用した第五十二条の四十五の禁止行為に該当する»` は、法第五十二条の四十五の
  内閣府令で定める行為の事実を本条の判断で置き換えた状況で同条を適用する。 -/


open Horei «銀行法»

namespace «銀行法施行規則»

instrument "357M50000040010" "357M50000040010_20260930_508M60000002086" "府省令" "銀行法施行規則"

/-! ## 事実 -/

/-- 第一項各号の判断に必要な、銀行代理業者が銀行代理業に関してした行為と、銀行代理業者と他の者の関係に関する
事実。 -/
@[provision "34_53/1", situation]
structure «第三十四条の五十三の事実» extends «第五十二条の四十五の事実» where
  /-- 第一号: 顧客に対し、その営む銀行代理業の内容及び方法に応じ、顧客の知識、経験、財産の状況及び取引を
  行う目的を踏まえた重要な事項について告げず、又は誤解させるおそれのあることを告げたか（判断を要する）。 -/
  «第三十四条の五十三_顧客に対し重要な事項を告げず又は誤解させるおそれのあることを告げた» :
    Ref «第五十二条の四十五の行為» → Bool
  /-- 第二号・第四号: その者が当該銀行代理業者の指定する事業者であるか。 -/
  «第三十四条の五十三_銀行代理業者の指定する事業者である» :
    («銀行代理業者» : Ref «民法».«人») → («事業者» : Ref «民法».«人») → Bool
  /-- 第二号: 顧客に対し、取引を行うことを条件としたことが不当であるか（判断を要する）。 -/
  «第三十四条の五十三_取引を行うことを条件として代理又は媒介をすることが不当である» :
    Ref «第五十二条の四十五の行為» → Bool
  /-- 第三号: 顧客に対し、銀行代理業者としての取引上の優越的地位を不当に利用して、取引の条件又は実施に
  ついて不利益を与えたか（判断を要する）。 -/
  «第三十四条の五十三_銀行代理業者としての取引上の優越的地位を不当に利用して顧客に不利益を与えた» :
    Ref «第五十二条の四十五の行為» → Bool
  /-- 第四号: 代理又は媒介を行うことを条件として顧客と取引をした者（そのような条件の下で取引をしていなければ
  none）。 -/
  «第三十四条の五十三_代理又は媒介を行うことを条件として顧客と取引をした者» :
    Ref «第五十二条の四十五の行為» → Option (Ref «民法».«人»)
  /-- 第四号: 代理又は媒介を行うことを条件として取引をすることが不当であるか（判断を要する）。 -/
  «第三十四条の五十三_代理又は媒介を行うことを条件として取引をすることが不当である» :
    Ref «第五十二条の四十五の行為» → Bool
  /-- 第五号: 顧客に対し、兼業業務における取引上の優越的地位を不当に利用して、銀行代理業に係る取引の条件
  又は実施について不利益を与えたか（判断を要する）。 -/
  «第三十四条の五十三_兼業業務における取引上の優越的地位を不当に利用して顧客に銀行代理業に係る不利益を与えた» :
    Ref «第五十二条の四十五の行為» → Bool
  /-- 第六号: 所属銀行に対し、銀行代理行為に係る契約の締結の判断に影響を及ぼすこととなる重要な事項を
  告げず、又は虚偽のことを告げたか（判断を要する）。 -/
  «第三十四条の五十三_所属銀行に対し契約の締結の判断に影響を及ぼす重要な事項を告げず又は虚偽のことを告げた» :
    Ref «第五十二条の四十五の行為» → Bool
attribute [provision "34_53/1/2", term "自己の指定する事業者" en "business operator designated by the bank agent"] «銀行法施行規則».«第三十四条の五十三の事実».«第三十四条の五十三_銀行代理業者の指定する事業者である»
attribute [provision "34_53/1/4", term "契約の締結の代理又は媒介を行うことを条件として、自己又は自己の指定する事業者と取引をする" en "party (the bank agent itself or a business operator it designates) with whom the customer was made to transact on condition of the agency or intermediation of a contract"] «銀行法施行規則».«第三十四条の五十三の事実».«第三十四条の五十三_代理又は媒介を行うことを条件として顧客と取引をした者»
attribute [provision "34_53/1/1", term "顧客に対し、その営む銀行代理業の内容及び方法に応じ、顧客の知識、経験、財産の状況及び取引を行う目的を踏まえた重要な事項について告げず、又は誤解させるおそれのあることを告げる行為" en "the act of failing to inform the customer of important matters, in light of the customer's knowledge, experience, assets and purpose of the transaction and according to the content and manner of the bank agency business, or of informing them of something likely to mislead"] «銀行法施行規則».«第三十四条の五十三の事実».«第三十四条の五十三_顧客に対し重要な事項を告げず又は誤解させるおそれのあることを告げた»
attribute [provision "34_53/1/2", term "不当に" en "unjustly"] «銀行法施行規則».«第三十四条の五十三の事実».«第三十四条の五十三_取引を行うことを条件として代理又は媒介をすることが不当である»
attribute [provision "34_53/1/3", term "銀行代理業者としての取引上の優越的地位を不当に利用して、取引の条件又は実施について不利益を与える" en "gives a disadvantage in the terms or performance of a transaction by unjustly using its superior bargaining position as a bank agent"] «銀行法施行規則».«第三十四条の五十三の事実».«第三十四条の五十三_銀行代理業者としての取引上の優越的地位を不当に利用して顧客に不利益を与えた»
attribute [provision "34_53/1/4", term "不当に" en "unjustly"] «銀行法施行規則».«第三十四条の五十三の事実».«第三十四条の五十三_代理又は媒介を行うことを条件として取引をすることが不当である»
attribute [provision "34_53/1/5", term "兼業業務における取引上の優越的地位を不当に利用して、銀行代理業に係る取引の条件又は実施について不利益を与える" en "gives a disadvantage in the terms or performance of a bank agency transaction by unjustly using its superior bargaining position in the side business"] «銀行法施行規則».«第三十四条の五十三の事実».«第三十四条の五十三_兼業業務における取引上の優越的地位を不当に利用して顧客に銀行代理業に係る不利益を与えた»
attribute [provision "34_53/1/6", term "所属銀行に対し、銀行代理行為に係る契約の締結の判断に影響を及ぼすこととなる重要な事項を告げず、又は虚偽のことを告げる" en "fails to tell the principal bank important matters affecting its decision to conclude a contract for a bank agency act, or tells it falsehoods"] «銀行法施行規則».«第三十四条の五十三の事実».«第三十四条の五十三_所属銀行に対し契約の締結の判断に影響を及ぼす重要な事項を告げず又は虚偽のことを告げた»

/-- 第二号・第四号: その者が当該行為をした銀行代理業者自身又はその指定する事業者である。 -/
@[provision "34_53/1/2", term "自己又は自己の指定する事業者" en "itself or a business operator it designates"]
def «第三十四条の五十三の自己又は自己の指定する事業者» (w : «第三十四条の五十三の事実»)
    (x : Ref «第五十二条の四十五の行為») («事業者» : Ref «民法».«人») : Prop :=
  «事業者» = «第五十二条の四十五_行為をした銀行代理業者» w.«to第五十二条の四十五の事実» x ∨
  w.«第三十四条の五十三_銀行代理業者の指定する事業者である»
    («第五十二条の四十五_行為をした銀行代理業者» w.«to第五十二条の四十五の事実» x) «事業者» = true

instance (w : «第三十四条の五十三の事実») (x : Ref «第五十二条の四十五の行為») (p : Ref «民法».«人») :
    Decidable («第三十四条の五十三の自己又は自己の指定する事業者» w x p) := by
  unfold «第三十四条の五十三の自己又は自己の指定する事業者»; infer_instance

/-- 第二号・第四号: 当該行為が係る代理又は媒介が、法第二条第十四項各号に規定する契約の締結の代理又は媒介
（銀行のために行うもの）である。 -/
@[provision "34_53/1/2", term "法第二条第十四項各号に規定する契約の締結の代理又は媒介" en "agency or intermediation for the conclusion of a contract listed in the items of Article 2(14) of the Act"]
def «第三十四条の五十三の第二条第十四項各号の契約の締結の代理又は媒介» (w : «第三十四条の五十三の事実»)
    (x : Ref «第五十二条の四十五の行為») : Prop :=
  «銀行のために行う第十四項各号の行為» w.«to銀行代理業の事実» (w.«第五十二条の四十五_行為が係る代理又は媒介» x)

instance (w : «第三十四条の五十三の事実») (x : Ref «第五十二条の四十五の行為») :
    Decidable («第三十四条の五十三の第二条第十四項各号の契約の締結の代理又は媒介» w x) := by
  unfold «第三十四条の五十三の第二条第十四項各号の契約の締結の代理又は媒介»; infer_instance

/-! ## 各号 -/

/-- 第一号: 顧客に対し、その営む銀行代理業の内容及び方法に応じ、顧客の知識、経験、財産の状況及び取引を
行う目的を踏まえた重要な事項について告げず、又は誤解させるおそれのあることを告げる行為。 -/
@[provision "34_53/1/1", term "顧客に対し、その営む銀行代理業の内容及び方法に応じ、顧客の知識、経験、財産の状況及び取引を行う目的を踏まえた重要な事項について告げず、又は誤解させるおそれのあることを告げる行為"
    en "the act of failing to inform the customer of important matters, in light of the customer's knowledge, experience, assets and purpose of the transaction and according to the content and manner of the bank agency business, or of informing them of something likely to mislead"
    status "open"]
def «第三十四条の五十三第一号_重要な事項の不告知等» (w : «第三十四条の五十三の事実»)
    (x : Ref «第五十二条の四十五の行為») : Prop :=
  w.«第三十四条の五十三_顧客に対し重要な事項を告げず又は誤解させるおそれのあることを告げた» x = true

instance (w : «第三十四条の五十三の事実») (x : Ref «第五十二条の四十五の行為») :
    Decidable («第三十四条の五十三第一号_重要な事項の不告知等» w x) := by
  unfold «第三十四条の五十三第一号_重要な事項の不告知等»; infer_instance

/-- 第二号: 取引を行うことを条件とすることが不当である（判断を要する）。 -/
@[provision "34_53/1/2", term "不当に"
    en "unjustly" status "open"]
def «第三十四条の五十三第二号_不当に» (w : «第三十四条の五十三の事実») (x : Ref «第五十二条の四十五の行為») : Prop :=
  w.«第三十四条の五十三_取引を行うことを条件として代理又は媒介をすることが不当である» x = true

instance (w : «第三十四条の五十三の事実») (x : Ref «第五十二条の四十五の行為») :
    Decidable («第三十四条の五十三第二号_不当に» w x) := by
  unfold «第三十四条の五十三第二号_不当に»; infer_instance

/-- 第二号: 顧客に対し、不当に、自己又は自己の指定する事業者と取引を行うことを条件として、法第二条第十四項
各号に規定する契約の締結の代理又は媒介をする行為（法第五十二条の四十五第三号に掲げるものを除く。）。 -/
@[provision "34_53/1/2", term "顧客に対し、不当に、自己又は自己の指定する事業者と取引を行うことを条件として、法第二条第十四項各号に規定する契約の締結の代理又は媒介をする行為（法第五十二条の四十五第三号に掲げるものを除く。）"
    en "the act of acting as agent or intermediary, unjustly, for the conclusion of a contract listed in the items of Article 2(14) of the Act on condition that the customer transact with the agent itself or a business operator it designates (excluding those in Article 52-45(iii) of the Act)"]
def «第三十四条の五十三第二号_取引を条件とする代理又は媒介» (w : «第三十四条の五十三の事実»)
    (x : Ref «第五十二条の四十五の行為») : Prop :=
  unless'
    («第三十四条の五十三の第二条第十四項各号の契約の締結の代理又は媒介» w x ∧
      (∃ q ∈ w.«第五十二条の四十五_条件とした取引に係る業務を営む者» x,
        «第三十四条の五十三の自己又は自己の指定する事業者» w x q) ∧
      «第三十四条の五十三第二号_不当に» w x)
    («第五十二条の四十五第三号_密接関係者との取引を条件とする貸付け等の代理又は媒介» w.«to第五十二条の四十五の事実» x)

instance (w : «第三十四条の五十三の事実») (x : Ref «第五十二条の四十五の行為») :
    Decidable («第三十四条の五十三第二号_取引を条件とする代理又は媒介» w x) := by
  unfold «第三十四条の五十三第二号_取引を条件とする代理又は媒介»; infer_instance

/-- 第三号: 銀行代理業者としての取引上の優越的地位を不当に利用して、取引の条件又は実施について顧客に不利益を
与えた（判断を要する）。 -/
@[provision "34_53/1/3", term "銀行代理業者としての取引上の優越的地位を不当に利用して、取引の条件又は実施について不利益を与える" en "gives a disadvantage in the terms or performance of a transaction by unjustly using its superior bargaining position as a bank agent" status "open"]
def «第三十四条の五十三第三号_優越的地位の不当な利用» (w : «第三十四条の五十三の事実»)
    (x : Ref «第五十二条の四十五の行為») : Prop :=
  w.«第三十四条の五十三_銀行代理業者としての取引上の優越的地位を不当に利用して顧客に不利益を与えた» x = true

instance (w : «第三十四条の五十三の事実») (x : Ref «第五十二条の四十五の行為») :
    Decidable («第三十四条の五十三第三号_優越的地位の不当な利用» w x) := by
  unfold «第三十四条の五十三第三号_優越的地位の不当な利用»; infer_instance

/-- 第三号: 顧客に対し、銀行代理業者としての取引上の優越的地位を不当に利用して、取引の条件又は実施に
ついて不利益を与える行為（行為をした者が銀行代理業者であることを要する。）。 -/
@[provision "34_53/1/3", term "顧客に対し、銀行代理業者としての取引上の優越的地位を不当に利用して、取引の条件又は実施について不利益を与える行為"
    en "the act of giving a customer a disadvantage in the terms or performance of a transaction by unjustly using its superior bargaining position as a bank agent"]
def «第三十四条の五十三第三号_銀行代理業者としての優越的地位の不当利用» (w : «第三十四条の五十三の事実»)
    (x : Ref «第五十二条の四十五の行為») : Prop :=
  «行為をした者が銀行代理業者である» w.«to第五十二条の四十五の事実» x ∧
  «第三十四条の五十三第三号_優越的地位の不当な利用» w x

instance (w : «第三十四条の五十三の事実») (x : Ref «第五十二条の四十五の行為») :
    Decidable («第三十四条の五十三第三号_銀行代理業者としての優越的地位の不当利用» w x) := by
  unfold «第三十四条の五十三第三号_銀行代理業者としての優越的地位の不当利用»; infer_instance

/-- 第四号: 代理又は媒介を行うことを条件として取引をすることが不当である（判断を要する）。 -/
@[provision "34_53/1/4", term "不当に"
    en "unjustly" status "open"]
def «第三十四条の五十三第四号_不当に» (w : «第三十四条の五十三の事実») (x : Ref «第五十二条の四十五の行為») : Prop :=
  w.«第三十四条の五十三_代理又は媒介を行うことを条件として取引をすることが不当である» x = true

instance (w : «第三十四条の五十三の事実») (x : Ref «第五十二条の四十五の行為») :
    Decidable («第三十四条の五十三第四号_不当に» w x) := by
  unfold «第三十四条の五十三第四号_不当に»; infer_instance

/-- 第四号: 顧客に対し、不当に、法第二条第十四項各号に規定する契約の締結の代理又は媒介を行うことを条件と
して、自己又は自己の指定する事業者と取引をする行為。 -/
@[provision "34_53/1/4", term "顧客に対し、不当に、法第二条第十四項各号に規定する契約の締結の代理又は媒介を行うことを条件として、自己又は自己の指定する事業者と取引をする行為"
    en "the act of transacting, unjustly, with a customer itself or through a business operator it designates on condition of acting as agent or intermediary for the conclusion of a contract listed in the items of Article 2(14) of the Act"]
def «第三十四条の五十三第四号_代理又は媒介を条件とする取引» (w : «第三十四条の五十三の事実»)
    (x : Ref «第五十二条の四十五の行為») : Prop :=
  «第三十四条の五十三の第二条第十四項各号の契約の締結の代理又は媒介» w x ∧
  (∃ q, w.«第三十四条の五十三_代理又は媒介を行うことを条件として顧客と取引をした者» x = some q ∧
    «第三十四条の五十三の自己又は自己の指定する事業者» w x q) ∧
  «第三十四条の五十三第四号_不当に» w x

instance (w : «第三十四条の五十三の事実») (x : Ref «第五十二条の四十五の行為») :
    Decidable («第三十四条の五十三第四号_代理又は媒介を条件とする取引» w x) := by
  unfold «第三十四条の五十三第四号_代理又は媒介を条件とする取引»; infer_instance

/-- 第五号: 顧客に対し、兼業業務における取引上の優越的地位を不当に利用して、銀行代理業に係る取引の条件
又は実施について不利益を与える行為。 -/
@[provision "34_53/1/5", term "顧客に対し、兼業業務における取引上の優越的地位を不当に利用して、銀行代理業に係る取引の条件又は実施について不利益を与える行為" en "the act of giving a customer a disadvantage in the terms or performance of a bank agency transaction by unjustly using its superior bargaining position in the side business" status "open"]
def «第三十四条の五十三第五号_兼業業務における優越的地位の不当利用» (w : «第三十四条の五十三の事実»)
    (x : Ref «第五十二条の四十五の行為») : Prop :=
  w.«第三十四条の五十三_兼業業務における取引上の優越的地位を不当に利用して顧客に銀行代理業に係る不利益を与えた» x =
    true

instance (w : «第三十四条の五十三の事実») (x : Ref «第五十二条の四十五の行為») :
    Decidable («第三十四条の五十三第五号_兼業業務における優越的地位の不当利用» w x) := by
  unfold «第三十四条の五十三第五号_兼業業務における優越的地位の不当利用»; infer_instance

/-- 第六号: 所属銀行に対し、銀行代理行為に係る契約の締結の判断に影響を及ぼすこととなる重要な事項を告げず、
又は虚偽のことを告げる行為。 -/
@[provision "34_53/1/6", term "所属銀行に対し、銀行代理行為に係る契約の締結の判断に影響を及ぼすこととなる重要な事項を告げず、又は虚偽のことを告げる行為"
    en "the act of failing to tell the principal bank important matters affecting its decision to conclude a contract for a bank agency act, or of telling it falsehoods" status "open"]
def «第三十四条の五十三第六号_所属銀行に対する重要な事項の不告知等» (w : «第三十四条の五十三の事実»)
    (x : Ref «第五十二条の四十五の行為») : Prop :=
  «行為が係る所属銀行がある» w.«to第五十二条の四十五の事実» x ∧
  w.«第三十四条の五十三_所属銀行に対し契約の締結の判断に影響を及ぼす重要な事項を告げず又は虚偽のことを告げた» x =
    true

instance (w : «第三十四条の五十三の事実») (x : Ref «第五十二条の四十五の行為») :
    Decidable («第三十四条の五十三第六号_所属銀行に対する重要な事項の不告知等» w x) := by
  unfold «第三十四条の五十三第六号_所属銀行に対する重要な事項の不告知等»; infer_instance

/-! ## 柱書 -/

/-- 第一項: 法第五十二条の四十五第五号に規定する内閣府令で定める行為は、次に掲げる行為とする。 -/
@[provision "34_53/1", term "法第五十二条の四十五第五号に規定する内閣府令で定める行為"
    en "acts specified under Article 52-45(v) of the Act",
  defines «銀行法».«第五十二条の四十五第五号_内閣府令で定める行為»]
def «第三十四条の五十三の内閣府令で定める行為» (w : «第三十四条の五十三の事実»)
    (x : Ref «第五十二条の四十五の行為») : Prop :=
  «第三十四条の五十三第一号_重要な事項の不告知等» w x ∨
  «第三十四条の五十三第二号_取引を条件とする代理又は媒介» w x ∨
  «第三十四条の五十三第三号_銀行代理業者としての優越的地位の不当利用» w x ∨
  «第三十四条の五十三第四号_代理又は媒介を条件とする取引» w x ∨
  «第三十四条の五十三第五号_兼業業務における優越的地位の不当利用» w x ∨
  «第三十四条の五十三第六号_所属銀行に対する重要な事項の不告知等» w x

instance (w : «第三十四条の五十三の事実») (x : Ref «第五十二条の四十五の行為») :
    Decidable («第三十四条の五十三の内閣府令で定める行為» w x) := by
  unfold «第三十四条の五十三の内閣府令で定める行為»; infer_instance

/-- 第一項・法第五十二条の四十五: 銀行代理業者が銀行代理業に関してした当該行為が、本条の各号を同条第五号に
当てはめて、同条の禁止行為に該当する。 -/
@[provision "34_53/1", term "法第五十二条の四十五第五号に規定する内閣府令で定める行為は、次に掲げる行為とする"
    en "the acts specified by Cabinet Office Ordinance under Article 52-45(v) of the Act are the following acts"]
def «第三十四条の五十三を適用した第五十二条の四十五の禁止行為に該当する» (w : «第三十四条の五十三の事実»)
    (x : Ref «第五十二条の四十五の行為») : Prop :=
  «第五十二条の四十五_次に掲げる行為をしてはならない»
    { w.«to第五十二条の四十五の事実» with
      «第五十二条の四十五_銀行代理業に係る内閣府令で定める禁止行為に該当する» := fun y =>
        if «第三十四条の五十三の内閣府令で定める行為» w y then true else false } x

instance (w : «第三十四条の五十三の事実») (x : Ref «第五十二条の四十五の行為») :
    Decidable («第三十四条の五十三を適用した第五十二条の四十五の禁止行為に該当する» w x) := by
  unfold «第三十四条の五十三を適用した第五十二条の四十五の禁止行為に該当する»; infer_instance

end «銀行法施行規則»
