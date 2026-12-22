import Horei
import Law.L129AC0000000089.Persons
import Law.L323AC0000000120.Organs
import Law.L356AC0000000059.Art2
import Law.L356AC0000000059.Art16_2
import Law.L356AC0000000059.Art52_17
import Law.L356AC0000000059.Art52_22
import Law.L356AC0000000059.Art52_24
import Law.L356AC0000000059.Art52_25
import Law.L357CO0000000040.Art16_2
import Law.L417AC0000000086.Company

/-! # 銀行法施行規則 第三十四条の十（銀行を子会社とする持株会社になろうとする場合の認可の申請等）

銀行を子会社とする持株会社になろうとする会社（第一項）又はその設立をしようとする者（第二項）が
法第五十二条の十七第一項の認可を受けようとするときの認可申請書と添付書面、内閣総理大臣の審査に
おける配慮事項（第三項）、法第五十二条の十七第一項第一号の「内閣府令で定める事由」（第四項）、
令第十六条の二第一号の「内閣府令で定める事由」への準用（第五項）及び議決権の数え方への法第二条
第十一項の準用（第六項）を符号化する。

読み方（関係による符号化。`Horei.Relation`）:

* 会社、設立をしようとする者、設立会社、子会社等、国内の会社は人（`Ref «民法».«人»`）、申請は実体
  （`«第三十四条の十の認可の申請»`）、申請に係る取引等は法第五十二条の十七の実体（`«持株会社となる取引等»`）である。
  旧符号化の `«第三十四条の十の認可の申請»` の記録（法第五十二条の十七の事実の写し、関係者、番号で指す書面の一覧
  などを一の値に持つもの）はなくなつた。
* 状況 `w`（`«第三十四条の十の事実»`）は、法第五十二条の十七と同じく取引等（設立を含む。）の後の世界であり、認可を
  受けて取引等をした後の世界として読む（当該会社・設立会社は認可を受けており、法第五十二条の二十五の銀行持株会社の
  子会社等はこの状況で判断する。旧符号化は当該会社に認可を与えた関係者を組み立てていた。）。法第五十二条の二十四
  （国内の会社・基準議決権数。法第五十二条の十七の事実を含む。）、法第五十二条の二十二（子会社等）、法第五十二条の
  二十五（子会社等）及び会社法の会社の事実（機関設計）を拡張する。第一項の規定は、法第五十二条の十七と同じく
  取引等の前の世界 `«取引等の前»`（第二条の `«持株会社の事実»`）も受け取る。同じ `Ref` は両方の世界で同じ者である。
* 申請をしようとする者と申請の間の関係、申請に係る取引等、設立会社（第二項）、提出、添付した各書面、審査、配慮と
  第三項各号の判断は申請の事実とする。当該会社に関する書面（第二号）は書面の種類ごとの申請の事実（添付したか、
  ない書面か、類する書面を添付したか）、子会社等に関する書面（第三号）と国内の会社に関する書面（第五号）は申請と
  その会社の間の事実とする。株主総会等の決議を要するか、創立総会の決議を要するか、設立会社が株式移転、合併又は
  会社分割により設立されるかは取引等の事実とする（旧符号化は文にない「その他の設立」を含む設立の方法の類型として
  いた。）。
* 書面の種類（列挙型の構成子）は第一項各号の書面の文言を、第二項にだけある書面は第二項各号の文言を項とする。
  文言が書面の種類と同じ号は、号の定義を置かず、柱書の定義（第一項第二号の書面等）が直接その書面を問う。
* 「認可を受けようとするとき」は、申請をしようとする者がその申請をしようとし、法第五十二条の十七第一項の認可を
  受ける義務（会社の義務・設立をしようとする者の義務）がその申請に係る取引等について生ずることとする。
* 「子会社等」（第一項第三号）は、法第五十二条の二十二第一項本文の `«銀行持株会社の子会社等»` 又は法第五十二条の
  二十五の `«第五十二条の二十五の子会社等»` のいずれかに当たる者とし、両条の一覧から探す。
* 第一項第五号・第二項第五号の「国内の会社」は法第五十二条の二十四第一項の `«第五十二条の二十四の国内の会社»`、
  基準議決権数を超えるかは同項の `«第五十二条の二十四_合算してその基準議決権数を超える»` による（議決権は第六項に
  より法第二条第十一項で数える。同条第九項による数え方と同じ。）。国内の会社は状況の人（`«この状況の人»`）のうちに
  求める。第一項第五号は取引等の前には超えておらず後に超える会社とし、第二項第五号は設立会社が設立前に存在しない
  ので、設立後に超える会社とする。
* 「連結自己資本比率」（第一項第四号括弧書）は書面の記載の範囲と審査の対象を示すだけでこの条の結論を左右しない
  ので定義しない。
* 認可申請書の提出先は内閣総理大臣（金融庁長官を経由）であり、内閣総理大臣の認可の権限は法第五十九条により委任
  されるので、提出義務は申請者が法第五十二条の十七第一項の認可の権限を行う行政機関（`«権限を行う行政機関»`）に
  対して負う（法第五十二条の十七第一項の認可を受ける義務と同じ相手方）。第三項の配慮は同じ権限を行う行政機関が
  申請者に対して負う。いずれも期限の定めがないので `.continuing` とする（旧符号化は `Option Deadline` を返していた。）。
  第三項各号の事項は判断を要する事項であり `status "open"` の入力とする。
* 第四項の事由は取引等の事実（「次に掲げる事由」であるかの事実と、そのときだけ読む事由の類型
  `«第三十四条の十_議決権の取得の事由»`。旧符号化は `Option` の `none` を「いずれにも当たらない」に使い、さらに前は文にない「各号以外の事由」の構成子を置いていた。）とし、第四号・第五号の限定はその事由の類型が伴う。第三号の「有価証券関連業を営む金融商品取引業者」は、議決権を取得する者について法第十六条の二の
  `«金融商品取引業者»`・`«有価証券関連業を営む»`（金融商品取引法の用語のプレースホルダー）で判断する（旧符号化は
  事由の類型が伴う入力としていた。）。第四項の定義は法第五十二条の十七第一項第一号括弧書の委任事項を定める
  （`defines`）。旧符号化は委任事項の入力を本項の判断で置き換えた法第五十二条の十七の事実とその適用の定義を
  置いていたが、文にない組立てなので除いた（`defines` が同号の委任事項と結ぶ。）。
* 第五項は同じ事由を令第十六条の二第一号括弧書（議決権を取得する者は同条の事実による。）について準用する
  （`«第三十四条の十第五項の準用»`。`defines` で同号の委任事項と結ぶ。）。第六項の準用も一の実体とする。
-/

-- lint: allow reference 34_10/3 第三項は内閣総理大臣が本条の申請について法第五十二条の十八第一項の審査をするときの配慮事項を定める。審査をすることは本条の申請の事実として問い、同項の基準の判断そのものは用いない。
-- lint: allow party 34_10/1/2 「外国の会社であることその他の理由により」は書面がない理由の例示にとどまり、理由を問わず、ない書面（入力）に類する書面の添付で足りる。外国の会社であるかは結論を左右しない。
-- lint: allow party 34_10/2/2 第一項第二号と同じ理由による。設立会社が会社であることは、提出義務を生じさせる法第五十二条の十七の «銀行を子会社とする持株会社である»（持株会社であること）で判断している。
-- lint: allow party 34_10/1/4 「法第五十二条の二十五に規定する銀行持株会社が…判断するための基準」は添付書面に記載する連結自己資本比率の定義（算式の出所）を述べる語であり、本号はある者が銀行持株会社であるかを判断しない。申請者が銀行を子会社とする持株会社になろうとする会社であることは «第三十四条の十第一項の認可申請書の提出義務» が法第五十二条の十七の定義で判断している。
-- lint: allow party 34_10/4/5 「当該銀行が株式の転換を行つたこと」は議決権の割合の増加の事由の内容であり、本号はある者が銀行であるかを判断しない。その銀行は法第五十二条の十七第一項の取引等に係る銀行として事実で特定されており、事由は取引等についての事実として問う。«第三十七条_事項に係る銀行»・«第十九条の四の銀行» 等は本条とは無関係な定義である。
-- lint: allow party 34_10/4/6 第四項第五号と同じ理由による。
-- lint: allow party 34_10/4/7 第四項第五号と同じ理由による。
-- lint: allow party 34_10/4/8 第四項第五号と同じ理由による。
-- lint: allow subject 34_10/1 「銀行を子会社とする持株会社になろうとする会社」が認可を受けようとすることは本項の «第三十四条の十第一項の認可を受けようとする»（法第五十二条の十七第一項の «第五十二条の十七第一項_会社の認可を受ける義務» による）で判断している。第三十四条の十一の «第三十四条の十一_会社が認可を受けようとする» はこの定義を呼ぶ予備審査についての定義で、本条が引くものではない。

open Horei «銀行法»

namespace «銀行法施行規則»

instrument "357M50000040010" "357M50000040010_20260930_508M60000002086" "府省令" "銀行法施行規則"

/-! ## 申請に関する事実 -/

/-- 第一項第二号・第二項第二号: 当該会社（設立会社）に関する書面の種類。 -/
@[provision "34_10/1/2", term "次に掲げる書面" en "the following documents (concerning the company)"]
inductive «第三十四条の十の会社に関する書面» where
  /-- 第一項第二号イ・第二項第二号イ: 定款。 -/
  | «定款»
  /-- 第一項第二号ロ: 会社の登記事項証明書。 -/
  | «会社の登記事項証明書»
  /-- 第一項第二号ハ・第二項第二号ロ: 取締役及び監査役の履歴書。 -/
  | «取締役及び監査役の履歴書»
  /-- 第一項第二号ハ・第二項第二号ロ: 監査等委員会設置会社にあつては、取締役の履歴書。 -/
  | «取締役の履歴書»
  /-- 第一項第二号ハ・第二項第二号ロ: 指名委員会等設置会社にあつては、取締役及び執行役の履歴書。 -/
  | «取締役及び執行役の履歴書»
  /-- 第一項第二号ニ・第二項第二号ハ: 会計参与の履歴書。 -/
  | «会計参与の履歴書»
  /-- 第一項第二号ホ・第二項第二号ニ: 会計監査人の履歴書。 -/
  | «会計監査人の履歴書»
  /-- 第一項第二号ヘ: 株主の氏名、住所又は居所、国籍及び職業（株主が法人その他の団体である場合には、
  その名称、主たる事務所の所在地及び営んでいる事業の内容）並びにその保有する議決権の数を記載した書面。 -/
  | «株主の氏名等及び保有する議決権の数を記載した書面»
  /-- 第二項第二号ホ: 株主となる者の氏名、住所又は居所、国籍及び職業（株主が法人その他の団体である
  場合には、その名称、主たる事務所の所在地及び営んでいる事業の内容）並びにその保有する議決権の数を
  記載した書面。 -/
  | «株主となる者の氏名等及び保有する議決権の数を記載した書面»
  /-- 第一項第二号ト: 当該認可に係る取引又は行為に関する株主総会の議事録又は取締役会の議事録。 -/
  | «取引又は行為に関する株主総会又は取締役会の議事録»
  /-- 第二項第二号ヘ: 当該設立に関する創立総会の議事録。 -/
  | «設立に関する創立総会の議事録»
  /-- 第二項第二号ヘ括弧書: 株式移転、合併又は会社分割による設立に関する株主総会の議事録その他必要な
  手続があつたことを証する書面。 -/
  | «株式移転等による設立に関する株主総会の議事録等»
  /-- 第一項第二号チ・第二項第二号ト: 事務所の位置を記載した書面。 -/
  | «事務所の位置を記載した書面»
  /-- 第一項第二号リ・第二項第二号チ: 業務の内容を記載した書面。 -/
  | «業務の内容を記載した書面»
  /-- 第一項第二号ヌ: 最終の貸借対照表、損益計算書、株主資本等変動計算書その他当該会社の最近における
  業務、財産及び損益の状況を知ることができる書面。 -/
  | «最終の貸借対照表等»
  /-- 第二項第二号リ: 資本金の額その他の当該設立後における財産の状況を知ることができる書面。 -/
  | «資本金の額その他の設立後における財産の状況を知ることができる書面»
  /-- 第一項第二号ル・第二項第二号ヌ: 当該会社が行う子会社（子会社となる会社を含む。）の経営管理に
  係る体制を記載した書面。 -/
  | «子会社の経営管理に係る体制を記載した書面»
  /-- 第一項第二号ヲ・第二項第二号ル: 銀行の業務に関する知識及び経験を有する従業員の確保の状況を
  記載した書面。 -/
  | «従業員の確保の状況を記載した書面»
  deriving Repr, DecidableEq
