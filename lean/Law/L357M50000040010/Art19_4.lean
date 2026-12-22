import Horei
import Law.L323AC0000000120.Organs
import Law.L132AC0000000048.Offices
import Law.L411AC0000000095.Organs
import Law.L356AC0000000059.Art2
import Law.L356AC0000000059.Art47
import Law.L357M50000040010.Art5
import Law.L357M50000040010.Art13_2

/-! # 銀行法施行規則 第十九条の四（縦覧書類の縦覧の期間、開始の延期、電磁的記録の措置）

縦覧書類の定義と縦覧の開始期限及び継続（第一項）、やむを得ない理由による縦覧の開始の延期の承認
（第二項）、承認申請書の提出（第三項）、金融庁長官等の審査（第四項）、法第二十一条第四項の内閣府令で
定める措置（第五項）を符号化する。

* 法第二十条・第二十一条及び施行規則第十九条の二は未符号化であり、各規定により作成した書面であるかは
  書面の種類の列挙として問う。電磁的記録で作成されたものも同じ種類の書面に含める。
* 縦覧は一の中間事業年度又は事業年度ごとに判断する。「経過後四月（六月）以内」は当該期間の末日の翌日
  から起算し（`Period.lastDay`）、行政機関への届出ではないので休日による繰延べはない。
* 延期の承認（第二項）は、やむを得ない理由（判断を要する語、入力）があり、第一項の期間の末日まで
  （あらかじめ）に、承認をする者の承認を受けたときに限り効力を持ち、縦覧の開始の期限は承認された期限までとなる。
* 第三項の承認申請書の提出は、受けようとする承認そのものの申請であり、本文に期限の定めがないので
  `Deadline.continuing` とする（承認を第一項の期間の末日まで（あらかじめ）に受けなければならないことは第二項の
  延期の要件として判断する。）。第四項の審査にも期限の定めがないので `Deadline.continuing` とする。
* 第一項後段の「翌中間事業年度及び翌事業年度に係る縦覧書類の縦覧を開始するまでの間」縦覧に供し続ける
  義務は `Deadline.continuing` とし、供し続けたかは入力とする。

読み方（関係による符号化。`Horei.Relation`）:

* 銀行は人（`Ref «民法».«人»`）であり、規定はその者を `«銀行»` として受け取る。銀行であるかは法第二条の
  `«銀行法».«銀行»`、外国銀行支店（法第四十七条第二項により一の銀行とみなされる者）であるかは施行規則
  第十三条の二の `«外国銀行支店»` で判断する（旧符号化は法第四十九条の届出をする者の記録を持たせていた。）。
* その銀行の一の中間事業年度又は事業年度は実体（`«第十九条の四の中間事業年度又は事業年度»`）であり、
  末日、作成した書面、縦覧に供した書面、縦覧を開始した日などはその期間の事実である。
* 延期の承認と承認申請書はそれぞれ実体（`«第十九条の四の延期の承認»`、`«第十九条の四の承認申請書»`）であり、
  その期間について受けた承認・提出した申請書をすべて挙げる。承認をした行政機関・申請書を提出した先は
  `Ref «国家行政組織法».«行政機関»` である（旧符号化は一の記録と `«金融庁長官等の別»` の列挙であつた。）。
* 第二項括弧書の承認をする者は、金融庁長官の指定する銀行（銀行についての事実。金融庁長官が指定する。）は
  金融庁長官、その他の銀行は本店（主たる営業所。`«商法».«主たる営業所»`）の所在地を管轄する財務局長
  （福岡財務支局の管轄区域内にあつては福岡財務支局長）である。財務局の管轄区域（財務省設置法・財務省組織規則）
  は未符号化で共通の定めがないので、所在地から財務局長を定める外部の定義（`status "external"`）を本条に置く
  （共通の場所に移すべきもの。`«商法».«所在地»` に滋賀県がないため、滋賀県は表せない。）。
* 「金融庁長官等」は施行規則第五条の `«金融庁長官等»` による。第三項の提出義務は、承認をする者に対して負う。
  第四項の審査義務は、承認申請書の提出を受けた金融庁長官等が、申請をした銀行に対して負う。
* 第五項は法第二十一条第四項の措置の定義とし、営業所においてとつた措置が紙面又は映像面に表示する方法による
  か（`Bool`）は同項の符号化が営業所の事実として問う。
-/

open Horei «銀行法»

namespace «銀行法施行規則»

instrument "357M50000040010" "357M50000040010_20260930_508M60000002086" "府省令" "銀行法施行規則"

/-! ## 事実 -/

/-- 第一項: 縦覧に係る書面の種類（電磁的記録をもつて作成されたものを含む。）。 -/
@[provision "19_4/1", term "書面" en "document"]
inductive «第十九条の四の書面の種類» where
  /-- 法第二十条第一項の規定により作成した書面（中間貸借対照表等及び貸借対照表等）。 -/
  | «法第二十条第一項の書面»
  /-- 法第二十条第二項の規定により作成した書面（中間連結貸借対照表等及び連結貸借対照表等）。 -/
  | «法第二十条第二項の書面»
  /-- 法第二十一条第一項の規定により作成した書面（説明書類）。 -/
  | «法第二十一条第一項の書面»
  /-- 法第二十一条第二項の規定により作成した書面（連結して記載した説明書類）。 -/
  | «法第二十一条第二項の書面»
  /-- 第十九条の二第三項に規定する書面（外国銀行支店）。 -/
  | «第十九条の二第三項の書面»
  /-- 第十九条の二第四項に規定する書面（外国銀行支店）。 -/
  | «第十九条の二第四項の書面»
  deriving Repr, DecidableEq
