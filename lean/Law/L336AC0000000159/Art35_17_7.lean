import Horei
import Law.L129AC0000000089.Persons
import Law.L323AC0000000120.Organs

/-!
# 割賦販売法 第三十五条の十七の七（登録簿の閲覧） — 経済産業大臣がクレジットカード番号等取扱契約締結事業者登録簿を一般の閲覧に供する義務

* 条件のない継続的な義務（`.continuing`）であり、満たしたか（登録簿を一般の閲覧に供しているか）は入力とする。

関係による符号化（`Horei.Relation`）:
* 本条が名指す経済産業大臣は行政機関（`«国家行政組織法».«行政機関»`）の定数（`named%`）とし、本条で宣言する
  （経済産業省設置法は符号化されていない。）。義務を負うのはこの機関であり、一般の閲覧は特定の者に対して負う
  ものではない（`owedTo := .none`）。権限の委任の規定（第五十二条等）は移行されておらず、本条は参照しない。
* 登録簿を一般の閲覧に供しているかは、行政機関についての事実（`«登録簿を一般の閲覧に供している»`）として
  問い、義務を満たすかは経済産業大臣についてこれを読む。
-/

open Horei

namespace «割賦販売法»

instrument "336AC0000000159" "336AC0000000159_20250601_504AC0000000068" "法律" "割賦販売法"

namespace «第三十五条の十七の七»

/-- 経済産業大臣（クレジットカード番号等取扱契約締結事業者登録簿を一般の閲覧に供する行政機関）。 -/
@[provision "35_17_7/1", term "経済産業大臣" en "Minister of Economy, Trade and Industry"]
def «経済産業大臣» : Ref «国家行政組織法».«行政機関» := named% "経済産業大臣"

end «第三十五条の十七の七»

/-- 第三十五条の十七の七の判断に必要な事実。 -/
@[provision "35_17_7/1", situation]
structure «第三十五条の十七の七の事実» where
  /-- その行政機関がクレジットカード番号等取扱契約締結事業者登録簿を一般の閲覧に供しているか。 -/
  «登録簿を一般の閲覧に供している» : Ref «国家行政組織法».«行政機関» → Bool
attribute [provision "35_17_7/1", term "一般の閲覧に供し" en "makes (the register) available for public inspection"] «割賦販売法».«第三十五条の十七の七の事実».«登録簿を一般の閲覧に供している»

namespace «第三十五条の十七の七»

/-- 経済産業大臣は、クレジットカード番号等取扱契約締結事業者登録簿を一般の閲覧に供しなければならない（条件も
期限もない継続的な義務。経済産業大臣が負い、特定の者に対して負うものではない。）。 -/
@[provision "35_17_7/1", term "経済産業大臣は、クレジットカード番号等取扱契約締結事業者登録簿を一般の閲覧に供しなければならない" en "the Minister of Economy, Trade and Industry shall make the register of credit card number handling contract concluding business operators available for public inspection"]
def «閲覧の義務» (_w : «第三十五条の十七の七の事実») : Option (Duty «民法».«人» «国家行政組織法».«行政機関») :=
  some { obligor := .organ «経済産業大臣», owedTo := .none, deadline := .continuing }

/-- 閲覧の義務を満たす: 経済産業大臣が登録簿を一般の閲覧に供している。 -/
@[provision "35_17_7/1"]
def «閲覧の義務を満たす» (w : «第三十五条の十七の七の事実») : Prop :=
  ∀ _d ∈ («閲覧の義務» w).toList, w.«登録簿を一般の閲覧に供している» «経済産業大臣» = true

instance (w : «第三十五条の十七の七の事実») : Decidable («閲覧の義務を満たす» w) := by
  unfold «閲覧の義務を満たす»; infer_instance

end «第三十五条の十七の七»

end «割賦販売法»
