import Horei
import Law.L323AC0000000120.Organs
import Law.L356AC0000000059.Art2
import Law.L356AC0000000059.Art10
import Law.L356AC0000000059.Art12_2
import Law.L356AC0000000059.Art12_3
import Law.L356AC0000000059.Art16_2
import Law.L357M50000040010.Art19
import Law.L357M50000040010.Art34_2_26

/-! # 銀行法施行規則 第十三条の三（預金者等に対する情報の提供）

第一項（法第十二条の二第一項の情報の提供の方法: 第一号〜第六号、第四号イ〜ル・ヌ(1)(2)、第五号イ〜ホ）、第二項
（商品情報の電磁的方法による提供と書面の交付のみなし）、第三項（あらかじめ電磁的方法の種類及び内容を示して承諾を
得る義務）、第四項（電磁的方法による提供を受けない旨の申出があつたときの提供の禁止）、第五項（銀行代理業者等が
情報の提供を行つたときの適用除外）を符号化する。

* 銀行が営業として受け入れる一の金銭（法第二条の実体 `«受け入れる金銭»`）と、それを預け入れた預金者等について
  判断する。受入れが法第十二条の二第一項の対象（預金等・特定預金等の除外・預金者等）であるかと情報の提供の義務は
  同条の `«第十二条の二第一項の対象となる受入れ»`・`«第十二条の二第一項の情報提供義務»` による。本条第一項・
  第五項は同条の委任事項 `«第十二条の二第一項の内閣府令で定める情報の提供»` に答える（`defines`）。
* 第四号ヌの区分は法第十二条の三の事実 `«第十二条の三の事実»` により同条第一項第一号・第二号に掲げる場合で判断する。
* 第五号イ〜ホの取引は施行規則第三十四条の二の二十六第十三号イ〜ホと同文であり、同条の取引の事実
  （`«第三十四条の二の二十六の組み合わされる取引の事実»`）とその各号の定義を呼ぶ。預金保険法第五十三条は第三号で
  明示の対象として名指されるだけで、本条はその対象であるかを判断しない。
* 第六号の「適切な提供」は判断を要する（`status "open"`）。
* 第二項・第三項の電磁的方法は第三項第一号により施行規則第十九条第七項各号に掲げる方法（`«第十九条第七項_掲げる
  方法»`）とする。第三項の承諾は、電磁的方法により提供しようとする日に対する `Deadline.inAdvanceOf` の義務とする。
* 第五項: 銀行代理業者（所属銀行は法第二条第十六項の `«所属銀行»`）、電子決済等取扱業者（委託銀行は同条第十七項
  第二号の `«委託銀行»`）、金融サービス仲介業者（法第十六条の二の PLACEHOLDER `«金融サービス仲介業者»`）で
  預金等媒介業務（金融サービスの提供及び利用環境の整備等に関する法律第十一条第二項。未符号化）を行う者。預金等
  媒介業務を行う者であるかは PLACEHOLDER とする（共有の置き場がないので本条の状況の人の事実として置く。）。

読み方（関係による符号化。`Horei.Relation`）:

* 銀行と預金者等は人（`Ref «民法».«人»`）であり、規則はその両者と受け入れる金銭を受け取る（旧符号化は法第十二条の二の
  状況と受入れの記録を持ち、銀行をその記録から取り出していた（`«第十三条の三の銀行»`。なくなつた。）。）。
* 一の情報の提供は実体 `«第十三条の三_情報の提供»` である。受け入れる金銭の事実 `«第十三条の三_預金等についての情報の
  提供»` が、その預金等に係る契約の締結について行われた情報の提供（銀行自身のもの及び第五項の銀行代理業者等の
  もの）をすべて挙げ、提供ごとに、行つた者・相手方（人）と第一項各号の方法の事実（明示、商品情報の書面、説明、交付、
  説明、適切な提供）を持つ。旧符号化の `«第十三条の三_各号の方法による提供»` の記録、第五項の提供を行つた者の別
  （`«第十三条の三_提供を行つた者の別»`。銀行代理業者等の記録を持つていた。）と `«第十三条の三_他の者による提供»` は
  なくなり、第五項の者は提供を行つた人について法第二条・第十六条の二の定義で判断する（一の者が二以上に当たつて
  もよい。）。商品情報の書面の記載事項は、人を含まない記録 `«第十三条の三_商品情報の記載»` を提供の事実とする。
* 第五号の商品（組み合わされた取引、元本の全額返還の保証のないこと）と第六号の変動金利の定めは、提供の事実ではなく
  預金等（受け入れる金銭）の事実とした（同じ預金等について銀行代理業者等が提供しても同じ商品である。）。
* 第二項〜第四項の電磁的方法の承諾・申出は、銀行と預金者等の間の事実（承諾を得た日、方式、示した方法、申出の日、
  再び承諾をした日）とし、電磁的方法により提供しようとすること・その日・提供したことは提供の事実とした。
* 第一項・第三項の義務は、銀行が当該預金者等に対して負う（`Option (Duty …)`。旧符号化は期限だけを返していた。）。
-/

-- lint: allow party 13_3/2 「当該預金者等」「当該銀行」は第一項の銀行と預金者等を指す語であり、銀行であることは «第十三条の三_銀行である»（«銀行法».«銀行»）で判断する。«第三十七条_事項に係る銀行» は銀行法第三十七条（銀行業の廃止・合併・解散の認可の届出）の事項に係る銀行の定義で、同条の事実を読むが、本条の状況にその事実はなく、本条の事項とは無関係である。
-- lint: allow subject 13_3/4 「前項の規定による承諾を得た銀行」の「前項」は本条第三項であり、第四項の禁止（«第十三条の三第四項_電磁的方法による提供をしてはならない»・«第十三条の三第四項_違反»）は本条の «第十三条の三第三項_承諾を得た» で承諾を得た銀行を判断している。«第四条の四_政令で定めるところにより承諾を得た» は令第四条の四（電磁的方法による同意の取得）の承諾について第四条の四の事実を読む定義で、本条の商品情報の提供には当てはまらない。
-- lint: allow party 13_3/5 「当該銀行を所属銀行とする銀行代理業者」「当該銀行を委託銀行とする電子決済等取扱業者」の「当該銀行」は本項の銀行を指す語であり、銀行であることは «銀行法».«銀行» で判断する。«第三十七条_事項に係る銀行» は銀行法第三十七条（銀行業の廃止・合併・解散の認可の届出）の事項に係る銀行の定義で、同条の事実を読むが、本条の状況にその事実はなく、本条の事項とは無関係である。
open Horei «銀行法»

namespace «銀行法施行規則»

instrument "357M50000040010" "357M50000040010_20260930_508M60000002086" "府省令" "銀行法施行規則"

/-! ## 事実 -/

/-- 第一項第四号: 商品情報を記載した書面（又はその事項を表示したもの）に記載した事項。 -/
@[provision "13_3/1/4", term "次に掲げる事項" en "the following matters"]
structure «第十三条の三_商品情報の記載» where
  /-- イ: 名称（通称を含む。）を記載したか。 -/
  «第十三条の三_名称を記載した» : Bool
  /-- ロ: 受入れの対象となる者の範囲を記載したか。 -/
  «第十三条の三_受入れの対象となる者の範囲を記載した» : Bool
  /-- ハ: 預入期間（自動継続扱いの有無を含む。）を記載したか。 -/
  «第十三条の三_預入期間を記載した» : Bool
  /-- ニ: 最低預入金額、預入単位その他の預入れに関する事項を記載したか。 -/
  «第十三条の三_預入れに関する事項を記載した» : Bool
  /-- ホ: 払戻しの方法を記載したか。 -/
  «第十三条の三_払戻しの方法を記載した» : Bool
  /-- ヘ: 利息の設定方法、支払方法、計算方法その他の利息に関する事項を記載したか。 -/
  «第十三条の三_利息に関する事項を記載した» : Bool
  /-- ト: 手数料を記載したか。 -/
  «第十三条の三_手数料を記載した» : Bool
  /-- チ: 付加することのできる特約に関する事項を記載したか。 -/
  «第十三条の三_付加することのできる特約に関する事項を記載した» : Bool
  /-- リ: 預入期間の中途での解約時の取扱い（利息及び手数料の計算方法を含む。）を記載したか。 -/
  «第十三条の三_中途解約時の取扱いを記載した» : Bool
  /-- ヌ(1): 当該銀行が手続実施基本契約を締結する措置を講ずる当該手続実施基本契約の相手方である指定銀行業務紛争
  解決機関の商号又は名称を記載したか（指定銀行業務紛争解決機関が存在する場合に限り問う。）。 -/
  «第十三条の三_指定銀行業務紛争解決機関の商号又は名称を記載した» : Bool
  /-- ヌ(2): 当該銀行の法第十二条の三第一項第二号に定める苦情処理措置及び紛争解決措置の内容を記載したか
  （指定銀行業務紛争解決機関が存在しない場合に限り問う。）。 -/
  «第十三条の三_苦情処理措置及び紛争解決措置の内容を記載した» : Bool
  /-- ル: その他預金等の預入れに関し参考となると認められる事項を記載したか（判断を要する。）。 -/
  «第十三条の三_参考となると認められる事項を記載した» : Bool
  deriving Repr, DecidableEq
