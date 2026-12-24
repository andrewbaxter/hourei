import Horei
import Law.L129AC0000000089.Persons
import Law.L323AC0000000120.Organs
import Law.L410AC1000000130.Organs
import Law.L356AC0000000059.Art2
import Law.L356AC0000000059.Art16_2
import Law.L356AC0000000059.Art16_4
import Law.L357M50000040010.Art17_4_3

/-! # 銀行法施行規則 第十七条の五の二（他業銀行業高度化等会社を子会社とすること等についての認可の申請等）

第一項（銀行が認可申請書に添付すべき書面）、第二項（金融庁長官の審査基準）、第三項・第四項
（法第十六条の二第五項ただし書、同条第十三項において準用する同条第四項及び同条第十六項の認可への
準用）、第五項（議決権についての法第二条第十一項の準用）を符号化する。

読み方（関係による符号化。`Horei.Relation`）:

* 申請をする銀行と認可に係る会社は人（`Ref «民法».«人»`）、認可の申請は実体
  （`«第十七条の五の二の認可の申請»`）である。規定は状況、申請銀行（`«申請銀行»`）と申請を受け取る。
  その銀行がその申請により認可を受けようとすることは銀行と申請の間の事実、認可の根拠、認可に係る会社、
  取得の方法、申請書の提出、添付した各書面、審査をしたこと、第二項各号の判断は申請の事実とする
  （旧符号化の `«認可申請»` の記録は、主体・関係者・法第十六条の四の事実を一の値に持たせていた。）。
* 申請の対象となる取得・保有・子会社化は将来の状態なので、規定は申請時の状況 `w`
  （`«第十七条の五の二の事実»`）と認可後の状況 `«認可後»`（`«第十七条の五の二の会社の事実»`。法第十六条の四の
  事実と第十七条の四の三の事実を併せたもの）の二つを受け取る。同じ `Ref` は両方の状況で同じ者である。
  子会社（法第二条第八項）、議決権の数（同条第十一項、本条第五項により準用）、会社の類型は認可後の状況で
  判断する（旧符号化と同じ。）。
* 基準議決権数は法第十六条の四第一項の「国内の会社の総株主等の議決権に百分の五を乗じて得た議決権の数」であり、
  同条の `«合算してその基準議決権数を超える»` による。「当該銀行若しくはその子会社」は法第十六条の二の
  `«当該銀行又はその子会社»`（第二条の子会社の一覧）による（旧 `«銀行及びその子会社の番号»` はなくなつた。）。
* 法第十六条の二第一項第十五号に掲げる会社（銀行業高度化等会社）は同号の定義に、会社であること（「…業務を営む
  会社」）を併せて判断する。法第十六条の四第一項の国内の会社は同条の定義、第十七条の四の三に規定する会社は
  同条の `«第十七条の四の三_一定の銀行業高度化等会社»`（当該銀行と当該会社について）で判断する（本条の文言に
  ない「第十七条の四の三に規定する会社」の補助定義は他業銀行業高度化等会社の定義に畳み込んだ。）。外国の会社は法第十六条の二の `«外国の会社»` による。
* 他業銀行業高度化等会社は第十七条の五第三項の定義であるが、同条は本条を import するため
  （循環）、その文言どおりこれらから組み立てる（PLACEHOLDER 357M50000040010:17_5/3）。
* 第五号の「国内の会社の議決権を合算してその基準議決権数を超えて保有することとなる」は、認可後の状況の人
  （`«この状況の人»`）のうち、認可後は超えて保有し申請時は超えて保有していない国内の会社があることとする。
* 株式交換により・株式交付によりは、第二号ハ・ニがそれぞれ述べる場合であるかの二つの事実とする（文言にない
  「その他」の値は置かない。）。
* 添付書面は書面ごとに添付したかを申請の事実として問う。第二項各号の基準は判断を要する事項であり、
  `status "open"` の入力とする。
* 本条は提出先と審査をする者を金融庁長官と名指すので、提出義務は申請銀行が金融庁長官
  （`«金融庁設置法».«金融庁長官»`）に対して負い、審査義務は金融庁長官が申請銀行に対して負う。いずれも期限の
  定めがないので `.continuing` とする。
* 旧符号化の `lint: allow duplicate-field 17_5_2/2`（第三十四条の十九の二の «銀行業の高度化等に資すると
  見込まれる» は銀行持株会社の申請について「子会社である銀行の営む銀行業」の高度化等に資するかを問うもので、
  本条第二項第六号の「申請銀行の営む銀行業」とは別の申請・別の銀行についての別の判断である。）は、同条が
  未移行のため報告されないので外した。 -/


open Horei «銀行法»

namespace «銀行法施行規則»

instrument "357M50000040010" "357M50000040010_20260930_508M60000002086" "府省令" "銀行法施行規則"

/-! ## 申請に関する事実 -/

/-- 第一項・第三項・第四項: 申請する認可の根拠。 -/
@[provision "17_5_2/1"]
inductive «認可の根拠» where
  /-- 第一項: 他業銀行業高度化等会社の議決権を基準議決権数を超えて取得し若しくは保有すること
  又は外国の銀行業高度化等会社を子会社とすることについての認可（法第十六条の二第四項）。 -/
  | «取得又は子会社化の認可»
  /-- 第三項: 法第十六条の二第五項ただし書の認可（引き続き保有し、又は引き続き子会社とすること）。 -/
  | «法第十六条の二第五項ただし書の認可»
  /-- 第四項: 法第十六条の二第十三項において準用する同条第四項の認可。 -/
  | «法第十六条の二第十三項において準用する同条第四項の認可»
  /-- 第四項: 法第十六条の二第十六項の認可。 -/
  | «法第十六条の二第十六項の認可»
  deriving Repr, DecidableEq
attribute [provision "17_5_2/1", term "当該銀行若しくはその子会社が合算して他業銀行業高度化等会社の議決権をその基準議決権数を超えて取得し、若しくは保有すること又は外国の銀行業高度化等会社（法第十六条の二第一項第十五号に掲げる会社をいう。以下この条、第五章及び第三十五条第一項第九号において同じ。）を子会社とすることについての認可" en "authorization for acquiring or holding voting rights of an other-business banking advancement company in excess of the base number, or making a foreign banking advancement company a subsidiary"] «銀行法施行規則».«認可の根拠».«取得又は子会社化の認可»
attribute [provision "17_5_2/3", term "法第十六条の二第五項ただし書の認可" en "authorization under the proviso of Article 16-2(5) of the Act"] «銀行法施行規則».«認可の根拠».«法第十六条の二第五項ただし書の認可»
attribute [provision "17_5_2/4", term "法第十六条の二第十三項において準用する同条第四項の認可" en "authorization under Article 16-2(4) of the Act as applied mutatis mutandis under paragraph 13 of that Article"] «銀行法施行規則».«認可の根拠».«法第十六条の二第十三項において準用する同条第四項の認可»
attribute [provision "17_5_2/4", term "同条第十六項の認可" en "authorization under paragraph 16 of that Article"] «銀行法施行規則».«認可の根拠».«法第十六条の二第十六項の認可»

/-- 第一項第二号ハ・ニ: 議決権の取得又は子会社化の方法。 -/
@[provision "17_5_2/1/2/3"]
inductive «取得の方法» where
  /-- 株式交換による。 -/
  | «株式交換»
  /-- 株式交付による。 -/
  | «株式交付»
  deriving Repr, DecidableEq
attribute [provision "17_5_2/1/2/3", term "株式交換" context "株式交換により" en "share exchange"] «銀行法施行規則».«取得の方法».«株式交換»
attribute [provision "17_5_2/1/2/4", term "株式交付" context "株式交付により" en "share delivery"] «銀行法施行規則».«取得の方法».«株式交付»

/-- 第一項・第二項: 銀行がする、本条の認可（他業銀行業高度化等会社を子会社とすること等についての認可）に
ついての一の申請。 -/
@[provision "17_5_2/1", term "認可申請書" en "application for authorization", entity]
structure «第十七条の五の二の認可の申請» where
  deriving Repr, DecidableEq

/-- 子会社・議決権・会社の類型の判断に必要な、ある時点の事実（法第十六条の四の事実と第十七条の四の三の事実）。
認可後の状況はこの型で受け取る。 -/
@[provision "17_5_2/1", situation]
structure «第十七条の五の二の会社の事実» extends «銀行法».«第十六条の四の事実», «第十七条の四の三の事実» where

