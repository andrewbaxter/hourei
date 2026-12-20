import Horei
import Law.L129AC0000000089.Persons

/-!
# 刑法 — 刑: placeholder

刑法 is not encoded yet and has no pinned snapshot. Many provisions disqualify a person who has been sentenced
(「拘禁刑以上の刑に処せられ、その執行を終わり、又は執行を受けることがなくなつた日から五年を経過しない者」,
「この法律…の規定に違反し、罰金の刑に処せられ…」). This module declares each sentence as an entity, the shared
facts of which sentences a person has received, their kind and dates, and the provisions violated, so every
instrument asks the same facts once. Which kinds count as 「拘禁刑以上」 follows 刑法第九条・第十条 (主刑の軽重).
Laws and their provisions are entities named by `named%` (`named% "銀行法"`, `named% "刑法第二百四条"`).
The articles (第九条, 第十条) have not been checked against a snapshot.
-/

open Horei

namespace «刑法»

instrument "140AC0000000045" "" "法律" "刑法"

/-- 刑（ある者が処せられた一の刑。外国の法令による刑を含む。）。 -/
@[provision "9", entity, term "刑" en "sentence" status "external"]
structure «刑» where
  deriving Repr, DecidableEq

/-- 法令（`named% "<法令名>"`）。 -/
@[provision "9", entity]
structure «法令» where
  deriving Repr, DecidableEq

/-- 法令の規定（`named% "<法令名><条項>"`）。 -/
@[provision "9", entity]
structure «法令の規定» where
  deriving Repr, DecidableEq

/-- 刑の種類（主刑。第九条。改正前の懲役・禁錮を含む。）。 -/
@[provision "9"]
inductive «刑の種類» where
  | «死刑»
  | «拘禁刑»
  /-- 改正前の懲役（拘禁刑と同等に扱う。）。 -/
  | «懲役»
  /-- 改正前の禁錮（拘禁刑と同等に扱う。）。 -/
  | «禁錮»
  | «罰金»
  | «拘留»
  | «科料»
  deriving Repr, DecidableEq

/-- 刑に関する事実。 -/
@[provision "9", situation]
structure «刑の事実» where
  /-- その者が処せられた刑（挙げたものがすべてである。外国の法令による刑を含む。）。 -/
  «処せられた刑» : Ref «民法».«人» → List (Ref «刑») := fun _ => []
  /-- その刑の種類（外国の法令による刑は、これに相当する刑の種類）。 -/
  «刑の種類» : Ref «刑» → «刑の種類» := fun _ => .«罰金»
  /-- その刑が外国の法令による刑であるか。 -/
  «外国の法令による刑である» : Ref «刑» → Bool := fun _ => false
  /-- その刑の言渡しが確定した日。 -/
  «刑が確定した日» : Ref «刑» → Option Date := fun _ => none
  /-- その刑の執行を終わり、又はその刑の執行を受けることがなくなつた日（まだであれば none）。 -/
  «刑の執行を終わり又は執行を受けることがなくなつた日» : Ref «刑» → Option Date := fun _ => none
  /-- その刑に係る罪に当たる違反をした法令の規定（挙げたものがすべてである。）。 -/
  «違反した規定» : Ref «刑» → List (Ref «法令の規定») := fun _ => []
  /-- その規定の属する法令。 -/
  «規定の属する法令» : Ref «法令の規定» → Ref «法令» := fun _ => ⟨0⟩

/-- 拘禁刑以上の刑（第十条。死刑・拘禁刑、改正前の懲役・禁錮）。 -/
@[provision "10", term "拘禁刑以上の刑である" en "is a sentence of imprisonment or heavier" status "external"]
def «拘禁刑以上の刑である» (w : «刑の事実») (k : Ref «刑») : Prop :=
  w.«刑の種類» k ∈ [.«死刑», .«拘禁刑», .«懲役», .«禁錮»]

instance (w : «刑の事実») (k : Ref «刑») : Decidable («拘禁刑以上の刑である» w k) := by
  unfold «拘禁刑以上の刑である»; infer_instance

/-- 罰金の刑。 -/
@[provision "9", term "罰金の刑である" en "is a sentence of a fine" status "external"]
def «罰金の刑である» (w : «刑の事実») (k : Ref «刑») : Prop :=
  w.«刑の種類» k = .«罰金»

instance (w : «刑の事実») (k : Ref «刑») : Decidable («罰金の刑である» w k) := by
  unfold «罰金の刑である»; infer_instance

/-- その刑がその法令（いずれか）の規定に違反したことによるものである。 -/
@[provision "9", term "法令の規定に違反した刑である" en "is a sentence for violating a provision of laws and regulations" status "external"]
def «法令の規定に違反した刑である» (w : «刑の事実») (k : Ref «刑») (ls : List (Ref «法令»)) : Prop :=
  ∃ r ∈ w.«違反した規定» k, w.«規定の属する法令» r ∈ ls

instance (w : «刑の事実») (k : Ref «刑») (ls : List (Ref «法令»)) :
    Decidable («法令の規定に違反した刑である» w k ls) := by
  unfold «法令の規定に違反した刑である»; infer_instance

end «刑法»
