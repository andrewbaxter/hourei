import Horei
import Law.L129AC0000000089.Persons
import Law.L132AC0000000048.Offices
import Law.L323AC0000000120.Organs
import Law.L356AC0000000059.Art2
import Law.L356AC0000000059.Art47
import Law.L356AC0000000059.Art59
import Law.L357CO0000000040.Art5
import Law.L357M50000040010.Art5

/-! # 銀行法施行規則 第十五条（休日の承認等）

令第五条第二項第二号の内閣府令で定める営業所（第一項）、同号の承認の申請・同項第三号の届出の書面（第二項）、
承認の審査（第三項）、令第五条第三項の閲覧に供する措置の方法（第四項）、承認・届出後の店頭掲示と閲覧
（第五項）を符号化する。

読み方（関係による符号化。`Horei.Relation`）:

* 銀行は人（`Ref «民法».«人»`）、営業所は `«商法».«営業所»` の実体であり、規定は銀行とその営業所を受け取る。
  営業所の休日の事実は令第五条の `«銀行法施行令».«第五条の営業所の休日の事実»`（営業所ごとの事実）であり、
  本条の状況 `«第十五条の事実»` はこれと、法第四十七条の `«第四十七条の外国銀行の事実»`、第五条の
  `«金融庁長官等の事実»` を拡張する。
* 令第五条の「本店その他の内閣府令で定める営業所」（`«第五条第二項第二号_内閣府令で定める営業所»`、同条の
  営業所の事実の委任事項の入力）は本条第一項が定めるので、本条の規則は第一項の定義を直接呼び、令第五条の
  定義を呼ぶときは同条の事実のその入力を第一項の判断で置き換える（参照符号化に同じ。）。
* 第一項第一号の本店は、銀行の主たる営業所（`«商法».«営業所の事実».«主たる営業所»`）とする。外国銀行支店
  （法第四十七条第二項により一の銀行とみなされる者 `«日本における営業を営む外国銀行支店»`）にあつては、この状況の
  人のうちその者を外国銀行支店とする外国銀行について、同条第一項の `«第四十七条_主たる外国銀行支店»` とする
  （参照符号化は営業所の記録に外国銀行の事実の記録と営業所の番号を持たせていた。）。第二号の危機管理等の事務を
  統括する営業所であるかは営業所の事実とする。
* 第二項の承認を受けようとするか・届出をしようとするか（設置の際のものであるか）、提出した承認申請書又は
  届出書は営業所の事実であり、承認申請書又は届出書は実体（`«施行規則第十五条の承認申請書又は届出書»`）で、
  提出先（行政機関）・添付した書面・理由書の記載はその書面の事実である。本項は提出の時期を定めないので、
  義務は `.continuing` とする（参照符号化は休日としようとする最初の日に先立つて提出するものとしていたが、
  その日は本文にない。）。提出先が金融庁長官等であるかは第五条の `«金融庁長官等»` で判断する。義務は、承認又は届出の受理の権限
  （本条で `named%` の定数とする。令第五条が定める権限であり、同条の移行で同じ名の定数を置くことができる。）を
  行う行政機関（法第五十九条の `«権限を行う行政機関»`）に対して負う。
* 第三項の基準（支障を及ぼすおそれがない、著しく損なわない）は判断に委ねられる語（`status "open"`）とし、
  承認の申請（申請書）の事実とする。審査の義務は申請書の提出先の行政機関が負い、期限の定めがないので
  `.continuing`、特定の者に対して負うものではない（`.none`）。審査したかは申請書の事実とする。
* 第四項・第五項の義務は銀行が負い、期限の定めがないので `.continuing`、公衆に対するものなので特定の者に対して
  負うものではない（`.none`）。第五項第一号の「指定休日」は令第五条第一項各号及び第二項第一号に掲げる日とし
  （祝日法の休日の一覧は令第五条と同じく規則の引数）、当該営業所の休日とする日のうち指定休日でないものを掲示し
  閲覧に供したかを日ごとに判断する。
-/

-- lint: allow reference 15/2/2 第二号は令第五条第三項の措置の方法を記載した書面の添付を求めるだけで、同項の義務の成否を判断しない（書面の種類として問う。）。

open Horei «銀行法»

namespace «銀行法施行規則»

instrument "357M50000040010" "357M50000040010_20260930_508M60000002086" "府省令" "銀行法施行規則"

/-! ## 権限 -/

/-- 令第五条第二項第二号: 金融庁長官が営業所の休日とする日を承認する権限。 -/
@[provision "15/2", term "令第五条第二項第二号の規定による承認" en "approval under Article 5(2)(ii) of the Order"]
def «令第五条第二項第二号の承認の権限» : Ref «権限» := named% "銀行法施行令第五条第二項第二号の承認"

/-- 令第五条第二項第三号: 金融庁長官が営業所の休日の届出を受理する権限。 -/
@[provision "15/2", term "同項第三号の規定による届出" en "notification under Article 5(2)(iii) of the Order"]
def «令第五条第二項第三号の届出の受理の権限» : Ref «権限» := named% "銀行法施行令第五条第二項第三号の届出の受理"

/-! ## 事実 -/

/-- 第二項各号: 承認申請書又は届出書に添付する書面の種類。 -/
@[provision "15/2", term "次に掲げる書面" en "the following documents"]
inductive «施行規則第十五条_添付書面» where
  /-- 第一号: 理由書。 -/
  | «理由書»
  /-- 第二号: 令第五条第三項の規定による掲示及び閲覧に供する措置の方法を記載した書面。 -/
  | «掲示及び閲覧に供する措置の方法を記載した書面»
  /-- 第三号: その他参考となるべき事項を記載した書面。 -/
  | «その他参考となるべき事項を記載した書面»
  deriving Repr, DecidableEq
