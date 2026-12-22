import Horei
import Law.L323AC0000000120.Organs
import Law.L356AC0000000059.Art2
import Law.L356AC0000000059.Art52_9
import Law.L356AC0000000059.Art52_17
import Law.L356AC0000000059.Art55
import Law.L357M50000040010.Art5

/-! # 銀行法施行規則 第三十六条（認可の効力に係る承認の申請）

第一項（銀行、銀行主要株主又は銀行持株会社が法第五十五条第一項ただし書の承認を受けようとするときの承認申請書
と理由書の提出義務）、第二項（金融庁長官等の審査と第一号〜第三号の基準）を符号化する。

読み方（関係による符号化。`Horei.Relation`）:

* 承認は、法第五十五条第一項の一の認可（法第五十五条の実体 `«第五十五条の認可»`）について、その認可を受けた者が
  受けようとするものである。規定は状況と認可（`«認可»`）を受け取り、申請をする者はその認可を受けた者
  （`«第五十五条_認可を受けた者»`）とする。本条の状況 `«第三十六条の事実»` は法第五十五条の状況と第五条の
  `«金融庁長官等の事実»` を拡張する。
* 第一項の「銀行、銀行主要株主（法第五十二条の九第一項の認可のうち設立に係るものを受けた者を含む。）又は銀行
  持株会社（法第五十二条の十七第一項の認可を受けた者を含む。）」は法第五十五条第一項と同じ文言であり、同条の
  `«第五十五条_銀行銀行主要株主又は銀行持株会社»` を呼ぶ（括弧書は、認可の根拠となつた同条の取引等によつて
  判断する。）。参照符号化は、申請をする者が受けた法第五十二条の九・第五十二条の十七の認可の事実の記録の一覧を
  申請の記録に持たせ、本条で括弧書を判断していた。参照符号化は法第五十五条を呼ばなかつた（同条に申請が求める承認を
  判断する定義がないため）が、移行先の法第五十五条は認可を実体としているので、同条の認可について問う。
* 承認を受けようとすること（法第五十五条第一項ただし書の承認であること）は、その認可についての一つの事実を読む
  定義とする。
* 承認申請書は実体（`«第三十六条の承認申請書»`）であり、その認可について提出した承認申請書をすべて挙げる。提出
  した先（行政機関）、理由書の添付、金融庁長官等の審査はその申請書についての事実である。「金融庁長官等」は第五条の
  `«金融庁長官等»`（参照符号化は提出先を列挙の値で問うていた。）。
* 第一項の義務は申請をする者が負い、法第五十五条第一項ただし書の承認の権限を行う行政機関（法第五十九条）に対して
  負う（第五条と同じ。）。その権限の定数は法第五十五条が置いていないので、本条で
  `named% "銀行法第五十五条第一項ただし書の承認"` として置く（同条の移行がこの定数を置くときは同じ文字列とする。）。
* 第二項の審査の義務は、承認申請書の提出を受けた金融庁長官等が、申請をした者に対して負う（「審査するものとする」）。
  承認申請書ごとに判断する。
* 第二項第一号の「やむを得ないと認められる理由」は、法第五十五条第一項ただし書の「やむを得ない理由」と同じ認可に
  ついての同じ事実であり、同条の `«第五十五条_やむを得ない理由がある»` を呼ぶ（判断を要する事項。参照符号化は申請に
  ついての別の入力としていた。）。第二号・第三号は判断を要する事項（`status "open"`）で、その認可についての事実と
  する。
* 承認申請書の提出義務・審査とも期限の定めがないので `Deadline.continuing` とする。
-/

open Horei «銀行法»

namespace «銀行法施行規則»

instrument "357M50000040010" "357M50000040010_20260930_508M60000002086" "府省令" "銀行法施行規則"

/-! ## 事実 -/

/-- 第一項: 法第五十五条第一項ただし書の承認を受けるために提出した一の承認申請書。 -/
@[provision "36/1", term "承認申請書" en "application for approval", entity]
structure «第三十六条の承認申請書» where
  deriving Repr, DecidableEq

