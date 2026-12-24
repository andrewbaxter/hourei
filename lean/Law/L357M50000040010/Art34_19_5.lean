import Horei
import Law.L129AC0000000089.Persons
import Law.L323AC0000000120.Organs
import Law.L410AC1000000130.Organs
import Law.L356AC0000000059.Art2
import Law.L356AC0000000059.Art52_23
import Law.L356AC0000000059.Art52_23_2
import Law.L357M50000040010.Art17_5_2

/-! # 銀行法施行規則 第三十四条の十九の五（特例子会社対象業務を営む会社を持株特定子会社とすることについての認可の申請等）

銀行持株会社が法第五十二条の二十三の二第三項の認可（特例子会社対象業務会社を持株特定子会社とすること）を受けよう
とするときの添付書面（第一項）、金融庁長官の審査基準（第二項）、同条第四項ただし書の認可への第一項・第二項の準用
（第三項）、同条第五項において準用する同条第三項の認可への第一項の準用（第四項）を符号化する。

* 「特例子会社対象業務会社」（法第五十二条の二十三の二第一項各号に掲げる会社）は法の
  `«第五十二条の二十三の二第一項各号に掲げる会社»`、「持株特定子会社」は法の `«持株特定子会社»` で判断する。
* 第一項の「法第五十二条の二十三の二第三項の規定による認可を受けようとするとき」は、申請する認可が同項の認可で
  あり、かつ、法の同項の認可を受ける義務（`«第五十二条の二十三の二第三項の認可を受ける義務»`）が生じている
  ときとする。第三項（同条第四項ただし書の認可）は法の `«第五十二条の二十三の二第四項により第三項を適用しない»`
  の場合、第四項（同条第五項において準用する同条第三項の認可）は法の同項の義務
  （`«第五十二条の二十三の二第五項において準用する第三項の認可を受ける義務»`）が生じている場合とする。
* 株式交換又は株式交付により持株特定子会社とするか（第二号ハ・ニの場合）は、それぞれの Bool の事実として問う。
* 第二項各号の基準は「良好」「十分な水準」「的確かつ公正」「おそれ」など判断を要する事項なので、各号を
  `status "open"` の入力とする。
* 第四項は第一項のみを準用するので、同条第五項の認可については審査義務を定めない。

読み方（関係による符号化。`Horei.Relation`）:

* 銀行持株会社と認可に係る会社は人（`Ref «民法».«人»`）、認可の申請は実体（`«第三十四条の十九の五の認可の申請»`）
  である。規定は状況、銀行持株会社（`«銀行持株会社»`）と申請を受け取る。その銀行持株会社がその申請により認可を
  受けようとすることは銀行持株会社と申請の間の事実、申請する認可の種類、認可に係る会社、株式交換又は株式交付により持株特定子会社とするか、
  申請書の提出、添付した書面、審査をしたこと、第二項各号の判断は申請の事実とする（第十七条の五の二と同じ形）。
  参照符号化の `«第三十四条の十九の五_認可の申請»` の記録は、申請者・認可に係る会社（第二条の `«主体»`）と法第五十二条
  の二十三・第五十二条の二十三の二の事実の記録を値に持たせていた。
* 本条の状況 `«第三十四条の十九の五の事実»` は法第五十二条の二十三の二の状況を拡張する。銀行持株会社、特例子会社
  対象業務会社、持株特定子会社は同じ状況で、申請をする銀行持株会社と認可に係る会社について判断する。
* 本条は提出先と審査をする者を金融庁長官と名指すので、提出義務は銀行持株会社が金融庁長官
  （`«金融庁設置法».«金融庁長官»`）に対して負い、審査義務は金融庁長官が銀行持株会社に対して負う（参照符号化は
  `Option Deadline`）。いずれも期限の定めがないので `.continuing` とする。
-/


open Horei «銀行法»

namespace «銀行法施行規則»

instrument "357M50000040010" "357M50000040010_20260930_508M60000002086" "府省令" "銀行法施行規則"

/-! ## 申請に関する事実 -/

/-- 第一項・第三項・第四項: 申請する認可の種類。 -/
@[provision "34_19_5/1", term "認可" context "とすることについての認可を受けようとするときは" en "authorization (which one is applied for)"]
inductive «第三十四条の十九の五_申請する認可» where
  /-- 第一項: 法第五十二条の二十三の二第三項の規定による、特例子会社対象業務会社を持株特定子会社とすることに
  ついての認可。 -/
  | «法第五十二条の二十三の二第三項の認可»
  /-- 第三項: 法第五十二条の二十三の二第四項ただし書の認可（引き続き持株特定子会社とすること）。 -/
  | «法第五十二条の二十三の二第四項ただし書の認可»
  /-- 第四項: 法第五十二条の二十三の二第五項において準用する同条第三項の認可。 -/
  | «法第五十二条の二十三の二第五項において準用する同条第三項の認可»
  deriving Repr, DecidableEq
attribute [provision "34_19_5/1", term "法第五十二条の二十三の二第三項の規定による特例子会社対象業務会社（同条第一項各号に掲げる会社をいう。以下この条及び第三十五条第三項第十六号において同じ。）を持株特定子会社（法第五十二条の二十三の二第一項に規定する持株特定子会社をいう。以下この条並びに第三十四条の十九の九第一項第一号及び第二項において同じ。）とすることについての認可" en "authorization under Article 52-23-2(3) of the Act for making a company conducting special-subsidiary business a holding-company special subsidiary"] «銀行法施行規則».«第三十四条の十九の五_申請する認可».«法第五十二条の二十三の二第三項の認可»
attribute [provision "34_19_5/3", term "法第五十二条の二十三の二第四項ただし書の認可" en "authorization under the proviso of Article 52-23-2(4) of the Act"] «銀行法施行規則».«第三十四条の十九の五_申請する認可».«法第五十二条の二十三の二第四項ただし書の認可»
attribute [provision "34_19_5/4", term "法第五十二条の二十三の二第五項において準用する同条第三項の認可" en "authorization under Article 52-23-2(3) of the Act as applied mutatis mutandis under paragraph 5 of that Article"] «銀行法施行規則».«第三十四条の十九の五_申請する認可».«法第五十二条の二十三の二第五項において準用する同条第三項の認可»

