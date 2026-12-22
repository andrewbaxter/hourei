import Horei
import Law.L129AC0000000089.Persons
import Law.L323AC0000000120.Organs
import Law.L410AC0000000130.Organs
import Law.L356AC0000000059.Art2
import Law.L356AC0000000059.Art52_24

/-! # 銀行法施行規則 第三十四条の二十一（基準議決権数を超えて議決権を保有することについての承認の申請）

銀行持株会社が法第五十二条の二十四第二項ただし書の承認を受けようとするときの承認申請書の提出と
添付書面（第一項）、金融庁長官の審査（第二項）、第一項第三号の議決権への法第二条第十一項の準用
（第三項）を符号化する。

* 申請者が銀行持株会社であるかは法第二条第十三項の `«銀行持株会社»`、議決権の数え方は同条第十一項の
  `«保有する議決権の数の合計»` を用いる。
* 法第五十二条の二十四の参照:
  - 基準議決権数は同条第一項の `«第五十二条の二十四_基準議決権数»` を呼ぶ。
  - 同条第一項の「国内の会社」は同項の `«第五十二条の二十四の国内の会社»` を、申請をした銀行持株会社と承認に
    係る会社について呼ぶ。
  - 合算する銀行持株会社又はその子会社の範囲は同条第七項の `«第五十二条の二十四_合算する銀行持株会社又はその子会社»`
    による（旧符号化は銀行持株会社とその子会社の番号の一覧を用い、第七項のみなしを見ていなかつた。）。
  - 承認を受けようとすることは、銀行持株会社が承認に係る国内の会社について同条第二項の内閣府令で定める事由に
    より基準議決権数を超えることとなつた場合に、その承認を求める意思があることとする（銀行についての第十七条の
    七と同じ。旧符号化は承認を求める意思だけを入力としていたが、同項ただし書の承認は同項の事由がある場合に
    限られる。）。
* 第二項の「やむを得ないと認められる理由」は判断を要する語であり `status "open"` の入力とする。
* 提出及び審査には期限の定めがないので、`Deadline.continuing` とする。
* 添付書面の記載内容（会社の名称、処分の方針等）は書面ごとの列挙で表し、その内容の当否は問わない。

読み方（関係による符号化。`Horei.Relation`）:

* 銀行持株会社と承認に係る会社は人（`Ref «民法».«人»`）である。一の承認の申請は実体
  （`«第三十四条の二十一の承認の申請»`）であり、銀行持株会社の事実 `«第三十四条の二十一_承認の申請»` がその申請を
  すべて挙げ、承認に係る会社・承認を求める意思・提出・添付した書面・審査・やむを得ない理由はその申請の事実で
  ある。本条の状況 `«第三十四条の二十一の事実»` は法第五十二条の二十四の `«第五十二条の二十四の事実»` を拡張する
  （旧符号化は申請の記録に銀行持株会社・会社の記録と同条の事実を持たせ、会社の事実を番号で引いていた。）。
* 承認申請書は金融庁長官に提出し、金融庁長官が審査する（本条が金融庁長官を名指すので、法第五十九条の委任に
  よらない。）。提出の義務は銀行持株会社が金融庁長官に対して、審査の義務は金融庁長官が申請をした銀行持株会社に
  対して負う（旧符号化は `Option Deadline` を返していた。）。
-/

-- lint: allow reference 34_21/1/4 第四号の「次項の規定による審査」は添付書面の目的を示すだけで、書面を添付すべきかは審査の結果や審査義務に左右されない。

open Horei «銀行法»

namespace «銀行法施行規則»

instrument "357M50000040010" "357M50000040010_20260930_508M60000002086" "府省令" "銀行法施行規則"

/-! ## 事実 -/

