import Horei
import Law.L129AC0000000089.Persons
import Law.L323AC0000000120.Organs
import Law.L356AC0000000059.Art2

/-! # 銀行法施行規則 第十三条の六の七（特別の非公開情報の取扱い）

第一項（銀行は、その取り扱う個人である顧客に関する人種、信条、門地、本籍地、保健医療又は犯罪経歴についての
情報その他の特別の非公開情報を、適切な業務の運営の確保その他必要と認められる目的以外の目的のために利用しない
ことを確保するための措置を講じなければならない。）を符号化する。

* 本条は法第十二条の二第二項の「その業務に関して取得した顧客に関する情報の適正な取扱い」の一部を定めるもので、
  同項の委任事項全体（Art12_2 の `«第十二条の二第二項の顧客に関する情報の適正な取扱い»`）の一部にとどまるため
  `defines` 属性は置かない。
* 義務を負う銀行は法第二条第一項の `«銀行法».«銀行»` で判断する。顧客が個人であるかは `«民法».«個人»` による。
* 「特別の非公開情報」（その業務上知り得た公表されていない情報）は本条で定義する。列挙された情報（人種、信条、門地、
  本籍地、保健医療、犯罪経歴）以外の情報が「その他の特別の」情報に当たるかは判断を要する（`status "open"`）。
* 義務は、銀行が特別の非公開情報を取り扱うときに生じ、期限の定めがないので継続的な義務（`.continuing`）とする。
  銀行が負い、特定の者に対して負うものではない。「適切な業務の運営の確保その他必要と認められる目的」以外の目的の
  ために利用しないことを確保するための措置を講じているかは判断を要する入力とする。

関係による符号化（`Horei.Relation`）:

* 銀行と顧客は人（`Ref «民法».«人»`）であり、規定は銀行を `«銀行»` として受け取る。顧客に関する一の情報は実体
  （`«第十三条の六の七_顧客に関する情報»`）であり、銀行が取り扱う情報を `«取り扱う顧客に関する情報»` がすべて
  挙げる。情報が関する顧客は人であり、個人であるかはその人の事実（`«人としての事実»`）で問う。
* 「その業務上知り得た」は情報と銀行との事実とする（同じ情報を、ある銀行は業務上知り得、他の銀行はそうでない
  ことがある。）。内容の別、その他の特別の情報であるか、公表されているかは情報の事実である。
* 措置を講じているかは銀行の事実である。
-/

open Horei «銀行法»

namespace «銀行法施行規則»

instrument "357M50000040010" "357M50000040010_20260930_508M60000002086" "府省令" "銀行法施行規則"

/-! ## 事実 -/

/-- 第一項: 情報が何についての情報であるかの別。 -/
@[provision "13_6_7/1", term "人種、信条、門地、本籍地、保健医療又は犯罪経歴についての情報" en "information on race, creed, family origin, registered domicile, health care or criminal record"]
inductive «第十三条の六の七_情報の内容の別» where
  /-- 人種についての情報。 -/
  | «人種»
  /-- 信条についての情報。 -/
  | «信条»
  /-- 門地についての情報。 -/
  | «門地»
  /-- 本籍地についての情報。 -/
  | «本籍地»
  /-- 保健医療についての情報。 -/
  | «保健医療»
  /-- 犯罪経歴についての情報。 -/
  | «犯罪経歴»
  /-- その他の情報。 -/
  | «その他»
  deriving Repr, DecidableEq

/-- 第一項: 銀行が取り扱う顧客に関する一の情報。 -/
@[provision "13_6_7/1", term "個人である顧客に関する人種、信条、門地、本籍地、保健医療又は犯罪経歴についての情報その他の特別の非公開情報" en "information on an individual customer (race, creed, ..., or other special non-public information)", entity]
structure «第十三条の六の七_顧客に関する情報» where
  deriving Repr, DecidableEq

