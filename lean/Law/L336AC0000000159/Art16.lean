import Horei
import Law.L336AC0000000159.Art17
import Law.L336AC0000000159.Art15

/-!
# 割賦販売法 第十六条（営業保証金の供託等） — 営業保証金の供託、供託の届出、届出前の営業開始の禁止

* 一の供託は `«供託»`（供託の日、供託物（第十七条の `«第十七条».«供託物»`）、主たる営業所のもよりの供託所に
  供託したか）。第一項の供託所の要件（`«第一項_もよりの供託所への供託»`）は、第十八条の三第五項・第二十条の三
  第六項が準用する。
* 営業保証金の額は第十七条第一項（`«第十七条».«営業保証金の額»`）、供託物により充てた額は同条第二項による。
  「営業保証金を供託した」は、判断の日までに主たる営業所のもよりの供託所にした供託により充てた額の合計が
  営業保証金の額以上であること。第一項・第二項の義務には期限の定めがない（`Deadline.continuing`。第三項により
  届出の前は営業を開始することができない。）。
* 第三項の「前項の規定による届出をした後」は、営業を開始した日以前に、営業保証金を供託した後、供託書の写しを
  添附してした届出があることと読む。
* 第十八条第二項（営業所等の新設に伴う供託への準用）は第十八条の符号化に委ねる（本作業の割当て外）。
* 業者（`«前払式割賦販売業者»`）は事実の構造に含めず各定義の引数とする（第二十三条が業者の状況とともに用いるため。）。
-/

open Horei

namespace «割賦販売法»

instrument "336AC0000000159" "336AC0000000159_20250601_504AC0000000068" "法律" "割賦販売法"

namespace «第十六条»

/-- 一の営業保証金の供託。 -/
@[provision "16/1"]
structure «供託» where
  /-- 供託の日。 -/
  «供託の日» : Date
  /-- 供託物。 -/
  «供託物» : List «第十七条».«供託物»
  /-- 主たる営業所のもよりの供託所に供託したか。 -/
  «主たる営業所のもよりの供託所に供託した» : Bool
  deriving Repr, DecidableEq
attribute [provision "16/1", term "供託の日" paraphrase "供託所に供託しなければならない" en "date of the deposit"] «割賦販売法».«第十六条».«供託».«供託の日»
attribute [provision "16/2", term "供託物" en "deposited property"] «割賦販売法».«第十六条».«供託».«供託物»
attribute [provision "16/1", term "主たる営業所のもよりの供託所に供託した" paraphrase "主たる営業所のもよりの供託所に供託しなければならない" en "has made the deposit at the deposit office nearest to its principal business office"] «割賦販売法».«第十六条».«供託».«主たる営業所のもよりの供託所に供託した»

/-- 第十六条の判断に必要な、一の許可割賦販売業者に関する事実。 -/
@[provision "16/1"]
structure «事実» where
  /-- 営業所及び代理店（第十七条第一項の営業保証金の額の計算に用いる。）。 -/
  «営業所及び代理店» : «第十七条».«営業所及び代理店»
  /-- した営業保証金の供託。 -/
  «供託» : List «供託»
  /-- 第二項: 営業保証金を供託した旨を経済産業大臣に届け出た日（届け出ていなければ none）。 -/
  «営業保証金の供託の届出の日» : Option Date
  /-- 第二項: 届出に供託物受入れの記載のある供託書の写しを添附したか。 -/
  «供託書の写しを添附した» : Bool
  /-- 第三項: 前払式割賦販売の営業を開始した日（開始していなければ none）。 -/
  «営業を開始した日» : Option Date
  deriving Repr, DecidableEq
attribute [provision "16/2", term "営業保証金の供託の届出の日" paraphrase "その旨を経済産業大臣に届け出なければならない" en "date of notifying the deposit of the business security deposit"] «割賦販売法».«第十六条».«事実».«営業保証金の供託の届出の日»
attribute [provision "16/2", term "供託書の写しを添附した" paraphrase "供託物受入れの記載のある供託書の写しを添附して" en "has attached a copy of the deposit certificate stating the receipt of the deposited property"] «割賦販売法».«第十六条».«事実».«供託書の写しを添附した»
attribute [provision "16/3", term "営業を開始した日" paraphrase "前払式割賦販売の営業を開始して" en "date of commencing business"] «割賦販売法».«第十六条».«事実».«営業を開始した日»

/-! ## 第一項 -/

/-- 第一項: 主たる営業所のもよりの供託所に供託した。 -/
@[provision "16/1"]
def «第一項_もよりの供託所への供託» (k : «供託») : Prop := k.«主たる営業所のもよりの供託所に供託した»

instance (k : «供託») : Decidable («第一項_もよりの供託所への供託» k) := by
  unfold «第一項_もよりの供託所への供託»; infer_instance

