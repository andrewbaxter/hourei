import Horei
import Law.L356AC0000000059.Art2
import Law.L356AC0000000059.Art4
import Law.L356AC0000000059.Art13
import Law.L356AC0000000059.Art14_2
import Law.L357CO0000000040.Art3
import Law.L417AC0000000086.Company

/-! # 銀行法施行規則 第一条の八（営業の免許の申請等）

法第四条第一項の営業の免許を受けようとする株式会社の免許申請書と添付書面（第一項）、銀行以外の株式会社が
従前の目的を変更して銀行業を営むため免許を受けようとするときの追加の添付書面（第二項）、内閣総理大臣が
法第四条第二項の審査をするときの配慮事項（第三項）を符号化する。

関係による符号化（`Horei.Relation`）:

* 免許を受けようとする株式会社（申請者）は人（`Ref «民法».«人»`、規定の引数 `«申請者»`）である。状況
  `«第一条の八の事実»` は法第四条の `«銀行業の免許の事実»`、法第十三条の `«第十三条の事実»`、法第十四条の二の
  `«第十四条の二の銀行の事実»` と会社法の置き場の `«会社法».«会社の事実»` を拡張し、本条の事実を申請者ごとの事実と
  する。
* 株式会社であること、監査等委員会設置会社・指名委員会等設置会社・会計参与設置会社であることは、申請者の
  `«会社法».«会社としての事実»` について会社法の置き場の定義で判断する。
* 添付書面は書面の種類 `«第一条の八の書面»` で問う。各構成子は各号の書面の文言を span とする。子会社等に関する
  書面（第一項第三号イ〜ニ）は子会社等ごとに求められるので、構成子 `«子会社等に関する書面»` がその子会社等と
  書面の種類 `«第一条の八の子会社等に関する書面»` を持つ（添付した書面は一つの事実で問う。）。
* 「子会社等」（第一項第三号）は法第十三条第二項前段の `«第十三条の子会社等»` 又は法第十四条の二第二号の子会社等の
  いずれかに該当するもの。法第十四条の二第二号の子会社等は「銀行の」子会社等であり、申請者はまだ銀行でないので、
  同号の子会社等の定義のうち銀行であることを除いた部分（銀行の子会社（法第二条第八項の `«子会社»`）又は銀行と
  内閣府令で定める特殊の関係のある会社（`«第十四条の二第二号_内閣府令で定める特殊の関係のある会社»`））を申請者に
  ついて適用する。当該子会社等（`«第一条の八_子会社等の一覧»`）は、申請者の子会社の一覧、同号の特殊の関係のある
  会社の一覧及びこの状況の人（`«この状況の人»`）から探す。
* 第二号ハの設立の方法は、株式移転により設立されたか、会社分割により設立されたかの二つの事実とする。
  「会社法第八十二条第一項の規定により創立総会の決議があつたものとみなされる場合」と
  「会社法第三百十九条第一項の規定により株主総会の決議があつたものとみなされる場合」（以下同じ。第二項第一号の
  株主総会にも及ぶ。）は、会社法が未符号化なので、それぞれの総会についての事実とする（PLACEHOLDER
  417AC0000000086:82/1、417AC0000000086:319/1）。
* 第二項は、第一項各号の書面（第二号ハを除く。）のほか第二項各号の書面の添付を求める。第二項に当たる申請
  では第一項の義務も第二号ハを除いて判断する。
* 免許申請書の提出（第一項）と添付（第二項）は申請者が内閣総理大臣に対して負う義務である。本条は提出の期限を
  定めないので `.continuing` とし、義務を満たすかは提出したこと（`«第一条の八_金融庁長官を経由して内閣総理大臣に提出した»`）
  と添付したことで判断する。
* 第三項は、法第四条第二項の審査義務が生ずる申請（`Ref «銀行業の免許の申請»`）について内閣総理大臣の配慮義務
  （期限の定めがないので `.continuing`）を置く。義務を負うのは法第五十九条により法第四条第一項の免許の権限を行う
  行政機関であり、審査と同じく申請者に対して負う。「申請者」（第一号）は `«第一条の八第三項の申請者»`。第一号の
  「令第三条に規定する額」は銀行法施行令第三条の `«第三条_最低資本金の額»` を呼ぶ。第一号後段から第五号までの
  事項は判断を要する事項（`status "open"`）であり、申請者についての事実とする。
-/

-- lint: allow reference 1_8/1/4 「法第四条第二項及び第三項」の第三項は法第四条第三項であり、本条第三項ではない。本号は審査の参考となるべき事項を記載した書面の添付を求めるだけで、審査の判断を用いない。

open Horei «銀行法»

namespace «銀行法施行規則»

instrument "357M50000040010" "357M50000040010_20260930_508M60000002086" "府省令" "銀行法施行規則"

/-! ## 書面の種類 -/

/-- 第一項第二号ホ: 履歴書を要する役員の別。 -/
@[provision "1_8/1/2/5", term "取締役及び監査役（監査等委員会設置会社にあつては取締役、指名委員会等設置会社にあつては取締役及び執行役）"
    en "directors and company auditors (directors, for a company with an audit and supervisory committee; directors and executive officers, for a company with a nominating committee, etc.)"]
inductive «第一条の八の役員の履歴書の別» where
  /-- 取締役及び監査役の履歴書。 -/
  | «取締役及び監査役»
  /-- 監査等委員会設置会社にあつては、取締役の履歴書。 -/
  | «取締役»
  /-- 指名委員会等設置会社にあつては、取締役及び執行役の履歴書。 -/
  | «取締役及び執行役»
  deriving Repr, DecidableEq
attribute [provision "1_8/1/2/5", term "取締役及び監査役" en "directors and company auditors"] «銀行法施行規則».«第一条の八の役員の履歴書の別».«取締役及び監査役»
attribute [provision "1_8/1/2/5", term "監査等委員会設置会社にあつては取締役" en "for a company with an audit and supervisory committee, directors"] «銀行法施行規則».«第一条の八の役員の履歴書の別».«取締役»
attribute [provision "1_8/1/2/5", term "指名委員会等設置会社にあつては取締役及び執行役" en "for a company with a nominating committee, etc., directors and executive officers"] «銀行法施行規則».«第一条の八の役員の履歴書の別».«取締役及び執行役»

/-- 第一項第三号イ〜ニ: 一の子会社等に関する書面の種類。 -/
@[provision "1_8/1/3", term "書面" en "documents"]
inductive «第一条の八の子会社等に関する書面» where
  /-- 第一項第三号イ: 当該子会社等の名称及び主たる営業所又は事務所の位置を記載した書面。 -/
  | «子会社等の名称及び主たる営業所又は事務所の位置を記載した書面»
  /-- 第一項第三号ロ: 当該子会社等の業務の内容を記載した書面。 -/
  | «子会社等の業務の内容を記載した書面»
  /-- 第一項第三号ハ: 当該子会社等の最終の貸借対照表、損益計算書、株主資本等変動計算書（いずれも関連
  する注記を含む。）その他の当該子会社等の最近における業務、財産及び損益の状況を知ることができる書面。 -/
  | «子会社等の最終の貸借対照表等»
  /-- 第一項第三号ニ: 当該子会社等の役員（役員が法人であるときは、その職務を行うべき者を含む。）の
  役職名及び氏名又は名称を記載した書面。 -/
  | «子会社等の役員の役職名及び氏名又は名称を記載した書面»
  deriving Repr, DecidableEq
