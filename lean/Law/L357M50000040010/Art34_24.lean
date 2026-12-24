import Horei
import Law.L129AC0000000089.Art141
import Law.L323AC0000000120.Organs
import Law.L356AC0000000059.Art2
import Law.L356AC0000000059.Art52_26
import Law.L356AC0000000059.Art52_27
import Law.L357CO0000000040.Art5
import Law.L357CO0000000040.Art15_2
import Law.L357CO0000000040.Art16_6
import Law.L357CO0000000040.Art17_2
import Law.L357CO0000000040.Art17_3
import Law.L357M50000040010.Art5

/-! # 銀行法施行規則 第三十四条の二十四（銀行持株会社に係る業務報告書等）

法第五十二条の二十七第二項の委任による中間業務報告書・業務報告書の記載事項（区分と様式）及び提出期日（第一項・
第二項）、提出の延期（第三項）、延期の承認申請書の提出（第四項）、金融庁長官等の審査（第五項）を符号化する。

読み方（関係による符号化。`Horei.Relation`）:

* 銀行持株会社は人（`Ref «民法».«人»`）であり、一の中間業務報告書又は業務報告書は法第五十二条の二十七の実体
  `«第五十二条の二十七の報告書»` である。作成すべき者、報告書の種類、内閣総理大臣に提出した日は同条の事実であり、
  本条の状況 `«第三十四条の二十四の事実»` はそれを拡張する。規定は銀行持株会社と報告書を受け取る。義務が生ずるかは
  同条の `«第五十二条の二十七_中間業務報告書の提出義務»`・`«第五十二条の二十七_業務報告書の提出義務»`（銀行持株
  会社であつて、その報告書を作成すべき者であり、種類が合うこと）による。旧符号化は一の事業年度の事実の記録に二つの
  報告書の記録を持たせ、報告書の別を本条の列挙で区別していたが、報告書の種類は同条の
  `«第五十二条の二十七の報告書の種類»` による（本条の列挙 `«第三十四条の二十四_報告書の別»` はなくなつた。）。
* 事業年度は法第五十二条の二十六（四月一日から翌年三月三十一日まで）により、開始の年で表し、報告書の事実として問う。
  中間業務報告書の期間の末日は当該事業年度の九月三十日、業務報告書の期間の末日は事業年度の末日
  （`«銀行持株会社の事業年度の末日»`）。作成の区分（中間事業概況書・中間連結財務諸表等）、作成した様式、提出した先
  （行政機関）は報告書の事実である。
* 外国所在銀行持株会社は令第十六条の六の `«外国所在銀行持株会社»` でその人について判断する。期間（三月・六月）は
  本条の定数とする。
* 提出は行政機関への提出であるから、期間の末日が行政機関の休日（令第十五条の二）に当たるときは翌開庁日まで延びる
  （行政機関の休日に関する法律第二条）。国民の祝日の一覧は誰についての事実でもないので規定の引数 `h` とする。
* 様式（別紙様式第十一号・第十二号）は e-Gov に本文データがないので、作成した様式を列挙で問う。
* 報告書を受理する行政機関: 報告書の受理（法第五十二条の二十七第一項の書類の受理）は令第十七条の三第一項第四号の長官
  権限であり、その一の行使は令第十七条の二の実体 `«第十七条の二の長官権限の行使»` である。報告書ごとにその受理の
  行使を事実 `«第三十四条の二十四_報告書の受理»` として問い（行使する長官権限・権限に係る持株会社・金融庁長官の指定は
  令第十七条の二・第十七条の三の事実）、令第十七条の三第一項により主たる事務所の所在地を管轄する財務局長（福岡財務
  支局長）に委任されるときはその者、そうでなければ金融庁長官とする（`«第三十四条の二十四_報告書を受理する行政機関»`）。
  旧符号化は令第十七条の三の記録を本条の事実（主たる事務所の所在、指定の有無）から組み立てていたが、主たる事務所は
  `«破産法».«破産法第五条第一項の営業所の事実».«主たる営業所»` と令第十七条の三の事実により、指定は同条の事実による。
* 本条は報告書の提出先を「金融庁長官等」と名指すので、第一項・第二項・第四項の義務は銀行持株会社が報告書を受理する
  行政機関に対して負い、第五項の審査は同じ行政機関が申請をした銀行持株会社に対して負う。第三項の承認をする者も
  「金融庁長官（…財務局長が当該報告書を受理する場合にあつては、その財務局長…）」であるから同じ行政機関である
  （旧符号化は義務を `Option Deadline` とし、当事者を持たなかつた。）。
* 第三項〜第五項: 延期の承認申請書と延期の承認は実体（`«第三十四条の二十四第四項の承認申請書»`、
  `«第三十四条の二十四第三項の延期の承認»`）である。申請書の提出した日・提出した先・理由書の添付・審査、承認をした
  行政機関・承認を受けた日・延期後の期日は、施行規則第十八条（銀行）・第三十四条の六十四の二十一も同じ文言で用いる
  ので、報告書の種類によらない小さな状況 `«第三十四条の二十四_延期の承認の事実»` に置く。報告書ごとに、やむを得ない
  理由、承認を受けようとすること、提出した承認申請書（すべてを挙げる。）、受けた延期の承認を問う（旧符号化は報告書の
  記録に延期の記録（`«第三十四条の二十四_延期の事実»`、`«第三十四条の二十四_延期の承認»`）を持たせていた。）。
* 「あらかじめ」は延期がなければ提出の期限となる日までとする。延期の承認を受けたときの期限は承認された延期後の期日
  （`.onOrBefore`）。「やむを得ない理由」は判断を要する事項（`status "open"`）。第四項の承認申請書の提出は、承認を
  要する延期の基準となる日に対する `.inAdvanceOf` とし、第五項の審査は期限の定めがないので `.continuing` とする。
* 第一項・第二項の提出期日（`«第三十四条の二十四_提出の期限»`）と作成の要件は、法第五十二条の二十七第二項の委任事項
  （`«銀行法».«第五十二条の二十七_報告書の提出期日»`・`«銀行法».«第五十二条の二十七_報告書の記載事項を記載している»`）
  の一部に答える（defines part）。
-/

open Horei «銀行法»

namespace «銀行法施行規則»

instrument "357M50000040010" "357M50000040010_20260930_508M60000002086" "府省令" "銀行法施行規則"

