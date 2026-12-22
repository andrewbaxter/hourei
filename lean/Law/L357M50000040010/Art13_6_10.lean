import Horei
import Law.L323AC0000000120.Organs
import Law.L356AC0000000059.Art2
import Law.L356AC0000000059.Art11
import Law.L357M50000040010.Art13_2_2

/-! # 銀行法施行規則 第十三条の六の十（電子決済手段及び暗号等資産の取得等に係る情報の安全管理措置）

* 第一項: 銀行は、電子決済手段（暗号等資産に該当するものを除く。）を取得し、又は保有することとなる業務について、
  当該業務に係る電子情報処理組織の管理を十分に行うための措置を講じなければならない。
* 第二項: 銀行は、暗号等資産を取得し、又は保有することとなる業務及び暗号等資産に係る投資助言業務について、同様の
  措置を講じなければならない。

いずれも期限の定めがないので継続的な義務（`.continuing`）とし、銀行が負い、特定の者に対して負うものではない
（`owedTo := .none`）。業務の内容及び方法に応じた措置を十分に講じているかは判断を含む入力とする。

関係による符号化（`Horei.Relation`）:
* 銀行は人、業務は法第二条第二十五項の実体 `«業務»` であり、「その営む業務」は第二条の `«業務を営む者»` が
  その銀行であることで判断する。銀行であるかは法第二条の `«銀行»`。
* 業務により取得し、又は保有することとなる財産は実体（`«第十三条の六の十の財産»`）であり、業務ごとにすべてを
  挙げる。電子決済手段・暗号等資産であるかはその財産の事実とする。
* 電子決済手段（資金決済に関する法律第二条第五項）は未符号化であり、財産についての一つの事実を読む PLACEHOLDER と
  する。暗号等資産（金融商品取引法第二条第二十四項第三号の二）は、第十三条の二の二の PLACEHOLDER
  `«第十三条の二の二_暗号等資産に係る»` が取引についてのものなので使えず、財産についての PLACEHOLDER を本条に置く
  （同法が符号化されれば同じ定義に置き換わる。）。
* 投資助言業務（金融商品取引法第二十八条第六項）は法第十一条の PLACEHOLDER `«銀行法».«投資助言業務»`（業務の上の
  定義）を用いる。投資助言が暗号等資産に係るかは、助言の対象となる財産（業務の事実。投資助言業務である場合に限つて
  問う。）のうちに暗号等資産があることで判断する。
-/

open Horei «銀行法»

namespace «銀行法施行規則»

instrument "357M50000040010" "357M50000040010_20260930_508M60000002086" "府省令" "銀行法施行規則"

/-! ## 事実 -/

/-- 業務により取得し、又は保有することとなる一の財産（又は投資助言の対象となる一の財産）。 -/
@[provision "13_6_10/1", term "取得し、又は保有することとなる" en "what is acquired or held through the business", entity]
structure «第十三条の六の十の財産» where
  deriving Repr, DecidableEq

/-- 第十三条の六の十の判断に必要な、銀行の営む業務とその取得等の対象となる財産についての事実。法第十一条の事実
（投資助言業務）と法第二条の業務の事実（業務を営む者）を拡張する。 -/
@[provision "13_6_10", situation]
structure «第十三条の六の十の事実» extends «第十一条の事実», «銀行業務等の事実» where
  /-- その業務により取得し、又は保有することとなる財産（すべてを挙げる。）。 -/
  «取得し又は保有することとなる財産» : Ref «業務» → List (Ref «第十三条の六の十の財産»)
  /-- その財産が資金決済に関する法律第二条第五項に規定する電子決済手段であるか（同法が符号化されるまでの入力）。 -/
  «資金決済に関する法律第二条第五項に規定する電子決済手段である» : Ref «第十三条の六の十の財産» → Bool
  /-- その財産が金融商品取引法第二条第二十四項第三号の二に規定する暗号等資産であるか（同法が符号化されるまでの
  入力）。 -/
  «金融商品取引法第二条第二十四項第三号の二に規定する暗号等資産である» : Ref «第十三条の六の十の財産» → Bool
  /-- 第二項: その業務が投資助言業務である場合に、その助言の対象となる財産（すべてを挙げる。その場合に限つて
  問う。）。 -/
  «投資助言の対象となる財産» : Ref «業務» → List (Ref «第十三条の六の十の財産»)
  /-- 当該業務の内容及び方法に応じ、当該業務に係る電子情報処理組織の管理を十分に行うための措置を講じているか
  （判断を含む。）。 -/
  «電子情報処理組織の管理を十分に行うための措置を講じている» : Ref «業務» → Bool
