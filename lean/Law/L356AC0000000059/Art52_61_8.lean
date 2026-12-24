import Horei
import Law.L356AC0000000059.Art2
import Law.L322AC0000000005.Organs

/-! # 銀行法 第五十二条の六十一の八（利用者に対する説明等）

第一項（電子決済等代行業者が第二条第二十一項各号の行為を行うときに、あらかじめ利用者に第一号〜
第五号の事項を明らかにする義務）及び第二項（電子決済等代行業の健全かつ適切な運営を確保するための
措置を講ずる義務）を符号化する。

読み方（関係による符号化。`Horei.Relation`）:

* 義務を負う者は人（`Ref «民法».«人»`）であり、電子決済等代行業者であるかは第二条第二十二項でその人に
  ついて判断する。行う行為は第二条第二十一項の実体 `«行為»` であり、同項各号の行為（`«第一号行為»`・
  `«第二号行為»`）であつて同項の内閣府令で定める行為（`«除外行為»`）でないかを判断する。
* 利用者に対して行為を行う一の場合は実体（`«利用者に対する行為の実施»`）であり、行う行為（その者の営む
  行為であること）、相手方である利用者（人）、行う日、説明に関する事実はその実体の事実である。旧符号化は
  一の場合を一の記録で問い、利用者を表していなかつた。第一項の義務は利用者に対して負う。「利用者」は
  電子決済等代行業の利用者（説明の相手方）で、本法に定義はなく、割賦販売法第二条の利用者とは別の者。
* 第二項の措置は電子決済等代行業者の事実である。義務は特定の者に対して負うものではない。第三者への委託に
  係る措置は、業務を第三者に委託する場合に限つて問う。
* 「内閣府令で定める場合」（説明を要しない場合）、「内閣府令で定めるところにより」（説明の方法、
  措置の内容）及び第一項第五号の「内閣府令で定める事項」は `status "delegated"` の入力とする。第一項の
  三つは銀行法施行規則第三十四条の六十四の九が定め（`defines`）、同条は行為者（電子決済等代行業者）に
  よるので、行為者（`Ref «民法».«人»`）と実施を受け取る。
* 第一項の「あらかじめ」は行為を行う日についての `Deadline.inAdvanceOf`、第二項の措置は期限の
  定めがないので `Deadline.continuing` とする。 -/

open Horei

namespace «銀行法»

instrument "356AC0000000059" "356AC0000000059_20260812_508AC0000000064" "法律" "銀行法"


/-! ## 事実 -/

/-- 第一項: 電子決済等代行業者が利用者に対して第二条第二十一項の行為を行う一の場合。 -/
@[provision "52_61_8/1", term "第二条第二十一項各号に掲げる行為（同項に規定する内閣府令で定める行為を除く。）を行うとき" en "when it performs an act listed in the items of Article 2(21) (excluding acts specified by Cabinet Office Ordinance under that paragraph)", entity]
structure «利用者に対する行為の実施» where
  deriving Repr, DecidableEq