/-! ## 事実 -/

/-- 第一項・第二項: 報告書を作成する様式（別紙様式。e-Gov に本文データがない。）。 -/
@[provision "34_24/1", term "別紙様式" en "annexed form"]
inductive «第三十四条の二十四_別紙様式» where
  /-- 別紙様式第十一号（中間業務報告書）。 -/
  | «別紙様式第十一号»
  /-- 別紙様式第十二号（業務報告書）。 -/
  | «別紙様式第十二号»
  deriving Repr, DecidableEq

attribute [provision "34_24/1", term "別紙様式第十一号" en "Annexed Form No. 11"] «銀行法施行規則».«第三十四条の二十四_別紙様式».«別紙様式第十一号»
attribute [provision "34_24/2", term "別紙様式第十二号" en "Annexed Form No. 12"] «銀行法施行規則».«第三十四条の二十四_別紙様式».«別紙様式第十二号»

/-- 第四項: 提出の延期の承認を受けるために提出した一の承認申請書。 -/
@[provision "34_24/4", term "承認申請書" en "application for approval", entity]
structure «第三十四条の二十四第四項の承認申請書» where
  deriving Repr, DecidableEq

/-- 第三項: 受けた一の提出の延期の承認。 -/
@[provision "34_24/3", term "承認" en "approval", entity]
structure «第三十四条の二十四第三項の延期の承認» where
  deriving Repr, DecidableEq

/-- 第三項〜第五項: 延期の承認申請書と延期の承認の事実（報告書の種類によらない。施行規則第十八条・第三十四条の
六十四の二十一も用いる。）。 -/
@[provision "34_24", situation]
structure «第三十四条の二十四_延期の承認の事実» where
  /-- 第四項: その承認申請書を提出した日。 -/
  «第三十四条の二十四_承認申請書を提出した日» : Ref «第三十四条の二十四第四項の承認申請書» → Date
  /-- 第四項: その承認申請書を提出した先の行政機関。 -/
  «第三十四条の二十四_承認申請書を提出した先» :
    Ref «第三十四条の二十四第四項の承認申請書» → Ref «国家行政組織法».«行政機関»
  /-- 第四項: その承認申請書に理由書を添付したか。 -/
  «第三十四条の二十四_承認申請書に理由書を添付した» : Ref «第三十四条の二十四第四項の承認申請書» → Bool
  /-- 第五項: その申請について、金融庁長官等が、延期することについてやむを得ないと認められる理由があるかどうかを
  審査したか。 -/
  «第三十四条の二十四_金融庁長官等が延期の理由を審査した» : Ref «第三十四条の二十四第四項の承認申請書» → Bool
  /-- 第三項: その承認をした行政機関。 -/
  «第三十四条の二十四_延期の承認をした者» :
    Ref «第三十四条の二十四第三項の延期の承認» → Ref «国家行政組織法».«行政機関»
  /-- 第三項: その承認を受けた日。 -/
  «第三十四条の二十四_延期の承認を受けた日» : Ref «第三十四条の二十四第三項の延期の承認» → Date
  /-- 第三項: その承認で認められた延期後の提出の期日。 -/
  «第三十四条の二十四_承認された延期後の期日» : Ref «第三十四条の二十四第三項の延期の承認» → Date

attribute [provision "34_24/4", term "承認申請書に理由書を添付して金融庁長官等に提出" actor "銀行持株会社" en "submit the application for approval with a statement of reasons attached to the Commissioner of the Financial Services Agency, etc. (its date)"] «銀行法施行規則».«第三十四条の二十四_延期の承認の事実».«第三十四条の二十四_承認申請書を提出した日»
attribute [provision "34_24/4", term "金融庁長官等に提出" actor "銀行持株会社" en "submit to the Commissioner of the Financial Services Agency, etc. (the authority submitted to)"] «銀行法施行規則».«第三十四条の二十四_延期の承認の事実».«第三十四条の二十四_承認申請書を提出した先»
attribute [provision "34_24/4", term "理由書を添付し" actor "銀行持株会社" en "attach a statement of reasons"] «銀行法施行規則».«第三十四条の二十四_延期の承認の事実».«第三十四条の二十四_承認申請書に理由書を添付した»
attribute [provision "34_24/5", term "やむを得ないと認められる理由があるかどうかを審査" actor "金融庁長官等" en "examine whether there is a reason found to be unavoidable"] «銀行法施行規則».«第三十四条の二十四_延期の承認の事実».«第三十四条の二十四_金融庁長官等が延期の理由を審査した»
attribute [provision "34_24/3", term "金融庁長官（令第十七条の三の規定により当該銀行持株会社の主たる事務所の所在地を管轄する財務局長（当該所在地が福岡財務支局の管轄区域内にある場合にあつては、福岡財務支局長）が当該報告書を受理する場合にあつては、その財務局長又は福岡財務支局長）の承認" en "the approval of the Commissioner of the Financial Services Agency (or of the Director-General of the Local Finance Bureau or Fukuoka Local Finance Branch Bureau that receives the report under Article 17-3 of the Order) (the authority that gave it)"] «銀行法施行規則».«第三十四条の二十四_延期の承認の事実».«第三十四条の二十四_延期の承認をした者»
attribute [provision "34_24/3", term "あらかじめ金融庁長官（令第十七条の三の規定により当該銀行持株会社の主たる事務所の所在地を管轄する財務局長（当該所在地が福岡財務支局の管轄区域内にある場合にあつては、福岡財務支局長）が当該報告書を受理する場合にあつては、その財務局長又は福岡財務支局長）の承認を受け" actor "銀行持株会社" en "obtain the approval of the Commissioner of the Financial Services Agency (or the Local Finance Bureau Director-General receiving the report) in advance (the date it was obtained)"] «銀行法施行規則».«第三十四条の二十四_延期の承認の事実».«第三十四条の二十四_延期の承認を受けた日»
attribute [provision "34_24/3", term "当該提出を延期" en "postpone the said submission (the date postponed to)"] «銀行法施行規則».«第三十四条の二十四_延期の承認の事実».«第三十四条の二十四_承認された延期後の期日»