attribute [provision "19_4/1", term "法第二十条第一項" en "Article 20(1) of the Act"] «銀行法施行規則».«第十九条の四の書面の種類».«法第二十条第一項の書面»
attribute [provision "19_4/1", term "第二項" context "第一項又は第二項及び" en "paragraph (2) (of Article 20 of the Act)"] «銀行法施行規則».«第十九条の四の書面の種類».«法第二十条第二項の書面»
attribute [provision "19_4/1", term "法第二十一条第一項" en "Article 21(1) of the Act"] «銀行法施行規則».«第十九条の四の書面の種類».«法第二十一条第一項の書面»
attribute [provision "19_4/1", term "第二項" context "第一項又は第二項の規定" en "paragraph (2) (of Article 21 of the Act)"] «銀行法施行規則».«第十九条の四の書面の種類».«法第二十一条第二項の書面»
attribute [provision "19_4/1", term "第十九条の二第三項" en "Article 19-2(3)"] «銀行法施行規則».«第十九条の四の書面の種類».«第十九条の二第三項の書面»
attribute [provision "19_4/1", term "第四項" en "paragraph (4) (of Article 19-2)"] «銀行法施行規則».«第十九条の四の書面の種類».«第十九条の二第四項の書面»

/-- 第一項: 銀行の一の中間事業年度又は事業年度（その期間に係る縦覧書類の縦覧を判断する。）。 -/
@[provision "19_4/1", term "中間事業年度及び事業年度" en "interim business year and business year", entity]
structure «第十九条の四の中間事業年度又は事業年度» where
  deriving Repr, DecidableEq

/-- 第二項: 縦覧の開始の延期についての一の承認。 -/
@[provision "19_4/2", term "承認" en "approval", entity]
structure «第十九条の四の延期の承認» where
  deriving Repr, DecidableEq

/-- 第三項: 縦覧の開始の延期の承認を受けるために提出した一の承認申請書。 -/
@[provision "19_4/3", term "承認申請書" en "written application for approval", entity]
structure «第十九条の四の承認申請書» where
  deriving Repr, DecidableEq

/-- 第十九条の四の判断に必要な、銀行（外国銀行支店を含む。）、金融庁長官等及び縦覧に関する事実。 -/
@[provision "19_4", situation]
structure «第十九条の四の事実» extends «第四十七条の外国銀行の事実», «金融庁長官等の事実» where
  /-- 第一項: 当該中間事業年度又は事業年度の末日。 -/
  «第十九条の四_中間事業年度又は事業年度の末日» : Ref «第十九条の四の中間事業年度又は事業年度» → Date
  /-- 第一項: 当該中間事業年度又は事業年度について作成した書面（すべてを挙げる。）。 -/
  «第十九条の四_作成した書面» : Ref «第十九条の四の中間事業年度又は事業年度» → List «第十九条の四の書面の種類»
  /-- 第一項: 当該中間事業年度又は事業年度について公衆の縦覧に供した書面（すべてを挙げる。）。 -/
  «第十九条の四_公衆の縦覧に供した書面» :
    Ref «第十九条の四の中間事業年度又は事業年度» → List «第十九条の四の書面の種類»
  /-- 第一項: 当該中間事業年度又は事業年度に係る縦覧書類の縦覧を開始した日（開始していなければ none）。 -/
  «第十九条の四_縦覧書類の縦覧を開始した日» : Ref «第十九条の四の中間事業年度又は事業年度» → Option Date
  /-- 第一項: 翌中間事業年度又は翌事業年度に係る縦覧書類の縦覧を開始するまでの間、公衆の縦覧に供し続けたか。 -/
  «第十九条の四_翌期の縦覧書類の縦覧を開始するまでの間縦覧に供した» :
    Ref «第十九条の四の中間事業年度又は事業年度» → Bool
  /-- 第二項: その銀行が金融庁長官の指定する銀行であるか。 -/
  «第十九条の四_金融庁長官の指定する銀行である» : Ref «民法».«人» → Bool
  /-- 第二項: やむを得ない理由により第一項に規定する期間までに当該中間事業年度又は事業年度に係る縦覧書類の
  縦覧を開始できないか（判断を要する。）。 -/
  «第十九条の四_やむを得ない理由により縦覧を開始できない» :
    Ref «第十九条の四の中間事業年度又は事業年度» → Bool
  /-- 第三項: 当該中間事業年度又は事業年度に係る縦覧の開始の延期について、銀行が第二項の承認を受けようと
  するか。 -/
  «第十九条の四_延期の承認を受けようとする» : Ref «第十九条の四の中間事業年度又は事業年度» → Bool
  /-- 第五項: その営業所においてとつた措置（法第二十一条第四項）が、電磁的記録に記録された事項又はウェブサイトの
  アドレスを紙面又は映像面に表示する方法によるか。 -/
  «第十九条の四_営業所においてとつた措置が紙面又は映像面に表示する方法による» : Ref «商法».«営業所» → Bool
  /-- 第二項: 当該中間事業年度又は事業年度に係る縦覧の開始の延期について受けた承認（すべてを挙げる。）。 -/
  «第十九条の四_縦覧の開始の延期の承認» :
    Ref «第十九条の四の中間事業年度又は事業年度» → List (Ref «第十九条の四の延期の承認»)
  /-- 第二項: その承認をした行政機関。 -/
  «第十九条の四_延期を承認した行政機関» : Ref «第十九条の四の延期の承認» → Ref «国家行政組織法».«行政機関»
  /-- 第二項: その承認を受けた日。 -/
  «第十九条の四_延期の承認を受けた日» : Ref «第十九条の四の延期の承認» → Date
  /-- 第二項: その承認により延期された縦覧の開始の期限（承認の内容）。 -/
  «第十九条の四_承認により延期された縦覧の開始の期限» : Ref «第十九条の四の延期の承認» → Date
  /-- 第三項: 当該中間事業年度又は事業年度に係る縦覧の開始の延期の承認を受けるために提出した承認申請書
  （すべてを挙げる。）。 -/
  «第十九条の四_承認申請書» :
    Ref «第十九条の四の中間事業年度又は事業年度» → List (Ref «第十九条の四の承認申請書»)
  /-- 第三項: その承認申請書を提出した先の行政機関。 -/
  «第十九条の四_承認申請書を提出した先» : Ref «第十九条の四の承認申請書» → Ref «国家行政組織法».«行政機関»
  /-- 第三項: その承認申請書を提出した日。 -/
  «第十九条の四_承認申請書を提出した日» : Ref «第十九条の四の承認申請書» → Date
  /-- 第三項: その承認申請書に理由書を添付したか。 -/
  «第十九条の四_承認申請書に理由書を添付した» : Ref «第十九条の四の承認申請書» → Bool
  /-- 第四項: その承認申請書による申請について、金融庁長官等が、縦覧の開始を延期することについてやむを得ない
  理由があるかどうかを審査したか。 -/
  «第十九条の四_やむを得ない理由があるかどうかを審査した» : Ref «第十九条の四の承認申請書» → Bool
