import Horei
import Law.L336AC0000000159.Art18_3

/-!
# 割賦販売法 第二十二条の二（営業保証金及び前受業務保証金の保管替え等） — 主たる営業所の移転による供託所の変更

* 許可割賦販売業者の主たる営業所の所在地の変更によりそのもよりの供託所が変更したとき（`«事実»`）に、
  供託している営業保証金又は前受業務保証金の一件ごと（`«供託»`。供託した者は許可割賦販売業者又は供託委託契約
  （第十八条の三第四項、`«第十八条の三».«有効な供託委託契約»`）の受託者）について判断する。
* 第一項: 金銭のみをもつて供託している場合、供託した者は、遅滞なく、費用を予納して、保管替えを請求しなければ
  ならない。義務者ごとに一の定義（許可割賦販売業者 `«第一項の義務_許可割賦販売業者»`、受託者
  `«第一項の義務_受託者»`）。
* 第二項: 第十七条第二項に規定する有価証券（`«第十七条».«経済産業省令で定める有価証券»`）又はその有価証券及び金銭
  をもつて許可割賦販売業者が供託している場合、遅滞なく、同額を変更後の最寄りの供託所に供託しなければならない
  （新たな供託により充てた額が従前の額以上であることと読む。）。その供託をしたときは、法務省令・経済産業省令で
  定めるところにより（委任事項、入力）、従前の供託所の保証金を取り戻すことができる。
* 第三項: 第十七条第二項の準用（新たな供託に充てる有価証券と額）。
* 遅滞なくしたかは判断を要する事項として入力する。
-/

open Horei

namespace «割賦販売法»

instrument "336AC0000000159" "336AC0000000159_20250601_504AC0000000068" "法律" "割賦販売法"

namespace «第二十二条の二»

/-- 営業保証金又は前受業務保証金を供託した者。 -/
@[provision "22_2/1"]
inductive «供託した者» where
  /-- 許可割賦販売業者（営業保証金又は前受業務保証金）。 -/
  | «許可割賦販売業者»
  /-- 供託委託契約の受託者（前受業務保証金。その契約）。 -/
  | «受託者» («契約» : «第十八条の三».«供託委託契約»)
  deriving Repr, DecidableEq

/-- 主たる営業所のもよりの供託所に供託している営業保証金又は前受業務保証金の一件と、移転に伴う行為。 -/
@[provision "22_2/1"]
structure «供託» where
  /-- 供託した者。 -/
  «供託した者» : «供託した者»
  /-- 従前の供託所に供託している供託物。 -/
  «供託物» : List «第十七条».«供託物»
  /-- 第一項: 従前の供託所に対し保管替えを請求した日（請求していなければ none）。 -/
  «保管替えを請求した日» : Option Date
  /-- 第一項: 費用を予納したか。 -/
  «費用を予納した» : Bool
  /-- 第一項: 請求が遅滞なくされたか（判断を要する事項）。 -/
  «保管替えの請求が遅滞なくされた» : Bool
  /-- 第二項: 所在地変更後の主たる営業所の最寄りの供託所に供託した日（供託していなければ none）。 -/
  «新たに供託した日» : Option Date
  /-- 第二項: 新たに供託した供託物。 -/
  «新たに供託した供託物» : List «第十七条».«供託物»
  /-- 第二項: 新たな供託が遅滞なくされたか（判断を要する事項）。 -/
  «新たな供託が遅滞なくされた» : Bool
  /-- 第二項: 従前の供託所の保証金の取戻しが法務省令・経済産業省令で定めるところによるか（委任事項）。 -/
  «従前の保証金の取戻しが省令で定めるところによる» : Bool
  deriving Repr, DecidableEq
