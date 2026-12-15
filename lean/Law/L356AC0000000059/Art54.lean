import Horei

/-! # 銀行法 第五十四条（認可等の条件）

第一項（内閣総理大臣が認可、承認又は認定に条件を付し、及び変更する権限）と
第二項（その条件は必要最小限のものでなければならないという制約）を符号化する。
「認可等の趣旨に照らして」「確実な実施を図るため必要最小限」は不確定概念であり、
入力とする。 -/

open Horei

namespace «銀行法»


instrument "356AC0000000059" "356AC0000000059_20260812_508AC0000000064" "法律" "銀行法"

/-! ## 第五十四条（認可等の条件） -/

/-- 第一項: 内閣総理大臣が条件を付し、又は変更しようとする処分の種類。 -/
@[provision "54/1"]
inductive «処分の種類» where
  /-- この法律の規定による認可。 -/
  | «この法律の規定による認可»
  /-- この法律の規定による承認。 -/
  | «この法律の規定による承認»
  /-- この法律の規定による認定。 -/
  | «この法律の規定による認定»
  /-- その他の処分（この法律の規定によらない認可等を含む。）。 -/
  | «その他の処分»
  deriving Repr, DecidableEq

/-- 第五十四条の判断に必要な、内閣総理大臣が処分に付し、又は変更した一つの条件に関する事実。 -/
@[provision "54"]
structure «処分に付する条件» where
  /-- 第一項: 条件を付し、又は変更する対象の処分の種類。 -/
  «処分の種類» : «処分の種類»
  /-- 第二項: 条件が認可等の趣旨に照らして必要最小限のものであるか（不確定概念）。 -/
  «認可等の趣旨に照らして必要最小限» : Bool
  /-- 第二項: 条件が認可等に係る事項の確実な実施を図るため必要最小限のものであるか（不確定概念）。 -/
  «確実な実施を図るため必要最小限» : Bool
  deriving Repr, DecidableEq
attribute [provision "54/1", term "認可、承認又は認定" en "authorization, approval or certification"] «銀行法».«処分に付する条件».«処分の種類»

/-- 第一項: この法律の規定による認可、承認又は認定（「認可等」）である。 -/
@[provision "54/1", term "認可等" en "authorization, approval or certification under this Act"]
def «認可等» (x : «処分に付する条件») : Prop :=
  x.«処分の種類» ∈ [«処分の種類».«この法律の規定による認可»,
    «処分の種類».«この法律の規定による承認», «処分の種類».«この法律の規定による認定»]

instance (x : «処分に付する条件») : Decidable («認可等» x) := by
  unfold «認可等»; infer_instance

/-- 第一項: 内閣総理大臣は、認可等に条件を付し、及びこれを変更することができる。
条件を付し又は変更する権限が第一項により与えられている。 -/
@[provision "54/1", term "条件を付し、及びこれを変更することができる" en "may attach conditions to the authorization etc. and change them"]
def «条件を付し及び変更することができる» (x : «処分に付する条件») : Prop :=
  «認可等» x

instance (x : «処分に付する条件») : Decidable («条件を付し及び変更することができる» x) := by
  unfold «条件を付し及び変更することができる»; infer_instance

/-- 第二項: 認可等の趣旨に照らして必要最小限のものである（不確定概念）。 -/
@[provision "54/2", term "認可等の趣旨に照らして必要最小限" paraphrase "認可等の趣旨に照らして、又は認可等に係る事項の確実な実施を図るため必要最小限のもの" en "the minimum necessary in light of the purpose of the authorization etc." status "open"]
def «趣旨に照らして必要最小限» (x : «処分に付する条件») : Prop :=
  x.«認可等の趣旨に照らして必要最小限»

instance (x : «処分に付する条件») : Decidable («趣旨に照らして必要最小限» x) := by
  unfold «趣旨に照らして必要最小限»; infer_instance

/-- 第二項: 認可等に係る事項の確実な実施を図るため必要最小限のものである（不確定概念）。 -/
@[provision "54/2", term "確実な実施を図るため必要最小限" en
    "the minimum necessary to ensure reliable implementation of the matters concerned"
    status "open"]
def «確実な実施のため必要最小限» (x : «処分に付する条件») : Prop :=
  x.«確実な実施を図るため必要最小限»

instance (x : «処分に付する条件») : Decidable («確実な実施のため必要最小限» x) := by
  unfold «確実な実施のため必要最小限»; infer_instance

/-- 第二項: 前項の条件は、認可等の趣旨に照らして、又は認可等に係る事項の確実な実施を
図るため必要最小限のものでなければならない。 -/
@[provision "54/2", term "必要最小限のもの" en "the minimum necessary"]
def «必要最小限の条件である» (x : «処分に付する条件») : Prop :=
  «趣旨に照らして必要最小限» x ∨ «確実な実施のため必要最小限» x

instance (x : «処分に付する条件») : Decidable («必要最小限の条件である» x) := by
  unfold «必要最小限の条件である»; infer_instance

/-- 第五十四条: 内閣総理大臣が付し、又は変更した条件が適法である。第一項の権限の範囲内
（認可等に付するもの）であり、かつ、第二項の必要最小限のものである。 -/
@[provision "54"]
def «条件が第五十四条に適合する» (x : «処分に付する条件») : Prop :=
  «条件を付し及び変更することができる» x ∧ «必要最小限の条件である» x

instance (x : «処分に付する条件») : Decidable («条件が第五十四条に適合する» x) := by
  unfold «条件が第五十四条に適合する»; infer_instance

end «銀行法»