/-- 第一項: 銀行とその取り扱う情報及び措置に関する事実。 -/
@[provision "13_6_7/1", situation]
structure «第十三条の六の七の事実» extends «銀行の事実», «民法».«人の事実» where
  /-- その者が取り扱う顧客に関する情報（すべて）。 -/
  «取り扱う顧客に関する情報» : («銀行» : Ref «民法».«人») → List (Ref «第十三条の六の七_顧客に関する情報»)
  /-- 当該情報が関する顧客（個人であるかはその人の事実で問う。）。 -/
  «第十三条の六の七_情報が関する顧客» : Ref «第十三条の六の七_顧客に関する情報» → Ref «民法».«人»
  /-- 当該情報が何についての情報であるか。 -/
  «第十三条の六の七_情報の内容» : Ref «第十三条の六の七_顧客に関する情報» → «第十三条の六の七_情報の内容の別»
  /-- 列挙された情報以外の情報である場合に、それらに類する特別の情報であるか（判断を要する。）。 -/
  «第十三条の六の七_その他の特別の情報である» : Ref «第十三条の六の七_顧客に関する情報» → Bool
  /-- その銀行がその業務上知り得た情報であるか。 -/
  «第十三条の六の七_業務上知り得た» :
    («情報» : Ref «第十三条の六の七_顧客に関する情報») → («銀行» : Ref «民法».«人») → Bool
  /-- 公表されている情報であるか。 -/
  «第十三条の六の七_公表されている» : Ref «第十三条の六の七_顧客に関する情報» → Bool
  /-- その者が、特別の非公開情報を、適切な業務の運営の確保その他必要と認められる目的以外の目的のために利用しない
  ことを確保するための措置を講じているか（必要と認められる目的か、確保するに足りるかは判断を要する。）。 -/
  «特別の非公開情報を目的外に利用しないことを確保するための措置を講じている» : Ref «民法».«人» → Bool
attribute [provision "13_6_7/1", term "人種" en "race"] «銀行法施行規則».«第十三条の六の七_情報の内容の別».«人種»
attribute [provision "13_6_7/1", term "信条" en "creed"] «銀行法施行規則».«第十三条の六の七_情報の内容の別».«信条»
attribute [provision "13_6_7/1", term "門地" en "family origin"] «銀行法施行規則».«第十三条の六の七_情報の内容の別».«門地»
attribute [provision "13_6_7/1", term "本籍地" en "registered domicile"] «銀行法施行規則».«第十三条の六の七_情報の内容の別».«本籍地»
attribute [provision "13_6_7/1", term "保健医療" en "health care"] «銀行法施行規則».«第十三条の六の七_情報の内容の別».«保健医療»
attribute [provision "13_6_7/1", term "犯罪経歴" en "criminal record"] «銀行法施行規則».«第十三条の六の七_情報の内容の別».«犯罪経歴»
attribute [provision "13_6_7/1", term "その他" en "other"] «銀行法施行規則».«第十三条の六の七_情報の内容の別».«その他»
attribute [provision "13_6_7/1", term "その取り扱う個人である顧客に関する人種、信条、門地、本籍地、保健医療又は犯罪経歴についての情報その他の特別の非公開情報" en "information on individual customers handled by the bank"] «銀行法施行規則».«第十三条の六の七の事実».«取り扱う顧客に関する情報»
attribute [provision "13_6_7/1", term "個人である顧客に関する" en "the individual customer the information concerns"] «銀行法施行規則».«第十三条の六の七の事実».«第十三条の六の七_情報が関する顧客»
attribute [provision "13_6_7/1", term "人種、信条、門地、本籍地、保健医療又は犯罪経歴についての情報" en "subject matter of the information (race, creed, family origin, registered domicile, health care or criminal record)"] «銀行法施行規則».«第十三条の六の七の事実».«第十三条の六の七_情報の内容»
attribute [provision "13_6_7/1", term "その他の特別の" en "is other special information"] «銀行法施行規則».«第十三条の六の七の事実».«第十三条の六の七_その他の特別の情報である»
attribute [provision "13_6_7/1", term "その業務上知り得た" en "was learned in the course of the bank's business"] «銀行法施行規則».«第十三条の六の七の事実».«第十三条の六の七_業務上知り得た»
attribute [provision "13_6_7/1", term "公表されてい" en "has been made public"] «銀行法施行規則».«第十三条の六の七の事実».«第十三条の六の七_公表されている»
attribute [provision "13_6_7/1", term "適切な業務の運営の確保その他必要と認められる目的以外の目的のために利用しないことを確保するための措置を講じ" en "takes measures to ensure the information is not used for purposes other than ensuring proper business operation or other purposes deemed necessary"] «銀行法施行規則».«第十三条の六の七の事実».«特別の非公開情報を目的外に利用しないことを確保するための措置を講じている»

