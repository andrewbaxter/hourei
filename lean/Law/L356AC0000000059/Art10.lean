import Horei
import Law.L129AC0000000089.Art141
import Law.L129AC0000000089.Persons
import Law.L356AC0000000059.Art2

/-! # 銀行法 第十条（業務の範囲）

第一項（固有業務）、第二項（各号に掲げる業務その他の付随業務）、第三項〜第十項（第二項
各号の用語の定義）を、関係による符号化（`Horei.Relation`）で符号化する。

読み方:

* 銀行が営む一つの業務は第二条第二十五項の実体 `«業務»`（`Ref «業務»`）であり、その類型（第一項各号・第二項
  各号・その他）は業務の事実 `«業務の類型»` で問う。業務の対象である有価証券又は金銭債権
  （`«有価証券又は金銭債権»`）、業務に係る取引（`«取引»`）、物件を使用させる契約（`«リース契約»`）は
  それぞれ実体であり、業務の事実がそれを指す（その類型の場合に限つて問う。）。代理又は媒介の本人
  （第八号・第八号の二）と債券の発行者（第三項第八号）は人（`Ref «民法».«人»`）であり、外国法人であるか
  （`«民法».«人の事実»`）、外国銀行であるかなどはその人の事実で判断する。
* `«第一項により営むことができる»`・`«第二項により営むことができる»` は、銀行（第二条第一項の `«銀行»`）が業務 u を
  各項の規定により営むことができるかを判定する。
* 内閣府令への委任（第二項第五号の証書、第五号の二の準ずる有価証券、第八号・第八号の二・
  第十二号・第十三号・第十四号・第十五号・第十八号イ・ロ・第二十一号）は、銀行法施行規則の
  該当条文に委ねられる委任事項であり、`status "delegated"` の入力とする。
* 「その他の銀行業に付随する業務」（第二項柱書）及び第二十号の「銀行業の高度化又は利用者の
  利便の向上に資する」は不確定概念（`status "open"`）である。
* 他の法令の概念（金融商品取引法第二条第一項・第二項の有価証券、第二条第三項の私募、
  第二条第二十項のデリバティブ取引、第二十八条第八項第四号・第六号、第三十三条第二項の
  書面取次ぎ行為、社債株式等振替法の短期社債・口座管理機関、資産の流動化に関する法律の
  特定目的会社・資産流動化計画・特定社債・特定短期社債、投資信託及び投資法人に関する法律、
  信用金庫法、保険業法、農林中央金庫法の短期債等）及び第四条第五項（銀行等）は、
  その規定を名指す一つの入力（又は列挙）とする。金融商品取引法のデリバティブ取引の区分は
  包含関係にあるので、矛盾する入力にならないよう一つの列挙とする。
* 一つの取引が二つの号に当たる場合の除外は、同じ取引について他の号の定義で判断する（旧符号化は
  業務を号ごとの型の値として持ち、他の号の定義を適用できなかったので入力として問うていた。）:
  第十四号の「第十二号に掲げる業務に該当するもの」は `«第十二号の取引»`、第十五号の「第十三号に掲げる業務に
  該当するもの」は `«第十三号の取引»`、第十六号の「第二号に掲げる業務に該当するもの」は `«第二号の取引»` に
  よる。取引が金銭債権の取得又は譲渡（第五号）にも当たるかは、その取引の事実として第五号を引用する
  定義（`«第五号に掲げる業務に該当する取引»`）で問う。
* 旧符号化の誤りの訂正: 第五号の業務は、対象が金銭債権（同号の証書をもつて表示されるものを含む。）で
  あることを要件としていなかった（株式の取得が第五号の業務となった）。対象が金銭債権であるかを問い
  （`«第五号の金銭債権»`）、これを要件とする。
* 債券の別・短期社債等の別・取引の区分・金融業の別は、いずれにも当たらないものを `none` とする `Option` の
  入力である（「その他」の値は本文にない。）。
* 第三項第二号は削除されている。
* 枝番号の号（第五号の二、第五号の三、第八号の二、第十号の二）は e-Gov の表記どおり `10/2/5_2` 等で
  引用する。 -/


open Horei

namespace «銀行法»

instrument "356AC0000000059" "356AC0000000059_20260812_508AC0000000064" "法律" "銀行法"

/-! ## 実体と列挙 -/

/-- 第二項第二号・第四号〜第六号・第十六号: 業務又は取引の対象である一の有価証券又は金銭債権。 -/
@[provision "10/2/16", term "有価証券" context "に係る有価証券が" en "securities", entity]
structure «有価証券又は金銭債権» where
  deriving Repr, DecidableEq

/-- 第二項第二号・第十二号〜第十七号: 業務に係る一の取引（売買、デリバティブ取引その他の取引）。 -/
@[provision "10/2/14", term "取引" context "金銭の授受を約する取引" en "transaction", entity]
structure «取引» where
  deriving Repr, DecidableEq

/-- 第二項第十八号・第十九号: 機械類その他の物件を使用させる一の契約。 -/
@[provision "10/2/18", term "機械類その他の物件を使用させる契約" en "contract for the use of machinery or other property", entity]
structure «リース契約» where
  deriving Repr, DecidableEq

/-- 第三項各号: 短期社債等に当たる債券の別（いずれにも当たらないものは none とする。）。 -/
@[provision "10/3", term "次に掲げるもの" en "the following"]
inductive «短期社債等の別» where
  /-- 第一号: 社債、株式等の振替に関する法律第六十六条第一号に規定する短期社債。 -/
  | «振替法の短期社債»
  /-- 第三号: 投資信託及び投資法人に関する法律第百三十九条の十二第一項に規定する短期投資法人債。 -/
  | «短期投資法人債»
  /-- 第四号: 信用金庫法第五十四条の四第一項に規定する短期債。 -/
  | «信用金庫法の短期債»
  /-- 第五号: 保険業法第六十一条の十第一項に規定する短期社債。 -/
  | «保険業法の短期社債»
  /-- 第六号: 資産の流動化に関する法律第二条第八項に規定する特定短期社債。 -/
  | «特定短期社債»
  /-- 第七号: 農林中央金庫法第六十二条の二第一項に規定する短期農林債。 -/
  | «短期農林債»
  /-- 第八号: 外国法人の発行する債券に表示されるべき権利（第八号の要件はその権利の事実で判断する。）。 -/
  | «外国法人の発行する債券»
  deriving Repr, DecidableEq
attribute [provision "10/3/1", term "社債、株式等の振替に関する法律第六十六条第一号（権利の帰属）に規定する短期社債" en "short-term bonds under Article 66(i) of the Act on Book-Entry Transfer of Corporate Bonds and Shares"] «銀行法».«短期社債等の別».«振替法の短期社債»
attribute [provision "10/3/3", term "投資信託及び投資法人に関する法律（昭和二十六年法律第百九十八号）第百三十九条の十二第一項（短期投資法人債に係る特例）に規定する短期投資法人債" en "short-term investment corporation bonds"] «銀行法».«短期社債等の別».«短期投資法人債»
attribute [provision "10/3/4", term "信用金庫法（昭和二十六年法律第二百三十八号）第五十四条の四第一項（短期債の発行）に規定する短期債" en "short-term bonds under the Shinkin Bank Act"] «銀行法».«短期社債等の別».«信用金庫法の短期債»
attribute [provision "10/3/5", term "保険業法（平成七年法律第百五号）第六十一条の十第一項（短期社債に係る特例）に規定する短期社債" en "short-term bonds under the Insurance Business Act"] «銀行法».«短期社債等の別».«保険業法の短期社債»
attribute [provision "10/3/6", term "資産の流動化に関する法律（平成十年法律第百五号）第二条第八項（定義）に規定する特定短期社債" en "specified short-term bonds"] «銀行法».«短期社債等の別».«特定短期社債»
attribute [provision "10/3/7", term "農林中央金庫法（平成十三年法律第九十三号）第六十二条の二第一項（短期農林債の発行）に規定する短期農林債" en "short-term Norinchukin bonds"] «銀行法».«短期社債等の別».«短期農林債»
attribute [provision "10/3/8", term "外国法人の発行する債券" en "bonds issued by a foreign corporation"] «銀行法».«短期社債等の別».«外国法人の発行する債券»

/-- 第四項・第十項: 金融商品取引法第二条第二十項のデリバティブ取引の区分（デリバティブ取引でないものは none
とする。）。有価証券関連店頭デリバティブ取引（同法第二十八条第八項第四号）は有価証券関連デリバティブ取引
（同項第六号）に、有価証券関連デリバティブ取引はデリバティブ取引に含まれるので、一つの列挙とする。 -/
@[provision "10/10", term "デリバティブ取引" context "の「デリバティブ取引」" en "derivative transactions"]
inductive «取引の区分» where
  /-- 金融商品取引法第二十八条第八項第四号に掲げる行為（有価証券関連店頭デリバティブ取引）。 -/
  | «有価証券関連店頭デリバティブ取引»
  /-- 有価証券関連デリバティブ取引（同項第六号）で、前の区分に当たらないもの（最も狭い区分を選ぶ。）。 -/
  | «有価証券関連デリバティブ取引»
  /-- デリバティブ取引（同法第二条第二十項）で、前の区分に当たらないもの（最も狭い区分を選ぶ。）。 -/
  | «デリバティブ取引»
  deriving Repr, DecidableEq
attribute [provision "10/10", term "同法第二十八条第八項第四号に掲げる行為" en "acts listed in Article 28(8)(iv) of that Act"] «銀行法».«取引の区分».«有価証券関連店頭デリバティブ取引»
attribute [provision "10/4", term "第二十八条第八項第六号（通則）に規定する有価証券関連デリバティブ取引" en "securities-related derivative transactions under Article 28(8)(vi)"] «銀行法».«取引の区分».«有価証券関連デリバティブ取引»
attribute [provision "10/10", term "金融商品取引法第二条第二十項に規定するデリバティブ取引" en "derivative transactions under Article 2(20) of the Financial Instruments and Exchange Act"] «銀行法».«取引の区分».«デリバティブ取引»

/-- 第二項第四号・第五号の二: 引受け又は当該引受けに係る募集の取扱いの別。 -/
@[provision "10/2/5_2", term "引受け（売出しの目的をもつてするものを除く。）又は当該引受けに係る特定社債等の募集の取扱い" en "underwriting (excluding underwriting for the purpose of secondary distribution) or handling of public offerings of the underwritten specified bonds etc."]
inductive «引受け等の別» where
  /-- 引受け。 -/
  | «引受け»
  /-- 当該引受けに係る募集の取扱い。 -/
  | «当該引受けに係る募集の取扱い»
  deriving Repr, DecidableEq
attribute [provision "10/2/4", term "引受け" context "の引受け（" en "underwriting"] «銀行法».«引受け等の別».«引受け»
attribute [provision "10/2/4", term "当該引受けに係る国債等の募集の取扱い" en "handling of public offerings of the underwritten bonds"] «銀行法».«引受け等の別».«当該引受けに係る募集の取扱い»

/-- 第二項第四号・第五項: 債券の別（国債、地方債、社債その他の債券のいずれでもないものは none とする。）。 -/
@[provision "10/2/4", term "国債、地方債若しくは政府保証債" en "national government bonds, local government bonds or government-guaranteed bonds"]
inductive «債券の別» where
  /-- 国債。 -/
  | «国債»
  /-- 地方債。 -/
  | «地方債»
  /-- 社債その他の債券。 -/
  | «社債その他の債券»
  deriving Repr, DecidableEq
attribute [provision "10/2/4", term "国債" context "国債、地方債" en "national government bonds"] «銀行法».«債券の別».«国債»
attribute [provision "10/2/4", term "地方債" en "local government bonds"] «銀行法».«債券の別».«地方債»
attribute [provision "10/5", term "社債その他の債券" en "corporate bonds or other bonds"] «銀行法».«債券の別».«社債その他の債券»

/-- 第二項第五号・第六項: 金銭債権又は短期社債等について行う行為の別。 -/
@[provision "10/6", term "行為" en "act performed"]
inductive «取得等の行為» where
  /-- 取得又は譲渡。 -/
  | «取得又は譲渡»
  /-- 金融商品取引法第二条第八項各号に掲げる行為（号の番号）。 -/
  | «金融商品取引法第二条第八項の行為» («号» : Nat)
  deriving Repr, DecidableEq
attribute [provision "10/2/5", term "取得又は譲渡" en "acquisition or transfer"] «銀行法».«取得等の行為».«取得又は譲渡»
attribute [provision "10/6", term "金融商品取引法第二条第八項" en "acts under Article 2(8) of the Financial Instruments and Exchange Act"] «銀行法».«取得等の行為».«金融商品取引法第二条第八項の行為»

/-- 第二項第八号: 代理又は媒介の本人が行う金融業の別（銀行であるかは第二条第一項による。金融業を行わない者は
none とする。）。 -/
@[provision "10/2/8", term "金融業を行う者" en "person engaged in financial business"]
inductive «金融業の別» where
  /-- 外国の法令に準拠して外国において銀行業を営む者。 -/
  | «外国の法令に準拠して外国において銀行業を営む者»
  /-- その他金融業を行う者（銀行及び前号の者を除く。）。 -/
  | «その他金融業を行う者»
  deriving Repr, DecidableEq
attribute [provision "10/2/8", term "外国の法令に準拠して外国において銀行業を営む者" en "person carrying on banking business in a foreign state under foreign laws"] «銀行法».«金融業の別».«外国の法令に準拠して外国において銀行業を営む者»
attribute [provision "10/2/8", term "その他金融業を行う者" en "other person engaged in financial business"] «銀行法».«金融業の別».«その他金融業を行う者»

