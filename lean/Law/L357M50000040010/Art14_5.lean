import Horei
import Law.L356AC0000000059.Art13
import Law.L357M50000040010.Art14_2
import Law.L357M50000040010.Art14_4

/-! # 銀行法施行規則 第十四条の五（法第十三条第二項の規定の適用に関し必要な事項）

法第十三条第二項前段の「当該銀行及び当該子会社等又は当該子会社等の同一人に対する信用の供与等の額」（第一項〜第三項）と
「自己資本の純合計額」（第四項）の計算方法を定める（法第十三条第六項の委任）。

* 第二項第一号の単体信用供与等総額は第十四条の二の `«施行規則第十四条の二_単体信用供与等総額»` を当該銀行と当該同一人に
  ついて呼ぶ。
* 第二項第二号の子法人等は第十四条の四括弧書の `«第十四条の四_子法人等»`（「次条第二項第二号…において同じ」）で判断する。
  第十四条の二第一項及び第二項の「規定の例により」計算するとは、子法人等を信用の供与等を行う者として同条の計算を当該同一人に
  ついて呼ぶことである。
* 第三項の調整対象額は、子会社等（法第十三条の `«第十三条の子会社等»`）のする当該同一人（政令で定める特殊の関係のある者を
  含む。第十四条の二の `«施行規則第十四条の二_同一人に係る»`）に対する資金の貸付けの額のうち、当該銀行又は他の子会社等が
  保証している額（貸付けの額を上限とする。）の合計に、金融庁長官が定める額（告示への委任）を加えた額とする。
* 第一項の控除後の額は自然数の差（負にならない。）とする。
* 第四項の自己資本の純合計額は、法第十四条の二第二号に掲げる基準（告示。同条では入力）に従い算出される自己資本の額
  （入力）に金融庁長官が定める調整（告示への委任。符号付きの額）を加えた額（負となるときは零）とする。
* 本条は法第十三条第六項の委任（`«銀行法».«第十三条の信用の供与等の額»`、`«銀行法».«第十三条の自己資本の純合計額»`）
  に答える（`defines part` / `defines`）。

関係による符号化（`Horei.Relation`）:
* 当該銀行と同一人は人（`Ref «民法».«人»`）であり、規定はこれらを `«銀行»`・`«同一人»` として受け取る（参照符号化は
  第十四条の二の事実の中の法第十三条の事情の記録から取り出していた。）。状況 `«第十四条の五の事実»` は第十四条の二の事実
  （法第十三条の事実を含む。）と第十四条の四の事実（子法人等の判断）を拡張する。
* 子法人等の信用の供与等は、その子法人等が行つた法第十三条の取引（`«行つた信用の供与等»`）であり、第十四条の二の計算は
  同じ状況の上でその子法人等を信用の供与等を行う者として呼ぶ（参照符号化は子法人等ごとに第十四条の二の事実の記録を受け取り、
  同一人を置き換えていた。同一人は規定の引数なので置き換えを要しない。）。子法人等は当該状況の人
  （`«この状況の人»`）から探す。
* 子会社等のする資金の貸付けは、その子会社等が行つた法第十三条の取引のうち資金の貸付けであるもの（取引の事実
  `«第十四条の五_資金の貸付けである»`）であり、貸付けの額はその取引の事実、相手方は法第十三条第五項の規定を適用する相手方
  とする。保証している額はその貸付けと保証している者（人）の間の事実 `«第十四条の五_保証している額»` とする（参照符号化の
  貸付け・保証の記録と番号に代わる。）。
* 第三項の金融庁長官が定める額は当該銀行と当該同一人の組の事実、第四項の額は当該銀行の事実（第四項の状況
  `«第十四条の五第四項の事実»`）とする。
-/


-- lint: allow reference 14_5/2 「前項に規定する」は合算信用供与等総額の語が前項で用いられる箇所を指すだけであり、前項の額は本項の総額から計算される（本項から前項を呼ぶと循環する。）。
-- lint: allow reference 14_5/3 「第一項に規定する」は調整対象額の語が第一項で用いられる箇所を指すだけであり、第一項の額は本項の調整対象額から計算される（本項から第一項を呼ぶと循環する。）。
-- lint: allow reference 14_5/4 法第十四条の二第二号の基準は告示に委ねられ、同条の符号化には基準に従い算出される自己資本の額の定義がない。その額を入力とする。

open Horei «銀行法»

namespace «銀行法施行規則»

instrument "357M50000040010" "357M50000040010_20260930_508M60000002086" "府省令" "銀行法施行規則"

/-! ## 事実 -/