/-- 第三十四条の二十四: 銀行持株会社の中間業務報告書・業務報告書（法第五十二条の二十七の報告書）の作成・提出・提出の
延期に関する事実（報告書ごと）。法第五十二条の二十七の事実、令第十七条の三の事実（報告書の受理の委任）、金融庁長官
等の事実と延期の承認の事実を拡張する。 -/
@[provision "34_24", situation]
structure «第三十四条の二十四の事実» extends «銀行法施行令».«第十七条の三の事実»,
    «第五十二条の二十七の業務報告書等の事実», «金融庁長官等の事実», «第三十四条の二十四_延期の承認の事実» where
  /-- その報告書に係る事業年度が始まる年（法第五十二条の二十六: その年の四月一日から翌年三月三十一日まで）。 -/
  «第三十四条の二十四_事業年度の開始の年» : Ref «第五十二条の二十七の報告書» → Nat
  /-- 第一項: その中間業務報告書が、事業年度開始の日から当該事業年度の九月三十日までの間の業務及び財産の状況に
  ついて作成されたものであるか。 -/
  «第三十四条の二十四_中間業務報告書が九月三十日までの間の状況についてのものである» :
    Ref «第五十二条の二十七の報告書» → Bool
  /-- 中間事業概況書（業務報告書にあつては事業概況書）に分けて作成したか。 -/
  «第三十四条の二十四_事業概況書に分けて作成した» : Ref «第五十二条の二十七の報告書» → Bool
  /-- 中間連結財務諸表（業務報告書にあつては連結財務諸表）に分けて作成したか。 -/
  «第三十四条の二十四_連結財務諸表に分けて作成した» : Ref «第五十二条の二十七の報告書» → Bool
  /-- その報告書を作成した様式。 -/
  «第三十四条の二十四_作成した様式» : Ref «第五十二条の二十七の報告書» → «第三十四条の二十四_別紙様式»
  /-- その報告書を提出した先の行政機関（提出した場合に限り問う。）。 -/
  «第三十四条の二十四_報告書を提出した先» : Ref «第五十二条の二十七の報告書» → Ref «国家行政組織法».«行政機関»
  /-- その報告書の受理（法第五十二条の二十七第一項の書類の受理という長官権限の一の行使。令第十七条の二の実体）。 -/
  «第三十四条の二十四_報告書の受理» :
    Ref «第五十二条の二十七の報告書» → Ref «銀行法施行令».«第十七条の二の長官権限の行使»
  /-- 第三項: やむを得ない理由によりその報告書を前二項に規定する期間内に提出をすることができないか（判断を要する。）。 -/
  «第三十四条の二十四_やむを得ない理由により期間内に提出をすることができない» :
    Ref «第五十二条の二十七の報告書» → Bool
  /-- 第四項: その報告書の提出について、第三項の規定による承認を受けようとするか。 -/
  «第三十四条の二十四_延期の承認を受けようとする» : Ref «第五十二条の二十七の報告書» → Bool
  /-- 第四項: その報告書の提出の延期の承認を受けるために提出した承認申請書（すべてを挙げる。）。 -/
  «第三十四条の二十四_延期の承認申請書» :
    Ref «第五十二条の二十七の報告書» → List (Ref «第三十四条の二十四第四項の承認申請書»)
  /-- 第三項: その報告書の提出について受けた延期の承認（受けていなければ none）。 -/
  «第三十四条の二十四_受けた延期の承認» :
    Ref «第五十二条の二十七の報告書» → Option (Ref «第三十四条の二十四第三項の延期の承認»)

attribute [provision "34_24/1", term "事業年度開始の日" en "start date of the business year (its year)"] «銀行法施行規則».«第三十四条の二十四の事実».«第三十四条の二十四_事業年度の開始の年»
attribute [provision "34_24/1", term "事業年度開始の日から当該事業年度の九月三十日までの間の業務及び財産の状況について" en "on the status of business and property from the start of the business year to September 30 of that year"] «銀行法施行規則».«第三十四条の二十四の事実».«第三十四条の二十四_中間業務報告書が九月三十日までの間の状況についてのものである»
attribute [provision "34_24/1", term "中間事業概況書" actor "銀行持株会社" en "interim business overview (prepared divided into it)"] «銀行法施行規則».«第三十四条の二十四の事実».«第三十四条の二十四_事業概況書に分けて作成した»
attribute [provision "34_24/1", term "中間連結財務諸表" actor "銀行持株会社" en "interim consolidated financial statements (prepared divided into them)"] «銀行法施行規則».«第三十四条の二十四の事実».«第三十四条の二十四_連結財務諸表に分けて作成した»
attribute [provision "34_24/1", term "別紙様式第十一号により作成し" actor "銀行持株会社" en "prepared by Annexed Form No. 11 (the form used)"] «銀行法施行規則».«第三十四条の二十四の事実».«第三十四条の二十四_作成した様式»
attribute [provision "34_24/1", term "金融庁長官等に提出" actor "銀行持株会社" en "submit to the Commissioner of the Financial Services Agency, etc. (the authority submitted to)"] «銀行法施行規則».«第三十四条の二十四の事実».«第三十四条の二十四_報告書を提出した先»
attribute [provision "34_24/3", term "当該報告書を受理する" en "receives the said report"] «銀行法施行規則».«第三十四条の二十四の事実».«第三十四条の二十四_報告書の受理»
attribute [provision "34_24/3", term "やむを得ない理由により前二項に規定する期間内に中間業務報告書又は業務報告書の提出をすることができない" actor "銀行持株会社" en "is unable, for an unavoidable reason, to submit the interim business report or business report within the period prescribed in the preceding two paragraphs"] «銀行法施行規則».«第三十四条の二十四の事実».«第三十四条の二十四_やむを得ない理由により期間内に提出をすることができない»
attribute [provision "34_24/4", term "前項の規定による承認を受けようとする" actor "銀行持株会社" en "seeks the approval under the preceding paragraph"] «銀行法施行規則».«第三十四条の二十四の事実».«第三十四条の二十四_延期の承認を受けようとする»
attribute [provision "34_24/4", term "承認申請書" actor "銀行持株会社" en "application for approval"] «銀行法施行規則».«第三十四条の二十四の事実».«第三十四条の二十四_延期の承認申請書»
attribute [provision "34_24/3", term "金融庁長官（令第十七条の三の規定により当該銀行持株会社の主たる事務所の所在地を管轄する財務局長（当該所在地が福岡財務支局の管轄区域内にある場合にあつては、福岡財務支局長）が当該報告書を受理する場合にあつては、その財務局長又は福岡財務支局長）の承認を受け" actor "銀行持株会社" en "obtain the approval of the Commissioner of the Financial Services Agency (or the Director-General of the Local Finance Bureau or of the Fukuoka Local Finance Branch Bureau that receives the report)"] «銀行法施行規則».«第三十四条の二十四の事実».«第三十四条の二十四_受けた延期の承認»