attribute [provision "19_4/1", term "中間事業年度及び事業年度経過" en "the end of the interim business year and business year"] «銀行法施行規則».«第十九条の四の事実».«第十九条の四_中間事業年度又は事業年度の末日»
attribute [provision "19_4/1", term "法第二十条第一項又は第二項及び法第二十一条第一項又は第二項の規定により作成した書面" en "documents prepared under Article 20(1) or (2) and Article 21(1) or (2) of the Act"] «銀行法施行規則».«第十九条の四の事実».«第十九条の四_作成した書面»
attribute [provision "19_4/1", term "公衆の縦覧に供し" en "make available for public inspection"] «銀行法施行規則».«第十九条の四の事実».«第十九条の四_公衆の縦覧に供した書面»
attribute [provision "19_4/1", term "開始し" en "start (public inspection)"] «銀行法施行規則».«第十九条の四の事実».«第十九条の四_縦覧書類の縦覧を開始した日»
attribute [provision "19_4/1", term "翌中間事業年度及び翌事業年度に係るそれぞれの縦覧書類の縦覧を開始するまでの間、公衆の縦覧に供し" en "keep available for public inspection until public inspection of the respective documents for the next interim business year and next business year starts"] «銀行法施行規則».«第十九条の四の事実».«第十九条の四_翌期の縦覧書類の縦覧を開始するまでの間縦覧に供した»
attribute [provision "19_4/2", term "金融庁長官の指定する銀行" actor "金融庁長官" en "bank designated by the Commissioner of the Financial Services Agency"] «銀行法施行規則».«第十九条の四の事実».«第十九条の四_金融庁長官の指定する銀行である»
attribute [provision "19_4/2", term "やむを得ない理由により前項に規定する期間までに縦覧書類の縦覧を開始できない" en "cannot start public inspection of the documents by the period prescribed in the preceding paragraph for an unavoidable reason"] «銀行法施行規則».«第十九条の四の事実».«第十九条の四_やむを得ない理由により縦覧を開始できない»
attribute [provision "19_4/3", term "承認を受けようとする" en "intends to obtain the approval"] «銀行法施行規則».«第十九条の四の事実».«第十九条の四_延期の承認を受けようとする»
attribute [provision "19_4/2", term "承認" actor "金融庁長官" en "approvals (obtained for the postponement)"] «銀行法施行規則».«第十九条の四の事実».«第十九条の四_縦覧の開始の延期の承認»
attribute [provision "19_4/2", term "金融庁長官（金融庁長官の指定する銀行以外の銀行にあつては、当該銀行の本店の所在地を管轄する財務局長（当該所在地が福岡財務支局の管轄区域内にあつては、福岡財務支局長））の承認" en "the approval of the Commissioner of the Financial Services Agency (or the competent Director-General of the Local Finance Bureau or of the Fukuoka Local Finance Branch Bureau) (the authority that gave it)"] «銀行法施行規則».«第十九条の四の事実».«第十九条の四_延期を承認した行政機関»
attribute [provision "19_4/2", term "金融庁長官（金融庁長官の指定する銀行以外の銀行にあつては、当該銀行の本店の所在地を管轄する財務局長（当該所在地が福岡財務支局の管轄区域内にあつては、福岡財務支局長））の承認を受け" en "obtain the approval of the Commissioner of the Financial Services Agency (or the competent Director-General)"] «銀行法施行規則».«第十九条の四の事実».«第十九条の四_延期の承認を受けた日»
attribute [provision "19_4/2", term "当該縦覧の開始を延期" en "postpone the start of the public inspection"] «銀行法施行規則».«第十九条の四の事実».«第十九条の四_承認により延期された縦覧の開始の期限»
attribute [provision "19_4/3", term "承認申請書" en "written application for approval"] «銀行法施行規則».«第十九条の四の事実».«第十九条の四_承認申請書»
attribute [provision "19_4/3", term "金融庁長官等に提出" en "submit to the Commissioner of the Financial Services Agency, etc."] «銀行法施行規則».«第十九条の四の事実».«第十九条の四_承認申請書を提出した先»
attribute [provision "19_4/3", term "承認申請書に理由書を添付して金融庁長官等に提出" en "submit the written application for approval with a statement of reasons attached to the Commissioner of the Financial Services Agency, etc."] «銀行法施行規則».«第十九条の四の事実».«第十九条の四_承認申請書を提出した日»
attribute [provision "19_4/3", term "承認申請書に理由書を添付し" en "attach a statement of reasons to the written application for approval"] «銀行法施行規則».«第十九条の四の事実».«第十九条の四_承認申請書に理由書を添付した»
attribute [provision "19_4/4", term "当該申請をした銀行が第一項の規定による縦覧の開始を延期することについてやむを得ない理由があるかどうかを審査" actor "金融庁長官等" en "examine whether the bank that filed the application has an unavoidable reason for postponing the start of public inspection under paragraph (1)"] «銀行法施行規則».«第十九条の四の事実».«第十九条の四_やむを得ない理由があるかどうかを審査した»
attribute [provision "19_4/5", term "電磁的記録に記録された事項又は当該電磁的記録に記録された事項を掲載したウェブサイトのアドレス（二次元コードその他のこれに代わるものを含む。）を紙面又は映像面に表示する方法" en "the method of displaying on paper or a screen the matters recorded in the electronic or magnetic record or the address of the website carrying them (including a two-dimensional code or other substitute)"] «銀行法施行規則».«第十九条の四の事実».«第十九条の四_営業所においてとつた措置が紙面又は映像面に表示する方法による»

