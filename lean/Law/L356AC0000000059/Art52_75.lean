import Horei
import Law.L129AC0000000089.Art141
import Law.L356AC0000000059.Art2

/-! # 銀行法 第五十二条の七十五（訴訟手続の中止）

第一項（銀行業務等関連紛争について訴訟が係属する場合に、紛争解決手続の実施（第一号）又は紛争解決手続による
解決の合意（第二号）があり、当事者の共同の申立てがあるときの、受訴裁判所による四月以内の期間を定めた訴訟
手続の中止の決定）、第二項（決定の取消し）、第三項（不服申立ての禁止）を符号化する。

読み方（関係による符号化。`Horei.Relation`）:

* 一の訴訟は実体（`«第五十二条の七十五の訴訟»`）であり、訴訟の目的である紛争（第二条の実体 `«苦情又は紛争»`）、
  当事者間に係属しているか、当事者の共同の申立てがあるか、受訴裁判所がした中止の決定はその訴訟の事実である。
  中止の決定も実体（`«第五十二条の七十五の訴訟手続を中止する旨の決定»`）であり、決定の日と定めた期間はその決定の
  事実である（旧符号化は訴訟の記録に関係者の一覧、紛争の記録、手続の記録及び決定の記録を持たせていた。）。
  受訴裁判所の行為・判断である事実は `actor "受訴裁判所"` とする。
* 銀行業務等関連紛争・紛争解決手続は第二条第二十九項の定義（`«銀行業務等関連紛争»`・`«紛争解決手続»`）を
  用いる。紛争解決手続が「当該紛争について当事者間において実施されている」ことは、その紛争の当事者間において
  実施されている手続（紛争の事実）のうちに、対象がその紛争である紛争解決手続があることで判断する。第二号の
  合意もその紛争の事実とする（同じ紛争について訴訟が複数あつても、一度問う。）。
* 受訴裁判所の決定は「することができる」（裁量）であり、義務ではない。決定をすることができる要件と、
  された決定が定めた期間が四月以内であることを判断する。期間は決定で定めた初日から数える
  （民法 第百四十条ただし書・第百四十一条の `«民法».«期間の末日»`、初日算入）。
-/

open Horei

namespace «銀行法»

instrument "356AC0000000059" "356AC0000000059_20260812_508AC0000000064" "法律" "銀行法"

/-! ## 事実 -/

/-- 第一項: 銀行業務等関連紛争について当事者間に係属する一の訴訟。 -/
@[provision "52_75/1", term "訴訟" en "litigation" context "当事者間に訴訟が係属する", entity]
structure «第五十二条の七十五の訴訟» where
  deriving Repr, DecidableEq

/-- 第一項: 受訴裁判所がした一の訴訟手続を中止する旨の決定。 -/
@[provision "52_75/1", term "訴訟手続を中止する旨の決定" actor "受訴裁判所" en "order suspending the court proceedings", entity]
structure «第五十二条の七十五の訴訟手続を中止する旨の決定» where
  deriving Repr, DecidableEq

/-- 第三項: 不服を申し立てることができない受訴裁判所の決定の種類。 -/
@[provision "52_75/3", term "第一項の申立てを却下する決定及び前項の規定により第一項の決定を取り消す決定" en "an order dismissing the petition under paragraph 1 and an order revoking the order under paragraph 1 pursuant to the preceding paragraph"]
inductive «第五十二条の七十五の受訴裁判所の決定の種類» where
  /-- 第一項の申立てを却下する決定。 -/
  | «第一項の申立てを却下する決定»
  /-- 第二項の規定により第一項の決定を取り消す決定。 -/
  | «第一項の決定を取り消す決定»
  deriving Repr, DecidableEq
