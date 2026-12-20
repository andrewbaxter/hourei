import Horei
import Law.L129AC0000000089.Persons

/-!
# 国家行政組織法 — 行政機関: placeholder

国家行政組織法 is not encoded yet and has no pinned snapshot (the instrument
below has an empty revision). This module declares the kind of entity other
instruments refer to when they name an organ that acts, decides or receives
(「内閣総理大臣は、…登録を拒否しなければならない」): `«行政機関»`. An organ is
not a person (`«民法».«人»`): the legal person behind it is 国 or a 地方公共団体.
The organs a statute names are constants of this kind (`named%`), declared in
the module of the law that establishes them; which organ exercises a power in
a case is decided by the rules on competence (権限の委任), not by the form.

The article number (第三条, 国の行政機関の組織) names where the kind is governed;
it has not been checked against a snapshot.
-/

open Horei

namespace «国家行政組織法»

instrument "323AC0000000120" "" "法律" "国家行政組織法"

/-- 行政機関: 国又は地方公共団体の機関であつて、法令の定める権限を行使し、又は義務を負うもの（内閣総理大臣、
金融庁長官、財務局長 …）。この種の実体は人（`«民法».«人»`）ではない。 -/
@[provision "3", entity, term "行政機関" en "administrative organ" status "external"]
structure «行政機関» where
  deriving Repr, DecidableEq


/-- 行政機関の職員に関する事実。「当該職員」に課される義務（身分を示す証明書の携帯・提示 …）は、その職員（人）が負う。 -/
@[provision "3", situation]
structure «行政機関の職員の事実» where
  /-- その者（人）がその行政機関の職員であるか。 -/
  «職員である» : («職員» : Ref «民法».«人») → («行政機関» : Ref «行政機関») → Bool := fun _ _ => false

end «国家行政組織法»