attribute [provision "13_6_10/1", term "取得し、又は保有することとなる" en "property acquired or held through the business"] «銀行法施行規則».«第十三条の六の十の事実».«取得し又は保有することとなる財産»
attribute [provision "13_6_10/1", term "電子決済手段" en "electronic payment instruments"] «銀行法施行規則».«第十三条の六の十の事実».«資金決済に関する法律第二条第五項に規定する電子決済手段である»
attribute [provision "13_6_10/1", term "暗号等資産" en "crypto-assets, etc."] «銀行法施行規則».«第十三条の六の十の事実».«金融商品取引法第二条第二十四項第三号の二に規定する暗号等資産である»
attribute [provision "13_6_10/1", term "当該業務の内容及び方法に応じ、当該業務に係る電子情報処理組織の管理を十分に行うための措置を講じ" en "takes measures for sufficient management of the electronic data processing system for the business, according to its content and methods"] «銀行法施行規則».«第十三条の六の十の事実».«電子情報処理組織の管理を十分に行うための措置を講じている»
attribute [provision "13_6_10/2", term "暗号等資産に係る投資助言業務" en "assets that are the subject of the investment advice"] «銀行法施行規則».«第十三条の六の十の事実».«投資助言の対象となる財産»

/-! ## 他の法令の定義（PLACEHOLDER） -/

-- PLACEHOLDER 421AC0000000059:2/5 «資金決済に関する法律第二条第五項の電子決済手段»
/-- 電子決済手段（資金決済に関する法律第二条第五項に規定する電子決済手段）。同法が符号化されるまでは入力とする。 -/
@[provision "13_6_10/1", term "電子決済手段"
    en "electronic payment instruments" status "external"]
def «資金決済に関する法律第二条第五項の電子決済手段» (w : «第十三条の六の十の事実»)
    («財産» : Ref «第十三条の六の十の財産») : Prop :=
  w.«資金決済に関する法律第二条第五項に規定する電子決済手段である» «財産» = true

instance (w : «第十三条の六の十の事実») (a : Ref «第十三条の六の十の財産») :
    Decidable («資金決済に関する法律第二条第五項の電子決済手段» w a) := by
  unfold «資金決済に関する法律第二条第五項の電子決済手段»; infer_instance

-- PLACEHOLDER 323AC0000000025:2/24/3_2 «第十三条の六の十_暗号等資産»
/-- 暗号等資産（金融商品取引法第二条第二十四項第三号の二に規定する暗号等資産）。同法が符号化されるまでは入力と
する。 -/
@[provision "13_6_10/1", term "暗号等資産" en "crypto-assets, etc." status "external"]
def «第十三条の六の十_暗号等資産» (w : «第十三条の六の十の事実») («財産» : Ref «第十三条の六の十の財産») : Prop :=
  w.«金融商品取引法第二条第二十四項第三号の二に規定する暗号等資産である» «財産» = true

instance (w : «第十三条の六の十の事実») (a : Ref «第十三条の六の十の財産») :
    Decidable («第十三条の六の十_暗号等資産» w a) := by
  unfold «第十三条の六の十_暗号等資産»; infer_instance

/-! ## 第一項 -/

/-- 第一項: 電子決済手段（暗号等資産に該当するものを除く。次条第一項において同じ。）。 -/
@[provision "13_6_10/1", term "電子決済手段（暗号等資産に該当するものを除く。次条第一項において同じ。）"
    en "electronic payment instruments (excluding those that are crypto-assets, etc.; the same applies in paragraph (1) of the following Article)"]
def «第十三条の六の十_電子決済手段» (w : «第十三条の六の十の事実») («財産» : Ref «第十三条の六の十の財産») : Prop :=
  unless' («資金決済に関する法律第二条第五項の電子決済手段» w «財産») («第十三条の六の十_暗号等資産» w «財産»)

instance (w : «第十三条の六の十の事実») (a : Ref «第十三条の六の十の財産») :
    Decidable («第十三条の六の十_電子決済手段» w a) := by
  unfold «第十三条の六の十_電子決済手段»; infer_instance

/-- 第一項: 電子決済手段を取得し、又は保有することとなる業務。 -/
@[provision "13_6_10/1", term "電子決済手段（暗号等資産に該当するものを除く。次条第一項において同じ。）を取得し、又は保有することとなる業務" en "business through which electronic payment instruments are acquired or held"]
def «第十三条の六の十第一項の業務» (w : «第十三条の六の十の事実») («業務» : Ref «業務») : Prop :=
  ∃ a ∈ w.«取得し又は保有することとなる財産» «業務», «第十三条の六の十_電子決済手段» w a

