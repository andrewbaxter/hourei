import Horei
import Law.L129AC0000000089.Persons
import Law.L323AC0000000120.Organs
import Law.L356AC0000000059.Art2
import Law.L356AC0000000059.Art3
import Law.L356AC0000000059.Art16_2
import Law.L356AC0000000059.Art59
import Law.L357CO0000000040.Art1_2
import Law.L357CO0000000040.Art2

/-! # 銀行法 第四条（営業の免許）

第一項（免許を受けない者による銀行業の禁止）、第二項（内閣総理大臣の審査義務と第一号・第二号の基準）、
第三項（外国銀行等を株主とする申請者についての相互主義の審査とただし書）、第四項（免許の条件）、
第五項（「銀行等」の定義）を、関係による符号化（`Horei.Relation`）で符号化する。

読み方:

* 人は `Ref «民法».«人»` である。銀行業を営む者、申請者、外国において銀行業を営む者、その者と特殊の関係のある者
  は型ではなく、規定の引数（人）とその人についての定義である。
* 銀行業の免許の申請は実体（`«銀行業の免許の申請»`）であり、申請者ごとにその者がした申請（すべてを挙げる。）を
  問う。第二項・第三項の審査の義務は、その申請があつたとき（申請者のした申請であるとき）に生じる。
* 第一項の「銀行業」は第三条によりみなされる営業を含む（`«この法律の適用上の銀行業»`）。免許を受けたことは
  第二条の `«第四条第一項の免許を受けている»` による。
* 第二項各号の基準は申請者についての内閣総理大臣の判断（不確定概念、`status "open"`）であり、申請者の事実と
  する。第四項の「公益上必要があると認める」「必要の限度」は申請についての判断とする。
* 第二項・第三項の審査は第一項の免許の権限（`«第四条第一項の免許の権限»`）に属し、義務を負うのはこの権限を
  第五十九条により行う行政機関である。審査は申請者の申請に対して行うので、申請者に対して負う。期限の定めは
  ないので `.continuing` とする。
* 第三項の外国銀行等は、外国の法令に準拠して外国において銀行業を営む者ごとに、その者と政令で定める特殊の関係
  のある者（銀行法施行令第一条の二 `«銀行法施行令».«外国銀行と特殊の関係のある者»`）を合わせたもの（銀行等を
  除く。）である。その議決権は、この状況の人（`«この状況の人»`）のうち外国銀行等に属する者が保有する申請者の
  議決権（第二条第十一項）を合計する。保有が適法であるかは外国において銀行業を営む者と申請者の間の事実とする。
  第三項の審査とその義務は、外国において銀行業を営む者ごとに生じる（旧符号化は申請に一つの審査としていた。）。
  その審査は銀行法施行令第二条の実体 `«銀行法施行令».«法第四条第三項の審査»` であり、申請と外国において銀行業を
  営む者ごとの事実 `«第三項の審査»` がそれを指す。ただし書の「政令で定める場合」はその審査について同令第二条の
  `«銀行法施行令».«法第四条第三項の審査を要しない場合»` を呼ぶ。
* 同令第一条の二の「外国銀行」は銀行等に当たるかを同令の入力（PLACEHOLDER 356AC0000000059:4/5、
  `«法第四条第五項に規定する銀行等に該当する»`）で判断しているので、本条第五項の `«銀行等»` に合わせて入力すること。
* 第三項の「内閣府令で定める率」（銀行法施行規則第四条）は誰についての事実でもないので、規定の引数（百分率の
  自然数）とし、委任事項の定義 `«申請者の総株主の議決権に乗じる率»` を通して読む。第五項の「内閣府令で定める
  金融機関」（同規則第四条の二）は委任事項であり、その人の事実とする。
* 長期信用銀行（長期信用銀行法第二条）は第十六条の二の `«長期信用銀行»`（同法が符号化されるまでの
  プレースホルダー）を呼ぶ。
-/

open Horei

namespace «銀行法»

instrument "356AC0000000059" "356AC0000000059_20260812_508AC0000000064" "法律" "銀行法"