/-- 第十七条の五の二の認可の申請に関する事実（申請時の状況）。 -/
@[provision "17_5_2", situation]
structure «第十七条の五の二の事実» extends «第十七条の五の二の会社の事実» where
  /-- 第一項: その銀行がその申請により本条の認可を受けようとするか。 -/
  «第十七条の五の二_認可を受けようとする» :
    («銀行» : Ref «民法».«人») → («申請» : Ref «第十七条の五の二の認可の申請») → Bool
  /-- その申請が求める認可の根拠。 -/
  «第十七条の五の二_認可の根拠» : Ref «第十七条の五の二の認可の申請» → «認可の根拠»
  /-- その申請に係る会社（当該認可に係る会社）。 -/
  «第十七条の五の二_認可に係る会社» : Ref «第十七条の五の二の認可の申請» → Ref «民法».«人»
  /-- 第一項第二号ハ: 株式交換により取得し若しくは保有しようとし、又は子会社としようとするか。 -/
  «第十七条の五の二_株式交換により» : Ref «第十七条の五の二の認可の申請» → Bool
  /-- 第一項第二号ニ: 株式交付により取得し若しくは保有しようとし、又は子会社としようとするか。 -/
  «第十七条の五の二_株式交付により» : Ref «第十七条の五の二の認可の申請» → Bool
  /-- 第一項: 認可申請書を金融庁長官に提出したか。 -/
  «第十七条の五の二_認可申請書を金融庁長官に提出した» : Ref «第十七条の五の二の認可の申請» → Bool
  /-- 第一号: 理由書を添付したか。 -/
  «第十七条の五の二_理由書» : Ref «第十七条の五の二の認可の申請» → Bool
  /-- 第二号イ: 当該銀行の最終の貸借対照表、損益計算書、株主資本等変動計算書その他最近における
  業務、財産及び損益の状況を知ることができる書面を添付したか。 -/
  «第十七条の五の二_銀行の業務財産損益の状況を知ることができる書面» : Ref «第十七条の五の二の認可の申請» → Bool
  /-- 第二号ロ: 当該銀行の当該認可後における収支の見込みを記載した書面を添付したか。 -/
  «第十七条の五の二_銀行の認可後の収支の見込みを記載した書面» : Ref «第十七条の五の二の認可の申請» → Bool
  /-- 第二号ハ（１）・ニ（１）: 株主総会の議事録その他必要な手続があつたことを証する書面を添付したか。 -/
  «第十七条の五の二_株主総会の議事録その他必要な手続があつたことを証する書面» :
    Ref «第十七条の五の二の認可の申請» → Bool
  /-- 第二号ハ（２）: 株式交換契約の内容を記載した書面を添付したか。 -/
  «第十七条の五の二_株式交換契約の内容を記載した書面» : Ref «第十七条の五の二の認可の申請» → Bool
  /-- 第二号ハ（３）: 株式交換費用を記載した書面を添付したか。 -/
  «第十七条の五の二_株式交換費用を記載した書面» : Ref «第十七条の五の二の認可の申請» → Bool
  /-- 第二号ニ（２）: 株式交付計画の内容を記載した書面を添付したか。 -/
  «第十七条の五の二_株式交付計画の内容を記載した書面» : Ref «第十七条の五の二の認可の申請» → Bool
  /-- 第二号ニ（３）: 株式交付費用を記載した書面を添付したか。 -/
  «第十七条の五の二_株式交付費用を記載した書面» : Ref «第十七条の五の二の認可の申請» → Bool
  /-- 第三号イ: 当該銀行及びその子会社等につき連結して記載した最終の貸借対照表、損益計算書及び
  株主資本等変動計算書（これらに類する書面を含む。）その他これらの会社の最近における業務、財産
  及び損益の状況を知ることができる書面を添付したか。 -/
  «第十七条の五の二_連結した業務財産損益の状況を知ることができる書面» : Ref «第十七条の五の二の認可の申請» → Bool
  /-- 第三号ロ: 当該認可後における当該銀行及びその子会社等（子会社等となる会社を含む。）の収支
  及び連結自己資本比率の見込みを記載した書面を添付したか。 -/
  «第十七条の五の二_認可後の収支及び連結自己資本比率の見込みを記載した書面» :
    Ref «第十七条の五の二の認可の申請» → Bool
  /-- 第四号イ: 他業銀行業高度化等会社等の名称及び主たる営業所又は事務所の位置を記載した書面を添付したか。 -/
  «第十七条の五の二_会社の名称及び主たる営業所又は事務所の位置を記載した書面» :
    Ref «第十七条の五の二の認可の申請» → Bool
  /-- 第四号ロ: 他業銀行業高度化等会社等の業務の内容及び当該業務を遂行する体制を記載した書面を添付したか。 -/
  «第十七条の五の二_会社の業務の内容及び遂行体制を記載した書面» : Ref «第十七条の五の二の認可の申請» → Bool
  /-- 第四号ハ: 他業銀行業高度化等会社等の最終の貸借対照表、損益計算書及び株主資本等変動計算書
  （これらに類する書面を含む。）その他最近における業務、財産及び損益の状況を知ることができる書面を
  添付したか。 -/
  «第十七条の五の二_会社の業務財産損益の状況を知ることができる書面» : Ref «第十七条の五の二の認可の申請» → Bool
  /-- 第四号ニ: 他業銀行業高度化等会社等の役員（役員が法人であるときは、その職務を行うべき者を
  含む。）の役職名及び氏名又は名称を記載した書面を添付したか。 -/
  «第十七条の五の二_会社の役員の役職名及び氏名又は名称を記載した書面» : Ref «第十七条の五の二の認可の申請» → Bool
  /-- 第五号: 基準議決権数を超えて保有することとなる国内の会社の名称及び業務の内容を記載した書面を
  添付したか。 -/
  «第十七条の五の二_国内の会社の名称及び業務の内容を記載した書面» : Ref «第十七条の五の二の認可の申請» → Bool
  /-- 第六号: その他次項の規定による審査をするため参考となるべき事項を記載した書面を添付したか。 -/
  «第十七条の五の二_審査の参考となるべき事項を記載した書面» : Ref «第十七条の五の二の認可の申請» → Bool
  /-- 第二項: 金融庁長官がその申請について各号の基準に適合するかどうかを審査したか。 -/
  «第十七条の五の二_金融庁長官が審査した» : Ref «第十七条の五の二の認可の申請» → Bool
  /-- 第二項第一号: 申請銀行の資本金の額が他業銀行業高度化等会社等の議決権を取得し、又は保有するに
  足りる十分な額であるか。 -/
  «第十七条の五の二_資本金の額が十分である» : Ref «第十七条の五の二の認可の申請» → Bool
  /-- 第二項第二号: 他業銀行業高度化等会社等に対する出資が全額毀損した場合であつても、申請銀行及びその
  子会社等（当該認可により子会社等となる会社を除く。）の財産及び損益の状況が良好であることが
  見込まれるか。 -/
  «第十七条の五の二_出資が全額毀損しても財産及び損益の状況が良好と見込まれる» :
    Ref «第十七条の五の二の認可の申請» → Bool
  /-- 第二項第三号: 申請銀行の最近における業務、財産及び損益の状況が良好であるか。 -/
  «第十七条の五の二_最近の業務財産損益の状況が良好である» : Ref «第十七条の五の二の認可の申請» → Bool
  /-- 第二項第四号: 申請の時において申請銀行及びその子会社等の収支が良好であるか。 -/
  «第十七条の五の二_申請時の収支が良好である» : Ref «第十七条の五の二の認可の申請» → Bool
  /-- 第二項第四号: 取得若しくは保有し、又は子会社とした後も収支が良好に推移することが見込まれるか。 -/
  «第十七条の五の二_認可後も収支が良好に推移すると見込まれる» : Ref «第十七条の五の二の認可の申請» → Bool
  /-- 第二項第五号: 他業銀行業高度化等会社等がその業務を的確かつ公正に遂行することができるか。 -/
  «第十七条の五の二_会社が業務を的確かつ公正に遂行できる» : Ref «第十七条の五の二の認可の申請» → Bool
  /-- 第二項第六号: 申請銀行の営む銀行業の高度化若しくは申請銀行の利用者の利便の向上又は地域の活性化、
  産業の生産性の向上その他の持続可能な社会の構築に資すると見込まれるか。 -/
  «第十七条の五の二_銀行業の高度化等に資すると見込まれる» : Ref «第十七条の五の二の認可の申請» → Bool
  /-- 第二項第七号: 申請銀行の業務の状況に照らし、認可後も申請銀行の業務の健全かつ適切な運営に支障を
  来す著しいおそれがないと認められるか。 -/
  «第十七条の五の二_健全かつ適切な運営に支障を来す著しいおそれがない» : Ref «第十七条の五の二の認可の申請» → Bool
  /-- 第二項第八号: 取引上の優越的地位を不当に利用して顧客に不利益を与える行為が行われる著しいおそれが
  ないと認められるか。 -/
  «第十七条の五の二_優越的地位の不当利用の著しいおそれがない» : Ref «第十七条の五の二の認可の申請» → Bool
  /-- 第二項第九号: 取引に伴い顧客の利益が不当に害される著しいおそれがないと認められるか。 -/
  «第十七条の五の二_顧客の利益が不当に害される著しいおそれがない» : Ref «第十七条の五の二の認可の申請» → Bool
