import Horei
import Law.L356AC0000000059.Art2
import Law.L356AC0000000059.Art10
import Law.L356AC0000000059.Art16_2
import Law.L356AC0000000059.Art52_21_2

/-! # 銀行法施行規則 第三十四条の十四の四（銀行持株会社が行うことができるグループに属する会社の業務）

法第五十二条の二十一の二第一項の「内閣府令で定めるもの」（銀行持株会社がグループに属する二以上の会社に
代わつて行うことができる共通業務。第一項第一号〜第十八号）と、同条第二項ただし書の「内閣府令で定める
軽易な業務」（第二項）を、関係による符号化（`Horei.Relation`）で定める。

読み方:

* 代わつて行う業務は、法第五十二条の二十一の二と同じ第二条第二十五項の実体 `«業務»`（`Ref «業務»`）であり、
  規定は銀行持株会社（`Ref «民法».«人»`）とその業務を受け取る。業務の種類（各号の別）、附帯する業務であるか、
  第五号・第十二号・第十三号の事実はその業務の事実として問う（状況 `«第三十四条の十四の四の事実»`。法第五十二条の
  二十一の二、法第十六条の二及び法第十条の状況を拡張する。）。
* 代わつて業務を行う相手方の会社は、法第五十二条の二十一の二の業務の事実 `«代わつて業務を行う相手方の会社»`
  （人を指す。）による。「当該銀行持株会社グループに属する会社」は、相手方の会社がいずれも同条の
  `«第五十二条の二十一の二_グループに属する他の会社»` に当たることで判断する（旧符号化は会社の番号の一覧と、
  番号で対応する会社の事実の一覧によつていた。）。
* 第一号・第十号・第十一号の「銀行、長期信用銀行及び銀行業を営む外国の会社」は、相手方の会社がいずれも法第二条の
  `«銀行»`、法第十六条の二の `«長期信用銀行»`（旧符号化は会社の事実の PLACEHOLDER によつていた。）又は同条
  第一項第七号に掲げる会社（銀行業を営む外国の会社）であることとし、その人の事実で判断する。
* 第十三号の「法第十条の規定により営む業務」は、開発する商品に係る業務（業務の事実
  `«第三十四条の十四の四_開発する商品に係る業務»`、別の `«業務»` の実体）が法第十条第一項又は第二項の業務
  （`«第一項の業務»`・`«第二項の業務»`）であることで判断する（旧符号化は業務の種類の列挙子に法第十条の業務の
  記録を持たせていた。）。
* 第五号の「原則として、事業用不動産に限る」は判断を要する事項（`status "open"`）で、賃貸の場合に限つて問う。
  第十二号括弧書の除外は、その業務が担保の目的となる財産の評価・管理等の業務であるかを入力とする。
* 第二項の「外国の会社に係る業務を除く」は、相手方の会社のいずれかが法第十六条の二の `«外国の会社»` で
  あることで判断する。
* 本条は法第五十二条の二十一の二の委任事項 `«第五十二条の二十一の二_内閣府令で定める共通業務»` と
  `«第五十二条の二十一の二_内閣府令で定める軽易な業務»` に答える（`defines`）。本条の規定は、グループを定める
  銀行持株会社を併せて受け取る。 -/


open Horei «銀行法»

namespace «銀行法施行規則»

instrument "357M50000040010" "357M50000040010_20260930_508M60000002086" "府省令" "銀行法施行規則"

/-! ## 事実 -/

/-- 第一項第五号: 不動産に係る業務の別。 -/
@[provision "34_14_4/1/5", term "不動産（原則として、事業用不動産に限る。）の賃貸又は当該会社が所有する不動産若しくはそれに付随する設備の保守、点検その他の管理" en "leasing of real estate (in principle limited to business-use real estate) or maintenance, inspection or other management of real estate owned by the company or equipment attached to it"]
inductive «第三十四条の十四の四第五号の業務の別» where
  /-- 当該銀行持株会社グループに属する会社に対する不動産の賃貸。 -/
  | «不動産の賃貸»
  /-- 当該会社が所有する不動産若しくはそれに付随する設備の保守、点検その他の管理。 -/
  | «不動産又は付随する設備の管理»
  deriving Repr, DecidableEq
attribute [provision "34_14_4/1/5", term "不動産（原則として、事業用不動産に限る。）の賃貸" en "leasing of real estate (in principle limited to business-use real estate)"] «銀行法施行規則».«第三十四条の十四の四第五号の業務の別».«不動産の賃貸»
attribute [provision "34_14_4/1/5", term "当該会社が所有する不動産若しくはそれに付随する設備の保守、点検その他の管理" en "maintenance, inspection or other management of real estate owned by the company or equipment attached to it"] «銀行法施行規則».«第三十四条の十四の四第五号の業務の別».«不動産又は付随する設備の管理»

/-- 第一項各号: 銀行持株会社が代わつて行う業務の種類（いずれの号に掲げる業務の内容であるか）。 -/
@[provision "34_14_4/1"]
inductive «第三十四条の十四の四の業務の種類» where
  /-- 第一号: 銀行、長期信用銀行及び銀行業を営む外国の会社の資産の運用に係る業務。 -/
  | «資産の運用に係る業務»
  /-- 第二号: 会社のために事業の譲渡若しくは譲受け、合併、会社の分割、株式交換、株式移転、株式交付又は
  株式等の譲渡若しくは取得に関する交渉を行う業務。 -/
  | «事業の譲渡等に関する交渉を行う業務»
  /-- 第三号: 会社が信用供与を行おうとする場合における当該信用供与の判断の前提となる審査を行う業務。 -/
  | «信用供与の判断の前提となる審査を行う業務»
  /-- 第四号: 会社のために電子計算機を使用することにより機能するシステムの設計、開発、運用若しくは保守又は
  プログラムの設計、作成、販売（附属機器の販売を含む。）若しくは保守を行う業務。 -/
  | «システム又はプログラムの設計等を行う業務»
  /-- 第五号: 会社に対する不動産の賃貸又は会社が所有する不動産等の管理を行う業務。 -/
  | «不動産の賃貸又は管理を行う業務» («不動産に係る業務の別» : «第三十四条の十四の四第五号の業務の別»)
  /-- 第六号: 会社の役員又は職員のための福利厚生に関する事務を行う業務。 -/
  | «福利厚生に関する事務を行う業務»
  /-- 第七号: 会社の事務の用に供する物品の購入又は管理を行う業務。 -/
  | «物品の購入又は管理を行う業務»
  /-- 第八号: 会社の事務に係る文書、証票その他の書類の印刷又は製本を行う業務。 -/
  | «書類の印刷又は製本を行う業務»
  /-- 第九号: 会社に機械類その他の物件を使用させる業務。 -/
  | «機械類その他の物件を使用させる業務»
  /-- 第十号: 銀行、長期信用銀行及び銀行業を営む外国の会社の顧客である事業者等の経営に関する相談に
  応ずる業務。 -/
  | «顧客である事業者等の経営に関する相談に応ずる業務»
  /-- 第十一号: 銀行、長期信用銀行及び銀行業を営む外国の会社の顧客である個人の財産形成に関する相談に
  応ずる業務。 -/
  | «顧客である個人の財産形成に関する相談に応ずる業務»
  /-- 第十二号: 会社の業務に関する広告、宣伝、調査、情報の分析又は情報の提供を行う業務。 -/
  | «広告宣伝調査情報の分析又は提供を行う業務»
  /-- 第十三号: 商品の開発を行う業務（開発する商品に係る業務は業務の事実として問う。）。 -/
  | «商品の開発を行う業務»
  /-- 第十四号: 会社の事務に係る計算を行う業務。 -/
  | «事務に係る計算を行う業務»
  /-- 第十五号: 会社の事務に係る文書、証票その他の書類の作成、整理、保管、発送又は配送を行う業務。 -/
  | «書類の作成整理保管発送又は配送を行う業務»
  /-- 第十六号: 会社と当該会社の顧客との間の事務の取次ぎを行う業務。 -/
  | «顧客との間の事務の取次ぎを行う業務»
  /-- 第十七号: 会社の役員又は職員に対する教育又は研修を行う業務。 -/
  | «役員又は職員に対する教育又は研修を行う業務»
  deriving Repr, DecidableEq
