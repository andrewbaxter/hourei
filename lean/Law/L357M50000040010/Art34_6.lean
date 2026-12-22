import Horei
import Law.L129AC0000000089.Persons
import Law.L410AC0000000130.Organs
import Law.L417AC0000000086.Company
import Law.L356AC0000000059.Art2
import Law.L356AC0000000059.Art52_9
import Law.L356AC0000000059.Art52_10
import Law.L357CO0000000040.Art15_4

/-! # 銀行法施行規則 第三十四条の六（銀行の主要株主基準値以上の数の議決権を保有する者になろうとする場合の認可の申請等）

法第五十二条の九第一項の認可の申請書の添付書面（第一項: 会社その他の法人、第二項: それ以外の者、
第三項: 保有者である法人の設立をしようとする者）、金融庁長官の審査に当たつての配慮事項（第四項）、
法第五十二条の九第一項第一号の内閣府令で定める事由（第五項）とその令第十五条の四第一号への準用
（第六項）を符号化する。

読み方（関係による符号化。`Horei.Relation`）:

* 認可の申請は法第五十二条の十の実体 `«第五十二条の十の認可の申請»`（内閣総理大臣に対してされ、第五十九条により
  金融庁長官が受ける同じ申請）であり、申請者と申請に係る法第五十二条の九の取引等は同条の事実
  （`«第五十二条の十_申請者»`・`«第五十二条の十_申請に係る取引等»`）による。規定は取引等の前の状況（`«取引等の前»`）と
  後の状況（`w`）と申請を受け取る。状況 `«第三十四条の六の事実»` は法第五十二条の十の事実と会社法の会社の事実を
  拡張する。
* 第一項・第二項の申請者は、その取引等について法第五十二条の九の
  `«各号の取引等により銀行の主要株主基準値以上の数の議決権の保有者になろうとする者»` に当たり、申請者が取引等の
  保有者となる者であるもの（参照符号化は申請者がその者であることを問えなかつた。）。法人であるかは
  `«民法».«法人»` で判断する。第三項の申請者は同条の `«主要株主基準値以上の議決権の保有者である法人の設立をしようと
  する者»` であり、設立法人は取引等の保有者となる者（設立される法人）である。
* 第一項第二号ハ・ニ、第三項第二号ロ・ハの機関設計（監査等委員会設置会社、指名委員会等設置会社、
  会計参与設置会社）は当該法人（設立法人）の会社法の事実（`«会社法».«会社としての事実»`）で、当該法人が
  法第二条の `«会社»` である場合に限つて判断する。
* 添付書面は一つの列挙 `«第三十四条の六の添付書面»` で表し、申請の事実として添付した書面を（書面、類する書面で
  あるか）の組の一覧で問う。第一項第二号・第三項第二号の書面は、外国の法人であることその他の理由によりその書面
  がない場合には、類する書面で足りる。第一項第二号ヘ・第三項第二号ホの決議を要するかは取引等の事実とする。
* 第一項第三号のネットプレゼントバリューは、収入又は支出の増加及び減少のそれぞれを、対応する期間の
  金利で割り引いた現在価値（金額 ÷ (1 + 金利)^期間数）の合計として計算する（増加する収入と減少する
  支出を正、減少する収入と増加する支出を負とする。）。ストレステストは書面の内容の定義であり、
  何も判断しない。
* 認可申請書の提出の義務は申請者が金融庁長官（本条が名指す。）に対して負い、期限の定めがないので
  `.continuing` とする。第四項の配慮は、法第五十二条の十の審査の義務が生ずる申請について金融庁長官が負う
  （参照符号化は同条の審査を問えず `lint: allow reference` としていた。）。第四項の「申請者等」は法第五十二条の十の
  `«第五十二条の十の法人申請者等»`（申請者又は設立される法人）であり、各号の事項は申請者等とその銀行についての
  不確定概念（`status "open"`）。
* 第五項の事由は取引等の事実 `«第三十四条の六_議決権の取得の事由»`（各号のいずれかによるかを `«第三十四条の六_次に掲げる事由による»` で問い、その別はそれが true のときに限り読む。旧符号化は
  文にない「各号以外の事由」の構成子を置いていた。）とし、法第五十二条の九第一項第一号括弧書の
  委任の定義に答える（`defines`）。第六項は同じ事実を令第十五条の四第一号の会社等の議決権の取得について読み、
  同号括弧書の委任の定義に答える。 -/

-- lint: allow party 34_6/1/5 「当該銀行」は添付書面（認可後に当該銀行との間に有することを予定する関係及び方針）に記載する内容を示す語であり、本号はある者が銀行であるかを判断しない。認可申請に係る銀行は法第五十二条の九第一項の取引等の事実（«第五十二条の十の事実»）で特定され、申請者が会社その他の法人であることは «第三十四条の六第一項の申請者» で判断している。«第三十七条_事項に係る銀行» は法第三十七条の届出事項に係る銀行の定義であり、本条とは無関係である。
-- lint: allow party 34_6/3/5 第一項第五号と同じ理由による（申請者は «第三十四条の六第三項の申請者» で判断している。）。
-- lint: allow party 34_6/4/1 「当該銀行」は配慮事項（申請者等が当該銀行の議決権を取得又は保有する目的、当該銀行の業務の健全かつ適切な運営）の内容を述べる語であり、本号は金融庁長官の判断に委ねられる評価（status "open"）を申請者等とその銀行について問う。その銀行は法第五十二条の十の審査に係る申請の事実で特定される。«第三十七条_事項に係る銀行» は本条とは無関係な定義である。
-- lint: allow party 34_6/5/4 「当該銀行が株式の転換を行つたこと」は議決権の割合の増加の事由の内容であり、本号はある者が銀行であるかを判断しない。その銀行は法第五十二条の九第一項の取引等に係る銀行（«第五十二条の九の事実»）として特定されており、事由は取引等についての事実として問う。«第三十七条_事項に係る銀行»・«第十九条の四の銀行» 等は本条とは無関係な定義である。
-- lint: allow party 34_6/5/5 第五項第四号と同じ理由による。
-- lint: allow party 34_6/5/6 第五項第四号と同じ理由による。
-- lint: allow party 34_6/5/7 第五項第四号と同じ理由による。

open Horei «銀行法» «銀行法施行令»

namespace «銀行法施行規則»

instrument "357M50000040010" "357M50000040010_20260930_508M60000002086" "府省令" "銀行法施行規則"

/-! ## 添付書面 -/

/-- 第一項から第三項までの各号: 認可申請書に添付する書面。 -/
@[provision "34_6/1", term "次に掲げる書面" en "the following documents"]
inductive «第三十四条の六の添付書面» where
  /-- 第一項第一号・第三項第一号: 理由書。 -/
  | «理由書»
  /-- 第一項第二号イ・第三項第二号イ: 定款。 -/
  | «定款»
  /-- 第一項第二号ロ: 法人の登記事項証明書。 -/
  | «法人の登記事項証明書»
  /-- 第一項第二号ハ・第三項第二号ロ: 取締役の履歴書。 -/
  | «取締役の履歴書»
  /-- 第一項第二号ハ・第三項第二号ロ: 監査役の履歴書。 -/
  | «監査役の履歴書»
  /-- 第一項第二号ハ・第三項第二号ロ: 執行役の履歴書。 -/
  | «執行役の履歴書»
  /-- 第一項第二号ニ・第三項第二号ハ: 会計参与の履歴書。 -/
  | «会計参与の履歴書»
  /-- 第一項第二号ホ: 総株主又は総出資者の議決権の百分の五を超える議決権を保有する者の氏名、住所又は
  居所、国籍及び職業（法人その他の団体にあつては、名称、主たる事務所の所在地及び営んでいる事業の内容）
  並びにその保有する議決権の数を記載した書面。 -/
  | «百分の五を超える議決権を保有する者を記載した書面»
  /-- 第三項第二号ニ: 百分の五を超える議決権を保有することとなる者について同様の事項を記載した書面。 -/
  | «百分の五を超える議決権を保有することとなる者を記載した書面»
  /-- 第一項第二号ヘ: 株主総会の議事録又は取締役会の議事録（これらに準ずる機関において必要な手続が
  あつたことを証する書面を含む。）。 -/
  | «株主総会又は取締役会の議事録»
  /-- 第三項第二号ホ: 創立総会の議事録（株式移転、合併又は会社分割により設立される場合にあつては、
  株主総会の議事録その他必要な手続があつたことを証する書面）。 -/
  | «創立総会の議事録等»
  /-- 第一項第二号ト・第三項第二号ヘ: 主たる事務所の位置を記載した書面。 -/
  | «主たる事務所の位置を記載した書面»
  /-- 第一項第二号チ・第三項第二号ト: 業務の内容を記載した書面。 -/
  | «業務の内容を記載した書面»
  /-- 第一項第二号リ: 最終の貸借対照表、損益計算書、株主資本等変動計算書その他当該法人の最近における
  業務、財産及び損益の状況を知ることができる書面。 -/
  | «最終の貸借対照表等»
  /-- 第三項第二号チ: 資本金の額その他の当該設立後における財産の状況を知ることができる書面。 -/
  | «設立後における財産の状況を知ることができる書面»
  /-- 第一項第二号ヌ・第三項第二号リ: 当該銀行の議決権の保有に係る体制を記載した書面。 -/
  | «銀行の議決権の保有に係る体制を記載した書面»
  /-- 第一項第二号ル・第二項第二号・第三項第二号ヌ: その保有する当該銀行の議決権の数及び当該認可後に
  取得又は保有しようとする当該銀行の議決権の数を記載した書面。 -/
  | «保有し及び取得又は保有しようとする銀行の議決権の数を記載した書面»
  /-- 第一項第二号ヲ・第三項第二号ル: その子会社等の名称、主たる営業所又は事務所の位置及び業務の内容
  を記載した書面。 -/
  | «子会社等の名称等を記載した書面»
  /-- 第一項第三号: 当該認可後五事業年度におけるその保有する当該銀行の議決権に係るキャッシュ・フローの
  見込み及びネットプレゼントバリューを記載した書面。 -/
  | «認可後五事業年度のキャッシュ・フローの見込みを記載した書面»
  /-- 第三項第三号: 当該設立後五事業年度における同様の見込みを記載した書面。 -/
  | «設立後五事業年度のキャッシュ・フローの見込みを記載した書面»
  /-- 第一項第四号・第三項第四号: 前号のネットプレゼントバリューに係るストレステスト（計算の前提となる
  事項について過去の一定期間の変化その他の合理的な範囲での変化があつたものとして、異なる値を別途計算
  すること）の結果を記載した書面。 -/
  | «ストレステストの結果を記載した書面»
  /-- 第一項第五号: 当該認可後に当該銀行との間に有することを予定する人事、資金、技術、取引等における
  関係及び当該関係に係る方針（業務の運営に影響を与える可能性がある場合は、健全かつ適切な運営を
  確保するための体制を含む。）。 -/
  | «認可後の銀行との関係及び方針»
  /-- 第三項第五号: 当該設立後に当該銀行との間に有することを予定する関係及び方針。 -/
  | «設立後の銀行との関係及び方針»
  /-- 第一項第六号・第三項第六号: その他法第五十二条の十第一号に掲げる基準に適合するかどうかの審査を
  するため参考となるべき事項を記載した書面。 -/
  | «第五十二条の十第一号の審査の参考となるべき事項を記載した書面»
  /-- 第二項第一号: 当該者の名称又は氏名、主たる事務所の所在地又は住所若しくは居所及び営んでいる事業
  又は職業を記載した書面。 -/
  | «名称又は氏名等を記載した書面»
  /-- 第二項第三号: 当該者が総株主又は総出資者の議決権の百分の二十以上の数の議決権を保有する法人の名称、
  主たる営業所又は事務所の位置及び業務の内容を記載した書面。 -/
  | «百分の二十以上の議決権を保有する法人を記載した書面»
  /-- 第二項第四号: その他法第五十二条の十第二号に掲げる基準に適合するかどうかの審査をするため参考と
  なるべき事項を記載した書面。 -/
  | «第五十二条の十第二号の審査の参考となるべき事項を記載した書面»
  deriving Repr, DecidableEq
