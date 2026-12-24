import Horei
import Law.L129AC0000000089.Persons
import Law.L132AC0000000048.Offices
import Law.L323AC0000000120.Organs
import Law.L356AC0000000059.Art2
import Law.L356AC0000000059.Art10
import Law.L356AC0000000059.Art12
import Law.L356AC0000000059.Art16_2
import Law.L357M50000040010.Art12
import Law.L357M50000040010.Art13_3
import Law.L416AC0000000075.Bankruptcy
import Law.L356AC0000000059.Art21

/-! # 銀行法施行規則 第十三条の五（金銭債権等と預金等との誤認防止）

第一項（金銭債権・有価証券・保険契約を取り扱う場合の誤認防止の説明の義務）、第二項（説明すべき事項）、
第三項（営業所における掲示の義務）、第四項（元本の補塡の契約をしていない信託契約に係る掲示と説明の義務）、
第五項（掲示の内容のウェブサイトへの掲載の義務）を符号化する。

* 本条は法第十二条の二第二項の「その業務に係る重要な事項の顧客への説明」等の措置の一つを定めるもので、
  同項の委任事項全体（Art12_2 の `«第十二条の二第二項の重要な事項の顧客への説明»`）の一部にとどまるため
  `defines` 属性は置かない。義務を負う銀行は法第二条第一項の `«銀行»` で判断する。
* 第一項第一号の「法第十条第二項第五号に規定する金銭債権」は、金銭債権（法第十条の `«金銭債権である»`）と、
  第十二条（法第十条第二項第五号の内閣府令で定める証書）の証書をもつて表示される金銭債権とする。
  「譲渡性預金」は第十二条第一号の定義（「第十三条の五第一項第一号において同じ。」）による。
* 第一項第二号の「金融商品取引法第三十三条第二項第一号から第四号までに掲げる有価証券」は、同項第四号が
  「前三号に掲げる有価証券以外の有価証券」であるため有価証券のすべてに当たる（e-Gov の同法の本文による。）。
  有価証券であるかは法第十条の `«有価証券»` による。「国債証券等」は第十三条の三第一項第五号ホの定義
  （金融商品取引法第二条第一項第一号・第二号の有価証券と、同項第三号・第五号の有価証券で政府が元本の償還及び
  利息の支払について保証しているもの）であり、法第十条の債券の別（`«債券としての別»`。国債、地方債、社債その他
  の債券（政府の保証の有無を伴う。））を同条の区分に移して `«第十三条の三_国債証券等»` で判断する。
* 第一項第三号の「保険業」（保険業法第二条第一項）は未符号化であり、法第十六条の二の人の事実
  `«保険業を営む»`（同じ保険業法第二条第一項の保険業）を読む PLACEHOLDER とする。
* 第二項括弧書の「当該銀行が発行する社債」は、法第十条の債券の別が社債その他の債券で、発行者（法第十条の
  `«発行者»`）が当該銀行であるもの、「法第十条第三項第一号に掲げる短期社債」は同条の短期社債等の別（`«振替法の短期社債»`）
  （短期社債等の別）で判断する。
* 第四項の「法第十条第二項第八号又は法第十二条の規定に基づき」は、信託契約の締結等に係る銀行の業務（法第二条
  第二十五項の実体 `«業務»`）について、法第十条の `«第二項第八号の業務»` と法第十二条の
  `«担保付社債信託法その他の法律により営む業務»` で判断する。
  「信託業法施行規則第七十八条各号に掲げる場合」は同規則が未符号化であり、一つの入力を読む PLACEHOLDER とする。
* 「適切な方法」「適切に掲示」「参考となると認められる事項」は判断を要する（`status "open"`）。
* 義務にはいずれも期限の定めがないので `.continuing` とする。

関係による符号化（`Horei.Relation`）:
* 銀行は人（`Ref «民法».«人»`）であり、規定はこれを `«銀行»` として受け取る。参照符号化の `«第十三条の五_銀行の業務の
  状況»`（業務を営む者の `«主体»` の記録と取扱い・営業所の一覧）は廃した。
* 取り扱う商品は列挙 `«第十三条の五_商品»` であり、有価証券又は金銭債権（法第十条の実体 `«有価証券又は金銭債権»`）
  又は保険契約（その保険者を伴う。）を指す。その商品の性質（金銭債権であるか、証書の種類、有価証券で
  あるか、債券の別、発行者）は法第十条・第十二条のその実体の事実で問い、本条の事実は国内で発行されたかだけである。
  保険契約の保険者は人であり（保険契約の構成子の引数）、保険業を営むかはその人の事実である。第四項の説明の相手方
  （顧客）は本文に名がないので、説明義務は特定の者に対して負うものとしない（`owedTo := .none`）。参照符号化の性質ごとの列挙と記録は廃した。
* 一の商品の取扱いは実体（`«第十三条の五_商品の取扱い»`）であり、取り扱う商品、顧客（人）、説明の事実はその取扱いの
  事実、銀行が行う取扱いは銀行の事実である。第一項の義務は銀行が顧客に対して負う。
* 営業所は商法の `«商法».«営業所»`（銀行が置く営業所は `«置く営業所»`）であり、掲示とウェブサイトへの掲載、その営業所
  において取り扱う商品と行う信託契約の締結等は営業所の事実である。一の信託契約の締結又はその代理若しくは媒介は実体
  （`«第十三条の五_信託契約の締結等»`）であり、根拠となる業務、元本の補塡の契約、金銭信託、顧客、説明はその事実である。
  第四項後段の説明の義務は銀行が顧客に対して負い、第三項・第四項前段・第五項の義務は特定の者に対して負わない。
* 参照符号化の義務は期限（`Option Deadline`）だけを返していた。
-/


open Horei «銀行法»

namespace «銀行法施行規則»

instrument "357M50000040010" "357M50000040010_20260930_508M60000002086" "府省令" "銀行法施行規則"

/-! ## 実体と事実 -/

/-- 第一項・第二項: 銀行が顧客に対して一の商品を取り扱う一の取扱い。 -/
@[provision "13_5/1", term "次に掲げる商品を取り扱う場合" en "case of handling the products listed below", entity]
structure «第十三条の五_商品の取扱い» where
  deriving Repr, DecidableEq

/-- 第四項: 銀行が営業所において行う一の信託契約の締結又はその代理若しくは媒介。 -/
@[provision "13_5/4", term "信託契約の締結又はその代理若しくは媒介" context "元本の補塡の契約をしていない信託契約の締結又はその代理若しくは媒介を行う場合には" en "conclusion of a trust contract or agency or intermediation therefor", entity]
structure «第十三条の五_信託契約の締結等» where
  deriving Repr, DecidableEq

