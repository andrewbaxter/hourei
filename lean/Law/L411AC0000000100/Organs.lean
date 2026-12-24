import Horei
import Law.L323AC0000000120.Organs

/-!
# 国土交通省設置法 — 国土交通省の設置と長（第二条）: 国土交通大臣

内閣府設置法 第四十四条第二項が総合事務局の事務の指揮監督をする者として名指す 国土交通大臣 を、国土交通省 とともに
`«国家行政組織法».«行政機関»` の定数として置く。第二条（設置）を固定した本文からそのまま符号化する: 国家行政組織法
第三条第二項に基づく国土交通省の設置（第一項）とその長（第二項）。
-/

open Horei

namespace «国土交通省設置法»

instrument "411AC0000000100" "411AC0000000100_20250626_430AC0000000061" "法律" "国土交通省設置法"

/-- 国土交通省。 -/
@[provision "2/1", term "国土交通省" en "Ministry of Land, Infrastructure, Transport and Tourism"]
def «国土交通省» : Ref «国家行政組織法».«行政機関» := named% "国土交通省"

/-- 第二条第一項: 国家行政組織法第三条第二項の規定に基づいて、国土交通省を設置する。 -/
@[provision "2/1", term "国家行政組織法（昭和二十三年法律第百二十号）第三条第二項の規定に基づいて、国土交通省を設置する" en "the Ministry of Land, Infrastructure, Transport and Tourism is established under Article 3(2) of the National Government Organization Act", entity]
structure «国土交通省の設置» where
  deriving Repr, DecidableEq

/-- 国土交通大臣（国土交通省の長）。 -/
@[provision "2/2", term "国土交通大臣" en "Minister of Land, Infrastructure, Transport and Tourism"]
def «国土交通大臣» : Ref «国家行政組織法».«行政機関» := named% "国土交通大臣"

/-- 第二条第二項: 国土交通省の長は、国土交通大臣とする。その行政機関が国土交通省の長であるか。 -/
@[provision "2/2", term "国土交通省の長は、国土交通大臣とする" en "the head of the Ministry of Land, Infrastructure, Transport and Tourism is the Minister of Land, Infrastructure, Transport and Tourism"]
def «国土交通省の長» (o : Ref «国家行政組織法».«行政機関») : Prop := o = «国土交通大臣»

instance (o : Ref «国家行政組織法».«行政機関») : Decidable («国土交通省の長» o) := by
  unfold «国土交通省の長»; infer_instance

end «国土交通省設置法»
