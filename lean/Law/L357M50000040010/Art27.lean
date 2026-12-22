import Horei
import Law.L323AC0000000120.Organs
import Law.L356AC0000000059.Art2
import Law.L356AC0000000059.Art41
import Law.L356AC0000000059.Art59

/-! # 銀行法施行規則 第二十七条（免許の効力に係る承認の申請等）

法第四十一条第四号括弧書の承認（免許を受けた日から六月以内に業務を開始しないことについての承認）の
申請書の提出（第一項）と、金融庁長官の審査の基準（第二項第一号〜第三号）を符号化する。

読み方（関係による符号化。`Horei.Relation`）:

* 免許を受けた者は人（`Ref «民法».«人»`）であり、承認の申請は実体（`«第二十七条の承認の申請»`）である。
  規定は免許を受けた者を `«免許を受けた者»` として、申請をその実体として受け取る。その者がその申請により
  承認を受けようとすることは、その者とその申請の間の事実とする（旧符号化では一つの記録に法第四十一条の
  事実と並べていた。）。承認申請書の提出、理由書の添付、第二項第二号・第三号の見込み、審査をしたことは、
  その申請についての事実である。
* 免許を受けた者であるかは法第二条の事実 `«第四条第一項の免許を受けている»` による。
* 第二項第一号の「やむを得ないと認められる理由」は法第四十一条第四号括弧書の「やむを得ない理由」と同じ事実
  であり、同条の `«第四十一条第四号のやむを得ない理由»`（不確定概念）を同じ人について呼ぶ。第二号・第三号の
  見込みは不確定概念（`status "open"`）の入力とする。
* 承認は法第四十一条第四号の内閣総理大臣の権限（`«第四十一条第四号の承認の権限»`）であり、本条が名指す
  金融庁長官は法第五十九条第一項による受任者である。申請書の提出先及び審査をする行政機関は、その権限を
  その者について行う行政機関（法第五十九条 `«権限を行う行政機関»`。政令で定める留保・再委任がなければ
  金融庁長官）とする。
* 申請書の提出及び審査には期限の定めがないので `Deadline.continuing` とする（法第四十一条第四号の
  「あらかじめ」は承認を受ける時期の制限であり、同条で判断される。）。提出義務は免許を受けた者が行政機関に
  対して、審査義務は行政機関が申請をした者に対して負う。
-/


open Horei «銀行法»

namespace «銀行法施行規則»

instrument "357M50000040010" "357M50000040010_20260930_508M60000002086" "府省令" "銀行法施行規則"

/-! ## 事実 -/

/-- 第一項・第二項: 法第四十一条第四号の規定による承認についての一の申請。 -/
@[provision "27/2", term "承認の申請" en "application for approval", entity]
structure «第二十七条の承認の申請» where
  deriving Repr, DecidableEq

/-- 第一項・第二項: 法第四十一条第四号の承認の申請と審査に関する事実。免許を受けた者の事実は法第四十一条の
`«第四十一条の事実»`、権限を行う行政機関は法第五十九条の `«権限の委任の事実»` による。 -/
@[provision "27", situation]
structure «第二十七条の事実» extends «第四十一条の事実», «権限の委任の事実» where
  /-- 第一項: その者がその申請により法第四十一条第四号の規定による承認を受けようとするか。 -/
  «法第四十一条第四号の承認を受けようとする» :
    («免許を受けた者» : Ref «民法».«人») → («申請» : Ref «第二十七条の承認の申請») → Bool
  /-- 第一項: その申請について、承認申請書を金融庁長官に提出したか。 -/
  «法第四十一条第四号の承認申請書を金融庁長官に提出した» : Ref «第二十七条の承認の申請» → Bool
  /-- 第一項: その申請の承認申請書に理由書を添付したか。 -/
  «法第四十一条第四号の承認申請書に理由書を添付した» : Ref «第二十七条の承認の申請» → Bool
  /-- 第二項第二号: その申請について、合理的な期間内に業務を開始することができると見込まれるか（判断を要する
  事項）。 -/
  «合理的な期間内に業務を開始することができると見込まれる» : Ref «第二十七条の承認の申請» → Bool
  /-- 第二項第三号: その申請について、当該免許の際に審査の基礎となつた事項について業務の開始が見込まれる
  時期までに重大な変更がないと見込まれるか（判断を要する事項）。 -/
  «免許の審査の基礎となつた事項に業務開始見込時期まで重大な変更がないと見込まれる» :
    Ref «第二十七条の承認の申請» → Bool
  /-- 第二項: その申請について、金融庁長官が各号の基準に適合するかどうかを審査したか。 -/
  «法第四十一条第四号の承認の基準に適合するかどうかを審査した» : Ref «第二十七条の承認の申請» → Bool
