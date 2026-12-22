import Horei
import Law.L356AC0000000059.Art13_4

/-! # 銀行法施行令 第四条の五（特定預金等契約に関して顧客の判断に影響を及ぼす重要事項）

法第十三条の四において準用する金融商品取引法第三十七条第一項第三号（銀行が特定預金等契約の締結の業務の内容について
広告等をするときに表示すべき「顧客の判断に影響を及ぼすこととなる重要なものとして政令で定めるもの」）を定める。

* 第一項: 原則として表示すべき事項（第一号 対価に関する事項で内閣府令で定めるもの、第二号 指標に係る変動を直接の
  原因として損失が生ずるおそれがある場合のイ 当該指標・ロ 損失が生ずるおそれがある旨及びその理由、第三号 これらに
  準ずる内閣府令で定める事項）。
* 第二項: 基幹放送事業者（日本放送協会及び放送大学学園を除く。）の放送設備により放送をさせる方法その他これに準ずる
  ものとして内閣府令で定める方法による広告等では、前項にかかわらず、第一号 損失が生ずるおそれがある旨、第二号 これに
  準ずる内閣府令で定める事項とする。

読み方（関係による符号化。`Horei.Relation`）:

* **広告等** は法第十三条の四の実体 `«第十三条の四_第三十七条の広告»` であり、本条の事実は
  `«第十三条の四_第三十七条の広告の事実»` を拡張する `«第四条の五の広告の事実»` に置く。表示したかは広告の事実である。
  特定預金等契約であるかは広告に係る契約（`«第三十七条の広告に係る契約»`）について同条の `«第十三条の四の特定預金等契約»`
  で判断する。
* 指標に係る変動を直接の原因として損失が生ずることとなるおそれがあるかは、「顧客が行う特定預金等契約の締結について」
  の事実であるから、広告に係る契約の事実とした（参照符号化は広告の記録の中で問うていた。）。
* 放送設備の **事業者** は人（`Ref «民法».«人»`）であり、広告等の方法（`«第四条の五_放送設備により放送をさせる事業者»`）が放送をさせる
  事業者を指す。基幹放送事業者であるか、日本放送協会又は放送大学学園であるかはその人の事実として
  `«第四条の五_基幹放送事業者の事実»` に置く（第十四条の五第二項、第十六条の六の二第二項及び第十六条の八の五第二項も
  同じ定義を用いるので、広告の事実から分けた。）。
* 基幹放送事業者（放送法第二条第二十三号）は未符号化の他の法律の定義であり、一つの入力を読む PLACEHOLDER
  `«第四条の五_放送法の基幹放送事業者»` とする。
* 内閣府令で定める対価・準ずる事項・準ずる方法は委任事項の入力とする（施行規則は未符号化）。
* 本条は法第十三条の四の委任事項 `«銀行法».«第十三条の四_第三十七条第一項第三号の事項を表示した»` に答える
  （`defines`）。
-/

open Horei «銀行法»

namespace «銀行法施行令»

instrument "357CO0000000040" "357CO0000000040_20260525_507CO0000000244" "政令" "銀行法施行令"

/-! ## 事実 -/

/-- 第二項括弧書: 基幹放送事業者であるかの判断に必要な、人についての事実。 -/
@[provision "4_5/2", situation]
structure «第四条の五_基幹放送事業者の事実» where
  /-- その者が放送法第二条第二十三号に規定する基幹放送事業者であるか（同法は未符号化）。 -/
  «第四条の五_放送法第二条第二十三号に規定する基幹放送事業者である» : Ref «民法».«人» → Bool
  /-- その者が日本放送協会であるか。 -/
  «第四条の五_日本放送協会である» : Ref «民法».«人» → Bool
  /-- その者が放送大学学園（放送大学学園法第三条に規定する放送大学学園）であるか。 -/
  «第四条の五_放送大学学園である» : Ref «民法».«人» → Bool