/-- 第三十六条の判断に必要な、認可とその効力に係る承認の申請に関する事実（法第五十五条の事実と金融庁長官等の
事実を拡張する。）。 -/
@[provision "36", situation]
structure «第三十六条の事実» extends «第五十五条の事実», «金融庁長官等の事実» where
  /-- 第一項: その認可を受けた者が、その認可について法第五十五条第一項ただし書の規定による承認（法の規定による
  認可を受けた日から六月以内に当該認可を受けた事項を実行しないときの認可の失効について、やむを得ない理由がある
  場合にあらかじめ受ける内閣総理大臣の承認）を受けようとするか。 -/
  «第三十六条_法第五十五条第一項ただし書の規定による承認を受けようとする» : Ref «第五十五条の認可» → Bool
  /-- 第一項: その認可について承認を受けるために提出した承認申請書（すべてを挙げる。）。 -/
  «第三十六条_承認申請書» : Ref «第五十五条の認可» → List (Ref «第三十六条の承認申請書»)
  /-- 第一項: その承認申請書を提出した先の行政機関。 -/
  «第三十六条の承認申請書を提出した先» : Ref «第三十六条の承認申請書» → Ref «国家行政組織法».«行政機関»
  /-- 第一項: その承認申請書に理由書を添付したか。 -/
  «第三十六条の承認申請書に理由書を添付した» : Ref «第三十六条の承認申請書» → Bool
  /-- 第二項: 金融庁長官等がその申請について各号に掲げる基準に適合するかどうかを審査したか。 -/
  «金融庁長官等が第三十六条第二項の基準に適合するかどうかを審査した» : Ref «第三十六条の承認申請書» → Bool
  /-- 第二項第二号: 合理的な期間内に当該認可を受けた事項を実行することができると見込まれるか（判断を要する事項）。 -/
  «第三十六条_合理的な期間内に認可を受けた事項を実行することができると見込まれる» : Ref «第五十五条の認可» → Bool
  /-- 第二項第三号: 当該認可の際に審査の基礎となつた事項について当該認可を受けた事項の実行が見込まれる時期までに
  重大な変更がないと見込まれるか（判断を要する事項）。 -/
  «第三十六条_審査の基礎となつた事項について重大な変更がないと見込まれる» : Ref «第五十五条の認可» → Bool
attribute [provision "36/1", term "法第五十五条第一項ただし書の規定による承認を受けようとする" en "seeks approval under the proviso to Article 55(1) of the Act"] «銀行法施行規則».«第三十六条の事実».«第三十六条_法第五十五条第一項ただし書の規定による承認を受けようとする»
attribute [provision "36/1", term "承認申請書" en "application for approval submitted"] «銀行法施行規則».«第三十六条の事実».«第三十六条_承認申請書»
attribute [provision "36/1", term "金融庁長官等に提出" en "submits to the Commissioner of the Financial Services Agency, etc. (recipient)"] «銀行法施行規則».«第三十六条の事実».«第三十六条の承認申請書を提出した先»
attribute [provision "36/1", term "承認申請書に理由書を添付" en "attaches a statement of reasons to the application for approval"] «銀行法施行規則».«第三十六条の事実».«第三十六条の承認申請書に理由書を添付した»
attribute [provision "36/2/2", term "合理的な期間内に当該認可を受けた事項を実行することができると見込まれること" en "is expected to be able to carry out the authorized matter within a reasonable period" status "open"] «銀行法施行規則».«第三十六条の事実».«第三十六条_合理的な期間内に認可を受けた事項を実行することができると見込まれる»
attribute [provision "36/2/3", term "当該認可の際に審査の基礎となつた事項について当該認可を受けた事項の実行が見込まれる時期までに重大な変更がないと見込まれること" en "is expected to see no material change in the matters underlying the examination at the time of the authorization by the time the authorized matter is expected to be carried out" status "open"] «銀行法施行規則».«第三十六条の事実».«第三十六条_審査の基礎となつた事項について重大な変更がないと見込まれる»
attribute [provision "36/2", term "次に掲げる基準に適合するかどうかを審査する" actor "金融庁長官等" en "examines whether the following criteria are met"] «銀行法施行規則».«第三十六条の事実».«金融庁長官等が第三十六条第二項の基準に適合するかどうかを審査した»

/-! ## 権限 -/

/-- 第一項: 法第五十五条第一項ただし書の規定による承認をする権限（同条の移行がこの定数を置くまで本条で置く。）。 -/
@[provision "36/1", term "承認" context "規定による承認を受け"
    en "authority to approve under the proviso to Article 55(1) of the Act"]
def «第五十五条第一項ただし書の承認の権限» : Ref «権限» := named% "銀行法第五十五条第一項ただし書の承認"

/-! ## 第一項 -/