attribute [provision "34_6/1", term "理由書" en "statement of reasons"] «銀行法施行規則».«第三十四条の六の添付書面».«理由書»
attribute [provision "34_6/1", term "定款" en "articles of incorporation"] «銀行法施行規則».«第三十四条の六の添付書面».«定款»
attribute [provision "34_6/1", term "法人の登記事項証明書" en "certificate of registered matters of the juridical person"] «銀行法施行規則».«第三十四条の六の添付書面».«法人の登記事項証明書»
attribute [provision "34_6/1", term "取締役" "の履歴書" en "résumés of the directors"] «銀行法施行規則».«第三十四条の六の添付書面».«取締役の履歴書»
attribute [provision "34_6/1", term "監査役" "の履歴書" en "résumés of the company auditors"] «銀行法施行規則».«第三十四条の六の添付書面».«監査役の履歴書»
attribute [provision "34_6/1", term "執行役）の履歴書" en "résumés of the executive officers"] «銀行法施行規則».«第三十四条の六の添付書面».«執行役の履歴書»
attribute [provision "34_6/1", term "会計参与の履歴書" en "résumés of the accounting advisors"] «銀行法施行規則».«第三十四条の六の添付書面».«会計参与の履歴書»
attribute [provision "34_6/1", term "その総株主又は総出資者の議決権の百分の五を超える議決権を保有する者の氏名、住所又は居所、国籍及び職業（当該者が法人その他の団体である場合には、その名称、主たる事務所の所在地及び営んでいる事業の内容）並びにその保有する議決権の数を記載した書面" en "document stating the name, address or residence, nationality and occupation (for a juridical person or other body, its name, principal office location and business) of each person holding more than five percent of the voting rights of all shareholders or members, and the number of voting rights held"] «銀行法施行規則».«第三十四条の六の添付書面».«百分の五を超える議決権を保有する者を記載した書面»
attribute [provision "34_6/3", term "その総株主又は総出資者の議決権の百分の五を超える議決権を保有することとなる者の氏名、住所又は居所、国籍及び職業（当該者が法人その他の団体である場合には、その名称、主たる事務所の所在地及び営んでいる事業の内容）並びにその保有する議決権の数を記載した書面" en "document stating the name, address or residence, nationality and occupation (for a juridical person or other body, its name, principal office location and business) of each person who will hold more than five percent of the voting rights of all shareholders or members, and the number of voting rights held"] «銀行法施行規則».«第三十四条の六の添付書面».«百分の五を超える議決権を保有することとなる者を記載した書面»
attribute [provision "34_6/1", term "株主総会の議事録又は取締役会の議事録（これらに準ずる機関において必要な手続があつたことを証する書面を含む。）" en "minutes of the shareholders' meeting or of the board of directors (including documents evidencing the necessary procedures in equivalent bodies)"] «銀行法施行規則».«第三十四条の六の添付書面».«株主総会又は取締役会の議事録»
attribute [provision "34_6/3", term "創立総会の議事録（当該設立法人が株式移転、合併又は会社分割により設立される場合にあつては、これに関する株主総会の議事録その他必要な手続があつたことを証する書面）" en "minutes of the organizational meeting (for an incorporation by share transfer, merger or company split, minutes of the shareholders' meeting or other documents evidencing the necessary procedures)"] «銀行法施行規則».«第三十四条の六の添付書面».«創立総会の議事録等»
attribute [provision "34_6/1", term "主たる事務所の位置を記載した書面" en "document stating the location of the principal office"] «銀行法施行規則».«第三十四条の六の添付書面».«主たる事務所の位置を記載した書面»
attribute [provision "34_6/1", term "業務の内容を記載した書面" en "document stating the content of the business"] «銀行法施行規則».«第三十四条の六の添付書面».«業務の内容を記載した書面»
attribute [provision "34_6/1", term "最終の貸借対照表、損益計算書、株主資本等変動計算書その他当該法人の最近における業務、財産及び損益の状況を知ることができる書面" en "latest balance sheet, profit and loss statement, statement of changes in shareholders' equity and other documents showing the recent state of the juridical person's business, assets and profits and losses"] «銀行法施行規則».«第三十四条の六の添付書面».«最終の貸借対照表等»
attribute [provision "34_6/3", term "資本金の額その他の当該設立後における財産の状況を知ることができる書面" en "documents showing the amount of stated capital and other aspects of the state of assets after the incorporation"] «銀行法施行規則».«第三十四条の六の添付書面».«設立後における財産の状況を知ることができる書面»
attribute [provision "34_6/1", term "当該銀行の議決権の保有に係る体制を記載した書面" en "document stating the framework for holding the bank's voting rights"] «銀行法施行規則».«第三十四条の六の添付書面».«銀行の議決権の保有に係る体制を記載した書面»
attribute [provision "34_6/1", term "その保有する当該銀行の議決権の数及び当該認可後に取得又は保有しようとする当該銀行の議決権の数を記載した書面" en "document stating the number of the bank's voting rights held and the number intended to be acquired or held after the authorization"] «銀行法施行規則».«第三十四条の六の添付書面».«保有し及び取得又は保有しようとする銀行の議決権の数を記載した書面»
attribute [provision "34_6/1", term "その子会社等の名称、主たる営業所又は事務所の位置及び業務の内容を記載した書面" en "document stating the names, principal business office locations and business of its subsidiaries, etc."] «銀行法施行規則».«第三十四条の六の添付書面».«子会社等の名称等を記載した書面»
attribute [provision "34_6/1", term "当該認可後五事業年度におけるその保有する当該銀行の議決権に係るキャッシュ・フローの見込み及び当該見込みのネットプレゼントバリュー" "を記載した書面" en "document stating the projected cash flows relating to the bank's voting rights held in the five business years after the authorization and their net present value"] «銀行法施行規則».«第三十四条の六の添付書面».«認可後五事業年度のキャッシュ・フローの見込みを記載した書面»
attribute [provision "34_6/3", term "当該設立後五事業年度におけるその保有する当該銀行の議決権に係るキャッシュ・フローの見込み及び当該見込みのネットプレゼントバリューを記載した書面" en "document stating the projected cash flows relating to the bank's voting rights held in the five business years after the incorporation and their net present value"] «銀行法施行規則».«第三十四条の六の添付書面».«設立後五事業年度のキャッシュ・フローの見込みを記載した書面»
attribute [provision "34_6/1", term "前号のネットプレゼントバリューに係るストレステスト（ネットプレゼントバリューの計算の前提となる事項について当該事項の過去の一定期間の変化その他の合理的な範囲での変化があつたものとして、当該ネットプレゼントバリューとは異なる値を別途計算することをいう。第三項において同じ。）の結果を記載した書面" en "document stating the results of a stress test (separately computing a different value on the assumption that the premises of the net present value calculation have changed within a reasonable range, such as their change over a past period) on the net present value under the preceding item"] «銀行法施行規則».«第三十四条の六の添付書面».«ストレステストの結果を記載した書面»
attribute [provision "34_6/1", term "当該認可後に当該銀行との間に有することを予定する人事、資金、技術、取引等における関係及び当該関係に係る方針（当該関係が当該銀行の業務の運営に影響を与える可能性がある場合にあつては、当該銀行の業務の健全かつ適切な運営を確保するための体制を含む。第三項において同じ。）" en "relationships in personnel, funds, technology, transactions, etc. planned with the bank after the authorization and the policy on them (including, where they may affect the bank's operations, the framework for ensuring sound and appropriate operation)"] «銀行法施行規則».«第三十四条の六の添付書面».«認可後の銀行との関係及び方針»
attribute [provision "34_6/3", term "当該設立後に当該銀行との間に有することを予定する人事、資金、技術、取引等における関係及び当該関係に係る方針" en "relationships in personnel, funds, technology, transactions, etc. planned with the bank after the incorporation and the policy on them"] «銀行法施行規則».«第三十四条の六の添付書面».«設立後の銀行との関係及び方針»
attribute [provision "34_6/1", term "その他法第五十二条の十第一号に掲げる基準に適合するかどうかの審査をするため参考となるべき事項を記載した書面" en "document stating other matters useful for examining conformity with the standard in Article 52-10(i) of the Act"] «銀行法施行規則».«第三十四条の六の添付書面».«第五十二条の十第一号の審査の参考となるべき事項を記載した書面»
attribute [provision "34_6/2", term "当該者の名称又は氏名、主たる事務所の所在地又は住所若しくは居所及び営んでいる事業又は職業を記載した書面" en "document stating the person's name, principal office location or address or residence, and business or occupation"] «銀行法施行規則».«第三十四条の六の添付書面».«名称又は氏名等を記載した書面»
attribute [provision "34_6/2", term "当該者が総株主又は総出資者の議決権の百分の二十以上の数の議決権を保有する法人の名称、主たる営業所又は事務所の位置及び業務の内容を記載した書面" en "document stating the names, principal business office locations and business of juridical persons in which the person holds twenty percent or more of the voting rights of all shareholders or members"] «銀行法施行規則».«第三十四条の六の添付書面».«百分の二十以上の議決権を保有する法人を記載した書面»
attribute [provision "34_6/2", term "その他法第五十二条の十第二号に掲げる基準に適合するかどうかの審査をするため参考となるべき事項を記載した書面" en "document stating other matters useful for examining conformity with the standard in Article 52-10(ii) of the Act"] «銀行法施行規則».«第三十四条の六の添付書面».«第五十二条の十第二号の審査の参考となるべき事項を記載した書面»

/-! ## 事実 -/

/-- 第三十四条の六の判断に必要な、法第五十二条の九第一項の認可の申請（法第五十二条の十の申請）、申請に係る
取引等、申請者等とその銀行についての事実。法第五十二条の十の事実（取引等の前後の状況を含む。）と会社法の
会社の事実を拡張する。 -/
@[provision "34_6", situation]
structure «第三十四条の六の事実» extends «第五十二条の十の事実», «会社法».«会社の事実» where
  /-- その申請について、申請者が法第五十二条の九第一項の認可を受けようとするか。 -/
  «第三十四条の六_同項の認可を受けようとする» : Ref «第五十二条の十の認可の申請» → Bool
  /-- その申請の認可申請書を金融庁長官に提出したか。 -/
  «第三十四条の六_認可申請書を金融庁長官に提出した» : Ref «第五十二条の十の認可の申請» → Bool
  /-- その認可申請書に添付した書面（書面、その書面に類する書面であるか）。 -/
  «第三十四条の六_添付した書面» : Ref «第五十二条の十の認可の申請» → List («第三十四条の六の添付書面» × Bool)
  /-- 第一項第二号・第三項第二号括弧書: 当該法人（設立法人）が外国の法人であることその他の理由によりない
  書面。 -/
  «第三十四条の六_外国の法人であることその他の理由によりない書面» :
    Ref «第五十二条の十の認可の申請» → List «第三十四条の六の添付書面»
  /-- 第一項第二号ヘ: その取引又は行為が株主総会又は取締役会（これらに準ずる機関を含む。）の決議を要する
  ものであるか（第一項各号の取引又は行為である場合に限つて問う。）。 -/
  «第三十四条の六_取引又は行為が株主総会又は取締役会の決議を要する» : Ref «主要株主となる取引等» → Bool
  /-- 第三項第二号ホ: その設立が創立総会の決議（株式移転、合併又は会社分割により設立される場合に
  あつては、株主総会の決議その他必要な手続）を要するものであるか（設立である場合に限つて問う。）。 -/
  «第三十四条の六_設立が創立総会の決議を要する» : Ref «主要株主となる取引等» → Bool
  /-- 第四項第一号前段: 申請者等がその銀行の議決権を取得又は保有する目的が銀行の業務の公共性を損なわない
  ことが明らかであるか（不確定概念）。 -/
  «第三十四条の六_保有の目的が公共性を損なわないことが明らか» :
    («申請者等» : Ref «民法».«人») → («銀行» : Ref «民法».«人») → Bool
  /-- 第四項第一号後段: 申請者等の財産及び収支の状況、その銀行と有する関係その他の保有に係る事由により
  その銀行の業務の健全かつ適切な運営が損なわれるおそれが極めて少ないと認められる体制が整備されているか
  （不確定概念）。 -/
  «第三十四条の六_運営が損なわれるおそれが極めて少ない体制が整備されている» :
    («申請者等» : Ref «民法».«人») → («銀行» : Ref «民法».«人») → Bool
  /-- 第四項第二号前段: 議決権の保有に係る体制等に照らし、申請者等がその銀行の的確かつ公正な経営管理の
  遂行を妨げないことが明らかであるか（不確定概念）。 -/
  «第三十四条の六_経営管理の遂行を妨げないことが明らか» :
    («申請者等» : Ref «民法».«人») → («銀行» : Ref «民法».«人») → Bool
  /-- 第四項第二号後段: 申請者等が十分な社会的信用を有する者であるか（不確定概念）。 -/
  «第三十四条の六_申請者等が十分な社会的信用を有する» : Ref «民法».«人» → Bool
  /-- 第四項: 金融庁長官がその申請の審査に当たり各号の事項に配慮したか。 -/
  «第三十四条の六_金融庁長官が第四項各号の事項に配慮した» : Ref «第五十二条の十の認可の申請» → Bool
