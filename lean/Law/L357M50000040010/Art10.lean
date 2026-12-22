import Horei
import Law.L323AC0000000120.Organs
import Law.L356AC0000000059.Art2
import Law.L356AC0000000059.Art8
import Law.L357M50000040010.Art5

/-! # 銀行法施行規則 第十条（外国における預金等の受入れを内容とする契約の締結の代理等の委託等の認可の申請等）

第一項（法第八条第三項の委託契約の締結又は終了の認可申請書に理由書等を添付して金融庁長官等に提出する義務）、
第二項（締結の認可の申請の審査基準（第一号〜第三号。第二号はイ〜ハ）と審査をする金融庁長官等の義務）、
第三項（第二項第二号の審査に当たり第三十四条の三十七各号に掲げる事項に配慮する義務）、第四項（終了の認可の
申請の審査をする金融庁長官等の義務）を符号化する。

関係による符号化（`Horei.Relation`）:

* 銀行と外国銀行代理業者は人（`Ref «民法».«人»`）であり、委託契約は法第八条の実体 `«第八条第三項の委託契約»`
  である。委託契約であることは法第八条第三項の `«第八条第三項の契約»` で、認可を受けようとすることは同項の
  `«第八条第三項の認可を受ける義務»` がその銀行とその契約について生じることで判断する（銀行であること、第四項の
  適用除外を含む。）。外国銀行代理業者は同条の事実 `«第八条第三項_契約の相手方»` が指す人、委託業務は
  `«第八条第三項_委託する行為»` である。法第八条の事実は締結と終了を区別しないので、認可を受けようとするのが
  締結か終了かをその契約についての事実として問う。
* 認可申請書は実体（`«施行規則第十条の認可申請書»`）であり、その契約について提出した認可申請書をすべて挙げる。
  提出先（行政機関）、添付した書面、金融庁長官が必要と認める事項があるか、審査・配慮をしたかはその
  申請書についての事実である。「金融庁長官等」は第五条の `«金融庁長官等»` で判断する。審査・配慮の義務は、
  申請書の提出を受けた金融庁長官等が負い（参照符号化は審査をする者を申請と別の記録に持たせていた。）、特定の者に
  対して負うものではない。
* 第一項の提出は「認可を受けようとするとき」の申請であり、受けようとするのはその認可自体であるから期限の定めは
  なく（`.continuing`）、提出した日は問わない。
  銀行が、法第八条第三項の認可の権限を行う行政機関（法第五十九条）に対して負う。
* 第一号の「銀行法第二十六条第二項に規定する区分等を定める命令」（平成十二年総理府・大蔵省令第三十九号、
  412M50000042039）は未符号化であり、同令第一条第一項第一号〜第四号（単体）及び第二項第一号〜第四号（連結）
  の表の非対象区分等に該当するかを、それぞれ区分の記録の一つの値を読む外部の定義とする（PLACEHOLDER）。
  区分の記録は銀行一人についての記録（他の人を含まない。）であり、その銀行についての事実
  （`«自己資本の充実の状況の区分の事実»`。第九条の二・第三十二条も用いる。）とする。
* 第二号イ・ロ・ハの外国銀行代理業者の財産的基礎、能力、支障のおそれは、その者とその委託契約（委託業務）
  についての事実、社会的信用はその者についての事実、第三号の措置は申請をした銀行とその契約についての事実とする。
* 「経営の健全性確保に資すると認められる」「必要と認められる財産的基礎」「必要な能力」「社会的信用」
  「支障を及ぼすおそれがあると認められない」「措置を講ずることができる」「著しい影響を及ぼさない」
  「金融庁長官が必要と認める事項」は判断を要する事項（`status "open"`）とする。
* 審査・配慮の義務は期限の定めがないので `.continuing` とし、審査をしたか・配慮したかは入力とする。
* 第三項が配慮を求める第三十四条の三十七各号の事項は、銀行代理業の許可の申請者についての事項であり、
  外国銀行代理業者について配慮したかは判断を要する入力とする（同条の事実の構造は法第五十二条の三十六の
  許可申請に結び付いており、外国銀行代理業者には当てはまらない。）。
-/

-- lint: allow reference 10/3 第三十四条の三十七各号の事項は銀行代理業の許可の申請者について定める事項であり、本項はそれを外国銀行代理業者の審査で「配慮」することを求めるだけである。同条の事実の構造は法第五十二条の三十六の許可申請に結び付いていて外国銀行代理業者には当てはまらないので、配慮したかを判断を要する入力とする。


open Horei «銀行法»

namespace «銀行法施行規則»

instrument "357M50000040010" "357M50000040010_20260930_508M60000002086" "府省令" "銀行法施行規則"

/-! ## 事実 -/

/-- 第一項: 認可を受けようとする行為が委託契約の締結か終了か。 -/
@[provision "10/1", term "締結又は当該委託契約の終了" en "conclusion or termination of the entrustment contract"]
inductive «第十条_委託契約についての行為» where
  /-- 委託契約の締結。 -/
  | «締結»
  /-- 当該委託契約の終了。 -/
  | «終了»
  deriving Repr, DecidableEq
attribute [provision "10/1", term "締結" en "conclusion"] «銀行法施行規則».«第十条_委託契約についての行為».«締結»
attribute [provision "10/1", term "終了" en "termination"] «銀行法施行規則».«第十条_委託契約についての行為».«終了»

/-- 第一項各号: 認可申請書に添付する書面の種類。 -/
@[provision "10/1", term "次に掲げる書面" en "the following documents"]
inductive «第十条_委託契約の認可申請の添付書面» where
  /-- 第一号: 理由書。 -/
  | «理由書»
  /-- 第二号: その他金融庁長官が必要と認める事項を記載した書面。 -/
  | «その他金融庁長官が必要と認める事項を記載した書面»
  deriving Repr, DecidableEq
attribute [provision "10/1/1", term "理由書" en "statement of reasons"] «銀行法施行規則».«第十条_委託契約の認可申請の添付書面».«理由書»
attribute [provision "10/1/2", term "その他金融庁長官が必要と認める事項を記載した書面" en "a document stating other matters the Commissioner of the Financial Services Agency finds necessary"] «銀行法施行規則».«第十条_委託契約の認可申請の添付書面».«その他金融庁長官が必要と認める事項を記載した書面»

/-- 第二項第一号・区分等を定める命令第一条第一項（単体）: 当該申請をした銀行の自己資本の充実の状況が各表の
非対象区分等に該当するか（同令は未符号化）。 -/
@[provision "10/2/1", term "当該申請をした銀行の自己資本の充実の状況" en "the state of capital adequacy of the applicant bank"]
structure «第十条_単体の自己資本の充実の状況の区分» where
  /-- 同項第一号に掲げる表（単体自己資本比率を指標とする区分）の非対象区分に該当するか。 -/
  «第十条_単体自己資本比率の非対象区分に該当する» : Bool
  /-- 同項第二号に掲げる表（単体資本バッファー比率を指標とする区分）の資本バッファー非対象区分に該当するか。 -/
  «第十条_単体資本バッファー非対象区分に該当する» : Bool
  /-- 同項第三号に掲げる表（単体レバレッジ比率を指標とする区分）のレバレッジ非対象区分に該当するか。 -/
  «第十条_単体レバレッジ非対象区分に該当する» : Bool
  /-- 同項第四号に掲げる表（単体レバレッジ・バッファー比率を指標とする区分）のレバレッジ・バッファー
  非対象区分に該当するか。 -/
  «第十条_単体レバレッジ・バッファー非対象区分に該当する» : Bool
  deriving Repr, DecidableEq
