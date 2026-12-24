import Horei
import Law.L129AC0000000089.Persons
import Law.L323AC0000000120.Organs
import Law.L410AC1000000130.Organs
import Law.L356AC0000000059.Art2
import Law.L356AC0000000059.Art16_4

/-! # 銀行法施行規則 第十七条の七（基準議決権数を超えて議決権を保有することについての承認の申請）

銀行が法第十六条の四第二項ただし書の承認を受けようとするときの承認申請書と添付書面（第一項）、
金融庁長官の審査（第二項）、第一項第三号の議決権の数え方への法第二条第十一項の準用（第三項）を
符号化する。

* 銀行・国内の会社（法第十六条の四第一項括弧書の除外を含む。）・基準議決権数・内閣府令で定める事由・
  合算する銀行又はその子会社の範囲は、法第二条・法第十六条の四（Art16_4）の定義を用いる。
* 承認を受けようとすることは、銀行が承認に係る国内の会社について法第十六条の四第二項の内閣府令で
  定める事由により基準議決権数を超えることとなつた場合に、承認を求める意思があることとする。
* 第一項第三号の「基準議決権数を超えて取得し、又は保有することとなつた部分の議決権」の数は、第三項に
  より法第二条第十一項の数え方で数えた銀行又はその子会社の合算の議決権の数から基準議決権数を減じた
  数とする（零未満にならない。）。
* 承認申請書の提出義務・審査の義務とも期限の定めがないので `Deadline.continuing` とする。
  「やむを得ないと認められる理由」は判断に委ねられる語であり、`status "open"` の入力とする。
* 第四号は審査の参考となるべき事項を記載した書面の添付を求めるだけで、第二項の審査の判断を用いない
  （下の `lint: allow reference`）。

読み方（関係による符号化。`Horei.Relation`）:

* 銀行と承認に係る会社は人（`Ref «民法».«人»`）である。一の承認の申請は実体
  （`«第十七条の七の承認の申請»`）であり、銀行の事実 `«第十七条の七_承認の申請»` がその銀行の申請をすべて挙げ、
  承認に係る会社・提出・添付した書面・審査・やむを得ない理由はその申請の事実である。本条の状況
  `«第十七条の七の事実»` は法第十六条の四の `«第十六条の四の事実»` を拡張し、会社についての同条の事実は銀行と
  会社の二人について問う（旧符号化は申請の記録に銀行・会社の記録と同条の事実を持たせ、会社の事実を番号で
  引いていた。）。
* 添付書面は書面の種類の一覧として問う。第二号・第三号の書面は当該申請に係る会社についてのものに限る
  （旧符号化は書面に会社の番号を持たせていたが、人を値に含めないため、申請の会社についての書面として問う。）。
* 承認申請書は金融庁長官に提出し、金融庁長官が審査する（本条が金融庁長官を名指すので、第五十九条の委任に
  よらない。）。提出の義務は銀行が金融庁長官に対して、審査の義務は金融庁長官が申請をした銀行に対して負う
  （旧符号化は `Option Deadline` を返していた。）。
-/



open Horei «銀行法»

namespace «銀行法施行規則»

instrument "357M50000040010" "357M50000040010_20260930_508M60000002086" "府省令" "銀行法施行規則"

/-! ## 申請に関する事実 -/

/-- 第一項各号: 承認申請書に添付する書面の種類（第二号・第三号の書面は当該申請に係る国内の会社について
のもの）。 -/
@[provision "17_7/1"]
inductive «第十七条の七の書面» where
  /-- 第一号: 理由書。 -/
  | «理由書»
  /-- 第二号: 当該承認に係る国内の会社の名称及び業務の内容を記載した書面。 -/
  | «国内の会社の名称及び業務の内容を記載した書面»
  /-- 第三号: 当該承認に係る国内の会社の議決権のうちその基準議決権数を超えて取得し、又は保有することと
  なつた部分の議決権の処分の方法に関する方針を記載した書面。 -/
  | «超える部分の議決権の処分の方法に関する方針を記載した書面»
  /-- 第四号: その他第二項の規定による審査をするため参考となるべき事項を記載した書面。 -/
  | «審査の参考となるべき事項を記載した書面»
  deriving Repr, DecidableEq