attribute [provision "13_3/1/4/1", term "名称（通称を含む。）" en "the name (including any common name)"] «銀行法施行規則».«第十三条の三_商品情報の記載».«第十三条の三_名称を記載した»
attribute [provision "13_3/1/4/2", term "受入れの対象となる者の範囲" en "the range of persons eligible for acceptance"] «銀行法施行規則».«第十三条の三_商品情報の記載».«第十三条の三_受入れの対象となる者の範囲を記載した»
attribute [provision "13_3/1/4/3", term "預入期間（自動継続扱いの有無を含む。）" en "the deposit period (including whether it is automatically renewed)"] «銀行法施行規則».«第十三条の三_商品情報の記載».«第十三条の三_預入期間を記載した»
attribute [provision "13_3/1/4/4", term "最低預入金額、預入単位その他の預入れに関する事項" en "the minimum deposit amount, deposit unit and other matters concerning deposits"] «銀行法施行規則».«第十三条の三_商品情報の記載».«第十三条の三_預入れに関する事項を記載した»
attribute [provision "13_3/1/4/5", term "払戻しの方法" en "the method of withdrawal"] «銀行法施行規則».«第十三条の三_商品情報の記載».«第十三条の三_払戻しの方法を記載した»
attribute [provision "13_3/1/4/6", term "利息の設定方法、支払方法、計算方法その他の利息に関する事項" en "the method of setting, paying and calculating interest and other matters concerning interest"] «銀行法施行規則».«第十三条の三_商品情報の記載».«第十三条の三_利息に関する事項を記載した»
attribute [provision "13_3/1/4/7", term "手数料" en "fees"] «銀行法施行規則».«第十三条の三_商品情報の記載».«第十三条の三_手数料を記載した»
attribute [provision "13_3/1/4/8", term "付加することのできる特約に関する事項" en "matters concerning special agreements that may be added"] «銀行法施行規則».«第十三条の三_商品情報の記載».«第十三条の三_付加することのできる特約に関する事項を記載した»
attribute [provision "13_3/1/4/9", term "預入期間の中途での解約時の取扱い（利息及び手数料の計算方法を含む。）" en "the handling of cancellation during the deposit period (including the calculation of interest and fees)"] «銀行法施行規則».«第十三条の三_商品情報の記載».«第十三条の三_中途解約時の取扱いを記載した»
attribute [provision "13_3/1/4/10/1", term "当該銀行が同号に定める手続実施基本契約を締結する措置を講ずる当該手続実施基本契約の相手方である指定銀行業務紛争解決機関の商号又は名称" en "the trade name or name of the designated dispute resolution organization for banking business that is the counterparty to the basic contract for implementation of procedures the bank concludes"] «銀行法施行規則».«第十三条の三_商品情報の記載».«第十三条の三_指定銀行業務紛争解決機関の商号又は名称を記載した»
attribute [provision "13_3/1/4/10/2", term "当該銀行の法第十二条の三第一項第二号に定める苦情処理措置及び紛争解決措置の内容" en "the details of the bank's complaint processing measures and dispute resolution measures under Article 12-3(1)(ii) of the Act"] «銀行法施行規則».«第十三条の三_商品情報の記載».«第十三条の三_苦情処理措置及び紛争解決措置の内容を記載した»
attribute [provision "13_3/1/4/11", term "その他預金等の預入れに関し参考となると認められる事項" en "other matters deemed useful for making deposits"] «銀行法施行規則».«第十三条の三_商品情報の記載».«第十三条の三_参考となると認められる事項を記載した»

/-- 第一項・第五項: 一の預金等に係る契約の締結について、ある者（銀行又は第五項の銀行代理業者等）が預金者等に対して
行つた一の情報の提供。 -/
@[provision "13_3/1", term "情報の提供" en "provision of information", entity]
structure «第十三条の三_情報の提供» where
  deriving Repr, DecidableEq

/-- 第十三条の三: 銀行が受け入れる預金等と、それについての情報の提供に関する事実。 -/
@[provision "13_3", situation]
structure «第十三条の三の事実» extends «第十二条の二第一項の事実», «第十二条の三の事実», «銀行代理業の事実»,
    «電子決済等取扱業の事実», «第十六条の二の事実», «第三十四条の二の二十六の組み合わされる取引の事実» where
  /-- 第一項・第五項: その預金等に係る契約の締結について行われた情報の提供（銀行自身のもの及び銀行代理業者等の
  もの。すべてを挙げる。）。 -/
  «第十三条の三_預金等についての情報の提供» : Ref «受け入れる金銭» → List (Ref «第十三条の三_情報の提供»)
  /-- 第一項・第五項: その情報の提供を行つた者。 -/
  «第十三条の三_情報の提供を行つた者» : Ref «第十三条の三_情報の提供» → Ref «民法».«人»
  /-- 第一項・第五項: その情報の提供の相手方（預金者等）。 -/
  «第十三条の三_情報の提供の相手方» : Ref «第十三条の三_情報の提供» → Ref «民法».«人»
  /-- 第一号: その提供において、主要な預金等の金利を明示したか。 -/
  «第十三条の三_主要な預金等の金利を明示した» : Ref «第十三条の三_情報の提供» → Bool
  /-- 第二号: 取り扱う預金等に係る手数料を明示したか。 -/
  «第十三条の三_取り扱う預金等に係る手数料を明示した» : Ref «第十三条の三_情報の提供» → Bool
  /-- 第三号: 取り扱う預金等のうち預金保険法第五十三条に規定する保険金の支払の対象であるものを明示したか。 -/
  «第十三条の三_保険金の支払の対象であるものを明示した» : Ref «第十三条の三_情報の提供» → Bool
  /-- 第四号: 商品情報を記載した書面に記載した事項。 -/
  «第十三条の三_書面に記載した商品情報» : Ref «第十三条の三_情報の提供» → «第十三条の三_商品情報の記載»
  /-- 第四号: 説明に、商品情報を記載した書面又は当該書面に記載すべき事項を電子計算機の映像面へ表示したものを
  用いたか。 -/
  «第十三条の三_書面又は映像面へ表示したものを用いた» : Ref «第十三条の三_情報の提供» → Bool
  /-- 第四号: 預金者等の説明の求めがあつたか。 -/
  «第十三条の三_預金者等の説明の求めがあつた» : Ref «第十三条の三_情報の提供» → Bool
  /-- 第四号: 求めに応じて説明したか。 -/
  «第十三条の三_求めに応じて説明した» : Ref «第十三条の三_情報の提供» → Bool
  /-- 第四号: 商品情報を記載した書面を交付したか。 -/
  «第十三条の三_商品情報を記載した書面を交付した» : Ref «第十三条の三_情報の提供» → Bool
  /-- 第五号: 預入れ時の払込金が満期時に全額返還される保証のないことその他当該商品に関する詳細な説明をしたか。 -/
  «第十三条の三_全額返還の保証のないことその他の詳細な説明をした» : Ref «第十三条の三_情報の提供» → Bool
  /-- 第六号: 当該基準及び方法並びに金利に関する情報を適切に提供したか（判断を要する。）。 -/
  «第十三条の三_基準及び方法並びに金利に関する情報を適切に提供した» : Ref «第十三条の三_情報の提供» → Bool
  /-- 第五号: その預金等と組み合わされた取引（組み合わされていなければ空）。 -/
  «第十三条の三_預金等と組み合わされた取引» : Ref «受け入れる金銭» → List (Ref «取引»)
  /-- 第五号: その預金等が、預入れ時の払込金が満期時に全額返還される保証のない商品であるか。 -/
  «第十三条の三_払込金が満期時に全額返還される保証のない» : Ref «受け入れる金銭» → Bool
  /-- 第六号: その預金等（変動金利預金）について、金利の設定の基準となる指標及び金利の設定の方法が定められて
  いるか。 -/
  «第十三条の三_変動金利預金の金利の設定の基準及び方法が定められている» : Ref «受け入れる金銭» → Bool
  /-- 第二項・第三項: その提供において、商品情報を電磁的方法により提供しようとするか。 -/
  «第十三条の三_商品情報を電磁的方法により提供しようとする» : Ref «第十三条の三_情報の提供» → Bool
  /-- 第三項: 電磁的方法により提供しようとする（した）日。 -/
  «第十三条の三_商品情報を電磁的方法により提供する日» : Ref «第十三条の三_情報の提供» → Date
  /-- 第二項・第四項: 商品情報を電磁的方法により提供したか。 -/
  «第十三条の三_商品情報を電磁的方法により提供した» : Ref «第十三条の三_情報の提供» → Bool
  /-- 第三項第一号: 銀行が当該預金者等に示した、使用する方法が第十九条第七項各号に掲げる方法であるか。 -/
  «第十三条の三_第十九条第七項各号に掲げる方法を使用する» :
    («銀行» : Ref «民法».«人») → («預金者等» : Ref «民法».«人») → Bool
  /-- 第三項第一号: 銀行が当該預金者等に示した、使用する方法（施行規則第十九条第七項各号の別）。 -/
  «第十三条の三_銀行が使用する方法» :
    («銀行» : Ref «民法».«人») → («預金者等» : Ref «民法».«人») → «第十九条第七項_方法»
  /-- 第三項第一号: 銀行が当該預金者等に、使用する方法の種類及び内容を示したか。 -/
  «第十三条の三_使用する方法の種類及び内容を示した» :
    («銀行» : Ref «民法».«人») → («預金者等» : Ref «民法».«人») → Bool
  /-- 第三項第二号: 銀行が当該預金者等に、ファイルへの記録の方式の種類及び内容を示したか。 -/
  «第十三条の三_ファイルへの記録の方式の種類及び内容を示した» :
    («銀行» : Ref «民法».«人») → («預金者等» : Ref «民法».«人») → Bool
  /-- 第三項: 銀行が当該預金者等の承諾を得た日（得ていなければ none）。 -/
  «第十三条の三_預金者等の承諾を得た日» :
    («銀行» : Ref «民法».«人») → («預金者等» : Ref «民法».«人») → Option Date
  /-- 第三項: 承諾が書面又は電磁的方法によるものであるか。 -/
  «第十三条の三_書面又は電磁的方法による承諾» :
    («銀行» : Ref «民法».«人») → («預金者等» : Ref «民法».«人») → Bool
  /-- 第四項: 当該預金者等から銀行に対し電磁的方法による提供を受けない旨の申出があつた日（なければ none）。 -/
  «第十三条の三_提供を受けない旨の申出があつた日» :
    («銀行» : Ref «民法».«人») → («預金者等» : Ref «民法».«人») → Option Date
  /-- 第四項: 申出が書面又は電磁的方法によるものであるか。 -/
  «第十三条の三_書面又は電磁的方法による申出» :
    («銀行» : Ref «民法».«人») → («預金者等» : Ref «民法».«人») → Bool
  /-- 第四項ただし書: 当該預金者等が再び第三項の規定による承諾をした日（なければ none）。 -/
  «第十三条の三_預金者等が再び承諾をした日» :
    («銀行» : Ref «民法».«人») → («預金者等» : Ref «民法».«人») → Option Date
  /-- 第五項: その者が金融サービスの提供及び利用環境の整備等に関する法律第十一条第二項に規定する預金等媒介業務を
  行う者であるか（同法は未符号化）。 -/
  «第十三条の三_預金等媒介業務を行う者である» : Ref «民法».«人» → Bool