/-- 第一項各号: 基準議決権数を超えて議決権を保有することについての承認申請書に添付する書面（第二号・第三号の
書面は当該申請に係る国内の会社についてのもの）。 -/
@[provision "34_21/1", term "書面" en "document"]
inductive «基準議決権数超過保有の承認の添付書面» where
  /-- 第一号: 理由書。 -/
  | «理由書»
  /-- 第二号: 当該承認に係る国内の会社の名称及び業務の内容を記載した書面。 -/
  | «国内の会社の名称及び業務の内容»
  /-- 第三号: 当該承認に係る国内の会社の議決権のうちその基準議決権数を超えて取得し、又は保有する
  こととなつた部分の議決権の処分の方法に関する方針を記載した書面。 -/
  | «超える部分の議決権の処分の方法に関する方針»
  /-- 第四号: その他次項の規定による審査をするため参考となるべき事項を記載した書面。 -/
  | «審査の参考となるべき事項»
  deriving Repr, DecidableEq
attribute [provision "34_21/1/1", term "理由書" en "statement of reasons"] «銀行法施行規則».«基準議決権数超過保有の承認の添付書面».«理由書»
attribute [provision "34_21/1/2", term "当該承認に係る国内の会社の名称及び業務の内容を記載した書面" en "document stating the name and business of the domestic company to which the approval pertains"] «銀行法施行規則».«基準議決権数超過保有の承認の添付書面».«国内の会社の名称及び業務の内容»
attribute [provision "34_21/1/3", term "当該承認に係る国内の会社の議決権のうちその基準議決権数を超えて取得し、又は保有することとなつた部分の議決権の処分の方法に関する方針を記載した書面" en "document stating the policy on how to dispose of the voting rights of the domestic company to which the approval pertains acquired or held in excess of its base number of voting rights"] «銀行法施行規則».«基準議決権数超過保有の承認の添付書面».«超える部分の議決権の処分の方法に関する方針»
attribute [provision "34_21/1/4", term "その他次項の規定による審査をするため参考となるべき事項を記載した書面" en "any other document stating matters that serve as a reference for the examination under the following paragraph"] «銀行法施行規則».«基準議決権数超過保有の承認の添付書面».«審査の参考となるべき事項»

/-- 第一項: 銀行持株会社がする、法第五十二条の二十四第二項ただし書の規定による承認の申請（一の申請）。 -/
@[provision "34_21/2", term "承認の申請" en "application for approval", entity]
structure «第三十四条の二十一の承認の申請» where
  deriving Repr, DecidableEq

/-- 第三十四条の二十一の判断に必要な、銀行持株会社がする承認の申請に関する事実。 -/
@[provision "34_21", situation]
structure «第三十四条の二十一の事実» extends «銀行法».«第五十二条の二十四の事実» where
  /-- 第一項: その者がする承認の申請（すべてを挙げる。）。 -/
  «第三十四条の二十一_承認の申請» : Ref «民法».«人» → List (Ref «第三十四条の二十一の承認の申請»)
  /-- 第一項: 当該承認に係る会社（法第五十二条の二十四第一項の国内の会社であるかを同条で判断する。）。 -/
  «第三十四条の二十一_承認に係る会社» : Ref «第三十四条の二十一の承認の申請» → Ref «民法».«人»
  /-- 第一項: 法第五十二条の二十四第二項ただし書の規定による承認を求めるか。 -/
  «法第五十二条の二十四第二項ただし書の承認を求める» : Ref «第三十四条の二十一の承認の申請» → Bool
  /-- 第一項: 承認申請書を金融庁長官に提出したか。 -/
  «第三十四条の二十一の承認申請書を金融庁長官に提出した» : Ref «第三十四条の二十一の承認の申請» → Bool
  /-- 第一項各号: 承認申請書に添付した書面。 -/
  «第三十四条の二十一の承認申請書に添付した書面» :
    Ref «第三十四条の二十一の承認の申請» → List «基準議決権数超過保有の承認の添付書面»
  /-- 第二項: 銀行持株会社又はその子会社が基準議決権数を超えて議決権を保有することについてやむを得ないと
  認められる理由があるか（判断を要する事項）。 -/
  «第三十四条の二十一_やむを得ないと認められる理由がある» : Ref «第三十四条の二十一の承認の申請» → Bool
  /-- 第二項: 金融庁長官が、やむを得ないと認められる理由があるかどうかを審査したか。 -/
  «第三十四条の二十一_金融庁長官がやむを得ないと認められる理由があるかどうかを審査した» :
    Ref «第三十四条の二十一の承認の申請» → Bool
