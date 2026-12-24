import Horei
import Law.L323AC0000000120.Organs

/-!
# 法務省設置法 — 法務省の設置と長（第二条）: 法務大臣

The organ 法務大臣 (named by 会社法 第九百四十六条 as applied by 銀行法) is declared
here as a constant of `«国家行政組織法».«行政機関»`, as is 法務省 itself. 第二条
(設置) is encoded whole from the pinned snapshot: the establishment of the
Ministry under 国家行政組織法 第三条第二項 (第一項) and its head, the Minister
(第二項).
-/

open Horei

namespace «法務省設置法»

instrument "411AC0000000093" "411AC0000000093_20260115_507AC0000000049" "法律" "法務省設置法"

/-- 法務省。 -/
@[provision "2/1", term "法務省" en "Ministry of Justice"]
def «法務省» : Ref «国家行政組織法».«行政機関» := named% "法務省"

/-- 第二条第一項: 国家行政組織法第三条第二項の規定に基づいて、法務省を設置する。 -/
@[provision "2/1", term "国家行政組織法（昭和二十三年法律第百二十号）第三条第二項の規定に基づいて、法務省を設置する" en "the Ministry of Justice is established under Article 3(2) of the National Government Organization Act", entity]
structure «法務省の設置» where
  deriving Repr, DecidableEq

/-- 法務大臣（法務省の長）。 -/
@[provision "2/2", term "法務大臣" en "Minister of Justice"]
def «法務大臣» : Ref «国家行政組織法».«行政機関» := named% "法務大臣"

/-- 第二条第二項: 法務省の長は、法務大臣とする。 -/
@[provision "2/2", term "法務省の長は、法務大臣とする" en "the head of the Ministry of Justice is the Minister of Justice"]
def «法務省の長» (o : Ref «国家行政組織法».«行政機関») : Prop := o = «法務大臣»

instance (o : Ref «国家行政組織法».«行政機関») : Decidable («法務省の長» o) := by unfold «法務省の長»; infer_instance

end «法務省設置法»
