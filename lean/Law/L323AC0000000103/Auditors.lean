import Horei
import Law.L129AC0000000089.Persons

/-!
# 公認会計士法 — 公認会計士・外国公認会計士・監査法人: placeholder

公認会計士法 is not encoded yet. Other instruments require documents audited or
certified by a 公認会計士 (including a 外国公認会計士) or a 監査法人 without defining
them. The terms are declared here, as `status "external"` definitions over the facts
of one `«監査人»`; a rule elsewhere takes a `«公認会計士法».«監査人»` and calls these,
never holding a "公認会計士である" input of its own. When 公認会計士法 is encoded the
bodies become the real definitions.
-/

open Horei

namespace «公認会計士法»

instrument "323AC0000000103" "" "法律" "公認会計士法"

/-- 監査又は証明をする者の資格の別。 -/
@[provision "17"]
inductive «監査人の資格» where
  /-- 第十七条の登録を受けた公認会計士。 -/
  | «公認会計士»
  /-- 第十六条の二第五項に規定する外国公認会計士（同条第一項の登録を受けた者）。 -/
  | «外国公認会計士»
  /-- 第一条の三第三項に規定する監査法人。 -/
  | «監査法人»
  /-- いずれにも当たらない者。 -/
  | «その他»
  deriving Repr, DecidableEq

/-- 書類の監査又は証明をした一の者に関する事実。 -/
@[provision "17"]
structure «監査人» where
  /-- 公認会計士、外国公認会計士、監査法人の別。 -/
  «資格» : «監査人の資格»
  deriving Repr, DecidableEq

/-- 公認会計士（第十七条の登録を受けた者）である。外国公認会計士を含まない。 -/
@[provision "17", term "公認会計士" en "certified public accountant" status "external"]
def «公認会計士» (a : «監査人») : Prop := a.«資格» = .«公認会計士»

instance (a : «監査人») : Decidable («公認会計士» a) := by unfold «公認会計士»; infer_instance

/-- 第十六条の二第五項: 外国公認会計士である。 -/
@[provision "16_2/5", term "外国公認会計士" en "foreign certified public accountant" status "external"]
def «外国公認会計士» (a : «監査人») : Prop := a.«資格» = .«外国公認会計士»

instance (a : «監査人») : Decidable («外国公認会計士» a) := by
  unfold «外国公認会計士»; infer_instance

/-- 第一条の三第三項: 監査法人である。 -/
@[provision "1_3/3", term "監査法人" en "audit firm" status "external"]
def «監査法人» (a : «監査人») : Prop := a.«資格» = .«監査法人»

instance (a : «監査人») : Decidable («監査法人» a) := by unfold «監査法人»; infer_instance

/-- 公認会計士（外国公認会計士を含む。）又は監査法人である。 -/
@[provision "17", term "公認会計士（外国公認会計士を含む。）又は監査法人"
    en "CPA (including foreign CPA) or audit firm" status "external"]
def «公認会計士又は監査法人» (a : «監査人») : Prop :=
  «公認会計士» a ∨ «外国公認会計士» a ∨ «監査法人» a

instance (a : «監査人») : Decidable («公認会計士又は監査法人» a) := by
  unfold «公認会計士又は監査法人»; infer_instance


/-- 監査人に関する事実（人ごと）。他の法令の規律は、ある者の監査人としての資格をこの状況で問い、自らは問わない。 -/
@[provision "2", situation]
structure «監査人の事実» where
  /-- その者の監査人としての資格（公認会計士、外国公認会計士、監査法人又はそのいずれでもない。）。 -/
  «監査人としての事実» : Ref «民法».«人» → «監査人»

end «公認会計士法»
