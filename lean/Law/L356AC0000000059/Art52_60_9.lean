import Horei
import Law.L323AC0000000120.Organs
import Law.L132AC0000000048.Offices
import Law.L356AC0000000059.Art2
import Law.L416AC0000000075.Bankruptcy
import Law.L356AC0000000059.Art21

/-! # 銀行法 第五十二条の六十の九（標識の掲示等）

* 第一項: 電子決済等取扱業者の、電子決済等取扱業を営む営業所ごとの標識の掲示義務。期限の定めのない
  継続的な義務（`.continuing`）とする。「内閣府令で定める様式」は委任事項（`status "delegated"`）であり、
  標識がその様式によるものであるかを入力とする。
* 第二項: 電子決済等取扱業者の、商号その他内閣府令で定める事項を、インターネットを利用する方法その他の
  内閣府令で定める方法により公表する義務（継続的な義務）。方法と「その他内閣府令で定める事項」は委任事項と
  する。
* 第三項: 電子決済等取扱業者以外の者による第一項の標識又はこれに類似する標識の掲示の禁止。「類似する」は
  評価を要する概念（`status "open"`）とする。

電子決済等取扱業者は第二条第十八項の `«電子決済等取扱業者»` で判断する。罰則は罰則の条（未符号化）で定められ、
この条では義務の発生とその履行、禁止違反の成立だけを判断する。

関係による符号化（`Horei.Relation`）:

* 電子決済等取扱業者は人（`Ref «民法».«人»`）であり、第二条の `«電子決済等取扱業者»` で判断する。旧符号化の
  `«第五十二条の六十の九の事実»`（一の主体を持つ記録）は状況（`@[situation]`）とし、その者についての事実とした。
* 営業所は商法の実体 `«商法».«営業所»` であり、その者の営業所を共通の事実 `«置く営業所»` がすべて挙げる（旧符号化の
  営業所の記録 `«第五十二条の六十の九の営業所»` は解消した。）。電子決済等取扱業を営むか、標識を掲示しているかは
  営業所の事実である。
* 第一項・第二項の義務は電子決済等取扱業者が負い、公衆に対するもので特定の者に対して負うものではない
  （`owedTo := .none`）。 -/

open Horei

namespace «銀行法»

instrument "356AC0000000059" "356AC0000000059_20260812_508AC0000000064" "法律" "銀行法"

/-! ## 事実 -/

/-- 第三項: ある者が掲示している標識の別。 -/
@[provision "52_60_9/3", term "第一項の標識又はこれに類似する標識" en "the sign under paragraph (1) or a sign similar to it"]
inductive «第五十二条の六十の九_掲示している標識の別» where
  /-- 第一項の標識。 -/
  | «第一項の標識»
  /-- 第一項の標識に類似する標識（類似するかは評価を要する）。 -/
  | «第一項の標識に類似する標識»
  deriving Repr, DecidableEq
attribute [provision "52_60_9/3", term "第一項の標識" en "the sign under paragraph (1)"] «銀行法».«第五十二条の六十の九_掲示している標識の別».«第一項の標識»
attribute [provision "52_60_9/3", term "これに類似する標識" en "a sign similar to it" status "open"] «銀行法».«第五十二条の六十の九_掲示している標識の別».«第一項の標識に類似する標識»