attribute [provision "34_21/2", term "当該申請をした銀行持株会社" en "the bank holding company that made the application"] «銀行法施行規則».«第三十四条の二十一の事実».«第三十四条の二十一_承認の申請»
attribute [provision "34_21/1/2", term "当該承認に係る国内の会社" en "domestic company to which the approval pertains"] «銀行法施行規則».«第三十四条の二十一の事実».«第三十四条の二十一_承認に係る会社»
attribute [provision "34_21/1", term "法第五十二条の二十四第二項ただし書の規定による承認を受けようとする" en "seeks approval under the proviso to Article 52-24, paragraph 2 of the Act"] «銀行法施行規則».«第三十四条の二十一の事実».«法第五十二条の二十四第二項ただし書の承認を求める»
attribute [provision "34_21/1", term "金融庁長官に提出" en "submits to the Commissioner of the Financial Services Agency"] «銀行法施行規則».«第三十四条の二十一の事実».«第三十四条の二十一の承認申請書を金融庁長官に提出した»
attribute [provision "34_21/1", term "承認申請書に次に掲げる書面を添付" en "attaches the following documents to the written application for approval"] «銀行法施行規則».«第三十四条の二十一の事実».«第三十四条の二十一の承認申請書に添付した書面»
attribute [provision "34_21/2", term "当該申請をした銀行持株会社又はその子会社が基準議決権数を超えて議決権を保有することについてやむを得ないと認められる理由がある" en "there is an unavoidable reason for the bank holding company that made the application or its subsidiaries to hold voting rights exceeding the base number of voting rights"] «銀行法施行規則».«第三十四条の二十一の事実».«第三十四条の二十一_やむを得ないと認められる理由がある»
attribute [provision "34_21/2", term "当該申請をした銀行持株会社又はその子会社が基準議決権数を超えて議決権を保有することについてやむを得ないと認められる理由があるかどうかを審査する" actor "金融庁長官" en "examines whether there is an unavoidable reason for the bank holding company that made the application or its subsidiaries to hold voting rights exceeding the base number of voting rights"] «銀行法施行規則».«第三十四条の二十一の事実».«第三十四条の二十一_金融庁長官がやむを得ないと認められる理由があるかどうかを審査した»

/-! ## 法第五十二条の二十四の参照 -/

/-- 法第五十二条の二十四第一項の国内の会社: 当該承認に係る会社が、申請をした銀行持株会社について同項の国内の
会社（同項括弧書の会社を除く。）である。 -/
@[provision "34_21/1/2", term "当該承認に係る国内の会社" en "domestic company to which the approval pertains"]
def «法第五十二条の二十四第一項の国内の会社» (w : «第三十四条の二十一の事実») («銀行持株会社» : Ref «民法».«人»)
    (k : Ref «第三十四条の二十一の承認の申請») : Prop :=
  «第五十二条の二十四の国内の会社» w.«to第五十二条の二十四の事実» «銀行持株会社» (w.«第三十四条の二十一_承認に係る会社» k)

instance (w : «第三十四条の二十一の事実») (b : Ref «民法».«人») (k : Ref «第三十四条の二十一の承認の申請») :
    Decidable («法第五十二条の二十四第一項の国内の会社» w b k) := by
  unfold «法第五十二条の二十四第一項の国内の会社»; infer_instance

/-! ## 第三項 議決権（法第二条第十一項の準用） -/

/-- 第三項: 法第二条第十一項の規定は、第一項第三号に規定する議決権について準用する。 -/
@[provision "34_21/3", term "法第二条第十一項の規定は、第一項第三号に規定する議決権について準用する" en "Article 2, paragraph 11 of the Act applies mutatis mutandis to the voting rights prescribed in paragraph 1, item 3", entity]
structure «第三十四条の二十一第三項の準用» where
  deriving Repr, DecidableEq