attribute [provision "17_7/1/1", term "理由書" en "statement of reasons"] «銀行法施行規則».«第十七条の七の書面».«理由書»
attribute [provision "17_7/1/2", term "当該承認に係る国内の会社の名称及び業務の内容を記載した書面" en "document stating the name and business of the domestic company to which the approval pertains"] «銀行法施行規則».«第十七条の七の書面».«国内の会社の名称及び業務の内容を記載した書面»
attribute [provision "17_7/1/3", term "当該承認に係る国内の会社の議決権のうちその基準議決権数を超えて取得し、又は保有することとなつた部分の議決権の処分の方法に関する方針を記載した書面" en "document stating the policy on how to dispose of the voting rights of the domestic company to which the approval pertains acquired or held in excess of its base number of voting rights"] «銀行法施行規則».«第十七条の七の書面».«超える部分の議決権の処分の方法に関する方針を記載した書面»
attribute [provision "17_7/1/4", term "その他次項の規定による審査をするため参考となるべき事項を記載した書面" en "any other document stating matters that serve as a reference for the examination under the following paragraph"] «銀行法施行規則».«第十七条の七の書面».«審査の参考となるべき事項を記載した書面»

/-- 第一項: 銀行がする、法第十六条の四第二項ただし書の規定による基準議決権数を超えて議決権を保有することに
ついての一の承認の申請。 -/
@[provision "17_7/2", term "承認の申請" en "application for approval", entity]
structure «第十七条の七の承認の申請» where
  deriving Repr, DecidableEq

/-- 第十七条の七の判断に必要な、銀行がする承認の申請に関する事実。 -/
@[provision "17_7", situation]
structure «第十七条の七の事実» extends «銀行法».«第十六条の四の事実» where
  /-- 第一項: その者がする承認の申請（すべてを挙げる。）。 -/
  «第十七条の七_承認の申請» : Ref «民法».«人» → List (Ref «第十七条の七の承認の申請»)
  /-- 第一項: 当該承認に係る会社（法第十六条の四第一項の国内の会社であるかを同条で判断する。）。 -/
  «第十七条の七_承認に係る会社» : Ref «第十七条の七の承認の申請» → Ref «民法».«人»
  /-- 第一項: 法第十六条の四第二項ただし書の規定による基準議決権数を超えて議決権を保有することについての承認を
  求めるか。 -/
  «法第十六条の四第二項ただし書の承認を求める» : Ref «第十七条の七の承認の申請» → Bool
  /-- 第一項: 承認申請書を金融庁長官に提出したか。 -/
  «第十七条の七の承認申請書を金融庁長官に提出した» : Ref «第十七条の七の承認の申請» → Bool
  /-- 第一項各号: 承認申請書に添付した書面。 -/
  «第十七条の七の承認申請書に添付した書面» : Ref «第十七条の七の承認の申請» → List «第十七条の七の書面»
  /-- 第二項: 金融庁長官が、申請をした銀行又はその子会社が基準議決権数を超えて議決権を保有することについて
  やむを得ないと認められる理由があるかどうかを審査したか。 -/
  «金融庁長官がやむを得ないと認められる理由があるかどうかを審査した» : Ref «第十七条の七の承認の申請» → Bool
  /-- 第二項: 申請をした銀行又はその子会社が基準議決権数を超えて議決権を保有することについてやむを得ないと
  認められる理由があるか（判断を要する事項）。 -/
  «基準議決権数を超えて保有することについてやむを得ないと認められる理由がある» :
    Ref «第十七条の七の承認の申請» → Bool
attribute [provision "17_7/2", term "当該申請をした銀行" en "the bank that made the application"] «銀行法施行規則».«第十七条の七の事実».«第十七条の七_承認の申請»
attribute [provision "17_7/1/2", term "当該承認に係る国内の会社" en "domestic company to which the approval pertains"] «銀行法施行規則».«第十七条の七の事実».«第十七条の七_承認に係る会社»
attribute [provision "17_7/1", term "法第十六条の四第二項ただし書の規定による基準議決権数を超えて議決権を保有することについての承認を受けようとする" en "seeks approval under the proviso to Article 16-4, paragraph 2 of the Act to hold voting rights exceeding the base number of voting rights"] «銀行法施行規則».«第十七条の七の事実».«法第十六条の四第二項ただし書の承認を求める»
attribute [provision "17_7/1", term "金融庁長官に提出" en "submits to the Commissioner of the Financial Services Agency"] «銀行法施行規則».«第十七条の七の事実».«第十七条の七の承認申請書を金融庁長官に提出した»
attribute [provision "17_7/1", term "承認申請書に次に掲げる書面を添付" en "attaches the following documents to the written application for approval"] «銀行法施行規則».«第十七条の七の事実».«第十七条の七の承認申請書に添付した書面»
attribute [provision "17_7/2", term "当該申請をした銀行又はその子会社が基準議決権数を超えて議決権を保有することについてやむを得ないと認められる理由があるかどうかを審査する" actor "金融庁長官" en "examines whether there is an unavoidable reason for the bank that made the application or its subsidiaries to hold voting rights exceeding the base number of voting rights"] «銀行法施行規則».«第十七条の七の事実».«金融庁長官がやむを得ないと認められる理由があるかどうかを審査した»
attribute [provision "17_7/2", term "当該申請をした銀行又はその子会社が基準議決権数を超えて議決権を保有することについてやむを得ないと認められる理由がある" en "there is an unavoidable reason for the bank that made the application or its subsidiaries to hold voting rights exceeding the base number of voting rights"] «銀行法施行規則».«第十七条の七の事実».«基準議決権数を超えて保有することについてやむを得ないと認められる理由がある»