/-- 第五十二条の六十一の八の判断に必要な、利用者に対する説明と電子決済等代行業者の措置に関する事実。 -/
@[provision "52_61_8", situation]
structure «第五十二条の六十一の八の事実» extends «電子決済等代行業の事実» where
  /-- 第一項: その場合に行う行為（第二条第二十一項各号の行為であるかを判断する。）。 -/
  «利用者に対して行う行為» : Ref «利用者に対する行為の実施» → Ref «行為»
  /-- 第一項: その場合の相手方である利用者。 -/
  «行為の相手方である利用者» : Ref «利用者に対する行為の実施» → Ref «民法».«人»
  /-- 第一項: その行為を行う日。 -/
  «利用者に対して行為を行う日» : Ref «利用者に対する行為の実施» → Date
  /-- 第一項: その者がその場合に内閣府令で定める場合（説明を要しない場合）に該当するか（委任事項。施行規則第三十四条の六十四の九第一項は行為者による。）。 -/
  «第五十二条の六十一の八第一項の内閣府令で定める場合に該当する» : Ref «民法».«人» → Ref «利用者に対する行為の実施» → Bool
  /-- 第一項: 利用者に対し、各号の事項を明らかにした日。明らかにしていなければ none。 -/
  «利用者に対し事項を明らかにした日» : Ref «利用者に対する行為の実施» → Option Date
  /-- 第一項: その者がその場合に内閣府令で定めるところにより明らかにしたか（委任事項。施行規則第三十四条の六十四の九第二項は行為者による。）。 -/
  «内閣府令で定めるところにより利用者に対し明らかにした» : Ref «民法».«人» → Ref «利用者に対する行為の実施» → Bool
  /-- 第一項第一号: 電子決済等代行業者の商号、名称又は氏名及び住所を明らかにしたか。 -/
  «電子決済等代行業者の商号名称又は氏名及び住所を明らかにした» : Ref «利用者に対する行為の実施» → Bool
  /-- 第一項第二号: 電子決済等代行業者の権限に関する事項を明らかにしたか。 -/
  «電子決済等代行業者の権限に関する事項を明らかにした» : Ref «利用者に対する行為の実施» → Bool
  /-- 第一項第三号: 電子決済等代行業者の損害賠償に関する事項を明らかにしたか。 -/
  «電子決済等代行業者の損害賠償に関する事項を明らかにした» : Ref «利用者に対する行為の実施» → Bool
  /-- 第一項第四号: 電子決済等代行業に関する利用者からの苦情又は相談に応ずる営業所又は事務所の連絡先を
  明らかにしたか。 -/
  «苦情又は相談に応ずる営業所又は事務所の連絡先を明らかにした» : Ref «利用者に対する行為の実施» → Bool
  /-- 第一項第五号: その者がその場合にその他内閣府令で定める事項を明らかにしたか（委任事項。施行規則第三十四条の六十四の九第四項は行為者による。）。 -/
  «第五十二条の六十一の八第一項第五号の内閣府令で定める事項を明らかにした» :
    Ref «民法».«人» → Ref «利用者に対する行為の実施» → Bool
  /-- 第二項: その者が電子決済等代行業と銀行が営む業務との誤認を防止するための情報の利用者への提供の措置を
  講じたか。 -/
  «銀行が営む業務との誤認を防止するための情報を提供する措置を講じた» : Ref «民法».«人» → Bool
  /-- 第二項: その者が電子決済等代行業に関して取得した利用者に関する情報の適正な取扱い及び安全管理の措置を
  講じたか。 -/
  «利用者に関する情報の適正な取扱い及び安全管理の措置を講じた» : Ref «民法».«人» → Bool
  /-- 第二項: その者が電子決済等代行業の業務を第三者に委託しているか。 -/
  «電子決済等代行業の業務を第三者に委託している» : Ref «民法».«人» → Bool
  /-- 第二項: 業務を第三者に委託する場合における当該業務の的確な遂行の措置を講じたか。委託している場合に
  限つて問う。 -/
  «委託した業務の的確な遂行の措置を講じた» : Ref «民法».«人» → Bool
  /-- 第二項: その他の健全かつ適切な運営を確保するための措置を講じたか（不確定概念）。 -/
  «その他の健全かつ適切な運営を確保するための措置を講じた» : Ref «民法».«人» → Bool
  /-- 第二項: 措置を内閣府令で定めるところにより講じたか（委任事項）。 -/
  «内閣府令で定めるところにより措置を講じた» : Ref «民法».«人» → Bool
