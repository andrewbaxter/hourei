import Horei

/-!
# 割賦販売法 第三十五条の十七の七（登録簿の閲覧） — 経済産業大臣がクレジットカード番号等取扱契約締結事業者登録簿を一般の閲覧に供する義務

* 条件のない継続的な義務（`.continuing`）であり、満たしたか（登録簿を一般の閲覧に供しているか）は入力とする。
-/

open Horei

namespace «割賦販売法»

instrument "336AC0000000159" "336AC0000000159_20250601_504AC0000000068" "法律" "割賦販売法"

/-- 第三十五条の十七の七の判断に必要な事実。 -/
@[provision "35_17_7/1"]
structure «第三十五条の十七の七の事実» where
  /-- 経済産業大臣がクレジットカード番号等取扱契約締結事業者登録簿を一般の閲覧に供しているか。 -/
  «登録簿を一般の閲覧に供している» : Bool
  deriving Repr, DecidableEq
attribute [provision "35_17_7/1", term "登録簿を一般の閲覧に供している" paraphrase "クレジットカード番号等取扱契約締結事業者登録簿を一般の閲覧に供" en "the register is made available for public inspection"] «割賦販売法».«第三十五条の十七の七の事実».«登録簿を一般の閲覧に供している»

namespace «第三十五条の十七の七»

/-- 経済産業大臣は、クレジットカード番号等取扱契約締結事業者登録簿を一般の閲覧に供しなければならない（条件も
期限もない継続的な義務）。 -/
@[provision "35_17_7/1", term "登録簿の閲覧" paraphrase "クレジットカード番号等取扱契約締結事業者登録簿を一般の閲覧に供しなければならない" en "public inspection of the register"]
def «閲覧の義務» (_x : «第三十五条の十七の七の事実») : Option Deadline := some .continuing

/-- 閲覧の義務を満たす。 -/
@[provision "35_17_7/1"]
def «閲覧の義務を満たす» (x : «第三十五条の十七の七の事実») : Prop :=
  ∀ _d ∈ («閲覧の義務» x).toList, x.«登録簿を一般の閲覧に供している» = true

instance (x : «第三十五条の十七の七の事実») : Decidable («閲覧の義務を満たす» x) := by
  unfold «閲覧の義務を満たす»; infer_instance

end «第三十五条の十七の七»

end «割賦販売法»