/-! ## 第一項 -/

/-- 第一項: 内閣総理大臣の免許（銀行業の免許）を与える権限（第五十九条により、権限を行う行政機関が行う。）。 -/
@[provision "4/1", term "内閣総理大臣の免許"
    en "authority to grant the banking licence"]
def «第四条第一項の免許の権限» : Ref «権限» := named% "銀行法第四条第一項の免許"

/-- 第一項: 銀行業は、内閣総理大臣の免許を受けた者でなければ、営むことができない。その者は免許を受けずに
銀行業（第三条によりみなされるものを含む。）を営む（第一項に違反する）。 -/
@[provision "4/1", term "銀行業は、内閣総理大臣の免許を受けた者でなければ、営むことができない"
    en "banking business may not be conducted except by a person who has obtained a licence from the Prime Minister"]
def «免許を受けずに銀行業を営む» (w : «銀行の事実») («営む者» : Ref «民法».«人») : Prop :=
  «この法律の適用上の銀行業» w «営む者» ∧ ¬ w.«第四条第一項の免許を受けている» «営む者» = true

instance (w : «銀行の事実») (p : Ref «民法».«人») : Decidable («免許を受けずに銀行業を営む» w p) := by
  unfold «免許を受けずに銀行業を営む»; infer_instance

/-! ## 第五項 銀行等 -/

/-- 第五項の判断に必要な、内閣府令で定める金融機関に関する事実（長期信用銀行であるかは第十六条の二の事実による。）。 -/
@[provision "4/5", situation]
structure «銀行等の事実» extends «第十六条の二の事実» where
  /-- 第五項: その者が銀行等に含まれる内閣府令で定める金融機関であるか（委任事項）。 -/
  «銀行等に含まれる内閣府令で定める金融機関である» : Ref «民法».«人» → Bool
attribute [provision "4/5", term "内閣府令で定める金融機関"
    en "is a financial institution specified by Cabinet Office Ordinance"]
  «銀行法».«銀行等の事実».«銀行等に含まれる内閣府令で定める金融機関である»

/-- 第五項: その他内閣府令で定める金融機関（委任事項）。 -/
@[provision "4/5", term "内閣府令で定める金融機関" en "financial institution specified by Cabinet Office Ordinance" status "delegated"]
def «銀行等に含まれる内閣府令で定める金融機関» (w : «銀行等の事実») (p : Ref «民法».«人») : Prop :=
  w.«銀行等に含まれる内閣府令で定める金融機関である» p = true

instance (w : «銀行等の事実») (p : Ref «民法».«人») :
    Decidable («銀行等に含まれる内閣府令で定める金融機関» w p) := by
  unfold «銀行等に含まれる内閣府令で定める金融機関»; infer_instance

/-- 第五項: 第三項の「銀行等」とは、銀行、長期信用銀行（長期信用銀行法第二条に規定する長期信用銀行）
その他内閣府令で定める金融機関をいう。 -/
@[provision "4/5",
  term "第三項の「銀行等」とは、銀行、長期信用銀行（長期信用銀行法（昭和二十七年法律第百八十七号）第二条（定義）に規定する長期信用銀行をいう。以下同じ。）その他内閣府令で定める金融機関をいう"
  en "\"banks, etc.\" in paragraph 3 means banks, long-term credit banks (as defined in Article 2 of the Long-Term Credit Bank Act) and other financial institutions specified by Cabinet Office Ordinance"]
def «銀行等» (w : «銀行等の事実») (p : Ref «民法».«人») : Prop :=
  «銀行» w.«to銀行の事実» p ∨ «長期信用銀行» w.«to第十六条の二の事実» p ∨
    «銀行等に含まれる内閣府令で定める金融機関» w p

instance (w : «銀行等の事実») (p : Ref «民法».«人») : Decidable («銀行等» w p) := by
  unfold «銀行等»; infer_instance

/-! ## 第二項 審査 -/

