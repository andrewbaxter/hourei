import Horei
import Law.L129AC0000000089.Persons
import Law.L323AC0000000120.Organs
import Law.L410AC1000000130.Organs
import Law.L356AC0000000059.Art2
import Law.L356AC0000000059.Art52_24
import Law.L357M50000040010.Art34_18_2
import Law.L357M50000040010.Art17_5_2
import Law.L357M50000040010.Art34_19

/-! # 銀行法施行規則 第三十四条の十九の二（他業銀行業高度化等会社を子会社とすること等についての認可の申請等）

銀行持株会社が、他業銀行業高度化等会社の議決権を合算して基準議決権数を超えて取得し若しくは
保有すること又は外国の銀行業高度化等会社を子会社とすることについて認可を受けようとするときの
添付書面（第一項）、金融庁長官の審査基準（第二項）、法第五十二条の二十三第四項ただし書、
同条第十二項において準用する同条第三項及び同条第十五項の認可への準用（第三項・第四項）、
議決権の算定への法第二条第十一項の準用（第五項）を符号化する。銀行についての同じ構成の規定である
第十七条の五の二にならう。

読み方（関係による符号化。`Horei.Relation`）:

* 申請をする銀行持株会社と認可に係る会社は人（`Ref «民法».«人»`）、認可の申請は実体
  （`«第三十四条の十九の二の認可の申請»`）である。規定は申請時の状況 `w`（`«第三十四条の十九の二の事実»`）、
  認可に係る取得等の後の状況 `«認可後»`（第三十四条の十九の `«第三十四条の十九の会社の事実»`：法第五十二条の
  二十三の事実と第三十四条の十八の二の事実）、銀行持株会社（`«銀行持株会社»`）と申請を受け取る。同じ `Ref` は両方の
  状況で同じ者である。その銀行持株会社がその申請により認可を受けようとすることは銀行持株会社と申請の間の事実、
  申請する認可の種類、認可に係る会社、株式交換又は株式交付によるか、申請書の提出、添付した書面、審査をしたこと、第二項各号の判断は
  申請の事実とする（旧符号化の `«他業銀行業高度化等会社等の認可の申請»` の記録は、主体・二つの関係者・会社の記録を
  一の値に持たせていた。）。
* 旧符号化の `«議決権の取得等に係る会社»`（主体、第十四号に掲げる会社であるかの入力、第三十四条の十八の二の会社の
  事実を持つ記録）はなくなつた。会社は人であり、その類型は状況の事実から定義で判断する。後の条（第三十四条の
  二十九から第三十四条の三十一まで）は `«銀行持株会社に係る他業銀行業高度化等
  会社»`・`«銀行持株会社に係る外国の銀行業高度化等会社»` を状況、銀行持株会社と会社について呼ぶ。
* 法第五十二条の二十三第一項第十四号に掲げる会社は同号の定義（`«銀行法».«第五十二条の二十三第一項第十四号に掲げる
  会社»`）により、旧符号化の PLACEHOLDER（入力）はなくなつた。第三十四条の十九第三項の「他業銀行業高度化等会社」は
  同条が移行済みで本条を import しないので、同項の定義（`«第三十四条の十九第三項の他業銀行業高度化等会社»`）を呼ぶ
  （旧 PLACEHOLDER 357M50000040010:34_19/3 はなくなつた。）。本条は第三十四条の十八の二に規定する会社を名指さないので、その定義（第三十四条の十九の
  `«第三十四条の十九_第三十四条の十八の二に規定する会社»`）を包む定義は置かない。外国の銀行業高度化等会社の
  「外国の」は、第三十四条の十九第三項が除く外国の会社と同じく法第十六条の二の `«外国の会社»` による（旧符号化は
  外国法人であることによつた。）。
* 子会社（法第二条第八項）、議決権の数（同条第十一項、本条第五項により準用）、会社の類型は認可後の状況で判断し、
  銀行持株会社であること（法第二条第十三項）は申請時の状況で判断する（旧符号化と同じ。）。基準議決権数は法第
  五十二条の二十四第一項の `«第五十二条の二十四_基準議決権数»` と `«第五十二条の二十四_合算してその基準議決権数を
  超える»` により、「当該銀行持株会社若しくはその子会社」は法第十六条の二の `«当該銀行又はその子会社»` による（旧
  `«銀行及びその子会社の番号»` はなくなつた。）。
* 第三項の「引き続き」は、申請時の状況と認可後の状況のいずれにおいても超えて保有し、又は子会社であることとする
  （旧符号化と同じ。）。
* 第五号の「国内の会社の議決権を合算してその基準議決権数を超えて保有することとなる」は、認可後の状況の人
  （`«この状況の人»`）のうち、認可後は超えて保有し申請時は超えて保有していない国内の会社（法第二条の
  `«国内の会社»`）があることとする。認可に係る会社そのものは第四号の書面で足りるので除く（第三十四条の十九第一項
  第五号と同じ。旧符号化は入力した国内の会社の一覧によつた。）。
* 添付書面は、旧符号化と同じく書面の種類（`«銀行持株会社の認可の添付書面»`）の一覧を申請の事実として問い、各号の
  書面をその一覧で定める（後の条が第四号の書面を用いる。）。第二項各号の基準は判断を要する事項であり、
  `status "open"` の入力とする。
* 本条は提出先と審査をする者を金融庁長官と名指すので、提出義務は銀行持株会社が金融庁長官
  （`«金融庁設置法».«金融庁長官»`）に対して負い、審査義務は金融庁長官が銀行持株会社に対して負う（旧符号化は
  `Option Deadline`）。いずれも期限の定めがないので `.continuing` とする。
* 「子会社等」は書面の記載の範囲を示すだけで、この条の結論を左右しないので定義しない。
* 旧符号化の `lint: allow duplicate-field 34_19_2/1`（第十七条の五の二の審査の基準の事実とは別の申請・別の判断である。）は
  報告されなくなつたので外した。
-/



open Horei «銀行法»

namespace «銀行法施行規則»

instrument "357M50000040010" "357M50000040010_20260930_508M60000002086" "府省令" "銀行法施行規則"

/-! ## 第三十四条の十九の二 -/

/-- 申請する認可の種類。 -/
@[provision "34_19_2/1", term "認可" context "を子会社とすることについての認可を受けようとするときは" en "authorization (which one is applied for)"]
inductive «申請する認可» where
  /-- 第一項: 他業銀行業高度化等会社の議決権を基準議決権数を超えて取得し若しくは保有すること
  又は外国の銀行業高度化等会社を子会社とすることについての認可（法第五十二条の二十三第三項）。 -/
  | «取得保有又は子会社とすることについての認可»
  /-- 第三項: 法第五十二条の二十三第四項ただし書の認可。 -/
  | «法第五十二条の二十三第四項ただし書の認可»
  /-- 第四項: 法第五十二条の二十三第十二項において準用する同条第三項の認可。 -/
  | «法第五十二条の二十三第十二項において準用する同条第三項の認可»
  /-- 第四項: 法第五十二条の二十三第十五項の認可。 -/
  | «法第五十二条の二十三第十五項の認可»
  deriving Repr, DecidableEq
attribute [provision "34_19_2/1", term "当該銀行持株会社若しくはその子会社が合算して他業銀行業高度化等会社の議決権をその基準議決権数を超えて取得し、若しくは保有すること又は外国の銀行業高度化等会社（法第五十二条の二十三第一項第十四号に掲げる会社をいう。以下この条、第五款及び第三十五条第三項第六号において同じ。）を子会社とすることについての認可" en "authorization for acquiring or holding voting rights of an other-business banking-enhancement company in excess of the base number, or making a foreign banking-enhancement company a subsidiary"] «銀行法施行規則».«申請する認可».«取得保有又は子会社とすることについての認可»
attribute [provision "34_19_2/3", term "法第五十二条の二十三第四項ただし書の認可" en "authorization under the proviso of Article 52-23(4) of the Act"] «銀行法施行規則».«申請する認可».«法第五十二条の二十三第四項ただし書の認可»
attribute [provision "34_19_2/4", term "法第五十二条の二十三第十二項において準用する同条第三項の認可" en "authorization under Article 52-23(3) of the Act as applied mutatis mutandis under paragraph 12 of that Article"] «銀行法施行規則».«申請する認可».«法第五十二条の二十三第十二項において準用する同条第三項の認可»
attribute [provision "34_19_2/4", term "同条第十五項の認可" en "authorization under paragraph 15 of that Article"] «銀行法施行規則».«申請する認可».«法第五十二条の二十三第十五項の認可»