instance (w : «第十三条の六の十の事実») (u : Ref «業務») : Decidable («第十三条の六の十第一項の業務» w u) := by
  unfold «第十三条の六の十第一項の業務»; infer_instance

/-- 銀行が、その業務を営む（「その営む業務」）。 -/
@[provision "13_6_10/1", term "銀行は、その営む業務" en "the bank, the business it carries on"]
def «第十三条の六の十_銀行が営む業務» (w : «第十三条の六の十の事実») («銀行» : Ref «民法».«人»)
    («業務» : Ref «業務») : Prop :=
  «銀行法».«銀行» w.«to銀行の事実» «銀行» ∧ w.«業務を営む者» «業務» = «銀行»

instance (w : «第十三条の六の十の事実») (b : Ref «民法».«人») (u : Ref «業務») :
    Decidable («第十三条の六の十_銀行が営む業務» w b u) := by
  unfold «第十三条の六の十_銀行が営む業務»; infer_instance

/-- 第一項・第二項: 業務の内容及び方法に応じ、当該業務に係る電子情報処理組織の管理を十分に行うための措置（十分で
あるかは判断を含む。）を講じている。 -/
@[provision "13_6_10/1", term "当該業務の内容及び方法に応じ、当該業務に係る電子情報処理組織の管理を十分に行うための措置を講じ"
    en "takes measures for sufficient management of the electronic data processing system for the business, according to its content and methods" status "open"]
def «第十三条の六の十_管理を十分に行うための措置を講じている» (w : «第十三条の六の十の事実») («業務» : Ref «業務») :
    Prop :=
  w.«電子情報処理組織の管理を十分に行うための措置を講じている» «業務» = true

instance (w : «第十三条の六の十の事実») (u : Ref «業務») :
    Decidable («第十三条の六の十_管理を十分に行うための措置を講じている» w u) := by
  unfold «第十三条の六の十_管理を十分に行うための措置を講じている»; infer_instance

/-- 第一項: 銀行は、その営む業務のうち、電子決済手段（暗号等資産に該当するものを除く。）を取得し、又は保有する
こととなる業務について、当該業務の内容及び方法に応じ、当該業務に係る電子情報処理組織の管理を十分に行うための措置を
講じなければならない（期限の定めがないので継続的な義務。特定の者に対して負うものではない。）。 -/
@[provision "13_6_10/1", term "銀行は、その営む業務のうち、電子決済手段（暗号等資産に該当するものを除く。次条第一項において同じ。）を取得し、又は保有することとなる業務について、当該業務の内容及び方法に応じ、当該業務に係る電子情報処理組織の管理を十分に行うための措置を講じなければならない"
    en "a bank must take measures for sufficient management of the electronic data processing system for its business of acquiring or holding electronic payment instruments"]
def «第十三条の六の十第一項の措置義務» (w : «第十三条の六の十の事実») («銀行» : Ref «民法».«人»)
    («業務» : Ref «業務») : Option (Duty «民法».«人» «国家行政組織法».«行政機関») :=
  if «第十三条の六の十_銀行が営む業務» w «銀行» «業務» ∧ «第十三条の六の十第一項の業務» w «業務» then
    some { obligor := .person «銀行», owedTo := .none, deadline := .continuing }
  else none

/-- 第一項の措置義務を満たす。 -/
@[provision "13_6_10/1"]
def «第十三条の六の十第一項の措置義務を満たす» (w : «第十三条の六の十の事実») («銀行» : Ref «民法».«人»)
    («業務» : Ref «業務») : Prop :=
  ∀ _d ∈ («第十三条の六の十第一項の措置義務» w «銀行» «業務»).toList,
    «第十三条の六の十_管理を十分に行うための措置を講じている» w «業務»

instance (w : «第十三条の六の十の事実») (b : Ref «民法».«人») (u : Ref «業務») :
    Decidable («第十三条の六の十第一項の措置義務を満たす» w b u) := by
  unfold «第十三条の六の十第一項の措置義務を満たす»; infer_instance

/-! ## 第二項 -/

/-- 第二項: 暗号等資産を取得し、又は保有することとなる業務。 -/
@[provision "13_6_10/2", term "暗号等資産を取得し、又は保有することとなる業務" en "business through which crypto-assets, etc. are acquired or held"]
def «第十三条の六の十第二項_暗号等資産を取得し又は保有することとなる業務» (w : «第十三条の六の十の事実»)
    («業務» : Ref «業務») : Prop :=
  ∃ a ∈ w.«取得し又は保有することとなる財産» «業務», «第十三条の六の十_暗号等資産» w a

