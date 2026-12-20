import Horei
import Law.L323AC0000000120.Organs

/-!
# 金融庁設置法 — 金融庁長官: placeholder

金融庁設置法 is not encoded yet and has no pinned snapshot. The organ 金融庁長官 (to
whom 銀行法 第五十九条 delegates the 内閣総理大臣's powers) is declared here as a
constant of `«国家行政組織法».«行政機関»`. The article (第二条, 金融庁の設置と長)
has not been checked against a snapshot.
-/

open Horei

namespace «金融庁設置法»

instrument "410AC0000000130" "" "法律" "金融庁設置法"

/-- 金融庁長官（金融庁の長）。 -/
@[provision "2", term "金融庁長官" en "Commissioner of the Financial Services Agency" status "external"]
def «金融庁長官» : Ref «国家行政組織法».«行政機関» := named% "金融庁長官"

end «金融庁設置法»