/-! ## 共通 -/

/-- 第一項・第二項括弧書: 当該銀行持株会社が外国所在銀行持株会社（令第十六条の六）である。 -/
@[provision "34_24/1", term "外国所在銀行持株会社" en "foreign-located bank holding company"]
def «第三十四条の二十四_外国所在銀行持株会社» (w : «第三十四条の二十四の事実») («銀行持株会社» : Ref «民法».«人») :
    Prop :=
  «銀行法施行令».«外国所在銀行持株会社» w.«to持株会社の事実» «銀行持株会社»

instance (w : «第三十四条の二十四の事実») (p : Ref «民法».«人») :
    Decidable («第三十四条の二十四_外国所在銀行持株会社» w p) := by
  unfold «第三十四条の二十四_外国所在銀行持株会社»; infer_instance

/-- 第一項・第二項: 提出の期間（当該期間又は事業年度の経過後三月以内）。 -/
@[provision "34_24/1", term "経過後三月以内"
    en "within three months after the period (bank holding company business reports)"]
def «第三十四条の二十四_提出期間» : Period := .months 3

/-- 第一項・第二項括弧書: 外国所在銀行持株会社の提出の期間（経過後六月以内）。 -/
@[provision "34_24/1", term "経過後六月以内"
    en "within six months after the period (foreign-located bank holding company business reports)"]
def «第三十四条の二十四_外国所在銀行持株会社の提出期間» : Period := .months 6

/-- 第一項: 当該期間（事業年度開始の日から当該事業年度の九月三十日までの間）の末日（九月三十日）。第二項: 事業年度の
末日（法第五十二条の二十六）。報告書の種類による。 -/
@[provision "34_24/1", term "当該期間" context "当該期間経過後三月以内（" en "the said period (its last day; for business reports, the business year)"]
def «第三十四条の二十四_期間の末日» (w : «第三十四条の二十四の事実») («報告書» : Ref «第五十二条の二十七の報告書») :
    Date :=
  match w.«第五十二条の二十七_報告書の種類» «報告書» with
  | .«中間業務報告書» => ⟨w.«第三十四条の二十四_事業年度の開始の年» «報告書», 9, 30⟩
  | .«業務報告書» => «銀行持株会社の事業年度の末日» (w.«第三十四条の二十四_事業年度の開始の年» «報告書»)

/-- 第三項: 前二項に規定する期間の最終日（延期がなければ提出の期限となる日。期間の経過後三月（外国所在銀行持株会社は
六月）の末日。行政機関の休日（令第十五条の二）に当たるときはその翌日以後の最初の休日でない日。行政機関の休日に関する
法律第二条）。 -/
@[provision "34_24/3", term "前二項に規定する期間" en "the period prescribed in the preceding two paragraphs (its last day)"]
def «第三十四条の二十四_期間内の最終日» (h : «民法».«国民の祝日に関する法律の休日の一覧»)
    (w : «第三十四条の二十四の事実») («銀行持株会社» : Ref «民法».«人») («報告書» : Ref «第五十二条の二十七の報告書») :
    Date :=
  let p := if «第三十四条の二十四_外国所在銀行持株会社» w «銀行持株会社» then
      «第三十四条の二十四_外国所在銀行持株会社の提出期間»
    else «第三十四条の二十四_提出期間»
  let e := «民法».«期間の末日»
    { «期間» := p, «期間の初日» := «第三十四条の二十四_期間の末日» w «報告書», «午前零時から始まる» := false }
  Date.rollForward e (((List.range 40).map e.addDays).filter («銀行法施行令».«第十五条の二_行政機関の休日» h ·)) true

/-- 第三項（令第十七条の三第一項第四号）: その報告書の受理の行使が、当該銀行持株会社に係る法第五十二条の二十七第一項の
書類の受理である。 -/
@[provision "34_24/3", term "当該報告書を受理する" en "receives the said report"]
def «第三十四条の二十四_当該報告書の受理である» (w : «第三十四条の二十四の事実») («銀行持株会社» : Ref «民法».«人»)
    («報告書» : Ref «第五十二条の二十七の報告書») : Prop :=
  w.«第十七条の二_行使する長官権限» (w.«第三十四条の二十四_報告書の受理» «報告書») =
      «第五十二条の二十七の報告書の受理の権限» ∧
    w.«第十七条の三_権限に係る持株会社» (w.«第三十四条の二十四_報告書の受理» «報告書») = «銀行持株会社»

instance (w : «第三十四条の二十四の事実») (p : Ref «民法».«人») (r : Ref «第五十二条の二十七の報告書») :
    Decidable («第三十四条の二十四_当該報告書の受理である» w p r) := by
  unfold «第三十四条の二十四_当該報告書の受理である»; infer_instance

/-- 第三項: 令第十七条の三の規定により当該銀行持株会社の主たる事務所の所在地を管轄する財務局長（当該所在地が福岡財務
支局の管轄区域内にある場合にあつては、福岡財務支局長）が当該報告書を受理する場合はその者、そうでなければ金融庁長官
（報告書を受理する行政機関。第一項・第二項・第四項の提出先、第三項の承認をする者、第五項の審査をする者）。 -/
@[provision "34_24/3", term "金融庁長官（令第十七条の三の規定により当該銀行持株会社の主たる事務所の所在地を管轄する財務局長（当該所在地が福岡財務支局の管轄区域内にある場合にあつては、福岡財務支局長）が当該報告書を受理する場合にあつては、その財務局長又は福岡財務支局長）"
    en "the Commissioner of the Financial Services Agency (where the Director-General of the Local Finance Bureau with jurisdiction over the location of the principal office of the bank holding company (or of the Fukuoka Local Finance Branch Bureau) receives the report under Article 17-3 of the Order, that Director-General)"]