attribute [provision "34_14_4/1/1", term "資産の運用に係る業務" en "business relating to the management of assets"] «銀行法施行規則».«第三十四条の十四の四の業務の種類».«資産の運用に係る業務»
attribute [provision "34_14_4/1/2", term "事業の譲渡若しくは譲受け、合併、会社の分割、株式交換、株式移転、株式交付又は株式等の譲渡若しくは取得に関する交渉を行う業務" en "business of negotiating the transfer or acquisition of business, merger, company split, share exchange, share transfer, share delivery, or transfer or acquisition of shares, etc."] «銀行法施行規則».«第三十四条の十四の四の業務の種類».«事業の譲渡等に関する交渉を行う業務»
attribute [provision "34_14_4/1/3", term "当該信用供与の判断の前提となる審査を行う業務" en "business of conducting examinations that form the basis of the credit decision"] «銀行法施行規則».«第三十四条の十四の四の業務の種類».«信用供与の判断の前提となる審査を行う業務»
attribute [provision "34_14_4/1/4", term "電子計算機を使用することにより機能するシステムの設計、開発、運用若しくは保守又はプログラムの設計、作成、販売（プログラムの販売に伴い必要となる附属機器の販売を含む。）若しくは保守を行う業務" en "business of designing, developing, operating or maintaining computer systems, or designing, creating, selling (including accessory equipment) or maintaining programs"] «銀行法施行規則».«第三十四条の十四の四の業務の種類».«システム又はプログラムの設計等を行う業務»
attribute [provision "34_14_4/1/5", term "不動産（原則として、事業用不動産に限る。）の賃貸又は当該会社が所有する不動産若しくはそれに付随する設備の保守、点検その他の管理を行う業務" en "business of leasing real estate or managing real estate and attached equipment"] «銀行法施行規則».«第三十四条の十四の四の業務の種類».«不動産の賃貸又は管理を行う業務»
attribute [provision "34_14_4/1/6", term "福利厚生に関する事務を行う業務" en "business of handling welfare affairs"] «銀行法施行規則».«第三十四条の十四の四の業務の種類».«福利厚生に関する事務を行う業務»
attribute [provision "34_14_4/1/7", term "事務の用に供する物品の購入又は管理を行う業務" en "business of purchasing or managing goods used in affairs"] «銀行法施行規則».«第三十四条の十四の四の業務の種類».«物品の購入又は管理を行う業務»
attribute [provision "34_14_4/1/8", term "事務に係る文書、証票その他の書類の印刷又は製本を行う業務" en "business of printing or binding documents, vouchers and other papers relating to affairs"] «銀行法施行規則».«第三十四条の十四の四の業務の種類».«書類の印刷又は製本を行う業務»
attribute [provision "34_14_4/1/9", term "機械類その他の物件を使用させる業務" en "business of letting others use machinery and other goods"] «銀行法施行規則».«第三十四条の十四の四の業務の種類».«機械類その他の物件を使用させる業務»
attribute [provision "34_14_4/1/10", term "顧客である事業者等の経営に関する相談に応ずる業務" en "business of consulting on the management of business operators, etc. who are customers"] «銀行法施行規則».«第三十四条の十四の四の業務の種類».«顧客である事業者等の経営に関する相談に応ずる業務»
attribute [provision "34_14_4/1/11", term "顧客である個人の財産形成に関する相談に応ずる業務" en "business of consulting on asset formation of individuals who are customers"] «銀行法施行規則».«第三十四条の十四の四の業務の種類».«顧客である個人の財産形成に関する相談に応ずる業務»
attribute [provision "34_14_4/1/12", term "広告、宣伝、調査、情報の分析又は情報の提供を行う業務" en "business of advertising, publicity, research, analysis of information or provision of information"] «銀行法施行規則».«第三十四条の十四の四の業務の種類».«広告宣伝調査情報の分析又は提供を行う業務»
attribute [provision "34_14_4/1/13", term "商品の開発を行う業務" en "business of developing products"] «銀行法施行規則».«第三十四条の十四の四の業務の種類».«商品の開発を行う業務»
attribute [provision "34_14_4/1/14", term "事務に係る計算を行う業務" en "business of performing calculations relating to affairs"] «銀行法施行規則».«第三十四条の十四の四の業務の種類».«事務に係る計算を行う業務»
attribute [provision "34_14_4/1/15", term "事務に係る文書、証票その他の書類の作成、整理、保管、発送又は配送を行う業務" en "business of preparing, organizing, storing, sending or delivering documents, vouchers and other papers relating to affairs"] «銀行法施行規則».«第三十四条の十四の四の業務の種類».«書類の作成整理保管発送又は配送を行う業務»
attribute [provision "34_14_4/1/16", term "事務の取次ぎを行う業務" en "business of acting as intermediary in affairs"] «銀行法施行規則».«第三十四条の十四の四の業務の種類».«顧客との間の事務の取次ぎを行う業務»
attribute [provision "34_14_4/1/17", term "役員又は職員に対する教育又は研修を行う業務" en "business of educating or training officers or employees"] «銀行法施行規則».«第三十四条の十四の四の業務の種類».«役員又は職員に対する教育又は研修を行う業務»