attribute [provision "17_5_2/1", term "当該銀行若しくはその子会社が合算して他業銀行業高度化等会社の議決権をその基準議決権数を超えて取得し、若しくは保有すること又は外国の銀行業高度化等会社（法第十六条の二第一項第十五号に掲げる会社をいう。以下この条、第五章及び第三十五条第一項第九号において同じ。）を子会社とすることについての認可を受けようとする" en "seeks the authorization for the acquisition, holding or making of a subsidiary"] «銀行法施行規則».«第十七条の五の二の事実».«第十七条の五の二_認可を受けようとする»
attribute [provision "17_5_2/1/4", term "当該認可に係る他業銀行業高度化等会社又は外国の銀行業高度化等会社（次項において「他業銀行業高度化等会社等」という" en "the other-business banking advancement company or foreign banking advancement company to which the authorization pertains (\"other-business banking advancement company, etc.\")"] «銀行法施行規則».«第十七条の五の二の事実».«第十七条の五の二_認可に係る会社»
attribute [provision "17_5_2/1/2/3", term "株式交換により" en "by share exchange"] «銀行法施行規則».«第十七条の五の二の事実».«第十七条の五の二_株式交換により»
attribute [provision "17_5_2/1/2/4", term "株式交付により" en "by share delivery"] «銀行法施行規則».«第十七条の五の二の事実».«第十七条の五の二_株式交付により»
attribute [provision "17_5_2/1", term "金融庁長官に提出" en "submits to the Commissioner of the Financial Services Agency"] «銀行法施行規則».«第十七条の五の二の事実».«第十七条の五の二_認可申請書を金融庁長官に提出した»
attribute [provision "17_5_2/1/1", term "理由書" en "statement of reasons"] «銀行法施行規則».«第十七条の五の二の事実».«第十七条の五の二_理由書»
attribute [provision "17_5_2/1/2/1", term "最終の貸借対照表、損益計算書、株主資本等変動計算書その他最近における業務、財産及び損益の状況を知ることができる書面" en "the latest balance sheet, profit and loss statement, statement of changes in shareholders' equity, etc. and other documents showing the recent state of business, assets and profit and loss"] «銀行法施行規則».«第十七条の五の二の事実».«第十七条の五の二_銀行の業務財産損益の状況を知ることができる書面»
attribute [provision "17_5_2/1/2/2", term "当該認可後における収支の見込みを記載した書面" en "a document stating the projected income and expenditure after the authorization"] «銀行法施行規則».«第十七条の五の二の事実».«第十七条の五の二_銀行の認可後の収支の見込みを記載した書面»
attribute [provision "17_5_2/1/2/3/1", term "株主総会の議事録その他必要な手続があつたことを証する書面" en "the minutes of the shareholders' meeting or other documents proving that the necessary procedures were taken"] «銀行法施行規則».«第十七条の五の二の事実».«第十七条の五の二_株主総会の議事録その他必要な手続があつたことを証する書面»
attribute [provision "17_5_2/1/2/3/2", term "株式交換契約の内容を記載した書面" en "a document stating the contents of the share exchange agreement"] «銀行法施行規則».«第十七条の五の二の事実».«第十七条の五の二_株式交換契約の内容を記載した書面»
attribute [provision "17_5_2/1/2/3/3", term "株式交換費用を記載した書面" en "a document stating the share exchange costs"] «銀行法施行規則».«第十七条の五の二の事実».«第十七条の五の二_株式交換費用を記載した書面»
attribute [provision "17_5_2/1/2/4/2", term "株式交付計画の内容を記載した書面" en "a document stating the contents of the share delivery plan"] «銀行法施行規則».«第十七条の五の二の事実».«第十七条の五の二_株式交付計画の内容を記載した書面»
attribute [provision "17_5_2/1/2/4/3", term "株式交付費用を記載した書面" en "a document stating the share delivery costs"] «銀行法施行規則».«第十七条の五の二の事実».«第十七条の五の二_株式交付費用を記載した書面»
attribute [provision "17_5_2/1/3/1", term "当該銀行及びその子会社等につき連結して記載した最終の貸借対照表、損益計算書及び株主資本等変動計算書（これらに類する書面を含む。）その他これらの会社の最近における業務、財産及び損益の状況を知ることができる書面" en "the latest consolidated balance sheet, profit and loss statement and statement of changes in shareholders' equity (including similar documents) of the bank and its subsidiaries, etc. and other documents showing the recent state of business, assets and profit and loss of these companies"] «銀行法施行規則».«第十七条の五の二の事実».«第十七条の五の二_連結した業務財産損益の状況を知ることができる書面»
attribute [provision "17_5_2/1/3/2", term "当該認可後における当該銀行及びその子会社等（子会社等となる会社を含む。）の収支及び連結自己資本比率の見込みを記載した書面" en "a document stating the projected income and expenditure and consolidated capital adequacy ratio of the bank and its subsidiaries, etc. (including companies becoming subsidiaries, etc.) after the authorization"] «銀行法施行規則».«第十七条の五の二の事実».«第十七条の五の二_認可後の収支及び連結自己資本比率の見込みを記載した書面»
attribute [provision "17_5_2/1/4/1", term "名称及び主たる営業所又は事務所の位置を記載した書面" en "a document stating the name and the location of the principal business office or office"] «銀行法施行規則».«第十七条の五の二の事実».«第十七条の五の二_会社の名称及び主たる営業所又は事務所の位置を記載した書面»
attribute [provision "17_5_2/1/4/2", term "業務の内容及び当該業務を遂行する体制を記載した書面" en "a document stating the business and the system for conducting it"] «銀行法施行規則».«第十七条の五の二の事実».«第十七条の五の二_会社の業務の内容及び遂行体制を記載した書面»
attribute [provision "17_5_2/1/4/3", term "最終の貸借対照表、損益計算書及び株主資本等変動計算書（これらに類する書面を含む。）その他最近における業務、財産及び損益の状況を知ることができる書面" en "the latest balance sheet, profit and loss statement and statement of changes in shareholders' equity (including similar documents) and other documents showing the recent state of business, assets and profit and loss"] «銀行法施行規則».«第十七条の五の二の事実».«第十七条の五の二_会社の業務財産損益の状況を知ることができる書面»
attribute [provision "17_5_2/1/4/4", term "役員（役員が法人であるときは、その職務を行うべき者を含む。）の役職名及び氏名又は名称を記載した書面" en "a document stating the titles and names of the officers (including, where an officer is a juridical person, the person to perform its duties)"] «銀行法施行規則».«第十七条の五の二の事実».«第十七条の五の二_会社の役員の役職名及び氏名又は名称を記載した書面»
attribute [provision "17_5_2/1/5", term "当該国内の会社の名称及び業務の内容を記載した書面" en "a document stating the name and business of the domestic company"] «銀行法施行規則».«第十七条の五の二の事実».«第十七条の五の二_国内の会社の名称及び業務の内容を記載した書面»
attribute [provision "17_5_2/1/6", term "その他次項の規定による審査をするため参考となるべき事項を記載した書面" en "a document stating other matters useful for the examination under the following paragraph"] «銀行法施行規則».«第十七条の五の二の事実».«第十七条の五の二_審査の参考となるべき事項を記載した書面»
attribute [provision "17_5_2/2", term "次に掲げる基準に適合するかどうかを審査する" actor "金融庁長官" en "examines whether the application conforms to the following criteria"] «銀行法施行規則».«第十七条の五の二の事実».«第十七条の五の二_金融庁長官が審査した»
attribute [provision "17_5_2/2/1", term "資本金の額が当該申請に係る他業銀行業高度化等会社等の議決権を取得し、又は保有するに足りる十分な額である" status "open" en "the amount of stated capital is sufficient to acquire or hold the voting rights of the other-business banking advancement company, etc. pertaining to the application"] «銀行法施行規則».«第十七条の五の二の事実».«第十七条の五の二_資本金の額が十分である»
attribute [provision "17_5_2/2/2", term "当該申請に係る他業銀行業高度化等会社等に対する出資が全額毀損した場合であつても、申請銀行及びその子会社等（当該認可により子会社等となる会社を除く。）の財産及び損益の状況が良好であることが見込まれること" status "open" en "even if the investment in the other-business banking advancement company, etc. is wholly lost, the assets and profit and loss of the applicant bank and its subsidiaries, etc. (excluding companies becoming subsidiaries, etc. by the authorization) are expected to be sound"] «銀行法施行規則».«第十七条の五の二の事実».«第十七条の五の二_出資が全額毀損しても財産及び損益の状況が良好と見込まれる»
attribute [provision "17_5_2/2/3", term "申請銀行の最近における業務、財産及び損益の状況が良好であること" status "open" en "the recent business, assets and profit and loss of the applicant bank are sound"] «銀行法施行規則».«第十七条の五の二の事実».«第十七条の五の二_最近の業務財産損益の状況が良好である»
attribute [provision "17_5_2/2/4", term "当該申請の時において申請銀行及びその子会社等の収支が良好であり" status "open" en "at the time of the application the income and expenditure of the applicant bank and its subsidiaries, etc. are sound"] «銀行法施行規則».«第十七条の五の二の事実».«第十七条の五の二_申請時の収支が良好である»
attribute [provision "17_5_2/2/4", term "申請銀行若しくはその子会社が合算して当該認可に係る他業銀行業高度化等会社についてその基準議決権数を超える議決権を取得し、若しくは保有し、又は外国の銀行業高度化等会社を子会社とした後も良好に推移することが見込まれる" status "open" en "they are expected to remain sound after the applicant bank or its subsidiaries acquire or hold voting rights in excess of the base number or make the foreign banking advancement company a subsidiary"] «銀行法施行規則».«第十七条の五の二の事実».«第十七条の五の二_認可後も収支が良好に推移すると見込まれる»
attribute [provision "17_5_2/2/5", term "当該認可に係る他業銀行業高度化等会社等がその業務を的確かつ公正に遂行することができること" status "open" en "the other-business banking advancement company, etc. pertaining to the authorization is able to conduct its business properly and fairly"] «銀行法施行規則».«第十七条の五の二の事実».«第十七条の五の二_会社が業務を的確かつ公正に遂行できる»
attribute [provision "17_5_2/2/6", term "申請銀行若しくはその子会社が合算して当該認可に係る他業銀行業高度化等会社の議決権をその基準議決権数を超えて取得し、若しくは保有すること又は外国の銀行業高度化等会社を子会社とすることにより、申請銀行の営む銀行業の高度化若しくは申請銀行の利用者の利便の向上又は地域の活性化、産業の生産性の向上その他の持続可能な社会の構築に資すると見込まれること" status "open" en "the acquisition, holding or making of a subsidiary is expected to contribute to the advancement of the applicant bank's banking business, the convenience of its users, regional revitalization, improved industrial productivity or other building of a sustainable society"] «銀行法施行規則».«第十七条の五の二の事実».«第十七条の五の二_銀行業の高度化等に資すると見込まれる»
attribute [provision "17_5_2/2/7", term "申請銀行の業務の状況に照らし、申請銀行若しくはその子会社が合算して当該認可に係る他業銀行業高度化等会社の議決権をその基準議決権数を超えて取得し、若しくは保有し、又は外国の銀行業高度化等会社を子会社とした後も、申請銀行の業務の健全かつ適切な運営に支障を来す著しいおそれがないと認められること" status "open" en "in light of the applicant bank's business, it is found that there is no significant risk of hindering the sound and appropriate operation of its business even after the acquisition, holding or making of a subsidiary"] «銀行法施行規則».«第十七条の五の二の事実».«第十七条の五の二_健全かつ適切な運営に支障を来す著しいおそれがない»
attribute [provision "17_5_2/2/8", term "申請銀行又は当該認可に係る他業銀行業高度化等会社等の顧客に対し、申請銀行の銀行としての取引上の優越的地位又は当該他業銀行業高度化等会社等の業務における取引上の優越的地位を不当に利用して、申請銀行の業務に係る取引の条件若しくは実施又は当該他業銀行業高度化等会社等の業務に係る取引の条件若しくは実施について不利益を与える行為が行われる著しいおそれがないと認められること" status "open" en "it is found that there is no significant risk of acts unjustly using a superior bargaining position to disadvantage customers of the applicant bank or the other-business banking advancement company, etc. in the terms or performance of transactions"] «銀行法施行規則».«第十七条の五の二の事実».«第十七条の五の二_優越的地位の不当利用の著しいおそれがない»
attribute [provision "17_5_2/2/9", term "申請銀行又は当該認可に係る他業銀行業高度化等会社等が行う取引に伴い、申請銀行又は当該他業銀行業高度化等会社等が行う業務に係る顧客の利益が不当に害される著しいおそれがないと認められること" status "open" en "it is found that there is no significant risk of the interests of customers being unjustly harmed in connection with transactions of the applicant bank or the other-business banking advancement company, etc."] «銀行法施行規則».«第十七条の五の二の事実».«第十七条の五の二_顧客の利益が不当に害される著しいおそれがない»

/-! ## 第五項 議決権（法第二条第十一項の準用） -/

/-- 第五項: 法第二条第十一項の規定は、第一項並びに第二項第一号、第四号、第六号及び第七号（前二項に
おいて準用する場合を含む。）並びに第三項に規定する議決権について準用する。「保有者たち」が会社 c について
合算して保有する議決権の数（法第二条第十一項により算入されるものに限る。）。 -/
@[provision "17_5_2/5", term "法第二条第十一項の規定は、第一項並びに第二項第一号、第四号、第六号及び第七号（これらの規定を前二項において準用する場合を含む。）並びに第三項に規定する議決権について準用する" en "Article 2(11) of the Act applies mutatis mutandis to the voting rights prescribed in paragraph 1, items 1, 4, 6 and 7 of paragraph 2 (including as applied mutatis mutandis under the preceding two paragraphs) and paragraph 3", entity]
structure «第十七条の五の二第五項の準用» where
  deriving Repr, DecidableEq

@[provision "17_5_2/5", term "第一項並びに第二項第一号、第四号、第六号及び第七号（これらの規定を前二項において準用する場合を含む。）並びに第三項に規定する議決権" en "voting rights prescribed in paragraph 1, items 1, 4, 6 and 7 of paragraph 2 and paragraph 3", applies "356AC0000000059:2/11"]
def «合算して保有する議決権の数» (w : «銀行法».«子会社の事実») («保有者たち» : List (Ref «民法».«人»))
    (c : Ref «民法».«人») : Nat :=
  «銀行法».«保有する議決権の数の合計» w «保有者たち» c

/-- 第一項（法第十六条の四第一項）: 当該銀行又はその子会社が当該会社の議決権を合算してその基準議決権数
（総株主等の議決権に百分の五を乗じて得た議決権の数）を超えて保有する（法第十六条の四の
`«合算してその基準議決権数を超える»` による。）。 -/
@[provision "17_5_2/1/5", term "当該銀行又はその子会社が国内の会社の議決権を合算してその基準議決権数を超えて保有" en "the bank or its subsidiaries together hold voting rights of the company in excess of the base number"]
def «合算して基準議決権数を超えて保有する» (w : «銀行法».«子会社の事実») («当該銀行» «当該会社» : Ref «民法».«人») :
    Prop :=
  «銀行法».«合算してその基準議決権数を超える» w («銀行法».«当該銀行又はその子会社» w «当該銀行») «当該会社»

instance (w : «銀行法».«子会社の事実») (b c : Ref «民法».«人») :
    Decidable («合算して基準議決権数を超えて保有する» w b c) := by
  unfold «合算して基準議決権数を超えて保有する»; infer_instance

/-! ## 用語 -/

/-- 第一項括弧書: 法第十六条の二第一項第十五号に掲げる会社（銀行業高度化等会社）である（同号の定義と、
会社であることによる。）。 -/
@[provision "17_5_2/1", term "法第十六条の二第一項第十五号に掲げる会社" en "company listed in Article 16-2(1)(xv) of the Act"]
def «法第十六条の二第一項第十五号に掲げる会社» (w : «第十七条の五の二の会社の事実»)
    («当該銀行» «当該会社» : Ref «民法».«人») («判断の日» : Date) : Prop :=
  «銀行法».«会社» w.«to人及び法人の事実» «当該会社» ∧
  «銀行法».«第十六条の二第一項第十五号に掲げる会社» «判断の日» w.«to第十六条の二の事実» «当該銀行» «当該会社»

instance (w : «第十七条の五の二の会社の事実») (b c : Ref «民法».«人») (d : Date) :
    Decidable («法第十六条の二第一項第十五号に掲げる会社» w b c d) := by
  unfold «法第十六条の二第一項第十五号に掲げる会社»; infer_instance