attribute [provision "52_75/3", term "第一項の申立てを却下する決定" en "order dismissing the petition under paragraph 1"] «銀行法».«第五十二条の七十五の受訴裁判所の決定の種類».«第一項の申立てを却下する決定»
attribute [provision "52_75/3", term "前項の規定により第一項の決定を取り消す決定" en "order revoking the order under paragraph 1 pursuant to the preceding paragraph"] «銀行法».«第五十二条の七十五の受訴裁判所の決定の種類».«第一項の決定を取り消す決定»

/-- 第一項: 銀行業務等関連紛争に係る訴訟とその中止に関する事実。紛争と手続が銀行業務等関連紛争・紛争解決手続
であるかは第二条の事実で判断する。 -/
@[provision "52_75/1", situation]
structure «第五十二条の七十五の訴訟手続の中止の事実» extends «紛争解決等業務の事実» where
  /-- 訴訟の目的である紛争。 -/
  «訴訟の目的である紛争» : Ref «第五十二条の七十五の訴訟» → Ref «苦情又は紛争»
  /-- 当該紛争の当事者間に係属している訴訟であるか。 -/
  «当該紛争の当事者間に訴訟が係属する» : Ref «第五十二条の七十五の訴訟» → Bool
  /-- 第一号: 当該紛争について、当該紛争の当事者間において実施されている手続（すべてを挙げる。）。 -/
  «当該紛争の当事者間において実施されている手続» : Ref «苦情又は紛争» → List (Ref «苦情処理等の手続»)
  /-- 第二号: 当該紛争の当事者間に紛争解決手続によつて当該紛争の解決を図る旨の合意があるか。 -/
  «当事者間に紛争解決手続によつて解決を図る旨の合意がある» : Ref «苦情又は紛争» → Bool
  /-- 第一項: その訴訟の手続の中止について、当該紛争の当事者の共同の申立てがあるか。 -/
  «訴訟手続の中止についての当事者の共同の申立てがある» : Ref «第五十二条の七十五の訴訟» → Bool
  /-- 第一項: その訴訟について受訴裁判所がした訴訟手続を中止する旨の決定（すべてを挙げる。）。 -/
  «受訴裁判所がした訴訟手続を中止する旨の決定» : Ref «第五十二条の七十五の訴訟» →
    List (Ref «第五十二条の七十五の訴訟手続を中止する旨の決定»)
  /-- 決定をした日。 -/
  «訴訟手続を中止する旨の決定をした日» : Ref «第五十二条の七十五の訴訟手続を中止する旨の決定» → Date
  /-- 決定で定めた中止の期間（初日と末日）。 -/
  «決定で定めた訴訟手続の中止の期間» : Ref «第五十二条の七十五の訴訟手続を中止する旨の決定» → Date × Date
attribute [provision "52_75/1", term "銀行業務等関連紛争について当該銀行業務等関連紛争の当事者間に訴訟が係属する" en "litigation concerning a banking-related dispute is pending between the parties to that dispute"] «銀行法».«第五十二条の七十五の訴訟手続の中止の事実».«訴訟の目的である紛争»
attribute [provision "52_75/1", term "当該銀行業務等関連紛争の当事者間に訴訟が係属する" en "litigation is pending between the parties to the dispute"] «銀行法».«第五十二条の七十五の訴訟手続の中止の事実».«当該紛争の当事者間に訴訟が係属する»
attribute [provision "52_75/1/1", term "当該銀行業務等関連紛争の当事者間において紛争解決手続が実施されている" en "a dispute resolution procedure is being conducted between the parties to the dispute"] «銀行法».«第五十二条の七十五の訴訟手続の中止の事実».«当該紛争の当事者間において実施されている手続»
attribute [provision "52_75/1/2", term "当該銀行業務等関連紛争の当事者間に紛争解決手続によつて当該銀行業務等関連紛争の解決を図る旨の合意がある" en "the parties to the dispute have agreed to resolve it through a dispute resolution procedure"] «銀行法».«第五十二条の七十五の訴訟手続の中止の事実».«当事者間に紛争解決手続によつて解決を図る旨の合意がある»
attribute [provision "52_75/1", term "当該銀行業務等関連紛争の当事者の共同の申立てがある" en "there is a joint petition by the parties to the dispute"] «銀行法».«第五十二条の七十五の訴訟手続の中止の事実».«訴訟手続の中止についての当事者の共同の申立てがある»
attribute [provision "52_75/1", term "訴訟手続を中止する旨の決定" actor "受訴裁判所" en "orders suspending the court proceedings"] «銀行法».«第五十二条の七十五の訴訟手続の中止の事実».«受訴裁判所がした訴訟手続を中止する旨の決定»
attribute [provision "52_75/1", term "訴訟手続を中止する旨の決定をする" actor "受訴裁判所" en "date of making the order suspending the court proceedings"] «銀行法».«第五十二条の七十五の訴訟手続の中止の事実».«訴訟手続を中止する旨の決定をした日»
attribute [provision "52_75/1", term "期間を定め" en "the period set (first and last day)"] «銀行法».«第五十二条の七十五の訴訟手続の中止の事実».«決定で定めた訴訟手続の中止の期間»

