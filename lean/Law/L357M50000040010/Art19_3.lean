import Horei
import Law.L356AC0000000059.Art2
import Law.L356AC0000000059.Art14_2
import Law.L356AC0000000059.Art21
import Law.L357M50000040010.Art14_7
import Law.L357M50000040010.Art19_2
import Law.L323AC0000000103.Auditors

/-! # 銀行法施行規則 第十九条の三（連結して記載した説明書類の記載事項）

法第二十一条第二項前段の委任（子会社等を有する銀行が、当該銀行及び子会社等につき連結して記載する説明書類の
「業務及び財産の状況に関する事項として内閣府令で定めるもの」）に答える。

* 一の連結の説明書類について、記載した事項を列挙 `«第十九条の三第一項_記載事項»` の一覧で問い、各事項はその構成子が
  文言の span を持ち、号・イロハごとの「記載した」定義がそれらを組み合わせる。第三号ヘ・ト・チ、第五号、第六号はその条件の下でだけ記載を求める。
* 子会社等は法第十四条の二第二号の `«第十四条の二の子会社等»` による（対象の銀行は当該説明書類を作成すべき銀行）。
  括弧書の「説明書類の内容に重要な影響を与えない子会社等」は判断を要する（`status "open"`）。第一号ロの事項は
  子会社等ごとに問う。
* 中間説明書類（第十九条の二の `«第十九条の二_中間説明書類»`）には、第一号、第三号ヘ及び第四号を求めない。
* 第三号トの監査証明をした者が公認会計士又は監査法人であるかは公認会計士法の `«監査人の事実»` で判断する。
  第三号ハ・ニ、第四号の「金融庁長官が別に定める」事項は告示への委任（`status "delegated"`）。重要事象等（第十九条の
  二第一項第七号の語）が存在するかは判断（`status "open"`）。
* 第六号の特例企業会計基準等適用法人等は第十四条の七の `«第十四条の七_特例企業会計基準等適用法人等»` を当該銀行に
  ついて呼ぶ。第三号ホのセグメント情報（連結財務諸表規則第十五条の二第一項）、第三号ロの債権の範囲（別紙様式
  第五号の二）は記載した事項の別として問うだけで、判断に用いない。
* 本条は法第二十一条の `«銀行法».«第二十一条第一項_内閣府令で定める事項を記載した»` の一部（連結の説明書類）に
  答える（`defines part`。単体の説明書類は第十九条の二）。

読み方（関係による符号化。`Horei.Relation`）:

* 説明書類は法第二十一条の実体 `«第二十一条の説明書類»` であり、「銀行」はその説明書類を作成すべき者
  （第十九条の二の `«第十九条の二_当該銀行»`）、説明書類の別（中間事業年度に係るものか）は法第二十一条の事実
  `«第二十一条_説明書類の別»` である（旧符号化は一の連結の説明書類の記録に書類の別・関係者の記録・第十四条の二の
  事実の記録・連結財務諸表の作成の記録を持たせ、書類の別の項目に語「説明書類の別」を置いていた。）。
* 子会社等は当該銀行の法第十四条の二第二号の子会社等の一覧（`«第十四条の二の子会社等の一覧»`）から選び、
  説明書類の内容に重要な影響を与えないか、子会社等ごとに記載した第一号ロの事項は説明書類と子会社等の事実とする
  （旧符号化は子会社等の番号の一覧と、番号を持つ記載の記録であつた。）。記載した事項、会計監査人の監査・監査証明・
  外部監査の有無は説明書類の事実とする。
* 第五号の重要事象等が存在するかは、第十九条の二の説明書類の事実 `«第十九条の二_経営に重要な影響を及ぼす事象が存在する»`
  （その説明書類に係る事業年度の末日において当該銀行に重要事象等が存在するか）を連結の説明書類についても用いる
  （同じ事実を二度問わない。）。
-/


open Horei «銀行法»

namespace «銀行法施行規則»

instrument "357M50000040010" "357M50000040010_20260930_508M60000002086" "府省令" "銀行法施行規則"

/-! ## 事実 -/