attribute [provision "22_2/1", term "供託した者" paraphrase "許可割賦販売業者又は供託委託契約の受託者" en "person who made the deposit"] «割賦販売法».«第二十二条の二».«供託».«供託した者»
attribute [provision "22_2/1", term "供託している営業保証金又は前受業務保証金" paraphrase "営業保証金又は前受業務保証金を供託している" en "security deposit held at the current deposit office"] «割賦販売法».«第二十二条の二».«供託».«供託物»
attribute [provision "22_2/1", term "保管替えを請求した日" paraphrase "保管替えを請求しなければならない" en "date on which transfer of custody was requested"] «割賦販売法».«第二十二条の二».«供託».«保管替えを請求した日»
attribute [provision "22_2/1", term "費用を予納した" paraphrase "費用を予納して" en "has paid the expenses in advance"] «割賦販売法».«第二十二条の二».«供託».«費用を予納した»
attribute [provision "22_2/1", term "遅滞なく保管替えを請求した" paraphrase "遅滞なく、営業保証金又は前受業務保証金を供託している供託所に対し" en "has requested the transfer of custody without delay"] «割賦販売法».«第二十二条の二».«供託».«保管替えの請求が遅滞なくされた»
attribute [provision "22_2/2", term "所在地変更後の主たる営業所の最寄りの供託所に供託した日" paraphrase "所在地変更後の主たる営業所の最寄りの供託所に供託しなければならない" en "date of the deposit at the new nearest deposit office"] «割賦販売法».«第二十二条の二».«供託».«新たに供託した日»
attribute [provision "22_2/2", term "同額の営業保証金又は前受業務保証金" en "security deposit of the same amount deposited at the new deposit office"] «割賦販売法».«第二十二条の二».«供託».«新たに供託した供託物»
attribute [provision "22_2/2", term "遅滞なく同額の営業保証金又は前受業務保証金を供託した" paraphrase "遅滞なく、当該営業保証金又は前受業務保証金の額と同額の営業保証金又は前受業務保証金を" en "has made the new deposit without delay"] «割賦販売法».«第二十二条の二».«供託».«新たな供託が遅滞なくされた»

/-- 第二十二条の二の判断に必要な、一の許可割賦販売業者の主たる営業所の移転に関する事実。 -/
@[provision "22_2/1"]
structure «事実» where
  /-- その許可割賦販売業者。 -/
  «業者» : «前払式割賦販売業者»
  /-- 主たる営業所の所在地について変更があつたためそのもよりの供託所が変更したか。 -/
  «主たる営業所の所在地の変更によりもよりの供託所が変更した» : Bool
  deriving Repr, DecidableEq
attribute [provision "22_2/1", term "主たる営業所の所在地について変更があつたためそのもよりの供託所が変更した" en "has had its nearest deposit office changed because the location of the principal business office changed"] «割賦販売法».«第二十二条の二».«事実».«主たる営業所の所在地の変更によりもよりの供託所が変更した»

/-! ## 共通 -/

/-- 許可割賦販売業者の主たる営業所の所在地について変更があつたためそのもよりの供託所が変更した。 -/
@[provision "22_2/1"]
def «もよりの供託所が変更した» (x : «事実») : Prop :=
  «許可割賦販売業者» x.«業者» ∧ x.«主たる営業所の所在地の変更によりもよりの供託所が変更した» = true

instance (x : «事実») : Decidable («もよりの供託所が変更した» x) := by
  unfold «もよりの供託所が変更した»; infer_instance

/-- 供託物が金銭である。 -/
@[provision "22_2/1"]
def «金銭である» (m : «第十七条».«供託物») : Prop :=
  match m with
  | .«金銭» _ => True
  | .«有価証券» _ => False

instance (m : «第十七条».«供託物») : Decidable («金銭である» m) := by
  unfold «金銭である»; split <;> infer_instance

/-- 供託物が第十七条第二項に規定する有価証券である。 -/
@[provision "22_2/2"]
def «第十七条第二項に規定する有価証券である» (m : «第十七条».«供託物») : Prop :=
  match m with
  | .«金銭» _ => False
  | .«有価証券» s => «第十七条».«経済産業省令で定める有価証券» s