attribute [provision "1_8/1/3/1", term "当該子会社等の名称及び主たる営業所又は事務所の位置を記載した書面" en "a document stating the name and the location of the principal business office or office of the subsidiary, etc."] «銀行法施行規則».«第一条の八の子会社等に関する書面».«子会社等の名称及び主たる営業所又は事務所の位置を記載した書面»
attribute [provision "1_8/1/3/2", term "当該子会社等の業務の内容を記載した書面" en "a document stating the business of the subsidiary, etc."] «銀行法施行規則».«第一条の八の子会社等に関する書面».«子会社等の業務の内容を記載した書面»
attribute [provision "1_8/1/3/3", term "当該子会社等の最終の貸借対照表（関連する注記を含む。以下同じ。）、損益計算書（関連する注記を含む。以下同じ。）、株主資本等変動計算書（関連する注記を含む。以下同じ。）その他の当該子会社等の最近における業務、財産及び損益の状況を知ることができる書面" en "the latest balance sheet, profit and loss statement and statement of changes in shareholders' equity (each including related notes) of the subsidiary, etc. and other documents showing its recent business, assets and profit and loss"] «銀行法施行規則».«第一条の八の子会社等に関する書面».«子会社等の最終の貸借対照表等»
attribute [provision "1_8/1/3/4", term "当該子会社等の役員（役員が法人であるときは、その職務を行うべき者を含む。）の役職名及び氏名又は名称を記載した書面" en "a document stating the titles and names of the officers of the subsidiary, etc. (including, where an officer is a corporation, the person who is to perform its duties)"] «銀行法施行規則».«第一条の八の子会社等に関する書面».«子会社等の役員の役職名及び氏名又は名称を記載した書面»

/-- 第一項・第二項: 免許申請書に添付する書面の種類（第一項第三号イ〜ニの書面は子会社等ごと）。 -/
@[provision "1_8/1", term "書面" en "documents"]
inductive «第一条の八の書面» where
  /-- 第一項第一号: 理由書。 -/
  | «理由書»
  /-- 第一項第二号イ: 定款。 -/
  | «定款»
  /-- 第一項第二号ロ: 会社の登記事項証明書。 -/
  | «会社の登記事項証明書»
  /-- 第一項第二号ハ: 創立総会の議事録。 -/
  | «創立総会の議事録»
  /-- 第一項第二号ハ: 会社法第八十二条第一項の規定により創立総会の決議があつたものとみなされる場合には、
  当該場合に該当することを証する書面。 -/
  | «創立総会の決議があつたものとみなされる場合に該当することを証する書面»
  /-- 第一項第二号ハ: 株式移転又は会社分割による設立に関する株主総会の議事録。 -/
  | «設立に関する株主総会の議事録»
  /-- 第一項第二号ハ: 会社法第三百十九条第一項の規定により株主総会の決議があつたものとみなされる場合には、
  当該場合に該当することを証する書面（「以下同じ。」により、第二項第一号の株主総会の議事録についても同じ。）。 -/
  | «株主総会の決議があつたものとみなされる場合に該当することを証する書面»
  /-- 第一項第二号ハ: 株式移転又は会社分割による設立についてその他必要な手続があつたことを証する書面。 -/
  | «設立についてその他必要な手続があつたことを証する書面»
  /-- 第一項第二号ニ: 事業開始後三事業年度における収支及び自己資本の充実の状況等の見込みを記載した書面。 -/
  | «三事業年度における収支及び自己資本の充実の状況等の見込みを記載した書面»
  /-- 第一項第二号ホ: 取締役及び監査役（監査等委員会設置会社にあつては取締役、指名委員会等設置会社に
  あつては取締役及び執行役）の履歴書。 -/
  | «役員の履歴書» («別» : «第一条の八の役員の履歴書の別»)
  /-- 第一項第二号ヘ: 会計参与設置会社にあつては、会計参与の履歴書（会計参与が法人であるときは、当該会計参与の
  沿革を記載した書面及びその職務を行うべき社員の履歴書）。 -/
  | «会計参与の履歴書»
  /-- 第一項第二号ト: 会計監査人の履歴書（会計監査人が法人であるときは、当該会計監査人の沿革を記載した
  書面及びその職務を行うべき社員の履歴書）。 -/
  | «会計監査人の履歴書»
  /-- 第一項第二号チ: 株主の氏名、住所又は居所、国籍及び職業（株主が法人その他の団体である場合には、
  その名称、主たる営業所又は事務所の所在地及び営んでいる事業の内容）並びにその保有する議決権の数を記載
  した書面。 -/
  | «株主の氏名等及び保有する議決権の数を記載した書面»
  /-- 第一項第二号リ: 営業所の位置を記載した書面。 -/
  | «営業所の位置を記載した書面»
  /-- 第一項第二号ヌ: 最近の日計表その他の最近における財産及び損益の状況を知ることができる書面。 -/
  | «最近の日計表その他の財産及び損益の状況を知ることができる書面»
  /-- 第一項第二号ル: 銀行の業務に関する知識及び経験を有する従業員の確保の状況を記載した書面。 -/
  | «従業員の確保の状況を記載した書面»
  /-- 第一項第三号イ〜ニ: 当該子会社等に関する次に掲げる書面（子会社等ごと）。 -/
  | «子会社等に関する書面» («子会社等» : Ref «民法».«人») («書面» : «第一条の八の子会社等に関する書面»)
  /-- 第一項第三号ホ: 当該株式会社の事業開始後三事業年度における当該株式会社及びその子会社等（法第十四条の
  二第二号に規定する子会社等）の収支及び連結自己資本の充実の状況等の見込みを記載した書面。 -/
  | «三事業年度における子会社等を含む収支及び連結自己資本の充実の状況等の見込みを記載した書面»
  /-- 第一項第四号: 前各号に掲げるもののほか法第四条第二項及び第三項の規定による審査をするため参考となる
  べき事項を記載した書面。 -/
  | «審査の参考となるべき事項を記載した書面»
  /-- 第二項第一号: 株主総会の議事録（従前の目的の変更に関するもの）。 -/
  | «目的の変更に関する株主総会の議事録»
  /-- 第二項第二号: 従前の定款及び免許申請の際に現に存する取引の性質を明らかにした書面。 -/
  | «従前の定款及び現に存する取引の性質を明らかにした書面»
  /-- 第二項第三号: 最終の貸借対照表、損益計算書及び株主資本等変動計算書。 -/
  | «最終の貸借対照表損益計算書及び株主資本等変動計算書»
  deriving Repr, DecidableEq