/-- 銀行業の免許の一の申請。 -/
@[provision "4/2", entity, term "銀行業の免許の申請" en "application for a banking licence"]
structure «銀行業の免許の申請» where
  deriving Repr, DecidableEq

/-- 第四条の判断に必要な、免許の申請、審査の基準に関する判断、外国銀行等の議決権の保有及び審査に関する事実。 -/
@[provision "4", situation]
structure «銀行業の免許の事実» extends «銀行等の事実», «銀行法施行令».«特殊関係者の判定の事実»,
    «銀行法施行令».«第二条の審査の事実» where
  /-- 第二項: その者がした銀行業の免許の申請（すべてを挙げる。）。 -/
  «銀行業の免許を申請した» : Ref «民法».«人» → List (Ref «銀行業の免許の申請»)
  /-- 第二項第一号: 申請者が銀行の業務を健全かつ効率的に遂行するに足りる財産的基礎を有するか。 -/
  «銀行の業務を健全かつ効率的に遂行するに足りる財産的基礎を有する» : Ref «民法».«人» → Bool
  /-- 第二項第一号: 申請者の当該業務に係る収支の見込みが良好であるか。 -/
  «銀行の業務に係る収支の見込みが良好である» : Ref «民法».«人» → Bool
  /-- 第二項第二号: 申請者が、その人的構成等に照らして、銀行の業務を的確、公正かつ効率的に遂行することが
  できる知識及び経験を有するか。 -/
  «銀行の業務を的確公正かつ効率的に遂行することができる知識及び経験を有する» : Ref «民法».«人» → Bool
  /-- 第二項第二号: 申請者が、その人的構成等に照らして、十分な社会的信用を有する者であるか。 -/
  «銀行業の免許の申請者が十分な社会的信用を有する» : Ref «民法».«人» → Bool
  /-- 第二項: 内閣総理大臣がその申請について各号の基準に適合するかどうかを審査したか。 -/
  «第四条第二項の基準に適合するかどうかを審査した» : Ref «銀行業の免許の申請» → Bool
  /-- 第三項: その者（外国の法令に準拠して外国において銀行業を営む者）に係る外国銀行等による申請者の議決権の
  保有が適法であるか。 -/
  «外国銀行等が議決権を適法に保有している» :
    («外国において銀行業を営む者» : Ref «民法».«人») → («申請者» : Ref «民法».«人») → Bool
  /-- 第三項: その申請について、その者（外国の法令に準拠して外国において銀行業を営む者）に係る外国銀行等の
  主たる営業所が所在する国についての審査。 -/
  «第三項の審査» : («申請» : Ref «銀行業の免許の申請») → («外国において銀行業を営む者» : Ref «民法».«人») →
    Ref «銀行法施行令».«法第四条第三項の審査»
  /-- 第三項: 内閣総理大臣がその審査（実質的に同等な取扱いが行われると認められるかどうかの審査）をしたか。 -/
  «同等な取扱いが行われると認められるかどうかの審査をした» : Ref «銀行法施行令».«法第四条第三項の審査» → Bool
  /-- 第四項: 内閣総理大臣が、その申請について、前二項の規定による審査の基準に照らし公益上必要があると認めるか。 -/
  «審査の基準に照らし公益上必要があると認める» : Ref «銀行業の免許の申請» → Bool
  /-- 第四項: 付し、又は変更する条件が、その必要の限度におけるものであるか。 -/
  «条件が公益上の必要の限度におけるものである» : Ref «銀行業の免許の申請» → Bool
attribute [provision "4/4", term "前二項の規定による審査の基準に照らし公益上必要があると認める" actor "内閣総理大臣"
    en "deems it necessary in the public interest in light of the standards of examination under the preceding two paragraphs"]
  «銀行法».«銀行業の免許の事実».«審査の基準に照らし公益上必要があると認める»
attribute [provision "4/4", term "その必要の限度" en "is within the extent necessary"]
  «銀行法».«銀行業の免許の事実».«条件が公益上の必要の限度におけるものである»