instance (w : «第十三条の六の十の事実») (u : Ref «業務») :
    Decidable («第十三条の六の十第二項_暗号等資産を取得し又は保有することとなる業務» w u) := by
  unfold «第十三条の六の十第二項_暗号等資産を取得し又は保有することとなる業務»; infer_instance

/-- 第二項: 暗号等資産に係る投資助言業務（金融商品取引法第二十八条第六項に規定する投資助言業務をいう。次条第二項及び
第十七条の三第二項第十四号において同じ。）。 -/
@[provision "13_6_10/2", term "暗号等資産に係る投資助言業務（金融商品取引法第二十八条第六項に規定する投資助言業務をいう。次条第二項及び第十七条の三第二項第十四号において同じ。）"
    en "investment advisory business concerning crypto-assets, etc. (as provided in Article 28(6) of the Financial Instruments and Exchange Act)"]
def «第十三条の六の十第二項_暗号等資産に係る投資助言業務» (w : «第十三条の六の十の事実») («業務» : Ref «業務») :
    Prop :=
  «投資助言業務» w.«to第十一条の事実» «業務» ∧
  ∃ a ∈ w.«投資助言の対象となる財産» «業務», «第十三条の六の十_暗号等資産» w a

instance (w : «第十三条の六の十の事実») (u : Ref «業務») :
    Decidable («第十三条の六の十第二項_暗号等資産に係る投資助言業務» w u) := by
  unfold «第十三条の六の十第二項_暗号等資産に係る投資助言業務»; infer_instance

/-- 第二項: 暗号等資産を取得し、又は保有することとなる業務及び暗号等資産に係る投資助言業務。 -/
@[provision "13_6_10/2", term "暗号等資産を取得し、又は保有することとなる業務及び暗号等資産に係る投資助言業務（金融商品取引法第二十八条第六項に規定する投資助言業務をいう。次条第二項及び第十七条の三第二項第十四号において同じ。）"
    en "business through which crypto-assets, etc. are acquired or held and investment advisory business concerning crypto-assets, etc."]
def «第十三条の六の十第二項の業務» (w : «第十三条の六の十の事実») («業務» : Ref «業務») : Prop :=
  «第十三条の六の十第二項_暗号等資産を取得し又は保有することとなる業務» w «業務» ∨
  «第十三条の六の十第二項_暗号等資産に係る投資助言業務» w «業務»

instance (w : «第十三条の六の十の事実») (u : Ref «業務») : Decidable («第十三条の六の十第二項の業務» w u) := by
  unfold «第十三条の六の十第二項の業務»; infer_instance

/-- 第二項: 銀行は、その営む業務のうち、暗号等資産を取得し、又は保有することとなる業務及び暗号等資産に係る投資助言
業務について、これらの業務の内容及び方法に応じ、当該業務に係る電子情報処理組織の管理を十分に行うための措置を講じな
ければならない（期限の定めがないので継続的な義務。特定の者に対して負うものではない。）。 -/
@[provision "13_6_10/2", term "銀行は、その営む業務のうち、暗号等資産を取得し、又は保有することとなる業務及び暗号等資産に係る投資助言業務（金融商品取引法第二十八条第六項に規定する投資助言業務をいう。次条第二項及び第十七条の三第二項第十四号において同じ。）について、これらの業務の内容及び方法に応じ、当該業務に係る電子情報処理組織の管理を十分に行うための措置を講じなければならない"
    en "a bank must take measures for sufficient management of the electronic data processing system for its crypto-asset business and crypto-asset investment advisory business"]
def «第十三条の六の十第二項の措置義務» (w : «第十三条の六の十の事実») («銀行» : Ref «民法».«人»)
    («業務» : Ref «業務») : Option (Duty «民法».«人» «国家行政組織法».«行政機関») :=
  if «第十三条の六の十_銀行が営む業務» w «銀行» «業務» ∧ «第十三条の六の十第二項の業務» w «業務» then
    some { obligor := .person «銀行», owedTo := .none, deadline := .continuing }
  else none

/-- 第二項の措置義務を満たす。 -/
@[provision "13_6_10/2"]
def «第十三条の六の十第二項の措置義務を満たす» (w : «第十三条の六の十の事実») («銀行» : Ref «民法».«人»)
    («業務» : Ref «業務») : Prop :=
  ∀ _d ∈ («第十三条の六の十第二項の措置義務» w «銀行» «業務»).toList,
    «第十三条の六の十_管理を十分に行うための措置を講じている» w «業務»

instance (w : «第十三条の六の十の事実») (b : Ref «民法».«人») (u : Ref «業務») :
    Decidable («第十三条の六の十第二項の措置義務を満たす» w b u) := by
  unfold «第十三条の六の十第二項の措置義務を満たす»; infer_instance

end «銀行法施行規則»