attribute [provision "13_3/5", term "一の預金等に係る契約の締結について" en "in connection with the conclusion of a contract for a deposit"] «銀行法施行規則».«第十三条の三の事実».«第十三条の三_預金等についての情報の提供»
attribute [provision "13_3/5", term "情報の提供を行つた" en "person who provided the information"] «銀行法施行規則».«第十三条の三の事実».«第十三条の三_情報の提供を行つた者»
attribute [provision "13_3/1", term "預金者等に対する情報の提供" en "the depositor to whom the information is provided"] «銀行法施行規則».«第十三条の三の事実».«第十三条の三_情報の提供の相手方»
attribute [provision "13_3/1/1", term "主要な預金等（法第十二条の二第一項に規定する預金等をいう。以下同じ。）の金利の明示" en "has clearly indicated the interest rates of major deposits"] «銀行法施行規則».«第十三条の三の事実».«第十三条の三_主要な預金等の金利を明示した»
attribute [provision "13_3/1/2", term "取り扱う預金等に係る手数料の明示" en "has clearly indicated the fees for the deposits handled"] «銀行法施行規則».«第十三条の三の事実».«第十三条の三_取り扱う預金等に係る手数料を明示した»
attribute [provision "13_3/1/3", term "取り扱う預金等のうち預金保険法（昭和四十六年法律第三十四号）第五十三条に規定する保険金の支払の対象であるものの明示" en "has clearly indicated which of the deposits handled are covered by insurance payouts under Article 53 of the Deposit Insurance Act"] «銀行法施行規則».«第十三条の三の事実».«第十三条の三_保険金の支払の対象であるものを明示した»
attribute [provision "13_3/1/4", term "商品の内容に関する情報のうち次に掲げる事項（以下この条において「商品情報」という。）を記載した" en "what the document states of the product information"] «銀行法施行規則».«第十三条の三の事実».«第十三条の三_書面に記載した商品情報»
attribute [provision "13_3/1/4", term "書面又は当該書面に記載すべき事項を電子計算機の映像面へ表示したものを用いて" en "using the document or a display of its matters on a computer screen"] «銀行法施行規則».«第十三条の三の事実».«第十三条の三_書面又は映像面へ表示したものを用いた»
attribute [provision "13_3/1/4", term "預金者等の求め" en "the depositor has requested an explanation"] «銀行法施行規則».«第十三条の三の事実».«第十三条の三_預金者等の説明の求めがあつた»
attribute [provision "13_3/1/4", term "預金者等の求めに応じた説明" en "has given an explanation in response to the depositor's request"] «銀行法施行規則».«第十三条の三の事実».«第十三条の三_求めに応じて説明した»
attribute [provision "13_3/1/4", term "当該書面の交付" en "has delivered the document"] «銀行法施行規則».«第十三条の三の事実».«第十三条の三_商品情報を記載した書面を交付した»
attribute [provision "13_3/1/5", term "預入れ時の払込金が満期時に全額返還される保証のない商品" en "a product with no guarantee that the amount paid in at deposit will be returned in full at maturity"] «銀行法施行規則».«第十三条の三の事実».«第十三条の三_払込金が満期時に全額返還される保証のない»
attribute [provision "13_3/1/5", term "預入れ時の払込金が満期時に全額返還される保証のないことその他当該商品に関する詳細な説明" en "has given a detailed explanation of the product, including that there is no guarantee that the amount paid in at deposit will be returned in full at maturity"] «銀行法施行規則».«第十三条の三の事実».«第十三条の三_全額返還の保証のないことその他の詳細な説明をした»
attribute [provision "13_3/1/5", term "次に掲げるものと預金等との組合せ" en "combination of the following with the deposit"] «銀行法施行規則».«第十三条の三の事実».«第十三条の三_預金等と組み合わされた取引»
attribute [provision "13_3/1/6", term "当該基準及び方法並びに金利に関する情報の適切な提供" en "has appropriately provided the index, method and information on interest rates"] «銀行法施行規則».«第十三条の三の事実».«第十三条の三_基準及び方法並びに金利に関する情報を適切に提供した»
attribute [provision "13_3/1/6", term "変動金利預金の金利の設定の基準となる指標及び金利の設定の方法が定められている" en "an index and method for setting the interest rate of the floating-rate deposit are specified"] «銀行法施行規則».«第十三条の三の事実».«第十三条の三_変動金利預金の金利の設定の基準及び方法が定められている»
attribute [provision "13_3/3", term "前項の規定により商品情報を提供しようとする" en "intends to provide the product information under the preceding paragraph"] «銀行法施行規則».«第十三条の三の事実».«第十三条の三_商品情報を電磁的方法により提供しようとする»
attribute [provision "13_3/3", term "商品情報を提供" en "date of providing the product information (by electronic means)"] «銀行法施行規則».«第十三条の三の事実».«第十三条の三_商品情報を電磁的方法により提供する日»
attribute [provision "13_3/2", term "商品情報を電磁的方法により提供" en "has provided the product information by electronic means"] «銀行法施行規則».«第十三条の三の事実».«第十三条の三_商品情報を電磁的方法により提供した»
attribute [provision "13_3/3/1", term "第十九条第七項各号に掲げる方法" en "uses one of the methods listed in the items of Article 19(7)"] «銀行法施行規則».«第十三条の三の事実».«第十三条の三_第十九条第七項各号に掲げる方法を使用する»
attribute [provision "13_3/3/1", term "銀行が使用するもの" en "the one used by the bank"] «銀行法施行規則».«第十三条の三の事実».«第十三条の三_銀行が使用する方法»
attribute [provision "13_3/3", term "その用いる次に掲げる電磁的方法の種類及び内容を示し" en "has indicated the type and content of the electronic means used"] «銀行法施行規則».«第十三条の三の事実».«第十三条の三_使用する方法の種類及び内容を示した»
attribute [provision "13_3/3/2", term "ファイルへの記録の方式" en "has indicated the type and content of the file recording format"] «銀行法施行規則».«第十三条の三の事実».«第十三条の三_ファイルへの記録の方式の種類及び内容を示した»
attribute [provision "13_3/3", term "書面又は電磁的方法による承諾を得" en "date on which consent was obtained in writing or by electronic means"] «銀行法施行規則».«第十三条の三の事実».«第十三条の三_預金者等の承諾を得た日»
attribute [provision "13_3/3", term "書面又は電磁的方法による承諾" en "the consent is in writing or by electronic means"] «銀行法施行規則».«第十三条の三の事実».«第十三条の三_書面又は電磁的方法による承諾»
attribute [provision "13_3/4", term "当該預金者等から書面又は電磁的方法により電磁的方法による提供を受けない旨の申出があつた" en "date on which the depositor requested not to receive provision by electronic means"] «銀行法施行規則».«第十三条の三の事実».«第十三条の三_提供を受けない旨の申出があつた日»
attribute [provision "13_3/4", term "書面又は電磁的方法により" en "the request is in writing or by electronic means"] «銀行法施行規則».«第十三条の三の事実».«第十三条の三_書面又は電磁的方法による申出»
attribute [provision "13_3/4", term "当該預金者等が再び同項の規定による承諾をした" en "date on which the depositor again gave consent under the preceding paragraph"] «銀行法施行規則».«第十三条の三の事実».«第十三条の三_預金者等が再び承諾をした日»
attribute [provision "13_3/5", term "預金等媒介業務（同条第二項に規定する預金等媒介業務をいう。以下同じ。）を行う者" en "is a person engaged in deposit intermediation services"] «銀行法施行規則».«第十三条の三の事実».«第十三条の三_預金等媒介業務を行う者である»

/-- 本条の銀行が銀行である（法第二条第一項）。 -/
@[provision "13_3/1", term "銀行" en "bank"]
def «第十三条の三_銀行である» (w : «第十三条の三の事実») («銀行» : Ref «民法».«人») : Prop :=
  «銀行法».«銀行» w.«to銀行の事実» «銀行»

instance (w : «第十三条の三の事実») (b : Ref «民法».«人») : Decidable («第十三条の三_銀行である» w b) := by
  unfold «第十三条の三_銀行である»; infer_instance

/-- 当該受入れが法第十二条の二第一項の対象（預金等の受入れで特定預金等を除き、相手方はその金銭を預け入れた預金者等）
である。 -/
@[provision "13_3/1", term "預金者等" en "depositor, etc."]
def «第十三条の三_相手方が預金者等である受入れ» (w : «第十三条の三の事実») («預金者等» : Ref «民法».«人»)
    (r : Ref «受け入れる金銭») : Prop :=
  «第十二条の二第一項の対象となる受入れ» w.«to第十二条の二第一項の事実» «預金者等» r

instance (w : «第十三条の三の事実») (d : Ref «民法».«人») (r : Ref «受け入れる金銭») :
    Decidable («第十三条の三_相手方が預金者等である受入れ» w d r) := by
  unfold «第十三条の三_相手方が預金者等である受入れ»; infer_instance

/-- 情報の提供 e が、その預金等に係る契約の締結について、者 p が預金者等 d に対して行つたものである。 -/
@[provision "13_3/1", term "預金者等に対する情報の提供" en "provision of information to the depositor"]
def «第十三条の三_の行つた情報の提供» (w : «第十三条の三の事実») (p d : Ref «民法».«人»)
    (r : Ref «受け入れる金銭») (e : Ref «第十三条の三_情報の提供») : Prop :=
  e ∈ w.«第十三条の三_預金等についての情報の提供» r ∧ w.«第十三条の三_情報の提供を行つた者» e = p ∧
    w.«第十三条の三_情報の提供の相手方» e = d

instance (w : «第十三条の三の事実») (p d : Ref «民法».«人») (r : Ref «受け入れる金銭»)
    (e : Ref «第十三条の三_情報の提供») : Decidable («第十三条の三_の行つた情報の提供» w p d r e) := by
  unfold «第十三条の三_の行つた情報の提供»; infer_instance

/-- 第二項の効果を反映した事実（配管。文言はない。）: 第二項により当該書面を交付したものとみなされる提供 e について、
第一項第四号の書面の交付の事実を交付したものとして読む。第二項の規定（及びこれを準用する規定）が、第四号を判断する
前にこの事実に差し替える。 -/
@[provision "13_3/2", term "当該書面を交付したものとみなす" en "is deemed to have delivered the document"]
def «第十三条の三_書面を交付したものとみなした事実» (w : «第十三条の三の事実») (e : Ref «第十三条の三_情報の提供») :
    «第十三条の三の事実» :=
  { w with «第十三条の三_商品情報を記載した書面を交付した» := fun e' =>
      if e' = e then true else w.«第十三条の三_商品情報を記載した書面を交付した» e' }

/-! ## 第一項第一号〜第三号 -/

/-- 第一項第一号: 主要な預金等（法第十二条の二第一項に規定する預金等）の金利の明示。 -/
@[provision "13_3/1/1", term "主要な預金等（法第十二条の二第一項に規定する預金等をいう。以下同じ。）の金利の明示" en "clear indication of the interest rates of major deposits"]
def «第十三条の三第一項第一号» (w : «第十三条の三の事実») (e : Ref «第十三条の三_情報の提供») : Prop :=
  w.«第十三条の三_主要な預金等の金利を明示した» e = true