/-- 第一項各号: 認可申請書に添付する書面。 -/
@[provision "34_19_2/1", term "書面" context "次に掲げる書面を添付して" en "document (kind attached to the application)"]
inductive «銀行持株会社の認可の添付書面» where
  /-- 第一号: 理由書。 -/
  | «理由書»
  /-- 第二号イ: 銀行の業務に関する知識及び経験を有する従業員の確保の状況を記載した書面。 -/
  | «従業員の確保の状況を記載した書面»
  /-- 第二号ロ（１）: 株式交換に係る株主総会の議事録その他必要な手続があつたことを証する書面。 -/
  | «株式交換に係る株主総会の議事録等»
  /-- 第二号ロ（２）: 株式交換契約の内容を記載した書面。 -/
  | «株式交換契約の内容を記載した書面»
  /-- 第二号ロ（３）: 株式交換費用を記載した書面。 -/
  | «株式交換費用を記載した書面»
  /-- 第二号ハ（１）: 株式交付に係る株主総会の議事録その他必要な手続があつたことを証する書面。 -/
  | «株式交付に係る株主総会の議事録等»
  /-- 第二号ハ（２）: 株式交付計画の内容を記載した書面。 -/
  | «株式交付計画の内容を記載した書面»
  /-- 第二号ハ（３）: 株式交付費用を記載した書面。 -/
  | «株式交付費用を記載した書面»
  /-- 第三号イ: 銀行持株会社及びその子会社等につき連結して記載した最終の貸借対照表等その他最近における業務、
  財産及び損益の状況を知ることができる書面。 -/
  | «連結した最終の貸借対照表等»
  /-- 第三号ロ: 認可後における銀行持株会社及びその子会社等の収支及び連結自己資本比率の見込みを記載した書面。 -/
  | «収支及び連結自己資本比率の見込みを記載した書面»
  /-- 第四号イ: 認可に係る会社の名称及び主たる営業所又は事務所の位置を記載した書面。 -/
  | «名称及び主たる営業所等の位置を記載した書面»
  /-- 第四号ロ: 認可に係る会社の業務の内容及び当該業務を遂行する体制を記載した書面。 -/
  | «業務の内容及び体制を記載した書面»
  /-- 第四号ハ: 認可に係る会社の最終の貸借対照表等その他最近における業務、財産及び損益の状況を知ることが
  できる書面。 -/
  | «認可に係る会社の最終の貸借対照表等»
  /-- 第四号ニ: 認可に係る会社の役員の役職名及び氏名又は名称を記載した書面。 -/
  | «役員の役職名及び氏名等を記載した書面»
  /-- 第五号: 基準議決権数を超えて保有することとなる国内の会社の名称及び業務の内容を記載した書面。 -/
  | «国内の会社の名称及び業務の内容を記載した書面»
  /-- 第六号: その他次項の規定による審査をするため参考となるべき事項を記載した書面。 -/
  | «審査の参考となるべき事項を記載した書面»
  deriving Repr, DecidableEq
attribute [provision "34_19_2/1/1", term "理由書" en "statement of reasons"] «銀行法施行規則».«銀行持株会社の認可の添付書面».«理由書»
attribute [provision "34_19_2/1/2/1", term "銀行の業務に関する知識及び経験を有する従業員の確保の状況を記載した書面" en "a document stating the status of securing employees with knowledge and experience of banking business"] «銀行法施行規則».«銀行持株会社の認可の添付書面».«従業員の確保の状況を記載した書面»
attribute [provision "34_19_2/1/2/2/1", term "株主総会の議事録その他必要な手続があつたことを証する書面" en "the minutes of the shareholders' meeting or other documents proving that the necessary procedures were taken (share exchange)"] «銀行法施行規則».«銀行持株会社の認可の添付書面».«株式交換に係る株主総会の議事録等»
attribute [provision "34_19_2/1/2/2/2", term "株式交換契約の内容を記載した書面" en "a document stating the contents of the share exchange agreement"] «銀行法施行規則».«銀行持株会社の認可の添付書面».«株式交換契約の内容を記載した書面»
attribute [provision "34_19_2/1/2/2/3", term "株式交換費用を記載した書面" en "a document stating the share exchange costs"] «銀行法施行規則».«銀行持株会社の認可の添付書面».«株式交換費用を記載した書面»
attribute [provision "34_19_2/1/2/3/1", term "株主総会の議事録その他必要な手続があつたことを証する書面" en "the minutes of the shareholders' meeting or other documents proving that the necessary procedures were taken (share delivery)"] «銀行法施行規則».«銀行持株会社の認可の添付書面».«株式交付に係る株主総会の議事録等»
attribute [provision "34_19_2/1/2/3/2", term "株式交付計画の内容を記載した書面" en "a document stating the contents of the share delivery plan"] «銀行法施行規則».«銀行持株会社の認可の添付書面».«株式交付計画の内容を記載した書面»
attribute [provision "34_19_2/1/2/3/3", term "株式交付費用を記載した書面" en "a document stating the share delivery costs"] «銀行法施行規則».«銀行持株会社の認可の添付書面».«株式交付費用を記載した書面»
attribute [provision "34_19_2/1/3/1", term "当該銀行持株会社及びその子会社等につき連結して記載した最終の貸借対照表、損益計算書及び株主資本等変動計算書（これらに類する書面を含む。）その他これらの会社の最近における業務、財産及び損益の状況を知ることができる書面" en "the latest consolidated balance sheet, profit and loss statement and statement of changes in shareholders' equity (including similar documents) of the bank holding company and its subsidiaries, etc. and other documents showing the recent state of business, assets and profit and loss of these companies"] «銀行法施行規則».«銀行持株会社の認可の添付書面».«連結した最終の貸借対照表等»
attribute [provision "34_19_2/1/3/2", term "当該認可後における当該銀行持株会社及びその子会社等（子会社等となる会社を含む。）の収支及び連結自己資本比率の見込みを記載した書面" en "a document stating the projected income and expenditure and consolidated capital adequacy ratio of the bank holding company and its subsidiaries, etc. (including companies becoming subsidiaries, etc.) after the authorization"] «銀行法施行規則».«銀行持株会社の認可の添付書面».«収支及び連結自己資本比率の見込みを記載した書面»
attribute [provision "34_19_2/1/4/1", term "名称及び主たる営業所又は事務所の位置を記載した書面" en "a document stating the name and the location of the principal business office or office"] «銀行法施行規則».«銀行持株会社の認可の添付書面».«名称及び主たる営業所等の位置を記載した書面»
attribute [provision "34_19_2/1/4/2", term "業務の内容及び当該業務を遂行する体制を記載した書面" en "a document stating the business and the system for conducting it"] «銀行法施行規則».«銀行持株会社の認可の添付書面».«業務の内容及び体制を記載した書面»
attribute [provision "34_19_2/1/4/3", term "最終の貸借対照表、損益計算書及び株主資本等変動計算書（これらに類する書面を含む。）その他最近における業務、財産及び損益の状況を知ることができる書面" en "the latest balance sheet, profit and loss statement and statement of changes in shareholders' equity (including similar documents) and other documents showing the recent state of business, assets and profit and loss"] «銀行法施行規則».«銀行持株会社の認可の添付書面».«認可に係る会社の最終の貸借対照表等»
attribute [provision "34_19_2/1/4/4", term "役員（役員が法人であるときは、その職務を行うべき者を含む。）の役職名及び氏名又は名称を記載した書面" en "a document stating the titles and names of the officers (including, where an officer is a juridical person, the person to perform its duties)"] «銀行法施行規則».«銀行持株会社の認可の添付書面».«役員の役職名及び氏名等を記載した書面»
attribute [provision "34_19_2/1/5", term "当該国内の会社の名称及び業務の内容を記載した書面" en "a document stating the name and business of the domestic company"] «銀行法施行規則».«銀行持株会社の認可の添付書面».«国内の会社の名称及び業務の内容を記載した書面»
attribute [provision "34_19_2/1/6", term "その他次項の規定による審査をするため参考となるべき事項を記載した書面" en "a document stating other matters useful for the examination under the following paragraph"] «銀行法施行規則».«銀行持株会社の認可の添付書面».«審査の参考となるべき事項を記載した書面»

/-- 第一項・第二項: 銀行持株会社がする、本条の認可（他業銀行業高度化等会社を子会社とすること等についての認可）に
ついての一の申請。 -/
@[provision "34_19_2/1", term "認可申請書" en "application for authorization", entity]
structure «第三十四条の十九の二の認可の申請» where
  deriving Repr, DecidableEq

