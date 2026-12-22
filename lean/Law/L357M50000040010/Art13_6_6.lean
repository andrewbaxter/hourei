import Horei
import Law.L129AC0000000089.Persons
import Law.L323AC0000000120.Organs
import Law.L356AC0000000059.Art2

/-! # 銀行法施行規則 第十三条の六の六（返済能力情報の取扱い）

銀行は、信用情報に関する機関（資金需要者の借入金返済能力に関する情報の収集及び銀行に対する当該情報の提供を行う
もの）から提供を受けた情報であつて個人である資金需要者の借入金返済能力に関するものを、資金需要者の返済能力の調査
以外の目的のために利用しないことを確保するための措置を講じなければならない。

* 銀行であるかは法第二条の `«銀行»`、個人であるかは `«民法».«個人»` による。
* 信用情報に関する機関は本条の括弧書の定義により、情報を提供した者が資金需要者の借入金返済能力に関する情報の収集
  及び銀行に対する当該情報の提供を行うかで判断する。
* 期限の定めがないので継続的な義務（`.continuing`）とし、銀行が当該情報の提供を受けている場合に生ずるものとする。
  銀行が負い、特定の者に対して負うものではない。措置が目的外の利用をしないことを確保するに足りるかは判断を要する
  事項（`status "open"`）とする。

関係による符号化（`Horei.Relation`）:

* 銀行、情報を提供した者（信用情報に関する機関であるかを問われる者）及び資金需要者は人（`Ref «民法».«人»`）であり、
  規定は銀行を `«銀行»` として受け取る。銀行が提供を受けた一の情報は実体（`«第十三条の六の六_提供を受けた情報»`）
  であり、その銀行が提供を受けた情報を `«第十三条の六の六_提供を受けた情報の一覧»` がすべて挙げる。
* 情報を提供した者と情報に係る資金需要者は情報の事実（人を返す）であり、提供した者が情報の収集及び銀行に対する
  提供を行うかはその人の事実、資金需要者が個人であるかはその人の `«人としての事実»` で問う（旧符号化では情報の
  記録の中に提供した者の記録と資金需要者の `«民法».«人»` を持っていた。）。同じ機関が複数の情報を提供しても、その
  業務は一度だけ問う。
* 措置を講じているかは銀行の事実である。
-/

open Horei «銀行法»

namespace «銀行法施行規則»

instrument "357M50000040010" "357M50000040010_20260930_508M60000002086" "府省令" "銀行法施行規則"

/-! ## 事実 -/

/-- 第一項: 銀行が提供を受けた一の情報。 -/
@[provision "13_6_6/1", term "提供を受けた情報" en "information received", entity]
structure «第十三条の六の六_提供を受けた情報» where
  deriving Repr, DecidableEq

/-- 第一項: 銀行の返済能力情報の取扱いに関する事実。 -/
@[provision "13_6_6/1", situation]
structure «第十三条の六の六の事実» extends «銀行の事実», «民法».«人の事実» where
  /-- その者が提供を受けた情報（すべて）。 -/
  «第十三条の六の六_提供を受けた情報の一覧» :
    («提供を受けた者» : Ref «民法».«人») → List (Ref «第十三条の六の六_提供を受けた情報»)
  /-- 当該情報を提供した者。 -/
  «第十三条の六の六_情報を提供した者» : Ref «第十三条の六の六_提供を受けた情報» → Ref «民法».«人»
  /-- その者が資金需要者の借入金返済能力に関する情報の収集を行うか。 -/
  «第十三条の六の六_借入金返済能力に関する情報の収集を行う» : Ref «民法».«人» → Bool
  /-- その者が銀行に対する当該情報の提供を行うか。 -/
  «第十三条の六の六_銀行に対する当該情報の提供を行う» : Ref «民法».«人» → Bool
  /-- 当該情報に係る資金需要者（個人であるかはその人の事実で問う。）。 -/
  «第十三条の六の六_情報に係る資金需要者» : Ref «第十三条の六の六_提供を受けた情報» → Ref «民法».«人»
  /-- 当該情報が資金需要者の借入金返済能力に関するものであるか。 -/
  «第十三条の六の六_借入金返済能力に関する情報である» : Ref «第十三条の六の六_提供を受けた情報» → Bool
  /-- その者が、当該情報を資金需要者の返済能力の調査以外の目的のために利用しないことを確保するための措置を講じて
  いるか（判断を要する。）。 -/
  «第十三条の六の六_目的外利用をしないことを確保するための措置を講じている» : Ref «民法».«人» → Bool