/-- 法第五十五条第一項ただし書の規定による承認（その認可について受けようとする承認がそれであるかの入力を読む。）。 -/
@[provision "36/1", term "法第五十五条第一項ただし書の規定による承認"
    en "approval under the proviso to Article 55(1) of the Act"]
def «第三十六条_法第五十五条第一項ただし書の承認» (w : «第三十六条の事実») («認可» : Ref «第五十五条の認可») : Prop :=
  w.«第三十六条_法第五十五条第一項ただし書の規定による承認を受けようとする» «認可» = true

instance (w : «第三十六条の事実») (x : Ref «第五十五条の認可») :
    Decidable («第三十六条_法第五十五条第一項ただし書の承認» w x) := by
  unfold «第三十六条_法第五十五条第一項ただし書の承認»; infer_instance

/-- 第一項: 銀行、銀行主要株主（法第五十二条の九第一項の認可のうち設立に係るものを受けた者を含む。）又は銀行
持株会社（法第五十二条の十七第一項の認可を受けた者を含む。）である（その認可を受けた者について、法第五十五条
第一項と同じ判断をする。）。 -/
@[provision "36/1", term "銀行、銀行主要株主（法第五十二条の九第一項の認可のうち設立に係るものを受けた者を含む。）又は銀行持株会社（法第五十二条の十七第一項の認可を受けた者を含む。）"
    en "a bank, a major shareholder of a bank (including a person who has obtained the authorization under Article 52-9(1) of the Act for incorporation) or a bank holding company (including a person who has obtained the authorization under Article 52-17(1) of the Act)"]
def «第三十六条_銀行銀行主要株主又は銀行持株会社» (w : «第三十六条の事実») («認可» : Ref «第五十五条の認可») : Prop :=
  «第五十五条_銀行銀行主要株主又は銀行持株会社» w.«to第五十五条の事実» «認可»

instance (w : «第三十六条の事実») (x : Ref «第五十五条の認可») :
    Decidable («第三十六条_銀行銀行主要株主又は銀行持株会社» w x) := by
  unfold «第三十六条_銀行銀行主要株主又は銀行持株会社»; infer_instance

/-- 第一項: 銀行、銀行主要株主又は銀行持株会社が、その認可について法第五十五条第一項ただし書の規定による承認を
受けようとする。 -/
@[provision "36/1", term "銀行、銀行主要株主（法第五十二条の九第一項の認可のうち設立に係るものを受けた者を含む。）又は銀行持株会社（法第五十二条の十七第一項の認可を受けた者を含む。）は、法第五十五条第一項ただし書の規定による承認を受けようとするとき"
    en "a bank, a major shareholder of a bank or a bank holding company (as above) seeks approval under the proviso to Article 55(1) of the Act"]
def «第三十六条第一項の承認を受けようとする» (w : «第三十六条の事実») («認可» : Ref «第五十五条の認可») : Prop :=
  «第三十六条_銀行銀行主要株主又は銀行持株会社» w «認可» ∧
  «第三十六条_法第五十五条第一項ただし書の承認» w «認可»

instance (w : «第三十六条の事実») (x : Ref «第五十五条の認可») :
    Decidable («第三十六条第一項の承認を受けようとする» w x) := by
  unfold «第三十六条第一項の承認を受けようとする»; infer_instance

/-- 第一項: その承認申請書を金融庁長官等に提出し、理由書を添付した。 -/
@[provision "36/1", term "承認申請書に理由書を添付して金融庁長官等に提出"
    en "submits the application for approval with a statement of reasons attached to the Commissioner of the Financial Services Agency, etc."]
def «第三十六条_理由書を添付して金融庁長官等に提出した» (w : «第三十六条の事実»)
    («承認申請書» : Ref «第三十六条の承認申請書») : Prop :=
  «金融庁長官等» w.«to金融庁長官等の事実» (w.«第三十六条の承認申請書を提出した先» «承認申請書») ∧
  w.«第三十六条の承認申請書に理由書を添付した» «承認申請書» = true

instance (w : «第三十六条の事実») (a : Ref «第三十六条の承認申請書») :
    Decidable («第三十六条_理由書を添付して金融庁長官等に提出した» w a) := by
  unfold «第三十六条_理由書を添付して金融庁長官等に提出した»; infer_instance