attribute [provision "34_6/1", term "同項の認可を受けようとする" en "seeks the authorization under Article 52-9(1) of the Act"] «銀行法施行規則».«第三十四条の六の事実».«第三十四条の六_同項の認可を受けようとする»
attribute [provision "34_6/1", term "金融庁長官に提出" en "has submitted the application for authorization to the Commissioner of the Financial Services Agency"] «銀行法施行規則».«第三十四条の六の事実».«第三十四条の六_認可申請書を金融庁長官に提出した»
attribute [provision "34_6/1/2", term "外国の法人であることその他の理由により次に掲げる書面の一部がない" en "documents unavailable because the juridical person is a foreign juridical person or for other reasons"] «銀行法施行規則».«第三十四条の六の事実».«第三十四条の六_外国の法人であることその他の理由によりない書面»
attribute [provision "34_6/1/2/6", term "株主総会又は取締役会（これらに準ずる機関を含む。）の決議を要する" en "requires a resolution of the shareholders' meeting or the board of directors (including equivalent bodies)"] «銀行法施行規則».«第三十四条の六の事実».«第三十四条の六_取引又は行為が株主総会又は取締役会の決議を要する»
attribute [provision "34_6/3/2/5", term "創立総会の決議を要する" en "requires a resolution of the organizational meeting"] «銀行法施行規則».«第三十四条の六の事実».«第三十四条の六_設立が創立総会の決議を要する»
attribute [provision "34_6/1", term "書面を添付" en "documents attached (each with whether it is a similar document)"] «銀行法施行規則».«第三十四条の六の事実».«第三十四条の六_添付した書面»
attribute [provision "34_6/4/1", term "銀行の業務の公共性を損なわないことが明らか" en "clearly does not impair the public nature of banking business"] «銀行法施行規則».«第三十四条の六の事実».«第三十四条の六_保有の目的が公共性を損なわないことが明らか»
attribute [provision "34_6/4/1", term "運営が損なわれるおそれが極めて少ないと認められる体制が整備されている" en "has a system in place under which the risk of impairing the sound and appropriate operation of the bank's business is deemed extremely small"] «銀行法施行規則».«第三十四条の六の事実».«第三十四条の六_運営が損なわれるおそれが極めて少ない体制が整備されている»
attribute [provision "34_6/4/2", term "的確かつ公正な経営管理の遂行を妨げないことが明らか" en "clearly does not obstruct the proper and fair management of the bank"] «銀行法施行規則».«第三十四条の六の事実».«第三十四条の六_経営管理の遂行を妨げないことが明らか»
attribute [provision "34_6/4/2", term "十分な社会的信用を有する" en "has sufficient social credibility"] «銀行法施行規則».«第三十四条の六の事実».«第三十四条の六_申請者等が十分な社会的信用を有する»
attribute [provision "34_6/4", term "次に掲げる事項に配慮" actor "金融庁長官" en "was examined by the Commissioner with consideration given to the matters listed in the items of paragraph 4"] «銀行法施行規則».«第三十四条の六の事実».«第三十四条の六_金融庁長官が第四項各号の事項に配慮した»

/-- その申請に係る法第五十二条の九の取引等。 -/
@[provision "34_6/1/2/6", term "当該認可に係る法第五十二条の九第一項各号に掲げる取引又は行為" en "the transaction or act under the items of Article 52-9(1) of the Act to which the authorization relates"]
def «第三十四条の六_申請に係る取引等» (w : «第三十四条の六の事実») («申請» : Ref «第五十二条の十の認可の申請») :
    Ref «主要株主となる取引等» :=
  w.«第五十二条の十_申請に係る取引等» «申請»

/-- その申請をした者（第一項の「当該法人」、第二項の「当該者」）。 -/
@[provision "34_6/1/2", term "当該法人" en "the juridical person (the applicant)"]
def «第三十四条の六_当該法人» (w : «第三十四条の六の事実») («申請» : Ref «第五十二条の十の認可の申請») :
    Ref «民法».«人» :=
  w.«第五十二条の十_申請者» «申請»

/-- 第三項第二号: 当該認可を受けて設立される会社その他の法人（設立法人。申請に係る法第五十二条の九の取引等の
保有者となる者）。 -/
@[provision "34_6/3/2", term "当該認可を受けて設立される会社その他の法人（以下この項において「設立法人」という" en "the company or other juridical person to be incorporated upon the authorization (the \"incorporated juridical person\")"]
def «第三十四条の六_設立法人» (w : «第三十四条の六の事実») («申請» : Ref «第五十二条の十の認可の申請») :
    Ref «民法».«人» :=
  w.«主要株主基準値以上の議決権の保有者となる者» («第三十四条の六_申請に係る取引等» w «申請»)

/-- 書面 s を（類する書面でなく）添付した。 -/
@[provision "34_6/1", term "書面を添付" en "attached the document (not a similar one)"]
def «第三十四条の六_書面を添付した» (w : «第三十四条の六の事実») («申請» : Ref «第五十二条の十の認可の申請»)
    (s : «第三十四条の六の添付書面») : Prop :=
  (s, false) ∈ w.«第三十四条の六_添付した書面» «申請»

instance (w : «第三十四条の六の事実») (a : Ref «第五十二条の十の認可の申請») (s : «第三十四条の六の添付書面») :
    Decidable («第三十四条の六_書面を添付した» w a s) := by
  unfold «第三十四条の六_書面を添付した»; infer_instance

/-- 第一項第二号括弧書: 当該法人が外国の法人であることその他の理由により書面の一部がない場合には、
当該書面に類する書面を添付すれば足りる。 -/
@[provision "34_6/1/2", term "当該法人が外国の法人であることその他の理由により次に掲げる書面の一部がない場合には、当該書面に類する書面" en "where some of the following documents do not exist because the juridical person is a foreign juridical person or for other reasons, documents similar to them"]
def «第三十四条の六第一項第二号の書面又は類する書面を添付した» (w : «第三十四条の六の事実»)
    («申請» : Ref «第五十二条の十の認可の申請») (s : «第三十四条の六の添付書面») : Prop :=
  «第三十四条の六_書面を添付した» w «申請» s ∨
  (s ∈ w.«第三十四条の六_外国の法人であることその他の理由によりない書面» «申請» ∧
    (s, true) ∈ w.«第三十四条の六_添付した書面» «申請»)

instance (w : «第三十四条の六の事実») (a : Ref «第五十二条の十の認可の申請») (s : «第三十四条の六の添付書面») :
    Decidable («第三十四条の六第一項第二号の書面又は類する書面を添付した» w a s) := by
  unfold «第三十四条の六第一項第二号の書面又は類する書面を添付した»; infer_instance

/-! ## 第一項 会社その他の法人 -/

/-- 第一項: 法第五十二条の九第一項各号に掲げる取引又は行為により一の銀行の主要株主基準値以上の数の議決権
を保有する者になろうとする会社その他の法人が、同項の認可を受けようとする（申請者がその取引等の保有者と
なる者であり、法人である。）。 -/
@[provision "34_6/1", term "主要株主基準値以上の数の議決権を保有する者になろうとする会社その他の法人"
    en "company or other juridical person intending to become a holder of voting rights at or above the major shareholder threshold"]
def «第三十四条の六第一項の申請者» («取引等の前» w : «第三十四条の六の事実»)
    («申請» : Ref «第五十二条の十の認可の申請») : Prop :=
  w.«第三十四条の六_同項の認可を受けようとする» «申請» = true ∧
  «各号の取引等により銀行の主要株主基準値以上の数の議決権の保有者になろうとする者»
    «取引等の前».«to第五十二条の九の事実» w.«to第五十二条の九の事実» («第三十四条の六_申請に係る取引等» w «申請») ∧
  «第三十四条の六_当該法人» w «申請» =
    w.«主要株主基準値以上の議決権の保有者となる者» («第三十四条の六_申請に係る取引等» w «申請») ∧
  «民法».«法人» (w.«人としての事実» («第三十四条の六_当該法人» w «申請»))

instance («取引等の前» w : «第三十四条の六の事実») (a : Ref «第五十二条の十の認可の申請») :
    Decidable («第三十四条の六第一項の申請者» «取引等の前» w a) := by
  unfold «第三十四条の六第一項の申請者»; infer_instance

/-- 第一項第一号: 理由書。 -/
@[provision "34_6/1/1", term "理由書" en "statement of reasons"]
def «第三十四条の六第一項第一号の書面» : List «第三十四条の六の添付書面» := [.«理由書»]

/-- 第一項第二号イ: 定款。 -/
@[provision "34_6/1/2/1", term "定款" en "articles of incorporation"]
def «第三十四条の六第一項第二号イの書面» : List «第三十四条の六の添付書面» := [.«定款»]

/-- 第一項第二号ロ: 法人の登記事項証明書。 -/
@[provision "34_6/1/2/2", term "法人の登記事項証明書" en "certificate of registered matters of the juridical person"]
def «第三十四条の六第一項第二号ロの書面» : List «第三十四条の六の添付書面» := [.«法人の登記事項証明書»]

/-- 第一項第二号ハ: 取締役及び監査役（監査等委員会設置会社にあつては取締役、指名委員会等設置会社に
あつては取締役及び執行役）の履歴書。当該法人（又は設立法人）が会社である場合に限つて機関設計を問う。 -/
@[provision "34_6/1/2/3", term "取締役及び監査役（監査等委員会設置会社にあつては取締役、指名委員会等設置会社にあつては取締役及び執行役）の履歴書" en "résumés of the directors and company auditors (directors for a company with an audit and supervisory committee; directors and executive officers for a company with nominating committee, etc.)"]
def «第三十四条の六第一項第二号ハの書面» (w : «第三十四条の六の事実») («当該法人» : Ref «民法».«人») :
    List «第三十四条の六の添付書面» :=
  if «銀行法».«会社» w.«to人及び法人の事実» «当該法人» ∧
      «会社法».«監査等委員会設置会社» (w.«会社としての事実» «当該法人»)
  then [.«取締役の履歴書»]
  else if «銀行法».«会社» w.«to人及び法人の事実» «当該法人» ∧
      «会社法».«指名委員会等設置会社» (w.«会社としての事実» «当該法人»)
  then [.«取締役の履歴書», .«執行役の履歴書»]
  else [.«取締役の履歴書», .«監査役の履歴書»]

/-- 第一項第二号ニ: 会計参与設置会社にあつては、会計参与の履歴書。 -/
@[provision "34_6/1/2/4", term "会計参与設置会社にあつては、会計参与の履歴書" en "for a company with accounting advisors, résumés of the accounting advisors"]
def «第三十四条の六第一項第二号ニの書面» (w : «第三十四条の六の事実») («当該法人» : Ref «民法».«人») :
    List «第三十四条の六の添付書面» :=
  if «銀行法».«会社» w.«to人及び法人の事実» «当該法人» ∧
      «会社法».«会計参与設置会社» (w.«会社としての事実» «当該法人»)
  then [.«会計参与の履歴書»] else []

