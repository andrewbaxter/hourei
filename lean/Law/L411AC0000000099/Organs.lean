import Horei
import Law.L323AC0000000120.Organs

/-!
# 経済産業省設置法 — 経済産業大臣: placeholder

経済産業省設置法 is not encoded yet and has no pinned snapshot. The organ 経済産業大臣 (the head of the
経済産業省, named as the authority by 割賦販売法 and others) is declared here as a constant of
`«国家行政組織法».«行政機関»`. The article (第二条, 経済産業省の設置) has not been checked against a snapshot.
-/

open Horei

namespace «経済産業省設置法»

instrument "411AC0000000099" "" "法律" "経済産業省設置法"

/-- 経済産業大臣（経済産業省の長）。 -/
@[provision "2", term "経済産業大臣" en "Minister of Economy, Trade and Industry" status "external"]
def «経済産業大臣» : Ref «国家行政組織法».«行政機関» := named% "経済産業大臣"

end «経済産業省設置法»
