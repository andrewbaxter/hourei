import Horei
import Law.L323AC0000000120.Organs

/-!
# 法務省設置法 — 法務大臣: placeholder

法務省設置法 is not encoded yet and has no pinned snapshot. The organ 法務大臣 (named by 会社法 第九百四十六条 as
applied by 銀行法) is declared here as a constant of `«国家行政組織法».«行政機関»`. The article (第二条, 法務省の
設置) has not been checked against a snapshot.
-/

open Horei

namespace «法務省設置法»

instrument "411AC0000000093" "" "法律" "法務省設置法"

/-- 法務大臣（法務省の長）。 -/
@[provision "2", term "法務大臣" en "Minister of Justice" status "external"]
def «法務大臣» : Ref «国家行政組織法».«行政機関» := named% "法務大臣"

end «法務省設置法»