/-- 第一項: 銀行が取り扱う一の商品（有価証券若しくは金銭債権又は保険契約）。 -/
@[provision "13_5/1", term "商品" context "次に掲げる商品を取り扱う" en "product"]
inductive «第十三条の五_商品» where
  /-- 有価証券又は金銭債権（法第十条の実体）。 -/
  | «有価証券又は金銭債権» («第十三条の五_取り扱う有価証券又は金銭債権» : Ref «有価証券又は金銭債権»)
  /-- 保険契約（その保険者を伴う。）。 -/
  | «保険契約» («保険者» : Ref «民法».«人»)
  deriving Repr, DecidableEq
attribute [provision "13_5/1/1", term "金銭債権" en "monetary claim (or security)"] «銀行法施行規則».«第十三条の五_商品».«有価証券又は金銭債権»
attribute [provision "13_5/1/3", term "保険契約" en "insurance contract"] «銀行法施行規則».«第十三条の五_商品».«保険契約»

/-- 第二項各号: 説明する事項（第一号〜第五号）。 -/
@[provision "13_5/2", term "事項" context "次に掲げる事項（当該銀行" en "matters"]
inductive «第十三条の五_説明事項» where
  /-- 第一号: 預金等ではないこと。 -/
  | «預金等ではないこと»
  /-- 第二号: 預金保険法第五十三条に規定する保険金の支払の対象とはならないこと。 -/
  | «保険金の支払の対象とはならないこと»
  /-- 第三号: 元本の返済が保証されていないこと。 -/
  | «元本の返済が保証されていないこと»
  /-- 第四号: 契約の主体。 -/
  | «契約の主体»
  /-- 第五号: その他預金等との誤認防止に関し参考となると認められる事項（判断を要する。）。 -/
  | «その他預金等との誤認防止に関し参考となると認められる事項»
  deriving Repr, DecidableEq
attribute [provision "13_5/2/1", term "預金等ではないこと" en "that it is not a deposit, etc."] «銀行法施行規則».«第十三条の五_説明事項».«預金等ではないこと»
attribute [provision "13_5/2/2", term "預金保険法第五十三条に規定する保険金の支払の対象とはならないこと" en "that it is not covered by insurance payments under Article 53 of the Deposit Insurance Act"] «銀行法施行規則».«第十三条の五_説明事項».«保険金の支払の対象とはならないこと»
attribute [provision "13_5/2/3", term "元本の返済が保証されていないこと" en "that repayment of principal is not guaranteed"] «銀行法施行規則».«第十三条の五_説明事項».«元本の返済が保証されていないこと»
attribute [provision "13_5/2/4", term "契約の主体" en "the party to the contract"] «銀行法施行規則».«第十三条の五_説明事項».«契約の主体»
attribute [provision "13_5/2/5", term "その他預金等との誤認防止に関し参考となると認められる事項" en "other matters found useful for preventing confusion with deposits" status "open"] «銀行法施行規則».«第十三条の五_説明事項».«その他預金等との誤認防止に関し参考となると認められる事項»

/-- 第十三条の五の判断に必要な、銀行が取り扱う商品とその取扱い、営業所における掲示、信託契約の締結等に関する事実
（人ごと、商品ごと、取扱いごと、営業所ごと、信託契約の締結等ごと）。商品の性質は法第十条・第十二条（施行規則）の
事実、業務の根拠は法第十二条の事実、保険業を営むかは法第十六条の二の事実、営業所は商法の事実による。 -/
@[provision "13_5", situation]
structure «第十三条の五の事実» extends «第十二条の事実», «第十二条の他業禁止の事実», «第十六条の二の事実»,
    «破産法».«破産法第五条第一項の営業所の事実», «銀行法».«第二十一条第一項の営業所の事実» where
  /-- 第一項第一号括弧書: その証書が国内で発行されたものであるか。 -/
  «第十三条の五_国内で発行された» : Ref «有価証券又は金銭債権» → Bool
  /-- 第一項: その銀行が行う商品の取扱い（すべて）。 -/
  «第十三条の五_銀行が行う商品の取扱い» : Ref «民法».«人» → List (Ref «第十三条の五_商品の取扱い»)
  /-- 第一項: その取扱いにおいて取り扱う商品。 -/
  «第十三条の五_取り扱う商品» : Ref «第十三条の五_商品の取扱い» → «第十三条の五_商品»
  /-- 第一項: その取扱いの顧客。 -/
  «第十三条の五_取扱いの顧客» : Ref «第十三条の五_商品の取扱い» → Ref «民法».«人»
  /-- 第一項: 業務の方法に応じ、顧客の知識、経験、財産の状況及び取引を行う目的を踏まえ、顧客に対し、書面の交付
  その他の適切な方法により、預金等との誤認を防止するための説明を行つたか（判断を要する。）。 -/
  «第十三条の五_適切な方法により預金等との誤認を防止するための説明を行つた» :
    Ref «第十三条の五_商品の取扱い» → Bool
  /-- 第二項第一号〜第四号: その取扱いにおいて説明した事項。 -/
  «第十三条の五_商品について説明した事項» : Ref «第十三条の五_商品の取扱い» → List «第十三条の五_説明事項»
  /-- 第三項: その営業所において取り扱う商品。 -/
  «第十三条の五_営業所において取り扱う商品» : Ref «商法».«営業所» → List «第十三条の五_商品»
  /-- 第三項: その営業所内において顧客の目につきやすい場所に掲示している事項。 -/
  «第十三条の五_営業所内に掲示している事項» : Ref «商法».«営業所» → List «第十三条の五_説明事項»
  /-- 第三項: その掲示が顧客の目につきやすい場所における適切な掲示であるか（判断を要する。）。 -/
  «第十三条の五_説明事項を顧客の目につきやすい場所に適切に掲示している» : Ref «商法».«営業所» → Bool
  /-- 第四項: その営業所において行う信託契約の締結又はその代理若しくは媒介（すべて）。 -/
  «第十三条の五_営業所において行う信託契約の締結等» :
    Ref «商法».«営業所» → List (Ref «第十三条の五_信託契約の締結等»)
  /-- 第四項: その信託契約の締結等を行う根拠となる銀行の業務。 -/
  «第十三条の五_信託契約の締結等に係る業務» : Ref «第十三条の五_信託契約の締結等» → Ref «業務»
  /-- 第四項: 元本の補塡の契約をしていない信託契約であるか。 -/
  «第十三条の五_元本の補塡の契約をしていない» : Ref «第十三条の五_信託契約の締結等» → Bool
  /-- 第四項: 金銭信託に係る信託契約であるか。 -/
  «第十三条の五_金銭信託に係る» : Ref «第十三条の五_信託契約の締結等» → Bool
  /-- 第四項括弧書: 信託業法施行規則（平成十六年内閣府令第百七号）第七十八条各号（適格機関投資家等である顧客、
  同一内容の金銭の信託契約の締結の代理又は媒介をしたことがある顧客の意思の表明、所属信託会社による説明、兼営法
  第六条の特約付き金銭信託、特定信託受益権と資金移動業関係業者）に掲げる場合に当たるか（同規則は未符号化）。 -/
  «第十三条の五_信託業法施行規則第七十八条各号に掲げる場合に当たる» : Ref «第十三条の五_信託契約の締結等» → Bool
  /-- 第四項: 第二項第一号〜第四号のうち説明した事項。 -/
  «第十三条の五_信託契約について説明した事項» : Ref «第十三条の五_信託契約の締結等» → List «第十三条の五_説明事項»
  /-- 第四項: 元本の補塡の契約をしていないことをその営業所内において顧客の目につきやすい場所に適切に掲示しているか
  （判断を要する。）。 -/
  «第十三条の五_元本の補塡の契約をしていないことを適切に掲示している» : Ref «商法».«営業所» → Bool
  /-- 第五項: その営業所における掲示の内容を当該銀行のウェブサイトに掲載する方法により公衆の閲覧に供しているか。 -/
  «第十三条の五_掲示の内容をウェブサイトに掲載して公衆の閲覧に供している» : Ref «商法».«営業所» → Bool