/-- 第一項各号: 認可申請書に添付する書面。 -/
@[provision "34_19_5/1", term "書面" context "次に掲げる書面を添付して" en "document (to be attached)"]
inductive «第三十四条の十九の五_添付書面» where
  /-- 第一号: 理由書。 -/
  | «理由書»
  /-- 第二号イ: 当該銀行持株会社が行う持株特定子会社の経営管理に係る体制を記載した書面。 -/
  | «経営管理に係る体制を記載した書面»
  /-- 第二号ロ: 銀行の業務に関する知識及び経験を有する従業員の確保の状況を記載した書面。 -/
  | «従業員の確保の状況を記載した書面»
  /-- 第二号ハ（１）: 株式交換に係る株主総会の議事録その他必要な手続があつたことを証する書面。 -/
  | «株式交換に係る株主総会の議事録等»
  /-- 第二号ハ（２）: 株式交換契約の内容を記載した書面。 -/
  | «株式交換契約の内容を記載した書面»
  /-- 第二号ハ（３）: 株式交換費用を記載した書面。 -/
  | «株式交換費用を記載した書面»
  /-- 第二号ニ（１）: 株式交付に係る株主総会の議事録その他必要な手続があつたことを証する書面。 -/
  | «株式交付に係る株主総会の議事録等»
  /-- 第二号ニ（２）: 株式交付計画の内容を記載した書面。 -/
  | «株式交付計画の内容を記載した書面»
  /-- 第二号ニ（３）: 株式交付費用を記載した書面。 -/
  | «株式交付費用を記載した書面»
  /-- 第三号イ: 当該銀行持株会社及びその子会社等につき連結して記載した最終の貸借対照表、損益計算書及び株主資本等
  変動計算書（これらに類する書面を含む。）その他これらの会社の最近における業務、財産及び損益の状況を知ることが
  できる書面。 -/
  | «連結した最終の貸借対照表等»
  /-- 第三号ロ: 当該認可後における当該銀行持株会社及びその子会社等（子会社となる会社を含む。）の収支及び連結自己
  資本比率の見込みを記載した書面。 -/
  | «収支及び連結自己資本比率の見込みを記載した書面»
  /-- 第四号イ: 特例子会社対象業務会社の名称及び主たる営業所又は事務所の位置を記載した書面。 -/
  | «名称及び主たる営業所等の位置を記載した書面»
  /-- 第四号ロ: 特例子会社対象業務会社の業務の内容を記載した書面。 -/
  | «業務の内容を記載した書面»
  /-- 第四号ハ: 特例子会社対象業務会社の最終の貸借対照表、損益計算書及び株主資本等変動計算書（これらに類する書面
  を含む。）その他最近における業務、財産及び損益の状況を知ることができる書面。 -/
  | «認可に係る会社の最終の貸借対照表等»
  /-- 第四号ニ: 特例子会社対象業務会社の役員（役員が法人であるときは、その職務を行うべき者を含む。）の役職名
  及び氏名又は名称を記載した書面。 -/
  | «役員の役職名及び氏名等を記載した書面»
  /-- 第五号: その他次項の規定による審査をするため参考となるべき事項を記載した書面。 -/
  | «審査の参考となるべき事項を記載した書面»
  deriving Repr, DecidableEq
attribute [provision "34_19_5/1/1", term "理由書" en "statement of reasons"] «銀行法施行規則».«第三十四条の十九の五_添付書面».«理由書»
attribute [provision "34_19_5/1/2/1", term "当該銀行持株会社が行う持株特定子会社の経営管理に係る体制を記載した書面" en "a document stating the system for the bank holding company's management of its holding-company special subsidiaries"] «銀行法施行規則».«第三十四条の十九の五_添付書面».«経営管理に係る体制を記載した書面»
attribute [provision "34_19_5/1/2/2", term "銀行の業務に関する知識及び経験を有する従業員の確保の状況を記載した書面" en "a document stating the status of securing employees with knowledge and experience of banking business"] «銀行法施行規則».«第三十四条の十九の五_添付書面».«従業員の確保の状況を記載した書面»
attribute [provision "34_19_5/1/2/3/1", term "株主総会の議事録その他必要な手続があつたことを証する書面" en "the minutes of the shareholders' meeting or other documents proving that the necessary procedures were taken (share exchange)"] «銀行法施行規則».«第三十四条の十九の五_添付書面».«株式交換に係る株主総会の議事録等»
attribute [provision "34_19_5/1/2/3/2", term "株式交換契約の内容を記載した書面" en "a document stating the contents of the share exchange agreement"] «銀行法施行規則».«第三十四条の十九の五_添付書面».«株式交換契約の内容を記載した書面»
attribute [provision "34_19_5/1/2/3/3", term "株式交換費用を記載した書面" en "a document stating the share exchange costs"] «銀行法施行規則».«第三十四条の十九の五_添付書面».«株式交換費用を記載した書面»
attribute [provision "34_19_5/1/2/4/1", term "株主総会の議事録その他必要な手続があつたことを証する書面" en "the minutes of the shareholders' meeting or other documents proving that the necessary procedures were taken (share delivery)"] «銀行法施行規則».«第三十四条の十九の五_添付書面».«株式交付に係る株主総会の議事録等»
attribute [provision "34_19_5/1/2/4/2", term "株式交付計画の内容を記載した書面" en "a document stating the contents of the share delivery plan"] «銀行法施行規則».«第三十四条の十九の五_添付書面».«株式交付計画の内容を記載した書面»
attribute [provision "34_19_5/1/2/4/3", term "株式交付費用を記載した書面" en "a document stating the share delivery costs"] «銀行法施行規則».«第三十四条の十九の五_添付書面».«株式交付費用を記載した書面»
attribute [provision "34_19_5/1/3/1", term "当該銀行持株会社及びその子会社等につき連結して記載した最終の貸借対照表、損益計算書及び株主資本等変動計算書（これらに類する書面を含む。）その他これらの会社の最近における業務、財産及び損益の状況を知ることができる書面" en "the latest consolidated balance sheet, profit and loss statement and statement of changes in shareholders' equity (including similar documents) of the bank holding company and its subsidiaries, etc. and other documents showing the recent state of business, assets and profit and loss of these companies"] «銀行法施行規則».«第三十四条の十九の五_添付書面».«連結した最終の貸借対照表等»
attribute [provision "34_19_5/1/3/2", term "当該認可後における当該銀行持株会社及びその子会社等（子会社となる会社を含む。）の収支及び連結自己資本比率の見込みを記載した書面" en "a document stating the projected income and expenditure and consolidated capital adequacy ratio of the bank holding company and its subsidiaries, etc. (including companies becoming subsidiaries) after the authorization"] «銀行法施行規則».«第三十四条の十九の五_添付書面».«収支及び連結自己資本比率の見込みを記載した書面»
attribute [provision "34_19_5/1/4/1", term "名称及び主たる営業所又は事務所の位置を記載した書面" en "a document stating the name and the location of the principal business office or office"] «銀行法施行規則».«第三十四条の十九の五_添付書面».«名称及び主たる営業所等の位置を記載した書面»
attribute [provision "34_19_5/1/4/2", term "業務の内容を記載した書面" en "a document stating the business"] «銀行法施行規則».«第三十四条の十九の五_添付書面».«業務の内容を記載した書面»
attribute [provision "34_19_5/1/4/3", term "最終の貸借対照表、損益計算書及び株主資本等変動計算書（これらに類する書面を含む。）その他最近における業務、財産及び損益の状況を知ることができる書面" en "the latest balance sheet, profit and loss statement and statement of changes in shareholders' equity (including similar documents) and other documents showing the recent state of business, assets and profit and loss"] «銀行法施行規則».«第三十四条の十九の五_添付書面».«認可に係る会社の最終の貸借対照表等»
attribute [provision "34_19_5/1/4/4", term "役員（役員が法人であるときは、その職務を行うべき者を含む。）の役職名及び氏名又は名称を記載した書面" en "a document stating the titles and names of the officers (including, where an officer is a juridical person, the person to perform its duties)"] «銀行法施行規則».«第三十四条の十九の五_添付書面».«役員の役職名及び氏名等を記載した書面»
attribute [provision "34_19_5/1/5", term "その他次項の規定による審査をするため参考となるべき事項を記載した書面" en "a document stating other matters useful for the examination under the following paragraph"] «銀行法施行規則».«第三十四条の十九の五_添付書面».«審査の参考となるべき事項を記載した書面»