attribute [provision "10/2/1", term "銀行法第二十六条第二項に規定する区分等を定める命令第一条第一項第一号に掲げる表の非対象区分" en "non-target category of the table listed in Article 1(1)(i) of the Order on Categories under Article 26(2) of the Banking Act"] «銀行法施行規則».«第十条_単体の自己資本の充実の状況の区分».«第十条_単体自己資本比率の非対象区分に該当する»
attribute [provision "10/2/1", term "同項第二号に掲げる表の資本バッファー非対象区分" context "第一項第一号に掲げる表の非対象区分、同項第二号に掲げる表の資本バッファー非対象区分" en "capital buffer non-target category of the table listed in item 2 of that paragraph (non-consolidated)"] «銀行法施行規則».«第十条_単体の自己資本の充実の状況の区分».«第十条_単体資本バッファー非対象区分に該当する»
attribute [provision "10/2/1", term "同項第三号に掲げる表のレバレッジ非対象区分" context "第一項第一号に掲げる表の非対象区分、同項第二号に掲げる表の資本バッファー非対象区分、同項第三号に掲げる表のレバレッジ非対象区分" en "leverage non-target category of the table listed in item 3 of that paragraph (non-consolidated)"] «銀行法施行規則».«第十条_単体の自己資本の充実の状況の区分».«第十条_単体レバレッジ非対象区分に該当する»
attribute [provision "10/2/1", term "同項第四号に掲げる表のレバレッジ・バッファー非対象区分" context "第一項第一号に掲げる表の非対象区分、同項第二号に掲げる表の資本バッファー非対象区分、同項第三号に掲げる表のレバレッジ非対象区分及び同項第四号に掲げる表のレバレッジ・バッファー非対象区分" en "leverage buffer non-target category of the table listed in item 4 of that paragraph (non-consolidated)"] «銀行法施行規則».«第十条_単体の自己資本の充実の状況の区分».«第十条_単体レバレッジ・バッファー非対象区分に該当する»

/-- 第二項第一号・区分等を定める命令第一条第二項（連結）: 当該申請をした銀行及びその子会社等の自己資本の充実の
状況が各表の非対象区分等に該当するか（同令は未符号化）。 -/
@[provision "10/2/1", term "当該申請をした銀行及びその子会社等の自己資本の充実の状況"
    en "the state of capital adequacy of the applicant bank and its subsidiaries, etc."]
structure «第十条_連結の自己資本の充実の状況の区分» where
  /-- 同項第一号に掲げる表（連結自己資本比率を指標とする区分）の非対象区分に該当するか。 -/
  «第十条_連結自己資本比率の非対象区分に該当する» : Bool
  /-- 同項第二号に掲げる表（連結資本バッファー比率を指標とする区分）の資本バッファー非対象区分に該当するか。 -/
  «第十条_連結資本バッファー非対象区分に該当する» : Bool
  /-- 同項第三号に掲げる表（連結レバレッジ比率を指標とする区分）のレバレッジ非対象区分に該当するか。 -/
  «第十条_連結レバレッジ非対象区分に該当する» : Bool
  /-- 同項第四号に掲げる表（連結レバレッジ・バッファー比率を指標とする区分）のレバレッジ・バッファー
  非対象区分に該当するか。 -/
  «第十条_連結レバレッジ・バッファー非対象区分に該当する» : Bool
  deriving Repr, DecidableEq
attribute [provision "10/2/1", term "同条第二項第一号に掲げる表の非対象区分" en "non-target category of the table listed in paragraph 2, item 1 of that Article"] «銀行法施行規則».«第十条_連結の自己資本の充実の状況の区分».«第十条_連結自己資本比率の非対象区分に該当する»
attribute [provision "10/2/1", term "同項第二号に掲げる表の資本バッファー非対象区分" context "同条第二項第一号に掲げる表の非対象区分、同項第二号に掲げる表の資本バッファー非対象区分" en "capital buffer non-target category of the table listed in item 2 of that paragraph (consolidated)"] «銀行法施行規則».«第十条_連結の自己資本の充実の状況の区分».«第十条_連結資本バッファー非対象区分に該当する»
attribute [provision "10/2/1", term "同項第三号に掲げる表のレバレッジ非対象区分" context "同条第二項第一号に掲げる表の非対象区分、同項第二号に掲げる表の資本バッファー非対象区分、同項第三号に掲げる表のレバレッジ非対象区分" en "leverage non-target category of the table listed in item 3 of that paragraph (consolidated)"] «銀行法施行規則».«第十条_連結の自己資本の充実の状況の区分».«第十条_連結レバレッジ非対象区分に該当する»
attribute [provision "10/2/1", term "同項第四号に掲げる表のレバレッジ・バッファー非対象区分" context "同条第二項第一号に掲げる表の非対象区分、同項第二号に掲げる表の資本バッファー非対象区分、同項第三号に掲げる表のレバレッジ非対象区分及び同項第四号に掲げる表のレバレッジ・バッファー非対象区分" en "leverage buffer non-target category of the table listed in item 4 of that paragraph (consolidated)"] «銀行法施行規則».«第十条_連結の自己資本の充実の状況の区分».«第十条_連結レバレッジ・バッファー非対象区分に該当する»

/-- 第一項: 委託契約の締結又は終了の認可を受けるために提出した一の認可申請書。 -/
@[provision "10/1", term "認可申請書" en "application for authorization", entity]
structure «施行規則第十条の認可申請書» where
  deriving Repr, DecidableEq

/-- 第二項第一号: 銀行の自己資本の充実の状況（区分等を定める命令第一条の区分）に関する事実（銀行ごと）。 -/
@[provision "10/2/1", situation]
structure «自己資本の充実の状況の区分の事実» where
  /-- 第一号: その銀行の自己資本の充実の状況の区分（区分等を定める命令第一条第一項）。 -/
  «単体の自己資本の充実の状況の区分» : Ref «民法».«人» → «第十条_単体の自己資本の充実の状況の区分»
  /-- 第一号: その銀行及びその子会社等の自己資本の充実の状況の区分（同条第二項）。 -/
  «連結の自己資本の充実の状況の区分» : Ref «民法».«人» → «第十条_連結の自己資本の充実の状況の区分»
attribute [provision "10/2/1", term "当該申請をした銀行の自己資本の充実の状況" en "state of capital adequacy of the bank"] «銀行法施行規則».«自己資本の充実の状況の区分の事実».«単体の自己資本の充実の状況の区分»
attribute [provision "10/2/1", term "当該申請をした銀行及びその子会社等の自己資本の充実の状況" en "state of capital adequacy of the bank and its subsidiaries, etc."] «銀行法施行規則».«自己資本の充実の状況の区分の事実».«連結の自己資本の充実の状況の区分»