attribute [provision "15/2/1", term "理由書" en "statement of reasons"] «銀行法施行規則».«施行規則第十五条_添付書面».«理由書»
attribute [provision "15/2/2", term "令第五条第三項の規定による掲示及び閲覧に供する措置の方法を記載した書面" en "document stating the method of posting and of the measure for public inspection under Article 5(3) of the Order"] «銀行法施行規則».«施行規則第十五条_添付書面».«掲示及び閲覧に供する措置の方法を記載した書面»
attribute [provision "15/2/3", term "その他参考となるべき事項を記載した書面" en "document stating other matters for reference"] «銀行法施行規則».«施行規則第十五条_添付書面».«その他参考となるべき事項を記載した書面»

/-- 第二項: 営業所の休日について提出した一の承認申請書又は届出書。 -/
@[provision "15/2", term "承認申請書又は届出書" en "application for approval or notification", entity]
structure «施行規則第十五条の承認申請書又は届出書» where
  deriving Repr, DecidableEq

/-- 第五項: 店頭に掲示し、公衆の閲覧に供する事項（各号）。 -/
@[provision "15/5", term "次に掲げる事項" en "the following matters"]
inductive «施行規則第十五条第五項の事項» where
  /-- 第一号: 指定休日以外の休日（その日）。 -/
  | «休日» (d : Date)
  /-- 第二号: 前号の休日の実施期間。 -/
  | «実施期間»
  /-- 第三号: 当該営業所の最寄りの営業所の名称、所在地及び電話番号その他の連絡先。 -/
  | «最寄りの営業所の名称所在地及び連絡先»
  deriving Repr, DecidableEq
attribute [provision "15/5/1", term "休日" context "以外の休日" en "holiday"] «銀行法施行規則».«施行規則第十五条第五項の事項».«休日»
attribute [provision "15/5/2", term "実施期間" context "休日の実施期間" en "implementation period"] «銀行法施行規則».«施行規則第十五条第五項の事項».«実施期間»
attribute [provision "15/5/3", term "最寄りの営業所の名称、所在地及び電話番号その他の連絡先" en "name, location and telephone number or other contact details of the nearest business office"] «銀行法施行規則».«施行規則第十五条第五項の事項».«最寄りの営業所の名称所在地及び連絡先»

/-- 施行規則第十五条: 銀行の営業所の休日の承認・届出と掲示・閲覧に関する事実（営業所ごと）。令第五条の営業所の
休日の事実、法第四十七条の外国銀行の事実と金融庁長官等の事実を拡張する。 -/
@[provision "15", situation]
structure «第十五条の事実» extends «銀行法施行令».«第五条の営業所の休日の事実»,
    «第四十七条の外国銀行の事実», «金融庁長官等の事実» where
  /-- 第一項第二号: 当該営業所が、災害その他の事象が発生した場合における銀行の危機管理に関する事務その他の銀行の
  業務の健全かつ適切な運営を確保するために必要となる事務を統括する営業所であるか。 -/
  «施行規則第十五条_危機管理に関する事務その他の事務を統括する営業所である» : Ref «商法».«営業所» → Bool
  /-- 第二項: 銀行が当該営業所について令第五条第二項第二号の規定による承認を受けようとするか。 -/
  «施行規則第十五条_承認を受けようとする» : Ref «商法».«営業所» → Bool
  /-- 第二項: 銀行が当該営業所について令第五条第二項第三号の規定による届出をしようとするか。 -/
  «施行規則第十五条_届出をしようとする» : Ref «商法».«営業所» → Bool
  /-- 第二項括弧書: その届出が、同号に規定する営業所を設置する際に当該営業所についてするものであるか。 -/
  «施行規則第十五条_営業所を設置する際に当該営業所についてする» : Ref «商法».«営業所» → Bool
  /-- 第二項: 当該営業所の休日について提出した承認申請書又は届出書（すべてを挙げる。）。 -/
  «施行規則第十五条_承認申請書又は届出書» :
    Ref «商法».«営業所» → List (Ref «施行規則第十五条の承認申請書又は届出書»)
  /-- 第二項: その書面を提出した先の行政機関。 -/
  «施行規則第十五条_提出した先» :
    Ref «施行規則第十五条の承認申請書又は届出書» → Ref «国家行政組織法».«行政機関»
  /-- 第二項: その書面に添付した書面。 -/
  «施行規則第十五条_添付した書面» :
    Ref «施行規則第十五条の承認申請書又は届出書» → List «施行規則第十五条_添付書面»
  /-- 第二項第一号イ: 理由書に、金融機関相互間の内国為替取引を通信回線を用いて処理する制度の運営に支障を及ぼす
  おそれがないことに係る記載があるか。 -/
  «施行規則第十五条_理由書に内国為替制度の運営に係る記載がある» :
    Ref «施行規則第十五条の承認申請書又は届出書» → Bool
  /-- 第二項第一号ロ: 理由書に、当該承認の申請又は届出に係る営業所の顧客の利便を著しく損なわないことに係る記載が
  あるか。 -/
  «施行規則第十五条_理由書に顧客の利便に係る記載がある» :
    Ref «施行規則第十五条の承認申請書又は届出書» → Bool
  /-- 第三項: 提出先の金融庁長官等が、その申請について基準に適合するかどうかを審査したか。 -/
  «施行規則第十五条_基準に適合するかどうかを審査した» :
    Ref «施行規則第十五条の承認申請書又は届出書» → Bool
  /-- 第三項第一号: その申請について、金融機関相互間の内国為替取引を通信回線を用いて処理する制度の運営に支障を
  及ぼすおそれがないか（判断を要する事項）。 -/
  «施行規則第十五条_内国為替制度の運営に支障を及ぼすおそれがない» :
    Ref «施行規則第十五条の承認申請書又は届出書» → Bool
  /-- 第三項第二号: その申請について、当該申請に係る営業所の顧客の利便を著しく損なわないか（判断を要する事項）。 -/
  «施行規則第十五条_営業所の顧客の利便を著しく損なわない» :
    Ref «施行規則第十五条の承認申請書又は届出書» → Bool
  /-- 第四項: 当該営業所について令第五条第三項の規定による閲覧に供する措置を、当該銀行のウェブサイトに掲載する
  方法によりしたか。 -/
  «施行規則第十五条_ウェブサイトに掲載する方法によりした» : Ref «商法».«営業所» → Bool
  /-- 第五項: 当該営業所の店頭に掲示した事項（すべてを挙げる。）。 -/
  «施行規則第十五条_店頭に掲示した事項» : Ref «商法».«営業所» → List «施行規則第十五条第五項の事項»
  /-- 第五項: 前項に規定する方法により公衆の閲覧に供した事項（すべてを挙げる。）。 -/
  «施行規則第十五条_公衆の閲覧に供した事項» : Ref «商法».«営業所» → List «施行規則第十五条第五項の事項»
  /-- 第五項第二号: 休日の実施期間を設定したか。 -/
  «施行規則第十五条_休日の実施期間を設定した» : Ref «商法».«営業所» → Bool