attribute [provision "52_61_8/1", term "第二条第二十一項各号に掲げる行為（同項に規定する内閣府令で定める行為を除く。）を行うとき" en "when performing an act listed in the items of Article 2(21) (its date)"] «銀行法».«第五十二条の六十一の八の事実».«利用者に対して行為を行う日»
attribute [provision "52_61_8/1", term "利用者" context "利用者に対し" en "user"] «銀行法».«第五十二条の六十一の八の事実».«行為の相手方である利用者»
attribute [provision "52_61_8/1", term "利用者に対し、次に掲げる事項を明らかに" en "make clear to the user the following matters"] «銀行法».«第五十二条の六十一の八の事実».«利用者に対し事項を明らかにした日»
attribute [provision "52_61_8/1/1", term "電子決済等代行業者の商号、名称又は氏名及び住所" en "trade name, name or full name, and address of the electronic payment intermediary service provider"] «銀行法».«第五十二条の六十一の八の事実».«電子決済等代行業者の商号名称又は氏名及び住所を明らかにした»
attribute [provision "52_61_8/1/2", term "電子決済等代行業者の権限に関する事項" en "matters concerning the authority of the electronic payment intermediary service provider"] «銀行法».«第五十二条の六十一の八の事実».«電子決済等代行業者の権限に関する事項を明らかにした»
attribute [provision "52_61_8/1/3", term "電子決済等代行業者の損害賠償に関する事項" en "matters concerning compensation for damages by the electronic payment intermediary service provider"] «銀行法».«第五十二条の六十一の八の事実».«電子決済等代行業者の損害賠償に関する事項を明らかにした»
attribute [provision "52_61_8/1/4", term "電子決済等代行業に関する利用者からの苦情又は相談に応ずる営業所又は事務所の連絡先" en "contact details of the business office or office that handles complaints or consultations from users concerning the electronic payment intermediary services"] «銀行法».«第五十二条の六十一の八の事実».«苦情又は相談に応ずる営業所又は事務所の連絡先を明らかにした»
attribute [provision "52_61_8/2", term "電子決済等代行業と銀行が営む業務との誤認を防止するための情報の利用者への提供" en "provision to users of information to prevent confusion between the electronic payment intermediary services and business conducted by banks"] «銀行法».«第五十二条の六十一の八の事実».«銀行が営む業務との誤認を防止するための情報を提供する措置を講じた»
attribute [provision "52_61_8/2", term "電子決済等代行業に関して取得した利用者に関する情報の適正な取扱い及び安全管理" en "proper handling and security management of information on users obtained in connection with the electronic payment intermediary services"] «銀行法».«第五十二条の六十一の八の事実».«利用者に関する情報の適正な取扱い及び安全管理の措置を講じた»
attribute [provision "52_61_8/2", term "電子決済等代行業の業務を第三者に委託する" en "entrusts the business to a third party"] «銀行法».«第五十二条の六十一の八の事実».«電子決済等代行業の業務を第三者に委託している»
attribute [provision "52_61_8/2", term "その他の健全かつ適切な運営を確保するための措置" en "other measures to ensure sound and appropriate operation"] «銀行法».«第五十二条の六十一の八の事実».«その他の健全かつ適切な運営を確保するための措置を講じた»
attribute [provision "52_61_8/1", term "内閣府令で定める場合" en "cases specified by Cabinet Office Ordinance"] «銀行法».«第五十二条の六十一の八の事実».«第五十二条の六十一の八第一項の内閣府令で定める場合に該当する»
attribute [provision "52_61_8/1", term "内閣府令で定めるところにより" en "as specified by Cabinet Office Ordinance"] «銀行法».«第五十二条の六十一の八の事実».«内閣府令で定めるところにより利用者に対し明らかにした»
attribute [provision "52_61_8/1/5", term "その他内閣府令で定める事項" en "other matters specified by Cabinet Office Ordinance"] «銀行法».«第五十二条の六十一の八の事実».«第五十二条の六十一の八第一項第五号の内閣府令で定める事項を明らかにした»
attribute [provision "52_61_8/2", term "電子決済等代行業の業務を第三者に委託する場合における当該業務の的確な遂行" en "proper performance of the business where the electronic payment intermediary business is entrusted to a third party"] «銀行法».«第五十二条の六十一の八の事実».«委託した業務の的確な遂行の措置を講じた»
attribute [provision "52_61_8/2", term "内閣府令で定めるところにより" en "as specified by Cabinet Office Ordinance"] «銀行法».«第五十二条の六十一の八の事実».«内閣府令で定めるところにより措置を講じた»
attribute [provision "52_61_8/1", term "第二条第二十一項各号に掲げる行為（同項に規定する内閣府令で定める行為を除く。）" en "act listed in the items of Article 2(21) (excluding acts specified by Cabinet Office Ordinance under that paragraph)"] «銀行法».«第五十二条の六十一の八の事実».«利用者に対して行う行為»

/-! ## 第一項 -/

/-- 第一項: 電子決済等代行業者がその営む第二条第二十一項各号に掲げる行為（同項に規定する内閣府令で定める
行為を除く。）を行う。 -/
@[provision "52_61_8/1", term "第二条第二十一項各号に掲げる行為（同項に規定する内閣府令で定める行為を除く。）を行う"
    en "performs an act listed in the items of Article 2(21) (excluding acts specified by Cabinet Office Ordinance under that paragraph)"]