instance (m : «第十七条».«供託物») : Decidable («第十七条第二項に規定する有価証券である» m) := by
  unfold «第十七条第二項に規定する有価証券である»; split <;> infer_instance

/-- 第一項: 金銭のみをもつて供託している。 -/
@[provision "22_2/1"]
def «金銭のみをもつて供託している» (g : «供託») : Prop :=
  ∀ m ∈ g.«供託物», «金銭である» m

instance (g : «供託») : Decidable («金銭のみをもつて供託している» g) := by
  unfold «金銭のみをもつて供託している»; infer_instance

/-- 第二項: 第十七条第二項に規定する有価証券又はその有価証券及び金銭をもつて供託している。 -/
@[provision "22_2/2"]
def «有価証券をもつて供託している» (g : «供託») : Prop :=
  ∃ m ∈ g.«供託物», «第十七条第二項に規定する有価証券である» m

instance (g : «供託») : Decidable («有価証券をもつて供託している» g) := by
  unfold «有価証券をもつて供託している»; infer_instance

/-! ## 第一項 -/

/-- 第一項: 保管替えの請求の義務が生ずる場合（金銭のみをもつて供託している場合において、もよりの供託所が変更した）。 -/
@[provision "22_2/1"]
def «第一項の場合» (x : «事実») (g : «供託») : Prop :=
  «もよりの供託所が変更した» x ∧ «金銭のみをもつて供託している» g

instance (x : «事実») (g : «供託») : Decidable («第一項の場合» x g) := by
  unfold «第一項の場合»; infer_instance

/-- 第一項: 許可割賦販売業者は、金銭のみをもつて営業保証金又は前受業務保証金を供託している場合において、…もよりの
供託所が変更したときは、遅滞なく、…費用を予納して、…保管替えを請求しなければならない。 -/
@[provision "22_2/1", term "保管替えの請求" paraphrase "保管替えを請求しなければならない" en "request for transfer of custody"]
def «第一項の義務_許可割賦販売業者» (x : «事実») (g : «供託») : Option Deadline :=
  if «第一項の場合» x g ∧ g.«供託した者» = .«許可割賦販売業者» then some .withoutDelay else none

/-- 供託委託契約の受託者が供託した保証金である。 -/
@[provision "22_2/1"]
def «受託者が供託した» (g : «供託») : Prop :=
  match g.«供託した者» with
  | .«受託者» k => «第十八条の三».«有効な供託委託契約» k
  | .«許可割賦販売業者» => False

instance (g : «供託») : Decidable («受託者が供託した» g) := by
  unfold «受託者が供託した»; split <;> infer_instance

/-- 第一項: 供託委託契約の受託者は、金銭のみをもつて前受業務保証金を供託している場合において、許可割賦販売業者の
主たる営業所のもよりの供託所が変更したときは、遅滞なく、費用を予納して、保管替えを請求しなければならない。 -/
@[provision "22_2/1"]
def «第一項の義務_受託者» (x : «事実») (g : «供託») : Option Deadline :=
  if «第一項の場合» x g ∧ «受託者が供託した» g then some .withoutDelay else none

/-- 第一項の義務（供託した者のもの）が生じたときは、遅滞なく、費用を予納して保管替えを請求した。 -/
@[provision "22_2/1"]
def «第一項の義務を履行した» (x : «事実») (g : «供託») : Prop :=
  ∀ d ∈ («第一項の義務_許可割賦販売業者» x g).toList ++ («第一項の義務_受託者» x g).toList,
    (∃ f ∈ g.«保管替えを請求した日».toList, d.metBy f g.«保管替えの請求が遅滞なくされた» = true) ∧
    g.«費用を予納した» = true

instance (x : «事実») (g : «供託») : Decidable («第一項の義務を履行した» x g) := by
  unfold «第一項の義務を履行した»; infer_instance

/-! ## 第二項・第三項 -/