attribute [provision "13_5/1/1", term "国内で発行された" en "issued in Japan"] «銀行法施行規則».«第十三条の五の事実».«第十三条の五_国内で発行された»
attribute [provision "13_5/1", term "銀行は、次に掲げる商品を取り扱う" en "handlings of products by the bank"] «銀行法施行規則».«第十三条の五の事実».«第十三条の五_銀行が行う商品の取扱い»
attribute [provision "13_5/1", term "次に掲げる商品を取り扱う" en "product handled"] «銀行法施行規則».«第十三条の五の事実».«第十三条の五_取り扱う商品»
attribute [provision "13_5/1", term "顧客" context "顧客に対し、書面の交付" en "customer"] «銀行法施行規則».«第十三条の五の事実».«第十三条の五_取扱いの顧客»
attribute [provision "13_5/1", term "書面の交付その他の適切な方法により、預金等との誤認を防止するための説明を行" en "gives an explanation to prevent confusion with deposits by delivering a document or other appropriate means"] «銀行法施行規則».«第十三条の五の事実».«第十三条の五_適切な方法により預金等との誤認を防止するための説明を行つた»
attribute [provision "13_5/2", term "説明する" en "matters explained"] «銀行法施行規則».«第十三条の五の事実».«第十三条の五_商品について説明した事項»
attribute [provision "13_5/3", term "その営業所において、第一項に掲げる商品を取り扱う" en "products handled at the business office"] «銀行法施行規則».«第十三条の五の事実».«第十三条の五_営業所において取り扱う商品»
attribute [provision "13_5/3", term "前項第一号から第三号までに掲げる事項を当該営業所内において顧客の目につきやすい場所に適切に掲示" en "matters posted at a place in the business office easily visible to customers"] «銀行法施行規則».«第十三条の五の事実».«第十三条の五_営業所内に掲示している事項»
attribute [provision "13_5/3", term "当該営業所内において顧客の目につきやすい場所に適切に掲示" en "posts appropriately at a place in the business office easily visible to customers"] «銀行法施行規則».«第十三条の五の事実».«第十三条の五_説明事項を顧客の目につきやすい場所に適切に掲示している»
attribute [provision "13_5/4", term "信託契約の締結又はその代理若しくは媒介" context "元本の補塡の契約をしていない信託契約の締結又はその代理若しくは媒介を行う場合には" en "conclusion of trust contracts or agency or intermediation therefor"] «銀行法施行規則».«第十三条の五の事実».«第十三条の五_営業所において行う信託契約の締結等»
attribute [provision "13_5/4", term "法第十条第二項第八号又は法第十二条の規定に基づき" en "business under Article 10(2)(viii) or Article 12 of the Act on which it is based"] «銀行法施行規則».«第十三条の五の事実».«第十三条の五_信託契約の締結等に係る業務»
attribute [provision "13_5/4", term "元本の補塡の契約をしていない" context "規定に基づき元本の補塡の契約をしていない信託契約" en "has no contract for compensation of principal"] «銀行法施行規則».«第十三条の五の事実».«第十三条の五_元本の補塡の契約をしていない»
attribute [provision "13_5/4", term "金銭信託に係る" en "relates to a money trust"] «銀行法施行規則».«第十三条の五の事実».«第十三条の五_金銭信託に係る»
attribute [provision "13_5/4", term "信託業法施行規則（平成十六年内閣府令第百七号）第七十八条各号に掲げる場合" en "falls under a case listed in Article 78 of the Ordinance for Enforcement of the Trust Business Act"] «銀行法施行規則».«第十三条の五の事実».«第十三条の五_信託業法施行規則第七十八条各号に掲げる場合に当たる»
attribute [provision "13_5/4", term "第二項各号に掲げる事項を説明" en "matters explained"] «銀行法施行規則».«第十三条の五の事実».«第十三条の五_信託契約について説明した事項»
attribute [provision "13_5/4", term "元本の補塡の契約をしていないことを当該営業所内において顧客の目につきやすい場所に適切に掲示" en "posts appropriately, at a place in the business office easily visible to customers, that no contract for compensation of principal is made"] «銀行法施行規則».«第十三条の五の事実».«第十三条の五_元本の補塡の契約をしていないことを適切に掲示している»
attribute [provision "13_5/5", term "これらの規定による掲示の内容を当該銀行のウェブサイトに掲載する方法により公衆の閲覧に供し" en "makes the posted content available for public inspection by publishing it on the bank's website"] «銀行法施行規則».«第十三条の五の事実».«第十三条の五_掲示の内容をウェブサイトに掲載して公衆の閲覧に供している»

/-! ## 第一項 商品 -/

/-- 第一項第一号: 法第十条第二項第五号に規定する金銭債権（金銭債権。譲渡性預金証書その他の内閣府令で定める
証書（第十二条）をもつて表示されるものを含む。）。 -/
@[provision "13_5/1/1", term "法第十条第二項第五号に規定する金銭債権" en "monetary claims prescribed in Article 10(2)(v) of the Act"]
def «第十三条の五_法第十条第二項第五号に規定する金銭債権» (w : «第十三条の五の事実»)
    (s : Ref «有価証券又は金銭債権») : Prop :=
  w.«金銭債権である» s = true ∨ «第十二条_内閣府令で定める証書» w.«to第十二条の事実» s