/-! ## 第一項 定義 -/

/-- 第一項: 非公開情報（その業務上知り得た公表されていない情報をいう。）。銀行がその業務上知り得た情報である。 -/
@[provision "13_6_7/1", term "その業務上知り得た公表されていない情報" en "information learned in the course of its business that has not been made public"]
def «第十三条の六の七_非公開情報» (w : «第十三条の六の七の事実») («銀行» : Ref «民法».«人»)
    (i : Ref «第十三条の六の七_顧客に関する情報») : Prop :=
  w.«第十三条の六の七_業務上知り得た» i «銀行» = true ∧ w.«第十三条の六の七_公表されている» i = false

instance (w : «第十三条の六の七の事実») (b : Ref «民法».«人») (i : Ref «第十三条の六の七_顧客に関する情報») :
    Decidable («第十三条の六の七_非公開情報» w b i) := by
  unfold «第十三条の六の七_非公開情報»; infer_instance

/-- 第一項: 「その他の特別の」情報（列挙された情報に類する特別の情報か。判断を要する。）。 -/
@[provision "13_6_7/1", term "その他の特別の" en "other special" status "open"]
def «第十三条の六の七_その他の特別の情報» (w : «第十三条の六の七の事実»)
    (i : Ref «第十三条の六の七_顧客に関する情報») : Prop :=
  w.«第十三条の六の七_その他の特別の情報である» i = true

instance (w : «第十三条の六の七の事実») (i : Ref «第十三条の六の七_顧客に関する情報») :
    Decidable («第十三条の六の七_その他の特別の情報» w i) := by
  unfold «第十三条の六の七_その他の特別の情報»; infer_instance

/-- 第一項: 人種、信条、門地、本籍地、保健医療又は犯罪経歴についての情報その他の特別の情報である。 -/
@[provision "13_6_7/1", term "人種、信条、門地、本籍地、保健医療又は犯罪経歴についての情報その他の特別の" en "information on race, creed, family origin, registered domicile, health care or criminal record, or other special information"]
def «第十三条の六の七_特別の情報» (w : «第十三条の六の七の事実») (i : Ref «第十三条の六の七_顧客に関する情報») :
    Prop :=
  if w.«第十三条の六の七_情報の内容» i = .«その他» then «第十三条の六の七_その他の特別の情報» w i
  else True

instance (w : «第十三条の六の七の事実») (i : Ref «第十三条の六の七_顧客に関する情報») :
    Decidable («第十三条の六の七_特別の情報» w i) := by
  unfold «第十三条の六の七_特別の情報»; infer_instance

/-- 第一項: その銀行の取り扱う、個人である顧客に関する特別の非公開情報。 -/
@[provision "13_6_7/1", term "その取り扱う個人である顧客に関する人種、信条、門地、本籍地、保健医療又は犯罪経歴についての情報その他の特別の非公開情報（その業務上知り得た公表されていない情報をいう。）" en "special non-public information on individual customers handled by the bank (information learned in the course of its business that has not been made public)"]
def «第十三条の六の七_個人である顧客に関する特別の非公開情報» (w : «第十三条の六の七の事実»)
    («銀行» : Ref «民法».«人») (i : Ref «第十三条の六の七_顧客に関する情報») : Prop :=
  «民法».«個人» (w.«人としての事実» (w.«第十三条の六の七_情報が関する顧客» i)) ∧
  «第十三条の六の七_特別の情報» w i ∧
  «第十三条の六の七_非公開情報» w «銀行» i