attribute [provision "27/1", term "法第四十一条第四号の規定による承認を受けようとする" en "seeks approval under Article 41(iv) of the Act"] «銀行法施行規則».«第二十七条の事実».«法第四十一条第四号の承認を受けようとする»
attribute [provision "27/1", term "金融庁長官に提出" en "has submitted (the application for approval) to the Commissioner of the Financial Services Agency"] «銀行法施行規則».«第二十七条の事実».«法第四十一条第四号の承認申請書を金融庁長官に提出した»
attribute [provision "27/1", term "承認申請書に理由書を添付" en "has attached a statement of reasons to the application for approval"] «銀行法施行規則».«第二十七条の事実».«法第四十一条第四号の承認申請書に理由書を添付した»
attribute [provision "27/2", term "次に掲げる基準に適合するかどうかを審査" actor "金融庁長官" en "has examined whether it meets the following criteria"] «銀行法施行規則».«第二十七条の事実».«法第四十一条第四号の承認の基準に適合するかどうかを審査した»
attribute [provision "27/2/2", term "合理的な期間内に業務を開始することができると見込まれる" en "is expected to be able to commence business within a reasonable period"] «銀行法施行規則».«第二十七条の事実».«合理的な期間内に業務を開始することができると見込まれる»
attribute [provision "27/2/3", term "当該免許の際に審査の基礎となつた事項について業務の開始が見込まれる時期までに重大な変更がないと見込まれる" en "no material change is expected, by the time business is expected to commence, in the matters on which the examination at the time of the licence was based"] «銀行法施行規則».«第二十七条の事実».«免許の審査の基礎となつた事項に業務開始見込時期まで重大な変更がないと見込まれる»

/-! ## 第一項 -/

/-- 第一項: 法第四条第一項の内閣総理大臣の免許を受けた者が、その申請により法第四十一条第四号の規定による
承認を受けようとする。 -/
@[provision "27/1", term "法第四条第一項の内閣総理大臣の免許を受けた者は、法第四十一条第四号の規定による承認を受けようとする" en "a person who has obtained the licence of the Prime Minister under Article 4(1) of the Act seeks approval under Article 41(iv) of the Act"]
def «免許を受けた者が法第四十一条第四号の承認を受けようとする» (w : «第二十七条の事実»)
    («免許を受けた者» : Ref «民法».«人») («申請» : Ref «第二十七条の承認の申請») : Prop :=
  w.«第四条第一項の免許を受けている» «免許を受けた者» = true ∧
  w.«法第四十一条第四号の承認を受けようとする» «免許を受けた者» «申請» = true

instance (w : «第二十七条の事実») (p : Ref «民法».«人») (a : Ref «第二十七条の承認の申請») :
    Decidable («免許を受けた者が法第四十一条第四号の承認を受けようとする» w p a) := by
  unfold «免許を受けた者が法第四十一条第四号の承認を受けようとする»; infer_instance

/-- 第一項: 法第四条第一項の内閣総理大臣の免許を受けた者は、法第四十一条第四号の規定による承認を受け
ようとするときは、承認申請書に理由書を添付して金融庁長官に提出しなければならない。期限の定めはない。
免許を受けた者が、承認の権限を行う行政機関（法第五十九条。金融庁長官）に対して負う。 -/
@[provision "27/1", term "法第四条第一項の内閣総理大臣の免許を受けた者は、法第四十一条第四号の規定による承認を受けようとするときは、承認申請書に理由書を添付して金融庁長官に提出しなければならない" en "a person who has obtained the licence of the Prime Minister under Article 4(1) of the Act must, when seeking approval under Article 41(iv) of the Act, submit a written application for approval with a statement of reasons attached to the Commissioner of the Financial Services Agency"]
def «法第四十一条第四号の承認申請書の提出義務» (w : «第二十七条の事実»)
    («免許を受けた者» : Ref «民法».«人») («申請» : Ref «第二十七条の承認の申請») :
    Option (Duty «民法».«人» «国家行政組織法».«行政機関») :=
  if «免許を受けた者が法第四十一条第四号の承認を受けようとする» w «免許を受けた者» «申請» then
    some { obligor := .person «免許を受けた者»
           owedTo := .organ («権限を行う行政機関» w.«to権限の委任の事実» «第四十一条第四号の承認の権限»
             «免許を受けた者»)
           deadline := .continuing }
  else none