def «第五十二条の六十一の八_第二条第二十一項各号の行為を行う» (w : «第五十二条の六十一の八の事実»)
    («電子決済等代行業者» : Ref «民法».«人») (e : Ref «利用者に対する行為の実施») : Prop :=
  w.«利用者に対して行う行為» e ∈ w.«営む行為» «電子決済等代行業者» ∧
  unless' («第一号行為» w.«to電子決済等代行業の事実» (w.«利用者に対して行う行為» e) ∨
      «第二号行為» w.«to電子決済等代行業の事実» (w.«利用者に対して行う行為» e))
    («除外行為» w.«to電子決済等代行業の事実» (w.«利用者に対して行う行為» e))

instance (w : «第五十二条の六十一の八の事実») (p : Ref «民法».«人») (e : Ref «利用者に対する行為の実施») :
    Decidable («第五十二条の六十一の八_第二条第二十一項各号の行為を行う» w p e) := by
  unfold «第五十二条の六十一の八_第二条第二十一項各号の行為を行う»; infer_instance

/-- 第一項: 内閣府令で定める場合（利用者に対する説明を要しない場合）。銀行法施行規則第三十四条の六十四の九
第一項が定め、行為者（電子決済等代行業者）と実施による。 -/
@[provision "52_61_8/1", term "内閣府令で定める場合" en "cases specified by Cabinet Office Ordinance where disclosure to users is not required" status "delegated"]
def «第五十二条の六十一の八第一項の内閣府令で定める場合» (w : «第五十二条の六十一の八の事実»)
    («電子決済等代行業者» : Ref «民法».«人») (e : Ref «利用者に対する行為の実施») : Prop :=
  w.«第五十二条の六十一の八第一項の内閣府令で定める場合に該当する» «電子決済等代行業者» e = true

instance (w : «第五十二条の六十一の八の事実») (p : Ref «民法».«人») (e : Ref «利用者に対する行為の実施») :
    Decidable («第五十二条の六十一の八第一項の内閣府令で定める場合» w p e) := by
  unfold «第五十二条の六十一の八第一項の内閣府令で定める場合»; infer_instance

/-- 第一項: 内閣府令で定めるところにより（明らかにする方法）。銀行法施行規則第三十四条の六十四の九第二項が
定め、行為者（電子決済等代行業者）と実施による。 -/
@[provision "52_61_8/1", term "内閣府令で定めるところにより" en "as specified by Cabinet Office Ordinance" status "delegated"]
def «第五十二条の六十一の八第一項の内閣府令で定めるところによる» (w : «第五十二条の六十一の八の事実»)
    («電子決済等代行業者» : Ref «民法».«人») (e : Ref «利用者に対する行為の実施») : Prop :=
  w.«内閣府令で定めるところにより利用者に対し明らかにした» «電子決済等代行業者» e = true

instance (w : «第五十二条の六十一の八の事実») (p : Ref «民法».«人») (e : Ref «利用者に対する行為の実施») :
    Decidable («第五十二条の六十一の八第一項の内閣府令で定めるところによる» w p e) := by
  unfold «第五十二条の六十一の八第一項の内閣府令で定めるところによる»; infer_instance

/-- 第一項第一号: 電子決済等代行業者の商号、名称又は氏名及び住所。 -/
@[provision "52_61_8/1/1", term "電子決済等代行業者の商号、名称又は氏名及び住所" en "trade name, name or full name, and address of the electronic payment intermediary service provider"]
def «第五十二条の六十一の八第一項第一号の事項» (w : «第五十二条の六十一の八の事実»)
    (e : Ref «利用者に対する行為の実施») : Prop :=
  w.«電子決済等代行業者の商号名称又は氏名及び住所を明らかにした» e = true

instance (w : «第五十二条の六十一の八の事実») (e : Ref «利用者に対する行為の実施») :
    Decidable («第五十二条の六十一の八第一項第一号の事項» w e) := by
  unfold «第五十二条の六十一の八第一項第一号の事項»; infer_instance