/-- 第一項・第二項: 銀行持株会社がする、本条の認可（特例子会社対象業務会社を持株特定子会社とすること等について
の認可）についての一の申請。 -/
@[provision "34_19_5/1", term "認可申請書" en "application for authorization", entity]
structure «第三十四条の十九の五の認可の申請» where
  deriving Repr, DecidableEq

/-- 第三十四条の十九の五の判断に必要な、銀行持株会社がする認可の申請に関する事実（法第五十二条の二十三の二の事実を
拡張する。）。 -/
@[provision "34_19_5", situation]
structure «第三十四条の十九の五の事実» extends «第五十二条の二十三の二の事実» where
  /-- 第一項: その銀行持株会社がその申請により本条の認可を受けようとするか。 -/
  «第三十四条の十九の五_認可を受けようとする» :
    («銀行持株会社» : Ref «民法».«人») → («申請» : Ref «第三十四条の十九の五の認可の申請») → Bool
  /-- その申請が求める認可の種類。 -/
  «第三十四条の十九の五_申請する認可の種類» :
    Ref «第三十四条の十九の五の認可の申請» → «第三十四条の十九の五_申請する認可»
  /-- その申請に係る会社（当該認可に係る会社）。 -/
  «第三十四条の十九の五_認可に係る会社» : Ref «第三十四条の十九の五の認可の申請» → Ref «民法».«人»
  /-- 第一項第二号ハ: 株式交換により特例子会社対象業務会社を持株特定子会社とするか。 -/
  «第三十四条の十九の五_株式交換により持株特定子会社とする» : Ref «第三十四条の十九の五の認可の申請» → Bool
  /-- 第一項第二号ニ: 株式交付により特例子会社対象業務会社を持株特定子会社とするか。 -/
  «第三十四条の十九の五_株式交付により持株特定子会社とする» : Ref «第三十四条の十九の五の認可の申請» → Bool
  /-- 第一項: 認可申請書を金融庁長官に提出したか。 -/
  «第三十四条の十九の五_認可申請書を提出した» : Ref «第三十四条の十九の五の認可の申請» → Bool
  /-- 第一項: 認可申請書に添付した書面（すべてを挙げる。）。 -/
  «第三十四条の十九の五_添付した書面» :
    Ref «第三十四条の十九の五の認可の申請» → List «第三十四条の十九の五_添付書面»
  /-- 第二項: 金融庁長官が第二項各号の基準に適合するかどうかを審査したか。 -/
  «第三十四条の十九の五_基準に適合するかどうかを審査した» : Ref «第三十四条の十九の五の認可の申請» → Bool
  /-- 第二項第一号: 申請の時において申請をした銀行持株会社及びその子会社等の収支が良好であり、当該認可に係る
  特例子会社対象業務会社を持株特定子会社とした後も良好に推移することが見込まれるか（判断）。 -/
  «第三十四条の十九の五_収支が良好であり良好に推移することが見込まれる» :
    Ref «第三十四条の十九の五の認可の申請» → Bool
  /-- 第二項第二号: 申請の時において申請をした銀行持株会社及びその子会社等の連結自己資本比率、当該銀行持株会社
  の子会社である銀行及びその子会社等の連結自己資本比率並びに当該銀行の単体自己資本比率がいずれも十分な水準に
  あり、持株特定子会社とした後も十分な水準となることが見込まれるか（判断）。 -/
  «第三十四条の十九の五_自己資本比率が十分な水準にあり十分な水準となることが見込まれる» :
    Ref «第三十四条の十九の五の認可の申請» → Bool
  /-- 第二項第三号: 申請をした銀行持株会社が、その人的構成及び子会社の経営管理に係る体制等に照らし、当該認可に
  係る特例子会社対象業務会社の経営管理を的確かつ公正に遂行することができるか（判断）。 -/
  «第三十四条の十九の五_経営管理を的確かつ公正に遂行することができる» :
    Ref «第三十四条の十九の五の認可の申請» → Bool
  /-- 第二項第四号: 当該認可に係る特例子会社対象業務会社がその業務を的確かつ公正に遂行することができるか
  （判断）。 -/
  «第三十四条の十九の五_特例子会社対象業務会社が業務を的確かつ公正に遂行することができる» :
    Ref «第三十四条の十九の五の認可の申請» → Bool
  /-- 第二項第五号: 申請をした銀行持株会社の業務の状況に照らし、持株特定子会社とした後も当該銀行持株会社の子会社
  である銀行の業務の健全かつ適切な運営に支障を来すおそれがないか（判断）。 -/
  «第三十四条の十九の五_銀行の業務の健全かつ適切な運営に支障を来すおそれがない» :
    Ref «第三十四条の十九の五の認可の申請» → Bool