attribute [provision "34_10/1/2/1", term "定款" en "articles of incorporation"] «銀行法施行規則».«第三十四条の十の会社に関する書面».«定款»
attribute [provision "34_10/1/2/2", term "会社の登記事項証明書" en "certificate of the company's registered matters"] «銀行法施行規則».«第三十四条の十の会社に関する書面».«会社の登記事項証明書»
attribute [provision "34_10/1/2/3", term "取締役及び監査役" en "(résumés of) directors and company auditors"] «銀行法施行規則».«第三十四条の十の会社に関する書面».«取締役及び監査役の履歴書»
attribute [provision "34_10/1/2/3", term "監査等委員会設置会社にあつては取締役" en "for a company with an audit and supervisory committee, (résumés of) directors"] «銀行法施行規則».«第三十四条の十の会社に関する書面».«取締役の履歴書»
attribute [provision "34_10/1/2/3", term "指名委員会等設置会社にあつては取締役及び執行役" en "for a company with a nominating committee, etc., (résumés of) directors and executive officers"] «銀行法施行規則».«第三十四条の十の会社に関する書面».«取締役及び執行役の履歴書»
attribute [provision "34_10/1/2/4", term "会計参与の履歴書" en "résumé of the accounting advisor"] «銀行法施行規則».«第三十四条の十の会社に関する書面».«会計参与の履歴書»
attribute [provision "34_10/1/2/5", term "会計監査人の履歴書" en "résumé of the financial auditor"] «銀行法施行規則».«第三十四条の十の会社に関する書面».«会計監査人の履歴書»
attribute [provision "34_10/1/2/6", term "株主の氏名、住所又は居所、国籍及び職業（株主が法人その他の団体である場合には、その名称、主たる事務所の所在地及び営んでいる事業の内容）並びにその保有する議決権の数を記載した書面" en "a document stating the names, addresses or residences, nationalities and occupations of the shareholders (for a corporation or other organization, its name, the location of its principal office and its business) and the number of voting rights they hold"] «銀行法施行規則».«第三十四条の十の会社に関する書面».«株主の氏名等及び保有する議決権の数を記載した書面»
attribute [provision "34_10/2/2/5", term "株主となる者の氏名、住所又は居所、国籍及び職業（株主が法人その他の団体である場合には、その名称、主たる事務所の所在地及び営んでいる事業の内容）並びにその保有する議決権の数を記載した書面" en "a document stating the names, addresses or residences, nationalities and occupations of the persons who will be shareholders (for a corporation or other organization, its name, the location of its principal office and its business) and the number of voting rights they will hold"] «銀行法施行規則».«第三十四条の十の会社に関する書面».«株主となる者の氏名等及び保有する議決権の数を記載した書面»
attribute [provision "34_10/1/2/7", term "これに関する株主総会の議事録又は取締役会の議事録" en "minutes of the shareholders meeting or of the board of directors concerning it"] «銀行法施行規則».«第三十四条の十の会社に関する書面».«取引又は行為に関する株主総会又は取締役会の議事録»
attribute [provision "34_10/2/2/6", term "これに関する創立総会の議事録" en "minutes of the organizational meeting concerning it"] «銀行法施行規則».«第三十四条の十の会社に関する書面».«設立に関する創立総会の議事録»
attribute [provision "34_10/2/2/6", term "これに関する株主総会の議事録その他必要な手続があつたことを証する書面" en "minutes of the shareholders meeting concerning it and other documents proving that the necessary procedures have been taken"] «銀行法施行規則».«第三十四条の十の会社に関する書面».«株式移転等による設立に関する株主総会の議事録等»
attribute [provision "34_10/1/2/8", term "事務所の位置を記載した書面" en "a document stating the location of the offices"] «銀行法施行規則».«第三十四条の十の会社に関する書面».«事務所の位置を記載した書面»
attribute [provision "34_10/1/2/9", term "業務の内容を記載した書面" en "a document stating the content of the business"] «銀行法施行規則».«第三十四条の十の会社に関する書面».«業務の内容を記載した書面»
attribute [provision "34_10/1/2/10", term "最終の貸借対照表、損益計算書、株主資本等変動計算書その他当該会社の最近における業務、財産及び損益の状況を知ることができる書面" en "the latest balance sheet, profit and loss statement, statement of changes in shareholders' equity and other documents showing the company's recent business, assets and profit and loss"] «銀行法施行規則».«第三十四条の十の会社に関する書面».«最終の貸借対照表等»
attribute [provision "34_10/2/2/9", term "資本金の額その他の当該設立後における財産の状況を知ることができる書面" en "a document showing the amount of stated capital and the other aspects of the financial position after the incorporation"] «銀行法施行規則».«第三十四条の十の会社に関する書面».«資本金の額その他の設立後における財産の状況を知ることができる書面»
attribute [provision "34_10/1/2/11", term "当該会社が行う子会社（子会社となる会社を含む。以下この項において同じ。）の経営管理に係る体制を記載した書面" en "a document stating the system for the business management of its subsidiaries (including companies that will become subsidiaries)"] «銀行法施行規則».«第三十四条の十の会社に関する書面».«子会社の経営管理に係る体制を記載した書面»
attribute [provision "34_10/1/2/12", term "銀行の業務に関する知識及び経験を有する従業員の確保の状況を記載した書面" en "a document stating the status of securing employees with knowledge and experience of banking business"] «銀行法施行規則».«第三十四条の十の会社に関する書面».«従業員の確保の状況を記載した書面»

/-- 第一項・第二項: 認可申請書に添付する書面のうち、特定の会社に関するもの以外の書面の種類。 -/
@[provision "34_10/1"]
inductive «第三十四条の十の書面» where
  /-- 第一号: 理由書。 -/
  | «理由書»
  /-- 第四号: 当該認可後（設立後）三事業年度における当該会社（設立会社）及びその子会社等の収支及び
  連結自己資本比率の見込みを記載した書面。 -/
  | «三事業年度における収支及び連結自己資本比率の見込みを記載した書面»
  /-- 第六号: その他法第五十二条の十八第一項の規定による審査をするため参考となるべき事項を記載した
  書面。 -/
  | «審査の参考となるべき事項を記載した書面»
  deriving Repr, DecidableEq
attribute [provision "34_10/1/1", term "理由書" en "statement of reasons"] «銀行法施行規則».«第三十四条の十の書面».«理由書»
attribute [provision "34_10/2/4", term "収支及び連結自己資本比率の見込みを記載した書面" en "a document stating the projected income and expenditure and consolidated capital adequacy ratio"] «銀行法施行規則».«第三十四条の十の書面».«三事業年度における収支及び連結自己資本比率の見込みを記載した書面»
attribute [provision "34_10/1/6", term "参考となるべき事項を記載した書面" en "a document stating matters that serve as a reference"] «銀行法施行規則».«第三十四条の十の書面».«審査の参考となるべき事項を記載した書面»

/-- 第一項第三号・第二項第三号: 子会社等に関する書面の種類。 -/
@[provision "34_10/1/3", term "次に掲げる書面" en "the following documents (concerning a subsidiary company, etc.)"]
inductive «第三十四条の十の子会社等に関する書面» where
  /-- イ: 名称及び主たる営業所又は事務所の位置を記載した書面。 -/
  | «名称及び主たる営業所又は事務所の位置を記載した書面»
  /-- ロ: 役員（役員が法人であるときは、その職務を行うべき者を含む。）の役職名及び氏名又は名称を記載した
  書面。 -/
  | «役員の役職名及び氏名又は名称を記載した書面»
  /-- ハ: 業務の内容を記載した書面。 -/
  | «業務の内容を記載した書面»
  /-- ニ: 最終の貸借対照表、損益計算書及び株主資本等変動計算書（これらに類する書面を含む。）その他当該
  子会社等の最近における業務、財産及び損益の状況を知ることができる書面。 -/
  | «最終の貸借対照表等»
  deriving Repr, DecidableEq
attribute [provision "34_10/1/3/1", term "名称及び主たる営業所又は事務所の位置を記載した書面" en "a document stating the name and the location of the principal business office or office"] «銀行法施行規則».«第三十四条の十の子会社等に関する書面».«名称及び主たる営業所又は事務所の位置を記載した書面»
attribute [provision "34_10/1/3/2", term "役員（役員が法人であるときは、その職務を行うべき者を含む。）の役職名及び氏名又は名称を記載した書面" en "a document stating the titles and names of the officers (including, where an officer is a corporation, the person who is to perform its duties)"] «銀行法施行規則».«第三十四条の十の子会社等に関する書面».«役員の役職名及び氏名又は名称を記載した書面»
attribute [provision "34_10/1/3/3", term "業務の内容を記載した書面" en "a document stating the content of the business"] «銀行法施行規則».«第三十四条の十の子会社等に関する書面».«業務の内容を記載した書面»
attribute [provision "34_10/1/3/4", term "最終の貸借対照表、損益計算書及び株主資本等変動計算書（これらに類する書面を含む。）その他当該子会社等の最近における業務、財産及び損益の状況を知ることができる書面" en "the latest balance sheet, profit and loss statement and statement of changes in shareholders' equity (including similar documents) and other documents showing the recent business, assets and profit and loss of the subsidiary company, etc."] «銀行法施行規則».«第三十四条の十の子会社等に関する書面».«最終の貸借対照表等»

/-- 法第五十二条の十七第一項の認可の一の申請（認可申請書）。 -/
@[provision "34_10/1", entity, term "認可申請書" en "application for authorization"]
structure «第三十四条の十の認可の申請» where
  deriving Repr, DecidableEq

/-- 第三十四条の十の判断に必要な、取引等（設立を含む。）の後の世界と申請に関する事実。法第五十二条の二十四
（法第五十二条の十七の事実を含む。）、法第五十二条の二十二、法第五十二条の二十五の事実と会社法の会社の事実を
受け継ぐ。 -/
@[provision "34_10", situation]
structure «第三十四条の十の事実» extends «第五十二条の二十四の事実», «第五十二条の二十二の事実»,
    «第五十二条の二十五の銀行持株会社の事実», «会社法».«会社の事実» where
  /-- その者がその申請により法第五十二条の十七第一項の認可を受けようとするか。 -/
  «第三十四条の十_申請をしようとする» :
    («申請者» : Ref «民法».«人») → («申請» : Ref «第三十四条の十の認可の申請») → Bool
  /-- その申請に係る取引等（法第五十二条の十七第一項各号の取引若しくは行為又は設立）。 -/
  «第三十四条の十_申請に係る取引等» : Ref «第三十四条の十の認可の申請» → Ref «持株会社となる取引等»
  /-- 第二項: 当該認可を受けて設立される会社（設立の申請である場合に限つて問う。）。 -/
  «第三十四条の十_設立会社» : Ref «第三十四条の十の認可の申請» → Ref «民法».«人»
  /-- 第一項第二号ト: 当該認可に係る取引又は行為が株主総会又は取締役会の決議を要するものであるか。 -/
  «第三十四条の十_取引又は行為が株主総会又は取締役会の決議を要する» : Ref «持株会社となる取引等» → Bool
  /-- 第二項第二号ヘ: 当該設立が創立総会の決議を要するものであるか。 -/
  «第三十四条の十_設立が創立総会の決議を要する» : Ref «持株会社となる取引等» → Bool
  /-- 第二項第二号ヘ括弧書: 当該設立会社が株式移転、合併又は会社分割により設立されるか。 -/
  «第三十四条の十_設立会社が株式移転、合併又は会社分割により設立される» : Ref «持株会社となる取引等» → Bool
  /-- 認可申請書を金融庁長官を経由して内閣総理大臣に提出したか。 -/
  «第三十四条の十の認可申請書を金融庁長官を経由して内閣総理大臣に提出した» :
    Ref «第三十四条の十の認可の申請» → Bool
  /-- 認可申請書にその書面（理由書、収支等の見込みを記載した書面、審査の参考となるべき事項を記載した書面）を
  添付したか。 -/
  «第三十四条の十_書面を添付した» :
    («申請» : Ref «第三十四条の十の認可の申請») → («書面» : «第三十四条の十の書面») → Bool
  /-- 第一項第二号・第二項第二号: 認可申請書に当該会社（設立会社）に関するその書面を添付したか。 -/
  «第三十四条の十_会社に関する書面を添付した» :
    («申請» : Ref «第三十四条の十の認可の申請») → («書面» : «第三十四条の十の会社に関する書面») → Bool
  /-- 第一項第二号・第二項第二号括弧書: 当該会社（設立会社）が外国の会社であることその他の理由によりその書面が
  ないか。 -/
  «第三十四条の十_当該会社についてない書面» :
    («申請» : Ref «第三十四条の十の認可の申請») → («書面» : «第三十四条の十の会社に関する書面») → Bool
  /-- 第一項第二号・第二項第二号括弧書: その書面がない場合に、当該書面に類する書面を添付したか（ない場合に
  限つて問う。）。 -/
  «第三十四条の十_類する書面を添付した» :
    («申請» : Ref «第三十四条の十の認可の申請») → («書面» : «第三十四条の十の会社に関する書面») → Bool
  /-- 第一項第三号・第二項第三号: 認可申請書にその子会社等に関するその書面を添付したか。 -/
  «第三十四条の十_子会社等に関する書面を添付した» :
    («申請» : Ref «第三十四条の十の認可の申請») → («子会社等» : Ref «民法».«人») →
      («書面» : «第三十四条の十の子会社等に関する書面») → Bool
  /-- 第一項第五号・第二項第五号: 認可申請書にその国内の会社の名称及び業務の内容を記載した書面を添付したか。 -/
  «第三十四条の十_国内の会社の名称及び業務の内容を記載した書面を添付した» :
    («申請» : Ref «第三十四条の十の認可の申請») → («国内の会社» : Ref «民法».«人») → Bool
  /-- 第三項: 内閣総理大臣がこの申請に係る法第五十二条の十八第一項の規定による審査をするか。 -/
  «内閣総理大臣が第三十四条の十の申請について法第五十二条の十八第一項の審査をする» :
    Ref «第三十四条の十の認可の申請» → Bool
  /-- 第三項: 内閣総理大臣が各号に掲げる事項に配慮したか（判断を要する事項）。 -/
  «内閣総理大臣が第三十四条の十第三項各号の事項に配慮した» : Ref «第三十四条の十の認可の申請» → Bool
  /-- 第三項第一号: 申請者等及びその子会社等の収支が当該認可後又は設立後三事業年度において良好に推移する
  ことが見込まれるか（判断を要する事項）。 -/
  «第三十四条の十_申請者等及び子会社等の収支が三事業年度において良好に推移することが見込まれる» :
    Ref «第三十四条の十の認可の申請» → Bool
  /-- 第三項第二号: 申請者等及びその子会社等の連結自己資本比率が当該認可後又は設立後三事業年度において
  適正な水準となることが見込まれるか（判断を要する事項）。 -/
  «第三十四条の十_連結自己資本比率が三事業年度において適正な水準となることが見込まれる» :
    Ref «第三十四条の十の認可の申請» → Bool
  /-- 第三項第三号: 銀行の業務に関する十分な知識及び経験を有する役員又は従業員の確保の状況、子会社の
  経営管理に係る体制等に照らし、申請者等が、その子会社であり、又はその子会社となる銀行の経営管理を
  的確かつ公正に遂行することができ、かつ、十分な社会的信用を有する者であるか（判断を要する事項）。 -/
  «第三十四条の十_申請者等が銀行の経営管理を的確かつ公正に遂行でき十分な社会的信用を有する» :
    Ref «第三十四条の十の認可の申請» → Bool