/-- 第一項: 連結の説明書類に記載すべき事項（第一号ロの子会社等ごとの事項を除く。）の別。 -/
@[provision "19_3/1", term "次に掲げる事項" context "次に掲げる事項（中間説明書類にあつては" en "the following matters"]
inductive «第十九条の三第一項_記載事項» where
  /-- 第一号イ: 銀行及びその子会社等の主要な事業の内容及び組織の構成。 -/
  | «主要な事業の内容及び組織の構成»
  /-- 第二号イ: 直近の中間事業年度又は事業年度における事業の概況。 -/
  | «事業の概況»
  /-- 第二号ロ（１）: 経常収益又はこれに相当するもの。 -/
  | «主要な業務の状況を示す指標_経常収益»
  /-- 第二号ロ（２）: 経常利益若しくは経常損失又はこれらに相当するもの。 -/
  | «主要な業務の状況を示す指標_経常利益若しくは経常損失»
  /-- 第二号ロ（３）: 親会社株主に帰属する中間純利益若しくは中間純損失又は当期純利益若しくは当期純損失。 -/
  | «主要な業務の状況を示す指標_親会社株主に帰属する中間純利益若しくは当期純利益又はこれらの純損失»
  /-- 第二号ロ（４）: 包括利益。 -/
  | «主要な業務の状況を示す指標_包括利益»
  /-- 第二号ロ（５）: 純資産額。 -/
  | «主要な業務の状況を示す指標_純資産額»
  /-- 第二号ロ（６）: 総資産額。 -/
  | «主要な業務の状況を示す指標_総資産額»
  /-- 第二号ロ（７）: 連結自己資本比率。 -/
  | «主要な業務の状況を示す指標_連結自己資本比率»
  /-- 第三号イ: 中間連結貸借対照表又は連結貸借対照表等。 -/
  | «連結貸借対照表連結損益計算書及び連結株主資本等変動計算書»
  /-- 第三号ロ（１）: 破産更生債権及びこれらに準ずる債権の額。 -/
  | «破産更生債権及びこれらに準ずる債権の額»
  /-- 第三号ロ（２）: 危険債権の額。 -/
  | «危険債権の額»
  /-- 第三号ロ（３）: 三月以上延滞債権の額。 -/
  | «三月以上延滞債権の額»
  /-- 第三号ロ（４）: 貸出条件緩和債権の額。 -/
  | «貸出条件緩和債権の額»
  /-- 第三号ロ（５）: 正常債権の額。 -/
  | «正常債権の額»
  /-- 第三号ロ: （１）から（４）までに掲げるものの合計額。 -/
  | «破産更生債権等の合計額»
  /-- 第三号ハ: 自己資本の充実の状況について金融庁長官が別に定める事項。 -/
  | «自己資本の充実の状況について金融庁長官が別に定める事項»
  /-- 第三号ニ: 経営の健全性の状況について金融庁長官が別に定める事項（ハに掲げる事項を除く。）。 -/
  | «経営の健全性の状況について金融庁長官が別に定める事項»
  /-- 第三号ホ: セグメント情報又はこれに相当するもの。 -/
  | «セグメント情報»
  /-- 第三号ヘ: 会計監査人の監査を受けている旨。 -/
  | «会計監査人の監査を受けている旨»
  /-- 第三号ト: 監査証明を受けている旨。 -/
  | «監査証明を受けている旨»
  /-- 第三号チ: 外部監査を受けている旨。 -/
  | «外部監査を受けている旨»
  /-- 第四号: 報酬等に関する事項であつて金融庁長官が別に定めるもの。 -/
  | «報酬等に関する事項»
  /-- 第五号: 重要事象等が存在する旨及びその内容、分析及び検討内容並びに対応策の具体的内容。 -/
  | «重要事象等の内容及び対応策»
  /-- 第六号: その採用する企業会計の基準。 -/
  | «採用する企業会計の基準»
  deriving Repr, DecidableEq
