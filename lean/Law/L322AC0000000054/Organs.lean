import Horei
import Law.L323AC0000000120.Organs

/-!
# 私的独占の禁止及び公正取引の確保に関する法律 — 公正取引委員会: placeholder

独占禁止法 is not encoded yet and has no pinned snapshot. The organ 公正取引委員会 (to which 銀行法 第三十条 and
others require filings under 独占禁止法 第十六条) is declared here as a constant of `«国家行政組織法».«行政機関»`.
The article (第二十七条, 公正取引委員会の設置) has not been checked against a snapshot.
-/

open Horei

namespace «私的独占の禁止及び公正取引の確保に関する法律»

instrument "322AC0000000054" "" "法律" "私的独占の禁止及び公正取引の確保に関する法律"

/-- 公正取引委員会。 -/
@[provision "27", term "公正取引委員会" en "Japan Fair Trade Commission" status "external"]
def «公正取引委員会» : Ref «国家行政組織法».«行政機関» := named% "公正取引委員会"

end «私的独占の禁止及び公正取引の確保に関する法律»
