import Horei
import Law.L129AC0000000089.Persons
import Law.L323AC0000000120.Organs
import Law.L410AC0000000130.Organs
import Law.L356AC0000000059.Art2
import Law.L356AC0000000059.Art10
import Law.L356AC0000000059.Art47
import Law.L356AC0000000059.Art52_2
import Law.L357CO0000000040.Art1_2
import Law.L357CO0000000040.Art4_2
import Law.L357M50000040010.Art3
import Law.L357M50000040010.Art13_2

/-! # 銀行法施行規則 第三十四条の二（外国銀行代理業務に係る認可の申請等）

法第五十二条の二第一項の認可の申請書の添付書面（第一項: 銀行、第二項: 外国銀行支店に係る外国銀行の外国銀行
外国営業所を所属外国銀行とする銀行）と審査基準（第三項）、同条第二項の「内閣府令で定める者」（第四項）、
同項の認可（外国銀行グループの認可）の申請書の添付書面（第五項）と審査基準（第六項）を符号化する。

読み方（関係による符号化。`Horei.Relation`）:

* 認可の申請は実体（`«第三十四条の二の認可の申請»`）であり、規定は状況 `w`（`«第三十四条の二の事実»`）と申請
  （`«申請»`）を受け取る。申請に係る外国銀行代理業務は法第二条第二十五項の実体 `«業務»` であり、申請者はその業務を
  営む者（法第二条の `«業務を営む者»`）、所属外国銀行はその業務により代理又は媒介をする業務を営む者（法第十条の
  `«代理又は媒介に係る業務を営む者»`。法第五十二条の二の `«第五十二条の二の所属外国銀行»`）、営もうとする日は
  同条の `«外国銀行代理業務を営もうとする日»` である（旧符号化は申請を一の記録とし、法第五十二条の二・第四十七条・
  令の事実の記録をその中に持つていた。）。
* 状況は法第五十二条の二の `«第五十二条の二の外国銀行代理業務の事実»`、第十三条の二の `«第十三条の二の事実»`、
  第三条の `«第三条の外国銀行に係る特殊関係者の事実»`（令第一条の二の事実を含む。）を拡張する。
* 第十三条の二の区分（銀行の子会社である外国銀行、同条第一項第一号イからニまで、第二項第一号の外国銀行外国営業所と
  イからハまで）は、申請に係る外国銀行代理業務について同条の定義を直接用いる（旧符号化は同条の記録を本条の事実から
  組み立てていた（`«第三十四条の二_外国銀行の業務の代理又は媒介»`）。それはなくなつた。）。申請者が外国銀行支店で
  あるかは同条の `«外国銀行支店»` で判断する（旧符号化の入力「申請者が外国銀行支店であるかの別」はなくなつた。）。
* 「外国銀行支店に係る外国銀行」は、法第四十七条第二項により外国銀行支店が一の銀行とみなされる外国銀行
  （`«第四十七条第二項_外国銀行支店を一の銀行とみなす»`）とする（旧 `«第三十四条の二_外国銀行支店に係る外国銀行»`
  は同条の記録を問うていた。）。「外国銀行支店に係る外国銀行の外国銀行外国営業所を所属外国銀行として」は、所属
  外国銀行がそのような外国銀行であり、かつ、代理又は媒介に係る本人の業務がその外国銀行外国営業所（法第四十七条
  第三項）の業務である場合とする（第十三条の二の `«外国銀行外国営業所の業務»`。旧符号化は前者だけを見ていた。）。
* 第三項第三号の特殊の関係のある者（イ: 令第一条の二第一号、ロ: 同条第二号、ハ: 同条第六号、ニ: 第三条第二号）は、
  所属外国銀行について、この状況の人（`«この状況の人»`）から探す。実質的に同等な取扱いが行われていると認められるかは
  国（令第一条の二の実体 `«国»`）の事実（`status "open"`）とし、その者の主たる営業所の所在地の国
  （`«主たる営業所の所在地の国»`）について問う（旧符号化は国の番号の一覧を問うていた。）。ただし書の
  「国際約束の誠実な履行を妨げることとなる」は申請の事実（判断を要する。）とする。
* 審査基準の財産的基礎・知識及び経験・社会的信用（第三項）は所属外国銀行の事実、第六項各号は外国銀行グループ
  （法第五十二条の二の実体 `«第五十二条の二第二項の外国銀行グループ»`）の事実とし、判断を要する語（`status "open"`）
  とする。申請に係る外国銀行グループは、申請に係る認可の別（第二項の認可）が持つ。
* 第四項の「子法人等」「親法人等」は令第四条の二第二項の定義、外国銀行は令第一条の二第一号の
  `«銀行法施行令».«外国銀行»`、子会社・銀行持株会社は法第二条の定義による。「銀行を子会社とする銀行持株会社」
  「親法人等」はこの状況の人から探す。第四項は申請者（銀行又は外国銀行支店）と外国銀行の間の関係として定め、
  法第五十二条の二第二項の委任事項 `«銀行法».«第五十二条の二の外国銀行グループに属する内閣府令で定める者»` に
  答える（`defines`）。
* 本条は提出先と審査をする者を金融庁長官と名指すので、認可申請書の提出義務は申請者が金融庁長官
  （`«金融庁設置法».«金融庁長官»`）に対して「あらかじめ」（`.inAdvanceOf` 外国銀行代理業務を営もうとする日）
  負い、審査義務は金融庁長官が申請者に対して負う（期限の定めがないので `.continuing`）（旧符号化は
  `Option Deadline` を返していた。）。 -/

-- lint: allow reference 34_2/1/9 「第三項の規定による審査をするため参考となるべき事項」は添付する書面の内容の記述であり、審査（第三項）の定義を呼んで判断するものではない。審査は第三項の定義で符号化している。
-- lint: allow reference 34_2/2/5 「次項の規定による審査をするため参考となるべき事項」は添付する書面の内容の記述であり、審査（第三項）は同項の定義で符号化している。
-- lint: allow reference 34_2/5/12 「次項の規定による審査をするため参考となるべき事項」は添付する書面の内容の記述であり、審査（第六項）は同項の定義で符号化している。
-- lint: allow party 34_2/1/6 「当該銀行」は認可の申請をする銀行（«第三十四条の二_申請者»。銀行であることは «第三十四条の二_銀行が外国銀行代理業務を営もうとする» が法第五十二条の二の定義で判断する。）を指す語であり、法第三十七条の «第三十七条_事項に係る銀行»（同条第一項の認可を要する事項に係る銀行）とは別の語である。
-- lint: allow party 34_2/1/7 「当該銀行」は認可の申請をする銀行（«第三十四条の二_申請者»。銀行であることは «第三十四条の二_銀行が外国銀行代理業務を営もうとする» が法第五十二条の二の定義で判断する。）を指す語であり、法第三十七条の «第三十七条_事項に係る銀行»（同条第一項の認可を要する事項に係る銀行）とは別の語である。
-- lint: allow party 34_2/2/2 「当該銀行」は認可の申請をする銀行（«第三十四条の二_申請者»。銀行であることは «第三十四条の二_銀行が外国銀行代理業務を営もうとする» が法第五十二条の二の定義で判断する。）を指す語であり、法第三十七条の «第三十七条_事項に係る銀行»（同条第一項の認可を要する事項に係る銀行）とは別の語である。
-- lint: allow party 34_2/2/3 「当該銀行」は認可の申請をする銀行（«第三十四条の二_申請者»。銀行であることは «第三十四条の二_銀行が外国銀行代理業務を営もうとする» が法第五十二条の二の定義で判断する。）を指す語であり、法第三十七条の «第三十七条_事項に係る銀行»（同条第一項の認可を要する事項に係る銀行）とは別の語である。
-- lint: allow party 34_2/5/7 「当該銀行」は認可の申請をする銀行（«第三十四条の二_申請者»。銀行であることは «第三十四条の二_銀行が外国銀行代理業務を営もうとする» が法第五十二条の二の定義で判断する。）を指す語であり、法第三十七条の «第三十七条_事項に係る銀行»（同条第一項の認可を要する事項に係る銀行）とは別の語である。
-- lint: allow party 34_2/5/10 「当該銀行」は認可の申請をする銀行（«第三十四条の二_申請者»。銀行であることは «第三十四条の二_銀行が外国銀行代理業務を営もうとする» が法第五十二条の二の定義で判断する。）を指す語であり、法第三十七条の «第三十七条_事項に係る銀行»（同条第一項の認可を要する事項に係る銀行）とは別の語である。「当該外国銀行支店に係る外国銀行」は申請者である外国銀行支店に係る外国銀行であり、«第三十四条の二第五項第十号_書面を要しない所属外国銀行» が第十三条の二の «本人が外国銀行支店に係る外国銀行である»（法第四十七条の «外国銀行支店に係る外国銀行»）で判断する。法第四十九条の «外国銀行支店» は外国銀行に外国銀行支店があることの判断であり、どの外国銀行支店に係るかを定めない。

open Horei «銀行法»

namespace «銀行法施行規則»

instrument "357M50000040010" "357M50000040010_20260930_508M60000002086" "府省令" "銀行法施行規則"

/-! ## 実体と事実 -/

/-- 第一項・第二項・第五項: 認可申請書に添付する書面。 -/
@[provision "34_2/1", term "次に掲げる書面" en "the following documents"]
inductive «第三十四条の二_添付書面» where
  /-- 理由書。 -/
  | «理由書»
  /-- 所属外国銀行の商号を記載した書面。 -/
  | «所属外国銀行の商号»
  /-- 所属外国銀行の主たる営業所の所在地を記載した書面。 -/
  | «所属外国銀行の主たる営業所の所在地»
  /-- 所属外国銀行の代表権を有する役員の氏名又は名称を記載した書面。 -/
  | «所属外国銀行の代表権を有する役員»
  /-- 所属外国銀行の主要株主等の氏名、住所又は居所、国籍及び職業（法人その他の団体である場合には、名称、
  主たる営業所又は事務所の所在地及び営んでいる事業の内容）並びにその保有する株式の数又は出資の金額を記載した
  書面。 -/
  | «所属外国銀行の主要株主等»
  /-- 所属外国銀行の最終の貸借対照表、損益計算書及び株主資本等変動計算書（これらに類する書面を含む。）その他
  最近における業務、財産及び損益の状況を知ることができる書面。 -/
  | «所属外国銀行の最終の貸借対照表等»
  /-- 当該銀行と所属外国銀行との間の資本関係を記載した書面。 -/
  | «当該銀行と所属外国銀行との間の資本関係»
  /-- 当該銀行と所属外国銀行との間の当該申請に係る外国銀行代理業務の委託契約の内容を記載した書面。 -/
  | «外国銀行代理業務の委託契約の内容»
  /-- 当該申請に係る外国銀行代理業務の内容及び方法を記載した書面。 -/
  | «外国銀行代理業務の内容及び方法»
  /-- その他審査をするため参考となるべき事項を記載した書面。 -/
  | «審査をするため参考となるべき事項»
  /-- 所属外国銀行の属する外国銀行グループの連結して記載した最終の貸借対照表、損益計算書及び株主資本等変動
  計算書（これらに類する書面を含む。）その他最近における外国銀行グループの業務、財産及び損益の状況を知ること
  ができる書面。 -/
  | «外国銀行グループの連結した最終の貸借対照表等»
  /-- 当該銀行と所属外国銀行及び当該所属外国銀行の属する外国銀行グループとの間の資本関係を記載した書面。 -/
  | «当該銀行と所属外国銀行及び外国銀行グループとの間の資本関係»
  /-- 所属外国銀行の属する外国銀行グループに係る経営の基本方針を示す書面。 -/
  | «外国銀行グループに係る経営の基本方針»
  /-- 所属外国銀行の属する外国銀行グループに係るリスク管理及び法令遵守に関する方針を示す書面。 -/
  | «外国銀行グループに係るリスク管理及び法令遵守に関する方針»
  deriving Repr, DecidableEq