/-- 第一項第二号ホ: 百分の五を超える議決権を保有する者を記載した書面。 -/
@[provision "34_6/1/2/5", term "その総株主又は総出資者の議決権の百分の五を超える議決権を保有する者の氏名、住所又は居所、国籍及び職業（当該者が法人その他の団体である場合には、その名称、主たる事務所の所在地及び営んでいる事業の内容）並びにその保有する議決権の数を記載した書面" en "document stating the persons holding more than five percent of the voting rights and the number of voting rights they hold"]
def «第三十四条の六第一項第二号ホの書面» : List «第三十四条の六の添付書面» :=
  [.«百分の五を超える議決権を保有する者を記載した書面»]

/-- 第一項第二号ヘ: 当該認可に係る取引又は行為が株主総会又は取締役会（これらに準ずる機関を含む。）の
決議を要するものである場合には、株主総会又は取締役会の議事録。 -/
@[provision "34_6/1/2/6", term "当該認可に係る法第五十二条の九第一項各号に掲げる取引又は行為が株主総会又は取締役会（これらに準ずる機関を含む。）の決議を要するものである場合には、これに関する株主総会の議事録又は取締役会の議事録（これらに準ずる機関において必要な手続があつたことを証する書面を含む。）" en "where the transaction or act requires a resolution of the shareholders' meeting or board of directors, the minutes of that meeting or board"]
def «第三十四条の六第一項第二号ヘの書面» («取引等の前» w : «第三十四条の六の事実»)
    («申請» : Ref «第五十二条の十の認可の申請») : List «第三十四条の六の添付書面» :=
  if «五十二条の九第一項各号の取引又は行為» «取引等の前».«to第五十二条の九の事実»
        w.«to第五十二条の九の事実» («第三十四条の六_申請に係る取引等» w «申請») ∧
      w.«第三十四条の六_取引又は行為が株主総会又は取締役会の決議を要する»
        («第三十四条の六_申請に係る取引等» w «申請») = true
  then [.«株主総会又は取締役会の議事録»] else []

/-- 第一項第二号ト: 主たる事務所の位置を記載した書面。 -/
@[provision "34_6/1/2/7", term "主たる事務所の位置を記載した書面" en "document stating the location of the principal office"]
def «第三十四条の六第一項第二号トの書面» : List «第三十四条の六の添付書面» :=
  [.«主たる事務所の位置を記載した書面»]

/-- 第一項第二号チ: 業務の内容を記載した書面。 -/
@[provision "34_6/1/2/8", term "業務の内容を記載した書面" en "document stating the content of the business"]
def «第三十四条の六第一項第二号チの書面» : List «第三十四条の六の添付書面» := [.«業務の内容を記載した書面»]

/-- 第一項第二号リ: 最終の貸借対照表、損益計算書、株主資本等変動計算書その他の書面。 -/
@[provision "34_6/1/2/9", term "最終の貸借対照表、損益計算書、株主資本等変動計算書その他当該法人の最近における業務、財産及び損益の状況を知ることができる書面" en "latest balance sheet, profit and loss statement, statement of changes in shareholders' equity and other documents showing the recent state of business, assets and profits and losses"]
def «第三十四条の六第一項第二号リの書面» : List «第三十四条の六の添付書面» := [.«最終の貸借対照表等»]

/-- 第一項第二号ヌ: 当該銀行の議決権の保有に係る体制を記載した書面。 -/
@[provision "34_6/1/2/10", term "当該銀行の議決権の保有に係る体制を記載した書面" en "document stating the framework for holding the bank's voting rights"]
def «第三十四条の六第一項第二号ヌの書面» : List «第三十四条の六の添付書面» :=
  [.«銀行の議決権の保有に係る体制を記載した書面»]

/-- 第一項第二号ル: 保有する当該銀行の議決権の数及び認可後に取得又は保有しようとする数を記載した書面。 -/
@[provision "34_6/1/2/11", term "その保有する当該銀行の議決権の数及び当該認可後に取得又は保有しようとする当該銀行の議決権の数を記載した書面" en "document stating the number of the bank's voting rights held and to be acquired or held after the authorization"]
def «第三十四条の六第一項第二号ルの書面» : List «第三十四条の六の添付書面» :=
  [.«保有し及び取得又は保有しようとする銀行の議決権の数を記載した書面»]

/-- 第一項第二号ヲ: 子会社等の名称、主たる営業所又は事務所の位置及び業務の内容を記載した書面。 -/
@[provision "34_6/1/2/12", term "その子会社等の名称、主たる営業所又は事務所の位置及び業務の内容を記載した書面" en "document stating the names, principal office locations and business of its subsidiaries, etc."]
def «第三十四条の六第一項第二号ヲの書面» : List «第三十四条の六の添付書面» :=
  [.«子会社等の名称等を記載した書面»]

/-- 第一項第二号: 当該法人に関するイからヲまでの書面。 -/
@[provision "34_6/1/2", term "当該法人に関する次に掲げる書面" en "the following documents concerning the juridical person"]
def «第三十四条の六第一項第二号の書面» («取引等の前» w : «第三十四条の六の事実»)
    («申請» : Ref «第五十二条の十の認可の申請») : List «第三十四条の六の添付書面» :=
  «第三十四条の六第一項第二号イの書面» ++ «第三十四条の六第一項第二号ロの書面» ++
  «第三十四条の六第一項第二号ハの書面» w («第三十四条の六_当該法人» w «申請») ++
  «第三十四条の六第一項第二号ニの書面» w («第三十四条の六_当該法人» w «申請») ++
  «第三十四条の六第一項第二号ホの書面» ++ «第三十四条の六第一項第二号ヘの書面» «取引等の前» w «申請» ++
  «第三十四条の六第一項第二号トの書面» ++ «第三十四条の六第一項第二号チの書面» ++
  «第三十四条の六第一項第二号リの書面» ++ «第三十四条の六第一項第二号ヌの書面» ++
  «第三十四条の六第一項第二号ルの書面» ++ «第三十四条の六第一項第二号ヲの書面»

/-- 第一項第三号: キャッシュ・フローの増減の区分とその額（円）。 -/
@[provision "34_6/1/3", term "収入又は支出の増加及び減少" en "increase or decrease in income or expenditure"]
inductive «第三十四条の六_キャッシュ・フローの区分» where
  /-- 収入の増加（額）。 -/
  | «収入の増加» («額» : Nat)
  /-- 収入の減少（額）。 -/
  | «収入の減少» («額» : Nat)
  /-- 支出の増加（額）。 -/
  | «支出の増加» («額» : Nat)
  /-- 支出の減少（額）。 -/
  | «支出の減少» («額» : Nat)
  deriving Repr, DecidableEq
attribute [provision "34_6/1/3", term "収入" "の増加" en "increase in income"] «銀行法施行規則».«第三十四条の六_キャッシュ・フローの区分».«収入の増加»
attribute [provision "34_6/1/3", term "収入" "減少" en "decrease in income"] «銀行法施行規則».«第三十四条の六_キャッシュ・フローの区分».«収入の減少»
attribute [provision "34_6/1/3", term "支出の増加" en "increase in expenditure"] «銀行法施行規則».«第三十四条の六_キャッシュ・フローの区分».«支出の増加»
attribute [provision "34_6/1/3", term "支出" "減少" en "decrease in expenditure"] «銀行法施行規則».«第三十四条の六_キャッシュ・フローの区分».«支出の減少»

/-- 第一項第三号: 当該議決権の保有を直接又は間接の原因とする収入又は支出の増加又は減少の一件（計算の
入力。人を含まない。）。 -/
@[provision "34_6/1/3", term "当該議決権の保有を直接又は間接の原因とする収入又は支出の増加及び減少のそれぞれ" en "each increase or decrease in income or expenditure directly or indirectly caused by holding the voting rights"]
structure «第三十四条の六_キャッシュ・フロー» where
  /-- 収入又は支出の増加又は減少の別とその額。 -/
  «キャッシュ・フローの区分» : «第三十四条の六_キャッシュ・フローの区分»
  /-- 現在から当該増加又は減少が生ずるまでの期間の数（金利の期間を単位とする。）。 -/
  «キャッシュ・フローまでの期間数» : Nat
  /-- 当該議決権の取得資金に係る、それぞれに対応する期間の金利（一期間当たり）。 -/
  «取得資金に係る対応する期間の金利» : Rat
  deriving Repr, DecidableEq
attribute [provision "34_6/1/3", term "収入又は支出の増加及び減少" en "the increase or decrease in income or expenditure (classification and amount)"] «銀行法施行規則».«第三十四条の六_キャッシュ・フロー».«キャッシュ・フローの区分»
attribute [provision "34_6/1/3", term "それぞれに対応する期間" en "the period corresponding to the increase or decrease (counted in interest periods from now)"] «銀行法施行規則».«第三十四条の六_キャッシュ・フロー».«キャッシュ・フローまでの期間数»
attribute [provision "34_6/1/3", term "当該議決権の取得資金に係るそれぞれに対応する期間の金利" en "interest rate for the corresponding period on the funds for acquiring the voting rights"] «銀行法施行規則».«第三十四条の六_キャッシュ・フロー».«取得資金に係る対応する期間の金利»

/-- 第一項第三号括弧書: 一件の増加又は減少を、取得資金に係る対応する期間の金利を用いて現在価値として
割り引いて得た値（増加する収入と減少する支出を正、減少する収入と増加する支出を負とする。）。 -/
@[provision "34_6/1/3", term "現在価値として割り引いて得た値" en "value obtained by discounting to present value"]
def «第三十四条の六_割り引いて得た値» (c : «第三十四条の六_キャッシュ・フロー») : Rat :=
  let pv : Nat → Rat := fun «額» => («額» : Rat) /
    (1 + c.«取得資金に係る対応する期間の金利») ^ c.«キャッシュ・フローまでの期間数»
  match c.«キャッシュ・フローの区分» with
  | .«収入の増加» a => pv a
  | .«支出の減少» a => pv a
  | .«収入の減少» a => -pv a
  | .«支出の増加» a => -pv a

/-- 第一項第三号括弧書: ネットプレゼントバリュー（当該議決権の保有を直接又は間接の原因とする収入又は支出
の増加及び減少のそれぞれを、当該議決権の取得資金に係るそれぞれに対応する期間の金利を用いて現在価値として
割り引いて得た値を合計した値）。第三項において同じ。 -/
@[provision "34_6/1/3", term "ネットプレゼントバリュー" en "net present value"]
def «第三十四条の六_ネットプレゼントバリュー» (cs : List «第三十四条の六_キャッシュ・フロー») : Rat :=
  (cs.map «第三十四条の六_割り引いて得た値»).sum

/-- 第一項第三号: 当該認可後五事業年度におけるキャッシュ・フローの見込み及びネットプレゼントバリューを
記載した書面。 -/
@[provision "34_6/1/3", term "当該認可後五事業年度におけるその保有する当該銀行の議決権に係るキャッシュ・フローの見込み及び当該見込みのネットプレゼントバリュー（当該議決権の保有を直接又は間接の原因とする収入又は支出の増加及び減少のそれぞれを当該議決権の取得資金に係るそれぞれに対応する期間の金利を用いて現在価値として割り引いて得た値を合計した値をいう。第三項において同じ。）を記載した書面" en "document stating the projected cash flows for the five business years after the authorization and their net present value (as defined)"]
def «第三十四条の六第一項第三号の書面» : List «第三十四条の六の添付書面» :=
  [.«認可後五事業年度のキャッシュ・フローの見込みを記載した書面»]

