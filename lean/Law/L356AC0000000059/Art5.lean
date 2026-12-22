import Horei
import Law.L356AC0000000059.Art2
import Law.L356AC0000000059.Art59

/-! # 銀行法 第五条（資本金の額）

* 第一項: 銀行の資本金の額は政令で定める額以上でなければならない。政令で定める額（銀行法施行令第三条）は
  委任事項であり、誰についての事実でもない値なので規定の引数とし、それを読む一つの入力の
  `status "delegated"` の定義を通して用いる。資本金の額を政令で定める額以上とすることは、銀行が
  継続して負う義務（`.continuing`、特定の者に対して負うものではない。）でもある。
* 第二項: 政令で定める額は十億円を下回つてはならない（政令に対する制約）。政令で定める額がこの制約に
  適合するかを定義する。
* 第三項: 銀行が資本金の額を減少しようとするときは、内閣総理大臣の認可を受けなければならない。
  減少しようとする日に先立つ（`.inAdvanceOf`）義務とし、認可を受けた日で満たされたかを判定する。

関係による符号化（`Horei.Relation`）:
* 銀行は人（`Ref «民法».«人»`）であり、その資本金の額と、その者が資本金の額を減少しようとする行為（すべて）は
  その者についての事実である。資本金の額を減少しようとする一の行為は実体
  （`«第五条第三項の資本金の額の減少»`）であり、減少しようとする日と認可を受けた日はその行為についての
  事実である。状況（`«第五条の事実»`）は第二条の `«銀行の事実»` と第五十九条の `«権限の委任の事実»` を
  拡張する。
* 第三項の認可の義務は、銀行が、その認可の権限（`«第五条第三項の認可の権限»`）を行う行政機関（第五十九条の
  `«権限を行う行政機関»`）に対して負う。

銀行であるかは第二条の `«銀行»` による。本条の違反に対する罰則は本条にはない。 -/

open Horei

namespace «銀行法»

instrument "356AC0000000059" "356AC0000000059_20260812_508AC0000000064" "法律" "銀行法"

/-! ## 事実 -/

/-- 第三項: 銀行が資本金の額を減少しようとする一の行為。 -/
@[provision "5/3", term "資本金の額を減少" en "reduction of the amount of stated capital", entity]
structure «第五条第三項の資本金の額の減少» where
  deriving Repr, DecidableEq

/-- 第五条の判断に必要な、銀行の資本金の額とその減少に関する事実。 -/
@[provision "5", situation]
structure «第五条の事実» extends «銀行の事実», «権限の委任の事実» where
  /-- 第一項: その者の資本金の額（円）。 -/
  «資本金の額» : Ref «民法».«人» → Nat
  /-- 第三項: その者が資本金の額を減少しようとする行為（すべてを挙げる。）。 -/
  «資本金の額を減少しようとする行為» : Ref «民法».«人» → List (Ref «第五条第三項の資本金の額の減少»)
  /-- 第三項: 資本金の額を減少しようとする日（減少の効力を生ずる日）。 -/
  «資本金の額を減少しようとする日» : Ref «第五条第三項の資本金の額の減少» → Date
  /-- 第三項: 当該資本金の額の減少について内閣総理大臣の認可を受けた日（受けていなければない。）。 -/
  «資本金の額の減少の認可を受けた日» : Ref «第五条第三項の資本金の額の減少» → Option Date
attribute [provision "5/1", term "資本金の額" en "amount of stated capital"] «銀行法».«第五条の事実».«資本金の額»
attribute [provision "5/3", term "資本金の額を減少しようとする" en "intends to reduce the amount of stated capital"] «銀行法».«第五条の事実».«資本金の額を減少しようとする行為»
attribute [provision "5/3", term "資本金の額を減少しようとするとき" en "when (the date on which) it intends to reduce the amount of stated capital"] «銀行法».«第五条の事実».«資本金の額を減少しようとする日»
attribute [provision "5/3", term "認可を受け" en "obtain the authorization (its date)"] «銀行法».«第五条の事実».«資本金の額の減少の認可を受けた日»

/-! ## 第一項・第二項 資本金の額 -/

/-- 第一項: 政令で定める額（銀行法施行令第三条への委任）。委任事項であり入力とする（円）。 -/
@[provision "5/1", term "政令で定める額" en "minimum stated capital of a bank specified by Cabinet Order" status "delegated"]
def «第五条第一項の政令で定める額» («政令で定める額» : Nat) : Nat := «政令で定める額»

/-- 第二項: 前項の政令で定める額は、十億円を下回つてはならない。政令で定める額がこの制約に適合する。 -/
@[provision "5/2", term "前項の政令で定める額は、十億円を下回つてはならない" en "the amount specified by Cabinet Order under the preceding paragraph must not be less than one billion yen"]
def «第五条第二項_政令で定める額が十億円を下回らない» («政令で定める額» : Nat) : Prop :=
  «第五条第一項の政令で定める額» «政令で定める額» ≥ 1000000000

instance (n : Nat) : Decidable («第五条第二項_政令で定める額が十億円を下回らない» n) := by
  unfold «第五条第二項_政令で定める額が十億円を下回らない»; infer_instance

