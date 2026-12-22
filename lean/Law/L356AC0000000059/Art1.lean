import Horei
import Law.L129AC0000000089.Persons
import Law.L323AC0000000120.Organs
import Law.L356AC0000000059.Art2

/-! # 銀行法 第一条（目的）

第二項（この法律の運用に当たつて銀行の業務の運営についての自主的な努力を尊重するよう配慮する義務）を符号化
する。第一項（目的）は、この法律の目的を法律が名指す一の実体（`«この法律の目的»`）として置く。目的は規定を読む指針で、それ自体は事実から何も決めないので、目的を使って判断する定義はない。

* 第二項はこの法律を運用する者（内閣総理大臣その他の行政機関）の義務であり、期限の定めのない継続的な義務
  （`.continuing`）とする。配慮したかは判断を要する入力とする。

関係による符号化（`Horei.Relation`）:
* 一の運用（処分その他の措置）は実体（`«第一条_この法律の運用»`）であり、それをする行政機関は本文が名指さない
  ので、第二項の義務の引数（`«運用をする行政機関»`）とする。その機関が義務を負う（`.organ`）。義務は特定の
  者に対して負うものではない（`owedTo := .none`）。配慮したかはその運用についての事実とする。
-/

open Horei

namespace «銀行法»

instrument "356AC0000000059" "356AC0000000059_20260812_508AC0000000064" "法律" "銀行法"

/-! ## 実体と事実 -/

/-- 第一項: 目的（この法律が目的とするもの）。 -/
@[provision "1/1", term "目的" en "purpose", entity]
structure «第一条_目的» where
  deriving Repr, DecidableEq

/-- 第一項: この法律の目的。規定を読む指針であり、それ自体は事実から何も決めない。 -/
@[provision "1/1", term "この法律は、銀行の業務の公共性にかんがみ、信用を維持し、預金者等の保護を確保するとともに金融の円滑を図るため、銀行の業務の健全かつ適切な運営を期し、もつて国民経済の健全な発展に資することを目的とする。" en "this Act aims, in view of the public nature of banking business, to maintain credit, protect depositors and facilitate finance by ensuring the sound and appropriate management of banking business, and thereby to contribute to the sound development of the national economy"]
def «この法律の目的» : Ref «第一条_目的» := named% "銀行法の目的"

/-- 第二項: この法律の一の運用（内閣総理大臣その他の行政機関による処分その他の措置）。 -/
@[provision "1/2", term "この法律の運用" en "administration of this Act", entity]
structure «第一条_この法律の運用» where
  deriving Repr, DecidableEq

/-- 第一条の判断に必要な、この法律の運用に関する事実。 -/
@[provision "1/2", situation]
structure «第一条の事実» where
  /-- 第二項: 当該運用に当たつて、銀行の業務の運営についての自主的な努力を尊重するよう配慮したか（判断を
  要する。）。 -/
  «第一条_銀行の自主的な努力を尊重するよう配慮した» : Ref «第一条_この法律の運用» → Bool
attribute [provision "1/2", term "銀行の業務の運営についての自主的な努力を尊重するよう配慮し" en "have regard to respecting banks' voluntary efforts in managing their business"] «銀行法».«第一条の事実».«第一条_銀行の自主的な努力を尊重するよう配慮した»

/-! ## 第二項 -/

/-- 第二項: この法律の運用に当たつては、銀行の業務の運営についての自主的な努力を尊重するよう配慮しなければ
ならない。その運用をする行政機関が運用の間を通じて負う期限の定めのない義務（特定の者に対して負うものでは
ない。）。 -/
@[provision "1/2", term "この法律の運用に当たつては、銀行の業務の運営についての自主的な努力を尊重するよう配慮しなければならない" en "in administering this Act, regard must be had to respecting banks' voluntary efforts in managing their business"]
def «第一条第二項の配慮義務» (_w : «第一条の事実») (_u : Ref «第一条_この法律の運用»)
    («運用をする行政機関» : Ref «国家行政組織法».«行政機関») :
    Option (Duty «民法».«人» «国家行政組織法».«行政機関») :=
  some { obligor := .organ «運用をする行政機関», owedTo := .none, deadline := .continuing }

/-- 第二項の義務を満たす: 銀行の業務の運営についての自主的な努力を尊重するよう配慮した（判断を要する。）。 -/
@[provision "1/2"]
def «第一条第二項の配慮義務を満たす» (w : «第一条の事実») («運用» : Ref «第一条_この法律の運用») : Prop :=
  w.«第一条_銀行の自主的な努力を尊重するよう配慮した» «運用» = true

instance (w : «第一条の事実») (x : Ref «第一条_この法律の運用») : Decidable («第一条第二項の配慮義務を満たす» w x) := by
  unfold «第一条第二項の配慮義務を満たす»; infer_instance

end «銀行法»