/-- 第三十四条の十九の二の認可の申請に関する事実（申請時の状況）。子会社・議決権・会社の類型の事実は第三十四条の
十九の会社の事実による。 -/
@[provision "34_19_2", situation]
structure «第三十四条の十九の二の事実» extends «第三十四条の十九の会社の事実» where
  /-- 第一項: その銀行持株会社がその申請により本条の認可を受けようとするか。 -/
  «第三十四条の十九の二_認可を受けようとする» :
    («銀行持株会社» : Ref «民法».«人») → («申請» : Ref «第三十四条の十九の二の認可の申請») → Bool
  /-- その申請が求める認可の種類。 -/
  «第三十四条の十九の二_申請する認可» : Ref «第三十四条の十九の二の認可の申請» → «申請する認可»
  /-- その申請に係る会社（当該認可に係る他業銀行業高度化等会社又は外国の銀行業高度化等会社）。 -/
  «第三十四条の十九の二_認可に係る会社» : Ref «第三十四条の十九の二の認可の申請» → Ref «民法».«人»
  /-- 第一項第二号ロ: 株式交換により取得し、若しくは保有しようとし、又は子会社としようとするか。 -/
  «第三十四条の十九の二_株式交換により取得し保有し又は子会社としようとする» : Ref «第三十四条の十九の二の認可の申請» → Bool
  /-- 第一項第二号ハ: 株式交付により取得し、若しくは保有しようとし、又は子会社としようとするか。 -/
  «第三十四条の十九の二_株式交付により取得し保有し又は子会社としようとする» : Ref «第三十四条の十九の二の認可の申請» → Bool
  /-- 第一項: 認可申請書を金融庁長官に提出したか。 -/
  «第三十四条の十九の二_認可申請書を提出した» : Ref «第三十四条の十九の二の認可の申請» → Bool
  /-- 第一項: 認可申請書に添付した書面。 -/
  «第三十四条の十九の二_添付した書面» :
    Ref «第三十四条の十九の二の認可の申請» → List «銀行持株会社の認可の添付書面»
  /-- 第二項: 金融庁長官がその申請について第二項各号の基準に適合するかどうかを審査したか。 -/
  «第三十四条の十九の二_基準に適合するかどうかを審査した» : Ref «第三十四条の十九の二の認可の申請» → Bool
  /-- 第二項第一号: 申請の時において申請者及びその子会社等の収支が良好であり、かつ、取得等の後も
  良好に推移することが見込まれるか（不確定概念）。 -/
  «第三十四条の十九の二_収支が良好であり良好に推移することが見込まれる» :
    Ref «第三十四条の十九の二の認可の申請» → Bool
  /-- 第二項第二号: 認可に係る会社に対する出資が全額毀損した場合であつても、申請者及びその
  子会社等（当該認可により子会社等となる会社を除く。）の財産及び損益の状況が良好であることが
  見込まれるか（不確定概念）。 -/
  «第三十四条の十九の二_出資が全額毀損した場合でも財産及び損益の状況が良好であることが見込まれる» :
    Ref «第三十四条の十九の二の認可の申請» → Bool
  /-- 第二項第三号: 認可に係る会社がその業務を的確かつ公正に遂行することができるか（不確定概念）。 -/
  «第三十四条の十九の二_業務を的確かつ公正に遂行することができる» : Ref «第三十四条の十九の二の認可の申請» → Bool
  /-- 第二項第四号: 取得等により、子会社である銀行の営む銀行業の高度化若しくは当該銀行の利用者の
  利便の向上又は地域の活性化、産業の生産性の向上その他の持続可能な社会の構築に資すると見込まれるか
  （不確定概念）。 -/
  «第三十四条の十九の二_銀行業の高度化等に資すると見込まれる» : Ref «第三十四条の十九の二の認可の申請» → Bool
  /-- 第二項第五号: 申請者の業務の状況に照らし、取得等の後も子会社である銀行の業務の健全かつ適切な
  運営に支障を来す著しいおそれがないと認められるか（不確定概念）。 -/
  «第三十四条の十九の二_銀行の業務の健全かつ適切な運営に支障を来す著しいおそれがない» :
    Ref «第三十四条の十九の二の認可の申請» → Bool
  /-- 第二項第六号: 子会社である銀行又は認可に係る会社の顧客に対し、取引上の優越的地位を不当に
  利用して取引の条件又は実施について不利益を与える行為が行われる著しいおそれがないと認められるか
  （不確定概念）。 -/
  «第三十四条の十九の二_優越的地位の不当な利用のおそれがない» : Ref «第三十四条の十九の二の認可の申請» → Bool
  /-- 第二項第七号: 子会社である銀行又は認可に係る会社が行う取引に伴い、これらが行う業務に係る
  顧客の利益が不当に害される著しいおそれがないと認められるか（不確定概念）。 -/
  «第三十四条の十九の二_顧客の利益が不当に害されるおそれがない» : Ref «第三十四条の十九の二の認可の申請» → Bool
attribute [provision "34_19_2/1", term "受けようとする" en "seeks to obtain (the authorization)"] «銀行法施行規則».«第三十四条の十九の二の事実».«第三十四条の十九の二_認可を受けようとする»
attribute [provision "34_19_2/1", term "認可" context "を子会社とすることについての認可を受けようとするときは" en "the authorization applied for"] «銀行法施行規則».«第三十四条の十九の二の事実».«第三十四条の十九の二_申請する認可»
attribute [provision "34_19_2/1/4", term "当該認可に係る他業銀行業高度化等会社又は外国の銀行業高度化等会社（次項において「他業銀行業高度化等会社等」という" en "the other-business or foreign banking-enhancement company to which the authorization pertains (\"other-business banking-enhancement company, etc.\")"] «銀行法施行規則».«第三十四条の十九の二の事実».«第三十四条の十九の二_認可に係る会社»
attribute [provision "34_19_2/1/2/2", term "株式交換により当該銀行持株会社若しくはその子会社が合算して他業銀行業高度化等会社の議決権をその基準議決権数を超えて取得し、若しくは保有しようとする場合又は外国の銀行業高度化等会社を子会社としようとする" en "acquires or holds, or makes a subsidiary, by share exchange"] «銀行法施行規則».«第三十四条の十九の二の事実».«第三十四条の十九の二_株式交換により取得し保有し又は子会社としようとする»
attribute [provision "34_19_2/1/2/3", term "株式交付により当該銀行持株会社若しくはその子会社が合算して他業銀行業高度化等会社の議決権をその基準議決権数を超えて取得し、若しくは保有しようとする場合又は外国の銀行業高度化等会社を子会社としようとする" en "acquires or holds, or makes a subsidiary, by share delivery"] «銀行法施行規則».«第三十四条の十九の二の事実».«第三十四条の十九の二_株式交付により取得し保有し又は子会社としようとする»
attribute [provision "34_19_2/1", term "金融庁長官に提出" en "submits to the Commissioner of the Financial Services Agency"] «銀行法施行規則».«第三十四条の十九の二の事実».«第三十四条の十九の二_認可申請書を提出した»
attribute [provision "34_19_2/1", term "認可申請書に次に掲げる書面を添付" en "documents attached to the application"] «銀行法施行規則».«第三十四条の十九の二の事実».«第三十四条の十九の二_添付した書面»
attribute [provision "34_19_2/2", term "次に掲げる基準に適合するかどうかを審査" actor "金融庁長官" en "has been examined by the Commissioner of the Financial Services Agency for conformity with the standards"] «銀行法施行規則».«第三十四条の十九の二の事実».«第三十四条の十九の二_基準に適合するかどうかを審査した»
attribute [provision "34_19_2/2/1", term "当該申請の時において、申請をした銀行持株会社及びその子会社等の収支が良好であり、かつ、当該銀行持株会社若しくはその子会社が合算して当該認可に係る他業銀行業高度化等会社についてその基準議決権数を超える議決権を取得し、若しくは保有し、又は外国の銀行業高度化等会社を子会社とした後も良好に推移することが見込まれること" status "open" en "at the time of the application the income and expenditure of the applicant and its subsidiaries, etc. are sound and are expected to remain sound after the acquisition, holding or making of a subsidiary"] «銀行法施行規則».«第三十四条の十九の二の事実».«第三十四条の十九の二_収支が良好であり良好に推移することが見込まれる»
attribute [provision "34_19_2/2/2", term "当該申請に係る他業銀行業高度化等会社等に対する出資が全額毀損した場合であつても、申請をした銀行持株会社及びその子会社等（当該認可により子会社等となる会社を除く。）の財産及び損益の状況が良好であることが見込まれること" status "open" en "even if the investment in the company is wholly lost, the assets and profit and loss of the applicant and its subsidiaries, etc. (excluding companies becoming subsidiaries, etc. by the authorization) are expected to be sound"] «銀行法施行規則».«第三十四条の十九の二の事実».«第三十四条の十九の二_出資が全額毀損した場合でも財産及び損益の状況が良好であることが見込まれる»
attribute [provision "34_19_2/2/3", term "当該認可に係る他業銀行業高度化等会社等がその業務を的確かつ公正に遂行することができること" status "open" en "the company pertaining to the authorization is able to conduct its business properly and fairly"] «銀行法施行規則».«第三十四条の十九の二の事実».«第三十四条の十九の二_業務を的確かつ公正に遂行することができる»
attribute [provision "34_19_2/2/4", term "当該申請をした銀行持株会社若しくはその子会社が合算して当該認可に係る他業銀行業高度化等会社の議決権をその基準議決権数を超えて取得し、若しくは保有すること又は外国の銀行業高度化等会社を子会社とすることにより、当該銀行持株会社の子会社である銀行の営む銀行業の高度化若しくは当該銀行の利用者の利便の向上又は地域の活性化、産業の生産性の向上その他の持続可能な社会の構築に資すると見込まれること" status "open" en "the acquisition, holding or making of a subsidiary is expected to contribute to the advancement of the banking business of the subsidiary bank, the convenience of its users, regional revitalization, improved industrial productivity or other building of a sustainable society"] «銀行法施行規則».«第三十四条の十九の二の事実».«第三十四条の十九の二_銀行業の高度化等に資すると見込まれる»
attribute [provision "34_19_2/2/5", term "当該申請をした銀行持株会社の業務の状況に照らし、当該銀行持株会社若しくはその子会社が合算して当該認可に係る他業銀行業高度化等会社の議決権をその基準議決権数を超えて取得し、若しくは保有し、又は外国の銀行業高度化等会社を子会社とした後も、当該銀行持株会社の子会社である銀行の業務の健全かつ適切な運営に支障を来す著しいおそれがないと認められること" status "open" en "in light of the applicant's business, it is found that there is no significant risk of hindering the sound and appropriate operation of the subsidiary bank's business even after the acquisition, holding or making of a subsidiary"] «銀行法施行規則».«第三十四条の十九の二の事実».«第三十四条の十九の二_銀行の業務の健全かつ適切な運営に支障を来す著しいおそれがない»
attribute [provision "34_19_2/2/6", term "当該申請をした銀行持株会社の子会社である銀行又は当該認可に係る他業銀行業高度化等会社等の顧客に対し、当該銀行の銀行としての取引上の優越的地位又は当該他業銀行業高度化等会社等の業務における取引上の優越的地位を不当に利用して、当該銀行の業務に係る取引の条件若しくは実施又は当該他業銀行業高度化等会社等の業務に係る取引の条件若しくは実施について不利益を与える行為が行われる著しいおそれがないと認められること" status "open" en "it is found that there is no significant risk of acts unjustly using a superior bargaining position to disadvantage customers of the subsidiary bank or the company in the terms or performance of transactions"] «銀行法施行規則».«第三十四条の十九の二の事実».«第三十四条の十九の二_優越的地位の不当な利用のおそれがない»
attribute [provision "34_19_2/2/7", term "当該申請をした銀行持株会社の子会社である銀行又は当該認可に係る他業銀行業高度化等会社等が行う取引に伴い、当該銀行持株会社の子会社である銀行又は当該他業銀行業高度化等会社等が行う業務に係る顧客の利益が不当に害される著しいおそれがないと認められること" status "open" en "it is found that there is no significant risk of the interests of customers being unjustly harmed in connection with transactions of the subsidiary bank or the company"] «銀行法施行規則».«第三十四条の十九の二の事実».«第三十四条の十九の二_顧客の利益が不当に害されるおそれがない»