/-- 第三十四条の十四の四の判断に必要な、銀行持株会社がグループに属する会社に代わつて行う業務に関する事実
（業務ごと）。相手方の会社とその事実は法第五十二条の二十一の二、法第十六条の二及び法第二条の状況による。 -/
@[provision "34_14_4/1", situation]
structure «第三十四条の十四の四の事実» extends «第五十二条の二十一の二の事実», «第十六条の二の事実»,
    «第十条の事実» where
  /-- 第一項各号: その業務（附帯する業務であるときは、その附帯する主たる業務）が次に掲げる業務のいずれかの
  種類であるか。 -/
  «第三十四条の十四の四_業務が次に掲げる業務である» : Ref «業務» → Bool
  /-- 第一項各号: その業務が次に掲げる業務のいずれの種類であるか（前の事実が成り立つときだけ読む。）。 -/
  «第三十四条の十四の四_業務の種類» : Ref «業務» → «第三十四条の十四の四の業務の種類»
  /-- 第一項第十八号: その業務が、その種類の業務そのものではなく、これに附帯する業務であるか。 -/
  «第三十四条の十四の四_業務の種類の業務に附帯する業務である» : Ref «業務» → Bool
  /-- 第一項第五号: 賃貸する不動産が、原則として、事業用不動産に限られているか（判断を要する事項）。
  不動産の賃貸の場合に限つて問う。 -/
  «第三十四条の十四の四_賃貸する不動産が原則として事業用不動産に限られている» : Ref «業務» → Bool
  /-- 第一項第十二号括弧書: その業務が、当該銀行持株会社グループに属する会社の行う資金の貸付けその他の
  信用供与に係る債権の担保の目的となる財産の評価、当該担保の目的となつている財産の管理その他当該財産に
  関し必要となる事務を行う業務であるか。第十二号の業務の場合に限つて問う。 -/
  «第三十四条の十四の四_担保の目的となる財産の評価管理等の業務である» : Ref «業務» → Bool
  /-- 第一項第十三号: 開発する商品に係る業務（銀行が営む業務。商品の開発を行う業務の場合に限つて問う。）。 -/
  «第三十四条の十四の四_開発する商品に係る業務» : Ref «業務» → Ref «業務»
attribute [provision "34_14_4/1", term "次に掲げる業務" en "the business is one of the following businesses"] «銀行法施行規則».«第三十四条の十四の四の事実».«第三十四条の十四の四_業務が次に掲げる業務である»
attribute [provision "34_14_4/1/18", term "附帯する業務" en "incidental business"] «銀行法施行規則».«第三十四条の十四の四の事実».«第三十四条の十四の四_業務の種類の業務に附帯する業務である»
attribute [provision "34_14_4/1/5", term "原則として、事業用不動産に限る" en "limited in principle to business-use real estate"] «銀行法施行規則».«第三十四条の十四の四の事実».«第三十四条の十四の四_賃貸する不動産が原則として事業用不動産に限られている»
attribute [provision "34_14_4/1/12", term "当該銀行持株会社グループに属する会社の行う資金の貸付けその他の信用供与に係る債権の担保の目的となる財産の評価、当該担保の目的となつている財産の管理その他当該財産に関し必要となる事務を行う業務" en "business of evaluating property serving as collateral for claims arising from loans of funds or other credit extended by a company belonging to the group, managing that property, or performing other affairs necessary in relation to it"] «銀行法施行規則».«第三十四条の十四の四の事実».«第三十四条の十四の四_担保の目的となる財産の評価管理等の業務である»
attribute [provision "34_14_4/1/13", term "法第十条の規定により営む業務" en "business conducted under Article 10 of the Act"] «銀行法施行規則».«第三十四条の十四の四の事実».«第三十四条の十四の四_開発する商品に係る業務»

/-! ## 相手方の会社 -/

/-- 第一項各号: 業務を代わつて行う相手方の会社が、いずれも当該銀行持株会社グループに属する会社である。 -/
@[provision "34_14_4/1/2", term "当該銀行持株会社グループに属する会社" en "a company belonging to the bank holding company group"]
def «第三十四条の十四の四_相手方が当該銀行持株会社グループに属する会社である» (w : «第三十四条の十四の四の事実»)
    («銀行持株会社» : Ref «民法».«人») (u : Ref «業務») : Prop :=
  ∀ c ∈ w.«代わつて業務を行う相手方の会社» u,
    «第五十二条の二十一の二_グループに属する他の会社» w.«to第五十二条の二十一の二の事実» «銀行持株会社» c

instance (w : «第三十四条の十四の四の事実») (h : Ref «民法».«人») (u : Ref «業務») :
    Decidable («第三十四条の十四の四_相手方が当該銀行持株会社グループに属する会社である» w h u) := by
  unfold «第三十四条の十四の四_相手方が当該銀行持株会社グループに属する会社である»; infer_instance

/-- 第一項第一号・第十号・第十一号: 者 c が、銀行、長期信用銀行又は銀行業を営む外国の会社である。 -/
@[provision "34_14_4/1/1", term "銀行、長期信用銀行及び銀行業を営む外国の会社" en "banks, long-term credit banks and foreign companies engaged in banking"]
def «第三十四条の十四の四_銀行長期信用銀行又は銀行業を営む外国の会社である» (w : «第三十四条の十四の四の事実»)
    (c : Ref «民法».«人») : Prop :=
  «銀行» w.«to銀行の事実» c ∨
  «長期信用銀行» w.«to第十六条の二の事実» c ∨
  «第十六条の二第一項第七号に掲げる会社» w.«to第十六条の二の事実» c

instance (w : «第三十四条の十四の四の事実») (c : Ref «民法».«人») :
    Decidable («第三十四条の十四の四_銀行長期信用銀行又は銀行業を営む外国の会社である» w c) := by
  unfold «第三十四条の十四の四_銀行長期信用銀行又は銀行業を営む外国の会社である»; infer_instance

/-- 第一項第一号・第十号・第十一号: 相手方の会社が、いずれも当該銀行持株会社グループに属する銀行、長期信用
銀行又は銀行業を営む外国の会社である。 -/
@[provision "34_14_4/1/1", term "当該銀行持株会社グループに属する銀行、長期信用銀行及び銀行業を営む外国の会社" en "banks, long-term credit banks and foreign companies engaged in banking belonging to the bank holding company group"]
def «第三十四条の十四の四_相手方がグループに属する銀行等である» (w : «第三十四条の十四の四の事実»)
    («銀行持株会社» : Ref «民法».«人») (u : Ref «業務») : Prop :=
  «第三十四条の十四の四_相手方が当該銀行持株会社グループに属する会社である» w «銀行持株会社» u ∧
  ∀ c ∈ w.«代わつて業務を行う相手方の会社» u,
    «第三十四条の十四の四_銀行長期信用銀行又は銀行業を営む外国の会社である» w c