-- PLACEHOLDER 357M50000040010:17_5/3 «他業銀行業高度化等会社»
-- 循環のため PLACEHOLDER のまま: 第十七条の五（Law.L357M50000040010.Art17_5）が本条を import している。
/-- 他業銀行業高度化等会社（第十七条の五第三項: 法第十六条の二第一項第十五号に掲げる会社（第十七条の
四の三に規定する会社及び外国の会社を除く。））である。第十七条の五は本条を import
するため、その文言どおりここで組み立てる。 -/
@[provision "17_5_2/1", term "他業銀行業高度化等会社" context "合算して他業銀行業高度化等会社の議決権をその基準議決権数を超えて取得し、若しくは保有すること" en "other-business banking advancement company"]
def «他業銀行業高度化等会社» (w : «第十七条の五の二の会社の事実») («当該銀行» «当該会社» : Ref «民法».«人») («判断の日» : Date) : Prop :=
  «法第十六条の二第一項第十五号に掲げる会社» w «当該銀行» «当該会社» «判断の日» ∧
  ¬ «第十七条の四の三_一定の銀行業高度化等会社» w.«to第十七条の四の三の事実» «当該銀行» «当該会社» ∧
  ¬ «銀行法».«外国の会社» w.«to人及び法人の事実» «当該会社»

instance (w : «第十七条の五の二の会社の事実») (b c : Ref «民法».«人») (d : Date) :
    Decidable («他業銀行業高度化等会社» w b c d) := by
  unfold «他業銀行業高度化等会社»; infer_instance

/-- 第一項括弧書: 外国の銀行業高度化等会社（法第十六条の二第一項第十五号に掲げる会社であつて
外国の会社であるもの）である。 -/
@[provision "17_5_2/1", term "外国の銀行業高度化等会社（法第十六条の二第一項第十五号に掲げる会社をいう。以下この条、第五章及び第三十五条第一項第九号において同じ。）" en "foreign banking advancement company (a company listed in Article 16-2(1)(xv) of the Act)"]
def «外国の銀行業高度化等会社» (w : «第十七条の五の二の会社の事実») («当該銀行» «当該会社» : Ref «民法».«人») («判断の日» : Date) :
    Prop :=
  «法第十六条の二第一項第十五号に掲げる会社» w «当該銀行» «当該会社» «判断の日» ∧
  «銀行法».«外国の会社» w.«to人及び法人の事実» «当該会社»

instance (w : «第十七条の五の二の会社の事実») (b c : Ref «民法».«人») (d : Date) :
    Decidable («外国の銀行業高度化等会社» w b c d) := by
  unfold «外国の銀行業高度化等会社»; infer_instance

/-- 第一項: 当該銀行若しくはその子会社が合算して他業銀行業高度化等会社の議決権をその基準議決権数を
超えて取得し、若しくは保有すること（認可後の状況で判断する。）。 -/
@[provision "17_5_2/1", term "当該銀行若しくはその子会社が合算して他業銀行業高度化等会社の議決権をその基準議決権数を超えて取得し、若しくは保有すること" en "the bank or its subsidiaries together acquire or hold voting rights of an other-business banking advancement company in excess of the base number"]
def «他業銀行業高度化等会社の議決権を基準議決権数を超えて保有する» («認可後» : «第十七条の五の二の会社の事実»)
    («当該銀行» «当該会社» : Ref «民法».«人») («判断の日» : Date) : Prop :=
  «他業銀行業高度化等会社» «認可後» «当該銀行» «当該会社» «判断の日» ∧
  «合算して基準議決権数を超えて保有する» «認可後».«to子会社の事実» «当該銀行» «当該会社»

instance (w : «第十七条の五の二の会社の事実») (b c : Ref «民法».«人») (d : Date) :
    Decidable («他業銀行業高度化等会社の議決権を基準議決権数を超えて保有する» w b c d) := by
  unfold «他業銀行業高度化等会社の議決権を基準議決権数を超えて保有する»; infer_instance

/-- 第一項: 外国の銀行業高度化等会社を子会社とすること（認可後の状況で判断する。）。 -/
@[provision "17_5_2/1", term "外国の銀行業高度化等会社（法第十六条の二第一項第十五号に掲げる会社をいう。以下この条、第五章及び第三十五条第一項第九号において同じ。）を子会社とすること" en "making a foreign banking advancement company a subsidiary"]
def «外国の銀行業高度化等会社を子会社とする» («認可後» : «第十七条の五の二の会社の事実»)
    («当該銀行» «当該会社» : Ref «民法».«人») («判断の日» : Date) : Prop :=
  «外国の銀行業高度化等会社» «認可後» «当該銀行» «当該会社» «判断の日» ∧
  «銀行法».«子会社» «認可後».«to子会社の事実» «当該銀行» «当該会社»

instance (w : «第十七条の五の二の会社の事実») (b c : Ref «民法».«人») (d : Date) :
    Decidable («外国の銀行業高度化等会社を子会社とする» w b c d) := by
  unfold «外国の銀行業高度化等会社を子会社とする»; infer_instance

/-- 第一項: 他業銀行業高度化等会社の議決権を基準議決権数を超えて取得し若しくは保有し、又は外国の
銀行業高度化等会社を子会社とする。 -/
@[provision "17_5_2/1", term "当該銀行若しくはその子会社が合算して他業銀行業高度化等会社の議決権をその基準議決権数を超えて取得し、若しくは保有すること又は外国の銀行業高度化等会社（法第十六条の二第一項第十五号に掲げる会社をいう。以下この条、第五章及び第三十五条第一項第九号において同じ。）を子会社とすること" en "acquiring or holding voting rights of an other-business banking advancement company in excess of the base number, or making a foreign banking advancement company a subsidiary"]
def «他業銀行業高度化等会社等の取得等» («認可後» : «第十七条の五の二の会社の事実»)
    («当該銀行» «当該会社» : Ref «民法».«人») («判断の日» : Date) : Prop :=
  «他業銀行業高度化等会社の議決権を基準議決権数を超えて保有する» «認可後» «当該銀行» «当該会社» «判断の日» ∨
  «外国の銀行業高度化等会社を子会社とする» «認可後» «当該銀行» «当該会社» «判断の日»

instance (w : «第十七条の五の二の会社の事実») (b c : Ref «民法».«人») (d : Date) :
    Decidable («他業銀行業高度化等会社等の取得等» w b c d) := by
  unfold «他業銀行業高度化等会社等の取得等»; infer_instance

/-- 第一項: 申請銀行がその申請により第一項の認可（取得又は子会社化についての認可）を受けようとする場合である。 -/
@[provision "17_5_2/1", term "当該銀行若しくはその子会社が合算して他業銀行業高度化等会社の議決権をその基準議決権数を超えて取得し、若しくは保有すること又は外国の銀行業高度化等会社（法第十六条の二第一項第十五号に掲げる会社をいう。以下この条、第五章及び第三十五条第一項第九号において同じ。）を子会社とすることについての認可を受けようとする" en "seeks the authorization under paragraph 1"]
def «第一項の認可» (w : «第十七条の五の二の事実») («認可後» : «第十七条の五の二の会社の事実»)
    («申請銀行» : Ref «民法».«人») («申請» : Ref «第十七条の五の二の認可の申請») («判断の日» : Date) : Prop :=
  w.«第十七条の五の二_認可を受けようとする» «申請銀行» «申請» = true ∧
  w.«第十七条の五の二_認可の根拠» «申請» = .«取得又は子会社化の認可» ∧
  «他業銀行業高度化等会社等の取得等» «認可後» «申請銀行» (w.«第十七条の五の二_認可に係る会社» «申請») «判断の日»

instance (w : «第十七条の五の二の事実») (v : «第十七条の五の二の会社の事実») (b : Ref «民法».«人»)
    (a : Ref «第十七条の五の二の認可の申請») (d : Date) : Decidable («第一項の認可» w v b a d) := by
  unfold «第一項の認可»; infer_instance

/-- 第三項: 法第十六条の二第五項ただし書の認可（取得し若しくは保有することとなつた他業銀行業
高度化等会社の議決権について引き続きその基準議決権数を超えて保有すること又は子会社となつた外国の
銀行業高度化等会社を引き続き子会社とすることについての認可に限る。）を受けようとする場合である。 -/
@[provision "17_5_2/3", term "法第十六条の二第五項ただし書の認可（銀行若しくはその子会社が合算してその基準議決権数を超えて取得し、若しくは保有することとなつた他業銀行業高度化等会社の議決権について引き続きその基準議決権数を超えて保有すること又は子会社となつた外国の銀行業高度化等会社を引き続き子会社とすることについての認可に限る。）" en "authorization under the proviso of Article 16-2(5) of the Act (limited to continuing to hold voting rights in excess of the base number, or continuing to have a foreign banking advancement company as a subsidiary)"]
def «第三項の認可» (w : «第十七条の五の二の事実») («認可後» : «第十七条の五の二の会社の事実»)
    («申請銀行» : Ref «民法».«人») («申請» : Ref «第十七条の五の二の認可の申請») («判断の日» : Date) : Prop :=
  w.«第十七条の五の二_認可を受けようとする» «申請銀行» «申請» = true ∧
  w.«第十七条の五の二_認可の根拠» «申請» = .«法第十六条の二第五項ただし書の認可» ∧
  «他業銀行業高度化等会社等の取得等» «認可後» «申請銀行» (w.«第十七条の五の二_認可に係る会社» «申請») «判断の日»

instance (w : «第十七条の五の二の事実») (v : «第十七条の五の二の会社の事実») (b : Ref «民法».«人»)
    (a : Ref «第十七条の五の二の認可の申請») (d : Date) : Decidable («第三項の認可» w v b a d) := by
  unfold «第三項の認可»; infer_instance

/-- 第四項: 法第十六条の二第十三項において準用する同条第四項の認可（他業銀行業高度化等会社に該当
する子会社としようとすることについての認可に限る。）又は同条第十六項の認可を受けようとする場合である。 -/
@[provision "17_5_2/4", term "法第十六条の二第十三項において準用する同条第四項の認可（他業銀行業高度化等会社に該当する子会社としようとすることについての認可に限る。）及び同条第十六項の認可" en "authorization under Article 16-2(4) as applied under paragraph 13 (limited to making a subsidiary that is an other-business banking advancement company) and authorization under paragraph 16 of that Article"]
def «第四項の認可» (w : «第十七条の五の二の事実») («認可後» : «第十七条の五の二の会社の事実»)
    («申請銀行» : Ref «民法».«人») («申請» : Ref «第十七条の五の二の認可の申請») («判断の日» : Date) : Prop :=
  w.«第十七条の五の二_認可を受けようとする» «申請銀行» «申請» = true ∧
  ((w.«第十七条の五の二_認可の根拠» «申請» = .«法第十六条の二第十三項において準用する同条第四項の認可» ∧
      «他業銀行業高度化等会社» «認可後» «申請銀行» (w.«第十七条の五の二_認可に係る会社» «申請») «判断の日» ∧
      «銀行法».«子会社» «認可後».«to子会社の事実» «申請銀行» (w.«第十七条の五の二_認可に係る会社» «申請»)) ∨
    w.«第十七条の五の二_認可の根拠» «申請» = .«法第十六条の二第十六項の認可»)

instance (w : «第十七条の五の二の事実») (v : «第十七条の五の二の会社の事実») (b : Ref «民法».«人»)
    (a : Ref «第十七条の五の二の認可の申請») (d : Date) : Decidable («第四項の認可» w v b a d) := by
  unfold «第四項の認可»; infer_instance

/-! ## 第一項 添付書面 -/

/-- 第一号: 理由書。 -/
@[provision "17_5_2/1/1", term "理由書" en "has attached: statement of reasons"]
def «第一号_理由書» (w : «第十七条の五の二の事実») («申請» : Ref «第十七条の五の二の認可の申請») : Prop :=
  w.«第十七条の五の二_理由書» «申請» = true

instance (w : «第十七条の五の二の事実») (a : Ref «第十七条の五の二の認可の申請») : Decidable («第一号_理由書» w a) := by
  unfold «第一号_理由書»; infer_instance