attribute [provision "1_8/1/1", term "理由書" en "statement of reasons"] «銀行法施行規則».«第一条の八の書面».«理由書»
attribute [provision "1_8/1/2/1", term "定款" en "articles of incorporation"] «銀行法施行規則».«第一条の八の書面».«定款»
attribute [provision "1_8/1/2/2", term "会社の登記事項証明書" en "certificate of the company's registered matters"] «銀行法施行規則».«第一条の八の書面».«会社の登記事項証明書»
attribute [provision "1_8/1/2/3", term "創立総会の議事録" en "minutes of the organizational meeting"] «銀行法施行規則».«第一条の八の書面».«創立総会の議事録»
attribute [provision "1_8/1/2/3", term "会社法第八十二条第一項の規定により創立総会の決議があつたものとみなされる場合には、当該場合に該当することを証する書面" en "where a resolution of the organizational meeting is deemed adopted under Article 82(1) of the Companies Act, a document proving that this is the case"] «銀行法施行規則».«第一条の八の書面».«創立総会の決議があつたものとみなされる場合に該当することを証する書面»
attribute [provision "1_8/1/2/3", term "これに関する株主総会の議事録" en "minutes of the shareholders meeting concerning it"] «銀行法施行規則».«第一条の八の書面».«設立に関する株主総会の議事録»
attribute [provision "1_8/1/2/3", term "会社法第三百十九条第一項の規定により株主総会の決議があつたものとみなされる場合には、当該場合に該当することを証する書面" en "where a resolution of the shareholders meeting is deemed adopted under Article 319(1) of the Companies Act, a document proving that this is the case"] «銀行法施行規則».«第一条の八の書面».«株主総会の決議があつたものとみなされる場合に該当することを証する書面»
attribute [provision "1_8/1/2/3", term "その他必要な手続があつたことを証する書面" en "other documents proving that the necessary procedures have been taken"] «銀行法施行規則».«第一条の八の書面».«設立についてその他必要な手続があつたことを証する書面»
attribute [provision "1_8/1/2/4", term "事業開始後三事業年度における収支及び自己資本の充実の状況等の見込みを記載した書面" en "a document stating the projected income and expenditure and the adequacy of equity capital, etc. for the three business years after commencing business"] «銀行法施行規則».«第一条の八の書面».«三事業年度における収支及び自己資本の充実の状況等の見込みを記載した書面»
attribute [provision "1_8/1/2/5", term "取締役及び監査役（監査等委員会設置会社にあつては取締役、指名委員会等設置会社にあつては取締役及び執行役）の履歴書" en "résumés of the directors and company auditors (directors, for a company with an audit and supervisory committee; directors and executive officers, for a company with a nominating committee, etc.)"] «銀行法施行規則».«第一条の八の書面».«役員の履歴書»
attribute [provision "1_8/1/2/6", term "会計参与設置会社にあつては、会計参与の履歴書（会計参与が法人であるときは、当該会計参与の沿革を記載した書面及びその職務を行うべき社員の履歴書。以下同じ。）" en "for a company with accounting advisors, the résumé of the accounting advisor (where the accounting advisor is a corporation, a document stating its history and the résumé of the member who is to perform its duties)"] «銀行法施行規則».«第一条の八の書面».«会計参与の履歴書»
attribute [provision "1_8/1/2/7", term "会計監査人の履歴書（会計監査人が法人であるときは、当該会計監査人の沿革を記載した書面及びその職務を行うべき社員の履歴書。以下同じ。）" en "the résumé of the financial auditor (where the financial auditor is a corporation, a document stating its history and the résumé of the member who is to perform its duties)"] «銀行法施行規則».«第一条の八の書面».«会計監査人の履歴書»
attribute [provision "1_8/1/2/8", term "株主の氏名、住所又は居所、国籍及び職業（株主が法人その他の団体である場合には、その名称、主たる営業所又は事務所の所在地及び営んでいる事業の内容）並びにその保有する議決権の数を記載した書面" en "a document stating the names, addresses or residences, nationalities and occupations of the shareholders (for a shareholder that is a corporation or other organization, its name, the location of its principal business office or office and the business it conducts) and the number of voting rights they hold"] «銀行法施行規則».«第一条の八の書面».«株主の氏名等及び保有する議決権の数を記載した書面»
attribute [provision "1_8/1/2/9", term "営業所の位置を記載した書面" en "a document stating the locations of the business offices"] «銀行法施行規則».«第一条の八の書面».«営業所の位置を記載した書面»
attribute [provision "1_8/1/2/10", term "最近の日計表その他の最近における財産及び損益の状況を知ることができる書面" en "the latest daily balance sheet and other documents showing the recent state of assets and profit and loss"] «銀行法施行規則».«第一条の八の書面».«最近の日計表その他の財産及び損益の状況を知ることができる書面»
attribute [provision "1_8/1/2/11", term "銀行の業務に関する知識及び経験を有する従業員の確保の状況を記載した書面" en "a document stating the status of securing employees with knowledge and experience of banking business"] «銀行法施行規則».«第一条の八の書面».«従業員の確保の状況を記載した書面»
attribute [provision "1_8/1/3", term "次に掲げる書面" en "the following documents (on each subsidiary, etc.)"] «銀行法施行規則».«第一条の八の書面».«子会社等に関する書面»
attribute [provision "1_8/1/3/5", term "当該株式会社の事業開始後三事業年度における当該株式会社及びその子会社等（法第十四条の二第二号に規定する子会社等をいう。第三項第三号において同じ。）の収支及び連結自己資本の充実の状況等の見込みを記載した書面" en "a document stating the projected income and expenditure and the adequacy of consolidated equity capital, etc. of the stock company and its subsidiaries, etc. for the three business years after it commences business"] «銀行法施行規則».«第一条の八の書面».«三事業年度における子会社等を含む収支及び連結自己資本の充実の状況等の見込みを記載した書面»
attribute [provision "1_8/1/4", term "前各号に掲げるもののほか法第四条第二項及び第三項の規定による審査をするため参考となるべき事項を記載した書面" en "besides those listed in the preceding items, a document stating matters that serve as a reference for the examination under Article 4(2) and (3) of the Act"] «銀行法施行規則».«第一条の八の書面».«審査の参考となるべき事項を記載した書面»
attribute [provision "1_8/2/1", term "株主総会の議事録" en "minutes of the shareholders meeting"] «銀行法施行規則».«第一条の八の書面».«目的の変更に関する株主総会の議事録»
attribute [provision "1_8/2/2", term "従前の定款及び免許申請の際に現に存する取引の性質を明らかにした書面" en "the former articles of incorporation and a document clarifying the nature of the transactions existing at the time of the licence application"] «銀行法施行規則».«第一条の八の書面».«従前の定款及び現に存する取引の性質を明らかにした書面»
attribute [provision "1_8/2/3", term "最終の貸借対照表、損益計算書及び株主資本等変動計算書" en "the latest balance sheet, profit and loss statement and statement of changes in shareholders' equity"] «銀行法施行規則».«第一条の八の書面».«最終の貸借対照表損益計算書及び株主資本等変動計算書»

/-! ## 申請に関する事実 -/