attribute [provision "34_10/1", term "法第五十二条の十七第一項の認可を受けようとする" en "seeks the authorization under Article 52-17(1) of the Act"] «銀行法施行規則».«第三十四条の十の事実».«第三十四条の十_申請をしようとする»
attribute [provision "34_10/1/2/7", term "当該認可に係る法第五十二条の十七第一項各号に掲げる取引又は行為" en "the transaction or act listed in the items of Article 52-17(1) of the Act to which the authorization pertains"] «銀行法施行規則».«第三十四条の十の事実».«第三十四条の十_申請に係る取引等»
attribute [provision "34_10/2/2", term "当該認可を受けて設立される会社（以下この項において「設立会社」という" en "the company to be incorporated upon the authorization (the \"company to be incorporated\")"] «銀行法施行規則».«第三十四条の十の事実».«第三十四条の十_設立会社»
attribute [provision "34_10/1/2/7", term "当該認可に係る法第五十二条の十七第一項各号に掲げる取引又は行為が株主総会又は取締役会の決議を要するもの" en "the transaction or act listed in the items of Article 52-17(1) of the Act to which the authorization pertains requires a resolution of a shareholders meeting or the board of directors"] «銀行法施行規則».«第三十四条の十の事実».«第三十四条の十_取引又は行為が株主総会又は取締役会の決議を要する»
attribute [provision "34_10/2/2/6", term "当該設立が創立総会の決議を要するもの" en "the incorporation requires a resolution of an organizational meeting"] «銀行法施行規則».«第三十四条の十の事実».«第三十四条の十_設立が創立総会の決議を要する»
attribute [provision "34_10/2/2/6", term "当該設立会社が株式移転、合併又は会社分割により設立される" en "the company to be incorporated is incorporated through a share transfer, merger or company split"] «銀行法施行規則».«第三十四条の十の事実».«第三十四条の十_設立会社が株式移転、合併又は会社分割により設立される»
attribute [provision "34_10/1", term "金融庁長官を経由して内閣総理大臣に提出" en "submits to the Prime Minister via the Commissioner of the Financial Services Agency"] «銀行法施行規則».«第三十四条の十の事実».«第三十四条の十の認可申請書を金融庁長官を経由して内閣総理大臣に提出した»
attribute [provision "34_10/1", term "認可申請書に次に掲げる書面を添付" en "attaches the following documents to the application"] «銀行法施行規則».«第三十四条の十の事実».«第三十四条の十_書面を添付した»
attribute [provision "34_10/1/2", term "当該会社に関する次に掲げる書面" en "the following documents concerning the company (attached)"] «銀行法施行規則».«第三十四条の十の事実».«第三十四条の十_会社に関する書面を添付した»
attribute [provision "34_10/1/2", term "外国の会社であることその他の理由により次に掲げる書面の一部がない" en "some of the following documents are unavailable because the company is a foreign company or for another reason"] «銀行法施行規則».«第三十四条の十の事実».«第三十四条の十_当該会社についてない書面»
attribute [provision "34_10/1/2", term "当該書面に類する書面" en "a document similar to that document (attached)"] «銀行法施行規則».«第三十四条の十の事実».«第三十四条の十_類する書面を添付した»
attribute [provision "34_10/1/3", term "当該会社の子会社等（法第五十二条の二十二第一項本文に規定する子会社等又は法第五十二条の二十五に規定する子会社等のいずれかに該当するものをいう。以下この条において同じ。）に関する次に掲げる書面" en "the following documents concerning the subsidiary companies, etc. of the company (attached)"] «銀行法施行規則».«第三十四条の十の事実».«第三十四条の十_子会社等に関する書面を添付した»
attribute [provision "34_10/1/5", term "当該国内の会社の名称及び業務の内容を記載した書面" en "a document stating the name and business of the domestic company (attached)"] «銀行法施行規則».«第三十四条の十の事実».«第三十四条の十_国内の会社の名称及び業務の内容を記載した書面を添付した»
attribute [provision "34_10/3", term "法第五十二条の十八第一項の規定による審査をする" actor "内閣総理大臣" en "the Prime Minister conducts the examination under Article 52-18(1) of the Act"] «銀行法施行規則».«第三十四条の十の事実».«内閣総理大臣が第三十四条の十の申請について法第五十二条の十八第一項の審査をする»
attribute [provision "34_10/3", term "次に掲げる事項に配慮する" actor "内閣総理大臣" en "gives consideration to the following matters" status "open"] «銀行法施行規則».«第三十四条の十の事実».«内閣総理大臣が第三十四条の十第三項各号の事項に配慮した»
attribute [provision "34_10/3/1", term "当該認可の申請をした会社又は当該認可を受けて設立される会社（以下この項において「申請者等」という。）及びその子会社等の収支が当該認可後又は設立後三事業年度において良好に推移することが見込まれること" en "the income and expenditure of the company that applied for the authorization or the company to be incorporated upon it (the \"applicant, etc.\") and its subsidiary companies, etc. are expected to remain sound for three business years after the authorization or incorporation" status "open"] «銀行法施行規則».«第三十四条の十の事実».«第三十四条の十_申請者等及び子会社等の収支が三事業年度において良好に推移することが見込まれる»
attribute [provision "34_10/3/2", term "申請者等及びその子会社等の連結自己資本比率が当該認可後又は設立後三事業年度において適正な水準となることが見込まれること" en "the consolidated capital adequacy ratio of the applicant, etc. and its subsidiary companies, etc. is expected to be at an appropriate level for three business years after the authorization or incorporation" status "open"] «銀行法施行規則».«第三十四条の十の事実».«第三十四条の十_連結自己資本比率が三事業年度において適正な水準となることが見込まれる»
attribute [provision "34_10/3/3", term "銀行の業務に関する十分な知識及び経験を有する役員又は従業員の確保の状況、子会社の経営管理に係る体制等に照らし、申請者等が、その子会社であり、又はその子会社となる銀行の経営管理を的確かつ公正に遂行することができ、かつ、十分な社会的信用を有する者であること" en "in light of the status of securing officers or employees with sufficient knowledge and experience of banking business, the system for the business management of subsidiaries, etc., the applicant, etc. is able to manage the bank that is or will become its subsidiary properly and fairly and has sufficient social credibility" status "open"] «銀行法施行規則».«第三十四条の十の事実».«第三十四条の十_申請者等が銀行の経営管理を的確かつ公正に遂行でき十分な社会的信用を有する»

/-! ## 第一項・第二項 認可を受けようとする場合 -/

/-- 第一項: 銀行を子会社とする持株会社になろうとする会社が、法第五十二条の十七第一項の認可を受けようと
するとき（その申請をしようとし、申請に係る取引等について同項各号の取引若しくは行為により銀行を子会社とする
持株会社になろうとする会社の認可を受ける義務が生ずる場合）。 -/
@[provision "34_10/1", term "銀行を子会社とする持株会社になろうとする会社は、法第五十二条の十七第一項の認可を受けようとする"
    en "a company intending to become a holding company with a bank subsidiary seeks the authorization under Article 52-17(1) of the Act"]
def «第三十四条の十第一項の認可を受けようとする» («取引等の前» : «持株会社の事実») (w : «第三十四条の十の事実»)
    («会社» : Ref «民法».«人») («申請» : Ref «第三十四条の十の認可の申請») : Prop :=
  w.«第三十四条の十_申請をしようとする» «会社» «申請» = true ∧
  («第五十二条の十七第一項_会社の認可を受ける義務» «取引等の前» w.«to第五十二条の十七の事実» «会社»
    (w.«第三十四条の十_申請に係る取引等» «申請»)).isSome

instance («取引等の前» : «持株会社の事実») (w : «第三十四条の十の事実») (p : Ref «民法».«人»)
    (a : Ref «第三十四条の十の認可の申請») : Decidable («第三十四条の十第一項の認可を受けようとする» «取引等の前» w p a) := by
  unfold «第三十四条の十第一項の認可を受けようとする»; infer_instance

/-- 第二項: 銀行を子会社とする持株会社の設立をしようとする者が、法第五十二条の十七第一項の認可を受けよう
とするとき（その申請をしようとし、申請に係る設立について設立会社に係る設立をしようとする者の認可を受ける
義務が生ずる場合）。 -/
@[provision "34_10/2", term "銀行を子会社とする持株会社の設立をしようとする者は、法第五十二条の十七第一項の認可を受けようとする"
    en "a person intending to incorporate a holding company with a bank subsidiary seeks the authorization under Article 52-17(1) of the Act"]
def «第三十四条の十第二項の認可を受けようとする» (w : «第三十四条の十の事実»)
    («設立をしようとする者» : Ref «民法».«人») («申請» : Ref «第三十四条の十の認可の申請») : Prop :=
  w.«第三十四条の十_申請をしようとする» «設立をしようとする者» «申請» = true ∧
  («第五十二条の十七第一項_設立をしようとする者の認可を受ける義務» w.«to第五十二条の十七の事実»
    «設立をしようとする者» (w.«第三十四条の十_設立会社» «申請») (w.«第三十四条の十_申請に係る取引等» «申請»)).isSome

instance (w : «第三十四条の十の事実») (p : Ref «民法».«人») (a : Ref «第三十四条の十の認可の申請») :
    Decidable («第三十四条の十第二項の認可を受けようとする» w p a) := by
  unfold «第三十四条の十第二項の認可を受けようとする»; infer_instance

/-! ## 第六項 議決権の数え方 -/

/-- 第六項: 法第二条第十一項の規定は、第一項第五号及び第二項第五号に規定する議決権について準用する。 -/
@[provision "34_10/6", term "法第二条第十一項の規定は、第一項第五号及び第二項第五号に規定する議決権について準用する"
    en "Article 2(11) of the Act applies mutatis mutandis to the voting rights prescribed in paragraph 1, item 5 and paragraph 2, item 5", entity]
structure «第三十四条の十第六項の準用» where
  deriving Repr, DecidableEq

/-- 第六項: 第一項第五号及び第二項第五号に規定する議決権（法第二条第十一項により数える。）。「保有者たち」が
会社 c について合算して保有する議決権の数。 -/
@[provision "34_10/6", applies "356AC0000000059:2/11", term "第一項第五号及び第二項第五号に規定する議決権"
    en "the voting rights prescribed in paragraph 1, item 5 and paragraph 2, item 5"]
def «第三十四条の十の会社等が合算して保有する議決権の数» (w : «子会社の事実»)
    («保有者たち» : List (Ref «民法».«人»)) (c : Ref «民法».«人») : Nat :=
  «保有する議決権の数の合計» w «保有者たち» c

/-! ## 第一項第五号・第二項第五号の国内の会社と基準議決権数 -/

/-- 第一項第五号・第二項第五号: 状況 w における当該会社（設立会社）又はその子会社。 -/
@[provision "34_10/1/5", term "当該会社又はその子会社" en "the company or its subsidiaries"]
def «第三十四条の十_当該会社又はその子会社» (w : «子会社の事実») («当該会社» : Ref «民法».«人») :
    List (Ref «民法».«人») :=
  «当該会社» :: «子会社の一覧» w «当該会社»

/-- 第一項第五号・第二項第五号（法第五十二条の二十四第一項）: 状況 w において、当該会社（設立会社）又はその
子会社が会社 d の議決権を合算してその基準議決権数を超えて保有する（同項の定義を呼ぶ。議決権は第六項により
数える。）。 -/
@[provision "34_10/1/5", term "当該会社又はその子会社が国内の会社（法第五十二条の二十四第一項に規定する国内の会社をいう。以下この節において同じ。）の議決権を合算してその基準議決権数（同項に規定する基準議決権数をいう。以下この節及び第三十五条第三項において同じ。）を超えて保有する"
    en "the company or its subsidiaries together hold voting rights of a domestic company in excess of the base number of voting rights"]
def «第三十四条の十_基準議決権数を超えて保有する» (w : «子会社の事実») («当該会社» d : Ref «民法».«人») : Prop :=
  «第五十二条の二十四_合算してその基準議決権数を超える» w («第三十四条の十_当該会社又はその子会社» w «当該会社») d

instance (w : «子会社の事実») (c d : Ref «民法».«人») :
    Decidable («第三十四条の十_基準議決権数を超えて保有する» w c d) := by
  unfold «第三十四条の十_基準議決権数を超えて保有する»; infer_instance

/-- 第一項第五号: 当該会社が銀行を子会社とする持株会社になることにより、当該会社又はその子会社が国内の会社
（法第五十二条の二十四第一項の国内の会社）d の議決権を合算してその基準議決権数を超えて保有することとなる
（取引等の前には超えておらず、後に超える。）。 -/
@[provision "34_10/1/5", term "当該会社が銀行を子会社とする持株会社になることにより、当該会社又はその子会社が国内の会社（法第五十二条の二十四第一項に規定する国内の会社をいう。以下この節において同じ。）の議決権を合算してその基準議決権数（同項に規定する基準議決権数をいう。以下この節及び第三十五条第三項において同じ。）を超えて保有することとなる"
    en "by becoming a holding company with a bank subsidiary, the company or its subsidiaries come to hold voting rights of a domestic company in excess of the base number of voting rights"]