/-- 第二号イ: 最終の貸借対照表、損益計算書、株主資本等変動計算書その他最近における業務、財産及び
損益の状況を知ることができる書面。 -/
@[provision "17_5_2/1/2/1", term "最終の貸借対照表、損益計算書、株主資本等変動計算書その他最近における業務、財産及び損益の状況を知ることができる書面" en "has attached: the latest balance sheet, profit and loss statement, statement of changes in shareholders' equity, etc. and other documents showing the recent state of business, assets and profit and loss"]
def «第二号イ_業務財産損益の状況» (w : «第十七条の五の二の事実») («申請» : Ref «第十七条の五の二の認可の申請») : Prop :=
  w.«第十七条の五の二_銀行の業務財産損益の状況を知ることができる書面» «申請» = true

instance (w : «第十七条の五の二の事実») (a : Ref «第十七条の五の二の認可の申請») :
    Decidable («第二号イ_業務財産損益の状況» w a) := by
  unfold «第二号イ_業務財産損益の状況»; infer_instance

/-- 第二号ロ: 当該認可後における収支の見込みを記載した書面。 -/
@[provision "17_5_2/1/2/2", term "当該認可後における収支の見込みを記載した書面" en "has attached: a document stating the projected income and expenditure after the authorization"]
def «第二号ロ_収支の見込み» (w : «第十七条の五の二の事実») («申請» : Ref «第十七条の五の二の認可の申請») : Prop :=
  w.«第十七条の五の二_銀行の認可後の収支の見込みを記載した書面» «申請» = true

instance (w : «第十七条の五の二の事実») (a : Ref «第十七条の五の二の認可の申請») :
    Decidable («第二号ロ_収支の見込み» w a) := by
  unfold «第二号ロ_収支の見込み»; infer_instance

/-- 第二号ハ（１）・ニ（１）: 株主総会の議事録その他必要な手続があつたことを証する書面。 -/
@[provision "17_5_2/1/2/3/1", term "株主総会の議事録その他必要な手続があつたことを証する書面" en "has attached: the minutes of the shareholders' meeting or other documents proving that the necessary procedures were taken"]
def «株主総会の議事録等» (w : «第十七条の五の二の事実») («申請» : Ref «第十七条の五の二の認可の申請») : Prop :=
  w.«第十七条の五の二_株主総会の議事録その他必要な手続があつたことを証する書面» «申請» = true

instance (w : «第十七条の五の二の事実») (a : Ref «第十七条の五の二の認可の申請») :
    Decidable («株主総会の議事録等» w a) := by
  unfold «株主総会の議事録等»; infer_instance

/-- 第二号ハ（２）: 株式交換契約の内容を記載した書面。 -/
@[provision "17_5_2/1/2/3/2", term "株式交換契約の内容を記載した書面" en "has attached: a document stating the contents of the share exchange agreement"]
def «株式交換契約の内容» (w : «第十七条の五の二の事実») («申請» : Ref «第十七条の五の二の認可の申請») : Prop :=
  w.«第十七条の五の二_株式交換契約の内容を記載した書面» «申請» = true

instance (w : «第十七条の五の二の事実») (a : Ref «第十七条の五の二の認可の申請») :
    Decidable («株式交換契約の内容» w a) := by
  unfold «株式交換契約の内容»; infer_instance

/-- 第二号ハ（３）: 株式交換費用を記載した書面。 -/
@[provision "17_5_2/1/2/3/3", term "株式交換費用を記載した書面" en "has attached: a document stating the share exchange costs"]
def «株式交換費用» (w : «第十七条の五の二の事実») («申請» : Ref «第十七条の五の二の認可の申請») : Prop :=
  w.«第十七条の五の二_株式交換費用を記載した書面» «申請» = true

instance (w : «第十七条の五の二の事実») (a : Ref «第十七条の五の二の認可の申請») : Decidable («株式交換費用» w a) := by
  unfold «株式交換費用»; infer_instance

/-- 第二号ハ: 株式交換により取得し若しくは保有しようとする場合又は子会社としようとする場合には、
（１）から（３）までの書面。 -/
@[provision "17_5_2/1/2/3", term "株式交換により当該銀行若しくはその子会社が合算して他業銀行業高度化等会社の議決権をその基準議決権数を超えて取得し、若しくは保有しようとする場合又は外国の銀行業高度化等会社を子会社としようとする場合には、次に掲げる書面" en "where acquiring or holding by share exchange, or making a subsidiary by share exchange, the following documents"]
def «第二号ハ_株式交換の書面» (w : «第十七条の五の二の事実») («申請» : Ref «第十七条の五の二の認可の申請») : Prop :=
  w.«第十七条の五の二_株式交換により» «申請» = true →
    «株主総会の議事録等» w «申請» ∧ «株式交換契約の内容» w «申請» ∧ «株式交換費用» w «申請»

instance (w : «第十七条の五の二の事実») (a : Ref «第十七条の五の二の認可の申請») :
    Decidable («第二号ハ_株式交換の書面» w a) := by
  unfold «第二号ハ_株式交換の書面»; infer_instance

/-- 第二号ニ（１）: 株主総会の議事録その他必要な手続があつたことを証する書面。 -/
@[provision "17_5_2/1/2/4/1", term "株主総会の議事録その他必要な手続があつたことを証する書面" en "has attached the minutes of the shareholders' meeting or other documents proving that the necessary procedures were taken (share delivery)"]
def «株式交付の株主総会の議事録等» (w : «第十七条の五の二の事実») («申請» : Ref «第十七条の五の二の認可の申請») :
    Prop :=
  «株主総会の議事録等» w «申請»

instance (w : «第十七条の五の二の事実») (a : Ref «第十七条の五の二の認可の申請») :
    Decidable («株式交付の株主総会の議事録等» w a) := by
  unfold «株式交付の株主総会の議事録等»; infer_instance

/-- 第二号ニ（２）: 株式交付計画の内容を記載した書面。 -/
@[provision "17_5_2/1/2/4/2", term "株式交付計画の内容を記載した書面" en "has attached: a document stating the contents of the share delivery plan"]
def «株式交付計画の内容» (w : «第十七条の五の二の事実») («申請» : Ref «第十七条の五の二の認可の申請») : Prop :=
  w.«第十七条の五の二_株式交付計画の内容を記載した書面» «申請» = true

instance (w : «第十七条の五の二の事実») (a : Ref «第十七条の五の二の認可の申請») :
    Decidable («株式交付計画の内容» w a) := by
  unfold «株式交付計画の内容»; infer_instance

/-- 第二号ニ（３）: 株式交付費用を記載した書面。 -/
@[provision "17_5_2/1/2/4/3", term "株式交付費用を記載した書面" en "has attached: a document stating the share delivery costs"]
def «株式交付費用» (w : «第十七条の五の二の事実») («申請» : Ref «第十七条の五の二の認可の申請») : Prop :=
  w.«第十七条の五の二_株式交付費用を記載した書面» «申請» = true

instance (w : «第十七条の五の二の事実») (a : Ref «第十七条の五の二の認可の申請») : Decidable («株式交付費用» w a) := by
  unfold «株式交付費用»; infer_instance

/-- 第二号ニ: 株式交付により取得し若しくは保有しようとする場合又は子会社としようとする場合には、
（１）から（３）までの書面。 -/
@[provision "17_5_2/1/2/4", term "株式交付により当該銀行若しくはその子会社が合算して他業銀行業高度化等会社の議決権をその基準議決権数を超えて取得し、若しくは保有しようとする場合又は外国の銀行業高度化等会社を子会社としようとする場合には、次に掲げる書面" en "where acquiring or holding by share delivery, or making a subsidiary by share delivery, the following documents"]
def «第二号ニ_株式交付の書面» (w : «第十七条の五の二の事実») («申請» : Ref «第十七条の五の二の認可の申請») : Prop :=
  w.«第十七条の五の二_株式交付により» «申請» = true →
    «株式交付の株主総会の議事録等» w «申請» ∧ «株式交付計画の内容» w «申請» ∧ «株式交付費用» w «申請»

instance (w : «第十七条の五の二の事実») (a : Ref «第十七条の五の二の認可の申請») :
    Decidable («第二号ニ_株式交付の書面» w a) := by
  unfold «第二号ニ_株式交付の書面»; infer_instance

/-- 第二号: 当該銀行に関するイからニまでの書面。 -/
@[provision "17_5_2/1/2", term "当該銀行に関する次に掲げる書面" en "the following documents concerning the bank"]
def «第二号_銀行に関する書面» (w : «第十七条の五の二の事実») («申請» : Ref «第十七条の五の二の認可の申請») : Prop :=
  «第二号イ_業務財産損益の状況» w «申請» ∧ «第二号ロ_収支の見込み» w «申請» ∧
  «第二号ハ_株式交換の書面» w «申請» ∧ «第二号ニ_株式交付の書面» w «申請»

instance (w : «第十七条の五の二の事実») (a : Ref «第十七条の五の二の認可の申請») :
    Decidable («第二号_銀行に関する書面» w a) := by
  unfold «第二号_銀行に関する書面»; infer_instance

/-- 第三号イ: 当該銀行及びその子会社等につき連結して記載した最終の貸借対照表等その他これらの会社の
最近における業務、財産及び損益の状況を知ることができる書面。 -/
@[provision "17_5_2/1/3/1", term "当該銀行及びその子会社等につき連結して記載した最終の貸借対照表、損益計算書及び株主資本等変動計算書（これらに類する書面を含む。）その他これらの会社の最近における業務、財産及び損益の状況を知ることができる書面" en "has attached: the latest consolidated balance sheet, profit and loss statement and statement of changes in shareholders' equity (including similar documents) of the bank and its subsidiaries, etc. and other documents showing the recent state of business, assets and profit and loss of these companies"]
def «第三号イ_連結した業務財産損益の状況» (w : «第十七条の五の二の事実») («申請» : Ref «第十七条の五の二の認可の申請») :
    Prop :=
  w.«第十七条の五の二_連結した業務財産損益の状況を知ることができる書面» «申請» = true

instance (w : «第十七条の五の二の事実») (a : Ref «第十七条の五の二の認可の申請») :
    Decidable («第三号イ_連結した業務財産損益の状況» w a) := by
  unfold «第三号イ_連結した業務財産損益の状況»; infer_instance

/-- 第三号ロ: 当該認可後における当該銀行及びその子会社等（子会社等となる会社を含む。）の収支及び
連結自己資本比率の見込みを記載した書面。 -/
@[provision "17_5_2/1/3/2", term "当該認可後における当該銀行及びその子会社等（子会社等となる会社を含む。）の収支及び連結自己資本比率の見込みを記載した書面" en "has attached: a document stating the projected income and expenditure and consolidated capital adequacy ratio of the bank and its subsidiaries, etc. (including companies becoming subsidiaries, etc.) after the authorization"]
def «第三号ロ_収支及び連結自己資本比率の見込み» (w : «第十七条の五の二の事実»)
    («申請» : Ref «第十七条の五の二の認可の申請») : Prop :=
  w.«第十七条の五の二_認可後の収支及び連結自己資本比率の見込みを記載した書面» «申請» = true

instance (w : «第十七条の五の二の事実») (a : Ref «第十七条の五の二の認可の申請») :
    Decidable («第三号ロ_収支及び連結自己資本比率の見込み» w a) := by
  unfold «第三号ロ_収支及び連結自己資本比率の見込み»; infer_instance