instance (w : «第十三条の五の事実») (s : Ref «有価証券又は金銭債権») :
    Decidable («第十三条の五_法第十条第二項第五号に規定する金銭債権» w s) := by
  unfold «第十三条の五_法第十条第二項第五号に規定する金銭債権»; infer_instance

/-- 第一項第一号括弧書: 国内で発行された譲渡性預金の預金証書をもつて表示されるもの。 -/
@[provision "13_5/1/1", term "国内で発行された譲渡性預金の預金証書をもつて表示される" en "represented by a certificate of negotiable deposit issued in Japan"]
def «第十三条の五_国内で発行された譲渡性預金の預金証書をもつて表示される» (w : «第十三条の五の事実»)
    (s : Ref «有価証券又は金銭債権») : Prop :=
  «第十二条第一号_譲渡性預金の預金証書» w.«to第十二条の事実» s ∧ w.«第十三条の五_国内で発行された» s = true

instance (w : «第十三条の五の事実») (s : Ref «有価証券又は金銭債権») :
    Decidable («第十三条の五_国内で発行された譲渡性預金の預金証書をもつて表示される» w s) := by
  unfold «第十三条の五_国内で発行された譲渡性預金の預金証書をもつて表示される»; infer_instance

/-- 第一項第一号: 法第十条第二項第五号に規定する金銭債権（国内で発行された譲渡性預金の預金証書をもつて表示
されるものを除く。）。 -/
@[provision "13_5/1/1", term "法第十条第二項第五号に規定する金銭債権（国内で発行された譲渡性預金の預金証書をもつて表示されるものを除く。）" en "monetary claims prescribed in Article 10(2)(v) of the Act (excluding those represented by certificates of negotiable deposit issued in Japan)"]
def «第十三条の五第一項第一号» (w : «第十三条の五の事実») (s : Ref «有価証券又は金銭債権») : Prop :=
  unless' («第十三条の五_法第十条第二項第五号に規定する金銭債権» w s)
    («第十三条の五_国内で発行された譲渡性預金の預金証書をもつて表示される» w s)

instance (w : «第十三条の五の事実») (s : Ref «有価証券又は金銭債権») : Decidable («第十三条の五第一項第一号» w s) := by
  unfold «第十三条の五第一項第一号»; infer_instance

/-- 第一項第二号: 金融商品取引法第三十三条第二項第一号から第四号までに掲げる有価証券。同項第四号は「前三号に
掲げる有価証券以外の有価証券」であるから、第一号から第四号までで有価証券（法第十条の `«有価証券»`）のすべてに
当たる。 -/
@[provision "13_5/1/2", term "金融商品取引法第三十三条第二項第一号から第四号までに掲げる有価証券" en "securities listed in Article 33(2)(i) to (iv) of the Financial Instruments and Exchange Act"]
def «第十三条の五_金融商品取引法第三十三条第二項第一号から第四号までに掲げる有価証券» (w : «第十三条の五の事実»)
    (s : Ref «有価証券又は金銭債権») : Prop :=
  «有価証券» w.«to第十条の事実» s

instance (w : «第十三条の五の事実») (s : Ref «有価証券又は金銭債権») :
    Decidable («第十三条の五_金融商品取引法第三十三条第二項第一号から第四号までに掲げる有価証券» w s) := by
  unfold «第十三条の五_金融商品取引法第三十三条第二項第一号から第四号までに掲げる有価証券»; infer_instance

/-- 第一項第二号: 「国債証券等」（第十三条の三第一項第五号ホ: 金融商品取引法第二条第一項第一号及び第二号に掲げる
有価証券並びに同項第三号及び第五号に掲げる有価証券（政府が元本の償還及び利息の支払について保証しているものに
限る。））。法第十条の債券の別を同条の区分に移し（国債は金融商品取引法第二条第一項第一号、地方債は同項第二号、
社債その他の債券は同項第三号又は第五号の有価証券として、政府の保証の有無を伴う。）、同条の
`«第十三条の三_国債証券等»` による。 -/
@[provision "13_5/1/2", term "国債証券等" en "national government bond certificates, etc."]
def «第十三条の五_国債証券等» (w : «第十三条の五の事実») (s : Ref «有価証券又は金銭債権») : Prop :=
  match w.«債券としての別» s with
  | some .«国債» =>
    «第十三条の三_国債証券等» w.«to第十条の事実» s .«第二条第一項第一号»
  | some .«地方債» =>
    «第十三条の三_国債証券等» w.«to第十条の事実» s .«第二条第一項第二号»
  | some .«社債その他の債券» =>
    «第十三条の三_国債証券等» w.«to第十条の事実» s .«第二条第一項第五号»
  | none => False

instance (w : «第十三条の五の事実») (s : Ref «有価証券又は金銭債権») : Decidable («第十三条の五_国債証券等» w s) := by
  unfold «第十三条の五_国債証券等»; split <;> infer_instance

/-- 第一項第二号: 金融商品取引法第三十三条第二項第一号から第四号までに掲げる有価証券（国債証券等及び前号に掲げる
有価証券に該当するものを除く。）。 -/
@[provision "13_5/1/2", term "金融商品取引法第三十三条第二項第一号から第四号までに掲げる有価証券（国債証券等及び前号に掲げる有価証券に該当するものを除く。）" en "securities listed in Article 33(2)(i) to (iv) of the Financial Instruments and Exchange Act (excluding national government bond certificates, etc. and securities under the preceding item)"]
def «第十三条の五第一項第二号» (w : «第十三条の五の事実») (s : Ref «有価証券又は金銭債権») : Prop :=
  «第十三条の五_金融商品取引法第三十三条第二項第一号から第四号までに掲げる有価証券» w s ∧
    ¬ «第十三条の五_国債証券等» w s ∧ ¬ «第十三条の五第一項第一号» w s

instance (w : «第十三条の五の事実») (s : Ref «有価証券又は金銭債権») : Decidable («第十三条の五第一項第二号» w s) := by
  unfold «第十三条の五第一項第二号»; infer_instance

-- PLACEHOLDER 407AC0000000105:2/1 «第十三条の五_保険業を行う者»
/-- 第一項第三号: 保険業法第二条第一項に規定する保険業（第十七条の二第一項第二号、第十七条の三第二項第二十四号
及び第三十四条の五第二項第二号において「保険業」という。）を行う者（同法は未符号化であり、法第十六条の二の
人の事実 `«保険業を営む»` を読む。）。 -/
@[provision "13_5/1/3", term "保険業法第二条第一項に規定する保険業（第十七条の二第一項第二号、第十七条の三第二項第二十四号及び第三十四条の五第二項第二号において「保険業」という。）を行う者" en "a person carrying on insurance business prescribed in Article 2(1) of the Insurance Business Act" status "external"]
def «第十三条の五_保険業を行う者» (w : «第十三条の五の事実») (p : Ref «民法».«人») : Prop :=
  «保険業を営む» w.«to第十六条の二の事実» p

