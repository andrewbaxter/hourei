import Horei
import Law.L323AC0000000120.Organs
import Law.L356AC0000000059.Art2

/-! # 銀行法 第五十二条の六十の十一（顧客に対する説明等）

電子決済等取扱業者が第二条第十七項各号に掲げる行為を行うときに、あらかじめ顧客に明らかにすべき
事項（第一項）と、電子決済等取扱業の健全かつ適切な運営を確保するための措置を講ずる義務（第二項）を
符号化する。

関係による符号化（`Horei.Relation`）:

* 電子決済等取扱業者・委託銀行・第二条第十七項各号の行為は第二条の定義（`«電子決済等取扱業者»`・
  `«委託銀行»`・`«第十七項第一号の行為»`・`«電子決済等関連預金媒介業務»`）により、人（`Ref «民法».«人»`）と
  行為の類型（`Ref «電子決済等取扱行為»`）について判断する。
* 取扱業者が一の顧客に対して第二条第十七項各号の行為を行う一の機会は実体（`«顧客に対する取扱行為»`）で
  ある。取扱業者と顧客の間の機会の一覧（`«取扱業者が顧客に対して行う取扱行為»`、すべてを挙げる。）が
  これを導き、機会ごとに、行う行為の類型、行う日、説明を要しない場合への該当、明らかにした事項と日を問う。
  同じ顧客に同じ類型の行為を繰り返し行う場合も、機会ごとに別の実体として扱う。
* 旧符号化は第五号の委託銀行を主体の番号で事項に持たせていた。委託銀行は人なので、機会と委託銀行の間の
  事実（`«委託銀行の商号を明らかにした»`）とし、事項の列挙からは除いた。
* 第一項の義務は電子決済等取扱業者が顧客に対して負い（`Duty`）、期限は当該行為を行う日まで
  （あらかじめ、`.inAdvanceOf`）。第二項の義務は期限の定めがなく（`.continuing`）、特定の者に対して
  負うものではない。
* 第一項の「内閣府令で定める場合」（説明を要しない場合）、第六号の「その他内閣府令で定める事項」、
  第二項の「内閣府令で定めるところにより」講ずる各措置は、銀行法施行規則の該当条文が符号化されて
  いないので `status "delegated"` の入力とする。第二項の措置の事実は取扱業者についての事実である。
-/

open Horei

namespace «銀行法»

instrument "356AC0000000059" "356AC0000000059_20260812_508AC0000000064" "法律" "銀行法"

/-! ## 第一項 顧客に対する説明 -/

/-- 第一項各号（第五号を除く。）: 顧客に対し明らかにする事項。第五号の委託銀行の商号は、委託銀行
（人）ごとに `«委託銀行の商号を明らかにした»` で問う。 -/
@[provision "52_60_11/1", term "次に掲げる事項" en "the following matters"]
inductive «取扱業者が顧客に明らかにする事項» where
  /-- 第一号: 電子決済等取扱業者の商号及び住所。 -/
  | «取扱業者の商号及び住所»
  /-- 第二号: 電子決済等取扱業者の権限に関する事項。 -/
  | «取扱業者の権限に関する事項»
  /-- 第三号: 電子決済等取扱業者の損害賠償に関する事項。 -/
  | «取扱業者の損害賠償に関する事項»
  /-- 第四号: 電子決済等取扱業に関する顧客からの苦情又は相談に応ずる営業所の連絡先。 -/
  | «苦情又は相談に応ずる営業所の連絡先»
  deriving Repr, DecidableEq
attribute [provision "52_60_11/1/1", term "電子決済等取扱業者の商号及び住所" en "trade name and address of the provider"] «銀行法».«取扱業者が顧客に明らかにする事項».«取扱業者の商号及び住所»
attribute [provision "52_60_11/1/2", term "電子決済等取扱業者の権限に関する事項" en "matters concerning the authority of the provider"] «銀行法».«取扱業者が顧客に明らかにする事項».«取扱業者の権限に関する事項»
attribute [provision "52_60_11/1/3", term "電子決済等取扱業者の損害賠償に関する事項" en "matters concerning compensation for damage by the provider"] «銀行法».«取扱業者が顧客に明らかにする事項».«取扱業者の損害賠償に関する事項»
attribute [provision "52_60_11/1/4", term "電子決済等取扱業に関する顧客からの苦情又は相談に応ずる営業所の連絡先" en "contact details of the business office handling customer complaints or consultations"] «銀行法».«取扱業者が顧客に明らかにする事項».«苦情又は相談に応ずる営業所の連絡先»