instance (w : «第三十四条の十四の四の事実») (h : Ref «民法».«人») (u : Ref «業務») :
    Decidable («第三十四条の十四の四_相手方がグループに属する銀行等である» w h u) := by
  unfold «第三十四条の十四の四_相手方がグループに属する銀行等である»; infer_instance

/-! ## 第一項各号 -/

/-- 第一号: 当該銀行持株会社グループに属する銀行、長期信用銀行及び銀行業を営む外国の会社の資産の運用に
係る業務。 -/
@[provision "34_14_4/1/1", term "当該銀行持株会社グループに属する銀行、長期信用銀行及び銀行業を営む外国の会社の資産の運用に係る業務" en "business relating to the management of assets of banks, long-term credit banks and foreign companies engaged in banking that belong to the bank holding company group"]
def «第三十四条の十四の四第一号の業務» (w : «第三十四条の十四の四の事実») («銀行持株会社» : Ref «民法».«人»)
    (u : Ref «業務») : Prop :=
  w.«第三十四条の十四の四_業務が次に掲げる業務である» u = true ∧
  w.«第三十四条の十四の四_業務の種類» u = .«資産の運用に係る業務» ∧
  «第三十四条の十四の四_相手方がグループに属する銀行等である» w «銀行持株会社» u

instance (w : «第三十四条の十四の四の事実») (h : Ref «民法».«人») (u : Ref «業務») :
    Decidable («第三十四条の十四の四第一号の業務» w h u) := by
  unfold «第三十四条の十四の四第一号の業務»; infer_instance

/-- 第二号: 当該銀行持株会社グループに属する会社のために事業の譲渡若しくは譲受け、合併、会社の分割、
株式交換、株式移転、株式交付又は株式等の譲渡若しくは取得に関する交渉を行う業務。 -/
@[provision "34_14_4/1/2", term "当該銀行持株会社グループに属する会社のために事業の譲渡若しくは譲受け、合併、会社の分割、株式交換、株式移転、株式交付又は株式等の譲渡若しくは取得に関する交渉を行う業務" en "business of negotiating, for a company belonging to the group, the transfer or acquisition of business, merger, company split, share exchange, share transfer, share delivery, or transfer or acquisition of shares, etc."]
def «第三十四条の十四の四第二号の業務» (w : «第三十四条の十四の四の事実») («銀行持株会社» : Ref «民法».«人»)
    (u : Ref «業務») : Prop :=
  w.«第三十四条の十四の四_業務が次に掲げる業務である» u = true ∧
  w.«第三十四条の十四の四_業務の種類» u = .«事業の譲渡等に関する交渉を行う業務» ∧
  «第三十四条の十四の四_相手方が当該銀行持株会社グループに属する会社である» w «銀行持株会社» u

instance (w : «第三十四条の十四の四の事実») (h : Ref «民法».«人») (u : Ref «業務») :
    Decidable («第三十四条の十四の四第二号の業務» w h u) := by
  unfold «第三十四条の十四の四第二号の業務»; infer_instance

/-- 第三号: 当該銀行持株会社グループに属する会社が信用供与を行おうとする場合における当該信用供与の判断の
前提となる審査を行う業務。 -/
@[provision "34_14_4/1/3", term "当該銀行持株会社グループに属する会社が信用供与を行おうとする場合における当該信用供与の判断の前提となる審査を行う業務" en "business of conducting examinations that form the basis of credit decisions when a company belonging to the group intends to extend credit"]
def «第三十四条の十四の四第三号の業務» (w : «第三十四条の十四の四の事実») («銀行持株会社» : Ref «民法».«人»)
    (u : Ref «業務») : Prop :=
  w.«第三十四条の十四の四_業務が次に掲げる業務である» u = true ∧
  w.«第三十四条の十四の四_業務の種類» u = .«信用供与の判断の前提となる審査を行う業務» ∧
  «第三十四条の十四の四_相手方が当該銀行持株会社グループに属する会社である» w «銀行持株会社» u

instance (w : «第三十四条の十四の四の事実») (h : Ref «民法».«人») (u : Ref «業務») :
    Decidable («第三十四条の十四の四第三号の業務» w h u) := by
  unfold «第三十四条の十四の四第三号の業務»; infer_instance

/-- 第四号: 当該銀行持株会社グループに属する会社のために電子計算機を使用することにより機能するシステムの
設計、開発、運用若しくは保守又はプログラムの設計、作成、販売（プログラムの販売に伴い必要となる附属機器の
販売を含む。）若しくは保守を行う業務。 -/
@[provision "34_14_4/1/4", term "当該銀行持株会社グループに属する会社のために電子計算機を使用することにより機能するシステムの設計、開発、運用若しくは保守又はプログラムの設計、作成、販売（プログラムの販売に伴い必要となる附属機器の販売を含む。）若しくは保守を行う業務" en "business of designing, developing, operating or maintaining computer systems, or designing, creating, selling (including sale of accessory equipment needed with program sales) or maintaining programs, for a company belonging to the group"]
def «第三十四条の十四の四第四号の業務» (w : «第三十四条の十四の四の事実») («銀行持株会社» : Ref «民法».«人»)
    (u : Ref «業務») : Prop :=
  w.«第三十四条の十四の四_業務が次に掲げる業務である» u = true ∧
  w.«第三十四条の十四の四_業務の種類» u = .«システム又はプログラムの設計等を行う業務» ∧
  «第三十四条の十四の四_相手方が当該銀行持株会社グループに属する会社である» w «銀行持株会社» u

instance (w : «第三十四条の十四の四の事実») (h : Ref «民法».«人») (u : Ref «業務») :
    Decidable («第三十四条の十四の四第四号の業務» w h u) := by
  unfold «第三十四条の十四の四第四号の業務»; infer_instance

/-- 第五号括弧書: 賃貸する不動産は、原則として、事業用不動産に限る（判断を要する事項）。 -/
@[provision "34_14_4/1/5", term "原則として、事業用不動産に限る" en "limited in principle to business-use real estate" status "open"]
def «第三十四条の十四の四第五号_原則として事業用不動産に限る» (w : «第三十四条の十四の四の事実»)
    (u : Ref «業務») : Prop :=
  w.«第三十四条の十四の四_賃貸する不動産が原則として事業用不動産に限られている» u = true

instance (w : «第三十四条の十四の四の事実») (u : Ref «業務») :
    Decidable («第三十四条の十四の四第五号_原則として事業用不動産に限る» w u) := by
  unfold «第三十四条の十四の四第五号_原則として事業用不動産に限る»; infer_instance