instance (w : «第十三条の五の事実») (p : Ref «民法».«人») : Decidable («第十三条の五_保険業を行う者» w p) := by
  unfold «第十三条の五_保険業を行う者»; infer_instance

/-- 第一項第三号: 保険業を行う者が保険者となる保険契約（その保険者について）。 -/
@[provision "13_5/1/3", term "保険業法第二条第一項に規定する保険業（第十七条の二第一項第二号、第十七条の三第二項第二十四号及び第三十四条の五第二項第二号において「保険業」という。）を行う者が保険者となる保険契約" en "insurance contracts whose insurer is a person carrying on insurance business"]
def «第十三条の五第一項第三号» (w : «第十三条の五の事実») («保険者» : Ref «民法».«人») : Prop :=
  «第十三条の五_保険業を行う者» w «保険者»

instance (w : «第十三条の五の事実») (p : Ref «民法».«人») : Decidable («第十三条の五第一項第三号» w p) := by
  unfold «第十三条の五第一項第三号»; infer_instance

/-- 第一項各号: 次に掲げる商品（有価証券又は金銭債権にあつては第一号又は第二号、保険契約にあつては第三号）。 -/
@[provision "13_5/1", term "次に掲げる商品" en "the products listed below"]
def «第十三条の五_第一項に掲げる商品» (w : «第十三条の五の事実») (p : «第十三条の五_商品») : Prop :=
  match p with
  | .«有価証券又は金銭債権» s => «第十三条の五第一項第一号» w s ∨ «第十三条の五第一項第二号» w s
  | .«保険契約» «保険者» => «第十三条の五第一項第三号» w «保険者»

instance (w : «第十三条の五の事実») (p : «第十三条の五_商品») : Decidable («第十三条の五_第一項に掲げる商品» w p) := by
  unfold «第十三条の五_第一項に掲げる商品»; split <;> infer_instance

/-! ## 第二項 説明する事項 -/

/-- 第二項括弧書: その者が発行する社債（法第十条第三項第一号に掲げる短期社債を除く。）である有価証券（発行者が
その者であり、短期社債等の別が同号の短期社債でない社債）。第三十四条の四十五の準用もこれを用いる。 -/
@[provision "13_5/2", term "発行する社債（法第十条第三項第一号に掲げる短期社債を除く。）" en "bonds issued (excluding short-term bonds listed in Article 10(3)(i) of the Act)"]
def «第十三条の五_発行する社債（短期社債を除く。）» (w : «第十三条の五の事実») («発行者» : Ref «民法».«人»)
    (s : Ref «有価証券又は金銭債権») : Prop :=
  (match w.«債券としての別» s with
   | some .«社債その他の債券» => true
   | _ => false) = true ∧ w.«発行者» s = «発行者» ∧
    w.«短期社債等としての別» s ≠ some .«振替法の短期社債»

instance (w : «第十三条の五の事実») (p : Ref «民法».«人») (s : Ref «有価証券又は金銭債権») :
    Decidable («第十三条の五_発行する社債（短期社債を除く。）» w p s) := by
  unfold «第十三条の五_発行する社債（短期社債を除く。）»; infer_instance

/-- 第二項括弧書: 当該銀行（法第二条第一項の銀行）が発行する社債（法第十条第三項第一号に掲げる短期社債を除く。）
である商品。 -/
@[provision "13_5/2", term "当該銀行が発行する社債（法第十条第三項第一号に掲げる短期社債を除く。）" en "bonds issued by the bank (excluding short-term bonds listed in Article 10(3)(i) of the Act)"]
def «第十三条の五_当該銀行が発行する社債（短期社債を除く。）» (w : «第十三条の五の事実»)
    («当該銀行» : Ref «民法».«人») (p : «第十三条の五_商品») : Prop :=
  «銀行» w.«to銀行の事実» «当該銀行» ∧
    match p with
    | .«有価証券又は金銭債権» s => «第十三条の五_発行する社債（短期社債を除く。）» w «当該銀行» s
    | _ => False

instance (w : «第十三条の五の事実») (b : Ref «民法».«人») (p : «第十三条の五_商品») :
    Decidable («第十三条の五_当該銀行が発行する社債（短期社債を除く。）» w b p) := by
  unfold «第十三条の五_当該銀行が発行する社債（短期社債を除く。）»; split <;> infer_instance

/-- 第二項各号: 第一号から第五号までに掲げる事項。 -/
@[provision "13_5/2", term "次に掲げる事項" en "the matters listed below"]
def «第十三条の五第二項各号の事項» : List «第十三条の五_説明事項» :=
  [.«預金等ではないこと», .«保険金の支払の対象とはならないこと», .«元本の返済が保証されていないこと», .«契約の主体»,
    .«その他預金等との誤認防止に関し参考となると認められる事項»]

/-- 第二項: 商品について説明する事項（第一号〜第四号。当該銀行が発行する社債（短期社債を除く。）にあつては、
第三号及び第四号に掲げるものを除く。）。 -/
@[provision "13_5/2", term "次に掲げる事項（当該銀行が発行する社債（法第十条第三項第一号に掲げる短期社債を除く。）にあつては、第三号及び第四号に掲げるものを除く。）" en "the matters listed below (for bonds issued by the bank, excluding short-term bonds, excluding those in items (iii) and (iv))"]
def «第十三条の五第二項の説明する事項» (w : «第十三条の五の事実») («当該銀行» : Ref «民法».«人»)
    (p : «第十三条の五_商品») : List «第十三条の五_説明事項» :=
  if «第十三条の五_当該銀行が発行する社債（短期社債を除く。）» w «当該銀行» p then
    [.«預金等ではないこと», .«保険金の支払の対象とはならないこと», .«その他預金等との誤認防止に関し参考となると認められる事項»]
  else «第十三条の五第二項各号の事項»

/-- 第二項: 銀行は、前項に規定する説明を行う場合には、次に掲げる事項を説明するものとする。一の取扱いについて
説明すべき事項（第一号〜第五号）をすべて説明した。 -/
@[provision "13_5/2", term "銀行は、前項に規定する説明を行う場合には、次に掲げる事項（当該銀行が発行する社債（法第十条第三項第一号に掲げる短期社債を除く。）にあつては、第三号及び第四号に掲げるものを除く。）を説明するものとする" en "when giving the explanation under the preceding paragraph, a bank is to explain the matters listed below (with the exclusion for its own bonds)"]
def «第十三条の五第二項の事項を説明した» (w : «第十三条の五の事実») («当該銀行» : Ref «民法».«人»)
    (t : Ref «第十三条の五_商品の取扱い») : Prop :=
  (∀ e ∈ «第十三条の五第二項の説明する事項» w «当該銀行» (w.«第十三条の五_取り扱う商品» t),
    e ∈ w.«第十三条の五_商品について説明した事項» t)