attribute [provision "34_2/1/1", term "理由書" en "statement of reasons"] «銀行法施行規則».«第三十四条の二_添付書面».«理由書»
attribute [provision "34_2/5/2", term "所属外国銀行の商号を記載した書面" en "document stating the trade name of the principal foreign bank"] «銀行法施行規則».«第三十四条の二_添付書面».«所属外国銀行の商号»
attribute [provision "34_2/1/2", term "所属外国銀行の主たる営業所の所在地を記載した書面" en "document stating the location of the principal business office of the principal foreign bank"] «銀行法施行規則».«第三十四条の二_添付書面».«所属外国銀行の主たる営業所の所在地»
attribute [provision "34_2/1/3", term "所属外国銀行の代表権を有する役員の氏名又は名称を記載した書面" en "document stating the names of the officers with representative authority of the principal foreign bank"] «銀行法施行規則».«第三十四条の二_添付書面».«所属外国銀行の代表権を有する役員»
attribute [provision "34_2/1/4", term "所属外国銀行の主要な株主又は持分を保有する者（以下この号及び第五項第五号において「主要株主等」という。）の氏名、住所又は居所、国籍及び職業（主要株主等が法人その他の団体である場合には、その名称、主たる営業所又は事務所の所在地及び営んでいる事業の内容）並びにその保有する株式の数又は出資の金額を記載した書面" en "document stating the name, address or residence, nationality and occupation of the major shareholders or equity holders of the principal foreign bank (\"major shareholders, etc.\") (for a juridical person or other organization, its name, the location of its principal business office or office and the business it conducts) and the number of shares or amount of capital contribution they hold"] «銀行法施行規則».«第三十四条の二_添付書面».«所属外国銀行の主要株主等»
attribute [provision "34_2/1/5", term "所属外国銀行の最終の貸借対照表、損益計算書及び株主資本等変動計算書（これらに類する書面を含む。）その他最近における業務、財産及び損益の状況を知ることができる書面" en "latest balance sheet, profit and loss statement and statement of changes in shareholders' equity of the principal foreign bank (including similar documents) and other documents showing its recent business, assets and profit and loss"] «銀行法施行規則».«第三十四条の二_添付書面».«所属外国銀行の最終の貸借対照表等»
attribute [provision "34_2/1/6", term "当該銀行と所属外国銀行との間の資本関係を記載した書面" en "document stating the capital relationship between the bank and the principal foreign bank"] «銀行法施行規則».«第三十四条の二_添付書面».«当該銀行と所属外国銀行との間の資本関係»
attribute [provision "34_2/5/10", term "当該申請に係る外国銀行代理業務の委託契約の内容を記載した書面" en "document stating the content of the entrustment contract for the foreign bank agency services applied for"] «銀行法施行規則».«第三十四条の二_添付書面».«外国銀行代理業務の委託契約の内容»
attribute [provision "34_2/1/8", term "当該申請に係る外国銀行代理業務の内容及び方法を記載した書面" en "document stating the content and method of the foreign bank agency services applied for"] «銀行法施行規則».«第三十四条の二_添付書面».«外国銀行代理業務の内容及び方法»
attribute [provision "34_2/1/9", term "その他第三項の規定による審査をするため参考となるべき事項を記載した書面" en "document stating other matters of reference for the examination under paragraph (3)"] «銀行法施行規則».«第三十四条の二_添付書面».«審査をするため参考となるべき事項»
attribute [provision "34_2/5/6", term "所属外国銀行の属する外国銀行グループ（法第五十二条の二第二項に規定する外国銀行グループをいう。以下同じ。）の連結して記載した最終の貸借対照表、損益計算書及び株主資本等変動計算書（これらに類する書面を含む。）その他最近における外国銀行グループの業務、財産及び損益の状況を知ることができる書面" en "latest consolidated balance sheet, profit and loss statement and statement of changes in shareholders' equity of the foreign bank group to which the principal foreign bank belongs (including similar documents) and other documents showing the group's recent business, assets and profit and loss"] «銀行法施行規則».«第三十四条の二_添付書面».«外国銀行グループの連結した最終の貸借対照表等»
attribute [provision "34_2/5/7", term "当該銀行と所属外国銀行及び当該所属外国銀行の属する外国銀行グループとの間の資本関係を記載した書面" en "document stating the capital relationship between the bank and the principal foreign bank and its foreign bank group"] «銀行法施行規則».«第三十四条の二_添付書面».«当該銀行と所属外国銀行及び外国銀行グループとの間の資本関係»
attribute [provision "34_2/5/8", term "所属外国銀行の属する外国銀行グループに係る経営の基本方針を示す書面" en "document showing the basic management policy of the foreign bank group to which the principal foreign bank belongs"] «銀行法施行規則».«第三十四条の二_添付書面».«外国銀行グループに係る経営の基本方針»
attribute [provision "34_2/5/9", term "所属外国銀行の属する外国銀行グループに係るリスク管理及び法令遵守に関する方針を示す書面" en "document showing the risk management and compliance policies of the foreign bank group to which the principal foreign bank belongs"] «銀行法施行規則».«第三十四条の二_添付書面».«外国銀行グループに係るリスク管理及び法令遵守に関する方針»

/-- 申請に係る法第五十二条の二の認可の別。 -/
@[provision "34_2/1", term "同項の規定による認可" en "authorization under that paragraph (kind of authorization)"]
inductive «第三十四条の二_申請に係る認可» where
  /-- 法第五十二条の二第一項の認可（所属外国銀行ごと）。 -/
  | «法第五十二条の二第一項の認可»
  /-- 法第五十二条の二第二項の認可（その外国銀行グループごと）。 -/
  | «法第五十二条の二第二項の認可» («外国銀行グループ» : Ref «第五十二条の二第二項の外国銀行グループ»)
  deriving Repr, DecidableEq
attribute [provision "34_2/2", term "法第五十二条の二第一項の規定による認可" en "authorization under Article 52-2(1) of the Act"] «銀行法施行規則».«第三十四条の二_申請に係る認可».«法第五十二条の二第一項の認可»
attribute [provision "34_2/5", term "法第五十二条の二第二項の規定により認可" en "authorization under Article 52-2(2) of the Act"] «銀行法施行規則».«第三十四条の二_申請に係る認可».«法第五十二条の二第二項の認可»

/-- 第一項・第二項・第五項: 銀行がする、法第五十二条の二の認可についての一の申請（認可申請書の提出）。 -/
@[provision "34_2/3", term "認可の申請" en "application for authorization", entity]
structure «第三十四条の二の認可の申請» where
  deriving Repr, DecidableEq

/-- 第三十四条の二の判断に必要な、認可の申請、申請に係る外国銀行代理業務、所属外国銀行とその特殊の関係のある者、
外国銀行グループに関する事実。外国銀行代理業務と認可は法第五十二条の二、外国銀行の業務の代理又は媒介と外国銀行支店は
第十三条の二（法第四十七条）、株式等の保有と主たる営業所の所在地の国は令第一条の二・第三条の事実による。 -/
@[provision "34_2", situation]
structure «第三十四条の二の事実» extends «第五十二条の二の外国銀行代理業務の事実», «第十三条の二の事実»,
    «第三条の外国銀行に係る特殊関係者の事実» where
  /-- その申請に係る外国銀行代理業務。 -/
  «第三十四条の二_申請に係る外国銀行代理業務» : Ref «第三十四条の二の認可の申請» → Ref «業務»
  /-- その申請に係る認可の別（第二項の認可であれば、その外国銀行グループ）。 -/
  «第三十四条の二_申請に係る認可» : Ref «第三十四条の二の認可の申請» → «第三十四条の二_申請に係る認可»
  /-- 認可申請書を金融庁長官に提出した日（提出していなければ none）。 -/
  «第三十四条の二_認可申請書を提出した日» : Ref «第三十四条の二の認可の申請» → Option Date
  /-- 認可申請書に添付した書面。 -/
  «第三十四条の二_添付した書面» : Ref «第三十四条の二の認可の申請» → List «第三十四条の二_添付書面»
  /-- 第三項・第六項: 金融庁長官がその申請について基準に適合するかどうかを審査したか。 -/
  «第三十四条の二_基準に適合するかどうかを審査した» : Ref «第三十四条の二の認可の申請» → Bool
  /-- 第三項第一号: その者（所属外国銀行）が、銀行の業務を健全かつ効率的に遂行するに足りる財産的基礎を有するか。 -/
  «第三十四条の二_財産的基礎を有する» : Ref «民法».«人» → Bool
  /-- 第三項第二号: その者（所属外国銀行）が、その人的構成等に照らして、銀行の業務を的確、公正かつ効率的に遂行する
  ことができる知識及び経験を有し、かつ、十分な社会的信用を有する者であるか。 -/
  «第三十四条の二_知識及び経験並びに社会的信用を有する» : Ref «民法».«人» → Bool
  /-- 第三項第三号: その国において、銀行に対し、法による取扱いと実質的に同等な取扱いが行われていると認められるか。 -/
  «第三十四条の二_実質的に同等な取扱いが行われていると認められる» : Ref «銀行法施行令».«国» → Bool
  /-- 第三項第三号ただし書: その申請についての審査が、我が国が締結した条約その他の国際約束の誠実な履行を妨げることと
  なるか。 -/
  «第三十四条の二_審査が国際約束の誠実な履行を妨げることとなる» : Ref «第三十四条の二の認可の申請» → Bool
  /-- 第六項第一号: 外国銀行グループが、銀行の業務を健全かつ効率的に遂行するに足りる財産的基礎を有するか。 -/
  «第三十四条の二_外国銀行グループが財産的基礎を有する» : Ref «第五十二条の二第二項の外国銀行グループ» → Bool
  /-- 第六項第二号: 外国銀行グループが、その人的構成等に照らして、銀行の業務を的確、公正かつ効率的に遂行する
  ことができる知識及び経験を有し、かつ、十分な社会的信用を有する者の集団であるか。 -/
  «第三十四条の二_外国銀行グループが知識及び経験並びに社会的信用を有する者の集団である» :
    Ref «第五十二条の二第二項の外国銀行グループ» → Bool
  /-- 第六項第三号: 外国銀行グループに関するリスク管理及び法令遵守に関する方針が策定され、これらに基づく業務の
  運営の検証がされる等、的確なリスク管理及び法令を遵守した運営が確保されると認められるか。 -/
  «第三十四条の二_外国銀行グループの的確なリスク管理及び法令を遵守した運営が確保される» :
    Ref «第五十二条の二第二項の外国銀行グループ» → Bool
attribute [provision "34_2/1", term "申請に係る外国銀行代理業務" en "foreign bank agency services to which the application pertains"] «銀行法施行規則».«第三十四条の二の事実».«第三十四条の二_申請に係る外国銀行代理業務»
attribute [provision "34_2/1", term "同項の規定による認可を受けようとする" en "intends to obtain the authorization under that paragraph (the authorization sought)"] «銀行法施行規則».«第三十四条の二の事実».«第三十四条の二_申請に係る認可»
attribute [provision "34_2/5", term "認可申請書に次に掲げる書面を添付して金融庁長官に提出" en "submit to the Commissioner of the Financial Services Agency a written application with the following documents attached (date submitted)"] «銀行法施行規則».«第三十四条の二の事実».«第三十四条の二_認可申請書を提出した日»
attribute [provision "34_2/5", term "次に掲げる書面を添付" en "attach the following documents (documents attached)"] «銀行法施行規則».«第三十四条の二の事実».«第三十四条の二_添付した書面»
attribute [provision "34_2/6", term "次に掲げる基準に適合するかどうかを審査する" actor "金融庁長官" en "examine whether the following standards are met (examined)"] «銀行法施行規則».«第三十四条の二の事実».«第三十四条の二_基準に適合するかどうかを審査した»
attribute [provision "34_2/3/1", term "銀行の業務を健全かつ効率的に遂行するに足りる財産的基礎を有している" status "open" en "has a financial basis sufficient to carry out banking business soundly and efficiently"] «銀行法施行規則».«第三十四条の二の事実».«第三十四条の二_財産的基礎を有する»
attribute [provision "34_2/3/2", term "その人的構成等に照らして、銀行の業務を的確、公正かつ効率的に遂行することができる知識及び経験を有し、かつ、十分な社会的信用を有する者" status "open" en "a person who, in light of its personnel composition, etc., has the knowledge and experience to carry out banking business properly, fairly and efficiently and has sufficient social credibility"] «銀行法施行規則».«第三十四条の二の事実».«第三十四条の二_知識及び経験並びに社会的信用を有する»
attribute [provision "34_2/3/3", term "銀行に対し、法による取扱いと実質的に同等な取扱いが行われていると認められる" status "open" en "banks are deemed to receive treatment substantially equivalent to that under the Act (in the country)"] «銀行法施行規則».«第三十四条の二の事実».«第三十四条の二_実質的に同等な取扱いが行われていると認められる»
attribute [provision "34_2/3/3", term "当該審査が、我が国が締結した条約その他の国際約束の誠実な履行を妨げることとなる" status "open" en "the examination would impede the faithful performance of treaties or other international commitments concluded by Japan"] «銀行法施行規則».«第三十四条の二の事実».«第三十四条の二_審査が国際約束の誠実な履行を妨げることとなる»
attribute [provision "34_2/6/1", term "銀行の業務を健全かつ効率的に遂行するに足りる財産的基礎を有している" status "open" en "has a financial basis sufficient to carry out banking business soundly and efficiently (the foreign bank group)"] «銀行法施行規則».«第三十四条の二の事実».«第三十四条の二_外国銀行グループが財産的基礎を有する»
attribute [provision "34_2/6/2", term "その人的構成等に照らして、銀行の業務を的確、公正かつ効率的に遂行することができる知識及び経験を有し、かつ、十分な社会的信用を有する者の集団" status "open" en "a group of persons who, in light of its personnel composition, etc., have the knowledge and experience to carry out banking business properly, fairly and efficiently and have sufficient social credibility"] «銀行法施行規則».«第三十四条の二の事実».«第三十四条の二_外国銀行グループが知識及び経験並びに社会的信用を有する者の集団である»
attribute [provision "34_2/6/3", term "リスク管理及び法令遵守に関する方針が策定され、これらに基づく業務の運営の検証がされる等、的確なリスク管理及び法令を遵守した運営が確保されると認められる" status "open" en "risk management and compliance policies are formulated and operations based on them are verified, etc., so that proper risk management and compliant operation are deemed ensured"] «銀行法施行規則».«第三十四条の二の事実».«第三十四条の二_外国銀行グループの的確なリスク管理及び法令を遵守した運営が確保される»

