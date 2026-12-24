import Horei
import Law.L129AC0000000089.Persons
import Law.L323AC0000000120.Organs
import Law.L336AC0000000159.Art17
import Law.L336AC0000000159.Art15

/-!
# 割賦販売法 第十六条（営業保証金の供託等） — 営業保証金の供託、供託の届出、届出前の営業開始の禁止

関係による符号化（`Horei.Relation`）:

* 一の供託は実体（`«営業保証金の供託»`）であり、その者がした供託（`«第十六条_した供託»`）、供託の日、供託物
  （第十七条の実体 `«第十七条».«供託物»` の一覧）、主たる営業所のもよりの供託所に供託したかは供託の事実である。
  第一項の供託所の要件（`«第一項_もよりの供託所への供託»`）は、第十八条の三第五項・第二十条の三第六項が準用する。
* 状況 `«第十六条の事実»` は第十一条の `«前払式割賦販売の事実»`（許可を受けているか）、第十七条の
  `«第十七条の事実»`（営業所・代理店と供託物）、第四十八条の `«第四十八条の権限の事実»`（届出を受ける行政機関）を
  拡張する。届出の日、供託書の写しを添附したか、前払式割賦販売の営業を開始した日はその者の事実である。
  参照符号化は業者を `«前払式割賦販売業者»` の記録とし、営業所及び代理店の数を記録で問うていたが、業者は
  `Ref «民法».«人»`、営業保証金の額は第十七条が挙げられた営業所・代理店から数える。
* 営業保証金の額は第十七条第一項（`«第十七条».«営業保証金の額»`、その状況の営業所・代理店による。）、供託物に
  より充てた額は同条第二項による。「営業保証金を供託した」は、判断の日までに主たる営業所のもよりの供託所に
  した供託により充てた額の合計が営業保証金の額以上であること。第一項・第二項の義務には期限の定めがない
  （`Deadline.continuing`。第三項により届出の前は営業を開始することができない。）。第一項の供託は特定の者に
  対して負うものでない（`.none`）。
* 第二項の届出は経済産業大臣に対するものであり、届出を受ける権限（`«第十六条第二項の届出の受理の権限»`、
  `named% "割賦販売法第十六条第二項の届出の受理"`）を第四十八条により行使する行政機関（`«第四十八条_行使者»`）に
  対して負う。
* 第三項の「前項の規定による届出をした後」は、営業を開始した日以前に、営業保証金を供託した後、供託書の写しを
  添附してした届出があることと読む。
* 第十八条第二項（営業所等の新設に伴う供託への準用）は第十八条の符号化に委ねる（本作業の割当て外）。
-/

open Horei

namespace «割賦販売法»

instrument "336AC0000000159" "336AC0000000159_20250601_504AC0000000068" "法律" "割賦販売法"

namespace «第十六条»

/-! ## 事実 -/

/-- 一の営業保証金の供託。 -/
@[provision "16/1", term "供託" context "に供託しなければならない" en "deposit", entity]
structure «営業保証金の供託» where
  deriving Repr, DecidableEq

/-- 第十六条の判断に必要な、許可割賦販売業者とその営業保証金の供託・届出・営業の開始に関する事実（人ごと、
供託ごと）。 -/
@[provision "16", situation]
structure «第十六条の事実» extends «前払式割賦販売の事実», «第十七条».«第十七条の事実»,
    «第四十八条の権限の事実» where
  /-- 第一項: その者がした営業保証金の供託（すべて）。 -/
  «第十六条_した供託» : Ref «民法».«人» → List (Ref «営業保証金の供託»)
  /-- 第一項: 供託の日。 -/
  «第十六条_供託の日» : Ref «営業保証金の供託» → Date
  /-- 第一項・第二項: その供託の供託物。 -/
  «第十六条_供託物» : Ref «営業保証金の供託» → List (Ref «第十七条».«供託物»)
  /-- 第一項: 主たる営業所のもよりの供託所に供託したか。 -/
  «第十六条_主たる営業所のもよりの供託所に供託した» : Ref «営業保証金の供託» → Bool
  /-- 第二項: 営業保証金を供託した旨を経済産業大臣に届け出た日（届け出ていなければ none）。 -/
  «第十六条_営業保証金の供託の届出の日» : Ref «民法».«人» → Option Date
  /-- 第二項: 届出に供託物受入れの記載のある供託書の写しを添附したか。 -/
  «第十六条_供託書の写しを添附した» : Ref «民法».«人» → Bool
  /-- 第三項: 前払式割賦販売の営業を開始した日（開始していなければ none）。 -/
  «第十六条_営業を開始した日» : Ref «民法».«人» → Option Date