/-! ## 用語 -/

/-- 第一項: 当該承認に係る国内の会社（法第十六条の四第一項の国内の会社）である。国内の会社であるかは、その議決権を
内閣府令で定める事由により基準議決権数を超えて取得し、又は保有することとなつた日（法第十六条の四第二項）について
判断する。 -/
@[provision "17_7/1/2", term "当該承認に係る国内の会社" en "domestic company to which the approval pertains"]
def «第十七条の七の承認に係る国内の会社» (w : «第十七条の七の事実») («銀行» : Ref «民法».«人»)
    (k : Ref «第十七条の七の承認の申請») : Prop :=
  ∃ d ∈ (w.«内閣府令で定める事由により超えることとなつた日» «銀行» (w.«第十七条の七_承認に係る会社» k)).toList,
    «第十六条の四の国内の会社» d w.«to第十六条の四の事実» «銀行» (w.«第十七条の七_承認に係る会社» k)

instance (w : «第十七条の七の事実») (b : Ref «民法».«人») (k : Ref «第十七条の七の承認の申請») :
    Decidable («第十七条の七の承認に係る国内の会社» w b k) := by
  unfold «第十七条の七の承認に係る国内の会社»; infer_instance

/-- 第一項: 銀行は、法第十六条の四第二項ただし書の規定による基準議決権数を超えて議決権を保有することに
ついての承認を受けようとする（銀行が、その申請に係る国内の会社の議決権を同項の内閣府令で定める事由により
基準議決権数を超えて取得し、又は保有することとなつた場合に、その承認を求める。）。 -/
@[provision "17_7/1", term "法第十六条の四第二項ただし書の規定による基準議決権数を超えて議決権を保有することについての承認を受けようとする" en "seeks approval under the proviso to Article 16-4, paragraph 2 of the Act to hold voting rights exceeding the base number of voting rights"]
def «第十七条の七の承認を受けようとする» (w : «第十七条の七の事実») («銀行» : Ref «民法».«人»)
    (k : Ref «第十七条の七の承認の申請») : Prop :=
  «銀行法».«銀行» w.«to銀行の事実» «銀行» ∧ k ∈ w.«第十七条の七_承認の申請» «銀行» ∧
  «第十七条の七の承認に係る国内の会社» w «銀行» k ∧
  «内閣府令で定める事由により超えることとなつた» w.«to第十六条の四の事実» «銀行» (w.«第十七条の七_承認に係る会社» k) ∧
  w.«法第十六条の四第二項ただし書の承認を求める» k = true

instance (w : «第十七条の七の事実») (b : Ref «民法».«人») (k : Ref «第十七条の七の承認の申請») :
    Decidable («第十七条の七の承認を受けようとする» w b k) := by
  unfold «第十七条の七の承認を受けようとする»; infer_instance

/-! ## 第三項 議決権の数え方 -/

/-- 第三項: 法第二条第十一項の規定は、第一項第三号に規定する議決権について準用する。 -/
@[provision "17_7/3", term "法第二条第十一項の規定は、第一項第三号に規定する議決権について準用する" en "Article 2, paragraph 11 of the Act applies mutatis mutandis to the voting rights prescribed in paragraph 1, item 3", entity]
structure «第十七条の七第三項の準用» where
  deriving Repr, DecidableEq