/-- 第三項: 第一項第三号に規定する議決権。承認を受けようとする銀行持株会社及びその子会社（法第五十二条の
二十四第七項により、同項の会社の議決権については特定子会社を除く。）が承認に係る国内の会社について合算して
保有する議決権の数（法第二条第十一項により数える。）。 -/
@[provision "34_21/3", term "第一項第三号に規定する議決権" en "voting rights prescribed in paragraph 1, item 3", applies "356AC0000000059:2/11"]
def «第三十四条の二十一第一項第三号の議決権の数» (w : «第三十四条の二十一の事実») («銀行持株会社» : Ref «民法».«人»)
    (k : Ref «第三十四条の二十一の承認の申請») : Nat :=
  let c := w.«第三十四条の二十一_承認に係る会社» k
  «保有する議決権の数の合計» w.«to子会社の事実»
    («第五十二条の二十四_合算する銀行持株会社又はその子会社» w.«to第十六条の二の事実» «銀行持株会社» c) c

/-- 第一項第三号: 銀行持株会社又はその子会社が、承認に係る国内の会社の議決権を合算してその基準議決権数を
超えて保有する（百倍した議決権の数を総株主等の議決権の十五倍と比べる。）。 -/
@[provision "34_21/1/3", term "その基準議決権数を超えて取得し、又は保有することとなつた" en "came to acquire or hold in excess of its base number of voting rights"]
def «第三十四条の二十一の基準議決権数を超えて保有する» (w : «第三十四条の二十一の事実»)
    («銀行持株会社» : Ref «民法».«人») (k : Ref «第三十四条の二十一の承認の申請») : Prop :=
  «法第五十二条の二十四第一項の国内の会社» w «銀行持株会社» k ∧
  «第三十四条の二十一第一項第三号の議決権の数» w «銀行持株会社» k * 100 >
    «総株主等の議決権» w.«to人及び法人の事実» (w.«第三十四条の二十一_承認に係る会社» k) * 15

instance (w : «第三十四条の二十一の事実») (b : Ref «民法».«人») (k : Ref «第三十四条の二十一の承認の申請») :
    Decidable («第三十四条の二十一の基準議決権数を超えて保有する» w b k) := by
  unfold «第三十四条の二十一の基準議決権数を超えて保有する»; infer_instance

/-- 第一項第三号: 承認に係る国内の会社の議決権のうち、その基準議決権数を超えて取得し、又は保有することと
なつた部分の議決権の数。超えていなければ 0。基準議決権数は法第五十二条の二十四第一項の定義を呼ぶ。 -/
@[provision "34_21/1/3", term "当該承認に係る国内の会社の議決権のうちその基準議決権数を超えて取得し、又は保有することとなつた部分の議決権" en "voting rights of the domestic company to which the approval pertains acquired or held in excess of its base number of voting rights"]
def «第三十四条の二十一の基準議決権数を超える部分の議決権の数» (w : «第三十四条の二十一の事実»)
    («銀行持株会社» : Ref «民法».«人») (k : Ref «第三十四条の二十一の承認の申請») : Rat :=
  if «第三十四条の二十一の基準議決権数を超えて保有する» w «銀行持株会社» k then
    («第三十四条の二十一第一項第三号の議決権の数» w «銀行持株会社» k : Rat) -
      «第五十二条の二十四_基準議決権数» w.«to人及び法人の事実» (w.«第三十四条の二十一_承認に係る会社» k)
  else 0

/-! ## 第一項 承認申請書の提出 -/

/-- 第一項: 銀行持株会社が法第五十二条の二十四第二項ただし書の規定による承認を受けようとするとき（銀行持株会社が、
その申請に係る国内の会社の議決権を同項の内閣府令で定める事由により基準議決権数を超えて取得し、又は保有する
こととなつた場合に、その承認を求める。）。 -/
@[provision "34_21/1", term "法第五十二条の二十四第二項ただし書の規定による承認を受けようとする" en "seeks approval under the proviso to Article 52-24, paragraph 2 of the Act"]
def «基準議決権数超過保有の承認を受けようとする» (w : «第三十四条の二十一の事実»)
    («銀行持株会社» : Ref «民法».«人») (k : Ref «第三十四条の二十一の承認の申請») : Prop :=
  «銀行法».«銀行持株会社» w.«to持株会社の事実» «銀行持株会社» ∧
  k ∈ w.«第三十四条の二十一_承認の申請» «銀行持株会社» ∧
  «法第五十二条の二十四第一項の国内の会社» w «銀行持株会社» k ∧
  «第五十二条の二十四_内閣府令で定める事由により超えることとなつた» w.«to第五十二条の二十四の事実» «銀行持株会社»
    (w.«第三十四条の二十一_承認に係る会社» k) ∧
  w.«法第五十二条の二十四第二項ただし書の承認を求める» k = true