attribute [provision "34_19_5/1", term "法第五十二条の二十三の二第三項の規定による特例子会社対象業務会社（同条第一項各号に掲げる会社をいう。以下この条及び第三十五条第三項第十六号において同じ。）を持株特定子会社（法第五十二条の二十三の二第一項に規定する持株特定子会社をいう。以下この条並びに第三十四条の十九の九第一項第一号及び第二項において同じ。）とすることについての認可を受けようとする" en "seeks the authorization for making a company conducting special-subsidiary business a holding-company special subsidiary"] «銀行法施行規則».«第三十四条の十九の五の事実».«第三十四条の十九の五_認可を受けようとする»
attribute [provision "34_19_5/1", term "認可" context "とすることについての認可を受けようとするときは" en "the authorization applied for"] «銀行法施行規則».«第三十四条の十九の五の事実».«第三十四条の十九の五_申請する認可の種類»
attribute [provision "34_19_5/1/4", term "当該認可に係る特例子会社対象業務会社" en "the company conducting special-subsidiary business to which the authorization pertains"] «銀行法施行規則».«第三十四条の十九の五の事実».«第三十四条の十九の五_認可に係る会社»
attribute [provision "34_19_5/1/2/3", term "株式交換により特例子会社対象業務会社を持株特定子会社とする" en "makes the specified-subsidiary-business company a holding-company special subsidiary by share exchange"] «銀行法施行規則».«第三十四条の十九の五の事実».«第三十四条の十九の五_株式交換により持株特定子会社とする»
attribute [provision "34_19_5/1/2/4", term "株式交付により特例子会社対象業務会社を持株特定子会社とする" en "makes the specified-subsidiary-business company a holding-company special subsidiary by share delivery"] «銀行法施行規則».«第三十四条の十九の五の事実».«第三十四条の十九の五_株式交付により持株特定子会社とする»
attribute [provision "34_19_5/1", term "金融庁長官に提出" en "submits to the Commissioner of the Financial Services Agency"] «銀行法施行規則».«第三十四条の十九の五の事実».«第三十四条の十九の五_認可申請書を提出した»
attribute [provision "34_19_5/1", term "認可申請書に次に掲げる書面を添付" en "attaches the following documents to the application for authorization"] «銀行法施行規則».«第三十四条の十九の五の事実».«第三十四条の十九の五_添付した書面»
attribute [provision "34_19_5/2", term "次に掲げる基準に適合するかどうかを審査する" actor "金融庁長官" en "examines whether the application conforms to the following criteria"] «銀行法施行規則».«第三十四条の十九の五の事実».«第三十四条の十九の五_基準に適合するかどうかを審査した»
attribute [provision "34_19_5/2/1", term "当該申請の時において申請をした銀行持株会社及びその子会社等の収支が良好であり、当該認可に係る特例子会社対象業務会社を持株特定子会社とした後も良好に推移することが見込まれること" status "open" en "at the time of the application the income and expenditure of the applicant bank holding company and its subsidiaries, etc. are sound and are expected to remain sound after the company becomes a holding-company special subsidiary"] «銀行法施行規則».«第三十四条の十九の五の事実».«第三十四条の十九の五_収支が良好であり良好に推移することが見込まれる»
attribute [provision "34_19_5/2/2", term "当該申請の時において申請をした銀行持株会社及びその子会社等（法第五十二条の二十五に規定する子会社等をいう。）の連結自己資本比率（第三十四条の十第一項第四号に規定する連結自己資本比率をいう。）、当該銀行持株会社の子会社である銀行及びその子会社等（法第十四条の二第二号に規定する子会社等をいう。）の連結自己資本比率（第十七条の五第一項第三号ロに規定する連結自己資本比率をいう。）並びに当該銀行の単体自己資本比率がいずれも十分な水準にあり、当該認可に係る特例子会社対象業務会社を持株特定子会社とした後も十分な水準となることが見込まれること" status "open" en "at the time of the application the consolidated capital adequacy ratios of the applicant and its subsidiaries, etc. and of its subsidiary banks and their subsidiaries, etc., and the non-consolidated ratio of those banks, are all at a sufficient level and are expected to remain so after the company becomes a holding-company special subsidiary"] «銀行法施行規則».«第三十四条の十九の五の事実».«第三十四条の十九の五_自己資本比率が十分な水準にあり十分な水準となることが見込まれる»
attribute [provision "34_19_5/2/3", term "申請をした銀行持株会社が、その人的構成及び子会社の経営管理に係る体制等に照らし、当該認可に係る特例子会社対象業務会社の経営管理を的確かつ公正に遂行することができること" status "open" en "the applicant bank holding company, in light of its personnel and its system for managing subsidiaries, etc., is able to manage the company properly and fairly"] «銀行法施行規則».«第三十四条の十九の五の事実».«第三十四条の十九の五_経営管理を的確かつ公正に遂行することができる»
attribute [provision "34_19_5/2/4", term "当該認可に係る特例子会社対象業務会社がその業務を的確かつ公正に遂行することができること" status "open" en "the company conducting special-subsidiary business pertaining to the authorization is able to conduct its business properly and fairly"] «銀行法施行規則».«第三十四条の十九の五の事実».«第三十四条の十九の五_特例子会社対象業務会社が業務を的確かつ公正に遂行することができる»
attribute [provision "34_19_5/2/5", term "申請をした銀行持株会社の業務の状況に照らし、当該銀行持株会社が当該認可に係る特例子会社対象業務会社を持株特定子会社とした後も当該銀行持株会社の子会社である銀行の業務の健全かつ適切な運営に支障を来すおそれがないこと" status "open" en "in light of the applicant's business, there is no risk that, after the company becomes a holding-company special subsidiary, the sound and appropriate operation of the business of the applicant's subsidiary banks will be hindered"] «銀行法施行規則».«第三十四条の十九の五の事実».«第三十四条の十九の五_銀行の業務の健全かつ適切な運営に支障を来すおそれがない»

/-! ## 特例子会社対象業務会社・持株特定子会社 -/

/-- 第一項: 「特例子会社対象業務会社」とは、法第五十二条の二十三の二第一項各号に掲げる会社をいう（以下この条
及び第三十五条第三項第十六号において同じ。）。当該銀行持株会社について判断する。 -/
@[provision "34_19_5/1", term "特例子会社対象業務会社（同条第一項各号に掲げる会社をいう。以下この条及び第三十五条第三項第十六号において同じ。）" en "company conducting business eligible for special subsidiaries (a company listed in the items of Article 52-23-2(1) of the Act)"]
def «第三十四条の十九の五_特例子会社対象業務会社» (w : «第五十二条の二十三の二の事実»)
    («銀行持株会社» «当該会社» : Ref «民法».«人») («判断の日» : Date) : Prop :=
  «第五十二条の二十三の二第一項各号に掲げる会社» «判断の日» w «銀行持株会社» «当該会社»

instance (w : «第五十二条の二十三の二の事実») (b c : Ref «民法».«人») (d : Date) :
    Decidable («第三十四条の十九の五_特例子会社対象業務会社» w b c d) := by
  unfold «第三十四条の十九の五_特例子会社対象業務会社»; infer_instance

/-- 第一項: 当該会社が銀行持株会社の持株特定子会社（法第五十二条の二十三の二第一項に規定する持株特定子会社）
である（以下この条並びに第三十四条の十九の九第一項第一号及び第二項において同じ。）。 -/
@[provision "34_19_5/1", term "持株特定子会社（法第五十二条の二十三の二第一項に規定する持株特定子会社をいう。以下この条並びに第三十四条の十九の九第一項第一号及び第二項において同じ。）" en "holding-company special subsidiary (as prescribed in Article 52-23-2(1) of the Act)"]
def «第三十四条の十九の五_持株特定子会社である» (w : «第五十二条の二十三の二の事実»)
    («銀行持株会社» «当該会社» : Ref «民法».«人») («判断の日» : Date) : Prop :=
  «持株特定子会社» «判断の日» w «銀行持株会社» «当該会社»

instance (w : «第五十二条の二十三の二の事実») (b c : Ref «民法».«人») (d : Date) :
    Decidable («第三十四条の十九の五_持株特定子会社である» w b c d) := by
  unfold «第三十四条の十九の五_持株特定子会社である»; infer_instance

/-! ## 第一項 認可申請書の提出 -/

/-- 第一項: 銀行持株会社が、その申請により、法第五十二条の二十三の二第三項の規定による特例子会社対象業務会社を
持株特定子会社とすることについての認可を受けようとするとき（同項の認可を申請し、かつ、同項の認可を受ける義務が
生じている。）。 -/
@[provision "34_19_5/1", term "法第五十二条の二十三の二第三項の規定による特例子会社対象業務会社（同条第一項各号に掲げる会社をいう。以下この条及び第三十五条第三項第十六号において同じ。）を持株特定子会社（法第五十二条の二十三の二第一項に規定する持株特定子会社をいう。以下この条並びに第三十四条の十九の九第一項第一号及び第二項において同じ。）とすることについての認可を受けようとする" en "seeks the authorization under Article 52-23-2(3) of the Act for making a company conducting special-subsidiary business a holding-company special subsidiary"]
def «第三十四条の十九の五第一項の認可を受けようとする» (w : «第三十四条の十九の五の事実»)
    («銀行持株会社» : Ref «民法».«人») («申請» : Ref «第三十四条の十九の五の認可の申請») («判断の日» : Date) : Prop :=
  «銀行法».«銀行持株会社» w.«to持株会社の事実» «銀行持株会社» ∧
  w.«第三十四条の十九の五_認可を受けようとする» «銀行持株会社» «申請» = true ∧
  w.«第三十四条の十九の五_申請する認可の種類» «申請» = .«法第五十二条の二十三の二第三項の認可» ∧
  «第三十四条の十九の五_特例子会社対象業務会社» w.«to第五十二条の二十三の二の事実» «銀行持株会社»
    (w.«第三十四条の十九の五_認可に係る会社» «申請») «判断の日» ∧
  («第五十二条の二十三の二第三項の認可を受ける義務» w.«to第五十二条の二十三の二の事実» «銀行持株会社»
    (w.«第三十四条の十九の五_認可に係る会社» «申請»)).isSome = true