/-- 第五号: 当該銀行持株会社グループに属する会社に対する不動産（原則として、事業用不動産に限る。）の賃貸又は
当該会社が所有する不動産若しくはそれに付随する設備の保守、点検その他の管理を行う業務。 -/
@[provision "34_14_4/1/5", term "当該銀行持株会社グループに属する会社に対する不動産（原則として、事業用不動産に限る。）の賃貸又は当該会社が所有する不動産若しくはそれに付随する設備の保守、点検その他の管理を行う業務" en "business of leasing real estate (in principle limited to business-use real estate) to a company belonging to the group, or maintaining, inspecting or otherwise managing real estate owned by that company or equipment attached to it"]
def «第三十四条の十四の四第五号の業務» (w : «第三十四条の十四の四の事実») («銀行持株会社» : Ref «民法».«人»)
    (u : Ref «業務») : Prop :=
  match w.«第三十四条の十四の四_業務の種類» u with
  | .«不動産の賃貸又は管理を行う業務» .«不動産の賃貸» =>
      w.«第三十四条の十四の四_業務が次に掲げる業務である» u = true ∧
      «第三十四条の十四の四_相手方が当該銀行持株会社グループに属する会社である» w «銀行持株会社» u ∧
      «第三十四条の十四の四第五号_原則として事業用不動産に限る» w u
  | .«不動産の賃貸又は管理を行う業務» .«不動産又は付随する設備の管理» =>
      w.«第三十四条の十四の四_業務が次に掲げる業務である» u = true ∧
      «第三十四条の十四の四_相手方が当該銀行持株会社グループに属する会社である» w «銀行持株会社» u
  | _ => False

instance (w : «第三十四条の十四の四の事実») (h : Ref «民法».«人») (u : Ref «業務») :
    Decidable («第三十四条の十四の四第五号の業務» w h u) := by
  unfold «第三十四条の十四の四第五号の業務»; split <;> infer_instance

/-- 第六号: 当該銀行持株会社グループに属する会社の役員又は職員のための福利厚生に関する事務を行う業務。 -/
@[provision "34_14_4/1/6", term "当該銀行持株会社グループに属する会社の役員又は職員のための福利厚生に関する事務を行う業務" en "business of handling welfare affairs for officers or employees of a company belonging to the group"]
def «第三十四条の十四の四第六号の業務» (w : «第三十四条の十四の四の事実») («銀行持株会社» : Ref «民法».«人»)
    (u : Ref «業務») : Prop :=
  w.«第三十四条の十四の四_業務が次に掲げる業務である» u = true ∧
  w.«第三十四条の十四の四_業務の種類» u = .«福利厚生に関する事務を行う業務» ∧
  «第三十四条の十四の四_相手方が当該銀行持株会社グループに属する会社である» w «銀行持株会社» u

instance (w : «第三十四条の十四の四の事実») (h : Ref «民法».«人») (u : Ref «業務») :
    Decidable («第三十四条の十四の四第六号の業務» w h u) := by
  unfold «第三十四条の十四の四第六号の業務»; infer_instance

/-- 第七号: 当該銀行持株会社グループに属する会社の事務の用に供する物品の購入又は管理を行う業務。 -/
@[provision "34_14_4/1/7", term "当該銀行持株会社グループに属する会社の事務の用に供する物品の購入又は管理を行う業務" en "business of purchasing or managing goods used in the affairs of a company belonging to the group"]
def «第三十四条の十四の四第七号の業務» (w : «第三十四条の十四の四の事実») («銀行持株会社» : Ref «民法».«人»)
    (u : Ref «業務») : Prop :=
  w.«第三十四条の十四の四_業務が次に掲げる業務である» u = true ∧
  w.«第三十四条の十四の四_業務の種類» u = .«物品の購入又は管理を行う業務» ∧
  «第三十四条の十四の四_相手方が当該銀行持株会社グループに属する会社である» w «銀行持株会社» u

instance (w : «第三十四条の十四の四の事実») (h : Ref «民法».«人») (u : Ref «業務») :
    Decidable («第三十四条の十四の四第七号の業務» w h u) := by
  unfold «第三十四条の十四の四第七号の業務»; infer_instance

/-- 第八号: 当該銀行持株会社グループに属する会社の事務に係る文書、証票その他の書類の印刷又は製本を行う
業務。 -/
@[provision "34_14_4/1/8", term "当該銀行持株会社グループに属する会社の事務に係る文書、証票その他の書類の印刷又は製本を行う業務" en "business of printing or binding documents, vouchers and other papers relating to the affairs of a company belonging to the group"]
def «第三十四条の十四の四第八号の業務» (w : «第三十四条の十四の四の事実») («銀行持株会社» : Ref «民法».«人»)
    (u : Ref «業務») : Prop :=
  w.«第三十四条の十四の四_業務が次に掲げる業務である» u = true ∧
  w.«第三十四条の十四の四_業務の種類» u = .«書類の印刷又は製本を行う業務» ∧
  «第三十四条の十四の四_相手方が当該銀行持株会社グループに属する会社である» w «銀行持株会社» u

instance (w : «第三十四条の十四の四の事実») (h : Ref «民法».«人») (u : Ref «業務») :
    Decidable («第三十四条の十四の四第八号の業務» w h u) := by
  unfold «第三十四条の十四の四第八号の業務»; infer_instance

/-- 第九号: 当該銀行持株会社グループに属する会社に機械類その他の物件を使用させる業務。 -/
@[provision "34_14_4/1/9", term "当該銀行持株会社グループに属する会社に機械類その他の物件を使用させる業務" en "business of letting a company belonging to the group use machinery and other goods"]
def «第三十四条の十四の四第九号の業務» (w : «第三十四条の十四の四の事実») («銀行持株会社» : Ref «民法».«人»)
    (u : Ref «業務») : Prop :=
  w.«第三十四条の十四の四_業務が次に掲げる業務である» u = true ∧
  w.«第三十四条の十四の四_業務の種類» u = .«機械類その他の物件を使用させる業務» ∧
  «第三十四条の十四の四_相手方が当該銀行持株会社グループに属する会社である» w «銀行持株会社» u

instance (w : «第三十四条の十四の四の事実») (h : Ref «民法».«人») (u : Ref «業務») :
    Decidable («第三十四条の十四の四第九号の業務» w h u) := by
  unfold «第三十四条の十四の四第九号の業務»; infer_instance