/-- 第一項: 銀行、銀行主要株主（法第五十二条の九第一項の認可のうち設立に係るものを受けた者を含む。）又は銀行
持株会社（法第五十二条の十七第一項の認可を受けた者を含む。）は、法第五十五条第一項ただし書の規定による承認を
受けようとするときは、承認申請書に理由書を添付して金融庁長官等に提出しなければならない。期限の定めはない。
認可を受けた者が、承認の権限を行う行政機関（法第五十九条）に対して負う。 -/
@[provision "36/1", term "銀行、銀行主要株主（法第五十二条の九第一項の認可のうち設立に係るものを受けた者を含む。）又は銀行持株会社（法第五十二条の十七第一項の認可を受けた者を含む。）は、法第五十五条第一項ただし書の規定による承認を受けようとするときは、承認申請書に理由書を添付して金融庁長官等に提出しなければならない"
    en "a bank, a major shareholder of a bank or a bank holding company (as above) seeking approval under the proviso to Article 55(1) of the Act must submit an application for approval with a statement of reasons attached to the Commissioner of the Financial Services Agency, etc."]
def «第三十六条第一項の提出義務» (w : «第三十六条の事実») («認可» : Ref «第五十五条の認可») :
    Option (Duty «民法».«人» «国家行政組織法».«行政機関») :=
  if «第三十六条第一項の承認を受けようとする» w «認可» then
    some { obligor := .person (w.«第五十五条_認可を受けた者» «認可»)
           owedTo := .organ («権限を行う行政機関» w.«to権限の委任の事実» «第五十五条第一項ただし書の承認の権限»
             (w.«第五十五条_認可を受けた者» «認可»))
           deadline := .continuing }
  else none

/-- 第一項の義務を満たす: 理由書を添付した承認申請書を金融庁長官等に提出した（義務が生じない場合を含む。）。 -/
@[provision "36/1"]
def «第三十六条第一項の提出義務を満たす» (w : «第三十六条の事実») («認可» : Ref «第五十五条の認可») : Prop :=
  ∀ _d ∈ («第三十六条第一項の提出義務» w «認可»).toList,
    ∃ a ∈ w.«第三十六条_承認申請書» «認可», «第三十六条_理由書を添付して金融庁長官等に提出した» w a

instance (w : «第三十六条の事実») (x : Ref «第五十五条の認可») :
    Decidable («第三十六条第一項の提出義務を満たす» w x) := by
  unfold «第三十六条第一項の提出義務を満たす»; infer_instance

/-! ## 第二項 -/

/-- 第二項第一号: 法の規定による認可を受けた日から六月以内に当該認可を受けた事項を実行することができないことに
ついてやむを得ないと認められる理由があること（判断を要する事項。法第五十五条第一項ただし書のやむを得ない理由と
同じ、その認可についての事実を読む。）。 -/
@[provision "36/2/1", term "法の規定による認可を受けた日から六月以内に当該認可を受けた事項を実行することができないことについてやむを得ないと認められる理由があること" en "there is a reason found unavoidable for being unable to carry out the authorized matter within six months" status "open"]
def «第三十六条第二項第一号の基準» (w : «第三十六条の事実») («認可» : Ref «第五十五条の認可») : Prop :=
  «第五十五条_やむを得ない理由がある» w.«to第五十五条の事実» «認可»

instance (w : «第三十六条の事実») (x : Ref «第五十五条の認可») : Decidable («第三十六条第二項第一号の基準» w x) := by
  unfold «第三十六条第二項第一号の基準»; infer_instance

/-- 第二項第二号: 合理的な期間内に当該認可を受けた事項を実行することができると見込まれること（判断を要する事項）。 -/
@[provision "36/2/2", term "合理的な期間内に当該認可を受けた事項を実行することができると見込まれること" en "is expected to be able to carry out the authorized matter within a reasonable period" status "open"]
def «第三十六条第二項第二号の基準» (w : «第三十六条の事実») («認可» : Ref «第五十五条の認可») : Prop :=
  w.«第三十六条_合理的な期間内に認可を受けた事項を実行することができると見込まれる» «認可» = true

instance (w : «第三十六条の事実») (x : Ref «第五十五条の認可») : Decidable («第三十六条第二項第二号の基準» w x) := by
  unfold «第三十六条第二項第二号の基準»; infer_instance

/-- 第二項第三号: 当該認可の際に審査の基礎となつた事項について当該認可を受けた事項の実行が見込まれる時期までに
重大な変更がないと見込まれること（判断を要する事項）。 -/
@[provision "36/2/3", term "当該認可の際に審査の基礎となつた事項について当該認可を受けた事項の実行が見込まれる時期までに重大な変更がないと見込まれること" en "is expected to see no material change in the matters underlying the examination at the time of the authorization by the time the authorized matter is carried out" status "open"]
def «第三十六条第二項第三号の基準» (w : «第三十六条の事実») («認可» : Ref «第五十五条の認可») : Prop :=
  w.«第三十六条_審査の基礎となつた事項について重大な変更がないと見込まれる» «認可» = true