/-- 第五十二条の六十の九の判断に必要な、ある者とその営業所に関する事実。 -/
@[provision "52_60_9", situation]
structure «第五十二条の六十の九の事実» extends «電子決済等取扱業の事実», «破産法».«破産法第五条第一項の営業所の事実», «銀行法».«第二十一条第一項の営業所の事実» where
  /-- 第一項: 当該営業所において電子決済等取扱業を営むか。 -/
  «第五十二条の六十の九_当該営業所で電子決済等取扱業を営む» : Ref «商法».«営業所» → Bool
  /-- 第一項: 当該営業所の公衆の見やすい場所に標識を掲示しているか。 -/
  «第五十二条の六十の九_公衆の見やすい場所に標識を掲示している» : Ref «商法».«営業所» → Bool
  /-- 第一項: 当該営業所に掲示している標識が内閣府令で定める様式によるものであるか（委任事項）。 -/
  «第五十二条の六十の九_掲示している標識が内閣府令で定める様式によるものである» : Ref «商法».«営業所» → Bool
  /-- 第二項: その者が商号を公表しているか。 -/
  «第五十二条の六十の九_商号を公表している» : Ref «民法».«人» → Bool
  /-- 第二項: その者がその他内閣府令で定める事項を公表しているか（委任事項）。 -/
  «第五十二条の六十の九_内閣府令で定める事項を公表している» : Ref «民法».«人» → Bool
  /-- 第二項: その者がインターネットを利用する方法その他の内閣府令で定める方法により公表しているか（委任事項）。 -/
  «第五十二条の六十の九_内閣府令で定める方法により公表している» : Ref «民法».«人» → Bool
  /-- 第三項: その者が掲示している標識の別（いずれも掲示していなければ `none`）。 -/
  «第五十二条の六十の九_掲示している標識» : Ref «民法».«人» → Option «第五十二条の六十の九_掲示している標識の別»
attribute [provision "52_60_9/1", term "電子決済等取扱業を営む" en "is where electronic payment handling services are conducted"] «銀行法».«第五十二条の六十の九の事実».«第五十二条の六十の九_当該営業所で電子決済等取扱業を営む»
attribute [provision "52_60_9/1", term "公衆の見やすい場所に、内閣府令で定める様式の標識を掲示" en "displays the sign in a place easily visible to the public"] «銀行法».«第五十二条の六十の九の事実».«第五十二条の六十の九_公衆の見やすい場所に標識を掲示している»
attribute [provision "52_60_9/1", term "内閣府令で定める様式の標識" en "whether the sign is in the form specified by Cabinet Office Order"] «銀行法».«第五十二条の六十の九の事実».«第五十二条の六十の九_掲示している標識が内閣府令で定める様式によるものである»
attribute [provision "52_60_9/2", term "商号" en "publishes its trade name"] «銀行法».«第五十二条の六十の九の事実».«第五十二条の六十の九_商号を公表している»
attribute [provision "52_60_9/2", term "その他内閣府令で定める事項" en "publishes other matters specified by Cabinet Office Order"] «銀行法».«第五十二条の六十の九の事実».«第五十二条の六十の九_内閣府令で定める事項を公表している»
attribute [provision "52_60_9/2", term "インターネットを利用する方法その他の内閣府令で定める方法" en "publishes by the internet or another method specified by Cabinet Office Order"] «銀行法».«第五十二条の六十の九の事実».«第五十二条の六十の九_内閣府令で定める方法により公表している»
attribute [provision "52_60_9/3", term "第一項の標識又はこれに類似する標識" en "kind of sign displayed"] «銀行法».«第五十二条の六十の九の事実».«第五十二条の六十の九_掲示している標識»

/-- その者が電子決済等取扱業者（第二条第十八項）である。 -/
@[provision "52_60_9/1", term "電子決済等取扱業者" en "electronic payment handling service provider"]
def «第五十二条の六十の九_電子決済等取扱業者である» (w : «第五十二条の六十の九の事実») (p : Ref «民法».«人») :
    Prop :=
  «電子決済等取扱業者» w.«to電子決済等取扱業の事実» p

instance (w : «第五十二条の六十の九の事実») (p : Ref «民法».«人») :
    Decidable («第五十二条の六十の九_電子決済等取扱業者である» w p) := by
  unfold «第五十二条の六十の九_電子決済等取扱業者である»; infer_instance

/-! ## 第一項 標識の掲示 -/

/-- 第一項: 内閣府令で定める様式の標識（委任事項。内閣府令が符号化されるまでは入力とする。）。 -/
@[provision "52_60_9/1", term "内閣府令で定める様式の標識"
    en "sign in the form specified by Cabinet Office Order (electronic payment handling service provider)"
    status "delegated"]
