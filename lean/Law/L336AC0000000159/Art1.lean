import Horei
import Law.L129AC0000000089.Persons
import Law.L323AC0000000120.Organs

/-!
# 割賦販売法 第一条（目的及び運用上の配慮） — この法律の目的と、運用に当たつての中小商業者への留意

第二項（この法律の運用に当たつて割賦販売等を行う中小商業者の事業の安定及び振興に留意する義務）を符号化する。
第一項（目的）は、この法律の目的を法律が名指す一の実体（`«この法律の目的»`）として置く。目的は規定を読む指針で、それ自体は事実から何も決めないので、目的を使って判断する定義はない。

関係による符号化（`Horei.Relation`）:
* 第二項はこの法律を運用する行政機関（経済産業大臣、内閣総理大臣その他）の義務である。一の運用（処分その他の
  措置）は実体（`«この法律の運用»`）であり、それをする行政機関（`«運用をする行政機関»`）が義務を負う
  （`.organ`）。義務は特定の者に対して負うものではなく（`owedTo := .none`）、期限の定めのない継続的な義務
  （`.continuing`）とする。留意したかは判断を要する、その運用についての事実とする。
-/

open Horei

namespace «割賦販売法»

instrument "336AC0000000159" "336AC0000000159_20250601_504AC0000000068" "法律" "割賦販売法"

/-! Declarations are named within the article: `«割賦販売法».«第一条».«第二項の留意義務»`. -/
namespace «第一条»

/-! ## 実体と事実 -/

/-- 第一項: 目的（この法律が目的とするもの）。 -/
@[provision "1/1", term "目的" en "purpose", entity]
structure «第一条_目的» where
  deriving Repr, DecidableEq

/-- 第一項: この法律の目的。規定を読む指針であり、それ自体は事実から何も決めない。 -/
@[provision "1/1", term "この法律は、割賦販売等に係る取引の公正の確保、購入者等が受けることのある損害の防止及びクレジットカード番号等の適切な管理等に必要な措置を講ずることにより、割賦販売等に係る取引の健全な発達を図るとともに、購入者等の利益を保護し、あわせて商品等の流通及び役務の提供を円滑にし、もつて国民経済の発展に寄与することを目的とする。" en "this Act aims, by taking the measures necessary to ensure fair dealing in instalment sales and the like, to prevent losses purchasers may suffer and to manage credit card numbers properly, to promote the sound development of such dealing, to protect purchasers' interests, to facilitate the distribution of goods and the provision of services, and thereby to contribute to the development of the national economy"]
def «この法律の目的» : Ref «第一条_目的» := named% "割賦販売法の目的"

/-- 第二項: この法律の一の運用（行政機関による処分その他の措置）。 -/
@[provision "1/2", term "この法律の運用" en "administration of this Act", entity]
structure «この法律の運用» where
  deriving Repr, DecidableEq

/-- 第一条の判断に必要な、この法律の運用に関する事実。 -/
@[provision "1/2", situation]
structure «第一条の事実» where
  /-- 第二項: その運用をする行政機関（この法律を運用する者）。 -/
  «運用をする行政機関» : Ref «この法律の運用» → Ref «国家行政組織法».«行政機関»
  /-- 第二項: 当該運用に当たつて、割賦販売等を行う中小商業者の事業の安定及び振興に留意したか（判断を要する。）。 -/
  «中小商業者の事業の安定及び振興に留意した» : Ref «この法律の運用» → Bool
attribute [provision "1/2", term "この法律の運用にあたつては" en "in administering this Act"] «割賦販売法».«第一条».«第一条の事実».«運用をする行政機関»
attribute [provision "1/2", term "割賦販売等を行なう中小商業者の事業の安定及び振興に留意" en "have regard to the stability and promotion of the business of small and medium-sized merchants engaged in instalment sales and the like"] «割賦販売法».«第一条».«第一条の事実».«中小商業者の事業の安定及び振興に留意した»

/-! ## 第二項 -/

/-- 第二項: この法律の運用にあたつては、割賦販売等を行なう中小商業者の事業の安定及び振興に留意しなければ
ならない。その運用をする行政機関が負う、期限の定めのない継続的な義務（特定の者に対して負うものではない。）。 -/
@[provision "1/2", term "この法律の運用にあたつては、割賦販売等を行なう中小商業者の事業の安定及び振興に留意しなければならない" en "in administering this Act, regard must be had to the stability and promotion of the business of small and medium-sized merchants engaged in instalment sales and the like"]
def «第二項の留意義務» (w : «第一条の事実») («運用» : Ref «この法律の運用») :
    Option (Duty «民法».«人» «国家行政組織法».«行政機関») :=
  some { obligor := .organ (w.«運用をする行政機関» «運用»), owedTo := .none, deadline := .continuing }

/-- 第二項の義務を満たす: 割賦販売等を行う中小商業者の事業の安定及び振興に留意した（判断を要する。）。 -/
@[provision "1/2"]
def «第二項の留意義務を満たす» (w : «第一条の事実») («運用» : Ref «この法律の運用») : Prop :=
  ∀ _d ∈ («第二項の留意義務» w «運用»).toList, w.«中小商業者の事業の安定及び振興に留意した» «運用» = true

instance (w : «第一条の事実») (x : Ref «この法律の運用») : Decidable («第二項の留意義務を満たす» w x) := by
  unfold «第二項の留意義務を満たす»; infer_instance

end «第一条»

end «割賦販売法»