/-- 第一項: 「日」までに主たる営業所のもよりの供託所にした供託により営業保証金に充てた額の合計（第十七条第二項）。 -/
@[provision "16/1"]
def «営業保証金として供託した額» («日» : Date) (x : «事実») : Nat :=
  ((x.«供託».filter (fun k => decide (k.«供託の日» ≤ «日» ∧ «第一項_もよりの供託所への供託» k))).map
    (fun k => «第十七条».«供託物により充てた額» k.«供託物»)).sum

/-- 第一項: 許可割賦販売業者が、「日」までに、営業保証金（第十七条第一項の額）を主たる営業所のもよりの供託所に
供託した。 -/
@[provision "16/1"]
def «営業保証金を供託した» («日» : Date) (b : «前払式割賦販売業者») (x : «事実») : Prop :=
  «許可割賦販売業者» b ∧
  «第十七条».«営業保証金の額» x.«営業所及び代理店» ≤ «営業保証金として供託した額» «日» x

instance («日» : Date) (b : «前払式割賦販売業者») (x : «事実») : Decidable («営業保証金を供託した» «日» b x) := by
  unfold «営業保証金を供託した»; infer_instance

/-- 第一項: 許可割賦販売業者は、営業保証金を主たる営業所のもよりの供託所に供託しなければならない（期限の定めは
ない。）。 -/
@[provision "16/1", term "営業保証金の供託" paraphrase "営業保証金を主たる営業所のもよりの供託所に供託しなければならない" en "deposit of the business security deposit"]
def «第一項の義務» (b : «前払式割賦販売業者») : Option Deadline :=
  if «許可割賦販売業者» b then some .continuing else none

/-- 第一項の義務が生じたときは、「日」までに営業保証金を供託した。 -/
@[provision "16/1"]
def «第一項の義務を履行した» («日» : Date) (b : «前払式割賦販売業者») (x : «事実») : Prop :=
  ∀ _d ∈ («第一項の義務» b).toList, «営業保証金を供託した» «日» b x

instance («日» : Date) (b : «前払式割賦販売業者») (x : «事実») : Decidable («第一項の義務を履行した» «日» b x) := by
  unfold «第一項の義務を履行した»; infer_instance

/-! ## 第二項 -/

/-- 第二項: 許可割賦販売業者は、営業保証金を供託したときは、供託物受入れの記載のある供託書の写しを添附して、
その旨を経済産業大臣に届け出なければならない（期限の定めはない。）。 -/
@[provision "16/2", term "営業保証金の供託の届出" paraphrase "その旨を経済産業大臣に届け出なければならない" en "notification of the deposit of the business security deposit"]
def «第二項の義務» («日» : Date) (b : «前払式割賦販売業者») (x : «事実») : Option Deadline :=
  if «許可割賦販売業者» b ∧ «営業保証金を供託した» «日» b x then some .continuing else none

/-- 第二項: 「日」までに、営業保証金を供託した後、供託書の写しを添附して届出をした。 -/
@[provision "16/2"]
def «第二項の届出をした» («日» : Date) (b : «前払式割賦販売業者») (x : «事実») : Prop :=
  ∃ f ∈ x.«営業保証金の供託の届出の日».toList,
    f ≤ «日» ∧ «営業保証金を供託した» f b x ∧ x.«供託書の写しを添附した» = true

instance («日» : Date) (b : «前払式割賦販売業者») (x : «事実») : Decidable («第二項の届出をした» «日» b x) := by
  unfold «第二項の届出をした»; infer_instance

/-- 第二項の義務が生じたときは、「日」までに届出をした。 -/
@[provision "16/2"]
def «第二項の義務を履行した» («日» : Date) (b : «前払式割賦販売業者») (x : «事実») : Prop :=
  ∀ _d ∈ («第二項の義務» «日» b x).toList, «第二項の届出をした» «日» b x

instance («日» : Date) (b : «前払式割賦販売業者») (x : «事実») : Decidable («第二項の義務を履行した» «日» b x) := by
  unfold «第二項の義務を履行した»; infer_instance

/-! ## 第三項 -/

/-- 第三項: 許可割賦販売業者は、前項の規定による届出をした後でなければ、前払式割賦販売の営業を開始しては
ならない。営業を開始した日に、その届出をした後でなかつた（第二十三条第二項第一号）。 -/
@[provision "16/3", term "営業保証金の供託の届出前の営業開始の禁止" paraphrase "前項の規定による届出をした後でなければ、前払式割賦販売の営業を開始してはならない" en "prohibition of commencing business before notifying the deposit"]
def «第三項の規定に違反して営業を開始した» (b : «前払式割賦販売業者») (x : «事実») : Prop :=
  «許可割賦販売業者» b ∧
  ∃ s ∈ x.«営業を開始した日».toList, ¬ «第二項の届出をした» s b x

instance (b : «前払式割賦販売業者») (x : «事実») : Decidable («第三項の規定に違反して営業を開始した» b x) := by
  unfold «第三項の規定に違反して営業を開始した»; infer_instance

end «第十六条»

end «割賦販売法»