def «第五十二条の六十の九第一項_内閣府令で定める様式の標識» (w : «第五十二条の六十の九の事実»)
    (o : Ref «商法».«営業所») : Prop :=
  w.«第五十二条の六十の九_掲示している標識が内閣府令で定める様式によるものである» o = true

instance (w : «第五十二条の六十の九の事実») (o : Ref «商法».«営業所») :
    Decidable («第五十二条の六十の九第一項_内閣府令で定める様式の標識» w o) := by
  unfold «第五十二条の六十の九第一項_内閣府令で定める様式の標識»; infer_instance

/-- 第一項: 電子決済等取扱業者は、電子決済等取扱業を営む営業所ごとに、公衆の見やすい場所に、内閣府令で
定める様式の標識を掲示しなければならない（期限の定めのない継続的な義務。特定の者に対して負うものではない。）。 -/
@[provision "52_60_9/1", term "電子決済等取扱業者は、電子決済等取扱業を営む営業所ごとに、公衆の見やすい場所に、内閣府令で定める様式の標識を掲示しなければならない" en "an electronic payment handling service provider shall display, at each business office where it conducts electronic payment handling services, a sign in the form specified by Cabinet Office Order in a place easily visible to the public"]
def «第五十二条の六十の九第一項_標識の掲示義務» (w : «第五十二条の六十の九の事実»)
    («電子決済等取扱業者» : Ref «民法».«人») (o : Ref «商法».«営業所») :
    Option (Duty «民法».«人» «国家行政組織法».«行政機関») :=
  if «第五十二条の六十の九_電子決済等取扱業者である» w «電子決済等取扱業者» ∧
      o ∈ w.«置く営業所» «電子決済等取扱業者» ∧
      w.«第五十二条の六十の九_当該営業所で電子決済等取扱業を営む» o = true then
    some { obligor := .person «電子決済等取扱業者», owedTo := .none, deadline := .continuing }
  else none

/-- 第一項: 電子決済等取扱業を営む営業所のすべてにおいて、公衆の見やすい場所に、内閣府令で定める様式の
標識を掲示している。 -/
@[provision "52_60_9/1"]
def «第五十二条の六十の九第一項の義務を満たす» (w : «第五十二条の六十の九の事実»)
    («電子決済等取扱業者» : Ref «民法».«人») : Prop :=
  ∀ o ∈ w.«置く営業所» «電子決済等取扱業者»,
    ∀ _d ∈ («第五十二条の六十の九第一項_標識の掲示義務» w «電子決済等取扱業者» o).toList,
      w.«第五十二条の六十の九_公衆の見やすい場所に標識を掲示している» o = true ∧
      «第五十二条の六十の九第一項_内閣府令で定める様式の標識» w o

instance (w : «第五十二条の六十の九の事実») (p : Ref «民法».«人») :
    Decidable («第五十二条の六十の九第一項の義務を満たす» w p) := by
  unfold «第五十二条の六十の九第一項の義務を満たす»; infer_instance

/-! ## 第二項 公表 -/

/-- 第二項: インターネットを利用する方法その他の内閣府令で定める方法（委任事項）により公表している。 -/
@[provision "52_60_9/2", term "インターネットを利用する方法その他の内閣府令で定める方法"
    en "internet or other method specified by Cabinet Office Order (disclosure by electronic payment handling service provider)"
    status "delegated"]
def «第五十二条の六十の九第二項_内閣府令で定める方法により公表している» (w : «第五十二条の六十の九の事実»)
    (p : Ref «民法».«人») : Prop :=
  w.«第五十二条の六十の九_内閣府令で定める方法により公表している» p = true

instance (w : «第五十二条の六十の九の事実») (p : Ref «民法».«人») :
    Decidable («第五十二条の六十の九第二項_内閣府令で定める方法により公表している» w p) := by
  unfold «第五十二条の六十の九第二項_内閣府令で定める方法により公表している»; infer_instance

/-- 第二項: その他内閣府令で定める事項（委任事項）を公表している。 -/
@[provision "52_60_9/2", term "その他内閣府令で定める事項"
    en "other matters specified by Cabinet Office Order (disclosure by electronic payment handling service provider)"
    status "delegated"]