attribute [provision "19_3/1/1/1", term "銀行及びその子会社等の主要な事業の内容及び組織の構成" en "the main business and organizational structure of the bank and its subsidiaries, etc."] «銀行法施行規則».«第十九条の三第一項_記載事項».«主要な事業の内容及び組織の構成»
attribute [provision "19_3/1/2/1", term "直近の中間事業年度又は事業年度における事業の概況" en "overview of business in the most recent interim business year or business year"] «銀行法施行規則».«第十九条の三第一項_記載事項».«事業の概況»
attribute [provision "19_3/1/2/2/1", term "経常収益又はこれに相当するもの" en "ordinary income or its equivalent"] «銀行法施行規則».«第十九条の三第一項_記載事項».«主要な業務の状況を示す指標_経常収益»
attribute [provision "19_3/1/2/2/2", term "経常利益若しくは経常損失又はこれらに相当するもの" en "ordinary profit or ordinary loss, or their equivalent"] «銀行法施行規則».«第十九条の三第一項_記載事項».«主要な業務の状況を示す指標_経常利益若しくは経常損失»
attribute [provision "19_3/1/2/2/3", term "親会社株主に帰属する中間純利益若しくは親会社株主に帰属する中間純損失又は親会社株主に帰属する当期純利益若しくは親会社株主に帰属する当期純損失" en "interim net profit or interim net loss attributable to owners of the parent, or net profit or net loss attributable to owners of the parent"] «銀行法施行規則».«第十九条の三第一項_記載事項».«主要な業務の状況を示す指標_親会社株主に帰属する中間純利益若しくは当期純利益又はこれらの純損失»
attribute [provision "19_3/1/2/2/4", term "包括利益" en "comprehensive income"] «銀行法施行規則».«第十九条の三第一項_記載事項».«主要な業務の状況を示す指標_包括利益»
attribute [provision "19_3/1/2/2/5", term "純資産額" en "net assets"] «銀行法施行規則».«第十九条の三第一項_記載事項».«主要な業務の状況を示す指標_純資産額»
attribute [provision "19_3/1/2/2/6", term "総資産額" en "total assets"] «銀行法施行規則».«第十九条の三第一項_記載事項».«主要な業務の状況を示す指標_総資産額»
attribute [provision "19_3/1/2/2/7", term "連結自己資本比率" en "consolidated capital adequacy ratio"] «銀行法施行規則».«第十九条の三第一項_記載事項».«主要な業務の状況を示す指標_連結自己資本比率»
attribute [provision "19_3/1/3/1", term "中間連結貸借対照表又は連結貸借対照表、中間連結損益計算書又は連結損益計算書及び中間連結株主資本等変動計算書又は連結株主資本等変動計算書（これらに類する事項を含む。トにおいて同じ。）" en "interim consolidated balance sheet or consolidated balance sheet, interim consolidated profit and loss statement or consolidated profit and loss statement, and interim consolidated statement of changes in shareholders' equity, etc. or consolidated statement of changes in shareholders' equity, etc. (including matters similar to them; the same applies in (g))"] «銀行法施行規則».«第十九条の三第一項_記載事項».«連結貸借対照表連結損益計算書及び連結株主資本等変動計算書»
attribute [provision "19_3/1/3/2/1", term "破産更生債権及びこれらに準ずる債権" en "claims against bankrupt or rehabilitating debtors and claims equivalent thereto"] «銀行法施行規則».«第十九条の三第一項_記載事項».«破産更生債権及びこれらに準ずる債権の額»
attribute [provision "19_3/1/3/2/2", term "危険債権" en "doubtful claims"] «銀行法施行規則».«第十九条の三第一項_記載事項».«危険債権の額»
attribute [provision "19_3/1/3/2/3", term "三月以上延滞債権" en "claims past due three months or more"] «銀行法施行規則».«第十九条の三第一項_記載事項».«三月以上延滞債権の額»
attribute [provision "19_3/1/3/2/4", term "貸出条件緩和債権" en "restructured claims"] «銀行法施行規則».«第十九条の三第一項_記載事項».«貸出条件緩和債権の額»
attribute [provision "19_3/1/3/2/5", term "正常債権" en "normal claims"] «銀行法施行規則».«第十九条の三第一項_記載事項».«正常債権の額»
attribute [provision "19_3/1/3/2", term "（１）から（４）までに掲げるものの合計額" en "total amount of those listed in (1) through (4)"] «銀行法施行規則».«第十九条の三第一項_記載事項».«破産更生債権等の合計額»
attribute [provision "19_3/1/3/3", term "自己資本の充実の状況について金融庁長官が別に定める事項" en "matters on capital adequacy set separately by the Commissioner of the Financial Services Agency" status "delegated"] «銀行法施行規則».«第十九条の三第一項_記載事項».«自己資本の充実の状況について金融庁長官が別に定める事項»
attribute [provision "19_3/1/3/4", term "経営の健全性の状況について金融庁長官が別に定める事項（ハに掲げる事項を除く。）" en "matters on soundness of management set separately by the Commissioner of the Financial Services Agency (excluding the matters listed in (c))" status "delegated"] «銀行法施行規則».«第十九条の三第一項_記載事項».«経営の健全性の状況について金融庁長官が別に定める事項»
attribute [provision "19_3/1/3/5", term "連結財務諸表規則第十五条の二第一項に規定するセグメント情報又はこれに相当するもの" en "segment information prescribed in Article 15-2, paragraph 1 of the Regulation on Consolidated Financial Statements, or its equivalent"] «銀行法施行規則».«第十九条の三第一項_記載事項».«セグメント情報»
attribute [provision "19_3/1/3/6", term "会計監査人の監査を受けている" en "that the documents have been audited by the accounting auditor"] «銀行法施行規則».«第十九条の三第一項_記載事項».«会計監査人の監査を受けている旨»
attribute [provision "19_3/1/3/7", term "金融商品取引法第百九十三条の二の規定に基づき公認会計士又は監査法人の監査証明を受けている" en "that the consolidated financial statements have received an audit certification"] «銀行法施行規則».«第十九条の三第一項_記載事項».«監査証明を受けている旨»
attribute [provision "19_3/1/3/8", term "外部監査を受けている" en "that the calculation has received an external audit"] «銀行法施行規則».«第十九条の三第一項_記載事項».«外部監査を受けている旨»
attribute [provision "19_3/1/4", term "報酬等（報酬、賞与その他の職務執行の対価として銀行若しくはその子会社等から受ける財産上の利益又は労働基準法第十一条に規定する賃金をいう。）に関する事項であつて、銀行及びその子会社等の業務の運営又は財産の状況に重要な影響を与えるものとして金融庁長官が別に定めるもの" en "matters on remuneration, etc. (remuneration, bonuses or other proprietary benefits received from the bank or its subsidiaries, etc. as consideration for the execution of duties, or wages prescribed in Article 11 of the Labor Standards Act) that the Commissioner of the Financial Services Agency separately specifies as having a material effect on the business operation or financial condition of the bank and its subsidiaries, etc." status "delegated"] «銀行法施行規則».«第十九条の三第一項_記載事項».«報酬等に関する事項»
attribute [provision "19_3/1/5", term "その旨及びその内容、当該重要事象等についての分析及び検討内容並びに当該重要事象等を解消し、又は改善するための対応策の具体的内容" en "that fact and its content, the analysis and examination of the material events, etc., and the specific content of the measures to resolve or improve them"] «銀行法施行規則».«第十九条の三第一項_記載事項».«重要事象等の内容及び対応策»
attribute [provision "19_3/1/6", term "その採用する企業会計の基準" en "the corporate accounting standards it adopts"] «銀行法施行規則».«第十九条の三第一項_記載事項».«採用する企業会計の基準»

/-- 第一項第一号ロ: 銀行の子会社等ごとに記載すべき事項の別。 -/
@[provision "19_3/1/1/2", term "次に掲げる事項" en "the following matters"]
inductive «第十九条の三第一項第一号ロ_記載事項» where
  /-- 第一号ロ（１）: 名称。 -/
  | «名称»
  /-- 第一号ロ（２）: 主たる営業所又は事務所の所在地。 -/
  | «主たる営業所又は事務所の所在地»
  /-- 第一号ロ（３）: 資本金又は出資金。 -/
  | «資本金又は出資金»
  /-- 第一号ロ（４）: 事業の内容。 -/
  | «事業の内容»
  /-- 第一号ロ（５）: 設立年月日。 -/
  | «設立年月日»
  /-- 第一号ロ（６）: 銀行が保有する当該子会社等の議決権の総株主又は総出資者の議決権に占める割合。 -/
  | «銀行が保有する議決権の割合»
  /-- 第一号ロ（７）: 銀行の当該子会社等以外の子会社等が保有する当該子会社等の議決権の総株主又は総出資者の議決権に占める割合。 -/
  | «他の子会社等が保有する議決権の割合»
  deriving Repr, DecidableEq
