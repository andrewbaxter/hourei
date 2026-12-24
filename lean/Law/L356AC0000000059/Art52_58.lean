import Horei
import Law.L129AC0000000089.Persons
import Law.L322AC0000000005.Organs
import Law.L356AC0000000059.Art2

/-! # 銀行法 第五十二条の五十八（銀行代理業者に対する指導等）

第一項（所属銀行が銀行代理業者の営む銀行代理業に関し健全かつ適切な運営を確保するための措置を講ずる
義務）、第二項（「銀行代理業再委託者」「銀行代理業再受託者」の定義と、銀行代理業再委託者が銀行代理業
再受託者の営む銀行代理業に関し同様の措置を講ずる義務）を符号化する。

読み方（関係による符号化。`Horei.Relation`）:

* 所属銀行、銀行代理業者、銀行代理業再委託者、銀行代理業再受託者はいずれも人（`Ref «民法».«人»`）であり、
  銀行代理業者・所属銀行は第二条第十五項・第十六項（`«銀行代理業者»`、`«所属銀行»`）による（状況
  `«銀行代理業の事実»` を拡張する。）。
* 銀行代理業の再委託の一件は実体（`«銀行代理業の再委託»`）であり、再委託をした銀行代理業者と再委託を受けた
  銀行代理業者をその事実とする。各人には、その者が当事者である再委託の一覧を問う（旧符号化は番号の組の一覧
  を関係者に持たせていた。再委託者からも再受託者からも再委託をたどれるようにするため、当事者の双方から
  挙げる。）。
* 措置の内容は内閣府令（未符号化）で定めるところによるので、措置を講ずべき者がその銀行代理業者の営む
  銀行代理業に関して内閣府令で定めるところにより措置を講じているかを、二人の間の事実
  （`status "delegated"`）とする。旧符号化はこれを規定の引数の記録（`«第五十二条の五十八の措置の状況»`）と
  していた。
* 義務は時期の定めがないので `.continuing` とし、特定の者に対して負うものではない（`owedTo := .none`）。

第二項の定義は Art52_59 の `«第五十二条の五十九の銀行代理業再委託者»`・
`«第五十二条の五十九の銀行代理業再受託者»` が呼ぶ。施行規則 Art34_34 の
`«第三十四条の三十四_銀行代理業再委託者の再委託を受ける»` も同項を名指す。
-/

open Horei

namespace «銀行法»

instrument "356AC0000000059" "356AC0000000059_20260812_508AC0000000064" "法律" "銀行法"

/-! ## 事実 -/

/-- 第二項: 銀行代理業者が他の銀行代理業者に銀行代理業を再委託した一件。 -/
@[provision "52_58/2", term "銀行代理業を再委託" en "re-entrusting of bank agency services", entity]
structure «銀行代理業の再委託» where
  deriving Repr, DecidableEq

/-- 第五十二条の五十八の判断に必要な、銀行代理業の再委託と措置に関する事実。 -/
@[provision "52_58", situation]
structure «第五十二条の五十八の事実» extends «銀行代理業の事実» where
  /-- 第二項: その者が当事者である（再委託をし、又は再委託を受けた）銀行代理業の再委託（すべてを挙げる。）。 -/
  «当事者である銀行代理業の再委託» : Ref «民法».«人» → List (Ref «銀行代理業の再委託»)
  /-- 第二項: 銀行代理業を再委託した銀行代理業者。 -/
  «銀行代理業を再委託した銀行代理業者» : Ref «銀行代理業の再委託» → Ref «民法».«人»
  /-- 第二項: 当該再委託を受けて銀行代理業を営む銀行代理業者。 -/
  «銀行代理業の再委託を受けた銀行代理業者» : Ref «銀行代理業の再委託» → Ref «民法».«人»
  /-- 第一項・第二項: 措置を講ずべき者が、その銀行代理業者が営む銀行代理業に関し、内閣府令で定めるところにより、
  銀行代理業に係る業務の指導その他の健全かつ適切な運営を確保するための措置を講じているか（措置の内容は内閣府令
  に委任）。 -/
  «内閣府令で定めるところにより銀行代理業の健全かつ適切な運営を確保するための措置を講じている» :
    («措置を講ずる者» : Ref «民法».«人») → («銀行代理業者» : Ref «民法».«人») → Bool