attribute [provision "15/1/2", term "災害その他の事象が発生した場合における銀行の危機管理に関する事務その他の銀行の業務の健全かつ適切な運営を確保するために必要となる事務を統括する" en "oversees the affairs necessary to ensure the sound and appropriate operation of the bank's business, including the bank's crisis management when a disaster or other event occurs"] «銀行法施行規則».«第十五条の事実».«施行規則第十五条_危機管理に関する事務その他の事務を統括する営業所である»
attribute [provision "15/2", term "令第五条第二項第二号の規定による承認を受けようとする" en "intends to obtain approval under Article 5(2)(ii) of the Order"] «銀行法施行規則».«第十五条の事実».«施行規則第十五条_承認を受けようとする»
attribute [provision "15/2", term "同項第三号の規定による届出（同号に規定する営業所を設置する際に当該営業所についてするものを除く。）をしようとする" en "intends to make a notification under item (iii) of that paragraph (excluding one made when establishing the office)"] «銀行法施行規則».«第十五条の事実».«施行規則第十五条_届出をしようとする»
attribute [provision "15/2", term "同号に規定する営業所を設置する際に当該営業所についてする" en "made for a business office prescribed in that item when establishing it"] «銀行法施行規則».«第十五条の事実».«施行規則第十五条_営業所を設置する際に当該営業所についてする»
attribute [provision "15/2", term "承認申請書又は届出書" en "application for approval or notification"] «銀行法施行規則».«第十五条の事実».«施行規則第十五条_承認申請書又は届出書»
attribute [provision "15/2", term "金融庁長官等に提出" en "submit to the Commissioner of the Financial Services Agency, etc. (the authority submitted to)"] «銀行法施行規則».«第十五条の事実».«施行規則第十五条_提出した先»
attribute [provision "15/2", term "次に掲げる書面を添付" en "attach the following documents"] «銀行法施行規則».«第十五条の事実».«施行規則第十五条_添付した書面»
attribute [provision "15/2/1/1", term "金融機関相互間の内国為替取引を通信回線を用いて処理する制度の運営に支障を及ぼすおそれがないこと" en "that there is no risk of hindering the operation of the system for processing domestic funds transfers between financial institutions through telecommunication lines (stated in the statement of reasons)"] «銀行法施行規則».«第十五条の事実».«施行規則第十五条_理由書に内国為替制度の運営に係る記載がある»
attribute [provision "15/2/1/2", term "当該承認の申請又は届出に係る営業所の顧客の利便を著しく損なわないこと" en "that the convenience of the customers of the business office to which the application for approval or notification relates is not seriously impaired (stated in the statement of reasons)"] «銀行法施行規則».«第十五条の事実».«施行規則第十五条_理由書に顧客の利便に係る記載がある»
attribute [provision "15/3", term "次に掲げる基準に適合するかどうかを審査" actor "金融庁長官等" en "examine whether the following criteria are met"] «銀行法施行規則».«第十五条の事実».«施行規則第十五条_基準に適合するかどうかを審査した»
attribute [provision "15/3/1", term "金融機関相互間の内国為替取引を通信回線を用いて処理する制度の運営に支障を及ぼすおそれがないこと" en "that there is no risk of hindering the operation of the system for processing domestic funds transfers between financial institutions through telecommunication lines" status "open"] «銀行法施行規則».«第十五条の事実».«施行規則第十五条_内国為替制度の運営に支障を及ぼすおそれがない»
attribute [provision "15/3/2", term "当該申請に係る営業所の顧客の利便を著しく損なわないこと" en "that the convenience of the customers of the business office to which the application relates is not seriously impaired" status "open"] «銀行法施行規則».«第十五条の事実».«施行規則第十五条_営業所の顧客の利便を著しく損なわない»
attribute [provision "15/4", term "当該銀行のウェブサイトに掲載する方法" en "method of posting on the bank's website"] «銀行法施行規則».«第十五条の事実».«施行規則第十五条_ウェブサイトに掲載する方法によりした»
attribute [provision "15/5", term "当該承認又は届出に係る営業所の店頭に掲示" en "post at the business office to which the approval or notification relates (matters posted)"] «銀行法施行規則».«第十五条の事実».«施行規則第十五条_店頭に掲示した事項»
attribute [provision "15/5", term "公衆の閲覧に供" en "make available for public inspection (matters made available)"] «銀行法施行規則».«第十五条の事実».«施行規則第十五条_公衆の閲覧に供した事項»
attribute [provision "15/5/2", term "実施期間を設定する" en "an implementation period is set"] «銀行法施行規則».«第十五条の事実».«施行規則第十五条_休日の実施期間を設定した»

/-! ## 第一項 内閣府令で定める営業所 -/

/-- 第一項第一号括弧書: その者が、この状況の外国銀行について法第四十七条第二項により一の銀行とみなされる
外国銀行支店である。 -/
@[provision "15/1/1", term "外国銀行支店にあつては" en "in the case of a foreign bank branch"]
def «施行規則第十五条第一項第一号_外国銀行支店» (w : «第十五条の事実») («銀行» : Ref «民法».«人») : Prop :=
  ∃ f ∈ w.«この状況の人», w.«日本における営業を営む外国銀行支店» f = «銀行» ∧
    «第四十七条第二項_外国銀行支店を一の銀行とみなす» w.«to第四十七条の外国銀行の事実» f