/-- 第十条: 委託契約の締結又は終了の認可の申請と、その審査に関する事実。法第八条の事実、金融庁長官等の
事実と自己資本の充実の状況の区分の事実を拡張する。 -/
@[provision "10", situation]
structure «第十条の申請の事実» extends «第八条の事実», «金融庁長官等の事実»,
    «自己資本の充実の状況の区分の事実» where
  /-- 第一項: その契約について認可を受けようとするのが締結か終了か。 -/
  «第十条_認可を受けようとする行為» : Ref «第八条第三項の委託契約» → «第十条_委託契約についての行為»
  /-- 第一項: その契約の締結又は終了の認可を受けるために提出した認可申請書（すべてを挙げる。）。 -/
  «第十条_委託契約の認可申請書» : Ref «第八条第三項の委託契約» → List (Ref «施行規則第十条の認可申請書»)
  /-- 第一項: その認可申請書を提出した先の行政機関。 -/
  «第十条_委託契約の認可申請書を提出した先» : Ref «施行規則第十条の認可申請書» → Ref «国家行政組織法».«行政機関»
  /-- 第一項: その認可申請書に添付した書面。 -/
  «第十条_委託契約の認可申請書に添付した書面» :
    Ref «施行規則第十条の認可申請書» → List «第十条_委託契約の認可申請の添付書面»
  /-- 第一項第二号: その申請について、金融庁長官が、理由書のほかに記載を必要と認める事項があるか（判断を要する
  事項）。 -/
  «第十条_金融庁長官が必要と認める事項がある» : Ref «施行規則第十条の認可申請書» → Bool
  /-- 第二項第一号: その委託契約の締結が、申請をした銀行の経営の健全性確保に資すると認められるものであるか
  （判断を要する事項）。 -/
  «第十条_委託契約の締結が経営の健全性確保に資すると認められる» : Ref «第八条第三項の委託契約» → Bool
  /-- 第二項第二号イ: その者が、その委託契約に係る委託業務を遂行するために必要と認められる財産的基礎を有するか
  （判断を要する事項）。 -/
  «第十条_委託業務を遂行するために必要と認められる財産的基礎を有する» :
    («外国銀行代理業者» : Ref «民法».«人») → («委託契約» : Ref «第八条第三項の委託契約») → Bool
  /-- 第二項第二号ロ: その者が、人的構成等に照らして、その委託業務を的確、公正かつ効率的に遂行するために必要な
  能力を有するか（判断を要する事項）。 -/
  «第十条_委託業務を的確公正かつ効率的に遂行するために必要な能力を有する» :
    («外国銀行代理業者» : Ref «民法».«人») → («委託契約» : Ref «第八条第三項の委託契約») → Bool
  /-- 第二項第二号ロ: その者が社会的信用を有するか（判断を要する事項）。 -/
  «第十条_外国銀行代理業者が社会的信用を有する» : Ref «民法».«人» → Bool
  /-- 第二項第二号ハ: その者が、他に業務を営むことによりその委託業務を適正かつ確実に営むことにつき支障を及ぼす
  おそれがあると認められるか（判断を要する事項。否定は第二号ハの基準が持つ。）。 -/
  «第十条_他に業務を営むことにより委託業務に支障を及ぼすおそれがあると認められる» :
    («外国銀行代理業者» : Ref «民法».«人») → («委託契約» : Ref «第八条第三項の委託契約») → Bool
  /-- 第二項第三号: その銀行が、その委託契約の外国銀行代理業者の委託業務の健全かつ適切な運営を確保するための
  措置を講ずることができるか（判断を要する事項）。 -/
  «第十条_委託業務の健全かつ適切な運営を確保するための措置を講ずることができる» :
    («銀行» : Ref «民法».«人») → («委託契約» : Ref «第八条第三項の委託契約») → Bool
  /-- 第二項: 金融庁長官等が、その申請について第二項各号の基準に適合するかどうかを審査したか。 -/
  «第十条第二項の基準に適合するかどうかを審査した» : Ref «施行規則第十条の認可申請書» → Bool
  /-- 第三項: 金融庁長官等が、その申請について第二項第二号の審査に当たり、第三十四条の三十七各号に掲げる事項に
  配慮したか（判断を要する事項）。 -/
  «第十条第三項_第三十四条の三十七各号に掲げる事項に配慮した» : Ref «施行規則第十条の認可申請書» → Bool
  /-- 第四項: その委託契約の終了が、顧客に係る取引が当該銀行の他の営業所又は他の金融機関等へ支障なく引き継が
  れる等、外国銀行代理業者の委託業務に関する顧客に著しい影響を及ぼさないものであるか（判断を要する事項）。 -/
  «第十条第四項_委託業務に関する顧客に著しい影響を及ぼさない» : Ref «第八条第三項の委託契約» → Bool
  /-- 第四項: 金融庁長官等が、その申請について顧客に著しい影響を及ぼさないものであるかどうかを審査したか。 -/
  «第十条第四項_顧客に著しい影響を及ぼさないかどうかを審査した» : Ref «施行規則第十条の認可申請書» → Bool
attribute [provision "10/1", term "締結又は当該委託契約の終了の認可を受けようとする" en "seeks authorization of the conclusion or termination of the entrustment contract"] «銀行法施行規則».«第十条の申請の事実».«第十条_認可を受けようとする行為»
attribute [provision "10/1", term "認可申請書" en "application for authorization submitted"] «銀行法施行規則».«第十条の申請の事実».«第十条_委託契約の認可申請書»
attribute [provision "10/1", term "金融庁長官等" en "the Commissioner of the Financial Services Agency, etc. (recipient)"] «銀行法施行規則».«第十条の申請の事実».«第十条_委託契約の認可申請書を提出した先»
attribute [provision "10/1", term "認可申請書に次に掲げる書面を添付" en "attaches the following documents to the application for authorization"] «銀行法施行規則».«第十条の申請の事実».«第十条_委託契約の認可申請書に添付した書面»
attribute [provision "10/1/2", term "金融庁長官が必要と認める事項" en "matters the Commissioner of the Financial Services Agency finds necessary" status "open"] «銀行法施行規則».«第十条の申請の事実».«第十条_金融庁長官が必要と認める事項がある»
attribute [provision "10/2/1", term "委託契約の締結が当該申請をした銀行の経営の健全性確保に資すると認められる" en "the conclusion of the entrustment contract is found to contribute to ensuring the soundness of management of the applicant bank" status "open"] «銀行法施行規則».«第十条の申請の事実».«第十条_委託契約の締結が経営の健全性確保に資すると認められる»
attribute [provision "10/2/2/1", term "遂行するために必要と認められる財産的基礎を有する" en "has a financial basis found necessary to perform it" status "open"] «銀行法施行規則».«第十条の申請の事実».«第十条_委託業務を遂行するために必要と認められる財産的基礎を有する»
attribute [provision "10/2/2/2", term "人的構成等に照らして、委託業務を的確、公正かつ効率的に遂行するために必要な能力を有し" en "has, in light of its personnel composition, etc., the ability necessary to perform the entrusted business properly, fairly and efficiently" status "open"] «銀行法施行規則».«第十条の申請の事実».«第十条_委託業務を的確公正かつ効率的に遂行するために必要な能力を有する»
attribute [provision "10/2/2/2", term "社会的信用を有する" en "has social credibility" status "open"] «銀行法施行規則».«第十条の申請の事実».«第十条_外国銀行代理業者が社会的信用を有する»
attribute [provision "10/2/2/3", term "他に業務を営むことによりその委託業務を適正かつ確実に営むことにつき支障を及ぼすおそれがあると認められ" en "is found likely, by conducting other business, to hinder the proper and secure conduct of the entrusted business" status "open"] «銀行法施行規則».«第十条の申請の事実».«第十条_他に業務を営むことにより委託業務に支障を及ぼすおそれがあると認められる»
attribute [provision "10/2/3", term "委託業務の健全かつ適切な運営を確保するための措置を講ずることができる" en "is able to take measures to ensure the sound and appropriate operation of the entrusted business" status "open"] «銀行法施行規則».«第十条の申請の事実».«第十条_委託業務の健全かつ適切な運営を確保するための措置を講ずることができる»
attribute [provision "10/2", term "次に掲げる基準に適合するかどうかを審査する" actor "金融庁長官等" en "examines whether the application conforms to the following standards"] «銀行法施行規則».«第十条の申請の事実».«第十条第二項の基準に適合するかどうかを審査した»
attribute [provision "10/3", term "第三十四条の三十七各号に掲げる事項に配慮する" en "gives consideration to the matters listed in the items of Article 34-37"] «銀行法施行規則».«第十条の申請の事実».«第十条第三項_第三十四条の三十七各号に掲げる事項に配慮した»
attribute [provision "10/4", term "当該外国銀行代理業者の委託業務に関する顧客に係る取引が当該申請をした銀行の他の営業所又は他の金融機関等へ支障なく引き継がれる等、当該外国銀行代理業者の委託業務に関する顧客に著しい影響を及ぼさないものである" en "the termination does not significantly affect the customers of the foreign bank agent's entrusted business, e.g. because their transactions are taken over without hindrance by other offices of the applicant bank or other financial institutions, etc." status "open"] «銀行法施行規則».«第十条の申請の事実».«第十条第四項_委託業務に関する顧客に著しい影響を及ぼさない»
attribute [provision "10/4", term "当該外国銀行代理業者の委託業務に関する顧客に係る取引が当該申請をした銀行の他の営業所又は他の金融機関等へ支障なく引き継がれる等、当該外国銀行代理業者の委託業務に関する顧客に著しい影響を及ぼさないものであるかどうかを審査する" actor "金融庁長官等" en "examines whether the termination does not significantly affect the customers of the foreign bank agent's entrusted business"] «銀行法施行規則».«第十条の申請の事実».«第十条第四項_顧客に著しい影響を及ぼさないかどうかを審査した»

/-! ## 定義語 -/