/-- 第一項: 電子決済等取扱業者が一の顧客に対して第二条第十七項各号に掲げる行為を行う一の機会。 -/
@[provision "52_60_11/1", term "第二条第十七項各号に掲げる行為" en "an act listed in the items of Article 2(17)", entity]
structure «顧客に対する取扱行為» where
  deriving Repr, DecidableEq

/-- 第一項の判断に必要な、電子決済等取扱業者が顧客に対して行う行為と、その説明に関する事実。 -/
@[provision "52_60_11/1", situation]
structure «取扱業者の顧客への説明の事実» extends «電子決済等取扱業の事実» where
  /-- その者がその顧客に対して行う行為の機会（すべてを挙げる。）。 -/
  «取扱業者が顧客に対して行う取扱行為» : («行為を行う者» : Ref «民法».«人») → («顧客» : Ref «民法».«人») →
    List (Ref «顧客に対する取扱行為»)
  /-- その機会に顧客に対して行う行為（第二条第十七項各号に掲げる行為であるかを判断する。）。 -/
  «顧客に対して行う取扱行為» : Ref «顧客に対する取扱行為» → Ref «電子決済等取扱行為»
  /-- 当該行為を行う日。 -/
  «取扱行為を行う日» : Ref «顧客に対する取扱行為» → Date
  /-- 説明を要しない場合として内閣府令で定める場合に該当するか（委任事項）。 -/
  «説明を要しない場合として内閣府令で定める場合に該当する» : Ref «顧客に対する取扱行為» → Bool
  /-- 顧客に対し明らかにした第一号から第四号までの事項。 -/
  «顧客に明らかにした事項» : Ref «顧客に対する取扱行為» → List «取扱業者が顧客に明らかにする事項»
  /-- 第五号: その機会に、その委託銀行の商号を顧客に対し明らかにしたか。 -/
  «委託銀行の商号を明らかにした» : («機会» : Ref «顧客に対する取扱行為») → («委託銀行» : Ref «民法».«人») →
    Bool
  /-- 第六号: その他内閣府令で定める事項を顧客に対し明らかにしたか（委任事項）。 -/
  «内閣府令で定める事項を顧客に明らかにした» : Ref «顧客に対する取扱行為» → Bool
  /-- 顧客に対し事項を明らかにした日。明らかにしていなければ none。 -/
  «顧客に事項を明らかにした日» : Ref «顧客に対する取扱行為» → Option Date
attribute [provision "52_60_11/1", term "電子決済等取扱業者は、第二条第十七項各号に掲げる行為を行うとき" en "when the electronic payment handling service provider performs an act listed in the items of Article 2(17) (the occasions)"] «銀行法».«取扱業者の顧客への説明の事実».«取扱業者が顧客に対して行う取扱行為»
attribute [provision "52_60_11/1", term "第二条第十七項各号に掲げる行為を行うとき" en "when performing the act (its date)"] «銀行法».«取扱業者の顧客への説明の事実».«取扱行為を行う日»
attribute [provision "52_60_11/1", term "次に掲げる事項を明らかに" en "matters disclosed to the customer"] «銀行法».«取扱業者の顧客への説明の事実».«顧客に明らかにした事項»
attribute [provision "52_60_11/1/5", term "委託銀行の商号" en "disclosed the trade name of the entrusting bank"] «銀行法».«取扱業者の顧客への説明の事実».«委託銀行の商号を明らかにした»
attribute [provision "52_60_11/1", term "顧客に対し、次に掲げる事項を明らかに" en "date the matters were disclosed to the customer"] «銀行法».«取扱業者の顧客への説明の事実».«顧客に事項を明らかにした日»
attribute [provision "52_60_11/1", term "第二条第十七項各号に掲げる行為" en "the act performed for the customer"] «銀行法».«取扱業者の顧客への説明の事実».«顧客に対して行う取扱行為»
attribute [provision "52_60_11/1", term "内閣府令で定める場合" en "cases specified by Cabinet Office Ordinance" status "delegated"] «銀行法».«取扱業者の顧客への説明の事実».«説明を要しない場合として内閣府令で定める場合に該当する»
attribute [provision "52_60_11/1/6", term "その他内閣府令で定める事項" en "other matters specified by Cabinet Office Ordinance" status "delegated"] «銀行法».«取扱業者の顧客への説明の事実».«内閣府令で定める事項を顧客に明らかにした»