instance (w : «第十三条の六の七の事実») (b : Ref «民法».«人») (i : Ref «第十三条の六の七_顧客に関する情報») :
    Decidable («第十三条の六の七_個人である顧客に関する特別の非公開情報» w b i) := by
  unfold «第十三条の六の七_個人である顧客に関する特別の非公開情報»; infer_instance

/-! ## 第一項 措置義務 -/

/-- 第一項: 特別の非公開情報を、適切な業務の運営の確保その他必要と認められる目的以外の目的のために利用しない
ことを確保するための措置（必要と認められる目的か、確保するに足りるかは判断を要する。）を講じている。 -/
@[provision "13_6_7/1", term "適切な業務の運営の確保その他必要と認められる目的以外の目的のために利用しないことを確保するための措置を講じ" en "takes measures to ensure the information is not used for purposes other than ensuring proper business operation or other purposes deemed necessary" status "open"]
def «第十三条の六の七_目的外利用をしないことを確保するための措置を講じている» (w : «第十三条の六の七の事実»)
    («銀行» : Ref «民法».«人») : Prop :=
  w.«特別の非公開情報を目的外に利用しないことを確保するための措置を講じている» «銀行» = true

instance (w : «第十三条の六の七の事実») (b : Ref «民法».«人») :
    Decidable («第十三条の六の七_目的外利用をしないことを確保するための措置を講じている» w b) := by
  unfold «第十三条の六の七_目的外利用をしないことを確保するための措置を講じている»; infer_instance

/-- 第一項: 銀行は、その取り扱う個人である顧客に関する特別の非公開情報を、適切な業務の運営の確保その他必要と
認められる目的以外の目的のために利用しないことを確保するための措置を講じなければならない（期限の定めがないので
継続的な義務。銀行が負い、特定の者に対して負うものではない。）。 -/
@[provision "13_6_7/1", term "銀行は、その取り扱う個人である顧客に関する人種、信条、門地、本籍地、保健医療又は犯罪経歴についての情報その他の特別の非公開情報（その業務上知り得た公表されていない情報をいう。）を、適切な業務の運営の確保その他必要と認められる目的以外の目的のために利用しないことを確保するための措置を講じなければならない" en "a bank must take measures to ensure that special non-public information on individual customers it handles is not used for purposes other than ensuring proper business operation or other purposes deemed necessary"]
def «第十三条の六の七第一項の措置義務» (w : «第十三条の六の七の事実») («銀行» : Ref «民法».«人») :
    Option (Duty «民法».«人» «国家行政組織法».«行政機関») :=
  if «銀行法».«銀行» w.«to銀行の事実» «銀行» ∧
      ∃ i ∈ w.«取り扱う顧客に関する情報» «銀行»,
        «第十三条の六の七_個人である顧客に関する特別の非公開情報» w «銀行» i then
    some { obligor := .person «銀行», owedTo := .none, deadline := .continuing }
  else none

/-- 第一項: 措置義務を満たしている（義務が生じないか、措置を講じている。）。 -/
@[provision "13_6_7/1"]
def «第十三条の六の七第一項の措置義務を満たす» (w : «第十三条の六の七の事実») («銀行» : Ref «民法».«人») : Prop :=
  ∀ _d ∈ («第十三条の六の七第一項の措置義務» w «銀行»).toList,
    «第十三条の六の七_目的外利用をしないことを確保するための措置を講じている» w «銀行»

instance (w : «第十三条の六の七の事実») (b : Ref «民法».«人») :
    Decidable («第十三条の六の七第一項の措置義務を満たす» w b) := by
  unfold «第十三条の六の七第一項の措置義務を満たす»; infer_instance

end «銀行法施行規則»