instance (w : «第十三条の三の事実») (e : Ref «第十三条の三_情報の提供») :
    Decidable («第十三条の三第一項第一号» w e) := by
  unfold «第十三条の三第一項第一号»; infer_instance

/-- 第一項第二号: 取り扱う預金等に係る手数料の明示。 -/
@[provision "13_3/1/2", term "取り扱う預金等に係る手数料の明示" en "clear indication of the fees for the deposits handled"]
def «第十三条の三第一項第二号» (w : «第十三条の三の事実») (e : Ref «第十三条の三_情報の提供») : Prop :=
  w.«第十三条の三_取り扱う預金等に係る手数料を明示した» e = true

instance (w : «第十三条の三の事実») (e : Ref «第十三条の三_情報の提供») :
    Decidable («第十三条の三第一項第二号» w e) := by
  unfold «第十三条の三第一項第二号»; infer_instance

/-- 第一項第三号: 取り扱う預金等のうち預金保険法第五十三条に規定する保険金の支払の対象であるものの明示。 -/
@[provision "13_3/1/3", term "取り扱う預金等のうち預金保険法（昭和四十六年法律第三十四号）第五十三条に規定する保険金の支払の対象であるものの明示" en "clear indication of which deposits handled are covered by insurance payouts under Article 53 of the Deposit Insurance Act"]
def «第十三条の三第一項第三号» (w : «第十三条の三の事実») (e : Ref «第十三条の三_情報の提供») : Prop :=
  w.«第十三条の三_保険金の支払の対象であるものを明示した» e = true

instance (w : «第十三条の三の事実») (e : Ref «第十三条の三_情報の提供») :
    Decidable («第十三条の三第一項第三号» w e) := by
  unfold «第十三条の三第一項第三号»; infer_instance

/-! ## 第一項第四号 商品情報 -/

/-- 第一項第四号イ: 名称（通称を含む。）。 -/
@[provision "13_3/1/4/1", term "名称（通称を含む。）" en "the name (including any common name)"]
def «第十三条の三第一項第四号イ» (d : «第十三条の三_商品情報の記載») : Prop :=
  d.«第十三条の三_名称を記載した» = true

instance (d : «第十三条の三_商品情報の記載») : Decidable («第十三条の三第一項第四号イ» d) := by
  unfold «第十三条の三第一項第四号イ»; infer_instance

/-- 第一項第四号ロ: 受入れの対象となる者の範囲。 -/
@[provision "13_3/1/4/2", term "受入れの対象となる者の範囲" en "the range of persons eligible for acceptance"]
def «第十三条の三第一項第四号ロ» (d : «第十三条の三_商品情報の記載») : Prop :=
  d.«第十三条の三_受入れの対象となる者の範囲を記載した» = true

instance (d : «第十三条の三_商品情報の記載») : Decidable («第十三条の三第一項第四号ロ» d) := by
  unfold «第十三条の三第一項第四号ロ»; infer_instance

/-- 第一項第四号ハ: 預入期間（自動継続扱いの有無を含む。）。 -/
@[provision "13_3/1/4/3", term "預入期間（自動継続扱いの有無を含む。）" en "the deposit period (including whether it is automatically renewed)"]
def «第十三条の三第一項第四号ハ» (d : «第十三条の三_商品情報の記載») : Prop :=
  d.«第十三条の三_預入期間を記載した» = true

instance (d : «第十三条の三_商品情報の記載») : Decidable («第十三条の三第一項第四号ハ» d) := by
  unfold «第十三条の三第一項第四号ハ»; infer_instance

/-- 第一項第四号ニ: 最低預入金額、預入単位その他の預入れに関する事項。 -/
@[provision "13_3/1/4/4", term "最低預入金額、預入単位その他の預入れに関する事項" en "the minimum deposit amount, deposit unit and other matters concerning deposits"]
def «第十三条の三第一項第四号ニ» (d : «第十三条の三_商品情報の記載») : Prop :=
  d.«第十三条の三_預入れに関する事項を記載した» = true

instance (d : «第十三条の三_商品情報の記載») : Decidable («第十三条の三第一項第四号ニ» d) := by
  unfold «第十三条の三第一項第四号ニ»; infer_instance

/-- 第一項第四号ホ: 払戻しの方法。 -/
@[provision "13_3/1/4/5", term "払戻しの方法" en "the method of withdrawal"]
def «第十三条の三第一項第四号ホ» (d : «第十三条の三_商品情報の記載») : Prop :=
  d.«第十三条の三_払戻しの方法を記載した» = true

instance (d : «第十三条の三_商品情報の記載») : Decidable («第十三条の三第一項第四号ホ» d) := by
  unfold «第十三条の三第一項第四号ホ»; infer_instance

/-- 第一項第四号ヘ: 利息の設定方法、支払方法、計算方法その他の利息に関する事項。 -/
@[provision "13_3/1/4/6", term "利息の設定方法、支払方法、計算方法その他の利息に関する事項" en "the method of setting, paying and calculating interest and other matters concerning interest"]
def «第十三条の三第一項第四号ヘ» (d : «第十三条の三_商品情報の記載») : Prop :=
  d.«第十三条の三_利息に関する事項を記載した» = true

instance (d : «第十三条の三_商品情報の記載») : Decidable («第十三条の三第一項第四号ヘ» d) := by
  unfold «第十三条の三第一項第四号ヘ»; infer_instance

/-- 第一項第四号ト: 手数料。 -/
@[provision "13_3/1/4/7", term "手数料" en "fees"]
def «第十三条の三第一項第四号ト» (d : «第十三条の三_商品情報の記載») : Prop :=
  d.«第十三条の三_手数料を記載した» = true

instance (d : «第十三条の三_商品情報の記載») : Decidable («第十三条の三第一項第四号ト» d) := by
  unfold «第十三条の三第一項第四号ト»; infer_instance

/-- 第一項第四号チ: 付加することのできる特約に関する事項。 -/
@[provision "13_3/1/4/8", term "付加することのできる特約に関する事項" en "matters concerning special agreements that may be added"]
def «第十三条の三第一項第四号チ» (d : «第十三条の三_商品情報の記載») : Prop :=
  d.«第十三条の三_付加することのできる特約に関する事項を記載した» = true

instance (d : «第十三条の三_商品情報の記載») : Decidable («第十三条の三第一項第四号チ» d) := by
  unfold «第十三条の三第一項第四号チ»; infer_instance

/-- 第一項第四号リ: 預入期間の中途での解約時の取扱い（利息及び手数料の計算方法を含む。）。 -/
@[provision "13_3/1/4/9", term "預入期間の中途での解約時の取扱い（利息及び手数料の計算方法を含む。）" en "the handling of cancellation during the deposit period (including the calculation of interest and fees)"]
def «第十三条の三第一項第四号リ» (d : «第十三条の三_商品情報の記載») : Prop :=
  d.«第十三条の三_中途解約時の取扱いを記載した» = true

instance (d : «第十三条の三_商品情報の記載») : Decidable («第十三条の三第一項第四号リ» d) := by
  unfold «第十三条の三第一項第四号リ»; infer_instance

/-- 第一項第四号ヌ(1): 指定銀行業務紛争解決機関（法第十二条の三第一項第一号）が存在する場合には、当該銀行が同号に
定める手続実施基本契約を締結する措置を講ずる当該手続実施基本契約の相手方である指定銀行業務紛争解決機関の商号又は
名称。 -/
@[provision "13_3/1/4/10/1", term "指定銀行業務紛争解決機関（法第十二条の三第一項第一号に規定する指定銀行業務紛争解決機関をいう。以下同じ。）が存在する場合当該銀行が同号に定める手続実施基本契約を締結する措置を講ずる当該手続実施基本契約の相手方である指定銀行業務紛争解決機関の商号又は名称" en "where a designated dispute resolution organization for banking business exists: the trade name or name of the organization that is the counterparty to the bank's basic contract for implementation of procedures"]
def «第十三条の三第一項第四号ヌ(1)» (z : «第十二条の三の事実») (d : «第十三条の三_商品情報の記載») : Prop :=
  «第十二条の三第一項第一号に掲げる場合» z →
    d.«第十三条の三_指定銀行業務紛争解決機関の商号又は名称を記載した» = true

instance (z : «第十二条の三の事実») (d : «第十三条の三_商品情報の記載») :
    Decidable («第十三条の三第一項第四号ヌ(1)» z d) := by
  unfold «第十三条の三第一項第四号ヌ(1)»; infer_instance

/-- 第一項第四号ヌ(2): 指定銀行業務紛争解決機関が存在しない場合には、当該銀行の法第十二条の三第一項第二号に定める
苦情処理措置及び紛争解決措置の内容。 -/
@[provision "13_3/1/4/10/2", term "指定銀行業務紛争解決機関が存在しない場合当該銀行の法第十二条の三第一項第二号に定める苦情処理措置及び紛争解決措置の内容" en "where no designated dispute resolution organization for banking business exists: the details of the bank's complaint processing and dispute resolution measures under Article 12-3(1)(ii) of the Act"]
def «第十三条の三第一項第四号ヌ(2)» (z : «第十二条の三の事実») (d : «第十三条の三_商品情報の記載») : Prop :=
  «第十二条の三第一項第二号に掲げる場合» z →
    d.«第十三条の三_苦情処理措置及び紛争解決措置の内容を記載した» = true

instance (z : «第十二条の三の事実») (d : «第十三条の三_商品情報の記載») :
    Decidable («第十三条の三第一項第四号ヌ(2)» z d) := by
  unfold «第十三条の三第一項第四号ヌ(2)»; infer_instance

/-- 第一項第四号ヌ: 次に掲げる場合の区分に応じ、それぞれ次に定める事項。 -/
@[provision "13_3/1/4/10", term "次に掲げる場合の区分に応じ、それぞれ次に定める事項" en "the matters specified below for each of the following cases"]
def «第十三条の三第一項第四号ヌ» (z : «第十二条の三の事実») (d : «第十三条の三_商品情報の記載») : Prop :=
  «第十三条の三第一項第四号ヌ(1)» z d ∧ «第十三条の三第一項第四号ヌ(2)» z d

instance (z : «第十二条の三の事実») (d : «第十三条の三_商品情報の記載») :
    Decidable («第十三条の三第一項第四号ヌ» z d) := by
  unfold «第十三条の三第一項第四号ヌ»; infer_instance

