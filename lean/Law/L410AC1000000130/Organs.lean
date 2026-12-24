import Horei
import Law.L323AC0000000120.Organs

/-!
# 金融庁設置法 — 金融庁の設置と長（第二条）: 金融庁長官

The organ 金融庁長官 (to whom 銀行法 第五十九条 delegates the 内閣総理大臣's powers)
is declared here as a constant of `«国家行政組織法».«行政機関»`, as is 金融庁 itself.
第二条 (設置) is encoded whole from the pinned snapshot: the establishment of the
Agency as an external organ of the Cabinet Office (第一項) and its head, the
Commissioner (第二項).
-/

open Horei

namespace «金融庁設置法»

instrument "410AC1000000130" "410AC1000000130_20260723_508AC0000000064" "法律" "金融庁設置法"

/-- 金融庁。 -/
@[provision "2/1", term "金融庁" en "Financial Services Agency"]
def «金融庁» : Ref «国家行政組織法».«行政機関» := named% "金融庁"

/-- 第二条第一項: 内閣府設置法第四十九条第三項の規定に基づいて、内閣府の外局として、金融庁を設置する。 -/
@[provision "2/1", term "内閣府設置法（平成十一年法律第八十九号）第四十九条第三項の規定に基づいて、内閣府の外局として、金融庁を設置する" en "the Financial Services Agency is established as an external organ of the Cabinet Office under Article 49(3) of the Act for Establishment of the Cabinet Office", entity]
structure «金融庁の設置» where
  deriving Repr, DecidableEq

/-- 金融庁長官（金融庁の長。以下「長官」）。 -/
@[provision "2/2", term "金融庁長官（以下「長官」という" en "Commissioner of the Financial Services Agency (hereinafter the Commissioner)"]
def «金融庁長官» : Ref «国家行政組織法».«行政機関» := named% "金融庁長官"

/-- 第二条第二項: 金融庁の長は、金融庁長官とする。 -/
@[provision "2/2", term "金融庁の長は、金融庁長官（以下「長官」という。）とする" en "the head of the Financial Services Agency is the Commissioner of the Financial Services Agency"]
def «金融庁の長» (o : Ref «国家行政組織法».«行政機関») : Prop := o = «金融庁長官»

instance (o : Ref «国家行政組織法».«行政機関») : Decidable («金融庁の長» o) := by unfold «金融庁の長»; infer_instance

end «金融庁設置法»