/-- 第一項: 第二条第十七項各号に掲げる行為を行う（その機会に行う行為が同項第一号の行為又は電子決済等関連
預金媒介業務である。）。 -/
@[provision "52_60_11/1", term "第二条第十七項各号に掲げる行為を行う" en "performs an act listed in the items of Article 2(17)"]
def «第二条第十七項各号に掲げる行為を行う» (w : «取扱業者の顧客への説明の事実»)
    (x : Ref «顧客に対する取扱行為») : Prop :=
  «第十七項第一号の行為» w.«to電子決済等取扱業の事実» (w.«顧客に対して行う取扱行為» x) ∨
  «電子決済等関連預金媒介業務» w.«to電子決済等取扱業の事実» (w.«顧客に対して行う取扱行為» x)

instance (w : «取扱業者の顧客への説明の事実») (x : Ref «顧客に対する取扱行為») :
    Decidable («第二条第十七項各号に掲げる行為を行う» w x) := by
  unfold «第二条第十七項各号に掲げる行為を行う»; infer_instance

/-- 第一項: 内閣府令で定める場合（説明を要しない場合。委任事項）。 -/
@[provision "52_60_11/1", term "内閣府令で定める場合" en "cases specified by Cabinet Office Ordinance" status "delegated"]
def «取扱業者の説明を要しない内閣府令で定める場合» (w : «取扱業者の顧客への説明の事実»)
    (x : Ref «顧客に対する取扱行為») : Prop :=
  w.«説明を要しない場合として内閣府令で定める場合に該当する» x = true

instance (w : «取扱業者の顧客への説明の事実») (x : Ref «顧客に対する取扱行為») :
    Decidable («取扱業者の説明を要しない内閣府令で定める場合» w x) := by
  unfold «取扱業者の説明を要しない内閣府令で定める場合»; infer_instance

/-- 第五号: 委託銀行の商号を明らかにした（その機会に行う行為の委託をした者が委託銀行であるときは、その
商号を。）。 -/
@[provision "52_60_11/1/5", term "委託銀行の商号" en "trade name of the entrusting bank"]
def «第五号_委託銀行の商号を明らかにした» (w : «取扱業者の顧客への説明の事実»)
    (x : Ref «顧客に対する取扱行為») : Prop :=
  «委託銀行» w.«to電子決済等取扱業の事実» (w.«顧客に対して行う取扱行為» x)
      (w.«委託をした者» (w.«顧客に対して行う取扱行為» x)) →
    w.«委託銀行の商号を明らかにした» x (w.«委託をした者» (w.«顧客に対して行う取扱行為» x)) = true

instance (w : «取扱業者の顧客への説明の事実») (x : Ref «顧客に対する取扱行為») :
    Decidable («第五号_委託銀行の商号を明らかにした» w x) := by
  unfold «第五号_委託銀行の商号を明らかにした»; infer_instance

/-- 第六号: その他内閣府令で定める事項を明らかにした（委任事項）。 -/
@[provision "52_60_11/1/6", term "その他内閣府令で定める事項" en "other matters specified by Cabinet Office Ordinance" status "delegated"]
def «第六号_内閣府令で定める事項を明らかにした» (w : «取扱業者の顧客への説明の事実»)
    (x : Ref «顧客に対する取扱行為») : Prop :=
  w.«内閣府令で定める事項を顧客に明らかにした» x = true

instance (w : «取扱業者の顧客への説明の事実») (x : Ref «顧客に対する取扱行為») :
    Decidable («第六号_内閣府令で定める事項を明らかにした» w x) := by
  unfold «第六号_内閣府令で定める事項を明らかにした»; infer_instance