/-! ## 用語 -/

/-- 第一項括弧書: 法第五十二条の二十三第一項第十四号に掲げる会社である（同号の定義を当該銀行持株会社と当該会社に
ついて呼ぶ。）。 -/
@[provision "34_19_2/1", term "法第五十二条の二十三第一項第十四号に掲げる会社" en "a company listed in Article 52-23(1)(xiv) of the Act"]
def «法第五十二条の二十三第一項第十四号に掲げる会社» (w : «第三十四条の十九の会社の事実»)
    («当該銀行持株会社» «当該会社» : Ref «民法».«人») («判断の日» : Date) : Prop :=
  «銀行法».«第五十二条の二十三第一項第十四号に掲げる会社» «判断の日» w.«to第十六条の二の事実» «当該銀行持株会社» «当該会社»

instance (w : «第三十四条の十九の会社の事実») (h c : Ref «民法».«人») (d : Date) :
    Decidable («法第五十二条の二十三第一項第十四号に掲げる会社» w h c d) := by
  unfold «法第五十二条の二十三第一項第十四号に掲げる会社»; infer_instance

/-- 「他業銀行業高度化等会社」とは、法第五十二条の二十三第一項第十四号に掲げる会社（第三十四条の
十八の二に規定する会社及び外国の会社を除く。）をいう（第三十四条の十九第三項の定義を呼ぶ。）。 -/
@[provision "34_19_2/1", term "他業銀行業高度化等会社" context "銀行持株会社は、当該銀行持株会社若しくはその子会社が合算して他業銀行業高度化等会社"
    en "other-business banking-enhancement company (holding company group)"]
def «銀行持株会社に係る他業銀行業高度化等会社» (w : «第三十四条の十九の会社の事実»)
    («当該銀行持株会社» «当該会社» : Ref «民法».«人») («判断の日» : Date) : Prop :=
  «第三十四条の十九第三項の他業銀行業高度化等会社» «判断の日» w «当該銀行持株会社» «当該会社»

instance (w : «第三十四条の十九の会社の事実») (h c : Ref «民法».«人») (d : Date) :
    Decidable («銀行持株会社に係る他業銀行業高度化等会社» w h c d) := by
  unfold «銀行持株会社に係る他業銀行業高度化等会社»; infer_instance

/-- 第一項: 「外国の銀行業高度化等会社」とは、法第五十二条の二十三第一項第十四号に掲げる会社
（外国の会社であるもの）をいう。 -/
@[provision "34_19_2/1", term "外国の銀行業高度化等会社（法第五十二条の二十三第一項第十四号に掲げる会社をいう。以下この条、第五款及び第三十五条第三項第六号において同じ。）"
    en "foreign banking-enhancement company (a company listed in Article 52-23(1)(xiv) of the Act)"]
def «銀行持株会社に係る外国の銀行業高度化等会社» (w : «第三十四条の十九の会社の事実»)
    («当該銀行持株会社» «当該会社» : Ref «民法».«人») («判断の日» : Date) : Prop :=
  «法第五十二条の二十三第一項第十四号に掲げる会社» w «当該銀行持株会社» «当該会社» «判断の日» ∧
  «銀行法».«外国の会社» w.«to人及び法人の事実» «当該会社»

instance (w : «第三十四条の十九の会社の事実») (h c : Ref «民法».«人») (d : Date) :
    Decidable («銀行持株会社に係る外国の銀行業高度化等会社» w h c d) := by
  unfold «銀行持株会社に係る外国の銀行業高度化等会社»; infer_instance

/-- 第五項: 法第二条第十一項の規定の、第一項等に規定する議決権への準用。 -/
@[provision "34_19_2/5", term "法第二条第十一項の規定は、第一項並びに第二項第一号、第四号及び第五号（これらの規定を前二項において準用する場合を含む。）並びに第三項に規定する議決権について準用する" en "Article 2(11) of the Act applies mutatis mutandis to the voting rights prescribed in paragraph 1, items 1, 4 and 5 of paragraph 2 (including as applied mutatis mutandis under the preceding two paragraphs) and paragraph 3", entity]
structure «第三十四条の十九の二第五項の準用» where
  deriving Repr, DecidableEq

/-- 第五項: 当該銀行持株会社又はその子会社が合算して当該会社の議決権をその基準議決権数を超えて
保有する。第一項等に規定する議決権の数は、法第二条第十一項を準用して数える。 -/
@[provision "34_19_2/5", term "第一項並びに第二項第一号、第四号及び第五号（これらの規定を前二項において準用する場合を含む。）並びに第三項に規定する議決権" en "the voting rights prescribed in paragraph 1, items 1, 4 and 5 of paragraph 2 and paragraph 3 (held together in excess of the base number, counted under Article 2(11) of the Act)", applies "356AC0000000059:2/11"]
def «銀行持株会社等が合算して基準議決権数を超えて保有する» (w : «銀行法».«子会社の事実»)
    («当該銀行持株会社» «当該会社» : Ref «民法».«人») : Prop :=
  «第五十二条の二十四_合算してその基準議決権数を超える» w
    («当該銀行又はその子会社» w «当該銀行持株会社») «当該会社»

instance (w : «銀行法».«子会社の事実») (h c : Ref «民法».«人») :
    Decidable («銀行持株会社等が合算して基準議決権数を超えて保有する» w h c) := by
  unfold «銀行持株会社等が合算して基準議決権数を超えて保有する»; infer_instance

/-- 第一項: 当該銀行持株会社若しくはその子会社が合算して他業銀行業高度化等会社の議決権をその基準議決権数を
超えて取得し、若しくは保有すること又は外国の銀行業高度化等会社を子会社とすること（認可後の状況で判断する。）。 -/
@[provision "34_19_2/1", term "当該銀行持株会社若しくはその子会社が合算して他業銀行業高度化等会社の議決権をその基準議決権数を超えて取得し、若しくは保有すること又は外国の銀行業高度化等会社（法第五十二条の二十三第一項第十四号に掲げる会社をいう。以下この条、第五款及び第三十五条第三項第六号において同じ。）を子会社とすること" en "the bank holding company or its subsidiaries together acquiring or holding voting rights of an other-business banking-enhancement company in excess of the base number, or making a foreign banking-enhancement company a subsidiary"]
def «他業銀行業高度化等会社の議決権の取得保有又は子会社とすること» («認可後» : «第三十四条の十九の会社の事実»)
    («当該銀行持株会社» «当該会社» : Ref «民法».«人») («判断の日» : Date) : Prop :=
  («銀行持株会社に係る他業銀行業高度化等会社» «認可後» «当該銀行持株会社» «当該会社» «判断の日» ∧
    «銀行持株会社等が合算して基準議決権数を超えて保有する» «認可後».«to子会社の事実» «当該銀行持株会社»
      «当該会社») ∨
  («銀行持株会社に係る外国の銀行業高度化等会社» «認可後» «当該銀行持株会社» «当該会社» «判断の日» ∧
    «銀行法».«子会社» «認可後».«to子会社の事実» «当該銀行持株会社» «当該会社»)

instance (v : «第三十四条の十九の会社の事実») (h c : Ref «民法».«人») (d : Date) :
    Decidable («他業銀行業高度化等会社の議決権の取得保有又は子会社とすること» v h c d) := by
  unfold «他業銀行業高度化等会社の議決権の取得保有又は子会社とすること»; infer_instance

/-! ## 各項の認可を受けようとする場合 -/

/-- 第一項: 銀行持株会社が、その申請により、当該銀行持株会社若しくはその子会社が合算して他業銀行業高度化等
会社の議決権をその基準議決権数を超えて取得し、若しくは保有すること又は外国の銀行業高度化等会社を子会社とする
ことについての認可を受けようとするとき。 -/
@[provision "34_19_2/1", term "当該銀行持株会社若しくはその子会社が合算して他業銀行業高度化等会社の議決権をその基準議決権数を超えて取得し、若しくは保有すること又は外国の銀行業高度化等会社（法第五十二条の二十三第一項第十四号に掲げる会社をいう。以下この条、第五款及び第三十五条第三項第六号において同じ。）を子会社とすることについての認可を受けようとする" en "seeks the authorization under paragraph 1"]
def «第一項の認可を受けようとする» (w : «第三十四条の十九の二の事実») («認可後» : «第三十四条の十九の会社の事実»)
    («銀行持株会社» : Ref «民法».«人») («申請» : Ref «第三十四条の十九の二の認可の申請») («判断の日» : Date) : Prop :=
  «銀行法».«銀行持株会社» w.«to持株会社の事実» «銀行持株会社» ∧
  w.«第三十四条の十九の二_認可を受けようとする» «銀行持株会社» «申請» = true ∧
  w.«第三十四条の十九の二_申請する認可» «申請» = .«取得保有又は子会社とすることについての認可» ∧
  «他業銀行業高度化等会社の議決権の取得保有又は子会社とすること» «認可後» «銀行持株会社»
    (w.«第三十四条の十九の二_認可に係る会社» «申請») «判断の日»