attribute [provision "19_3/1/1/2/1", term "名称" en "name"] «銀行法施行規則».«第十九条の三第一項第一号ロ_記載事項».«名称»
attribute [provision "19_3/1/1/2/2", term "主たる営業所又は事務所の所在地" en "location of the principal business office or office"] «銀行法施行規則».«第十九条の三第一項第一号ロ_記載事項».«主たる営業所又は事務所の所在地»
attribute [provision "19_3/1/1/2/3", term "資本金又は出資金" en "stated capital or contributed capital"] «銀行法施行規則».«第十九条の三第一項第一号ロ_記載事項».«資本金又は出資金»
attribute [provision "19_3/1/1/2/4", term "事業の内容" en "content of business"] «銀行法施行規則».«第十九条の三第一項第一号ロ_記載事項».«事業の内容»
attribute [provision "19_3/1/1/2/5", term "設立年月日" en "date of incorporation"] «銀行法施行規則».«第十九条の三第一項第一号ロ_記載事項».«設立年月日»
attribute [provision "19_3/1/1/2/6", term "銀行が保有する子会社等の議決権の総株主又は総出資者の議決権に占める割合" en "ratio of the voting rights in the subsidiary, etc. held by the bank to the voting rights of all shareholders or all investors"] «銀行法施行規則».«第十九条の三第一項第一号ロ_記載事項».«銀行が保有する議決権の割合»
attribute [provision "19_3/1/1/2/7", term "銀行の一の子会社等以外の子会社等が保有する当該一の子会社等の議決権の総株主又は総出資者の議決権に占める割合" en "ratio of the voting rights in one subsidiary, etc. of the bank held by its other subsidiaries, etc. to the voting rights of all shareholders or all investors"] «銀行法施行規則».«第十九条の三第一項第一号ロ_記載事項».«他の子会社等が保有する議決権の割合»

/-- 第十九条の三の判断に必要な、銀行が当該銀行及び子会社等につき連結して記載した説明書類（法第二十一条第二項前段）
に関する事実（説明書類ごと、説明書類と子会社等ごと）。説明書類・子会社等・重要事象等は第十九条の二（法第二十一条・
法第十四条の二を含む。）、特例企業会計基準等適用法人等は第十四条の七の事実による。 -/
@[provision "19_3/1", situation]
structure «第十九条の三の事実» extends «第十九条の二の事実», «第十四条の七の連結財務諸表の作成の事実» where
  /-- 第一項: その説明書類に記載した事項（第一号ロを除く。挙げたものがすべてである。）。 -/
  «第十九条の三_記載した事項» : Ref «第二十一条の説明書類» → List «第十九条の三第一項_記載事項»
  /-- 第一号括弧書: その子会社等が、その説明書類の内容に重要な影響を与えない子会社等であるか（判断）。 -/
  «第十九条の三_説明書類の内容に重要な影響を与えない» :
    («説明書類» : Ref «第二十一条の説明書類») → («子会社等» : Ref «民法».«人») → Bool
  /-- 第一号ロ: その説明書類にその子会社等について記載した事項（挙げたものがすべてである。）。 -/
  «第十九条の三_子会社等について記載した事項» :
    («説明書類» : Ref «第二十一条の説明書類») → («子会社等» : Ref «民法».«人») →
      List «第十九条の三第一項第一号ロ_記載事項»
  /-- 第三号ヘ: その説明書類に係る法第二十条第二項の規定により作成した書面（同条第三項の電磁的記録を含む。）について
  会社法第三百九十六条第一項による会計監査人の監査を受けているか。 -/
  «第十九条の三_法第二十条第二項の書面について会計監査人の監査を受けている» : Ref «第二十一条の説明書類» → Bool
  /-- 第三号ト: その説明書類に係る中間連結貸借対照表又は連結貸借対照表等について金融商品取引法第百九十三条の二の規定に
  基づき監査証明をした者（受けていなければ none）。 -/
  «第十九条の三_金融商品取引法の連結財務諸表の監査証明をした者» : Ref «第二十一条の説明書類» → Option (Ref «民法».«人»)
  /-- 第三号チ: 連結自己資本比率及び連結レバレッジ比率の算定に関する外部監査を受けているか。 -/
  «第十九条の三_連結自己資本比率等の算定に関する外部監査を受けている» : Ref «第二十一条の説明書類» → Bool
attribute [provision "19_3/1", term "次に掲げる事項" context "次に掲げる事項（中間説明書類にあつては" en "the following matters (stated in the document)"] «銀行法施行規則».«第十九条の三の事実».«第十九条の三_記載した事項»
attribute [provision "19_3/1/1", term "説明書類の内容に重要な影響を与えない子会社等" en "subsidiary, etc. that has no material effect on the content of the explanatory documents"] «銀行法施行規則».«第十九条の三の事実».«第十九条の三_説明書類の内容に重要な影響を与えない»
attribute [provision "19_3/1/1/2", term "銀行の子会社等に関する次に掲げる事項" en "the following matters concerning the subsidiaries, etc. of the bank"] «銀行法施行規則».«第十九条の三の事実».«第十九条の三_子会社等について記載した事項»
attribute [provision "19_3/1/3/6", term "法第二十条第二項の規定により作成した書面（同条第三項の規定により作成された電磁的記録を含む。）について会社法第三百九十六条第一項による会計監査人の監査を受けている" en "has received an audit by an accounting auditor under Article 396, paragraph 1 of the Companies Act on the documents prepared under Article 20, paragraph 2 of the Act (including electronic or magnetic records prepared under paragraph 3 of that Article)"] «銀行法施行規則».«第十九条の三の事実».«第十九条の三_法第二十条第二項の書面について会計監査人の監査を受けている»
attribute [provision "19_3/1/3/7", term "金融商品取引法第百九十三条の二の規定に基づき公認会計士又は監査法人の監査証明" en "audit certification by a certified public accountant or audit firm under Article 193-2 of the Financial Instruments and Exchange Act"] «銀行法施行規則».«第十九条の三の事実».«第十九条の三_金融商品取引法の連結財務諸表の監査証明をした者»
attribute [provision "19_3/1/3/8", term "連結自己資本比率及び連結レバレッジ比率（法第十四条の二第二号に規定する基準に係る算式により得られる比率（連結自己資本比率を除く。）をいう。）の算定に関する外部監査を受けている" en "has received an external audit on the calculation of the consolidated capital adequacy ratio and the consolidated leverage ratio (the ratio obtained by the formula for the standard under Article 14-2, item 2 of the Act, other than the consolidated capital adequacy ratio)"] «銀行法施行規則».«第十九条の三の事実».«第十九条の三_連結自己資本比率等の算定に関する外部監査を受けている»