/-! ## 共通 -/

/-- 申請に係る外国銀行代理業務。 -/
@[provision "34_2/1", term "申請に係る外国銀行代理業務" en "foreign bank agency services to which the application pertains"]
def «第三十四条の二_外国銀行代理業務» (w : «第三十四条の二の事実») («申請» : Ref «第三十四条の二の認可の申請») :
    Ref «業務» :=
  w.«第三十四条の二_申請に係る外国銀行代理業務» «申請»

/-- 申請者（申請に係る外国銀行代理業務を営もうとする者）。 -/
@[provision "34_2/1", term "申請者" en "applicant"]
def «第三十四条の二_申請者» (w : «第三十四条の二の事実») («申請» : Ref «第三十四条の二の認可の申請») :
    Ref «民法».«人» :=
  w.«業務を営む者» («第三十四条の二_外国銀行代理業務» w «申請»)

/-- 申請に係る所属外国銀行（申請に係る外国銀行代理業務により代理又は媒介をする業務を営む外国銀行）。 -/
@[provision "34_2/1", term "所属外国銀行（法第五十二条の二第一項に規定する所属外国銀行をいう。以下同じ。）" en "principal foreign bank (meaning the principal foreign bank prescribed in Article 52-2(1) of the Act; the same applies hereinafter)"]
def «第三十四条の二_所属外国銀行» (w : «第三十四条の二の事実») («申請» : Ref «第三十四条の二の認可の申請») :
    Ref «民法».«人» :=
  w.«代理又は媒介に係る業務を営む者» («第三十四条の二_外国銀行代理業務» w «申請»)

/-- 申請に係る外国銀行グループ（第二項の認可の申請であるとき）。 -/
@[provision "34_2/5", term "所属外国銀行の属する外国銀行グループ（法第五十二条の二第二項に規定する外国銀行グループをいう。以下同じ。）" en "the foreign bank group to which the principal foreign bank belongs (meaning the foreign bank group prescribed in Article 52-2(2) of the Act; the same applies hereinafter)"]
def «第三十四条の二_申請に係る外国銀行グループ» (w : «第三十四条の二の事実»)
    («申請» : Ref «第三十四条の二の認可の申請») : Option (Ref «第五十二条の二第二項の外国銀行グループ») :=
  match w.«第三十四条の二_申請に係る認可» «申請» with
  | .«法第五十二条の二第二項の認可» g => some g
  | .«法第五十二条の二第一項の認可» => none

/-- 銀行が申請に係る外国銀行代理業務を営もうとする（法第五十二条の二第一項）。 -/
@[provision "34_2/1", term "外国銀行代理業務（同項に規定する外国銀行代理業務をいう。以下同じ。）を営もうとする" en "intends to conduct foreign bank agency services (meaning the foreign bank agency services prescribed in that paragraph; the same applies hereinafter)"]
def «第三十四条の二_銀行が外国銀行代理業務を営もうとする» (w : «第三十四条の二の事実»)
    («申請» : Ref «第三十四条の二の認可の申請») : Prop :=
  «第五十二条の二_銀行が外国銀行代理業務を営もうとする» w.«to第五十二条の二の外国銀行代理業務の事実»
      («第三十四条の二_申請者» w «申請») («第三十四条の二_外国銀行代理業務» w «申請») ∧
    «第五十二条の二の所属外国銀行» w.«to第十条の事実» («第三十四条の二_外国銀行代理業務» w «申請»)
      («第三十四条の二_所属外国銀行» w «申請»)

instance (w : «第三十四条の二の事実») (a : Ref «第三十四条の二の認可の申請») :
    Decidable («第三十四条の二_銀行が外国銀行代理業務を営もうとする» w a) := by
  unfold «第三十四条の二_銀行が外国銀行代理業務を営もうとする»; infer_instance

/-- 外国銀行支店に係る外国銀行（法第四十七条第二項により、その外国銀行支店が一の銀行とみなされる外国銀行）。 -/
@[provision "34_2/2", term "外国銀行支店に係る外国銀行" en "foreign bank of a foreign bank branch"]
def «第三十四条の二_外国銀行支店に係る外国銀行» (w : «第四十七条の外国銀行の事実») («外国銀行» : Ref «民法».«人») :
    Prop :=
  «第四十七条第二項_外国銀行支店を一の銀行とみなす» w «外国銀行»

instance (w : «第四十七条の外国銀行の事実») (p : Ref «民法».«人») :
    Decidable («第三十四条の二_外国銀行支店に係る外国銀行» w p) := by
  unfold «第三十四条の二_外国銀行支店に係る外国銀行»; infer_instance

/-- 申請者が外国銀行支店（法第四十七条第二項）である。 -/
@[provision "34_2/2", term "申請者が外国銀行支店であつて" en "the applicant is a foreign bank branch"]
def «第三十四条の二_申請者が外国銀行支店である» (w : «第三十四条の二の事実»)
    («申請» : Ref «第三十四条の二の認可の申請») : Prop :=
  «外国銀行支店» w.«to第四十七条の外国銀行の事実» («第三十四条の二_申請者» w «申請»)

instance (w : «第三十四条の二の事実») (a : Ref «第三十四条の二の認可の申請») :
    Decidable («第三十四条の二_申請者が外国銀行支店である» w a) := by
  unfold «第三十四条の二_申請者が外国銀行支店である»; infer_instance

/-- 外国銀行支店に係る外国銀行の外国銀行外国営業所を所属外国銀行として外国銀行代理業務を営もうとする（所属外国銀行
が外国銀行支店に係る外国銀行であり、代理又は媒介に係る本人の業務がその外国銀行外国営業所の業務である。）。 -/
@[provision "34_2/2", term "外国銀行支店に係る外国銀行の外国銀行外国営業所を所属外国銀行として" en "with the foreign bank's foreign business office of a foreign bank branch as the principal foreign bank"]
def «第三十四条の二_外国銀行外国営業所を所属外国銀行とする» (w : «第三十四条の二の事実»)
    («申請» : Ref «第三十四条の二の認可の申請») : Prop :=
  «第三十四条の二_外国銀行支店に係る外国銀行» w.«to第四十七条の外国銀行の事実»
      («第三十四条の二_所属外国銀行» w «申請») ∧
    «外国銀行外国営業所の業務» w.«to第十三条の二の事実» («第三十四条の二_所属外国銀行» w «申請»)
      (w.«第十三条の二_代理又は媒介に係る本人の業務» («第三十四条の二_外国銀行代理業務» w «申請»))

instance (w : «第三十四条の二の事実») (a : Ref «第三十四条の二の認可の申請») :
    Decidable («第三十四条の二_外国銀行外国営業所を所属外国銀行とする» w a) := by
  unfold «第三十四条の二_外国銀行外国営業所を所属外国銀行とする»; infer_instance

/-! ## 第一項 -/

/-- 第一項第七号: 当該銀行と所属外国銀行との間の当該申請に係る外国銀行代理業務の委託契約の内容を記載した書面。 -/
@[provision "34_2/1/7", term "当該銀行と所属外国銀行との間の当該申請に係る外国銀行代理業務の委託契約の内容を記載した書面" en "document stating the content of the entrustment contract between the bank and the principal foreign bank for the foreign bank agency services applied for"]
def «第三十四条の二第一項第七号の書面» : «第三十四条の二_添付書面» := .«外国銀行代理業務の委託契約の内容»

/-- 第一項括弧書: 申請者が、銀行の子会社である外国銀行及び第十三条の二第一項第一号イからニまでに掲げる外国銀行
以外の外国銀行を所属外国銀行として外国銀行代理業務を営もうとするものである。 -/
@[provision "34_2/1", term "申請者が銀行の子会社である外国銀行及び第十三条の二第一項第一号イからニまでに掲げる外国銀行以外の外国銀行を所属外国銀行として外国銀行代理業務を営もうとするもの" en "the applicant intends to conduct foreign bank agency services with a foreign bank other than a foreign bank that is a subsidiary of a bank and the foreign banks listed in Article 13-2(1)(i)(a) to (d) as the principal foreign bank"]
def «第三十四条の二第一項_子会社等以外の外国銀行を所属外国銀行とする» (w : «第三十四条の二の事実»)
    («申請» : Ref «第三十四条の二の認可の申請») : Prop :=
  ¬ «第一項第一号の代理又は媒介» w.«to第十三条の二の事実» («第三十四条の二_外国銀行代理業務» w «申請»)

instance (w : «第三十四条の二の事実») (a : Ref «第三十四条の二の認可の申請») :
    Decidable («第三十四条の二第一項_子会社等以外の外国銀行を所属外国銀行とする» w a) := by
  unfold «第三十四条の二第一項_子会社等以外の外国銀行を所属外国銀行とする»; infer_instance

/-- 第一項: 添付すべき書面（括弧書の場合は第四号及び第六号を除く。）。 -/
@[provision "34_2/1", term "次に掲げる書面（申請者が銀行の子会社である外国銀行及び第十三条の二第一項第一号イからニまでに掲げる外国銀行以外の外国銀行を所属外国銀行として外国銀行代理業務を営もうとするものである場合は、第四号及び第六号に掲げる書面を除く。）" en "the following documents (excluding those in items (iv) and (vi) where the applicant intends to conduct foreign bank agency services with a foreign bank other than ... as the principal foreign bank)"]
def «第三十四条の二第一項_添付すべき書面» (w : «第三十四条の二の事実») («申請» : Ref «第三十四条の二の認可の申請») :
    List «第三十四条の二_添付書面» :=
  if «第三十四条の二第一項_子会社等以外の外国銀行を所属外国銀行とする» w «申請» then
    [.«理由書», .«所属外国銀行の主たる営業所の所在地», .«所属外国銀行の代表権を有する役員»,
      .«所属外国銀行の最終の貸借対照表等», «第三十四条の二第一項第七号の書面», .«外国銀行代理業務の内容及び方法»,
      .«審査をするため参考となるべき事項»]
  else
    [.«理由書», .«所属外国銀行の主たる営業所の所在地», .«所属外国銀行の代表権を有する役員»,
      .«所属外国銀行の主要株主等», .«所属外国銀行の最終の貸借対照表等», .«当該銀行と所属外国銀行との間の資本関係»,
      «第三十四条の二第一項第七号の書面», .«外国銀行代理業務の内容及び方法», .«審査をするため参考となるべき事項»]