/-! ## 第一項 -/

/-- 第一項: 縦覧をする者が銀行（外国銀行支店を含む。）である。 -/
@[provision "19_4/1", term "銀行" en "bank"]
def «第十九条の四の銀行» (w : «第十九条の四の事実») («銀行» : Ref «民法».«人») : Prop :=
  «銀行法».«銀行» w.«to銀行の事実» «銀行» ∨
  «外国銀行支店» w.«to第四十七条の外国銀行の事実» «銀行»

instance (w : «第十九条の四の事実») (b : Ref «民法».«人») : Decidable («第十九条の四の銀行» w b) := by
  unfold «第十九条の四の銀行»; infer_instance

/-- 第一項括弧書: 「縦覧書類」とは、法第二十条第一項又は第二項及び法第二十一条第一項又は第二項の規定に
より作成した書面（外国銀行支店にあつては、第十九条の二第三項及び第四項に規定する書面を含み、
法第二十条第三項及び法第二十一条第三項の規定により作成された電磁的記録を含む。）をいう。 -/
@[provision "19_4/1", term "法第二十条第一項又は第二項及び法第二十一条第一項又は第二項の規定により作成した書面（外国銀行支店にあつては、第十九条の二第三項及び第四項に規定する書面を含み、法第二十条第三項及び法第二十一条第三項の規定により作成された電磁的記録を含む。以下この項及び次項において「縦覧書類」という"
    en "documents prepared under Article 20(1) or (2) and Article 21(1) or (2) of the Act (including, for a foreign bank branch, those under Article 19-2(3) and (4), and including electromagnetic records under Article 20(3) and Article 21(3) of the Act), referred to as the documents for public inspection"]
def «縦覧書類» (w : «第十九条の四の事実») («銀行» : Ref «民法».«人») (k : «第十九条の四の書面の種類») : Prop :=
  k ∈ [.«法第二十条第一項の書面», .«法第二十条第二項の書面», .«法第二十一条第一項の書面»,
    .«法第二十一条第二項の書面»] ∨
  («外国銀行支店» w.«to第四十七条の外国銀行の事実» «銀行» ∧
    k ∈ [.«第十九条の二第三項の書面», .«第十九条の二第四項の書面»])

instance (w : «第十九条の四の事実») (b : Ref «民法».«人») (k : «第十九条の四の書面の種類») :
    Decidable («縦覧書類» w b k) := by
  unfold «縦覧書類»; infer_instance

/-- 第一項: 縦覧の開始の期間（四月以内。外国銀行支店にあつては六月以内）。 -/
@[provision "19_4/1", term "中間事業年度及び事業年度経過後四月以内（外国銀行支店にあつては、中間事業年度及び事業年度経過後六月以内）"
    en "within four months after the end of the interim business year and business year (six months for a foreign bank branch)"]
def «第十九条の四第一項の縦覧開始期間» (w : «第十九条の四の事実») («銀行» : Ref «民法».«人») : Period :=
  if «外国銀行支店» w.«to第四十七条の外国銀行の事実» «銀行» then .months 6 else .months 4

/-- 第一項: 第一項に規定する期間の末日（中間事業年度又は事業年度の経過後四月（六月）の末日）。 -/
@[provision "19_4/2", term "前項に規定する期間" en "the period prescribed in the preceding paragraph"]
def «第十九条の四第一項の期間の末日» (w : «第十九条の四の事実») («銀行» : Ref «民法».«人»)
    («期間» : Ref «第十九条の四の中間事業年度又は事業年度») : Date :=
  Period.lastDay (w.«第十九条の四_中間事業年度又は事業年度の末日» «期間»)
    («第十九条の四第一項の縦覧開始期間» w «銀行»)

/-! ## 第二項 -/

/-- 第二項括弧書: 金融庁長官の指定する銀行（金融庁長官が指定する。）。 -/
@[provision "19_4/2", term "金融庁長官の指定する銀行" actor "金融庁長官"
    en "bank designated by the Commissioner of the Financial Services Agency"]
def «第十九条の四_金融庁長官の指定する銀行» (w : «第十九条の四の事実») («銀行» : Ref «民法».«人») : Prop :=
  w.«第十九条の四_金融庁長官の指定する銀行である» «銀行» = true

instance (w : «第十九条の四の事実») (b : Ref «民法».«人») :
    Decidable («第十九条の四_金融庁長官の指定する銀行» w b) := by
  unfold «第十九条の四_金融庁長官の指定する銀行»; infer_instance

/-- 第二項括弧書: 所在地が福岡財務支局の管轄区域（福岡県、佐賀県及び長崎県）内にある。財務省設置法・財務省
組織規則が定める（未符号化のため外部の定義とする。）。 -/
@[provision "19_4/2", term "福岡財務支局の管轄区域内"
    en "within the jurisdictional district of the Fukuoka Local Finance Branch Bureau" status "external"]
def «福岡財務支局の管轄区域内にある» («所在地» : «商法».«所在地») : Prop :=
  «所在地» ∈ [.«福岡県», .«佐賀県», .«長崎県»]

instance (l : «商法».«所在地») : Decidable («福岡財務支局の管轄区域内にある» l) := by
  unfold «福岡財務支局の管轄区域内にある»; infer_instance

