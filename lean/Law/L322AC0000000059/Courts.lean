import Horei

/-!
# 裁判所法 — 裁判所（第一条）

A court is neither a person (`«民法».«人»`) nor an administrative organ
(`«国家行政組織法».«行政機関»`): it is its own kind, `«裁判所»`, the 「最高裁判所及び
下級裁判所」 of 第一条. Duties a court owes, or that are owed to a court, are
`Duty «民法».«人» «裁判所»`. 第一条 (この法律の趣旨) is encoded from the pinned
snapshot.
-/

open Horei

namespace «裁判所法»

instrument "322AC0000000059" "322AC0000000059_20260521_505AC0000000053" "法律" "裁判所法"

/-- 裁判所（日本国憲法に定める最高裁判所及び下級裁判所）。 -/
@[provision "1/1", entity, term "最高裁判所及び下級裁判所" en "the Supreme Court and the lower courts (a court)"]
structure «裁判所» where
  deriving Repr, DecidableEq

/-- 第一条: 日本国憲法に定める最高裁判所及び下級裁判所については、この法律の定めるところによる。 -/
@[provision "1/1", term "日本国憲法に定める最高裁判所及び下級裁判所については、この法律の定めるところによる" en "the Supreme Court and the lower courts provided for in the Constitution of Japan are as provided for by this Act", entity]
structure «この法律の趣旨» where
  deriving Repr, DecidableEq

end «裁判所法»
