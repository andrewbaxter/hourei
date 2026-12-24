import Horei
import Law.L323AC0000000120.Organs

/-!
# 経済産業省設置法 — 経済産業省の設置と長（第二条）: 経済産業大臣

The organ 経済産業大臣 (the head of the 経済産業省, named as the authority by
割賦販売法 and others) is declared here as a constant of
`«国家行政組織法».«行政機関»`, as is 経済産業省 itself. 第二条 (設置) is encoded
whole from the pinned snapshot: the establishment of the Ministry under
国家行政組織法 第三条第二項 (第一項) and its head, the Minister (第二項).
-/

open Horei

namespace «経済産業省設置法»

instrument "411AC0000000099" "411AC0000000099_20261211_507AC0000000067" "法律" "経済産業省設置法"

/-- 経済産業省。 -/
@[provision "2/1", term "経済産業省" en "Ministry of Economy, Trade and Industry"]
def «経済産業省» : Ref «国家行政組織法».«行政機関» := named% "経済産業省"

/-- 第二条第一項: 国家行政組織法第三条第二項の規定に基づいて、経済産業省を設置する。 -/
@[provision "2/1", term "国家行政組織法（昭和二十三年法律第百二十号）第三条第二項の規定に基づいて、経済産業省を設置する" en "the Ministry of Economy, Trade and Industry is established under Article 3(2) of the National Government Organization Act", entity]
structure «経済産業省の設置» where
  deriving Repr, DecidableEq

/-- 経済産業大臣（経済産業省の長）。 -/
@[provision "2/2", term "経済産業大臣" en "Minister of Economy, Trade and Industry"]
def «経済産業大臣» : Ref «国家行政組織法».«行政機関» := named% "経済産業大臣"

/-- 第二条第二項: 経済産業省の長は、経済産業大臣とする。 -/
@[provision "2/2", term "経済産業省の長は、経済産業大臣とする" en "the head of the Ministry of Economy, Trade and Industry is the Minister of Economy, Trade and Industry"]
def «経済産業省の長» (o : Ref «国家行政組織法».«行政機関») : Prop := o = «経済産業大臣»

instance (o : Ref «国家行政組織法».«行政機関») : Decidable («経済産業省の長» o) := by unfold «経済産業省の長»; infer_instance

end «経済産業省設置法»