/-- 第一項〜第三項: 当該銀行及び子会社等の一の同一人に対する信用の供与等の額の計算に必要な事実（第十四条の二の事実と
第十四条の四の事実を含む。）。 -/
@[provision "14_5/3", situation]
structure «第十四条の五の事実» extends «第十四条の二の事実», «第十四条の四の事実» where
  /-- 第三項: その取引（法第十三条の取引）が資金の貸付けであるか。 -/
  «第十四条の五_資金の貸付けである» : Ref «第十三条の取引» → Bool
  /-- 第三項: その資金の貸付けの額（円。資金の貸付けである場合に限つて問う。）。 -/
  «第十四条の五_資金の貸付けの額» : Ref «第十三条の取引» → Nat
  /-- 第三項: その資金の貸付けについて、その者が保証している額（円。保証していなければ零。）。 -/
  «第十四条の五_保証している額» :
    («資金の貸付け» : Ref «第十三条の取引») → («保証している者» : Ref «民法».«人») → Nat
  /-- 第三項: 当該銀行の当該同一人に係る調整対象額として金融庁長官が定める額（円。告示への委任）。 -/
  «第十四条の五_調整対象額として金融庁長官が定める額» :
    («銀行» : Ref «民法».«人») → («同一人» : Ref «民法».«人») → Nat
attribute [provision "14_5/3", term "資金の貸付け" en "loan of funds"] «銀行法施行規則».«第十四条の五の事実».«第十四条の五_資金の貸付けである»
attribute [provision "14_5/3", term "当該子会社等（法第十三条第二項前段に規定する子会社等をいう。以下この条において同じ。）のする資金の貸付けの額" en "amount of the loan of funds made by the subsidiary company, etc."] «銀行法施行規則».«第十四条の五の事実».«第十四条の五_資金の貸付けの額»
attribute [provision "14_5/3", term "保証している額" en "amount guaranteed"] «銀行法施行規則».«第十四条の五の事実».«第十四条の五_保証している額»
attribute [provision "14_5/3", term "金融庁長官が定める額" en "amount specified by the Commissioner of the Financial Services Agency" status "delegated"] «銀行法施行規則».«第十四条の五の事実».«第十四条の五_調整対象額として金融庁長官が定める額»

/-! ## 第二項 合算信用供与等総額 -/

/-- 第二項第一号: 当該銀行について第十四条の二第一項及び第二項の規定により計算した単体信用供与等総額。 -/
@[provision "14_5/2/1", term "当該銀行について第十四条の二第一項及び第二項の規定により計算した単体信用供与等総額" en "the total amount of non-consolidated credit extension, etc. calculated for the bank under Article 14-2(1) and (2)"]
def «第十四条の五第二項第一号の額» (w : «第十四条の五の事実») («銀行» «同一人» : Ref «民法».«人») : Nat :=
  «施行規則第十四条の二_単体信用供与等総額» w.«to第十四条の二の事実» «銀行» «同一人»

/-- 第二項第二号: 当該銀行の子法人等（第十四条の四括弧書。この状況の人から探す。）について第十四条の二第一項及び第二項の規定の例により計算した信用の供与等の総額（子法人等
を信用の供与等を行う者として、当該同一人について同条の計算をする。）。 -/
@[provision "14_5/2/2", term "当該銀行の子法人等について第十四条の二第一項及び第二項の規定の例により計算した信用の供与等の総額" en "the total amount of credit extension, etc. calculated for the subsidiary entities of the bank in accordance with Article 14-2(1) and (2)"]
def «第十四条の五第二項第二号の額» (w : «第十四条の五の事実») («銀行» «同一人» : Ref «民法».«人») : Nat :=
  ((w.«この状況の人».eraseDups.filter
      (fun c => decide («第十四条の四_子法人等» w.«to第十四条の四の事実» «銀行» c))).map
    (fun c => «施行規則第十四条の二_単体信用供与等総額» w.«to第十四条の二の事実» c «同一人»)).sum

/-- 第二項: 「合算信用供与等総額」とは、次の各号に掲げる額の合計額をいう。 -/
@[provision "14_5/2", term "前項に規定する「合算信用供与等総額」とは、次の各号に掲げる額の合計額をいう" en "\"aggregate total amount of credit extension, etc.\" prescribed in the preceding paragraph means the sum of the amounts listed in the following items"]
def «第十四条の五_合算信用供与等総額» (w : «第十四条の五の事実») («銀行» «同一人» : Ref «民法».«人») : Nat :=
  «第十四条の五第二項第一号の額» w «銀行» «同一人» + «第十四条の五第二項第二号の額» w «銀行» «同一人»

/-! ## 第三項 調整対象額 -/