def «第三十四条の十_基準議決権数を超えて保有することとなる国内の会社» («取引等の前» : «持株会社の事実»)
    (w : «第三十四条の十の事実») («会社» «国内の会社» : Ref «民法».«人») : Prop :=
  «第五十二条の二十四の国内の会社» w.«to第五十二条の二十四の事実» «会社» «国内の会社» ∧
  ¬ «第三十四条の十_基準議決権数を超えて保有する» «取引等の前».«to子会社の事実» «会社» «国内の会社» ∧
  «第三十四条の十_基準議決権数を超えて保有する» w.«to子会社の事実» «会社» «国内の会社»

instance («取引等の前» : «持株会社の事実») (w : «第三十四条の十の事実») (c d : Ref «民法».«人») :
    Decidable («第三十四条の十_基準議決権数を超えて保有することとなる国内の会社» «取引等の前» w c d) := by
  unfold «第三十四条の十_基準議決権数を超えて保有することとなる国内の会社»; infer_instance

/-! ## 第一項第三号 子会社等 -/

/-- 第一項第三号: 「子会社等」とは、法第五十二条の二十二第一項本文に規定する子会社等又は法第五十二条の
二十五に規定する子会社等のいずれかに該当するものをいう（この条において同じ。）。その者 c が当該会社（設立会社）の
子会社等である。 -/
@[provision "34_10/1/3", term "子会社等（法第五十二条の二十二第一項本文に規定する子会社等又は法第五十二条の二十五に規定する子会社等のいずれかに該当するものをいう。以下この条において同じ"
    en "subsidiary companies, etc. (meaning those falling under either subsidiary companies, etc. prescribed in the main clause of Article 52-22(1) of the Act or those prescribed in Article 52-25 of the Act; the same applies in this Article)"]
def «第三十四条の十の子会社等» (w : «第三十四条の十の事実») («当該会社» c : Ref «民法».«人») : Prop :=
  c ≠ «当該会社» ∧
  («銀行持株会社の子会社等» w.«to第五十二条の二十二の事実» «当該会社» c ∨
    «第五十二条の二十五の子会社等» w.«to第五十二条の二十五の銀行持株会社の事実» «当該会社» c)

instance (w : «第三十四条の十の事実») (h c : Ref «民法».«人») : Decidable («第三十四条の十の子会社等» w h c) := by
  unfold «第三十四条の十の子会社等»; infer_instance

/-- 第一項第三号: 当該会社（設立会社）の子会社等の一覧（法第五十二条の二十二・第五十二条の二十五の子会社等の
一覧から探す。）。 -/
@[provision "34_10/1/3/4", term "当該子会社等" en "the subsidiary companies, etc. in question"]
def «第三十四条の十_子会社等の一覧» (w : «第三十四条の十の事実») («当該会社» : Ref «民法».«人») :
    List (Ref «民法».«人») :=
  ((«銀行持株会社の子会社等の一覧» w.«to第五十二条の二十二の事実» «当該会社») ++
      («第五十二条の二十五の子会社等の一覧» w.«to第五十二条の二十五の銀行持株会社の事実» «当該会社»)).eraseDups.filter
    (fun c => decide («第三十四条の十の子会社等» w «当該会社» c))

/-! ## 第一項・第二項 共通 -/

/-- 第一項第二号・第二項第二号括弧書: 当該会社（設立会社）に関するその種類の書面が添付されている（外国の
会社であることその他の理由によりその書面がない場合には、当該書面に類する書面が添付されている。）。 -/
@[provision "34_10/1/2", term "次に掲げる書面（当該会社が外国の会社であることその他の理由により次に掲げる書面の一部がない場合には、当該書面に類する書面）"
    en "the following documents (or, where some of them are unavailable because the company is a foreign company or for another reason, documents similar to them)"]
def «第三十四条の十_会社に関する書面が添付されている» (w : «第三十四条の十の事実»)
    («申請» : Ref «第三十四条の十の認可の申請») (k : «第三十四条の十の会社に関する書面») : Prop :=
  w.«第三十四条の十_会社に関する書面を添付した» «申請» k = true ∨
  (w.«第三十四条の十_当該会社についてない書面» «申請» k = true ∧
    w.«第三十四条の十_類する書面を添付した» «申請» k = true)

instance (w : «第三十四条の十の事実») (a : Ref «第三十四条の十の認可の申請»)
    (k : «第三十四条の十の会社に関する書面») : Decidable («第三十四条の十_会社に関する書面が添付されている» w a k) := by
  unfold «第三十四条の十_会社に関する書面が添付されている»; infer_instance

/-- 第一項第二号ハ・第二項第二号ロ: 履歴書を要する役員（取締役及び監査役。監査等委員会設置会社にあつては
取締役、指名委員会等設置会社にあつては取締役及び執行役）。当該会社（設立会社）の機関設計による。 -/
@[provision "34_10/1/2/3", term "取締役及び監査役（監査等委員会設置会社にあつては取締役、指名委員会等設置会社にあつては取締役及び執行役）"
    en "directors and company auditors (directors, for a company with an audit and supervisory committee; directors and executive officers, for a company with a nominating committee, etc.)"]
def «第三十四条の十_役員の履歴書» (w : «第三十四条の十の事実») («当該会社» : Ref «民法».«人») :
    «第三十四条の十の会社に関する書面» :=
  if «会社法».«監査等委員会設置会社» (w.«会社としての事実» «当該会社») then .«取締役の履歴書»
  else if «会社法».«指名委員会等設置会社» (w.«会社としての事実» «当該会社») then .«取締役及び執行役の履歴書»
  else .«取締役及び監査役の履歴書»

/-! ## 第一項 添付書面 -/

/-- 第一項第二号ハ: 取締役及び監査役（監査等委員会設置会社にあつては取締役、指名委員会等設置会社にあつては
取締役及び執行役）の履歴書。 -/
@[provision "34_10/1/2/3", term "取締役及び監査役（監査等委員会設置会社にあつては取締役、指名委員会等設置会社にあつては取締役及び執行役）の履歴書"
    en "résumés of the directors and company auditors (directors, for a company with an audit and supervisory committee; directors and executive officers, for a company with a nominating committee, etc.)"]
def «第三十四条の十第一項第二号ハの書面» (w : «第三十四条の十の事実») («当該会社» : Ref «民法».«人»)
    («申請» : Ref «第三十四条の十の認可の申請») : Prop :=
  «第三十四条の十_会社に関する書面が添付されている» w «申請» («第三十四条の十_役員の履歴書» w «当該会社»)

instance (w : «第三十四条の十の事実») (c : Ref «民法».«人») (a : Ref «第三十四条の十の認可の申請») :
    Decidable («第三十四条の十第一項第二号ハの書面» w c a) := by
  unfold «第三十四条の十第一項第二号ハの書面»; infer_instance

/-- 第一項第二号ニ: 会計参与設置会社にあつては、会計参与の履歴書。 -/
@[provision "34_10/1/2/4", term "会計参与設置会社にあつては、会計参与の履歴書"
    en "for a company with accounting advisors, the résumé of the accounting advisor"]
def «第三十四条の十第一項第二号ニの書面» (w : «第三十四条の十の事実») («当該会社» : Ref «民法».«人»)
    («申請» : Ref «第三十四条の十の認可の申請») : Prop :=
  «会社法».«会計参与設置会社» (w.«会社としての事実» «当該会社») →
    «第三十四条の十_会社に関する書面が添付されている» w «申請» .«会計参与の履歴書»

instance (w : «第三十四条の十の事実») (c : Ref «民法».«人») (a : Ref «第三十四条の十の認可の申請») :
    Decidable («第三十四条の十第一項第二号ニの書面» w c a) := by
  unfold «第三十四条の十第一項第二号ニの書面»; infer_instance

/-- 第一項第二号ト: 当該認可に係る法第五十二条の十七第一項各号に掲げる取引又は行為が株主総会又は取締役会の
決議を要するものである場合には、これに関する株主総会の議事録又は取締役会の議事録。 -/
@[provision "34_10/1/2/7", term "当該認可に係る法第五十二条の十七第一項各号に掲げる取引又は行為が株主総会又は取締役会の決議を要するものである場合には、これに関する株主総会の議事録又は取締役会の議事録"
    en "where the transaction or act listed in the items of Article 52-17(1) of the Act to which the authorization pertains requires a resolution of a shareholders meeting or the board of directors, the minutes of the shareholders meeting or of the board of directors concerning it"]
def «第三十四条の十第一項第二号トの書面» («取引等の前» : «持株会社の事実») (w : «第三十四条の十の事実»)
    («当該会社» : Ref «民法».«人») («申請» : Ref «第三十四条の十の認可の申請») : Prop :=
  («五十二条の十七第一項各号の取引又は行為» «取引等の前» w.«to第五十二条の十七の事実» «当該会社»
      (w.«第三十四条の十_申請に係る取引等» «申請») ∧
    w.«第三十四条の十_取引又は行為が株主総会又は取締役会の決議を要する»
      (w.«第三十四条の十_申請に係る取引等» «申請») = true) →
  «第三十四条の十_会社に関する書面が添付されている» w «申請» .«取引又は行為に関する株主総会又は取締役会の議事録»

instance («取引等の前» : «持株会社の事実») (w : «第三十四条の十の事実») (c : Ref «民法».«人»)
    (a : Ref «第三十四条の十の認可の申請») : Decidable («第三十四条の十第一項第二号トの書面» «取引等の前» w c a) := by
  unfold «第三十四条の十第一項第二号トの書面»; infer_instance

/-- 第一項第二号: 当該会社に関するイからヲまでの書面（ない書面は類する書面で足りる。）。イ、ロ、ホ、ヘ、チ、リ、
ヌ、ル及びヲは書面の種類の文言そのものなので、ここで直接問う。 -/
@[provision "34_10/1/2", term "当該会社に関する次に掲げる書面（当該会社が外国の会社であることその他の理由により次に掲げる書面の一部がない場合には、当該書面に類する書面）"
    en "the following documents concerning the company (or, where some of them are unavailable because the company is a foreign company or for another reason, documents similar to them)"]
def «第三十四条の十第一項第二号の書面» («取引等の前» : «持株会社の事実») (w : «第三十四条の十の事実»)
    («当該会社» : Ref «民法».«人») («申請» : Ref «第三十四条の十の認可の申請») : Prop :=
  «第三十四条の十_会社に関する書面が添付されている» w «申請» .«定款» ∧
  «第三十四条の十_会社に関する書面が添付されている» w «申請» .«会社の登記事項証明書» ∧
  «第三十四条の十第一項第二号ハの書面» w «当該会社» «申請» ∧ «第三十四条の十第一項第二号ニの書面» w «当該会社» «申請» ∧
  «第三十四条の十_会社に関する書面が添付されている» w «申請» .«会計監査人の履歴書» ∧
  «第三十四条の十_会社に関する書面が添付されている» w «申請» .«株主の氏名等及び保有する議決権の数を記載した書面» ∧
  «第三十四条の十第一項第二号トの書面» «取引等の前» w «当該会社» «申請» ∧
  «第三十四条の十_会社に関する書面が添付されている» w «申請» .«事務所の位置を記載した書面» ∧
  «第三十四条の十_会社に関する書面が添付されている» w «申請» .«業務の内容を記載した書面» ∧
  «第三十四条の十_会社に関する書面が添付されている» w «申請» .«最終の貸借対照表等» ∧
  «第三十四条の十_会社に関する書面が添付されている» w «申請» .«子会社の経営管理に係る体制を記載した書面» ∧
  «第三十四条の十_会社に関する書面が添付されている» w «申請» .«従業員の確保の状況を記載した書面»

instance («取引等の前» : «持株会社の事実») (w : «第三十四条の十の事実») (c : Ref «民法».«人»)
    (a : Ref «第三十四条の十の認可の申請») : Decidable («第三十四条の十第一項第二号の書面» «取引等の前» w c a) := by
  unfold «第三十四条の十第一項第二号の書面»; infer_instance

/-- 第一項第三号: 当該会社の子会社等のそれぞれに関するイからニまでの書面（各号の文言は書面の種類そのものなので、
ここで直接問う。）。 -/
@[provision "34_10/1/3", term "当該会社の子会社等（法第五十二条の二十二第一項本文に規定する子会社等又は法第五十二条の二十五に規定する子会社等のいずれかに該当するものをいう。以下この条において同じ。）に関する次に掲げる書面"
    en "the following documents concerning the subsidiary companies, etc. of the company"]
def «第三十四条の十第一項第三号の書面» (w : «第三十四条の十の事実») («当該会社» : Ref «民法».«人»)
    («申請» : Ref «第三十四条の十の認可の申請») : Prop :=
  ∀ c ∈ «第三十四条の十_子会社等の一覧» w «当該会社»,
    w.«第三十四条の十_子会社等に関する書面を添付した» «申請» c
      .«名称及び主たる営業所又は事務所の位置を記載した書面» = true ∧
    w.«第三十四条の十_子会社等に関する書面を添付した» «申請» c .«役員の役職名及び氏名又は名称を記載した書面» = true ∧
    w.«第三十四条の十_子会社等に関する書面を添付した» «申請» c .«業務の内容を記載した書面» = true ∧
    w.«第三十四条の十_子会社等に関する書面を添付した» «申請» c .«最終の貸借対照表等» = true

instance (w : «第三十四条の十の事実») (h : Ref «民法».«人») (a : Ref «第三十四条の十の認可の申請») :
    Decidable («第三十四条の十第一項第三号の書面» w h a) := by
  unfold «第三十四条の十第一項第三号の書面»; infer_instance