/-- 第一項第四号: 前号のネットプレゼントバリューに係るストレステスト（ネットプレゼントバリューの計算の
前提となる事項について過去の一定期間の変化その他の合理的な範囲での変化があつたものとして、異なる値を
別途計算すること。第三項において同じ。）の結果を記載した書面。 -/
@[provision "34_6/1/4", term "前号のネットプレゼントバリューに係るストレステスト（ネットプレゼントバリューの計算の前提となる事項について当該事項の過去の一定期間の変化その他の合理的な範囲での変化があつたものとして、当該ネットプレゼントバリューとは異なる値を別途計算することをいう。第三項において同じ。）の結果を記載した書面" en "document stating the results of the stress test (as defined) on the net present value under the preceding item"]
def «第三十四条の六第一項第四号の書面» : List «第三十四条の六の添付書面» :=
  [.«ストレステストの結果を記載した書面»]

/-- 第一項第五号: 当該認可後に当該銀行との間に有することを予定する人事、資金、技術、取引等における関係
及び当該関係に係る方針（当該銀行の業務の運営に影響を与える可能性がある場合は、業務の健全かつ適切な運営
を確保するための体制を含む。第三項において同じ。）。 -/
@[provision "34_6/1/5", term "当該認可後に当該銀行との間に有することを予定する人事、資金、技術、取引等における関係及び当該関係に係る方針（当該関係が当該銀行の業務の運営に影響を与える可能性がある場合にあつては、当該銀行の業務の健全かつ適切な運営を確保するための体制を含む。第三項において同じ。）" en "relationships planned with the bank after the authorization and the policy on them (including the framework for sound and appropriate operation where they may affect the bank's operations)"]
def «第三十四条の六第一項第五号の書面» : List «第三十四条の六の添付書面» := [.«認可後の銀行との関係及び方針»]

/-- 第一項第六号: その他法第五十二条の十第一号に掲げる基準に適合するかどうかの審査をするため参考となる
べき事項を記載した書面。 -/
@[provision "34_6/1/6", term "その他法第五十二条の十第一号に掲げる基準に適合するかどうかの審査をするため参考となるべき事項を記載した書面" en "document stating other matters useful for the examination under Article 52-10(i) of the Act"]
def «第三十四条の六第一項第六号の書面» : List «第三十四条の六の添付書面» :=
  [.«第五十二条の十第一号の審査の参考となるべき事項を記載した書面»]

/-- 第一項: 会社その他の法人は、認可を受けようとするときは、認可申請書に第一号から第六号までの書面を添付
して金融庁長官に提出しなければならない（申請者が金融庁長官に対して負う。期限の定めはない。）。 -/
@[provision "34_6/1", term "法第五十二条の九第一項各号に掲げる取引又は行為により一の銀行の主要株主基準値以上の数の議決権を保有する者になろうとする会社その他の法人は、同項の認可を受けようとするときは、認可申請書に次に掲げる書面を添付して金融庁長官に提出しなければならない" en "duty to file the application for bank major shareholder authorization (juridical person)"]
def «第三十四条の六第一項の提出義務» («取引等の前» w : «第三十四条の六の事実»)
    («申請» : Ref «第五十二条の十の認可の申請») : Option (Duty «民法».«人» «国家行政組織法».«行政機関») :=
  if «第三十四条の六第一項の申請者» «取引等の前» w «申請» then
    some { obligor := .person («第三十四条の六_当該法人» w «申請»)
           owedTo := .organ «金融庁設置法».«金融庁長官»
           deadline := .continuing }
  else none

/-- 第一項の義務を満たす: 認可申請書を提出し、各号の書面（第二号はない書面に類する書面を含む。）を添付した。 -/
@[provision "34_6/1"]
def «第三十四条の六第一項の提出義務を満たす» («取引等の前» w : «第三十四条の六の事実»)
    («申請» : Ref «第五十二条の十の認可の申請») : Prop :=
  ∀ _d ∈ («第三十四条の六第一項の提出義務» «取引等の前» w «申請»).toList,
    w.«第三十四条の六_認可申請書を金融庁長官に提出した» «申請» = true ∧
    (∀ s ∈ «第三十四条の六第一項第一号の書面» ++ «第三十四条の六第一項第三号の書面» ++ «第三十四条の六第一項第四号の書面» ++ «第三十四条の六第一項第五号の書面» ++ «第三十四条の六第一項第六号の書面»,
      «第三十四条の六_書面を添付した» w «申請» s) ∧
    ∀ s ∈ «第三十四条の六第一項第二号の書面» «取引等の前» w «申請»,
      «第三十四条の六第一項第二号の書面又は類する書面を添付した» w «申請» s

instance («取引等の前» w : «第三十四条の六の事実») (a : Ref «第五十二条の十の認可の申請») :
    Decidable («第三十四条の六第一項の提出義務を満たす» «取引等の前» w a) := by
  unfold «第三十四条の六第一項の提出義務を満たす»; infer_instance

/-! ## 第二項 法人以外の者 -/

/-- 第二項: 法第五十二条の九第一項各号に掲げる取引又は行為により一の銀行の主要株主基準値以上の数の議決権を
保有する者になろうとする者（前項に規定する者（会社その他の法人）を除く。）が、同項の認可を受けようとする。 -/
@[provision "34_6/2", term "法第五十二条の九第一項各号に掲げる取引又は行為により一の銀行の主要株主基準値以上の数の議決権を保有する者になろうとする者（前項に規定する者を除く。）" en "a person (other than one under the preceding paragraph) intending to become a holder of voting rights at or above the major shareholder threshold of a bank through a transaction or act under the items of Article 52-9(1) of the Act"]
def «第三十四条の六第二項の申請者» («取引等の前» w : «第三十四条の六の事実»)
    («申請» : Ref «第五十二条の十の認可の申請») : Prop :=
  w.«第三十四条の六_同項の認可を受けようとする» «申請» = true ∧
  «各号の取引等により銀行の主要株主基準値以上の数の議決権の保有者になろうとする者»
    «取引等の前».«to第五十二条の九の事実» w.«to第五十二条の九の事実» («第三十四条の六_申請に係る取引等» w «申請») ∧
  «第三十四条の六_当該法人» w «申請» =
    w.«主要株主基準値以上の議決権の保有者となる者» («第三十四条の六_申請に係る取引等» w «申請») ∧
  ¬ «第三十四条の六第一項の申請者» «取引等の前» w «申請»

instance («取引等の前» w : «第三十四条の六の事実») (a : Ref «第五十二条の十の認可の申請») :
    Decidable («第三十四条の六第二項の申請者» «取引等の前» w a) := by
  unfold «第三十四条の六第二項の申請者»; infer_instance

/-- 第二項第一号: 名称又は氏名、主たる事務所の所在地又は住所若しくは居所及び事業又は職業を記載した書面。 -/
@[provision "34_6/2/1", term "当該者の名称又は氏名、主たる事務所の所在地又は住所若しくは居所及び営んでいる事業又は職業を記載した書面" en "document stating the person's name, principal office or address or residence, and business or occupation"]
def «第三十四条の六第二項第一号の書面» : List «第三十四条の六の添付書面» := [.«名称又は氏名等を記載した書面»]

/-- 第二項第二号: 保有する当該銀行の議決権の数及び認可後に取得又は保有しようとする数を記載した書面。 -/
@[provision "34_6/2/2", term "その保有する当該銀行の議決権の数及び当該認可後に取得又は保有しようとする当該銀行の議決権の数を記載した書面" en "document stating the number of the bank's voting rights held and to be acquired or held after the authorization"]
def «第三十四条の六第二項第二号の書面» : List «第三十四条の六の添付書面» :=
  [.«保有し及び取得又は保有しようとする銀行の議決権の数を記載した書面»]

/-- 第二項第三号: 当該者が総株主又は総出資者の議決権の百分の二十以上の数の議決権を保有する法人の名称等を
記載した書面。 -/
@[provision "34_6/2/3", term "当該者が総株主又は総出資者の議決権の百分の二十以上の数の議決権を保有する法人の名称、主たる営業所又は事務所の位置及び業務の内容を記載した書面" en "document stating the juridical persons in which the person holds twenty percent or more of the voting rights"]
def «第三十四条の六第二項第三号の書面» : List «第三十四条の六の添付書面» :=
  [.«百分の二十以上の議決権を保有する法人を記載した書面»]

/-- 第二項第四号: その他法第五十二条の十第二号に掲げる基準に適合するかどうかの審査をするため参考となる
べき事項を記載した書面。 -/
@[provision "34_6/2/4", term "その他法第五十二条の十第二号に掲げる基準に適合するかどうかの審査をするため参考となるべき事項を記載した書面" en "document stating other matters useful for the examination under Article 52-10(ii) of the Act"]
def «第三十四条の六第二項第四号の書面» : List «第三十四条の六の添付書面» :=
  [.«第五十二条の十第二号の審査の参考となるべき事項を記載した書面»]

/-- 第二項: 前項第一号及び第三号から第五号までに掲げる書面並びに第二項各号の書面。 -/
@[provision "34_6/2", term "前項第一号及び第三号から第五号までに掲げる書面並びに次に掲げる書面" en "the documents listed in items (i) and (iii) to (v) of the preceding paragraph and the following documents"]
def «第三十四条の六第二項の書面» : List «第三十四条の六の添付書面» :=
  «第三十四条の六第一項第一号の書面» ++ «第三十四条の六第一項第三号の書面» ++
  «第三十四条の六第一項第四号の書面» ++ «第三十四条の六第一項第五号の書面» ++
  «第三十四条の六第二項第一号の書面» ++ «第三十四条の六第二項第二号の書面» ++
  «第三十四条の六第二項第三号の書面» ++ «第三十四条の六第二項第四号の書面»

/-- 第二項: 認可を受けようとするときは、認可申請書に同項の書面を添付して金融庁長官に提出しなければならない
（申請者が金融庁長官に対して負う。期限の定めはない。）。 -/
@[provision "34_6/2", term "法第五十二条の九第一項各号に掲げる取引又は行為により一の銀行の主要株主基準値以上の数の議決権を保有する者になろうとする者（前項に規定する者を除く。）は、同項の認可を受けようとするときは、認可申請書に前項第一号及び第三号から第五号までに掲げる書面並びに次に掲げる書面を添付して金融庁長官に提出しなければならない" en "duty to file the application for bank major shareholder authorization (other persons)"]
def «第三十四条の六第二項の提出義務» («取引等の前» w : «第三十四条の六の事実»)
    («申請» : Ref «第五十二条の十の認可の申請») : Option (Duty «民法».«人» «国家行政組織法».«行政機関») :=
  if «第三十四条の六第二項の申請者» «取引等の前» w «申請» then
    some { obligor := .person («第三十四条の六_当該法人» w «申請»)
           owedTo := .organ «金融庁設置法».«金融庁長官»
           deadline := .continuing }
  else none

/-- 第二項の義務を満たす。 -/
@[provision "34_6/2"]
def «第三十四条の六第二項の提出義務を満たす» («取引等の前» w : «第三十四条の六の事実»)
    («申請» : Ref «第五十二条の十の認可の申請») : Prop :=
  ∀ _d ∈ («第三十四条の六第二項の提出義務» «取引等の前» w «申請»).toList,
    w.«第三十四条の六_認可申請書を金融庁長官に提出した» «申請» = true ∧
    ∀ s ∈ «第三十四条の六第二項の書面», «第三十四条の六_書面を添付した» w «申請» s

instance («取引等の前» w : «第三十四条の六の事実») (a : Ref «第五十二条の十の認可の申請») :
    Decidable («第三十四条の六第二項の提出義務を満たす» «取引等の前» w a) := by
  unfold «第三十四条の六第二項の提出義務を満たす»; infer_instance

/-! ## 第三項 設立をしようとする者 -/