/-- 第一項: 銀行（外国銀行支店に係る外国銀行の外国銀行外国営業所を所属外国銀行として外国銀行代理業務を営もうと
する銀行を除く。）は、法第五十二条の二第一項の規定による認可を受けようとするときは、認可申請書に各号の書面を
添付して金融庁長官に提出しなければならない（認可を受けようとするときであるから、外国銀行代理業務を営もうとする日に
先立つて。申請者が金融庁長官に対して負う。）。 -/
@[provision "34_2/1", term "銀行（外国銀行支店に係る外国銀行の外国銀行外国営業所を所属外国銀行（法第五十二条の二第一項に規定する所属外国銀行をいう。以下同じ。）として外国銀行代理業務（同項に規定する外国銀行代理業務をいう。以下同じ。）を営もうとする銀行を除く。）は、同項の規定による認可を受けようとするときは、認可申請書に次に掲げる書面（申請者が銀行の子会社である外国銀行及び第十三条の二第一項第一号イからニまでに掲げる外国銀行以外の外国銀行を所属外国銀行として外国銀行代理業務を営もうとするものである場合は、第四号及び第六号に掲げる書面を除く。）を添付して金融庁長官に提出しなければならない" en "a bank (excluding a bank intending to conduct foreign bank agency services with the foreign business office of the foreign bank of a foreign bank branch as the principal foreign bank) intending to obtain the authorization under Article 52-2(1) of the Act must submit to the Commissioner of the Financial Services Agency a written application with the following documents attached"]
def «第三十四条の二第一項_認可申請書の提出義務» (w : «第三十四条の二の事実»)
    («申請» : Ref «第三十四条の二の認可の申請») : Option (Duty «民法».«人» «国家行政組織法».«行政機関») :=
  if «第三十四条の二_銀行が外国銀行代理業務を営もうとする» w «申請» ∧
      w.«第三十四条の二_申請に係る認可» «申請» = .«法第五十二条の二第一項の認可» ∧
      ¬ «第三十四条の二_外国銀行外国営業所を所属外国銀行とする» w «申請» then
    some { obligor := .person («第三十四条の二_申請者» w «申請»)
           owedTo := .organ «金融庁設置法».«金融庁長官»
           deadline := .inAdvanceOf
             (w.«外国銀行代理業務を営もうとする日» («第三十四条の二_外国銀行代理業務» w «申請»)) }
  else none

/-- 第一項: 提出義務を履行した（認可申請書を期限内に提出し、添付すべき書面のすべてを添付した。）。 -/
@[provision "34_2/1", term "認可申請書に次に掲げる書面（申請者が銀行の子会社である外国銀行及び第十三条の二第一項第一号イからニまでに掲げる外国銀行以外の外国銀行を所属外国銀行として外国銀行代理業務を営もうとするものである場合は、第四号及び第六号に掲げる書面を除く。）を添付して金融庁長官に提出" en "submit to the Commissioner of the Financial Services Agency a written application with the following documents attached (met)"]
def «第三十四条の二第一項_提出義務を履行した» (w : «第三十四条の二の事実») («申請» : Ref «第三十四条の二の認可の申請») :
    Prop :=
  ∀ d ∈ («第三十四条の二第一項_認可申請書の提出義務» w «申請»).toList,
    (∃ f ∈ (w.«第三十四条の二_認可申請書を提出した日» «申請»).toList, d.deadline.metBy f false = true) ∧
      ∀ s ∈ «第三十四条の二第一項_添付すべき書面» w «申請», s ∈ w.«第三十四条の二_添付した書面» «申請»

instance (w : «第三十四条の二の事実») (a : Ref «第三十四条の二の認可の申請») :
    Decidable («第三十四条の二第一項_提出義務を履行した» w a) := by
  unfold «第三十四条の二第一項_提出義務を履行した»; infer_instance

/-! ## 第二項 -/

/-- 第二項第一号: 理由書。 -/
@[provision "34_2/2/1", term "理由書" en "statement of reasons"]
def «第三十四条の二第二項第一号の書面» : «第三十四条の二_添付書面» := .«理由書»

/-- 第二項第二号: 当該銀行と所属外国銀行との間の資本関係を記載した書面。 -/
@[provision "34_2/2/2", term "当該銀行と所属外国銀行との間の資本関係を記載した書面" en "document stating the capital relationship between the bank and the principal foreign bank"]
def «第三十四条の二第二項第二号の書面» : «第三十四条の二_添付書面» := .«当該銀行と所属外国銀行との間の資本関係»

/-- 第二項第三号: 当該銀行と所属外国銀行との間の当該申請に係る外国銀行代理業務の委託契約の内容を記載した書面。 -/
@[provision "34_2/2/3", term "当該銀行と所属外国銀行との間の当該申請に係る外国銀行代理業務の委託契約の内容を記載した書面" en "document stating the content of the entrustment contract between the bank and the principal foreign bank for the foreign bank agency services applied for"]
def «第三十四条の二第二項第三号の書面» : «第三十四条の二_添付書面» := .«外国銀行代理業務の委託契約の内容»

/-- 第二項第四号: 当該申請に係る外国銀行代理業務の内容及び方法を記載した書面。 -/
@[provision "34_2/2/4", term "当該申請に係る外国銀行代理業務の内容及び方法を記載した書面" en "document stating the content and method of the foreign bank agency services applied for"]
def «第三十四条の二第二項第四号の書面» : «第三十四条の二_添付書面» := .«外国銀行代理業務の内容及び方法»

/-- 第二項第五号: その他次項の規定による審査をするため参考となるべき事項を記載した書面。 -/
@[provision "34_2/2/5", term "その他次項の規定による審査をするため参考となるべき事項を記載した書面" en "document stating other matters of reference for the examination under the following paragraph"]
def «第三十四条の二第二項第五号の書面» : «第三十四条の二_添付書面» := .«審査をするため参考となるべき事項»

/-- 第二項括弧書前段: 申請者が外国銀行支店であつて、当該外国銀行支店に係る外国銀行の外国銀行外国営業所を所属外国
銀行として外国銀行代理業務を営もうとするものである。 -/
@[provision "34_2/2", term "申請者が外国銀行支店であつて当該外国銀行支店に係る外国銀行の外国銀行外国営業所を所属外国銀行として外国銀行代理業務を営もうとするもの" en "the applicant is a foreign bank branch intending to conduct foreign bank agency services with the foreign business office of the foreign bank of that branch as the principal foreign bank"]
def «第三十四条の二第二項_自らの外国銀行外国営業所を所属外国銀行とする» (w : «第三十四条の二の事実»)
    («申請» : Ref «第三十四条の二の認可の申請») : Prop :=
  «第三十四条の二_申請者が外国銀行支店である» w «申請» ∧
    «外国銀行支店に係る外国銀行の外国銀行外国営業所» w.«to第十三条の二の事実» («第三十四条の二_外国銀行代理業務» w «申請»)

instance (w : «第三十四条の二の事実») (a : Ref «第三十四条の二の認可の申請») :
    Decidable («第三十四条の二第二項_自らの外国銀行外国営業所を所属外国銀行とする» w a) := by
  unfold «第三十四条の二第二項_自らの外国銀行外国営業所を所属外国銀行とする»; infer_instance

/-- 第二項括弧書後段: 申請者が、外国銀行支店に係る外国銀行の外国銀行外国営業所及び第十三条の二第二項第一号イから
ハまでに掲げる外国銀行以外の外国銀行を所属外国銀行として外国銀行代理業務を営もうとするものである。 -/
@[provision "34_2/2", term "申請者が外国銀行支店に係る外国銀行の外国銀行外国営業所及び第十三条の二第二項第一号イからハまでに掲げる外国銀行以外の外国銀行を所属外国銀行として外国銀行代理業務を営もうとするもの" en "the applicant intends to conduct foreign bank agency services with a foreign bank other than the foreign business office of the foreign bank of a foreign bank branch and the foreign banks listed in Article 13-2(2)(i)(a) to (c) as the principal foreign bank"]
def «第三十四条の二第二項_関係のない外国銀行を所属外国銀行とする» (w : «第三十四条の二の事実»)
    («申請» : Ref «第三十四条の二の認可の申請») : Prop :=
  ¬ «第二項第一号の代理又は媒介» w.«to第十三条の二の事実» («第三十四条の二_外国銀行代理業務» w «申請»)

instance (w : «第三十四条の二の事実») (a : Ref «第三十四条の二の認可の申請») :
    Decidable («第三十四条の二第二項_関係のない外国銀行を所属外国銀行とする» w a) := by
  unfold «第三十四条の二第二項_関係のない外国銀行を所属外国銀行とする»; infer_instance

/-- 第二項: 添付すべき書面（括弧書前段の場合は第二号及び第三号を、後段の場合は第二号を除く。）。 -/
@[provision "34_2/2", term "次に掲げる書面（申請者が外国銀行支店であつて当該外国銀行支店に係る外国銀行の外国銀行外国営業所を所属外国銀行として外国銀行代理業務を営もうとするものである場合には、第二号及び第三号に掲げる書面を除き、申請者が外国銀行支店に係る外国銀行の外国銀行外国営業所及び第十三条の二第二項第一号イからハまでに掲げる外国銀行以外の外国銀行を所属外国銀行として外国銀行代理業務を営もうとするものである場合は、第二号に掲げる書面を除く。）" en "the following documents (excluding items (ii) and (iii), or item (ii), in the cases stated)"]
def «第三十四条の二第二項_添付すべき書面» (w : «第三十四条の二の事実») («申請» : Ref «第三十四条の二の認可の申請») :
    List «第三十四条の二_添付書面» :=
  if «第三十四条の二第二項_自らの外国銀行外国営業所を所属外国銀行とする» w «申請» then
    [«第三十四条の二第二項第一号の書面», «第三十四条の二第二項第四号の書面», «第三十四条の二第二項第五号の書面»]
  else if «第三十四条の二第二項_関係のない外国銀行を所属外国銀行とする» w «申請» then
    [«第三十四条の二第二項第一号の書面», «第三十四条の二第二項第三号の書面», «第三十四条の二第二項第四号の書面»,
      «第三十四条の二第二項第五号の書面»]
  else
    [«第三十四条の二第二項第一号の書面», «第三十四条の二第二項第二号の書面», «第三十四条の二第二項第三号の書面»,
      «第三十四条の二第二項第四号の書面», «第三十四条の二第二項第五号の書面»]

/-- 第二項: 外国銀行支店に係る外国銀行の外国銀行外国営業所を所属外国銀行として外国銀行代理業務を営もうとする
銀行は、法第五十二条の二第一項の規定による認可を受けようとするときは、認可申請書に各号の書面を添付して金融庁
長官に提出しなければならない（外国銀行代理業務を営もうとする日に先立つて。申請者が金融庁長官に対して負う。）。 -/
@[provision "34_2/2", term "外国銀行支店に係る外国銀行の外国銀行外国営業所を所属外国銀行として外国銀行代理業務を営もうとする銀行は、法第五十二条の二第一項の規定による認可を受けようとするときは、認可申請書に次に掲げる書面（申請者が外国銀行支店であつて当該外国銀行支店に係る外国銀行の外国銀行外国営業所を所属外国銀行として外国銀行代理業務を営もうとするものである場合には、第二号及び第三号に掲げる書面を除き、申請者が外国銀行支店に係る外国銀行の外国銀行外国営業所及び第十三条の二第二項第一号イからハまでに掲げる外国銀行以外の外国銀行を所属外国銀行として外国銀行代理業務を営もうとするものである場合は、第二号に掲げる書面を除く。）を添付して金融庁長官に提出しなければならない" en "a bank intending to conduct foreign bank agency services with the foreign business office of the foreign bank of a foreign bank branch as the principal foreign bank must, when intending to obtain the authorization under Article 52-2(1) of the Act, submit to the Commissioner of the Financial Services Agency a written application with the following documents attached"]
def «第三十四条の二第二項_認可申請書の提出義務» (w : «第三十四条の二の事実»)
    («申請» : Ref «第三十四条の二の認可の申請») : Option (Duty «民法».«人» «国家行政組織法».«行政機関») :=
  if «第三十四条の二_銀行が外国銀行代理業務を営もうとする» w «申請» ∧
      w.«第三十四条の二_申請に係る認可» «申請» = .«法第五十二条の二第一項の認可» ∧
      «第三十四条の二_外国銀行外国営業所を所属外国銀行とする» w «申請» then
    some { obligor := .person («第三十四条の二_申請者» w «申請»)
           owedTo := .organ «金融庁設置法».«金融庁長官»
           deadline := .inAdvanceOf
             (w.«外国銀行代理業務を営もうとする日» («第三十四条の二_外国銀行代理業務» w «申請»)) }
  else none