def «第三十四条の二十四_報告書を受理する行政機関» (w : «第三十四条の二十四の事実») («銀行持株会社» : Ref «民法».«人»)
    («報告書» : Ref «第五十二条の二十七の報告書») («判断の日» : Date) : Ref «国家行政組織法».«行政機関» :=
  if «第三十四条の二十四_当該報告書の受理である» w «銀行持株会社» «報告書» then
    match «銀行法施行令».«第十七条の三第一項_委任を受けた財務局長等» w.«to第十七条の三の事実»
        w.«to第十六条の二の事実»
        (w.«第十七条の二_行使する長官権限» (w.«第三十四条の二十四_報告書の受理» «報告書»)) «銀行持株会社» «判断の日» with
    | some o => o
    | none => «金融庁設置法».«金融庁長官»
  else «金融庁設置法».«金融庁長官»

/-- 第三項: 当該銀行持株会社の主たる事務所の所在地（令第十七条の三第六項の主たる事務所。主たる事務所がなければ
none）。 -/
@[provision "34_24/3", term "主たる事務所の所在地" en "location of the principal office"]
def «第三十四条の二十四第三項_主たる事務所の所在地» (w : «第三十四条の二十四の事実») («銀行持株会社» : Ref «民法».«人») :
    Option «商法».«所在地» :=
  («銀行法施行令».«第十七条の三_主たる事務所» w.«to第十七条の三の事実» «銀行持株会社»).map w.«営業所の所在地»


/-- 第一項: 報告書を期限 d 内に金融庁長官等に提出した。 -/
@[provision "34_24/1", term "当該期間経過後三月以内（外国所在銀行持株会社にあつては、当該期間経過後六月以内）に金融庁長官等に提出" actor "銀行持株会社"
    en "submit to the Commissioner of the Financial Services Agency, etc. within three months (six months for a foreign-located bank holding company) after the said period"]
def «第三十四条の二十四_期限内に金融庁長官等に提出した» (w : «第三十四条の二十四の事実»)
    («報告書» : Ref «第五十二条の二十七の報告書») (d : Deadline) : Prop :=
  (∃ f ∈ (w.«第五十二条の二十七_報告書を内閣総理大臣に提出した日» «報告書»).toList, d.metBy f false = true) ∧
    «金融庁長官等» w.«to金融庁長官等の事実» (w.«第三十四条の二十四_報告書を提出した先» «報告書»)

instance (w : «第三十四条の二十四の事実») (r : Ref «第五十二条の二十七の報告書») (d : Deadline) :
    Decidable («第三十四条の二十四_期限内に金融庁長官等に提出した» w r d) := by
  unfold «第三十四条の二十四_期限内に金融庁長官等に提出した»; infer_instance

/-! ## 第三項 延期 -/

/-- 第三項: やむを得ない理由により前二項に規定する期間内にその報告書の提出をすることができない（判断を要する。）。 -/
@[provision "34_24/3", term "やむを得ない理由"
    en "unavoidable reason (postponement of bank holding company business reports)" status "open"]
def «第三十四条の二十四第三項_やむを得ない理由» (w : «第三十四条の二十四の事実»)
    («報告書» : Ref «第五十二条の二十七の報告書») : Prop :=
  w.«第三十四条の二十四_やむを得ない理由により期間内に提出をすることができない» «報告書» = true

instance (w : «第三十四条の二十四の事実») (r : Ref «第五十二条の二十七の報告書») :
    Decidable («第三十四条の二十四第三項_やむを得ない理由» w r) := by
  unfold «第三十四条の二十四第三項_やむを得ない理由»; infer_instance

/-- 第三項: 銀行持株会社は、やむを得ない理由により前二項に規定する期間内に報告書の提出をすることができない場合には、
あらかじめ（延期がなければ前二項の期間内に提出すべき最終日までに）報告書を受理する行政機関の承認を受けて、当該提出を
延期することができる。延期することができるときは、承認された延期後の期日。 -/
@[provision "34_24/3", term "銀行持株会社は、やむを得ない理由により前二項に規定する期間内に中間業務報告書又は業務報告書の提出をすることができない場合には、あらかじめ金融庁長官（令第十七条の三の規定により当該銀行持株会社の主たる事務所の所在地を管轄する財務局長（当該所在地が福岡財務支局の管轄区域内にある場合にあつては、福岡財務支局長）が当該報告書を受理する場合にあつては、その財務局長又は福岡財務支局長）の承認を受けて、当該提出を延期することができる" actor "銀行持株会社"
    en "a bank holding company that is unable, for an unavoidable reason, to submit the interim business report or business report within the period prescribed in the preceding two paragraphs may postpone the submission with the prior approval of the Commissioner of the Financial Services Agency (or the Director-General of the Local Finance Bureau or of the Fukuoka Local Finance Branch Bureau that receives the report)"]
def «第三十四条の二十四第三項_延期後の期日» (h : «民法».«国民の祝日に関する法律の休日の一覧»)
    (w : «第三十四条の二十四の事実») («銀行持株会社» : Ref «民法».«人») («報告書» : Ref «第五十二条の二十七の報告書») («判断の日» : Date) :
    Option Date :=
  if «第五十二条の二十七_銀行持株会社である» w.«to第五十二条の二十七の業務報告書等の事実» «銀行持株会社» ∧
      w.«第五十二条の二十七_報告書を作成する者» «報告書» = «銀行持株会社» ∧
      «第三十四条の二十四第三項_やむを得ない理由» w «報告書» then
    match w.«第三十四条の二十四_受けた延期の承認» «報告書» with
    | some a =>
      if w.«第三十四条の二十四_延期の承認をした者» a =
            «第三十四条の二十四_報告書を受理する行政機関» w «銀行持株会社» «報告書» «判断の日» ∧
          w.«第三十四条の二十四_延期の承認を受けた日» a ≤
            «第三十四条の二十四_期間内の最終日» h w «銀行持株会社» «報告書» then
        some (w.«第三十四条の二十四_承認された延期後の期日» a)
      else none
    | none => none
  else none

/-! ## 第一項・第二項 提出の期限 -/