def «第五十二条の六十の九第二項_内閣府令で定める事項を公表している» (w : «第五十二条の六十の九の事実»)
    (p : Ref «民法».«人») : Prop :=
  w.«第五十二条の六十の九_内閣府令で定める事項を公表している» p = true

instance (w : «第五十二条の六十の九の事実») (p : Ref «民法».«人») :
    Decidable («第五十二条の六十の九第二項_内閣府令で定める事項を公表している» w p) := by
  unfold «第五十二条の六十の九第二項_内閣府令で定める事項を公表している»; infer_instance

/-- 第二項: 電子決済等取扱業者は、インターネットを利用する方法その他の内閣府令で定める方法により、商号
その他内閣府令で定める事項を公表しなければならない（期限の定めのない継続的な義務。特定の者に対して負う
ものではない。）。 -/
@[provision "52_60_9/2", term "電子決済等取扱業者は、インターネットを利用する方法その他の内閣府令で定める方法により、商号その他内閣府令で定める事項を公表しなければならない" en "an electronic payment handling service provider shall publish its trade name and other matters specified by Cabinet Office Order by the internet or another method specified by Cabinet Office Order"]
def «第五十二条の六十の九第二項_公表義務» (w : «第五十二条の六十の九の事実»)
    («電子決済等取扱業者» : Ref «民法».«人») : Option (Duty «民法».«人» «国家行政組織法».«行政機関») :=
  if «第五十二条の六十の九_電子決済等取扱業者である» w «電子決済等取扱業者» then
    some { obligor := .person «電子決済等取扱業者», owedTo := .none, deadline := .continuing }
  else none

/-- 第二項: 義務が生じているときは、商号その他内閣府令で定める事項を所定の方法により公表している。 -/
@[provision "52_60_9/2"]
def «第五十二条の六十の九第二項の義務を満たす» (w : «第五十二条の六十の九の事実»)
    («電子決済等取扱業者» : Ref «民法».«人») : Prop :=
  ∀ _d ∈ («第五十二条の六十の九第二項_公表義務» w «電子決済等取扱業者»).toList,
    «第五十二条の六十の九第二項_内閣府令で定める方法により公表している» w «電子決済等取扱業者» ∧
    w.«第五十二条の六十の九_商号を公表している» «電子決済等取扱業者» = true ∧
    «第五十二条の六十の九第二項_内閣府令で定める事項を公表している» w «電子決済等取扱業者»

instance (w : «第五十二条の六十の九の事実») (p : Ref «民法».«人») :
    Decidable («第五十二条の六十の九第二項の義務を満たす» w p) := by
  unfold «第五十二条の六十の九第二項の義務を満たす»; infer_instance

/-! ## 第三項 類似標識の掲示の禁止 -/

/-- 第三項: 電子決済等取扱業者以外の者は、第一項の標識又はこれに類似する標識を掲示してはならない。電子決済等
取扱業者でない者がこれを掲示していれば、本項に違反する。 -/
@[provision "52_60_9/3", term "電子決済等取扱業者以外の者は、第一項の標識又はこれに類似する標識を掲示してはならない" en "a person other than an electronic payment handling service provider shall not display the sign under paragraph (1) or a sign similar to it"]
def «第五十二条の六十の九第三項違反» (w : «第五十二条の六十の九の事実»)
    («電子決済等取扱業者以外の者» : Ref «民法».«人») : Prop :=
  ¬ «第五十二条の六十の九_電子決済等取扱業者である» w «電子決済等取扱業者以外の者» ∧
  (w.«第五十二条の六十の九_掲示している標識» «電子決済等取扱業者以外の者» = some .«第一項の標識» ∨
    w.«第五十二条の六十の九_掲示している標識» «電子決済等取扱業者以外の者» = some .«第一項の標識に類似する標識»)

instance (w : «第五十二条の六十の九の事実») (p : Ref «民法».«人») :
    Decidable («第五十二条の六十の九第三項違反» w p) := by
  unfold «第五十二条の六十の九第三項違反»; infer_instance

end «銀行法»