/-- 第一項第四号ル: その他預金等の預入れに関し参考となると認められる事項（判断を要する。）。 -/
@[provision "13_3/1/4/11", term "その他預金等の預入れに関し参考となると認められる事項" en "other matters deemed useful for making deposits" status "open"]
def «第十三条の三第一項第四号ル» (d : «第十三条の三_商品情報の記載») : Prop :=
  d.«第十三条の三_参考となると認められる事項を記載した» = true

instance (d : «第十三条の三_商品情報の記載») : Decidable («第十三条の三第一項第四号ル» d) := by
  unfold «第十三条の三第一項第四号ル»; infer_instance

/-- 第一項第四号: 商品の内容に関する情報のうち次に掲げる事項（イ〜ル。「商品情報」）をすべて記載した。 -/
@[provision "13_3/1/4", term "商品の内容に関する情報のうち次に掲げる事項（以下この条において「商品情報」という。）を記載した" en "stating the matters of information on the content of the product listed below (product information)"]
def «第十三条の三_商品情報を記載した» (w : «第十三条の三の事実») (e : Ref «第十三条の三_情報の提供») : Prop :=
  «第十三条の三第一項第四号イ» (w.«第十三条の三_書面に記載した商品情報» e) ∧
    «第十三条の三第一項第四号ロ» (w.«第十三条の三_書面に記載した商品情報» e) ∧
    «第十三条の三第一項第四号ハ» (w.«第十三条の三_書面に記載した商品情報» e) ∧
    «第十三条の三第一項第四号ニ» (w.«第十三条の三_書面に記載した商品情報» e) ∧
    «第十三条の三第一項第四号ホ» (w.«第十三条の三_書面に記載した商品情報» e) ∧
    «第十三条の三第一項第四号ヘ» (w.«第十三条の三_書面に記載した商品情報» e) ∧
    «第十三条の三第一項第四号ト» (w.«第十三条の三_書面に記載した商品情報» e) ∧
    «第十三条の三第一項第四号チ» (w.«第十三条の三_書面に記載した商品情報» e) ∧
    «第十三条の三第一項第四号リ» (w.«第十三条の三_書面に記載した商品情報» e) ∧
    «第十三条の三第一項第四号ヌ» w.«to第十二条の三の事実» (w.«第十三条の三_書面に記載した商品情報» e) ∧
    «第十三条の三第一項第四号ル» (w.«第十三条の三_書面に記載した商品情報» e)

instance (w : «第十三条の三の事実») (e : Ref «第十三条の三_情報の提供») :
    Decidable («第十三条の三_商品情報を記載した» w e) := by
  unfold «第十三条の三_商品情報を記載した»; infer_instance

/-- 第一項第四号: 商品情報を記載した書面又は当該書面に記載すべき事項を電子計算機の映像面へ表示したものを用いて行う
預金者等の求めに応じた説明及び当該書面の交付。第二項により交付したものとみなされる場合は、同項の規定が
`«第十三条の三_書面を交付したものとみなした事実»` に差し替えて本号を判断する。 -/
@[provision "13_3/1/4", term "商品の内容に関する情報のうち次に掲げる事項（以下この条において「商品情報」という。）を記載した書面又は当該書面に記載すべき事項を電子計算機の映像面へ表示したものを用いて行う預金者等の求めに応じた説明及び当該書面の交付" en "explanation at the depositor's request using a document stating the product information or a computer-screen display of its matters, and delivery of the document"]
def «第十三条の三第一項第四号» (w : «第十三条の三の事実») (e : Ref «第十三条の三_情報の提供») : Prop :=
  «第十三条の三_商品情報を記載した» w e ∧
    w.«第十三条の三_書面又は映像面へ表示したものを用いた» e = true ∧
    (w.«第十三条の三_預金者等の説明の求めがあつた» e = true → w.«第十三条の三_求めに応じて説明した» e = true) ∧
    w.«第十三条の三_商品情報を記載した書面を交付した» e = true

instance (w : «第十三条の三の事実») (e : Ref «第十三条の三_情報の提供») :
    Decidable («第十三条の三第一項第四号» w e) := by
  unfold «第十三条の三第一項第四号»; infer_instance

/-! ## 第一項第五号 -/

/-- 第一項第五号イ: 市場デリバティブ取引（金融商品取引法第二条第二十一項）又は外国市場デリバティブ取引（同条
第二十三項）のうち有価証券関連デリバティブ取引に該当するもの以外のもの（施行規則第三十四条の二の二十六第十三号イと
同文）。 -/
@[provision "13_3/1/5/1", term "市場デリバティブ取引（金融商品取引法第二条第二十一項に規定する市場デリバティブ取引をいう。以下同じ。）又は外国市場デリバティブ取引（同条第二十三項に規定する外国市場デリバティブ取引をいう。以下同じ。）のうち有価証券関連デリバティブ取引に該当するもの以外のもの" en "market or foreign market derivative transactions other than securities-related derivative transactions"]
def «第十三条の三第一項第五号イ» (w : «第三十四条の二の二十六の組み合わされる取引の事実») (t : Ref «取引») : Prop :=
  «第三十四条の二の二十六第十三号イの取引» w t

instance (w : «第三十四条の二の二十六の組み合わされる取引の事実») (t : Ref «取引») :
    Decidable («第十三条の三第一項第五号イ» w t) := by
  unfold «第十三条の三第一項第五号イ»; infer_instance

/-- 第一項第五号ロ: 法第十条第二項第十四号に規定する金融等デリバティブ取引。 -/
@[provision "13_3/1/5/2", term "法第十条第二項第十四号に規定する金融等デリバティブ取引" en "financial derivative transactions under Article 10(2)(xiv) of the Act"]
def «第十三条の三第一項第五号ロ» (w : «第三十四条の二の二十六の組み合わされる取引の事実») (t : Ref «取引») : Prop :=
  «第三十四条の二の二十六第十三号ロの取引» w t

instance (w : «第三十四条の二の二十六の組み合わされる取引の事実») (t : Ref «取引») :
    Decidable («第十三条の三第一項第五号ロ» w t) := by
  unfold «第十三条の三第一項第五号ロ»; infer_instance

/-- 第一項第五号ハ: 先物外国為替取引。 -/
@[provision "13_3/1/5/3", term "先物外国為替取引" en "forward foreign exchange transactions"]
def «第十三条の三第一項第五号ハ» (w : «第三十四条の二の二十六の組み合わされる取引の事実») (t : Ref «取引») : Prop :=
  «第三十四条の二の二十六第十三号ハの取引» w t

instance (w : «第三十四条の二の二十六の組み合わされる取引の事実») (t : Ref «取引») :
    Decidable («第十三条の三第一項第五号ハ» w t) := by
  unfold «第十三条の三第一項第五号ハ»; infer_instance

/-- 第一項第五号ニ: 有価証券関連デリバティブ取引（金融商品取引法第二条第二十一項第一号に掲げる取引及び外国金融商品
市場における同号に掲げる取引と類似の取引を除く。）。 -/
@[provision "13_3/1/5/4", term "有価証券関連デリバティブ取引（金融商品取引法第二条第二十一項第一号に掲げる取引及び外国金融商品市場（同条第八項第三号ロに規定する外国金融商品市場をいう。以下同じ。）における同条第二十一項第一号に掲げる取引と類似の取引を除く。）" en "securities-related derivative transactions (excluding transactions under Article 2(21)(i) of the FIEA and similar transactions on foreign financial instruments markets)"]
def «第十三条の三第一項第五号ニ» (w : «第三十四条の二の二十六の組み合わされる取引の事実») (t : Ref «取引») : Prop :=
  «第三十四条の二の二十六第十三号ニの取引» w t

instance (w : «第三十四条の二の二十六の組み合わされる取引の事実») (t : Ref «取引») :
    Decidable («第十三条の三第一項第五号ニ» w t) := by
  unfold «第十三条の三第一項第五号ニ»; infer_instance

/-- 第一項第五号ホ括弧書: 有価証券の金融商品取引法第二条第一項各号の区分（国債証券等の判断に用いる。）。 -/
@[provision "13_3/1/5/5", term "同条第一項第一号及び第二号に掲げる有価証券並びに同項第三号及び第五号に掲げる有価証券" en "securities listed in Article 2(1)(i), (ii), (iii) and (v) of the FIEA"]
inductive «第十三条の三_国債証券等の判断に用いる有価証券の区分» where
  /-- 金融商品取引法第二条第一項第一号に掲げる有価証券。 -/
  | «第二条第一項第一号»
  /-- 同項第二号に掲げる有価証券。 -/
  | «第二条第一項第二号»
  /-- 同項第三号に掲げる有価証券。 -/
  | «第二条第一項第三号»
  /-- 同項第五号に掲げる有価証券。 -/
  | «第二条第一項第五号»
  deriving Repr, DecidableEq
attribute [provision "13_3/1/5/5", term "同条第一項第一号" en "item (i) of Article 2(1)"] «銀行法施行規則».«第十三条の三_国債証券等の判断に用いる有価証券の区分».«第二条第一項第一号»
attribute [provision "13_3/1/5/5", term "第二号" en "item (ii)"] «銀行法施行規則».«第十三条の三_国債証券等の判断に用いる有価証券の区分».«第二条第一項第二号»
attribute [provision "13_3/1/5/5", term "同項第三号" en "item (iii) of that paragraph"] «銀行法施行規則».«第十三条の三_国債証券等の判断に用いる有価証券の区分».«第二条第一項第三号»
attribute [provision "13_3/1/5/5", term "第五号" en "item (v)"] «銀行法施行規則».«第十三条の三_国債証券等の判断に用いる有価証券の区分».«第二条第一項第五号»

/-- 第一項第五号ホ括弧書: 「国債証券等」とは、金融商品取引法第二条第一項第一号及び第二号に掲げる有価証券並びに
同項第三号及び第五号に掲げる有価証券（政府が元本の償還及び利息の支払について保証しているものに限る。）をいう
（以下同じ。）。政府が元本の償還及び利息の支払について保証しているかはその有価証券の事実（法第十条の状況の
`«政府が元本の償還及び利息の支払について保証している»`）で読む。 -/
@[provision "13_3/1/5/5", term "同条第一項第一号及び第二号に掲げる有価証券並びに同項第三号及び第五号に掲げる有価証券（政府が元本の償還及び利息の支払について保証しているものに限る。）（第十三条の五第一項第二号、第十四条の十一の二十六第十三号ホ及び第三十四条の五十三の十二第十三号ホにおいて「国債証券等」という" en "national government bond certificates, etc."]
def «第十三条の三_国債証券等» (w : «第十条の事実») (s : Ref «有価証券又は金銭債権»)
    (k : «第十三条の三_国債証券等の判断に用いる有価証券の区分») : Prop :=
  match k with
  | .«第二条第一項第一号» => True
  | .«第二条第一項第二号» => True
  | .«第二条第一項第三号» => w.«政府が元本の償還及び利息の支払について保証している» s = true
  | .«第二条第一項第五号» => w.«政府が元本の償還及び利息の支払について保証している» s = true