/-- 第一項第二号: 電子決済等代行業者の権限に関する事項。 -/
@[provision "52_61_8/1/2", term "電子決済等代行業者の権限に関する事項" en "matters concerning the authority of the electronic payment intermediary service provider"]
def «第五十二条の六十一の八第一項第二号の事項» (w : «第五十二条の六十一の八の事実»)
    (e : Ref «利用者に対する行為の実施») : Prop :=
  w.«電子決済等代行業者の権限に関する事項を明らかにした» e = true

instance (w : «第五十二条の六十一の八の事実») (e : Ref «利用者に対する行為の実施») :
    Decidable («第五十二条の六十一の八第一項第二号の事項» w e) := by
  unfold «第五十二条の六十一の八第一項第二号の事項»; infer_instance

/-- 第一項第三号: 電子決済等代行業者の損害賠償に関する事項。 -/
@[provision "52_61_8/1/3", term "電子決済等代行業者の損害賠償に関する事項" en "matters concerning compensation for damages by the electronic payment intermediary service provider"]
def «第五十二条の六十一の八第一項第三号の事項» (w : «第五十二条の六十一の八の事実»)
    (e : Ref «利用者に対する行為の実施») : Prop :=
  w.«電子決済等代行業者の損害賠償に関する事項を明らかにした» e = true

instance (w : «第五十二条の六十一の八の事実») (e : Ref «利用者に対する行為の実施») :
    Decidable («第五十二条の六十一の八第一項第三号の事項» w e) := by
  unfold «第五十二条の六十一の八第一項第三号の事項»; infer_instance

/-- 第一項第四号: 電子決済等代行業に関する利用者からの苦情又は相談に応ずる営業所又は事務所の連絡先。 -/
@[provision "52_61_8/1/4", term "電子決済等代行業に関する利用者からの苦情又は相談に応ずる営業所又は事務所の連絡先" en "contact details of the business office or office that handles complaints or consultations from users concerning the electronic payment intermediary services"]
def «第五十二条の六十一の八第一項第四号の事項» (w : «第五十二条の六十一の八の事実»)
    (e : Ref «利用者に対する行為の実施») : Prop :=
  w.«苦情又は相談に応ずる営業所又は事務所の連絡先を明らかにした» e = true

instance (w : «第五十二条の六十一の八の事実») (e : Ref «利用者に対する行為の実施») :
    Decidable («第五十二条の六十一の八第一項第四号の事項» w e) := by
  unfold «第五十二条の六十一の八第一項第四号の事項»; infer_instance

/-- 第一項第五号: その他内閣府令で定める事項（委任事項。銀行法施行規則第三十四条の六十四の九第四項が定め、行為者と
実施による。）。 -/
@[provision "52_61_8/1/5", term "その他内閣府令で定める事項" en "other matters to be disclosed to users specified by Cabinet Office Ordinance" status "delegated"]
def «第五十二条の六十一の八第一項第五号の事項» (w : «第五十二条の六十一の八の事実»)
    («電子決済等代行業者» : Ref «民法».«人») (e : Ref «利用者に対する行為の実施») : Prop :=
  w.«第五十二条の六十一の八第一項第五号の内閣府令で定める事項を明らかにした» «電子決済等代行業者» e = true

instance (w : «第五十二条の六十一の八の事実») (p : Ref «民法».«人») (e : Ref «利用者に対する行為の実施») :
    Decidable («第五十二条の六十一の八第一項第五号の事項» w p e) := by
  unfold «第五十二条の六十一の八第一項第五号の事項»; infer_instance

/-- 第一項各号: 次に掲げる事項（第一号から第五号まで）のすべてを明らかにした。 -/
@[provision "52_61_8/1", term "次に掲げる事項" en "the following matters"]
def «第五十二条の六十一の八第一項各号の事項を明らかにした» (w : «第五十二条の六十一の八の事実»)
    («電子決済等代行業者» : Ref «民法».«人») (e : Ref «利用者に対する行為の実施») : Prop :=
  «第五十二条の六十一の八第一項第一号の事項» w e ∧ «第五十二条の六十一の八第一項第二号の事項» w e ∧
    «第五十二条の六十一の八第一項第三号の事項» w e ∧ «第五十二条の六十一の八第一項第四号の事項» w e ∧
    «第五十二条の六十一の八第一項第五号の事項» w «電子決済等代行業者» e