instance (w : «第十五条の事実») (b : Ref «民法».«人») :
    Decidable («施行規則第十五条第一項第一号_外国銀行支店» w b) := by
  unfold «施行規則第十五条第一項第一号_外国銀行支店»; infer_instance

/-- 第一項第一号: 本店（外国銀行支店にあつては、法第四十七条第一項に規定する主たる外国銀行支店）。 -/
@[provision "15/1/1", term "本店（外国銀行支店にあつては、法第四十七条第一項に規定する主たる外国銀行支店）" en "head office (for a foreign bank branch, the principal foreign bank branch prescribed in Article 47(1) of the Act)"]
def «施行規則第十五条第一項第一号_本店» (w : «第十五条の事実») («銀行» : Ref «民法».«人»)
    («営業所» : Ref «商法».«営業所») : Prop :=
  if «施行規則第十五条第一項第一号_外国銀行支店» w «銀行» then
    ∃ f ∈ w.«この状況の人», w.«日本における営業を営む外国銀行支店» f = «銀行» ∧
      «第四十七条第二項_外国銀行支店を一の銀行とみなす» w.«to第四十七条の外国銀行の事実» f ∧
      «第四十七条_主たる外国銀行支店» w.«to第四十七条の外国銀行の事実» f = some «営業所»
  else w.«主たる営業所» «銀行» = some «営業所»

instance (w : «第十五条の事実») (b : Ref «民法».«人») (o : Ref «商法».«営業所») :
    Decidable («施行規則第十五条第一項第一号_本店» w b o) := by
  unfold «施行規則第十五条第一項第一号_本店»; infer_instance

/-- 第一項第二号: 災害その他の事象が発生した場合における銀行の危機管理に関する事務その他の銀行の業務の健全かつ
適切な運営を確保するために必要となる事務を統括する営業所（前号に掲げるものを除く。）。 -/
@[provision "15/1/2", term "災害その他の事象が発生した場合における銀行の危機管理に関する事務その他の銀行の業務の健全かつ適切な運営を確保するために必要となる事務を統括する営業所（前号に掲げるものを除く。）" en "business office overseeing the affairs necessary to ensure the sound and appropriate operation of the bank's business, including crisis management when a disaster or other event occurs (excluding that in the preceding item)"]
def «施行規則第十五条第一項第二号_事務を統括する営業所» (w : «第十五条の事実») («銀行» : Ref «民法».«人»)
    («営業所» : Ref «商法».«営業所») : Prop :=
  w.«施行規則第十五条_危機管理に関する事務その他の事務を統括する営業所である» «営業所» = true ∧
    ¬ «施行規則第十五条第一項第一号_本店» w «銀行» «営業所»

instance (w : «第十五条の事実») (b : Ref «民法».«人») (o : Ref «商法».«営業所») :
    Decidable («施行規則第十五条第一項第二号_事務を統括する営業所» w b o) := by
  unfold «施行規則第十五条第一項第二号_事務を統括する営業所»; infer_instance

/-- 第一項: 令第五条第二項第二号に規定する内閣府令で定める営業所は、次に掲げるもの（第一号・第二号）とする。 -/
@[provision "15/1", term "令第五条第二項第二号に規定する内閣府令で定める営業所は、次に掲げるものとする" en "the business offices specified by Cabinet Office Order prescribed in Article 5(2)(ii) of the Order are the following"]
def «施行規則第十五条第一項_内閣府令で定める営業所» (w : «第十五条の事実») («銀行» : Ref «民法».«人»)
    («営業所» : Ref «商法».«営業所») : Prop :=
  «施行規則第十五条第一項第一号_本店» w «銀行» «営業所» ∨
    «施行規則第十五条第一項第二号_事務を統括する営業所» w «銀行» «営業所»

instance (w : «第十五条の事実») (b : Ref «民法».«人») (o : Ref «商法».«営業所») :
    Decidable («施行規則第十五条第一項_内閣府令で定める営業所» w b o) := by
  unfold «施行規則第十五条第一項_内閣府令で定める営業所»; infer_instance

/-! ## 第二項 承認申請書又は届出書の提出 -/

/-- 第二項: 銀行が、その営業所（第一項の営業所）について令第五条第二項第二号の規定による承認を受けようとする。 -/
@[provision "15/2", term "令第五条第二項第二号の規定による承認を受けようとする" en "intends to obtain approval under Article 5(2)(ii) of the Order"]
def «施行規則第十五条第二項_承認を受けようとする» (w : «第十五条の事実») («銀行» : Ref «民法».«人»)
    («営業所» : Ref «商法».«営業所») : Prop :=
  «銀行法施行令».«第五条_銀行の営業所» w.«to第五条の営業所の休日の事実» «銀行» «営業所» ∧
    «施行規則第十五条第一項_内閣府令で定める営業所» w «銀行» «営業所» ∧
    w.«施行規則第十五条_承認を受けようとする» «営業所» = true

instance (w : «第十五条の事実») (b : Ref «民法».«人») (o : Ref «商法».«営業所») :
    Decidable («施行規則第十五条第二項_承認を受けようとする» w b o) := by
  unfold «施行規則第十五条第二項_承認を受けようとする»; infer_instance

/-- 第二項: 銀行が、その営業所（第一項の営業所以外の営業所）について令第五条第二項第三号の規定による届出（同号に
規定する営業所を設置する際に当該営業所についてするものを除く。）をしようとする。 -/
@[provision "15/2", term "同項第三号の規定による届出（同号に規定する営業所を設置する際に当該営業所についてするものを除く。）をしようとする" en "intends to make a notification under item (iii) of that paragraph (excluding one made for a business office prescribed in that item when establishing it)"]
def «施行規則第十五条第二項_届出をしようとする» (w : «第十五条の事実») («銀行» : Ref «民法».«人»)
    («営業所» : Ref «商法».«営業所») : Prop :=
  «銀行法施行令».«第五条_銀行の営業所» w.«to第五条の営業所の休日の事実» «銀行» «営業所» ∧
    ¬ «施行規則第十五条第一項_内閣府令で定める営業所» w «銀行» «営業所» ∧
    w.«施行規則第十五条_届出をしようとする» «営業所» = true ∧
    w.«施行規則第十五条_営業所を設置する際に当該営業所についてする» «営業所» = false