instance (w : «第十条の事実») (s : Ref «有価証券又は金銭債権») (k : «第十三条の三_国債証券等の判断に用いる有価証券の区分») :
    Decidable («第十三条の三_国債証券等» w s k) := by
  unfold «第十三条の三_国債証券等»; cases k <;> infer_instance

/-- 第一項第五号ホ: 金融商品取引法第二条第二十一項第一号に掲げる取引又は外国金融商品市場における同号に掲げる取引と
類似の取引（国債証券等並びに同法第二条第一項第十七号に掲げる有価証券のうち同項第一号の性質を有するものに係るものに
限る。）。 -/
@[provision "13_3/1/5/5", term "金融商品取引法第二条第二十一項第一号に掲げる取引又は外国金融商品市場における同号に掲げる取引と類似の取引（同条第一項第一号及び第二号に掲げる有価証券並びに同項第三号及び第五号に掲げる有価証券（政府が元本の償還及び利息の支払について保証しているものに限る。）（第十三条の五第一項第二号、第十四条の十一の二十六第十三号ホ及び第三十四条の五十三の十二第十三号ホにおいて「国債証券等」という。）並びに同法第二条第一項第十七号に掲げる有価証券のうち同項第一号の性質を有するものに係るものに限る。）" en "transactions under Article 2(21)(i) of the FIEA or similar transactions on foreign financial instruments markets, limited to those on national government bond certificates, etc. and certain foreign securities"]
def «第十三条の三第一項第五号ホ» (w : «第三十四条の二の二十六の組み合わされる取引の事実») (t : Ref «取引») : Prop :=
  «第三十四条の二の二十六第十三号ホの取引» w t

instance (w : «第三十四条の二の二十六の組み合わされる取引の事実») (t : Ref «取引») :
    Decidable («第十三条の三第一項第五号ホ» w t) := by
  unfold «第十三条の三第一項第五号ホ»; infer_instance

/-- 第一項第五号: 次に掲げるもの（イ〜ホ）のいずれかに当たる取引。 -/
@[provision "13_3/1/5", term "次に掲げるもの" en "the following"]
def «第十三条の三第一項第五号に掲げるもの» (w : «第三十四条の二の二十六の組み合わされる取引の事実»)
    (t : Ref «取引») : Prop :=
  «第十三条の三第一項第五号イ» w t ∨ «第十三条の三第一項第五号ロ» w t ∨ «第十三条の三第一項第五号ハ» w t ∨
    «第十三条の三第一項第五号ニ» w t ∨ «第十三条の三第一項第五号ホ» w t

instance (w : «第三十四条の二の二十六の組み合わされる取引の事実») (t : Ref «取引») :
    Decidable («第十三条の三第一項第五号に掲げるもの» w t) := by
  unfold «第十三条の三第一項第五号に掲げるもの»; infer_instance

/-- 第一項第五号: 第五号に掲げるものと預金等との組合せによる預入れ時の払込金が満期時に全額返還される保証のない商品を
取り扱う場合（その預金等がその商品である。）。 -/
@[provision "13_3/1/5", term "次に掲げるものと預金等との組合せによる預入れ時の払込金が満期時に全額返還される保証のない商品を取り扱う" en "handles a product combining the following with deposits that carries no guarantee of full return at maturity of the amount paid in"]
def «第十三条の三第一項第五号の商品を取り扱う» (w : «第十三条の三の事実») (r : Ref «受け入れる金銭») : Prop :=
  (∃ t ∈ w.«第十三条の三_預金等と組み合わされた取引» r,
      «第十三条の三第一項第五号に掲げるもの» w.«to第三十四条の二の二十六の組み合わされる取引の事実» t) ∧
    w.«第十三条の三_払込金が満期時に全額返還される保証のない» r = true

instance (w : «第十三条の三の事実») (r : Ref «受け入れる金銭») :
    Decidable («第十三条の三第一項第五号の商品を取り扱う» w r) := by
  unfold «第十三条の三第一項第五号の商品を取り扱う»; infer_instance

/-- 第一項第五号: その商品を取り扱う場合には、預入れ時の払込金が満期時に全額返還される保証のないことその他当該商品に
関する詳細な説明。 -/
@[provision "13_3/1/5", term "次に掲げるものと預金等との組合せによる預入れ時の払込金が満期時に全額返還される保証のない商品を取り扱う場合には、預入れ時の払込金が満期時に全額返還される保証のないことその他当該商品に関する詳細な説明" en "where such a product is handled, a detailed explanation of it, including that there is no guarantee of full return at maturity"]
def «第十三条の三第一項第五号» (w : «第十三条の三の事実») (r : Ref «受け入れる金銭»)
    (e : Ref «第十三条の三_情報の提供») : Prop :=
  «第十三条の三第一項第五号の商品を取り扱う» w r →
    w.«第十三条の三_全額返還の保証のないことその他の詳細な説明をした» e = true

instance (w : «第十三条の三の事実») (r : Ref «受け入れる金銭») (e : Ref «第十三条の三_情報の提供») :
    Decidable («第十三条の三第一項第五号» w r e) := by
  unfold «第十三条の三第一項第五号»; infer_instance

/-! ## 第一項第六号 -/

/-- 第一項第六号: 当該基準及び方法並びに金利に関する情報の適切な提供（「適切な」は判断を要する。）。 -/
@[provision "13_3/1/6", term "当該基準及び方法並びに金利に関する情報の適切な提供" en "appropriate provision of the index, method and information on interest rates" status "open"]
def «第十三条の三第一項第六号_金利に関する情報の適切な提供» (w : «第十三条の三の事実»)
    (e : Ref «第十三条の三_情報の提供») : Prop :=
  w.«第十三条の三_基準及び方法並びに金利に関する情報を適切に提供した» e = true

instance (w : «第十三条の三の事実») (e : Ref «第十三条の三_情報の提供») :
    Decidable («第十三条の三第一項第六号_金利に関する情報の適切な提供» w e) := by
  unfold «第十三条の三第一項第六号_金利に関する情報の適切な提供»; infer_instance

/-- 第一項第六号: 変動金利預金の金利の設定の基準となる指標及び金利の設定の方法が定められている場合にあつては、当該
基準及び方法並びに金利に関する情報の適切な提供。 -/
@[provision "13_3/1/6", term "変動金利預金の金利の設定の基準となる指標及び金利の設定の方法が定められている場合にあつては、当該基準及び方法並びに金利に関する情報の適切な提供" en "where an index and method for setting a floating-rate deposit's interest rate are specified, appropriate provision of them and of interest-rate information"]
def «第十三条の三第一項第六号» (w : «第十三条の三の事実») (r : Ref «受け入れる金銭»)
    (e : Ref «第十三条の三_情報の提供») : Prop :=
  w.«第十三条の三_変動金利預金の金利の設定の基準及び方法が定められている» r = true →
    «第十三条の三第一項第六号_金利に関する情報の適切な提供» w e

instance (w : «第十三条の三の事実») (r : Ref «受け入れる金銭») (e : Ref «第十三条の三_情報の提供») :
    Decidable («第十三条の三第一項第六号» w r e) := by
  unfold «第十三条の三第一項第六号»; infer_instance

/-- 第一項各号: 預金等 r についての一の情報の提供 e が、第一項各号に掲げる方法（第一号〜第六号のすべて）によるもので
ある（第四号の書面の交付が第二項によりみなされる場合は、呼ぶ規定が `«第十三条の三_書面を交付したものとみなした事実»` を
渡す。）。 -/
@[provision "13_3/1", term "次に掲げる方法" en "the following methods"]
def «第十三条の三第一項各号に掲げる方法による提供» (w : «第十三条の三の事実») (r : Ref «受け入れる金銭»)
    (e : Ref «第十三条の三_情報の提供») : Prop :=
  «第十三条の三第一項第一号» w e ∧ «第十三条の三第一項第二号» w e ∧ «第十三条の三第一項第三号» w e ∧
    «第十三条の三第一項第四号» w e ∧ «第十三条の三第一項第五号» w r e ∧
    «第十三条の三第一項第六号» w r e

instance (w : «第十三条の三の事実») (r : Ref «受け入れる金銭») (e : Ref «第十三条の三_情報の提供») :
    Decidable («第十三条の三第一項各号に掲げる方法による提供» w r e) := by
  unfold «第十三条の三第一項各号に掲げる方法による提供»; infer_instance

/-! ## 第三項 -/

-- lint: allow reference 13_3/3 「前項の規定により商品情報を提供しようとするとき」は提供しようとする事実（`«第十三条の三_商品情報を電磁的方法により提供しようとする»`）で読む。前項の定義はみなしの効果で、それ自体が本項の承諾を要件とするので呼べば循環する。

/-- 第三項第一号: 第十九条第七項各号に掲げる方法のうち銀行が使用するもの（その種類及び内容を当該預金者等に
示した。）。 -/
@[provision "13_3/3/1", term "第十九条第七項各号に掲げる方法のうち銀行が使用するもの" en "methods listed in Article 19(7) used by the bank"]
def «第十三条の三第三項第一号» (w : «第十三条の三の事実») («銀行» «預金者等» : Ref «民法».«人») : Prop :=
  w.«第十三条の三_第十九条第七項各号に掲げる方法を使用する» «銀行» «預金者等» = true ∧
    («第十九条第七項第一号» (w.«第十三条の三_銀行が使用する方法» «銀行» «預金者等») ∨
      w.«第十三条の三_銀行が使用する方法» «銀行» «預金者等» = .«第二号の方法») ∧
    w.«第十三条の三_使用する方法の種類及び内容を示した» «銀行» «預金者等» = true

instance (w : «第十三条の三の事実») (b d : Ref «民法».«人») : Decidable («第十三条の三第三項第一号» w b d) := by
  unfold «第十三条の三第三項第一号»; infer_instance

/-- 第三項第二号: ファイルへの記録の方式（その種類及び内容を当該預金者等に示した。）。 -/
@[provision "13_3/3/2", term "ファイルへの記録の方式" en "the file recording format"]
def «第十三条の三第三項第二号» (w : «第十三条の三の事実») («銀行» «預金者等» : Ref «民法».«人») : Prop :=
  w.«第十三条の三_ファイルへの記録の方式の種類及び内容を示した» «銀行» «預金者等» = true