/-- 第三項括弧書: 当該子会社等（法第十三条第二項前段に規定する子会社等をいう。）の一覧。 -/
@[provision "14_5/3", term "当該子会社等（法第十三条第二項前段に規定する子会社等をいう。以下この条において同じ" en "the subsidiary companies, etc. (meaning subsidiary companies, etc. prescribed in the first sentence of Article 13(2) of the Act; the same applies hereinafter in this Article)"]
def «第十四条の五_子会社等の一覧» (w : «第十四条の五の事実») («銀行» : Ref «民法».«人») : List (Ref «民法».«人») :=
  «第十三条の子会社等の一覧» w.«to第十四条の二の事実».«to第十四条の事実».«to第十三条の事実» «銀行»

/-- 第三項: 取引が、その子会社等のする当該同一人に対する資金の貸付けである（相手方は法第十三条第五項により規定を適用する
相手方。当該同一人と政令で定める特殊の関係のある者を含む。）。 -/
@[provision "14_5/3", term "当該子会社等（法第十三条第二項前段に規定する子会社等をいう。以下この条において同じ。）のする資金の貸付け" en "loan of funds made by the subsidiary company, etc."]
def «第十四条の五第三項_子会社等の同一人に対する貸付け» (w : «第十四条の五の事実») («同一人» : Ref «民法».«人»)
    («資金の貸付け» : Ref «第十三条の取引») : Prop :=
  w.«第十四条の五_資金の貸付けである» «資金の貸付け» = true ∧
  «施行規則第十四条の二_同一人に係る» w.«to第十四条の二の事実» «同一人» «資金の貸付け»

instance (w : «第十四条の五の事実») (s : Ref «民法».«人») (t : Ref «第十三条の取引») :
    Decidable («第十四条の五第三項_子会社等の同一人に対する貸付け» w s t) := by
  unfold «第十四条の五第三項_子会社等の同一人に対する貸付け»; infer_instance

/-- 第三項: 子会社等 c のする資金の貸付けを保証している者のうち、当該銀行又は他の子会社等（c 以外の子会社等）。 -/
@[provision "14_5/3", term "当該銀行又は他の子会社等" en "the bank or another subsidiary company, etc."]
def «第十四条の五第三項_当該銀行又は他の子会社等» (w : «第十四条の五の事実») («銀行» «子会社等» : Ref «民法».«人») :
    List (Ref «民法».«人») :=
  «銀行» :: («第十四条の五_子会社等の一覧» w «銀行»).filter (fun g => g != «子会社等»)

/-- 第三項: 子会社等のする一の資金の貸付けの額のうち当該銀行又は他の子会社等が保証している額（貸付けの額を上限とする。）。 -/
@[provision "14_5/3", term "当該子会社等（法第十三条第二項前段に規定する子会社等をいう。以下この条において同じ。）のする資金の貸付けの額のうち当該銀行又は他の子会社等が保証している額" en "the portion of the amount of a loan of funds made by the subsidiary company, etc. that the bank or another subsidiary company, etc. guarantees"]
def «第十四条の五第三項_保証している額» (w : «第十四条の五の事実») («銀行» «子会社等» : Ref «民法».«人»)
    («資金の貸付け» : Ref «第十三条の取引») : Nat :=
  min (w.«第十四条の五_資金の貸付けの額» «資金の貸付け»)
    ((«第十四条の五第三項_当該銀行又は他の子会社等» w «銀行» «子会社等»).map
      (fun g => w.«第十四条の五_保証している額» «資金の貸付け» g)).sum

/-- 第三項: 金融庁長官が定める額（告示への委任）。 -/
@[provision "14_5/3", term "金融庁長官が定める額" en "amount specified by the Commissioner of the Financial Services Agency" status "delegated"]
def «第十四条の五第三項_金融庁長官が定める額» (w : «第十四条の五の事実») («銀行» «同一人» : Ref «民法».«人») : Nat :=
  w.«第十四条の五_調整対象額として金融庁長官が定める額» «銀行» «同一人»

/-- 第三項: 「調整対象額」とは、当該子会社等のする資金の貸付けの額のうち当該銀行又は他の子会社等が保証している額その他
金融庁長官が定める額をいう（当該同一人に係るもの）。 -/
@[provision "14_5/3", term "第一項に規定する「調整対象額」とは、当該子会社等（法第十三条第二項前段に規定する子会社等をいう。以下この条において同じ。）のする資金の貸付けの額のうち当該銀行又は他の子会社等が保証している額その他金融庁長官が定める額をいう" en "\"adjustment amount\" prescribed in paragraph 1 means the portion of the amount of loans of funds made by the subsidiary companies, etc. that the bank or other subsidiary companies, etc. guarantee, and other amounts specified by the Commissioner of the Financial Services Agency"]
def «第十四条の五_調整対象額» (w : «第十四条の五の事実») («銀行» «同一人» : Ref «民法».«人») : Nat :=
  ((«第十四条の五_子会社等の一覧» w «銀行»).map (fun c =>
    (((w.«行つた信用の供与等» c).eraseDups.filter
        (fun t => decide («第十四条の五第三項_子会社等の同一人に対する貸付け» w «同一人» t))).map
      («第十四条の五第三項_保証している額» w «銀行» c)).sum)).sum +
  «第十四条の五第三項_金融庁長官が定める額» w «銀行» «同一人»