instance (w : «第十五条の事実») (b : Ref «民法».«人») (o : Ref «商法».«営業所») :
    Decidable («施行規則第十五条第二項_届出をしようとする» w b o) := by
  unfold «施行規則第十五条第二項_届出をしようとする»; infer_instance

/-- 第二項第一号: 理由書（イ及びロに掲げる事項に係る記載があるものに限る。）を添付した。 -/
@[provision "15/2/1", term "理由書（次に掲げる事項に係る記載があるものに限る。）" en "statement of reasons (limited to one containing statements on the following matters)"]
def «施行規則第十五条第二項第一号の書面を添付した» (w : «第十五条の事実»)
    («書面» : Ref «施行規則第十五条の承認申請書又は届出書») : Prop :=
  «施行規則第十五条_添付書面».«理由書» ∈ w.«施行規則第十五条_添付した書面» «書面» ∧
    w.«施行規則第十五条_理由書に内国為替制度の運営に係る記載がある» «書面» = true ∧
    w.«施行規則第十五条_理由書に顧客の利便に係る記載がある» «書面» = true

instance (w : «第十五条の事実») (a : Ref «施行規則第十五条の承認申請書又は届出書») :
    Decidable («施行規則第十五条第二項第一号の書面を添付した» w a) := by
  unfold «施行規則第十五条第二項第一号の書面を添付した»; infer_instance

/-- 第二項: 銀行は、令第五条第二項第二号の規定による承認を受けようとするとき、又は同項第三号の規定による届出
（同号に規定する営業所を設置する際に当該営業所についてするものを除く。）をしようとするときは、承認申請書又は
届出書に次に掲げる書面を添付して金融庁長官等に提出するものとする（時期の定めがない。承認又は届出の受理の権限を
行う行政機関（法第五十九条）に対して負う。）。 -/
@[provision "15/2", term "銀行は、令第五条第二項第二号の規定による承認を受けようとするとき、又は同項第三号の規定による届出（同号に規定する営業所を設置する際に当該営業所についてするものを除く。）をしようとするときは、承認申請書又は届出書に次に掲げる書面を添付して金融庁長官等に提出するものとする" en "a bank intending to obtain approval under Article 5(2)(ii) of the Order or to make a notification under item (iii) of that paragraph (other than one made when establishing the office) shall submit to the Commissioner of the Financial Services Agency, etc. an application for approval or a notification with the following documents attached"]
def «施行規則第十五条第二項の提出義務» (w : «第十五条の事実») («銀行» : Ref «民法».«人»)
    («営業所» : Ref «商法».«営業所») : Option (Duty «民法».«人» «国家行政組織法».«行政機関») :=
  if «施行規則第十五条第二項_承認を受けようとする» w «銀行» «営業所» then
    some { obligor := .person «銀行»
           owedTo := .organ («権限を行う行政機関» w.«to権限の委任の事実» «令第五条第二項第二号の承認の権限» «銀行»)
           deadline := .continuing }
  else if «施行規則第十五条第二項_届出をしようとする» w «銀行» «営業所» then
    some { obligor := .person «銀行»
           owedTo := .organ
             («権限を行う行政機関» w.«to権限の委任の事実» «令第五条第二項第三号の届出の受理の権限» «銀行»)
           deadline := .continuing }
  else none

/-- 第二項の義務を満たす: 各号の書面を添付した承認申請書又は届出書を金融庁長官等に提出した（義務が生じない場合を
含む。）。 -/
@[provision "15/2"]
def «施行規則第十五条第二項の提出義務を満たす» (w : «第十五条の事実») («銀行» : Ref «民法».«人»)
    («営業所» : Ref «商法».«営業所») : Prop :=
  ∀ _d ∈ («施行規則第十五条第二項の提出義務» w «銀行» «営業所»).toList,
    ∃ a ∈ w.«施行規則第十五条_承認申請書又は届出書» «営業所»,
      «金融庁長官等» w.«to金融庁長官等の事実» (w.«施行規則第十五条_提出した先» a) ∧
      «施行規則第十五条第二項第一号の書面を添付した» w a ∧
      «施行規則第十五条_添付書面».«掲示及び閲覧に供する措置の方法を記載した書面» ∈
        w.«施行規則第十五条_添付した書面» a ∧
      «施行規則第十五条_添付書面».«その他参考となるべき事項を記載した書面» ∈ w.«施行規則第十五条_添付した書面» a

instance (w : «第十五条の事実») (b : Ref «民法».«人») (o : Ref «商法».«営業所») :
    Decidable («施行規則第十五条第二項の提出義務を満たす» w b o) := by
  unfold «施行規則第十五条第二項の提出義務を満たす»; infer_instance

/-! ## 第三項 審査 -/

/-- 第三項: 前項の規定による承認の申請があつた（承認を受けようとする銀行が、その営業所についての承認申請書を
金融庁長官等に提出した）。 -/
@[provision "15/3", term "前項の規定による承認の申請があつた" en "an application for approval under the preceding paragraph has been filed"]
def «施行規則第十五条第三項_承認の申請があつた» (w : «第十五条の事実») («銀行» : Ref «民法».«人»)
    («営業所» : Ref «商法».«営業所») («承認申請書» : Ref «施行規則第十五条の承認申請書又は届出書») : Prop :=
  «施行規則第十五条第二項_承認を受けようとする» w «銀行» «営業所» ∧
    «承認申請書» ∈ w.«施行規則第十五条_承認申請書又は届出書» «営業所» ∧
    «金融庁長官等» w.«to金融庁長官等の事実» (w.«施行規則第十五条_提出した先» «承認申請書»)