/-- 第一項: 「委託契約」とは、法第八条第三項の規定により法第二条第十四項各号に掲げる行為を外国において
委託する旨の契約をいう（申請をする銀行を本人とするもの）。 -/
@[provision "10/1", term "法第八条第三項の規定により法第二条第十四項各号に掲げる行為を外国において委託する旨の契約（以下この条及び次条第三項において「委託契約」という" en "a contract to entrust abroad the acts listed in the items of Article 2(14) of the Act under Article 8(3) of the Act (\"entrustment contract\")"]
def «第十条_委託契約» (w : «第十条の申請の事実») («銀行» : Ref «民法».«人»)
    («委託契約» : Ref «第八条第三項の委託契約») : Prop :=
  «第八条第三項の契約» w.«to第八条の事実» «銀行» «委託契約»

instance (w : «第十条の申請の事実») (b : Ref «民法».«人») (k : Ref «第八条第三項の委託契約») :
    Decidable («第十条_委託契約» w b k) := by
  unfold «第十条_委託契約»; infer_instance

/-- 第二項第二号: 「外国銀行代理業者」とは、当該委託契約の締結の相手方をいう。 -/
@[provision "10/2/2", term "当該委託契約の締結の相手方（以下この条及び次条第三項において「外国銀行代理業者」という" en "the counterparty to the conclusion of the entrustment contract (\"foreign bank agent\")"]
def «第十条_外国銀行代理業者» (w : «第十条の申請の事実») («委託契約» : Ref «第八条第三項の委託契約») :
    Ref «民法».«人» :=
  w.«第八条第三項_契約の相手方» «委託契約»

/-- 第二項: 審査をする金融庁長官等（申請書の提出を受けた行政機関）。 -/
@[provision "10/2", term "金融庁長官等" en "the Commissioner of the Financial Services Agency, etc. (examining)"]
def «第十条_審査をする者» (w : «第十条の申請の事実») («認可申請書» : Ref «施行規則第十条の認可申請書») :
    Ref «国家行政組織法».«行政機関» :=
  w.«第十条_委託契約の認可申請書を提出した先» «認可申請書»

/-! ## 第一項 -/

/-- 第一項: 銀行が、法第八条第三項の規定により委託契約の締結又は当該委託契約の終了の認可を受けようとする
（その銀行とその契約について同項の認可を受ける義務が生じる。）。 -/
@[provision "10/1", term "銀行は、法第八条第三項の規定により法第二条第十四項各号に掲げる行為を外国において委託する旨の契約（以下この条及び次条第三項において「委託契約」という。）の締結又は当該委託契約の終了の認可を受けようとする" en "a bank seeks authorization under Article 8(3) of the Act of the conclusion or termination of an entrustment contract"]
def «第十条第一項の申請者» (w : «第十条の申請の事実») («銀行» : Ref «民法».«人»)
    («委託契約» : Ref «第八条第三項の委託契約») : Prop :=
  «銀行法».«銀行» w.«to銀行の事実» «銀行» ∧ «第十条_委託契約» w «銀行» «委託契約» ∧
  («第八条第三項の認可を受ける義務» w.«to第八条の事実» «銀行» «委託契約»).isSome = true

instance (w : «第十条の申請の事実») (b : Ref «民法».«人») (k : Ref «第八条第三項の委託契約») :
    Decidable («第十条第一項の申請者» w b k) := by
  unfold «第十条第一項の申請者»; infer_instance

/-- 第二号: 金融庁長官が必要と認める事項（判断を要する事項）。 -/
@[provision "10/1/2", term "金融庁長官が必要と認める事項"
    en "matters the Commissioner of the Financial Services Agency finds necessary" status "open"]
def «第十条第一項第二号_金融庁長官が必要と認める事項がある» (w : «第十条の申請の事実»)
    («認可申請書» : Ref «施行規則第十条の認可申請書») : Prop :=
  w.«第十条_金融庁長官が必要と認める事項がある» «認可申請書» = true

instance (w : «第十条の申請の事実») (a : Ref «施行規則第十条の認可申請書») :
    Decidable («第十条第一項第二号_金融庁長官が必要と認める事項がある» w a) := by
  unfold «第十条第一項第二号_金融庁長官が必要と認める事項がある»; infer_instance

/-- 第一項各号: 認可申請書に次に掲げる書面を添付した。第一号の理由書は常に、第二号のその他金融庁長官が必要と
認める事項を記載した書面はそのような事項があるときに限り求める。 -/
@[provision "10/1", term "認可申請書に次に掲げる書面を添付" en "attaches the following documents to the application for authorization"]
def «第十条第一項の書面をすべて添付した» (w : «第十条の申請の事実»)
    («認可申請書» : Ref «施行規則第十条の認可申請書») : Prop :=
  .«理由書» ∈ w.«第十条_委託契約の認可申請書に添付した書面» «認可申請書» ∧
  («第十条第一項第二号_金融庁長官が必要と認める事項がある» w «認可申請書» →
    .«その他金融庁長官が必要と認める事項を記載した書面» ∈
      w.«第十条_委託契約の認可申請書に添付した書面» «認可申請書»)

instance (w : «第十条の申請の事実») (a : Ref «施行規則第十条の認可申請書») :
    Decidable («第十条第一項の書面をすべて添付した» w a) := by
  unfold «第十条第一項の書面をすべて添付した»; infer_instance

/-- 第一項: 銀行は、法第八条第三項の規定により委託契約の締結又は当該委託契約の終了の認可を受けようとする
ときは、認可申請書に次に掲げる書面を添付して金融庁長官等に提出しなければならない。認可を受けようとする
ときの申請であり、期限の定めはない（`.continuing`）。銀行が、その認可の権限を行う行政機関（法第
五十九条）に対して負う。 -/
@[provision "10/1", term "銀行は、法第八条第三項の規定により法第二条第十四項各号に掲げる行為を外国において委託する旨の契約（以下この条及び次条第三項において「委託契約」という。）の締結又は当該委託契約の終了の認可を受けようとするときは、認可申請書に次に掲げる書面を添付して金融庁長官等に提出しなければならない" en "a bank seeking authorization of the conclusion or termination of an entrustment contract must submit an application for authorization with the following documents attached to the Commissioner of the Financial Services Agency, etc."]
def «第十条第一項の提出義務» (w : «第十条の申請の事実») («銀行» : Ref «民法».«人»)
    («委託契約» : Ref «第八条第三項の委託契約») : Option (Duty «民法».«人» «国家行政組織法».«行政機関») :=
  if «第十条第一項の申請者» w «銀行» «委託契約» then
    some { obligor := .person «銀行»
           owedTo := .organ («権限を行う行政機関» w.«to権限の委任の事実» «第八条第三項の認可の権限» «銀行»)
           deadline := .continuing }
  else none

/-- 第一項: その認可申請書が、その契約について金融庁長官等に提出されたものである。 -/
@[provision "10/1", term "金融庁長官等に提出" en "submits to the Commissioner of the Financial Services Agency, etc."]
def «第十条第一項の認可申請書を提出した» (w : «第十条の申請の事実»)
    («委託契約» : Ref «第八条第三項の委託契約») («認可申請書» : Ref «施行規則第十条の認可申請書») : Prop :=
  «認可申請書» ∈ w.«第十条_委託契約の認可申請書» «委託契約» ∧
  «金融庁長官等» w.«to金融庁長官等の事実» (w.«第十条_委託契約の認可申請書を提出した先» «認可申請書»)

instance (w : «第十条の申請の事実») (k : Ref «第八条第三項の委託契約»)
    (a : Ref «施行規則第十条の認可申請書») :
    Decidable («第十条第一項の認可申請書を提出した» w k a) := by
  unfold «第十条第一項の認可申請書を提出した»; infer_instance

/-- 第一項の義務を満たす: 各号の書面を添付した認可申請書を金融庁長官等に提出した
（義務が生じない場合を含む。）。 -/
@[provision "10/1"]
def «第十条第一項の提出義務を満たす» (w : «第十条の申請の事実») («銀行» : Ref «民法».«人»)
    («委託契約» : Ref «第八条第三項の委託契約») : Prop :=
  ∀ _d ∈ («第十条第一項の提出義務» w «銀行» «委託契約»).toList,
    ∃ a ∈ w.«第十条_委託契約の認可申請書» «委託契約»,
      «第十条第一項の認可申請書を提出した» w «委託契約» a ∧
      «第十条第一項の書面をすべて添付した» w a