instance (w : «第三十四条の二十一の事実») (b : Ref «民法».«人») (k : Ref «第三十四条の二十一の承認の申請») :
    Decidable («基準議決権数超過保有の承認を受けようとする» w b k) := by
  unfold «基準議決権数超過保有の承認を受けようとする»; infer_instance

/-- 第一項各号: 承認申請書に添付すべき書面。 -/
@[provision "34_21/1", term "次に掲げる書面" en "the following documents"]
def «基準議決権数超過保有の承認の添付すべき書面» : List «基準議決権数超過保有の承認の添付書面» :=
  [.«理由書», .«国内の会社の名称及び業務の内容», .«超える部分の議決権の処分の方法に関する方針»,
    .«審査の参考となるべき事項»]

/-- 第一項: 銀行持株会社は、法第五十二条の二十四第二項ただし書の規定による承認を受けようとするときは、
承認申請書に次に掲げる書面を添付して金融庁長官に提出しなければならない（銀行持株会社が金融庁長官に対して
負う。期限の定めはない。）。 -/
@[provision "34_21/1", term "銀行持株会社は、法第五十二条の二十四第二項ただし書の規定による承認を受けようとするときは、承認申請書に次に掲げる書面を添付して金融庁長官に提出しなければならない" en "a bank holding company seeking approval under the proviso to Article 52-24, paragraph 2 of the Act must submit a written application with the following documents attached to the Commissioner of the Financial Services Agency"]
def «基準議決権数超過保有の承認申請書の提出義務» (w : «第三十四条の二十一の事実»)
    («銀行持株会社» : Ref «民法».«人») (k : Ref «第三十四条の二十一の承認の申請») :
    Option (Duty «民法».«人» «国家行政組織法».«行政機関») :=
  if «基準議決権数超過保有の承認を受けようとする» w «銀行持株会社» k then
    some { obligor := .person «銀行持株会社», owedTo := .organ «金融庁設置法».«金融庁長官»,
           deadline := .continuing }
  else none

/-- 第一項の義務を満たす: 義務が生じていれば、承認申請書を金融庁長官に提出し、各号の書面をすべて添付した。 -/
@[provision "34_21/1"]
def «基準議決権数超過保有の承認申請書の提出義務を満たす» (w : «第三十四条の二十一の事実»)
    («銀行持株会社» : Ref «民法».«人») (k : Ref «第三十四条の二十一の承認の申請») : Prop :=
  ∀ _d ∈ («基準議決権数超過保有の承認申請書の提出義務» w «銀行持株会社» k).toList,
    w.«第三十四条の二十一の承認申請書を金融庁長官に提出した» k = true ∧
    ∀ s ∈ «基準議決権数超過保有の承認の添付すべき書面»,
      s ∈ w.«第三十四条の二十一の承認申請書に添付した書面» k

instance (w : «第三十四条の二十一の事実») (b : Ref «民法».«人») (k : Ref «第三十四条の二十一の承認の申請») :
    Decidable («基準議決権数超過保有の承認申請書の提出義務を満たす» w b k) := by
  unfold «基準議決権数超過保有の承認申請書の提出義務を満たす»; infer_instance

/-! ## 第二項 審査 -/

/-- 第二項: 当該申請をした銀行持株会社又はその子会社が基準議決権数を超えて議決権を保有することについて
やむを得ないと認められる理由がある（判断を要する事項）。 -/
@[provision "34_21/2", term "当該申請をした銀行持株会社又はその子会社が基準議決権数を超えて議決権を保有することについてやむを得ないと認められる理由がある" en "there is an unavoidable reason for the bank holding company that made the application or its subsidiaries to hold voting rights exceeding the base number of voting rights" status "open"]
def «基準議決権数を超えて保有することについてやむを得ないと認められる理由» (w : «第三十四条の二十一の事実»)
    (k : Ref «第三十四条の二十一の承認の申請») : Prop :=
  w.«第三十四条の二十一_やむを得ないと認められる理由がある» k = true