instance (w : «第十五条の事実») (b : Ref «民法».«人») (o : Ref «商法».«営業所»)
    (a : Ref «施行規則第十五条の承認申請書又は届出書») :
    Decidable («施行規則第十五条第三項_承認の申請があつた» w b o a) := by
  unfold «施行規則第十五条第三項_承認の申請があつた»; infer_instance

/-- 第三項第一号: 金融機関相互間の内国為替取引を通信回線を用いて処理する制度の運営に支障を及ぼすおそれがない
こと（判断に委ねられる。）。 -/
@[provision "15/3/1", term "金融機関相互間の内国為替取引を通信回線を用いて処理する制度の運営に支障を及ぼすおそれがないこと" en "that there is no risk of hindering the operation of the system for processing domestic funds transfers between financial institutions through telecommunication lines" status "open"]
def «施行規則第十五条第三項第一号_支障を及ぼすおそれがない» (w : «第十五条の事実»)
    («承認申請書» : Ref «施行規則第十五条の承認申請書又は届出書») : Prop :=
  w.«施行規則第十五条_内国為替制度の運営に支障を及ぼすおそれがない» «承認申請書» = true

instance (w : «第十五条の事実») (a : Ref «施行規則第十五条の承認申請書又は届出書») :
    Decidable («施行規則第十五条第三項第一号_支障を及ぼすおそれがない» w a) := by
  unfold «施行規則第十五条第三項第一号_支障を及ぼすおそれがない»; infer_instance

/-- 第三項第二号: 当該申請に係る営業所の顧客の利便を著しく損なわないこと（判断に委ねられる。）。 -/
@[provision "15/3/2", term "当該申請に係る営業所の顧客の利便を著しく損なわないこと"
    en "that the convenience of the customers of the business office to which the application relates is not seriously impaired" status "open"]
def «施行規則第十五条第三項第二号_顧客の利便を著しく損なわない» (w : «第十五条の事実»)
    («承認申請書» : Ref «施行規則第十五条の承認申請書又は届出書») : Prop :=
  w.«施行規則第十五条_営業所の顧客の利便を著しく損なわない» «承認申請書» = true

instance (w : «第十五条の事実») (a : Ref «施行規則第十五条の承認申請書又は届出書») :
    Decidable («施行規則第十五条第三項第二号_顧客の利便を著しく損なわない» w a) := by
  unfold «施行規則第十五条第三項第二号_顧客の利便を著しく損なわない»; infer_instance

/-- 第三項各号: 次に掲げる基準（第一号・第二号）に適合する。 -/
@[provision "15/3", term "次に掲げる基準に適合する" en "meets the following criteria"]
def «施行規則第十五条第三項_基準に適合する» (w : «第十五条の事実»)
    («承認申請書» : Ref «施行規則第十五条の承認申請書又は届出書») : Prop :=
  «施行規則第十五条第三項第一号_支障を及ぼすおそれがない» w «承認申請書» ∧
    «施行規則第十五条第三項第二号_顧客の利便を著しく損なわない» w «承認申請書»

instance (w : «第十五条の事実») (a : Ref «施行規則第十五条の承認申請書又は届出書») :
    Decidable («施行規則第十五条第三項_基準に適合する» w a) := by
  unfold «施行規則第十五条第三項_基準に適合する»; infer_instance

/-- 第三項: 金融庁長官等は、前項の規定による承認の申請があつたときは、次に掲げる基準に適合するかどうかを審査
するものとする（申請書の提出先の行政機関が負い、期限の定めがない。特定の者に対して負うものではない。）。 -/
@[provision "15/3", term "金融庁長官等は、前項の規定による承認の申請があつたときは、次に掲げる基準に適合するかどうかを審査するものとする" en "when an application for approval under the preceding paragraph has been filed, the Commissioner of the Financial Services Agency, etc. shall examine whether it meets the following criteria"]
def «施行規則第十五条第三項の審査義務» (w : «第十五条の事実») («銀行» : Ref «民法».«人»)
    («営業所» : Ref «商法».«営業所») («承認申請書» : Ref «施行規則第十五条の承認申請書又は届出書») :
    Option (Duty «民法».«人» «国家行政組織法».«行政機関») :=
  if «施行規則第十五条第三項_承認の申請があつた» w «銀行» «営業所» «承認申請書» then
    some { obligor := .organ (w.«施行規則第十五条_提出した先» «承認申請書»), owedTo := .none, deadline := .continuing }
  else none

/-- 第三項の義務を満たす: 義務が生じていれば、金融庁長官等が基準に適合するかどうかを審査した。 -/
@[provision "15/3"]
def «施行規則第十五条第三項の審査義務を満たす» (w : «第十五条の事実») («銀行» : Ref «民法».«人»)
    («営業所» : Ref «商法».«営業所») («承認申請書» : Ref «施行規則第十五条の承認申請書又は届出書») : Prop :=
  ∀ _d ∈ («施行規則第十五条第三項の審査義務» w «銀行» «営業所» «承認申請書»).toList,
    w.«施行規則第十五条_基準に適合するかどうかを審査した» «承認申請書» = true

instance (w : «第十五条の事実») (b : Ref «民法».«人») (o : Ref «商法».«営業所»)
    (a : Ref «施行規則第十五条の承認申請書又は届出書») :
    Decidable («施行規則第十五条第三項の審査義務を満たす» w b o a) := by
  unfold «施行規則第十五条第三項の審査義務を満たす»; infer_instance

/-! ## 第四項 閲覧に供する措置の方法 -/

/-- 第四項: 当該銀行のウェブサイトに掲載する方法によつた。 -/
@[provision "15/4", term "当該銀行のウェブサイトに掲載する方法" en "method of posting on the bank's website"]
def «施行規則第十五条第四項_ウェブサイトに掲載する方法» (w : «第十五条の事実»)
    («営業所» : Ref «商法».«営業所») : Prop :=
  w.«施行規則第十五条_ウェブサイトに掲載する方法によりした» «営業所» = true