/-- 第一項: 次に掲げる事項（第一号から第六号まで）のすべてを明らかにした。 -/
@[provision "52_60_11/1", term "次に掲げる事項を明らかに" en "disclosing the following matters"]
def «顧客に明らかにすべき事項をすべて明らかにした» (w : «取扱業者の顧客への説明の事実»)
    (x : Ref «顧客に対する取扱行為») : Prop :=
  .«取扱業者の商号及び住所» ∈ w.«顧客に明らかにした事項» x ∧
  .«取扱業者の権限に関する事項» ∈ w.«顧客に明らかにした事項» x ∧
  .«取扱業者の損害賠償に関する事項» ∈ w.«顧客に明らかにした事項» x ∧
  .«苦情又は相談に応ずる営業所の連絡先» ∈ w.«顧客に明らかにした事項» x ∧
  «第五号_委託銀行の商号を明らかにした» w x ∧ «第六号_内閣府令で定める事項を明らかにした» w x

instance (w : «取扱業者の顧客への説明の事実») (x : Ref «顧客に対する取扱行為») :
    Decidable («顧客に明らかにすべき事項をすべて明らかにした» w x) := by
  unfold «顧客に明らかにすべき事項をすべて明らかにした»; infer_instance

/-- 第一項: 電子決済等取扱業者は、第二条第十七項各号に掲げる行為を行うときは、内閣府令で定める場合を
除き、あらかじめ、顧客に対し、次に掲げる事項を明らかにしなければならない。義務を負うのは電子決済等
取扱業者、相手方は顧客。期限は当該行為を行う日まで（あらかじめ）。 -/
@[provision "52_60_11/1", term "電子決済等取扱業者は、第二条第十七項各号に掲げる行為を行うときは、内閣府令で定める場合を除き、あらかじめ、顧客に対し、次に掲げる事項を明らかにしなければならない" en "an electronic payment handling service provider shall, when performing an act listed in the items of Article 2(17), disclose the following matters to the customer in advance, except in cases specified by Cabinet Office Ordinance"]
def «取扱業者の顧客に対する説明義務» (w : «取扱業者の顧客への説明の事実»)
    («電子決済等取扱業者» «顧客» : Ref «民法».«人») (x : Ref «顧客に対する取扱行為») :
    Option (Duty «民法».«人» «国家行政組織法».«行政機関») :=
  if «銀行法».«電子決済等取扱業者» w.«to電子決済等取扱業の事実» «電子決済等取扱業者» ∧
      x ∈ w.«取扱業者が顧客に対して行う取扱行為» «電子決済等取扱業者» «顧客» ∧
      unless' («第二条第十七項各号に掲げる行為を行う» w x)
        («取扱業者の説明を要しない内閣府令で定める場合» w x)
  then some { obligor := .person «電子決済等取扱業者», owedTo := .person «顧客»,
              deadline := .inAdvanceOf (w.«取扱行為を行う日» x) }
  else none

/-- 第一項: 説明義務が果たされている（行為を行う日までに、すべての事項を明らかにした）。 -/
@[provision "52_60_11/1"]
def «取扱業者の顧客に対する説明義務を満たす» (w : «取扱業者の顧客への説明の事実»)
    («電子決済等取扱業者» «顧客» : Ref «民法».«人») (x : Ref «顧客に対する取扱行為») : Prop :=
  ∀ d ∈ («取扱業者の顧客に対する説明義務» w «電子決済等取扱業者» «顧客» x).toList,
    (∃ f ∈ (w.«顧客に事項を明らかにした日» x).toList, d.deadline.metBy f false = true) ∧
    «顧客に明らかにすべき事項をすべて明らかにした» w x

instance (w : «取扱業者の顧客への説明の事実») (p c : Ref «民法».«人») (x : Ref «顧客に対する取扱行為») :
    Decidable («取扱業者の顧客に対する説明義務を満たす» w p c x) := by
  unfold «取扱業者の顧客に対する説明義務を満たす»; infer_instance

/-! ## 第二項 健全かつ適切な運営を確保するための措置 -/