attribute [provision "52_58/2", term "銀行代理業を再委託" en "re-entrusting of bank agency services (those to which the person is a party)"] «銀行法».«第五十二条の五十八の事実».«当事者である銀行代理業の再委託»
attribute [provision "52_58/2", term "銀行代理業再委託者" context "銀行代理業再委託者の再委託を受けて" en "bank agency re-entrustor"] «銀行法».«第五十二条の五十八の事実».«銀行代理業を再委託した銀行代理業者»
attribute [provision "52_58/2", term "銀行代理業再受託者" en "bank agency re-entrustee"] «銀行法».«第五十二条の五十八の事実».«銀行代理業の再委託を受けた銀行代理業者»
attribute [provision "52_58/1", term "銀行代理業に係る業務の指導その他の健全かつ適切な運営を確保するための措置" en "measures to ensure sound and appropriate operation, including guidance on bank agency services"] «銀行法».«第五十二条の五十八の事実».«内閣府令で定めるところにより銀行代理業の健全かつ適切な運営を確保するための措置を講じている»

/-- 第一項・第二項: 内閣府令で定めるところにより、銀行代理業に係る業務の指導その他の健全かつ適切な
運営を確保するための措置を講じている（措置の内容は内閣府令で定める。）。 -/
@[provision "52_58/1", term "銀行代理業に係る業務の指導その他の健全かつ適切な運営を確保するための措置"
    en "measures to ensure sound and appropriate operation, including guidance on bank agency services"
    status "delegated"]
def «第五十二条の五十八_内閣府令で定める措置を講じている» (w : «第五十二条の五十八の事実»)
    («措置を講ずる者» «銀行代理業者» : Ref «民法».«人») : Prop :=
  w.«内閣府令で定めるところにより銀行代理業の健全かつ適切な運営を確保するための措置を講じている»
    «措置を講ずる者» «銀行代理業者» = true

instance (w : «第五十二条の五十八の事実») (r p : Ref «民法».«人») :
    Decidable («第五十二条の五十八_内閣府令で定める措置を講じている» w r p) := by
  unfold «第五十二条の五十八_内閣府令で定める措置を講じている»; infer_instance

/-! ## 第一項 所属銀行の措置 -/

/-- 第一項: 所属銀行は、銀行代理業者が営む銀行代理業に関し、内閣府令で定めるところにより、
銀行代理業に係る業務の指導その他の健全かつ適切な運営を確保するための措置を講じなければならない。
所属銀行がその銀行代理業者の所属銀行であるとき、期限のない継続的な義務が生ずる（特定の者に対して負う
ものではない。）。 -/
@[provision "52_58/1", term "所属銀行は、銀行代理業者が営む銀行代理業に関し、内閣府令で定めるところにより、銀行代理業に係る業務の指導その他の健全かつ適切な運営を確保するための措置を講じなければならない"
    en "a principal bank must, in relation to the bank agency services carried on by a bank agent, take measures to ensure sound and appropriate operation, including guidance on bank agency services, as specified by Cabinet Office Order"]
def «第五十二条の五十八第一項_所属銀行の措置義務» (w : «第五十二条の五十八の事実»)
    («所属銀行» «銀行代理業者» : Ref «民法».«人») : Option (Duty «民法».«人» «国家行政組織法».«行政機関») :=
  if «銀行法».«所属銀行» w.«to銀行代理業の事実» «銀行代理業者» «所属銀行» then
    some { obligor := .person «所属銀行», owedTo := .none, deadline := .continuing }
  else none