/-- 第一項の義務を満たす: 理由書を添付した承認申請書を金融庁長官に提出した（義務が生じない場合を含む。）。 -/
@[provision "27/1"]
def «法第四十一条第四号の承認申請書の提出義務を満たす» (w : «第二十七条の事実»)
    («免許を受けた者» : Ref «民法».«人») («申請» : Ref «第二十七条の承認の申請») : Prop :=
  ∀ _d ∈ («法第四十一条第四号の承認申請書の提出義務» w «免許を受けた者» «申請»).toList,
    w.«法第四十一条第四号の承認申請書を金融庁長官に提出した» «申請» = true ∧
    w.«法第四十一条第四号の承認申請書に理由書を添付した» «申請» = true

instance (w : «第二十七条の事実») (p : Ref «民法».«人») (a : Ref «第二十七条の承認の申請») :
    Decidable («法第四十一条第四号の承認申請書の提出義務を満たす» w p a) := by
  unfold «法第四十一条第四号の承認申請書の提出義務を満たす»; infer_instance

/-! ## 第二項 -/

/-- 第二項: 前項の規定による承認の申請があつた（免許を受けた者が承認を受けようとして承認申請書を
金融庁長官に提出した。）。 -/
@[provision "27/2", term "前項の規定による承認の申請があつた" en "an application for approval under the preceding paragraph has been filed"]
def «第二十七条第一項の規定による承認の申請があつた» (w : «第二十七条の事実»)
    («免許を受けた者» : Ref «民法».«人») («申請» : Ref «第二十七条の承認の申請») : Prop :=
  «免許を受けた者が法第四十一条第四号の承認を受けようとする» w «免許を受けた者» «申請» ∧
  w.«法第四十一条第四号の承認申請書を金融庁長官に提出した» «申請» = true

instance (w : «第二十七条の事実») (p : Ref «民法».«人») (a : Ref «第二十七条の承認の申請») :
    Decidable («第二十七条第一項の規定による承認の申請があつた» w p a) := by
  unfold «第二十七条第一項の規定による承認の申請があつた»; infer_instance

/-- 第二項第一号: 法第四条第一項の免許を受けた日から六月以内に業務を開始することができないことに
ついてやむを得ないと認められる理由があること（法第四十一条第四号のやむを得ない理由。不確定概念）。 -/
@[provision "27/2/1", term "法第四条第一項の免許を受けた日から六月以内に業務を開始することができないことについてやむを得ないと認められる理由があること" en "there is a reason found unavoidable for being unable to commence business within six months from the day of obtaining the licence under Article 4(1) of the Act"]
def «第二十七条第二項第一号の基準» (w : «第二十七条の事実») («免許を受けた者» : Ref «民法».«人») : Prop :=
  «第四十一条第四号のやむを得ない理由» w.«to第四十一条の事実» «免許を受けた者»

instance (w : «第二十七条の事実») (p : Ref «民法».«人») : Decidable («第二十七条第二項第一号の基準» w p) := by
  unfold «第二十七条第二項第一号の基準»; infer_instance

/-- 第二項第二号: 合理的な期間内に業務を開始することができると見込まれること（不確定概念）。 -/
@[provision "27/2/2", term "合理的な期間内に業務を開始することができると見込まれること"
    en "being expected to be able to commence business within a reasonable period" status "open"]
def «第二十七条第二項第二号の基準» (w : «第二十七条の事実») («申請» : Ref «第二十七条の承認の申請») : Prop :=
  w.«合理的な期間内に業務を開始することができると見込まれる» «申請» = true