attribute [provision "4_5/2", term "放送法（昭和二十五年法律第百三十二号）第二条第二十三号に規定する基幹放送事業者" en "basic broadcaster under Article 2(23) of the Broadcast Act (whether the person is one)"] «銀行法施行令».«第四条の五_基幹放送事業者の事実».«第四条の五_放送法第二条第二十三号に規定する基幹放送事業者である»
attribute [provision "4_5/2", term "日本放送協会" en "Japan Broadcasting Corporation (whether the person is it)"] «銀行法施行令».«第四条の五_基幹放送事業者の事実».«第四条の五_日本放送協会である»
attribute [provision "4_5/2", term "放送大学学園（放送大学学園法（平成十四年法律第百五十六号）第三条に規定する放送大学学園をいう。）" en "The Open University of Japan as prescribed in Article 3 of the Open University of Japan Act (whether the person is it)"] «銀行法施行令».«第四条の五_基幹放送事業者の事実».«第四条の五_放送大学学園である»

/-- 第一項・第二項: 銀行がする広告等と、それに表示した事項に関する事実（広告ごと）。 -/
@[provision "4_5", situation]
structure «第四条の五の広告の事実» extends «第十三条の四_第三十七条の広告の事実», «第四条の五_基幹放送事業者の事実» where
  /-- 第二項: 広告等を基幹放送事業者の放送設備により放送をさせる方法によりするときは、その放送設備の事業者
  （その方法によらないときは `none`）。 -/
  «第四条の五_放送設備により放送をさせる事業者» : Ref «第十三条の四_第三十七条の広告» → Option (Ref «民法».«人»)
  /-- 第二項: 基幹放送事業者の放送設備により放送をさせる方法に準ずるものとして内閣府令で定める方法によるか
  （委任事項）。 -/
  «第四条の五_放送に準ずるものとして内閣府令で定める方法による» : Ref «第十三条の四_第三十七条の広告» → Bool
  /-- 第一項第一号: 特定預金等契約に関して顧客が支払うべき手数料、報酬その他の対価に関する事項であつて内閣府令で
  定めるものを表示したか（委任事項）。 -/
  «第四条の五_内閣府令で定める対価に関する事項を表示した» : Ref «第十三条の四_第三十七条の広告» → Bool
  /-- 第一項第二号・第二項第一号: 顧客が行うその特定預金等契約の締結について金利、通貨の価格、金融商品市場（金融
  商品取引法第二条第十四項）における相場その他の指標に係る変動を直接の原因として損失が生ずることとなるおそれが
  あるか（契約についての事実）。 -/
  «第四条の五_指標に係る変動を直接の原因として損失が生ずることとなるおそれがある» : Ref «第十三条の四の契約» → Bool
  /-- 第一項第二号イ: 当該指標を表示したか。 -/
  «第四条の五_当該指標を表示した» : Ref «第十三条の四_第三十七条の広告» → Bool
  /-- 第一項第二号ロ・第二項第一号: 当該指標に係る変動により損失が生ずるおそれがある旨を表示したか。 -/
  «第四条の五_損失が生ずるおそれがある旨を表示した» : Ref «第十三条の四_第三十七条の広告» → Bool
  /-- 第一項第二号ロ: 損失が生ずるおそれがある理由を表示したか。 -/
  «第四条の五_損失が生ずるおそれがある理由を表示した» : Ref «第十三条の四_第三十七条の広告» → Bool
  /-- 第一項第三号: 前二号に掲げる事項に準ずるものとして内閣府令で定める事項を表示したか（委任事項）。 -/
  «第四条の五_第一項第三号の内閣府令で定める事項を表示した» : Ref «第十三条の四_第三十七条の広告» → Bool
  /-- 第二項第二号: 前号に掲げる事項に準ずるものとして内閣府令で定める事項を表示したか（委任事項）。 -/
  «第四条の五_第二項第二号の内閣府令で定める事項を表示した» : Ref «第十三条の四_第三十七条の広告» → Bool