attribute [provision "4/2", term "銀行業の免許の申請" en "applications for a banking licence made"] «銀行法».«銀行業の免許の事実».«銀行業の免許を申請した»
attribute [provision "4/2/1", term "銀行の業務を健全かつ効率的に遂行するに足りる財産的基礎を有し" en "has a financial basis sufficient to conduct banking business soundly and efficiently"] «銀行法».«銀行業の免許の事実».«銀行の業務を健全かつ効率的に遂行するに足りる財産的基礎を有する»
attribute [provision "4/2/1", term "申請者の当該業務に係る収支の見込みが良好である" en "the applicant has good income and expenditure prospects for the business"] «銀行法».«銀行業の免許の事実».«銀行の業務に係る収支の見込みが良好である»
attribute [provision "4/2/2", term "銀行の業務を的確、公正かつ効率的に遂行することができる知識及び経験を有し" en "has the knowledge and experience to conduct banking business appropriately, fairly and efficiently"] «銀行法».«銀行業の免許の事実».«銀行の業務を的確公正かつ効率的に遂行することができる知識及び経験を有する»
attribute [provision "4/2/2", term "十分な社会的信用を有する" en "has sufficient social credibility"] «銀行法».«銀行業の免許の事実».«銀行業の免許の申請者が十分な社会的信用を有する»
attribute [provision "4/2", term "次に掲げる基準に適合するかどうかを審査し" actor "内閣総理大臣" en "has been examined as to whether it meets the standards"] «銀行法».«銀行業の免許の事実».«第四条第二項の基準に適合するかどうかを審査した»
attribute [provision "4/3", term "議決権を適法に保有している" en "lawfully holds the voting rights"] «銀行法».«銀行業の免許の事実».«外国銀行等が議決権を適法に保有している»
attribute [provision "4/3", term "当該外国銀行等の主たる営業所が所在する国において、銀行に対し、この法律による取扱いと実質的に同等な取扱いが行われると認められるかどうかの審査" en "examination as to reciprocity for the foreign bank, etc."] «銀行法».«銀行業の免許の事実».«第三項の審査»
attribute [provision "4/3", term "当該外国銀行等の主たる営業所が所在する国において、銀行に対し、この法律による取扱いと実質的に同等な取扱いが行われると認められるかどうかの審査をし" actor "内閣総理大臣" en "has examined whether, in the country of the foreign bank's principal office, banks are accorded treatment substantially equivalent to that under this Act"] «銀行法».«銀行業の免許の事実».«同等な取扱いが行われると認められるかどうかの審査をした»

/-- 第二項第一号: 申請者が銀行の業務を健全かつ効率的に遂行するに足りる財産的基礎を有し、かつ、申請者の
当該業務に係る収支の見込みが良好であること。 -/
@[provision "4/2/1",
  term "銀行業の免許を申請した者（以下この項において「申請者」という。）が銀行の業務を健全かつ効率的に遂行するに足りる財産的基礎を有し、かつ、申請者の当該業務に係る収支の見込みが良好であること"
  en "the applicant for a banking licence (\"applicant\") has a financial basis sufficient to conduct banking business soundly and efficiently, and the applicant's income and expenditure prospects for that business are good"
  status "open"]
def «第四条第二項第一号の基準» (w : «銀行業の免許の事実») («申請者» : Ref «民法».«人») : Prop :=
  w.«銀行の業務を健全かつ効率的に遂行するに足りる財産的基礎を有する» «申請者» = true ∧
  w.«銀行の業務に係る収支の見込みが良好である» «申請者» = true

instance (w : «銀行業の免許の事実») (p : Ref «民法».«人») : Decidable («第四条第二項第一号の基準» w p) := by
  unfold «第四条第二項第一号の基準»; infer_instance

/-- 第二項第二号: 申請者が、その人的構成等に照らして、銀行の業務を的確、公正かつ効率的に遂行することが
できる知識及び経験を有し、かつ、十分な社会的信用を有する者であること。 -/
@[provision "4/2/2",
  term "申請者が、その人的構成等に照らして、銀行の業務を的確、公正かつ効率的に遂行することができる知識及び経験を有し、かつ、十分な社会的信用を有する者であること"
  en "the applicant, in light of its personnel composition etc., has the knowledge and experience to conduct banking business appropriately, fairly and efficiently, and has sufficient social credibility"
  status "open"]