/-- 第二項括弧書: 所在地を管轄する財務局長（沖縄県にあつては沖縄総合事務局長。外国にあるときはない。）。
財務局の管轄区域は財務省設置法・財務省組織規則が定める（未符号化のため外部の定義とする。福岡財務支局の
管轄区域は九州財務局の管轄区域に含まれる。）。 -/
@[provision "19_4/2", term "所在地を管轄する財務局長"
    en "Director-General of the Local Finance Bureau having jurisdiction over the location" status "external"]
def «所在地を管轄する財務局長» («所在地» : «商法».«所在地») : Option (Ref «国家行政組織法».«行政機関») :=
  if «所在地» ∈ [.«北海道»] then some «財務省設置法».«北海道財務局長»
  else if «所在地» ∈ [.«青森県», .«岩手県», .«宮城県», .«秋田県», .«山形県», .«福島県»] then
    some «財務省設置法».«東北財務局長»
  else if «所在地» ∈ [.«茨城県», .«栃木県», .«群馬県», .«埼玉県», .«千葉県», .«東京都», .«神奈川県», .«新潟県»,
      .«山梨県», .«長野県»] then
    some «財務省設置法».«関東財務局長»
  else if «所在地» ∈ [.«富山県», .«石川県», .«福井県»] then some «財務省設置法».«北陸財務局長»
  else if «所在地» ∈ [.«岐阜県», .«静岡県», .«愛知県», .«三重県»] then some «財務省設置法».«東海財務局長»
  else if «所在地» ∈ [.«京都府», .«大阪府», .«兵庫県», .«奈良県», .«和歌山県»] then
    some «財務省設置法».«近畿財務局長»
  else if «所在地» ∈ [.«鳥取県», .«島根県», .«岡山県», .«広島県», .«山口県»] then
    some «財務省設置法».«中国財務局長»
  else if «所在地» ∈ [.«徳島県», .«香川県», .«愛媛県», .«高知県»] then some «財務省設置法».«四国財務局長»
  else if «所在地» ∈ [.«福岡県», .«佐賀県», .«長崎県», .«熊本県», .«大分県», .«宮崎県», .«鹿児島県»] then
    some «財務省設置法».«九州財務局長»
  else if «所在地» ∈ [.«沖縄県»] then some «財務省設置法».«沖縄総合事務局長»
  else none

/-- 第二項括弧書: 承認をする者。金融庁長官の指定する銀行は金融庁長官、それ以外の銀行は本店（主たる営業所）の
所在地を管轄する財務局長（当該所在地が福岡財務支局の管轄区域内にあつては、福岡財務支局長）。本店がないか
外国にあるときはない。 -/
@[provision "19_4/2", term "金融庁長官（金融庁長官の指定する銀行以外の銀行にあつては、当該銀行の本店の所在地を管轄する財務局長（当該所在地が福岡財務支局の管轄区域内にあつては、福岡財務支局長））"
    en "the Commissioner of the Financial Services Agency (for a bank other than one the Commissioner designates, the Director-General of the Local Finance Bureau having jurisdiction over the location of its head office; within the Fukuoka Local Finance Branch Bureau's district, its Director-General)"]
def «第十九条の四第二項の承認をする者» (w : «第十九条の四の事実») («銀行» : Ref «民法».«人») :
    Option (Ref «国家行政組織法».«行政機関») :=
  if «第十九条の四_金融庁長官の指定する銀行» w «銀行» then some «金融庁設置法».«金融庁長官»
  else (w.«主たる営業所» «銀行»).bind (fun o =>
    if «福岡財務支局の管轄区域内にある» (w.«営業所の所在地» o) then some «財務省設置法».«福岡財務支局長»
    else «所在地を管轄する財務局長» (w.«営業所の所在地» o))

/-- 第二項: やむを得ない理由により前項に規定する期間までに縦覧書類の縦覧を開始できない（判断を要する。）。 -/
@[provision "19_4/2", term "やむを得ない理由により前項に規定する期間までに縦覧書類の縦覧を開始できない"
    en "cannot start public inspection of the documents by the period prescribed in the preceding paragraph for an unavoidable reason" status "open"]
def «縦覧を開始できないやむを得ない理由» (w : «第十九条の四の事実»)
    («期間» : Ref «第十九条の四の中間事業年度又は事業年度») : Prop :=
  w.«第十九条の四_やむを得ない理由により縦覧を開始できない» «期間» = true

instance (w : «第十九条の四の事実») (q : Ref «第十九条の四の中間事業年度又は事業年度») :
    Decidable («縦覧を開始できないやむを得ない理由» w q) := by
  unfold «縦覧を開始できないやむを得ない理由»; infer_instance

/-- 第二項: その承認が、承認をする者があらかじめ（第一項の期間の末日までに）した延期の承認である。 -/
@[provision "19_4/2", term "あらかじめ金融庁長官（金融庁長官の指定する銀行以外の銀行にあつては、当該銀行の本店の所在地を管轄する財務局長（当該所在地が福岡財務支局の管轄区域内にあつては、福岡財務支局長））の承認を受け"
    en "obtain in advance the approval of the Commissioner of the Financial Services Agency (or the competent Director-General)"]
def «第十九条の四第二項の承認» (w : «第十九条の四の事実») («銀行» : Ref «民法».«人»)
    («期間» : Ref «第十九条の四の中間事業年度又は事業年度») («承認» : Ref «第十九条の四の延期の承認») : Prop :=
  «第十九条の四第二項の承認をする者» w «銀行» = some (w.«第十九条の四_延期を承認した行政機関» «承認») ∧
  (Deadline.inAdvanceOf («第十九条の四第一項の期間の末日» w «銀行» «期間»)).metBy
    (w.«第十九条の四_延期の承認を受けた日» «承認») false = true

instance (w : «第十九条の四の事実») (b : Ref «民法».«人»)
    (q : Ref «第十九条の四の中間事業年度又は事業年度») (a : Ref «第十九条の四の延期の承認») :
    Decidable («第十九条の四第二項の承認» w b q a) := by
  unfold «第十九条の四第二項の承認»; infer_instance