instance (w : «第三十六条の事実») (x : Ref «第五十五条の認可») : Decidable («第三十六条第二項第三号の基準» w x) := by
  unfold «第三十六条第二項第三号の基準»; infer_instance

/-- 第二項: 次に掲げる基準（第一号〜第三号）のすべてに適合する。 -/
@[provision "36/2", term "次に掲げる基準に適合する" en "meets the following criteria"]
def «第三十六条第二項の基準に適合する» (w : «第三十六条の事実») («認可» : Ref «第五十五条の認可») : Prop :=
  «第三十六条第二項第一号の基準» w «認可» ∧ «第三十六条第二項第二号の基準» w «認可» ∧
  «第三十六条第二項第三号の基準» w «認可»

instance (w : «第三十六条の事実») (x : Ref «第五十五条の認可») :
    Decidable («第三十六条第二項の基準に適合する» w x) := by
  unfold «第三十六条第二項の基準に適合する»; infer_instance

/-- 第二項: 前項の規定による承認の申請があつた（前項の承認を受けようとする者が、その認可について承認申請書を
金融庁長官等に提出した。）。 -/
@[provision "36/2", term "前項の規定による承認の申請があつた" en "an application for approval has been filed under the preceding paragraph"]
def «第三十六条第二項の承認の申請があつた» (w : «第三十六条の事実») («認可» : Ref «第五十五条の認可»)
    («承認申請書» : Ref «第三十六条の承認申請書») : Prop :=
  «第三十六条第一項の承認を受けようとする» w «認可» ∧
  «承認申請書» ∈ w.«第三十六条_承認申請書» «認可» ∧
  «金融庁長官等» w.«to金融庁長官等の事実» (w.«第三十六条の承認申請書を提出した先» «承認申請書»)

instance (w : «第三十六条の事実») (x : Ref «第五十五条の認可») (a : Ref «第三十六条の承認申請書») :
    Decidable («第三十六条第二項の承認の申請があつた» w x a) := by
  unfold «第三十六条第二項の承認の申請があつた»; infer_instance

/-- 第二項: 金融庁長官等は、前項の規定による承認の申請があつたときは、次に掲げる基準に適合するかどうかを審査する
ものとする。期限の定めはない。承認申請書の提出を受けた金融庁長官等が、申請をした者（認可を受けた者）に対して
負う。 -/
@[provision "36/2", term "金融庁長官等は、前項の規定による承認の申請があつたときは、次に掲げる基準に適合するかどうかを審査するものとする"
    en "when an application for approval has been filed under the preceding paragraph, the Commissioner of the Financial Services Agency, etc. is to examine whether the following criteria are met"]
def «第三十六条第二項の審査義務» (w : «第三十六条の事実») («認可» : Ref «第五十五条の認可»)
    («承認申請書» : Ref «第三十六条の承認申請書») : Option (Duty «民法».«人» «国家行政組織法».«行政機関») :=
  if «第三十六条第二項の承認の申請があつた» w «認可» «承認申請書» then
    some { obligor := .organ (w.«第三十六条の承認申請書を提出した先» «承認申請書»)
           owedTo := .person (w.«第五十五条_認可を受けた者» «認可»)
           deadline := .continuing }
  else none

/-- 第二項の義務を満たす: 義務が生じていれば、金融庁長官等が各号の基準に適合するかどうかを審査した。 -/
@[provision "36/2"]
def «第三十六条第二項の審査義務を満たす» (w : «第三十六条の事実») («認可» : Ref «第五十五条の認可»)
    («承認申請書» : Ref «第三十六条の承認申請書») : Prop :=
  ∀ _d ∈ («第三十六条第二項の審査義務» w «認可» «承認申請書»).toList,
    w.«金融庁長官等が第三十六条第二項の基準に適合するかどうかを審査した» «承認申請書» = true

instance (w : «第三十六条の事実») (x : Ref «第五十五条の認可») (a : Ref «第三十六条の承認申請書») :
    Decidable («第三十六条第二項の審査義務を満たす» w x a) := by
  unfold «第三十六条第二項の審査義務を満たす»; infer_instance

end «銀行法施行規則»
