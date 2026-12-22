import Horei
import Law.L323AC0000000120.Organs
import Law.L356AC0000000059.Art2
import Law.L356AC0000000059.Art52_37

/-! # 銀行法 第五十二条の三十八（許可の基準）

第一項（第五十二条の三十六第一項の許可の申請があつたときの内閣総理大臣の審査義務と第一号〜第三号の基準）
及び第二項（許可の条件）を符号化する。

読み方（関係による符号化。`Horei.Relation`）:

* 申請者は `Ref «民法».«人»` であり、規定はその者を `«申請者»` として受け取る。第五十二条の三十六第一項の許可の
  申請があつたことは、第五十二条の三十七の事実により、その者が許可を受けようとする者
  （`«第五十二条の三十六第一項の許可を受けようとする者»`）であり、内閣総理大臣に許可申請書を提出した
  （`«内閣総理大臣に提出した許可申請書»` が空でない）ことで判断する。他に業務を営むかも同条の申請者の事実による。
* 第一項各号の基準についての判断、審査をしたこと、第二項の「公益上必要があると認める」「必要の限度」は、
  いずれも申請者についての事実（旧符号化では申請と判断を一つの記録にしていた。）として
  `«第五十二条の三十八の事実»` に置く。内閣総理大臣の判断・行為である事実は `actor` を付す。
* 第一号の「内閣府令で定める基準」（銀行法施行規則）は委任事項、「必要と認められる」並びに
  第二号・第三号の判断、第二項の「公益上必要があると認める」「必要の限度」は不確定概念（`status "open"`）とする。
* 審査は内閣総理大臣の権限の行使であり、その権限を定数（`«第五十二条の三十八第一項の審査の権限»`）として
  名指し、義務を負う行政機関は第五十九条の `«権限を行う行政機関»` で定める。期限の定めはなく（`.continuing`）、
  特定の者に対して負うものではない。第二項の条件を付し、変更する権限も定数
  （`«第五十二条の三十八第二項の条件の権限»`）として名指す（その権限を行う行政機関は第五十九条による。）。
-/

open Horei

namespace «銀行法»

instrument "356AC0000000059" "356AC0000000059_20260812_508AC0000000064" "法律" "銀行法"

/-! ## 事実 -/

/-- 第五十二条の三十八の判断に必要な、銀行代理業の許可の申請者についての審査と条件に関する事実（人ごと）。
申請と他に営む業務は第五十二条の三十七の事実による。 -/
@[provision "52_38", situation]
structure «第五十二条の三十八の事実» extends «銀行代理業の許可申請の事実» where
  /-- 第一項第一号: その者が銀行代理業を遂行するために必要と認められる内閣府令で定める基準に適合する財産的基礎を
  有するか（委任事項）。 -/
  «銀行代理業を遂行するために必要と認められる内閣府令で定める基準に適合する財産的基礎を有する» : Ref «民法».«人» → Bool
  /-- 第一項第二号: その者が人的構成等に照らして、銀行代理業を的確、公正かつ効率的に遂行するために必要な能力を
  有するか。 -/
  «銀行代理業を的確公正かつ効率的に遂行するために必要な能力を有する» : Ref «民法».«人» → Bool
  /-- 第一項第二号: その者が人的構成等に照らして、十分な社会的信用を有するか。 -/
  «銀行代理業の許可の申請者が十分な社会的信用を有する» : Ref «民法».«人» → Bool
  /-- 第一項第三号: その者が他に業務を営むことによりその銀行代理業を適正かつ確実に営むことにつき支障を及ぼす
  おそれがあると認められるか（他に業務を営む場合に限つて問う。）。 -/
  «他に業務を営むことにより銀行代理業を適正かつ確実に営むことにつき支障を及ぼすおそれがある» : Ref «民法».«人» → Bool
  /-- 第一項: 内閣総理大臣がその者について各号の基準に適合するかどうかを審査したか。 -/
  «第五十二条の三十八第一項の基準に適合するかどうかを審査した» : Ref «民法».«人» → Bool
  /-- 第二項: 内閣総理大臣が、その者の許可について、前項の規定による審査の基準に照らし公益上必要があると認めるか。 -/
  «第五十二条の三十八第二項の公益上必要があると認める» : Ref «民法».«人» → Bool
  /-- 第二項: その者の許可に付し、又は変更する条件が、その必要の限度におけるものであるか。 -/
  «第五十二条の三十八第二項の条件が必要の限度におけるものである» : Ref «民法».«人» → Bool