/-- 第三項: 一の銀行の主要株主基準値以上の数の議決権を保有する会社その他の法人の設立をしようとする者が、
法第五十二条の九第一項の認可を受けようとする（申請者が同項の設立をしようとする者であり、設立法人が法人で
ある。）。 -/
@[provision "34_6/3", term "一の銀行の主要株主基準値以上の数の議決権を保有する会社その他の法人の設立をしようとする者" en "a person intending to incorporate a company or other juridical person that will hold voting rights at or above the major shareholder threshold of a bank"]
def «第三十四条の六第三項の申請者» («取引等の前» w : «第三十四条の六の事実»)
    («申請» : Ref «第五十二条の十の認可の申請») : Prop :=
  w.«第三十四条の六_同項の認可を受けようとする» «申請» = true ∧
  «主要株主基準値以上の議決権の保有者である法人の設立をしようとする者»
    «取引等の前».«to第五十二条の九の事実» w.«to第五十二条の九の事実»
    («第三十四条の六_当該法人» w «申請») («第三十四条の六_申請に係る取引等» w «申請») ∧
  «民法».«法人» (w.«人としての事実» («第三十四条の六_設立法人» w «申請»))

instance («取引等の前» w : «第三十四条の六の事実») (a : Ref «第五十二条の十の認可の申請») :
    Decidable («第三十四条の六第三項の申請者» «取引等の前» w a) := by
  unfold «第三十四条の六第三項の申請者»; infer_instance

/-- 第三項第一号: 理由書。 -/
@[provision "34_6/3/1", term "理由書" en "statement of reasons"]
def «第三十四条の六第三項第一号の書面» : List «第三十四条の六の添付書面» := [.«理由書»]

/-- 第三項第二号イ: 定款。 -/
@[provision "34_6/3/2/1", term "定款" en "articles of incorporation"]
def «第三十四条の六第三項第二号イの書面» : List «第三十四条の六の添付書面» := [.«定款»]

/-- 第三項第二号ロ: 取締役及び監査役（監査等委員会設置会社にあつては取締役、指名委員会等設置会社に
あつては取締役及び執行役）の履歴書（設立法人について第一項第二号ハと同じ。）。 -/
@[provision "34_6/3/2/2", term "取締役及び監査役（監査等委員会設置会社にあつては取締役、指名委員会等設置会社にあつては取締役及び執行役）の履歴書" en "résumés of the directors and company auditors (directors for a company with an audit and supervisory committee; directors and executive officers for a company with nominating committee, etc.)"]
def «第三十四条の六第三項第二号ロの書面» (w : «第三十四条の六の事実») («申請» : Ref «第五十二条の十の認可の申請») :
    List «第三十四条の六の添付書面» :=
  «第三十四条の六第一項第二号ハの書面» w («第三十四条の六_設立法人» w «申請»)

/-- 第三項第二号ハ: 会計参与設置会社にあつては、会計参与の履歴書（設立法人について）。 -/
@[provision "34_6/3/2/3", term "会計参与設置会社にあつては、会計参与の履歴書" en "for a company with accounting advisors, résumés of the accounting advisors"]
def «第三十四条の六第三項第二号ハの書面» (w : «第三十四条の六の事実») («申請» : Ref «第五十二条の十の認可の申請») :
    List «第三十四条の六の添付書面» :=
  «第三十四条の六第一項第二号ニの書面» w («第三十四条の六_設立法人» w «申請»)

/-- 第三項第二号ニ: 百分の五を超える議決権を保有することとなる者を記載した書面。 -/
@[provision "34_6/3/2/4", term "その総株主又は総出資者の議決権の百分の五を超える議決権を保有することとなる者の氏名、住所又は居所、国籍及び職業（当該者が法人その他の団体である場合には、その名称、主たる事務所の所在地及び営んでいる事業の内容）並びにその保有する議決権の数を記載した書面" en "document stating the persons who will hold more than five percent of the voting rights and the number of voting rights they will hold"]
def «第三十四条の六第三項第二号ニの書面» : List «第三十四条の六の添付書面» :=
  [.«百分の五を超える議決権を保有することとなる者を記載した書面»]

/-- 第三項第二号ホ: 当該設立が創立総会の決議を要するものである場合には、創立総会の議事録（株式移転、合併
又は会社分割により設立される場合にあつては、株主総会の議事録その他必要な手続があつたことを証する書面）。 -/
@[provision "34_6/3/2/5", term "当該設立が創立総会の決議を要するものである場合には、これに関する創立総会の議事録（当該設立法人が株式移転、合併又は会社分割により設立される場合にあつては、これに関する株主総会の議事録その他必要な手続があつたことを証する書面）" en "where the incorporation requires a resolution of the organizational meeting, its minutes (or, for an incorporation by share transfer, merger or company split, the shareholders' meeting minutes or other evidence of the necessary procedures)"]
def «第三十四条の六第三項第二号ホの書面» (w : «第三十四条の六の事実») («申請» : Ref «第五十二条の十の認可の申請») :
    List «第三十四条の六の添付書面» :=
  if «主要株主基準値以上の議決権の保有者である法人の設立» w.«to第五十二条の九の事実»
        («第三十四条の六_申請に係る取引等» w «申請») ∧
      w.«第三十四条の六_設立が創立総会の決議を要する» («第三十四条の六_申請に係る取引等» w «申請») = true
  then [.«創立総会の議事録等»] else []

/-- 第三項第二号ヘ: 主たる事務所の位置を記載した書面。 -/
@[provision "34_6/3/2/6", term "主たる事務所の位置を記載した書面" en "document stating the location of the principal office"]
def «第三十四条の六第三項第二号ヘの書面» : List «第三十四条の六の添付書面» :=
  [.«主たる事務所の位置を記載した書面»]

/-- 第三項第二号ト: 業務の内容を記載した書面。 -/
@[provision "34_6/3/2/7", term "業務の内容を記載した書面" en "document stating the content of the business"]
def «第三十四条の六第三項第二号トの書面» : List «第三十四条の六の添付書面» := [.«業務の内容を記載した書面»]

/-- 第三項第二号チ: 資本金の額その他の当該設立後における財産の状況を知ることができる書面。 -/
@[provision "34_6/3/2/8", term "資本金の額その他の当該設立後における財産の状況を知ることができる書面" en "documents showing the amount of stated capital and other aspects of the state of assets after the incorporation"]
def «第三十四条の六第三項第二号チの書面» : List «第三十四条の六の添付書面» :=
  [.«設立後における財産の状況を知ることができる書面»]

/-- 第三項第二号リ: 当該銀行の議決権の保有に係る体制を記載した書面。 -/
@[provision "34_6/3/2/9", term "当該銀行の議決権の保有に係る体制を記載した書面" en "document stating the framework for holding the bank's voting rights"]
def «第三十四条の六第三項第二号リの書面» : List «第三十四条の六の添付書面» :=
  [.«銀行の議決権の保有に係る体制を記載した書面»]

/-- 第三項第二号ヌ: 保有する当該銀行の議決権の数及び認可後に取得又は保有しようとする数を記載した書面。 -/
@[provision "34_6/3/2/10", term "その保有する当該銀行の議決権の数及び当該認可後に取得又は保有しようとする当該銀行の議決権の数を記載した書面" en "document stating the number of the bank's voting rights held and to be acquired or held after the authorization"]
def «第三十四条の六第三項第二号ヌの書面» : List «第三十四条の六の添付書面» :=
  [.«保有し及び取得又は保有しようとする銀行の議決権の数を記載した書面»]

/-- 第三項第二号ル: 子会社等の名称、主たる営業所又は事務所の位置及び業務の内容を記載した書面。 -/
@[provision "34_6/3/2/11", term "その子会社等の名称、主たる営業所又は事務所の位置及び業務の内容を記載した書面" en "document stating the names, principal office locations and business of its subsidiaries, etc."]
def «第三十四条の六第三項第二号ルの書面» : List «第三十四条の六の添付書面» :=
  [.«子会社等の名称等を記載した書面»]

/-- 第三項第二号: 設立法人に関するイからルまでの書面。 -/
@[provision "34_6/3/2", term "当該認可を受けて設立される会社その他の法人（以下この項において「設立法人」という。）に関する次に掲げる書面" en "the following documents concerning the incorporated juridical person"]
def «第三十四条の六第三項第二号の書面» (w : «第三十四条の六の事実») («申請» : Ref «第五十二条の十の認可の申請») :
    List «第三十四条の六の添付書面» :=
  «第三十四条の六第三項第二号イの書面» ++ «第三十四条の六第三項第二号ロの書面» w «申請» ++
  «第三十四条の六第三項第二号ハの書面» w «申請» ++ «第三十四条の六第三項第二号ニの書面» ++
  «第三十四条の六第三項第二号ホの書面» w «申請» ++ «第三十四条の六第三項第二号ヘの書面» ++
  «第三十四条の六第三項第二号トの書面» ++ «第三十四条の六第三項第二号チの書面» ++
  «第三十四条の六第三項第二号リの書面» ++ «第三十四条の六第三項第二号ヌの書面» ++
  «第三十四条の六第三項第二号ルの書面»

/-- 第三項第二号括弧書: 設立法人が外国の法人であることその他の理由により書面の一部がない場合には、当該書面
に類する書面で足りる（第一項第二号括弧書と同じ。）。 -/
@[provision "34_6/3/2", term "当該設立法人が外国の法人であることその他の理由により次に掲げる書面の一部がない場合には、当該書面に類する書面" en "where some of the following documents do not exist because the incorporated juridical person is a foreign juridical person or for other reasons, documents similar to them"]
def «第三十四条の六第三項第二号の書面又は類する書面を添付した» (w : «第三十四条の六の事実»)
    («申請» : Ref «第五十二条の十の認可の申請») (s : «第三十四条の六の添付書面») : Prop :=
  «第三十四条の六第一項第二号の書面又は類する書面を添付した» w «申請» s

instance (w : «第三十四条の六の事実») (a : Ref «第五十二条の十の認可の申請») (s : «第三十四条の六の添付書面») :
    Decidable («第三十四条の六第三項第二号の書面又は類する書面を添付した» w a s) := by
  unfold «第三十四条の六第三項第二号の書面又は類する書面を添付した»; infer_instance

/-- 第三項第三号: 当該設立後五事業年度におけるキャッシュ・フローの見込み及びネットプレゼントバリュー
（第一項第三号括弧書による。）を記載した書面。 -/
@[provision "34_6/3/3", term "当該設立後五事業年度におけるその保有する当該銀行の議決権に係るキャッシュ・フローの見込み及び当該見込みのネットプレゼントバリューを記載した書面" en "document stating the projected cash flows for the five business years after the incorporation and their net present value"]
def «第三十四条の六第三項第三号の書面» : List «第三十四条の六の添付書面» :=
  [.«設立後五事業年度のキャッシュ・フローの見込みを記載した書面»]

/-- 第三項第四号: 前号のネットプレゼントバリューに係るストレステストの結果を記載した書面。 -/
@[provision "34_6/3/4", term "前号のネットプレゼントバリューに係るストレステストの結果を記載した書面" en "document stating the results of the stress test on the net present value under the preceding item"]
def «第三十四条の六第三項第四号の書面» : List «第三十四条の六の添付書面» :=
  «第三十四条の六第一項第四号の書面»

/-- 第三項第五号: 当該設立後に当該銀行との間に有することを予定する関係及び当該関係に係る方針
（第一項第五号括弧書による。）。 -/
@[provision "34_6/3/5", term "当該設立後に当該銀行との間に有することを予定する人事、資金、技術、取引等における関係及び当該関係に係る方針" en "relationships planned with the bank after the incorporation and the policy on them"]
def «第三十四条の六第三項第五号の書面» : List «第三十四条の六の添付書面» := [.«設立後の銀行との関係及び方針»]

/-- 第三項第六号: その他法第五十二条の十第一号に掲げる基準に適合するかどうかの審査をするため参考となる
べき事項を記載した書面。 -/
@[provision "34_6/3/6", term "その他法第五十二条の十第一号に掲げる基準に適合するかどうかの審査をするため参考となるべき事項を記載した書面" en "document stating other matters useful for the examination under Article 52-10(i) of the Act"]
def «第三十四条の六第三項第六号の書面» : List «第三十四条の六の添付書面» :=
  «第三十四条の六第一項第六号の書面»