/-- 第一項: 所属銀行が、銀行代理業者の営む銀行代理業に関する措置義務を果たしている。 -/
@[provision "52_58/1", term "内閣府令で定めるところにより、銀行代理業に係る業務の指導その他の健全かつ適切な運営を確保するための措置を講じ"
    en "takes, as specified by Cabinet Office Order, measures to ensure sound and appropriate operation, including guidance on bank agency services"]
def «第五十二条の五十八第一項_所属銀行の措置義務を果たしている» (w : «第五十二条の五十八の事実»)
    («所属銀行» «銀行代理業者» : Ref «民法».«人») : Prop :=
  ∀ _d ∈ («第五十二条の五十八第一項_所属銀行の措置義務» w «所属銀行» «銀行代理業者»).toList,
    «第五十二条の五十八_内閣府令で定める措置を講じている» w «所属銀行» «銀行代理業者»

instance (w : «第五十二条の五十八の事実») (b p : Ref «民法».«人») :
    Decidable («第五十二条の五十八第一項_所属銀行の措置義務を果たしている» w b p) := by
  unfold «第五十二条の五十八第一項_所属銀行の措置義務を果たしている»; infer_instance

/-! ## 第二項 銀行代理業再委託者の措置 -/

/-- 第二項: 銀行代理業者（再委託をする者）が銀行代理業者（再委託を受ける者）に銀行代理業を再委託し、後者が
その再委託を受けて銀行代理業を営んでいる。 -/
@[provision "52_58/2", term "銀行代理業再委託者の再委託を受けて銀行代理業を営む"
    en "carries on bank agency services upon re-entrustment by a bank agency re-entrustor"]
def «第五十二条の五十八_銀行代理業を再委託している» (w : «第五十二条の五十八の事実»)
    («再委託をする者» «再委託を受ける者» : Ref «民法».«人») : Prop :=
  «銀行代理業者» w.«to銀行代理業の事実» «再委託をする者» ∧
  «銀行代理業者» w.«to銀行代理業の事実» «再委託を受ける者» ∧
  ∃ e ∈ w.«当事者である銀行代理業の再委託» «再委託をする者» ++
      w.«当事者である銀行代理業の再委託» «再委託を受ける者»,
    w.«銀行代理業を再委託した銀行代理業者» e = «再委託をする者» ∧
    w.«銀行代理業の再委託を受けた銀行代理業者» e = «再委託を受ける者»

instance (w : «第五十二条の五十八の事実») (r p : Ref «民法».«人») :
    Decidable («第五十二条の五十八_銀行代理業を再委託している» w r p) := by
  unfold «第五十二条の五十八_銀行代理業を再委託している»; infer_instance

/-- 第二項: 「銀行代理業再委託者」とは、銀行代理業を再委託する銀行代理業者をいう。 -/
@[provision "52_58/2", term "銀行代理業再委託者（銀行代理業を再委託する銀行代理業者をいう。以下同じ。）"
    en "bank agency re-entrustor (meaning a bank agent that re-entrusts bank agency services; the same applies hereinafter)"]
def «銀行代理業再委託者» (w : «第五十二条の五十八の事実») («銀行代理業者» : Ref «民法».«人») : Prop :=
  ∃ e ∈ w.«当事者である銀行代理業の再委託» «銀行代理業者»,
    w.«銀行代理業を再委託した銀行代理業者» e = «銀行代理業者» ∧
    «第五十二条の五十八_銀行代理業を再委託している» w «銀行代理業者» (w.«銀行代理業の再委託を受けた銀行代理業者» e)

instance (w : «第五十二条の五十八の事実») (r : Ref «民法».«人») : Decidable («銀行代理業再委託者» w r) := by
  unfold «銀行代理業再委託者»; infer_instance

/-- 第二項: 「銀行代理業再受託者」とは、銀行代理業再委託者の再委託を受けて銀行代理業を営む銀行代理業者を
いう。 -/
@[provision "52_58/2", term "銀行代理業再受託者（銀行代理業再委託者の再委託を受けて銀行代理業を営む銀行代理業者をいう。以下同じ。）"
    en "bank agency re-entrustee (meaning a bank agent that carries on bank agency services upon re-entrustment by a bank agency re-entrustor; the same applies hereinafter)"]