instance (w : «第三十四条の十九の二の事実») (v : «第三十四条の十九の会社の事実») (h : Ref «民法».«人»)
    (a : Ref «第三十四条の十九の二の認可の申請») (d : Date) : Decidable («第一項の認可を受けようとする» w v h a d) := by
  unfold «第一項の認可を受けようとする»; infer_instance

/-- 第三項: 法第五十二条の二十三第四項ただし書の認可のうち、銀行持株会社若しくはその子会社が
合算してその基準議決権数を超えて取得し、若しくは保有することとなつた他業銀行業高度化等会社の議決権
について引き続きその基準議決権数を超えて保有すること又は子会社となつた外国の銀行業高度化等会社を
引き続き子会社とすることについての認可（申請時と認可後のいずれにおいても超え、又は子会社である。）を
受けようとするとき。 -/
@[provision "34_19_2/3", term "法第五十二条の二十三第四項ただし書の認可（銀行持株会社若しくはその子会社が合算してその基準議決権数を超えて取得し、若しくは保有することとなつた他業銀行業高度化等会社の議決権について引き続きその基準議決権数を超えて保有すること又は子会社となつた外国の銀行業高度化等会社を引き続き子会社とすることについての認可に限る。）" en "authorization under the proviso of Article 52-23(4) of the Act (limited to continuing to hold voting rights in excess of the base number, or continuing to have a foreign banking-enhancement company as a subsidiary)"]
def «第三項の認可を受けようとする» (w : «第三十四条の十九の二の事実») («認可後» : «第三十四条の十九の会社の事実»)
    («銀行持株会社» : Ref «民法».«人») («申請» : Ref «第三十四条の十九の二の認可の申請») («判断の日» : Date) : Prop :=
  «銀行法».«銀行持株会社» w.«to持株会社の事実» «銀行持株会社» ∧
  w.«第三十四条の十九の二_認可を受けようとする» «銀行持株会社» «申請» = true ∧
  w.«第三十四条の十九の二_申請する認可» «申請» = .«法第五十二条の二十三第四項ただし書の認可» ∧
  ((«銀行持株会社に係る他業銀行業高度化等会社» «認可後» «銀行持株会社» (w.«第三十四条の十九の二_認可に係る会社» «申請») «判断の日» ∧
      «銀行持株会社等が合算して基準議決権数を超えて保有する» w.«to子会社の事実» «銀行持株会社»
        (w.«第三十四条の十九の二_認可に係る会社» «申請») ∧
      «銀行持株会社等が合算して基準議決権数を超えて保有する» «認可後».«to子会社の事実» «銀行持株会社»
        (w.«第三十四条の十九の二_認可に係る会社» «申請»)) ∨
    («銀行持株会社に係る外国の銀行業高度化等会社» «認可後» «銀行持株会社»
        (w.«第三十四条の十九の二_認可に係る会社» «申請») «判断の日» ∧
      «銀行法».«子会社» w.«to子会社の事実» «銀行持株会社» (w.«第三十四条の十九の二_認可に係る会社» «申請») ∧
      «銀行法».«子会社» «認可後».«to子会社の事実» «銀行持株会社» (w.«第三十四条の十九の二_認可に係る会社» «申請»)))

instance (w : «第三十四条の十九の二の事実») (v : «第三十四条の十九の会社の事実») (h : Ref «民法».«人»)
    (a : Ref «第三十四条の十九の二の認可の申請») (d : Date) : Decidable («第三項の認可を受けようとする» w v h a d) := by
  unfold «第三項の認可を受けようとする»; infer_instance

/-- 第四項: 法第五十二条の二十三第十二項において準用する同条第三項の認可（他業銀行業高度化等会社
に該当する子会社としようとすることについての認可に限る。）又は同条第十五項の認可を受けようとするとき。 -/
@[provision "34_19_2/4", term "法第五十二条の二十三第十二項において準用する同条第三項の認可（他業銀行業高度化等会社に該当する子会社としようとすることについての認可に限る。）及び同条第十五項の認可" en "authorization under Article 52-23(3) as applied under paragraph 12 (limited to making a subsidiary that is an other-business banking-enhancement company) and authorization under paragraph 15 of that Article"]
def «第四項の認可を受けようとする» (w : «第三十四条の十九の二の事実») («認可後» : «第三十四条の十九の会社の事実»)
    («銀行持株会社» : Ref «民法».«人») («申請» : Ref «第三十四条の十九の二の認可の申請») («判断の日» : Date) : Prop :=
  «銀行法».«銀行持株会社» w.«to持株会社の事実» «銀行持株会社» ∧
  w.«第三十四条の十九の二_認可を受けようとする» «銀行持株会社» «申請» = true ∧
  ((w.«第三十四条の十九の二_申請する認可» «申請» =
        .«法第五十二条の二十三第十二項において準用する同条第三項の認可» ∧
      «銀行持株会社に係る他業銀行業高度化等会社» «認可後» «銀行持株会社» (w.«第三十四条の十九の二_認可に係る会社» «申請») «判断の日» ∧
      «銀行法».«子会社» «認可後».«to子会社の事実» «銀行持株会社» (w.«第三十四条の十九の二_認可に係る会社» «申請»)) ∨
    w.«第三十四条の十九の二_申請する認可» «申請» = .«法第五十二条の二十三第十五項の認可»)

instance (w : «第三十四条の十九の二の事実») (v : «第三十四条の十九の会社の事実») (h : Ref «民法».«人»)
    (a : Ref «第三十四条の十九の二の認可の申請») (d : Date) : Decidable («第四項の認可を受けようとする» w v h a d) := by
  unfold «第四項の認可を受けようとする»; infer_instance

/-! ## 第一項 添付書面 -/

/-- 第一項第二号ロ: 株式交換により取得し、若しくは保有しようとする場合又は子会社としようとする
場合には、（１）株主総会の議事録その他必要な手続があつたことを証する書面、（２）株式交換契約の
内容を記載した書面、（３）株式交換費用を記載した書面。 -/
@[provision "34_19_2/1/2/2", term "株式交換により当該銀行持株会社若しくはその子会社が合算して他業銀行業高度化等会社の議決権をその基準議決権数を超えて取得し、若しくは保有しようとする場合又は外国の銀行業高度化等会社を子会社としようとする場合には、次に掲げる書面" en "where acquiring or holding by share exchange, or making a subsidiary by share exchange, the following documents"]
def «第二号ロの書面» (w : «第三十四条の十九の二の事実») («申請» : Ref «第三十四条の十九の二の認可の申請») :
    List «銀行持株会社の認可の添付書面» :=
  if w.«第三十四条の十九の二_株式交換により取得し保有し又は子会社としようとする» «申請» = true then
    [.«株式交換に係る株主総会の議事録等», .«株式交換契約の内容を記載した書面»,
      .«株式交換費用を記載した書面»]
  else []

/-- 第一項第二号ハ: 株式交付により取得し、若しくは保有しようとする場合又は子会社としようとする
場合には、（１）株主総会の議事録その他必要な手続があつたことを証する書面、（２）株式交付計画の
内容を記載した書面、（３）株式交付費用を記載した書面。 -/
@[provision "34_19_2/1/2/3", term "株式交付により当該銀行持株会社若しくはその子会社が合算して他業銀行業高度化等会社の議決権をその基準議決権数を超えて取得し、若しくは保有しようとする場合又は外国の銀行業高度化等会社を子会社としようとする場合には、次に掲げる書面" en "where acquiring or holding by share delivery, or making a subsidiary by share delivery, the following documents"]
def «第二号ハの書面» (w : «第三十四条の十九の二の事実») («申請» : Ref «第三十四条の十九の二の認可の申請») :
    List «銀行持株会社の認可の添付書面» :=
  if w.«第三十四条の十九の二_株式交付により取得し保有し又は子会社としようとする» «申請» = true then
    [.«株式交付に係る株主総会の議事録等», .«株式交付計画の内容を記載した書面»,
      .«株式交付費用を記載した書面»]
  else []

/-- 第一項第二号: 当該銀行持株会社に関するイからハまでの書面。 -/
@[provision "34_19_2/1/2", term "当該銀行持株会社に関する次に掲げる書面" en "the following documents concerning the bank holding company"]
def «第二号の書面» (w : «第三十四条の十九の二の事実») («申請» : Ref «第三十四条の十九の二の認可の申請») :
    List «銀行持株会社の認可の添付書面» :=
  [.«従業員の確保の状況を記載した書面»] ++ «第二号ロの書面» w «申請» ++ «第二号ハの書面» w «申請»

/-- 第一項第三号: 当該銀行持株会社及びその子会社等に関するイ及びロの書面。 -/
@[provision "34_19_2/1/3", term "当該銀行持株会社及びその子会社等に関する次に掲げる書面" en "the following documents concerning the bank holding company and its subsidiaries, etc."]
def «第三号の書面» : List «銀行持株会社の認可の添付書面» :=
  [.«連結した最終の貸借対照表等», .«収支及び連結自己資本比率の見込みを記載した書面»]