/-- 第一項第四号: 当該認可後三事業年度における当該会社及びその子会社等の収支及び連結自己資本比率の見込みを
記載した書面。 -/
@[provision "34_10/1/4", term "当該認可後三事業年度における当該会社及びその子会社等の収支及び連結自己資本比率（法第五十二条の二十五に規定する銀行持株会社が銀行持株会社及びその子会社等の保有する資産等に照らし当該銀行持株会社及びその子会社等の自己資本の充実の状況が適当であるかどうかを判断するための基準に係る算式により得られる比率（第三十四条の二十六第一項第四号チに規定する連結レバレッジ比率を除く。）をいう。第三十四条の十九の五第二項第二号及び第三十四条の十九の七第一項第三号ロを除き、以下この節及び第三十五条第三項第十九号において同じ。）の見込みを記載した書面"
    en "a document stating the projected income and expenditure and consolidated capital adequacy ratio of the company and its subsidiary companies, etc. for the three business years after the authorization"]
def «第三十四条の十第一項第四号の書面» (w : «第三十四条の十の事実») («申請» : Ref «第三十四条の十の認可の申請») :
    Prop :=
  w.«第三十四条の十_書面を添付した» «申請» .«三事業年度における収支及び連結自己資本比率の見込みを記載した書面» = true

instance (w : «第三十四条の十の事実») (a : Ref «第三十四条の十の認可の申請») :
    Decidable («第三十四条の十第一項第四号の書面» w a) := by
  unfold «第三十四条の十第一項第四号の書面»; infer_instance

/-- 第一項第五号: 当該会社が銀行を子会社とする持株会社になることにより、当該会社又はその子会社が国内の会社の
議決権を合算してその基準議決権数を超えて保有することとなる場合には、当該国内の会社（状況の人のうちに求める。）
の名称及び業務の内容を記載した書面。 -/
@[provision "34_10/1/5", term "当該会社が銀行を子会社とする持株会社になることにより、当該会社又はその子会社が国内の会社（法第五十二条の二十四第一項に規定する国内の会社をいう。以下この節において同じ。）の議決権を合算してその基準議決権数（同項に規定する基準議決権数をいう。以下この節及び第三十五条第三項において同じ。）を超えて保有することとなる場合には、当該国内の会社の名称及び業務の内容を記載した書面"
    en "where, by becoming a holding company with a bank subsidiary, the company or its subsidiaries come to hold voting rights of a domestic company in excess of the base number of voting rights, a document stating the name and business of that domestic company"]
def «第三十四条の十第一項第五号の書面» («取引等の前» : «持株会社の事実») (w : «第三十四条の十の事実»)
    («当該会社» : Ref «民法».«人») («申請» : Ref «第三十四条の十の認可の申請») : Prop :=
  «銀行を子会社とする持株会社になる» «取引等の前» w.«to第五十二条の十七の事実» «当該会社» →
    ∀ d ∈ w.«この状況の人»,
      «第三十四条の十_基準議決権数を超えて保有することとなる国内の会社» «取引等の前» w «当該会社» d →
        w.«第三十四条の十_国内の会社の名称及び業務の内容を記載した書面を添付した» «申請» d = true

instance («取引等の前» : «持株会社の事実») (w : «第三十四条の十の事実») (c : Ref «民法».«人»)
    (a : Ref «第三十四条の十の認可の申請») : Decidable («第三十四条の十第一項第五号の書面» «取引等の前» w c a) := by
  unfold «第三十四条の十第一項第五号の書面»; infer_instance

/-- 第一項第六号: その他法第五十二条の十八第一項の規定による審査をするため参考となるべき事項を記載した書面。 -/
@[provision "34_10/1/6", term "その他法第五十二条の十八第一項の規定による審査をするため参考となるべき事項を記載した書面"
    en "other documents stating matters that serve as a reference for the examination under Article 52-18(1) of the Act"]
def «第三十四条の十第一項第六号の書面» (w : «第三十四条の十の事実») («申請» : Ref «第三十四条の十の認可の申請») :
    Prop :=
  w.«第三十四条の十_書面を添付した» «申請» .«審査の参考となるべき事項を記載した書面» = true

instance (w : «第三十四条の十の事実») (a : Ref «第三十四条の十の認可の申請») :
    Decidable («第三十四条の十第一項第六号の書面» w a) := by
  unfold «第三十四条の十第一項第六号の書面»; infer_instance

/-- 第一項各号: 認可申請書に添付すべき書面がすべて添付されている（第一号の理由書は書面の種類の文言そのものなので、
ここで直接問う。）。 -/
@[provision "34_10/1", term "次に掲げる書面" en "the following documents"]
def «第三十四条の十第一項の添付書面» («取引等の前» : «持株会社の事実») (w : «第三十四条の十の事実»)
    («当該会社» : Ref «民法».«人») («申請» : Ref «第三十四条の十の認可の申請») : Prop :=
  w.«第三十四条の十_書面を添付した» «申請» .«理由書» = true ∧
  «第三十四条の十第一項第二号の書面» «取引等の前» w «当該会社» «申請» ∧
  «第三十四条の十第一項第三号の書面» w «当該会社» «申請» ∧ «第三十四条の十第一項第四号の書面» w «申請» ∧
  «第三十四条の十第一項第五号の書面» «取引等の前» w «当該会社» «申請» ∧ «第三十四条の十第一項第六号の書面» w «申請»

instance («取引等の前» : «持株会社の事実») (w : «第三十四条の十の事実») (c : Ref «民法».«人»)
    (a : Ref «第三十四条の十の認可の申請») : Decidable («第三十四条の十第一項の添付書面» «取引等の前» w c a) := by
  unfold «第三十四条の十第一項の添付書面»; infer_instance

/-! ## 第二項 設立の場合の書面 -/

/-- 第二項第一号: 理由書。 -/
@[provision "34_10/2/1", term "理由書" en "statement of reasons"]
def «第三十四条の十第二項第一号の書面» (w : «第三十四条の十の事実») («申請» : Ref «第三十四条の十の認可の申請») :
    Prop :=
  w.«第三十四条の十_書面を添付した» «申請» .«理由書» = true

instance (w : «第三十四条の十の事実») (a : Ref «第三十四条の十の認可の申請») :
    Decidable («第三十四条の十第二項第一号の書面» w a) := by
  unfold «第三十四条の十第二項第一号の書面»; infer_instance

/-- 第二項第二号イ: 定款。 -/
@[provision "34_10/2/2/1", term "定款" en "articles of incorporation"]
def «第三十四条の十第二項第二号イの書面» (w : «第三十四条の十の事実») («申請» : Ref «第三十四条の十の認可の申請») :
    Prop :=
  «第三十四条の十_会社に関する書面が添付されている» w «申請» .«定款»

instance (w : «第三十四条の十の事実») (a : Ref «第三十四条の十の認可の申請») :
    Decidable («第三十四条の十第二項第二号イの書面» w a) := by
  unfold «第三十四条の十第二項第二号イの書面»; infer_instance

/-- 第二項第二号ロ: 取締役及び監査役（監査等委員会設置会社にあつては取締役、指名委員会等設置会社にあつては
取締役及び執行役）の履歴書（設立会社の機関設計による。）。 -/
@[provision "34_10/2/2/2", term "取締役及び監査役（監査等委員会設置会社にあつては取締役、指名委員会等設置会社にあつては取締役及び執行役）の履歴書"
    en "résumés of the directors and company auditors (directors, for a company with an audit and supervisory committee; directors and executive officers, for a company with a nominating committee, etc.)"]
def «第三十四条の十第二項第二号ロの書面» (w : «第三十四条の十の事実») («設立会社» : Ref «民法».«人»)
    («申請» : Ref «第三十四条の十の認可の申請») : Prop :=
  «第三十四条の十第一項第二号ハの書面» w «設立会社» «申請»

instance (w : «第三十四条の十の事実») (c : Ref «民法».«人») (a : Ref «第三十四条の十の認可の申請») :
    Decidable («第三十四条の十第二項第二号ロの書面» w c a) := by
  unfold «第三十四条の十第二項第二号ロの書面»; infer_instance

/-- 第二項第二号ハ: 会計参与設置会社にあつては、会計参与の履歴書。 -/
@[provision "34_10/2/2/3", term "会計参与設置会社にあつては、会計参与の履歴書"
    en "for a company with accounting advisors, the résumé of the accounting advisor"]
def «第三十四条の十第二項第二号ハの書面» (w : «第三十四条の十の事実») («設立会社» : Ref «民法».«人»)
    («申請» : Ref «第三十四条の十の認可の申請») : Prop :=
  «第三十四条の十第一項第二号ニの書面» w «設立会社» «申請»

instance (w : «第三十四条の十の事実») (c : Ref «民法».«人») (a : Ref «第三十四条の十の認可の申請») :
    Decidable («第三十四条の十第二項第二号ハの書面» w c a) := by
  unfold «第三十四条の十第二項第二号ハの書面»; infer_instance

/-- 第二項第二号ニ: 会計監査人の履歴書。 -/
@[provision "34_10/2/2/4", term "会計監査人の履歴書" en "résumé of the financial auditor"]
def «第三十四条の十第二項第二号ニの書面» (w : «第三十四条の十の事実») («申請» : Ref «第三十四条の十の認可の申請») :
    Prop :=
  «第三十四条の十_会社に関する書面が添付されている» w «申請» .«会計監査人の履歴書»

instance (w : «第三十四条の十の事実») (a : Ref «第三十四条の十の認可の申請») :
    Decidable («第三十四条の十第二項第二号ニの書面» w a) := by
  unfold «第三十四条の十第二項第二号ニの書面»; infer_instance

/-- 第二項第二号ヘ: 当該設立が創立総会の決議を要するものである場合には、これに関する創立総会の議事録（当該
設立会社が株式移転、合併又は会社分割により設立される場合にあつては、これに関する株主総会の議事録その他必要な
手続があつたことを証する書面）。 -/
@[provision "34_10/2/2/6", term "当該設立が創立総会の決議を要するものである場合には、これに関する創立総会の議事録（当該設立会社が株式移転、合併又は会社分割により設立される場合にあつては、これに関する株主総会の議事録その他必要な手続があつたことを証する書面）"
    en "where the incorporation requires a resolution of an organizational meeting, the minutes of that meeting (where the company is incorporated through a share transfer, merger or company split, the minutes of the shareholders meeting concerning it and other documents proving that the necessary procedures have been taken)"]
def «第三十四条の十第二項第二号ヘの書面» (w : «第三十四条の十の事実») («申請» : Ref «第三十四条の十の認可の申請») :
    Prop :=
  if w.«第三十四条の十_設立会社が株式移転、合併又は会社分割により設立される»
      (w.«第三十四条の十_申請に係る取引等» «申請») = true then
    «第三十四条の十_会社に関する書面が添付されている» w «申請» .«株式移転等による設立に関する株主総会の議事録等»
  else
    w.«第三十四条の十_設立が創立総会の決議を要する» (w.«第三十四条の十_申請に係る取引等» «申請») = true →
      «第三十四条の十_会社に関する書面が添付されている» w «申請» .«設立に関する創立総会の議事録»

instance (w : «第三十四条の十の事実») (a : Ref «第三十四条の十の認可の申請») :
    Decidable («第三十四条の十第二項第二号ヘの書面» w a) := by
  unfold «第三十四条の十第二項第二号ヘの書面»; infer_instance

/-- 第二項第二号ト: 事務所の位置を記載した書面。 -/
@[provision "34_10/2/2/7", term "事務所の位置を記載した書面" en "a document stating the location of the offices"]
def «第三十四条の十第二項第二号トの書面» (w : «第三十四条の十の事実») («申請» : Ref «第三十四条の十の認可の申請») :
    Prop :=
  «第三十四条の十_会社に関する書面が添付されている» w «申請» .«事務所の位置を記載した書面»

instance (w : «第三十四条の十の事実») (a : Ref «第三十四条の十の認可の申請») :
    Decidable («第三十四条の十第二項第二号トの書面» w a) := by
  unfold «第三十四条の十第二項第二号トの書面»; infer_instance

/-- 第二項第二号チ: 業務の内容を記載した書面。 -/
@[provision "34_10/2/2/8", term "業務の内容を記載した書面" en "a document stating the content of the business"]
def «第三十四条の十第二項第二号チの書面» (w : «第三十四条の十の事実») («申請» : Ref «第三十四条の十の認可の申請») :
    Prop :=
  «第三十四条の十_会社に関する書面が添付されている» w «申請» .«業務の内容を記載した書面»

instance (w : «第三十四条の十の事実») (a : Ref «第三十四条の十の認可の申請») :
    Decidable («第三十四条の十第二項第二号チの書面» w a) := by
  unfold «第三十四条の十第二項第二号チの書面»; infer_instance

/-- 第二項第二号ヌ: 当該設立会社が行う子会社（子会社となる会社を含む。）の経営管理に係る体制を記載した書面。 -/
@[provision "34_10/2/2/10", term "当該設立会社が行う子会社（子会社となる会社を含む。以下この項及び次項において同じ。）の経営管理に係る体制を記載した書面"
    en "a document stating the system for the business management of subsidiaries (including companies that will become subsidiaries) by the company to be incorporated"]
def «第三十四条の十第二項第二号ヌの書面» (w : «第三十四条の十の事実») («申請» : Ref «第三十四条の十の認可の申請») :
    Prop :=
  «第三十四条の十_会社に関する書面が添付されている» w «申請» .«子会社の経営管理に係る体制を記載した書面»

instance (w : «第三十四条の十の事実») (a : Ref «第三十四条の十の認可の申請») :
    Decidable («第三十四条の十第二項第二号ヌの書面» w a) := by
  unfold «第三十四条の十第二項第二号ヌの書面»; infer_instance

/-- 第二項第二号ル: 銀行の業務に関する知識及び経験を有する従業員の確保の状況を記載した書面。 -/
@[provision "34_10/2/2/11", term "銀行の業務に関する知識及び経験を有する従業員の確保の状況を記載した書面"
    en "a document stating the status of securing employees with knowledge and experience of banking business"]