instance (w : «第十条の申請の事実») (b : Ref «民法».«人») (k : Ref «第八条第三項の委託契約») :
    Decidable («第十条第一項の提出義務を満たす» w b k) := by
  unfold «第十条第一項の提出義務を満たす»; infer_instance

/-! ## 第二項 -/

/-- 第二項: 金融庁長官等に、前項の規定による委託契約の締結の認可の申請があつた（第一項の申請者が、締結の認可
について、その認可申請書を金融庁長官等に提出した。）。 -/
@[provision "10/2", term "前項の規定による委託契約の締結の認可の申請があつた" en "an application for authorization of the conclusion of an entrustment contract has been filed under the preceding paragraph"]
def «第十条第二項_締結の認可の申請があつた» (w : «第十条の申請の事実») («銀行» : Ref «民法».«人»)
    («委託契約» : Ref «第八条第三項の委託契約») («認可申請書» : Ref «施行規則第十条の認可申請書») : Prop :=
  w.«第十条_認可を受けようとする行為» «委託契約» = .«締結» ∧
  «第十条第一項の申請者» w «銀行» «委託契約» ∧
  «第十条第一項の認可申請書を提出した» w «委託契約» «認可申請書»

instance (w : «第十条の申請の事実») (b : Ref «民法».«人») (k : Ref «第八条第三項の委託契約»)
    (a : Ref «施行規則第十条の認可申請書») :
    Decidable («第十条第二項_締結の認可の申請があつた» w b k a) := by
  unfold «第十条第二項_締結の認可の申請があつた»; infer_instance

/-- 第一号: 当該委託契約の締結が当該申請をした銀行の経営の健全性確保に資すると認められるものである
（判断を要する事項）。 -/
@[provision "10/2/1", term "委託契約の締結が当該申請をした銀行の経営の健全性確保に資すると認められる" en "the conclusion of the entrustment contract is found to contribute to ensuring the soundness of management of the applicant bank" status "open"]
def «第十条第二項第一号_経営の健全性確保に資すると認められる» (w : «第十条の申請の事実»)
    («委託契約» : Ref «第八条第三項の委託契約») : Prop :=
  w.«第十条_委託契約の締結が経営の健全性確保に資すると認められる» «委託契約» = true

instance (w : «第十条の申請の事実») (k : Ref «第八条第三項の委託契約») :
    Decidable («第十条第二項第一号_経営の健全性確保に資すると認められる» w k) := by
  unfold «第十条第二項第一号_経営の健全性確保に資すると認められる»; infer_instance

-- PLACEHOLDER 412M50000042039:1/1/1 «区分等を定める命令第一条第一項第一号の非対象区分»
/-- 区分等を定める命令第一条第一項第一号に掲げる表（単体自己資本比率を指標とする区分）の非対象区分に
該当する（同令は未符号化）。 -/
@[provision "10/2/1", term "銀行法第二十六条第二項に規定する区分等を定める命令第一条第一項第一号に掲げる表の非対象区分"
    en "non-target category of the table listed in Article 1(1)(i) of the Order on Categories under Article 26(2) of the Banking Act" status "external"]
def «区分等を定める命令第一条第一項第一号の非対象区分» (s : «第十条_単体の自己資本の充実の状況の区分») : Prop :=
  s.«第十条_単体自己資本比率の非対象区分に該当する» = true

instance (s : «第十条_単体の自己資本の充実の状況の区分») :
    Decidable («区分等を定める命令第一条第一項第一号の非対象区分» s) := by
  unfold «区分等を定める命令第一条第一項第一号の非対象区分»; infer_instance

-- PLACEHOLDER 412M50000042039:1/1/2 «区分等を定める命令第一条第一項第二号の資本バッファー非対象区分»
/-- 区分等を定める命令第一条第一項第二号に掲げる表（単体資本バッファー比率を指標とする区分）の資本バッファー
非対象区分に該当する（同令は未符号化）。 -/
@[provision "10/2/1", term "同項第二号に掲げる表の資本バッファー非対象区分" context "第一項第一号に掲げる表の非対象区分、同項第二号に掲げる表の資本バッファー非対象区分"
    en "capital buffer non-target category of the table listed in item 2 of that paragraph (non-consolidated)" status "external"]
def «区分等を定める命令第一条第一項第二号の資本バッファー非対象区分» (s : «第十条_単体の自己資本の充実の状況の区分») :
    Prop :=
  s.«第十条_単体資本バッファー非対象区分に該当する» = true

instance (s : «第十条_単体の自己資本の充実の状況の区分») :
    Decidable («区分等を定める命令第一条第一項第二号の資本バッファー非対象区分» s) := by
  unfold «区分等を定める命令第一条第一項第二号の資本バッファー非対象区分»; infer_instance

-- PLACEHOLDER 412M50000042039:1/1/3 «区分等を定める命令第一条第一項第三号のレバレッジ非対象区分»
/-- 区分等を定める命令第一条第一項第三号に掲げる表（単体レバレッジ比率を指標とする区分）のレバレッジ非対象区分
に該当する（同令は未符号化）。 -/
@[provision "10/2/1", term "同項第三号に掲げる表のレバレッジ非対象区分" context "第一項第一号に掲げる表の非対象区分、同項第二号に掲げる表の資本バッファー非対象区分、同項第三号に掲げる表のレバレッジ非対象区分"
    en "leverage non-target category of the table listed in item 3 of that paragraph (non-consolidated)" status "external"]
def «区分等を定める命令第一条第一項第三号のレバレッジ非対象区分» (s : «第十条_単体の自己資本の充実の状況の区分») :
    Prop :=
  s.«第十条_単体レバレッジ非対象区分に該当する» = true

instance (s : «第十条_単体の自己資本の充実の状況の区分») :
    Decidable («区分等を定める命令第一条第一項第三号のレバレッジ非対象区分» s) := by
  unfold «区分等を定める命令第一条第一項第三号のレバレッジ非対象区分»; infer_instance

-- PLACEHOLDER 412M50000042039:1/1/4 «区分等を定める命令第一条第一項第四号のレバレッジ・バッファー非対象区分»
/-- 区分等を定める命令第一条第一項第四号に掲げる表（単体レバレッジ・バッファー比率を指標とする区分）の
レバレッジ・バッファー非対象区分に該当する（同令は未符号化）。 -/
@[provision "10/2/1", term "同項第四号に掲げる表のレバレッジ・バッファー非対象区分" context "第一項第一号に掲げる表の非対象区分、同項第二号に掲げる表の資本バッファー非対象区分、同項第三号に掲げる表のレバレッジ非対象区分及び同項第四号に掲げる表のレバレッジ・バッファー非対象区分"
    en "leverage buffer non-target category of the table listed in item 4 of that paragraph (non-consolidated)" status "external"]
def «区分等を定める命令第一条第一項第四号のレバレッジ・バッファー非対象区分»
    (s : «第十条_単体の自己資本の充実の状況の区分») : Prop :=
  s.«第十条_単体レバレッジ・バッファー非対象区分に該当する» = true

instance (s : «第十条_単体の自己資本の充実の状況の区分») :
    Decidable («区分等を定める命令第一条第一項第四号のレバレッジ・バッファー非対象区分» s) := by
  unfold «区分等を定める命令第一条第一項第四号のレバレッジ・バッファー非対象区分»; infer_instance

-- PLACEHOLDER 412M50000042039:1/2/1 «区分等を定める命令第一条第二項第一号の非対象区分»
/-- 区分等を定める命令第一条第二項第一号に掲げる表（連結自己資本比率を指標とする区分）の非対象区分に
該当する（同令は未符号化）。 -/
@[provision "10/2/1", term "同条第二項第一号に掲げる表の非対象区分"
    en "non-target category of the table listed in paragraph 2, item 1 of that Article" status "external"]
def «区分等を定める命令第一条第二項第一号の非対象区分» (s : «第十条_連結の自己資本の充実の状況の区分») : Prop :=
  s.«第十条_連結自己資本比率の非対象区分に該当する» = true