/-- 第一項第四号: 当該認可に係る他業銀行業高度化等会社又は外国の銀行業高度化等会社（「他業銀行業
高度化等会社等」）に関するイからニまでの書面。 -/
@[provision "34_19_2/1/4", term "当該認可に係る他業銀行業高度化等会社又は外国の銀行業高度化等会社（次項において「他業銀行業高度化等会社等」という。）に関する次に掲げる書面"
    en "the following documents concerning the other-business or foreign banking-enhancement company to which the authorization pertains (\"other-business banking-enhancement company, etc.\")"]
def «第四号の書面» : List «銀行持株会社の認可の添付書面» :=
  [.«名称及び主たる営業所等の位置を記載した書面», .«業務の内容及び体制を記載した書面»,
    .«認可に係る会社の最終の貸借対照表等», .«役員の役職名及び氏名等を記載した書面»]

/-- 第一項第五号: 当該会社が、取得等により当該銀行持株会社又はその子会社がその議決権を合算してその基準議決権数を
超えて保有することとなる国内の会社である（認可後は超えて保有し、申請時 `w` は超えて保有していない。）。 -/
@[provision "34_19_2/1/5", term "当該銀行持株会社又はその子会社が国内の会社の議決権を合算してその基準議決権数を超えて保有することとなる" en "the bank holding company or its subsidiaries come to hold voting rights of a domestic company in excess of the base number"]
def «第三十四条の十九の二_基準議決権数を超えて保有することとなる国内の会社» (w : «第三十四条の十九の二の事実»)
    («認可後» : «第三十四条の十九の会社の事実») («当該銀行持株会社» «国内の会社» : Ref «民法».«人») : Prop :=
  «銀行法».«国内の会社» «認可後».«to人及び法人の事実» «国内の会社» ∧
  «銀行持株会社等が合算して基準議決権数を超えて保有する» «認可後».«to子会社の事実» «当該銀行持株会社» «国内の会社» ∧
  ¬ «銀行持株会社等が合算して基準議決権数を超えて保有する» w.«to子会社の事実» «当該銀行持株会社» «国内の会社»

instance (w : «第三十四条の十九の二の事実») (v : «第三十四条の十九の会社の事実») (h c : Ref «民法».«人») :
    Decidable («第三十四条の十九の二_基準議決権数を超えて保有することとなる国内の会社» w v h c) := by
  unfold «第三十四条の十九の二_基準議決権数を超えて保有することとなる国内の会社»; infer_instance

/-- 第一項第五号の場合: 他業銀行業高度化等会社の議決権の取得等又は外国の銀行業高度化等会社を
子会社とすることにより、銀行持株会社又はその子会社が国内の会社の議決権を合算して
その基準議決権数を超えて保有することとなる（国内の会社は、認可に係る会社を除き、認可後の状況の人のうちに求める。）。 -/
@[provision "34_19_2/1/5", term "当該銀行持株会社若しくはその子会社が合算して当該認可に係る他業銀行業高度化等会社の議決権をその基準議決権数を超えて取得し、若しくは保有すること又は外国の銀行業高度化等会社を子会社とすることにより、当該銀行持株会社又はその子会社が国内の会社の議決権を合算してその基準議決権数を超えて保有することとなる場合" en "where, by the acquisition, holding or making of a subsidiary, the bank holding company or its subsidiaries come to hold voting rights of a domestic company in excess of the base number"]
def «国内の会社の議決権を基準議決権数を超えて保有することとなる» (w : «第三十四条の十九の二の事実»)
    («認可後» : «第三十四条の十九の会社の事実») («銀行持株会社» : Ref «民法».«人»)
    («申請» : Ref «第三十四条の十九の二の認可の申請») («判断の日» : Date) : Prop :=
  «他業銀行業高度化等会社の議決権の取得保有又は子会社とすること» «認可後» «銀行持株会社»
    (w.«第三十四条の十九の二_認可に係る会社» «申請») «判断の日» ∧
  ∃ d ∈ «認可後».«この状況の人», d ≠ w.«第三十四条の十九の二_認可に係る会社» «申請» ∧
    «第三十四条の十九の二_基準議決権数を超えて保有することとなる国内の会社» w «認可後» «銀行持株会社» d

instance (w : «第三十四条の十九の二の事実») (v : «第三十四条の十九の会社の事実») (h : Ref «民法».«人»)
    (a : Ref «第三十四条の十九の二の認可の申請») (d : Date) :
    Decidable («国内の会社の議決権を基準議決権数を超えて保有することとなる» w v h a d) := by
  unfold «国内の会社の議決権を基準議決権数を超えて保有することとなる»; infer_instance

/-- 第一項第五号: 前号の場合には、当該国内の会社の名称及び業務の内容を記載した書面。 -/
@[provision "34_19_2/1/5", term "当該銀行持株会社若しくはその子会社が合算して当該認可に係る他業銀行業高度化等会社の議決権をその基準議決権数を超えて取得し、若しくは保有すること又は外国の銀行業高度化等会社を子会社とすることにより、当該銀行持株会社又はその子会社が国内の会社の議決権を合算してその基準議決権数を超えて保有することとなる場合には、当該国内の会社の名称及び業務の内容を記載した書面" en "where the bank holding company or its subsidiaries come to hold voting rights of a domestic company in excess of the base number, a document stating the name and business of that domestic company"]
def «第五号の書面» (w : «第三十四条の十九の二の事実») («認可後» : «第三十四条の十九の会社の事実»)
    («銀行持株会社» : Ref «民法».«人») («申請» : Ref «第三十四条の十九の二の認可の申請») («判断の日» : Date) :
    List «銀行持株会社の認可の添付書面» :=
  if «国内の会社の議決権を基準議決権数を超えて保有することとなる» w «認可後» «銀行持株会社» «申請» «判断の日» then
    [.«国内の会社の名称及び業務の内容を記載した書面»]
  else []

/-- 第一項各号: 認可申請書に添付すべき書面（第一号の理由書、第二号から第五号までの書面、第六号の書面）。 -/
@[provision "34_19_2/1", term "次に掲げる書面" context "認可申請書に次に掲げる書面を添付して" en "the following documents (to be attached)"]
def «添付すべき書面» (w : «第三十四条の十九の二の事実») («認可後» : «第三十四条の十九の会社の事実»)
    («銀行持株会社» : Ref «民法».«人») («申請» : Ref «第三十四条の十九の二の認可の申請») («判断の日» : Date) :
    List «銀行持株会社の認可の添付書面» :=
  [.«理由書»] ++ «第二号の書面» w «申請» ++ «第三号の書面» ++ «第四号の書面» ++
    «第五号の書面» w «認可後» «銀行持株会社» «申請» «判断の日» ++ [.«審査の参考となるべき事項を記載した書面»]

/-- 認可申請書を提出し、添付すべき書面をすべて添付した。 -/
@[provision "34_19_2/1", term "認可申請書に次に掲げる書面を添付して金融庁長官に提出" en "submits the application for authorization with the following documents attached to the Commissioner of the Financial Services Agency"]
def «添付書面をすべて添付して提出した» (w : «第三十四条の十九の二の事実») («認可後» : «第三十四条の十九の会社の事実»)
    («銀行持株会社» : Ref «民法».«人») («申請» : Ref «第三十四条の十九の二の認可の申請») («判断の日» : Date) : Prop :=
  w.«第三十四条の十九の二_認可申請書を提出した» «申請» = true ∧
  ∀ s ∈ «添付すべき書面» w «認可後» «銀行持株会社» «申請» «判断の日», s ∈ w.«第三十四条の十九の二_添付した書面» «申請»

instance (w : «第三十四条の十九の二の事実») (v : «第三十四条の十九の会社の事実») (h : Ref «民法».«人»)
    (a : Ref «第三十四条の十九の二の認可の申請») (d : Date) : Decidable («添付書面をすべて添付して提出した» w v h a d) := by
  unfold «添付書面をすべて添付して提出した»; infer_instance

/-- 第一項: 銀行持株会社は、第一項の認可を受けようとするときは、認可申請書に第一号から第六号まで
の書面を添付して金融庁長官に提出しなければならない。期限の定めはなく、認可を受けようとする間
存続する。銀行持株会社が、本条が提出先と定める金融庁長官に対して負う。 -/
@[provision "34_19_2/1", term "銀行持株会社は、当該銀行持株会社若しくはその子会社が合算して他業銀行業高度化等会社の議決権をその基準議決権数を超えて取得し、若しくは保有すること又は外国の銀行業高度化等会社（法第五十二条の二十三第一項第十四号に掲げる会社をいう。以下この条、第五款及び第三十五条第三項第六号において同じ。）を子会社とすることについての認可を受けようとするときは、認可申請書に次に掲げる書面を添付して金融庁長官に提出しなければならない" en "a bank holding company seeking the authorization must submit an application for authorization with the following documents attached to the Commissioner of the Financial Services Agency"]
def «銀行持株会社の認可申請書の提出義務» (w : «第三十四条の十九の二の事実»)
    («認可後» : «第三十四条の十九の会社の事実») («銀行持株会社» : Ref «民法».«人»)
    («申請» : Ref «第三十四条の十九の二の認可の申請») («判断の日» : Date) : Option (Duty «民法».«人» «国家行政組織法».«行政機関») :=
  if «第一項の認可を受けようとする» w «認可後» «銀行持株会社» «申請» «判断の日» then
    some { obligor := .person «銀行持株会社»
           owedTo := .organ «金融庁設置法».«金融庁長官»
           deadline := .continuing }
  else none

/-! ## 第二項 審査基準 -/