def «銀行代理業再受託者» (w : «第五十二条の五十八の事実») («銀行代理業者» : Ref «民法».«人») : Prop :=
  ∃ e ∈ w.«当事者である銀行代理業の再委託» «銀行代理業者»,
    w.«銀行代理業の再委託を受けた銀行代理業者» e = «銀行代理業者» ∧
    «銀行代理業再委託者» w (w.«銀行代理業を再委託した銀行代理業者» e) ∧
    «第五十二条の五十八_銀行代理業を再委託している» w (w.«銀行代理業を再委託した銀行代理業者» e) «銀行代理業者»

instance (w : «第五十二条の五十八の事実») (p : Ref «民法».«人») : Decidable («銀行代理業再受託者» w p) := by
  unfold «銀行代理業再受託者»; infer_instance

/-- 第二項: 銀行代理業再委託者は、その再委託を受けた銀行代理業再受託者が営む銀行代理業に関し、
内閣府令で定めるところにより、銀行代理業に係る業務の指導その他の健全かつ適切な運営を確保するための
措置を講じなければならない。期限のない継続的な義務である（特定の者に対して負うものではない。）。 -/
@[provision "52_58/2", term "銀行代理業再委託者（銀行代理業を再委託する銀行代理業者をいう。以下同じ。）は、銀行代理業再受託者（銀行代理業再委託者の再委託を受けて銀行代理業を営む銀行代理業者をいう。以下同じ。）が営む銀行代理業に関し、内閣府令で定めるところにより、銀行代理業に係る業務の指導その他の健全かつ適切な運営を確保するための措置を講じなければならない"
    en "a bank agency re-entrustor must, in relation to the bank agency services carried on by a bank agency re-entrustee, take measures to ensure sound and appropriate operation, including guidance on bank agency services, as specified by Cabinet Office Order"]
def «第五十二条の五十八第二項_銀行代理業再委託者の措置義務» (w : «第五十二条の五十八の事実»)
    («銀行代理業再委託者» «銀行代理業再受託者» : Ref «民法».«人») :
    Option (Duty «民法».«人» «国家行政組織法».«行政機関») :=
  if «銀行法».«銀行代理業再委託者» w «銀行代理業再委託者» ∧ «銀行法».«銀行代理業再受託者» w «銀行代理業再受託者» ∧
      «第五十二条の五十八_銀行代理業を再委託している» w «銀行代理業再委託者» «銀行代理業再受託者» then
    some { obligor := .person «銀行代理業再委託者», owedTo := .none, deadline := .continuing }
  else none

/-- 第二項: 銀行代理業再委託者が、銀行代理業再受託者の営む銀行代理業に関する措置義務を果たしている。 -/
@[provision "52_58/2", term "内閣府令で定めるところにより、銀行代理業に係る業務の指導その他の健全かつ適切な運営を確保するための措置を講じ"
    en "takes, as specified by Cabinet Office Order, measures to ensure sound and appropriate operation, including guidance on bank agency services"]
def «第五十二条の五十八第二項_銀行代理業再委託者の措置義務を果たしている» (w : «第五十二条の五十八の事実»)
    («銀行代理業再委託者» «銀行代理業再受託者» : Ref «民法».«人») : Prop :=
  ∀ _d ∈ («第五十二条の五十八第二項_銀行代理業再委託者の措置義務» w «銀行代理業再委託者» «銀行代理業再受託者»).toList,
    «第五十二条の五十八_内閣府令で定める措置を講じている» w «銀行代理業再委託者» «銀行代理業再受託者»

instance (w : «第五十二条の五十八の事実») (r p : Ref «民法».«人») :
    Decidable («第五十二条の五十八第二項_銀行代理業再委託者の措置義務を果たしている» w r p) := by
  unfold «第五十二条の五十八第二項_銀行代理業再委託者の措置義務を果たしている»; infer_instance

end «銀行法»