def «第四条第二項第二号の基準» (w : «銀行業の免許の事実») («申請者» : Ref «民法».«人») : Prop :=
  w.«銀行の業務を的確公正かつ効率的に遂行することができる知識及び経験を有する» «申請者» = true ∧
  w.«銀行業の免許の申請者が十分な社会的信用を有する» «申請者» = true

instance (w : «銀行業の免許の事実») (p : Ref «民法».«人») : Decidable («第四条第二項第二号の基準» w p) := by
  unfold «第四条第二項第二号の基準»; infer_instance

/-- 第二項: 次に掲げる基準（第一号及び第二号）に適合する。 -/
@[provision "4/2", term "次に掲げる基準に適合する" en "meets the following standards"]
def «第四条第二項の基準に適合する» (w : «銀行業の免許の事実») («申請者» : Ref «民法».«人») : Prop :=
  «第四条第二項第一号の基準» w «申請者» ∧ «第四条第二項第二号の基準» w «申請者»

instance (w : «銀行業の免許の事実») (p : Ref «民法».«人») : Decidable («第四条第二項の基準に適合する» w p) := by
  unfold «第四条第二項の基準に適合する»; infer_instance

/-- 第二項: 銀行業の免許の申請があつた（その申請が申請者のした申請である。）。 -/
@[provision "4/2", term "銀行業の免許の申請があつた" en "an application for a banking licence has been made"]
def «銀行業の免許の申請があつた» (w : «銀行業の免許の事実») («申請者» : Ref «民法».«人»)
    («申請» : Ref «銀行業の免許の申請») : Prop :=
  «申請» ∈ w.«銀行業の免許を申請した» «申請者»

instance (w : «銀行業の免許の事実») (p : Ref «民法».«人») (a : Ref «銀行業の免許の申請») :
    Decidable («銀行業の免許の申請があつた» w p a) := by
  unfold «銀行業の免許の申請があつた»; infer_instance

/-- 第二項: 内閣総理大臣は、銀行業の免許の申請があつたときは、次に掲げる基準に適合するかどうかを審査
しなければならない（期限の定めはない。第一項の免許の権限を行う行政機関が、申請者に対して負う。）。 -/
@[provision "4/2",
  term "内閣総理大臣は、銀行業の免許の申請があつたときは、次に掲げる基準に適合するかどうかを審査しなければならない"
  en "when an application for a banking licence is made, the Prime Minister must examine whether it meets the following standards"]
def «第四条第二項の審査義務» (w : «銀行業の免許の事実») («申請者» : Ref «民法».«人»)
    («申請» : Ref «銀行業の免許の申請») : Option (Duty «民法».«人» «国家行政組織法».«行政機関») :=
  if «銀行業の免許の申請があつた» w «申請者» «申請» then
    some { obligor := .organ («権限を行う行政機関» w.«to権限の委任の事実» «第四条第一項の免許の権限» «申請者»)
           owedTo := .person «申請者», deadline := .continuing }
  else none

/-- 第二項: 審査義務が果たされた。 -/
@[provision "4/2"]
def «第四条第二項の審査義務を満たす» (w : «銀行業の免許の事実») («申請者» : Ref «民法».«人»)
    («申請» : Ref «銀行業の免許の申請») : Prop :=
  ∀ _d ∈ («第四条第二項の審査義務» w «申請者» «申請»).toList,
    w.«第四条第二項の基準に適合するかどうかを審査した» «申請» = true

instance (w : «銀行業の免許の事実») (p : Ref «民法».«人») (a : Ref «銀行業の免許の申請») :
    Decidable («第四条第二項の審査義務を満たす» w p a) := by
  unfold «第四条第二項の審査義務を満たす»; infer_instance

/-! ## 第三項 外国銀行等 -/