instance (w : «第十三条の五の事実») (b : Ref «民法».«人») (t : Ref «第十三条の五_商品の取扱い») :
    Decidable («第十三条の五第二項の事項を説明した» w b t) := by
  unfold «第十三条の五第二項の事項を説明した»; infer_instance

/-! ## 第一項 説明の義務 -/

/-- 第一項: 業務の方法に応じ、顧客の知識、経験、財産の状況及び取引を行う目的を踏まえ、顧客に対し、書面の交付
その他の適切な方法により、預金等との誤認を防止するための説明を行つた（判断を要する。）。 -/
@[provision "13_5/1", term "書面の交付その他の適切な方法により、預金等との誤認を防止するための説明を行" en "giving an explanation to prevent confusion with deposits by delivering a document or other appropriate means" status "open"]
def «第十三条の五_適切な方法による誤認防止の説明» (w : «第十三条の五の事実») (t : Ref «第十三条の五_商品の取扱い») :
    Prop :=
  w.«第十三条の五_適切な方法により預金等との誤認を防止するための説明を行つた» t = true

instance (w : «第十三条の五の事実») (t : Ref «第十三条の五_商品の取扱い») :
    Decidable («第十三条の五_適切な方法による誤認防止の説明» w t) := by
  unfold «第十三条の五_適切な方法による誤認防止の説明»; infer_instance

/-- 第一項: 銀行は、次に掲げる商品を取り扱う場合には、…顧客に対し、…預金等との誤認を防止するための説明を
行わなければならない。銀行が行う一の取扱いについて、その顧客に対して負う（期限の定めがないので継続的な義務）。 -/
@[provision "13_5/1", term "銀行は、次に掲げる商品を取り扱う場合には、業務の方法に応じ、顧客の知識、経験、財産の状況及び取引を行う目的を踏まえ、顧客に対し、書面の交付その他の適切な方法により、預金等との誤認を防止するための説明を行わなければならない" en "a bank handling the products listed below shall, according to its business methods and in light of the customer's knowledge, experience, financial situation and purpose of the transaction, explain to the customer, by delivering a document or other appropriate means, so as to prevent confusion with deposits"]
def «第十三条の五第一項の説明義務» (w : «第十三条の五の事実») («銀行» : Ref «民法».«人»)
    (t : Ref «第十三条の五_商品の取扱い») : Option (Duty «民法».«人» «国家行政組織法».«行政機関») :=
  if «銀行法».«銀行» w.«to銀行の事実» «銀行» ∧ t ∈ w.«第十三条の五_銀行が行う商品の取扱い» «銀行» ∧
      «第十三条の五_第一項に掲げる商品» w (w.«第十三条の五_取り扱う商品» t) then
    some { obligor := .person «銀行», owedTo := .person (w.«第十三条の五_取扱いの顧客» t), deadline := .continuing }
  else none

/-- 第一項・第二項: 銀行が行うすべての取扱いについて説明義務を履行している（適切な方法により説明し、第二項の
事項を説明した。）。 -/
@[provision "13_5/1", term "業務の方法に応じ、顧客の知識、経験、財産の状況及び取引を行う目的を踏まえ、顧客に対し、書面の交付その他の適切な方法により、預金等との誤認を防止するための説明を行" en "explaining, according to its business methods and in light of the customer's circumstances, by appropriate means so as to prevent confusion with deposits"]
def «第十三条の五第一項の説明義務を履行している» (w : «第十三条の五の事実») («銀行» : Ref «民法».«人») : Prop :=
  ∀ t ∈ w.«第十三条の五_銀行が行う商品の取扱い» «銀行», ∀ _d ∈ («第十三条の五第一項の説明義務» w «銀行» t).toList,
    «第十三条の五_適切な方法による誤認防止の説明» w t ∧ «第十三条の五第二項の事項を説明した» w «銀行» t

instance (w : «第十三条の五の事実») (b : Ref «民法».«人») :
    Decidable («第十三条の五第一項の説明義務を履行している» w b) := by
  unfold «第十三条の五第一項の説明義務を履行している»; infer_instance

/-! ## 第三項 営業所における掲示 -/

/-- 第三項: 前項第一号から第三号までに掲げる事項。 -/
@[provision "13_5/3", term "前項第一号から第三号までに掲げる事項" en "the matters listed in items (i) to (iii) of the preceding paragraph"]
def «第十三条の五第三項の掲示する事項» : List «第十三条の五_説明事項» :=
  [.«預金等ではないこと», .«保険金の支払の対象とはならないこと», .«元本の返済が保証されていないこと»]

/-- 第三項: 銀行は、その営業所において、第一項に掲げる商品を取り扱う場合には、前項第一号から第三号までに
掲げる事項を当該営業所内において顧客の目につきやすい場所に適切に掲示しなければならない（営業所ごと。特定の者に
対して負うものではなく、期限の定めがないので継続的な義務）。 -/
@[provision "13_5/3", term "銀行は、その営業所において、第一項に掲げる商品を取り扱う場合には、前項第一号から第三号までに掲げる事項を当該営業所内において顧客の目につきやすい場所に適切に掲示しなければならない" en "a bank handling the products under paragraph (1) at its business office shall appropriately post the matters in items (i) to (iii) of the preceding paragraph at a place in the office easily visible to customers"]
def «第十三条の五第三項の掲示義務» (w : «第十三条の五の事実») («銀行» : Ref «民法».«人»)
    («営業所» : Ref «商法».«営業所») : Option (Duty «民法».«人» «国家行政組織法».«行政機関») :=
  if «銀行法».«銀行» w.«to銀行の事実» «銀行» ∧ «営業所» ∈ w.«置く営業所» «銀行» ∧
      ∃ p ∈ w.«第十三条の五_営業所において取り扱う商品» «営業所», «第十三条の五_第一項に掲げる商品» w p then
    some { obligor := .person «銀行», owedTo := .none, deadline := .continuing }
  else none