attribute [provision "4_5/2", term "放送設備により放送をさせる方法" en "the operator whose broadcasting facilities are used to have it broadcast (none if that method is not used)"] «銀行法施行令».«第四条の五の広告の事実».«第四条の五_放送設備により放送をさせる事業者»
attribute [provision "4_5/2", term "これに準ずるものとして内閣府令で定める方法" en "method equivalent thereto specified by Cabinet Office Order (whether used)"] «銀行法施行令».«第四条の五の広告の事実».«第四条の五_放送に準ずるものとして内閣府令で定める方法による»
attribute [provision "4_5/1/1", term "顧客が支払うべき手数料、報酬その他の対価に関する事項であつて内閣府令で定めるもの" en "matters concerning fees, remuneration and other consideration payable by the customer specified by Cabinet Office Ordinance (whether indicated)"] «銀行法施行令».«第四条の五の広告の事実».«第四条の五_内閣府令で定める対価に関する事項を表示した»
attribute [provision "4_5/1/2", term "指標に係る変動を直接の原因として損失が生ずることとなるおそれがある" en "involves a risk of loss arising directly from fluctuations in an indicator"] «銀行法施行令».«第四条の五の広告の事実».«第四条の五_指標に係る変動を直接の原因として損失が生ずることとなるおそれがある»
attribute [provision "4_5/1/2/1", term "当該指標" en "the indicator (whether indicated)"] «銀行法施行令».«第四条の五の広告の事実».«第四条の五_当該指標を表示した»
attribute [provision "4_5/1/2/2", term "当該指標に係る変動により損失が生ずるおそれがある旨" en "the fact that fluctuations in the indicator may cause a loss (whether indicated)"] «銀行法施行令».«第四条の五の広告の事実».«第四条の五_損失が生ずるおそれがある旨を表示した»
attribute [provision "4_5/1/2/2", term "その理由" en "the reason therefor (whether indicated)"] «銀行法施行令».«第四条の五の広告の事実».«第四条の五_損失が生ずるおそれがある理由を表示した»
attribute [provision "4_5/1/3", term "前二号に掲げる事項に準ずるものとして内閣府令で定める事項" en "matters equivalent to those in the preceding two items specified by Cabinet Office Ordinance (whether indicated)"] «銀行法施行令».«第四条の五の広告の事実».«第四条の五_第一項第三号の内閣府令で定める事項を表示した»
attribute [provision "4_5/2/2", term "前号に掲げる事項に準ずるものとして内閣府令で定める事項" en "matters equivalent to the preceding item specified by Cabinet Office Ordinance (whether indicated)"] «銀行法施行令».«第四条の五の広告の事実».«第四条の五_第二項第二号の内閣府令で定める事項を表示した»

/-! ## 第一項 -/

/-- 第一項第一号括弧書: 特定預金等契約（法第十三条の四に規定する特定預金等契約。以下同じ。）の広告等である
（広告に係る契約が特定預金等契約である。）。 -/
@[provision "4_5/1/1", term "特定預金等契約（法第十三条の四に規定する特定預金等契約をいう。以下同じ。）"
    en "specified deposit contract (as prescribed in Article 13-4 of the Act; the same applies below)"]
def «第四条の五_特定預金等契約の広告等» (w : «第四条の五の広告の事実») (a : Ref «第十三条の四_第三十七条の広告») : Prop :=
  «第十三条の四の特定預金等契約» w.«to第十三条の四の特定預金等契約の事実» (w.«第三十七条の広告に係る契約» a)

instance (w : «第四条の五の広告の事実») (a : Ref «第十三条の四_第三十七条の広告») :
    Decidable («第四条の五_特定預金等契約の広告等» w a) := by
  unfold «第四条の五_特定預金等契約の広告等»; infer_instance

/-- 第一項第一号: 特定預金等契約に関して顧客が支払うべき手数料、報酬その他の対価に関する事項であつて内閣府令で
定めるもの（委任事項）を表示した。 -/
@[provision "4_5/1/1", term "特定預金等契約（法第十三条の四に規定する特定預金等契約をいう。以下同じ。）に関して顧客が支払うべき手数料、報酬その他の対価に関する事項であつて内閣府令で定めるもの"
    en "matters concerning fees, remuneration and other consideration payable by the customer in relation to the specified deposit contract, specified by Cabinet Office Ordinance"]
def «第四条の五第一項第一号の事項を表示した» (w : «第四条の五の広告の事実») (a : Ref «第十三条の四_第三十七条の広告») :
    Prop :=
  «第四条の五_特定預金等契約の広告等» w a ∧
  w.«第四条の五_内閣府令で定める対価に関する事項を表示した» a = true

instance (w : «第四条の五の広告の事実») (a : Ref «第十三条の四_第三十七条の広告») :
    Decidable («第四条の五第一項第一号の事項を表示した» w a) := by
  unfold «第四条の五第一項第一号の事項を表示した»; infer_instance