/-- 第三項: 外国の法令に準拠して外国において銀行業を営む者である。 -/
@[provision "4/3", term "外国の法令に準拠して外国において銀行業を営む者"
    en "a person conducting banking business in a foreign country under foreign laws and regulations"]
def «外国において銀行業を営む者» (w : «銀行法施行令».«特殊関係者の判定の事実») (f : Ref «民法».«人») : Prop :=
  «銀行業» w.«to銀行の事実» f ∧ w.«外国の法令に準拠して外国において営業を営む» f = true

instance (w : «銀行法施行令».«特殊関係者の判定の事実») (f : Ref «民法».«人») :
    Decidable («外国において銀行業を営む者» w f) := by
  unfold «外国において銀行業を営む者»; infer_instance

/-- 第三項: 「外国銀行等」とは、外国の法令に準拠して外国において銀行業を営む者 f（その者と政令で定める
特殊の関係のある者を含むものとし、銀行等を除く。）をいう。y は f に係る外国銀行等に属する。 -/
@[provision "4/3",
  term "外国の法令に準拠して外国において銀行業を営む者（その者と政令で定める特殊の関係のある者を含むものとし、銀行等を除く。以下この項において「外国銀行等」という"
  en "a person conducting banking business in a foreign country under foreign laws (including persons with a special relationship specified by Cabinet Order, excluding banks, etc.; \"foreign banks, etc.\")"]
def «外国銀行等に属する» (w : «銀行業の免許の事実») («申請者» f y : Ref «民法».«人») : Prop :=
  «外国において銀行業を営む者» w.«to特殊関係者の判定の事実» f ∧ ¬ «銀行等» w.«to銀行等の事実» f ∧
  ¬ «銀行等» w.«to銀行等の事実» y ∧
  (y = f ∨ «銀行法施行令».«外国銀行と特殊の関係のある者» w.«to特殊関係者の判定の事実» «申請者» f y)

instance (w : «銀行業の免許の事実») (a f y : Ref «民法».«人») : Decidable («外国銀行等に属する» w a f y) := by
  unfold «外国銀行等に属する»; infer_instance

/-- 第三項: 内閣府令で定める率（百分率、委任事項。誰についての事実でもないので規定の引数とする。）。 -/
@[provision "4/3", term "内閣府令で定める率" en "rate specified by Cabinet Office Ordinance" status "delegated"]
def «申請者の総株主の議決権に乗じる率» («内閣府令で定める率» : Nat) : Nat := «内閣府令で定める率»

/-- 第三項: 外国銀行等をその株主の全部又は一部とする者が銀行業の免許を申請した場合において、f に係る外国
銀行等が当該免許を申請した者の総株主の議決権に内閣府令で定める率を乗じて得た数を超える議決権を適法に
保有しているとき。 -/
@[provision "4/3",
  term "当該外国銀行等が当該免許を申請した者の総株主の議決権に内閣府令で定める率を乗じて得た数を超える議決権を適法に保有している"
  en "the foreign bank, etc. lawfully holds voting rights exceeding the number obtained by multiplying all shareholders' voting rights of the applicant by the rate specified by Cabinet Office Ordinance"]
def «外国銀行等が率を超える議決権を適法に保有している» («内閣府令で定める率» : Nat) (w : «銀行業の免許の事実»)
    («申請者» «外国において銀行業を営む者» : Ref «民法».«人») : Prop :=
  «銀行法».«外国において銀行業を営む者» w.«to特殊関係者の判定の事実» «外国において銀行業を営む者» ∧
  ¬ «銀行等» w.«to銀行等の事実» «外国において銀行業を営む者» ∧
  -- 外国銀行等が保有する申請者の議決権の数（この状況の人のうち外国銀行等に属する者が保有する議決権を、
  -- 第二条第十一項により合計する。）
  «保有する議決権の数の合計» w.«to子会社の事実»
      (w.«この状況の人».filter (fun y => decide («外国銀行等に属する» w «申請者» «外国において銀行業を営む者» y)))
      «申請者» * 100 >
    «総株主等の議決権» w.«to人及び法人の事実» «申請者» * «申請者の総株主の議決権に乗じる率» «内閣府令で定める率» ∧
  w.«外国銀行等が議決権を適法に保有している» «外国において銀行業を営む者» «申請者» = true