/-- 第二項の判断に必要な、電子決済等取扱業者が講じている措置に関する事実（取扱業者ごと）。 -/
@[provision "52_60_11/2", situation]
structure «取扱業者の運営確保措置の事実» extends «電子決済等取扱業の事実» where
  /-- 電子決済等取扱業と銀行が営む業務との誤認を防止するための情報の顧客への提供の措置を、内閣府令で
  定めるところにより講じているか。 -/
  «誤認防止のための情報の顧客への提供の措置を講じている» : Ref «民法».«人» → Bool
  /-- 電子決済等取扱業に関して取得した顧客に関する情報の適正な取扱い及び安全管理の措置を、内閣府令で
  定めるところにより講じているか。 -/
  «顧客に関する情報の適正な取扱い及び安全管理の措置を講じている» : Ref «民法».«人» → Bool
  /-- 電子決済等取扱業の業務の一部を第三者に委託しているか。 -/
  «取扱業の業務の一部を第三者に委託している» : Ref «民法».«人» → Bool
  /-- 委託する場合における当該業務の的確な遂行を確保するための措置を、内閣府令で定めるところにより
  講じているか。業務の一部を第三者に委託している場合に限つて問う。 -/
  «委託業務の的確な遂行を確保するための措置を講じている» : Ref «民法».«人» → Bool
  /-- その他の健全かつ適切な運営を確保するための措置を、内閣府令で定めるところにより講じているか。 -/
  «その他の健全かつ適切な運営を確保するための措置を講じている» : Ref «民法».«人» → Bool
attribute [provision "52_60_11/2", term "電子決済等取扱業の業務の一部を第三者に委託する" en "entrusts part of its electronic payment handling business to a third party"] «銀行法».«取扱業者の運営確保措置の事実».«取扱業の業務の一部を第三者に委託している»
attribute [provision "52_60_11/2", term "電子決済等取扱業と銀行が営む業務との誤認を防止するための情報の顧客への提供" en "provision of information to customers to prevent confusion with banking business" status "delegated"] «銀行法».«取扱業者の運営確保措置の事実».«誤認防止のための情報の顧客への提供の措置を講じている»
attribute [provision "52_60_11/2", term "電子決済等取扱業に関して取得した顧客に関する情報の適正な取扱い及び安全管理" en "proper handling and security management of customer information" status "delegated"] «銀行法».«取扱業者の運営確保措置の事実».«顧客に関する情報の適正な取扱い及び安全管理の措置を講じている»
attribute [provision "52_60_11/2", term "電子決済等取扱業の業務の一部を第三者に委託する場合における当該業務の的確な遂行" en "proper performance of outsourced business" status "delegated"] «銀行法».«取扱業者の運営確保措置の事実».«委託業務の的確な遂行を確保するための措置を講じている»
attribute [provision "52_60_11/2", term "その他の健全かつ適切な運営を確保するための措置" en "other measures to ensure sound and appropriate operation" status "delegated"] «銀行法».«取扱業者の運営確保措置の事実».«その他の健全かつ適切な運営を確保するための措置を講じている»

/-- 第二項: 電子決済等取扱業と銀行が営む業務との誤認を防止するための情報の顧客への提供（内閣府令で
定めるところによる。委任事項）。 -/
@[provision "52_60_11/2", term "電子決済等取扱業と銀行が営む業務との誤認を防止するための情報の顧客への提供"
    en "provision of information to customers to prevent confusion with banking business"
    status "delegated"]
def «誤認防止のための情報提供の措置» (w : «取扱業者の運営確保措置の事実») (p : Ref «民法».«人») : Prop :=
  w.«誤認防止のための情報の顧客への提供の措置を講じている» p = true

instance (w : «取扱業者の運営確保措置の事実») (p : Ref «民法».«人») :
    Decidable («誤認防止のための情報提供の措置» w p) := by
  unfold «誤認防止のための情報提供の措置»; infer_instance

/-- 第二項: 電子決済等取扱業に関して取得した顧客に関する情報の適正な取扱い及び安全管理（内閣府令で
定めるところによる。委任事項）。 -/
@[provision "52_60_11/2", term "電子決済等取扱業に関して取得した顧客に関する情報の適正な取扱い及び安全管理"
    en "proper handling and security management of customer information" status "delegated"]
def «顧客情報の適正な取扱い及び安全管理の措置» (w : «取扱業者の運営確保措置の事実») (p : Ref «民法».«人») :
    Prop :=
  w.«顧客に関する情報の適正な取扱い及び安全管理の措置を講じている» p = true

instance (w : «取扱業者の運営確保措置の事実») (p : Ref «民法».«人») :
    Decidable («顧客情報の適正な取扱い及び安全管理の措置» w p) := by
  unfold «顧客情報の適正な取扱い及び安全管理の措置»; infer_instance