instance (w : «第十三条の三の事実») (b d : Ref «民法».«人») : Decidable («第十三条の三第三項第二号» w b d) := by
  unfold «第十三条の三第三項第二号»; infer_instance

/-- 第三項: あらかじめ（提供 e により電磁的方法で提供する日までに）、銀行が当該預金者等に対し、その用いる第一号・
第二号の電磁的方法の種類及び内容を示し、書面又は電磁的方法による承諾を得た。 -/
@[provision "13_3/3", term "あらかじめ、当該預金者等に対し、その用いる次に掲げる電磁的方法の種類及び内容を示し、書面又は電磁的方法による承諾を得" en "in advance indicated to the depositor the type and content of the electronic means used and obtained consent in writing or by electronic means"]
def «第十三条の三第三項_承諾を得た» (w : «第十三条の三の事実») («銀行» «預金者等» : Ref «民法».«人»)
    (e : Ref «第十三条の三_情報の提供») : Prop :=
  «第十三条の三第三項第一号» w «銀行» «預金者等» ∧ «第十三条の三第三項第二号» w «銀行» «預金者等» ∧
    w.«第十三条の三_書面又は電磁的方法による承諾» «銀行» «預金者等» = true ∧
    ∃ c ∈ (w.«第十三条の三_預金者等の承諾を得た日» «銀行» «預金者等»).toList,
      (Deadline.inAdvanceOf (w.«第十三条の三_商品情報を電磁的方法により提供する日» e)).metBy c false = true

instance (w : «第十三条の三の事実») (b d : Ref «民法».«人») (e : Ref «第十三条の三_情報の提供») :
    Decidable («第十三条の三第三項_承諾を得た» w b d e) := by
  unfold «第十三条の三第三項_承諾を得た»; infer_instance

/-- 第三項: 銀行は、前項の規定により商品情報を提供しようとするときは、あらかじめ、当該預金者等に対し、その用いる
電磁的方法の種類及び内容を示し、書面又は電磁的方法による承諾を得なければならない。預金等 r について銀行が当該預金者等
に対して行う提供 e で電磁的方法によろうとするものについて、銀行が当該預金者等に対して負う。 -/
@[provision "13_3/3", term "銀行は、前項の規定により商品情報を提供しようとするときは、あらかじめ、当該預金者等に対し、その用いる次に掲げる電磁的方法の種類及び内容を示し、書面又は電磁的方法による承諾を得なければならない" en "a bank intending to provide product information under the preceding paragraph must in advance indicate the type and content of the electronic means used and obtain consent in writing or by electronic means"]
def «第十三条の三第三項_承諾を得る義務» (w : «第十三条の三の事実») («銀行» «預金者等» : Ref «民法».«人»)
    (r : Ref «受け入れる金銭») (e : Ref «第十三条の三_情報の提供») :
    Option (Duty «民法».«人» «国家行政組織法».«行政機関») :=
  if «第十三条の三_銀行である» w «銀行» ∧ «第十三条の三_相手方が預金者等である受入れ» w «預金者等» r ∧
      «第十三条の三_の行つた情報の提供» w «銀行» «預金者等» r e ∧
      w.«第十三条の三_商品情報を電磁的方法により提供しようとする» e = true then
    some {
      obligor := .person «銀行»
      owedTo := .person «預金者等»
      deadline := .inAdvanceOf (w.«第十三条の三_商品情報を電磁的方法により提供する日» e) }
  else none

/-- 第三項の義務を満たす（義務が生じない場合を含む。）。 -/
@[provision "13_3/3"]
def «第十三条の三第三項_承諾を得る義務を満たす» (w : «第十三条の三の事実») («銀行» «預金者等» : Ref «民法».«人»)
    (r : Ref «受け入れる金銭») (e : Ref «第十三条の三_情報の提供») : Prop :=
  ∀ _d ∈ («第十三条の三第三項_承諾を得る義務» w «銀行» «預金者等» r e).toList,
    «第十三条の三第三項_承諾を得た» w «銀行» «預金者等» e

instance (w : «第十三条の三の事実») (b d : Ref «民法».«人») (r : Ref «受け入れる金銭»)
    (e : Ref «第十三条の三_情報の提供») : Decidable («第十三条の三第三項_承諾を得る義務を満たす» w b d r e) := by
  unfold «第十三条の三第三項_承諾を得る義務を満たす»; infer_instance

/-! ## 第四項 -/

/-- 第四項ただし書: 当該預金者等が、申出の後、提供 e により電磁的方法で提供する日までに再び前項の規定による承諾を
した。 -/
@[provision "13_3/4", term "当該預金者等が再び同項の規定による承諾をした" en "the depositor has again given consent under the preceding paragraph"]
def «第十三条の三第四項ただし書_再び承諾をした» (w : «第十三条の三の事実») («銀行» «預金者等» : Ref «民法».«人»)
    (e : Ref «第十三条の三_情報の提供») : Prop :=
  ∃ s ∈ (w.«第十三条の三_提供を受けない旨の申出があつた日» «銀行» «預金者等»).toList,
    ∃ r ∈ (w.«第十三条の三_預金者等が再び承諾をした日» «銀行» «預金者等»).toList,
      s ≤ r ∧ r ≤ w.«第十三条の三_商品情報を電磁的方法により提供する日» e

instance (w : «第十三条の三の事実») (b d : Ref «民法».«人») (e : Ref «第十三条の三_情報の提供») :
    Decidable («第十三条の三第四項ただし書_再び承諾をした» w b d e) := by
  unfold «第十三条の三第四項ただし書_再び承諾をした»; infer_instance

/-- 第四項: 前項の規定による承諾を得た銀行は、当該預金者等から書面又は電磁的方法により電磁的方法による提供を受けない
旨の申出があつたときは、当該預金者等に対し、商品情報の提供を電磁的方法によつてしてはならない。ただし、当該預金者等が
再び同項の規定による承諾をした場合は、この限りでない。提供 e について電磁的方法による提供が禁止されている。 -/
@[provision "13_3/4", term "当該預金者等から書面又は電磁的方法により電磁的方法による提供を受けない旨の申出があつたときは、当該預金者等に対し、商品情報の提供を電磁的方法によつてしてはならない。ただし、当該預金者等が再び同項の規定による承諾をした場合は、この限りでない" en "when the depositor has requested not to receive provision by electronic means, product information must not be provided to it by electronic means, unless it has again given consent"]
def «第十三条の三第四項_電磁的方法による提供をしてはならない» (w : «第十三条の三の事実»)
    («銀行» «預金者等» : Ref «民法».«人») (r : Ref «受け入れる金銭») (e : Ref «第十三条の三_情報の提供») : Prop :=
  unless'
    («第十三条の三_銀行である» w «銀行» ∧ «第十三条の三_相手方が預金者等である受入れ» w «預金者等» r ∧
      «第十三条の三第三項_承諾を得た» w «銀行» «預金者等» e ∧
      w.«第十三条の三_書面又は電磁的方法による申出» «銀行» «預金者等» = true ∧
      ∃ s ∈ (w.«第十三条の三_提供を受けない旨の申出があつた日» «銀行» «預金者等»).toList,
        s ≤ w.«第十三条の三_商品情報を電磁的方法により提供する日» e)
    («第十三条の三第四項ただし書_再び承諾をした» w «銀行» «預金者等» e)

instance (w : «第十三条の三の事実») (b d : Ref «民法».«人») (r : Ref «受け入れる金銭»)
    (e : Ref «第十三条の三_情報の提供») :
    Decidable («第十三条の三第四項_電磁的方法による提供をしてはならない» w b d r e) := by
  unfold «第十三条の三第四項_電磁的方法による提供をしてはならない»; infer_instance

/-- 第四項: 禁止に違反して、当該預金者等に対し電磁的方法により商品情報を提供した。 -/
@[provision "13_3/4", term "前項の規定による承諾を得た銀行は、当該預金者等から書面又は電磁的方法により電磁的方法による提供を受けない旨の申出があつたときは、当該預金者等に対し、商品情報の提供を電磁的方法によつてしてはならない。ただし、当該預金者等が再び同項の規定による承諾をした場合は、この限りでない" en "a bank that obtained consent must not provide product information by electronic means to a depositor who requested not to receive it so, unless consent is given again (violated)"]
def «第十三条の三第四項_違反» (w : «第十三条の三の事実») («銀行» «預金者等» : Ref «民法».«人»)
    (r : Ref «受け入れる金銭») (e : Ref «第十三条の三_情報の提供») : Prop :=
  «第十三条の三第四項_電磁的方法による提供をしてはならない» w «銀行» «預金者等» r e ∧
    «第十三条の三_の行つた情報の提供» w «銀行» «預金者等» r e ∧
    w.«第十三条の三_商品情報を電磁的方法により提供した» e = true

instance (w : «第十三条の三の事実») (b d : Ref «民法».«人») (r : Ref «受け入れる金銭»)
    (e : Ref «第十三条の三_情報の提供») : Decidable («第十三条の三第四項_違反» w b d r e) := by
  unfold «第十三条の三第四項_違反»; infer_instance

/-! ## 第二項 -/

/-- 第二項: 銀行は、前項第四号の規定による書面の交付に代えて、次項で定めるところにより、当該預金者等の承諾を得て、
商品情報を電磁的方法により提供することができる。この場合において、当該銀行は、当該書面を交付したものとみなす。
提供 e において電磁的方法により提供した情報は、前項第四号の書面に記載すべき商品情報（イ〜ル）である。 -/
@[provision "13_3/2", term "銀行は、前項第四号の規定による書面の交付に代えて、次項で定めるところにより、当該預金者等の承諾を得て、商品情報を電磁的方法により提供することができる。この場合において、当該銀行は、当該書面を交付したものとみなす" en "a bank may, in place of delivering the document, provide the product information by electronic means with the depositor's consent, and is then deemed to have delivered the document"]
def «第十三条の三第二項_書面を交付したものとみなす» (w : «第十三条の三の事実») («銀行» «預金者等» : Ref «民法».«人»)
    (r : Ref «受け入れる金銭») (e : Ref «第十三条の三_情報の提供») : Prop :=
  «第十三条の三_銀行である» w «銀行» ∧ «第十三条の三_相手方が預金者等である受入れ» w «預金者等» r ∧
    «第十三条の三_の行つた情報の提供» w «銀行» «預金者等» r e ∧
    w.«第十三条の三_商品情報を電磁的方法により提供した» e = true ∧
    «第十三条の三_商品情報を記載した» w e ∧
    w.«第十三条の三_第十九条第七項各号に掲げる方法を使用する» «銀行» «預金者等» = true ∧
    «第十三条の三第三項_承諾を得た» w «銀行» «預金者等» e ∧
    ¬ «第十三条の三第四項_電磁的方法による提供をしてはならない» w «銀行» «預金者等» r e