/-- 第一項第二号・第二項第一号: 顧客が行う特定預金等契約の締結について金利、通貨の価格、金融商品市場における相場
その他の指標に係る変動を直接の原因として損失が生ずることとなるおそれがある場合（広告に係る契約について）。 -/
@[provision "4_5/1/2", term "顧客が行う特定預金等契約の締結について金利、通貨の価格、金融商品市場（金融商品取引法第二条第十四項に規定する金融商品市場をいう。以下同じ。）における相場その他の指標に係る変動を直接の原因として損失が生ずることとなるおそれがある場合"
    en "where the customer's conclusion of the specified deposit contract may cause a loss directly from fluctuations in interest rates, currency prices, prices on a financial instruments market (as prescribed in Article 2(14) of the FIEA) or other indicators"]
def «第四条の五_指標に係る変動を直接の原因として損失が生ずるおそれがある場合» (w : «第四条の五の広告の事実»)
    (a : Ref «第十三条の四_第三十七条の広告») : Prop :=
  w.«第四条の五_指標に係る変動を直接の原因として損失が生ずることとなるおそれがある» (w.«第三十七条の広告に係る契約» a) = true

instance (w : «第四条の五の広告の事実») (a : Ref «第十三条の四_第三十七条の広告») :
    Decidable («第四条の五_指標に係る変動を直接の原因として損失が生ずるおそれがある場合» w a) := by
  unfold «第四条の五_指標に係る変動を直接の原因として損失が生ずるおそれがある場合»; infer_instance

/-- 第一項第二号イ: 当該指標を表示した。 -/
@[provision "4_5/1/2/1", term "当該指標" en "the indicator"]
def «第四条の五第一項第二号イの事項を表示した» (w : «第四条の五の広告の事実») (a : Ref «第十三条の四_第三十七条の広告») :
    Prop :=
  w.«第四条の五_当該指標を表示した» a = true

instance (w : «第四条の五の広告の事実») (a : Ref «第十三条の四_第三十七条の広告») :
    Decidable («第四条の五第一項第二号イの事項を表示した» w a) := by
  unfold «第四条の五第一項第二号イの事項を表示した»; infer_instance

/-- 第一項第二号ロ: 当該指標に係る変動により損失が生ずるおそれがある旨及びその理由を表示した。 -/
@[provision "4_5/1/2/2", term "当該指標に係る変動により損失が生ずるおそれがある旨及びその理由"
    en "that fluctuations in the indicator may cause a loss, and the reason therefor"]
def «第四条の五第一項第二号ロの事項を表示した» (w : «第四条の五の広告の事実») (a : Ref «第十三条の四_第三十七条の広告») :
    Prop :=
  w.«第四条の五_損失が生ずるおそれがある旨を表示した» a = true ∧
  w.«第四条の五_損失が生ずるおそれがある理由を表示した» a = true

instance (w : «第四条の五の広告の事実») (a : Ref «第十三条の四_第三十七条の広告») :
    Decidable («第四条の五第一項第二号ロの事項を表示した» w a) := by
  unfold «第四条の五第一項第二号ロの事項を表示した»; infer_instance

/-- 第一項第二号: 損失が生ずることとなるおそれがある場合にあつては、イ及びロに掲げる事項を表示した。 -/
@[provision "4_5/1/2", term "顧客が行う特定預金等契約の締結について金利、通貨の価格、金融商品市場（金融商品取引法第二条第十四項に規定する金融商品市場をいう。以下同じ。）における相場その他の指標に係る変動を直接の原因として損失が生ずることとなるおそれがある場合にあつては、次に掲げる事項"
    en "where the customer's conclusion of the contract may cause a loss directly from fluctuations in an indicator, the following matters"]
def «第四条の五第一項第二号の事項を表示した» (w : «第四条の五の広告の事実») (a : Ref «第十三条の四_第三十七条の広告») :
    Prop :=
  «第四条の五_指標に係る変動を直接の原因として損失が生ずるおそれがある場合» w a →
    «第四条の五第一項第二号イの事項を表示した» w a ∧ «第四条の五第一項第二号ロの事項を表示した» w a

instance (w : «第四条の五の広告の事実») (a : Ref «第十三条の四_第三十七条の広告») :
    Decidable («第四条の五第一項第二号の事項を表示した» w a) := by
  unfold «第四条の五第一項第二号の事項を表示した»; infer_instance