/-- 第二項: 提出義務を履行した。 -/
@[provision "34_2/2", term "認可申請書に次に掲げる書面（申請者が外国銀行支店であつて当該外国銀行支店に係る外国銀行の外国銀行外国営業所を所属外国銀行として外国銀行代理業務を営もうとするものである場合には、第二号及び第三号に掲げる書面を除き、申請者が外国銀行支店に係る外国銀行の外国銀行外国営業所及び第十三条の二第二項第一号イからハまでに掲げる外国銀行以外の外国銀行を所属外国銀行として外国銀行代理業務を営もうとするものである場合は、第二号に掲げる書面を除く。）を添付して金融庁長官に提出" en "submit to the Commissioner of the Financial Services Agency a written application with the following documents attached (met)"]
def «第三十四条の二第二項_提出義務を履行した» (w : «第三十四条の二の事実») («申請» : Ref «第三十四条の二の認可の申請») :
    Prop :=
  ∀ d ∈ («第三十四条の二第二項_認可申請書の提出義務» w «申請»).toList,
    (∃ f ∈ (w.«第三十四条の二_認可申請書を提出した日» «申請»).toList, d.deadline.metBy f false = true) ∧
      ∀ s ∈ «第三十四条の二第二項_添付すべき書面» w «申請», s ∈ w.«第三十四条の二_添付した書面» «申請»

instance (w : «第三十四条の二の事実») (a : Ref «第三十四条の二の認可の申請») :
    Decidable («第三十四条の二第二項_提出義務を履行した» w a) := by
  unfold «第三十四条の二第二項_提出義務を履行した»; infer_instance

/-! ## 第三項 -/

/-- 第三項第一号: 所属外国銀行が、銀行の業務を健全かつ効率的に遂行するに足りる財産的基礎を有していること。 -/
@[provision "34_2/3/1", term "所属外国銀行が、銀行の業務を健全かつ効率的に遂行するに足りる財産的基礎を有していること" en "that the principal foreign bank has a financial basis sufficient to carry out banking business soundly and efficiently"]
def «第三十四条の二第三項第一号の基準» (w : «第三十四条の二の事実») («申請» : Ref «第三十四条の二の認可の申請») :
    Prop :=
  w.«第三十四条の二_財産的基礎を有する» («第三十四条の二_所属外国銀行» w «申請») = true

instance (w : «第三十四条の二の事実») (a : Ref «第三十四条の二の認可の申請») :
    Decidable («第三十四条の二第三項第一号の基準» w a) := by
  unfold «第三十四条の二第三項第一号の基準»; infer_instance

/-- 第三項第二号: 所属外国銀行が、その人的構成等に照らして、銀行の業務を的確、公正かつ効率的に遂行することができる
知識及び経験を有し、かつ、十分な社会的信用を有する者であること。 -/
@[provision "34_2/3/2", term "所属外国銀行が、その人的構成等に照らして、銀行の業務を的確、公正かつ効率的に遂行することができる知識及び経験を有し、かつ、十分な社会的信用を有する者であること" en "that the principal foreign bank, in light of its personnel composition, etc., has the knowledge and experience to carry out banking business properly, fairly and efficiently and has sufficient social credibility"]
def «第三十四条の二第三項第二号の基準» (w : «第三十四条の二の事実») («申請» : Ref «第三十四条の二の認可の申請») :
    Prop :=
  w.«第三十四条の二_知識及び経験並びに社会的信用を有する» («第三十四条の二_所属外国銀行» w «申請») = true

instance (w : «第三十四条の二の事実») (a : Ref «第三十四条の二の認可の申請») :
    Decidable («第三十四条の二第三項第二号の基準» w a) := by
  unfold «第三十四条の二第三項第二号の基準»; infer_instance

/-- 第三項第三号イ: 所属外国銀行の発行済株式等の百分の五十を超える数又は額の株式又は持分を保有している者
（令第一条の二第一号に掲げる者）。 -/
@[provision "34_2/3/3/1", term "所属外国銀行の発行済株式等の百分の五十を超える数又は額の株式又は持分を保有している者" en "a person holding shares or equity exceeding 50% of the issued shares, etc. of the principal foreign bank"]
def «第三十四条の二第三項第三号イに掲げる者» (w : «第三十四条の二の事実») («所属外国銀行» «者» : Ref «民法».«人») :
    Prop :=
  «銀行法施行令».«第一条の二第一号に掲げる者» w.«to特殊関係者の判定の事実» «所属外国銀行» «者»

instance (w : «第三十四条の二の事実») (f y : Ref «民法».«人») :
    Decidable («第三十四条の二第三項第三号イに掲げる者» w f y) := by
  unfold «第三十四条の二第三項第三号イに掲げる者»; infer_instance

/-- 第三項第三号ロ: イに掲げる者の発行済株式等の百分の五十を超える数又は額の株式又は持分を保有している者
（令第一条の二第二号に掲げる者）。 -/
@[provision "34_2/3/3/2", term "イに掲げる者の発行済株式等の百分の五十を超える数又は額の株式又は持分を保有している者" en "a person holding shares or equity exceeding 50% of the issued shares, etc. of a person listed in (a)"]
def «第三十四条の二第三項第三号ロに掲げる者» (w : «第三十四条の二の事実») («所属外国銀行» «者» : Ref «民法».«人») :
    Prop :=
  «銀行法施行令».«第一条の二第二号に掲げる者» w.«to特殊関係者の判定の事実» «所属外国銀行» «者»

instance (w : «第三十四条の二の事実») (f y : Ref «民法».«人») :
    Decidable («第三十四条の二第三項第三号ロに掲げる者» w f y) := by
  unfold «第三十四条の二第三項第三号ロに掲げる者»; infer_instance

/-- 第三項第三号ハ: 主たる営業所の所在地を同一の国とする二以上の者により合計して所属外国銀行の発行済株式等の百分の
五十を超える株式又は持分が保有されている場合における当該二以上の者のいずれか（所属外国銀行の株式の全部又は一部を
保有している者に限る。令第一条の二第六号に掲げる者。同号はその者が保有していることを求める。）。 -/
@[provision "34_2/3/3/3", term "主たる営業所の所在地を同一の国とする二以上の者により合計して所属外国銀行の発行済株式等の百分の五十を超える数又は額の株式又は持分が保有されている場合における当該二以上の者のいずれかに該当する者" en "any of two or more persons with principal business offices in the same country who together hold shares or equity exceeding 50% of the issued shares, etc. of the principal foreign bank"]
def «第三十四条の二第三項第三号ハに掲げる者» (w : «第三十四条の二の事実») («所属外国銀行» «者» : Ref «民法».«人») :
    Prop :=
  «銀行法施行令».«第一条の二第六号に掲げる者» w.«to特殊関係者の判定の事実» «所属外国銀行» «者»

instance (w : «第三十四条の二の事実») (f y : Ref «民法».«人») :
    Decidable («第三十四条の二第三項第三号ハに掲げる者» w f y) := by
  unfold «第三十四条の二第三項第三号ハに掲げる者»; infer_instance

/-- 第三項第三号ニ: 第三条第二号に規定する国に主たる営業所を設けている二以上の者（いずれも所属外国銀行の発行済株式
等の百分の五を超える株式又は持分を保有しているものに限る。）により合計して百分の五十を超える株式又は持分が保有
されている場合における当該二以上の者のいずれか（第三条第二号に掲げる者）。 -/
@[provision "34_2/3/3/4", term "第三条第二号に規定する国に主たる営業所を設けている二以上の者（そのいずれの者も所属外国銀行の発行済株式等の百分の五を超える数又は額の株式又は持分を保有しているものに限る。）により合計して所属外国銀行の発行済株式等の百分の五十を超える数又は額の株式又は持分が保有されている場合における当該二以上の者のいずれかに該当する者" en "any of two or more persons with principal business offices in a country prescribed in Article 3(ii) (each holding more than 5% of the issued shares, etc. of the principal foreign bank) who together hold shares or equity exceeding 50% of the issued shares, etc. of the principal foreign bank"]
def «第三十四条の二第三項第三号ニに掲げる者» (w : «第三十四条の二の事実») («所属外国銀行» «者» : Ref «民法».«人») :
    Prop :=
  «第三条第二号に掲げる者» w.«to第三条の外国銀行に係る特殊関係者の事実» «所属外国銀行» «者»

instance (w : «第三十四条の二の事実») (f y : Ref «民法».«人») :
    Decidable («第三十四条の二第三項第三号ニに掲げる者» w f y) := by
  unfold «第三十四条の二第三項第三号ニに掲げる者»; infer_instance

/-- 第三項第三号: 所属外国銀行と次に掲げる特殊の関係のある者（イからニまで）。 -/
@[provision "34_2/3/3", term "当該所属外国銀行と次に掲げる特殊の関係のある者（ハに掲げる者については所属外国銀行の株式の全部又は一部を保有している者に限る。）" en "persons having the following special relationship with the principal foreign bank (for persons in (c), limited to those holding all or part of its shares)"]
def «第三十四条の二第三項第三号_特殊の関係のある者» (w : «第三十四条の二の事実») («所属外国銀行» «者» : Ref «民法».«人») :
    Prop :=
  «第三十四条の二第三項第三号イに掲げる者» w «所属外国銀行» «者» ∨
    «第三十四条の二第三項第三号ロに掲げる者» w «所属外国銀行» «者» ∨
    «第三十四条の二第三項第三号ハに掲げる者» w «所属外国銀行» «者» ∨
    «第三十四条の二第三項第三号ニに掲げる者» w «所属外国銀行» «者»

instance (w : «第三十四条の二の事実») (f y : Ref «民法».«人») :
    Decidable («第三十四条の二第三項第三号_特殊の関係のある者» w f y) := by
  unfold «第三十四条の二第三項第三号_特殊の関係のある者»; infer_instance

/-- 第三項第三号: 国 c において、銀行に対し、法による取扱いと実質的に同等な取扱いが行われていると認められる
（判断を要する。）。 -/
@[provision "34_2/3/3", term "銀行に対し、法による取扱いと実質的に同等な取扱いが行われていると認められる" en "banks are deemed to receive treatment substantially equivalent to that under the Act" status "open"]
def «第三十四条の二第三項第三号_実質的に同等な取扱いが行われていると認められる» (w : «第三十四条の二の事実»)
    (c : Ref «銀行法施行令».«国») : Prop :=
  w.«第三十四条の二_実質的に同等な取扱いが行われていると認められる» c = true

instance (w : «第三十四条の二の事実») (c : Ref «銀行法施行令».«国») :
    Decidable («第三十四条の二第三項第三号_実質的に同等な取扱いが行われていると認められる» w c) := by
  unfold «第三十四条の二第三項第三号_実質的に同等な取扱いが行われていると認められる»; infer_instance

/-- 第三項第三号ただし書: 当該審査が、我が国が締結した条約その他の国際約束の誠実な履行を妨げることとなる
（判断を要する。）。 -/
@[provision "34_2/3/3", term "当該審査が、我が国が締結した条約その他の国際約束の誠実な履行を妨げることとなる" en "the examination would impede the faithful performance of treaties or other international commitments concluded by Japan" status "open"]
def «第三十四条の二第三項第三号_国際約束の誠実な履行を妨げる» (w : «第三十四条の二の事実»)
    («申請» : Ref «第三十四条の二の認可の申請») : Prop :=
  w.«第三十四条の二_審査が国際約束の誠実な履行を妨げることとなる» «申請» = true

instance (w : «第三十四条の二の事実») (a : Ref «第三十四条の二の認可の申請») :
    Decidable («第三十四条の二第三項第三号_国際約束の誠実な履行を妨げる» w a) := by
  unfold «第三十四条の二第三項第三号_国際約束の誠実な履行を妨げる»; infer_instance

/-- 第三項第三号: 所属外国銀行及び当該所属外国銀行と特殊の関係のある者（この状況の人から探す。）の主たる営業所が
所在する国において、銀行に対し、法による取扱いと実質的に同等な取扱いが行われていると認められること。ただし、
当該審査が国際約束の誠実な履行を妨げることとなる場合は、この限りでない。 -/
@[provision "34_2/3/3", term "所属外国銀行及び当該所属外国銀行と次に掲げる特殊の関係のある者（ハに掲げる者については所属外国銀行の株式の全部又は一部を保有している者に限る。）の主たる営業所が所在する国において、銀行に対し、法による取扱いと実質的に同等な取扱いが行われていると認められること。ただし、当該審査が、我が国が締結した条約その他の国際約束の誠実な履行を妨げることとなる場合は、この限りでない" en "that in the countries where the principal business offices of the principal foreign bank and the persons having the following special relationship with it are located, banks are deemed to receive treatment substantially equivalent to that under the Act; this does not apply where the examination would impede the faithful performance of treaties or other international commitments concluded by Japan"]
def «第三十四条の二第三項第三号の基準» (w : «第三十四条の二の事実») («申請» : Ref «第三十四条の二の認可の申請») :
    Prop :=
  «第三十四条の二第三項第三号_国際約束の誠実な履行を妨げる» w «申請» ∨
    («第三十四条の二第三項第三号_実質的に同等な取扱いが行われていると認められる» w
        (w.«主たる営業所の所在地の国» («第三十四条の二_所属外国銀行» w «申請»)) ∧
      ∀ y ∈ w.«この状況の人»,
        «第三十四条の二第三項第三号_特殊の関係のある者» w («第三十四条の二_所属外国銀行» w «申請») y →
          «第三十四条の二第三項第三号_実質的に同等な取扱いが行われていると認められる» w
            (w.«主たる営業所の所在地の国» y))