attribute [provision "13_6_6/1", term "提供を受けた情報" en "information it has received"] «銀行法施行規則».«第十三条の六の六の事実».«第十三条の六の六_提供を受けた情報の一覧»
attribute [provision "13_6_6/1", term "信用情報に関する機関（資金需要者の借入金返済能力に関する情報の収集及び銀行に対する当該情報の提供を行うものをいう。）から提供を受けた情報" en "information received from a credit information agency (the provider)"] «銀行法施行規則».«第十三条の六の六の事実».«第十三条の六の六_情報を提供した者»
attribute [provision "13_6_6/1", term "資金需要者の借入金返済能力に関する情報の収集" "を行う" en "collects information on fund seekers' capacity to repay borrowings"] «銀行法施行規則».«第十三条の六の六の事実».«第十三条の六の六_借入金返済能力に関する情報の収集を行う»
attribute [provision "13_6_6/1", term "銀行に対する当該情報の提供を行う" en "provides the information to banks"] «銀行法施行規則».«第十三条の六の六の事実».«第十三条の六の六_銀行に対する当該情報の提供を行う»
attribute [provision "13_6_6/1", term "個人である資金需要者の借入金返済能力に関するもの" en "the (individual) fund seeker whose capacity to repay borrowings the information concerns"] «銀行法施行規則».«第十三条の六の六の事実».«第十三条の六の六_情報に係る資金需要者»
attribute [provision "13_6_6/1", term "資金需要者の借入金返済能力に関するもの" en "concerns a fund seeker's capacity to repay borrowings"] «銀行法施行規則».«第十三条の六の六の事実».«第十三条の六の六_借入金返済能力に関する情報である»
attribute [provision "13_6_6/1", term "資金需要者の返済能力の調査以外の目的のために利用しないことを確保するための措置を講じ" en "takes measures to ensure the information is not used for purposes other than investigating fund seekers' repayment capacity"] «銀行法施行規則».«第十三条の六の六の事実».«第十三条の六の六_目的外利用をしないことを確保するための措置を講じている»

/-! ## 第一項 -/

/-- 第一項: 「信用情報に関する機関」とは、資金需要者の借入金返済能力に関する情報の収集及び銀行に対する当該情報の
提供を行うものをいう。 -/
@[provision "13_6_6/1", term "信用情報に関する機関（資金需要者の借入金返済能力に関する情報の収集及び銀行に対する当該情報の提供を行うものをいう" en "credit information agency (one that collects information on fund seekers' capacity to repay borrowings and provides it to banks)"]
def «第十三条の六の六_信用情報に関する機関» (w : «第十三条の六の六の事実») («機関» : Ref «民法».«人») : Prop :=
  w.«第十三条の六の六_借入金返済能力に関する情報の収集を行う» «機関» = true ∧
    w.«第十三条の六の六_銀行に対する当該情報の提供を行う» «機関» = true

instance (w : «第十三条の六の六の事実») (o : Ref «民法».«人») :
    Decidable («第十三条の六の六_信用情報に関する機関» w o) := by
  unfold «第十三条の六の六_信用情報に関する機関»; infer_instance