/-- 第二項: 銀行は、やむを得ない理由により前項に規定する期間までに縦覧を開始できない場合には、
あらかじめ承認をする者の承認を受けて、縦覧の開始を延期することができる。延期が認められる。 -/
@[provision "19_4/2", term "銀行は、やむを得ない理由により前項に規定する期間までに縦覧書類の縦覧を開始できない場合には、あらかじめ金融庁長官（金融庁長官の指定する銀行以外の銀行にあつては、当該銀行の本店の所在地を管轄する財務局長（当該所在地が福岡財務支局の管轄区域内にあつては、福岡財務支局長））の承認を受けて、当該縦覧の開始を延期することができる"
    en "a bank that cannot start public inspection by the period for an unavoidable reason may, with prior approval of the Commissioner (or the competent Director-General), postpone the start"]
def «第十九条の四第二項の延期が認められる» (w : «第十九条の四の事実») («銀行» : Ref «民法».«人»)
    («期間» : Ref «第十九条の四の中間事業年度又は事業年度») : Prop :=
  «第十九条の四の銀行» w «銀行» ∧
  «縦覧を開始できないやむを得ない理由» w «期間» ∧
  ∃ a ∈ w.«第十九条の四_縦覧の開始の延期の承認» «期間», «第十九条の四第二項の承認» w «銀行» «期間» a

instance (w : «第十九条の四の事実») (b : Ref «民法».«人»)
    (q : Ref «第十九条の四の中間事業年度又は事業年度») :
    Decidable («第十九条の四第二項の延期が認められる» w b q) := by
  unfold «第十九条の四第二項の延期が認められる»; infer_instance

/-- 第一項・第二項: 縦覧の開始の期限。延期が認められるときは承認により延期された期限（最初の承認による。）、
そうでなければ第一項の期間の末日。 -/
@[provision "19_4/2", term "当該縦覧の開始を延期することができる" en "may postpone the start of the public inspection"]
def «第十九条の四の縦覧開始の期限» (w : «第十九条の四の事実») («銀行» : Ref «民法».«人»)
    («期間» : Ref «第十九条の四の中間事業年度又は事業年度») : Date :=
  if «第十九条の四第二項の延期が認められる» w «銀行» «期間» then
    match (w.«第十九条の四_縦覧の開始の延期の承認» «期間»).find?
        (fun a => decide («第十九条の四第二項の承認» w «銀行» «期間» a)) with
    | some a => w.«第十九条の四_承認により延期された縦覧の開始の期限» a
    | none => «第十九条の四第一項の期間の末日» w «銀行» «期間»
  else «第十九条の四第一項の期間の末日» w «銀行» «期間»

/-! ## 第一項の義務 -/

/-- 第一項: 銀行は、縦覧書類の縦覧を、中間事業年度及び事業年度経過後四月以内（外国銀行支店にあつては
六月以内）に開始しなければならない（前項の延期が認められるときは、延期された期限まで）。公衆に対するもので、
特定の者に対して負うものではない。 -/
@[provision "19_4/1", term "銀行は、法第二十条第一項又は第二項及び法第二十一条第一項又は第二項の規定により作成した書面（外国銀行支店にあつては、第十九条の二第三項及び第四項に規定する書面を含み、法第二十条第三項及び法第二十一条第三項の規定により作成された電磁的記録を含む。以下この項及び次項において「縦覧書類」という。）の縦覧を、当該銀行の中間事業年度及び事業年度経過後四月以内（外国銀行支店にあつては、中間事業年度及び事業年度経過後六月以内）に開始し"
    en "a bank must start public inspection of the documents within four months (six months for a foreign bank branch) after the end of the interim business year and business year"]
def «第十九条の四第一項の縦覧開始義務» (w : «第十九条の四の事実») («銀行» : Ref «民法».«人»)
    («期間» : Ref «第十九条の四の中間事業年度又は事業年度») :
    Option (Duty «民法».«人» «国家行政組織法».«行政機関») :=
  if «第十九条の四の銀行» w «銀行» then
    some { obligor := .person «銀行»
           owedTo := .none
           deadline := .between (w.«第十九条の四_中間事業年度又は事業年度の末日» «期間»)
             («第十九条の四の縦覧開始の期限» w «銀行» «期間») }
  else none

/-- 第一項の縦覧開始義務を満たす: 期限内に、作成した縦覧書類をすべて公衆の縦覧に供して縦覧を開始した
（義務が生じない場合を含む。）。 -/
@[provision "19_4/1"]
def «第十九条の四第一項の縦覧開始義務を満たす» (w : «第十九条の四の事実») («銀行» : Ref «民法».«人»)
    («期間» : Ref «第十九条の四の中間事業年度又は事業年度») : Prop :=
  ∀ d ∈ («第十九条の四第一項の縦覧開始義務» w «銀行» «期間»).toList,
    (∃ s ∈ (w.«第十九条の四_縦覧書類の縦覧を開始した日» «期間»).toList, d.deadline.metBy s false = true) ∧
    ∀ k ∈ w.«第十九条の四_作成した書面» «期間»,
      «縦覧書類» w «銀行» k → k ∈ w.«第十九条の四_公衆の縦覧に供した書面» «期間»

instance (w : «第十九条の四の事実») (b : Ref «民法».«人»)
    (q : Ref «第十九条の四の中間事業年度又は事業年度») :
    Decidable («第十九条の四第一項の縦覧開始義務を満たす» w b q) := by
  unfold «第十九条の四第一項の縦覧開始義務を満たす»; infer_instance