attribute [provision "52_38/1/1", term "銀行代理業を遂行するために必要と認められる内閣府令で定める基準に適合する財産的基礎を有する" en "has a financial basis meeting the standards specified by Cabinet Office Ordinance as found necessary to carry out bank agency services"] «銀行法».«第五十二条の三十八の事実».«銀行代理業を遂行するために必要と認められる内閣府令で定める基準に適合する財産的基礎を有する»
attribute [provision "52_38/1/2", term "銀行代理業を的確、公正かつ効率的に遂行するために必要な能力を有し" en "has the capability necessary to carry out bank agency services properly, fairly and efficiently"] «銀行法».«第五十二条の三十八の事実».«銀行代理業を的確公正かつ効率的に遂行するために必要な能力を有する»
attribute [provision "52_38/1/2", term "十分な社会的信用を有する" en "has sufficient social credibility"] «銀行法».«第五十二条の三十八の事実».«銀行代理業の許可の申請者が十分な社会的信用を有する»
attribute [provision "52_38/1/3", term "他に業務を営むことによりその銀行代理業を適正かつ確実に営むことにつき支障を及ぼすおそれがある" en "is at risk of impairing the proper and secure conduct of its bank agency services by conducting other business"] «銀行法».«第五十二条の三十八の事実».«他に業務を営むことにより銀行代理業を適正かつ確実に営むことにつき支障を及ぼすおそれがある»
attribute [provision "52_38/1", term "次に掲げる基準に適合するかどうかを審査し" actor "内閣総理大臣" en "has examined whether the applicant conforms to the following standards"] «銀行法».«第五十二条の三十八の事実».«第五十二条の三十八第一項の基準に適合するかどうかを審査した»
attribute [provision "52_38/2", term "前項の規定による審査の基準に照らし公益上必要があると認める" actor "内閣総理大臣" en "deems it necessary in the public interest in light of the examination standards under the preceding paragraph"] «銀行法».«第五十二条の三十八の事実».«第五十二条の三十八第二項の公益上必要があると認める»
attribute [provision "52_38/2", term "その必要の限度" en "is within the extent necessary"] «銀行法».«第五十二条の三十八の事実».«第五十二条の三十八第二項の条件が必要の限度におけるものである»

/-! ## 第一項 審査 -/

/-- 第一項: 第五十二条の三十六第一項の許可の申請があつた（許可を受けようとする者が申請書を内閣総理大臣に
提出した。）。 -/
@[provision "52_38/1", term "第五十二条の三十六第一項の許可の申請があつた"
    en "an application for the permission under Article 52-36, paragraph 1 has been made"]
def «第五十二条の三十六第一項の許可の申請があつた» (w : «第五十二条の三十八の事実») («申請者» : Ref «民法».«人») :
    Prop :=
  «第五十二条の三十六第一項の許可を受けようとする者» w.«to銀行代理業の許可申請の事実» «申請者» ∧
  w.«内閣総理大臣に提出した許可申請書» «申請者» ≠ []

instance (w : «第五十二条の三十八の事実») (p : Ref «民法».«人») :
    Decidable («第五十二条の三十六第一項の許可の申請があつた» w p) := by
  unfold «第五十二条の三十六第一項の許可の申請があつた»; infer_instance

/-- 第一項第一号: 銀行代理業を遂行するために必要と認められる内閣府令で定める基準に適合する財産的基礎を有する
者であること（基準は委任事項、その適合は内閣総理大臣の判断）。 -/
@[provision "52_38/1/1", term "銀行代理業を遂行するために必要と認められる内閣府令で定める基準に適合する財産的基礎を有する者であること"
    en "being a person with a financial basis meeting the standards specified by Cabinet Office Ordinance as found necessary to carry out bank agency services"
    status "delegated"]
def «第五十二条の三十八第一項第一号の基準» (w : «第五十二条の三十八の事実») («申請者» : Ref «民法».«人») : Prop :=
  w.«銀行代理業を遂行するために必要と認められる内閣府令で定める基準に適合する財産的基礎を有する» «申請者» = true

instance (w : «第五十二条の三十八の事実») (p : Ref «民法».«人») :
    Decidable («第五十二条の三十八第一項第一号の基準» w p) := by
  unfold «第五十二条の三十八第一項第一号の基準»; infer_instance