/-- 第二項第一号: 申請の時において、申請をした銀行持株会社及びその子会社等の収支が良好であり、
かつ、取得等の後も良好に推移することが見込まれること。 -/
@[provision "34_19_2/2/1", term "当該申請の時において、申請をした銀行持株会社及びその子会社等の収支が良好であり、かつ、当該銀行持株会社若しくはその子会社が合算して当該認可に係る他業銀行業高度化等会社についてその基準議決権数を超える議決権を取得し、若しくは保有し、又は外国の銀行業高度化等会社を子会社とした後も良好に推移することが見込まれること" en "criterion 1: income and expenditure are sound at the time of the application and expected to remain so after the acquisition, etc." status "open"]
def «第二項第一号の基準» (w : «第三十四条の十九の二の事実») («申請» : Ref «第三十四条の十九の二の認可の申請») : Prop :=
  w.«第三十四条の十九の二_収支が良好であり良好に推移することが見込まれる» «申請» = true

instance (w : «第三十四条の十九の二の事実») (a : Ref «第三十四条の十九の二の認可の申請») :
    Decidable («第二項第一号の基準» w a) := by
  unfold «第二項第一号の基準»; infer_instance

/-- 第二項第二号: 他業銀行業高度化等会社等に対する出資が全額毀損した場合であつても、申請をした
銀行持株会社及びその子会社等（当該認可により子会社等となる会社を除く。）の財産及び損益の状況が
良好であることが見込まれること。 -/
@[provision "34_19_2/2/2", term "当該申請に係る他業銀行業高度化等会社等に対する出資が全額毀損した場合であつても、申請をした銀行持株会社及びその子会社等（当該認可により子会社等となる会社を除く。）の財産及び損益の状況が良好であることが見込まれること" en "criterion 2: finances and profit and loss are expected to remain sound even if the investment is entirely lost" status "open"]
def «第二項第二号の基準» (w : «第三十四条の十九の二の事実») («申請» : Ref «第三十四条の十九の二の認可の申請») : Prop :=
  w.«第三十四条の十九の二_出資が全額毀損した場合でも財産及び損益の状況が良好であることが見込まれる» «申請» = true

instance (w : «第三十四条の十九の二の事実») (a : Ref «第三十四条の十九の二の認可の申請») :
    Decidable («第二項第二号の基準» w a) := by
  unfold «第二項第二号の基準»; infer_instance

/-- 第二項第三号: 当該認可に係る他業銀行業高度化等会社等がその業務を的確かつ公正に遂行することが
できること。 -/
@[provision "34_19_2/2/3", term "当該認可に係る他業銀行業高度化等会社等がその業務を的確かつ公正に遂行することができること"
    en "criterion 3: the company is able to conduct its business properly and fairly" status "open"]
def «第二項第三号の基準» (w : «第三十四条の十九の二の事実») («申請» : Ref «第三十四条の十九の二の認可の申請») : Prop :=
  w.«第三十四条の十九の二_業務を的確かつ公正に遂行することができる» «申請» = true

instance (w : «第三十四条の十九の二の事実») (a : Ref «第三十四条の十九の二の認可の申請») :
    Decidable («第二項第三号の基準» w a) := by
  unfold «第二項第三号の基準»; infer_instance

/-- 第二項第四号: 取得等により、子会社である銀行の営む銀行業の高度化若しくは当該銀行の利用者の
利便の向上又は地域の活性化、産業の生産性の向上その他の持続可能な社会の構築に資すると見込まれる
こと。 -/
@[provision "34_19_2/2/4", term "当該申請をした銀行持株会社若しくはその子会社が合算して当該認可に係る他業銀行業高度化等会社の議決権をその基準議決権数を超えて取得し、若しくは保有すること又は外国の銀行業高度化等会社を子会社とすることにより、当該銀行持株会社の子会社である銀行の営む銀行業の高度化若しくは当該銀行の利用者の利便の向上又は地域の活性化、産業の生産性の向上その他の持続可能な社会の構築に資すると見込まれること" en "criterion 4: is expected to contribute to enhancing banking business, etc." status "open"]
def «第二項第四号の基準» (w : «第三十四条の十九の二の事実») («申請» : Ref «第三十四条の十九の二の認可の申請») : Prop :=
  w.«第三十四条の十九の二_銀行業の高度化等に資すると見込まれる» «申請» = true

instance (w : «第三十四条の十九の二の事実») (a : Ref «第三十四条の十九の二の認可の申請») :
    Decidable («第二項第四号の基準» w a) := by
  unfold «第二項第四号の基準»; infer_instance

/-- 第二項第五号: 申請をした銀行持株会社の業務の状況に照らし、取得等の後も、子会社である銀行の
業務の健全かつ適切な運営に支障を来す著しいおそれがないと認められること。 -/
@[provision "34_19_2/2/5", term "当該申請をした銀行持株会社の業務の状況に照らし、当該銀行持株会社若しくはその子会社が合算して当該認可に係る他業銀行業高度化等会社の議決権をその基準議決権数を超えて取得し、若しくは保有し、又は外国の銀行業高度化等会社を子会社とした後も、当該銀行持株会社の子会社である銀行の業務の健全かつ適切な運営に支障を来す著しいおそれがないと認められること"
    en "criterion 5: no significant risk of hindering sound and appropriate operation of the subsidiary bank" status "open"]
def «第二項第五号の基準» (w : «第三十四条の十九の二の事実») («申請» : Ref «第三十四条の十九の二の認可の申請») : Prop :=
  w.«第三十四条の十九の二_銀行の業務の健全かつ適切な運営に支障を来す著しいおそれがない» «申請» = true

instance (w : «第三十四条の十九の二の事実») (a : Ref «第三十四条の十九の二の認可の申請») :
    Decidable («第二項第五号の基準» w a) := by
  unfold «第二項第五号の基準»; infer_instance

/-- 第二項第六号: 子会社である銀行又は他業銀行業高度化等会社等の顧客に対し、取引上の優越的地位を
不当に利用して、取引の条件若しくは実施について不利益を与える行為が行われる著しいおそれがないと
認められること。 -/
@[provision "34_19_2/2/6", term "当該申請をした銀行持株会社の子会社である銀行又は当該認可に係る他業銀行業高度化等会社等の顧客に対し、当該銀行の銀行としての取引上の優越的地位又は当該他業銀行業高度化等会社等の業務における取引上の優越的地位を不当に利用して、当該銀行の業務に係る取引の条件若しくは実施又は当該他業銀行業高度化等会社等の業務に係る取引の条件若しくは実施について不利益を与える行為が行われる著しいおそれがないと認められること" en "criterion 6: no significant risk of disadvantageous acts through abuse of a superior bargaining position" status "open"]
def «第二項第六号の基準» (w : «第三十四条の十九の二の事実») («申請» : Ref «第三十四条の十九の二の認可の申請») : Prop :=
  w.«第三十四条の十九の二_優越的地位の不当な利用のおそれがない» «申請» = true

instance (w : «第三十四条の十九の二の事実») (a : Ref «第三十四条の十九の二の認可の申請») :
    Decidable («第二項第六号の基準» w a) := by
  unfold «第二項第六号の基準»; infer_instance

/-- 第二項第七号: 子会社である銀行又は他業銀行業高度化等会社等が行う取引に伴い、これらが行う業務
に係る顧客の利益が不当に害される著しいおそれがないと認められること。 -/
@[provision "34_19_2/2/7", term "当該申請をした銀行持株会社の子会社である銀行又は当該認可に係る他業銀行業高度化等会社等が行う取引に伴い、当該銀行持株会社の子会社である銀行又は当該他業銀行業高度化等会社等が行う業務に係る顧客の利益が不当に害される著しいおそれがないと認められること"
    en "criterion 7: no significant risk of unjust harm to customers' interests" status "open"]
def «第二項第七号の基準» (w : «第三十四条の十九の二の事実») («申請» : Ref «第三十四条の十九の二の認可の申請») : Prop :=
  w.«第三十四条の十九の二_顧客の利益が不当に害されるおそれがない» «申請» = true

instance (w : «第三十四条の十九の二の事実») (a : Ref «第三十四条の十九の二の認可の申請») :
    Decidable («第二項第七号の基準» w a) := by
  unfold «第二項第七号の基準»; infer_instance

/-- 第二項各号: 次に掲げる基準（第一号から第七号まで）のすべてに適合する。 -/
@[provision "34_19_2/2", term "次に掲げる基準に適合する" en "meets the standards listed in Article 34-19-2(2)"]
def «銀行持株会社の認可の審査基準に適合する» (w : «第三十四条の十九の二の事実»)
    («申請» : Ref «第三十四条の十九の二の認可の申請») : Prop :=
  «第二項第一号の基準» w «申請» ∧ «第二項第二号の基準» w «申請» ∧ «第二項第三号の基準» w «申請» ∧
  «第二項第四号の基準» w «申請» ∧ «第二項第五号の基準» w «申請» ∧ «第二項第六号の基準» w «申請» ∧
  «第二項第七号の基準» w «申請»

instance (w : «第三十四条の十九の二の事実») (a : Ref «第三十四条の十九の二の認可の申請») :
    Decidable («銀行持株会社の認可の審査基準に適合する» w a) := by
  unfold «銀行持株会社の認可の審査基準に適合する»; infer_instance