/-- 銀行が営む一つの業務の類型。第一項各号・第二項各号の類型のいずれか、又はその他の業務（第二項柱書が
「前項各号に掲げる業務のほか、次に掲げる業務その他の銀行業に付随する業務」として列挙する三つの部分）。 -/
@[provision "10/2", term "前項各号に掲げる業務のほか、次に掲げる業務その他の銀行業に付随する業務" en "the business listed in the items of the preceding paragraph, the following business, and other business incidental to banking business (type of business)"]
inductive «銀行の業務の類型» where
  /-- 第一項第一号: 預金又は定期積金等の受入れ。 -/
  | «預金又は定期積金等の受入れ»
  /-- 第一項第二号: 資金の貸付け又は手形の割引。 -/
  | «資金の貸付け又は手形の割引»
  /-- 第一項第三号: 為替取引。 -/
  | «為替取引»
  /-- 第二項第一号: 債務の保証又は手形の引受け。 -/
  | «債務の保証又は手形の引受け»
  /-- 第二項第二号: 有価証券の売買又は有価証券関連デリバティブ取引。 -/
  | «有価証券の売買等»
  /-- 第二項第三号: 有価証券の貸付け。 -/
  | «有価証券の貸付け»
  /-- 第二項第四号・第五号の二: 債券の引受け又は当該引受けに係る募集の取扱い（いずれの号かは業務の対象で定まる。）。 -/
  | «債券の引受け等»
  /-- 第二項第五号: 金銭債権の取得又は譲渡等。 -/
  | «金銭債権の取得又は譲渡等»
  /-- 第二項第五号の三: 短期社債等の取得又は譲渡等。 -/
  | «短期社債等の取得又は譲渡等»
  /-- 第二項第六号: 有価証券の私募の取扱い。 -/
  | «私募の取扱い»
  /-- 第二項第七号: 地方債又は社債その他の債券の募集又は管理の受託。 -/
  | «債券の募集又は管理の受託»
  /-- 第二項第八号・第八号の二: 業務の代理又は媒介。 -/
  | «業務の代理又は媒介»
  /-- 第二項第九号: 国、地方公共団体、会社等の金銭の収納その他金銭に係る事務の取扱い。 -/
  | «金銭に係る事務の取扱い»
  /-- 第二項第十号: 有価証券、貴金属その他の物品の保護預り。 -/
  | «保護預り»
  /-- 第二項第十号の二: 振替業。 -/
  | «振替業»
  /-- 第二項第十一号: 両替。 -/
  | «両替»
  /-- 第二項第十二号: デリバティブ取引。 -/
  | «デリバティブ取引»
  /-- 第二項第十三号: デリバティブ取引の媒介、取次ぎ又は代理。 -/
  | «デリバティブ取引の媒介等»
  /-- 第二項第十四号: 金融等デリバティブ取引。 -/
  | «金融等デリバティブ取引»
  /-- 第二項第十五号: 金融等デリバティブ取引の媒介、取次ぎ又は代理。 -/
  | «金融等デリバティブ取引の媒介等»
  /-- 第二項第十六号: 有価証券関連店頭デリバティブ取引。 -/
  | «有価証券関連店頭デリバティブ取引»
  /-- 第二項第十七号: 有価証券関連店頭デリバティブ取引の媒介、取次ぎ又は代理。 -/
  | «有価証券関連店頭デリバティブ取引の媒介等»
  /-- 第二項第十八号: 物件を使用させる業務。 -/
  | «物件を使用させる業務»
  /-- 第二項第十九号: 前号に掲げる業務の代理又は媒介。 -/
  | «物件を使用させる業務の代理又は媒介»
  /-- 第二項第二十号: 情報を第三者に提供する業務。 -/
  | «情報を第三者に提供する業務»
  /-- 第二項第二十一号: 当該銀行の経営資源を主として活用して営む業務。 -/
  | «経営資源を活用して営む業務»
  /-- 第二項柱書: その他の業務。 -/
  | «その他の業務»
  deriving Repr, DecidableEq
attribute [provision "10/1/1", term "受入れ" en "acceptance"] «銀行法».«銀行の業務の類型».«預金又は定期積金等の受入れ»
attribute [provision "10/1/2", term "資金の貸付け又は手形の割引" en "lending of funds or discounting of bills"] «銀行法».«銀行の業務の類型».«資金の貸付け又は手形の割引»
attribute [provision "10/1/3", term "為替取引" en "exchange transactions"] «銀行法».«銀行の業務の類型».«為替取引»
attribute [provision "10/2/1", term "債務の保証又は手形の引受け" en "guarantee of obligations or acceptance of bills"] «銀行法».«銀行の業務の類型».«債務の保証又は手形の引受け»
attribute [provision "10/2/2", term "売買（有価証券関連デリバティブ取引に該当するものを除く。）又は有価証券関連デリバティブ取引" en "sale and purchase or securities-related derivative transactions"] «銀行法».«銀行の業務の類型».«有価証券の売買等»
attribute [provision "10/2/3", term "有価証券の貸付け" en "lending of securities"] «銀行法».«銀行の業務の類型».«有価証券の貸付け»
attribute [provision "10/2/4", term "引受け（売出しの目的をもつてするものを除く。）又は当該引受けに係る国債等の募集の取扱い" en "underwriting or handling of public offerings of national government bonds etc."] «銀行法».«銀行の業務の類型».«債券の引受け等»
attribute [provision "10/6", term "第二項第五号に掲げる業務" en "business listed in item 5 of paragraph (2)"] «銀行法».«銀行の業務の類型».«金銭債権の取得又は譲渡等»
attribute [provision "10/6", term "同項第五号の三に掲げる業務" en "acquisition or transfer of short-term corporate bonds etc."] «銀行法».«銀行の業務の類型».«短期社債等の取得又は譲渡等»
attribute [provision "10/2/6", term "私募の取扱い" en "handling of private placements of securities"] «銀行法».«銀行の業務の類型».«私募の取扱い»
attribute [provision "10/2/7", term "地方債又は社債その他の債券の募集又は管理の受託" en "entrustment of public offering or management of local government bonds, corporate bonds or other bonds"] «銀行法».«銀行の業務の類型».«債券の募集又は管理の受託»
attribute [provision "10/2/8_2", term "業務の代理又は媒介" context "外国銀行の業務の代理又は媒介（" en "agency or intermediation for business"] «銀行法».«銀行の業務の類型».«業務の代理又は媒介»
attribute [provision "10/2/9", term "国、地方公共団体、会社等の金銭の収納その他金銭に係る事務の取扱い" en "handling of affairs relating to money"] «銀行法».«銀行の業務の類型».«金銭に係る事務の取扱い»
attribute [provision "10/2/10", term "有価証券、貴金属その他の物品の保護預り" en "safe custody of securities, precious metals and other goods"] «銀行法».«銀行の業務の類型».«保護預り»
attribute [provision "10/9", term "振替業" context "の「振替業」" en "book-entry transfer business"] «銀行法».«銀行の業務の類型».«振替業»
attribute [provision "10/2/11", term "両替" en "money exchange"] «銀行法».«銀行の業務の類型».«両替»
attribute [provision "10/2/12", term "デリバティブ取引" context "デリバティブ取引（有価証券関連" en "derivative transactions"] «銀行法».«銀行の業務の類型».«デリバティブ取引»
attribute [provision "10/2/13", term "媒介、取次ぎ又は代理" en "intermediation, brokerage or agency for derivative transactions"] «銀行法».«銀行の業務の類型».«デリバティブ取引の媒介等»
attribute [provision "10/2/14", term "金融等デリバティブ取引" en "financial and other derivative transactions"] «銀行法».«銀行の業務の類型».«金融等デリバティブ取引»
attribute [provision "10/2/15", term "金融等デリバティブ取引の媒介、取次ぎ又は代理" en "intermediation, brokerage or agency for financial and other derivative transactions"] «銀行法».«銀行の業務の類型».«金融等デリバティブ取引の媒介等»
attribute [provision "10/2/16", term "有価証券関連店頭デリバティブ取引" context "有価証券関連店頭デリバティブ取引（当該" en "securities-related over-the-counter derivative transactions"] «銀行法».«銀行の業務の類型».«有価証券関連店頭デリバティブ取引»
attribute [provision "10/2/17", term "媒介、取次ぎ又は代理" en "intermediation, brokerage or agency for securities-related over-the-counter derivative transactions"] «銀行法».«銀行の業務の類型».«有価証券関連店頭デリバティブ取引の媒介等»
attribute [provision "10/2/18", term "当該物件を使用させる業務" en "business of letting the property be used"] «銀行法».«銀行の業務の類型».«物件を使用させる業務»
attribute [provision "10/2/19", term "代理又は媒介" en "agency or intermediation for the business listed in the preceding item"] «銀行法».«銀行の業務の類型».«物件を使用させる業務の代理又は媒介»
attribute [provision "10/2/20", term "顧客から取得した当該顧客に関する情報を当該顧客の同意を得て第三者に提供する業務その他当該銀行の保有する情報を第三者に提供する業務" en "business of providing information to third parties"] «銀行法».«銀行の業務の類型».«情報を第三者に提供する業務»
attribute [provision "10/2/21", term "当該銀行の保有する人材、情報通信技術、設備その他の当該銀行の営む銀行業に係る経営資源を主として活用して営む業務" en "business carried on mainly by utilizing the bank's management resources"] «銀行法».«銀行の業務の類型».«経営資源を活用して営む業務»
attribute [provision "10/2", term "その他の銀行業に付随する業務" en "other business incidental to banking business"] «銀行法».«銀行の業務の類型».«その他の業務»

/-! ## 状況 -/

/-- 第十条の判断に必要な、銀行の業務、その対象である有価証券又は金銭債権、業務に係る取引及び契約、
並びに代理又は媒介の本人及び債券の発行者に関する事実。 -/
@[provision "10", situation]
structure «第十条の事実» extends «銀行の事実», «民法».«人の事実» where
  /-- 業務の類型（第一項各号・第二項各号のいずれの業務か、又はその他の業務か）。 -/
  «業務の類型» : Ref «業務» → «銀行の業務の類型»
  /-- 第一項第一号: 受入れの業務である場合に、受け入れる金銭（その場合に限つて問う。）。 -/
  «業務に係る受け入れる金銭» : Ref «業務» → Ref «受け入れる金銭»
  /-- 第二項第四号〜第六号: 引受け、取得、譲渡又は私募の取扱いの業務である場合に、その対象（その場合に限つて
  問う。）。 -/
  «業務の対象» : Ref «業務» → Ref «有価証券又は金銭債権»
  /-- 第二項第四号・第五号の二: 引受け又は当該引受けに係る募集の取扱いの別。 -/
  «引受け又は募集の取扱いの別» : Ref «業務» → «引受け等の別»
  /-- 第二項第四号・第五号の二: その引受けが売出しの目的をもつてするものであるか（引受けである場合に限つて問う。）。 -/
  «売出しの目的をもつてする» : Ref «業務» → Bool
  /-- 第二項第五号・第五号の三・第六項: 取得又は譲渡か、金融商品取引法第二条第八項各号に掲げる行為か。 -/
  «金銭債権等について行う行為» : Ref «業務» → «取得等の行為»
  /-- 第二項第六号・第八項: 金融商品取引法第二条第三項に規定する有価証券の私募の取扱いであるか。 -/
  «金融商品取引法第二条第三項の有価証券の私募の取扱いである» : Ref «業務» → Bool
  /-- 第二項第八号・第八号の二: 代理又は媒介の業務である場合に、その業務を代理し又は媒介する相手（本人）。 -/
  «代理又は媒介に係る業務を営む者» : Ref «業務» → Ref «民法».«人»
  /-- 第二項第八号: その代理又は媒介が内閣府令で定めるものに該当するか（委任事項）。 -/
  «第八号の内閣府令で定めるものに該当する» : Ref «業務» → Bool
  /-- 第二項第八号の二: その代理又は媒介が内閣府令で定めるものに該当するか（委任事項）。 -/
  «第八号の二の内閣府令で定めるものに該当する» : Ref «業務» → Bool
  /-- 第二項第十号の二・第九項: 社債、株式等の振替に関する法律第二条第四項の口座管理機関として行う振替業で
  あるか。 -/
  «口座管理機関として行う振替業である» : Ref «業務» → Bool
  /-- 第二項第二号・第十二号〜第十七号: 業務に係る取引（その類型の場合に限つて問う。）。 -/
  «業務に係る取引» : Ref «業務» → Ref «取引»
  /-- 第二項第十五号括弧書: その媒介、取次ぎ又は代理が除かれるものとして内閣府令で定めるものに該当するか
  （委任事項）。 -/
  «除かれるものとして内閣府令で定めるものに該当する» : Ref «業務» → Bool
  /-- 第二項第十八号・第十九号: 業務に係る物件を使用させる契約（その類型の場合に限つて問う。）。 -/
  «業務に係る契約» : Ref «業務» → Ref «リース契約»
  /-- 第二項第二十号: 当該銀行の営む銀行業の高度化又は当該銀行の利用者の利便の向上に資するものであるか
  （不確定概念）。 -/
  «銀行業の高度化又は利用者の利便の向上に資する» : Ref «業務» → Bool
  /-- 第二項第二十一号: 当該銀行の保有する人材、情報通信技術、設備その他の銀行業に係る経営資源を主として
  活用して営む業務であつて、地域の活性化、産業の生産性の向上その他の持続可能な社会の構築に資する業務と
  して内閣府令で定めるものに該当するか（委任事項）。 -/
  «経営資源活用業務として内閣府令で定めるものに該当する» : Ref «業務» → Bool
  /-- 第二項柱書: 銀行業に付随する業務であるか（不確定概念）。 -/
  «銀行業に付随する業務である» : Ref «業務» → Bool
  /-- 第二項第八号: その者が行う金融業の別（金融業を行わない者は none）。 -/
  «金融業を行う者としての別» : Ref «民法».«人» → Option «金融業の別»
  /-- 第二項第八号: その者が第四条第五項に規定する銀行等に該当するか（外国において銀行業を営む者についてのみ
  問題となる。）。 -/
  «第四条第五項に規定する銀行等に該当する» : Ref «民法».«人» → Bool
  /-- 金融商品取引法第二条第一項又は第二項に規定する有価証券に該当するか。 -/
  «金融商品取引法の有価証券に該当する» : Ref «有価証券又は金銭債権» → Bool
  /-- 第二項第五号: 金銭債権であるか。 -/
  «金銭債権である» : Ref «有価証券又は金銭債権» → Bool
  /-- 第二項第五号: 譲渡性預金証書その他の内閣府令で定める証書をもつて表示される金銭債権に該当するか
  （委任事項）。 -/
  «内閣府令で定める証書をもつて表示される金銭債権に該当する» : Ref «有価証券又は金銭債権» → Bool
  /-- 第三項: 短期社債等に当たる債券の別（いずれにも当たらなければ none）。 -/
  «短期社債等としての別» : Ref «有価証券又は金銭債権» → Option «短期社債等の別»
  /-- 第三項第八号: 債券の発行者（外国法人であるかを問う。）。 -/
  «発行者» : Ref «有価証券又は金銭債権» → Ref «民法».«人»
  /-- 第三項第八号: その権利の帰属が社債、株式等の振替に関する法律の規定により振替口座簿の記載又は記録に
  より定まるものとされるか。 -/
  «権利の帰属が振替口座簿の記載又は記録により定まる» : Ref «有価証券又は金銭債権» → Bool
  /-- 第三項第八号: 新株予約権付社債券の性質を有するか。 -/
  «新株予約権付社債券の性質を有する» : Ref «有価証券又は金銭債権» → Bool
  /-- 第三項第八号イ: 各権利の金額（円）。 -/
  «各権利の金額» : Ref «有価証券又は金銭債権» → Nat
  /-- 第三項第八号ロ: 権利の総額の払込みのあつた日。 -/
  «権利の総額の払込みのあつた日» : Ref «有価証券又は金銭債権» → Date
  /-- 第三項第八号ロ: 元本の償還についての確定期限。確定期限の定めがなければ none。 -/
  «元本の償還の確定期限» : Ref «有価証券又は金銭債権» → Option Date
  /-- 第三項第八号ロ: 元本の償還について分割払の定めがあるか。 -/
  «分割払の定めがある» : Ref «有価証券又は金銭債権» → Bool
  /-- 第三項第八号ハ: 利息の支払期限をロの元本の償還期限と同じ日とする旨の定めがあるか。 -/
  «利息の支払期限を元本の償還期限と同じ日とする旨の定めがある» : Ref «有価証券又は金銭債権» → Bool
  /-- 第二項第四号・第五項: 債券の別（社債その他の債券にあっては、政府が元本の償還及び利息の支払について
  保証しているか。いずれの債券でもなければ none）。 -/
  «債券としての別» : Ref «有価証券又は金銭債権» → Option «債券の別»
  /-- 第五項: その社債その他の債券について、政府が元本の償還及び利息の支払について保証しているか（社債その他の
  債券である場合に限つて問う。）。 -/
  «政府が元本の償還及び利息の支払について保証している» : Ref «有価証券又は金銭債権» → Bool
  /-- 第七項: 資産の流動化に関する法律第二条第三項に規定する特定目的会社が発行する同条第七項に規定する
  特定社債であるか。 -/
  «特定目的会社が発行する特定社債である» : Ref «有価証券又は金銭債権» → Bool
  /-- 第七項: 資産の流動化に関する法律第二条第八項に規定する特定短期社債であるか。 -/
  «資産流動化法の特定短期社債である» : Ref «有価証券又は金銭債権» → Bool
  /-- 第五号の二: 資産流動化計画（資産の流動化に関する法律第二条第四項）において当該特定社債の発行により
  得られる金銭をもつて指図証券等に係る債権及び電子記録債権を除く金銭債権又は金銭債権を信託する信託の
  受益権のみを取得するものであるか。 -/
  «発行により得られる金銭をもつて金銭債権又はその信託の受益権のみを取得する» :
    Ref «有価証券又は金銭債権» → Bool
  /-- 第五号の二: 特定社債に準ずる有価証券として内閣府令で定めるものに該当するか（委任事項）。 -/
  «特定社債に準ずる有価証券として内閣府令で定めるものに該当する» : Ref «有価証券又は金銭債権» → Bool
  /-- 第二項第二号・第十二号〜第十七号: 取引の金融商品取引法上の区分（デリバティブ取引でなければ none）。 -/
  «金融商品取引法上の区分» : Ref «取引» → Option «取引の区分»
  /-- 第二項第二号・第十六号: 取引に係る有価証券。 -/
  «取引に係る有価証券» : Ref «取引» → Ref «有価証券又は金銭債権»
  /-- 第二項第二号: 投資の目的をもつてするか。 -/
  «投資の目的をもつてする» : Ref «取引» → Bool
  /-- 第四項: 金融商品取引法第三十三条第二項に規定する書面取次ぎ行為に該当するか。 -/
  «金融商品取引法第三十三条第二項の書面取次ぎ行為に該当する» : Ref «取引» → Bool
  /-- 第二項第十二号・第十四号: 当該取引が第五号に掲げる業務（金銭債権の取得又は譲渡）にも該当するか。 -/
  «金銭債権の取得又は譲渡に該当する» : Ref «取引» → Bool
  /-- 第二項第十二号: デリバティブ取引であつて内閣府令で定めるものに該当するか（委任事項）。 -/
  «第十二号の内閣府令で定めるものに該当する» : Ref «取引» → Bool
  /-- 第二項第十三号: デリバティブ取引であつて内閣府令で定めるものに該当するか（委任事項）。 -/
  «第十三号の内閣府令で定めるものに該当する» : Ref «取引» → Bool
  /-- 第二項第十四号: 金利、通貨の価格、商品の価格、国際協力排出削減量の価格その他の指標の数値としてあらかじめ
  当事者間で約定された数値と将来の一定の時期における現実の当該指標の数値の差に基づいて算出される金銭の
  授受を約する取引又はこれに類似する取引であつて内閣府令で定めるものに該当するか（委任事項）。 -/
  «指標の差に基づく金銭の授受を約する取引として内閣府令で定めるものに該当する» : Ref «取引» → Bool
  /-- 第二項第十四号: 銀行の経営の健全性を損なうおそれがないと認められる取引として内閣府令で定めるものに該当
  するか（委任事項）。 -/
  «健全性を損なうおそれがない取引として内閣府令で定めるものに該当する» : Ref «取引» → Bool
  /-- 第二項第十六号: 差金の授受によつて決済されるものであるか。 -/
  «差金の授受によつて決済される» : Ref «取引» → Bool
  /-- 第十八号イ: 使用期間の中途において契約の解除をすることができないものであるか。 -/
  «使用期間の中途において契約の解除をすることができない» : Ref «リース契約» → Bool
  /-- 第十八号イ: これに準ずるものとして内閣府令で定めるものであるか（委任事項）。 -/
  «解除不能に準ずるものとして内閣府令で定めるものである» : Ref «リース契約» → Bool
  /-- 第十八号ロ: リース物件の取得価額（円）。 -/
  «リース物件の取得価額» : Ref «リース契約» → Nat
  /-- 第十八号ロ: 使用期間の満了の時において譲渡するとした場合に見込まれるその譲渡対価の額（円）。 -/
  «満了時に譲渡するとした場合に見込まれる譲渡対価の額» : Ref «リース契約» → Nat
  /-- 第十八号ロ: 固定資産税に相当する額（円）。 -/
  «固定資産税に相当する額» : Ref «リース契約» → Nat
  /-- 第十八号ロ: 保険料その他リース物件を使用させるために必要となる付随費用として内閣府令で定める費用の
  額（円。委任事項）。 -/
  «内閣府令で定める付随費用の額» : Ref «リース契約» → Nat
  /-- 第十八号ロ: 使用期間において対価として受領することを内容とする額（円）。 -/
  «対価として受領する額» : Ref «リース契約» → Nat
  /-- 第十八号ハ: 使用期間が満了した後、リース物件の所有権又はリース物件の使用及び収益を目的とする権利が
  相手方に移転する旨の定めがあるか。 -/
  «所有権又は使用収益権が相手方に移転する旨の定めがある» : Ref «リース契約» → Bool