instance (w : «第三十四条の十九の五の事実») (b : Ref «民法».«人») (a : Ref «第三十四条の十九の五の認可の申請») (d : Date) :
    Decidable («第三十四条の十九の五第一項の認可を受けようとする» w b a d) := by
  unfold «第三十四条の十九の五第一項の認可を受けようとする»; infer_instance

/-- 第一項第二号ハ: 株式交換により特例子会社対象業務会社を持株特定子会社とする場合には、（１）から（３）までの
書面。 -/
@[provision "34_19_5/1/2/3", term "株式交換により特例子会社対象業務会社を持株特定子会社とする場合には、次に掲げる書面" en "where the company is made a holding-company special subsidiary by share exchange, the following documents"]
def «第三十四条の十九の五第一項第二号ハの書面» (w : «第三十四条の十九の五の事実»)
    («申請» : Ref «第三十四条の十九の五の認可の申請») : List «第三十四条の十九の五_添付書面» :=
  if w.«第三十四条の十九の五_株式交換により持株特定子会社とする» «申請» = true then
    [.«株式交換に係る株主総会の議事録等», .«株式交換契約の内容を記載した書面», .«株式交換費用を記載した書面»]
  else []

/-- 第一項第二号ニ: 株式交付により特例子会社対象業務会社を持株特定子会社とする場合には、（１）から（３）までの
書面。 -/
@[provision "34_19_5/1/2/4", term "株式交付により特例子会社対象業務会社を持株特定子会社とする場合には、次に掲げる書面" en "where the company is made a holding-company special subsidiary by share delivery, the following documents"]
def «第三十四条の十九の五第一項第二号ニの書面» (w : «第三十四条の十九の五の事実»)
    («申請» : Ref «第三十四条の十九の五の認可の申請») : List «第三十四条の十九の五_添付書面» :=
  if w.«第三十四条の十九の五_株式交付により持株特定子会社とする» «申請» = true then
    [.«株式交付に係る株主総会の議事録等», .«株式交付計画の内容を記載した書面», .«株式交付費用を記載した書面»]
  else []

/-- 第一項第二号: 当該銀行持株会社に関するイからニまでの書面。 -/
@[provision "34_19_5/1/2", term "当該銀行持株会社に関する次に掲げる書面" en "the following documents concerning the bank holding company"]
def «第三十四条の十九の五第一項第二号の書面» (w : «第三十四条の十九の五の事実»)
    («申請» : Ref «第三十四条の十九の五の認可の申請») : List «第三十四条の十九の五_添付書面» :=
  [.«経営管理に係る体制を記載した書面», .«従業員の確保の状況を記載した書面»] ++
    «第三十四条の十九の五第一項第二号ハの書面» w «申請» ++ «第三十四条の十九の五第一項第二号ニの書面» w «申請»

/-- 第一項第三号: 当該銀行持株会社及びその子会社等に関するイ及びロの書面。 -/
@[provision "34_19_5/1/3", term "当該銀行持株会社及びその子会社等に関する次に掲げる書面" en "the following documents concerning the bank holding company and its subsidiaries, etc."]
def «第三十四条の十九の五第一項第三号の書面» : List «第三十四条の十九の五_添付書面» :=
  [.«連結した最終の貸借対照表等», .«収支及び連結自己資本比率の見込みを記載した書面»]

/-- 第一項第四号: 当該認可に係る特例子会社対象業務会社に関するイからニまでの書面。 -/
@[provision "34_19_5/1/4", term "当該認可に係る特例子会社対象業務会社に関する次に掲げる書面" en "the following documents concerning the company conducting special-subsidiary business to which the authorization pertains"]
def «第三十四条の十九の五第一項第四号の書面» : List «第三十四条の十九の五_添付書面» :=
  [.«名称及び主たる営業所等の位置を記載した書面», .«業務の内容を記載した書面»,
    .«認可に係る会社の最終の貸借対照表等», .«役員の役職名及び氏名等を記載した書面»]

/-- 第一項各号: 認可申請書に添付すべき書面（第一号から第五号まで）。 -/
@[provision "34_19_5/1", term "次に掲げる書面" context "認可申請書に次に掲げる書面を添付して" en "the following documents"]
def «第三十四条の十九の五_添付すべき書面» (w : «第三十四条の十九の五の事実»)
    («申請» : Ref «第三十四条の十九の五の認可の申請») : List «第三十四条の十九の五_添付書面» :=
  [.«理由書»] ++ «第三十四条の十九の五第一項第二号の書面» w «申請» ++
    «第三十四条の十九の五第一項第三号の書面» ++ «第三十四条の十九の五第一項第四号の書面» ++
    [.«審査の参考となるべき事項を記載した書面»]

/-- 第一項: 認可申請書に添付すべき書面をすべて添付して金融庁長官に提出した。 -/
@[provision "34_19_5/1", term "認可申請書に次に掲げる書面を添付して金融庁長官に提出" en "submits the application for authorization to the Commissioner of the Financial Services Agency with the following documents attached"]
def «第三十四条の十九の五_添付書面をすべて添付して提出した» (w : «第三十四条の十九の五の事実»)
    («申請» : Ref «第三十四条の十九の五の認可の申請») : Prop :=
  w.«第三十四条の十九の五_認可申請書を提出した» «申請» = true ∧
  ∀ s ∈ «第三十四条の十九の五_添付すべき書面» w «申請», s ∈ w.«第三十四条の十九の五_添付した書面» «申請»

instance (w : «第三十四条の十九の五の事実») (a : Ref «第三十四条の十九の五の認可の申請») :
    Decidable («第三十四条の十九の五_添付書面をすべて添付して提出した» w a) := by
  unfold «第三十四条の十九の五_添付書面をすべて添付して提出した»; infer_instance