/-- 第二項: 金融庁長官は、前項の規定による認可の申請があつたときは、次に掲げる基準に適合するか
どうかを審査するものとする。期限の定めはない。金融庁長官が申請をした銀行持株会社に対して負う。 -/
@[provision "34_19_2/2", term "金融庁長官は、前項の規定による認可の申請があつたときは、次に掲げる基準に適合するかどうかを審査するものとする" en "when an application for authorization under the preceding paragraph has been filed, the Commissioner of the Financial Services Agency is to examine whether it conforms to the following standards"]
def «銀行持株会社の認可の審査義務» (w : «第三十四条の十九の二の事実») («認可後» : «第三十四条の十九の会社の事実»)
    («銀行持株会社» : Ref «民法».«人») («申請» : Ref «第三十四条の十九の二の認可の申請») («判断の日» : Date) :
    Option (Duty «民法».«人» «国家行政組織法».«行政機関») :=
  if «第一項の認可を受けようとする» w «認可後» «銀行持株会社» «申請» «判断の日» ∧
      w.«第三十四条の十九の二_認可申請書を提出した» «申請» = true then
    some { obligor := .organ «金融庁設置法».«金融庁長官»
           owedTo := .person «銀行持株会社»
           deadline := .continuing }
  else none

/-! ### 第三項 法第五十二条の二十三第四項ただし書の認可への準用 -/

/-- 第三項: 第一項・第二項の、法第五十二条の二十三第四項ただし書の認可（括弧書の認可に限る。）への準用。 -/
@[provision "34_19_2/3", term "前二項の規定は、法第五十二条の二十三第四項ただし書の認可（銀行持株会社若しくはその子会社が合算してその基準議決権数を超えて取得し、若しくは保有することとなつた他業銀行業高度化等会社の議決権について引き続きその基準議決権数を超えて保有すること又は子会社となつた外国の銀行業高度化等会社を引き続き子会社とすることについての認可に限る。）について準用する" en "the preceding two paragraphs apply mutatis mutandis to authorization under the proviso of Article 52-23(4) of the Act (limited to continuing to hold voting rights in excess of the base number or continuing to have a foreign banking-enhancement company as a subsidiary)", entity]
structure «第三十四条の十九の二第三項の準用» where
  deriving Repr, DecidableEq

/-- 第三項（第一項の準用）: 法第五十二条の二十三第四項ただし書の認可を受けようとする銀行持株会社の認可申請書の
提出義務。 -/
@[provision "34_19_2/3", term "認可申請書に次に掲げる書面を添付して金融庁長官に提出しなければならない" en "must submit the application with the documents attached (as applied under paragraph 3)", applies "34_19_2/1"]
def «第三項_認可申請書の提出義務» (w : «第三十四条の十九の二の事実») («認可後» : «第三十四条の十九の会社の事実»)
    («銀行持株会社» : Ref «民法».«人») («申請» : Ref «第三十四条の十九の二の認可の申請») («判断の日» : Date) :
    Option (Duty «民法».«人» «国家行政組織法».«行政機関») :=
  if «第三項の認可を受けようとする» w «認可後» «銀行持株会社» «申請» «判断の日» then
    some { obligor := .person «銀行持株会社»
           owedTo := .organ «金融庁設置法».«金融庁長官»
           deadline := .continuing }
  else none

/-- 第三項（第二項の準用）: 金融庁長官は、その申請があつたときは、第二項各号の基準に適合するかどうかを審査
するものとする。 -/
@[provision "34_19_2/3", term "次に掲げる基準に適合するかどうかを審査するものとする" en "is to examine conformity with the standards (as applied under paragraph 3)", applies "34_19_2/2"]
def «第三項_審査義務» (w : «第三十四条の十九の二の事実») («認可後» : «第三十四条の十九の会社の事実»)
    («銀行持株会社» : Ref «民法».«人») («申請» : Ref «第三十四条の十九の二の認可の申請») («判断の日» : Date) :
    Option (Duty «民法».«人» «国家行政組織法».«行政機関») :=
  if «第三項の認可を受けようとする» w «認可後» «銀行持株会社» «申請» «判断の日» ∧
      w.«第三十四条の十九の二_認可申請書を提出した» «申請» = true then
    some { obligor := .organ «金融庁設置法».«金融庁長官»
           owedTo := .person «銀行持株会社»
           deadline := .continuing }
  else none

/-! ### 第四項 法第五十二条の二十三第十二項・第十五項の認可への準用 -/

/-- 第四項: 第一項・第二項の、法第五十二条の二十三第十二項において準用する同条第三項の認可（括弧書の認可に
限る。）及び同条第十五項の認可への準用。 -/
@[provision "34_19_2/4", term "第一項及び第二項の規定は、法第五十二条の二十三第十二項において準用する同条第三項の認可（他業銀行業高度化等会社に該当する子会社としようとすることについての認可に限る。）及び同条第十五項の認可について準用する" en "paragraphs 1 and 2 apply mutatis mutandis to authorization under Article 52-23(3) as applied under paragraph 12 (limited to making a subsidiary that is an other-business banking-enhancement company) and authorization under paragraph 15 of that Article", entity]
structure «第三十四条の十九の二第四項の準用» where
  deriving Repr, DecidableEq

/-- 第四項（第一項の準用）: 第四項の認可を受けようとする銀行持株会社の認可申請書の提出義務。 -/
@[provision "34_19_2/4", term "認可申請書に次に掲げる書面を添付して金融庁長官に提出しなければならない" en "must submit the application with the documents attached (as applied under paragraph 4)", applies "34_19_2/1"]
def «第四項_認可申請書の提出義務» (w : «第三十四条の十九の二の事実») («認可後» : «第三十四条の十九の会社の事実»)
    («銀行持株会社» : Ref «民法».«人») («申請» : Ref «第三十四条の十九の二の認可の申請») («判断の日» : Date) :
    Option (Duty «民法».«人» «国家行政組織法».«行政機関») :=
  if «第四項の認可を受けようとする» w «認可後» «銀行持株会社» «申請» «判断の日» then
    some { obligor := .person «銀行持株会社»
           owedTo := .organ «金融庁設置法».«金融庁長官»
           deadline := .continuing }
  else none

/-- 第四項（第二項の準用）: 第四項の認可の申請についての審査義務。 -/
@[provision "34_19_2/4", term "次に掲げる基準に適合するかどうかを審査するものとする" en "is to examine conformity with the standards (as applied under paragraph 4)", applies "34_19_2/2"]
def «第四項_審査義務» (w : «第三十四条の十九の二の事実») («認可後» : «第三十四条の十九の会社の事実»)
    («銀行持株会社» : Ref «民法».«人») («申請» : Ref «第三十四条の十九の二の認可の申請») («判断の日» : Date) :
    Option (Duty «民法».«人» «国家行政組織法».«行政機関») :=
  if «第四項の認可を受けようとする» w «認可後» «銀行持株会社» «申請» «判断の日» ∧
      w.«第三十四条の十九の二_認可申請書を提出した» «申請» = true then
    some { obligor := .organ «金融庁設置法».«金融庁長官»
           owedTo := .person «銀行持株会社»
           deadline := .continuing }
  else none

/-! ## 義務を満たす -/

/-- 第一項（第三項・第四項において準用する場合を含む。）の義務を満たす: 提出義務が生じていれば、
所定の書面をすべて添付した認可申請書を金融庁長官に提出している。 -/
@[provision "34_19_2/1"]
def «銀行持株会社の認可申請書の提出義務を満たす» (w : «第三十四条の十九の二の事実»)
    («認可後» : «第三十四条の十九の会社の事実») («銀行持株会社» : Ref «民法».«人»)
    («申請» : Ref «第三十四条の十九の二の認可の申請») («判断の日» : Date) : Prop :=
  ((«銀行持株会社の認可申請書の提出義務» w «認可後» «銀行持株会社» «申請» «判断の日»).isSome ∨
      («第三項_認可申請書の提出義務» w «認可後» «銀行持株会社» «申請» «判断の日»).isSome ∨
      («第四項_認可申請書の提出義務» w «認可後» «銀行持株会社» «申請» «判断の日»).isSome) →
    «添付書面をすべて添付して提出した» w «認可後» «銀行持株会社» «申請» «判断の日»

instance (w : «第三十四条の十九の二の事実») (v : «第三十四条の十九の会社の事実») (h : Ref «民法».«人»)
    (a : Ref «第三十四条の十九の二の認可の申請») (d : Date) :
    Decidable («銀行持株会社の認可申請書の提出義務を満たす» w v h a d) := by
  unfold «銀行持株会社の認可申請書の提出義務を満たす»; infer_instance

/-- 第二項（第三項・第四項において準用する場合を含む。）の義務を満たす: 審査義務が生じていれば、
金融庁長官が各号の基準に適合するかどうかを審査している。 -/
@[provision "34_19_2/2"]
def «銀行持株会社の認可の審査義務を満たす» (w : «第三十四条の十九の二の事実»)
    («認可後» : «第三十四条の十九の会社の事実») («銀行持株会社» : Ref «民法».«人»)
    («申請» : Ref «第三十四条の十九の二の認可の申請») («判断の日» : Date) : Prop :=
  ((«銀行持株会社の認可の審査義務» w «認可後» «銀行持株会社» «申請» «判断の日»).isSome ∨
      («第三項_審査義務» w «認可後» «銀行持株会社» «申請» «判断の日»).isSome ∨
      («第四項_審査義務» w «認可後» «銀行持株会社» «申請» «判断の日»).isSome) →
    w.«第三十四条の十九の二_基準に適合するかどうかを審査した» «申請» = true

instance (w : «第三十四条の十九の二の事実») (v : «第三十四条の十九の会社の事実») (h : Ref «民法».«人»)
    (a : Ref «第三十四条の十九の二の認可の申請») (d : Date) : Decidable («銀行持株会社の認可の審査義務を満たす» w v h a d) := by
  unfold «銀行持株会社の認可の審査義務を満たす»; infer_instance

end «銀行法施行規則»