/-- 第一条の八の判断に必要な、法第四条第一項の営業の免許の申請（法第四条）、子会社等（法第十三条・第十四条の二）、
会社法上の種類と機関設計、及び免許申請書の提出と審査に関する事実（申請者ごと）。 -/
@[provision "1_8", situation]
structure «第一条の八の事実» extends «銀行業の免許の事実», «第十三条の事実», «第十四条の二の銀行の事実»,
    «会社法».«会社の事実» where
  /-- 第一項: その者が法第四条第一項の規定による営業の免許を受けようとするか。 -/
  «第一条の八_法第四条第一項の営業の免許を受けようとする» : Ref «民法».«人» → Bool
  /-- 第二項: その者（銀行以外の株式会社）が従前の目的を変更して銀行業を営むため免許を受けようとするか。 -/
  «第一条の八_従前の目的を変更して銀行業を営むため免許を受けようとする» : Ref «民法».«人» → Bool
  /-- 第一項第二号ハ: その株式会社が株式移転により設立されたか。 -/
  «第一条の八_株式移転により設立された» : Ref «民法».«人» → Bool
  /-- 第一項第二号ハ: その株式会社が会社分割により設立されたか。 -/
  «第一条の八_会社分割により設立された» : Ref «民法».«人» → Bool
  /-- 第一項第二号ハ: その株式会社の創立総会について、会社法第八十二条第一項の規定により（提案につき議決権を
  行使することができる者の全員が書面又は電磁的記録により同意の意思表示をしたため）創立総会の決議があつたものと
  みなされるか（会社法は未符号化）。 -/
  «第一条の八_会社法第八十二条第一項の規定により創立総会の決議があつたものとみなされる» : Ref «民法».«人» → Bool
  /-- 第一項第二号ハ（「以下同じ。」により第二項第一号にも及ぶ。）: その株式会社の株主総会（第一項第二号ハでは
  株式移転又は会社分割による設立に関するもの、第二項第一号では従前の目的の変更に関するもの。第二項の申請者は
  第一項第二号ハの書面を要しないので、一の申請者について問うのはいずれか一方である。）について、会社法第三百十九条
  第一項の規定により株主総会の決議があつたものとみなされるか（会社法は未符号化）。 -/
  «第一条の八_株主総会の決議があつたものとみなされる» : Ref «民法».«人» → Bool
  /-- 第一項: その者が免許申請書を金融庁長官を経由して内閣総理大臣に提出したか。 -/
  «第一条の八_金融庁長官を経由して内閣総理大臣に提出した» : Ref «民法».«人» → Bool
  /-- 第一項・第二項: その者が免許申請書に添付した書面（子会社等に関する書面を含む。）。 -/
  «第一条の八_免許申請書に添付した書面» : Ref «民法».«人» → List «第一条の八の書面»
  /-- 第三項第一号: その者（申請者）の資本金の額（円）。 -/
  «第一条の八_申請者の資本金の額» : Ref «民法».«人» → Nat
  /-- 第三項第一号: 申請者の資本金の額が、その営もうとする銀行の業務を健全かつ効率的に遂行するに足りる額で
  あるか。 -/
  «第一条の八_資本金の額が銀行の業務を健全かつ効率的に遂行するに足りる額である» : Ref «民法».«人» → Bool
  /-- 第三項第二号: 事業開始後三事業年度を経過する日までの間に申請者の一の事業年度における当期利益が見込まれる
  か。 -/
  «第一条の八_三事業年度を経過する日までに一の事業年度における当期利益が見込まれる» : Ref «民法».«人» → Bool
  /-- 第三項第三号: 申請者の自己資本の充実の状況が事業開始後三事業年度を経過するまでに適当となることが見込まれる
  か。 -/
  «第一条の八_申請者の自己資本の充実の状況が三事業年度を経過するまでに適当となる見込み» : Ref «民法».«人» → Bool
  /-- 第三項第三号: 申請者及びその子会社等（法第十四条の二第二号）の自己資本の充実の状況が事業開始後三事業年度を
  経過するまでに適当となることが見込まれるか。子会社等を有する場合に限つて問う。 -/
  «第一条の八_申請者及び子会社等の自己資本の充実の状況が三事業年度を経過するまでに適当となる見込み» :
    Ref «民法».«人» → Bool
  /-- 第三項第四号: 銀行の業務に関する十分な知識及び経験を有する取締役、執行役、会計参与、監査役若しくは会計監査人
  又は従業員の確保の状況、銀行の経営管理に係る体制等に照らし、申請者が銀行の業務を的確、公正かつ効率的に
  遂行することができ、かつ、十分な社会的な信用を有する者であるか。 -/
  «第一条の八_申請者が業務を的確公正かつ効率的に遂行でき十分な社会的信用を有する» : Ref «民法».«人» → Bool
  /-- 第三項第五号: 申請者の営もうとする銀行の業務の内容及び方法が預金者等の保護その他の信用秩序の維持の観点から
  適当であるか。 -/
  «第一条の八_業務の内容及び方法が信用秩序の維持の観点から適当である» : Ref «民法».«人» → Bool
  /-- 第三項: 内閣総理大臣がその申請の審査に当たり各号に掲げる事項に配慮したか（判断を要する事項）。 -/
  «内閣総理大臣が第一条の八第三項各号の事項に配慮した» : Ref «銀行業の免許の申請» → Bool
-- PLACEHOLDER 417AC0000000086:82/1 «第一条の八_会社法第八十二条第一項の規定により創立総会の決議があつたものとみなされる»
-- PLACEHOLDER 417AC0000000086:319/1 «第一条の八_株主総会の決議があつたものとみなされる»
attribute [provision "1_8/1", term "法第四条第一項の規定による営業の免許を受けようとする" en "seeks a business licence under Article 4(1) of the Act"] «銀行法施行規則».«第一条の八の事実».«第一条の八_法第四条第一項の営業の免許を受けようとする»
attribute [provision "1_8/2", term "従前の目的を変更して銀行業を営むため法第四条第一項の規定による営業の免許を受けようとする" en "seeks a business licence in order to change its former purpose and engage in banking business"] «銀行法施行規則».«第一条の八の事実».«第一条の八_従前の目的を変更して銀行業を営むため免許を受けようとする»
attribute [provision "1_8/1/2/3", term "株式移転により設立された" en "was incorporated through a share transfer"] «銀行法施行規則».«第一条の八の事実».«第一条の八_株式移転により設立された»
attribute [provision "1_8/1/2/3", term "会社分割により設立された" en "was incorporated through a company split"] «銀行法施行規則».«第一条の八の事実».«第一条の八_会社分割により設立された»
attribute [provision "1_8/1/2/3", term "会社法第八十二条第一項の規定により創立総会の決議があつたものとみなされる" en "a resolution of the organizational meeting is deemed adopted under Article 82(1) of the Companies Act" status "external"] «銀行法施行規則».«第一条の八の事実».«第一条の八_会社法第八十二条第一項の規定により創立総会の決議があつたものとみなされる»
attribute [provision "1_8/1/2/3", term "会社法第三百十九条第一項の規定により株主総会の決議があつたものとみなされる" en "a resolution of the shareholders meeting is deemed adopted under Article 319(1) of the Companies Act" status "external"] «銀行法施行規則».«第一条の八の事実».«第一条の八_株主総会の決議があつたものとみなされる»
attribute [provision "1_8/1", term "金融庁長官を経由して内閣総理大臣に提出" en "submits to the Prime Minister via the Commissioner of the Financial Services Agency"] «銀行法施行規則».«第一条の八の事実».«第一条の八_金融庁長官を経由して内閣総理大臣に提出した»
attribute [provision "1_8/1", term "免許申請書に次に掲げる書面を添付" en "attaches the following documents to the licence application"] «銀行法施行規則».«第一条の八の事実».«第一条の八_免許申請書に添付した書面»
attribute [provision "1_8/3/1", term "資本金の額" en "amount of stated capital"] «銀行法施行規則».«第一条の八の事実».«第一条の八_申請者の資本金の額»
attribute [provision "1_8/3/1", term "その営もうとする銀行の業務を健全かつ効率的に遂行するに足りる額" en "an amount sufficient to conduct the banking business it intends to conduct soundly and efficiently" status "open"] «銀行法施行規則».«第一条の八の事実».«第一条の八_資本金の額が銀行の業務を健全かつ効率的に遂行するに足りる額である»
attribute [provision "1_8/3/2", term "事業開始後三事業年度を経過する日までの間に申請者の一の事業年度における当期利益が見込まれる" en "net income for one business year of the applicant is expected by the day on which three business years have elapsed after commencing business" status "open"] «銀行法施行規則».«第一条の八の事実».«第一条の八_三事業年度を経過する日までに一の事業年度における当期利益が見込まれる»
attribute [provision "1_8/3/3", term "申請者" "の自己資本の充実の状況が事業開始後三事業年度を経過するまでに適当となることが見込まれる" context "申請者並びに" en "is expected to reach adequate equity capital within three business years after commencing business" status "open"] «銀行法施行規則».«第一条の八の事実».«第一条の八_申請者の自己資本の充実の状況が三事業年度を経過するまでに適当となる見込み»
attribute [provision "1_8/3/3", term "申請者及びその子会社等の自己資本の充実の状況が事業開始後三事業年度を経過するまでに適当となることが見込まれる" en "together with its subsidiaries, etc., is expected to reach adequate equity capital within three business years after commencing business" status "open"] «銀行法施行規則».«第一条の八の事実».«第一条の八_申請者及び子会社等の自己資本の充実の状況が三事業年度を経過するまでに適当となる見込み»
attribute [provision "1_8/3/4", term "銀行の業務に関する十分な知識及び経験を有する取締役、執行役、会計参与、監査役若しくは会計監査人又は従業員の確保の状況、銀行の経営管理に係る体制等に照らし、申請者が銀行の業務を的確、公正かつ効率的に遂行することができ、かつ、十分な社会的な信用を有する者である" en "in light of the status of securing directors, executive officers, accounting advisors, company auditors or financial auditors or employees with sufficient knowledge and experience of banking business, the management control system of the bank, etc., the applicant is able to conduct banking business properly, fairly and efficiently and has sufficient social credibility" status "open"] «銀行法施行規則».«第一条の八の事実».«第一条の八_申請者が業務を的確公正かつ効率的に遂行でき十分な社会的信用を有する»
attribute [provision "1_8/3/5", term "銀行の業務の内容及び方法が預金者等の保護その他の信用秩序の維持の観点から適当である" en "the content and method of the banking business are appropriate from the viewpoint of protecting depositors, etc. and otherwise maintaining credit order" status "open"] «銀行法施行規則».«第一条の八の事実».«第一条の八_業務の内容及び方法が信用秩序の維持の観点から適当である»
attribute [provision "1_8/3", term "次に掲げる事項に配慮" actor "内閣総理大臣" en "gives consideration to the following matters" status "open"] «銀行法施行規則».«第一条の八の事実».«内閣総理大臣が第一条の八第三項各号の事項に配慮した»