instance (s : «第十条_連結の自己資本の充実の状況の区分») :
    Decidable («区分等を定める命令第一条第二項第一号の非対象区分» s) := by
  unfold «区分等を定める命令第一条第二項第一号の非対象区分»; infer_instance

-- PLACEHOLDER 412M50000042039:1/2/2 «区分等を定める命令第一条第二項第二号の資本バッファー非対象区分»
/-- 区分等を定める命令第一条第二項第二号に掲げる表（連結資本バッファー比率を指標とする区分）の資本バッファー
非対象区分に該当する（同令は未符号化）。 -/
@[provision "10/2/1", term "同項第二号に掲げる表の資本バッファー非対象区分" context "同条第二項第一号に掲げる表の非対象区分、同項第二号に掲げる表の資本バッファー非対象区分"
    en "capital buffer non-target category of the table listed in item 2 of that paragraph (consolidated)" status "external"]
def «区分等を定める命令第一条第二項第二号の資本バッファー非対象区分» (s : «第十条_連結の自己資本の充実の状況の区分») :
    Prop :=
  s.«第十条_連結資本バッファー非対象区分に該当する» = true

instance (s : «第十条_連結の自己資本の充実の状況の区分») :
    Decidable («区分等を定める命令第一条第二項第二号の資本バッファー非対象区分» s) := by
  unfold «区分等を定める命令第一条第二項第二号の資本バッファー非対象区分»; infer_instance

-- PLACEHOLDER 412M50000042039:1/2/3 «区分等を定める命令第一条第二項第三号のレバレッジ非対象区分»
/-- 区分等を定める命令第一条第二項第三号に掲げる表（連結レバレッジ比率を指標とする区分）のレバレッジ非対象区分
に該当する（同令は未符号化）。 -/
@[provision "10/2/1", term "同項第三号に掲げる表のレバレッジ非対象区分" context "同条第二項第一号に掲げる表の非対象区分、同項第二号に掲げる表の資本バッファー非対象区分、同項第三号に掲げる表のレバレッジ非対象区分"
    en "leverage non-target category of the table listed in item 3 of that paragraph (consolidated)" status "external"]
def «区分等を定める命令第一条第二項第三号のレバレッジ非対象区分» (s : «第十条_連結の自己資本の充実の状況の区分») :
    Prop :=
  s.«第十条_連結レバレッジ非対象区分に該当する» = true

instance (s : «第十条_連結の自己資本の充実の状況の区分») :
    Decidable («区分等を定める命令第一条第二項第三号のレバレッジ非対象区分» s) := by
  unfold «区分等を定める命令第一条第二項第三号のレバレッジ非対象区分»; infer_instance

-- PLACEHOLDER 412M50000042039:1/2/4 «区分等を定める命令第一条第二項第四号のレバレッジ・バッファー非対象区分»
/-- 区分等を定める命令第一条第二項第四号に掲げる表（連結レバレッジ・バッファー比率を指標とする区分）の
レバレッジ・バッファー非対象区分に該当する（同令は未符号化）。 -/
@[provision "10/2/1", term "同項第四号に掲げる表のレバレッジ・バッファー非対象区分" context "同条第二項第一号に掲げる表の非対象区分、同項第二号に掲げる表の資本バッファー非対象区分、同項第三号に掲げる表のレバレッジ非対象区分及び同項第四号に掲げる表のレバレッジ・バッファー非対象区分"
    en "leverage buffer non-target category of the table listed in item 4 of that paragraph (consolidated)" status "external"]
def «区分等を定める命令第一条第二項第四号のレバレッジ・バッファー非対象区分»
    (s : «第十条_連結の自己資本の充実の状況の区分») : Prop :=
  s.«第十条_連結レバレッジ・バッファー非対象区分に該当する» = true

instance (s : «第十条_連結の自己資本の充実の状況の区分») :
    Decidable («区分等を定める命令第一条第二項第四号のレバレッジ・バッファー非対象区分» s) := by
  unfold «区分等を定める命令第一条第二項第四号のレバレッジ・バッファー非対象区分»; infer_instance

/-- 第一号: 当該申請をした銀行の自己資本の充実の状況が、区分等を定める命令第一条第一項第一号〜第四号に掲げる
表の非対象区分、資本バッファー非対象区分、レバレッジ非対象区分及びレバレッジ・バッファー非対象区分に該当し、
かつ、当該申請をした銀行及びその子会社等の自己資本の充実の状況が同条第二項第一号〜第四号に掲げる表の同じ
区分に該当する。 -/
@[provision "10/2/1", term "当該申請をした銀行の自己資本の充実の状況が銀行法第二十六条第二項に規定する区分等を定める命令第一条第一項第一号に掲げる表の非対象区分、同項第二号に掲げる表の資本バッファー非対象区分、同項第三号に掲げる表のレバレッジ非対象区分及び同項第四号に掲げる表のレバレッジ・バッファー非対象区分に該当し、かつ、当該申請をした銀行及びその子会社等の自己資本の充実の状況が同条第二項第一号に掲げる表の非対象区分、同項第二号に掲げる表の資本バッファー非対象区分、同項第三号に掲げる表のレバレッジ非対象区分及び同項第四号に掲げる表のレバレッジ・バッファー非対象区分に該当する" en "the state of capital adequacy of the applicant bank, and of the applicant bank and its subsidiaries, etc., falls under the non-target categories of the tables listed in the Order on Categories"]
def «第十条第二項第一号_自己資本の充実の状況が非対象区分等に該当する» (w : «自己資本の充実の状況の区分の事実»)
    («銀行» : Ref «民法».«人») : Prop :=
  «区分等を定める命令第一条第一項第一号の非対象区分» (w.«単体の自己資本の充実の状況の区分» «銀行») ∧
  «区分等を定める命令第一条第一項第二号の資本バッファー非対象区分» (w.«単体の自己資本の充実の状況の区分» «銀行») ∧
  «区分等を定める命令第一条第一項第三号のレバレッジ非対象区分» (w.«単体の自己資本の充実の状況の区分» «銀行») ∧
  «区分等を定める命令第一条第一項第四号のレバレッジ・バッファー非対象区分»
    (w.«単体の自己資本の充実の状況の区分» «銀行») ∧
  «区分等を定める命令第一条第二項第一号の非対象区分» (w.«連結の自己資本の充実の状況の区分» «銀行») ∧
  «区分等を定める命令第一条第二項第二号の資本バッファー非対象区分» (w.«連結の自己資本の充実の状況の区分» «銀行») ∧
  «区分等を定める命令第一条第二項第三号のレバレッジ非対象区分» (w.«連結の自己資本の充実の状況の区分» «銀行») ∧
  «区分等を定める命令第一条第二項第四号のレバレッジ・バッファー非対象区分»
    (w.«連結の自己資本の充実の状況の区分» «銀行»)

instance (w : «自己資本の充実の状況の区分の事実») (b : Ref «民法».«人») :
    Decidable («第十条第二項第一号_自己資本の充実の状況が非対象区分等に該当する» w b) := by
  unfold «第十条第二項第一号_自己資本の充実の状況が非対象区分等に該当する»; infer_instance

/-- 第一号: 当該委託契約の締結が当該申請をした銀行の経営の健全性確保に資すると認められるものである場合を
除き、自己資本の充実の状況が非対象区分等に該当するものであること。 -/
@[provision "10/2/1", term "当該委託契約の締結が当該申請をした銀行の経営の健全性確保に資すると認められるものである場合を除き、当該申請をした銀行の自己資本の充実の状況が銀行法第二十六条第二項に規定する区分等を定める命令第一条第一項第一号に掲げる表の非対象区分、同項第二号に掲げる表の資本バッファー非対象区分、同項第三号に掲げる表のレバレッジ非対象区分及び同項第四号に掲げる表のレバレッジ・バッファー非対象区分に該当し、かつ、当該申請をした銀行及びその子会社等の自己資本の充実の状況が同条第二項第一号に掲げる表の非対象区分、同項第二号に掲げる表の資本バッファー非対象区分、同項第三号に掲げる表のレバレッジ非対象区分及び同項第四号に掲げる表のレバレッジ・バッファー非対象区分に該当するものであること" en "standard 1: unless the conclusion contributes to sound management, the applicant's capital adequacy falls under the non-target categories"]
def «第十条第二項第一号の基準» (w : «第十条の申請の事実») («銀行» : Ref «民法».«人»)
    («委託契約» : Ref «第八条第三項の委託契約») : Prop :=
  «第十条第二項第一号_経営の健全性確保に資すると認められる» w «委託契約» ∨
  «第十条第二項第一号_自己資本の充実の状況が非対象区分等に該当する» w.«to自己資本の充実の状況の区分の事実» «銀行»