instance (w : «第三十四条の二の事実») (a : Ref «第三十四条の二の認可の申請») :
    Decidable («第三十四条の二第三項第三号の基準» w a) := by
  unfold «第三十四条の二第三項第三号の基準»; infer_instance

/-- 第三項括弧書: 認可の申請が、銀行の子会社である外国銀行及び第十三条の二第一項第一号イからニまでに掲げる外国銀行
以外の外国銀行並びに外国銀行支店に係る外国銀行の外国銀行外国営業所及び同条第二項第一号イからハまでに掲げる外国
銀行以外の外国銀行を所属外国銀行として外国銀行代理業務を営もうとするものである（第三号の基準を除く。第一項の申請に
ついては同項括弧書、第二項の申請については同項括弧書後段の区分による。）。 -/
@[provision "34_2/3", term "認可の申請が銀行の子会社である外国銀行及び第十三条の二第一項第一号イからニまでに掲げる外国銀行以外の外国銀行並びに外国銀行支店に係る外国銀行の外国銀行外国営業所及び第十三条の二第二項第一号イからハまでに掲げる外国銀行以外の外国銀行を所属外国銀行として外国銀行代理業務を営もうとするもの" en "the application is for conducting foreign bank agency services with a foreign bank other than those listed as the principal foreign bank"]
def «第三十四条の二第三項_第三号の基準を除く場合» (w : «第三十四条の二の事実») («申請» : Ref «第三十四条の二の認可の申請») :
    Prop :=
  («第三十四条の二第一項_認可申請書の提出義務» w «申請»).isSome ∧
      «第三十四条の二第一項_子会社等以外の外国銀行を所属外国銀行とする» w «申請» ∨
    («第三十四条の二第二項_認可申請書の提出義務» w «申請»).isSome ∧
      «第三十四条の二第二項_関係のない外国銀行を所属外国銀行とする» w «申請»

instance (w : «第三十四条の二の事実») (a : Ref «第三十四条の二の認可の申請») :
    Decidable («第三十四条の二第三項_第三号の基準を除く場合» w a) := by
  unfold «第三十四条の二第三項_第三号の基準を除く場合»; infer_instance

/-- 第三項: 次に掲げる基準（括弧書の場合は第三号を除く。）に適合する。 -/
@[provision "34_2/3", term "次に掲げる基準（認可の申請が銀行の子会社である外国銀行及び第十三条の二第一項第一号イからニまでに掲げる外国銀行以外の外国銀行並びに外国銀行支店に係る外国銀行の外国銀行外国営業所及び第十三条の二第二項第一号イからハまでに掲げる外国銀行以外の外国銀行を所属外国銀行として外国銀行代理業務を営もうとするものである場合は、第三号に掲げる基準を除く。）に適合する" en "meets the following standards (excluding item (iii) in the case stated)"]
def «第三十四条の二第三項の基準に適合する» (w : «第三十四条の二の事実») («申請» : Ref «第三十四条の二の認可の申請») :
    Prop :=
  «第三十四条の二第三項第一号の基準» w «申請» ∧ «第三十四条の二第三項第二号の基準» w «申請» ∧
    («第三十四条の二第三項_第三号の基準を除く場合» w «申請» ∨ «第三十四条の二第三項第三号の基準» w «申請»)

instance (w : «第三十四条の二の事実») (a : Ref «第三十四条の二の認可の申請») :
    Decidable («第三十四条の二第三項の基準に適合する» w a) := by
  unfold «第三十四条の二第三項の基準に適合する»; infer_instance

/-- 第三項: 金融庁長官は、前二項の規定による認可の申請があつたときは、基準に適合するかどうかを審査するものと
する。 -/
@[provision "34_2/3", term "金融庁長官は、前二項の規定による認可の申請があつたときは、次に掲げる基準（認可の申請が銀行の子会社である外国銀行及び第十三条の二第一項第一号イからニまでに掲げる外国銀行以外の外国銀行並びに外国銀行支店に係る外国銀行の外国銀行外国営業所及び第十三条の二第二項第一号イからハまでに掲げる外国銀行以外の外国銀行を所属外国銀行として外国銀行代理業務を営もうとするものである場合は、第三号に掲げる基準を除く。）に適合するかどうかを審査するものとする" en "when an application for authorization under the preceding two paragraphs has been filed, the Commissioner of the Financial Services Agency shall examine whether it meets the following standards (excluding item (iii) in the case stated)"]
def «第三十四条の二第三項_審査義務» (w : «第三十四条の二の事実») («申請» : Ref «第三十四条の二の認可の申請») :
    Option (Duty «民法».«人» «国家行政組織法».«行政機関») :=
  if ((«第三十四条の二第一項_認可申請書の提出義務» w «申請»).isSome ∨
        («第三十四条の二第二項_認可申請書の提出義務» w «申請»).isSome) ∧
      (w.«第三十四条の二_認可申請書を提出した日» «申請»).isSome then
    some { obligor := .organ «金融庁設置法».«金融庁長官»
           owedTo := .person («第三十四条の二_申請者» w «申請»)
           deadline := .continuing }
  else none

/-- 第三項・第六項: 審査義務 d を履行した（金融庁長官がその申請について審査した。）。 -/
@[provision "34_2/6", term "次に掲げる基準に適合するかどうかを審査する" en "examine whether the following standards are met (met)"]
def «第三十四条の二_審査義務を履行した» (w : «第三十四条の二の事実») («申請» : Ref «第三十四条の二の認可の申請»)
    (d : Option (Duty «民法».«人» «国家行政組織法».«行政機関»)) : Prop :=
  ∀ _e ∈ d.toList, w.«第三十四条の二_基準に適合するかどうかを審査した» «申請» = true

instance (w : «第三十四条の二の事実») (a : Ref «第三十四条の二の認可の申請»)
    (d : Option (Duty «民法».«人» «国家行政組織法».«行政機関»)) :
    Decidable («第三十四条の二_審査義務を履行した» w a d) := by
  unfold «第三十四条の二_審査義務を履行した»; infer_instance

/-! ## 第四項 外国銀行グループに属する内閣府令で定める者 -/

/-- 第四項第一号: 銀行（外国銀行支店を除く。）。 -/
@[provision "34_2/4/1", term "銀行（外国銀行支店を除く。以下この号において同じ。）" en "bank (excluding a foreign bank branch; the same applies in this item)"]
def «第三十四条の二第四項第一号_銀行» (w : «第三十四条の二の事実») («銀行» : Ref «民法».«人») : Prop :=
  «銀行法».«銀行» w.«to銀行の事実» «銀行» ∧ ¬ «外国銀行支店» w.«to第四十七条の外国銀行の事実» «銀行»

instance (w : «第三十四条の二の事実») (b : Ref «民法».«人») : Decidable («第三十四条の二第四項第一号_銀行» w b) := by
  unfold «第三十四条の二第四項第一号_銀行»; infer_instance

/-- 第四項第一号イ: 銀行の子法人等である外国銀行。 -/
@[provision "34_2/4/1/1", term "銀行の子法人等である外国銀行" en "foreign bank that is a subsidiary corporation, etc. of the bank"]
def «第三十四条の二第四項第一号イ» (w : «第三十四条の二の事実») («銀行» «外国銀行» : Ref «民法».«人») : Prop :=
  «銀行法施行令».«外国銀行» w.«to特殊関係者の判定の事実» «外国銀行» ∧
    «銀行法施行令».«子法人等» w.«to法人等の支配の事実» «銀行» «外国銀行»

instance (w : «第三十四条の二の事実») (b y : Ref «民法».«人») : Decidable («第三十四条の二第四項第一号イ» w b y) := by
  unfold «第三十四条の二第四項第一号イ»; infer_instance

/-- 第四項第一号ロ: 銀行を子法人等とする外国銀行。 -/
@[provision "34_2/4/1/2", term "銀行を子法人等とする外国銀行" en "foreign bank having the bank as its subsidiary corporation, etc."]
def «第三十四条の二第四項第一号ロ» (w : «第三十四条の二の事実») («銀行» «外国銀行» : Ref «民法».«人») : Prop :=
  «銀行法施行令».«外国銀行» w.«to特殊関係者の判定の事実» «外国銀行» ∧
    «銀行法施行令».«子法人等» w.«to法人等の支配の事実» «外国銀行» «銀行»

instance (w : «第三十四条の二の事実») (b y : Ref «民法».«人») : Decidable («第三十四条の二第四項第一号ロ» w b y) := by
  unfold «第三十四条の二第四項第一号ロ»; infer_instance

/-- 第四項第一号ハ: 銀行を子会社とする銀行持株会社（この状況の人から探す。）の子法人等である外国銀行（イ及びロに
掲げる外国銀行を除く。）。 -/
@[provision "34_2/4/1/3", term "銀行を子会社とする銀行持株会社の子法人等である外国銀行（イ及びロに掲げる外国銀行を除く。）" en "foreign bank that is a subsidiary corporation, etc. of a bank holding company having the bank as its subsidiary (excluding those in (a) and (b))"]
def «第三十四条の二第四項第一号ハ» (w : «第三十四条の二の事実») («銀行» «外国銀行» : Ref «民法».«人») : Prop :=
  «銀行法施行令».«外国銀行» w.«to特殊関係者の判定の事実» «外国銀行» ∧
    (∃ h ∈ w.«この状況の人»,
      «銀行持株会社» w.«to持株会社の事実» h ∧ «子会社» w.«to子会社の事実» h «銀行» ∧
      «銀行法施行令».«子法人等» w.«to法人等の支配の事実» h «外国銀行») ∧
    ¬ «第三十四条の二第四項第一号イ» w «銀行» «外国銀行» ∧ ¬ «第三十四条の二第四項第一号ロ» w «銀行» «外国銀行»

instance (w : «第三十四条の二の事実») (b y : Ref «民法».«人») : Decidable («第三十四条の二第四項第一号ハ» w b y) := by
  unfold «第三十四条の二第四項第一号ハ»; infer_instance

/-- 第四項第一号ニ: 銀行を子会社とする親法人等（この状況の人から探す。）の子法人等である外国銀行（イからハまでに
掲げる外国銀行を除く。）。 -/
@[provision "34_2/4/1/4", term "銀行を子会社とする親法人等の子法人等である外国銀行（イからハまでに掲げる外国銀行を除く。）" en "foreign bank that is a subsidiary corporation, etc. of a parent corporation, etc. having the bank as its subsidiary (excluding those in (a) to (c))"]
def «第三十四条の二第四項第一号ニ» (w : «第三十四条の二の事実») («銀行» «外国銀行» : Ref «民法».«人») : Prop :=
  «銀行法施行令».«外国銀行» w.«to特殊関係者の判定の事実» «外国銀行» ∧
    (∃ h ∈ w.«この状況の人»,
      «銀行法施行令».«親法人等» w.«to法人等の支配の事実» h «銀行» ∧ «子会社» w.«to子会社の事実» h «銀行» ∧
      «銀行法施行令».«子法人等» w.«to法人等の支配の事実» h «外国銀行») ∧
    ¬ «第三十四条の二第四項第一号イ» w «銀行» «外国銀行» ∧ ¬ «第三十四条の二第四項第一号ロ» w «銀行» «外国銀行» ∧
    ¬ «第三十四条の二第四項第一号ハ» w «銀行» «外国銀行»

instance (w : «第三十四条の二の事実») (b y : Ref «民法».«人») : Decidable («第三十四条の二第四項第一号ニ» w b y) := by
  unfold «第三十四条の二第四項第一号ニ»; infer_instance