def «第三十四条の十第二項第二号ルの書面» (w : «第三十四条の十の事実») («申請» : Ref «第三十四条の十の認可の申請») :
    Prop :=
  «第三十四条の十_会社に関する書面が添付されている» w «申請» .«従業員の確保の状況を記載した書面»

instance (w : «第三十四条の十の事実») (a : Ref «第三十四条の十の認可の申請») :
    Decidable («第三十四条の十第二項第二号ルの書面» w a) := by
  unfold «第三十四条の十第二項第二号ルの書面»; infer_instance

/-- 第二項第二号: 設立会社に関するイからルまでの書面（ない書面は類する書面で足りる。ホ及びリは書面の種類の文言
そのものなので、ここで直接問う。）。 -/
@[provision "34_10/2/2", term "当該認可を受けて設立される会社（以下この項において「設立会社」という。）に関する次に掲げる書面（当該設立会社が外国の会社であることその他の理由により次に掲げる書面の一部がない場合には、当該書面に類する書面）"
    en "the following documents concerning the company to be incorporated upon the authorization (or, where some of them are unavailable because it is a foreign company or for another reason, documents similar to them)"]
def «第三十四条の十第二項第二号の書面» (w : «第三十四条の十の事実») («設立会社» : Ref «民法».«人»)
    («申請» : Ref «第三十四条の十の認可の申請») : Prop :=
  «第三十四条の十第二項第二号イの書面» w «申請» ∧ «第三十四条の十第二項第二号ロの書面» w «設立会社» «申請» ∧
  «第三十四条の十第二項第二号ハの書面» w «設立会社» «申請» ∧ «第三十四条の十第二項第二号ニの書面» w «申請» ∧
  «第三十四条の十_会社に関する書面が添付されている» w «申請»
    .«株主となる者の氏名等及び保有する議決権の数を記載した書面» ∧
  «第三十四条の十第二項第二号ヘの書面» w «申請» ∧
  «第三十四条の十第二項第二号トの書面» w «申請» ∧ «第三十四条の十第二項第二号チの書面» w «申請» ∧
  «第三十四条の十_会社に関する書面が添付されている» w «申請»
    .«資本金の額その他の設立後における財産の状況を知ることができる書面» ∧
  «第三十四条の十第二項第二号ヌの書面» w «申請» ∧ «第三十四条の十第二項第二号ルの書面» w «申請»

instance (w : «第三十四条の十の事実») (c : Ref «民法».«人») (a : Ref «第三十四条の十の認可の申請») :
    Decidable («第三十四条の十第二項第二号の書面» w c a) := by
  unfold «第三十四条の十第二項第二号の書面»; infer_instance

/-- 第二項第三号イ: その子会社等の名称及び主たる営業所又は事務所の位置を記載した書面。 -/
@[provision "34_10/2/3/1", term "名称及び主たる営業所又は事務所の位置を記載した書面"
    en "a document stating the name and the location of the principal business office or office"]
def «第三十四条の十第二項第三号イの書面» (w : «第三十四条の十の事実») («申請» : Ref «第三十四条の十の認可の申請»)
    («子会社等» : Ref «民法».«人») : Prop :=
  w.«第三十四条の十_子会社等に関する書面を添付した» «申請» «子会社等»
    .«名称及び主たる営業所又は事務所の位置を記載した書面» = true

instance (w : «第三十四条の十の事実») (a : Ref «第三十四条の十の認可の申請») (c : Ref «民法».«人») :
    Decidable («第三十四条の十第二項第三号イの書面» w a c) := by
  unfold «第三十四条の十第二項第三号イの書面»; infer_instance

/-- 第二項第三号ロ: その子会社等の役員（役員が法人であるときは、その職務を行うべき者を含む。）の役職名及び
氏名又は名称を記載した書面。 -/
@[provision "34_10/2/3/2", term "役員（役員が法人であるときは、その職務を行うべき者を含む。）の役職名及び氏名又は名称を記載した書面"
    en "a document stating the titles and names of the officers (including, where an officer is a corporation, the person who is to perform its duties)"]
def «第三十四条の十第二項第三号ロの書面» (w : «第三十四条の十の事実») («申請» : Ref «第三十四条の十の認可の申請»)
    («子会社等» : Ref «民法».«人») : Prop :=
  w.«第三十四条の十_子会社等に関する書面を添付した» «申請» «子会社等»
    .«役員の役職名及び氏名又は名称を記載した書面» = true

instance (w : «第三十四条の十の事実») (a : Ref «第三十四条の十の認可の申請») (c : Ref «民法».«人») :
    Decidable («第三十四条の十第二項第三号ロの書面» w a c) := by
  unfold «第三十四条の十第二項第三号ロの書面»; infer_instance

/-- 第二項第三号ハ: その子会社等の業務の内容を記載した書面。 -/
@[provision "34_10/2/3/3", term "業務の内容を記載した書面" en "a document stating the content of the business"]
def «第三十四条の十第二項第三号ハの書面» (w : «第三十四条の十の事実») («申請» : Ref «第三十四条の十の認可の申請»)
    («子会社等» : Ref «民法».«人») : Prop :=
  w.«第三十四条の十_子会社等に関する書面を添付した» «申請» «子会社等» .«業務の内容を記載した書面» = true

instance (w : «第三十四条の十の事実») (a : Ref «第三十四条の十の認可の申請») (c : Ref «民法».«人») :
    Decidable («第三十四条の十第二項第三号ハの書面» w a c) := by
  unfold «第三十四条の十第二項第三号ハの書面»; infer_instance

/-- 第二項第三号ニ: その子会社等の最終の貸借対照表、損益計算書及び株主資本等変動計算書（これらに類する書面を
含む。）その他当該子会社等の最近における業務、財産及び損益の状況を知ることができる書面。 -/
@[provision "34_10/2/3/4", term "最終の貸借対照表、損益計算書及び株主資本等変動計算書（これらに類する書面を含む。）その他当該子会社等の最近における業務、財産及び損益の状況を知ることができる書面"
    en "the latest balance sheet, profit and loss statement and statement of changes in shareholders' equity (including similar documents) and other documents showing the recent business, assets and profit and loss of the subsidiary company, etc."]
def «第三十四条の十第二項第三号ニの書面» (w : «第三十四条の十の事実») («申請» : Ref «第三十四条の十の認可の申請»)
    («子会社等» : Ref «民法».«人») : Prop :=
  w.«第三十四条の十_子会社等に関する書面を添付した» «申請» «子会社等» .«最終の貸借対照表等» = true

instance (w : «第三十四条の十の事実») (a : Ref «第三十四条の十の認可の申請») (c : Ref «民法».«人») :
    Decidable («第三十四条の十第二項第三号ニの書面» w a c) := by
  unfold «第三十四条の十第二項第三号ニの書面»; infer_instance

/-- 第二項第三号: 当該設立会社の子会社等のそれぞれに関するイからニまでの書面。 -/
@[provision "34_10/2/3", term "当該設立会社の子会社等に関する次に掲げる書面"
    en "the following documents concerning the subsidiary companies, etc. of the company to be incorporated"]
def «第三十四条の十第二項第三号の書面» (w : «第三十四条の十の事実») («設立会社» : Ref «民法».«人»)
    («申請» : Ref «第三十四条の十の認可の申請») : Prop :=
  ∀ c ∈ «第三十四条の十_子会社等の一覧» w «設立会社»,
    «第三十四条の十第二項第三号イの書面» w «申請» c ∧ «第三十四条の十第二項第三号ロの書面» w «申請» c ∧
    «第三十四条の十第二項第三号ハの書面» w «申請» c ∧ «第三十四条の十第二項第三号ニの書面» w «申請» c

instance (w : «第三十四条の十の事実») (c : Ref «民法».«人») (a : Ref «第三十四条の十の認可の申請») :
    Decidable («第三十四条の十第二項第三号の書面» w c a) := by
  unfold «第三十四条の十第二項第三号の書面»; infer_instance

/-- 第二項第四号: 当該設立後三事業年度における設立会社及びその子会社等の収支及び連結自己資本比率の見込みを
記載した書面。 -/
@[provision "34_10/2/4", term "当該設立後三事業年度における設立会社及びその子会社等の収支及び連結自己資本比率の見込みを記載した書面"
    en "a document stating the projected income and expenditure and consolidated capital adequacy ratio of the company to be incorporated and its subsidiary companies, etc. for the three business years after the incorporation"]
def «第三十四条の十第二項第四号の書面» (w : «第三十四条の十の事実») («申請» : Ref «第三十四条の十の認可の申請») :
    Prop :=
  «第三十四条の十第一項第四号の書面» w «申請»

instance (w : «第三十四条の十の事実») (a : Ref «第三十四条の十の認可の申請») :
    Decidable («第三十四条の十第二項第四号の書面» w a) := by
  unfold «第三十四条の十第二項第四号の書面»; infer_instance

/-- 第二項第五号: 当該設立により、設立会社又はその子会社が国内の会社（法第五十二条の二十四第一項の国内の
会社。状況の人のうちに求める。）の議決権を合算してその基準議決権数を超えて保有することとなる場合には、当該
国内の会社の名称及び業務の内容を記載した書面（設立会社は設立前に存在しないので、設立後に超えて保有する会社）。 -/
@[provision "34_10/2/5", term "当該設立により、設立会社又はその子会社が国内の会社の議決権を合算してその基準議決権数を超えて保有することとなる場合には、当該国内の会社の名称及び業務の内容を記載した書面"
    en "where, by the incorporation, the company to be incorporated or its subsidiaries come to hold voting rights of a domestic company in excess of the base number of voting rights, a document stating the name and business of that domestic company"]
def «第三十四条の十第二項第五号の書面» (w : «第三十四条の十の事実») («設立会社» : Ref «民法».«人»)
    («申請» : Ref «第三十四条の十の認可の申請») : Prop :=
  ∀ d ∈ w.«この状況の人»,
    («第五十二条の二十四の国内の会社» w.«to第五十二条の二十四の事実» «設立会社» d ∧
      «第三十四条の十_基準議決権数を超えて保有する» w.«to子会社の事実» «設立会社» d) →
      w.«第三十四条の十_国内の会社の名称及び業務の内容を記載した書面を添付した» «申請» d = true

instance (w : «第三十四条の十の事実») (c : Ref «民法».«人») (a : Ref «第三十四条の十の認可の申請») :
    Decidable («第三十四条の十第二項第五号の書面» w c a) := by
  unfold «第三十四条の十第二項第五号の書面»; infer_instance

/-- 第二項第六号: その他法第五十二条の十八第一項の規定による審査をするため参考となるべき事項を記載した書面。 -/
@[provision "34_10/2/6", term "その他法第五十二条の十八第一項の規定による審査をするため参考となるべき事項を記載した書面"
    en "other documents stating matters that serve as a reference for the examination under Article 52-18(1) of the Act"]
def «第三十四条の十第二項第六号の書面» (w : «第三十四条の十の事実») («申請» : Ref «第三十四条の十の認可の申請») :
    Prop :=
  «第三十四条の十第一項第六号の書面» w «申請»

instance (w : «第三十四条の十の事実») (a : Ref «第三十四条の十の認可の申請») :
    Decidable («第三十四条の十第二項第六号の書面» w a) := by
  unfold «第三十四条の十第二項第六号の書面»; infer_instance

/-- 第二項各号: 認可申請書に添付すべき書面がすべて添付されている。 -/
@[provision "34_10/2", term "次に掲げる書面" en "the following documents"]
def «第三十四条の十第二項の添付書面» (w : «第三十四条の十の事実») («設立会社» : Ref «民法».«人»)
    («申請» : Ref «第三十四条の十の認可の申請») : Prop :=
  «第三十四条の十第二項第一号の書面» w «申請» ∧ «第三十四条の十第二項第二号の書面» w «設立会社» «申請» ∧
  «第三十四条の十第二項第三号の書面» w «設立会社» «申請» ∧ «第三十四条の十第二項第四号の書面» w «申請» ∧
  «第三十四条の十第二項第五号の書面» w «設立会社» «申請» ∧ «第三十四条の十第二項第六号の書面» w «申請»

instance (w : «第三十四条の十の事実») (c : Ref «民法».«人») (a : Ref «第三十四条の十の認可の申請») :
    Decidable («第三十四条の十第二項の添付書面» w c a) := by
  unfold «第三十四条の十第二項の添付書面»; infer_instance

/-! ## 第一項・第二項 認可申請書の提出 -/

/-- 第一項: 銀行を子会社とする持株会社になろうとする会社は、法第五十二条の十七第一項の認可を受けようとする
ときは、認可申請書に次に掲げる書面を添付して金融庁長官を経由して内閣総理大臣に提出しなければならない（申請者が
法第五十二条の十七第一項の認可の権限を行う行政機関に対して負う。期限の定めはない。）。 -/
@[provision "34_10/1", term "銀行を子会社とする持株会社になろうとする会社は、法第五十二条の十七第一項の認可を受けようとするときは、認可申請書に次に掲げる書面を添付して金融庁長官を経由して内閣総理大臣に提出しなければならない"
    en "a company intending to become a holding company with a bank subsidiary must, when seeking the authorization under Article 52-17(1) of the Act, submit an application with the following documents attached to the Prime Minister via the Commissioner of the Financial Services Agency"]
def «第三十四条の十第一項の認可申請書の提出義務» («取引等の前» : «持株会社の事実») (w : «第三十四条の十の事実»)
    («会社» : Ref «民法».«人») («申請» : Ref «第三十四条の十の認可の申請») :
    Option (Duty «民法».«人» «国家行政組織法».«行政機関») :=
  if «第三十四条の十第一項の認可を受けようとする» «取引等の前» w «会社» «申請» then
    some { obligor := .person «会社»
           owedTo := .organ («権限を行う行政機関» w.«to権限の委任の事実» «第五十二条の十七第一項の認可の権限» «会社»)
           deadline := .continuing }
  else none