instance (w : «第五十二条の六十一の八の事実») (p : Ref «民法».«人») (e : Ref «利用者に対する行為の実施») :
    Decidable («第五十二条の六十一の八第一項各号の事項を明らかにした» w p e) := by
  unfold «第五十二条の六十一の八第一項各号の事項を明らかにした»; infer_instance

/-- 第一項: 電子決済等代行業者は、第二条第二十一項各号に掲げる行為（同項に規定する内閣府令で定める
行為を除く。）を行うときは、内閣府令で定める場合を除き、あらかじめ、内閣府令で定めるところにより、
利用者に対し、次に掲げる事項を明らかにしなければならない（その利用者に対して負う。）。 -/
@[provision "52_61_8/1", term "電子決済等代行業者は、第二条第二十一項各号に掲げる行為（同項に規定する内閣府令で定める行為を除く。）を行うときは、内閣府令で定める場合を除き、あらかじめ、内閣府令で定めるところにより、利用者に対し、次に掲げる事項を明らかにしなければならない"
    en "when performing an act listed in the items of Article 2(21) (excluding acts specified by Cabinet Office Ordinance under that paragraph), an electronic payment intermediary service provider shall, except in cases specified by Cabinet Office Ordinance, make clear to the user in advance the following matters, as specified by Cabinet Office Ordinance"]
def «第五十二条の六十一の八第一項の説明義務» (w : «第五十二条の六十一の八の事実»)
    («電子決済等代行業者» : Ref «民法».«人») (e : Ref «利用者に対する行為の実施») :
    Option (Duty «民法».«人» «国家行政組織法».«行政機関») :=
  if «銀行法».«電子決済等代行業者» w.«to電子決済等代行業の事実» «電子決済等代行業者» ∧
      «第五十二条の六十一の八_第二条第二十一項各号の行為を行う» w «電子決済等代行業者» e ∧
      ¬ «第五十二条の六十一の八第一項の内閣府令で定める場合» w «電子決済等代行業者» e then
    some { obligor := .person «電子決済等代行業者», owedTo := .person (w.«行為の相手方である利用者» e)
           deadline := .inAdvanceOf (w.«利用者に対して行為を行う日» e) }
  else none

/-- 第一項の説明義務を満たす。 -/
@[provision "52_61_8/1"]
def «第五十二条の六十一の八第一項の説明義務を満たす» (w : «第五十二条の六十一の八の事実»)
    («電子決済等代行業者» : Ref «民法».«人») (e : Ref «利用者に対する行為の実施») : Prop :=
  ∀ d ∈ («第五十二条の六十一の八第一項の説明義務» w «電子決済等代行業者» e).toList,
    (∃ f ∈ (w.«利用者に対し事項を明らかにした日» e).toList, d.deadline.metBy f false = true) ∧
      «第五十二条の六十一の八第一項の内閣府令で定めるところによる» w «電子決済等代行業者» e ∧
      «第五十二条の六十一の八第一項各号の事項を明らかにした» w «電子決済等代行業者» e

instance (w : «第五十二条の六十一の八の事実») (p : Ref «民法».«人») (e : Ref «利用者に対する行為の実施») :
    Decidable («第五十二条の六十一の八第一項の説明義務を満たす» w p e) := by
  unfold «第五十二条の六十一の八第一項の説明義務を満たす»; infer_instance

/-! ## 第二項 -/

/-- 第二項: 内閣府令で定めるところにより（措置の内容）。銀行法施行規則が符号化されるまでは入力。 -/
@[provision "52_61_8/2", term "内閣府令で定めるところにより" en "as specified by Cabinet Office Ordinance" status "delegated"]
def «第五十二条の六十一の八第二項の内閣府令で定めるところによる» (w : «第五十二条の六十一の八の事実»)
    («電子決済等代行業者» : Ref «民法».«人») : Prop :=
  w.«内閣府令で定めるところにより措置を講じた» «電子決済等代行業者» = true

instance (w : «第五十二条の六十一の八の事実») (p : Ref «民法».«人») :
    Decidable («第五十二条の六十一の八第二項の内閣府令で定めるところによる» w p) := by
  unfold «第五十二条の六十一の八第二項の内閣府令で定めるところによる»; infer_instance