/-! ## 判断の前提 -/

/-- 第一項第一号括弧書: その子会社等が説明書類の内容に重要な影響を与えない子会社等である（判断）。 -/
@[provision "19_3/1/1", term "説明書類の内容に重要な影響を与えない子会社等"
    en "subsidiaries etc. without material effect on the content of the explanatory documents" status "open"]
def «第十九条の三_説明書類の内容に重要な影響を与えない子会社等» (w : «第十九条の三の事実»)
    («説明書類» : Ref «第二十一条の説明書類») («子会社等» : Ref «民法».«人») : Prop :=
  w.«第十九条の三_説明書類の内容に重要な影響を与えない» «説明書類» «子会社等» = true

instance (w : «第十九条の三の事実») (d : Ref «第二十一条の説明書類») (c : Ref «民法».«人») :
    Decidable («第十九条の三_説明書類の内容に重要な影響を与えない子会社等» w d c) := by
  unfold «第十九条の三_説明書類の内容に重要な影響を与えない子会社等»; infer_instance

/-- 第一項第一号括弧書: その者が当該説明書類を作成すべき銀行の子会社等（法第十四条の二第二号）であつて、説明書類の
内容に重要な影響を与えない子会社等でないもの（以下この条において「子会社等」）である。 -/
@[provision "19_3/1/1", term "その子会社等（法第二十一条第二項前段に規定する説明書類の内容に重要な影響を与えない子会社等を除く。以下この条において同じ。）"
    en "its subsidiaries, etc. (excluding subsidiaries, etc. that have no material effect on the content of the explanatory documents prescribed in the first sentence of Article 21, paragraph 2 of the Act; the same applies hereinafter in this Article)"]
def «第十九条の三_子会社等» (w : «第十九条の三の事実») («説明書類» : Ref «第二十一条の説明書類»)
    («子会社等» : Ref «民法».«人») : Prop :=
  «子会社等» ≠ «第十九条の二_当該銀行» w.«to第二十一条の事実» «説明書類» ∧
  «第十四条の二の子会社等» w.«to第十四条の二の銀行の事実»
    («第十九条の二_当該銀行» w.«to第二十一条の事実» «説明書類») «子会社等» ∧
  ¬ «第十九条の三_説明書類の内容に重要な影響を与えない子会社等» w «説明書類» «子会社等»

instance (w : «第十九条の三の事実») (d : Ref «第二十一条の説明書類») (c : Ref «民法».«人») :
    Decidable («第十九条の三_子会社等» w d c) := by
  unfold «第十九条の三_子会社等»; infer_instance

/-- 第一項第一号ロ: 銀行の子会社等（この条において「子会社等」）のすべて（法第十四条の二第二号の子会社等の一覧から
選ぶ。）。 -/
@[provision "19_3/1/1/2", term "銀行の子会社等" en "subsidiary, etc. of the bank"]
def «第十九条の三第一項第一号ロ_銀行の子会社等» (w : «第十九条の三の事実») («説明書類» : Ref «第二十一条の説明書類») :
    List (Ref «民法».«人») :=
  («第十四条の二の子会社等の一覧» w.«to第十四条の二の銀行の事実»
    («第十九条の二_当該銀行» w.«to第二十一条の事実» «説明書類»)).filter
    (fun c => decide («第十九条の三_子会社等» w «説明書類» c))

/-- 第三号ト: 銀行が中間連結貸借対照表又は連結貸借対照表等について金融商品取引法第百九十三条の二の規定に基づき公認
会計士（外国公認会計士を含む。）又は監査法人の監査証明を受けている。 -/
@[provision "19_3/1/3/7", term "銀行が中間連結貸借対照表又は連結貸借対照表、中間連結損益計算書又は連結損益計算書及び中間連結株主資本等変動計算書又は連結株主資本等変動計算書について金融商品取引法第百九十三条の二の規定に基づき公認会計士又は監査法人の監査証明を受けている"
    en "the bank has received an audit certification by a certified public accountant or audit firm under Article 193-2 of the Financial Instruments and Exchange Act on its interim consolidated or consolidated balance sheet, profit and loss statement and statement of changes in shareholders' equity, etc."]
def «第十九条の三第一項第三号ト_監査証明を受けている» (w : «第十九条の三の事実»)
    («説明書類» : Ref «第二十一条の説明書類») : Prop :=
  ∃ a, w.«第十九条の三_金融商品取引法の連結財務諸表の監査証明をした者» «説明書類» = some a ∧
    («公認会計士法».«公認会計士» w.«to監査人の事実» a ∨ «公認会計士法».«外国公認会計士» w.«to監査人の事実» a ∨
      «公認会計士法».«監査法人» w.«to監査人の事実» a)

instance (w : «第十九条の三の事実») (d : Ref «第二十一条の説明書類») :
    Decidable («第十九条の三第一項第三号ト_監査証明を受けている» w d) := by
  unfold «第十九条の三第一項第三号ト_監査証明を受けている»; infer_instance

/-- 第五号: 事業年度の末日（中間説明書類にあつては、中間事業年度の末日）において、重要事象等（第十九条の二第一項
第七号）が存在する（判断。第十九条の二の説明書類の事実を連結の説明書類について問う。）。 -/
@[provision "19_3/1/5", term "事業年度の末日（中間説明書類にあつては、中間事業年度の末日）において、重要事象等が存在する"
    en "material events, etc. exist as of the end of the business year (for interim explanatory documents, the end of the interim business year)" status "open"]
def «第十九条の三第一項第五号_重要事象等が存在する» (w : «第十九条の三の事実»)
    («説明書類» : Ref «第二十一条の説明書類») : Prop :=
  «第十九条の二第一項第七号_重要事象等が存在する» w.«to第十九条の二の事実» «説明書類»