/-- 第一項の義務を満たす: 義務が生じていれば、各号の書面を添付した認可申請書を金融庁長官を経由して内閣総理
大臣に提出している。 -/
@[provision "34_10/1"]
def «第三十四条の十第一項の提出義務を満たす» («取引等の前» : «持株会社の事実») (w : «第三十四条の十の事実»)
    («会社» : Ref «民法».«人») («申請» : Ref «第三十四条の十の認可の申請») : Prop :=
  («第三十四条の十第一項の認可申請書の提出義務» «取引等の前» w «会社» «申請»).isSome →
    w.«第三十四条の十の認可申請書を金融庁長官を経由して内閣総理大臣に提出した» «申請» = true ∧
    «第三十四条の十第一項の添付書面» «取引等の前» w «会社» «申請»

instance («取引等の前» : «持株会社の事実») (w : «第三十四条の十の事実») (c : Ref «民法».«人»)
    (a : Ref «第三十四条の十の認可の申請») : Decidable («第三十四条の十第一項の提出義務を満たす» «取引等の前» w c a) := by
  unfold «第三十四条の十第一項の提出義務を満たす»; infer_instance

/-- 第二項: 銀行を子会社とする持株会社の設立をしようとする者は、法第五十二条の十七第一項の認可を受けようと
するときは、認可申請書に次に掲げる書面を添付して金融庁長官を経由して内閣総理大臣に提出しなければならない
（第一項と同じ相手方に負う。期限の定めはない。）。 -/
@[provision "34_10/2", term "銀行を子会社とする持株会社の設立をしようとする者は、法第五十二条の十七第一項の認可を受けようとするときは、認可申請書に次に掲げる書面を添付して金融庁長官を経由して内閣総理大臣に提出しなければならない"
    en "a person intending to incorporate a holding company with a bank subsidiary must, when seeking the authorization under Article 52-17(1) of the Act, submit an application with the following documents attached to the Prime Minister via the Commissioner of the Financial Services Agency"]
def «第三十四条の十第二項の認可申請書の提出義務» (w : «第三十四条の十の事実»)
    («設立をしようとする者» : Ref «民法».«人») («申請» : Ref «第三十四条の十の認可の申請») :
    Option (Duty «民法».«人» «国家行政組織法».«行政機関») :=
  if «第三十四条の十第二項の認可を受けようとする» w «設立をしようとする者» «申請» then
    some { obligor := .person «設立をしようとする者»
           owedTo := .organ («権限を行う行政機関» w.«to権限の委任の事実» «第五十二条の十七第一項の認可の権限»
             «設立をしようとする者»)
           deadline := .continuing }
  else none

/-- 第二項の義務を満たす: 義務が生じていれば、各号の書面（設立会社について）を添付した認可申請書を金融庁長官を
経由して内閣総理大臣に提出している。 -/
@[provision "34_10/2"]
def «第三十四条の十第二項の提出義務を満たす» (w : «第三十四条の十の事実»)
    («設立をしようとする者» : Ref «民法».«人») («申請» : Ref «第三十四条の十の認可の申請») : Prop :=
  («第三十四条の十第二項の認可申請書の提出義務» w «設立をしようとする者» «申請»).isSome →
    w.«第三十四条の十の認可申請書を金融庁長官を経由して内閣総理大臣に提出した» «申請» = true ∧
    «第三十四条の十第二項の添付書面» w (w.«第三十四条の十_設立会社» «申請») «申請»

instance (w : «第三十四条の十の事実») (p : Ref «民法».«人») (a : Ref «第三十四条の十の認可の申請») :
    Decidable («第三十四条の十第二項の提出義務を満たす» w p a) := by
  unfold «第三十四条の十第二項の提出義務を満たす»; infer_instance

/-! ## 第三項 審査における配慮 -/

/-- 第三項第一号: 当該認可の申請をした会社又は当該認可を受けて設立される会社（申請者等）及びその子会社等の
収支が当該認可後又は設立後三事業年度において良好に推移することが見込まれること（判断を要する事項）。 -/
@[provision "34_10/3/1", term "当該認可の申請をした会社又は当該認可を受けて設立される会社（以下この項において「申請者等」という。）及びその子会社等の収支が当該認可後又は設立後三事業年度において良好に推移することが見込まれること"
    en "the income and expenditure of the applicant, etc. and its subsidiary companies, etc. are expected to remain sound for three business years" status "open"]
def «第三十四条の十第三項第一号の事項» (w : «第三十四条の十の事実») («申請» : Ref «第三十四条の十の認可の申請») :
    Prop :=
  w.«第三十四条の十_申請者等及び子会社等の収支が三事業年度において良好に推移することが見込まれる» «申請» = true

instance (w : «第三十四条の十の事実») (a : Ref «第三十四条の十の認可の申請») :
    Decidable («第三十四条の十第三項第一号の事項» w a) := by
  unfold «第三十四条の十第三項第一号の事項»; infer_instance

/-- 第三項第二号: 申請者等及びその子会社等の連結自己資本比率が当該認可後又は設立後三事業年度において適正な
水準となることが見込まれること（判断を要する事項）。 -/
@[provision "34_10/3/2", term "申請者等及びその子会社等の連結自己資本比率が当該認可後又は設立後三事業年度において適正な水準となることが見込まれること"
    en "the consolidated capital adequacy ratio is expected to be at an appropriate level for three business years" status "open"]
def «第三十四条の十第三項第二号の事項» (w : «第三十四条の十の事実») («申請» : Ref «第三十四条の十の認可の申請») :
    Prop :=
  w.«第三十四条の十_連結自己資本比率が三事業年度において適正な水準となることが見込まれる» «申請» = true

instance (w : «第三十四条の十の事実») (a : Ref «第三十四条の十の認可の申請») :
    Decidable («第三十四条の十第三項第二号の事項» w a) := by
  unfold «第三十四条の十第三項第二号の事項»; infer_instance

/-- 第三項第三号: 銀行の業務に関する十分な知識及び経験を有する役員又は従業員の確保の状況、子会社の経営管理に
係る体制等に照らし、申請者等が、その子会社であり、又はその子会社となる銀行の経営管理を的確かつ公正に遂行
することができ、かつ、十分な社会的信用を有する者であること（判断を要する事項）。 -/
@[provision "34_10/3/3", term "銀行の業務に関する十分な知識及び経験を有する役員又は従業員の確保の状況、子会社の経営管理に係る体制等に照らし、申請者等が、その子会社であり、又はその子会社となる銀行の経営管理を的確かつ公正に遂行することができ、かつ、十分な社会的信用を有する者であること"
    en "the applicant, etc. is able to manage the bank properly and fairly and has sufficient social credibility" status "open"]
def «第三十四条の十第三項第三号の事項» (w : «第三十四条の十の事実») («申請» : Ref «第三十四条の十の認可の申請») :
    Prop :=
  w.«第三十四条の十_申請者等が銀行の経営管理を的確かつ公正に遂行でき十分な社会的信用を有する» «申請» = true

instance (w : «第三十四条の十の事実») (a : Ref «第三十四条の十の認可の申請») :
    Decidable («第三十四条の十第三項第三号の事項» w a) := by
  unfold «第三十四条の十第三項第三号の事項»; infer_instance

/-- 第三項: 前二項の規定による認可の申請があつた（申請者が第一項の会社として、又は第二項の設立をしようとする者
として認可を受けようとし、認可申請書を提出した。）。 -/
@[provision "34_10/3", term "前二項の規定による認可の申請" en "an application for authorization under the preceding two paragraphs"]
def «第三十四条の十第三項の認可の申請があつた» («取引等の前» : «持株会社の事実») (w : «第三十四条の十の事実»)
    («申請者» : Ref «民法».«人») («申請» : Ref «第三十四条の十の認可の申請») : Prop :=
  («第三十四条の十第一項の認可を受けようとする» «取引等の前» w «申請者» «申請» ∨
    «第三十四条の十第二項の認可を受けようとする» w «申請者» «申請») ∧
  w.«第三十四条の十の認可申請書を金融庁長官を経由して内閣総理大臣に提出した» «申請» = true

instance («取引等の前» : «持株会社の事実») (w : «第三十四条の十の事実») (p : Ref «民法».«人»)
    (a : Ref «第三十四条の十の認可の申請») : Decidable («第三十四条の十第三項の認可の申請があつた» «取引等の前» w p a) := by
  unfold «第三十四条の十第三項の認可の申請があつた»; infer_instance

/-- 第三項: 内閣総理大臣は、前二項の規定による認可の申請に係る法第五十二条の十八第一項の規定による審査を
するときは、次に掲げる事項に配慮するものとする（法第五十二条の十七第一項の認可の権限を行う行政機関が申請者に
対して負う。期限の定めはない。）。 -/
@[provision "34_10/3", term "内閣総理大臣は、前二項の規定による認可の申請に係る法第五十二条の十八第一項の規定による審査をするときは、次に掲げる事項に配慮するものとする"
    en "when examining an application for authorization under the preceding two paragraphs under Article 52-18(1) of the Act, the Prime Minister is to give consideration to the following matters"]
def «第三十四条の十第三項の配慮義務» («取引等の前» : «持株会社の事実») (w : «第三十四条の十の事実»)
    («申請者» : Ref «民法».«人») («申請» : Ref «第三十四条の十の認可の申請») :
    Option (Duty «民法».«人» «国家行政組織法».«行政機関») :=
  if «第三十四条の十第三項の認可の申請があつた» «取引等の前» w «申請者» «申請» ∧
      w.«内閣総理大臣が第三十四条の十の申請について法第五十二条の十八第一項の審査をする» «申請» = true then
    some { obligor := .organ («権限を行う行政機関» w.«to権限の委任の事実» «第五十二条の十七第一項の認可の権限» «申請者»)
           owedTo := .person «申請者»
           deadline := .continuing }
  else none

/-- 第三項の義務を満たす: 義務が生じていれば、内閣総理大臣が各号の事項に配慮した（判断を要する事項）。 -/
@[provision "34_10/3"]
def «第三十四条の十第三項の配慮義務を満たす» («取引等の前» : «持株会社の事実») (w : «第三十四条の十の事実»)
    («申請者» : Ref «民法».«人») («申請» : Ref «第三十四条の十の認可の申請») : Prop :=
  («第三十四条の十第三項の配慮義務» «取引等の前» w «申請者» «申請»).isSome →
    w.«内閣総理大臣が第三十四条の十第三項各号の事項に配慮した» «申請» = true

instance («取引等の前» : «持株会社の事実») (w : «第三十四条の十の事実») (p : Ref «民法».«人»)
    (a : Ref «第三十四条の十の認可の申請») : Decidable («第三十四条の十第三項の配慮義務を満たす» «取引等の前» w p a) := by
  unfold «第三十四条の十第三項の配慮義務を満たす»; infer_instance

/-- 第三項各号: 申請に係る事項（第一号から第三号まで）のすべてが見込まれ、又は認められる（内閣総理大臣の
判断）。 -/
@[provision "34_10/3", term "次に掲げる事項" en "the following matters"]
def «第三十四条の十第三項各号の事項が認められる» (w : «第三十四条の十の事実») («申請» : Ref «第三十四条の十の認可の申請») :
    Prop :=
  «第三十四条の十第三項第一号の事項» w «申請» ∧ «第三十四条の十第三項第二号の事項» w «申請» ∧
    «第三十四条の十第三項第三号の事項» w «申請»

instance (w : «第三十四条の十の事実») (a : Ref «第三十四条の十の認可の申請») :
    Decidable («第三十四条の十第三項各号の事項が認められる» w a) := by
  unfold «第三十四条の十第三項各号の事項が認められる»; infer_instance

/-! ## 第四項 法第五十二条の十七第一項第一号の内閣府令で定める事由 -/

/-- 第四項各号: 議決権の取得の原因となる事由の類型。 -/
@[provision "34_10/4"]
inductive «第三十四条の十第四項の事由の類型» where
  /-- 第一号: 担保権の実行による株式の取得。 -/
  | «担保権の実行による株式の取得»
  /-- 第二号: 代物弁済の受領による株式の取得。 -/
  | «代物弁済の受領による株式の取得»
  /-- 第三号: 金融商品取引業者が業務として株式を取得する場合におけるその業務の実施。 -/
  | «金融商品取引業者が業務として株式を取得する場合におけるその業務の実施»
  /-- 第四号: 当該銀行の議決権を行使することができない株式に係る議決権の取得によるその総株主の議決権に
  占める保有する議決権の割合の増加（意思によらない事象の発生により取得するものであるかは取引等の事実）。 -/
  | «議決権を行使することができない株式に係る議決権の取得による割合の増加»
  /-- 第五号: 当該銀行が株式の転換を行つたことによる割合の増加（保有者になろうとする者の請求によるものであるかは
  取引等の事実）。 -/
  | «株式の転換による割合の増加»
  /-- 第六号: 当該銀行が株式の併合若しくは分割又は株式無償割当てを行つたことによる割合の増加。 -/
  | «株式の併合若しくは分割又は株式無償割当てによる割合の増加»
  /-- 第七号: 当該銀行が定款の変更による株式に係る権利の内容又は一単元の株式の数を変更したことによる割合の
  増加。 -/
  | «定款の変更による権利の内容又は一単元の株式の数の変更による割合の増加»
  /-- 第八号: 当該銀行が自己の株式の取得を行つたことによる割合の増加。 -/
  | «自己の株式の取得による割合の増加»
  deriving Repr, DecidableEq