attribute [provision "16/1", term "許可割賦販売業者は、営業保証金を主たる営業所のもよりの供託所に供託" en "deposits made by the permitted operator (of the business security deposit)"] «割賦販売法».«第十六条».«第十六条の事実».«第十六条_した供託»
attribute [provision "16/1", term "供託" context "に供託しなければならない" en "date of depositing"] «割賦販売法».«第十六条».«第十六条の事実».«第十六条_供託の日»
attribute [provision "16/1", term "主たる営業所のもよりの供託所に供託" en "deposited at the deposit office nearest to the principal business office"] «割賦販売法».«第十六条».«第十六条の事実».«第十六条_主たる営業所のもよりの供託所に供託した»
attribute [provision "16/2", term "供託物" en "deposited property"] «割賦販売法».«第十六条».«第十六条の事実».«第十六条_供託物»
attribute [provision "16/2", term "その旨を経済産業大臣に届け出" en "date of notifying the Minister of Economy, Trade and Industry thereof"] «割賦販売法».«第十六条».«第十六条の事実».«第十六条_営業保証金の供託の届出の日»
attribute [provision "16/2", term "供託物受入れの記載のある供託書の写しを添附し" en "has attached a copy of the deposit certificate stating the receipt of the deposited property"] «割賦販売法».«第十六条».«第十六条の事実».«第十六条_供託書の写しを添附した»
attribute [provision "16/3", term "前払式割賦販売の営業を開始し" en "date of commencing the prepaid installment sale business"] «割賦販売法».«第十六条».«第十六条の事実».«第十六条_営業を開始した日»

/-- 第二項: 営業保証金の供託の届出を受ける経済産業大臣の権限（届出が経済産業大臣に対してされることを定める
「経済産業大臣に届け出」の文言が与える。）。 -/
@[provision "16/2", term "経済産業大臣に届け出" actor "経済産業大臣"
    en "notify the Minister of Economy, Trade and Industry (the Minister's authority to receive the notification of the deposit)"]
def «第十六条第二項の届出の受理の権限» : Ref «第四十八条の権限» := named% "割賦販売法第十六条第二項の届出の受理"

/-! ## 第一項 -/

/-- 第一項: 主たる営業所のもよりの供託所に供託した。 -/
@[provision "16/1", term "主たる営業所のもよりの供託所に供託" en "deposit at the deposit office nearest to the principal business office"]
def «第一項_もよりの供託所への供託» (w : «第十六条の事実») («供託» : Ref «営業保証金の供託») : Prop :=
  w.«第十六条_主たる営業所のもよりの供託所に供託した» «供託» = true

instance (w : «第十六条の事実») (k : Ref «営業保証金の供託») :
    Decidable («第一項_もよりの供託所への供託» w k) := by
  unfold «第一項_もよりの供託所への供託»; infer_instance

/-- 第二項: 許可割賦販売業者が、「日」までに、営業保証金（第十七条第一項の額）を供託した（主たる営業所のもよりの
供託所にした供託により充てた額（第十七条第二項）の合計が営業保証金の額以上である。）。 -/
@[provision "16/2", term "営業保証金を供託した" en "has deposited the business security deposit"]
def «営業保証金を供託した» («日» : Date) (w : «第十六条の事実») («許可割賦販売業者» : Ref «民法».«人») :
    Prop :=
  «割賦販売法».«許可割賦販売業者» w.«to前払式割賦販売の事実» «許可割賦販売業者» ∧
  «第十七条».«営業保証金の額» w.«to第十七条の事実» «許可割賦販売業者» ≤
    (((w.«第十六条_した供託» «許可割賦販売業者»).filter
        (fun k => decide (w.«第十六条_供託の日» k ≤ «日» ∧ «第一項_もよりの供託所への供託» w k))).map
      (fun k => «第十七条».«供託物により充てた額» w.«to第十七条の事実» (w.«第十六条_供託物» k))).sum

instance («日» : Date) (w : «第十六条の事実») (p : Ref «民法».«人») :
    Decidable («営業保証金を供託した» «日» w p) := by
  unfold «営業保証金を供託した»; infer_instance

/-- 第一項: 許可割賦販売業者は、営業保証金を主たる営業所のもよりの供託所に供託しなければならない（期限の定めは
ない。特定の者に対して負うものではない。）。 -/
@[provision "16/1", term "許可割賦販売業者は、営業保証金を主たる営業所のもよりの供託所に供託しなければならない" en "a permitted installment sale business operator shall deposit the business security deposit at the deposit office nearest to its principal business office"]
def «第一項の義務» (w : «第十六条の事実») («許可割賦販売業者» : Ref «民法».«人») :
    Option (Duty «民法».«人» «国家行政組織法».«行政機関») :=
  if «割賦販売法».«許可割賦販売業者» w.«to前払式割賦販売の事実» «許可割賦販売業者» then
    some { obligor := .person «許可割賦販売業者», owedTo := .none, deadline := .continuing }
  else none