/-- 第三号: 当該銀行及びその子会社等に関するイ及びロの書面。 -/
@[provision "17_5_2/1/3", term "当該銀行及びその子会社等に関する次に掲げる書面" en "the following documents concerning the bank and its subsidiaries, etc."]
def «第三号_銀行及び子会社等に関する書面» (w : «第十七条の五の二の事実») («申請» : Ref «第十七条の五の二の認可の申請») :
    Prop :=
  «第三号イ_連結した業務財産損益の状況» w «申請» ∧ «第三号ロ_収支及び連結自己資本比率の見込み» w «申請»

instance (w : «第十七条の五の二の事実») (a : Ref «第十七条の五の二の認可の申請») :
    Decidable («第三号_銀行及び子会社等に関する書面» w a) := by
  unfold «第三号_銀行及び子会社等に関する書面»; infer_instance

/-- 第四号イ: 名称及び主たる営業所又は事務所の位置を記載した書面。 -/
@[provision "17_5_2/1/4/1", term "名称及び主たる営業所又は事務所の位置を記載した書面" en "has attached: a document stating the name and the location of the principal business office or office"]
def «第四号イ_名称及び位置» (w : «第十七条の五の二の事実») («申請» : Ref «第十七条の五の二の認可の申請») : Prop :=
  w.«第十七条の五の二_会社の名称及び主たる営業所又は事務所の位置を記載した書面» «申請» = true

instance (w : «第十七条の五の二の事実») (a : Ref «第十七条の五の二の認可の申請») :
    Decidable («第四号イ_名称及び位置» w a) := by
  unfold «第四号イ_名称及び位置»; infer_instance

/-- 第四号ロ: 業務の内容及び当該業務を遂行する体制を記載した書面。 -/
@[provision "17_5_2/1/4/2", term "業務の内容及び当該業務を遂行する体制を記載した書面" en "has attached: a document stating the business and the system for conducting it"]
def «第四号ロ_業務の内容及び体制» (w : «第十七条の五の二の事実») («申請» : Ref «第十七条の五の二の認可の申請») : Prop :=
  w.«第十七条の五の二_会社の業務の内容及び遂行体制を記載した書面» «申請» = true

instance (w : «第十七条の五の二の事実») (a : Ref «第十七条の五の二の認可の申請») :
    Decidable («第四号ロ_業務の内容及び体制» w a) := by
  unfold «第四号ロ_業務の内容及び体制»; infer_instance

/-- 第四号ハ: 最終の貸借対照表、損益計算書及び株主資本等変動計算書（これらに類する書面を含む。）
その他最近における業務、財産及び損益の状況を知ることができる書面。 -/
@[provision "17_5_2/1/4/3", term "最終の貸借対照表、損益計算書及び株主資本等変動計算書（これらに類する書面を含む。）その他最近における業務、財産及び損益の状況を知ることができる書面" en "has attached: the latest balance sheet, profit and loss statement and statement of changes in shareholders' equity (including similar documents) and other documents showing the recent state of business, assets and profit and loss"]
def «第四号ハ_会社の業務財産損益の状況» (w : «第十七条の五の二の事実») («申請» : Ref «第十七条の五の二の認可の申請») :
    Prop :=
  w.«第十七条の五の二_会社の業務財産損益の状況を知ることができる書面» «申請» = true

instance (w : «第十七条の五の二の事実») (a : Ref «第十七条の五の二の認可の申請») :
    Decidable («第四号ハ_会社の業務財産損益の状況» w a) := by
  unfold «第四号ハ_会社の業務財産損益の状況»; infer_instance

/-- 第四号ニ: 役員（役員が法人であるときは、その職務を行うべき者を含む。）の役職名及び氏名又は
名称を記載した書面。 -/
@[provision "17_5_2/1/4/4", term "役員（役員が法人であるときは、その職務を行うべき者を含む。）の役職名及び氏名又は名称を記載した書面" en "has attached: a document stating the titles and names of the officers (including, where an officer is a juridical person, the person to perform its duties)"]
def «第四号ニ_役員» (w : «第十七条の五の二の事実») («申請» : Ref «第十七条の五の二の認可の申請») : Prop :=
  w.«第十七条の五の二_会社の役員の役職名及び氏名又は名称を記載した書面» «申請» = true

instance (w : «第十七条の五の二の事実») (a : Ref «第十七条の五の二の認可の申請») : Decidable («第四号ニ_役員» w a) := by
  unfold «第四号ニ_役員»; infer_instance

/-- 第四号: 当該認可に係る他業銀行業高度化等会社又は外国の銀行業高度化等会社（他業銀行業高度化
等会社等）に関するイからニまでの書面。 -/
@[provision "17_5_2/1/4", term "当該認可に係る他業銀行業高度化等会社又は外国の銀行業高度化等会社（次項において「他業銀行業高度化等会社等」という。）に関する次に掲げる書面" en "the following documents concerning the other-business banking advancement company or foreign banking advancement company to which the authorization pertains (\"other-business banking advancement company, etc.\")"]
def «第四号_他業銀行業高度化等会社等に関する書面» (w : «第十七条の五の二の事実»)
    («申請» : Ref «第十七条の五の二の認可の申請») : Prop :=
  «第四号イ_名称及び位置» w «申請» ∧ «第四号ロ_業務の内容及び体制» w «申請» ∧
  «第四号ハ_会社の業務財産損益の状況» w «申請» ∧ «第四号ニ_役員» w «申請»

instance (w : «第十七条の五の二の事実») (a : Ref «第十七条の五の二の認可の申請») :
    Decidable («第四号_他業銀行業高度化等会社等に関する書面» w a) := by
  unfold «第四号_他業銀行業高度化等会社等に関する書面»; infer_instance

/-- 第五号（法第十六条の四第一項）: 国内の会社（法第十六条の二第一項各号に掲げる一定の会社等を
除く。）である（法第十六条の四の `«第十六条の四の国内の会社»` を認可後の状況で用いる。）。 -/
@[provision "17_5_2/1/5", term "国内の会社" context "国内の会社の議決権を合算して" en "domestic company (Article 16-4(1) of the Act)"]
def «法第十六条の四第一項の国内の会社» («認可後» : «第十七条の五の二の会社の事実»)
    («当該銀行» «当該会社» : Ref «民法».«人») («判断の日» : Date) : Prop :=
  «銀行法».«第十六条の四の国内の会社» «判断の日» «認可後».«to第十六条の四の事実» «当該銀行» «当該会社»

instance (w : «第十七条の五の二の会社の事実») (b c : Ref «民法».«人») (d : Date) :
    Decidable («法第十六条の四第一項の国内の会社» w b c d) := by
  unfold «法第十六条の四第一項の国内の会社»; infer_instance

/-- 第五号: 当該取得等により、当該銀行又はその子会社が国内の会社の議決権を合算してその基準議決権数を
超えて保有することとなる（認可後は超えて保有し、申請時 `w` は超えて保有していない）。 -/
@[provision "17_5_2/1/5", term "当該銀行又はその子会社が国内の会社の議決権を合算してその基準議決権数を超えて保有することとなる" en "the bank or its subsidiaries come to hold voting rights of a domestic company in excess of the base number"]
def «基準議決権数を超えて保有することとなる国内の会社» («判断の日» : Date) (w : «第十七条の五の二の事実»)
    («認可後» : «第十七条の五の二の会社の事実») («当該銀行» «国内の会社» : Ref «民法».«人») : Prop :=
  «法第十六条の四第一項の国内の会社» «認可後» «当該銀行» «国内の会社» «判断の日» ∧
  «合算して基準議決権数を超えて保有する» «認可後».«to子会社の事実» «当該銀行» «国内の会社» ∧
  ¬ «合算して基準議決権数を超えて保有する» w.«to子会社の事実» «当該銀行» «国内の会社»

instance (t : Date) (w : «第十七条の五の二の事実») (v : «第十七条の五の二の会社の事実») (b c : Ref «民法».«人») :
    Decidable («基準議決権数を超えて保有することとなる国内の会社» t w v b c) := by
  unfold «基準議決権数を超えて保有することとなる国内の会社»; infer_instance

/-- 第五号: 当該銀行若しくはその子会社が合算して他業銀行業高度化等会社の議決権を基準議決権数を超えて
取得し、若しくは保有すること又は外国の銀行業高度化等会社を子会社とすることにより、当該銀行又はその
子会社が国内の会社の議決権を合算してその基準議決権数を超えて保有することとなる場合には、当該国内の会社の
名称及び業務の内容を記載した書面（国内の会社は認可後の状況の人のうちに求める。）。 -/
@[provision "17_5_2/1/5", term "当該銀行若しくはその子会社が合算して当該認可に係る他業銀行業高度化等会社の議決権をその基準議決権数を超えて取得し、若しくは保有すること又は外国の銀行業高度化等会社を子会社とすることにより、当該銀行又はその子会社が国内の会社の議決権を合算してその基準議決権数を超えて保有することとなる場合には、当該国内の会社の名称及び業務の内容を記載した書面" en "where the bank or its subsidiaries come to hold voting rights of a domestic company in excess of the base number by the acquisition, a document stating the name and business of that domestic company"]
def «第五号_国内の会社に関する書面» («判断の日» : Date) (w : «第十七条の五の二の事実»)
    («認可後» : «第十七条の五の二の会社の事実») («申請銀行» : Ref «民法».«人»)
    («申請» : Ref «第十七条の五の二の認可の申請») : Prop :=
  («他業銀行業高度化等会社等の取得等» «認可後» «申請銀行» (w.«第十七条の五の二_認可に係る会社» «申請») «判断の日» ∧
    ∃ d ∈ «認可後».«この状況の人»,
      «基準議決権数を超えて保有することとなる国内の会社» «判断の日» w «認可後» «申請銀行» d) →
    w.«第十七条の五の二_国内の会社の名称及び業務の内容を記載した書面» «申請» = true

instance (t : Date) (w : «第十七条の五の二の事実») (v : «第十七条の五の二の会社の事実») (b : Ref «民法».«人»)
    (a : Ref «第十七条の五の二の認可の申請») : Decidable («第五号_国内の会社に関する書面» t w v b a) := by
  unfold «第五号_国内の会社に関する書面»; infer_instance

/-- 第六号: その他次項の規定による審査をするため参考となるべき事項を記載した書面。 -/
@[provision "17_5_2/1/6", term "その他次項の規定による審査をするため参考となるべき事項を記載した書面" en "has attached: a document stating other matters useful for the examination under the following paragraph"]
def «第六号_審査の参考となるべき事項» (w : «第十七条の五の二の事実») («申請» : Ref «第十七条の五の二の認可の申請») :
    Prop :=
  w.«第十七条の五の二_審査の参考となるべき事項を記載した書面» «申請» = true

instance (w : «第十七条の五の二の事実») (a : Ref «第十七条の五の二の認可の申請») :
    Decidable («第六号_審査の参考となるべき事項» w a) := by
  unfold «第六号_審査の参考となるべき事項»; infer_instance

/-- 第一項各号: 認可申請書に添付すべき書面がすべて添付されている。 -/
@[provision "17_5_2/1", term "認可申請書に次に掲げる書面を添付" en "attaches the following documents to the application for authorization"]
def «添付すべき書面が添付されている» («判断の日» : Date) (w : «第十七条の五の二の事実»)
    («認可後» : «第十七条の五の二の会社の事実») («申請銀行» : Ref «民法».«人»)
    («申請» : Ref «第十七条の五の二の認可の申請») : Prop :=
  «第一号_理由書» w «申請» ∧ «第二号_銀行に関する書面» w «申請» ∧ «第三号_銀行及び子会社等に関する書面» w «申請» ∧
  «第四号_他業銀行業高度化等会社等に関する書面» w «申請» ∧
  «第五号_国内の会社に関する書面» «判断の日» w «認可後» «申請銀行» «申請» ∧
  «第六号_審査の参考となるべき事項» w «申請»

