import Horei
import Law.L336AC0000000159.Art35_17_2

/-!
# 割賦販売法 第三十五条の十七の十四（廃止の届出） — クレジットカード番号等取扱契約締結事業者が業務を廃止したときの届出

* 義務者はクレジットカード番号等取扱契約締結事業者（`«クレジットカード番号等取扱契約締結事業者»`）。
* 業務を廃止したか、届出をしたかは `«第三十五条の十七の十四の事実»` で問う（第三十五条の十七の十二第一項第二号が
  同じ構造を用いる。）。届出をしたときだけ、遅滞なく届け出たか（不確定概念、`status "open"`）を問う。
-/

open Horei

namespace «割賦販売法»

instrument "336AC0000000159" "336AC0000000159_20250601_504AC0000000068" "法律" "割賦販売法"

/-- 廃止の届出をしたか、したときはそれが遅滞なくされたか。 -/
@[provision "35_17_14/1"]
inductive «第三十五条の十七の十四の届出» where
  /-- 届出をしていない。 -/
  | «届出なし»
  /-- 経済産業大臣に届出をした。 -/
  | «届出あり» («遅滞なく届け出た» : Bool)
  deriving Repr, DecidableEq

/-- 第三十五条の十七の十四の判断に必要な、業務の廃止と届出に関する事実（事業者は各定義の別の引数）。 -/
@[provision "35_17_14/1"]
structure «第三十五条の十七の十四の事実» where
  /-- クレジットカード番号等取扱契約の締結に係る業務を廃止したか。 -/
  «クレジットカード番号等取扱契約の締結に係る業務を廃止した» : Bool
  /-- 廃止の届出。 -/
  «廃止の届出» : «第三十五条の十七の十四の届出»
  deriving Repr, DecidableEq
attribute [provision "35_17_14/1", term "クレジットカード番号等取扱契約の締結に係る業務を廃止した" en "has discontinued the business of concluding credit card number handling contracts"] «割賦販売法».«第三十五条の十七の十四の事実».«クレジットカード番号等取扱契約の締結に係る業務を廃止した»
attribute [provision "35_17_14/1", term "廃止の届出" paraphrase "その旨を経済産業大臣に届け出" en "notification of discontinuance"] «割賦販売法».«第三十五条の十七の十四の事実».«廃止の届出»

namespace «第三十五条の十七の十四»

/-- 「遅滞なく」届け出た。不確定概念であり、満たしたかは入力とする。届出をしていなければ満たさない。 -/
@[provision "35_17_14/1", term "遅滞なく" en "without delay" status "open"]
def «遅滞なく届け出た» (n : «第三十五条の十七の十四の届出») : Prop :=
  match n with
  | .«届出なし» => False
  | .«届出あり» b => b = true

instance (n : «第三十五条の十七の十四の届出») : Decidable («遅滞なく届け出た» n) := by
  unfold «遅滞なく届け出た»; split <;> infer_instance

/-- クレジットカード番号等取扱契約締結事業者は、クレジットカード番号等取扱契約の締結に係る業務を廃止したときは、
遅滞なく、その旨を経済産業大臣に届け出なければならない。 -/
@[provision "35_17_14/1", term "廃止の届出" paraphrase "その旨を経済産業大臣に届け出なければならない" en "notification of discontinuance"]
def «廃止の届出の義務» (p : «第三十五条の十七の二の者») (x : «第三十五条の十七の十四の事実») : Option Deadline :=
  if «クレジットカード番号等取扱契約締結事業者» p ∧
      x.«クレジットカード番号等取扱契約の締結に係る業務を廃止した» = true
  then some .withoutDelay else none

/-- 廃止の届出の義務を満たす（義務が生じているときは、遅滞なく届け出た。）。 -/
@[provision "35_17_14/1"]
def «廃止の届出の義務を満たす» (p : «第三十五条の十七の二の者») (x : «第三十五条の十七の十四の事実») : Prop :=
  ∀ _d ∈ («廃止の届出の義務» p x).toList, «遅滞なく届け出た» x.«廃止の届出»

instance (p : «第三十五条の十七の二の者») (x : «第三十五条の十七の十四の事実») :
    Decidable («廃止の届出の義務を満たす» p x) := by
  unfold «廃止の届出の義務を満たす»; infer_instance

end «第三十五条の十七の十四»

end «割賦販売法»
