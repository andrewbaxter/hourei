import Horei
import Law.L336AC0000000159.Art35_4
import Law.L336AC0000000159.Art35_5

/-!
# 割賦販売法 第三十五条の七（廃止の届出） — 受託事業を廃止した指定受託機関の届出義務（第一項）と指定の失効（第二項）

* 指定受託機関は第三十五条の五の `«指定受託機関»`、受託事業は第三十五条の四の `«受託事業»` による。
* 第一項「遅滞なく」: 判断を要する期限（`.withoutDelay`）。届け出たか、それが遅滞なくであつたかを
  入力とする。
* 第二項: 前項の規定による届出（受託事業を廃止した指定受託機関の廃止の届出）があつたときは、その
  届出の日に指定は効力を失う（基準日にその日が到来していれば失効している。）。
-/

open Horei

namespace «割賦販売法»

instrument "336AC0000000159" "336AC0000000159_20250601_504AC0000000068" "法律" "割賦販売法"

/-! ## 第三十五条の七 -/

/-- 第三十五条の七: 指定受託機関による受託事業の廃止とその届出に関する事実。 -/
@[provision "35_7/1"]
structure «受託事業の廃止の事実» where
  /-- 指定受託機関。 -/
  «受託機関» : «受託機関»
  /-- 廃止した事業。 -/
  «廃止した事業» : «受託事業の内容»
  /-- 事業を廃止した日。廃止していなければ none。 -/
  «事業を廃止した日» : Option Date
  /-- 廃止した旨を経済産業大臣に届け出た日。届け出ていなければ none。 -/
  «廃止を届け出た日» : Option Date
  /-- 届出が遅滞なくされたか（判断を要する事項）。 -/
  «廃止を遅滞なく届け出た» : Bool
  deriving Repr, DecidableEq
attribute [provision "35_7/1", term "受託事業を廃止した日" paraphrase "受託事業を廃止したとき" en "date of discontinuance of the trust business"] «割賦販売法».«受託事業の廃止の事実».«事業を廃止した日»
attribute [provision "35_7/1", term "その旨を経済産業大臣に届け出た日" paraphrase "その旨を経済産業大臣に届け出なければならない" en "date of notification of the discontinuance to the Minister"] «割賦販売法».«受託事業の廃止の事実».«廃止を届け出た日»
attribute [provision "35_7/1", term "遅滞なく、その旨を経済産業大臣に届け出た" paraphrase "遅滞なく、その旨を経済産業大臣に届け出なければならない" en "has notified the discontinuance without delay"] «割賦販売法».«受託事業の廃止の事実».«廃止を遅滞なく届け出た»

/-- 第一項: 指定受託機関が受託事業を廃止した。 -/
@[provision "35_7/1"]
def «指定受託機関が受託事業を廃止した» (x : «受託事業の廃止の事実») : Prop :=
  «指定受託機関» x.«受託機関» ∧ «受託事業» x.«廃止した事業» ∧ x.«事業を廃止した日».isSome = true

instance (x : «受託事業の廃止の事実») : Decidable («指定受託機関が受託事業を廃止した» x) := by
  unfold «指定受託機関が受託事業を廃止した»; infer_instance

/-- 第一項: 指定受託機関は、受託事業を廃止したときは、遅滞なく、その旨を経済産業大臣に届け出なければ
ならない。 -/
@[provision "35_7/1", term "受託事業の廃止の届出" paraphrase "受託事業を廃止したときは、遅滞なく、その旨を経済産業大臣に届け出なければならない" en "notification of discontinuance of trust business"]
def «受託事業の廃止届出義務» (x : «受託事業の廃止の事実») : Option Deadline :=
  if «指定受託機関が受託事業を廃止した» x then some .withoutDelay else none

/-- 第一項の義務を満たす: 廃止の日以後に、遅滞なく届け出た。 -/
@[provision "35_7/1"]
def «受託事業の廃止届出義務を満たす» (x : «受託事業の廃止の事実») : Prop :=
  ∀ d ∈ («受託事業の廃止届出義務» x).toList,
    ∃ f ∈ x.«廃止を届け出た日».toList,
      (∀ e ∈ x.«事業を廃止した日».toList, e ≤ f) ∧ d.metBy f x.«廃止を遅滞なく届け出た» = true

instance (x : «受託事業の廃止の事実») : Decidable («受託事業の廃止届出義務を満たす» x) := by
  unfold «受託事業の廃止届出義務を満たす»; infer_instance

/-- 第二項: 前項の規定による届出があつたときは、指定は、その効力を失う（基準日に届出の日が到来して
いる。）。 -/
@[provision "35_7/2", term "指定の失効" context "受託事業の廃止" paraphrase "指定は、その効力を失う" en "lapse of designation (discontinuance of trust business)"]
def «廃止の届出により指定が効力を失つた» («基準日» : Date) (x : «受託事業の廃止の事実») : Prop :=
  «指定受託機関が受託事業を廃止した» x ∧ ∃ f ∈ x.«廃止を届け出た日».toList, f ≤ «基準日»

instance («基準日» : Date) (x : «受託事業の廃止の事実») :
    Decidable («廃止の届出により指定が効力を失つた» «基準日» x) := by
  unfold «廃止の届出により指定が効力を失つた»; infer_instance

end «割賦販売法»