/-! ## 第一項 訴訟手続の中止 -/

/-- 第一項: 銀行業務等関連紛争について当該銀行業務等関連紛争の当事者間に訴訟が係属する場合。 -/
@[provision "52_75/1", term "銀行業務等関連紛争について当該銀行業務等関連紛争の当事者間に訴訟が係属する" en "litigation concerning a banking-related dispute is pending between the parties to that dispute"]
def «銀行業務等関連紛争について当事者間に訴訟が係属する» (w : «第五十二条の七十五の訴訟手続の中止の事実»)
    («訴訟» : Ref «第五十二条の七十五の訴訟») : Prop :=
  «銀行業務等関連紛争» w.«to紛争解決等業務の事実» (w.«訴訟の目的である紛争» «訴訟») ∧
  w.«当該紛争の当事者間に訴訟が係属する» «訴訟» = true

instance (w : «第五十二条の七十五の訴訟手続の中止の事実») (s : Ref «第五十二条の七十五の訴訟») :
    Decidable («銀行業務等関連紛争について当事者間に訴訟が係属する» w s) := by
  unfold «銀行業務等関連紛争について当事者間に訴訟が係属する»; infer_instance

/-- 第一項第一号: 当該銀行業務等関連紛争について、当該銀行業務等関連紛争の当事者間において紛争解決手続が
実施されていること。 -/
@[provision "52_75/1/1", term "当該銀行業務等関連紛争について、当該銀行業務等関連紛争の当事者間において紛争解決手続が実施されていること" en "a dispute resolution procedure is being conducted between the parties to the dispute concerning that dispute"]
def «第五十二条の七十五第一項第一号の事由» (w : «第五十二条の七十五の訴訟手続の中止の事実»)
    («訴訟» : Ref «第五十二条の七十五の訴訟») : Prop :=
  ∃ t ∈ w.«当該紛争の当事者間において実施されている手続» (w.«訴訟の目的である紛争» «訴訟»),
    w.«手続の対象» t = w.«訴訟の目的である紛争» «訴訟» ∧ «紛争解決手続» w.«to紛争解決等業務の事実» t

instance (w : «第五十二条の七十五の訴訟手続の中止の事実») (s : Ref «第五十二条の七十五の訴訟») :
    Decidable («第五十二条の七十五第一項第一号の事由» w s) := by
  unfold «第五十二条の七十五第一項第一号の事由»; infer_instance