/-- 第三項: 設立をしようとする者は、認可を受けようとするときは、認可申請書に第一号から第六号までの書面を
添付して金融庁長官に提出しなければならない（申請者が金融庁長官に対して負う。期限の定めはない。）。 -/
@[provision "34_6/3", term "一の銀行の主要株主基準値以上の数の議決権を保有する会社その他の法人の設立をしようとする者は、法第五十二条の九第一項の認可を受けようとするときは、認可申請書に次に掲げる書面を添付して金融庁長官に提出しなければならない" en "duty to file the application for bank major shareholder authorization (incorporation)"]
def «第三十四条の六第三項の提出義務» («取引等の前» w : «第三十四条の六の事実»)
    («申請» : Ref «第五十二条の十の認可の申請») : Option (Duty «民法».«人» «国家行政組織法».«行政機関») :=
  if «第三十四条の六第三項の申請者» «取引等の前» w «申請» then
    some { obligor := .person («第三十四条の六_当該法人» w «申請»)
           owedTo := .organ «金融庁設置法».«金融庁長官»
           deadline := .continuing }
  else none

/-- 第三項の義務を満たす。 -/
@[provision "34_6/3"]
def «第三十四条の六第三項の提出義務を満たす» («取引等の前» w : «第三十四条の六の事実»)
    («申請» : Ref «第五十二条の十の認可の申請») : Prop :=
  ∀ _d ∈ («第三十四条の六第三項の提出義務» «取引等の前» w «申請»).toList,
    w.«第三十四条の六_認可申請書を金融庁長官に提出した» «申請» = true ∧
    (∀ s ∈ «第三十四条の六第三項第一号の書面» ++ «第三十四条の六第三項第三号の書面» ++ «第三十四条の六第三項第四号の書面» ++ «第三十四条の六第三項第五号の書面» ++ «第三十四条の六第三項第六号の書面»,
      «第三十四条の六_書面を添付した» w «申請» s) ∧
    ∀ s ∈ «第三十四条の六第三項第二号の書面» w «申請»,
      «第三十四条の六第三項第二号の書面又は類する書面を添付した» w «申請» s

instance («取引等の前» w : «第三十四条の六の事実») (a : Ref «第五十二条の十の認可の申請») :
    Decidable («第三十四条の六第三項の提出義務を満たす» «取引等の前» w a) := by
  unfold «第三十四条の六第三項の提出義務を満たす»; infer_instance

/-! ## 第四項 審査に当たつての配慮 -/

/-- 第四項: 当該認可の申請をした者又は当該認可を受けて設立される法人（「申請者等」）。法第五十二条の十の
`«第五十二条の十の法人申請者等»`（設立される場合は設立される法人、それ以外は申請者）による。 -/
@[provision "34_6/4/1", term "当該認可の申請をした者又は当該認可を受けて設立される法人（以下この項において「申請者等」という"
 en "the person who applied for the authorization or the juridical person to be incorporated upon it (the \"applicant, etc.\")"]
def «第三十四条の六第四項の申請者等» (w : «第三十四条の六の事実») («申請» : Ref «第五十二条の十の認可の申請») :
    Ref «民法».«人» :=
  «第五十二条の十の法人申請者等» w.«to第五十二条の十の事実» «申請»

/-- 第四項第一号: 申請者等が当該銀行の議決権を取得又は保有する目的が銀行の業務の公共性を損なわないことが
明らかであり、かつ、財産及び収支の状況、当該銀行と有する関係その他の保有に係る事由により当該銀行の業務の
健全かつ適切な運営が損なわれるおそれが極めて少ないと認められる体制が整備されていること。 -/
@[provision "34_6/4/1", term "当該認可の申請をした者又は当該認可を受けて設立される法人（以下この項において「申請者等」という。）が当該銀行の議決権を取得又は保有する目的が銀行の業務の公共性を損なわないことが明らかであり、かつ、当該申請者等の財産及び収支の状況、当該保有に基づき当該申請者等が当該銀行と有する関係その他の当該保有に係る事由により当該銀行の業務の健全かつ適切な運営が損なわれるおそれが極めて少ないと認められる体制が整備されていること" en "the purpose for which the applicant, etc. acquires or holds the bank's voting rights clearly does not impair the public nature of banking, and a system is in place under which the risk of impairing the sound and appropriate operation of the bank's business is deemed extremely small" status "open"]
def «第三十四条の六第四項第一号の事項» (w : «第三十四条の六の事実») («申請» : Ref «第五十二条の十の認可の申請») :
    Prop :=
  w.«第三十四条の六_保有の目的が公共性を損なわないことが明らか» («第三十四条の六第四項の申請者等» w «申請»)
      (w.«to第五十二条の十の事実».«主要株主基準値以上の議決権に係る銀行» (w.«to第五十二条の十の事実».«第五十二条の十_申請に係る取引等» «申請»)) = true ∧
  w.«第三十四条の六_運営が損なわれるおそれが極めて少ない体制が整備されている» («第三十四条の六第四項の申請者等» w «申請»)
      (w.«to第五十二条の十の事実».«主要株主基準値以上の議決権に係る銀行» (w.«to第五十二条の十の事実».«第五十二条の十_申請に係る取引等» «申請»)) = true

instance (w : «第三十四条の六の事実») (a : Ref «第五十二条の十の認可の申請») :
    Decidable («第三十四条の六第四項第一号の事項» w a) := by
  unfold «第三十四条の六第四項第一号の事項»; infer_instance

/-- 第四項第二号: 議決権の保有に係る体制等に照らし、申請者等が当該銀行の的確かつ公正な経営管理の遂行を
妨げないことが明らかであり、かつ、十分な社会的信用を有する者であること。 -/
@[provision "34_6/4/2", term "当該銀行の議決権の保有に係る体制等に照らし、申請者等が当該銀行の的確かつ公正な経営管理の遂行を妨げないことが明らかであり、かつ、十分な社会的信用を有する者であること" en "clearly does not obstruct the proper and fair management of the bank and has sufficient social credibility" status "open"]
def «第三十四条の六第四項第二号の事項» (w : «第三十四条の六の事実») («申請» : Ref «第五十二条の十の認可の申請») :
    Prop :=
  w.«第三十四条の六_経営管理の遂行を妨げないことが明らか» («第三十四条の六第四項の申請者等» w «申請»)
      (w.«to第五十二条の十の事実».«主要株主基準値以上の議決権に係る銀行» (w.«to第五十二条の十の事実».«第五十二条の十_申請に係る取引等» «申請»)) = true ∧
  w.«第三十四条の六_申請者等が十分な社会的信用を有する» («第三十四条の六第四項の申請者等» w «申請») = true

instance (w : «第三十四条の六の事実») (a : Ref «第五十二条の十の認可の申請») :
    Decidable («第三十四条の六第四項第二号の事項» w a) := by
  unfold «第三十四条の六第四項第二号の事項»; infer_instance

/-- 第四項各号の事項のいずれも満たされている（配慮の結果の判断）。 -/
@[provision "34_6/4", term "次に掲げる事項" en "the listed matters (all met)"]
def «第三十四条の六第四項各号の事項を満たす» (w : «第三十四条の六の事実») («申請» : Ref «第五十二条の十の認可の申請») :
    Prop :=
  «第三十四条の六第四項第一号の事項» w «申請» ∧ «第三十四条の六第四項第二号の事項» w «申請»

instance (w : «第三十四条の六の事実») (a : Ref «第五十二条の十の認可の申請») :
    Decidable («第三十四条の六第四項各号の事項を満たす» w a) := by
  unfold «第三十四条の六第四項各号の事項を満たす»; infer_instance

/-- 第四項: 金融庁長官は、前三項の規定による認可の申請に係る法第五十二条の十の規定による審査をするときは、
各号に掲げる事項に配慮するものとする。前三項の申請が提出され、同条の審査の義務が生ずるときに金融庁長官が
負い（特定の者に対して負うものではない。）、期限の定めはない。 -/
@[provision "34_6/4", term "金融庁長官は、前三項の規定による認可の申請に係る法第五十二条の十の規定による審査をするときは、次に掲げる事項に配慮するものとする" en "duty of the Commissioner to consider the listed matters when examining an application under the preceding three paragraphs under Article 52-10 of the Act"]
def «第三十四条の六第四項の配慮義務» («取引等の前» w : «第三十四条の六の事実»)
    («申請» : Ref «第五十二条の十の認可の申請») : Option (Duty «民法».«人» «国家行政組織法».«行政機関») :=
  if («第三十四条の六第一項の申請者» «取引等の前» w «申請» ∨ «第三十四条の六第二項の申請者» «取引等の前» w «申請» ∨
        «第三十四条の六第三項の申請者» «取引等の前» w «申請») ∧
      w.«第三十四条の六_認可申請書を金融庁長官に提出した» «申請» = true ∧
      («第五十二条の十の審査義務» «取引等の前».«to第五十二条の十の事実» w.«to第五十二条の十の事実» «申請»).isSome = true
  then
    some { obligor := .organ «金融庁設置法».«金融庁長官»
           owedTo := .none
           deadline := .continuing }
  else none

/-- 第四項の義務を満たす。 -/
@[provision "34_6/4"]
def «第三十四条の六第四項の配慮義務を満たす» («取引等の前» w : «第三十四条の六の事実»)
    («申請» : Ref «第五十二条の十の認可の申請») : Prop :=
  ∀ _d ∈ («第三十四条の六第四項の配慮義務» «取引等の前» w «申請»).toList,
    w.«第三十四条の六_金融庁長官が第四項各号の事項に配慮した» «申請» = true

instance («取引等の前» w : «第三十四条の六の事実») (a : Ref «第五十二条の十の認可の申請») :
    Decidable («第三十四条の六第四項の配慮義務を満たす» «取引等の前» w a) := by
  unfold «第三十四条の六第四項の配慮義務を満たす»; infer_instance

/-! ## 第五項 法第五十二条の九第一項第一号の内閣府令で定める事由 -/

/-- 第五項各号: 議決権の取得又は保有する議決権の割合の増加の事由。 -/
@[provision "34_6/5"]
inductive «第三十四条の六第五項の事由の別» where
  /-- 第一号: 担保権の実行による株式の取得。 -/
  | «担保権の実行による株式の取得»
  /-- 第二号: 代物弁済の受領による株式の取得。 -/
  | «代物弁済の受領による株式の取得»
  /-- 第三号: 当該銀行の議決権を行使することができない株式に係る議決権の取得による割合の増加（意思によらない事象の
  発生により取得するものであるかは取引等の事実）。 -/
  | «議決権を行使することができない株式に係る議決権の取得による割合の増加»
  /-- 第四号: 当該銀行が株式の転換を行つたことによる割合の増加（保有者になろうとする者の請求によるものであるかは
  取引等の事実）。 -/
  | «銀行が株式の転換を行つたことによる割合の増加»
  /-- 第五号: 当該銀行が株式の併合若しくは分割又は株式無償割当てを行つたことによる割合の増加。 -/
  | «銀行が株式の併合若しくは分割又は株式無償割当てを行つたことによる割合の増加»
  /-- 第六号: 当該銀行が定款の変更による株式に係る権利の内容又は一単元の株式の数を変更したことによる
  割合の増加。 -/
  | «銀行が株式に係る権利の内容又は一単元の株式の数を変更したことによる割合の増加»
  /-- 第七号: 当該銀行が自己の株式の取得を行つたことによる割合の増加。 -/
  | «銀行が自己の株式の取得を行つたことによる割合の増加»
  deriving Repr, DecidableEq