attribute [provision "34_10/4/1", term "担保権の実行による株式の取得" en "acquisition of shares through the enforcement of a security interest"] «銀行法施行規則».«第三十四条の十第四項の事由の類型».«担保権の実行による株式の取得»
attribute [provision "34_10/4/2", term "代物弁済の受領による株式の取得" en "acquisition of shares through the receipt of payment in kind"] «銀行法施行規則».«第三十四条の十第四項の事由の類型».«代物弁済の受領による株式の取得»
attribute [provision "34_10/4/3", term "業務として株式を取得する場合におけるその業務の実施" en "the conduct of business in which shares are acquired as part of that business"] «銀行法施行規則».«第三十四条の十第四項の事由の類型».«金融商品取引業者が業務として株式を取得する場合におけるその業務の実施»
attribute [provision "34_10/4/4", term "当該銀行の議決権を行使することができない株式に係る議決権の取得によるその総株主の議決権に占める保有する議決権の割合の増加" en "an increase in the proportion of voting rights held to the voting rights of all shareholders through the acquisition of voting rights attached to shares of the bank on which voting rights could not be exercised"] «銀行法施行規則».«第三十四条の十第四項の事由の類型».«議決権を行使することができない株式に係る議決権の取得による割合の増加»
attribute [provision "34_10/4/5", term "当該銀行が株式の転換を行つたことによるその総株主の議決権に占める保有する議決権の割合の増加" en "an increase in the proportion of voting rights held to the voting rights of all shareholders because the bank converted shares"] «銀行法施行規則».«第三十四条の十第四項の事由の類型».«株式の転換による割合の増加»
attribute [provision "34_10/4/6", term "当該銀行が株式の併合若しくは分割又は株式無償割当てを行つたことによるその総株主の議決権に占める保有する議決権の割合の増加" en "an increase in the proportion of voting rights held to the voting rights of all shareholders because the bank consolidated or split shares or allotted shares without contribution"] «銀行法施行規則».«第三十四条の十第四項の事由の類型».«株式の併合若しくは分割又は株式無償割当てによる割合の増加»
attribute [provision "34_10/4/7", term "当該銀行が定款の変更による株式に係る権利の内容又は一単元の株式の数を変更したことによるその総株主の議決権に占める保有する議決権の割合の増加" en "an increase in the proportion of voting rights held to the voting rights of all shareholders because the bank changed the content of rights attached to shares or the number of shares constituting one unit by amending its articles of incorporation"] «銀行法施行規則».«第三十四条の十第四項の事由の類型».«定款の変更による権利の内容又は一単元の株式の数の変更による割合の増加»
attribute [provision "34_10/4/8", term "当該銀行が自己の株式の取得を行つたことによるその総株主の議決権に占める保有する議決権の割合の増加" en "an increase in the proportion of voting rights held to the voting rights of all shareholders because the bank acquired its own shares"] «銀行法施行規則».«第三十四条の十第四項の事由の類型».«自己の株式の取得による割合の増加»

/-- 第四項: 法第五十二条の十七第一項第一号の議決権の取得（取引等）と、その原因となつた事由に関する事実。
議決権を取得する者が有価証券関連業を営む金融商品取引業者であるかは法第十六条の二の事実による。 -/
@[provision "34_10/4", situation]
structure «第三十四条の十第四項の事実» extends «第五十二条の十七の事実», «第十六条の二の事実» where
  /-- その議決権の取得の原因となつた事由が次に掲げる事由のいずれかであるか。 -/
  «第三十四条の十_議決権の取得の事由が次に掲げる事由である» : Ref «持株会社となる取引等» → Bool
  /-- その事由が次に掲げる事由のいずれであるか（前の事実が成り立つときだけ読む。）。 -/
  «第三十四条の十_議決権の取得の事由» : Ref «持株会社となる取引等» → «第三十四条の十第四項の事由の類型»
  /-- 第四号括弧書: その議決権の取得が、当該銀行の議決権の保有者になろうとする者の意思によらない事象の発生により取得する
  ものであるか。 -/
  «第三十四条の十_保有者になろうとする者の意思によらない事象の発生により取得する» : Ref «持株会社となる取引等» → Bool
  /-- 第五号括弧書: その株式の転換による割合の増加が、当該銀行の議決権の保有者になろうとする者の請求によるものであるか。 -/
  «第三十四条の十_保有者になろうとする者の請求による» : Ref «持株会社となる取引等» → Bool
attribute [provision "34_10/4", term "次に掲げる事由" en "the acquisition took place on one of the following grounds"] «銀行法施行規則».«第三十四条の十第四項の事実».«第三十四条の十_議決権の取得の事由が次に掲げる事由である»
attribute [provision "34_10/4/4", term "当該銀行の議決権の保有者になろうとする者の意思によらない事象の発生により取得する" en "acquired through an event not caused by the will of the person seeking to hold the bank's voting rights"] «銀行法施行規則».«第三十四条の十第四項の事実».«第三十四条の十_保有者になろうとする者の意思によらない事象の発生により取得する»
attribute [provision "34_10/4/5", term "当該銀行の議決権の保有者になろうとする者の請求による" en "at the request of the person seeking to hold the bank's voting rights"] «銀行法施行規則».«第三十四条の十第四項の事実».«第三十四条の十_保有者になろうとする者の請求による»

/-- 第四項第三号: 有価証券関連業を営む金融商品取引業者が業務として株式を取得する場合におけるその業務の実施
（取得をする者が法第十六条の二の金融商品取引業者であり、有価証券関連業を営む。）。 -/
@[provision "34_10/4/3", term "有価証券関連業を営む金融商品取引業者が業務として株式を取得する場合におけるその業務の実施"
    en "the conduct of business by a financial instruments business operator engaged in securities-related business in which shares are acquired as part of that business"]
def «第三十四条の十第四項第三号の事由» (w : «第三十四条の十第四項の事実») («取得をする者» : Ref «民法».«人»)
    («取引等» : Ref «持株会社となる取引等») : Prop :=
  w.«第三十四条の十_議決権の取得の事由» «取引等» =
      .«金融商品取引業者が業務として株式を取得する場合におけるその業務の実施» ∧
    «金融商品取引業者» w.«to第十六条の二の事実» «取得をする者» ∧
    «有価証券関連業を営む» w.«to第十六条の二の事実» «取得をする者»

instance (w : «第三十四条の十第四項の事実») (p : Ref «民法».«人») (t : Ref «持株会社となる取引等») :
    Decidable («第三十四条の十第四項第三号の事由» w p t) := by
  unfold «第三十四条の十第四項第三号の事由»; infer_instance

/-- 第四項第四号: 当該銀行の議決権を行使することができない株式に係る議決権の取得によるその総株主の議決権に
占める保有する議決権の割合の増加（当該銀行の議決権の保有者になろうとする者の意思によらない事象の発生により
取得するものに限る。）。 -/
@[provision "34_10/4/4", term "当該銀行の議決権を行使することができない株式に係る議決権の取得によるその総株主の議決権に占める保有する議決権の割合の増加（当該銀行の議決権の保有者になろうとする者の意思によらない事象の発生により取得するものに限る。）"
    en "an increase in the proportion of voting rights held through the acquisition of voting rights attached to non-voting shares (limited to acquisition through an event not caused by the will of the person seeking to hold the voting rights)"]
def «第三十四条の十第四項第四号の事由» (w : «第三十四条の十第四項の事実») («取引等» : Ref «持株会社となる取引等») :
    Prop :=
  w.«第三十四条の十_議決権の取得の事由» «取引等» =
    .«議決権を行使することができない株式に係る議決権の取得による割合の増加» ∧
  w.«第三十四条の十_保有者になろうとする者の意思によらない事象の発生により取得する» «取引等» = true

instance (w : «第三十四条の十第四項の事実») (t : Ref «持株会社となる取引等») :
    Decidable («第三十四条の十第四項第四号の事由» w t) := by
  unfold «第三十四条の十第四項第四号の事由»; infer_instance

/-- 第四項第五号: 当該銀行が株式の転換を行つたことによるその総株主の議決権に占める保有する議決権の割合の
増加（当該銀行の議決権の保有者になろうとする者の請求による場合を除く。）。 -/
@[provision "34_10/4/5", term "当該銀行が株式の転換を行つたことによるその総株主の議決権に占める保有する議決権の割合の増加（当該銀行の議決権の保有者になろうとする者の請求による場合を除く。）"
    en "an increase in the proportion of voting rights held because the bank converted shares (except where at the request of the person seeking to hold the voting rights)"]
def «第三十四条の十第四項第五号の事由» (w : «第三十四条の十第四項の事実») («取引等» : Ref «持株会社となる取引等») :
    Prop :=
  w.«第三十四条の十_議決権の取得の事由» «取引等» = .«株式の転換による割合の増加» ∧
  w.«第三十四条の十_保有者になろうとする者の請求による» «取引等» = false

instance (w : «第三十四条の十第四項の事実») (t : Ref «持株会社となる取引等») :
    Decidable («第三十四条の十第四項第五号の事由» w t) := by
  unfold «第三十四条の十第四項第五号の事由»; infer_instance

/-- 第四項各号: 取得をする者による取引等の事由が、次に掲げる事由のいずれかに当たる（第一号、第二号及び第六号から
第八号までは事由の類型の文言そのものなので、ここで直接問う。）。 -/
@[provision "34_10/4", term "次に掲げる事由" en "the following grounds"]
def «第三十四条の十第四項各号の事由» (w : «第三十四条の十第四項の事実») («取得をする者» : Ref «民法».«人»)
    («取引等» : Ref «持株会社となる取引等») : Prop :=
  w.«第三十四条の十_議決権の取得の事由が次に掲げる事由である» «取引等» = true ∧
  (w.«第三十四条の十_議決権の取得の事由» «取引等» = .«担保権の実行による株式の取得» ∨
  w.«第三十四条の十_議決権の取得の事由» «取引等» = .«代物弁済の受領による株式の取得» ∨
  «第三十四条の十第四項第三号の事由» w «取得をする者» «取引等» ∨ «第三十四条の十第四項第四号の事由» w «取引等» ∨
  «第三十四条の十第四項第五号の事由» w «取引等» ∨
  w.«第三十四条の十_議決権の取得の事由» «取引等» =
    .«株式の併合若しくは分割又は株式無償割当てによる割合の増加» ∨
  w.«第三十四条の十_議決権の取得の事由» «取引等» =
    .«定款の変更による権利の内容又は一単元の株式の数の変更による割合の増加» ∨
  w.«第三十四条の十_議決権の取得の事由» «取引等» = .«自己の株式の取得による割合の増加»)

instance (w : «第三十四条の十第四項の事実») (p : Ref «民法».«人») (t : Ref «持株会社となる取引等») :
    Decidable («第三十四条の十第四項各号の事由» w p t) := by
  unfold «第三十四条の十第四項各号の事由»; infer_instance

/-- 第四項: 法第五十二条の十七第一項第一号に規定する内閣府令で定める事由は、次に掲げる事由とする（議決権を
取得する者は同号の取引等の事実による。）。 -/
@[provision "34_10/4", term "法第五十二条の十七第一項第一号に規定する内閣府令で定める事由は、次に掲げる事由とする"
    en "the grounds specified by Cabinet Office Order prescribed in Article 52-17(1)(i) of the Act are the following grounds", defines «銀行法».«五十二条の十七_内閣府令で定める事由»]
def «第三十四条の十第四項の事由» (w : «第三十四条の十第四項の事実») («取引等» : Ref «持株会社となる取引等») : Prop :=
  «第三十四条の十第四項各号の事由» w (w.«議決権を取得する者» «取引等») «取引等»

instance (w : «第三十四条の十第四項の事実») (t : Ref «持株会社となる取引等») :
    Decidable («第三十四条の十第四項の事由» w t) := by
  unfold «第三十四条の十第四項の事由»; infer_instance

/-! ## 第五項 令第十六条の二第一号の内閣府令で定める事由への準用 -/

/-- 第五項: 前項の規定は、令第十六条の二第一号に規定する内閣府令で定める事由について準用する。 -/
@[provision "34_10/5", term "前項の規定は、令第十六条の二第一号に規定する内閣府令で定める事由について準用する"
    en "the preceding paragraph applies mutatis mutandis to the grounds specified by Cabinet Office Order prescribed in Article 16-2(i) of the Order", entity]
structure «第三十四条の十第五項の準用» where
  deriving Repr, DecidableEq

/-- 第五項: 令第十六条の二第一号の取得と、その原因となつた事由に関する事実（前項の事実を受け継ぎ、事由の類型は
会社の株式又は持分について読む。）。 -/
@[provision "34_10/5", situation]
structure «第三十四条の十第五項の事実» extends «銀行法施行令».«第十六条の二の取引又は行為の事実»,
    «第三十四条の十第四項の事実» where

/-- 第五項: 前項の規定は、令第十六条の二第一号に規定する内閣府令で定める事由について準用する。前項各号の
事由（「当該銀行」は議決権の取得の対象となる会社と読む。取得をする者は令第十六条の二の事実による。）。 -/
@[provision "34_10/5", applies "34_10/4", term "令第十六条の二第一号に規定する内閣府令で定める事由"
    en "grounds specified under Article 16-2(i) of the Order", defines «銀行法施行令».«第十六条の二_内閣府令で定める事由»]
def «第三十四条の十第五項の事由» (w : «第三十四条の十第五項の事実») («取引等» : Ref «持株会社となる取引等») : Prop :=
  «第三十四条の十第四項各号の事由» w.«to第三十四条の十第四項の事実» (w.«第十六条の二_議決権の取得をする者» «取引等»)
    «取引等»

instance (w : «第三十四条の十第五項の事実») (t : Ref «持株会社となる取引等») :
    Decidable («第三十四条の十第五項の事由» w t) := by
  unfold «第三十四条の十第五項の事由»; infer_instance

end «銀行法施行規則»