/-- 第一項: 信用情報に関する機関から提供を受けた情報であつて個人である資金需要者の借入金返済能力に関するもの。 -/
@[provision "13_6_6/1", term "信用情報に関する機関（資金需要者の借入金返済能力に関する情報の収集及び銀行に対する当該情報の提供を行うものをいう。）から提供を受けた情報であつて個人である資金需要者の借入金返済能力に関するもの" en "information received from a credit information agency that concerns the capacity of an individual fund seeker to repay borrowings"]
def «第十三条の六の六_返済能力情報» (w : «第十三条の六の六の事実»)
    («情報» : Ref «第十三条の六の六_提供を受けた情報») : Prop :=
  «第十三条の六の六_信用情報に関する機関» w (w.«第十三条の六の六_情報を提供した者» «情報») ∧
    «民法».«個人» (w.«人としての事実» (w.«第十三条の六の六_情報に係る資金需要者» «情報»)) ∧
    w.«第十三条の六の六_借入金返済能力に関する情報である» «情報» = true

instance (w : «第十三条の六の六の事実») (i : Ref «第十三条の六の六_提供を受けた情報») :
    Decidable («第十三条の六の六_返済能力情報» w i) := by
  unfold «第十三条の六の六_返済能力情報»; infer_instance

/-- 第一項: 資金需要者の返済能力の調査以外の目的のために利用しないことを確保するための措置（足りるかは判断を
要する。）を講じている。 -/
@[provision "13_6_6/1", term "資金需要者の返済能力の調査以外の目的のために利用しないことを確保するための措置を講じ" en "takes measures to ensure the information is not used for purposes other than investigating fund seekers' repayment capacity" status "open"]
def «第十三条の六の六_措置を講じている» (w : «第十三条の六の六の事実») («銀行» : Ref «民法».«人») : Prop :=
  w.«第十三条の六の六_目的外利用をしないことを確保するための措置を講じている» «銀行» = true

instance (w : «第十三条の六の六の事実») (b : Ref «民法».«人») : Decidable («第十三条の六の六_措置を講じている» w b) := by
  unfold «第十三条の六の六_措置を講じている»; infer_instance

/-- 第一項: 銀行は、返済能力情報（信用情報に関する機関から提供を受けた個人である資金需要者の借入金返済能力に関する
情報）を、資金需要者の返済能力の調査以外の目的のために利用しないことを確保するための措置を講じなければならない
（期限の定めがないので継続的な義務。当該情報の提供を受けている場合に生ずる。銀行が負い、特定の者に対して負う
ものではない。）。 -/
@[provision "13_6_6/1", term "銀行は、信用情報に関する機関（資金需要者の借入金返済能力に関する情報の収集及び銀行に対する当該情報の提供を行うものをいう。）から提供を受けた情報であつて個人である資金需要者の借入金返済能力に関するものを、資金需要者の返済能力の調査以外の目的のために利用しないことを確保するための措置を講じなければならない" en "a bank must take measures to ensure that information received from a credit information agency on the capacity of individual fund seekers to repay borrowings is not used for purposes other than investigating their repayment capacity"]
def «第十三条の六の六の措置義務» (w : «第十三条の六の六の事実») («銀行» : Ref «民法».«人») :
    Option (Duty «民法».«人» «国家行政組織法».«行政機関») :=
  if «銀行法».«銀行» w.«to銀行の事実» «銀行» ∧
      ∃ i ∈ w.«第十三条の六の六_提供を受けた情報の一覧» «銀行», «第十三条の六の六_返済能力情報» w i then
    some { obligor := .person «銀行», owedTo := .none, deadline := .continuing }
  else none

/-- 第一項の措置義務を満たす。 -/
@[provision "13_6_6/1"]
def «第十三条の六の六の措置義務を満たす» (w : «第十三条の六の六の事実») («銀行» : Ref «民法».«人») : Prop :=
  ∀ _d ∈ («第十三条の六の六の措置義務» w «銀行»).toList, «第十三条の六の六_措置を講じている» w «銀行»

instance (w : «第十三条の六の六の事実») (b : Ref «民法».«人») : Decidable («第十三条の六の六の措置義務を満たす» w b) := by
  unfold «第十三条の六の六の措置義務を満たす»; infer_instance

end «銀行法施行規則»
