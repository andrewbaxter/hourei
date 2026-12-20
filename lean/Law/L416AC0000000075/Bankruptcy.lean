import Horei
import Law.L129AC0000000089.Persons

/-!
# 破産法 — 破産者・復権: placeholder

破産法 is not encoded yet and has no pinned snapshot. Many provisions disqualify 「破産手続開始の決定を受けて復権を
得ない者又は外国の法令上これと同様に取り扱われている者」. This module declares the shared facts of a person's
bankruptcy and rehabilitation (復権, 第二百五十五条・第二百五十六条) as one date-indexed fact (whether, on a given
date, the person has received the commencement order and not yet been restored to rights), so the external status is
judged on any date and asked once. The articles (第三十条, 第二百五十五条) have not been checked against a snapshot.
-/

open Horei

namespace «破産法»

instrument "416AC0000000075" "" "法律" "破産法"

/-- 破産に関する事実。 -/
@[provision "30", situation]
structure «破産の事実» where
  /-- その者がその日において破産手続開始の決定を受けて復権を得ない者であるか（その日までに破産手続開始の決定を受け、
  その日において復権を得ていない。）。 -/
  «破産手続開始の決定を受けて復権を得ない» : Ref «民法».«人» → Date → Bool := fun _ _ => false
  /-- その者が外国の法令上破産手続開始の決定を受けて復権を得ない者と同様に取り扱われているか（判断の日において）。 -/
  «外国の法令上破産者と同様に取り扱われている» : Ref «民法».«人» → Bool := fun _ => false

/-- その日において、破産手続開始の決定を受けて復権を得ない者である。 -/
@[provision "30", term "破産手続開始の決定を受けて復権を得ない者" en "person subject to a commencement of bankruptcy proceedings who has not been restored to rights" status "external"]
def «破産手続開始の決定を受けて復権を得ない者» (w : «破産の事実») («判断の日» : Date) (p : Ref «民法».«人») : Prop :=
  w.«破産手続開始の決定を受けて復権を得ない» p «判断の日» = true

instance (w : «破産の事実») (d : Date) (p : Ref «民法».«人») :
    Decidable («破産手続開始の決定を受けて復権を得ない者» w d p) := by
  unfold «破産手続開始の決定を受けて復権を得ない者»; infer_instance

/-- その日において、破産手続開始の決定を受けて復権を得ない者又は外国の法令上これと同様に取り扱われている者である。 -/
@[provision "30", term "破産手続開始の決定を受けて復権を得ない者又は外国の法令上これと同様に取り扱われている者" en "person subject to a commencement of bankruptcy proceedings who has not been restored to rights, or a person treated likewise under foreign laws" status "external"]
def «破産手続開始の決定を受けて復権を得ない者又は外国の法令上これと同様に取り扱われている者»
    (w : «破産の事実») («判断の日» : Date) (p : Ref «民法».«人») : Prop :=
  «破産手続開始の決定を受けて復権を得ない者» w «判断の日» p ∨ w.«外国の法令上破産者と同様に取り扱われている» p = true

instance (w : «破産の事実») (d : Date) (p : Ref «民法».«人») :
    Decidable («破産手続開始の決定を受けて復権を得ない者又は外国の法令上これと同様に取り扱われている者» w d p) := by
  unfold «破産手続開始の決定を受けて復権を得ない者又は外国の法令上これと同様に取り扱われている者»; infer_instance

end «破産法»