instance (w : «第三十四条の二十一の事実») (k : Ref «第三十四条の二十一の承認の申請») :
    Decidable («基準議決権数を超えて保有することについてやむを得ないと認められる理由» w k) := by
  unfold «基準議決権数を超えて保有することについてやむを得ないと認められる理由»; infer_instance

/-- 第二項: 前項の規定による承認の申請があつた（銀行持株会社が承認を受けようとして承認申請書を提出した。）。 -/
@[provision "34_21/2", term "前項の規定による承認の申請があつた" en "an application for approval under the preceding paragraph has been made"]
def «第三十四条の二十一第一項の規定による承認の申請があつた» (w : «第三十四条の二十一の事実»)
    («銀行持株会社» : Ref «民法».«人») (k : Ref «第三十四条の二十一の承認の申請») : Prop :=
  «基準議決権数超過保有の承認を受けようとする» w «銀行持株会社» k ∧
  w.«第三十四条の二十一の承認申請書を金融庁長官に提出した» k = true

instance (w : «第三十四条の二十一の事実») (b : Ref «民法».«人») (k : Ref «第三十四条の二十一の承認の申請») :
    Decidable («第三十四条の二十一第一項の規定による承認の申請があつた» w b k) := by
  unfold «第三十四条の二十一第一項の規定による承認の申請があつた»; infer_instance

/-- 第二項: 金融庁長官は、前項の規定による承認の申請があつたときは、当該申請をした銀行持株会社又は
その子会社が基準議決権数を超えて議決権を保有することについてやむを得ないと認められる理由があるか
どうかを審査するものとする（金融庁長官が申請をした銀行持株会社に対して負う。期限の定めはない。）。 -/
@[provision "34_21/2", term "金融庁長官は、前項の規定による承認の申請があつたときは、当該申請をした銀行持株会社又はその子会社が基準議決権数を超えて議決権を保有することについてやむを得ないと認められる理由があるかどうかを審査するものとする" actor "金融庁長官" en "when an application for approval under the preceding paragraph has been made, the Commissioner of the Financial Services Agency shall examine whether there is an unavoidable reason for the bank holding company that made the application or its subsidiaries to hold voting rights exceeding the base number"]
def «基準議決権数超過保有の承認の審査義務» (w : «第三十四条の二十一の事実»)
    («銀行持株会社» : Ref «民法».«人») (k : Ref «第三十四条の二十一の承認の申請») :
    Option (Duty «民法».«人» «国家行政組織法».«行政機関») :=
  if «第三十四条の二十一第一項の規定による承認の申請があつた» w «銀行持株会社» k then
    some { obligor := .organ «金融庁設置法».«金融庁長官», owedTo := .person «銀行持株会社»,
           deadline := .continuing }
  else none

/-- 第二項の義務を満たす: 金融庁長官が、やむを得ないと認められる理由があるかどうかを審査した
（義務が生じない場合を含む。）。 -/
@[provision "34_21/2"]
def «基準議決権数超過保有の承認の審査義務を満たす» (w : «第三十四条の二十一の事実»)
    («銀行持株会社» : Ref «民法».«人») (k : Ref «第三十四条の二十一の承認の申請») : Prop :=
  ∀ _d ∈ («基準議決権数超過保有の承認の審査義務» w «銀行持株会社» k).toList,
    w.«第三十四条の二十一_金融庁長官がやむを得ないと認められる理由があるかどうかを審査した» k = true

instance (w : «第三十四条の二十一の事実») (b : Ref «民法».«人») (k : Ref «第三十四条の二十一の承認の申請») :
    Decidable («基準議決権数超過保有の承認の審査義務を満たす» w b k) := by
  unfold «基準議決権数超過保有の承認の審査義務を満たす»; infer_instance

end «銀行法施行規則»