/-- 第一項: 銀行は、縦覧を開始したときは、当該中間事業年度及び事業年度の翌中間事業年度及び翌事業年度に
係るそれぞれの縦覧書類の縦覧を開始するまでの間、公衆の縦覧に供しなければならない（期限のない継続的な
義務。特定の者に対して負うものではない。）。 -/
@[provision "19_4/1", term "銀行は、法第二十条第一項又は第二項及び法第二十一条第一項又は第二項の規定により作成した書面（外国銀行支店にあつては、第十九条の二第三項及び第四項に規定する書面を含み、法第二十条第三項及び法第二十一条第三項の規定により作成された電磁的記録を含む。以下この項及び次項において「縦覧書類」という。）の縦覧を、当該銀行の中間事業年度及び事業年度経過後四月以内（外国銀行支店にあつては、中間事業年度及び事業年度経過後六月以内）に開始し、当該中間事業年度及び事業年度の翌中間事業年度及び翌事業年度に係るそれぞれの縦覧書類の縦覧を開始するまでの間、公衆の縦覧に供しなければならない"
    en "a bank must start public inspection of the documents within the period and keep them available for public inspection until inspection for the next interim business year and business year starts"]
def «第十九条の四第一項の縦覧継続義務» (w : «第十九条の四の事実») («銀行» : Ref «民法».«人»)
    («期間» : Ref «第十九条の四の中間事業年度又は事業年度») :
    Option (Duty «民法».«人» «国家行政組織法».«行政機関») :=
  if «第十九条の四の銀行» w «銀行» ∧ (w.«第十九条の四_縦覧書類の縦覧を開始した日» «期間»).isSome = true then
    some { obligor := .person «銀行», owedTo := .none, deadline := .continuing }
  else none

/-- 第一項の縦覧継続義務を満たす: 翌期の縦覧書類の縦覧を開始するまでの間、縦覧に供した
（義務が生じない場合を含む。）。 -/
@[provision "19_4/1"]
def «第十九条の四第一項の縦覧継続義務を満たす» (w : «第十九条の四の事実») («銀行» : Ref «民法».«人»)
    («期間» : Ref «第十九条の四の中間事業年度又は事業年度») : Prop :=
  ∀ _d ∈ («第十九条の四第一項の縦覧継続義務» w «銀行» «期間»).toList,
    w.«第十九条の四_翌期の縦覧書類の縦覧を開始するまでの間縦覧に供した» «期間» = true

instance (w : «第十九条の四の事実») (b : Ref «民法».«人»)
    (q : Ref «第十九条の四の中間事業年度又は事業年度») :
    Decidable («第十九条の四第一項の縦覧継続義務を満たす» w b q) := by
  unfold «第十九条の四第一項の縦覧継続義務を満たす»; infer_instance

/-! ## 第三項 -/

/-- 第三項: 銀行は、前項の規定による承認を受けようとするときは、承認申請書に理由書を添付して金融庁長官等に
提出しなければならない。受けようとする承認そのものの申請であり、期限の定めはない。銀行が、前項の承認を
する者に対して負う。 -/
@[provision "19_4/3", term "銀行は、前項の規定による承認を受けようとするときは、承認申請書に理由書を添付して金融庁長官等に提出しなければならない"
    en "a bank intending to obtain the approval must submit a written application for approval with a statement of reasons attached to the Commissioner of the Financial Services Agency, etc."]
def «第十九条の四第三項の承認申請書提出義務» (w : «第十九条の四の事実») («銀行» : Ref «民法».«人»)
    («期間» : Ref «第十九条の四の中間事業年度又は事業年度») :
    Option (Duty «民法».«人» «国家行政組織法».«行政機関») :=
  if «第十九条の四の銀行» w «銀行» ∧ w.«第十九条の四_延期の承認を受けようとする» «期間» = true then
    some { obligor := .person «銀行»
           owedTo := match «第十九条の四第二項の承認をする者» w «銀行» with
             | some o => .organ o
             | none => .none
           deadline := .continuing }
  else none

/-- 第三項の義務を満たす: 理由書を添付した承認申請書を金融庁長官等に提出した
（義務が生じない場合を含む。）。 -/
@[provision "19_4/3"]
def «第十九条の四第三項の承認申請書提出義務を満たす» (w : «第十九条の四の事実») («銀行» : Ref «民法».«人»)
    («期間» : Ref «第十九条の四の中間事業年度又は事業年度») : Prop :=
  ∀ _d ∈ («第十九条の四第三項の承認申請書提出義務» w «銀行» «期間»).toList,
    ∃ a ∈ w.«第十九条の四_承認申請書» «期間»,
      «金融庁長官等» w.«to金融庁長官等の事実» (w.«第十九条の四_承認申請書を提出した先» a) ∧
      w.«第十九条の四_承認申請書に理由書を添付した» a = true

instance (w : «第十九条の四の事実») (b : Ref «民法».«人»)
    (q : Ref «第十九条の四の中間事業年度又は事業年度») :
    Decidable («第十九条の四第三項の承認申請書提出義務を満たす» w b q) := by
  unfold «第十九条の四第三項の承認申請書提出義務を満たす»; infer_instance

/-! ## 第四項 -/

/-- 第四項: 前項の規定による承認の申請があつた（銀行が、承認を受けようとして、その承認申請書を金融庁長官等に
提出した。）。 -/
@[provision "19_4/4", term "前項の規定による承認の申請があつた" en "an application for approval under the preceding paragraph has been filed"]
def «第十九条の四第三項の承認の申請があつた» (w : «第十九条の四の事実») («銀行» : Ref «民法».«人»)
    («期間» : Ref «第十九条の四の中間事業年度又は事業年度») («承認申請書» : Ref «第十九条の四の承認申請書») :
    Prop :=
  («第十九条の四第三項の承認申請書提出義務» w «銀行» «期間»).isSome = true ∧
  «承認申請書» ∈ w.«第十九条の四_承認申請書» «期間» ∧
  «金融庁長官等» w.«to金融庁長官等の事実» (w.«第十九条の四_承認申請書を提出した先» «承認申請書»)