/-! ## 用語 -/

/-- 第一項: 申請者が株式会社（会社法）である。 -/
@[provision "1_8/1", term "株式会社" en "stock company"]
def «第一条の八_申請者が株式会社である» (w : «第一条の八の事実») («申請者» : Ref «民法».«人») : Prop :=
  «会社法».«株式会社» (w.«会社としての事実» «申請者»)

instance (w : «第一条の八の事実») (p : Ref «民法».«人») : Decidable («第一条の八_申請者が株式会社である» w p) := by
  unfold «第一条の八_申請者が株式会社である»; infer_instance

/-! ## 第一項第三号 子会社等 -/

/-- 第一項第三号ホ・第三項第三号: その会社が申請者の子会社等（法第十四条の二第二号に規定する子会社等）である。
申請者はまだ銀行でないので、同号の定義のうち銀行であることを除いた部分（申請者の子会社又は申請者と内閣府令で
定める特殊の関係のある会社）を申請者について適用する。 -/
@[provision "1_8/1/3/5", term "子会社等（法第十四条の二第二号に規定する子会社等をいう。第三項第三号において同じ"
    en "subsidiaries, etc. (meaning subsidiaries, etc. prescribed in Article 14-2(ii) of the Act; the same applies in paragraph 3, item 3)"]
def «第一条の八_法第十四条の二第二号の子会社等» (w : «第一条の八の事実») («申請者» «会社» : Ref «民法».«人») :
    Prop :=
  «子会社» w.«to子会社の事実» «申請者» «会社» ∨
    «第十四条の二第二号_内閣府令で定める特殊の関係のある会社» w.«to第十四条の二の銀行の事実» «申請者» «会社»

instance (w : «第一条の八の事実») (p c : Ref «民法».«人») :
    Decidable («第一条の八_法第十四条の二第二号の子会社等» w p c) := by
  unfold «第一条の八_法第十四条の二第二号の子会社等»; infer_instance

/-- 第一項第三号: 「子会社等」とは、法第十三条第二項前段に規定する子会社等又は法第十四条の二第二号に規定する
子会社等のいずれかに該当するものをいう。その者は申請者の子会社等である。 -/
@[provision "1_8/1/3", term "子会社等（法第十三条第二項前段に規定する子会社等又は法第十四条の二第二号に規定する子会社等のいずれかに該当するものをいう。以下、ホ及び第三項第三号を除き、この条において同じ"
    en "subsidiaries, etc. (meaning those falling under either subsidiaries, etc. prescribed in the first sentence of Article 13(2) of the Act or subsidiaries, etc. prescribed in Article 14-2(ii) of the Act; the same applies in this Article except in (e) and paragraph 3, item 3)"]
def «第一条の八の子会社等» (w : «第一条の八の事実») («申請者» «子会社等» : Ref «民法».«人») : Prop :=
  «子会社等» ≠ «申請者» ∧
  («第十三条の子会社等» w.«to第十三条の事実» «申請者» «子会社等» ∨
    «第一条の八_法第十四条の二第二号の子会社等» w «申請者» «子会社等»)

instance (w : «第一条の八の事実») (p c : Ref «民法».«人») : Decidable («第一条の八の子会社等» w p c) := by
  unfold «第一条の八の子会社等»; infer_instance

/-- 第一項第三号イ〜ニ: 当該子会社等（申請者の子会社の一覧、法第十四条の二第二号の特殊の関係のある会社の
一覧及びこの状況の人から探す。）。 -/
@[provision "1_8/1/3/1", term "当該子会社等" en "the subsidiaries, etc. in question"]
def «第一条の八_子会社等の一覧» (w : «第一条の八の事実») («申請者» : Ref «民法».«人») : List (Ref «民法».«人») :=
  ((«子会社の一覧» w.«to子会社の事実» «申請者») ++
      w.«第十四条の二第二号の内閣府令で定める特殊の関係のある会社» «申請者» ++ w.«この状況の人»).eraseDups.filter
    (fun c => decide («第一条の八の子会社等» w «申請者» c))

/-- 第一項第三号: 当該株式会社が子会社等を有する場合。 -/
@[provision "1_8/1/3", term "当該株式会社が子会社等（法第十三条第二項前段に規定する子会社等又は法第十四条の二第二号に規定する子会社等のいずれかに該当するものをいう。以下、ホ及び第三項第三号を除き、この条において同じ。）を有する"
    en "the stock company has subsidiaries, etc."]
def «第一条の八_子会社等を有する» (w : «第一条の八の事実») («申請者» : Ref «民法».«人») : Prop :=
  ∃ c ∈ «第一条の八_子会社等の一覧» w «申請者», «第一条の八の子会社等» w «申請者» c

instance (w : «第一条の八の事実») (p : Ref «民法».«人») : Decidable («第一条の八_子会社等を有する» w p) := by
  unfold «第一条の八_子会社等を有する»; infer_instance

/-! ## 第一項・第二項 免許を受けようとする場合 -/

/-- 第一項: 法第四条第一項の規定による営業の免許を受けようとする株式会社である。 -/
@[provision "1_8/1", term "法第四条第一項の規定による営業の免許を受けようとする株式会社"
    en "a stock company seeking a business licence under Article 4(1) of the Act"]
def «第一条の八第一項の免許を受けようとする» (w : «第一条の八の事実») («申請者» : Ref «民法».«人») : Prop :=
  «第一条の八_申請者が株式会社である» w «申請者» ∧
  w.«第一条の八_法第四条第一項の営業の免許を受けようとする» «申請者» = true

instance (w : «第一条の八の事実») (p : Ref «民法».«人») : Decidable («第一条の八第一項の免許を受けようとする» w p) := by
  unfold «第一条の八第一項の免許を受けようとする»; infer_instance

/-- 第二項: 銀行以外の株式会社が従前の目的を変更して銀行業を営むため法第四条第一項の規定による営業の免許を
受けようとするとき。 -/
@[provision "1_8/2", term "銀行以外の株式会社が従前の目的を変更して銀行業を営むため法第四条第一項の規定による営業の免許を受けようとする"
    en "a stock company other than a bank seeks a business licence under Article 4(1) of the Act in order to change its former purpose and engage in banking business"]
def «第一条の八第二項の免許を受けようとする» (w : «第一条の八の事実») («申請者» : Ref «民法».«人») : Prop :=
  «第一条の八第一項の免許を受けようとする» w «申請者» ∧ ¬ «銀行» w.«to銀行の事実» «申請者» ∧
  w.«第一条の八_従前の目的を変更して銀行業を営むため免許を受けようとする» «申請者» = true