/-- 第四項第一号: 銀行（外国銀行支店を除く。）にあつては、次に掲げる外国銀行（イからニまで）。 -/
@[provision "34_2/4/1", term "次に掲げる外国銀行" en "the following foreign banks"]
def «第三十四条の二第四項第一号に定める者» (w : «第三十四条の二の事実») («銀行» «外国銀行» : Ref «民法».«人») :
    Prop :=
  «第三十四条の二第四項第一号_銀行» w «銀行» ∧
    («第三十四条の二第四項第一号イ» w «銀行» «外国銀行» ∨ «第三十四条の二第四項第一号ロ» w «銀行» «外国銀行» ∨
      «第三十四条の二第四項第一号ハ» w «銀行» «外国銀行» ∨ «第三十四条の二第四項第一号ニ» w «銀行» «外国銀行»)

instance (w : «第三十四条の二の事実») (b y : Ref «民法».«人») :
    Decidable («第三十四条の二第四項第一号に定める者» w b y) := by
  unfold «第三十四条の二第四項第一号に定める者»; infer_instance

/-- 第四項第二号: 外国銀行支店に係る外国銀行（その外国銀行支店を一の銀行とみなされる者とする外国銀行。この状況の人から
探す。法第四十七条第二項）。 -/
@[provision "34_2/4/2", term "外国銀行支店に係る外国銀行" en "foreign bank of the foreign bank branch"]
def «第三十四条の二第四項第二号_外国銀行支店に係る外国銀行» (w : «第三十四条の二の事実»)
    («外国銀行支店» : Ref «民法».«人») : List (Ref «民法».«人») :=
  «外国銀行支店に係る外国銀行» w.«to第四十七条の外国銀行の事実» «外国銀行支店»

/-- 第四項第二号イ: 外国銀行支店に係る外国銀行の外国銀行外国営業所（法第四十七条第三項により一の外国銀行とみなされる。
その外国銀行自身）。 -/
@[provision "34_2/4/2/1", term "外国銀行支店に係る外国銀行の外国銀行外国営業所" en "foreign business office of the foreign bank of the foreign bank branch"]
def «第三十四条の二第四項第二号イ» (w : «第三十四条の二の事実») («外国銀行支店» «外国銀行» : Ref «民法».«人») :
    Prop :=
  «外国銀行» ∈ «第三十四条の二第四項第二号_外国銀行支店に係る外国銀行» w «外国銀行支店»

instance (w : «第三十四条の二の事実») (b y : Ref «民法».«人») : Decidable («第三十四条の二第四項第二号イ» w b y) := by
  unfold «第三十四条の二第四項第二号イ»; infer_instance

/-- 第四項第二号ロ: 外国銀行支店に係る外国銀行の子法人等である外国銀行。 -/
@[provision "34_2/4/2/2", term "外国銀行支店に係る外国銀行の子法人等である外国銀行" en "foreign bank that is a subsidiary corporation, etc. of the foreign bank of the foreign bank branch"]
def «第三十四条の二第四項第二号ロ» (w : «第三十四条の二の事実») («外国銀行支店» «外国銀行» : Ref «民法».«人») :
    Prop :=
  «銀行法施行令».«外国銀行» w.«to特殊関係者の判定の事実» «外国銀行» ∧
    ∃ g ∈ «第三十四条の二第四項第二号_外国銀行支店に係る外国銀行» w «外国銀行支店»,
      «銀行法施行令».«子法人等» w.«to法人等の支配の事実» g «外国銀行»

instance (w : «第三十四条の二の事実») (b y : Ref «民法».«人») : Decidable («第三十四条の二第四項第二号ロ» w b y) := by
  unfold «第三十四条の二第四項第二号ロ»; infer_instance

/-- 第四項第二号ハ: 外国銀行支店に係る外国銀行を子法人等とする外国銀行。 -/
@[provision "34_2/4/2/3", term "外国銀行支店に係る外国銀行を子法人等とする外国銀行" en "foreign bank having the foreign bank of the foreign bank branch as its subsidiary corporation, etc."]
def «第三十四条の二第四項第二号ハ» (w : «第三十四条の二の事実») («外国銀行支店» «外国銀行» : Ref «民法».«人») :
    Prop :=
  «銀行法施行令».«外国銀行» w.«to特殊関係者の判定の事実» «外国銀行» ∧
    ∃ g ∈ «第三十四条の二第四項第二号_外国銀行支店に係る外国銀行» w «外国銀行支店»,
      «銀行法施行令».«子法人等» w.«to法人等の支配の事実» «外国銀行» g

instance (w : «第三十四条の二の事実») (b y : Ref «民法».«人») : Decidable («第三十四条の二第四項第二号ハ» w b y) := by
  unfold «第三十四条の二第四項第二号ハ»; infer_instance

/-- 第四項第二号ニ: 外国銀行支店に係る外国銀行を子会社とする親法人等（この状況の人から探す。）の子法人等である外国銀行
（イからハまでに掲げる外国銀行を除く。）。 -/
@[provision "34_2/4/2/4", term "外国銀行支店に係る外国銀行を子会社とする親法人等の子法人等である外国銀行（イからハまでに掲げる外国銀行を除く。）" en "foreign bank that is a subsidiary corporation, etc. of a parent corporation, etc. having the foreign bank of the foreign bank branch as its subsidiary (excluding those in (a) to (c))"]
def «第三十四条の二第四項第二号ニ» (w : «第三十四条の二の事実») («外国銀行支店» «外国銀行» : Ref «民法».«人») :
    Prop :=
  «銀行法施行令».«外国銀行» w.«to特殊関係者の判定の事実» «外国銀行» ∧
    (∃ g ∈ «第三十四条の二第四項第二号_外国銀行支店に係る外国銀行» w «外国銀行支店», ∃ h ∈ w.«この状況の人»,
      «銀行法施行令».«親法人等» w.«to法人等の支配の事実» h g ∧ «子会社» w.«to子会社の事実» h g ∧
      «銀行法施行令».«子法人等» w.«to法人等の支配の事実» h «外国銀行») ∧
    ¬ «第三十四条の二第四項第二号イ» w «外国銀行支店» «外国銀行» ∧
    ¬ «第三十四条の二第四項第二号ロ» w «外国銀行支店» «外国銀行» ∧
    ¬ «第三十四条の二第四項第二号ハ» w «外国銀行支店» «外国銀行»

instance (w : «第三十四条の二の事実») (b y : Ref «民法».«人») : Decidable («第三十四条の二第四項第二号ニ» w b y) := by
  unfold «第三十四条の二第四項第二号ニ»; infer_instance

/-- 第四項第二号: 外国銀行支店にあつては、次に掲げる外国銀行（イからニまで）。 -/
@[provision "34_2/4/2", term "外国銀行支店" "次に掲げる外国銀行" en "foreign bank branch: the following foreign banks"]
def «第三十四条の二第四項第二号に定める者» (w : «第三十四条の二の事実») («外国銀行支店» «外国銀行» : Ref «民法».«人») :
    Prop :=
  «銀行法施行規則».«外国銀行支店» w.«to第四十七条の外国銀行の事実» «外国銀行支店» ∧
    («第三十四条の二第四項第二号イ» w «外国銀行支店» «外国銀行» ∨
      «第三十四条の二第四項第二号ロ» w «外国銀行支店» «外国銀行» ∨
      «第三十四条の二第四項第二号ハ» w «外国銀行支店» «外国銀行» ∨
      «第三十四条の二第四項第二号ニ» w «外国銀行支店» «外国銀行»)

instance (w : «第三十四条の二の事実») (b y : Ref «民法».«人») :
    Decidable («第三十四条の二第四項第二号に定める者» w b y) := by
  unfold «第三十四条の二第四項第二号に定める者»; infer_instance

/-- 第四項: 法第五十二条の二第二項に規定する内閣府令で定める者は、次の各号に掲げる者（申請者である銀行又は外国銀行
支店）の区分に応じ当該各号に定める者とする。 -/
@[provision "34_2/4", term "法第五十二条の二第二項に規定する内閣府令で定める者は、次の各号に掲げる者の区分に応じ当該各号に定める者とする" en "the persons specified by Cabinet Office Order prescribed in Article 52-2(2) of the Act are, according to the categories of persons listed in the following items, the persons specified in those items",
    defines «銀行法».«第五十二条の二の外国銀行グループに属する内閣府令で定める者»]
def «第三十四条の二第四項_内閣府令で定める者» (w : «第三十四条の二の事実») («銀行» «者» : Ref «民法».«人») : Prop :=
  «第三十四条の二第四項第一号に定める者» w «銀行» «者» ∨ «第三十四条の二第四項第二号に定める者» w «銀行» «者»

instance (w : «第三十四条の二の事実») (b y : Ref «民法».«人») :
    Decidable («第三十四条の二第四項_内閣府令で定める者» w b y) := by
  unfold «第三十四条の二第四項_内閣府令で定める者»; infer_instance

/-! ## 第五項 -/

/-- 第五項第一号: 理由書。 -/
@[provision "34_2/5/1", term "理由書" en "statement of reasons"]
def «第三十四条の二第五項第一号の書面» : «第三十四条の二_添付書面» := .«理由書»

/-- 第五項第三号: 所属外国銀行の主たる営業所の所在地を記載した書面。 -/
@[provision "34_2/5/3", term "所属外国銀行の主たる営業所の所在地を記載した書面" en "document stating the location of the principal business office of the principal foreign bank"]
def «第三十四条の二第五項第三号の書面» : «第三十四条の二_添付書面» := .«所属外国銀行の主たる営業所の所在地»

/-- 第五項第四号: 所属外国銀行の代表権を有する役員の氏名又は名称を記載した書面。 -/
@[provision "34_2/5/4", term "所属外国銀行の代表権を有する役員の氏名又は名称を記載した書面" en "document stating the names of the officers with representative authority of the principal foreign bank"]
def «第三十四条の二第五項第四号の書面» : «第三十四条の二_添付書面» := .«所属外国銀行の代表権を有する役員»

/-- 第五項第五号: 所属外国銀行（銀行の子会社である外国銀行及び外国銀行支店に係る外国銀行を除く。）の主要株主等に
関する書面。 -/
@[provision "34_2/5/5", term "所属外国銀行（銀行の子会社である外国銀行及び外国銀行支店に係る外国銀行を除く。）の主要株主等の氏名、住所又は居所、国籍及び職業（主要株主等が法人その他の団体である場合には、その名称、主たる営業所又は事務所の所在地及び営んでいる事業の内容）並びにその保有する株式の数又は出資の金額を記載した書面" en "document stating the name, address or residence, nationality and occupation of the major shareholders, etc. of the principal foreign bank (excluding a foreign bank that is a subsidiary of a bank and the foreign bank of a foreign bank branch) and the shares or capital they hold"]
def «第三十四条の二第五項第五号の書面» : «第三十四条の二_添付書面» := .«所属外国銀行の主要株主等»

/-- 第五項第五号括弧書: 所属外国銀行が銀行の子会社である外国銀行又は外国銀行支店に係る外国銀行である（第五号の書面を
要しない。）。 -/
@[provision "34_2/5/5", term "銀行の子会社である外国銀行及び外国銀行支店に係る外国銀行" en "a foreign bank that is a subsidiary of a bank and the foreign bank of a foreign bank branch"]
def «第三十四条の二第五項第五号_書面を要しない所属外国銀行» (w : «第三十四条の二の事実»)
    («申請» : Ref «第三十四条の二の認可の申請») : Prop :=
  «銀行の子会社である外国銀行» w.«to第十三条の二の事実» («第三十四条の二_外国銀行代理業務» w «申請») ∨
    «第三十四条の二_外国銀行支店に係る外国銀行» w.«to第四十七条の外国銀行の事実»
      («第三十四条の二_所属外国銀行» w «申請»)

instance (w : «第三十四条の二の事実») (a : Ref «第三十四条の二の認可の申請») :
    Decidable («第三十四条の二第五項第五号_書面を要しない所属外国銀行» w a) := by
  unfold «第三十四条の二第五項第五号_書面を要しない所属外国銀行»; infer_instance