instance (w : «第十九条の三の事実») (d : Ref «第二十一条の説明書類») :
    Decidable («第十九条の三第一項第五号_重要事象等が存在する» w d) := by
  unfold «第十九条の三第一項第五号_重要事象等が存在する»; infer_instance

/-! ## 記載の条件がある事項 -/

/-- 第三号ヘ: 法第二十条第二項の規定により作成した書面について会計監査人の監査を受けている場合にはその旨を記載した。 -/
@[provision "19_3/1/3/6", term "法第二十条第二項の規定により作成した書面（同条第三項の規定により作成された電磁的記録を含む。）について会社法第三百九十六条第一項による会計監査人の監査を受けている場合にはその旨"
    en "where the documents prepared under Article 20, paragraph 2 of the Act have received an audit by an accounting auditor under Article 396, paragraph 1 of the Companies Act, that fact"]
def «第十九条の三第一項_会計監査人の監査を受けている旨を記載した» (w : «第十九条の三の事実») («説明書類» : Ref «第二十一条の説明書類») : Prop :=
  w.«第十九条の三_法第二十条第二項の書面について会計監査人の監査を受けている» «説明書類» = true →
    «第十九条の三第一項_記載事項».«会計監査人の監査を受けている旨» ∈ w.«第十九条の三_記載した事項» «説明書類»

instance (w : «第十九条の三の事実») («説明書類» : Ref «第二十一条の説明書類») : Decidable («第十九条の三第一項_会計監査人の監査を受けている旨を記載した» w «説明書類») := by
  unfold «第十九条の三第一項_会計監査人の監査を受けている旨を記載した»; infer_instance

/-- 第三号ト: 監査証明を受けている場合にはその旨を記載した。 -/
@[provision "19_3/1/3/7", term "銀行が中間連結貸借対照表又は連結貸借対照表、中間連結損益計算書又は連結損益計算書及び中間連結株主資本等変動計算書又は連結株主資本等変動計算書について金融商品取引法第百九十三条の二の規定に基づき公認会計士又は監査法人の監査証明を受けている場合にはその旨"
    en "where the bank has received an audit certification under Article 193-2 of the Financial Instruments and Exchange Act on its consolidated financial statements, that fact"]
def «第十九条の三第一項_監査証明を受けている旨を記載した» (w : «第十九条の三の事実») («説明書類» : Ref «第二十一条の説明書類») : Prop :=
  «第十九条の三第一項第三号ト_監査証明を受けている» w «説明書類» →
    «第十九条の三第一項_記載事項».«監査証明を受けている旨» ∈ w.«第十九条の三_記載した事項» «説明書類»

instance (w : «第十九条の三の事実») («説明書類» : Ref «第二十一条の説明書類») : Decidable («第十九条の三第一項_監査証明を受けている旨を記載した» w «説明書類») := by
  unfold «第十九条の三第一項_監査証明を受けている旨を記載した»; infer_instance

/-- 第三号チ: 連結自己資本比率及び連結レバレッジ比率の算定に関する外部監査を受けている場合にはその旨を記載した。 -/
@[provision "19_3/1/3/8", term "連結自己資本比率及び連結レバレッジ比率（法第十四条の二第二号に規定する基準に係る算式により得られる比率（連結自己資本比率を除く。）をいう。）の算定に関する外部監査を受けている場合にはその旨"
    en "where an external audit on the calculation of the consolidated capital adequacy ratio and the consolidated leverage ratio has been received, that fact"]
def «第十九条の三第一項_外部監査を受けている旨を記載した» (w : «第十九条の三の事実») («説明書類» : Ref «第二十一条の説明書類») : Prop :=
  w.«第十九条の三_連結自己資本比率等の算定に関する外部監査を受けている» «説明書類» = true →
    «第十九条の三第一項_記載事項».«外部監査を受けている旨» ∈ w.«第十九条の三_記載した事項» «説明書類»

instance (w : «第十九条の三の事実») («説明書類» : Ref «第二十一条の説明書類») : Decidable («第十九条の三第一項_外部監査を受けている旨を記載した» w «説明書類») := by
  unfold «第十九条の三第一項_外部監査を受けている旨を記載した»; infer_instance

/-- 第五号: 重要事象等が存在する場合には、その旨及びその内容、分析及び検討内容並びに対応策の具体的内容を記載した。 -/
@[provision "19_3/1/5", term "事業年度の末日（中間説明書類にあつては、中間事業年度の末日）において、重要事象等が存在する場合には、その旨及びその内容、当該重要事象等についての分析及び検討内容並びに当該重要事象等を解消し、又は改善するための対応策の具体的内容"
    en "where material events, etc. exist as of the end of the business year (for interim explanatory documents, the end of the interim business year), that fact and its content, the analysis and examination of them, and the specific content of the measures to resolve or improve them"]
def «第十九条の三第一項_重要事象等の内容及び対応策を記載した» (w : «第十九条の三の事実») («説明書類» : Ref «第二十一条の説明書類») : Prop :=
  «第十九条の三第一項第五号_重要事象等が存在する» w «説明書類» →
    «第十九条の三第一項_記載事項».«重要事象等の内容及び対応策» ∈ w.«第十九条の三_記載した事項» «説明書類»

instance (w : «第十九条の三の事実») («説明書類» : Ref «第二十一条の説明書類») : Decidable («第十九条の三第一項_重要事象等の内容及び対応策を記載した» w «説明書類») := by
  unfold «第十九条の三第一項_重要事象等の内容及び対応策を記載した»; infer_instance

/-- 第六号: 当該銀行が特例企業会計基準等適用法人等（第十四条の七第三項）であるときは、その採用する企業会計の基準を
記載した。 -/
@[provision "19_3/1/6", term "特例企業会計基準等適用法人等にあつては、その採用する企業会計の基準"
    en "for a special corporate accounting standards applying corporation, etc., the corporate accounting standards it adopts"]
