import Horei
import Law.L323AC0000000120.Organs

/-!
# 消費者庁及び消費者委員会設置法 — 消費者庁長官: placeholder

The law is not encoded yet and has no pinned snapshot. The organ 消費者庁長官 (to whom 割賦販売法 第四十八条
delegates powers) is declared here as a constant of `«国家行政組織法».«行政機関»`. The article (第二条, 消費者庁の
設置) has not been checked against a snapshot.
-/

open Horei

namespace «消費者庁及び消費者委員会設置法»

instrument "421AC0000000048" "" "法律" "消費者庁及び消費者委員会設置法"

/-- 消費者庁長官（消費者庁の長）。 -/
@[provision "2", term "消費者庁長官" en "Commissioner of the Consumer Affairs Agency" status "external"]
def «消費者庁長官» : Ref «国家行政組織法».«行政機関» := named% "消費者庁長官"

end «消費者庁及び消費者委員会設置法»