attribute [provision "10/2", term "前項各号に掲げる業務のほか、次に掲げる業務その他の銀行業に付随する業務" en "type of business (which of the preceding paragraph's items, the following items, or other incidental business)"] «銀行法».«第十条の事実».«業務の類型»
attribute [provision "10/1/1", term "預金又は定期積金等の受入れ" en "acceptance of deposits or installment savings etc."] «銀行法».«第十条の事実».«業務に係る受け入れる金銭»
attribute [provision "10/2/5", term "金銭債権（譲渡性預金証書その他の内閣府令で定める証書をもつて表示されるものを含む。）の取得又は譲渡" en "acquisition or transfer of monetary claims (object of the business)"] «銀行法».«第十条の事実».«業務の対象»
attribute [provision "10/8", term "第二項第六号の「有価証券の私募の取扱い」とは、有価証券の私募（金融商品取引法第二条第三項に規定する有価証券の私募をいう。）の取扱いをいう" en "is handling of private placements of securities as defined in paragraph (8)"] «銀行法».«第十条の事実».«金融商品取引法第二条第三項の有価証券の私募の取扱いである»
attribute [provision "10/2/8_2", term "外国銀行の業務の代理又は媒介" context "外国銀行の業務の代理又は媒介（" en "person whose business is the subject of the agency or intermediation"] «銀行法».«第十条の事実».«代理又は媒介に係る業務を営む者»
attribute [provision "10/2/8", term "内閣府令で定めるもの" en "specified by Cabinet Office Ordinance (item viii)"] «銀行法».«第十条の事実».«第八号の内閣府令で定めるものに該当する»
attribute [provision "10/2/8_2", term "銀行の子会社である外国銀行の業務の代理又は媒介を当該銀行が行う場合における当該代理又は媒介その他の内閣府令で定めるもの" en "specified by Cabinet Office Ordinance (item viii-2)"] «銀行法».«第十条の事実».«第八号の二の内閣府令で定めるものに該当する»
attribute [provision "10/9", term "社債、株式等の振替に関する法律第二条第四項（定義）の口座管理機関として行う振替業" en "is book-entry transfer business conducted as an account management institution"] «銀行法».«第十条の事実».«口座管理機関として行う振替業である»
attribute [provision "10/2/17", term "有価証券関連店頭デリバティブ取引の媒介、取次ぎ又は代理" en "transaction the business concerns"] «銀行法».«第十条の事実».«業務に係る取引»
attribute [provision "10/2/15", term "内閣府令で定めるもの" en "excluded by Cabinet Office Ordinance (item xv)"] «銀行法».«第十条の事実».«除かれるものとして内閣府令で定めるものに該当する»
attribute [provision "10/2/18", term "機械類その他の物件を使用させる契約であつて次に掲げる要件の全てを満たすものに基づき、当該物件を使用させる業務" en "contract under which the business lets the property be used"] «銀行法».«第十条の事実».«業務に係る契約»
attribute [provision "10/2/20", term "当該銀行の営む銀行業の高度化又は当該銀行の利用者の利便の向上に資する" en "contributes to the advancement of the bank's banking business or the convenience of its users"] «銀行法».«第十条の事実».«銀行業の高度化又は利用者の利便の向上に資する»
attribute [provision "10/2/21", term "持続可能な社会の構築に資する業務として内閣府令で定めるもの" en "specified by Cabinet Office Ordinance as business contributing to a sustainable society"] «銀行法».«第十条の事実».«経営資源活用業務として内閣府令で定めるものに該当する»
attribute [provision "10/2", term "銀行業に付随する業務" en "is business incidental to banking business"] «銀行法».«第十条の事実».«銀行業に付随する業務である»
attribute [provision "10/2/8", term "銀行その他金融業を行う者" en "kind of financial business the person engages in"] «銀行法».«第十条の事実».«金融業を行う者としての別»
attribute [provision "10/2/8", term "第四条第五項に規定する銀行等" en "is a bank etc. under Article 4(5)"] «銀行法».«第十条の事実».«第四条第五項に規定する銀行等に該当する»
attribute [provision "10/2/2", term "有価証券" context "有価証券（第五号に" en "is a security"] «銀行法».«第十条の事実».«金融商品取引法の有価証券に該当する»
attribute [provision "10/2/5", term "金銭債権" en "is a monetary claim"] «銀行法».«第十条の事実».«金銭債権である»
attribute [provision "10/2/5", term "譲渡性預金証書その他の内閣府令で定める証書をもつて表示されるもの" en "is represented by a negotiable certificate of deposit or other certificate specified by Cabinet Office Ordinance"] «銀行法».«第十条の事実».«内閣府令で定める証書をもつて表示される金銭債権に該当する»
attribute [provision "10/3", term "次に掲げるもの" en "type of short-term bond etc."] «銀行法».«第十条の事実».«短期社債等としての別»
attribute [provision "10/3/8", term "外国法人の発行する" en "issuer (a foreign corporation issuing the bonds)"] «銀行法».«第十条の事実».«発行者»
attribute [provision "10/3/8", term "振替口座簿の記載又は記録により定まる" en "has its rights determined by entries or records in a transfer account book"] «銀行法».«第十条の事実».«権利の帰属が振替口座簿の記載又は記録により定まる»
attribute [provision "10/3/8", term "新株予約権付社債券の性質を有する" en "has the nature of bonds with share options"] «銀行法».«第十条の事実».«新株予約権付社債券の性質を有する»
attribute [provision "10/3/8/1", term "各権利の金額" en "amount of each right"] «銀行法».«第十条の事実».«各権利の金額»
attribute [provision "10/3/8/2", term "権利の総額の払込みのあつた日" en "date of payment of the total amount of the rights"] «銀行法».«第十条の事実».«権利の総額の払込みのあつた日»
attribute [provision "10/3/8/2", term "確定期限" en "fixed due date for redemption of principal"] «銀行法».«第十条の事実».«元本の償還の確定期限»
attribute [provision "10/3/8/2", term "分割払の定めが" en "provision for payment in installments"] «銀行法».«第十条の事実».«分割払の定めがある»
attribute [provision "10/3/8/3", term "ロの元本の償還期限と同じ日とする旨の定めがある" en "provides that interest is payable on the same day as the principal redemption date"] «銀行法».«第十条の事実».«利息の支払期限を元本の償還期限と同じ日とする旨の定めがある»
attribute [provision "10/2/4", term "国債、地方債若しくは政府保証債" en "kind of bond"] «銀行法».«第十条の事実».«債券としての別»
attribute [provision "10/5", term "政府が元本の償還及び利息の支払について保証している" en "the Government guarantees redemption of the principal and payment of interest"] «銀行法».«第十条の事実».«政府が元本の償還及び利息の支払について保証している»
attribute [provision "10/2/4", term "売出しの目的をもつてする" en "is for the purpose of secondary distribution"] «銀行法».«第十条の事実».«売出しの目的をもつてする»
attribute [provision "10/2/5_2", term "特定目的会社が発行する特定社債" en "is a specified bond issued by a special purpose company"] «銀行法».«第十条の事実».«特定目的会社が発行する特定社債である»
attribute [provision "10/2/5_2", term "特定短期社債" en "is a specified short-term bond"] «銀行法».«第十条の事実».«資産流動化法の特定短期社債である»
attribute [provision "10/2/5_2", term "資産流動化計画において当該特定社債の発行により得られる金銭をもつて金銭債権（民法（明治二十九年法律第八十九号）第三編第一章第七節第一款（指図証券）に規定する指図証券、同節第二款（記名式所持人払証券）に規定する記名式所持人払証券、同節第三款（その他の記名証券）に規定するその他の記名証券及び同節第四款（無記名証券）に規定する無記名証券に係る債権並びに電子記録債権法（平成十九年法律第百二号）第二条第一項（定義）に規定する電子記録債権を除く。以下この号において同じ。）又は金銭債権を信託する信託の受益権のみを取得するもの" en "the asset securitization plan provides for acquiring only monetary claims or beneficial interests in trusts of monetary claims with the proceeds of the issue"] «銀行法».«第十条の事実».«発行により得られる金銭をもつて金銭債権又はその信託の受益権のみを取得する»
attribute [provision "10/2/5_2", term "特定社債に準ずる有価証券として内閣府令で定めるもの" en "securities equivalent to specified bonds specified by Cabinet Office Ordinance"] «銀行法».«第十条の事実».«特定社債に準ずる有価証券として内閣府令で定めるものに該当する»
attribute [provision "10/2/16", term "当該有価証券関連店頭デリバティブ取引に係る有価証券" en "securities to which the transaction relates"] «銀行法».«第十条の事実».«取引に係る有価証券»
attribute [provision "10/10", term "デリバティブ取引" context "規定するデリバティブ取引" en "derivative transactions (which kind, if any)"] «銀行法».«第十条の事実».«金融商品取引法上の区分»
attribute [provision "10/2/2", term "投資の目的をもつてする" en "is for investment purposes"] «銀行法».«第十条の事実».«投資の目的をもつてする»
attribute [provision "10/4", term "「書面取次ぎ行為」" "同法第三十三条第二項（金融機関の有価証券関連業の禁止等）に規定する書面取次ぎ行為" en "is written brokerage"] «銀行法».«第十条の事実».«金融商品取引法第三十三条第二項の書面取次ぎ行為に該当する»
attribute [provision "10/2/12", term "第五号に掲げる業務に該当するもの" en "falls under the business listed in item 5"] «銀行法».«第十条の事実».«金銭債権の取得又は譲渡に該当する»
attribute [provision "10/2/12", term "内閣府令で定めるもの" en "specified by Cabinet Office Ordinance (item xii)"] «銀行法».«第十条の事実».«第十二号の内閣府令で定めるものに該当する»
attribute [provision "10/2/13", term "内閣府令で定めるもの" en "specified by Cabinet Office Ordinance (item xiii)"] «銀行法».«第十条の事実».«第十三号の内閣府令で定めるものに該当する»
attribute [provision "10/2/14", term "金利、通貨の価格、商品の価格、国際協力排出削減量（地球温暖化対策の推進に関する法律（平成十年法律第百十七号）第二条第八項（定義）に規定する国際協力排出削減量その他これに類似するものをいう。次条第四号において同じ。）の価格その他の指標の数値としてあらかじめ当事者間で約定された数値と将来の一定の時期における現実の当該指標の数値の差に基づいて算出される金銭の授受を約する取引又はこれに類似する取引であつて内閣府令で定めるもの（次号において「金融等デリバティブ取引」という" en "is a financial or other derivative transaction"] «銀行法».«第十条の事実».«指標の差に基づく金銭の授受を約する取引として内閣府令で定めるものに該当する»
attribute [provision "10/2/14", term "銀行の経営の健全性を損なうおそれがないと認められる取引として内閣府令で定めるもの" en "transaction specified as not likely to impair the soundness of bank management"] «銀行法».«第十条の事実».«健全性を損なうおそれがない取引として内閣府令で定めるものに該当する»
attribute [provision "10/2/16", term "差金の授受によつて決済される" en "is settled by payment of the difference"] «銀行法».«第十条の事実».«差金の授受によつて決済される»
attribute [provision "10/2/18/1", term "契約の解除をすることができない" en "cannot be cancelled during the period of use"] «銀行法».«第十条の事実».«使用期間の中途において契約の解除をすることができない»
attribute [provision "10/2/18/1", term "これに準ずるものとして内閣府令で定めるもの" en "equivalent ones specified by Cabinet Office Ordinance"] «銀行法».«第十条の事実».«解除不能に準ずるものとして内閣府令で定めるものである»
attribute [provision "10/2/18/2", term "リース物件の取得価額" en "acquisition cost of the leased property"] «銀行法».«第十条の事実».«リース物件の取得価額»
attribute [provision "10/2/18/2", term "使用期間の満了の時において譲渡するとした場合に見込まれるその譲渡対価の額" en "expected consideration if the leased property were transferred at the end of the period of use"] «銀行法».«第十条の事実».«満了時に譲渡するとした場合に見込まれる譲渡対価の額»
attribute [provision "10/2/18/2", term "固定資産税に相当する額" en "amount equivalent to fixed asset tax"] «銀行法».«第十条の事実».«固定資産税に相当する額»
attribute [provision "10/2/18/2", term "保険料その他当該リース物件を使用させるために必要となる付随費用として内閣府令で定める費用" en "insurance premiums and other incidental expenses specified by Cabinet Office Ordinance"] «銀行法».«第十条の事実».«内閣府令で定める付随費用の額»
attribute [provision "10/2/18/2", term "対価として受領" en "amount received as consideration"] «銀行法».«第十条の事実».«対価として受領する額»
attribute [provision "10/2/18/3", term "リース物件の所有権又はリース物件の使用及び収益を目的とする権利が相手方に移転する旨の定めが" en "provision that ownership of, or the right to use and profit from, the leased property passes to the other party"] «銀行法».«第十条の事実».«所有権又は使用収益権が相手方に移転する旨の定めがある»

