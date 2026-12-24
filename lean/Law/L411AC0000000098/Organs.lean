import Horei
import Law.L323AC0000000120.Organs

/-!
# 農林水産省設置法 — 農林水産省の設置と長（第二条）: 農林水産大臣

内閣府設置法 第四十四条第二項が総合事務局の事務の指揮監督をする者として名指す 農林水産大臣 を、農林水産省 とともに
`«国家行政組織法».«行政機関»` の定数として置く。第二条（設置）を固定した本文からそのまま符号化する: 国家行政組織法
第三条第二項に基づく農林水産省の設置（第一項）とその長（第二項）。
-/

open Horei

namespace «農林水産省設置法»

instrument "411AC0000000098" "411AC0000000098_20250331_507AC1000000010" "法律" "農林水産省設置法"

/-- 農林水産省。 -/
@[provision "2/1", term "農林水産省" en "Ministry of Agriculture, Forestry and Fisheries"]
def «農林水産省» : Ref «国家行政組織法».«行政機関» := named% "農林水産省"

/-- 第二条第一項: 国家行政組織法第三条第二項の規定に基づいて、農林水産省を設置する。 -/
@[provision "2/1", term "国家行政組織法（昭和二十三年法律第百二十号）第三条第二項の規定に基づいて、農林水産省を設置する" en "the Ministry of Agriculture, Forestry and Fisheries is established under Article 3(2) of the National Government Organization Act", entity]
structure «農林水産省の設置» where
  deriving Repr, DecidableEq

/-- 農林水産大臣（農林水産省の長）。 -/
@[provision "2/2", term "農林水産大臣" en "Minister of Agriculture, Forestry and Fisheries"]
def «農林水産大臣» : Ref «国家行政組織法».«行政機関» := named% "農林水産大臣"

/-- 第二条第二項: 農林水産省の長は、農林水産大臣とする。その行政機関が農林水産省の長であるか。 -/
@[provision "2/2", term "農林水産省の長は、農林水産大臣とする" en "the head of the Ministry of Agriculture, Forestry and Fisheries is the Minister of Agriculture, Forestry and Fisheries"]
def «農林水産省の長» (o : Ref «国家行政組織法».«行政機関») : Prop := o = «農林水産大臣»

instance (o : Ref «国家行政組織法».«行政機関») : Decidable («農林水産省の長» o) := by
  unfold «農林水産省の長»; infer_instance

end «農林水産省設置法»