/-! ## 第一項 -/

/-- 第一項: 法第十三条第二項前段に規定する当該銀行及び当該子会社等又は当該子会社等の同一人に対する信用の供与等の額は、
合算信用供与等総額から当該同一人に係る調整対象額を控除して計算するものとする（負となるときは零）。 -/
@[provision "14_5/1", term "法第十三条第二項前段に規定する当該銀行及び当該子会社等又は当該子会社等の同一人に対する信用の供与等の額は、合算信用供与等総額から当該同一人に係る調整対象額を控除して計算するものとする" en "the amount of credit extension, etc. by the bank and its subsidiary companies, etc. or by its subsidiary companies, etc. to the same person prescribed in the first sentence of Article 13(2) of the Act is calculated by deducting the adjustment amount for that same person from the aggregate total amount of credit extension, etc.", defines part «銀行法».«第十三条の信用の供与等の額»]
def «第十四条の五_銀行及び子会社等の同一人に対する信用の供与等の額» (w : «第十四条の五の事実»)
    («銀行» «同一人» : Ref «民法».«人») : Nat :=
  «第十四条の五_合算信用供与等総額» w «銀行» «同一人» - «第十四条の五_調整対象額» w «銀行» «同一人»

/-! ## 第四項 自己資本の純合計額 -/

/-- 第四項: 自己資本の純合計額の計算に必要な、銀行の事実。 -/
@[provision "14_5/4", situation]
structure «第十四条の五第四項の事実» where
  /-- その銀行の、法第十四条の二第二号に掲げる基準に従い算出される自己資本の額（円。同号の基準は告示による。）。 -/
  «第十四条の五_法第十四条の二第二号の基準に従い算出される自己資本の額» : Ref «民法».«人» → Nat
  /-- その銀行について、金融庁長官が定めるところにより加える必要な調整の額（円。減ずる調整は負。告示への委任）。 -/
  «第十四条の五_金融庁長官が定めるところにより加える調整の額» : Ref «民法».«人» → Int
attribute [provision "14_5/4", term "法第十四条の二第二号に掲げる基準に従い算出される自己資本の額" en "amount of equity capital calculated under the standard in Article 14-2(ii) of the Act"] «銀行法施行規則».«第十四条の五第四項の事実».«第十四条の五_法第十四条の二第二号の基準に従い算出される自己資本の額»
attribute [provision "14_5/4", term "金融庁長官が定めるところにより必要な調整" en "necessary adjustments as specified by the Commissioner of the Financial Services Agency" status "delegated"] «銀行法施行規則».«第十四条の五第四項の事実».«第十四条の五_金融庁長官が定めるところにより加える調整の額»

/-- 第四項: 金融庁長官が定めるところにより必要な調整（告示への委任）。 -/
@[provision "14_5/4", term "金融庁長官が定めるところにより必要な調整" en "necessary adjustments as specified by the Commissioner of the Financial Services Agency" status "delegated"]
def «第十四条の五第四項_必要な調整» (w : «第十四条の五第四項の事実») («銀行» : Ref «民法».«人») : Int :=
  w.«第十四条の五_金融庁長官が定めるところにより加える調整の額» «銀行»

/-- 第四項: 法第十三条第二項前段に規定する自己資本の純合計額は、法第十四条の二第二号に掲げる基準に従い算出される自己資本
の額について金融庁長官が定めるところにより必要な調整を加えた額とする（負となるときは零）。 -/
@[provision "14_5/4", term "法第十三条第二項前段に規定する自己資本の純合計額は、法第十四条の二第二号に掲げる基準に従い算出される自己資本の額について金融庁長官が定めるところにより必要な調整を加えた額とする"
    en "the net total amount of equity capital prescribed in the first sentence of Article 13(2) of the Act is the amount of equity capital calculated under the standard listed in Article 14-2(ii) of the Act with the necessary adjustments specified by the Commissioner of the Financial Services Agency added", defines «銀行法».«第十三条の自己資本の純合計額»]
def «第十四条の五第四項_自己資本の純合計額» (w : «第十四条の五第四項の事実») («銀行» : Ref «民法».«人») : Nat :=
  ((w.«第十四条の五_法第十四条の二第二号の基準に従い算出される自己資本の額» «銀行» : Int) +
    «第十四条の五第四項_必要な調整» w «銀行»).toNat

end «銀行法施行規則»