instance (r : Nat) (w : «銀行業の免許の事実») (a f : Ref «民法».«人») :
    Decidable («外国銀行等が率を超える議決権を適法に保有している» r w a f) := by
  unfold «外国銀行等が率を超える議決権を適法に保有している»; infer_instance

/-- 第三項ただし書: 当該審査が国際約束の誠実な履行を妨げることとなる場合その他の政令で定める場合
（銀行法施行令第二条。その申請についての、f に係る外国銀行等の審査について判断する。）。 -/
@[provision "4/3", term "当該審査が国際約束の誠実な履行を妨げることとなる場合その他の政令で定める場合"
    en "cases specified by Cabinet Order, such as where the examination would hinder the faithful performance of international commitments"]
def «第四条第三項ただし書の場合» (w : «銀行業の免許の事実») («申請» : Ref «銀行業の免許の申請»)
    («外国において銀行業を営む者» : Ref «民法».«人») : Prop :=
  «銀行法施行令».«法第四条第三項の審査を要しない場合» w.«to第二条の審査の事実»
    (w.«第三項の審査» «申請» «外国において銀行業を営む者»)

instance (w : «銀行業の免許の事実») (a : Ref «銀行業の免許の申請») (f : Ref «民法».«人») :
    Decidable («第四条第三項ただし書の場合» w a f) := by
  unfold «第四条第三項ただし書の場合»; infer_instance

/-- 第三項: 内閣総理大臣は、前項各号に掲げる基準のほか、当該外国銀行等の主たる営業所が所在する国に
おいて、銀行に対し、この法律による取扱いと実質的に同等な取扱いが行われると認められるかどうかの審査を
しなければならない。ただし、政令で定める場合は、この限りでない（外国において銀行業を営む者ごとに、第一項の
免許の権限を行う行政機関が申請者に対して負う。期限の定めはない。）。 -/
@[provision "4/3",
  term "外国の法令に準拠して外国において銀行業を営む者（その者と政令で定める特殊の関係のある者を含むものとし、銀行等を除く。以下この項において「外国銀行等」という。）をその株主の全部又は一部とする者が銀行業の免許を申請した場合において、当該外国銀行等が当該免許を申請した者の総株主の議決権に内閣府令で定める率を乗じて得た数を超える議決権を適法に保有しているときは、内閣総理大臣は、前項各号に掲げる基準のほか、当該外国銀行等の主たる営業所が所在する国において、銀行に対し、この法律による取扱いと実質的に同等な取扱いが行われると認められるかどうかの審査をしなければならない。ただし、当該審査が国際約束の誠実な履行を妨げることとなる場合その他の政令で定める場合は、この限りでない"
  en "where a person whose shareholders include a foreign bank, etc. applies for a banking licence and the foreign bank, etc. lawfully holds voting rights above the prescribed rate, the Prime Minister must, in addition to the standards of the preceding paragraph, examine reciprocity in the country of its principal office, except in cases specified by Cabinet Order"]
def «第四条第三項の審査義務» («内閣府令で定める率» : Nat) (w : «銀行業の免許の事実») («申請者» : Ref «民法».«人»)
    («申請» : Ref «銀行業の免許の申請») («外国において銀行業を営む者» : Ref «民法».«人») :
    Option (Duty «民法».«人» «国家行政組織法».«行政機関») :=
  if «銀行業の免許の申請があつた» w «申請者» «申請» ∧
      «外国銀行等が率を超える議決権を適法に保有している» «内閣府令で定める率» w «申請者» «外国において銀行業を営む者» ∧
      ¬ «第四条第三項ただし書の場合» w «申請» «外国において銀行業を営む者» then
    some { obligor := .organ («権限を行う行政機関» w.«to権限の委任の事実» «第四条第一項の免許の権限» «申請者»)
           owedTo := .person «申請者», deadline := .continuing }
  else none