instance (t : Date) (w : «第十七条の五の二の事実») (v : «第十七条の五の二の会社の事実») (b : Ref «民法».«人»)
    (a : Ref «第十七条の五の二の認可の申請») : Decidable («添付すべき書面が添付されている» t w v b a) := by
  unfold «添付すべき書面が添付されている»; infer_instance

/-- 第一項: 銀行は、第一項の認可を受けようとするときは、認可申請書に各号の書面を添付して金融庁長官に
提出しなければならない。期限の定めはない。申請銀行が、本条が提出先と定める金融庁長官に対して負う。 -/
@[provision "17_5_2/1", term "銀行は、当該銀行若しくはその子会社が合算して他業銀行業高度化等会社の議決権をその基準議決権数を超えて取得し、若しくは保有すること又は外国の銀行業高度化等会社（法第十六条の二第一項第十五号に掲げる会社をいう。以下この条、第五章及び第三十五条第一項第九号において同じ。）を子会社とすることについての認可を受けようとするときは、認可申請書に次に掲げる書面を添付して金融庁長官に提出しなければならない" en "a bank seeking the authorization must submit an application for authorization with the following documents attached to the Commissioner of the Financial Services Agency"]
def «認可申請書の提出義務» (w : «第十七条の五の二の事実») («認可後» : «第十七条の五の二の会社の事実»)
    («申請銀行» : Ref «民法».«人») («申請» : Ref «第十七条の五の二の認可の申請») («判断の日» : Date) :
    Option (Duty «民法».«人» «国家行政組織法».«行政機関») :=
  if «銀行法».«銀行» w.«to銀行の事実» «申請銀行» ∧ «第一項の認可» w «認可後» «申請銀行» «申請» «判断の日» then
    some { obligor := .person «申請銀行»
           owedTo := .organ «金融庁設置法».«金融庁長官»
           deadline := .continuing }
  else none

/-- 第三項: 第一項・第二項の第三項の認可への準用。 -/
@[provision "17_5_2/3", term "前二項の規定は、法第十六条の二第五項ただし書の認可（銀行若しくはその子会社が合算してその基準議決権数を超えて取得し、若しくは保有することとなつた他業銀行業高度化等会社の議決権について引き続きその基準議決権数を超えて保有すること又は子会社となつた外国の銀行業高度化等会社を引き続き子会社とすることについての認可に限る。）について準用する" en "the preceding two paragraphs apply mutatis mutandis to authorization under the proviso of Article 16-2(5) of the Act (limited to continuing to hold voting rights in excess of the base number or continuing to have a foreign banking advancement company as a subsidiary)", entity]
structure «第十七条の五の二第三項の準用» where
  deriving Repr, DecidableEq

/-- 第四項: 第一項・第二項の第四項の認可への準用。 -/
@[provision "17_5_2/4", term "第一項及び第二項の規定は、法第十六条の二第十三項において準用する同条第四項の認可（他業銀行業高度化等会社に該当する子会社としようとすることについての認可に限る。）及び同条第十六項の認可について準用する" en "paragraphs 1 and 2 apply mutatis mutandis to authorization under Article 16-2(4) as applied under paragraph 13 (limited to making a subsidiary that is an other-business banking advancement company) and authorization under paragraph 16 of that Article", entity]
structure «第十七条の五の二第四項の準用» where
  deriving Repr, DecidableEq

/-- 第三項（第一項の準用）: 法第十六条の二第五項ただし書の認可を受けようとする銀行の認可申請書の
提出義務。 -/
@[provision "17_5_2/3", term "認可申請書に次に掲げる書面を添付して金融庁長官に提出しなければならない" en "must submit the application with the documents attached (as applied under paragraph 3)", applies "17_5_2/1"]
def «第三項による認可申請書の提出義務» (w : «第十七条の五の二の事実») («認可後» : «第十七条の五の二の会社の事実»)
    («申請銀行» : Ref «民法».«人») («申請» : Ref «第十七条の五の二の認可の申請») («判断の日» : Date) :
    Option (Duty «民法».«人» «国家行政組織法».«行政機関») :=
  if «銀行法».«銀行» w.«to銀行の事実» «申請銀行» ∧ «第三項の認可» w «認可後» «申請銀行» «申請» «判断の日» then
    some { obligor := .person «申請銀行»
           owedTo := .organ «金融庁設置法».«金融庁長官»
           deadline := .continuing }
  else none

/-- 第四項（第一項の準用）: 法第十六条の二第十三項において準用する同条第四項の認可又は同条第十六項の
認可を受けようとする銀行の認可申請書の提出義務。 -/
@[provision "17_5_2/4", term "認可申請書に次に掲げる書面を添付して金融庁長官に提出しなければならない" en "must submit the application with the documents attached (as applied under paragraph 4)", applies "17_5_2/1"]
def «第四項による認可申請書の提出義務» (w : «第十七条の五の二の事実») («認可後» : «第十七条の五の二の会社の事実»)
    («申請銀行» : Ref «民法».«人») («申請» : Ref «第十七条の五の二の認可の申請») («判断の日» : Date) :
    Option (Duty «民法».«人» «国家行政組織法».«行政機関») :=
  if «銀行法».«銀行» w.«to銀行の事実» «申請銀行» ∧ «第四項の認可» w «認可後» «申請銀行» «申請» «判断の日» then
    some { obligor := .person «申請銀行»
           owedTo := .organ «金融庁設置法».«金融庁長官»
           deadline := .continuing }
  else none

/-- 第一項（第三項・第四項において準用する場合を含む。）の義務を満たす: 提出義務が生じていれば、
所定の書面を添付した認可申請書を金融庁長官に提出している。第五号の国内の会社であるか（法第十六条の四第八項の
特例対象会社の判断）は、法が述べない判断の日を規則の引数として受け取る。 -/
@[provision "17_5_2/1"]
def «認可申請書の提出義務を満たす» («判断の日» : Date) (w : «第十七条の五の二の事実»)
    («認可後» : «第十七条の五の二の会社の事実») («申請銀行» : Ref «民法».«人»)
    («申請» : Ref «第十七条の五の二の認可の申請») : Prop :=
  ((«認可申請書の提出義務» w «認可後» «申請銀行» «申請» «判断の日»).isSome ∨
      («第三項による認可申請書の提出義務» w «認可後» «申請銀行» «申請» «判断の日»).isSome ∨
      («第四項による認可申請書の提出義務» w «認可後» «申請銀行» «申請» «判断の日»).isSome) →
    w.«第十七条の五の二_認可申請書を金融庁長官に提出した» «申請» = true ∧
    «添付すべき書面が添付されている» «判断の日» w «認可後» «申請銀行» «申請»

instance (t : Date) (w : «第十七条の五の二の事実») (v : «第十七条の五の二の会社の事実») (b : Ref «民法».«人»)
    (a : Ref «第十七条の五の二の認可の申請») : Decidable («認可申請書の提出義務を満たす» t w v b a) := by
  unfold «認可申請書の提出義務を満たす»; infer_instance

/-! ## 第二項 審査基準 -/

/-- 第二項第一号: 申請銀行の資本金の額が当該申請に係る他業銀行業高度化等会社等の議決権を取得し、
又は保有するに足りる十分な額であること。 -/
@[provision "17_5_2/2/1", term "当該申請をした銀行（以下この項において「申請銀行」という。）の資本金の額が当該申請に係る他業銀行業高度化等会社等の議決権を取得し、又は保有するに足りる十分な額であること" en "criterion 1: the stated capital of the applicant bank (\"applicant bank\") is sufficient to acquire or hold the voting rights" status "open"]
def «第一号_資本金の額が十分» (w : «第十七条の五の二の事実») («申請» : Ref «第十七条の五の二の認可の申請») : Prop :=
  w.«第十七条の五の二_資本金の額が十分である» «申請» = true

instance (w : «第十七条の五の二の事実») (a : Ref «第十七条の五の二の認可の申請») :
    Decidable («第一号_資本金の額が十分» w a) := by
  unfold «第一号_資本金の額が十分»; infer_instance

/-- 第二項第二号: 出資が全額毀損した場合であつても、申請銀行及びその子会社等の財産及び損益の状況が
良好であることが見込まれること。 -/
@[provision "17_5_2/2/2", term "当該申請に係る他業銀行業高度化等会社等に対する出資が全額毀損した場合であつても、申請銀行及びその子会社等（当該認可により子会社等となる会社を除く。）の財産及び損益の状況が良好であることが見込まれること" en "even if the investment in the other-business banking advancement company, etc. is wholly lost, the assets and profit and loss of the applicant bank and its subsidiaries, etc. (excluding companies becoming subsidiaries, etc. by the authorization) are expected to be sound" status "open"]
def «第二号_出資毀損時も良好» (w : «第十七条の五の二の事実») («申請» : Ref «第十七条の五の二の認可の申請») : Prop :=
  w.«第十七条の五の二_出資が全額毀損しても財産及び損益の状況が良好と見込まれる» «申請» = true

instance (w : «第十七条の五の二の事実») (a : Ref «第十七条の五の二の認可の申請») :
    Decidable («第二号_出資毀損時も良好» w a) := by
  unfold «第二号_出資毀損時も良好»; infer_instance

/-- 第二項第三号: 申請銀行の最近における業務、財産及び損益の状況が良好であること。 -/
@[provision "17_5_2/2/3", term "申請銀行の最近における業務、財産及び損益の状況が良好であること" en "the recent business, assets and profit and loss of the applicant bank are sound" status "open"]
def «第三号_最近の状況が良好» (w : «第十七条の五の二の事実») («申請» : Ref «第十七条の五の二の認可の申請») : Prop :=
  w.«第十七条の五の二_最近の業務財産損益の状況が良好である» «申請» = true

instance (w : «第十七条の五の二の事実») (a : Ref «第十七条の五の二の認可の申請») :
    Decidable («第三号_最近の状況が良好» w a) := by
  unfold «第三号_最近の状況が良好»; infer_instance

/-- 第二項第四号: 申請の時において申請銀行及びその子会社等の収支が良好であり、かつ、取得等の後も
良好に推移することが見込まれること。 -/
@[provision "17_5_2/2/4", term "当該申請の時において申請銀行及びその子会社等の収支が良好であり、かつ、申請銀行若しくはその子会社が合算して当該認可に係る他業銀行業高度化等会社についてその基準議決権数を超える議決権を取得し、若しくは保有し、又は外国の銀行業高度化等会社を子会社とした後も良好に推移することが見込まれること" en "criterion 4: income and expenditure are sound at the time of the application and expected to remain so after the acquisition" status "open"]
def «第四号_収支が良好» (w : «第十七条の五の二の事実») («申請» : Ref «第十七条の五の二の認可の申請») : Prop :=
  w.«第十七条の五の二_申請時の収支が良好である» «申請» = true ∧
  w.«第十七条の五の二_認可後も収支が良好に推移すると見込まれる» «申請» = true

instance (w : «第十七条の五の二の事実») (a : Ref «第十七条の五の二の認可の申請») :
    Decidable («第四号_収支が良好» w a) := by
  unfold «第四号_収支が良好»; infer_instance

/-- 第二項第五号: 当該認可に係る他業銀行業高度化等会社等がその業務を的確かつ公正に遂行することが
できること。 -/
@[provision "17_5_2/2/5", term "当該認可に係る他業銀行業高度化等会社等がその業務を的確かつ公正に遂行することができること" en "the other-business banking advancement company, etc. pertaining to the authorization is able to conduct its business properly and fairly" status "open"]
def «第五号_的確かつ公正に遂行» (w : «第十七条の五の二の事実») («申請» : Ref «第十七条の五の二の認可の申請») : Prop :=
  w.«第十七条の五の二_会社が業務を的確かつ公正に遂行できる» «申請» = true