/-! ## 第三項 短期社債等 -/

/-- 第三項第八号イ: 各権利の金額が一億円を下回らないこと。 -/
@[provision "10/3/8/1", term "各権利の金額が一億円を下回らないこと" en "the amount of each right is not less than 100 million yen"]
def «第八号イ_一億円以上» (w : «第十条の事実») (s : Ref «有価証券又は金銭債権») : Prop :=
  100000000 ≤ w.«各権利の金額» s

instance (w : «第十条の事実») (s : Ref «有価証券又は金銭債権») : Decidable («第八号イ_一億円以上» w s) := by
  unfold «第八号イ_一億円以上»; infer_instance

/-- 第三項第八号ロ: 元本の償還について、権利の総額の払込みのあつた日から一年未満の日とする
確定期限の定めがあり、かつ、分割払の定めがないこと。払込日から一年の期間（初日不算入、民法第百四十条・
第百四十一条・第百四十三条）の末日より前の日であることを一年未満とする。 -/
@[provision "10/3/8/2", term "元本の償還について、権利の総額の払込みのあつた日から一年未満の日とする確定期限の定めがあり、かつ、分割払の定めがないこと" en "there is a fixed due date for redemption of principal less than one year from the payment date and no provision for payment in installments"]
def «第八号ロ_一年未満の確定期限» (w : «第十条の事実») (s : Ref «有価証券又は金銭債権») : Prop :=
  (∃ d ∈ (w.«元本の償還の確定期限» s).toList,
    d < «民法».«期間の末日»
      { «期間» := .years 1, «期間の初日» := w.«権利の総額の払込みのあつた日» s, «午前零時から始まる» := false }) ∧
  w.«分割払の定めがある» s = false

instance (w : «第十条の事実») (s : Ref «有価証券又は金銭債権») :
    Decidable («第八号ロ_一年未満の確定期限» w s) := by
  unfold «第八号ロ_一年未満の確定期限»; infer_instance

/-- 第三項第八号ハ: 利息の支払期限を、ロの元本の償還期限と同じ日とする旨の定めがあること。 -/
@[provision "10/3/8/3", term "利息の支払期限を、ロの元本の償還期限と同じ日とする旨の定めがあること" en "there is a provision making the interest payment date the same day as the principal redemption date"]
def «第八号ハ_利息の支払期限» (w : «第十条の事実») (s : Ref «有価証券又は金銭債権») : Prop :=
  w.«利息の支払期限を元本の償還期限と同じ日とする旨の定めがある» s = true

instance (w : «第十条の事実») (s : Ref «有価証券又は金銭債権») : Decidable («第八号ハ_利息の支払期限» w s) := by
  unfold «第八号ハ_利息の支払期限»; infer_instance

/-- 第三項第八号: その権利の帰属が振替口座簿の記載又は記録により定まるものとされる外国法人の
発行する債券（新株予約権付社債券の性質を有するものを除く。）に表示されるべき権利のうち、
イからハまでのすべてに該当するもの。発行者が外国法人であるかは発行者である人の事実で判断する。 -/
@[provision "10/3/8", term "その権利の帰属が社債、株式等の振替に関する法律の規定により振替口座簿の記載又は記録により定まるものとされる外国法人の発行する債券（新株予約権付社債券の性質を有するものを除く。）に表示されるべき権利のうち、次に掲げる要件のすべてに該当するもの" en "rights to be represented on bonds issued by a foreign corporation whose attribution is determined by entries in a transfer account book, meeting all of (a) to (c)"]
def «第三項第八号の外国法人債» (w : «第十条の事実») (s : Ref «有価証券又は金銭債権») : Prop :=
  w.«短期社債等としての別» s = some .«外国法人の発行する債券» ∧
  «民法».«外国法人» (w.«人としての事実» (w.«発行者» s)) ∧
  w.«権利の帰属が振替口座簿の記載又は記録により定まる» s = true ∧
  w.«新株予約権付社債券の性質を有する» s = false ∧
  «第八号イ_一億円以上» w s ∧ «第八号ロ_一年未満の確定期限» w s ∧ «第八号ハ_利息の支払期限» w s

instance (w : «第十条の事実») (s : Ref «有価証券又は金銭債権») : Decidable («第三項第八号の外国法人債» w s) := by
  unfold «第三項第八号の外国法人債»; infer_instance

/-- 第三項: 「短期社債等」とは、次に掲げるもの（第一号、第三号から第八号まで）をいう。 -/
@[provision "10/3", term "前項第二号、第五号の三及び第十六号並びに第六項の「短期社債等」とは、次に掲げるものをいう" en "\"short-term corporate bonds, etc.\" means the following"]
def «短期社債等» (w : «第十条の事実») (s : Ref «有価証券又は金銭債権») : Prop :=
  w.«短期社債等としての別» s = some .«振替法の短期社債» ∨
  w.«短期社債等としての別» s = some .«短期投資法人債» ∨
  w.«短期社債等としての別» s = some .«信用金庫法の短期債» ∨
  w.«短期社債等としての別» s = some .«保険業法の短期社債» ∨
  w.«短期社債等としての別» s = some .«特定短期社債» ∨
  w.«短期社債等としての別» s = some .«短期農林債» ∨
  «第三項第八号の外国法人債» w s

instance (w : «第十条の事実») (s : Ref «有価証券又は金銭債権») : Decidable («短期社債等» w s) := by
  unfold «短期社債等»; infer_instance

/-! ## 有価証券・金銭債権 -/

/-- 金融商品取引法第二条第一項又は第二項に規定する有価証券。この法律は有価証券を定義しない。 -/
@[provision "10/2/2", term "有価証券" context "有価証券（第五号に" en "securities" status "external"]
def «有価証券» (w : «第十条の事実») (s : Ref «有価証券又は金銭債権») : Prop :=
  w.«金融商品取引法の有価証券に該当する» s = true

instance (w : «第十条の事実») (s : Ref «有価証券又は金銭債権») : Decidable («有価証券» w s) := by
  unfold «有価証券»; infer_instance

/-- 第二項第五号: 譲渡性預金証書その他の内閣府令で定める証書をもつて表示される金銭債権。
内閣府令への委任事項であり入力とする。 -/
@[provision "10/2/5", term "譲渡性預金証書その他の内閣府令で定める証書をもつて表示されるもの"
    en "those represented by negotiable certificates of deposit and other certificates specified by Cabinet Office Ordinance"
    status "delegated"]
def «第五号に規定する証書をもつて表示される金銭債権» (w : «第十条の事実») (s : Ref «有価証券又は金銭債権») :
    Prop :=
  w.«内閣府令で定める証書をもつて表示される金銭債権に該当する» s = true

instance (w : «第十条の事実») (s : Ref «有価証券又は金銭債権») :
    Decidable («第五号に規定する証書をもつて表示される金銭債権» w s) := by
  unfold «第五号に規定する証書をもつて表示される金銭債権»; infer_instance

/-- 第二項第五号: 金銭債権（譲渡性預金証書その他の内閣府令で定める証書をもつて表示されるものを含む。）。 -/
@[provision "10/2/5", term "金銭債権（譲渡性預金証書その他の内閣府令で定める証書をもつて表示されるものを含む" en "monetary claims (including those represented by certificates specified by Cabinet Office Ordinance)"]
def «第五号の金銭債権» (w : «第十条の事実») (s : Ref «有価証券又は金銭債権») : Prop :=
  w.«金銭債権である» s = true ∨ «第五号に規定する証書をもつて表示される金銭債権» w s

instance (w : «第十条の事実») (s : Ref «有価証券又は金銭債権») : Decidable («第五号の金銭債権» w s) := by
  unfold «第五号の金銭債権»; infer_instance

/-- 第二項第二号括弧書: 有価証券（第五号に規定する証書をもつて表示される金銭債権に該当するもの
及び短期社債等を除く。第五号の二及び第六号において同じ。）。 -/
@[provision "10/2/2", term "有価証券（第五号に規定する証書をもつて表示される金銭債権に該当するもの及び短期社債等を除く。第五号の二及び第六号において同じ。）" en "securities (excluding monetary claims represented by the certificates in item 5 and short-term corporate bonds etc.)"]
def «第二号の有価証券» (w : «第十条の事実») (s : Ref «有価証券又は金銭債権») : Prop :=
  «有価証券» w s ∧ ¬ «第五号に規定する証書をもつて表示される金銭債権» w s ∧ ¬ «短期社債等» w s

instance (w : «第十条の事実») (s : Ref «有価証券又は金銭債権») : Decidable («第二号の有価証券» w s) := by
  unfold «第二号の有価証券»; infer_instance

/-! ## 第四項・第十項 デリバティブ取引の区分 -/

/-- 第十項: 「デリバティブ取引」とは、金融商品取引法第二条第二十項に規定するデリバティブ取引をいう。 -/
@[provision "10/10", term "第二項第十二号若しくは第十三号の「デリバティブ取引」" "とは、それぞれ金融商品取引法第二条第二十項に規定するデリバティブ取引" "をいう" en "\"derivative transactions\" in items 12 and 13 of paragraph (2) means derivative transactions under Article 2(20) of the Financial Instruments and Exchange Act"]
def «デリバティブ取引» (k : Option «取引の区分») : Prop := k ≠ none

instance (k : Option «取引の区分») : Decidable («デリバティブ取引» k) := by
  unfold «デリバティブ取引»; infer_instance

/-- 第四項: 「有価証券関連デリバティブ取引」とは、金融商品取引法第二十八条第八項第六号に規定する
有価証券関連デリバティブ取引をいう。 -/
@[provision "10/4", term "第二項第二号又は第十二号の「有価証券関連デリバティブ取引」" "とは、それぞれ金融商品取引法（昭和二十三年法律第二十五号）第二十八条第八項第六号（通則）に規定する有価証券関連デリバティブ取引" "をいう" en "\"securities-related derivative transactions\" in items 2 and 12 of paragraph (2) means securities-related derivative transactions under Article 28(8)(vi) of the Financial Instruments and Exchange Act"]
def «有価証券関連デリバティブ取引» (k : Option «取引の区分») : Prop :=
  k = some .«有価証券関連店頭デリバティブ取引» ∨ k = some .«有価証券関連デリバティブ取引»

instance (k : Option «取引の区分») : Decidable («有価証券関連デリバティブ取引» k) := by
  unfold «有価証券関連デリバティブ取引»; infer_instance

/-- 第十項: 「有価証券関連店頭デリバティブ取引」とは、金融商品取引法第二十八条第八項第四号に
掲げる行為をいう。 -/
@[provision "10/10", term "同項第十六号若しくは第十七号の「有価証券関連店頭デリバティブ取引」" "とは、それぞれ" "同法第二十八条第八項第四号に掲げる行為をいう"
    en "\"securities-related over-the-counter derivative transactions\" in items 16 and 17 means the acts listed in Article 28(8)(iv) of that Act"]
def «有価証券関連店頭デリバティブ取引» (k : Option «取引の区分») : Prop :=
  k = some .«有価証券関連店頭デリバティブ取引»

instance (k : Option «取引の区分») : Decidable («有価証券関連店頭デリバティブ取引» k) := by
  unfold «有価証券関連店頭デリバティブ取引»; infer_instance