/-- 第二項: 電子決済等取扱業の業務の一部を第三者に委託する場合における当該業務の的確な遂行（内閣府令で
定めるところによる。委任事項）。 -/
@[provision "52_60_11/2", term "電子決済等取扱業の業務の一部を第三者に委託する場合における当該業務の的確な遂行"
    en "proper performance of outsourced business" status "delegated"]
def «委託業務の的確な遂行の措置» (w : «取扱業者の運営確保措置の事実») (p : Ref «民法».«人») : Prop :=
  w.«委託業務の的確な遂行を確保するための措置を講じている» p = true

instance (w : «取扱業者の運営確保措置の事実») (p : Ref «民法».«人») :
    Decidable («委託業務の的確な遂行の措置» w p) := by
  unfold «委託業務の的確な遂行の措置»; infer_instance

/-- 第二項: その他の健全かつ適切な運営を確保するための措置（内閣府令で定めるところによる。委任事項）。 -/
@[provision "52_60_11/2", term "その他の健全かつ適切な運営を確保するための措置"
    en "other measures to ensure sound and appropriate operation" status "delegated"]
def «その他の健全かつ適切な運営を確保するための措置» (w : «取扱業者の運営確保措置の事実») (p : Ref «民法».«人») :
    Prop :=
  w.«その他の健全かつ適切な運営を確保するための措置を講じている» p = true

instance (w : «取扱業者の運営確保措置の事実») (p : Ref «民法».«人») :
    Decidable («その他の健全かつ適切な運営を確保するための措置» w p) := by
  unfold «その他の健全かつ適切な運営を確保するための措置»; infer_instance

/-- 第二項: 電子決済等取扱業者は、電子決済等取扱業に関し、内閣府令で定めるところにより、…その他の
健全かつ適切な運営を確保するための措置を講じなければならない。期限の定めのない継続的な義務で、
特定の者に対して負うものではない。 -/
@[provision "52_60_11/2", term "電子決済等取扱業者は、電子決済等取扱業に関し、内閣府令で定めるところにより、電子決済等取扱業と銀行が営む業務との誤認を防止するための情報の顧客への提供、電子決済等取扱業に関して取得した顧客に関する情報の適正な取扱い及び安全管理、電子決済等取扱業の業務の一部を第三者に委託する場合における当該業務の的確な遂行その他の健全かつ適切な運営を確保するための措置を講じなければならない" en "an electronic payment handling service provider shall take measures, in the manner specified by Cabinet Office Ordinance, to prevent confusion with banking business, to handle customer information properly, to ensure proper performance of outsourced business and otherwise to ensure sound and appropriate operation"]
def «取扱業者の運営確保措置義務» (w : «取扱業者の運営確保措置の事実») («電子決済等取扱業者» : Ref «民法».«人») :
    Option (Duty «民法».«人» «国家行政組織法».«行政機関») :=
  if «銀行法».«電子決済等取扱業者» w.«to電子決済等取扱業の事実» «電子決済等取扱業者» then
    some { obligor := .person «電子決済等取扱業者», owedTo := .none, deadline := .continuing }
  else none

/-- 第二項: 措置義務が果たされている（業務の一部を第三者に委託している場合は、その的確な遂行の措置を
含む。）。 -/
@[provision "52_60_11/2"]
def «取扱業者の運営確保措置義務を満たす» (w : «取扱業者の運営確保措置の事実»)
    («電子決済等取扱業者» : Ref «民法».«人») : Prop :=
  ∀ _d ∈ («取扱業者の運営確保措置義務» w «電子決済等取扱業者»).toList,
    «誤認防止のための情報提供の措置» w «電子決済等取扱業者» ∧
    «顧客情報の適正な取扱い及び安全管理の措置» w «電子決済等取扱業者» ∧
    (w.«取扱業の業務の一部を第三者に委託している» «電子決済等取扱業者» = true →
      «委託業務の的確な遂行の措置» w «電子決済等取扱業者») ∧
    «その他の健全かつ適切な運営を確保するための措置» w «電子決済等取扱業者»

instance (w : «取扱業者の運営確保措置の事実») (p : Ref «民法».«人») :
    Decidable («取扱業者の運営確保措置義務を満たす» w p) := by
  unfold «取扱業者の運営確保措置義務を満たす»; infer_instance

end «銀行法»