/-- 第一項第二号: 人的構成等に照らして、銀行代理業を的確、公正かつ効率的に遂行するために必要な能力を有し、
かつ、十分な社会的信用を有する者であること。 -/
@[provision "52_38/1/2", term "人的構成等に照らして、銀行代理業を的確、公正かつ効率的に遂行するために必要な能力を有し、かつ、十分な社会的信用を有する者であること" en "being a person who, in light of its personnel composition etc., has the capability necessary to carry out bank agency services properly, fairly and efficiently, and has sufficient social credibility" status "open"]
def «第五十二条の三十八第一項第二号の基準» (w : «第五十二条の三十八の事実») («申請者» : Ref «民法».«人») : Prop :=
  w.«銀行代理業を的確公正かつ効率的に遂行するために必要な能力を有する» «申請者» = true ∧
  w.«銀行代理業の許可の申請者が十分な社会的信用を有する» «申請者» = true

instance (w : «第五十二条の三十八の事実») (p : Ref «民法».«人») :
    Decidable («第五十二条の三十八第一項第二号の基準» w p) := by
  unfold «第五十二条の三十八第一項第二号の基準»; infer_instance

/-- 第一項第三号: 他に業務を営むことによりその銀行代理業を適正かつ確実に営むことにつき支障を及ぼすおそれが
あると認められない者であること（他に業務を営まない者は支障を及ぼすおそれがない。）。 -/
@[provision "52_38/1/3", term "他に業務を営むことによりその銀行代理業を適正かつ確実に営むことにつき支障を及ぼすおそれがあると認められない者であること" en "being a person not found to be at risk of impairing the proper and secure conduct of its bank agency services by conducting other business" status "open"]
def «第五十二条の三十八第一項第三号の基準» (w : «第五十二条の三十八の事実») («申請者» : Ref «民法».«人») : Prop :=
  ¬ (w.«銀行代理業のほかに業務を営む» «申請者» = true ∧
    w.«他に業務を営むことにより銀行代理業を適正かつ確実に営むことにつき支障を及ぼすおそれがある» «申請者» = true)

instance (w : «第五十二条の三十八の事実») (p : Ref «民法».«人») :
    Decidable («第五十二条の三十八第一項第三号の基準» w p) := by
  unfold «第五十二条の三十八第一項第三号の基準»; infer_instance

/-- 第一項: 申請者が次に掲げる基準（第一号〜第三号）のすべてに適合する。 -/
@[provision "52_38/1", term "次に掲げる基準に適合する" en "conforms to the following standards"]
def «第五十二条の三十八第一項の基準に適合する» (w : «第五十二条の三十八の事実») («申請者» : Ref «民法».«人») :
    Prop :=
  «第五十二条の三十八第一項第一号の基準» w «申請者» ∧ «第五十二条の三十八第一項第二号の基準» w «申請者» ∧
  «第五十二条の三十八第一項第三号の基準» w «申請者»

instance (w : «第五十二条の三十八の事実») (p : Ref «民法».«人») :
    Decidable («第五十二条の三十八第一項の基準に適合する» w p) := by
  unfold «第五十二条の三十八第一項の基準に適合する»; infer_instance

/-- 第一項: 申請者が基準に適合するかどうかを審査する権限（第五十九条により、権限を行う行政機関が審査する。）。 -/
@[provision "52_38/1", term "申請者が次に掲げる基準に適合するかどうかを審査し"
    en "authority to examine whether the applicant conforms to the following standards"]
def «第五十二条の三十八第一項の審査の権限» : Ref «権限» := named% "銀行法第五十二条の三十八第一項の審査"

/-- 第一項: 内閣総理大臣は、第五十二条の三十六第一項の許可の申請があつたときは、申請者が次に掲げる基準に
適合するかどうかを審査しなければならない（期限の定めはなく、特定の者に対して負うものではない。義務を負うのは
第五十九条によりこの権限を行う行政機関である。）。 -/
@[provision "52_38/1",
  term "内閣総理大臣は、第五十二条の三十六第一項の許可の申請があつたときは、申請者が次に掲げる基準に適合するかどうかを審査しなければならない"
  en "when an application for the permission under Article 52-36, paragraph 1 is made, the Prime Minister must examine whether the applicant conforms to the following standards"]
def «第五十二条の三十八第一項の審査義務» (w : «第五十二条の三十八の事実») («申請者» : Ref «民法».«人») :
    Option (Duty «民法».«人» «国家行政組織法».«行政機関») :=
  if «第五十二条の三十六第一項の許可の申請があつた» w «申請者» then
    some { obligor := .organ («権限を行う行政機関» w.«to権限の委任の事実» «第五十二条の三十八第一項の審査の権限» «申請者»)
           owedTo := .none, deadline := .continuing }
  else none