def «第十九条の三第一項_採用する企業会計の基準を記載した» (w : «第十九条の三の事実») («説明書類» : Ref «第二十一条の説明書類») : Prop :=
  «第十四条の七_特例企業会計基準等適用法人等» w.«to第十四条の七の連結財務諸表の作成の事実»
      («第十九条の二_当該銀行» w.«to第二十一条の事実» «説明書類») →
    «第十九条の三第一項_記載事項».«採用する企業会計の基準» ∈ w.«第十九条の三_記載した事項» «説明書類»

instance (w : «第十九条の三の事実») («説明書類» : Ref «第二十一条の説明書類») : Decidable («第十九条の三第一項_採用する企業会計の基準を記載した» w «説明書類») := by
  unfold «第十九条の三第一項_採用する企業会計の基準を記載した»; infer_instance

/-! ## 号ごとの記載 -/

/-- 第一項第一号ロ: 子会社等について（１）〜（７）の事項を記載した。 -/
@[provision "19_3/1/1/2", term "銀行の子会社等に関する次に掲げる事項"
    en "the following matters concerning the subsidiaries, etc. of the bank"]
def «第十九条の三第一項第一号ロの事項を記載した» (w : «第十九条の三の事実») («説明書類» : Ref «第二十一条の説明書類») («子会社等» : Ref «民法».«人») : Prop :=
  ∀ e ∈ [«第十九条の三第一項第一号ロ_記載事項».«名称», .«主たる営業所又は事務所の所在地», .«資本金又は出資金»,
      .«事業の内容», .«設立年月日», .«銀行が保有する議決権の割合», .«他の子会社等が保有する議決権の割合»],
    e ∈ w.«第十九条の三_子会社等について記載した事項» «説明書類» «子会社等»

instance (w : «第十九条の三の事実») («説明書類» : Ref «第二十一条の説明書類») («子会社等» : Ref «民法».«人») :
    Decidable («第十九条の三第一項第一号ロの事項を記載した» w «説明書類» «子会社等») := by
  unfold «第十九条の三第一項第一号ロの事項を記載した»; infer_instance

/-- 第一項第一号: 銀行及びその子会社等の概況に関する事項（イ及び子会社等ごとのロ）を記載した。 -/
@[provision "19_3/1/1", term "銀行及びその子会社等（法第二十一条第二項前段に規定する説明書類の内容に重要な影響を与えない子会社等を除く。以下この条において同じ。）の概況に関する次に掲げる事項"
    en "the following matters on the overview of the bank and its subsidiaries, etc."]
def «第十九条の三第一項第一号の事項を記載した» (w : «第十九条の三の事実») («説明書類» : Ref «第二十一条の説明書類») : Prop :=
  «第十九条の三第一項_記載事項».«主要な事業の内容及び組織の構成» ∈ w.«第十九条の三_記載した事項» «説明書類» ∧
  ∀ c ∈ «第十九条の三第一項第一号ロ_銀行の子会社等» w «説明書類»,
    «第十九条の三第一項第一号ロの事項を記載した» w «説明書類» c

instance (w : «第十九条の三の事実») («説明書類» : Ref «第二十一条の説明書類») :
    Decidable («第十九条の三第一項第一号の事項を記載した» w «説明書類») := by
  unfold «第十九条の三第一項第一号の事項を記載した»; infer_instance

/-- 第一項第二号ロ: 主要な業務の状況を示す指標（１）〜（７）を記載した。 -/
@[provision "19_3/1/2/2", term "直近の三中間連結会計年度（中間連結財務諸表の作成に係る期間をいう。以下同じ。）及び二連結会計年度（連結財務諸表の作成に係る期間をいう。以下同じ。）又は直近の五連結会計年度における主要な業務の状況を示す指標として次に掲げる事項"
    en "the following matters as indicators of the status of main business in the most recent three interim consolidated fiscal years and two consolidated fiscal years, or the most recent five consolidated fiscal years"]
def «第十九条の三第一項第二号ロの事項を記載した» (w : «第十九条の三の事実») («説明書類» : Ref «第二十一条の説明書類») : Prop :=
  ∀ e ∈ [«第十九条の三第一項_記載事項».«主要な業務の状況を示す指標_経常収益»,
      .«主要な業務の状況を示す指標_経常利益若しくは経常損失»,
      .«主要な業務の状況を示す指標_親会社株主に帰属する中間純利益若しくは当期純利益又はこれらの純損失»,
      .«主要な業務の状況を示す指標_包括利益», .«主要な業務の状況を示す指標_純資産額»,
      .«主要な業務の状況を示す指標_総資産額», .«主要な業務の状況を示す指標_連結自己資本比率»],
    e ∈ w.«第十九条の三_記載した事項» «説明書類»

instance (w : «第十九条の三の事実») («説明書類» : Ref «第二十一条の説明書類») :
    Decidable («第十九条の三第一項第二号ロの事項を記載した» w «説明書類») := by
  unfold «第十九条の三第一項第二号ロの事項を記載した»; infer_instance

/-- 第一項第二号: 銀行及びその子会社等の主要な業務に関する事項（イ・ロ）を記載した。 -/
@[provision "19_3/1/2", term "銀行及びその子会社等の主要な業務に関する事項として次に掲げるもの"
    en "the following as matters on the main business of the bank and its subsidiaries, etc."]
def «第十九条の三第一項第二号の事項を記載した» (w : «第十九条の三の事実») («説明書類» : Ref «第二十一条の説明書類») : Prop :=
  «第十九条の三第一項_記載事項».«事業の概況» ∈ w.«第十九条の三_記載した事項» «説明書類» ∧
  «第十九条の三第一項第二号ロの事項を記載した» w «説明書類»

instance (w : «第十九条の三の事実») («説明書類» : Ref «第二十一条の説明書類») :
    Decidable («第十九条の三第一項第二号の事項を記載した» w «説明書類») := by
  unfold «第十九条の三第一項第二号の事項を記載した»; infer_instance