/-- 第一項: 銀行持株会社は、法第五十二条の二十三の二第三項の規定による特例子会社対象業務会社を持株特定子会社と
することについての認可を受けようとするときは、認可申請書に第一号から第五号までの書面を添付して金融庁長官に提出
しなければならない。期限の定めはない。銀行持株会社が、本条が提出先と定める金融庁長官に対して負う。 -/
@[provision "34_19_5/1", term "銀行持株会社は、法第五十二条の二十三の二第三項の規定による特例子会社対象業務会社（同条第一項各号に掲げる会社をいう。以下この条及び第三十五条第三項第十六号において同じ。）を持株特定子会社（法第五十二条の二十三の二第一項に規定する持株特定子会社をいう。以下この条並びに第三十四条の十九の九第一項第一号及び第二項において同じ。）とすることについての認可を受けようとするときは、認可申請書に次に掲げる書面を添付して金融庁長官に提出しなければならない" en "a bank holding company seeking the authorization under Article 52-23-2(3) of the Act must submit an application for authorization with the following documents attached to the Commissioner of the Financial Services Agency"]
def «第三十四条の十九の五第一項の提出義務» (w : «第三十四条の十九の五の事実»)
    («銀行持株会社» : Ref «民法».«人») («申請» : Ref «第三十四条の十九の五の認可の申請») («判断の日» : Date) :
    Option (Duty «民法».«人» «国家行政組織法».«行政機関») :=
  if «第三十四条の十九の五第一項の認可を受けようとする» w «銀行持株会社» «申請» «判断の日» then
    some { obligor := .person «銀行持株会社»
           owedTo := .organ «金融庁設置法».«金融庁長官»
           deadline := .continuing }
  else none

/-! ## 第二項 審査基準 -/

/-- 第二項第一号: 当該申請の時において申請をした銀行持株会社及びその子会社等の収支が良好であり、当該認可に係る
特例子会社対象業務会社を持株特定子会社とした後も良好に推移することが見込まれること。 -/
@[provision "34_19_5/2/1", term "当該申請の時において申請をした銀行持株会社及びその子会社等の収支が良好であり、当該認可に係る特例子会社対象業務会社を持株特定子会社とした後も良好に推移することが見込まれること" en "criterion 1: income and expenditure are sound and expected to remain sound after the company becomes a holding-company special subsidiary" status "open"]
def «第三十四条の十九の五第二項第一号の基準» (w : «第三十四条の十九の五の事実»)
    («申請» : Ref «第三十四条の十九の五の認可の申請») : Prop :=
  w.«第三十四条の十九の五_収支が良好であり良好に推移することが見込まれる» «申請» = true

instance (w : «第三十四条の十九の五の事実») (a : Ref «第三十四条の十九の五の認可の申請») :
    Decidable («第三十四条の十九の五第二項第一号の基準» w a) := by
  unfold «第三十四条の十九の五第二項第一号の基準»; infer_instance

/-- 第二項第二号: 当該申請の時において申請をした銀行持株会社及びその子会社等（法第五十二条の二十五に規定する
子会社等）の連結自己資本比率（第三十四条の十第一項第四号に規定する連結自己資本比率）、当該銀行持株会社の子会社
である銀行及びその子会社等（法第十四条の二第二号に規定する子会社等）の連結自己資本比率（第十七条の五第一項第三号
ロに規定する連結自己資本比率）並びに当該銀行の単体自己資本比率がいずれも十分な水準にあり、当該認可に係る特例子会社
対象業務会社を持株特定子会社とした後も十分な水準となることが見込まれること。 -/
@[provision "34_19_5/2/2", term "当該申請の時において申請をした銀行持株会社及びその子会社等（法第五十二条の二十五に規定する子会社等をいう。）の連結自己資本比率（第三十四条の十第一項第四号に規定する連結自己資本比率をいう。）、当該銀行持株会社の子会社である銀行及びその子会社等（法第十四条の二第二号に規定する子会社等をいう。）の連結自己資本比率（第十七条の五第一項第三号ロに規定する連結自己資本比率をいう。）並びに当該銀行の単体自己資本比率がいずれも十分な水準にあり、当該認可に係る特例子会社対象業務会社を持株特定子会社とした後も十分な水準となることが見込まれること" en "criterion 2: the capital adequacy ratios are all at a sufficient level and are expected to remain so after the company becomes a holding-company special subsidiary" status "open"]
def «第三十四条の十九の五第二項第二号の基準» (w : «第三十四条の十九の五の事実»)
    («申請» : Ref «第三十四条の十九の五の認可の申請») : Prop :=
  w.«第三十四条の十九の五_自己資本比率が十分な水準にあり十分な水準となることが見込まれる» «申請» = true

instance (w : «第三十四条の十九の五の事実») (a : Ref «第三十四条の十九の五の認可の申請») :
    Decidable («第三十四条の十九の五第二項第二号の基準» w a) := by
  unfold «第三十四条の十九の五第二項第二号の基準»; infer_instance

/-- 第二項第三号: 申請をした銀行持株会社が、その人的構成及び子会社の経営管理に係る体制等に照らし、当該認可に係る
特例子会社対象業務会社の経営管理を的確かつ公正に遂行することができること。 -/
@[provision "34_19_5/2/3", term "申請をした銀行持株会社が、その人的構成及び子会社の経営管理に係る体制等に照らし、当該認可に係る特例子会社対象業務会社の経営管理を的確かつ公正に遂行することができること" en "criterion 3: the applicant is able to manage the company properly and fairly" status "open"]
def «第三十四条の十九の五第二項第三号の基準» (w : «第三十四条の十九の五の事実»)
    («申請» : Ref «第三十四条の十九の五の認可の申請») : Prop :=
  w.«第三十四条の十九の五_経営管理を的確かつ公正に遂行することができる» «申請» = true

instance (w : «第三十四条の十九の五の事実») (a : Ref «第三十四条の十九の五の認可の申請») :
    Decidable («第三十四条の十九の五第二項第三号の基準» w a) := by
  unfold «第三十四条の十九の五第二項第三号の基準»; infer_instance

/-- 第二項第四号: 当該認可に係る特例子会社対象業務会社がその業務を的確かつ公正に遂行することができること。 -/
@[provision "34_19_5/2/4", term "当該認可に係る特例子会社対象業務会社がその業務を的確かつ公正に遂行することができること" en "criterion 4: the company can conduct its business properly and fairly" status "open"]
def «第三十四条の十九の五第二項第四号の基準» (w : «第三十四条の十九の五の事実»)
    («申請» : Ref «第三十四条の十九の五の認可の申請») : Prop :=
  w.«第三十四条の十九の五_特例子会社対象業務会社が業務を的確かつ公正に遂行することができる» «申請» = true

instance (w : «第三十四条の十九の五の事実») (a : Ref «第三十四条の十九の五の認可の申請») :
    Decidable («第三十四条の十九の五第二項第四号の基準» w a) := by
  unfold «第三十四条の十九の五第二項第四号の基準»; infer_instance

/-- 第二項第五号: 申請をした銀行持株会社の業務の状況に照らし、当該銀行持株会社が当該認可に係る特例子会社対象業務
会社を持株特定子会社とした後も当該銀行持株会社の子会社である銀行の業務の健全かつ適切な運営に支障を来すおそれが
ないこと。 -/
@[provision "34_19_5/2/5", term "申請をした銀行持株会社の業務の状況に照らし、当該銀行持株会社が当該認可に係る特例子会社対象業務会社を持株特定子会社とした後も当該銀行持株会社の子会社である銀行の業務の健全かつ適切な運営に支障を来すおそれがないこと" en "criterion 5: no risk of hindering the sound and appropriate operation of the subsidiary banks' business after the company becomes a holding-company special subsidiary" status "open"]
def «第三十四条の十九の五第二項第五号の基準» (w : «第三十四条の十九の五の事実»)
    («申請» : Ref «第三十四条の十九の五の認可の申請») : Prop :=
  w.«第三十四条の十九の五_銀行の業務の健全かつ適切な運営に支障を来すおそれがない» «申請» = true