/-- 第一項: 銀行の資本金の額は、政令で定める額以上でなければならない。銀行でなければ問わない。
資本金の額の要件を満たす。 -/
@[provision "5/1", term "資本金の額は、政令で定める額以上" en "the amount of stated capital is at least the amount specified by Cabinet Order"]
def «第五条第一項の資本金の額の要件を満たす» («政令で定める額» : Nat) (w : «第五条の事実»)
    («銀行» : Ref «民法».«人») : Prop :=
  «銀行法».«銀行» w.«to銀行の事実» «銀行» →
    w.«資本金の額» «銀行» ≥ «第五条第一項の政令で定める額» «政令で定める額»

instance (n : Nat) (w : «第五条の事実») (b : Ref «民法».«人») :
    Decidable («第五条第一項の資本金の額の要件を満たす» n w b) := by
  unfold «第五条第一項の資本金の額の要件を満たす»; infer_instance

/-- 第一項: 資本金の額を政令で定める額以上とする銀行の義務。期限の定めのない継続的な義務であり、特定の者に
対して負うものではない。銀行でなければ生じない。 -/
@[provision "5/1", term "銀行の資本金の額は、政令で定める額以上でなければならない" en "the amount of stated capital of a bank must be at least the amount specified by Cabinet Order"]
def «第五条第一項の資本金の額を維持する義務» (w : «第五条の事実») («銀行» : Ref «民法».«人») :
    Option (Duty «民法».«人» «国家行政組織法».«行政機関») :=
  if «銀行法».«銀行» w.«to銀行の事実» «銀行» then
    some { obligor := .person «銀行», owedTo := .none, deadline := .continuing }
  else none

/-! ## 第三項 資本金の額の減少の認可 -/

/-- 第三項: 銀行が資本金の額を減少しようとするときに認可をする内閣総理大臣の権限。 -/
@[provision "5/3", term "認可" en "authorization (the power to grant it)"]
def «第五条第三項の認可の権限» : Ref «権限» := named% "銀行法第五条第三項の認可"

/-- 第三項: 銀行は、その資本金の額を減少しようとするときは、内閣総理大臣の認可を受けなければならない。
減少しようとする日までに（あらかじめ）、その認可の権限を行う行政機関の認可を受ける義務。銀行でなければ、
又はその銀行が減少しようとする行為でなければ生じない。 -/
@[provision "5/3", term "銀行は、その資本金の額を減少しようとするときは、内閣総理大臣の認可を受けなければならない" en "a bank must obtain the authorization of the Prime Minister when it intends to reduce the amount of its stated capital"]
def «第五条第三項の認可を受ける義務» (w : «第五条の事実») («銀行» : Ref «民法».«人»)
    («減少» : Ref «第五条第三項の資本金の額の減少») :
    Option (Duty «民法».«人» «国家行政組織法».«行政機関») :=
  if «銀行法».«銀行» w.«to銀行の事実» «銀行» ∧ «減少» ∈ w.«資本金の額を減少しようとする行為» «銀行» then
    some { obligor := .person «銀行»
           owedTo := .organ («権限を行う行政機関» w.«to権限の委任の事実» «第五条第三項の認可の権限» «銀行»)
           deadline := .inAdvanceOf (w.«資本金の額を減少しようとする日» «減少») }
  else none

/-- 第三項: 認可を受ける義務が生じていれば、減少しようとする日までに認可を受けた。 -/
@[provision "5/3"]
def «第五条第三項の認可を受ける義務を満たす» (w : «第五条の事実») («銀行» : Ref «民法».«人»)
    («減少» : Ref «第五条第三項の資本金の額の減少») : Prop :=
  ∀ d ∈ («第五条第三項の認可を受ける義務» w «銀行» «減少»).toList,
    ∃ a ∈ (w.«資本金の額の減少の認可を受けた日» «減少»).toList, d.deadline.metBy a false = true

instance (w : «第五条の事実») (b : Ref «民法».«人») (r : Ref «第五条第三項の資本金の額の減少») :
    Decidable («第五条第三項の認可を受ける義務を満たす» w b r) := by
  unfold «第五条第三項の認可を受ける義務を満たす»; infer_instance

/-- 第三項: 銀行が資本金の額を減少しようとする行為のいずれについても認可を受ける義務を満たす。 -/
@[provision "5/3", term "その資本金の額を減少しようとするときは、内閣総理大臣の認可を受け" en "when it intends to reduce the amount of its stated capital, obtain the authorization of the Prime Minister"]
def «第五条第三項の義務をすべて満たす» (w : «第五条の事実») («銀行» : Ref «民法».«人») : Prop :=
  ∀ r ∈ w.«資本金の額を減少しようとする行為» «銀行», «第五条第三項の認可を受ける義務を満たす» w «銀行» r

instance (w : «第五条の事実») (b : Ref «民法».«人») : Decidable («第五条第三項の義務をすべて満たす» w b) := by
  unfold «第五条第三項の義務をすべて満たす»; infer_instance

end «銀行法»