/-- 第三項: 審査義務が果たされた（前項各号の基準の審査に加えて行う。）。 -/
@[provision "4/3"]
def «第四条第三項の審査義務を満たす» («内閣府令で定める率» : Nat) (w : «銀行業の免許の事実»)
    («申請者» : Ref «民法».«人») («申請» : Ref «銀行業の免許の申請»)
    («外国において銀行業を営む者» : Ref «民法».«人») : Prop :=
  ∀ _d ∈ («第四条第三項の審査義務» «内閣府令で定める率» w «申請者» «申請» «外国において銀行業を営む者»).toList,
    w.«同等な取扱いが行われると認められるかどうかの審査をした»
        (w.«第三項の審査» «申請» «外国において銀行業を営む者») = true ∧
      «第四条第二項の審査義務を満たす» w «申請者» «申請»

instance (r : Nat) (w : «銀行業の免許の事実») (a : Ref «民法».«人») (k : Ref «銀行業の免許の申請»)
    (f : Ref «民法».«人») : Decidable («第四条第三項の審査義務を満たす» r w a k f) := by
  unfold «第四条第三項の審査義務を満たす»; infer_instance

/-! ## 第四項 条件 -/

/-- 第四項: 第一項の免許に条件を付し、及びこれを変更する権限。 -/
@[provision "4/4", term "免許に条件を付し"
    en "authority to attach and change conditions of the banking licence"]
def «第四条第四項の条件の権限» : Ref «権限» := named% "銀行法第四条第四項の条件"

/-- 第四項: 前二項の規定による審査の基準に照らし公益上必要があると認める（不確定概念）。 -/
@[provision "4/4", term "前二項の規定による審査の基準に照らし公益上必要があると認める" actor "内閣総理大臣"
    en "when deemed necessary in the public interest" status "open"]
def «審査の基準に照らし公益上必要があると認める» (w : «銀行業の免許の事実») («申請» : Ref «銀行業の免許の申請») :
    Prop :=
  w.«審査の基準に照らし公益上必要があると認める» «申請» = true

instance (w : «銀行業の免許の事実») (a : Ref «銀行業の免許の申請») :
    Decidable («審査の基準に照らし公益上必要があると認める» w a) := by
  unfold «審査の基準に照らし公益上必要があると認める»; infer_instance

/-- 第四項: その必要の限度において（不確定概念）。 -/
@[provision "4/4", term "その必要の限度" en "to the extent necessary" status "open"]
def «公益上の必要の限度» (w : «銀行業の免許の事実») («申請» : Ref «銀行業の免許の申請») : Prop :=
  w.«条件が公益上の必要の限度におけるものである» «申請» = true

instance (w : «銀行業の免許の事実») (a : Ref «銀行業の免許の申請») : Decidable («公益上の必要の限度» w a) := by
  unfold «公益上の必要の限度»; infer_instance

/-- 第四項: 内閣総理大臣は、前二項の規定による審査の基準に照らし公益上必要があると認めるときは、その
必要の限度において、第一項の免許に条件を付し、及びこれを変更することができる。 -/
@[provision "4/4",
  term "内閣総理大臣は、前二項の規定による審査の基準に照らし公益上必要があると認めるときは、その必要の限度において、第一項の免許に条件を付し、及びこれを変更することができる"
  en "may attach conditions to the licence under paragraph 1 and change them"]
def «免許に条件を付し又は変更することができる» (w : «銀行業の免許の事実») («申請» : Ref «銀行業の免許の申請») :
    Prop :=
  «審査の基準に照らし公益上必要があると認める» w «申請» ∧ «公益上の必要の限度» w «申請»

instance (w : «銀行業の免許の事実») (a : Ref «銀行業の免許の申請») :
    Decidable («免許に条件を付し又は変更することができる» w a) := by
  unfold «免許に条件を付し又は変更することができる»; infer_instance

end «銀行法»