/-- 第二項: 誤認防止のための情報の提供、利用者に関する情報の適正な取扱い及び安全管理、業務を第三者に
委託する場合における当該業務の的確な遂行その他の健全かつ適切な運営を確保するための措置を講じた。 -/
@[provision "52_61_8/2", term "内閣府令で定めるところにより、電子決済等代行業と銀行が営む業務との誤認を防止するための情報の利用者への提供、電子決済等代行業に関して取得した利用者に関する情報の適正な取扱い及び安全管理、電子決済等代行業の業務を第三者に委託する場合における当該業務の的確な遂行その他の健全かつ適切な運営を確保するための措置"
    en "as specified by Cabinet Office Ordinance, provision to users of information to prevent confusion with business conducted by banks, proper handling and security management of user information, proper performance of entrusted business, and other measures to ensure sound and appropriate operation"]
def «第五十二条の六十一の八第二項の措置を講じた» (w : «第五十二条の六十一の八の事実»)
    («電子決済等代行業者» : Ref «民法».«人») : Prop :=
  w.«銀行が営む業務との誤認を防止するための情報を提供する措置を講じた» «電子決済等代行業者» = true ∧
    w.«利用者に関する情報の適正な取扱い及び安全管理の措置を講じた» «電子決済等代行業者» = true ∧
    (w.«電子決済等代行業の業務を第三者に委託している» «電子決済等代行業者» = true →
      w.«委託した業務の的確な遂行の措置を講じた» «電子決済等代行業者» = true) ∧
    w.«その他の健全かつ適切な運営を確保するための措置を講じた» «電子決済等代行業者» = true ∧
    «第五十二条の六十一の八第二項の内閣府令で定めるところによる» w «電子決済等代行業者»

instance (w : «第五十二条の六十一の八の事実») (p : Ref «民法».«人») :
    Decidable («第五十二条の六十一の八第二項の措置を講じた» w p) := by
  unfold «第五十二条の六十一の八第二項の措置を講じた»; infer_instance

/-- 第二項: 電子決済等代行業者は、電子決済等代行業に関し、内閣府令で定めるところにより、…健全かつ
適切な運営を確保するための措置を講じなければならない。期限の定めはなく、特定の者に対して負う義務では
ない。 -/
@[provision "52_61_8/2", term "電子決済等代行業者は、電子決済等代行業に関し、内閣府令で定めるところにより、電子決済等代行業と銀行が営む業務との誤認を防止するための情報の利用者への提供、電子決済等代行業に関して取得した利用者に関する情報の適正な取扱い及び安全管理、電子決済等代行業の業務を第三者に委託する場合における当該業務の的確な遂行その他の健全かつ適切な運営を確保するための措置を講じなければならない"
    en "an electronic payment intermediary service provider shall, in connection with its services and as specified by Cabinet Office Ordinance, take measures to ensure sound and appropriate operation"]
def «第五十二条の六十一の八第二項の措置義務» (w : «第五十二条の六十一の八の事実»)
    («電子決済等代行業者» : Ref «民法».«人») : Option (Duty «民法».«人» «国家行政組織法».«行政機関») :=
  if «銀行法».«電子決済等代行業者» w.«to電子決済等代行業の事実» «電子決済等代行業者» then
    some { obligor := .person «電子決済等代行業者», owedTo := .none, deadline := .continuing }
  else none

/-- 第二項の措置義務を満たす。 -/
@[provision "52_61_8/2"]
def «第五十二条の六十一の八第二項の措置義務を満たす» (w : «第五十二条の六十一の八の事実»)
    («電子決済等代行業者» : Ref «民法».«人») : Prop :=
  ∀ _d ∈ («第五十二条の六十一の八第二項の措置義務» w «電子決済等代行業者»).toList,
    «第五十二条の六十一の八第二項の措置を講じた» w «電子決済等代行業者»

instance (w : «第五十二条の六十一の八の事実») (p : Ref «民法».«人») :
    Decidable («第五十二条の六十一の八第二項の措置義務を満たす» w p) := by
  unfold «第五十二条の六十一の八第二項の措置義務を満たす»; infer_instance

end «銀行法»