/-- 第一項第三号ロ: 銀行及びその子会社等の有する債権のうち（１）〜（５）に掲げるものの額及び（１）〜（４）の合計額を
記載した。 -/
@[provision "19_3/1/3/2", term "銀行及びその子会社等の有する債権（別紙様式第五号の二中の連結貸借対照表の有価証券中の社債、貸出金、外国為替、その他資産中の未収利息及び仮払金並びに支払承諾見返の各勘定に計上されるもの並びに有価証券の貸付けを行つている場合のその有価証券をいう。）のうち次に掲げるものの額及び（１）から（４）までに掲げるものの合計額"
    en "the amounts of the following among the claims held by the bank and its subsidiaries, etc., and the total amount of those listed in (1) through (4)"]
def «第十九条の三第一項第三号ロの事項を記載した» (w : «第十九条の三の事実») («説明書類» : Ref «第二十一条の説明書類») : Prop :=
  ∀ e ∈ [«第十九条の三第一項_記載事項».«破産更生債権及びこれらに準ずる債権の額», .«危険債権の額»,
      .«三月以上延滞債権の額», .«貸出条件緩和債権の額», .«正常債権の額», .«破産更生債権等の合計額»],
    e ∈ w.«第十九条の三_記載した事項» «説明書類»

instance (w : «第十九条の三の事実») («説明書類» : Ref «第二十一条の説明書類») :
    Decidable («第十九条の三第一項第三号ロの事項を記載した» w «説明書類») := by
  unfold «第十九条の三第一項第三号ロの事項を記載した»; infer_instance

/-- 第一項第三号: 銀行及びその子会社等の直近の二中間連結会計年度又は二連結会計年度における財産の状況に関する事項を
記載した（中間説明書類にあつては、ヘを除く。）。 -/
@[provision "19_3/1/3", term "銀行及びその子会社等の直近の二中間連結会計年度又は二連結会計年度における財産の状況に関する次に掲げる事項"
    en "the following matters on the financial condition of the bank and its subsidiaries, etc. in the most recent two interim consolidated fiscal years or two consolidated fiscal years"]
def «第十九条の三第一項第三号の事項を記載した» (w : «第十九条の三の事実») («説明書類» : Ref «第二十一条の説明書類») : Prop :=
  «第十九条の三第一項_記載事項».«連結貸借対照表連結損益計算書及び連結株主資本等変動計算書» ∈
    w.«第十九条の三_記載した事項» «説明書類» ∧
  «第十九条の三第一項第三号ロの事項を記載した» w «説明書類» ∧
  «第十九条の三第一項_記載事項».«自己資本の充実の状況について金融庁長官が別に定める事項» ∈
    w.«第十九条の三_記載した事項» «説明書類» ∧
  «第十九条の三第一項_記載事項».«経営の健全性の状況について金融庁長官が別に定める事項» ∈
    w.«第十九条の三_記載した事項» «説明書類» ∧
  «第十九条の三第一項_記載事項».«セグメント情報» ∈ w.«第十九条の三_記載した事項» «説明書類» ∧
  (¬ «第十九条の二_中間説明書類» w.«to第二十一条の事実» «説明書類» →
    «第十九条の三第一項_会計監査人の監査を受けている旨を記載した» w «説明書類») ∧
  «第十九条の三第一項_監査証明を受けている旨を記載した» w «説明書類» ∧
  «第十九条の三第一項_外部監査を受けている旨を記載した» w «説明書類»

instance (w : «第十九条の三の事実») («説明書類» : Ref «第二十一条の説明書類») :
    Decidable («第十九条の三第一項第三号の事項を記載した» w «説明書類») := by
  unfold «第十九条の三第一項第三号の事項を記載した»; infer_instance

/-- 第一項: 法第二十一条第二項前段に規定する内閣府令で定めるもの（連結して記載する説明書類の事項）は、第一号〜第六号に
掲げる事項（中間説明書類にあつては、第一号、第三号ヘ及び第四号に掲げる事項を除く。）とする。その事項をすべて
記載した。 -/
@[provision "19_3/1", term "法第二十一条第二項前段に規定する内閣府令で定めるものは、次に掲げる事項（中間説明書類にあつては、第一号、第三号ヘ及び第四号に掲げる事項を除く。）とする"
    en "the matters specified by Cabinet Office Order prescribed in the first sentence of Article 21, paragraph 2 of the Act are the following matters (for interim explanatory documents, excluding the matters listed in item 1, item 3 (f) and item 4)", defines part «銀行法».«第二十一条第一項_内閣府令で定める事項を記載した»]
def «第十九条の三第一項の事項を記載した» (w : «第十九条の三の事実») («説明書類» : Ref «第二十一条の説明書類») : Prop :=
  (¬ «第十九条の二_中間説明書類» w.«to第二十一条の事実» «説明書類» →
    «第十九条の三第一項第一号の事項を記載した» w «説明書類») ∧
  «第十九条の三第一項第二号の事項を記載した» w «説明書類» ∧
  «第十九条の三第一項第三号の事項を記載した» w «説明書類» ∧
  (¬ «第十九条の二_中間説明書類» w.«to第二十一条の事実» «説明書類» →
    «第十九条の三第一項_記載事項».«報酬等に関する事項» ∈ w.«第十九条の三_記載した事項» «説明書類») ∧
  «第十九条の三第一項_重要事象等の内容及び対応策を記載した» w «説明書類» ∧
  «第十九条の三第一項_採用する企業会計の基準を記載した» w «説明書類»

instance (w : «第十九条の三の事実») («説明書類» : Ref «第二十一条の説明書類») :
    Decidable («第十九条の三第一項の事項を記載した» w «説明書類») := by
  unfold «第十九条の三第一項の事項を記載した»; infer_instance

end «銀行法施行規則»