instance (w : «第十条の申請の事実») (b : Ref «民法».«人») (k : Ref «第八条第三項の委託契約») :
    Decidable («第十条第二項第一号の基準» w b k) := by
  unfold «第十条第二項第一号の基準»; infer_instance

/-- 第二号イ: 外国銀行代理業者が、委託業務を遂行するために必要と認められる財産的基礎を有する者であること
（判断を要する事項）。 -/
@[provision "10/2/2/1", term "当該委託契約に係る業務（以下この条及び次条第三項において「委託業務」という。）を遂行するために必要と認められる財産的基礎を有する者であること" en "is a person with a financial basis found necessary to perform the business pertaining to the entrustment contract (\"entrusted business\")"]
def «第十条第二項第二号イ» (w : «第十条の申請の事実») («委託契約» : Ref «第八条第三項の委託契約») : Prop :=
  w.«第十条_委託業務を遂行するために必要と認められる財産的基礎を有する»
    («第十条_外国銀行代理業者» w «委託契約») «委託契約» = true

instance (w : «第十条の申請の事実») (k : Ref «第八条第三項の委託契約») : Decidable («第十条第二項第二号イ» w k) := by
  unfold «第十条第二項第二号イ»; infer_instance

/-- 第二号ロ: 外国銀行代理業者が、人的構成等に照らして、委託業務を的確、公正かつ効率的に遂行するために必要な
能力を有し、かつ、社会的信用を有する者であること（判断を要する事項）。 -/
@[provision "10/2/2/2", term "人的構成等に照らして、委託業務を的確、公正かつ効率的に遂行するために必要な能力を有し、かつ、社会的信用を有する者であること" en "is a person who, in light of its personnel composition, etc., has the ability necessary to perform the entrusted business properly, fairly and efficiently, and has social credibility"]
def «第十条第二項第二号ロ» (w : «第十条の申請の事実») («委託契約» : Ref «第八条第三項の委託契約») : Prop :=
  w.«第十条_委託業務を的確公正かつ効率的に遂行するために必要な能力を有する»
      («第十条_外国銀行代理業者» w «委託契約») «委託契約» = true ∧
  w.«第十条_外国銀行代理業者が社会的信用を有する» («第十条_外国銀行代理業者» w «委託契約») = true

instance (w : «第十条の申請の事実») (k : Ref «第八条第三項の委託契約») : Decidable («第十条第二項第二号ロ» w k) := by
  unfold «第十条第二項第二号ロ»; infer_instance

/-- 第二号ハ: 外国銀行代理業者が、他に業務を営むことによりその委託業務を適正かつ確実に営むことにつき支障を
及ぼすおそれがあると認められない者であること（判断を要する事項）。 -/
@[provision "10/2/2/3", term "他に業務を営むことによりその委託業務を適正かつ確実に営むことにつき支障を及ぼすおそれがあると認められない者であること" en "is a person not found likely, by conducting other business, to hinder the proper and secure conduct of the entrusted business"]
def «第十条第二項第二号ハ» (w : «第十条の申請の事実») («委託契約» : Ref «第八条第三項の委託契約») : Prop :=
  w.«第十条_他に業務を営むことにより委託業務に支障を及ぼすおそれがあると認められる»
    («第十条_外国銀行代理業者» w «委託契約») «委託契約» = false

instance (w : «第十条の申請の事実») (k : Ref «第八条第三項の委託契約») : Decidable («第十条第二項第二号ハ» w k) := by
  unfold «第十条第二項第二号ハ»; infer_instance

/-- 第二号: 当該委託契約の締結の相手方（外国銀行代理業者）が次に掲げる全ての要件（イ〜ハ）を満たすこと。 -/
@[provision "10/2/2", term "当該委託契約の締結の相手方（以下この条及び次条第三項において「外国銀行代理業者」という。）が次に掲げる全ての要件を満たすこと" en "standard 2: the counterparty (\"foreign bank agent\") satisfies all of the following requirements"]
def «第十条第二項第二号の基準» (w : «第十条の申請の事実») («委託契約» : Ref «第八条第三項の委託契約») : Prop :=
  «第十条第二項第二号イ» w «委託契約» ∧ «第十条第二項第二号ロ» w «委託契約» ∧ «第十条第二項第二号ハ» w «委託契約»

instance (w : «第十条の申請の事実») (k : Ref «第八条第三項の委託契約») :
    Decidable («第十条第二項第二号の基準» w k) := by
  unfold «第十条第二項第二号の基準»; infer_instance

/-- 第三号: 当該申請をした銀行が当該外国銀行代理業者の委託業務の健全かつ適切な運営を確保するための措置を講ずる
ことができること（判断を要する事項）。 -/
@[provision "10/2/3", term "当該申請をした銀行が当該外国銀行代理業者の委託業務の健全かつ適切な運営を確保するための措置を講ずることができること"
    en "standard 3: the applicant bank is able to take measures to ensure the sound and appropriate operation of the foreign bank agent's entrusted business"]
def «第十条第二項第三号の基準» (w : «第十条の申請の事実») («銀行» : Ref «民法».«人»)
    («委託契約» : Ref «第八条第三項の委託契約») : Prop :=
  «銀行法».«銀行» w.«to銀行の事実» «銀行» ∧
  w.«第十条_委託業務の健全かつ適切な運営を確保するための措置を講ずることができる» «銀行» «委託契約» = true

instance (w : «第十条の申請の事実») (b : Ref «民法».«人») (k : Ref «第八条第三項の委託契約») :
    Decidable («第十条第二項第三号の基準» w b k) := by
  unfold «第十条第二項第三号の基準»; infer_instance

/-- 第二項各号: 次に掲げる基準（第一号〜第三号）のすべてに適合する。 -/
@[provision "10/2", term "次に掲げる基準に適合する" en "conforms to the following standards"]
def «第十条第二項の基準に適合する» (w : «第十条の申請の事実») («銀行» : Ref «民法».«人»)
    («委託契約» : Ref «第八条第三項の委託契約») : Prop :=
  «第十条第二項第一号の基準» w «銀行» «委託契約» ∧ «第十条第二項第二号の基準» w «委託契約» ∧
  «第十条第二項第三号の基準» w «銀行» «委託契約»

instance (w : «第十条の申請の事実») (b : Ref «民法».«人») (k : Ref «第八条第三項の委託契約») :
    Decidable («第十条第二項の基準に適合する» w b k) := by
  unfold «第十条第二項の基準に適合する»; infer_instance

/-- 第二項: 金融庁長官等は、前項の規定による委託契約の締結の認可の申請があつたときは、次に掲げる基準に適合する
かどうかを審査するものとする。期限の定めはない。申請書の提出を受けた金融庁長官等が負い、特定の者に対して負う
ものではない。 -/
@[provision "10/2", term "金融庁長官等は、前項の規定による委託契約の締結の認可の申請があつたときは、次に掲げる基準に適合するかどうかを審査するものとする" en "when an application for authorization of the conclusion of an entrustment contract has been filed, the Commissioner of the Financial Services Agency, etc. is to examine whether it conforms to the following standards"]
def «第十条第二項の審査義務» (w : «第十条の申請の事実») («銀行» : Ref «民法».«人»)
    («委託契約» : Ref «第八条第三項の委託契約») («認可申請書» : Ref «施行規則第十条の認可申請書») :
    Option (Duty «民法».«人» «国家行政組織法».«行政機関») :=
  if «第十条第二項_締結の認可の申請があつた» w «銀行» «委託契約» «認可申請書» then
    some { obligor := .organ («第十条_審査をする者» w «認可申請書»), owedTo := .none, deadline := .continuing }
  else none