instance (w : «第十五条の事実») (o : Ref «商法».«営業所») :
    Decidable («施行規則第十五条第四項_ウェブサイトに掲載する方法» w o) := by
  unfold «施行規則第十五条第四項_ウェブサイトに掲載する方法»; infer_instance

/-- 第四項: 銀行は、令第五条第三項の規定による閲覧に供する措置をするときは、当該銀行のウェブサイトに掲載する
方法によりしなければならない（期限の定めがない。公衆に対するもので特定の者に対して負うものではない。）。
令第五条第三項の義務は、同条の事実の「本店その他の内閣府令で定める営業所であるか」を第一項の判断で置き換えて
判断する。 -/
@[provision "15/4", term "銀行は、令第五条第三項の規定による閲覧に供する措置をするときは、当該銀行のウェブサイトに掲載する方法によりしなければならない" en "when taking the measure for public inspection under Article 5(3) of the Order, a bank must do so by posting on its website"]
def «施行規則第十五条第四項の義務» (w : «第十五条の事実») («銀行» : Ref «民法».«人»)
    («営業所» : Ref «商法».«営業所») : Option (Duty «民法».«人» «国家行政組織法».«行政機関») :=
  if («銀行法施行令».«第五条第三項_公衆の閲覧に供する義務»
      { w.«to第五条の営業所の休日の事実» with
        «第五条_本店その他の内閣府令で定める営業所である» := fun o =>
          decide («施行規則第十五条第一項_内閣府令で定める営業所» w «銀行» o) } «銀行» «営業所»).isSome then
    some { obligor := .person «銀行», owedTo := .none, deadline := .continuing }
  else none

/-- 第四項の義務を満たす: 義務が生じていれば、ウェブサイトに掲載する方法によつた。 -/
@[provision "15/4"]
def «施行規則第十五条第四項の義務を満たす» (w : «第十五条の事実») («銀行» : Ref «民法».«人»)
    («営業所» : Ref «商法».«営業所») : Prop :=
  ∀ _d ∈ («施行規則第十五条第四項の義務» w «銀行» «営業所»).toList,
    «施行規則第十五条第四項_ウェブサイトに掲載する方法» w «営業所»

instance (w : «第十五条の事実») (b : Ref «民法».«人») (o : Ref «商法».«営業所») :
    Decidable («施行規則第十五条第四項の義務を満たす» w b o) := by
  unfold «施行規則第十五条第四項の義務を満たす»; infer_instance

/-! ## 第五項 掲示及び閲覧 -/

/-- 第五項第一号: 令第五条第一項各号及び第二項第一号に掲げる日（「指定休日」）。 -/
@[provision "15/5/1", term "令第五条第一項各号及び第二項第一号に掲げる日（第三十二条の二において「指定休日」という" en "the days listed in the items of Article 5(1) and in Article 5(2)(i) of the Order (\"designated holidays\")"]
def «施行規則第十五条_指定休日» (h : «銀行法施行令».«国民の祝日に関する法律の休日の一覧»)
    (w : «第十五条の事実») («営業所» : Ref «商法».«営業所») (d : Date) : Prop :=
  «銀行法施行令».«第五条第一項_政令で定める日» h d ∨
    «銀行法施行令».«第五条第二項第一号_告示した日» w.«to第五条の営業所の休日の事実» «営業所» d

instance (h : «銀行法施行令».«国民の祝日に関する法律の休日の一覧») (w : «第十五条の事実»)
    (o : Ref «商法».«営業所») (d : Date) : Decidable («施行規則第十五条_指定休日» h w o d) := by
  unfold «施行規則第十五条_指定休日»; infer_instance

/-- 第五項: 銀行が、その営業所について令第五条第二項第二号の規定による承認を受けた、又は同項第三号の規定による
届出をした（令第五条の事実の「本店その他の内閣府令で定める営業所であるか」を第一項の判断で置き換えて判断する。）。 -/
@[provision "15/5", term "令第五条第二項第二号の規定による承認を受けたとき、又は同項第三号の規定による届出をしたとき" en "when it has obtained approval under Article 5(2)(ii) of the Order or made a notification under item (iii) of that paragraph"]
def «施行規則第十五条第五項_承認を受け又は届出をした» (w : «第十五条の事実») («銀行» : Ref «民法».«人»)
    («営業所» : Ref «商法».«営業所») : Prop :=
  «銀行法施行令».«第五条_銀行の営業所» w.«to第五条の営業所の休日の事実» «銀行» «営業所» ∧
    ((∃ d ∈ w.«第五条_金融庁長官が営業所の休日として承認した日» «営業所»,
        «銀行法施行令».«第五条第二項第二号_承認した日»
          { w.«to第五条の営業所の休日の事実» with
            «第五条_本店その他の内閣府令で定める営業所である» := fun o =>
              decide («施行規則第十五条第一項_内閣府令で定める営業所» w «銀行» o) } «営業所» d) ∨
      (∃ d ∈ w.«第五条_営業所の休日として金融庁長官に届出をした日» «営業所»,
        «銀行法施行令».«第五条第二項第三号_届出をした日»
          { w.«to第五条の営業所の休日の事実» with
            «第五条_本店その他の内閣府令で定める営業所である» := fun o =>
              decide («施行規則第十五条第一項_内閣府令で定める営業所» w «銀行» o) } «営業所» d))

instance (w : «第十五条の事実») (b : Ref «民法».«人») (o : Ref «商法».«営業所») :
    Decidable («施行規則第十五条第五項_承認を受け又は届出をした» w b o) := by
  unfold «施行規則第十五条第五項_承認を受け又は届出をした»; infer_instance

