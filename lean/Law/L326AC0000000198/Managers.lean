import Horei
import Law.L129AC0000000089.Persons

/-!
# 投資信託及び投資法人に関する法律 — 投資信託委託会社・資産運用会社: placeholder

The law is not encoded yet and has no pinned snapshot. Its terms 投資信託委託会社 (第二条第十一項) and
資産運用会社 (第二条第二十一項) are used by 銀行法施行規則 and others; they are declared here as `status "external"`
definitions over one fact of the person each, until the law is encoded. The articles have not been checked against
a snapshot.
-/

open Horei

namespace «投資信託及び投資法人に関する法律»

instrument "326AC0000000198" "" "法律" "投資信託及び投資法人に関する法律"

/-- 投資信託委託会社・資産運用会社に関する事実（人ごと）。 -/
@[provision "2", situation]
structure «投資信託委託会社等の事実» where
  /-- その者が投資信託委託会社であるか。 -/
  «投資信託委託会社である» : Ref «民法».«人» → Bool := fun _ => false
  /-- その者が資産運用会社であるか。 -/
  «資産運用会社である» : Ref «民法».«人» → Bool := fun _ => false

/-- 第二条第十一項: 投資信託委託会社。 -/
@[provision "2/11", term "投資信託委託会社" en "investment trust management company" status "external"]
def «投資信託委託会社» (w : «投資信託委託会社等の事実») (p : Ref «民法».«人») : Prop :=
  w.«投資信託委託会社である» p = true

instance (w : «投資信託委託会社等の事実») (p : Ref «民法».«人») : Decidable («投資信託委託会社» w p) := by
  unfold «投資信託委託会社»; infer_instance

/-- 第二条第二十一項: 資産運用会社。 -/
@[provision "2/21", term "資産運用会社" en "asset management company" status "external"]
def «資産運用会社» (w : «投資信託委託会社等の事実») (p : Ref «民法».«人») : Prop :=
  w.«資産運用会社である» p = true

instance (w : «投資信託委託会社等の事実») (p : Ref «民法».«人») : Decidable («資産運用会社» w p) := by
  unfold «資産運用会社»; infer_instance

end «投資信託及び投資法人に関する法律»