/-- 第十号: 当該銀行持株会社グループに属する銀行、長期信用銀行及び銀行業を営む外国の会社の顧客である
事業者等の経営に関する相談に応ずる業務。 -/
@[provision "34_14_4/1/10", term "当該銀行持株会社グループに属する銀行、長期信用銀行及び銀行業を営む外国の会社の顧客である事業者等の経営に関する相談に応ずる業務" en "business of consulting on the management of business operators, etc. who are customers of banks, long-term credit banks and foreign companies engaged in banking belonging to the group"]
def «第三十四条の十四の四第十号の業務» (w : «第三十四条の十四の四の事実») («銀行持株会社» : Ref «民法».«人»)
    (u : Ref «業務») : Prop :=
  w.«第三十四条の十四の四_業務が次に掲げる業務である» u = true ∧
  w.«第三十四条の十四の四_業務の種類» u = .«顧客である事業者等の経営に関する相談に応ずる業務» ∧
  «第三十四条の十四の四_相手方がグループに属する銀行等である» w «銀行持株会社» u

instance (w : «第三十四条の十四の四の事実») (h : Ref «民法».«人») (u : Ref «業務») :
    Decidable («第三十四条の十四の四第十号の業務» w h u) := by
  unfold «第三十四条の十四の四第十号の業務»; infer_instance

/-- 第十一号: 当該銀行持株会社グループに属する銀行、長期信用銀行及び銀行業を営む外国の会社の顧客である
個人の財産形成に関する相談に応ずる業務。 -/
@[provision "34_14_4/1/11", term "当該銀行持株会社グループに属する銀行、長期信用銀行及び銀行業を営む外国の会社の顧客である個人の財産形成に関する相談に応ずる業務" en "business of consulting on asset formation of individuals who are customers of banks, long-term credit banks and foreign companies engaged in banking belonging to the group"]
def «第三十四条の十四の四第十一号の業務» (w : «第三十四条の十四の四の事実») («銀行持株会社» : Ref «民法».«人»)
    (u : Ref «業務») : Prop :=
  w.«第三十四条の十四の四_業務が次に掲げる業務である» u = true ∧
  w.«第三十四条の十四の四_業務の種類» u = .«顧客である個人の財産形成に関する相談に応ずる業務» ∧
  «第三十四条の十四の四_相手方がグループに属する銀行等である» w «銀行持株会社» u

instance (w : «第三十四条の十四の四の事実») (h : Ref «民法».«人») (u : Ref «業務») :
    Decidable («第三十四条の十四の四第十一号の業務» w h u) := by
  unfold «第三十四条の十四の四第十一号の業務»; infer_instance

/-- 第十二号括弧書: 当該銀行持株会社グループに属する会社の行う資金の貸付けその他の信用供与に係る債権の
担保の目的となる財産の評価、当該担保の目的となつている財産の管理その他当該財産に関し必要となる事務を
行う業務。 -/
@[provision "34_14_4/1/12", term "当該銀行持株会社グループに属する会社の行う資金の貸付けその他の信用供与に係る債権の担保の目的となる財産の評価、当該担保の目的となつている財産の管理その他当該財産に関し必要となる事務を行う業務" en "business of evaluating property serving as collateral for claims arising from loans of funds or other credit extended by a company belonging to the group, managing that property, or performing other affairs necessary in relation to it"]
def «第三十四条の十四の四第十二号_担保の目的となる財産の評価等の業務» (w : «第三十四条の十四の四の事実»)
    (u : Ref «業務») : Prop :=
  w.«第三十四条の十四の四_担保の目的となる財産の評価管理等の業務である» u = true

instance (w : «第三十四条の十四の四の事実») (u : Ref «業務») :
    Decidable («第三十四条の十四の四第十二号_担保の目的となる財産の評価等の業務» w u) := by
  unfold «第三十四条の十四の四第十二号_担保の目的となる財産の評価等の業務»; infer_instance

/-- 第十二号: 当該銀行持株会社グループに属する会社の業務に関する広告、宣伝、調査、情報の分析又は情報の
提供を行う業務（担保の目的となる財産の評価、管理その他当該財産に関し必要となる事務を行う業務を除く。）。 -/
@[provision "34_14_4/1/12", term "当該銀行持株会社グループに属する会社の業務に関する広告、宣伝、調査、情報の分析又は情報の提供を行う業務（当該銀行持株会社グループに属する会社の行う資金の貸付けその他の信用供与に係る債権の担保の目的となる財産の評価、当該担保の目的となつている財産の管理その他当該財産に関し必要となる事務を行う業務を除く。）" en "business of advertising, publicity, research, analysis of information or provision of information concerning the business of a company belonging to the group (excluding business of evaluating or managing collateral property, etc.)"]
def «第三十四条の十四の四第十二号の業務» (w : «第三十四条の十四の四の事実») («銀行持株会社» : Ref «民法».«人»)
    (u : Ref «業務») : Prop :=
  w.«第三十四条の十四の四_業務が次に掲げる業務である» u = true ∧
  w.«第三十四条の十四の四_業務の種類» u = .«広告宣伝調査情報の分析又は提供を行う業務» ∧
  «第三十四条の十四の四_相手方が当該銀行持株会社グループに属する会社である» w «銀行持株会社» u ∧
  ¬ «第三十四条の十四の四第十二号_担保の目的となる財産の評価等の業務» w u

instance (w : «第三十四条の十四の四の事実») (h : Ref «民法».«人») (u : Ref «業務») :
    Decidable («第三十四条の十四の四第十二号の業務» w h u) := by
  unfold «第三十四条の十四の四第十二号の業務»; infer_instance

/-- 第十三号: 法第十条の規定により営む業務に係る商品の開発を行う業務（開発する商品に係る業務が法第十条
第一項又は第二項の業務であるもの）。 -/
@[provision "34_14_4/1/13", term "法第十条の規定により営む業務に係る商品の開発を行う業務" en "business of developing products relating to business conducted under Article 10 of the Act"]
def «第三十四条の十四の四第十三号の業務» (w : «第三十四条の十四の四の事実») («銀行持株会社» : Ref «民法».«人»)
    (u : Ref «業務») : Prop :=
  w.«第三十四条の十四の四_業務が次に掲げる業務である» u = true ∧
  w.«第三十四条の十四の四_業務の種類» u = .«商品の開発を行う業務» ∧
  «第三十四条の十四の四_相手方が当該銀行持株会社グループに属する会社である» w «銀行持株会社» u ∧
  («第一項の業務» w.«to第十条の事実» (w.«第三十四条の十四の四_開発する商品に係る業務» u) ∨
   «第二項の業務» w.«to第十条の事実» (w.«第三十四条の十四の四_開発する商品に係る業務» u))

instance (w : «第三十四条の十四の四の事実») (h : Ref «民法».«人») (u : Ref «業務») :
    Decidable («第三十四条の十四の四第十三号の業務» w h u) := by
  unfold «第三十四条の十四の四第十三号の業務»; infer_instance