/-- 第四項: 「書面取次ぎ行為」とは、金融商品取引法第三十三条第二項に規定する書面取次ぎ行為をいう。 -/
@[provision "10/4", term "「書面取次ぎ行為」" "同法第三十三条第二項（金融機関の有価証券関連業の禁止等）に規定する書面取次ぎ行為" en "\"written brokerage\" (in items 2 and 12) means written brokerage under Article 33(2) of that Act"]
def «書面取次ぎ行為» (w : «第十条の事実») (t : Ref «取引») : Prop :=
  w.«金融商品取引法第三十三条第二項の書面取次ぎ行為に該当する» t = true

instance (w : «第十条の事実») (t : Ref «取引») : Decidable («書面取次ぎ行為» w t) := by
  unfold «書面取次ぎ行為»; infer_instance

/-! ## 第二項各号の対象 -/

/-- 第五項: 「政府保証債」とは、政府が元本の償還及び利息の支払について保証している社債その他の
債券をいう。 -/
@[provision "10/5", term "第二項第四号の「政府保証債」とは、政府が元本の償還及び利息の支払について保証している社債その他の債券をいう" en "\"government-guaranteed bonds\" in item 4 of paragraph (2) means corporate bonds or other bonds whose principal and interest are guaranteed by the Government"]
def «政府保証債» (w : «第十条の事実») (s : Ref «有価証券又は金銭債権») : Prop :=
  w.«債券としての別» s = some .«社債その他の債券» ∧
  w.«政府が元本の償還及び利息の支払について保証している» s = true

instance (w : «第十条の事実») (s : Ref «有価証券又は金銭債権») : Decidable («政府保証債» w s) := by
  unfold «政府保証債»; infer_instance

/-- 第二項第四号: 国債、地方債若しくは政府保証債（以下この条において「国債等」という。）。 -/
@[provision "10/2/4", term "国債、地方債若しくは政府保証債（以下この条において「国債等」という" en "national government bonds, local government bonds or government-guaranteed bonds (\"national government bonds, etc.\")"]
def «国債等» (w : «第十条の事実») (s : Ref «有価証券又は金銭債権») : Prop :=
  w.«債券としての別» s = some .«国債» ∨ w.«債券としての別» s = some .«地方債» ∨ «政府保証債» w s

instance (w : «第十条の事実») (s : Ref «有価証券又は金銭債権») : Decidable («国債等» w s) := by
  unfold «国債等»; infer_instance

/-- 第六項: 金融商品取引法第二条第八項第一号から第六号まで及び第八号から第十号までに掲げる行為。 -/
@[provision "10/6", term "金融商品取引法第二条第八項第一号から第六号まで及び第八号から第十号まで（定義）に掲げる行為" en "acts listed in Article 2(8)(i) to (vi) and (viii) to (x) of the Financial Instruments and Exchange Act"]
def «第六項に掲げる行為» (k : «取得等の行為») : Prop :=
  match k with
  | .«取得又は譲渡» => False
  | .«金融商品取引法第二条第八項の行為» n => n ∈ [1, 2, 3, 4, 5, 6, 8, 9, 10]

instance (k : «取得等の行為») : Decidable («第六項に掲げる行為» k) := by
  unfold «第六項に掲げる行為»; split <;> infer_instance

/-- 第六項: 第二項第五号に掲げる業務には同号に規定する証書をもつて表示される金銭債権のうち有価証券に
該当するものについて、同項第五号の三に掲げる業務には短期社債等について、金融商品取引法第二条第八項
第一号から第六号まで及び第八号から第十号までに掲げる行為を行う業務を含む。業務 u が第五号又は第五号の三の
類型の業務であつて、この項により当該号の業務に含まれるものであること。 -/
@[provision "10/6", term "第二項第五号に掲げる業務には同号に規定する証書をもつて表示される金銭債権のうち有価証券に該当するものについて、同項第五号の三に掲げる業務には短期社債等について、金融商品取引法第二条第八項第一号から第六号まで及び第八号から第十号まで（定義）に掲げる行為を行う業務を含むものとする" en "the business listed in item 5 of paragraph (2) includes, for monetary claims represented by the certificates in that item that are securities, and the business in item 5-3 includes, for short-term corporate bonds etc., business of performing the acts listed in Article 2(8)(i) to (vi) and (viii) to (x) of the Financial Instruments and Exchange Act"]
def «第六項により含まれる業務» (w : «第十条の事実») (u : Ref «業務») : Prop :=
  ((w.«業務の類型» u = .«金銭債権の取得又は譲渡等» ∧
      «第五号に規定する証書をもつて表示される金銭債権» w (w.«業務の対象» u) ∧ «有価証券» w (w.«業務の対象» u)) ∨
    (w.«業務の類型» u = .«短期社債等の取得又は譲渡等» ∧ «短期社債等» w (w.«業務の対象» u))) ∧
  «第六項に掲げる行為» (w.«金銭債権等について行う行為» u)

instance (w : «第十条の事実») (u : Ref «業務») : Decidable («第六項により含まれる業務» w u) := by
  unfold «第六項により含まれる業務»; infer_instance

/-- 第二項第五号の二括弧書: 債権の別（民法の指図証券等に係る債権、電子記録債権、その他の金銭債権）。 -/
@[provision "10/2/5_2", term "民法（明治二十九年法律第八十九号）第三編第一章第七節第一款（指図証券）に規定する指図証券、同節第二款（記名式所持人払証券）に規定する記名式所持人払証券、同節第三款（その他の記名証券）に規定するその他の記名証券及び同節第四款（無記名証券）に規定する無記名証券に係る債権並びに電子記録債権法（平成十九年法律第百二号）第二条第一項（定義）に規定する電子記録債権" en "claims on instruments to order etc. under the Civil Code and electronically recorded monetary claims"]
inductive «第十条第二項第五号の二_債権の別» where
  /-- 民法第五百二十条の二に規定する指図証券、同法第五百二十条の十三に規定する記名式所持人払証券、同法第五百二十条の
  十八に規定するその他の記名証券及び同法第五百二十条の二十に規定する無記名証券に係る債権。 -/
  | «指図証券等に係る債権»
  /-- 電子記録債権法第二条第一項に規定する電子記録債権。 -/
  | «電子記録債権»
  /-- 前二者に当たらない金銭債権。 -/
  | «金銭債権»
  deriving Repr, DecidableEq
attribute [provision "10/2/5_2", term "民法（明治二十九年法律第八十九号）第三編第一章第七節第一款（指図証券）に規定する指図証券、同節第二款（記名式所持人払証券）に規定する記名式所持人払証券、同節第三款（その他の記名証券）に規定するその他の記名証券及び同節第四款（無記名証券）に規定する無記名証券に係る債権" en "claims on instruments to order, bearer instruments with named holders, other named instruments and bearer instruments"] «銀行法».«第十条第二項第五号の二_債権の別».«指図証券等に係る債権»
attribute [provision "10/2/5_2", term "電子記録債権法（平成十九年法律第百二号）第二条第一項（定義）に規定する電子記録債権" en "electronically recorded monetary claims"] «銀行法».«第十条第二項第五号の二_債権の別».«電子記録債権»
attribute [provision "10/2/5_2", term "金銭債権" context "金銭をもつて金銭債権" en "monetary claims"] «銀行法».«第十条第二項第五号の二_債権の別».«金銭債権»

/-- 第二項第五号の二括弧書: 金銭債権（指図証券等に係る債権及び電子記録債権を除く。）である。施行規則第十二条の二等が
「法第十条第二項第五号の二に規定する金銭債権」として用いる。 -/
@[provision "10/2/5_2", term "金銭債権（民法（明治二十九年法律第八十九号）第三編第一章第七節第一款（指図証券）に規定する指図証券、同節第二款（記名式所持人払証券）に規定する記名式所持人払証券、同節第三款（その他の記名証券）に規定するその他の記名証券及び同節第四款（無記名証券）に規定する無記名証券に係る債権並びに電子記録債権法（平成十九年法律第百二号）第二条第一項（定義）に規定する電子記録債権を除く。以下この号において同じ。）" en "monetary claims excluding claims on instruments to order etc. and electronically recorded claims"]
def «第十条第二項第五号の二_金銭債権» (k : «第十条第二項第五号の二_債権の別») : Prop :=
  k = .«金銭債権»

instance (k : «第十条第二項第五号の二_債権の別») : Decidable («第十条第二項第五号の二_金銭債権» k) := by
  unfold «第十条第二項第五号の二_金銭債権»; infer_instance

/-- 第七項: 特定目的会社が発行する特定社債（資産の流動化に関する法律第二条第三項・第七項）。 -/
@[provision "10/7", term "第二項第五号の二の「特定目的会社」" "「特定社債」" "とは、それぞれ資産の流動化に関する法律第二条第三項" "第七項" "に規定する特定目的会社" "特定社債" "をいう" en "\"special purpose company\" and \"specified bonds\" mean those under Article 2(3) and (7) of the Act on the Securitization of Assets"]
def «特定目的会社が発行する特定社債» (w : «第十条の事実») (s : Ref «有価証券又は金銭債権») : Prop :=
  w.«特定目的会社が発行する特定社債である» s = true

instance (w : «第十条の事実») (s : Ref «有価証券又は金銭債権») :
    Decidable («特定目的会社が発行する特定社債» w s) := by
  unfold «特定目的会社が発行する特定社債»; infer_instance

/-- 第七項: 特定短期社債（資産の流動化に関する法律第二条第八項）。 -/
@[provision "10/7", term "「特定短期社債」" "第八項" "特定短期社債" en "\"specified short-term bonds\" means those under Article 2(8) of the Act on the Securitization of Assets"]
def «特定短期社債» (w : «第十条の事実») (s : Ref «有価証券又は金銭債権») : Prop :=
  w.«資産流動化法の特定短期社債である» s = true

instance (w : «第十条の事実») (s : Ref «有価証券又は金銭債権») : Decidable («特定短期社債» w s) := by
  unfold «特定短期社債»; infer_instance

/-- 第五号の二・第七項: 資産流動化計画（資産の流動化に関する法律第二条第四項）において発行により得られる金銭を
もつて金銭債権又は金銭債権を信託する信託の受益権のみを取得するもの。 -/
@[provision "10/7", term "「資産流動化計画」" "とは、それぞれ資産の流動化に関する法律第二条" "第四項" "に規定する" "資産流動化計画" en "\"asset securitization plan\" means that under Article 2(4) of the Act on the Securitization of Assets"]
def «金銭債権等のみを取得する資産流動化計画» (w : «第十条の事実») (s : Ref «有価証券又は金銭債権») : Prop :=
  w.«発行により得られる金銭をもつて金銭債権又はその信託の受益権のみを取得する» s = true

instance (w : «第十条の事実») (s : Ref «有価証券又は金銭債権») :
    Decidable («金銭債権等のみを取得する資産流動化計画» w s) := by
  unfold «金銭債権等のみを取得する資産流動化計画»; infer_instance

/-- 第二項第五号の二: 特定社債に準ずる有価証券として内閣府令で定めるもの（委任事項）。 -/
@[provision "10/2/5_2", term "特定社債に準ずる有価証券として内閣府令で定めるもの"
    en "securities equivalent to specified bonds specified by Cabinet Office Ordinance" status "delegated"]
def «特定社債に準ずる内閣府令で定める有価証券» (w : «第十条の事実») (s : Ref «有価証券又は金銭債権») : Prop :=
  w.«特定社債に準ずる有価証券として内閣府令で定めるものに該当する» s = true

instance (w : «第十条の事実») (s : Ref «有価証券又は金銭債権») :
    Decidable («特定社債に準ずる内閣府令で定める有価証券» w s) := by
  unfold «特定社債に準ずる内閣府令で定める有価証券»; infer_instance

/-- 第二項第五号の二: 「特定社債等」とは、特定目的会社が発行する特定社債（特定短期社債を除き、
資産流動化計画において発行により得られる金銭をもつて金銭債権又はその信託の受益権のみを取得する
ものに限る。）その他特定社債に準ずる有価証券（第二号括弧書の除外による。）として内閣府令で
定めるものをいう。 -/
@[provision "10/2/5_2", term "特定目的会社が発行する特定社債（特定短期社債を除き、資産流動化計画において当該特定社債の発行により得られる金銭をもつて金銭債権（民法（明治二十九年法律第八十九号）第三編第一章第七節第一款（指図証券）に規定する指図証券、同節第二款（記名式所持人払証券）に規定する記名式所持人払証券、同節第三款（その他の記名証券）に規定するその他の記名証券及び同節第四款（無記名証券）に規定する無記名証券に係る債権並びに電子記録債権法（平成十九年法律第百二号）第二条第一項（定義）に規定する電子記録債権を除く。以下この号において同じ。）又は金銭債権を信託する信託の受益権のみを取得するものに限る。以下この号において同じ。）その他特定社債に準ずる有価証券として内閣府令で定めるもの（以下この号において「特定社債等」という" en "specified bonds issued by special purpose companies (limited as stated) and other securities equivalent to specified bonds specified by Cabinet Office Ordinance (\"specified bonds, etc.\")"]
def «特定社債等» (w : «第十条の事実») (s : Ref «有価証券又は金銭債権») : Prop :=
  («特定目的会社が発行する特定社債» w s ∧ ¬ «特定短期社債» w s ∧ «金銭債権等のみを取得する資産流動化計画» w s) ∨
  («第二号の有価証券» w s ∧ «特定社債に準ずる内閣府令で定める有価証券» w s)

instance (w : «第十条の事実») (s : Ref «有価証券又は金銭債権») : Decidable («特定社債等» w s) := by
  unfold «特定社債等»; infer_instance

/-- 第八項: 「有価証券の私募の取扱い」とは、有価証券の私募（金融商品取引法第二条第三項に規定する
有価証券の私募をいう。）の取扱いをいう。 -/
@[provision "10/8", term "第二項第六号の「有価証券の私募の取扱い」とは、有価証券の私募（金融商品取引法第二条第三項に規定する有価証券の私募をいう。）の取扱いをいう" en "\"handling of private placements of securities\" means handling of private placements of securities under Article 2(3) of the Financial Instruments and Exchange Act"]
def «有価証券の私募の取扱い» (w : «第十条の事実») (u : Ref «業務») : Prop :=
  w.«金融商品取引法第二条第三項の有価証券の私募の取扱いである» u = true

instance (w : «第十条の事実») (u : Ref «業務») : Decidable («有価証券の私募の取扱い» w u) := by
  unfold «有価証券の私募の取扱い»; infer_instance

/-! ## 第八号・第八号の二 代理又は媒介の本人 -/

/-- 第二項第八号: 「外国銀行」とは、外国の法令に準拠して外国において銀行業を営む者（第四条第五項に
規定する銀行等を除く。）をいう。 -/
@[provision "10/2/8", term "外国の法令に準拠して外国において銀行業を営む者（第四条第五項に規定する銀行等を除く。以下「外国銀行」という" en "persons carrying on banking business in a foreign state under foreign laws (excluding banks etc. under Article 4(5)) (\"foreign banks\")"]
def «外国銀行» (w : «第十条の事実») (p : Ref «民法».«人») : Prop :=
  w.«金融業を行う者としての別» p = some .«外国の法令に準拠して外国において銀行業を営む者» ∧
  w.«第四条第五項に規定する銀行等に該当する» p = false