/-- 第一項第二号: 前号の場合のほか、当該銀行業務等関連紛争の当事者間に紛争解決手続によつて当該銀行業務等
関連紛争の解決を図る旨の合意があること。 -/
@[provision "52_75/1/2", term "前号の場合のほか、当該銀行業務等関連紛争の当事者間に紛争解決手続によつて当該銀行業務等関連紛争の解決を図る旨の合意があること" en "beyond the case in the preceding item, the parties to the dispute have agreed to resolve it through a dispute resolution procedure"]
def «第五十二条の七十五第一項第二号の事由» (w : «第五十二条の七十五の訴訟手続の中止の事実»)
    («訴訟» : Ref «第五十二条の七十五の訴訟») : Prop :=
  ¬ «第五十二条の七十五第一項第一号の事由» w «訴訟» ∧
  w.«当事者間に紛争解決手続によつて解決を図る旨の合意がある» (w.«訴訟の目的である紛争» «訴訟») = true

instance (w : «第五十二条の七十五の訴訟手続の中止の事実») (s : Ref «第五十二条の七十五の訴訟») :
    Decidable («第五十二条の七十五第一項第二号の事由» w s) := by
  unfold «第五十二条の七十五第一項第二号の事由»; infer_instance

/-- 第一項: 当該銀行業務等関連紛争の当事者の共同の申立て（第一項の申立て）がある。 -/
@[provision "52_75/1", term "当該銀行業務等関連紛争の当事者の共同の申立てがある" en "there is a joint petition by the parties to the dispute"]
def «第五十二条の七十五第一項の申立て» (w : «第五十二条の七十五の訴訟手続の中止の事実»)
    («訴訟» : Ref «第五十二条の七十五の訴訟») : Prop :=
  w.«訴訟手続の中止についての当事者の共同の申立てがある» «訴訟» = true

instance (w : «第五十二条の七十五の訴訟手続の中止の事実») (s : Ref «第五十二条の七十五の訴訟») :
    Decidable («第五十二条の七十五第一項の申立て» w s) := by
  unfold «第五十二条の七十五第一項の申立て»; infer_instance

/-- 第一項: 銀行業務等関連紛争について当事者間に訴訟が係属する場合において、次の各号のいずれかに掲げる
事由があり、かつ、当事者の共同の申立てがあるときは、受訴裁判所は、訴訟手続を中止する旨の決定をすることが
できる。 -/
@[provision "52_75/1", term "銀行業務等関連紛争について当該銀行業務等関連紛争の当事者間に訴訟が係属する場合において、次の各号のいずれかに掲げる事由があり、かつ、当該銀行業務等関連紛争の当事者の共同の申立てがあるときは、受訴裁判所は、四月以内の期間を定めて訴訟手続を中止する旨の決定をすることができる" en "where litigation concerning a banking-related dispute is pending between its parties, if any ground in the following items exists and the parties jointly petition, the court in charge may order the suspension of the court proceedings, setting a period of up to four months"]
def «訴訟手続を中止する旨の決定をすることができる» (w : «第五十二条の七十五の訴訟手続の中止の事実»)
    («訴訟» : Ref «第五十二条の七十五の訴訟») : Prop :=
  «銀行業務等関連紛争について当事者間に訴訟が係属する» w «訴訟» ∧
  («第五十二条の七十五第一項第一号の事由» w «訴訟» ∨ «第五十二条の七十五第一項第二号の事由» w «訴訟») ∧
  «第五十二条の七十五第一項の申立て» w «訴訟»

instance (w : «第五十二条の七十五の訴訟手続の中止の事実») (s : Ref «第五十二条の七十五の訴訟») :
    Decidable («訴訟手続を中止する旨の決定をすることができる» w s) := by
  unfold «訴訟手続を中止する旨の決定をすることができる»; infer_instance

/-- 第一項: 四月以内の期間。 -/
@[provision "52_75/1", term "四月以内" en "up to four months"]
def «訴訟手続の中止の期間の上限» : Period := .months 4

