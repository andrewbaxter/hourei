import Horei

/-! # 銀行法 第五十四条（認可等の条件）

第一項（内閣総理大臣が認可、承認又は認定に条件を付し、及び変更する権限）と
第二項（その条件は必要最小限のものでなければならないという制約）を符号化する。
「認可等の趣旨に照らして」「確実な実施を図るため必要最小限」は不確定概念であり、
入力とする。

関係による符号化（`Horei.Relation`）:
* 内閣総理大臣がする一の処分は実体（`«処分»`）であり、この法律の規定による認可、承認又は認定であるか
  （`«この法律の規定による認可、承認又は認定である»`）と、その種類（`«処分の種類»`。認可等である処分についてのみ
  読む。）はその処分の事実とする。「次に掲げる」式の閉じた列挙に「いずれでもない」を表す値（Option の none）は
  置かない。「認可等」はこの法律の規定による認可、承認又は認定である処分についての定義である。
* 内閣総理大臣が処分に付した一の条件も実体（`«条件»`）であり、どの処分に付されたか（`«条件を付した処分»`）と、
  第二項の必要最小限であるかがその条件の事実である。一の処分に複数の条件を付すことができ、各条件はそれぞれに
  判断する。条件を受ける者（銀行主要株主等）は本条では問わず、条件を用いる条（第五十二条の十三、第六十三条
  第十号等）がその者と条件の間の事実として置く。
* 第一項の権限を `«銀行法».«権限»` の定数として名指すことは、同種を定める第五十九条が未移行のため本条では
  しない（本条は義務を課さず、権限を行う行政機関を定める必要がない。）。 -/

open Horei

namespace «銀行法»

instrument "356AC0000000059" "356AC0000000059_20260812_508AC0000000064" "法律" "銀行法"

/-! ## 第五十四条（認可等の条件） -/

/-- 第一項: 処分の種類（この法律の規定による認可、承認又は認定）。 -/
@[provision "54/1", term "認可、承認又は認定" en "authorization, approval or certification"]
inductive «処分の種類» where
  /-- この法律の規定による認可。 -/
  | «この法律の規定による認可»
  /-- この法律の規定による承認。 -/
  | «この法律の規定による承認»
  /-- この法律の規定による認定。 -/
  | «この法律の規定による認定»
  deriving Repr, DecidableEq
attribute [provision "54/1", term "認可" context "認可、承認又は認定" en "authorization"] «銀行法».«処分の種類».«この法律の規定による認可»
attribute [provision "54/1", term "承認" en "approval"] «銀行法».«処分の種類».«この法律の規定による承認»
attribute [provision "54/1", term "認定" en "certification"] «銀行法».«処分の種類».«この法律の規定による認定»

/-- 第一項: 内閣総理大臣がする一の処分（この法律の規定による認可、承認又は認定その他）。 -/
@[provision "54/1", term "この法律の規定による認可、承認又は認定" en "authorization, approval or certification under this Act", entity]
structure «処分» where
  deriving Repr, DecidableEq

/-- 第一項: 内閣総理大臣が処分に付し、又は変更した一の条件。 -/
@[provision "54/1", term "条件" en "condition", entity]
structure «条件» where
  deriving Repr, DecidableEq

/-- 第五十四条の判断に必要な、処分とそれに付された条件に関する事実。 -/
@[provision "54", situation]
structure «第五十四条の事実» where
  /-- 第一項: その処分がこの法律の規定による認可、承認又は認定であるか（認可等に当たるか）。 -/
  «この法律の規定による認可、承認又は認定である» : Ref «処分» → Bool
  /-- 第一項: その処分の種類（認可、承認又は認定の別。認可等である処分についてのみ読む。各号に当たる文言と
  上の事実がこれを言うので、この欄自体は文言を持たない。）。 -/
  «処分の種類» : Ref «処分» → «処分の種類»
  /-- 第一項: その条件を付し、又は変更した処分。 -/
  «条件を付した処分» : Ref «条件» → Ref «処分»
  /-- 第二項: その条件が認可等の趣旨に照らして必要最小限のものであるか（不確定概念）。 -/
  «認可等の趣旨に照らして必要最小限» : Ref «条件» → Bool
  /-- 第二項: その条件が認可等に係る事項の確実な実施を図るため必要最小限のものであるか（不確定概念）。 -/
  «確実な実施を図るため必要最小限» : Ref «条件» → Bool