/-- 第一項・第二項（第三項の延期を含む。）: 報告書の提出の期限。延期の承認を受けたときは延期後の期日まで、そうでなければ
期間の経過後三月（外国所在銀行持株会社は六月）以内（行政機関の休日による繰延べ後の日まで）。 -/
@[provision "34_24/1", term "当該期間経過後三月以内（外国所在銀行持株会社にあつては、当該期間経過後六月以内）"
    en "within three months (six months for a foreign-located bank holding company) after the said period (submission deadline)", defines part «銀行法».«第五十二条の二十七_報告書の提出期日»]
def «第三十四条の二十四_提出の期限» (h : «民法».«国民の祝日に関する法律の休日の一覧»)
    (w : «第三十四条の二十四の事実») («報告書» : Ref «第五十二条の二十七の報告書») («判断の日» : Date) : Date :=
  let «銀行持株会社» := w.«第五十二条の二十七_報告書を作成する者» «報告書»
  match «第三十四条の二十四第三項_延期後の期日» h w «銀行持株会社» «報告書» «判断の日» with
  | some e => e
  | none => «第三十四条の二十四_期間内の最終日» h w «銀行持株会社» «報告書»

/-! ## 第一項 中間業務報告書 -/

/-- 第一項: 中間業務報告書は、事業年度開始の日から当該事業年度の九月三十日までの間の業務及び財産の状況について、
中間事業概況書、中間連結財務諸表に分けて、別紙様式第十一号により作成する。 -/
@[provision "34_24/1", term "事業年度開始の日から当該事業年度の九月三十日までの間の業務及び財産の状況について、中間事業概況書、中間連結財務諸表に分けて、別紙様式第十一号により作成し" actor "銀行持株会社"
    en "prepared on the status of business and property from the start of the business year to September 30 of that year, divided into the interim business overview and interim consolidated financial statements, by Annexed Form No. 11", defines part «銀行法».«第五十二条の二十七_報告書の記載事項を記載している»]
def «第三十四条の二十四第一項_作成の要件を満たす» (w : «第三十四条の二十四の事実»)
    («報告書» : Ref «第五十二条の二十七の報告書») : Prop :=
  w.«第三十四条の二十四_中間業務報告書が九月三十日までの間の状況についてのものである» «報告書» = true ∧
  w.«第三十四条の二十四_事業概況書に分けて作成した» «報告書» = true ∧
  w.«第三十四条の二十四_連結財務諸表に分けて作成した» «報告書» = true ∧
  w.«第三十四条の二十四_作成した様式» «報告書» = .«別紙様式第十一号»

instance (w : «第三十四条の二十四の事実») (r : Ref «第五十二条の二十七の報告書») :
    Decidable («第三十四条の二十四第一項_作成の要件を満たす» w r) := by
  unfold «第三十四条の二十四第一項_作成の要件を満たす»; infer_instance

/-- 第一項: 銀行持株会社は、中間業務報告書を作成し、当該期間経過後三月以内（外国所在銀行持株会社にあつては六月以内）に
金融庁長官等に提出しなければならない（第三項の延期の承認を受けたときは延期後の期日まで）。法第五十二条の二十七の
中間業務報告書の提出義務が生ずるとき、報告書を受理する行政機関に対して負う。 -/
@[provision "34_24/1", term "法第五十二条の二十七第一項の規定による中間業務報告書は、事業年度開始の日から当該事業年度の九月三十日までの間の業務及び財産の状況について、中間事業概況書、中間連結財務諸表に分けて、別紙様式第十一号により作成し、当該期間経過後三月以内（外国所在銀行持株会社にあつては、当該期間経過後六月以内）に金融庁長官等に提出しなければならない" actor "銀行持株会社"
    en "the interim business report under Article 52-27(1) of the Act must be prepared on the status of business and property from the start of the business year to September 30, divided into the interim business overview and interim consolidated financial statements, by Annexed Form No. 11, and submitted to the Commissioner of the Financial Services Agency, etc. within three months (six months for a foreign-located bank holding company) after the said period"]
def «第三十四条の二十四第一項_提出義務» (h : «民法».«国民の祝日に関する法律の休日の一覧»)
    (w : «第三十四条の二十四の事実») («銀行持株会社» : Ref «民法».«人») («報告書» : Ref «第五十二条の二十七の報告書») («判断の日» : Date) :
    Option (Duty «民法».«人» «国家行政組織法».«行政機関») :=
  if («第五十二条の二十七_中間業務報告書の提出義務» w.«to第五十二条の二十七の業務報告書等の事実» «銀行持株会社»
      «報告書»).isSome = true then
    some { obligor := .person «銀行持株会社»
           owedTo := .organ («第三十四条の二十四_報告書を受理する行政機関» w «銀行持株会社» «報告書» «判断の日»)
           deadline := match «第三十四条の二十四第三項_延期後の期日» h w «銀行持株会社» «報告書» «判断の日» with
             | some e => .onOrBefore e
             | none => .between ((«第三十四条の二十四_期間の末日» w «報告書»).addDays 1)
                 («第三十四条の二十四_提出の期限» h w «報告書» «判断の日») }
  else none

/-- 第一項の義務を果たした（義務が生じない場合を含む。）。 -/
@[provision "34_24/1"]
def «第三十四条の二十四第一項_提出義務を満たす» (h : «民法».«国民の祝日に関する法律の休日の一覧»)
    (w : «第三十四条の二十四の事実») («銀行持株会社» : Ref «民法».«人») («報告書» : Ref «第五十二条の二十七の報告書») («判断の日» : Date) :
    Prop :=
  ∀ d ∈ («第三十四条の二十四第一項_提出義務» h w «銀行持株会社» «報告書» «判断の日»).toList,
    «第三十四条の二十四第一項_作成の要件を満たす» w «報告書» ∧
    «第三十四条の二十四_期限内に金融庁長官等に提出した» w «報告書» d.deadline

instance (h : «民法».«国民の祝日に関する法律の休日の一覧») (w : «第三十四条の二十四の事実»)
    (p : Ref «民法».«人») (r : Ref «第五十二条の二十七の報告書») (d : Date) :
    Decidable («第三十四条の二十四第一項_提出義務を満たす» h w p r d) := by
  unfold «第三十四条の二十四第一項_提出義務を満たす»; infer_instance

/-! ## 第二項 業務報告書 -/