/-- 第三項: 第十七条第二項の規定は、前項の規定により供託する場合に準用する。新たな供託物により充てた額。 -/
@[provision "22_2/3", applies "17/2"]
def «第三項_第十七条第二項の準用» (g : «供託») : Nat :=
  «第十七条».«供託物により充てた額» g.«新たに供託した供託物»

/-- 第二項: 許可割賦販売業者が、有価証券又はその有価証券及び金銭をもつて供託している場合において、もよりの供託所が
変更した。 -/
@[provision "22_2/2"]
def «第二項の場合» (x : «事実») (g : «供託») : Prop :=
  «もよりの供託所が変更した» x ∧ g.«供託した者» = .«許可割賦販売業者» ∧ «有価証券をもつて供託している» g

instance (x : «事実») (g : «供託») : Decidable («第二項の場合» x g) := by
  unfold «第二項の場合»; infer_instance

/-- 第二項: …遅滞なく、当該営業保証金又は前受業務保証金の額と同額の営業保証金又は前受業務保証金を所在地変更後の
主たる営業所の最寄りの供託所に供託しなければならない。 -/
@[provision "22_2/2", term "所在地変更後の主たる営業所の最寄りの供託所に供託" en "deposit at the new nearest deposit office"]
def «第二項の義務» (x : «事実») (g : «供託») : Option Deadline :=
  if «第二項の場合» x g then some .withoutDelay else none

/-- 第二項・第三項: 新たな供託により充てた額が従前の供託物により充てた額以上である（同額の供託）。 -/
@[provision "22_2/2"]
def «同額を供託した» (g : «供託») : Prop :=
  «第十七条».«供託物により充てた額» g.«供託物» ≤ «第三項_第十七条第二項の準用» g

instance (g : «供託») : Decidable («同額を供託した» g) := by
  unfold «同額を供託した»; infer_instance

/-- 第二項の義務が生じたときは、遅滞なく、同額を新たに供託した。 -/
@[provision "22_2/2"]
def «第二項の義務を履行した» (x : «事実») (g : «供託») : Prop :=
  ∀ d ∈ («第二項の義務» x g).toList,
    (∃ f ∈ g.«新たに供託した日».toList, d.metBy f g.«新たな供託が遅滞なくされた» = true) ∧ «同額を供託した» g

instance (x : «事実») (g : «供託») : Decidable («第二項の義務を履行した» x g) := by
  unfold «第二項の義務を履行した»; infer_instance

/-- 第二項後段: 取戻しが法務省令・経済産業省令で定めるところによる（委任事項）。 -/
@[provision "22_2/2", term "法務省令・経済産業省令で定めるところ" en "procedure for recovering the deposit at the former office specified by Ordinance" status "delegated"]
def «第二項_省令で定めるところによる» (g : «供託») : Prop := g.«従前の保証金の取戻しが省令で定めるところによる»

instance (g : «供託») : Decidable («第二項_省令で定めるところによる» g) := by
  unfold «第二項_省令で定めるところによる»; infer_instance

/-- 第二項後段: その供託をしたときは、法務省令・経済産業省令で定めるところにより、所在地変更前の主たる営業所の
最寄りの供託所に供託した営業保証金又は前受業務保証金を取り戻すことができる。 -/
@[provision "22_2/2", term "従前の供託所の保証金の取戻し" paraphrase "所在地変更前の主たる営業所の最寄りの供託所に供託した営業保証金又は前受業務保証金を取り戻す" en "recovery of the deposit at the former office"]
def «第二項_取り戻すことができる» (x : «事実») (g : «供託») : Prop :=
  «第二項の場合» x g ∧ g.«新たに供託した日».isSome = true ∧ «同額を供託した» g ∧
  «第二項_省令で定めるところによる» g

instance (x : «事実») (g : «供託») : Decidable («第二項_取り戻すことができる» x g) := by
  unfold «第二項_取り戻すことができる»; infer_instance

end «第二十二条の二»

end «割賦販売法»