/-- 第一項の義務が生じたときは、「日」までに営業保証金を供託した。 -/
@[provision "16/1"]
def «第一項の義務を満たす» («日» : Date) (w : «第十六条の事実») («許可割賦販売業者» : Ref «民法».«人») :
    Prop :=
  ∀ _d ∈ («第一項の義務» w «許可割賦販売業者»).toList, «営業保証金を供託した» «日» w «許可割賦販売業者»

instance («日» : Date) (w : «第十六条の事実») (p : Ref «民法».«人») :
    Decidable («第一項の義務を満たす» «日» w p) := by
  unfold «第一項の義務を満たす»; infer_instance

/-! ## 第二項 -/

/-- 第二項: 許可割賦販売業者は、営業保証金を供託したときは、供託物受入れの記載のある供託書の写しを添附して、
その旨を経済産業大臣に届け出なければならない（期限の定めはない。届出を受ける権限を第四十八条により行使する
行政機関に対して負う。）。 -/
@[provision "16/2", term "許可割賦販売業者は、営業保証金を供託したときは、供託物受入れの記載のある供託書の写しを添附して、その旨を経済産業大臣に届け出なければならない" en "a permitted installment sale business operator that has deposited the business security deposit shall notify the Minister of Economy, Trade and Industry, attaching a copy of the deposit certificate"]
def «第二項の義務» («日» : Date) (w : «第十六条の事実») («許可割賦販売業者» : Ref «民法».«人») :
    Option (Duty «民法».«人» «国家行政組織法».«行政機関») :=
  if «割賦販売法».«許可割賦販売業者» w.«to前払式割賦販売の事実» «許可割賦販売業者» ∧
      «営業保証金を供託した» «日» w «許可割賦販売業者» then
    some { obligor := .person «許可割賦販売業者»,
           owedTo := .organ («第四十八条_行使者» w.«to第四十八条の権限の事実»
             «第十六条第二項の届出の受理の権限» «許可割賦販売業者»),
           deadline := .continuing }
  else none

/-- 第三項: 「日」までに、前項の規定による届出（営業保証金を供託した後、供託書の写しを添附してした届出）をした。 -/
@[provision "16/3", term "前項の規定による届出をした" en "has made the notification under the preceding paragraph"]
def «第二項の届出をした» («日» : Date) (w : «第十六条の事実») («許可割賦販売業者» : Ref «民法».«人») :
    Prop :=
  ∃ f ∈ (w.«第十六条_営業保証金の供託の届出の日» «許可割賦販売業者»).toList,
    f ≤ «日» ∧ «営業保証金を供託した» f w «許可割賦販売業者» ∧
    w.«第十六条_供託書の写しを添附した» «許可割賦販売業者» = true

instance («日» : Date) (w : «第十六条の事実») (p : Ref «民法».«人») :
    Decidable («第二項の届出をした» «日» w p) := by
  unfold «第二項の届出をした»; infer_instance

/-- 第二項の義務が生じたときは、「日」までに届出をした。 -/
@[provision "16/2", term "供託物受入れの記載のある供託書の写しを添附して、その旨を経済産業大臣に届け出" en "notified the Minister, attaching a copy of the deposit certificate"]
def «第二項の義務を履行した» («日» : Date) (w : «第十六条の事実») («許可割賦販売業者» : Ref «民法».«人») :
    Prop :=
  ∀ _d ∈ («第二項の義務» «日» w «許可割賦販売業者»).toList, «第二項の届出をした» «日» w «許可割賦販売業者»

instance («日» : Date) (w : «第十六条の事実») (p : Ref «民法».«人») :
    Decidable («第二項の義務を履行した» «日» w p) := by
  unfold «第二項の義務を履行した»; infer_instance

/-! ## 第三項 -/

/-- 第三項: 許可割賦販売業者は、前項の規定による届出をした後でなければ、前払式割賦販売の営業を開始しては
ならない。営業を開始した日に、その届出をした後でなかつた（第二十三条第二項第一号）。 -/
@[provision "16/3", term "許可割賦販売業者は、前項の規定による届出をした後でなければ、前払式割賦販売の営業を開始してはならない" en "a permitted installment sale business operator shall not commence prepaid installment sale business until after making the notification under the preceding paragraph"]
def «第三項の禁止に違反する» (w : «第十六条の事実») («許可割賦販売業者» : Ref «民法».«人») :
    Prop :=
  «割賦販売法».«許可割賦販売業者» w.«to前払式割賦販売の事実» «許可割賦販売業者» ∧
  ∃ s ∈ (w.«第十六条_営業を開始した日» «許可割賦販売業者»).toList,
    ¬ «第二項の届出をした» s w «許可割賦販売業者»

instance (w : «第十六条の事実») (p : Ref «民法».«人») :
    Decidable («第三項の禁止に違反する» w p) := by
  unfold «第三項の禁止に違反する»; infer_instance

end «第十六条»

end «割賦販売法»