attribute [provision "54/1", term "この法律の規定による認可、承認又は認定" en "is an authorization, approval or certification under this Act"] «銀行法».«第五十四条の事実».«この法律の規定による認可、承認又は認定である»
attribute [provision "54/1", term "条件を付し" actor "内閣総理大臣"
    en "attach conditions (the disposition to which the condition is attached)"] «銀行法».«第五十四条の事実».«条件を付した処分»
attribute [provision "54/2", term "認可等の趣旨に照らして" en "in light of the purpose of the authorization etc."] «銀行法».«第五十四条の事実».«認可等の趣旨に照らして必要最小限»
attribute [provision "54/2", term "認可等に係る事項の確実な実施を図るため" en "to ensure reliable implementation of the matters concerning the authorization etc."] «銀行法».«第五十四条の事実».«確実な実施を図るため必要最小限»

/-- 第一項: この法律の規定による認可、承認又は認定（「認可等」）である。 -/
@[provision "54/1", term "この法律の規定による認可、承認又は認定（次項において「認可等」という" en "authorization, approval or certification under this Act (referred to as \"authorization etc.\" in the following paragraph)"]
def «認可等» (w : «第五十四条の事実») (s : Ref «処分») : Prop :=
  w.«この法律の規定による認可、承認又は認定である» s = true

instance (w : «第五十四条の事実») (s : Ref «処分») : Decidable («認可等» w s) := by
  unfold «認可等»; infer_instance

/-- 第一項: 内閣総理大臣は、認可等に条件を付し、及びこれを変更することができる。
条件を付し又は変更する権限が第一項により与えられている（その条件を付した処分が認可等である。）。 -/
@[provision "54/1", term "内閣総理大臣は、この法律の規定による認可、承認又は認定（次項において「認可等」という。）に条件を付し、及びこれを変更することができる" en "the Prime Minister may attach conditions to an authorization, approval or certification under this Act (authorization etc.) and change them"]
def «条件を付し及び変更することができる» (w : «第五十四条の事実») (c : Ref «条件») : Prop :=
  «認可等» w (w.«条件を付した処分» c)

instance (w : «第五十四条の事実») (c : Ref «条件») :
    Decidable («条件を付し及び変更することができる» w c) := by
  unfold «条件を付し及び変更することができる»; infer_instance

/-- 第二項: 認可等の趣旨に照らして必要最小限のものである（不確定概念）。 -/
@[provision "54/2", term "認可等の趣旨に照らして" en "in light of the purpose of the authorization etc." status "open"]
def «趣旨に照らして必要最小限» (w : «第五十四条の事実») (c : Ref «条件») : Prop :=
  w.«認可等の趣旨に照らして必要最小限» c = true

instance (w : «第五十四条の事実») (c : Ref «条件») : Decidable («趣旨に照らして必要最小限» w c) := by
  unfold «趣旨に照らして必要最小限»; infer_instance

/-- 第二項: 認可等に係る事項の確実な実施を図るため必要最小限のものである（不確定概念）。 -/
@[provision "54/2", term "認可等に係る事項の確実な実施を図るため" en
    "to ensure reliable implementation of the matters concerning the authorization etc."
    status "open"]
def «確実な実施のため必要最小限» (w : «第五十四条の事実») (c : Ref «条件») : Prop :=
  w.«確実な実施を図るため必要最小限» c = true

instance (w : «第五十四条の事実») (c : Ref «条件») : Decidable («確実な実施のため必要最小限» w c) := by
  unfold «確実な実施のため必要最小限»; infer_instance

/-- 第二項: 前項の条件は、認可等の趣旨に照らして、又は認可等に係る事項の確実な実施を
図るため必要最小限のものでなければならない。 -/
@[provision "54/2", term "前項の条件は、認可等の趣旨に照らして、又は認可等に係る事項の確実な実施を図るため必要最小限のものでなければならない" en "the conditions under the preceding paragraph must be the minimum necessary in light of the purpose of the authorization etc. or to ensure reliable implementation of the matters concerning it"]
def «必要最小限の条件である» (w : «第五十四条の事実») (c : Ref «条件») : Prop :=
  «趣旨に照らして必要最小限» w c ∨ «確実な実施のため必要最小限» w c

instance (w : «第五十四条の事実») (c : Ref «条件») : Decidable («必要最小限の条件である» w c) := by
  unfold «必要最小限の条件である»; infer_instance

end «銀行法»