instance (w : «第十条の事実») (p : Ref «民法».«人») : Decidable («外国銀行» w p) := by
  unfold «外国銀行»; infer_instance

/-- 第二項第八号: 銀行その他金融業を行う者（外国銀行を除く。）。第四条第五項に規定する銀行等に該当する
外国の銀行業者は、金融業を行う者に含まれる。 -/
@[provision "10/2/8", term "銀行その他金融業を行う者（外国の法令に準拠して外国において銀行業を営む者（第四条第五項に規定する銀行等を除く。以下「外国銀行」という。）を除く。）" en "banks and other persons engaged in financial business (excluding foreign banks)"]
def «金融業を行う者（外国銀行を除く。）» (w : «第十条の事実») (p : Ref «民法».«人») : Prop :=
  («銀行» w.«to銀行の事実» p ∨ w.«金融業を行う者としての別» p ≠ none) ∧ ¬ «外国銀行» w p

instance (w : «第十条の事実») (p : Ref «民法».«人») : Decidable («金融業を行う者（外国銀行を除く。）» w p) := by
  unfold «金融業を行う者（外国銀行を除く。）»; infer_instance

/-- 第二項第八号: 代理又は媒介のうち内閣府令で定めるもの（委任事項）。 -/
@[provision "10/2/8", term "内閣府令で定めるもの" en "agency or intermediary services specified by Cabinet Office Ordinance (item viii)" status "delegated"]
def «第八号の内閣府令で定める代理又は媒介» (w : «第十条の事実») (u : Ref «業務») : Prop :=
  w.«第八号の内閣府令で定めるものに該当する» u = true

instance (w : «第十条の事実») (u : Ref «業務») : Decidable («第八号の内閣府令で定める代理又は媒介» w u) := by
  unfold «第八号の内閣府令で定める代理又は媒介»; infer_instance

/-- 第二項第八号の二: 外国銀行の業務の代理又は媒介のうち、銀行の子会社である外国銀行の業務の代理
又は媒介を当該銀行が行う場合における当該代理又は媒介その他の内閣府令で定めるもの（委任事項）。 -/
@[provision "10/2/8_2", term "銀行の子会社である外国銀行の業務の代理又は媒介を当該銀行が行う場合における当該代理又は媒介その他の内閣府令で定めるもの" en "agency or intermediary services for foreign banks specified by Cabinet Office Ordinance" status "delegated"]
def «第八号の二の内閣府令で定める代理又は媒介» (w : «第十条の事実») (u : Ref «業務») : Prop :=
  w.«第八号の二の内閣府令で定めるものに該当する» u = true

instance (w : «第十条の事実») (u : Ref «業務») : Decidable («第八号の二の内閣府令で定める代理又は媒介» w u) := by
  unfold «第八号の二の内閣府令で定める代理又は媒介»; infer_instance

/-! ## 第十号の二 振替業 -/

/-- 第九項: 「振替業」とは、社債、株式等の振替に関する法律第二条第四項の口座管理機関として行う
振替業をいう。 -/
@[provision "10/9", term "第二項第十号の二の「振替業」とは、社債、株式等の振替に関する法律第二条第四項（定義）の口座管理機関として行う振替業をいう" en "\"book-entry transfer business\" means book-entry transfer business conducted as an account management institution under Article 2(4) of the Act on Book-Entry Transfer of Corporate Bonds and Shares"]
def «振替業» (w : «第十条の事実») (u : Ref «業務») : Prop :=
  w.«口座管理機関として行う振替業である» u = true

instance (w : «第十条の事実») (u : Ref «業務») : Decidable («振替業» w u) := by
  unfold «振替業»; infer_instance

/-! ## 第二号・第十二号〜第十七号 取引 -/

/-- 第二項第十二号括弧書: 当該取引が金銭債権の取得又は譲渡（第五号に掲げる業務）にも該当する（第十二号・第十四号の
除外に用いる。）: 当該取引に係るものが第五号の金銭債権（`«第五号の金銭債権»`）であつて、その取得又は譲渡に当たる。 -/
@[provision "10/2/12", term "第五号に掲げる業務に該当するもの" en "falls under the business listed in item 5"]
def «第五号に掲げる業務に該当する取引» (w : «第十条の事実») (t : Ref «取引») : Prop :=
  «第五号の金銭債権» w (w.«取引に係る有価証券» t) ∧ w.«金銭債権の取得又は譲渡に該当する» t = true

instance (w : «第十条の事実») (t : Ref «取引») : Decidable («第五号に掲げる業務に該当する取引» w t) := by
  unfold «第五号に掲げる業務に該当する取引»; infer_instance

/-- 第二項第二号に掲げる業務に該当する取引（第十六号括弧書の除外）: 有価証券（第五号の証書をもつて表示される
金銭債権及び短期社債等を除く。）の売買（有価証券関連デリバティブ取引に該当するものを除く。）又は有価証券関連
デリバティブ取引（投資の目的をもつてするもの又は書面取次ぎ行為に限る。）である取引。 -/
@[provision "10/2/16", term "第二号に掲げる業務に該当するもの" en "falls under the business listed in item 2"]
def «第二号の取引» (w : «第十条の事実») (t : Ref «取引») : Prop :=
  «第二号の有価証券» w (w.«取引に係る有価証券» t) ∧
  («有価証券関連デリバティブ取引» (w.«金融商品取引法上の区分» t) →
    w.«投資の目的をもつてする» t = true ∨ «書面取次ぎ行為» w t)

instance (w : «第十条の事実») (t : Ref «取引») : Decidable («第二号の取引» w t) := by
  unfold «第二号の取引»; infer_instance

/-- 第二項第十二号: デリバティブ取引であつて内閣府令で定めるもの（委任事項）。 -/
@[provision "10/2/12", term "内閣府令で定めるもの" en "derivative transactions specified by Cabinet Office Ordinance (item xii)" status "delegated"]
def «第十二号の内閣府令で定めるもの» (w : «第十条の事実») (t : Ref «取引») : Prop :=
  w.«第十二号の内閣府令で定めるものに該当する» t = true

instance (w : «第十条の事実») (t : Ref «取引») : Decidable («第十二号の内閣府令で定めるもの» w t) := by
  unfold «第十二号の内閣府令で定めるもの»; infer_instance

/-- 第二項第十二号に掲げる業務に該当する取引（第十四号括弧書の除外）: デリバティブ取引（有価証券関連デリバティブ
取引に該当するものを除く。）であつて内閣府令で定めるもの（第五号に掲げる業務に該当するものを除く。）である取引。 -/
@[provision "10/2/14", term "第十二号に掲げる業務に該当するもの" en "falls under the business listed in item 12"]
def «第十二号の取引» (w : «第十条の事実») (t : Ref «取引») : Prop :=
  «デリバティブ取引» (w.«金融商品取引法上の区分» t) ∧
  ¬ «有価証券関連デリバティブ取引» (w.«金融商品取引法上の区分» t) ∧
  «第十二号の内閣府令で定めるもの» w t ∧ ¬ «第五号に掲げる業務に該当する取引» w t

instance (w : «第十条の事実») (t : Ref «取引») : Decidable («第十二号の取引» w t) := by
  unfold «第十二号の取引»; infer_instance

/-- 第二項第十三号: デリバティブ取引（内閣府令で定めるものに限る。）（委任事項）。 -/
@[provision "10/2/13", term "内閣府令で定めるもの" en "derivative transactions specified by Cabinet Office Ordinance (item xiii)" status "delegated"]
def «第十三号の内閣府令で定めるもの» (w : «第十条の事実») (t : Ref «取引») : Prop :=
  w.«第十三号の内閣府令で定めるものに該当する» t = true

instance (w : «第十条の事実») (t : Ref «取引») : Decidable («第十三号の内閣府令で定めるもの» w t) := by
  unfold «第十三号の内閣府令で定めるもの»; infer_instance

/-- 第二項第十三号に掲げる業務に該当する取引（第十五号括弧書の除外）: その媒介、取次ぎ又は代理が第十三号の業務と
なる取引（デリバティブ取引（有価証券関連デリバティブ取引に該当するものを除き、内閣府令で定めるものに限る。））。 -/
@[provision "10/2/15", term "第十三号に掲げる業務に該当するもの" en "falls under the business listed in item 13"]
def «第十三号の取引» (w : «第十条の事実») (t : Ref «取引») : Prop :=
  «デリバティブ取引» (w.«金融商品取引法上の区分» t) ∧
  ¬ «有価証券関連デリバティブ取引» (w.«金融商品取引法上の区分» t) ∧
  «第十三号の内閣府令で定めるもの» w t

instance (w : «第十条の事実») (t : Ref «取引») : Decidable («第十三号の取引» w t) := by
  unfold «第十三号の取引»; infer_instance

/-- 第二項第十四号: 「金融等デリバティブ取引」とは、金利、通貨の価格、商品の価格、国際協力排出削減量の
価格その他の指標の数値の差に基づいて算出される金銭の授受を約する取引又はこれに類似する取引であつて
内閣府令で定めるものをいう（委任事項）。 -/
@[provision "10/2/14", term "金利、通貨の価格、商品の価格、国際協力排出削減量（地球温暖化対策の推進に関する法律（平成十年法律第百十七号）第二条第八項（定義）に規定する国際協力排出削減量その他これに類似するものをいう。次条第四号において同じ。）の価格その他の指標の数値としてあらかじめ当事者間で約定された数値と将来の一定の時期における現実の当該指標の数値の差に基づいて算出される金銭の授受を約する取引又はこれに類似する取引であつて内閣府令で定めるもの（次号において「金融等デリバティブ取引」という" en "transactions promising payment of money calculated on the difference between agreed and actual values of interest rates, currency prices, commodity prices, prices of international cooperative emission reductions or other indices, or similar transactions, specified by Cabinet Office Ordinance (\"financial and other derivative transactions\")"
    status "delegated"]
def «金融等デリバティブ取引» (w : «第十条の事実») (t : Ref «取引») : Prop :=
  w.«指標の差に基づく金銭の授受を約する取引として内閣府令で定めるものに該当する» t = true

instance (w : «第十条の事実») (t : Ref «取引») : Decidable («金融等デリバティブ取引» w t) := by
  unfold «金融等デリバティブ取引»; infer_instance

/-- 第二項第十四号: 銀行の経営の健全性を損なうおそれがないと認められる取引として内閣府令で定める
もの（委任事項）。 -/
@[provision "10/2/14", term "銀行の経営の健全性を損なうおそれがないと認められる取引として内閣府令で定めるもの"
    en "transactions specified by Cabinet Office Ordinance as not likely to impair the soundness of bank management"
    status "delegated"]
def «健全性を損なうおそれがない取引» (w : «第十条の事実») (t : Ref «取引») : Prop :=
  w.«健全性を損なうおそれがない取引として内閣府令で定めるものに該当する» t = true

instance (w : «第十条の事実») (t : Ref «取引») : Decidable («健全性を損なうおそれがない取引» w t) := by
  unfold «健全性を損なうおそれがない取引»; infer_instance

/-- 第二項第十五号括弧書: 除かれるものとして内閣府令で定めるもの（委任事項）。 -/
@[provision "10/2/15", term "内閣府令で定めるもの" en "intermediation excluded by Cabinet Office Ordinance (item xv)" status "delegated"]
def «第十五号の内閣府令で定める除外» (w : «第十条の事実») (u : Ref «業務») : Prop :=
  w.«除かれるものとして内閣府令で定めるものに該当する» u = true

instance (w : «第十条の事実») (u : Ref «業務») : Decidable («第十五号の内閣府令で定める除外» w u) := by
  unfold «第十五号の内閣府令で定める除外»; infer_instance

/-- 第二項第十六号括弧書: 有価証券関連店頭デリバティブ取引（当該取引に係る有価証券が第五号に規定する
証書をもつて表示される金銭債権に該当するもの及び短期社債等以外のものである場合には、差金の授受に
よつて決済されるものに限る。次号において同じ。）。 -/
@[provision "10/2/16", term "有価証券関連店頭デリバティブ取引（当該有価証券関連店頭デリバティブ取引に係る有価証券が第五号に規定する証書をもつて表示される金銭債権に該当するもの及び短期社債等以外のものである場合には、差金の授受によつて決済されるものに限る。次号において同じ。）" en "securities-related over-the-counter derivative transactions (limited, where the securities are other than the certificates in item 5 and short-term corporate bonds etc., to those settled by payment of the difference)"]
def «第十六号の有価証券関連店頭デリバティブ取引» (w : «第十条の事実») (t : Ref «取引») : Prop :=
  «有価証券関連店頭デリバティブ取引» (w.«金融商品取引法上の区分» t) ∧
  ((¬ «第五号に規定する証書をもつて表示される金銭債権» w (w.«取引に係る有価証券» t) ∧
      ¬ «短期社債等» w (w.«取引に係る有価証券» t)) → w.«差金の授受によつて決済される» t = true)

instance (w : «第十条の事実») (t : Ref «取引») : Decidable («第十六号の有価証券関連店頭デリバティブ取引» w t) := by
  unfold «第十六号の有価証券関連店頭デリバティブ取引»; infer_instance

/-! ## 第十八号 物件を使用させる契約 -/

/-- 第十八号イ: 中途解約不能に準ずるものとして内閣府令で定めるもの（委任事項）。 -/
@[provision "10/2/18/1", term "これに準ずるものとして内閣府令で定めるもの"
    en "contracts equivalent to non-cancellable ones specified by Cabinet Office Ordinance"
    status "delegated"]
def «解除不能に準ずる内閣府令で定めるもの» (w : «第十条の事実») (c : Ref «リース契約») : Prop :=
  w.«解除不能に準ずるものとして内閣府令で定めるものである» c = true

instance (w : «第十条の事実») (c : Ref «リース契約») : Decidable («解除不能に準ずる内閣府令で定めるもの» w c) := by
  unfold «解除不能に準ずる内閣府令で定めるもの»; infer_instance

/-- 第十八号イ: 使用期間の中途において契約の解除をすることができないものであること又はこれに
準ずるものとして内閣府令で定めるものであること。 -/
@[provision "10/2/18/1", term "契約の対象とする物件（以下この号において「リース物件」という。）を使用させる期間（以下この号において「使用期間」という。）の中途において契約の解除をすることができないものであること又はこれに準ずるものとして内閣府令で定めるものであること" en "the contract cannot be cancelled during the period of use, or is equivalent as specified by Cabinet Office Ordinance"]
def «第十八号イ_中途解約不能» (w : «第十条の事実») (c : Ref «リース契約») : Prop :=
  w.«使用期間の中途において契約の解除をすることができない» c = true ∨
  «解除不能に準ずる内閣府令で定めるもの» w c

instance (w : «第十条の事実») (c : Ref «リース契約») : Decidable («第十八号イ_中途解約不能» w c) := by
  unfold «第十八号イ_中途解約不能»; infer_instance

/-- 第十八号ロ: 付随費用として内閣府令で定める費用の額（委任事項）。 -/
@[provision "10/2/18/2", term "保険料その他当該リース物件を使用させるために必要となる付随費用として内閣府令で定める費用"
    en "insurance premiums and other incidental expenses specified by Cabinet Office Ordinance" status "delegated"]
