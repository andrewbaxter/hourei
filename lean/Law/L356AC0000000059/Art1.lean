import Horei
import Law.L356AC0000000059.Art2

/-! # 銀行法 第一条（目的）

第一項（この法律の目的）と第二項（この法律の運用に当たつて銀行の業務の運営についての自主的な努力を尊重する
よう配慮する義務）を符号化する。

* 第一項の目的規定はそれ自体何も決めないので、案内のとおり目的全体を一つの不確定概念（`status "open"`）の入力
  とし、後の規定が「この法律の目的に照らし」等で参照できるようにする。
* 第二項はこの法律を運用する者（内閣総理大臣その他の行政機関）の義務であり、期限の定めのない継続的な義務
  （`.continuing`）とする。配慮したかは判断を要する入力とする。
-/

open Horei

namespace «銀行法»

instrument "356AC0000000059" "356AC0000000059_20260812_508AC0000000064" "法律" "銀行法"

/-! ## 第一項 -/

/-- 第一項: 目的に照らした判断の対象（ある措置・解釈）。 -/
@[provision "1/1"]
structure «第一条_目的に照らした判断» where
  /-- 第一項: この法律は、銀行の業務の公共性にかんがみ、信用を維持し、預金者等の保護を確保するとともに金融の
  円滑を図るため、銀行の業務の健全かつ適切な運営を期し、もつて国民経済の健全な発展に資することを目的とする。
  当該措置・解釈がこの目的に適うか（判断を要する。）。 -/
  «第一条_この法律の目的に適う» : Bool
  deriving Repr, DecidableEq

/-- 第一項: この法律は、銀行の業務の公共性にかんがみ、信用を維持し、預金者等の保護を確保するとともに金融の
円滑を図るため、銀行の業務の健全かつ適切な運営を期し、もつて国民経済の健全な発展に資することを目的とする。 -/
@[provision "1/1", term "この法律の目的に適う" paraphrase "国民経済の健全な発展に資することを目的とする" en "is consistent with the purpose of this Act" status "open"]
def «銀行法の目的に適う» (x : «第一条_目的に照らした判断») : Prop := x.«第一条_この法律の目的に適う» = true

instance (x : «第一条_目的に照らした判断») : Decidable («銀行法の目的に適う» x) := by
  unfold «銀行法の目的に適う»; infer_instance

/-! ## 第二項 -/

/-- 第二項: この法律の運用（内閣総理大臣その他の行政機関による処分その他の措置）に関する事実。 -/
@[provision "1/2"]
structure «第一条_この法律の運用» where
  /-- 当該運用に当たつて、銀行の業務の運営についての自主的な努力を尊重するよう配慮したか（判断を要する。）。 -/
  «第一条_銀行の自主的な努力を尊重するよう配慮した» : Bool
  deriving Repr, DecidableEq
attribute [provision "1/2", term "銀行の業務の運営についての自主的な努力を尊重するよう配慮した" paraphrase "銀行の業務の運営についての自主的な努力を尊重するよう配慮しなければならない" en "has had regard to respecting banks' voluntary efforts in managing their business"] «銀行法».«第一条_この法律の運用».«第一条_銀行の自主的な努力を尊重するよう配慮した»

/-- 第二項: この法律の運用に当たつては、銀行の業務の運営についての自主的な努力を尊重するよう配慮しなければ
ならない。この法律を運用する者が運用の間を通じて負う期限の定めのない義務。 -/
@[provision "1/2", term "銀行の業務の運営についての自主的な努力を尊重するよう配慮しなければならない" en "duty to have regard to respecting banks' voluntary efforts in managing their business"]
def «第一条第二項の配慮義務» (_x : «第一条_この法律の運用») : Option Deadline := some .continuing

/-- 第二項の義務を満たす: 銀行の業務の運営についての自主的な努力を尊重するよう配慮した（判断を要する。）。 -/
@[provision "1/2", term "銀行の業務の運営についての自主的な努力を尊重するよう配慮した" paraphrase "自主的な努力を尊重するよう配慮しなければならない" en "had regard to respecting banks' voluntary efforts in managing their business" status "open"]
def «第一条第二項の配慮義務を満たす» (x : «第一条_この法律の運用») : Prop :=
  ∀ _d ∈ («第一条第二項の配慮義務» x).toList, x.«第一条_銀行の自主的な努力を尊重するよう配慮した» = true

instance (x : «第一条_この法律の運用») : Decidable («第一条第二項の配慮義務を満たす» x) := by
  unfold «第一条第二項の配慮義務を満たす»; infer_instance

end «銀行法»