instance (w : «第三十四条の十九の五の事実») (a : Ref «第三十四条の十九の五の認可の申請») :
    Decidable («第三十四条の十九の五第二項第五号の基準» w a) := by
  unfold «第三十四条の十九の五第二項第五号の基準»; infer_instance

/-- 第二項各号: 次に掲げる基準（第一号から第五号まで）のすべてに適合する。 -/
@[provision "34_19_5/2", term "次に掲げる基準に適合する" en "conforms to the following criteria"]
def «第三十四条の十九の五第二項の基準に適合する» (w : «第三十四条の十九の五の事実»)
    («申請» : Ref «第三十四条の十九の五の認可の申請») : Prop :=
  «第三十四条の十九の五第二項第一号の基準» w «申請» ∧ «第三十四条の十九の五第二項第二号の基準» w «申請» ∧
  «第三十四条の十九の五第二項第三号の基準» w «申請» ∧ «第三十四条の十九の五第二項第四号の基準» w «申請» ∧
  «第三十四条の十九の五第二項第五号の基準» w «申請»

instance (w : «第三十四条の十九の五の事実») (a : Ref «第三十四条の十九の五の認可の申請») :
    Decidable («第三十四条の十九の五第二項の基準に適合する» w a) := by
  unfold «第三十四条の十九の五第二項の基準に適合する»; infer_instance

/-- 第二項: 金融庁長官は、前項の規定による認可の申請があつたときは、次に掲げる基準に適合するかどうかを審査する
ものとする。期限の定めはない。金融庁長官が申請をした銀行持株会社に対して負う。 -/
@[provision "34_19_5/2", term "金融庁長官は、前項の規定による認可の申請があつたときは、次に掲げる基準に適合するかどうかを審査するものとする" en "when an application for authorization under the preceding paragraph has been filed, the Commissioner of the Financial Services Agency is to examine whether it conforms to the following criteria"]
def «第三十四条の十九の五第二項の審査義務» (w : «第三十四条の十九の五の事実»)
    («銀行持株会社» : Ref «民法».«人») («申請» : Ref «第三十四条の十九の五の認可の申請») («判断の日» : Date) :
    Option (Duty «民法».«人» «国家行政組織法».«行政機関») :=
  if «第三十四条の十九の五第一項の認可を受けようとする» w «銀行持株会社» «申請» «判断の日» ∧
      w.«第三十四条の十九の五_認可申請書を提出した» «申請» = true then
    some { obligor := .organ «金融庁設置法».«金融庁長官»
           owedTo := .person «銀行持株会社»
           deadline := .continuing }
  else none

/-! ## 第三項 法第五十二条の二十三の二第四項ただし書の認可への準用 -/

/-- 第三項: 前二項の規定は、法第五十二条の二十三の二第四項ただし書の認可について準用する。 -/
@[provision "34_19_5/3", term "前二項の規定は、法第五十二条の二十三の二第四項ただし書の認可について準用する" en "the preceding two paragraphs apply mutatis mutandis to authorization under the proviso of Article 52-23-2(4) of the Act", entity]
structure «第三十四条の十九の五第三項の準用» where
  deriving Repr, DecidableEq

/-- 第三項において準用する第一項: 銀行持株会社が、その申請により、法第五十二条の二十三の二第四項ただし書の認可
（同項本文の事由により持株特定子会社となつた特例子会社対象業務会社を引き続き持株特定子会社とすることについての
認可）を受けようとするとき。 -/
@[provision "34_19_5/3", term "認可を受けようとする" en "seeks the authorization (as applied under paragraph 3)", applies "34_19_5/1"]
def «第三十四条の十九の五第三項の認可を受けようとする» (w : «第三十四条の十九の五の事実»)
    («銀行持株会社» : Ref «民法».«人») («申請» : Ref «第三十四条の十九の五の認可の申請») («判断の日» : Date) : Prop :=
  «銀行法».«銀行持株会社» w.«to持株会社の事実» «銀行持株会社» ∧
  w.«第三十四条の十九の五_認可を受けようとする» «銀行持株会社» «申請» = true ∧
  w.«第三十四条の十九の五_申請する認可の種類» «申請» = .«法第五十二条の二十三の二第四項ただし書の認可» ∧
  «第三十四条の十九の五_持株特定子会社である» w.«to第五十二条の二十三の二の事実» «銀行持株会社»
    (w.«第三十四条の十九の五_認可に係る会社» «申請») «判断の日» ∧
  «第五十二条の二十三の二第四項により第三項を適用しない» «判断の日» w.«to第五十二条の二十三の二の事実» «銀行持株会社»
    (w.«第三十四条の十九の五_認可に係る会社» «申請»)

instance (w : «第三十四条の十九の五の事実») (b : Ref «民法».«人») (a : Ref «第三十四条の十九の五の認可の申請») (d : Date) :
    Decidable («第三十四条の十九の五第三項の認可を受けようとする» w b a d) := by
  unfold «第三十四条の十九の五第三項の認可を受けようとする»; infer_instance

/-- 第三項において準用する第一項: 銀行持株会社は、法第五十二条の二十三の二第四項ただし書の認可を受けようとする
ときは、認可申請書に第一項各号の書面を添付して金融庁長官に提出しなければならない。 -/
@[provision "34_19_5/3", term "認可申請書に次に掲げる書面を添付して金融庁長官に提出しなければならない" en "must submit the application with the documents attached (as applied under paragraph 3)", applies "34_19_5/1"]
def «第三十四条の十九の五第三項_提出義務» (w : «第三十四条の十九の五の事実»)
    («銀行持株会社» : Ref «民法».«人») («申請» : Ref «第三十四条の十九の五の認可の申請») («判断の日» : Date) :
    Option (Duty «民法».«人» «国家行政組織法».«行政機関») :=
  if «第三十四条の十九の五第三項の認可を受けようとする» w «銀行持株会社» «申請» «判断の日» then
    some { obligor := .person «銀行持株会社»
           owedTo := .organ «金融庁設置法».«金融庁長官»
           deadline := .continuing }
  else none

/-- 第三項において準用する第二項: 金融庁長官は、法第五十二条の二十三の二第四項ただし書の認可の申請があつたときは、
第二項各号の基準に適合するかどうかを審査するものとする。 -/
@[provision "34_19_5/3", term "次に掲げる基準に適合するかどうかを審査するものとする" en "is to examine conformity with the criteria (as applied under paragraph 3)", applies "34_19_5/2"]
def «第三十四条の十九の五第三項_審査義務» (w : «第三十四条の十九の五の事実»)
    («銀行持株会社» : Ref «民法».«人») («申請» : Ref «第三十四条の十九の五の認可の申請») («判断の日» : Date) :
    Option (Duty «民法».«人» «国家行政組織法».«行政機関») :=
  if «第三十四条の十九の五第三項の認可を受けようとする» w «銀行持株会社» «申請» «判断の日» ∧
      w.«第三十四条の十九の五_認可申請書を提出した» «申請» = true then
    some { obligor := .organ «金融庁設置法».«金融庁長官»
           owedTo := .person «銀行持株会社»
           deadline := .continuing }
  else none