/-- 第三項: 第一項第三号に規定する議決権。「保有者たち」が会社 c について保有する議決権の数（法第二条第十一項に
より数える。）。 -/
@[provision "17_7/3", term "第一項第三号に規定する議決権" en "voting rights prescribed in paragraph 1, item 3", applies "356AC0000000059:2/11"]
def «第十七条の七第一項第三号の議決権の数» (w : «子会社の事実») («保有者たち» : List (Ref «民法».«人»))
    (c : Ref «民法».«人») : Nat :=
  «保有する議決権の数の合計» w «保有者たち» c

/-- 第一項第三号: 当該承認に係る国内の会社の議決権のうちその基準議決権数を超えて取得し、又は保有する
こととなつた部分の議決権の数（銀行又はその子会社が合算して保有する議決権の数から基準議決権数を減じた
数。超えていなければ零。合算する銀行又はその子会社（法第十六条の四第七項）は、その議決権を内閣府令で定める事由により
基準議決権数を超えて取得し、又は保有することとなつた日について定める。その日がなければ零。）。 -/
@[provision "17_7/1/3", term "当該承認に係る国内の会社の議決権のうちその基準議決権数を超えて取得し、又は保有することとなつた部分の議決権" en "voting rights of the domestic company to which the approval pertains acquired or held in excess of its base number of voting rights"]
def «第十七条の七の基準議決権数を超える部分の議決権の数» (w : «第十七条の七の事実») («銀行» : Ref «民法».«人»)
    (k : Ref «第十七条の七の承認の申請») : Rat :=
  let c := w.«第十七条の七_承認に係る会社» k
  match w.«内閣府令で定める事由により超えることとなつた日» «銀行» c with
  | some d =>
    let n := «第十七条の七第一項第三号の議決権の数» w.«to子会社の事実»
      («合算する銀行又はその子会社» d w.«to第十六条の二の事実» «銀行» c) c
    max 0 ((n : Rat) - «基準議決権数» w.«to人及び法人の事実» c)
  | none => 0

/-! ## 第一項 添付書面と承認申請書の提出 -/

/-- 第一項各号: 承認申請書に添付すべき書面。 -/
@[provision "17_7/1", term "次に掲げる書面" en "the following documents"]
def «第十七条の七第一項の添付書面» : List «第十七条の七の書面» :=
  [.«理由書», .«国内の会社の名称及び業務の内容を記載した書面»,
    .«超える部分の議決権の処分の方法に関する方針を記載した書面», .«審査の参考となるべき事項を記載した書面»]

/-- 第一項: 銀行は、法第十六条の四第二項ただし書の規定による基準議決権数を超えて議決権を保有することに
ついての承認を受けようとするときは、承認申請書に各号の書面を添付して金融庁長官に提出しなければならない
（銀行が金融庁長官に対して負う。期限の定めはない。）。 -/
@[provision "17_7/1", term "銀行は、法第十六条の四第二項ただし書の規定による基準議決権数を超えて議決権を保有することについての承認を受けようとするときは、承認申請書に次に掲げる書面を添付して金融庁長官に提出しなければならない" en "a bank seeking approval under the proviso to Article 16-4, paragraph 2 of the Act to hold voting rights exceeding the base number must submit a written application with the following documents attached to the Commissioner of the Financial Services Agency"]
def «第十七条の七第一項の承認申請書の提出義務» (w : «第十七条の七の事実») («銀行» : Ref «民法».«人»)
    (k : Ref «第十七条の七の承認の申請») : Option (Duty «民法».«人» «国家行政組織法».«行政機関») :=
  if «第十七条の七の承認を受けようとする» w «銀行» k then
    some { obligor := .person «銀行», owedTo := .organ «金融庁設置法».«金融庁長官», deadline := .continuing }
  else none

/-- 第一項の義務を満たす: 義務が生じていれば、各号の書面をすべて添付した承認申請書を金融庁長官に提出して
いる。 -/
@[provision "17_7/1"]
def «第十七条の七第一項の提出義務を満たす» (w : «第十七条の七の事実») («銀行» : Ref «民法».«人»)
    (k : Ref «第十七条の七の承認の申請») : Prop :=
  ∀ _d ∈ («第十七条の七第一項の承認申請書の提出義務» w «銀行» k).toList,
    w.«第十七条の七の承認申請書を金融庁長官に提出した» k = true ∧
    ∀ s ∈ «第十七条の七第一項の添付書面», s ∈ w.«第十七条の七の承認申請書に添付した書面» k