/-- 第一項第三号: 前二号に掲げる事項に準ずるものとして内閣府令で定める事項（委任事項）を表示した。 -/
@[provision "4_5/1/3", term "前二号に掲げる事項に準ずるものとして内閣府令で定める事項" en "matters equivalent to those in the preceding two items specified by Cabinet Office Ordinance" status "delegated"]
def «第四条の五第一項第三号の事項を表示した» (w : «第四条の五の広告の事実») (a : Ref «第十三条の四_第三十七条の広告») :
    Prop :=
  w.«第四条の五_第一項第三号の内閣府令で定める事項を表示した» a = true

instance (w : «第四条の五の広告の事実») (a : Ref «第十三条の四_第三十七条の広告») :
    Decidable («第四条の五第一項第三号の事項を表示した» w a) := by
  unfold «第四条の五第一項第三号の事項を表示した»; infer_instance

/-- 第一項: 準用金融商品取引法第三十七条第一項第三号に規定する政令で定めるもの（第一号〜第三号）を表示した。 -/
@[provision "4_5/1", term "準用金融商品取引法第三十七条第一項第三号に規定する政令で定めるものは、次に掲げるものとする"
    en "the matters specified by Cabinet Order under Art. 37(1)(iii) of the Financial Instruments and Exchange Act as applied are the following"]
def «第四条の五第一項の事項を表示した» (w : «第四条の五の広告の事実») (a : Ref «第十三条の四_第三十七条の広告») : Prop :=
  «第四条の五第一項第一号の事項を表示した» w a ∧
  «第四条の五第一項第二号の事項を表示した» w a ∧
  «第四条の五第一項第三号の事項を表示した» w a

instance (w : «第四条の五の広告の事実») (a : Ref «第十三条の四_第三十七条の広告») :
    Decidable («第四条の五第一項の事項を表示した» w a) := by
  unfold «第四条の五第一項の事項を表示した»; infer_instance

/-! ## 第二項 -/

-- PLACEHOLDER 325AC0000000132:2/23 «第四条の五_放送法の基幹放送事業者»
/-- 放送法第二条第二十三号に規定する基幹放送事業者（同法は未符号化であり入力とする。）。 -/
@[provision "4_5/2", term "放送法（昭和二十五年法律第百三十二号）第二条第二十三号に規定する基幹放送事業者"
    en "basic broadcaster under Article 2(23) of the Broadcast Act" status "external"]
def «第四条の五_放送法の基幹放送事業者» (w : «第四条の五_基幹放送事業者の事実») (p : Ref «民法».«人») : Prop :=
  w.«第四条の五_放送法第二条第二十三号に規定する基幹放送事業者である» p = true

instance (w : «第四条の五_基幹放送事業者の事実») (p : Ref «民法».«人») :
    Decidable («第四条の五_放送法の基幹放送事業者» w p) := by
  unfold «第四条の五_放送法の基幹放送事業者»; infer_instance

/-- 第二項括弧書: 「基幹放送事業者」とは、放送法第二条第二十三号に規定する基幹放送事業者をいい、日本放送協会及び
放送大学学園を除く（第十四条の五第二項、第十六条の六の二第二項及び第十六条の八の五第二項において同じ。）。 -/
@[provision "4_5/2", term "基幹放送事業者（放送法（昭和二十五年法律第百三十二号）第二条第二十三号に規定する基幹放送事業者をいい、日本放送協会及び放送大学学園（放送大学学園法（平成十四年法律第百五十六号）第三条に規定する放送大学学園をいう。）を除く。第十四条の五第二項、第十六条の六の二第二項及び第十六条の八の五第二項において同じ。）"
    en "basic broadcaster (a basic broadcaster under Article 2(23) of the Broadcast Act, excluding Japan Broadcasting Corporation and The Open University of Japan; the same applies in Articles 14-5(2), 16-6-2(2) and 16-8-5(2))"]
def «第四条の五_基幹放送事業者» (w : «第四条の五_基幹放送事業者の事実») (p : Ref «民法».«人») : Prop :=
  «第四条の五_放送法の基幹放送事業者» w p ∧
  w.«第四条の五_日本放送協会である» p = false ∧ w.«第四条の五_放送大学学園である» p = false

instance (w : «第四条の五_基幹放送事業者の事実») (p : Ref «民法».«人») : Decidable («第四条の五_基幹放送事業者» w p) := by
  unfold «第四条の五_基幹放送事業者»; infer_instance