instance (w : «第一条の八の事実») (p : Ref «民法».«人») : Decidable («第一条の八第二項の免許を受けようとする» w p) := by
  unfold «第一条の八第二項の免許を受けようとする»; infer_instance

/-! ## 第一項各号の書面 -/

/-- 第一項第二号ハ: 創立総会の議事録（会社法第八十二条第一項の規定により創立総会の決議があつたものとみなさ
れる場合には、当該場合に該当することを証する書面）。当該株式会社が株式移転により設立された場合又は会社分割
により設立された場合には、これに関する株主総会の議事録（会社法第三百十九条第一項の規定により株主総会の決議が
あつたものとみなされる場合には、当該場合に該当することを証する書面）その他必要な手続があつたことを証する書面。 -/
@[provision "1_8/1/2/3", term "創立総会の議事録（会社法第八十二条第一項の規定により創立総会の決議があつたものとみなされる場合には、当該場合に該当することを証する書面。以下同じ。）（当該株式会社が株式移転により設立された場合又は会社分割により設立された場合には、これに関する株主総会の議事録（会社法第三百十九条第一項の規定により株主総会の決議があつたものとみなされる場合には、当該場合に該当することを証する書面。以下同じ。）その他必要な手続があつたことを証する書面）"
    en "minutes of the organizational meeting (or, where the company was incorporated through a share transfer or company split, minutes of the related shareholders meeting and other documents proving the necessary procedures)"]
def «第一条の八第一項第二号ハの書面» (w : «第一条の八の事実») («申請者» : Ref «民法».«人») :
    List «第一条の八の書面» :=
  if w.«第一条の八_株式移転により設立された» «申請者» || w.«第一条の八_会社分割により設立された» «申請者» then
    (if w.«第一条の八_株主総会の決議があつたものとみなされる» «申請者» then
      [.«株主総会の決議があつたものとみなされる場合に該当することを証する書面»]
    else [.«設立に関する株主総会の議事録»]) ++
    [.«設立についてその他必要な手続があつたことを証する書面»]
  else
    if w.«第一条の八_会社法第八十二条第一項の規定により創立総会の決議があつたものとみなされる» «申請者» then
      [.«創立総会の決議があつたものとみなされる場合に該当することを証する書面»]
    else [.«創立総会の議事録»]

/-- 第一項第二号: 当該株式会社に関する次に掲げる書面。ホは機関設計により履歴書を要する役員を選び、ヘは会計参与
設置会社に限る。第二項に当たる申請では、第二号ハの書面を除く（第二項括弧書）。 -/
@[provision "1_8/1/2", term "当該株式会社に関する次に掲げる書面" en "the following documents concerning the stock company"]
def «第一条の八第一項第二号の書面» (w : «第一条の八の事実») («申請者» : Ref «民法».«人») :
    List «第一条の八の書面» :=
  [.«定款», .«会社の登記事項証明書»] ++
  (if «第一条の八第二項の免許を受けようとする» w «申請者» then []
   else «第一条の八第一項第二号ハの書面» w «申請者») ++
  [.«三事業年度における収支及び自己資本の充実の状況等の見込みを記載した書面»] ++
  (if «会社法».«監査等委員会設置会社» (w.«会社としての事実» «申請者») then [.«役員の履歴書» .«取締役»]
   else if «会社法».«指名委員会等設置会社» (w.«会社としての事実» «申請者») then
     [.«役員の履歴書» .«取締役及び執行役»]
   else [.«役員の履歴書» .«取締役及び監査役»]) ++
  (if «会社法».«会計参与設置会社» (w.«会社としての事実» «申請者») then [.«会計参与の履歴書»] else []) ++
  [.«会計監査人の履歴書», .«株主の氏名等及び保有する議決権の数を記載した書面», .«営業所の位置を記載した書面»,
    .«最近の日計表その他の財産及び損益の状況を知ることができる書面», .«従業員の確保の状況を記載した書面»]

/-- 第一項第三号: 当該株式会社が子会社等を有する場合には、次に掲げる書面（イからニまでは当該子会社等ごと、
ホは一通）。 -/
@[provision "1_8/1/3", term "当該株式会社が子会社等（法第十三条第二項前段に規定する子会社等又は法第十四条の二第二号に規定する子会社等のいずれかに該当するものをいう。以下、ホ及び第三項第三号を除き、この条において同じ。）を有する場合には、次に掲げる書面"
    en "where the stock company has subsidiaries, etc., the following documents"]
def «第一条の八第一項第三号の書面» (w : «第一条の八の事実») («申請者» : Ref «民法».«人») :
    List «第一条の八の書面» :=
  if «第一条の八_子会社等を有する» w «申請者» then
    («第一条の八_子会社等の一覧» w «申請者»).flatMap (fun c =>
      ([.«子会社等の名称及び主たる営業所又は事務所の位置を記載した書面», .«子会社等の業務の内容を記載した書面»,
        .«子会社等の最終の貸借対照表等», .«子会社等の役員の役職名及び氏名又は名称を記載した書面»] :
        List «第一条の八の子会社等に関する書面»).map
        (.«子会社等に関する書面» c)) ++
    [.«三事業年度における子会社等を含む収支及び連結自己資本の充実の状況等の見込みを記載した書面»]
  else []

/-- 第一項各号: 免許申請書に添付すべき次に掲げる書面（子会社等ごとの書面を含む。第二項に当たる申請では
第二号ハを除く。）。 -/
@[provision "1_8/1", term "次に掲げる書面" en "the following documents"]
def «第一条の八第一項の添付書面» (w : «第一条の八の事実») («申請者» : Ref «民法».«人») :
    List «第一条の八の書面» :=
  [.«理由書»] ++ «第一条の八第一項第二号の書面» w «申請者» ++
  «第一条の八第一項第三号の書面» w «申請者» ++ [.«審査の参考となるべき事項を記載した書面»]

/-- 第一項各号: 免許申請書に第一項各号の書面（子会社等ごとの第三号イ〜ニの書面を含む。）を添付した。 -/
@[provision "1_8/1", term "免許申請書に次に掲げる書面を添付" en "attaches the following documents to the licence application"]
def «第一条の八第一項の書面を添付した» (w : «第一条の八の事実») («申請者» : Ref «民法».«人») : Prop :=
  ∀ s ∈ «第一条の八第一項の添付書面» w «申請者», s ∈ w.«第一条の八_免許申請書に添付した書面» «申請者»

instance (w : «第一条の八の事実») (p : Ref «民法».«人») : Decidable («第一条の八第一項の書面を添付した» w p) := by
  unfold «第一条の八第一項の書面を添付した»; infer_instance

/-! ## 第二項各号の書面 -/

/-- 第二項: 前項各号に掲げる書面のほか免許申請書に添付すべき次に掲げる書面。第一号の株主総会の議事録は、
会社法第三百十九条第一項の規定により株主総会の決議があつたものとみなされる場合には、当該場合に該当することを
証する書面（第一項第二号ハの「以下同じ。」）。 -/
@[provision "1_8/2", term "次に掲げる書面" en "the following documents"]
def «第一条の八第二項の添付書面» (w : «第一条の八の事実») («申請者» : Ref «民法».«人») :
    List «第一条の八の書面» :=
  (if w.«第一条の八_株主総会の決議があつたものとみなされる» «申請者» then
    [.«株主総会の決議があつたものとみなされる場合に該当することを証する書面»]
  else [.«目的の変更に関する株主総会の議事録»]) ++
  [.«従前の定款及び現に存する取引の性質を明らかにした書面», .«最終の貸借対照表損益計算書及び株主資本等変動計算書»]

/-! ## 第一項・第二項 義務 -/