instance (w : «第十七条の七の事実») (b : Ref «民法».«人») (k : Ref «第十七条の七の承認の申請») :
    Decidable («第十七条の七第一項の提出義務を満たす» w b k) := by
  unfold «第十七条の七第一項の提出義務を満たす»; infer_instance

/-! ## 第二項 審査 -/

/-- 第二項: 前項の規定による承認の申請があつた（承認を受けようとする銀行が承認申請書を提出した。）。 -/
@[provision "17_7/2", term "前項の規定による承認の申請があつた" en "an application for approval under the preceding paragraph has been made"]
def «第十七条の七第一項の規定による承認の申請があつた» (w : «第十七条の七の事実») («銀行» : Ref «民法».«人»)
    (k : Ref «第十七条の七の承認の申請») : Prop :=
  «第十七条の七の承認を受けようとする» w «銀行» k ∧
  w.«第十七条の七の承認申請書を金融庁長官に提出した» k = true

instance (w : «第十七条の七の事実») (b : Ref «民法».«人») (k : Ref «第十七条の七の承認の申請») :
    Decidable («第十七条の七第一項の規定による承認の申請があつた» w b k) := by
  unfold «第十七条の七第一項の規定による承認の申請があつた»; infer_instance

/-- 第二項: 当該申請をした銀行又はその子会社が基準議決権数を超えて議決権を保有することについてやむを得
ないと認められる理由がある（金融庁長官の判断に委ねられる。）。 -/
@[provision "17_7/2", term "当該申請をした銀行又はその子会社が基準議決権数を超えて議決権を保有することについてやむを得ないと認められる理由がある" en "there is an unavoidable reason for the bank that made the application or its subsidiaries to hold voting rights exceeding the base number of voting rights" status "open"]
def «第十七条の七のやむを得ないと認められる理由がある» (w : «第十七条の七の事実»)
    (k : Ref «第十七条の七の承認の申請») : Prop :=
  w.«基準議決権数を超えて保有することについてやむを得ないと認められる理由がある» k = true

instance (w : «第十七条の七の事実») (k : Ref «第十七条の七の承認の申請») :
    Decidable («第十七条の七のやむを得ないと認められる理由がある» w k) := by
  unfold «第十七条の七のやむを得ないと認められる理由がある»; infer_instance

/-- 第二項: 金融庁長官は、前項の規定による承認の申請があつたときは、当該申請をした銀行又はその子会社が
基準議決権数を超えて議決権を保有することについてやむを得ないと認められる理由があるかどうかを審査する
ものとする（金融庁長官が申請をした銀行に対して負う。期限の定めはない。）。 -/
@[provision "17_7/2", term "金融庁長官は、前項の規定による承認の申請があつたときは、当該申請をした銀行又はその子会社が基準議決権数を超えて議決権を保有することについてやむを得ないと認められる理由があるかどうかを審査するものとする" actor "金融庁長官" en "when an application for approval under the preceding paragraph has been made, the Commissioner of the Financial Services Agency shall examine whether there is an unavoidable reason for the bank that made the application or its subsidiaries to hold voting rights exceeding the base number"]
def «第十七条の七第二項の審査義務» (w : «第十七条の七の事実») («銀行» : Ref «民法».«人»)
    (k : Ref «第十七条の七の承認の申請») : Option (Duty «民法».«人» «国家行政組織法».«行政機関») :=
  if «第十七条の七第一項の規定による承認の申請があつた» w «銀行» k then
    some { obligor := .organ «金融庁設置法».«金融庁長官», owedTo := .person «銀行», deadline := .continuing }
  else none

/-- 第二項の義務を満たす: 申請があつたときは、金融庁長官がやむを得ないと認められる理由があるかどうかを
審査している。 -/
@[provision "17_7/2"]
def «第十七条の七第二項の審査義務を満たす» (w : «第十七条の七の事実») («銀行» : Ref «民法».«人»)
    (k : Ref «第十七条の七の承認の申請») : Prop :=
  ∀ _d ∈ («第十七条の七第二項の審査義務» w «銀行» k).toList,
    w.«金融庁長官がやむを得ないと認められる理由があるかどうかを審査した» k = true

instance (w : «第十七条の七の事実») (b : Ref «民法».«人») (k : Ref «第十七条の七の承認の申請») :
    Decidable («第十七条の七第二項の審査義務を満たす» w b k) := by
  unfold «第十七条の七第二項の審査義務を満たす»; infer_instance

end «銀行法施行規則»
