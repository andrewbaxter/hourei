import Horei
import Law.L323AC0000000120.Organs

/-!
# 内閣法 — 内閣総理大臣: placeholder

内閣法 is not encoded yet and has no pinned snapshot. The organ 内閣総理大臣, which
many instruments name as the one who acts (銀行法の登録、処分 …), is declared
here as a constant of `«国家行政組織法».«行政機関»`, so every instrument refers to
the same entity. The article (第二条, 内閣の組織) has not been checked against a
snapshot.
-/

open Horei

namespace «内閣法»

instrument "322AC0000000005" "" "法律" "内閣法"

/-- 内閣総理大臣。 -/
@[provision "2", term "内閣総理大臣" en "Prime Minister" status "external"]
def «内閣総理大臣» : Ref «国家行政組織法».«行政機関» := named% "内閣総理大臣"

end «内閣法»