instance (w : «第十三条の三の事実») (b d : Ref «民法».«人») (r : Ref «受け入れる金銭»)
    (e : Ref «第十三条の三_情報の提供») : Decidable («第十三条の三第二項_書面を交付したものとみなす» w b d r e) := by
  unfold «第十三条の三第二項_書面を交付したものとみなす»; infer_instance

/-! ## 第一項 銀行の提供 -/

/-- 第一項: 銀行が当該預金者等に対し、預金等 r について第一項各号に掲げる方法により情報の提供を行つた（第四号の書面の
交付は第二項のみなしを含む。）。 -/
@[provision "13_3/1", term "次に掲げる方法により行う" en "provides by the following methods"]
def «第十三条の三第一項_銀行が各号に掲げる方法により提供した» (w : «第十三条の三の事実»)
    («銀行» «預金者等» : Ref «民法».«人») (r : Ref «受け入れる金銭») : Prop :=
  ∃ e ∈ w.«第十三条の三_預金等についての情報の提供» r,
    «第十三条の三_の行つた情報の提供» w «銀行» «預金者等» r e ∧
    «第十三条の三第一項各号に掲げる方法による提供»
      (if «第十三条の三第二項_書面を交付したものとみなす» w «銀行» «預金者等» r e then
        «第十三条の三_書面を交付したものとみなした事実» w e else w) r e

instance (w : «第十三条の三の事実») (b d : Ref «民法».«人») (r : Ref «受け入れる金銭») :
    Decidable («第十三条の三第一項_銀行が各号に掲げる方法により提供した» w b d r) := by
  unfold «第十三条の三第一項_銀行が各号に掲げる方法により提供した»; infer_instance

/-! ## 第五項 -/

-- PLACEHOLDER 412AC0000000101:11/2 «第十三条の三_預金等媒介業務を行う者»
/-- 第五項: 預金等媒介業務（金融サービスの提供及び利用環境の整備等に関する法律第十一条第二項）を行う者である
（同法は未符号化）。 -/
@[provision "13_3/5", term "預金等媒介業務（同条第二項に規定する預金等媒介業務をいう。以下同じ。）を行う者" en "person engaged in deposit intermediation services" status "external"]
def «第十三条の三_預金等媒介業務を行う者» (w : «第十三条の三の事実») (p : Ref «民法».«人») : Prop :=
  w.«第十三条の三_預金等媒介業務を行う者である» p = true

instance (w : «第十三条の三の事実») (p : Ref «民法».«人») : Decidable («第十三条の三_預金等媒介業務を行う者» w p) := by
  unfold «第十三条の三_預金等媒介業務を行う者»; infer_instance

/-- 第五項: 情報の提供を行つた者が、当該銀行を所属銀行とする銀行代理業者、当該銀行を委託銀行（法第二条第十七項
第二号）とする電子決済等取扱業者又は金融サービス仲介業者（預金等媒介業務を行う者に限る。）である。 -/
@[provision "13_3/5", term "当該銀行を所属銀行とする銀行代理業者、当該銀行を委託銀行（法第二条第十七項第二号に規定する委託銀行をいう。以下同じ。）とする電子決済等取扱業者又は金融サービス仲介業者（金融サービスの提供及び利用環境の整備等に関する法律（平成十二年法律第百一号）第十一条第六項に規定する金融サービス仲介業者をいう。以下同じ。）（預金等媒介業務（同条第二項に規定する預金等媒介業務をいう。以下同じ。）を行う者に限る。）" en "a bank agent whose principal bank is the bank, an electronic payment handling service provider whose entrusting bank is the bank, or a financial service intermediary (engaged in deposit intermediation services)"]
def «第十三条の三第五項に規定する者» (w : «第十三条の三の事実») («銀行» «情報の提供を行つた者» : Ref «民法».«人») :
    Prop :=
  «所属銀行» w.«to銀行代理業の事実» «情報の提供を行つた者» «銀行» ∨
    («電子決済等取扱業者» w.«to電子決済等取扱業の事実» «情報の提供を行つた者» ∧
      ∃ a ∈ w.«営業として行う預金債権の額の増減に係る行為» «情報の提供を行つた者»,
        «委託銀行» w.«to電子決済等取扱業の事実» a «銀行») ∨
    («金融サービス仲介業者» w.«to第十六条の二の事実» «情報の提供を行つた者» ∧
      «第十三条の三_預金等媒介業務を行う者» w «情報の提供を行つた者»)

instance (w : «第十三条の三の事実») (b p : Ref «民法».«人») : Decidable («第十三条の三第五項に規定する者» w b p) := by
  unfold «第十三条の三第五項に規定する者»; infer_instance

/-- 第五項: 銀行は、一の預金等に係る契約の締結について、当該銀行を所属銀行とする銀行代理業者、当該銀行を委託銀行と
する電子決済等取扱業者又は金融サービス仲介業者（預金等媒介業務を行う者に限る。）が預金者等に対し第一項各号に掲げる
方法により情報の提供を行つたときは、同項の規定にかかわらず、当該預金者等に対し、同項各号に掲げる方法により情報の
提供を行うことを要しない。 -/
@[provision "13_3/5", term "銀行は、一の預金等に係る契約の締結について、当該銀行を所属銀行とする銀行代理業者、当該銀行を委託銀行（法第二条第十七項第二号に規定する委託銀行をいう。以下同じ。）とする電子決済等取扱業者又は金融サービス仲介業者（金融サービスの提供及び利用環境の整備等に関する法律（平成十二年法律第百一号）第十一条第六項に規定する金融サービス仲介業者をいう。以下同じ。）（預金等媒介業務（同条第二項に規定する預金等媒介業務をいう。以下同じ。）を行う者に限る。）が預金者等に対し第一項各号に掲げる方法により情報の提供を行つたときは、同項の規定にかかわらず、当該預金者等に対し、同項各号に掲げる方法により情報の提供を行うことを要しない" en "where a bank agent etc. has provided information to the depositor by the methods in paragraph (1) for a deposit contract, the bank need not provide it by those methods"]
def «第十三条の三第五項_情報の提供を要しない» (w : «第十三条の三の事実») («銀行» «預金者等» : Ref «民法».«人»)
    (r : Ref «受け入れる金銭») : Prop :=
  «第十三条の三_銀行である» w «銀行» ∧ «第十三条の三_相手方が預金者等である受入れ» w «預金者等» r ∧
    ∃ e ∈ w.«第十三条の三_預金等についての情報の提供» r,
      w.«第十三条の三_情報の提供の相手方» e = «預金者等» ∧
      «第十三条の三第五項に規定する者» w «銀行» (w.«第十三条の三_情報の提供を行つた者» e) ∧
      «第十三条の三第一項各号に掲げる方法による提供» w r e

instance (w : «第十三条の三の事実») (b d : Ref «民法».«人») (r : Ref «受け入れる金銭») :
    Decidable («第十三条の三第五項_情報の提供を要しない» w b d r) := by
  unfold «第十三条の三第五項_情報の提供を要しない»; infer_instance

/-! ## 第一項 義務 -/

/-- 第一項: 銀行は、法第十二条の二第一項の規定により預金者等に対する情報の提供を行う場合には、第一項各号に掲げる方法
により行うものとする（第五項の場合を除く。期限の定めはない。）。銀行が当該預金者等に対して負う。 -/
@[provision "13_3/1", term "銀行は、法第十二条の二第一項の規定により預金者等に対する情報の提供を行う場合には、次に掲げる方法により行うものとする" en "a bank providing information to depositors under Article 12-2(1) of the Act is to do so by the following methods"]
def «第十三条の三第一項_各号に掲げる方法により行う義務» (w : «第十三条の三の事実») («銀行» «預金者等» : Ref «民法».«人»)
    (r : Ref «受け入れる金銭») : Option (Duty «民法».«人» «国家行政組織法».«行政機関») :=
  if («第十二条の二第一項の情報提供義務» w.«to第十二条の二第一項の事実» «銀行» «預金者等» r).isSome = true ∧
      ¬ «第十三条の三第五項_情報の提供を要しない» w «銀行» «預金者等» r then
    some { obligor := .person «銀行», owedTo := .person «預金者等», deadline := .continuing }
  else none

/-- 第一項の義務を満たす（義務が生じない場合を含む。）。 -/
@[provision "13_3/1"]
def «第十三条の三第一項_各号に掲げる方法により行う義務を満たす» (w : «第十三条の三の事実»)
    («銀行» «預金者等» : Ref «民法».«人») (r : Ref «受け入れる金銭») : Prop :=
  ∀ _d ∈ («第十三条の三第一項_各号に掲げる方法により行う義務» w «銀行» «預金者等» r).toList,
    «第十三条の三第一項_銀行が各号に掲げる方法により提供した» w «銀行» «預金者等» r

instance (w : «第十三条の三の事実») (b d : Ref «民法».«人») (r : Ref «受け入れる金銭») :
    Decidable («第十三条の三第一項_各号に掲げる方法により行う義務を満たす» w b d r) := by
  unfold «第十三条の三第一項_各号に掲げる方法により行う義務を満たす»; infer_instance

/-- 第一項・第五項: 法第十二条の二第一項の内閣府令で定めるところによる情報の提供。銀行が第一項各号に掲げる方法により
行つたか、第五項により要しない。 -/
@[provision "13_3/1", term "法第十二条の二第一項の規定により預金者等に対する情報の提供" en "provision of information to depositors under Article 12-2(1) of the Act", defines «銀行法».«第十二条の二第一項の内閣府令で定める情報の提供»]
def «第十三条の三_法第十二条の二第一項の内閣府令で定めるところによる情報の提供» (w : «第十三条の三の事実»)
    («銀行» «預金者等» : Ref «民法».«人») (r : Ref «受け入れる金銭») : Prop :=
  «第十三条の三第五項_情報の提供を要しない» w «銀行» «預金者等» r ∨
    «第十三条の三第一項_銀行が各号に掲げる方法により提供した» w «銀行» «預金者等» r

instance (w : «第十三条の三の事実») (b d : Ref «民法».«人») (r : Ref «受け入れる金銭») :
    Decidable («第十三条の三_法第十二条の二第一項の内閣府令で定めるところによる情報の提供» w b d r) := by
  unfold «第十三条の三_法第十二条の二第一項の内閣府令で定めるところによる情報の提供»; infer_instance

end «銀行法施行規則»
