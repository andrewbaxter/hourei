import Horei
import Law.L323AC0000000120.Organs

/-!
# 割賦販売法 第三十九条の四（関係行政機関への照会等） — 経済産業大臣の関係行政機関等への照会・協力の求め

経済産業大臣は、第三十九条の二に規定するもののほか、この法律の規定に基づく事務に関し、関係行政機関
又は関係地方公共団体に対し、照会し、又は協力を求めることができる。

関係による符号化（`Horei.Relation`）:
* 一の照会又は協力の求めは実体（`«第三十九条の四の照会等»`）であり、それをした行政機関
  （`«照会等をした行政機関»`）、関係行政機関又は関係地方公共団体に対してしたものであるか及び
  この法律の規定に基づく事務に関するものであるかを、その照会等についての事実（`«第三十九条の四の照会等の事実»`）
  として問う。
* 本条が名指す経済産業大臣は行政機関（`«国家行政組織法».«行政機関»`）の定数（`named% "経済産業大臣"`）とし、
  本条で宣言する（経済産業省設置法は符号化されていない。）。本条の権限は経済産業大臣のものであり、照会等を
  したのが経済産業大臣であることを要件とする。第四十八条（権限の委任）は未移行であり、その移行の際に、委任を
  受けた行政機関による照会等をどう扱うかを同条が定める。
* 「第三十九条の二に規定するもののほか」は、同条（警察庁長官の意見聴取）による場合を妨げない旨を
  述べるだけで、本条の要件を限定しない。その語句は照会等をした行政機関の事実の範囲に含める。
* 本条は経済産業大臣の権限（「できる」）を定めるだけで義務を課さないので、義務（`Duty`）は置かない。
-/

open Horei

namespace «割賦販売法»

instrument "336AC0000000159" "336AC0000000159_20250601_504AC0000000068" "法律" "割賦販売法"

/-! ## 第三十九条の四 -/

/-- 第三十九条の四: 経済産業大臣。 -/
@[provision "39_4/1", term "経済産業大臣" en "Minister of Economy, Trade and Industry"]
def «経済産業大臣» : Ref «国家行政組織法».«行政機関» := named% "経済産業大臣"

/-- 第三十九条の四: 一の照会又は協力の求め。 -/
@[provision "39_4/1", term "照会し、又は協力を求める" en "make an inquiry or request cooperation", entity]
structure «第三十九条の四の照会等» where
  deriving Repr, DecidableEq

/-- 第三十九条の四: 照会又は協力の求めに関する事実。 -/
@[provision "39_4/1", situation]
structure «第三十九条の四の照会等の事実» where
  /-- その照会又は協力の求めをした行政機関（「経済産業大臣は、…照会し、又は協力を求める」）。 -/
  «照会等をした行政機関» : Ref «第三十九条の四の照会等» → Ref «国家行政組織法».«行政機関»
  /-- 関係行政機関又は関係地方公共団体に対してしたものであるか。 -/
  «関係行政機関又は関係地方公共団体に対し» : Ref «第三十九条の四の照会等» → Bool
  /-- この法律の規定に基づく事務に関するものであるか。 -/
  «この法律の規定に基づく事務に関し» : Ref «第三十九条の四の照会等» → Bool
attribute [provision "39_4/1", term "経済産業大臣は、第三十九条の二に規定するもののほか、この法律の規定に基づく事務に関し、関係行政機関又は関係地方公共団体に対し、照会し、又は協力を求める" en "the Minister of Economy, Trade and Industry, in addition to what is provided in Article 39-2, makes, in connection with affairs under this Act, inquiries to or requests cooperation from relevant administrative organs or relevant local public bodies"] «割賦販売法».«第三十九条の四の照会等の事実».«照会等をした行政機関»
attribute [provision "39_4/1", term "関係行政機関又は関係地方公共団体に対し" en "to relevant administrative organs or relevant local public bodies"] «割賦販売法».«第三十九条の四の照会等の事実».«関係行政機関又は関係地方公共団体に対し»
attribute [provision "39_4/1", term "この法律の規定に基づく事務に関し" en "in connection with affairs under the provisions of this Act"] «割賦販売法».«第三十九条の四の照会等の事実».«この法律の規定に基づく事務に関し»

/-- 第三十九条の四: 経済産業大臣は、第三十九条の二に規定するもののほか、この法律の規定に基づく事務に
関し、関係行政機関又は関係地方公共団体に対し、照会し、又は協力を求めることができる。 -/
@[provision "39_4/1", term "経済産業大臣は、第三十九条の二に規定するもののほか、この法律の規定に基づく事務に関し、関係行政機関又は関係地方公共団体に対し、照会し、又は協力を求めることができる" en "the Minister of Economy, Trade and Industry may, in addition to what is provided in Article 39-2, make inquiries to or request cooperation from relevant administrative organs or relevant local public bodies in connection with affairs under the provisions of this Act"]
def «第三十九条の四_照会し又は協力を求めることができる» (w : «第三十九条の四の照会等の事実»)
    («照会等» : Ref «第三十九条の四の照会等») : Prop :=
  w.«照会等をした行政機関» «照会等» = «経済産業大臣» ∧
  w.«この法律の規定に基づく事務に関し» «照会等» = true ∧
  w.«関係行政機関又は関係地方公共団体に対し» «照会等» = true

instance (w : «第三十九条の四の照会等の事実») (x : Ref «第三十九条の四の照会等») :
    Decidable («第三十九条の四_照会し又は協力を求めることができる» w x) := by
  unfold «第三十九条の四_照会し又は協力を求めることができる»; infer_instance

end «割賦販売法»