/-- 第三項において準用する第二項の基準に適合する。 -/
@[provision "34_19_5/3", term "次に掲げる基準に適合する" en "conforms to the criteria (as applied under paragraph 3)", applies "34_19_5/2"]
def «第三十四条の十九の五第三項_基準に適合する» (w : «第三十四条の十九の五の事実»)
    («銀行持株会社» : Ref «民法».«人») («申請» : Ref «第三十四条の十九の五の認可の申請») («判断の日» : Date) : Prop :=
  «第三十四条の十九の五第三項の認可を受けようとする» w «銀行持株会社» «申請» «判断の日» ∧
    «第三十四条の十九の五第二項の基準に適合する» w «申請»

instance (w : «第三十四条の十九の五の事実») (b : Ref «民法».«人») (a : Ref «第三十四条の十九の五の認可の申請») (d : Date) :
    Decidable («第三十四条の十九の五第三項_基準に適合する» w b a d) := by
  unfold «第三十四条の十九の五第三項_基準に適合する»; infer_instance

/-! ## 第四項 法第五十二条の二十三の二第五項において準用する同条第三項の認可への準用 -/

/-- 第四項: 第一項の規定は、法第五十二条の二十三の二第五項において準用する同条第三項の認可について準用する。 -/
@[provision "34_19_5/4", term "第一項の規定は、法第五十二条の二十三の二第五項において準用する同条第三項の認可について準用する" en "paragraph 1 applies mutatis mutandis to authorization under Article 52-23-2(3) of the Act as applied mutatis mutandis under paragraph 5 of that Article", entity]
structure «第三十四条の十九の五第四項の準用» where
  deriving Repr, DecidableEq

/-- 第四項において準用する第一項: 銀行持株会社が、その申請により、法第五十二条の二十三の二第五項において準用する
同条第三項の認可（持株特定子会社を、認可に係る特例子会社対象業務以外の特例子会社対象業務を営む持株特定子会社と
することについての認可）を受けようとするとき（同項の認可を申請し、かつ、同項の認可を受ける義務が生じている。）。 -/
@[provision "34_19_5/4", term "認可を受けようとする" en "seeks the authorization (as applied under paragraph 4)", applies "34_19_5/1"]
def «第三十四条の十九の五第四項の認可を受けようとする» (w : «第三十四条の十九の五の事実»)
    («銀行持株会社» : Ref «民法».«人») («申請» : Ref «第三十四条の十九の五の認可の申請») («判断の日» : Date) : Prop :=
  «銀行法».«銀行持株会社» w.«to持株会社の事実» «銀行持株会社» ∧
  w.«第三十四条の十九の五_認可を受けようとする» «銀行持株会社» «申請» = true ∧
  w.«第三十四条の十九の五_申請する認可の種類» «申請» = .«法第五十二条の二十三の二第五項において準用する同条第三項の認可» ∧
  «第三十四条の十九の五_持株特定子会社である» w.«to第五十二条の二十三の二の事実» «銀行持株会社»
    (w.«第三十四条の十九の五_認可に係る会社» «申請») «判断の日» ∧
  («第五十二条の二十三の二第五項において準用する第三項の認可を受ける義務» w.«to第五十二条の二十三の二の事実»
    «銀行持株会社» (w.«第三十四条の十九の五_認可に係る会社» «申請»)).isSome = true

instance (w : «第三十四条の十九の五の事実») (b : Ref «民法».«人») (a : Ref «第三十四条の十九の五の認可の申請») (d : Date) :
    Decidable («第三十四条の十九の五第四項の認可を受けようとする» w b a d) := by
  unfold «第三十四条の十九の五第四項の認可を受けようとする»; infer_instance

/-- 第四項において準用する第一項: 銀行持株会社は、法第五十二条の二十三の二第五項において準用する同条第三項の認可を
受けようとするときは、認可申請書に第一項各号の書面を添付して金融庁長官に提出しなければならない。 -/
@[provision "34_19_5/4", term "認可申請書に次に掲げる書面を添付して金融庁長官に提出しなければならない" en "must submit the application with the documents attached (as applied under paragraph 4)", applies "34_19_5/1"]
def «第三十四条の十九の五第四項_提出義務» (w : «第三十四条の十九の五の事実»)
    («銀行持株会社» : Ref «民法».«人») («申請» : Ref «第三十四条の十九の五の認可の申請») («判断の日» : Date) :
    Option (Duty «民法».«人» «国家行政組織法».«行政機関») :=
  if «第三十四条の十九の五第四項の認可を受けようとする» w «銀行持株会社» «申請» «判断の日» then
    some { obligor := .person «銀行持株会社»
           owedTo := .organ «金融庁設置法».«金融庁長官»
           deadline := .continuing }
  else none

/-! ## 義務を満たすこと -/

/-- 第一項（第三項・第四項において準用する場合を含む。）の義務を満たす: 提出義務が生じていれば、認可申請書に
添付すべき書面をすべて添付して金融庁長官に提出した。 -/
@[provision "34_19_5/1"]
def «第三十四条の十九の五第一項の提出義務を満たす» (w : «第三十四条の十九の五の事実»)
    («銀行持株会社» : Ref «民法».«人») («申請» : Ref «第三十四条の十九の五の認可の申請») («判断の日» : Date) : Prop :=
  ((«第三十四条の十九の五第一項の提出義務» w «銀行持株会社» «申請» «判断の日»).isSome = true ∨
      («第三十四条の十九の五第三項_提出義務» w «銀行持株会社» «申請» «判断の日»).isSome = true ∨
      («第三十四条の十九の五第四項_提出義務» w «銀行持株会社» «申請» «判断の日»).isSome = true) →
    «第三十四条の十九の五_添付書面をすべて添付して提出した» w «申請»

instance (w : «第三十四条の十九の五の事実») (b : Ref «民法».«人») (a : Ref «第三十四条の十九の五の認可の申請») (d : Date) :
    Decidable («第三十四条の十九の五第一項の提出義務を満たす» w b a d) := by
  unfold «第三十四条の十九の五第一項の提出義務を満たす»; infer_instance

/-- 第二項（第三項において準用する場合を含む。）の義務を満たす: 審査義務が生じていれば、金融庁長官が基準に
適合するかどうかを審査した。 -/
@[provision "34_19_5/2"]
def «第三十四条の十九の五第二項の審査義務を満たす» (w : «第三十四条の十九の五の事実»)
    («銀行持株会社» : Ref «民法».«人») («申請» : Ref «第三十四条の十九の五の認可の申請») («判断の日» : Date) : Prop :=
  ((«第三十四条の十九の五第二項の審査義務» w «銀行持株会社» «申請» «判断の日»).isSome = true ∨
      («第三十四条の十九の五第三項_審査義務» w «銀行持株会社» «申請» «判断の日»).isSome = true) →
    w.«第三十四条の十九の五_基準に適合するかどうかを審査した» «申請» = true

instance (w : «第三十四条の十九の五の事実») (b : Ref «民法».«人») (a : Ref «第三十四条の十九の五の認可の申請») (d : Date) :
    Decidable («第三十四条の十九の五第二項の審査義務を満たす» w b a d) := by
  unfold «第三十四条の十九の五第二項の審査義務を満たす»; infer_instance

end «銀行法施行規則»
