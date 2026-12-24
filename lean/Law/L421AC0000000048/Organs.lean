import Horei
import Law.L323AC0000000120.Organs

/-!
# 消費者庁及び消費者委員会設置法 — 消費者庁の設置と長（第二条）: 消費者庁長官

The organ 消費者庁長官 (to whom 割賦販売法 第四十八条 delegates powers) is declared
here as a constant of `«国家行政組織法».«行政機関»`, as is 消費者庁 itself. 第二条
(設置) is encoded whole from the pinned snapshot: the establishment of the
Agency as an external organ of the Cabinet Office (第一項) and its head, the
Commissioner (第二項).
-/

open Horei

namespace «消費者庁及び消費者委員会設置法»

instrument "421AC0000000048" "421AC0000000048_20240401_505AC0000000036" "法律" "消費者庁及び消費者委員会設置法"

/-- 消費者庁。 -/
@[provision "2/1", term "消費者庁" en "Consumer Affairs Agency"]
def «消費者庁» : Ref «国家行政組織法».«行政機関» := named% "消費者庁"

/-- 第二条第一項: 内閣府設置法第四十九条第三項の規定に基づいて、内閣府の外局として、消費者庁を設置する。 -/
@[provision "2/1", term "内閣府設置法（平成十一年法律第八十九号）第四十九条第三項の規定に基づいて、内閣府の外局として、消費者庁を設置する" en "the Consumer Affairs Agency is established as an external organ of the Cabinet Office under Article 49(3) of the Act for Establishment of the Cabinet Office", entity]
structure «消費者庁の設置» where
  deriving Repr, DecidableEq

/-- 消費者庁長官（消費者庁の長。以下「長官」）。 -/
@[provision "2/2", term "消費者庁長官（以下「長官」という" en "Commissioner of the Consumer Affairs Agency (hereinafter the Commissioner)"]
def «消費者庁長官» : Ref «国家行政組織法».«行政機関» := named% "消費者庁長官"

/-- 第二条第二項: 消費者庁の長は、消費者庁長官とする。 -/
@[provision "2/2", term "消費者庁の長は、消費者庁長官（以下「長官」という。）とする" en "the head of the Consumer Affairs Agency is the Commissioner of the Consumer Affairs Agency"]
def «消費者庁の長» (o : Ref «国家行政組織法».«行政機関») : Prop := o = «消費者庁長官»

instance (o : Ref «国家行政組織法».«行政機関») : Decidable («消費者庁の長» o) := by unfold «消費者庁の長»; infer_instance

end «消費者庁及び消費者委員会設置法»