attribute [provision "34_6/5/1", term "担保権の実行による株式の取得" en "acquisition of shares through the enforcement of a security interest"] «銀行法施行規則».«第三十四条の六第五項の事由の別».«担保権の実行による株式の取得»
attribute [provision "34_6/5/2", term "代物弁済の受領による株式の取得" en "acquisition of shares through the receipt of payment in kind"] «銀行法施行規則».«第三十四条の六第五項の事由の別».«代物弁済の受領による株式の取得»
attribute [provision "34_6/5/3", term "当該銀行の議決権を行使することができない株式に係る議決権の取得によるその総株主の議決権に占める保有する議決権の割合の増加" en "an increase in the proportion of voting rights held to the voting rights of all shareholders through the acquisition of voting rights attached to shares of the bank on which voting rights could not be exercised"] «銀行法施行規則».«第三十四条の六第五項の事由の別».«議決権を行使することができない株式に係る議決権の取得による割合の増加»
attribute [provision "34_6/5/4", term "当該銀行が株式の転換を行つたことによるその総株主の議決権に占める保有する議決権の割合の増加" en "an increase in the proportion of voting rights held to the voting rights of all shareholders because the bank converted shares"] «銀行法施行規則».«第三十四条の六第五項の事由の別».«銀行が株式の転換を行つたことによる割合の増加»
attribute [provision "34_6/5/5", term "当該銀行が株式の併合若しくは分割又は株式無償割当てを行つたことによるその総株主の議決権に占める保有する議決権の割合の増加" en "an increase in the proportion of voting rights held to the voting rights of all shareholders because the bank consolidated or split shares or allotted shares without contribution"] «銀行法施行規則».«第三十四条の六第五項の事由の別».«銀行が株式の併合若しくは分割又は株式無償割当てを行つたことによる割合の増加»
attribute [provision "34_6/5/6", term "当該銀行が定款の変更による株式に係る権利の内容又は一単元の株式の数を変更したことによるその総株主の議決権に占める保有する議決権の割合の増加" en "an increase in the proportion of voting rights held to the voting rights of all shareholders because the bank changed the content of rights attached to shares or the number of shares constituting one unit by amending its articles of incorporation"] «銀行法施行規則».«第三十四条の六第五項の事由の別».«銀行が株式に係る権利の内容又は一単元の株式の数を変更したことによる割合の増加»
attribute [provision "34_6/5/7", term "当該銀行が自己の株式の取得を行つたことによるその総株主の議決権に占める保有する議決権の割合の増加" en "an increase in the proportion of voting rights held to the voting rights of all shareholders because the bank acquired its own shares"] «銀行法施行規則».«第三十四条の六第五項の事由の別».«銀行が自己の株式の取得を行つたことによる割合の増加»

/-- 第五項・第六項の判断に必要な、議決権の取得の事由（取引等の事実）。法第五十二条の九の事実を拡張する。 -/
@[provision "34_6/5", situation]
structure «第三十四条の六第五項の事実» extends «第五十二条の九の事実» where
  /-- その取引等（議決権の取得）が次に掲げる事由のいずれかによるものであるか（議決権の取得である場合に限つて
  問う。）。 -/
  «第三十四条の六_次に掲げる事由による» : Ref «主要株主となる取引等» → Bool
  /-- その取引等の原因となつた事由（`«第三十四条の六_次に掲げる事由による»` が true のときに限り読む。）。 -/
  «第三十四条の六_議決権の取得の事由» : Ref «主要株主となる取引等» → «第三十四条の六第五項の事由の別»
  /-- 第三号括弧書: その取引等（議決権の取得）が、当該銀行の議決権の保有者になろうとする者の意思によらない事象の発生により
  取得するものであるか。 -/
  «第三十四条の六_保有者になろうとする者の意思によらない事象の発生により取得する» : Ref «主要株主となる取引等» → Bool
  /-- 第四号括弧書: その取引等（株式の転換による割合の増加）が、当該銀行の議決権の保有者になろうとする者の請求によるもの
  であるか。 -/
  «第三十四条の六_保有者になろうとする者の請求による» : Ref «主要株主となる取引等» → Bool
attribute [provision "34_6/5", term "次に掲げる事由" en "is by one of the following grounds"] «銀行法施行規則».«第三十四条の六第五項の事実».«第三十四条の六_次に掲げる事由による»
attribute [provision "34_6/5/3", term "当該銀行の議決権の保有者になろうとする者の意思によらない事象の発生により取得する" en "acquired through an event not caused by the will of the person seeking to hold the bank's voting rights"] «銀行法施行規則».«第三十四条の六第五項の事実».«第三十四条の六_保有者になろうとする者の意思によらない事象の発生により取得する»
attribute [provision "34_6/5/4", term "当該銀行の議決権の保有者になろうとする者の請求による" en "at the request of the person seeking to hold the bank's voting rights"] «銀行法施行規則».«第三十四条の六第五項の事実».«第三十四条の六_保有者になろうとする者の請求による»

/-- 第五項第三号: 当該銀行の議決権を行使することができない株式に係る議決権の取得によるその総株主の議決権に
占める保有する議決権の割合の増加（当該銀行の議決権の保有者になろうとする者の意思によらない事象の発生に
より取得するものに限る。）。 -/
@[provision "34_6/5/3", term "当該銀行の議決権を行使することができない株式に係る議決権の取得によるその総株主の議決権に占める保有する議決権の割合の増加（当該銀行の議決権の保有者になろうとする者の意思によらない事象の発生により取得するものに限る。）" en "an increase in the proportion of voting rights held through the acquisition of voting rights attached to non-voting shares of the bank (limited to acquisition through an event not caused by the will of the person seeking to hold the voting rights)"]
def «第三十四条の六第五項第三号の事由» (w : «第三十四条の六第五項の事実») («取引等» : Ref «主要株主となる取引等») : Prop :=
  w.«第三十四条の六_議決権の取得の事由» «取引等» = .«議決権を行使することができない株式に係る議決権の取得による割合の増加» ∧
  w.«第三十四条の六_保有者になろうとする者の意思によらない事象の発生により取得する» «取引等» = true

instance (w : «第三十四条の六第五項の事実») (t : Ref «主要株主となる取引等») : Decidable («第三十四条の六第五項第三号の事由» w t) := by
  unfold «第三十四条の六第五項第三号の事由»; infer_instance

/-- 第五項第四号: 当該銀行が株式の転換を行つたことによる割合の増加（当該銀行の議決権の保有者になろうと
する者の請求による場合を除く。）。 -/
@[provision "34_6/5/4", term "当該銀行が株式の転換を行つたことによるその総株主の議決権に占める保有する議決権の割合の増加（当該銀行の議決権の保有者になろうとする者の請求による場合を除く。）" en "an increase in the proportion of voting rights held because the bank converted shares (excluding a conversion at the request of the person seeking to hold the voting rights)"]
def «第三十四条の六第五項第四号の事由» (w : «第三十四条の六第五項の事実») («取引等» : Ref «主要株主となる取引等») : Prop :=
  w.«第三十四条の六_議決権の取得の事由» «取引等» = .«銀行が株式の転換を行つたことによる割合の増加» ∧
  w.«第三十四条の六_保有者になろうとする者の請求による» «取引等» = false

instance (w : «第三十四条の六第五項の事実») (t : Ref «主要株主となる取引等») : Decidable («第三十四条の六第五項第四号の事由» w t) := by
  unfold «第三十四条の六第五項第四号の事由»; infer_instance

/-- 第五項: 次に掲げる事由のいずれかである（第一号、第二号、第五号から第七号までは事由の類型そのもの、
第三号・第四号はその限定を伴う。）。 -/
@[provision "34_6/5", term "次に掲げる事由" en "one of the following grounds"]
def «第三十四条の六第五項各号の事由» (w : «第三十四条の六第五項の事実») («取引等» : Ref «主要株主となる取引等») : Prop :=
  w.«第三十四条の六_次に掲げる事由による» «取引等» = true ∧
  (let e := w.«第三十四条の六_議決権の取得の事由» «取引等»
   e = .«担保権の実行による株式の取得» ∨ e = .«代物弁済の受領による株式の取得» ∨
   «第三十四条の六第五項第三号の事由» w «取引等» ∨ «第三十四条の六第五項第四号の事由» w «取引等» ∨
   e = .«銀行が株式の併合若しくは分割又は株式無償割当てを行つたことによる割合の増加» ∨
   e = .«銀行が株式に係る権利の内容又は一単元の株式の数を変更したことによる割合の増加» ∨
   e = .«銀行が自己の株式の取得を行つたことによる割合の増加»)

instance (w : «第三十四条の六第五項の事実») (t : Ref «主要株主となる取引等») :
    Decidable («第三十四条の六第五項各号の事由» w t) := by
  unfold «第三十四条の六第五項各号の事由»; infer_instance

/-- 第五項: 法第五十二条の九第一項第一号に規定する内閣府令で定める事由は、各号に掲げる事由とする。その
取引等が保有者になろうとする者による銀行の議決権の取得であり、その取得が各号の事由によるものである。 -/
@[provision "34_6/5", term "法第五十二条の九第一項第一号に規定する内閣府令で定める事由は、次に掲げる事由とする"
    en "the grounds specified by Cabinet Office Ordinance prescribed in Article 52-9(1)(i) of the Act are the following grounds",
  defines «銀行法».«五十二条の九_内閣府令で定める事由»]
def «第三十四条の六第五項の内閣府令で定める事由による取得» (w : «第三十四条の六第五項の事実»)
    («取引等» : Ref «主要株主となる取引等») : Prop :=
  w.«主要株主となる取引等の類型» «取引等» = .«保有者になろうとする者による銀行の議決権の取得» ∧
  «銀行» w.«to銀行の事実» (w.«主要株主基準値以上の議決権に係る銀行» «取引等») ∧
  «第三十四条の六第五項各号の事由» w «取引等»

instance (w : «第三十四条の六第五項の事実») (t : Ref «主要株主となる取引等») :
    Decidable («第三十四条の六第五項の内閣府令で定める事由による取得» w t) := by
  unfold «第三十四条の六第五項の内閣府令で定める事由による取得»; infer_instance

/-! ## 第六項 令第十五条の四第一号への準用 -/

/-- 第六項: 前項の規定は、令第十五条の四第一号に規定する内閣府令で定める事由について準用する。 -/
@[provision "34_6/6", term "前項の規定は、令第十五条の四第一号に規定する内閣府令で定める事由について準用する"
    en "the preceding paragraph applies mutatis mutandis to the grounds specified by Cabinet Office Ordinance prescribed in Article 15-4(i) of the Order", entity]
structure «第三十四条の六第六項の準用» where
  deriving Repr, DecidableEq

/-- 第六項の判断に必要な事実: 令第十五条の四の事実と第五項の取得の事由。 -/
@[provision "34_6/6", situation]
structure «第三十四条の六第六項の事実» extends «第十五条の四の事実», «第三十四条の六第五項の事実» where

/-- 第六項: 前項の規定は、令第十五条の四第一号に規定する内閣府令で定める事由について準用する。その取引等が
同号の会社等（銀行以外の会社等。取引又は行為の前の状況で判断する。）の議決権の取得であり、その取得が前項各号の
事由（「当該銀行」は当該会社等と解する。）によるものである。 -/
@[provision "34_6/6", applies "34_6/5", term "令第十五条の四第一号に規定する内閣府令で定める事由"
    en "grounds specified under Article 15-4(i) of the Order",
  defines «銀行法施行令».«第十五条の四_内閣府令で定める事由»]
def «第三十四条の六第六項_令第十五条の四第一号の内閣府令で定める事由による取得»
    («取引等の前» w : «第三十四条の六第六項の事実») («取引等» : Ref «主要株主となる取引等») : Prop :=
  w.«第十五条の四_次に掲げる取引又は行為である» «取引等» = true ∧ w.«第十五条の四の取引又は行為の類型» «取引等» = .«会社等の議決権の取得» ∧
  «第十五条の四_銀行以外の会社等である» «取引等の前».«to第十五条の四の事実» (w.«議決権の取得の対象となる会社等» «取引等») ∧
  «第三十四条の六第五項各号の事由» w.«to第三十四条の六第五項の事実» «取引等»

instance («取引等の前» w : «第三十四条の六第六項の事実») (t : Ref «主要株主となる取引等») :
    Decidable («第三十四条の六第六項_令第十五条の四第一号の内閣府令で定める事由による取得» «取引等の前» w t) := by
  unfold «第三十四条の六第六項_令第十五条の四第一号の内閣府令で定める事由による取得»; infer_instance

end «銀行法施行規則»
