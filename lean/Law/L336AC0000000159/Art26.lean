import Horei
import Law.L336AC0000000159.Art24
import Law.L336AC0000000159.Art25

/-!
# 割賦販売法 第二十六条（廃止の届出） — 前払式割賦販売の営業の廃止の届出と、その公示（第二十四条の準用）

* 第一項: 営業を廃止したかは第二十五条の `«第二十五条».«営業の廃止»` による。許可割賦販売業者は、遅滞なく、
  その旨を経済産業大臣に届け出なければならない（遅滞なく届け出たかは判断を要する事項として入力。）。
* 第二項: 第二十四条の準用。第二十四条の公示の原因（第二十条・第二十三条の処分）が前項の届出に置き換わるため、
  同条の `«公示の義務»` はそのまま呼べず、届出があつたときの公示の義務をここで書く（`applies "24/1"`）。
  公示は第二十四条の `«第二十四条».«公示»` で、経済産業省令で定めるところによるかは
  `«第二十四条».«経済産業省令で定めるところによる»` による。
-/

open Horei

namespace «割賦販売法»

instrument "336AC0000000159" "336AC0000000159_20250601_504AC0000000068" "法律" "割賦販売法"

-- lint: allow duplicate-field 26/1 第三十五条の三の三十三の «営業の廃止の届出» の «廃止の届出の日»・«廃止の届出が遅滞なくされた» は登録個別信用購入あつせん業者の個別信用購入あつせんの営業の廃止の届出であり、本条は許可割賦販売業者の前払式割賦販売の営業の廃止の届出（別の者・別の届出）を問う。

namespace «第二十六条»

/-- 第二十六条の判断に必要な事実。 -/
@[provision "26/1"]
structure «事実» where
  /-- その者。 -/
  «業者» : «前払式割賦販売業者»
  /-- 前払式割賦販売の営業の廃止（第二十五条）。 -/
  «営業の廃止» : «第二十五条».«営業の廃止»
  /-- 廃止の旨を経済産業大臣に届け出た日（届け出ていなければ none）。 -/
  «廃止の届出の日» : Option Date
  /-- 届出が遅滞なくされたか（判断を要する事項）。 -/
  «廃止の届出が遅滞なくされた» : Bool
  /-- 第二項: 届出についてした公示（公示していなければ none）。 -/
  «廃止の届出の公示» : Option «第二十四条».«公示»
  deriving Repr, DecidableEq
attribute [provision "26/1", term "廃止の旨を届け出た日" paraphrase "その旨を経済産業大臣に届け出なければならない" en "date of the notification of discontinuance"] «割賦販売法».«第二十六条».«事実».«廃止の届出の日»
attribute [provision "26/1", term "遅滞なく届け出た" paraphrase "遅滞なく、その旨を経済産業大臣に届け出" en "has notified the discontinuance without delay"] «割賦販売法».«第二十六条».«事実».«廃止の届出が遅滞なくされた»

/-- 第一項: 許可割賦販売業者が、前払式割賦販売の営業を廃止した。 -/
@[provision "26/1"]
def «許可割賦販売業者が営業を廃止した» (x : «事実») : Prop :=
  «許可割賦販売業者» x.«業者» ∧ x.«営業の廃止».«前払式割賦販売の営業を廃止した» = true

instance (x : «事実») : Decidable («許可割賦販売業者が営業を廃止した» x) := by
  unfold «許可割賦販売業者が営業を廃止した»; infer_instance

/-- 第一項: 許可割賦販売業者は、前払式割賦販売の営業を廃止したときは、遅滞なく、その旨を経済産業大臣に届け出なければ
ならない。 -/
@[provision "26/1", term "廃止の届出" paraphrase "その旨を経済産業大臣に届け出なければならない" en "notification of discontinuance"]
def «第一項の義務» (x : «事実») : Option Deadline :=
  if «許可割賦販売業者が営業を廃止した» x then some .withoutDelay else none

/-- 第一項の義務が生じたときは、遅滞なく届け出た。 -/
@[provision "26/1"]
def «第一項の義務を履行した» (x : «事実») : Prop :=
  ∀ d ∈ («第一項の義務» x).toList,
    ∃ f ∈ x.«廃止の届出の日».toList, d.metBy f x.«廃止の届出が遅滞なくされた» = true

instance (x : «事実») : Decidable («第一項の義務を履行した» x) := by
  unfold «第一項の義務を履行した»; infer_instance

/-- 第二項: 前項の規定による届出があつた。 -/
@[provision "26/2"]
def «前項の規定による届出があつた» (x : «事実») : Prop :=
  «許可割賦販売業者が営業を廃止した» x ∧ x.«廃止の届出の日».isSome = true

instance (x : «事実») : Decidable («前項の規定による届出があつた» x) := by
  unfold «前項の規定による届出があつた»; infer_instance

/-- 第二項: 第二十四条の規定は、前項の規定による届出があつた場合に準用する。経済産業大臣は、届出があつたときは、
経済産業省令で定めるところにより、その旨を公示しなければならない（期限の定めはない。）。 -/
@[provision "26/2", applies "24/1", term "廃止の届出の公示" paraphrase "その旨を公示しなければならない" en "public notice of notified discontinuance"]
def «第二項_第二十四条の準用» (x : «事実») : Option Deadline :=
  if «前項の規定による届出があつた» x then some .continuing else none

/-- 第二項の義務が生じたときは、経済産業省令で定めるところにより公示した。 -/
@[provision "26/2"]
def «第二項の義務を履行した» (x : «事実») : Prop :=
  ∀ _d ∈ («第二項_第二十四条の準用» x).toList,
    ∃ k ∈ x.«廃止の届出の公示».toList, «第二十四条».«経済産業省令で定めるところによる» k

instance (x : «事実») : Decidable («第二項の義務を履行した» x) := by
  unfold «第二項の義務を履行した»; infer_instance

end «第二十六条»

end «割賦販売法»