/-- 第十四号: 当該銀行持株会社グループに属する会社の事務に係る計算を行う業務。 -/
@[provision "34_14_4/1/14", term "当該銀行持株会社グループに属する会社の事務に係る計算を行う業務" en "business of performing calculations relating to the affairs of a company belonging to the group"]
def «第三十四条の十四の四第十四号の業務» (w : «第三十四条の十四の四の事実») («銀行持株会社» : Ref «民法».«人»)
    (u : Ref «業務») : Prop :=
  w.«第三十四条の十四の四_業務が次に掲げる業務である» u = true ∧
  w.«第三十四条の十四の四_業務の種類» u = .«事務に係る計算を行う業務» ∧
  «第三十四条の十四の四_相手方が当該銀行持株会社グループに属する会社である» w «銀行持株会社» u

instance (w : «第三十四条の十四の四の事実») (h : Ref «民法».«人») (u : Ref «業務») :
    Decidable («第三十四条の十四の四第十四号の業務» w h u) := by
  unfold «第三十四条の十四の四第十四号の業務»; infer_instance

/-- 第十五号: 当該銀行持株会社グループに属する会社の事務に係る文書、証票その他の書類の作成、整理、保管、
発送又は配送を行う業務。 -/
@[provision "34_14_4/1/15", term "当該銀行持株会社グループに属する会社の事務に係る文書、証票その他の書類の作成、整理、保管、発送又は配送を行う業務" en "business of preparing, organizing, storing, sending or delivering documents, vouchers and other papers relating to the affairs of a company belonging to the group"]
def «第三十四条の十四の四第十五号の業務» (w : «第三十四条の十四の四の事実») («銀行持株会社» : Ref «民法».«人»)
    (u : Ref «業務») : Prop :=
  w.«第三十四条の十四の四_業務が次に掲げる業務である» u = true ∧
  w.«第三十四条の十四の四_業務の種類» u = .«書類の作成整理保管発送又は配送を行う業務» ∧
  «第三十四条の十四の四_相手方が当該銀行持株会社グループに属する会社である» w «銀行持株会社» u

instance (w : «第三十四条の十四の四の事実») (h : Ref «民法».«人») (u : Ref «業務») :
    Decidable («第三十四条の十四の四第十五号の業務» w h u) := by
  unfold «第三十四条の十四の四第十五号の業務»; infer_instance

/-- 第十六号: 当該銀行持株会社グループに属する会社と当該会社の顧客との間の事務の取次ぎを行う業務。 -/
@[provision "34_14_4/1/16", term "当該銀行持株会社グループに属する会社と当該会社の顧客との間の事務の取次ぎを行う業務" en "business of acting as intermediary in affairs between a company belonging to the group and its customers"]
def «第三十四条の十四の四第十六号の業務» (w : «第三十四条の十四の四の事実») («銀行持株会社» : Ref «民法».«人»)
    (u : Ref «業務») : Prop :=
  w.«第三十四条の十四の四_業務が次に掲げる業務である» u = true ∧
  w.«第三十四条の十四の四_業務の種類» u = .«顧客との間の事務の取次ぎを行う業務» ∧
  «第三十四条の十四の四_相手方が当該銀行持株会社グループに属する会社である» w «銀行持株会社» u

instance (w : «第三十四条の十四の四の事実») (h : Ref «民法».«人») (u : Ref «業務») :
    Decidable («第三十四条の十四の四第十六号の業務» w h u) := by
  unfold «第三十四条の十四の四第十六号の業務»; infer_instance

/-- 第十七号: 当該銀行持株会社グループに属する会社の役員又は職員に対する教育又は研修を行う業務。 -/
@[provision "34_14_4/1/17", term "当該銀行持株会社グループに属する会社の役員又は職員に対する教育又は研修を行う業務" en "business of educating or training officers or employees of a company belonging to the group"]
def «第三十四条の十四の四第十七号の業務» (w : «第三十四条の十四の四の事実») («銀行持株会社» : Ref «民法».«人»)
    (u : Ref «業務») : Prop :=
  w.«第三十四条の十四の四_業務が次に掲げる業務である» u = true ∧
  w.«第三十四条の十四の四_業務の種類» u = .«役員又は職員に対する教育又は研修を行う業務» ∧
  «第三十四条の十四の四_相手方が当該銀行持株会社グループに属する会社である» w «銀行持株会社» u

instance (w : «第三十四条の十四の四の事実») (h : Ref «民法».«人») (u : Ref «業務») :
    Decidable («第三十四条の十四の四第十七号の業務» w h u) := by
  unfold «第三十四条の十四の四第十七号の業務»; infer_instance

/-- 第一号から第十七号まで: その種類の業務が、前各号（第一号〜第十七号）のいずれかに掲げる業務の内容に
当たる。 -/
@[provision "34_14_4/1/18", term "前各号に掲げる業務" en "the businesses listed in the preceding items"]
def «第三十四条の十四の四_第一号から第十七号までのいずれかの業務の内容» (w : «第三十四条の十四の四の事実»)
    («銀行持株会社» : Ref «民法».«人») (u : Ref «業務») : Prop :=
  «第三十四条の十四の四第一号の業務» w «銀行持株会社» u ∨ «第三十四条の十四の四第二号の業務» w «銀行持株会社» u ∨
  «第三十四条の十四の四第三号の業務» w «銀行持株会社» u ∨ «第三十四条の十四の四第四号の業務» w «銀行持株会社» u ∨
  «第三十四条の十四の四第五号の業務» w «銀行持株会社» u ∨ «第三十四条の十四の四第六号の業務» w «銀行持株会社» u ∨
  «第三十四条の十四の四第七号の業務» w «銀行持株会社» u ∨ «第三十四条の十四の四第八号の業務» w «銀行持株会社» u ∨
  «第三十四条の十四の四第九号の業務» w «銀行持株会社» u ∨ «第三十四条の十四の四第十号の業務» w «銀行持株会社» u ∨
  «第三十四条の十四の四第十一号の業務» w «銀行持株会社» u ∨
  «第三十四条の十四の四第十二号の業務» w «銀行持株会社» u ∨
  «第三十四条の十四の四第十三号の業務» w «銀行持株会社» u ∨
  «第三十四条の十四の四第十四号の業務» w «銀行持株会社» u ∨
  «第三十四条の十四の四第十五号の業務» w «銀行持株会社» u ∨
  «第三十四条の十四の四第十六号の業務» w «銀行持株会社» u ∨
  «第三十四条の十四の四第十七号の業務» w «銀行持株会社» u

instance (w : «第三十四条の十四の四の事実») (h : Ref «民法».«人») (u : Ref «業務») :
    Decidable («第三十四条の十四の四_第一号から第十七号までのいずれかの業務の内容» w h u) := by
  unfold «第三十四条の十四の四_第一号から第十七号までのいずれかの業務の内容»; infer_instance