/-- 第三項: 顧客の目につきやすい場所に適切に掲示している（「適切に」は判断を要する。）。 -/
@[provision "13_5/3", term "当該営業所内において顧客の目につきやすい場所に適切に掲示" en "posting appropriately at a place in the business office easily visible to customers" status "open"]
def «第十三条の五_顧客の目につきやすい場所に適切に掲示» (w : «第十三条の五の事実») («営業所» : Ref «商法».«営業所») :
    Prop :=
  w.«第十三条の五_説明事項を顧客の目につきやすい場所に適切に掲示している» «営業所» = true

instance (w : «第十三条の五の事実») (o : Ref «商法».«営業所») :
    Decidable («第十三条の五_顧客の目につきやすい場所に適切に掲示» w o) := by
  unfold «第十三条の五_顧客の目につきやすい場所に適切に掲示»; infer_instance

/-- 第三項: 銀行が置くすべての営業所について掲示義務を履行している。 -/
@[provision "13_5/3", term "前項第一号から第三号までに掲げる事項を当該営業所内において顧客の目につきやすい場所に適切に掲示" en "posting the matters in items (i) to (iii) of the preceding paragraph appropriately at a place in the business office easily visible to customers"]
def «第十三条の五第三項の掲示義務を履行している» (w : «第十三条の五の事実») («銀行» : Ref «民法».«人») : Prop :=
  ∀ o ∈ w.«置く営業所» «銀行», ∀ _d ∈ («第十三条の五第三項の掲示義務» w «銀行» o).toList,
    (∀ e ∈ «第十三条の五第三項の掲示する事項», e ∈ w.«第十三条の五_営業所内に掲示している事項» o) ∧
    «第十三条の五_顧客の目につきやすい場所に適切に掲示» w o

instance (w : «第十三条の五の事実») (b : Ref «民法».«人») :
    Decidable («第十三条の五第三項の掲示義務を履行している» w b) := by
  unfold «第十三条の五第三項の掲示義務を履行している»; infer_instance

/-! ## 第四項 元本の補塡の契約をしていない信託契約 -/

/-- 第四項: 法第十条第二項第八号又は法第十二条の規定に基づき行う信託契約の締結又はその代理若しくは媒介（根拠と
なる業務が法第十条第二項第八号の業務又は法第十二条の担保付社債信託法その他の法律により営む業務である。）。 -/
@[provision "13_5/4", term "法第十条第二項第八号又は法第十二条の規定に基づき" en "based on Article 10(2)(viii) or Article 12 of the Act"]
def «第十三条の五_法第十条第二項第八号又は法第十二条の規定に基づく» (w : «第十三条の五の事実»)
    (c : Ref «第十三条の五_信託契約の締結等») : Prop :=
  «第二項第八号の業務» w.«to第十条の事実» (w.«第十三条の五_信託契約の締結等に係る業務» c) ∨
    «担保付社債信託法その他の法律により営む業務» w.«to第十二条の他業禁止の事実»
      (w.«第十三条の五_信託契約の締結等に係る業務» c)

instance (w : «第十三条の五の事実») (c : Ref «第十三条の五_信託契約の締結等») :
    Decidable («第十三条の五_法第十条第二項第八号又は法第十二条の規定に基づく» w c) := by
  unfold «第十三条の五_法第十条第二項第八号又は法第十二条の規定に基づく»; infer_instance

/-- 第四項: 法第十条第二項第八号又は法第十二条の規定に基づき元本の補塡の契約をしていない信託契約の締結又は
その代理若しくは媒介を行う場合。 -/
@[provision "13_5/4", term "法第十条第二項第八号又は法第十二条の規定に基づき元本の補塡の契約をしていない信託契約の締結又はその代理若しくは媒介" en "conclusion of a trust contract without a contract for compensation of principal, or agency or intermediation therefor, based on Article 10(2)(viii) or Article 12 of the Act"]
def «第十三条の五_元本の補塡の契約をしていない信託契約の締結等» (w : «第十三条の五の事実»)
    (c : Ref «第十三条の五_信託契約の締結等») : Prop :=
  «第十三条の五_法第十条第二項第八号又は法第十二条の規定に基づく» w c ∧
    w.«第十三条の五_元本の補塡の契約をしていない» c = true

instance (w : «第十三条の五の事実») (c : Ref «第十三条の五_信託契約の締結等») :
    Decidable («第十三条の五_元本の補塡の契約をしていない信託契約の締結等» w c) := by
  unfold «第十三条の五_元本の補塡の契約をしていない信託契約の締結等»; infer_instance

-- PLACEHOLDER 416M60000002107:78 «第十三条の五_信託業法施行規則第七十八条各号に掲げる場合»
/-- 第四項括弧書: 信託業法施行規則第七十八条各号に掲げる場合（信託契約の内容の説明を要しない場合。同規則は
未符号化であり、入力を読む。）。 -/
@[provision "13_5/4", term "信託業法施行規則（平成十六年内閣府令第百七号）第七十八条各号に掲げる場合"
    en "cases listed in Article 78 of the Ordinance for Enforcement of the Trust Business Act" status "external"]
def «第十三条の五_信託業法施行規則第七十八条各号に掲げる場合» (w : «第十三条の五の事実»)
    (c : Ref «第十三条の五_信託契約の締結等») : Prop :=
  w.«第十三条の五_信託業法施行規則第七十八条各号に掲げる場合に当たる» c = true

instance (w : «第十三条の五の事実») (c : Ref «第十三条の五_信託契約の締結等») :
    Decidable («第十三条の五_信託業法施行規則第七十八条各号に掲げる場合» w c) := by
  unfold «第十三条の五_信託業法施行規則第七十八条各号に掲げる場合»; infer_instance

/-- 第四項前段: 銀行は、元本の補塡の契約をしていない信託契約の締結又はその代理若しくは媒介を行う場合には、
元本の補塡の契約をしていないことを当該営業所内において顧客の目につきやすい場所に適切に掲示しなければならない
（営業所ごと。特定の者に対して負うものではなく、期限の定めがないので継続的な義務）。 -/
@[provision "13_5/4", term "銀行は、法第十条第二項第八号又は法第十二条の規定に基づき元本の補塡の契約をしていない信託契約の締結又はその代理若しくは媒介を行う場合には、元本の補塡の契約をしていないことを当該営業所内において顧客の目につきやすい場所に適切に掲示し" en "a bank concluding, or acting as agent or intermediary for, trust contracts without a contract for compensation of principal under Article 10(2)(viii) or Article 12 of the Act shall appropriately post that fact at a place in the business office easily visible to customers"]
def «第十三条の五第四項の掲示義務» (w : «第十三条の五の事実») («銀行» : Ref «民法».«人»)
    («営業所» : Ref «商法».«営業所») : Option (Duty «民法».«人» «国家行政組織法».«行政機関») :=
  if «銀行法».«銀行» w.«to銀行の事実» «銀行» ∧ «営業所» ∈ w.«置く営業所» «銀行» ∧
      ∃ c ∈ w.«第十三条の五_営業所において行う信託契約の締結等» «営業所»,
        «第十三条の五_元本の補塡の契約をしていない信託契約の締結等» w c then
    some { obligor := .person «銀行», owedTo := .none, deadline := .continuing }
  else none