def «内閣府令で定める付随費用» (w : «第十条の事実») (c : Ref «リース契約») : Nat :=
  w.«内閣府令で定める付随費用の額» c

/-- 第十八号ロ: リース物件の取得価額から使用期間満了時の見込譲渡対価の額を控除した額及び固定資産税
に相当する額、内閣府令で定める付随費用の合計額。 -/
@[provision "10/2/18/2", term "リース物件の取得価額から当該リース物件の使用期間の満了の時において譲渡するとした場合に見込まれるその譲渡対価の額に相当する金額を控除した額及び固定資産税に相当する額、保険料その他当該リース物件を使用させるために必要となる付随費用として内閣府令で定める費用の合計額" en "total of the acquisition cost less the expected transfer value at the end of the period of use, the amount equivalent to fixed asset tax, and incidental expenses"]
def «第十八号ロ_対価とすべき合計額» (w : «第十条の事実») (c : Ref «リース契約») : Nat :=
  (w.«リース物件の取得価額» c - w.«満了時に譲渡するとした場合に見込まれる譲渡対価の額» c) +
    w.«固定資産税に相当する額» c + «内閣府令で定める付随費用» w c

/-- 第十八号ロ: 使用期間において、ロの合計額を対価として受領することを内容とするものであること。 -/
@[provision "10/2/18/2", term "使用期間において、リース物件の取得価額から当該リース物件の使用期間の満了の時において譲渡するとした場合に見込まれるその譲渡対価の額に相当する金額を控除した額及び固定資産税に相当する額、保険料その他当該リース物件を使用させるために必要となる付随費用として内閣府令で定める費用の合計額を対価として受領することを内容とするものであること" en "the contract provides for receiving that total as consideration during the period of use"]
def «第十八号ロ_フルペイアウト» (w : «第十条の事実») (c : Ref «リース契約») : Prop :=
  w.«対価として受領する額» c = «第十八号ロ_対価とすべき合計額» w c

instance (w : «第十条の事実») (c : Ref «リース契約») : Decidable («第十八号ロ_フルペイアウト» w c) := by
  unfold «第十八号ロ_フルペイアウト»; infer_instance

/-- 第十八号ハ: 使用期間が満了した後、リース物件の所有権又は使用及び収益を目的とする権利が相手方に
移転する旨の定めがないこと。 -/
@[provision "10/2/18/3", term "使用期間が満了した後、リース物件の所有権又はリース物件の使用及び収益を目的とする権利が相手方に移転する旨の定めがないこと" en "there is no provision that ownership or the right to use and profit passes to the other party after the period of use"]
def «第十八号ハ_移転の定めがない» (w : «第十条の事実») (c : Ref «リース契約») : Prop :=
  w.«所有権又は使用収益権が相手方に移転する旨の定めがある» c = false

instance (w : «第十条の事実») (c : Ref «リース契約») : Decidable («第十八号ハ_移転の定めがない» w c) := by
  unfold «第十八号ハ_移転の定めがない»; infer_instance

/-- 第二項第十八号: 機械類その他の物件を使用させる契約であつて次に掲げる要件の全てを満たすもの。 -/
@[provision "10/2/18", term "機械類その他の物件を使用させる契約であつて次に掲げる要件の全てを満たすもの" en "contract for the use of machinery or other property that meets all of the following requirements"]
def «第十八号の契約» (w : «第十条の事実») (c : Ref «リース契約») : Prop :=
  «第十八号イ_中途解約不能» w c ∧ «第十八号ロ_フルペイアウト» w c ∧ «第十八号ハ_移転の定めがない» w c

instance (w : «第十条の事実») (c : Ref «リース契約») : Decidable («第十八号の契約» w c) := by
  unfold «第十八号の契約»; infer_instance

/-! ## 第二十号・第二十一号・柱書 -/

/-- 第二項第二十号: 当該銀行の営む銀行業の高度化又は当該銀行の利用者の利便の向上に資するもの。 -/
@[provision "10/2/20", term "当該銀行の営む銀行業の高度化又は当該銀行の利用者の利便の向上に資する" en "contributes to the advancement of the bank's banking business or the convenience of its users" status "open"]
def «銀行業の高度化又は利用者の利便の向上に資する» (w : «第十条の事実») (u : Ref «業務») : Prop :=
  w.«銀行業の高度化又は利用者の利便の向上に資する» u = true

instance (w : «第十条の事実») (u : Ref «業務») : Decidable («銀行業の高度化又は利用者の利便の向上に資する» w u) := by
  unfold «銀行業の高度化又は利用者の利便の向上に資する»; infer_instance

/-- 第二項第二十一号: 持続可能な社会の構築に資する業務として内閣府令で定めるもの（委任事項）。 -/
@[provision "10/2/21", term "持続可能な社会の構築に資する業務として内閣府令で定めるもの"
    en "business contributing to a sustainable society specified by Cabinet Office Ordinance"
    status "delegated"]
def «経営資源活用業務として内閣府令で定めるもの» (w : «第十条の事実») (u : Ref «業務») : Prop :=
  w.«経営資源活用業務として内閣府令で定めるものに該当する» u = true

instance (w : «第十条の事実») (u : Ref «業務») : Decidable («経営資源活用業務として内閣府令で定めるもの» w u) := by
  unfold «経営資源活用業務として内閣府令で定めるもの»; infer_instance

/-- 第二項柱書: 銀行業に付随する業務（不確定概念）。 -/
@[provision "10/2", term "銀行業に付随する業務" en "business incidental to banking business"
    status "open"]
def «銀行業に付随する業務» (w : «第十条の事実») (u : Ref «業務») : Prop :=
  w.«銀行業に付随する業務である» u = true

instance (w : «第十条の事実») (u : Ref «業務») : Decidable («銀行業に付随する業務» w u) := by
  unfold «銀行業に付随する業務»; infer_instance

/-! ## 第一項 -/

/-- 第一項第一号: 預金又は定期積金等の受入れ。 -/
@[provision "10/1/1", term "預金又は定期積金等の受入れ" en "acceptance of deposits or installment savings etc."]
def «第一項第一号の業務» (w : «第十条の事実») (u : Ref «業務») : Prop :=
  w.«業務の類型» u = .«預金又は定期積金等の受入れ» ∧
  («預金» w.«to銀行の事実».«to金銭の受入れの事実» (w.«業務に係る受け入れる金銭» u) ∨
    «定期積金等» w.«to銀行の事実».«to金銭の受入れの事実» (w.«業務に係る受け入れる金銭» u))

instance (w : «第十条の事実») (u : Ref «業務») : Decidable («第一項第一号の業務» w u) := by
  unfold «第一項第一号の業務»; infer_instance

/-- 第一項: 次に掲げる業務。 -/
@[provision "10/1", term "次に掲げる業務" en "the following business"]
def «第一項の業務» (w : «第十条の事実») (u : Ref «業務») : Prop :=
  «第一項第一号の業務» w u ∨ w.«業務の類型» u = .«資金の貸付け又は手形の割引» ∨ w.«業務の類型» u = .«為替取引»

instance (w : «第十条の事実») (u : Ref «業務») : Decidable («第一項の業務» w u) := by
  unfold «第一項の業務»; infer_instance

/-! ## 第二項 -/

/-- 第二項第二号: 有価証券（第五号の証書をもつて表示される金銭債権及び短期社債等を除く。）の売買
（有価証券関連デリバティブ取引に該当するものを除く。）又は有価証券関連デリバティブ取引（投資の目的を
もつてするもの又は書面取次ぎ行為に限る。）。 -/
@[provision "10/2/2", term "有価証券（第五号に規定する証書をもつて表示される金銭債権に該当するもの及び短期社債等を除く。第五号の二及び第六号において同じ。）の売買（有価証券関連デリバティブ取引に該当するものを除く。）又は有価証券関連デリバティブ取引（投資の目的をもつてするもの又は書面取次ぎ行為に限る。）" en "sale and purchase of securities or securities-related derivative transactions (limited as stated)"]
def «第二項第二号の業務» (w : «第十条の事実») (u : Ref «業務») : Prop :=
  w.«業務の類型» u = .«有価証券の売買等» ∧ «第二号の取引» w (w.«業務に係る取引» u)

instance (w : «第十条の事実») (u : Ref «業務») : Decidable («第二項第二号の業務» w u) := by
  unfold «第二項第二号の業務»; infer_instance

/-- 第二項第四号: 国債等の引受け（売出しの目的をもつてするものを除く。）又は当該引受けに係る国債等の
募集の取扱い。 -/
@[provision "10/2/4", term "国債、地方債若しくは政府保証債（以下この条において「国債等」という。）の引受け（売出しの目的をもつてするものを除く。）又は当該引受けに係る国債等の募集の取扱い" en "underwriting of national government bonds etc. (excluding for secondary distribution) or handling of public offerings of the underwritten bonds"]
def «第二項第四号の業務» (w : «第十条の事実») (u : Ref «業務») : Prop :=
  w.«業務の類型» u = .«債券の引受け等» ∧
  «国債等» w (w.«業務の対象» u) ∧
  ¬ (w.«引受け又は募集の取扱いの別» u = .«引受け» ∧ w.«売出しの目的をもつてする» u = true)

instance (w : «第十条の事実») (u : Ref «業務») : Decidable («第二項第四号の業務» w u) := by
  unfold «第二項第四号の業務»; infer_instance

/-- 第二項第五号・第六項: 金銭債権（内閣府令で定める証書をもつて表示されるものを含む。）の取得又は
譲渡。同号の証書をもつて表示される金銭債権のうち有価証券に該当するものについて金融商品取引法第二条
第八項第一号から第六号まで及び第八号から第十号までに掲げる行為を行う業務を含む（第六項）。 -/
@[provision "10/2/5", term "金銭債権（譲渡性預金証書その他の内閣府令で定める証書をもつて表示されるものを含む。）の取得又は譲渡" en "acquisition or transfer of monetary claims (including those represented by certificates specified by Cabinet Office Ordinance)"]
def «第二項第五号の業務» (w : «第十条の事実») (u : Ref «業務») : Prop :=
  w.«業務の類型» u = .«金銭債権の取得又は譲渡等» ∧
  ((«第五号の金銭債権» w (w.«業務の対象» u) ∧ w.«金銭債権等について行う行為» u = .«取得又は譲渡») ∨
    «第六項により含まれる業務» w u)

instance (w : «第十条の事実») (u : Ref «業務») : Decidable («第二項第五号の業務» w u) := by
  unfold «第二項第五号の業務»; infer_instance

/-- 第二項第五号の二: 特定社債等の引受け（売出しの目的をもつてするものを除く。）又は当該引受けに
係る特定社債等の募集の取扱い。 -/
@[provision "10/2/5_2", term "特定目的会社が発行する特定社債（特定短期社債を除き、資産流動化計画において当該特定社債の発行により得られる金銭をもつて金銭債権（民法（明治二十九年法律第八十九号）第三編第一章第七節第一款（指図証券）に規定する指図証券、同節第二款（記名式所持人払証券）に規定する記名式所持人払証券、同節第三款（その他の記名証券）に規定するその他の記名証券及び同節第四款（無記名証券）に規定する無記名証券に係る債権並びに電子記録債権法（平成十九年法律第百二号）第二条第一項（定義）に規定する電子記録債権を除く。以下この号において同じ。）又は金銭債権を信託する信託の受益権のみを取得するものに限る。以下この号において同じ。）その他特定社債に準ずる有価証券として内閣府令で定めるもの（以下この号において「特定社債等」という。）の引受け（売出しの目的をもつてするものを除く。）又は当該引受けに係る特定社債等の募集の取扱い" en "underwriting of specified bonds etc. (excluding for secondary distribution) or handling of public offerings of the underwritten specified bonds etc."]
def «第二項第五号の二の業務» (w : «第十条の事実») (u : Ref «業務») : Prop :=
  w.«業務の類型» u = .«債券の引受け等» ∧
  «特定社債等» w (w.«業務の対象» u) ∧
  ¬ (w.«引受け又は募集の取扱いの別» u = .«引受け» ∧ w.«売出しの目的をもつてする» u = true)

instance (w : «第十条の事実») (u : Ref «業務») : Decidable («第二項第五号の二の業務» w u) := by
  unfold «第二項第五号の二の業務»; infer_instance

/-- 第二項第五号の三・第六項: 短期社債等の取得又は譲渡。短期社債等について金融商品取引法第二条第八項
第一号から第六号まで及び第八号から第十号までに掲げる行為を行う業務を含む（第六項）。 -/
@[provision "10/2/5_3", term "短期社債等の取得又は譲渡" en "acquisition or transfer of short-term corporate bonds etc."]
def «第二項第五号の三の業務» (w : «第十条の事実») (u : Ref «業務») : Prop :=
  w.«業務の類型» u = .«短期社債等の取得又は譲渡等» ∧
  ((«短期社債等» w (w.«業務の対象» u) ∧ w.«金銭債権等について行う行為» u = .«取得又は譲渡») ∨
    «第六項により含まれる業務» w u)

instance (w : «第十条の事実») (u : Ref «業務») : Decidable («第二項第五号の三の業務» w u) := by
  unfold «第二項第五号の三の業務»; infer_instance

/-- 第二項第六号: 有価証券（第二号括弧書の除外による。）の私募の取扱い。 -/
@[provision "10/2/6", term "有価証券の私募の取扱い" en "handling of private placements of securities"]
def «第二項第六号の業務» (w : «第十条の事実») (u : Ref «業務») : Prop :=
  w.«業務の類型» u = .«私募の取扱い» ∧
  «有価証券の私募の取扱い» w u ∧ «第二号の有価証券» w (w.«業務の対象» u)

instance (w : «第十条の事実») (u : Ref «業務») : Decidable («第二項第六号の業務» w u) := by
  unfold «第二項第六号の業務»; infer_instance

/-- 第二項第八号の二: 外国銀行の業務の代理又は媒介（内閣府令で定めるものに限る。）。 -/
@[provision "10/2/8_2", term "外国銀行の業務の代理又は媒介（銀行の子会社である外国銀行の業務の代理又は媒介を当該銀行が行う場合における当該代理又は媒介その他の内閣府令で定めるものに限る。）" en "agency or intermediation for the business of foreign banks (limited to those specified by Cabinet Office Ordinance)"]
def «第二項第八号の二の業務» (w : «第十条の事実») (u : Ref «業務») : Prop :=
  w.«業務の類型» u = .«業務の代理又は媒介» ∧
  «外国銀行» w (w.«代理又は媒介に係る業務を営む者» u) ∧ «第八号の二の内閣府令で定める代理又は媒介» w u

instance (w : «第十条の事実») (u : Ref «業務») : Decidable («第二項第八号の二の業務» w u) := by
  unfold «第二項第八号の二の業務»; infer_instance