/-- 第五項第一号: 指定休日以外の休日（当該営業所の休日とする日のうち指定休日でないもの）を掲示し、閲覧に供した。 -/
@[provision "15/5/1", term "令第五条第一項各号及び第二項第一号に掲げる日（第三十二条の二において「指定休日」という。）以外の休日" en "holidays other than the days listed in the items of Article 5(1) and in Article 5(2)(i) of the Order (designated holidays) (posted and made available)"]
def «施行規則第十五条第五項第一号_掲示し閲覧に供した» (h : «銀行法施行令».«国民の祝日に関する法律の休日の一覧»)
    (w : «第十五条の事実») («営業所» : Ref «商法».«営業所») : Prop :=
  ∀ d ∈ w.«第五条_営業所の休日とする日» «営業所»,
    ¬ «施行規則第十五条_指定休日» h w «営業所» d →
      .«休日» d ∈ w.«施行規則第十五条_店頭に掲示した事項» «営業所» ∧
      .«休日» d ∈ w.«施行規則第十五条_公衆の閲覧に供した事項» «営業所»

instance (h : «銀行法施行令».«国民の祝日に関する法律の休日の一覧») (w : «第十五条の事実»)
    (o : Ref «商法».«営業所») : Decidable («施行規則第十五条第五項第一号_掲示し閲覧に供した» h w o) := by
  unfold «施行規則第十五条第五項第一号_掲示し閲覧に供した»; infer_instance

/-- 第五項第二号: 前号の休日の実施期間（実施期間を設定する場合に限る。）を掲示し、閲覧に供した。 -/
@[provision "15/5/2", term "前号の休日の実施期間（実施期間を設定する場合に限る。）" en "the implementation period of the holidays in the preceding item (only where one is set) (posted and made available)"]
def «施行規則第十五条第五項第二号_掲示し閲覧に供した» (w : «第十五条の事実»)
    («営業所» : Ref «商法».«営業所») : Prop :=
  w.«施行規則第十五条_休日の実施期間を設定した» «営業所» = true →
    .«実施期間» ∈ w.«施行規則第十五条_店頭に掲示した事項» «営業所» ∧
    .«実施期間» ∈ w.«施行規則第十五条_公衆の閲覧に供した事項» «営業所»

instance (w : «第十五条の事実») (o : Ref «商法».«営業所») :
    Decidable («施行規則第十五条第五項第二号_掲示し閲覧に供した» w o) := by
  unfold «施行規則第十五条第五項第二号_掲示し閲覧に供した»; infer_instance

/-- 第五項第三号: 当該営業所の最寄りの営業所の名称、所在地及び電話番号その他の連絡先を掲示し、閲覧に供した。 -/
@[provision "15/5/3", term "当該営業所の最寄りの営業所の名称、所在地及び電話番号その他の連絡先" en "the name, location and telephone number or other contact details of the business office nearest to that office (posted and made available)"]
def «施行規則第十五条第五項第三号_掲示し閲覧に供した» (w : «第十五条の事実»)
    («営業所» : Ref «商法».«営業所») : Prop :=
  .«最寄りの営業所の名称所在地及び連絡先» ∈ w.«施行規則第十五条_店頭に掲示した事項» «営業所» ∧
    .«最寄りの営業所の名称所在地及び連絡先» ∈ w.«施行規則第十五条_公衆の閲覧に供した事項» «営業所»

instance (w : «第十五条の事実») (o : Ref «商法».«営業所») :
    Decidable («施行規則第十五条第五項第三号_掲示し閲覧に供した» w o) := by
  unfold «施行規則第十五条第五項第三号_掲示し閲覧に供した»; infer_instance

/-- 第五項: 銀行は、令第五条第二項第二号の規定による承認を受けたとき、又は同項第三号の規定による届出をしたとき
は、次に掲げる事項を当該承認又は届出に係る営業所の店頭に掲示するとともに、前項に規定する方法により公衆の閲覧に
供するものとする（期限の定めがない。公衆に対するもので特定の者に対して負うものではない。）。 -/
@[provision "15/5", term "銀行は、令第五条第二項第二号の規定による承認を受けたとき、又は同項第三号の規定による届出をしたときは、次に掲げる事項を当該承認又は届出に係る営業所の店頭に掲示するとともに、前項に規定する方法により公衆の閲覧に供するものとする" en "a bank that has obtained approval under Article 5(2)(ii) of the Order or made a notification under item (iii) of that paragraph shall post the following matters at the business office concerned and make them available for public inspection by the method prescribed in the preceding paragraph"]
def «施行規則第十五条第五項の義務» (w : «第十五条の事実») («銀行» : Ref «民法».«人»)
    («営業所» : Ref «商法».«営業所») : Option (Duty «民法».«人» «国家行政組織法».«行政機関») :=
  if «施行規則第十五条第五項_承認を受け又は届出をした» w «銀行» «営業所» then
    some { obligor := .person «銀行», owedTo := .none, deadline := .continuing }
  else none

/-- 第五項の義務を満たす: 義務が生じていれば、各号の事項を店頭に掲示し、前項に規定する方法（ウェブサイトに掲載
する方法）により公衆の閲覧に供した。 -/
@[provision "15/5"]
def «施行規則第十五条第五項の義務を満たす» (h : «銀行法施行令».«国民の祝日に関する法律の休日の一覧»)
    (w : «第十五条の事実») («銀行» : Ref «民法».«人») («営業所» : Ref «商法».«営業所») : Prop :=
  ∀ _d ∈ («施行規則第十五条第五項の義務» w «銀行» «営業所»).toList,
    «施行規則第十五条第五項第一号_掲示し閲覧に供した» h w «営業所» ∧
    «施行規則第十五条第五項第二号_掲示し閲覧に供した» w «営業所» ∧
    «施行規則第十五条第五項第三号_掲示し閲覧に供した» w «営業所» ∧
    «施行規則第十五条第四項_ウェブサイトに掲載する方法» w «営業所»

instance (h : «銀行法施行令».«国民の祝日に関する法律の休日の一覧») (w : «第十五条の事実»)
    (b : Ref «民法».«人») (o : Ref «商法».«営業所») :
    Decidable («施行規則第十五条第五項の義務を満たす» h w b o) := by
  unfold «施行規則第十五条第五項の義務を満たす»; infer_instance

end «銀行法施行規則»