/-- 第二項の義務を満たす: 各号の基準に適合するかどうかを審査した（義務が生じない場合を含む。）。 -/
@[provision "10/2"]
def «第十条第二項の審査義務を満たす» (w : «第十条の申請の事実») («銀行» : Ref «民法».«人»)
    («委託契約» : Ref «第八条第三項の委託契約») («認可申請書» : Ref «施行規則第十条の認可申請書») : Prop :=
  ∀ _d ∈ («第十条第二項の審査義務» w «銀行» «委託契約» «認可申請書»).toList,
    w.«第十条第二項の基準に適合するかどうかを審査した» «認可申請書» = true

instance (w : «第十条の申請の事実») (b : Ref «民法».«人») (k : Ref «第八条第三項の委託契約»)
    (a : Ref «施行規則第十条の認可申請書») :
    Decidable («第十条第二項の審査義務を満たす» w b k a) := by
  unfold «第十条第二項の審査義務を満たす»; infer_instance

/-! ## 第三項 -/

/-- 第三項: 前項第二号に掲げる基準に適合するか審査をするときは、第三十四条の三十七各号に掲げる事項に配慮する
ものとする。前項の審査をする金融庁長官等の義務であり、期限の定めはない。 -/
@[provision "10/3", term "前項第二号に掲げる基準に適合するか審査をするときは、第三十四条の三十七各号に掲げる事項に配慮するものとする" en "when examining conformity to the standard in item 2 of the preceding paragraph, consideration is to be given to the matters listed in the items of Article 34-37"]
def «第十条第三項の配慮義務» (w : «第十条の申請の事実») («銀行» : Ref «民法».«人»)
    («委託契約» : Ref «第八条第三項の委託契約») («認可申請書» : Ref «施行規則第十条の認可申請書») :
    Option (Duty «民法».«人» «国家行政組織法».«行政機関») :=
  «第十条第二項の審査義務» w «銀行» «委託契約» «認可申請書»

/-- 第三項の義務を満たす: 第三十四条の三十七各号に掲げる事項に配慮した（義務が生じない場合を含む。）。 -/
@[provision "10/3"]
def «第十条第三項の配慮義務を満たす» (w : «第十条の申請の事実») («銀行» : Ref «民法».«人»)
    («委託契約» : Ref «第八条第三項の委託契約») («認可申請書» : Ref «施行規則第十条の認可申請書») : Prop :=
  ∀ _d ∈ («第十条第三項の配慮義務» w «銀行» «委託契約» «認可申請書»).toList,
    w.«第十条第三項_第三十四条の三十七各号に掲げる事項に配慮した» «認可申請書» = true

instance (w : «第十条の申請の事実») (b : Ref «民法».«人») (k : Ref «第八条第三項の委託契約»)
    (a : Ref «施行規則第十条の認可申請書») :
    Decidable («第十条第三項の配慮義務を満たす» w b k a) := by
  unfold «第十条第三項の配慮義務を満たす»; infer_instance

/-! ## 第四項 -/

/-- 第四項: 金融庁長官等に、第一項の規定による委託契約の終了の認可の申請があつた（第一項の申請者が、終了の認可
について、その認可申請書を金融庁長官等に提出した。）。 -/
@[provision "10/4", term "第一項の規定による委託契約の終了の認可の申請があつた" en "an application for authorization of the termination of an entrustment contract has been filed under paragraph 1"]
def «第十条第四項_終了の認可の申請があつた» (w : «第十条の申請の事実») («銀行» : Ref «民法».«人»)
    («委託契約» : Ref «第八条第三項の委託契約») («認可申請書» : Ref «施行規則第十条の認可申請書») : Prop :=
  w.«第十条_認可を受けようとする行為» «委託契約» = .«終了» ∧
  «第十条第一項の申請者» w «銀行» «委託契約» ∧
  «第十条第一項の認可申請書を提出した» w «委託契約» «認可申請書»

instance (w : «第十条の申請の事実») (b : Ref «民法».«人») (k : Ref «第八条第三項の委託契約»)
    (a : Ref «施行規則第十条の認可申請書») :
    Decidable («第十条第四項_終了の認可の申請があつた» w b k a) := by
  unfold «第十条第四項_終了の認可の申請があつた»; infer_instance

/-- 第四項: 当該外国銀行代理業者の委託業務に関する顧客に係る取引が当該申請をした銀行の他の営業所又は他の
金融機関等へ支障なく引き継がれる等、当該顧客に著しい影響を及ぼさないものである（判断を要する事項）。 -/
@[provision "10/4", term "当該外国銀行代理業者の委託業務に関する顧客に係る取引が当該申請をした銀行の他の営業所又は他の金融機関等へ支障なく引き継がれる等、当該外国銀行代理業者の委託業務に関する顧客に著しい影響を及ぼさないものである"
    en "the termination does not significantly affect the customers of the foreign bank agent's entrusted business, e.g. because their transactions are taken over without hindrance by other offices of the applicant bank or other financial institutions, etc." status "open"]
def «第十条第四項_顧客に著しい影響を及ぼさない» (w : «第十条の申請の事実»)
    («委託契約» : Ref «第八条第三項の委託契約») : Prop :=
  w.«第十条第四項_委託業務に関する顧客に著しい影響を及ぼさない» «委託契約» = true

instance (w : «第十条の申請の事実») (k : Ref «第八条第三項の委託契約») :
    Decidable («第十条第四項_顧客に著しい影響を及ぼさない» w k) := by
  unfold «第十条第四項_顧客に著しい影響を及ぼさない»; infer_instance

/-- 第四項: 金融庁長官等は、第一項の規定による委託契約の終了の認可の申請があつたときは、当該外国銀行代理業者の
委託業務に関する顧客に著しい影響を及ぼさないものであるかどうかを審査するものとする。期限の定めはない。申請書の
提出を受けた金融庁長官等が負い、特定の者に対して負うものではない。 -/
@[provision "10/4", term "金融庁長官等は、第一項の規定による委託契約の終了の認可の申請があつたときは、当該外国銀行代理業者の委託業務に関する顧客に係る取引が当該申請をした銀行の他の営業所又は他の金融機関等へ支障なく引き継がれる等、当該外国銀行代理業者の委託業務に関する顧客に著しい影響を及ぼさないものであるかどうかを審査するものとする" en "when an application for authorization of the termination of an entrustment contract has been filed, the Commissioner of the Financial Services Agency, etc. is to examine whether the termination does not significantly affect the customers of the foreign bank agent's entrusted business"]
def «第十条第四項の審査義務» (w : «第十条の申請の事実») («銀行» : Ref «民法».«人»)
    («委託契約» : Ref «第八条第三項の委託契約») («認可申請書» : Ref «施行規則第十条の認可申請書») :
    Option (Duty «民法».«人» «国家行政組織法».«行政機関») :=
  if «第十条第四項_終了の認可の申請があつた» w «銀行» «委託契約» «認可申請書» then
    some { obligor := .organ («第十条_審査をする者» w «認可申請書»), owedTo := .none, deadline := .continuing }
  else none

/-- 第四項の義務を満たす: 顧客に著しい影響を及ぼさないものであるかどうかを審査した（義務が生じない場合を
含む。）。 -/
@[provision "10/4"]
def «第十条第四項の審査義務を満たす» (w : «第十条の申請の事実») («銀行» : Ref «民法».«人»)
    («委託契約» : Ref «第八条第三項の委託契約») («認可申請書» : Ref «施行規則第十条の認可申請書») : Prop :=
  ∀ _d ∈ («第十条第四項の審査義務» w «銀行» «委託契約» «認可申請書»).toList,
    w.«第十条第四項_顧客に著しい影響を及ぼさないかどうかを審査した» «認可申請書» = true

instance (w : «第十条の申請の事実») (b : Ref «民法».«人») (k : Ref «第八条第三項の委託契約»)
    (a : Ref «施行規則第十条の認可申請書») :
    Decidable («第十条第四項の審査義務を満たす» w b k a) := by
  unfold «第十条第四項の審査義務を満たす»; infer_instance

end «銀行法施行規則»