instance (w : «第二十七条の事実») (a : Ref «第二十七条の承認の申請») :
    Decidable («第二十七条第二項第二号の基準» w a) := by
  unfold «第二十七条第二項第二号の基準»; infer_instance

/-- 第二項第三号: 当該免許の際に審査の基礎となつた事項について業務の開始が見込まれる時期までに重大な
変更がないと見込まれること（不確定概念）。 -/
@[provision "27/2/3", term "当該免許の際に審査の基礎となつた事項について業務の開始が見込まれる時期までに重大な変更がないと見込まれること" en "no material change being expected, by the time business is expected to commence, in the matters on which the examination at the time of the licence was based" status "open"]
def «第二十七条第二項第三号の基準» (w : «第二十七条の事実») («申請» : Ref «第二十七条の承認の申請») : Prop :=
  w.«免許の審査の基礎となつた事項に業務開始見込時期まで重大な変更がないと見込まれる» «申請» = true

instance (w : «第二十七条の事実») (a : Ref «第二十七条の承認の申請») :
    Decidable («第二十七条第二項第三号の基準» w a) := by
  unfold «第二十七条第二項第三号の基準»; infer_instance

/-- 第二項: 次に掲げる基準（第一号〜第三号）のすべてに適合する。第一号は申請をした免許を受けた者について、
第二号・第三号はその申請について判断する。 -/
@[provision "27/2", term "次に掲げる基準に適合する" en "meets the following criteria"]
def «第二十七条第二項の基準に適合する» (w : «第二十七条の事実»)
    («免許を受けた者» : Ref «民法».«人») («申請» : Ref «第二十七条の承認の申請») : Prop :=
  «第二十七条第二項第一号の基準» w «免許を受けた者» ∧ «第二十七条第二項第二号の基準» w «申請» ∧
    «第二十七条第二項第三号の基準» w «申請»

instance (w : «第二十七条の事実») (p : Ref «民法».«人») (a : Ref «第二十七条の承認の申請») :
    Decidable («第二十七条第二項の基準に適合する» w p a) := by
  unfold «第二十七条第二項の基準に適合する»; infer_instance

/-- 第二項: 金融庁長官は、前項の規定による承認の申請があつたときは、次に掲げる基準に適合するかどうかを
審査するものとする。期限の定めはない。承認の権限を行う行政機関（法第五十九条。金融庁長官）が申請をした者に
対して負う。 -/
@[provision "27/2", term "金融庁長官は、前項の規定による承認の申請があつたときは、次に掲げる基準に適合するかどうかを審査するものとする" en "when an application for approval under the preceding paragraph has been filed, the Commissioner of the Financial Services Agency shall examine whether it meets the following criteria"]
def «第二十七条第二項の審査義務» (w : «第二十七条の事実»)
    («免許を受けた者» : Ref «民法».«人») («申請» : Ref «第二十七条の承認の申請») :
    Option (Duty «民法».«人» «国家行政組織法».«行政機関») :=
  if «第二十七条第一項の規定による承認の申請があつた» w «免許を受けた者» «申請» then
    some { obligor := .organ («権限を行う行政機関» w.«to権限の委任の事実» «第四十一条第四号の承認の権限»
             «免許を受けた者»)
           owedTo := .person «免許を受けた者»
           deadline := .continuing }
  else none

/-- 第二項の義務を満たす: 金融庁長官が各号の基準に適合するかどうかを審査した（義務が生じない場合を
含む。）。 -/
@[provision "27/2"]
def «第二十七条第二項の審査義務を満たす» (w : «第二十七条の事実»)
    («免許を受けた者» : Ref «民法».«人») («申請» : Ref «第二十七条の承認の申請») : Prop :=
  ∀ _d ∈ («第二十七条第二項の審査義務» w «免許を受けた者» «申請»).toList,
    w.«法第四十一条第四号の承認の基準に適合するかどうかを審査した» «申請» = true

instance (w : «第二十七条の事実») (p : Ref «民法».«人») (a : Ref «第二十七条の承認の申請») :
    Decidable («第二十七条第二項の審査義務を満たす» w p a) := by
  unfold «第二十七条第二項の審査義務を満たす»; infer_instance

end «銀行法施行規則»