/-- 第一項: 決定で定めた期間が四月以内である（初日から数えて四月の末日まで。決定の日以後に始まる。）。 -/
@[provision "52_75/1", term "四月以内の期間を定め" en "setting a period of up to four months"]
def «中止の期間が四月以内» (w : «第五十二条の七十五の訴訟手続の中止の事実»)
    («決定» : Ref «第五十二条の七十五の訴訟手続を中止する旨の決定») : Prop :=
  w.«訴訟手続を中止する旨の決定をした日» «決定» ≤ (w.«決定で定めた訴訟手続の中止の期間» «決定»).1 ∧
  (w.«決定で定めた訴訟手続の中止の期間» «決定»).1 ≤ (w.«決定で定めた訴訟手続の中止の期間» «決定»).2 ∧
  (w.«決定で定めた訴訟手続の中止の期間» «決定»).2 ≤
    «民法».«期間の末日»
      { «期間» := «訴訟手続の中止の期間の上限», «期間の初日» := (w.«決定で定めた訴訟手続の中止の期間» «決定»).1,
        «午前零時から始まる» := true }

instance (w : «第五十二条の七十五の訴訟手続の中止の事実») (c : Ref «第五十二条の七十五の訴訟手続を中止する旨の決定») :
    Decidable («中止の期間が四月以内» w c) := by
  unfold «中止の期間が四月以内»; infer_instance

/-! ## 第二項 決定の取消し -/

/-- 第二項: 受訴裁判所は、いつでも前項の決定を取り消すことができる（その訴訟について決定がされた後、日 d に
取り消す。）。 -/
@[provision "52_75/2", term "受訴裁判所は、いつでも前項の決定を取り消すことができる" en "the court in charge may revoke the order under the preceding paragraph at any time"]
def «第一項の決定を取り消すことができる» (w : «第五十二条の七十五の訴訟手続の中止の事実»)
    («訴訟» : Ref «第五十二条の七十五の訴訟») (d : Date) : Prop :=
  ∃ c ∈ w.«受訴裁判所がした訴訟手続を中止する旨の決定» «訴訟», w.«訴訟手続を中止する旨の決定をした日» c ≤ d

instance (w : «第五十二条の七十五の訴訟手続の中止の事実») (s : Ref «第五十二条の七十五の訴訟») (d : Date) :
    Decidable («第一項の決定を取り消すことができる» w s d) := by
  unfold «第一項の決定を取り消すことができる»; infer_instance

/-! ## 第三項 不服申立ての禁止 -/

/-- 第三項: 第一項の申立てを却下する決定及び前項の規定により第一項の決定を取り消す決定に対しては、不服を
申し立てることができない。その訴訟についての決定の種類 k の決定に対して不服を申し立てることができない。 -/
@[provision "52_75/3", term "第一項の申立てを却下する決定及び前項の規定により第一項の決定を取り消す決定に対しては、不服を申し立てることができない" en "no appeal may be entered against an order dismissing the petition under paragraph 1 or an order revoking the order under paragraph 1 pursuant to the preceding paragraph"]
def «第五十二条の七十五の決定に対し不服を申し立てることができない»
    (w : «第五十二条の七十五の訴訟手続の中止の事実») («訴訟» : Ref «第五十二条の七十五の訴訟»)
    (k : «第五十二条の七十五の受訴裁判所の決定の種類») : Prop :=
  (k = .«第一項の申立てを却下する決定» ∧ «第五十二条の七十五第一項の申立て» w «訴訟») ∨
  (k = .«第一項の決定を取り消す決定» ∧
    ∃ c ∈ w.«受訴裁判所がした訴訟手続を中止する旨の決定» «訴訟»,
      «第一項の決定を取り消すことができる» w «訴訟» (w.«訴訟手続を中止する旨の決定をした日» c))

instance (w : «第五十二条の七十五の訴訟手続の中止の事実») (s : Ref «第五十二条の七十五の訴訟»)
    (k : «第五十二条の七十五の受訴裁判所の決定の種類») :
    Decidable («第五十二条の七十五の決定に対し不服を申し立てることができない» w s k) := by
  unfold «第五十二条の七十五の決定に対し不服を申し立てることができない»; infer_instance

end «銀行法»