/-- 第十八号: 前各号に掲げる業務に附帯する業務。 -/
@[provision "34_14_4/1/18", term "前各号に掲げる業務に附帯する業務" en "business incidental to the businesses listed in the preceding items"]
def «第三十四条の十四の四第十八号の業務» (w : «第三十四条の十四の四の事実») («銀行持株会社» : Ref «民法».«人»)
    (u : Ref «業務») : Prop :=
  w.«第三十四条の十四の四_業務の種類の業務に附帯する業務である» u = true ∧
  «第三十四条の十四の四_第一号から第十七号までのいずれかの業務の内容» w «銀行持株会社» u

instance (w : «第三十四条の十四の四の事実») (h : Ref «民法».«人») (u : Ref «業務») :
    Decidable («第三十四条の十四の四第十八号の業務» w h u) := by
  unfold «第三十四条の十四の四第十八号の業務»; infer_instance

/-! ## 第一項 -/

/-- 第一項: 法第五十二条の二十一の二第一項に規定する内閣府令で定めるものは、次に掲げる業務とする（当該業務
そのものが第一号〜第十七号のいずれかに掲げる業務であるか、第十八号の附帯する業務である。）。 -/
@[provision "34_14_4/1", term "法第五十二条の二十一の二第一項に規定する内閣府令で定めるものは、次に掲げる業務とする"
    en "the services specified by Cabinet Office Ordinance under Article 52-21-2(1) of the Act are the following businesses", defines «銀行法».«第五十二条の二十一の二_内閣府令で定める共通業務»]
def «第三十四条の十四の四第一項の業務» (w : «第三十四条の十四の四の事実») («銀行持株会社» : Ref «民法».«人»)
    (u : Ref «業務») : Prop :=
  (w.«第三十四条の十四の四_業務の種類の業務に附帯する業務である» u = false ∧
    «第三十四条の十四の四_第一号から第十七号までのいずれかの業務の内容» w «銀行持株会社» u) ∨
  «第三十四条の十四の四第十八号の業務» w «銀行持株会社» u

instance (w : «第三十四条の十四の四の事実») (h : Ref «民法».«人») (u : Ref «業務») :
    Decidable («第三十四条の十四の四第一項の業務» w h u) := by
  unfold «第三十四条の十四の四第一項の業務»; infer_instance

/-! ## 第二項 -/

/-- 第二項: 前項第六号から第九号まで、第十二号及び第十四号から第十七号までに掲げる業務（当該業務に附帯する
業務を含む。）。 -/
@[provision "34_14_4/2", term "前項第六号から第九号まで、第十二号及び第十四号から第十七号までに掲げる業務" en "the businesses listed in items 6 to 9, item 12 and items 14 to 17 of the preceding paragraph"]
def «第三十四条の十四の四第二項に掲げる号の業務» (w : «第三十四条の十四の四の事実»)
    («銀行持株会社» : Ref «民法».«人») (u : Ref «業務») : Prop :=
  «第三十四条の十四の四第六号の業務» w «銀行持株会社» u ∨ «第三十四条の十四の四第七号の業務» w «銀行持株会社» u ∨
  «第三十四条の十四の四第八号の業務» w «銀行持株会社» u ∨ «第三十四条の十四の四第九号の業務» w «銀行持株会社» u ∨
  «第三十四条の十四の四第十二号の業務» w «銀行持株会社» u ∨
  «第三十四条の十四の四第十四号の業務» w «銀行持株会社» u ∨
  «第三十四条の十四の四第十五号の業務» w «銀行持株会社» u ∨
  «第三十四条の十四の四第十六号の業務» w «銀行持株会社» u ∨
  «第三十四条の十四の四第十七号の業務» w «銀行持株会社» u

instance (w : «第三十四条の十四の四の事実») (h : Ref «民法».«人») (u : Ref «業務») :
    Decidable («第三十四条の十四の四第二項に掲げる号の業務» w h u) := by
  unfold «第三十四条の十四の四第二項に掲げる号の業務»; infer_instance

/-- 第二項括弧書: 当該銀行持株会社グループに属する外国の会社に係る業務である（相手方の会社のいずれかが外国の
会社である。）。 -/
@[provision "34_14_4/2", term "当該銀行持株会社グループに属する外国の会社に係る業務" en "business relating to a foreign company belonging to the bank holding company group"]
def «第三十四条の十四の四第二項_外国の会社に係る業務» (w : «第三十四条の十四の四の事実») (u : Ref «業務») : Prop :=
  ∃ c ∈ w.«代わつて業務を行う相手方の会社» u, «外国の会社» w.«to人及び法人の事実» c

instance (w : «第三十四条の十四の四の事実») (u : Ref «業務») :
    Decidable («第三十四条の十四の四第二項_外国の会社に係る業務» w u) := by
  unfold «第三十四条の十四の四第二項_外国の会社に係る業務»; infer_instance

/-- 第二項: 法第五十二条の二十一の二第二項ただし書に規定する内閣府令で定める軽易な業務は、前項第六号から
第九号まで、第十二号及び第十四号から第十七号までに掲げる業務（当該業務に附帯する業務を含み、当該銀行持株
会社グループに属する外国の会社に係る業務を除く。）とする。 -/
@[provision "34_14_4/2", term "法第五十二条の二十一の二第二項ただし書に規定する内閣府令で定める軽易な業務は、前項第六号から第九号まで、第十二号及び第十四号から第十七号までに掲げる業務（当該業務に附帯する業務を含み、当該銀行持株会社グループに属する外国の会社に係る業務を除く。）とする"
    en "the minor services specified by Cabinet Office Ordinance under the proviso to Article 52-21-2(2) of the Act are the businesses listed in items 6 to 9, item 12 and items 14 to 17 of the preceding paragraph (including businesses incidental to them and excluding businesses relating to foreign companies belonging to the bank holding company group)", defines «銀行法».«第五十二条の二十一の二_内閣府令で定める軽易な業務»]
def «第三十四条の十四の四第二項の軽易な業務» (w : «第三十四条の十四の四の事実») («銀行持株会社» : Ref «民法».«人»)
    (u : Ref «業務») : Prop :=
  «第三十四条の十四の四第二項に掲げる号の業務» w «銀行持株会社» u ∧
  ¬ «第三十四条の十四の四第二項_外国の会社に係る業務» w u

instance (w : «第三十四条の十四の四の事実») (h : Ref «民法».«人») (u : Ref «業務») :
    Decidable («第三十四条の十四の四第二項の軽易な業務» w h u) := by
  unfold «第三十四条の十四の四第二項の軽易な業務»; infer_instance

end «銀行法施行規則»