/-- 第二項第八号: 銀行その他金融業を行う者（外国銀行を除く。）の業務（次号に掲げる業務に該当する
ものを除く。）の代理又は媒介（内閣府令で定めるものに限る。）。 -/
@[provision "10/2/8", term "銀行その他金融業を行う者（外国の法令に準拠して外国において銀行業を営む者（第四条第五項に規定する銀行等を除く。以下「外国銀行」という。）を除く。）の業務（次号に掲げる業務に該当するものを除く。）の代理又は媒介（内閣府令で定めるものに限る。）" en "agency or intermediation for the business of banks and other persons engaged in financial business (excluding foreign banks) (limited to those specified by Cabinet Office Ordinance)"]
def «第二項第八号の業務» (w : «第十条の事実») (u : Ref «業務») : Prop :=
  w.«業務の類型» u = .«業務の代理又は媒介» ∧
  «金融業を行う者（外国銀行を除く。）» w (w.«代理又は媒介に係る業務を営む者» u) ∧
  ¬ «第二項第八号の二の業務» w u ∧
  «第八号の内閣府令で定める代理又は媒介» w u

instance (w : «第十条の事実») (u : Ref «業務») : Decidable («第二項第八号の業務» w u) := by
  unfold «第二項第八号の業務»; infer_instance

/-- 第二項第十号の二: 振替業。 -/
@[provision "10/2/10_2", term "振替業" en "book-entry transfer business"]
def «第二項第十号の二の業務» (w : «第十条の事実») (u : Ref «業務») : Prop :=
  w.«業務の類型» u = .«振替業» ∧ «振替業» w u

instance (w : «第十条の事実») (u : Ref «業務») : Decidable («第二項第十号の二の業務» w u) := by
  unfold «第二項第十号の二の業務»; infer_instance

/-- 第二項第十二号: デリバティブ取引（有価証券関連デリバティブ取引に該当するものを除く。）であつて
内閣府令で定めるもの（第五号に掲げる業務に該当するものを除く。）。 -/
@[provision "10/2/12", term "デリバティブ取引（有価証券関連デリバティブ取引に該当するものを除く。次号において同じ。）であつて内閣府令で定めるもの（第五号に掲げる業務に該当するものを除く。）" en "derivative transactions (excluding securities-related ones) specified by Cabinet Office Ordinance (excluding those under item 5)"]
def «第二項第十二号の業務» (w : «第十条の事実») (u : Ref «業務») : Prop :=
  w.«業務の類型» u = .«デリバティブ取引» ∧ «第十二号の取引» w (w.«業務に係る取引» u)

instance (w : «第十条の事実») (u : Ref «業務») : Decidable («第二項第十二号の業務» w u) := by
  unfold «第二項第十二号の業務»; infer_instance

/-- 第二項第十三号: デリバティブ取引（有価証券関連デリバティブ取引に該当するものを除き、内閣府令で
定めるものに限る。）の媒介、取次ぎ又は代理。 -/
@[provision "10/2/13", term "デリバティブ取引（内閣府令で定めるものに限る。）の媒介、取次ぎ又は代理" en "intermediation, brokerage or agency for derivative transactions (limited to those specified by Cabinet Office Ordinance)"]
def «第二項第十三号の業務» (w : «第十条の事実») (u : Ref «業務») : Prop :=
  w.«業務の類型» u = .«デリバティブ取引の媒介等» ∧ «第十三号の取引» w (w.«業務に係る取引» u)

instance (w : «第十条の事実») (u : Ref «業務») : Decidable («第二項第十三号の業務» w u) := by
  unfold «第二項第十三号の業務»; infer_instance

/-- 第二項第十四号: 金融等デリバティブ取引のうち銀行の経営の健全性を損なうおそれがないと認められる
取引として内閣府令で定めるもの（第五号及び第十二号に掲げる業務に該当するものを除く。）。 -/
@[provision "10/2/14", term "金利、通貨の価格、商品の価格、国際協力排出削減量（地球温暖化対策の推進に関する法律（平成十年法律第百十七号）第二条第八項（定義）に規定する国際協力排出削減量その他これに類似するものをいう。次条第四号において同じ。）の価格その他の指標の数値としてあらかじめ当事者間で約定された数値と将来の一定の時期における現実の当該指標の数値の差に基づいて算出される金銭の授受を約する取引又はこれに類似する取引であつて内閣府令で定めるもの（次号において「金融等デリバティブ取引」という。）のうち銀行の経営の健全性を損なうおそれがないと認められる取引として内閣府令で定めるもの（第五号及び第十二号に掲げる業務に該当するものを除く。）" en "financial and other derivative transactions specified by Cabinet Office Ordinance as not likely to impair the soundness of bank management (excluding those under items 5 and 12)"]
def «第二項第十四号の業務» (w : «第十条の事実») (u : Ref «業務») : Prop :=
  w.«業務の類型» u = .«金融等デリバティブ取引» ∧
  «金融等デリバティブ取引» w (w.«業務に係る取引» u) ∧
  «健全性を損なうおそれがない取引» w (w.«業務に係る取引» u) ∧
  ¬ «第五号に掲げる業務に該当する取引» w (w.«業務に係る取引» u) ∧
  ¬ «第十二号の取引» w (w.«業務に係る取引» u)

instance (w : «第十条の事実») (u : Ref «業務») : Decidable («第二項第十四号の業務» w u) := by
  unfold «第二項第十四号の業務»; infer_instance

/-- 第二項第十五号: 金融等デリバティブ取引の媒介、取次ぎ又は代理（第十三号に掲げる業務に該当する
もの及び内閣府令で定めるものを除く。）。 -/
@[provision "10/2/15", term "金融等デリバティブ取引の媒介、取次ぎ又は代理（第十三号に掲げる業務に該当するもの及び内閣府令で定めるものを除く。）" en "intermediation, brokerage or agency for financial and other derivative transactions (excluding those under item 13 and those specified by Cabinet Office Ordinance)"]
def «第二項第十五号の業務» (w : «第十条の事実») (u : Ref «業務») : Prop :=
  w.«業務の類型» u = .«金融等デリバティブ取引の媒介等» ∧
  «金融等デリバティブ取引» w (w.«業務に係る取引» u) ∧
  ¬ «第十三号の取引» w (w.«業務に係る取引» u) ∧
  ¬ «第十五号の内閣府令で定める除外» w u

instance (w : «第十条の事実») (u : Ref «業務») : Decidable («第二項第十五号の業務» w u) := by
  unfold «第二項第十五号の業務»; infer_instance

/-- 第二項第十六号: 有価証券関連店頭デリバティブ取引（差金決済の限定による。）（第二号に掲げる業務に
該当するものを除く。）。 -/
@[provision "10/2/16", term "有価証券関連店頭デリバティブ取引（当該有価証券関連店頭デリバティブ取引に係る有価証券が第五号に規定する証書をもつて表示される金銭債権に該当するもの及び短期社債等以外のものである場合には、差金の授受によつて決済されるものに限る。次号において同じ。）（第二号に掲げる業務に該当するものを除く。）" en "securities-related over-the-counter derivative transactions (limited as stated; excluding those under item 2)"]
def «第二項第十六号の業務» (w : «第十条の事実») (u : Ref «業務») : Prop :=
  w.«業務の類型» u = .«有価証券関連店頭デリバティブ取引» ∧
  «第十六号の有価証券関連店頭デリバティブ取引» w (w.«業務に係る取引» u) ∧
  ¬ «第二号の取引» w (w.«業務に係る取引» u)

instance (w : «第十条の事実») (u : Ref «業務») : Decidable («第二項第十六号の業務» w u) := by
  unfold «第二項第十六号の業務»; infer_instance

/-- 第二項第十七号: 有価証券関連店頭デリバティブ取引（前号括弧書の限定による。）の媒介、取次ぎ又は
代理。 -/
@[provision "10/2/17", term "有価証券関連店頭デリバティブ取引の媒介、取次ぎ又は代理" en "intermediation, brokerage or agency for securities-related over-the-counter derivative transactions"]
def «第二項第十七号の業務» (w : «第十条の事実») (u : Ref «業務») : Prop :=
  w.«業務の類型» u = .«有価証券関連店頭デリバティブ取引の媒介等» ∧
  «第十六号の有価証券関連店頭デリバティブ取引» w (w.«業務に係る取引» u)

instance (w : «第十条の事実») (u : Ref «業務») : Decidable («第二項第十七号の業務» w u) := by
  unfold «第二項第十七号の業務»; infer_instance

/-- 第二項第十八号: 機械類その他の物件を使用させる契約であつてイからハまでの要件の全てを満たすものに
基づき、当該物件を使用させる業務。 -/
@[provision "10/2/18", term "機械類その他の物件を使用させる契約であつて次に掲げる要件の全てを満たすものに基づき、当該物件を使用させる業務" en "business of letting machinery or other property be used under a contract meeting all of (a) to (c)"]
def «第二項第十八号の業務» (w : «第十条の事実») (u : Ref «業務») : Prop :=
  w.«業務の類型» u = .«物件を使用させる業務» ∧ «第十八号の契約» w (w.«業務に係る契約» u)

instance (w : «第十条の事実») (u : Ref «業務») : Decidable («第二項第十八号の業務» w u) := by
  unfold «第二項第十八号の業務»; infer_instance

/-- 第二項第十九号: 前号に掲げる業務の代理又は媒介。 -/
@[provision "10/2/19", term "前号に掲げる業務の代理又は媒介" en "agency or intermediation for the business listed in the preceding item"]
def «第二項第十九号の業務» (w : «第十条の事実») (u : Ref «業務») : Prop :=
  w.«業務の類型» u = .«物件を使用させる業務の代理又は媒介» ∧ «第十八号の契約» w (w.«業務に係る契約» u)

instance (w : «第十条の事実») (u : Ref «業務») : Decidable («第二項第十九号の業務» w u) := by
  unfold «第二項第十九号の業務»; infer_instance

/-- 第二項第二十号: 顧客から取得した当該顧客に関する情報を当該顧客の同意を得て第三者に提供する業務
その他当該銀行の保有する情報を第三者に提供する業務であつて、銀行業の高度化又は利用者の利便の向上に
資するもの。 -/
@[provision "10/2/20", term "顧客から取得した当該顧客に関する情報を当該顧客の同意を得て第三者に提供する業務その他当該銀行の保有する情報を第三者に提供する業務であつて、当該銀行の営む銀行業の高度化又は当該銀行の利用者の利便の向上に資するもの" en "business of providing information to third parties that contributes to the advancement of the bank's banking business or the convenience of its users"]
def «第二項第二十号の業務» (w : «第十条の事実») (u : Ref «業務») : Prop :=
  w.«業務の類型» u = .«情報を第三者に提供する業務» ∧ «銀行業の高度化又は利用者の利便の向上に資する» w u

instance (w : «第十条の事実») (u : Ref «業務») : Decidable («第二項第二十号の業務» w u) := by
  unfold «第二項第二十号の業務»; infer_instance

/-- 第二項第二十一号: 経営資源を主として活用して営む業務であつて、持続可能な社会の構築に資する業務と
して内閣府令で定めるもの。 -/
@[provision "10/2/21", term "当該銀行の保有する人材、情報通信技術、設備その他の当該銀行の営む銀行業に係る経営資源を主として活用して営む業務であつて、地域の活性化、産業の生産性の向上その他の持続可能な社会の構築に資する業務として内閣府令で定めるもの" en "business carried on mainly by utilizing the bank's management resources and specified by Cabinet Office Ordinance as contributing to a sustainable society"]
def «第二項第二十一号の業務» (w : «第十条の事実») (u : Ref «業務») : Prop :=
  w.«業務の類型» u = .«経営資源を活用して営む業務» ∧ «経営資源活用業務として内閣府令で定めるもの» w u

instance (w : «第十条の事実») (u : Ref «業務») : Decidable («第二項第二十一号の業務» w u) := by
  unfold «第二項第二十一号の業務»; infer_instance

/-- 第二項: 次に掲げる業務その他の銀行業に付随する業務。 -/
@[provision "10/2", term "次に掲げる業務その他の銀行業に付随する業務" en "the following business and other business incidental to banking business"]
def «第二項の業務» (w : «第十条の事実») (u : Ref «業務») : Prop :=
  w.«業務の類型» u = .«債務の保証又は手形の引受け» ∨ «第二項第二号の業務» w u ∨
  w.«業務の類型» u = .«有価証券の貸付け» ∨
  «第二項第四号の業務» w u ∨ «第二項第五号の業務» w u ∨ «第二項第五号の二の業務» w u ∨
  «第二項第五号の三の業務» w u ∨ «第二項第六号の業務» w u ∨
  w.«業務の類型» u = .«債券の募集又は管理の受託» ∨
  «第二項第八号の業務» w u ∨ «第二項第八号の二の業務» w u ∨
  w.«業務の類型» u = .«金銭に係る事務の取扱い» ∨ w.«業務の類型» u = .«保護預り» ∨
  «第二項第十号の二の業務» w u ∨ w.«業務の類型» u = .«両替» ∨
  «第二項第十二号の業務» w u ∨ «第二項第十三号の業務» w u ∨ «第二項第十四号の業務» w u ∨
  «第二項第十五号の業務» w u ∨ «第二項第十六号の業務» w u ∨ «第二項第十七号の業務» w u ∨
  «第二項第十八号の業務» w u ∨ «第二項第十九号の業務» w u ∨ «第二項第二十号の業務» w u ∨
  «第二項第二十一号の業務» w u ∨
  (w.«業務の類型» u = .«その他の業務» ∧ «銀行業に付随する業務» w u)

instance (w : «第十条の事実») (u : Ref «業務») : Decidable («第二項の業務» w u) := by
  unfold «第二項の業務»; infer_instance

/-- 第一項: 銀行は、第一項各号に掲げる業務 u を営むことができる。 -/
@[provision "10/1", term "銀行は、次に掲げる業務を営むことができる" en "a bank may carry on the following business"]
def «第一項により営むことができる» (w : «第十条の事実») («当該銀行» : Ref «民法».«人») (u : Ref «業務») : Prop :=
  «銀行» w.«to銀行の事実» «当該銀行» ∧ «第一項の業務» w u

instance (w : «第十条の事実») (b : Ref «民法».«人») (u : Ref «業務») :
    Decidable («第一項により営むことができる» w b u) := by
  unfold «第一項により営むことができる»; infer_instance

/-- 第二項: 銀行は、前項各号に掲げる業務のほか、第二項各号に掲げる業務その他の銀行業に付随する業務 u を
営むことができる。 -/
@[provision "10/2", term "銀行は、前項各号に掲げる業務のほか、次に掲げる業務その他の銀行業に付随する業務を営むことができる" en "in addition to the business in the preceding paragraph, a bank may carry on the following business and other business incidental to banking business"]
def «第二項により営むことができる» (w : «第十条の事実») («当該銀行» : Ref «民法».«人») (u : Ref «業務») : Prop :=
  «銀行» w.«to銀行の事実» «当該銀行» ∧ «第二項の業務» w u

instance (w : «第十条の事実») (b : Ref «民法».«人») (u : Ref «業務») :
    Decidable («第二項により営むことができる» w b u) := by
  unfold «第二項により営むことができる»; infer_instance

end «銀行法»