/-- 第一項: 法第四条第一項の規定による営業の免許を受けようとする株式会社は、免許申請書に各号の書面を添付して
金融庁長官を経由して内閣総理大臣に提出しなければならない。本条は期限を定めない。申請者が内閣総理大臣に対して
負う。 -/
@[provision "1_8/1", term "法第四条第一項の規定による営業の免許を受けようとする株式会社は、免許申請書に次に掲げる書面を添付して金融庁長官を経由して内閣総理大臣に提出しなければならない"
    en "a stock company seeking a business licence under Article 4(1) of the Act must submit a licence application with the following documents attached to the Prime Minister via the Commissioner of the Financial Services Agency"]
def «第一条の八第一項の免許申請書の提出義務» (w : «第一条の八の事実») («申請者» : Ref «民法».«人») :
    Option (Duty «民法».«人» «国家行政組織法».«行政機関») :=
  if «第一条の八第一項の免許を受けようとする» w «申請者» then
    some { obligor := .person «申請者», owedTo := .organ «内閣法».«内閣総理大臣», deadline := .continuing }
  else none

/-- 第一項の義務を満たす: 義務が生じていれば、各号の書面を添付した免許申請書を金融庁長官を経由して内閣総理大臣に
提出した。 -/
@[provision "1_8/1"]
def «第一条の八第一項の提出義務を満たす» (w : «第一条の八の事実») («申請者» : Ref «民法».«人») : Prop :=
  ∀ _d ∈ («第一条の八第一項の免許申請書の提出義務» w «申請者»).toList,
    w.«第一条の八_金融庁長官を経由して内閣総理大臣に提出した» «申請者» = true ∧
    «第一条の八第一項の書面を添付した» w «申請者»

instance (w : «第一条の八の事実») (p : Ref «民法».«人») : Decidable («第一条の八第一項の提出義務を満たす» w p) := by
  unfold «第一条の八第一項の提出義務を満たす»; infer_instance

/-- 第二項: 銀行以外の株式会社が従前の目的を変更して銀行業を営むため免許を受けようとするときは、前項各号の
書面（同項第二号ハを除く。）のほか、第二項各号の書面を免許申請書に添付しなければならない。申請者が内閣総理大臣
に対して負う。 -/
@[provision "1_8/2", term "銀行以外の株式会社が従前の目的を変更して銀行業を営むため法第四条第一項の規定による営業の免許を受けようとするときは、前項各号に掲げる書面（同項第二号ハに掲げる書面を除く。）のほか、次に掲げる書面を免許申請書に添付しなければならない"
    en "where a stock company other than a bank seeks a business licence in order to change its former purpose and engage in banking business, it must attach the following documents to the licence application in addition to those listed in the items of the preceding paragraph (excluding item 2(c))"]
def «第一条の八第二項の添付義務» (w : «第一条の八の事実») («申請者» : Ref «民法».«人») :
    Option (Duty «民法».«人» «国家行政組織法».«行政機関») :=
  if «第一条の八第二項の免許を受けようとする» w «申請者» then
    some { obligor := .person «申請者», owedTo := .organ «内閣法».«内閣総理大臣», deadline := .continuing }
  else none

/-- 第二項の義務を満たす: 義務が生じていれば、提出した免許申請書に、前項各号の書面（同項第二号ハを除く。）及び
第二項各号の書面を添付した。 -/
@[provision "1_8/2"]
def «第一条の八第二項の添付義務を満たす» (w : «第一条の八の事実») («申請者» : Ref «民法».«人») : Prop :=
  ∀ _d ∈ («第一条の八第二項の添付義務» w «申請者»).toList,
    w.«第一条の八_金融庁長官を経由して内閣総理大臣に提出した» «申請者» = true ∧
    «第一条の八第一項の書面を添付した» w «申請者» ∧
    ∀ s ∈ «第一条の八第二項の添付書面» w «申請者», s ∈ w.«第一条の八_免許申請書に添付した書面» «申請者»

instance (w : «第一条の八の事実») (p : Ref «民法».«人») : Decidable («第一条の八第二項の添付義務を満たす» w p) := by
  unfold «第一条の八第二項の添付義務を満たす»; infer_instance

/-! ## 第三項 配慮事項 -/

/-- 第三項第一号: 「申請者」とは、銀行業の免許を申請した者をいう（その申請について法第四条第二項の審査義務が
生ずる者）。 -/
@[provision "1_8/3/1", term "銀行業の免許を申請した者（以下この項において「申請者」という"
    en "a person who has applied for a banking licence (the \"applicant\")"]
def «第一条の八第三項の申請者» (w : «第一条の八の事実») («申請者» : Ref «民法».«人»)
    («申請» : Ref «銀行業の免許の申請») : Prop :=
  («第四条第二項の審査義務» w.«to銀行業の免許の事実» «申請者» «申請»).isSome

instance (w : «第一条の八の事実») (p : Ref «民法».«人») (a : Ref «銀行業の免許の申請») :
    Decidable («第一条の八第三項の申請者» w p a) := by
  unfold «第一条の八第三項の申請者»; infer_instance

/-- 第三項第一号前段: 申請者の資本金の額が令第三条に規定する額（二十億円）以上である。 -/
@[provision "1_8/3/1", term "資本金の額が令第三条に規定する額以上"
    en "the amount of stated capital is not less than the amount prescribed in Article 3 of the Order"]
def «第一条の八第三項第一号_資本金の額が令第三条に規定する額以上» (w : «第一条の八の事実»)
    («申請者» : Ref «民法».«人») : Prop :=
  w.«第一条の八_申請者の資本金の額» «申請者» ≥ «銀行法施行令».«第三条_最低資本金の額»

instance (w : «第一条の八の事実») (p : Ref «民法».«人») :
    Decidable («第一条の八第三項第一号_資本金の額が令第三条に規定する額以上» w p) := by
  unfold «第一条の八第三項第一号_資本金の額が令第三条に規定する額以上»; infer_instance

/-- 第三項第一号後段: 資本金の額が、申請者の営もうとする銀行の業務を健全かつ効率的に遂行するに足りる額で
ある（判断を要する事項）。 -/
@[provision "1_8/3/1", term "その営もうとする銀行の業務を健全かつ効率的に遂行するに足りる額"
    en "an amount sufficient to conduct the banking business it intends to conduct soundly and efficiently" status "open"]
def «第一条の八第三項第一号_業務を遂行するに足りる額» (w : «第一条の八の事実») («申請者» : Ref «民法».«人») :
    Prop :=
  w.«第一条の八_資本金の額が銀行の業務を健全かつ効率的に遂行するに足りる額である» «申請者» = true

instance (w : «第一条の八の事実») (p : Ref «民法».«人») :
    Decidable («第一条の八第三項第一号_業務を遂行するに足りる額» w p) := by
  unfold «第一条の八第三項第一号_業務を遂行するに足りる額»; infer_instance

/-- 第三項第一号: 申請者の資本金の額が令第三条に規定する額以上であり、かつ、その営もうとする銀行の業務を健全
かつ効率的に遂行するに足りる額であること。 -/
@[provision "1_8/3/1", term "銀行業の免許を申請した者（以下この項において「申請者」という。）の資本金の額が令第三条に規定する額以上であり、かつ、その営もうとする銀行の業務を健全かつ効率的に遂行するに足りる額であること"
    en "the stated capital of the applicant is not less than the amount prescribed in Article 3 of the Order and is sufficient to conduct the banking business it intends to conduct soundly and efficiently"]
def «第一条の八第三項第一号の事項» (w : «第一条の八の事実») («申請者» : Ref «民法».«人») : Prop :=
  «第一条の八第三項第一号_資本金の額が令第三条に規定する額以上» w «申請者» ∧
  «第一条の八第三項第一号_業務を遂行するに足りる額» w «申請者»

