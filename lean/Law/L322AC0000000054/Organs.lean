import Horei
import Law.L322AC0000000005.Organs
import Law.L323AC0000000120.Organs

/-!
# 私的独占の禁止及び公正取引の確保に関する法律 — 公正取引委員会（第二十七条）

The organ 公正取引委員会 (to which 銀行法 第三十条 and others require filings under
独占禁止法 第十六条) is declared here as a constant of `«国家行政組織法».«行政機関»`.
第二十七条 (公正取引委員会の設置) is encoded whole from the pinned snapshot: its
establishment under 内閣府設置法 第四十九条第三項 with the task of attaining the
purpose of 第一条 (第一項), and its being under the jurisdiction of the Prime
Minister (第二項, `«内閣法».«内閣総理大臣»`).
-/

open Horei

namespace «私的独占の禁止及び公正取引の確保に関する法律»

instrument "322AC0000000054" "322AC0000000054_20260521_505AC0000000063" "法律" "私的独占の禁止及び公正取引の確保に関する法律"

/-- 公正取引委員会。 -/
@[provision "27/1", term "公正取引委員会" en "Japan Fair Trade Commission"]
def «公正取引委員会» : Ref «国家行政組織法».«行政機関» := named% "公正取引委員会"

/-- 第二十七条第一項: 内閣府設置法第四十九条第三項の規定に基づいて、第一条の目的を達成することを任務とする公正取引委員会を置く。 -/
@[provision "27/1", term "内閣府設置法（平成十一年法律第八十九号）第四十九条第三項の規定に基づいて、第一条の目的を達成することを任務とする公正取引委員会を置く" en "the Fair Trade Commission, whose task is to attain the purpose of Article 1, is established under Article 49(3) of the Act for Establishment of the Cabinet Office", entity]
structure «公正取引委員会の設置» where
  deriving Repr, DecidableEq

/-- 第二十七条第二項: 公正取引委員会は、内閣総理大臣の所轄に属する。 -/
@[provision "27/2", term "公正取引委員会は、内閣総理大臣の所轄に属する" en "the Fair Trade Commission is under the jurisdiction of the Prime Minister"]
def «公正取引委員会の所轄» (o : Ref «国家行政組織法».«行政機関») : Prop := o = «内閣法».«内閣総理大臣»

instance (o : Ref «国家行政組織法».«行政機関») : Decidable («公正取引委員会の所轄» o) := by
  unfold «公正取引委員会の所轄»; infer_instance

end «私的独占の禁止及び公正取引の確保に関する法律»
