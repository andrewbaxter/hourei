import Horei

/-!
# 民法 — 法定利率: placeholder

民法 is not encoded yet and has no pinned snapshot (the instrument below has an
empty revision). Other instruments use the 法定利率 (民法 第四百四条) without
defining it — 割賦販売法 第六条・第三十条の三・第三十五条の三の十八 cap damages at
an amount plus 「これに対する法定利率による遅延損害金」. The term is declared here,
where its encoding belongs, as a `status "external"` definition over one input,
like the terms in `Persons.lean`.

When 民法 第四百四条 is encoded (年三パーセント, revised every three years by
法務省令 from the 基準割合), `«法定利率の判定»` gains the facts it decides on
(the first moment the 利息 arises, the 期) and the body below becomes the real
definition; every rule that calls `«民法».«法定利率»` then asks the finer
questions without being edited.

The article number has not been checked against a snapshot.
-/

open Horei

namespace «民法»

instrument "129AC0000000089" "" "法律" "民法"

/-- 法定利率を定めるための事実（民法第四百四条）。民法が符号化されるまでは、その時点の
法定利率（年利）を入力とする。 -/
@[provision "404"]
structure «法定利率の判定» where
  /-- 利息が生じた最初の時点（遅延損害金にあつては債務者が遅滞の責任を負つた最初の時点。
  民法第四百十九条第一項）における法定利率（年利。例えば三パーセントは `0.03`）。 -/
  «その時点の法定利率» : Rat
  deriving Repr, DecidableEq

/-- 法定利率（年利）。 -/
@[provision "404", term "法定利率" en "statutory interest rate" status "external"]
def «法定利率» (x : «法定利率の判定») : Rat := x.«その時点の法定利率»

end «民法»