/-- 第二項: 業務報告書は、事業概況書、連結財務諸表に分けて、別紙様式第十二号により作成する。 -/
@[provision "34_24/2", term "事業概況書、連結財務諸表に分けて、別紙様式第十二号により作成し" actor "銀行持株会社"
    en "prepared divided into the business overview and consolidated financial statements, by Annexed Form No. 12", defines part «銀行法».«第五十二条の二十七_報告書の記載事項を記載している»]
def «第三十四条の二十四第二項_作成の要件を満たす» (w : «第三十四条の二十四の事実»)
    («報告書» : Ref «第五十二条の二十七の報告書») : Prop :=
  w.«第三十四条の二十四_事業概況書に分けて作成した» «報告書» = true ∧
  w.«第三十四条の二十四_連結財務諸表に分けて作成した» «報告書» = true ∧
  w.«第三十四条の二十四_作成した様式» «報告書» = .«別紙様式第十二号»

instance (w : «第三十四条の二十四の事実») (r : Ref «第五十二条の二十七の報告書») :
    Decidable («第三十四条の二十四第二項_作成の要件を満たす» w r) := by
  unfold «第三十四条の二十四第二項_作成の要件を満たす»; infer_instance

/-- 第二項: 銀行持株会社は、業務報告書を作成し、事業年度経過後三月以内（外国所在銀行持株会社にあつては六月以内）に
金融庁長官等に提出しなければならない（第三項の延期の承認を受けたときは延期後の期日まで）。 -/
@[provision "34_24/2", term "法第五十二条の二十七第一項の規定による業務報告書は、事業概況書、連結財務諸表に分けて、別紙様式第十二号により作成し、事業年度経過後三月以内（外国所在銀行持株会社にあつては、事業年度経過後六月以内）に金融庁長官等に提出しなければならない" actor "銀行持株会社"
    en "the business report under Article 52-27(1) of the Act must be prepared divided into the business overview and consolidated financial statements, by Annexed Form No. 12, and submitted to the Commissioner of the Financial Services Agency, etc. within three months (six months for a foreign-located bank holding company) after the end of the business year"]
def «第三十四条の二十四第二項_提出義務» (h : «民法».«国民の祝日に関する法律の休日の一覧»)
    (w : «第三十四条の二十四の事実») («銀行持株会社» : Ref «民法».«人») («報告書» : Ref «第五十二条の二十七の報告書») («判断の日» : Date) :
    Option (Duty «民法».«人» «国家行政組織法».«行政機関») :=
  if («第五十二条の二十七_業務報告書の提出義務» w.«to第五十二条の二十七の業務報告書等の事実» «銀行持株会社»
      «報告書»).isSome = true then
    some { obligor := .person «銀行持株会社»
           owedTo := .organ («第三十四条の二十四_報告書を受理する行政機関» w «銀行持株会社» «報告書» «判断の日»)
           deadline := match «第三十四条の二十四第三項_延期後の期日» h w «銀行持株会社» «報告書» «判断の日» with
             | some e => .onOrBefore e
             | none => .between ((«第三十四条の二十四_期間の末日» w «報告書»).addDays 1)
                 («第三十四条の二十四_提出の期限» h w «報告書» «判断の日») }
  else none

/-- 第二項の義務を果たした（義務が生じない場合を含む。）。 -/
@[provision "34_24/2"]
def «第三十四条の二十四第二項_提出義務を満たす» (h : «民法».«国民の祝日に関する法律の休日の一覧»)
    (w : «第三十四条の二十四の事実») («銀行持株会社» : Ref «民法».«人») («報告書» : Ref «第五十二条の二十七の報告書») («判断の日» : Date) :
    Prop :=
  ∀ d ∈ («第三十四条の二十四第二項_提出義務» h w «銀行持株会社» «報告書» «判断の日»).toList,
    «第三十四条の二十四第二項_作成の要件を満たす» w «報告書» ∧
    «第三十四条の二十四_期限内に金融庁長官等に提出した» w «報告書» d.deadline

instance (h : «民法».«国民の祝日に関する法律の休日の一覧») (w : «第三十四条の二十四の事実»)
    (p : Ref «民法».«人») (r : Ref «第五十二条の二十七の報告書») (d : Date) :
    Decidable («第三十四条の二十四第二項_提出義務を満たす» h w p r d) := by
  unfold «第三十四条の二十四第二項_提出義務を満たす»; infer_instance

/-! ## 第四項 承認申請書 -/

/-- 第四項: 銀行持株会社が、その報告書の提出について前項の規定による承認を受けようとする。 -/
@[provision "34_24/4", term "銀行持株会社は、前項の規定による承認を受けようとするとき" actor "銀行持株会社"
    en "a bank holding company seeks the approval under the preceding paragraph"]
def «第三十四条の二十四第四項_承認を受けようとする» (w : «第三十四条の二十四の事実») («銀行持株会社» : Ref «民法».«人»)
    («報告書» : Ref «第五十二条の二十七の報告書») : Prop :=
  «第五十二条の二十七_銀行持株会社である» w.«to第五十二条の二十七の業務報告書等の事実» «銀行持株会社» ∧
  w.«第五十二条の二十七_報告書を作成する者» «報告書» = «銀行持株会社» ∧
  w.«第三十四条の二十四_延期の承認を受けようとする» «報告書» = true

instance (w : «第三十四条の二十四の事実») (p : Ref «民法».«人») (r : Ref «第五十二条の二十七の報告書») :
    Decidable («第三十四条の二十四第四項_承認を受けようとする» w p r) := by
  unfold «第三十四条の二十四第四項_承認を受けようとする»; infer_instance

/-- 第四項: 銀行持株会社は、前項の規定による承認を受けようとするときは、承認申請書に理由書を添付して金融庁長官等に
提出しなければならない（前項の「あらかじめ」により、延期がなければ提出の期限となる日までに、報告書を受理する行政機関
に対して）。 -/
@[provision "34_24/4", term "銀行持株会社は、前項の規定による承認を受けようとするときは、承認申請書に理由書を添付して金融庁長官等に提出しなければならない" actor "銀行持株会社"
    en "a bank holding company seeking the approval under the preceding paragraph must submit an application for approval with a statement of reasons attached to the Commissioner of the Financial Services Agency, etc."]