instance (w : «第一条の八の事実») (p : Ref «民法».«人») : Decidable («第一条の八第三項第一号の事項» w p) := by
  unfold «第一条の八第三項第一号の事項»; infer_instance

/-- 第三項第二号: 事業開始後三事業年度を経過する日までの間に申請者の一の事業年度における当期利益が見込まれる
こと（判断を要する事項）。 -/
@[provision "1_8/3/2", term "事業開始後三事業年度を経過する日までの間に申請者の一の事業年度における当期利益が見込まれること"
    en "net income for one business year of the applicant is expected by the day on which three business years have elapsed after commencing business" status "open"]
def «第一条の八第三項第二号の事項» (w : «第一条の八の事実») («申請者» : Ref «民法».«人») : Prop :=
  w.«第一条の八_三事業年度を経過する日までに一の事業年度における当期利益が見込まれる» «申請者» = true

instance (w : «第一条の八の事実») (p : Ref «民法».«人») : Decidable («第一条の八第三項第二号の事項» w p) := by
  unfold «第一条の八第三項第二号の事項»; infer_instance

/-- 第三項第三号: 申請者並びに申請者及びその子会社等（法第十四条の二第二号）の自己資本の充実の状況が事業開始
後三事業年度を経過するまでに適当となることが見込まれること（判断を要する事項）。子会社等を有しない場合は
申請者についてのみ判断する。 -/
@[provision "1_8/3/3", term "申請者並びに申請者及びその子会社等の自己資本の充実の状況が事業開始後三事業年度を経過するまでに適当となることが見込まれること"
    en "the adequacy of equity capital of the applicant and of the applicant together with its subsidiaries, etc. is expected to become appropriate within three business years after commencing business" status "open"]
def «第一条の八第三項第三号の事項» (w : «第一条の八の事実») («申請者» : Ref «民法».«人») : Prop :=
  w.«第一条の八_申請者の自己資本の充実の状況が三事業年度を経過するまでに適当となる見込み» «申請者» = true ∧
  ((∃ c ∈ «第一条の八_子会社等の一覧» w «申請者», «第一条の八_法第十四条の二第二号の子会社等» w «申請者» c) →
    w.«第一条の八_申請者及び子会社等の自己資本の充実の状況が三事業年度を経過するまでに適当となる見込み»
      «申請者» = true)

instance (w : «第一条の八の事実») (p : Ref «民法».«人») : Decidable («第一条の八第三項第三号の事項» w p) := by
  unfold «第一条の八第三項第三号の事項»; infer_instance

/-- 第三項第四号: 人的構成、経営管理に係る体制等に照らし、申請者が銀行の業務を的確、公正かつ効率的に遂行する
ことができ、かつ、十分な社会的な信用を有する者であること（判断を要する事項）。 -/
@[provision "1_8/3/4", term "銀行の業務に関する十分な知識及び経験を有する取締役、執行役、会計参与、監査役若しくは会計監査人又は従業員の確保の状況、銀行の経営管理に係る体制等に照らし、申請者が銀行の業務を的確、公正かつ効率的に遂行することができ、かつ、十分な社会的な信用を有する者であること"
    en "in light of the status of securing qualified officers and employees and the management control system, the applicant is able to conduct banking business properly, fairly and efficiently and has sufficient social credibility" status "open"]
def «第一条の八第三項第四号の事項» (w : «第一条の八の事実») («申請者» : Ref «民法».«人») : Prop :=
  w.«第一条の八_申請者が業務を的確公正かつ効率的に遂行でき十分な社会的信用を有する» «申請者» = true

instance (w : «第一条の八の事実») (p : Ref «民法».«人») : Decidable («第一条の八第三項第四号の事項» w p) := by
  unfold «第一条の八第三項第四号の事項»; infer_instance

/-- 第三項第五号: 銀行の業務の内容及び方法が預金者等の保護その他の信用秩序の維持の観点から適当であること
（判断を要する事項）。 -/
@[provision "1_8/3/5", term "銀行の業務の内容及び方法が預金者等の保護その他の信用秩序の維持の観点から適当であること"
    en "the content and method of the banking business are appropriate from the viewpoint of protecting depositors, etc. and otherwise maintaining credit order" status "open"]
def «第一条の八第三項第五号の事項» (w : «第一条の八の事実») («申請者» : Ref «民法».«人») : Prop :=
  w.«第一条の八_業務の内容及び方法が信用秩序の維持の観点から適当である» «申請者» = true

instance (w : «第一条の八の事実») (p : Ref «民法».«人») : Decidable («第一条の八第三項第五号の事項» w p) := by
  unfold «第一条の八第三項第五号の事項»; infer_instance

/-- 第三項各号: 次に掲げる事項（配慮すべき事項のすべて）が認められる。 -/
@[provision "1_8/3", term "次に掲げる事項" en "the following matters"]
def «第一条の八第三項各号の事項が認められる» (w : «第一条の八の事実») («申請者» : Ref «民法».«人») : Prop :=
  «第一条の八第三項第一号の事項» w «申請者» ∧ «第一条の八第三項第二号の事項» w «申請者» ∧
  «第一条の八第三項第三号の事項» w «申請者» ∧ «第一条の八第三項第四号の事項» w «申請者» ∧
  «第一条の八第三項第五号の事項» w «申請者»

instance (w : «第一条の八の事実») (p : Ref «民法».«人») :
    Decidable («第一条の八第三項各号の事項が認められる» w p) := by
  unfold «第一条の八第三項各号の事項が認められる»; infer_instance

/-- 第三項: 内閣総理大臣は、前二項の規定による免許の申請に係る法第四条第二項の規定による審査をするときは、
各号に掲げる事項に配慮するものとする。期限の定めはない。義務を負うのは法第五十九条により法第四条第一項の免許の
権限を行う行政機関であり、審査と同じく申請者に対して負う。 -/
@[provision "1_8/3", term "内閣総理大臣は、前二項の規定による免許の申請に係る法第四条第二項の規定による審査をするときは、次に掲げる事項に配慮するものとする"
    actor "内閣総理大臣"
    en "when conducting the examination under Article 4(2) of the Act of a licence application under the preceding two paragraphs, the Prime Minister is to give consideration to the following matters"]
def «第一条の八第三項の配慮義務» (w : «第一条の八の事実») («申請者» : Ref «民法».«人»)
    («申請» : Ref «銀行業の免許の申請») : Option (Duty «民法».«人» «国家行政組織法».«行政機関») :=
  if «第一条の八第一項の免許を受けようとする» w «申請者» ∧ «第一条の八第三項の申請者» w «申請者» «申請» then
    some { obligor := .organ («権限を行う行政機関» w.«to権限の委任の事実» «第四条第一項の免許の権限» «申請者»)
           owedTo := .person «申請者», deadline := .continuing }
  else none

/-- 第三項の義務を満たす: 義務が生じていれば、内閣総理大臣が各号の事項に配慮した（判断を要する事項）。 -/
@[provision "1_8/3"]
def «第一条の八第三項の配慮義務を満たす» (w : «第一条の八の事実») («申請者» : Ref «民法».«人»)
    («申請» : Ref «銀行業の免許の申請») : Prop :=
  ∀ _d ∈ («第一条の八第三項の配慮義務» w «申請者» «申請»).toList,
    w.«内閣総理大臣が第一条の八第三項各号の事項に配慮した» «申請» = true

instance (w : «第一条の八の事実») (p : Ref «民法».«人») (a : Ref «銀行業の免許の申請») :
    Decidable («第一条の八第三項の配慮義務を満たす» w p a) := by
  unfold «第一条の八第三項の配慮義務を満たす»; infer_instance

end «銀行法施行規則»