/-- 第二項: 基幹放送事業者の放送設備により放送をさせる方法（放送をさせる事業者が基幹放送事業者である。）。 -/
@[provision "4_5/2", term "基幹放送事業者（放送法（昭和二十五年法律第百三十二号）第二条第二十三号に規定する基幹放送事業者をいい、日本放送協会及び放送大学学園（放送大学学園法（平成十四年法律第百五十六号）第三条に規定する放送大学学園をいう。）を除く。第十四条の五第二項、第十六条の六の二第二項及び第十六条の八の五第二項において同じ。）の放送設備により放送をさせる方法"
    en "the method of having it broadcast through the broadcasting facilities of a basic broadcaster"]
def «第四条の五_基幹放送事業者の放送設備により放送をさせる方法» (w : «第四条の五_基幹放送事業者の事実»)
    (m : Option (Ref «民法».«人»)) : Prop :=
  match m with
  | some e => «第四条の五_基幹放送事業者» w e
  | none => False

instance (w : «第四条の五_基幹放送事業者の事実») (m : Option (Ref «民法».«人»)) :
    Decidable («第四条の五_基幹放送事業者の放送設備により放送をさせる方法» w m) := by
  unfold «第四条の五_基幹放送事業者の放送設備により放送をさせる方法»; split <;> infer_instance

/-- 第二項: その他これ（基幹放送事業者の放送設備により放送をさせる方法）に準ずるものとして内閣府令で定める方法
（委任事項）。 -/
@[provision "4_5/2", term "これに準ずるものとして内閣府令で定める方法" en "method equivalent thereto specified by Cabinet Office Ordinance" status "delegated"]
def «第四条の五_放送に準ずるものとして内閣府令で定める方法» (w : «第四条の五の広告の事実»)
    (a : Ref «第十三条の四_第三十七条の広告») : Prop :=
  w.«第四条の五_放送に準ずるものとして内閣府令で定める方法による» a = true

instance (w : «第四条の五の広告の事実») (a : Ref «第十三条の四_第三十七条の広告») :
    Decidable («第四条の五_放送に準ずるものとして内閣府令で定める方法» w a) := by
  unfold «第四条の五_放送に準ずるものとして内閣府令で定める方法»; infer_instance

/-- 第二項: 準用金融商品取引法第三十七条第一項に規定する行為（広告等）を基幹放送事業者の放送設備により放送をさせる
方法その他これに準ずるものとして内閣府令で定める方法によりする場合。 -/
@[provision "4_5/2", term "準用金融商品取引法第三十七条第一項に規定する行為を基幹放送事業者（放送法（昭和二十五年法律第百三十二号）第二条第二十三号に規定する基幹放送事業者をいい、日本放送協会及び放送大学学園（放送大学学園法（平成十四年法律第百五十六号）第三条に規定する放送大学学園をいう。）を除く。第十四条の五第二項、第十六条の六の二第二項及び第十六条の八の五第二項において同じ。）の放送設備により放送をさせる方法その他これに準ずるものとして内閣府令で定める方法によりする場合"
    en "where the act under Art. 37(1) of the FIEA as applied is performed by having it broadcast through a basic broadcaster's facilities or by an equivalent method specified by Cabinet Office Ordinance"]
def «第四条の五第二項の方法によりする場合» (w : «第四条の五の広告の事実») (a : Ref «第十三条の四_第三十七条の広告») :
    Prop :=
  «第十三条の四_第三十七条の広告等» w.«to第十三条の四_第三十七条の広告の事実» a ∧
  («第四条の五_基幹放送事業者の放送設備により放送をさせる方法» w.«to第四条の五_基幹放送事業者の事実»
      (w.«第四条の五_放送設備により放送をさせる事業者» a) ∨
    «第四条の五_放送に準ずるものとして内閣府令で定める方法» w a)

instance (w : «第四条の五の広告の事実») (a : Ref «第十三条の四_第三十七条の広告») :
    Decidable («第四条の五第二項の方法によりする場合» w a) := by
  unfold «第四条の五第二項の方法によりする場合»; infer_instance

/-- 第二項第一号: 顧客が行う特定預金等契約の締結について指標に係る変動を直接の原因として損失が生ずることとなる
おそれがある場合にあつては、当該おそれがある旨を表示した。 -/
@[provision "4_5/2/1", term "顧客が行う特定預金等契約の締結について金利、通貨の価格、金融商品市場における相場その他の指標に係る変動を直接の原因として損失が生ずることとなるおそれがある場合にあつては、当該おそれがある旨"
    en "where the customer's conclusion of the contract may cause a loss directly from fluctuations in an indicator, the fact of that risk"]