instance (w : «第十七条の五の二の事実») (a : Ref «第十七条の五の二の認可の申請») :
    Decidable («第五号_的確かつ公正に遂行» w a) := by
  unfold «第五号_的確かつ公正に遂行»; infer_instance

/-- 第二項第六号: 取得等により、申請銀行の営む銀行業の高度化若しくは利用者の利便の向上又は地域の
活性化、産業の生産性の向上その他の持続可能な社会の構築に資すると見込まれること。 -/
@[provision "17_5_2/2/6", term "申請銀行若しくはその子会社が合算して当該認可に係る他業銀行業高度化等会社の議決権をその基準議決権数を超えて取得し、若しくは保有すること又は外国の銀行業高度化等会社を子会社とすることにより、申請銀行の営む銀行業の高度化若しくは申請銀行の利用者の利便の向上又は地域の活性化、産業の生産性の向上その他の持続可能な社会の構築に資すると見込まれること" en "the acquisition, holding or making of a subsidiary is expected to contribute to the advancement of the applicant bank's banking business, the convenience of its users, regional revitalization, improved industrial productivity or other building of a sustainable society" status "open"]
def «第六号_高度化等に資する» (w : «第十七条の五の二の事実») («申請» : Ref «第十七条の五の二の認可の申請») : Prop :=
  w.«第十七条の五の二_銀行業の高度化等に資すると見込まれる» «申請» = true

instance (w : «第十七条の五の二の事実») (a : Ref «第十七条の五の二の認可の申請») :
    Decidable («第六号_高度化等に資する» w a) := by
  unfold «第六号_高度化等に資する»; infer_instance

/-- 第二項第七号: 申請銀行の業務の状況に照らし、取得等の後も、申請銀行の業務の健全かつ適切な運営に
支障を来す著しいおそれがないと認められること。 -/
@[provision "17_5_2/2/7", term "申請銀行の業務の状況に照らし、申請銀行若しくはその子会社が合算して当該認可に係る他業銀行業高度化等会社の議決権をその基準議決権数を超えて取得し、若しくは保有し、又は外国の銀行業高度化等会社を子会社とした後も、申請銀行の業務の健全かつ適切な運営に支障を来す著しいおそれがないと認められること" en "in light of the applicant bank's business, it is found that there is no significant risk of hindering the sound and appropriate operation of its business even after the acquisition, holding or making of a subsidiary" status "open"]
def «第七号_運営に支障のおそれがない» (w : «第十七条の五の二の事実») («申請» : Ref «第十七条の五の二の認可の申請») :
    Prop :=
  w.«第十七条の五の二_健全かつ適切な運営に支障を来す著しいおそれがない» «申請» = true

instance (w : «第十七条の五の二の事実») (a : Ref «第十七条の五の二の認可の申請») :
    Decidable («第七号_運営に支障のおそれがない» w a) := by
  unfold «第七号_運営に支障のおそれがない»; infer_instance

/-- 第二項第八号: 顧客に対し、取引上の優越的地位を不当に利用して取引の条件又は実施について不利益を
与える行為が行われる著しいおそれがないと認められること。 -/
@[provision "17_5_2/2/8", term "申請銀行又は当該認可に係る他業銀行業高度化等会社等の顧客に対し、申請銀行の銀行としての取引上の優越的地位又は当該他業銀行業高度化等会社等の業務における取引上の優越的地位を不当に利用して、申請銀行の業務に係る取引の条件若しくは実施又は当該他業銀行業高度化等会社等の業務に係る取引の条件若しくは実施について不利益を与える行為が行われる著しいおそれがないと認められること" en "it is found that there is no significant risk of acts unjustly using a superior bargaining position to disadvantage customers of the applicant bank or the other-business banking advancement company, etc. in the terms or performance of transactions" status "open"]
def «第八号_優越的地位の不当利用のおそれがない» (w : «第十七条の五の二の事実»)
    («申請» : Ref «第十七条の五の二の認可の申請») : Prop :=
  w.«第十七条の五の二_優越的地位の不当利用の著しいおそれがない» «申請» = true

instance (w : «第十七条の五の二の事実») (a : Ref «第十七条の五の二の認可の申請») :
    Decidable («第八号_優越的地位の不当利用のおそれがない» w a) := by
  unfold «第八号_優越的地位の不当利用のおそれがない»; infer_instance

/-- 第二項第九号: 取引に伴い、業務に係る顧客の利益が不当に害される著しいおそれがないと認められること。 -/
@[provision "17_5_2/2/9", term "申請銀行又は当該認可に係る他業銀行業高度化等会社等が行う取引に伴い、申請銀行又は当該他業銀行業高度化等会社等が行う業務に係る顧客の利益が不当に害される著しいおそれがないと認められること" en "it is found that there is no significant risk of the interests of customers being unjustly harmed in connection with transactions of the applicant bank or the other-business banking advancement company, etc." status "open"]
def «第九号_顧客の利益が害されるおそれがない» (w : «第十七条の五の二の事実»)
    («申請» : Ref «第十七条の五の二の認可の申請») : Prop :=
  w.«第十七条の五の二_顧客の利益が不当に害される著しいおそれがない» «申請» = true

instance (w : «第十七条の五の二の事実») (a : Ref «第十七条の五の二の認可の申請») :
    Decidable («第九号_顧客の利益が害されるおそれがない» w a) := by
  unfold «第九号_顧客の利益が害されるおそれがない»; infer_instance

/-- 第二項: 各号に掲げる基準のすべてに適合する。 -/
@[provision "17_5_2/2", term "次に掲げる基準に適合する" en "conforms to the following criteria"]
def «審査基準に適合する» (w : «第十七条の五の二の事実») («申請» : Ref «第十七条の五の二の認可の申請») : Prop :=
  «第一号_資本金の額が十分» w «申請» ∧ «第二号_出資毀損時も良好» w «申請» ∧ «第三号_最近の状況が良好» w «申請» ∧
  «第四号_収支が良好» w «申請» ∧ «第五号_的確かつ公正に遂行» w «申請» ∧ «第六号_高度化等に資する» w «申請» ∧
  «第七号_運営に支障のおそれがない» w «申請» ∧ «第八号_優越的地位の不当利用のおそれがない» w «申請» ∧
  «第九号_顧客の利益が害されるおそれがない» w «申請»

instance (w : «第十七条の五の二の事実») (a : Ref «第十七条の五の二の認可の申請») :
    Decidable («審査基準に適合する» w a) := by
  unfold «審査基準に適合する»; infer_instance

/-- 第二項: 認可の申請があつた（認可申請書が金融庁長官に提出された）。 -/
@[provision "17_5_2/2", term "前項の規定による認可の申請があつた" en "an application for authorization under the preceding paragraph has been filed"]
def «認可の申請があつた» (w : «第十七条の五の二の事実») («申請» : Ref «第十七条の五の二の認可の申請») : Prop :=
  w.«第十七条の五の二_認可申請書を金融庁長官に提出した» «申請» = true

instance (w : «第十七条の五の二の事実») (a : Ref «第十七条の五の二の認可の申請») :
    Decidable («認可の申請があつた» w a) := by
  unfold «認可の申請があつた»; infer_instance

/-- 第二項: 金融庁長官は、前項の規定による認可の申請があつたときは、各号の基準に適合するかどうかを
審査するものとする。期限の定めはない。金融庁長官が申請銀行に対して負う。 -/
@[provision "17_5_2/2", term "金融庁長官は、前項の規定による認可の申請があつたときは、次に掲げる基準に適合するかどうかを審査するものとする" en "when an application for authorization under the preceding paragraph has been filed, the Commissioner of the Financial Services Agency is to examine whether it conforms to the following criteria"]
def «審査義務» (w : «第十七条の五の二の事実») («認可後» : «第十七条の五の二の会社の事実»)
    («申請銀行» : Ref «民法».«人») («申請» : Ref «第十七条の五の二の認可の申請») («判断の日» : Date) :
    Option (Duty «民法».«人» «国家行政組織法».«行政機関») :=
  if «認可の申請があつた» w «申請» ∧ «第一項の認可» w «認可後» «申請銀行» «申請» «判断の日» then
    some { obligor := .organ «金融庁設置法».«金融庁長官»
           owedTo := .person «申請銀行»
           deadline := .continuing }
  else none

/-- 第三項（第二項の準用）: 法第十六条の二第五項ただし書の認可の申請についての審査義務。 -/
@[provision "17_5_2/3", term "次に掲げる基準に適合するかどうかを審査するものとする" en "is to examine conformity with the criteria (as applied under paragraph 3)", applies "17_5_2/2"]
def «第三項による審査義務» (w : «第十七条の五の二の事実») («認可後» : «第十七条の五の二の会社の事実»)
    («申請銀行» : Ref «民法».«人») («申請» : Ref «第十七条の五の二の認可の申請») («判断の日» : Date) :
    Option (Duty «民法».«人» «国家行政組織法».«行政機関») :=
  if «認可の申請があつた» w «申請» ∧ «第三項の認可» w «認可後» «申請銀行» «申請» «判断の日» then
    some { obligor := .organ «金融庁設置法».«金融庁長官»
           owedTo := .person «申請銀行»
           deadline := .continuing }
  else none

/-- 第四項（第二項の準用）: 法第十六条の二第十三項において準用する同条第四項の認可又は同条第十六項の
認可の申請についての審査義務。 -/
@[provision "17_5_2/4", term "次に掲げる基準に適合するかどうかを審査するものとする" en "is to examine conformity with the criteria (as applied under paragraph 4)", applies "17_5_2/2"]
def «第四項による審査義務» (w : «第十七条の五の二の事実») («認可後» : «第十七条の五の二の会社の事実»)
    («申請銀行» : Ref «民法».«人») («申請» : Ref «第十七条の五の二の認可の申請») («判断の日» : Date) :
    Option (Duty «民法».«人» «国家行政組織法».«行政機関») :=
  if «認可の申請があつた» w «申請» ∧ «第四項の認可» w «認可後» «申請銀行» «申請» «判断の日» then
    some { obligor := .organ «金融庁設置法».«金融庁長官»
           owedTo := .person «申請銀行»
           deadline := .continuing }
  else none

/-- 第二項（第三項・第四項において準用する場合を含む。）の義務を満たす: 審査義務が生じていれば、
金融庁長官が各号の基準に適合するかどうかを審査している。 -/
@[provision "17_5_2/2"]
def «審査義務を満たす» (w : «第十七条の五の二の事実») («認可後» : «第十七条の五の二の会社の事実»)
    («申請銀行» : Ref «民法».«人») («申請» : Ref «第十七条の五の二の認可の申請») («判断の日» : Date) : Prop :=
  ((«審査義務» w «認可後» «申請銀行» «申請» «判断の日»).isSome ∨
      («第三項による審査義務» w «認可後» «申請銀行» «申請» «判断の日»).isSome ∨
      («第四項による審査義務» w «認可後» «申請銀行» «申請» «判断の日»).isSome) →
    w.«第十七条の五の二_金融庁長官が審査した» «申請» = true

instance (w : «第十七条の五の二の事実») (v : «第十七条の五の二の会社の事実») (b : Ref «民法».«人»)
    (a : Ref «第十七条の五の二の認可の申請») (d : Date) : Decidable («審査義務を満たす» w v b a d) := by
  unfold «審査義務を満たす»; infer_instance

end «銀行法施行規則»