/-- 第一項: 審査義務が生じていれば、申請者について基準に適合するかどうかを審査した。 -/
@[provision "52_38/1"]
def «第五十二条の三十八第一項の審査義務を満たす» (w : «第五十二条の三十八の事実») («申請者» : Ref «民法».«人») :
    Prop :=
  ∀ _d ∈ («第五十二条の三十八第一項の審査義務» w «申請者»).toList,
    w.«第五十二条の三十八第一項の基準に適合するかどうかを審査した» «申請者» = true

instance (w : «第五十二条の三十八の事実») (p : Ref «民法».«人») :
    Decidable («第五十二条の三十八第一項の審査義務を満たす» w p) := by
  unfold «第五十二条の三十八第一項の審査義務を満たす»; infer_instance

/-! ## 第二項 条件 -/

/-- 第二項: 前項の規定による審査の基準に照らし公益上必要があると認める（不確定概念）。 -/
@[provision "52_38/2", term "前項の規定による審査の基準に照らし公益上必要があると認める" actor "内閣総理大臣"
    en "deems it necessary in the public interest in light of the examination standards under the preceding paragraph" status "open"]
def «第五十二条の三十八第二項の公益上必要があると認める» (w : «第五十二条の三十八の事実») («申請者» : Ref «民法».«人») :
    Prop :=
  w.«第五十二条の三十八第二項の公益上必要があると認める» «申請者» = true

instance (w : «第五十二条の三十八の事実») (p : Ref «民法».«人») :
    Decidable («第五十二条の三十八第二項の公益上必要があると認める» w p) := by
  unfold «第五十二条の三十八第二項の公益上必要があると認める»; infer_instance

/-- 第二項: その必要の限度において（不確定概念）。 -/
@[provision "52_38/2", term "その必要の限度" en "to the extent necessary" status "open"]
def «第五十二条の三十八第二項の必要の限度» (w : «第五十二条の三十八の事実») («申請者» : Ref «民法».«人») : Prop :=
  w.«第五十二条の三十八第二項の条件が必要の限度におけるものである» «申請者» = true

instance (w : «第五十二条の三十八の事実») (p : Ref «民法».«人») :
    Decidable («第五十二条の三十八第二項の必要の限度» w p) := by
  unfold «第五十二条の三十八第二項の必要の限度»; infer_instance

/-- 第二項: 第五十二条の三十六第一項の許可に条件を付し、及びこれを変更する権限。 -/
@[provision "52_38/2", term "第五十二条の三十六第一項の許可に銀行代理業の業務の内容その他の事項について条件を付し"
    en "authority to attach and change conditions of bank agency permission"]
def «第五十二条の三十八第二項の条件の権限» : Ref «権限» := named% "銀行法第五十二条の三十八第二項の条件の付与及び変更"

/-- 第二項: 内閣総理大臣は、前項の規定による審査の基準に照らし公益上必要があると認めるときは、その必要の
限度において、第五十二条の三十六第一項の許可に銀行代理業の業務の内容その他の事項について条件を付し、及び
これを変更することができる（許可の申請があつたことを前提とする。）。 -/
@[provision "52_38/2",
  term "内閣総理大臣は、前項の規定による審査の基準に照らし公益上必要があると認めるときは、その必要の限度において、第五十二条の三十六第一項の許可に銀行代理業の業務の内容その他の事項について条件を付し、及びこれを変更することができる"
  en "when the Prime Minister deems it necessary in the public interest in light of the examination standards under the preceding paragraph, the Prime Minister may, to the extent necessary, attach conditions concerning the content of bank agency services and other matters to the permission under Article 52-36, paragraph 1, and change them"]
def «銀行代理業の許可に条件を付し又は変更することができる» (w : «第五十二条の三十八の事実») («申請者» : Ref «民法».«人») :
    Prop :=
  «第五十二条の三十六第一項の許可の申請があつた» w «申請者» ∧
  «第五十二条の三十八第二項の公益上必要があると認める» w «申請者» ∧ «第五十二条の三十八第二項の必要の限度» w «申請者»

instance (w : «第五十二条の三十八の事実») (p : Ref «民法».«人») :
    Decidable («銀行代理業の許可に条件を付し又は変更することができる» w p) := by
  unfold «銀行代理業の許可に条件を付し又は変更することができる»; infer_instance

end «銀行法»