def «第四条の五第二項第一号の事項を表示した» (w : «第四条の五の広告の事実») (a : Ref «第十三条の四_第三十七条の広告») :
    Prop :=
  «第四条の五_指標に係る変動を直接の原因として損失が生ずるおそれがある場合» w a →
    w.«第四条の五_損失が生ずるおそれがある旨を表示した» a = true

instance (w : «第四条の五の広告の事実») (a : Ref «第十三条の四_第三十七条の広告») :
    Decidable («第四条の五第二項第一号の事項を表示した» w a) := by
  unfold «第四条の五第二項第一号の事項を表示した»; infer_instance

/-- 第二項第二号: 前号に掲げる事項に準ずるものとして内閣府令で定める事項（委任事項）を表示した。 -/
@[provision "4_5/2/2", term "前号に掲げる事項に準ずるものとして内閣府令で定める事項" en "matters equivalent to the preceding item specified by Cabinet Office Ordinance" status "delegated"]
def «第四条の五第二項第二号の事項を表示した» (w : «第四条の五の広告の事実») (a : Ref «第十三条の四_第三十七条の広告») :
    Prop :=
  w.«第四条の五_第二項第二号の内閣府令で定める事項を表示した» a = true

instance (w : «第四条の五の広告の事実») (a : Ref «第十三条の四_第三十七条の広告») :
    Decidable («第四条の五第二項第二号の事項を表示した» w a) := by
  unfold «第四条の五第二項第二号の事項を表示した»; infer_instance

/-- 第二項: 前項の規定にかかわらず、政令で定めるものは第一号及び第二号に掲げるものとする。それらを表示した。 -/
@[provision "4_5/2", term "準用金融商品取引法第三十七条第一項に規定する行為を基幹放送事業者（放送法（昭和二十五年法律第百三十二号）第二条第二十三号に規定する基幹放送事業者をいい、日本放送協会及び放送大学学園（放送大学学園法（平成十四年法律第百五十六号）第三条に規定する放送大学学園をいう。）を除く。第十四条の五第二項、第十六条の六の二第二項及び第十六条の八の五第二項において同じ。）の放送設備により放送をさせる方法その他これに準ずるものとして内閣府令で定める方法によりする場合における準用金融商品取引法第三十七条第一項第三号に規定する政令で定めるものは、前項の規定にかかわらず、次に掲げるものとする"
    en "in that case the matters specified by Cabinet Order under Art. 37(1)(iii) of the FIEA as applied are, notwithstanding the preceding paragraph, the following"]
def «第四条の五第二項の事項を表示した» (w : «第四条の五の広告の事実») (a : Ref «第十三条の四_第三十七条の広告») : Prop :=
  «第四条の五第二項第一号の事項を表示した» w a ∧ «第四条の五第二項第二号の事項を表示した» w a

instance (w : «第四条の五の広告の事実») (a : Ref «第十三条の四_第三十七条の広告») :
    Decidable («第四条の五第二項の事項を表示した» w a) := by
  unfold «第四条の五第二項の事項を表示した»; infer_instance

/-! ## 政令で定めるもの -/

/-- 第一項・第二項: 準用金融商品取引法第三十七条第一項第三号に規定する政令で定めるものを表示した。第二項の方法による
広告等では同項各号に掲げるもの（前項の規定にかかわらず）、それ以外では第一項各号に掲げるもの。 -/
@[provision "4_5/1", term "準用金融商品取引法第三十七条第一項第三号に規定する政令で定めるもの"
    en "the matters specified by Cabinet Order under Art. 37(1)(iii) of the Financial Instruments and Exchange Act as applied", defines «銀行法».«第十三条の四_第三十七条第一項第三号の事項を表示した»]
def «第四条の五の政令で定めるものを表示した» (w : «第四条の五の広告の事実») (a : Ref «第十三条の四_第三十七条の広告») :
    Prop :=
  if «第四条の五第二項の方法によりする場合» w a then «第四条の五第二項の事項を表示した» w a
  else «第四条の五第一項の事項を表示した» w a

instance (w : «第四条の五の広告の事実») (a : Ref «第十三条の四_第三十七条の広告») :
    Decidable («第四条の五の政令で定めるものを表示した» w a) := by
  unfold «第四条の五の政令で定めるものを表示した»; infer_instance

end «銀行法施行令»