/-- 第五項第十号: 当該銀行と所属外国銀行（申請者が外国銀行支店であつて当該外国銀行支店に係る外国銀行を所属外国銀行と
する場合のその外国銀行を除く。）との間の外国銀行代理業務の委託契約の内容を記載した書面。 -/
@[provision "34_2/5/10", term "当該銀行と所属外国銀行（外国銀行支店に係る外国銀行（申請者が外国銀行支店であつて当該外国銀行支店に係る外国銀行を所属外国銀行とするものに限る。）を除く。）との間の当該申請に係る外国銀行代理業務の委託契約の内容を記載した書面" en "document stating the content of the entrustment contract for the foreign bank agency services applied for between the bank and the principal foreign bank (excluding the foreign bank of a foreign bank branch where the applicant is that branch and has that foreign bank as the principal foreign bank)"]
def «第三十四条の二第五項第十号の書面» : «第三十四条の二_添付書面» := .«外国銀行代理業務の委託契約の内容»

/-- 第五項第十号括弧書: 申請者が外国銀行支店であつて、当該外国銀行支店に係る外国銀行を所属外国銀行とする（第十号の
書面を要しない。）。 -/
@[provision "34_2/5/10", term "申請者が外国銀行支店であつて当該外国銀行支店に係る外国銀行を所属外国銀行とするもの" en "the applicant is a foreign bank branch and has the foreign bank of that branch as the principal foreign bank"]
def «第三十四条の二第五項第十号_書面を要しない所属外国銀行» (w : «第三十四条の二の事実»)
    («申請» : Ref «第三十四条の二の認可の申請») : Prop :=
  «第三十四条の二_申請者が外国銀行支店である» w «申請» ∧
    «本人が外国銀行支店に係る外国銀行である» w.«to第十三条の二の事実» («第三十四条の二_外国銀行代理業務» w «申請»)

instance (w : «第三十四条の二の事実») (a : Ref «第三十四条の二の認可の申請») :
    Decidable («第三十四条の二第五項第十号_書面を要しない所属外国銀行» w a) := by
  unfold «第三十四条の二第五項第十号_書面を要しない所属外国銀行»; infer_instance

/-- 第五項第十一号: 当該申請に係る外国銀行代理業務の内容及び方法を記載した書面。 -/
@[provision "34_2/5/11", term "当該申請に係る外国銀行代理業務の内容及び方法を記載した書面" en "document stating the content and method of the foreign bank agency services applied for"]
def «第三十四条の二第五項第十一号の書面» : «第三十四条の二_添付書面» := .«外国銀行代理業務の内容及び方法»

/-- 第五項第十二号: その他次項の規定による審査をするため参考となるべき事項を記載した書面。 -/
@[provision "34_2/5/12", term "その他次項の規定による審査をするため参考となるべき事項を記載した書面" en "document stating other matters of reference for the examination under the following paragraph"]
def «第三十四条の二第五項第十二号の書面» : «第三十四条の二_添付書面» := .«審査をするため参考となるべき事項»

/-- 第五項: 添付すべき書面（第五号・第十号は括弧書の場合を除く。）。 -/
@[provision "34_2/5", term "次に掲げる書面" en "the following documents (to be attached)"]
def «第三十四条の二第五項_添付すべき書面» (w : «第三十四条の二の事実») («申請» : Ref «第三十四条の二の認可の申請») :
    List «第三十四条の二_添付書面» :=
  [«第三十四条の二第五項第一号の書面», .«所属外国銀行の商号», «第三十四条の二第五項第三号の書面»,
    «第三十四条の二第五項第四号の書面»] ++
  (if «第三十四条の二第五項第五号_書面を要しない所属外国銀行» w «申請» then []
    else [«第三十四条の二第五項第五号の書面»]) ++
  [.«外国銀行グループの連結した最終の貸借対照表等», .«当該銀行と所属外国銀行及び外国銀行グループとの間の資本関係», .«外国銀行グループに係る経営の基本方針»,
    .«外国銀行グループに係るリスク管理及び法令遵守に関する方針»] ++
  (if «第三十四条の二第五項第十号_書面を要しない所属外国銀行» w «申請» then []
    else [«第三十四条の二第五項第十号の書面»]) ++
  [«第三十四条の二第五項第十一号の書面», «第三十四条の二第五項第十二号の書面»]

/-- 第五項: 銀行は、法第五十二条の二第二項の規定により認可を受けようとするときは、認可申請書に各号の書面を添付して
金融庁長官に提出しなければならない（あらかじめ。申請者が金融庁長官に対して負う。）。 -/
@[provision "34_2/5", term "銀行は、法第五十二条の二第二項の規定により認可を受けようとするときは、認可申請書に次に掲げる書面を添付して金融庁長官に提出しなければならない" en "a bank intending to obtain authorization under Article 52-2(2) of the Act must submit to the Commissioner of the Financial Services Agency a written application with the following documents attached"]
def «第三十四条の二第五項_認可申請書の提出義務» (w : «第三十四条の二の事実»)
    («申請» : Ref «第三十四条の二の認可の申請») : Option (Duty «民法».«人» «国家行政組織法».«行政機関») :=
  if «第三十四条の二_銀行が外国銀行代理業務を営もうとする» w «申請» ∧
      («第三十四条の二_申請に係る外国銀行グループ» w «申請»).isSome then
    some { obligor := .person («第三十四条の二_申請者» w «申請»)
           owedTo := .organ «金融庁設置法».«金融庁長官»
           deadline := .inAdvanceOf
             (w.«外国銀行代理業務を営もうとする日» («第三十四条の二_外国銀行代理業務» w «申請»)) }
  else none

/-- 第五項: 提出義務を履行した。 -/
@[provision "34_2/5", term "認可申請書に次に掲げる書面を添付して金融庁長官に提出" en "submit to the Commissioner of the Financial Services Agency a written application with the following documents attached (met)"]
def «第三十四条の二第五項_提出義務を履行した» (w : «第三十四条の二の事実») («申請» : Ref «第三十四条の二の認可の申請») :
    Prop :=
  ∀ d ∈ («第三十四条の二第五項_認可申請書の提出義務» w «申請»).toList,
    (∃ f ∈ (w.«第三十四条の二_認可申請書を提出した日» «申請»).toList, d.deadline.metBy f false = true) ∧
      ∀ s ∈ «第三十四条の二第五項_添付すべき書面» w «申請», s ∈ w.«第三十四条の二_添付した書面» «申請»

instance (w : «第三十四条の二の事実») (a : Ref «第三十四条の二の認可の申請») :
    Decidable («第三十四条の二第五項_提出義務を履行した» w a) := by
  unfold «第三十四条の二第五項_提出義務を履行した»; infer_instance

/-! ## 第六項 -/

/-- 第六項第一号: 所属外国銀行の属する外国銀行グループが、銀行の業務を健全かつ効率的に遂行するに足りる財産的基礎を
有していること。 -/
@[provision "34_2/6/1", term "所属外国銀行の属する外国銀行グループが、銀行の業務を健全かつ効率的に遂行するに足りる財産的基礎を有していること" en "that the foreign bank group to which the principal foreign bank belongs has a financial basis sufficient to carry out banking business soundly and efficiently"]
def «第三十四条の二第六項第一号の基準» (w : «第三十四条の二の事実») («申請» : Ref «第三十四条の二の認可の申請») :
    Prop :=
  ∃ g ∈ («第三十四条の二_申請に係る外国銀行グループ» w «申請»).toList,
    w.«第三十四条の二_外国銀行グループが財産的基礎を有する» g = true

instance (w : «第三十四条の二の事実») (a : Ref «第三十四条の二の認可の申請») :
    Decidable («第三十四条の二第六項第一号の基準» w a) := by
  unfold «第三十四条の二第六項第一号の基準»; infer_instance

/-- 第六項第二号: 外国銀行グループが、その人的構成等に照らして、銀行の業務を的確、公正かつ効率的に遂行することが
できる知識及び経験を有し、かつ、十分な社会的信用を有する者の集団であること。 -/
@[provision "34_2/6/2", term "所属外国銀行の属する外国銀行グループが、その人的構成等に照らして、銀行の業務を的確、公正かつ効率的に遂行することができる知識及び経験を有し、かつ、十分な社会的信用を有する者の集団であること" en "that the foreign bank group to which the principal foreign bank belongs is, in light of its personnel composition, etc., a group of persons with the knowledge and experience to carry out banking business properly, fairly and efficiently and with sufficient social credibility"]
def «第三十四条の二第六項第二号の基準» (w : «第三十四条の二の事実») («申請» : Ref «第三十四条の二の認可の申請») :
    Prop :=
  ∃ g ∈ («第三十四条の二_申請に係る外国銀行グループ» w «申請»).toList,
    w.«第三十四条の二_外国銀行グループが知識及び経験並びに社会的信用を有する者の集団である» g = true

instance (w : «第三十四条の二の事実») (a : Ref «第三十四条の二の認可の申請») :
    Decidable («第三十四条の二第六項第二号の基準» w a) := by
  unfold «第三十四条の二第六項第二号の基準»; infer_instance

/-- 第六項第三号: 外国銀行グループに関するリスク管理及び法令遵守に関する方針が策定され、これらに基づく業務の運営の
検証がされる等、的確なリスク管理及び法令を遵守した運営が確保されると認められること。 -/
@[provision "34_2/6/3", term "所属外国銀行の属する外国銀行グループに関するリスク管理及び法令遵守に関する方針が策定され、これらに基づく業務の運営の検証がされる等、的確なリスク管理及び法令を遵守した運営が確保されると認められること" en "that risk management and compliance policies for the foreign bank group to which the principal foreign bank belongs are formulated and operations based on them are verified, etc., so that proper risk management and compliant operation are deemed ensured"]
def «第三十四条の二第六項第三号の基準» (w : «第三十四条の二の事実») («申請» : Ref «第三十四条の二の認可の申請») :
    Prop :=
  ∃ g ∈ («第三十四条の二_申請に係る外国銀行グループ» w «申請»).toList,
    w.«第三十四条の二_外国銀行グループの的確なリスク管理及び法令を遵守した運営が確保される» g = true

instance (w : «第三十四条の二の事実») (a : Ref «第三十四条の二の認可の申請») :
    Decidable («第三十四条の二第六項第三号の基準» w a) := by
  unfold «第三十四条の二第六項第三号の基準»; infer_instance

/-- 第六項第四号: 第三項第三号に掲げる基準。 -/
@[provision "34_2/6/4", term "第三項第三号に掲げる基準" en "the standard in paragraph (3)(iii)"]
def «第三十四条の二第六項第四号の基準» (w : «第三十四条の二の事実») («申請» : Ref «第三十四条の二の認可の申請») :
    Prop :=
  «第三十四条の二第三項第三号の基準» w «申請»

instance (w : «第三十四条の二の事実») (a : Ref «第三十四条の二の認可の申請») :
    Decidable («第三十四条の二第六項第四号の基準» w a) := by
  unfold «第三十四条の二第六項第四号の基準»; infer_instance

/-- 第六項: 次に掲げる基準に適合する。 -/
@[provision "34_2/6", term "次に掲げる基準に適合する" en "meets the following standards"]
def «第三十四条の二第六項の基準に適合する» (w : «第三十四条の二の事実») («申請» : Ref «第三十四条の二の認可の申請») :
    Prop :=
  «第三十四条の二第六項第一号の基準» w «申請» ∧ «第三十四条の二第六項第二号の基準» w «申請» ∧
    «第三十四条の二第六項第三号の基準» w «申請» ∧ «第三十四条の二第六項第四号の基準» w «申請»

instance (w : «第三十四条の二の事実») (a : Ref «第三十四条の二の認可の申請») :
    Decidable («第三十四条の二第六項の基準に適合する» w a) := by
  unfold «第三十四条の二第六項の基準に適合する»; infer_instance

/-- 第六項: 金融庁長官は、前項の規定による認可の申請があつたときは、基準に適合するかどうかを審査するものとする
（金融庁長官が申請者に対して負う。期限の定めはない。）。 -/
@[provision "34_2/6", term "金融庁長官は、前項の規定による認可の申請があつたときは、次に掲げる基準に適合するかどうかを審査するものとする" en "when an application for authorization under the preceding paragraph has been filed, the Commissioner of the Financial Services Agency shall examine whether it meets the following standards"]
def «第三十四条の二第六項_審査義務» (w : «第三十四条の二の事実») («申請» : Ref «第三十四条の二の認可の申請») :
    Option (Duty «民法».«人» «国家行政組織法».«行政機関») :=
  if («第三十四条の二第五項_認可申請書の提出義務» w «申請»).isSome ∧
      (w.«第三十四条の二_認可申請書を提出した日» «申請»).isSome then
    some { obligor := .organ «金融庁設置法».«金融庁長官»
           owedTo := .person («第三十四条の二_申請者» w «申請»)
           deadline := .continuing }
  else none

end «銀行法施行規則»