/-- 第四項前段: 元本の補塡の契約をしていないことを顧客の目につきやすい場所に適切に掲示している（「適切に」は
判断を要する。）。 -/
@[provision "13_5/4", term "元本の補塡の契約をしていないことを当該営業所内において顧客の目につきやすい場所に適切に掲示" en "posting appropriately, at a place in the business office easily visible to customers, that no contract for compensation of principal is made" status "open"]
def «第十三条の五_元本の補塡の契約をしていないことの適切な掲示» (w : «第十三条の五の事実»)
    («営業所» : Ref «商法».«営業所») : Prop :=
  w.«第十三条の五_元本の補塡の契約をしていないことを適切に掲示している» «営業所» = true

instance (w : «第十三条の五の事実») (o : Ref «商法».«営業所») :
    Decidable («第十三条の五_元本の補塡の契約をしていないことの適切な掲示» w o) := by
  unfold «第十三条の五_元本の補塡の契約をしていないことの適切な掲示»; infer_instance

/-- 第四項後段: 元本の補塡の契約をしていない金銭信託に係る信託契約の締結又はその代理若しくは媒介を行う場合
（信託業法施行規則第七十八条各号に掲げる場合を除く。）には、第二項各号に掲げる事項を説明しなければならない
（その営業所において行う一の信託契約の締結等についての義務。説明の相手方は本文に名がないので特定の者に対して負う
ものとせず、期限の定めがないので継続的な義務）。 -/
@[provision "13_5/4", term "元本の補塡の契約をしていない金銭信託に係る信託契約の締結又はその代理若しくは媒介を行う場合（信託業法施行規則（平成十六年内閣府令第百七号）第七十八条各号に掲げる場合を除く。）には、第二項各号に掲げる事項を説明しなければならない" en "a bank concluding, or acting as agent or intermediary for, money trust contracts without a contract for compensation of principal (except in the cases of Article 78 of the Ordinance for Enforcement of the Trust Business Act) shall explain the matters listed in the items of paragraph (2)"]
def «第十三条の五第四項の説明義務» (w : «第十三条の五の事実») («銀行» : Ref «民法».«人»)
    («営業所» : Ref «商法».«営業所») (c : Ref «第十三条の五_信託契約の締結等») :
    Option (Duty «民法».«人» «国家行政組織法».«行政機関») :=
  if «銀行法».«銀行» w.«to銀行の事実» «銀行» ∧ «営業所» ∈ w.«置く営業所» «銀行» ∧
      c ∈ w.«第十三条の五_営業所において行う信託契約の締結等» «営業所» ∧
      «第十三条の五_元本の補塡の契約をしていない信託契約の締結等» w c ∧
      w.«第十三条の五_金銭信託に係る» c = true ∧
      ¬ «第十三条の五_信託業法施行規則第七十八条各号に掲げる場合» w c then
    some { obligor := .person «銀行», owedTo := .none, deadline := .continuing }
  else none

/-- 第四項: 銀行が置くすべての営業所について、掲示義務と、そこで行うすべての信託契約の締結等について説明義務
（第二項各号に掲げる事項）を履行している。 -/
@[provision "13_5/4"]
def «第十三条の五第四項の義務を満たす» (w : «第十三条の五の事実») («銀行» : Ref «民法».«人») : Prop :=
  ∀ o ∈ w.«置く営業所» «銀行»,
    (∀ _d ∈ («第十三条の五第四項の掲示義務» w «銀行» o).toList,
      «第十三条の五_元本の補塡の契約をしていないことの適切な掲示» w o) ∧
    ∀ c ∈ w.«第十三条の五_営業所において行う信託契約の締結等» o,
      ∀ _d ∈ («第十三条の五第四項の説明義務» w «銀行» o c).toList,
        ∀ e ∈ «第十三条の五第二項各号の事項», e ∈ w.«第十三条の五_信託契約について説明した事項» c

instance (w : «第十三条の五の事実») (b : Ref «民法».«人») :
    Decidable («第十三条の五第四項の義務を満たす» w b) := by
  unfold «第十三条の五第四項の義務を満たす»; infer_instance

/-! ## 第五項 ウェブサイトへの掲載 -/

/-- 第五項: 前二項の場合において、銀行は、これらの規定による掲示の内容を当該銀行のウェブサイトに掲載する方法
により公衆の閲覧に供しなければならない。一の営業所の掲示についての義務（特定の者に対して負うものではなく、
期限の定めがないので継続的な義務）。 -/
@[provision "13_5/5", term "前二項の場合において、銀行は、これらの規定による掲示の内容を当該銀行のウェブサイトに掲載する方法により公衆の閲覧に供しなければならない" en "in the cases of the preceding two paragraphs, a bank shall make the content posted under them available for public inspection by publishing it on its website"]
def «第十三条の五第五項の公衆の閲覧義務» (w : «第十三条の五の事実») («銀行» : Ref «民法».«人»)
    («営業所» : Ref «商法».«営業所») : Option (Duty «民法».«人» «国家行政組織法».«行政機関») :=
  if («第十三条の五第三項の掲示義務» w «銀行» «営業所»).isSome ∨ («第十三条の五第四項の掲示義務» w «銀行» «営業所»).isSome
  then some { obligor := .person «銀行», owedTo := .none, deadline := .continuing }
  else none

/-- 第五項: 銀行が置くすべての営業所について、掲示の内容をウェブサイトに掲載して公衆の閲覧に供している。 -/
@[provision "13_5/5", term "これらの規定による掲示の内容を当該銀行のウェブサイトに掲載する方法により公衆の閲覧に供し" en "making the posted content available for public inspection by publishing it on the bank's website"]
def «第十三条の五第五項の公衆の閲覧義務を履行している» (w : «第十三条の五の事実») («銀行» : Ref «民法».«人») : Prop :=
  ∀ o ∈ w.«置く営業所» «銀行», ∀ _d ∈ («第十三条の五第五項の公衆の閲覧義務» w «銀行» o).toList,
    w.«第十三条の五_掲示の内容をウェブサイトに掲載して公衆の閲覧に供している» o = true

instance (w : «第十三条の五の事実») (b : Ref «民法».«人») :
    Decidable («第十三条の五第五項の公衆の閲覧義務を履行している» w b) := by
  unfold «第十三条の五第五項の公衆の閲覧義務を履行している»; infer_instance

end «銀行法施行規則»