def «第三十四条の二十四第四項_承認申請義務» (h : «民法».«国民の祝日に関する法律の休日の一覧»)
    (w : «第三十四条の二十四の事実») («銀行持株会社» : Ref «民法».«人») («報告書» : Ref «第五十二条の二十七の報告書») («判断の日» : Date) :
    Option (Duty «民法».«人» «国家行政組織法».«行政機関») :=
  if «第三十四条の二十四第四項_承認を受けようとする» w «銀行持株会社» «報告書» then
    some { obligor := .person «銀行持株会社»
           owedTo := .organ («第三十四条の二十四_報告書を受理する行政機関» w «銀行持株会社» «報告書» «判断の日»)
           deadline := .inAdvanceOf («第三十四条の二十四_期間内の最終日» h w «銀行持株会社» «報告書») }
  else none

/-- 第四項の義務を果たした: あらかじめ、理由書を添付した承認申請書を金融庁長官等に提出した（義務が生じない場合を
含む。）。 -/
@[provision "34_24/4"]
def «第三十四条の二十四第四項_承認申請義務を満たす» (h : «民法».«国民の祝日に関する法律の休日の一覧»)
    (w : «第三十四条の二十四の事実») («銀行持株会社» : Ref «民法».«人») («報告書» : Ref «第五十二条の二十七の報告書») («判断の日» : Date) :
    Prop :=
  ∀ d ∈ («第三十四条の二十四第四項_承認申請義務» h w «銀行持株会社» «報告書» «判断の日»).toList,
    ∃ a ∈ w.«第三十四条の二十四_延期の承認申請書» «報告書»,
      d.deadline.metBy (w.«第三十四条の二十四_承認申請書を提出した日» a) false = true ∧
      «金融庁長官等» w.«to金融庁長官等の事実» (w.«第三十四条の二十四_承認申請書を提出した先» a) ∧
      w.«第三十四条の二十四_承認申請書に理由書を添付した» a = true

instance (h : «民法».«国民の祝日に関する法律の休日の一覧») (w : «第三十四条の二十四の事実»)
    (p : Ref «民法».«人») (r : Ref «第五十二条の二十七の報告書») (d : Date) :
    Decidable («第三十四条の二十四第四項_承認申請義務を満たす» h w p r d) := by
  unfold «第三十四条の二十四第四項_承認申請義務を満たす»; infer_instance

/-! ## 第五項 審査 -/

/-- 第五項: 前項の規定による承認の申請があつた（承認を受けようとする銀行持株会社が、その報告書について承認申請書を
金融庁長官等に提出した。）。 -/
@[provision "34_24/5", term "前項の規定による承認の申請があつた"
    en "an application for the approval under the preceding paragraph has been filed"]
def «第三十四条の二十四第五項_承認の申請があつた» (w : «第三十四条の二十四の事実») («銀行持株会社» : Ref «民法».«人»)
    («報告書» : Ref «第五十二条の二十七の報告書») («承認申請書» : Ref «第三十四条の二十四第四項の承認申請書») : Prop :=
  «第三十四条の二十四第四項_承認を受けようとする» w «銀行持株会社» «報告書» ∧
  «承認申請書» ∈ w.«第三十四条の二十四_延期の承認申請書» «報告書» ∧
  «金融庁長官等» w.«to金融庁長官等の事実» (w.«第三十四条の二十四_承認申請書を提出した先» «承認申請書»)

instance (w : «第三十四条の二十四の事実») (p : Ref «民法».«人») (r : Ref «第五十二条の二十七の報告書»)
    (a : Ref «第三十四条の二十四第四項の承認申請書») :
    Decidable («第三十四条の二十四第五項_承認の申請があつた» w p r a) := by
  unfold «第三十四条の二十四第五項_承認の申請があつた»; infer_instance

/-- 第五項: 金融庁長官等は、前項の規定による承認の申請があつたときは、当該申請をした銀行持株会社が報告書の提出を延期
することについてやむを得ないと認められる理由（第三項の `«第三十四条の二十四第三項_やむを得ない理由»`）があるかどうかを
審査するものとする（期限の定めがない。報告書を受理する行政機関が、申請をした銀行持株会社に対して負う。）。 -/
@[provision "34_24/5", term "金融庁長官等は、前項の規定による承認の申請があつたときは、当該申請をした銀行持株会社が中間業務報告書又は業務報告書の提出を延期することについてやむを得ないと認められる理由があるかどうかを審査するものとする" actor "金融庁長官等"
    en "when an application for the approval has been filed, the Commissioner of the Financial Services Agency, etc. is to examine whether there is a reason found to be unavoidable for the applicant bank holding company to postpone submission of the interim business report or business report"]
def «第三十四条の二十四第五項_審査義務» (w : «第三十四条の二十四の事実») («銀行持株会社» : Ref «民法».«人»)
    («報告書» : Ref «第五十二条の二十七の報告書») («承認申請書» : Ref «第三十四条の二十四第四項の承認申請書») («判断の日» : Date) :
    Option (Duty «民法».«人» «国家行政組織法».«行政機関») :=
  if «第三十四条の二十四第五項_承認の申請があつた» w «銀行持株会社» «報告書» «承認申請書» then
    some { obligor := .organ («第三十四条の二十四_報告書を受理する行政機関» w «銀行持株会社» «報告書» «判断の日»)
           owedTo := .person «銀行持株会社»
           deadline := .continuing }
  else none

/-- 第五項の義務を果たした（義務が生じない場合を含む。）。 -/
@[provision "34_24/5"]
def «第三十四条の二十四第五項_審査義務を満たす» (w : «第三十四条の二十四の事実») («銀行持株会社» : Ref «民法».«人»)
    («報告書» : Ref «第五十二条の二十七の報告書») («承認申請書» : Ref «第三十四条の二十四第四項の承認申請書») («判断の日» : Date) : Prop :=
  ∀ _d ∈ («第三十四条の二十四第五項_審査義務» w «銀行持株会社» «報告書» «承認申請書» «判断の日»).toList,
    w.«第三十四条の二十四_金融庁長官等が延期の理由を審査した» «承認申請書» = true

instance (w : «第三十四条の二十四の事実») (p : Ref «民法».«人») (r : Ref «第五十二条の二十七の報告書»)
    (a : Ref «第三十四条の二十四第四項の承認申請書») (d : Date) :
    Decidable («第三十四条の二十四第五項_審査義務を満たす» w p r a d) := by
  unfold «第三十四条の二十四第五項_審査義務を満たす»; infer_instance

end «銀行法施行規則»