instance (w : «第十九条の四の事実») (b : Ref «民法».«人»)
    (q : Ref «第十九条の四の中間事業年度又は事業年度») (a : Ref «第十九条の四の承認申請書») :
    Decidable («第十九条の四第三項の承認の申請があつた» w b q a) := by
  unfold «第十九条の四第三項の承認の申請があつた»; infer_instance

/-- 第四項: 金融庁長官等は、前項の規定による承認の申請があつたときは、当該申請をした銀行が第一項の規定に
よる縦覧の開始を延期することについてやむを得ない理由があるかどうかを審査するものとする。期限の定めは
ない。申請書の提出を受けた金融庁長官等が、申請をした銀行に対して負う。 -/
@[provision "19_4/4", term "金融庁長官等は、前項の規定による承認の申請があつたときは、当該申請をした銀行が第一項の規定による縦覧の開始を延期することについてやむを得ない理由があるかどうかを審査するものとする"
    en "when an application for approval is filed, the Commissioner of the Financial Services Agency, etc. is to examine whether the bank has an unavoidable reason for postponing the start of public inspection"]
def «第十九条の四第四項の審査義務» (w : «第十九条の四の事実») («銀行» : Ref «民法».«人»)
    («期間» : Ref «第十九条の四の中間事業年度又は事業年度») («承認申請書» : Ref «第十九条の四の承認申請書») :
    Option (Duty «民法».«人» «国家行政組織法».«行政機関») :=
  if «第十九条の四第三項の承認の申請があつた» w «銀行» «期間» «承認申請書» then
    some { obligor := .organ (w.«第十九条の四_承認申請書を提出した先» «承認申請書»)
           owedTo := .person «銀行»
           deadline := .continuing }
  else none

/-- 第四項の義務を満たす: 金融庁長官等が、やむを得ない理由があるかどうかを審査した（義務が生じない場合を
含む。）。 -/
@[provision "19_4/4"]
def «第十九条の四第四項の審査義務を満たす» (w : «第十九条の四の事実») («銀行» : Ref «民法».«人»)
    («期間» : Ref «第十九条の四の中間事業年度又は事業年度») («承認申請書» : Ref «第十九条の四の承認申請書») :
    Prop :=
  ∀ _d ∈ («第十九条の四第四項の審査義務» w «銀行» «期間» «承認申請書»).toList,
    w.«第十九条の四_やむを得ない理由があるかどうかを審査した» «承認申請書» = true

instance (w : «第十九条の四の事実») (b : Ref «民法».«人»)
    (q : Ref «第十九条の四の中間事業年度又は事業年度») (a : Ref «第十九条の四の承認申請書») :
    Decidable («第十九条の四第四項の審査義務を満たす» w b q a) := by
  unfold «第十九条の四第四項の審査義務を満たす»; infer_instance

/-- 第四項: 審査の結果、縦覧の開始を延期することについてやむを得ない理由があるとされる。 -/
@[provision "19_4/4", term "当該申請をした銀行が第一項の規定による縦覧の開始を延期することについてやむを得ない理由がある"
    en "the bank that filed the application has an unavoidable reason for postponing the start of public inspection under paragraph (1)"]
def «第十九条の四第四項の審査においてやむを得ない理由がある» (w : «第十九条の四の事実»)
    («銀行» : Ref «民法».«人») («期間» : Ref «第十九条の四の中間事業年度又は事業年度»)
    («承認申請書» : Ref «第十九条の四の承認申請書») : Prop :=
  «第十九条の四第三項の承認の申請があつた» w «銀行» «期間» «承認申請書» ∧
  «縦覧を開始できないやむを得ない理由» w «期間»

instance (w : «第十九条の四の事実») (b : Ref «民法».«人»)
    (q : Ref «第十九条の四の中間事業年度又は事業年度») (a : Ref «第十九条の四の承認申請書») :
    Decidable («第十九条の四第四項の審査においてやむを得ない理由がある» w b q a) := by
  unfold «第十九条の四第四項の審査においてやむを得ない理由がある»; infer_instance

/-! ## 第五項 -/

/-- 第五項: 法第二十一条第四項（同条第五項において準用する場合を含む。）に規定する内閣府令で定める措置は、
電磁的記録に記録された事項又は当該電磁的記録に記録された事項を掲載したウェブサイトのアドレス
（二次元コードその他のこれに代わるものを含む。）を紙面又は映像面に表示する方法とする。営業所においてとつた
措置がその方法によるかはこの条の状況の事実（`«第十九条の四_営業所においてとつた措置が紙面又は映像面に表示する方法による»`）
で読む。法第二十一条第四項の委任事項 `«銀行法».«第二十一条第四項_内閣府令で定める措置»` はこれを呼ぶ（法が規則を
取り込む向きなので `defines` は付けられない。）。 -/
@[provision "19_4/5", term "法第二十一条第四項（同条第五項において準用する場合を含む。）に規定する内閣府令で定める措置は、電磁的記録に記録された事項又は当該電磁的記録に記録された事項を掲載したウェブサイトのアドレス（二次元コードその他のこれに代わるものを含む。）を紙面又は映像面に表示する方法とする"
    en "the measures specified by Cabinet Office Order under Article 21(4) of the Act (including as applied under paragraph (5)) are the method of displaying on paper or a screen the matters recorded in the electromagnetic record or the address of the website carrying them (including a two-dimensional code or other substitute)"]
def «法第二十一条第四項の内閣府令で定める措置» (w : «第十九条の四の事実») («営業所» : Ref «商法».«営業所») : Prop :=
  w.«第十九条の四_営業所においてとつた措置が紙面又は映像面に表示する方法による» «営業所» = true

instance (w : «第十九条の四の事実») (o : Ref «商法».«営業所») : Decidable («法第二十一条第四項の内閣府令で定める措置» w o) := by
  unfold «法第二十一条第四項の内閣府令で定める措置»; infer_instance

end «銀行法施行規則»
