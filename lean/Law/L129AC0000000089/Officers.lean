import Horei
import Law.L129AC0000000089.Persons

/-!
# 民法 — 役員（通常の意味）であつた者: placeholder helpers

Former officers in the ordinary meaning (取締役, 執行役, 会計参与, 監査役, 理事, 監事, 業務を執行する社員, これらに準ずる者),
for provisions that say 「役員…又はこれらの職にあつた者」 without a definition of 役員 that reaches them. Built from the shared
`«人の事実».«就いている地位»` and `«地位を退いた日»`.
-/

open Horei

namespace «民法»

instrument "129AC0000000089" "" "法律" "民法"

/-- 通常の意味の役員の地位の一覧。 -/
@[provision "33", term "通常の意味の役員の地位" en "officer position in the ordinary sense" status "external"]
def «通常の意味の役員の地位» : List «法人における地位» :=
  [.«取締役», .«執行役», .«会計参与», .«監査役», .«理事», .«監事», .«業務を執行する社員», .«これらに準ずる者»]

/-- その者がその法人の通常の意味の役員であつた（いずれかの地位を退いた日がある）。現に役員である者を含まない。 -/
@[provision "33", term "通常の意味の役員であつた" en "was an officer in the ordinary sense" status "external"]
def «通常の意味の役員であつた» (w : «人の事実») («法人» «者» : Ref «人») : Prop :=
  ∃ p ∈ «通常の意味の役員の地位», (w.«地位を退いた日» «法人» «者» p).isSome

instance (w : «人の事実») (h p : Ref «人») : Decidable («通常の意味の役員であつた» w h p) := by
  unfold «通常の意味の役員であつた»; infer_instance

/-- その者がその法人の通常の意味の役員であり、又は役員であつた。 -/
@[provision "33", term "通常の意味の役員又は役員であつた者" en "officer in the ordinary sense or former officer" status "external"]
def «通常の意味の役員又は役員であつた者» (w : «人の事実») («法人» «者» : Ref «人») : Prop :=
  «通常の意味の役員» w «法人» «者» ∨ «通常の意味の役員であつた» w «法人» «者»

instance (w : «人の事実») (h p : Ref «人») : Decidable («通常の意味の役員又は役員であつた者» w h p) := by
  unfold «通常の意味の役員又は役員であつた者»; infer_instance

end «民法»
