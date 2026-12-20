import Horei

/-!
# 裁判所法 — 裁判所: placeholder

裁判所法 is not encoded yet and has no pinned snapshot. A court is neither a person (`«民法».«人»`) nor an
administrative organ (`«国家行政組織法».«行政機関»`): it is its own kind, `«裁判所»`. Duties a court owes, or that
are owed to a court, are `Duty «民法».«人» «裁判所»`. The article (第二条, 下級裁判所) has not been checked against
a snapshot.
-/

open Horei

namespace «裁判所法»

instrument "322AC0000000059" "" "法律" "裁判所法"

/-- 裁判所（最高裁判所及び下級裁判所）。 -/
@[provision "2", entity, term "裁判所" en "court" status "external"]
structure «裁判所» where
  deriving Repr, DecidableEq

end «裁判所法»
