import Horei
import Law.L323AC0000000120.Organs
import Law.L356AC0000000059.Art52_29

/-! # 銀行法施行規則 第三十四条の二十七の二（銀行持株会社の四半期ごとの開示）

銀行持株会社が、四半期ごとに、法第五十二条の二十九第五項に規定する参考となるべき事項のうち特に重要なもの
（金融庁長官が別に定める事項を含む。）の開示に努めなければならない努力義務を符号化する。

関係による符号化（`Horei.Relation`）:

* 規定は状況と銀行持株会社（`Ref «民法».«人»`）を受け取る。状況 `«第三十四条の二十七の二の事実»` は法第五十二条の
  二十九の `«第五十二条の二十九の事実»` を拡張する。参照符号化の `«第三十四条の二十七の二の事実»`（法第五十二条の
  二十九の事実と四半期の記録の一覧を値として持つ記録）はなくなつた。
* 四半期は実体（`«第三十四条の二十七の二の四半期»`）とし、銀行持株会社について経過した四半期（すべて）を人の事実、
  その四半期について特に重要な事項（`status "open"`）・金融庁長官が別に定める事項（告示への委任。
  `status "delegated"`）の開示に努めたかを四半期の事実とする。
* 義務が生ずること（銀行持株会社であること）は、法第五十二条の二十九第五項の `«第五十二条の二十九第五項_開示の努力義務»`
  が生ずるかで判断する。努力義務で期限の定めがないので、銀行持株会社が負い特定の者に対するものでない `.continuing`
  の義務とする（各四半期について努めたかを問う。参照符号化は `Option Deadline` を返していた。）。
-/

open Horei «銀行法»

namespace «銀行法施行規則»

instrument "357M50000040010" "357M50000040010_20260930_508M60000002086" "府省令" "銀行法施行規則"

/-! ## 事実 -/

/-- 銀行持株会社の一の四半期。 -/
@[provision "34_27_2/1", term "四半期" en "quarter", entity]
structure «第三十四条の二十七の二の四半期» where
  deriving Repr, DecidableEq

/-- 第三十四条の二十七の二の判断に必要な、銀行持株会社の四半期ごとの開示に関する事実（法第五十二条の二十九の事実を
拡張する。）。 -/
@[provision "34_27_2/1", situation]
structure «第三十四条の二十七の二の事実» extends «第五十二条の二十九の事実» where
  /-- その銀行持株会社について経過した四半期（すべてを挙げる。）。 -/
  «第三十四条の二十七の二_経過した四半期» : Ref «民法».«人» → List (Ref «第三十四条の二十七の二の四半期»)
  /-- 当該四半期について、法第五十二条の二十九第五項に規定する参考となるべき事項のうち特に重要なものの開示に
  努めたか（「特に重要な」は判断を要する。）。 -/
  «第三十四条の二十七の二_特に重要な事項の開示に努めた» : Ref «第三十四条の二十七の二の四半期» → Bool
  /-- 当該四半期について、金融庁長官が別に定める事項の開示に努めたか（金融庁長官が別に定める。）。 -/
  «第三十四条の二十七の二_金融庁長官が別に定める事項の開示に努めた» : Ref «第三十四条の二十七の二の四半期» → Bool
attribute [provision "34_27_2/1", term "四半期ごとに" en "for each quarter"] «銀行法施行規則».«第三十四条の二十七の二の事実».«第三十四条の二十七の二_経過した四半期»
attribute [provision "34_27_2/1", term "参考となるべき事項のうち特に重要なもの" en "particularly important reference information"] «銀行法施行規則».«第三十四条の二十七の二の事実».«第三十四条の二十七の二_特に重要な事項の開示に努めた»
attribute [provision "34_27_2/1", term "金融庁長官が別に定める事項" actor "金融庁長官" en "matters separately specified by the Commissioner of the Financial Services Agency"] «銀行法施行規則».«第三十四条の二十七の二の事実».«第三十四条の二十七の二_金融庁長官が別に定める事項の開示に努めた»

/-! ## 第一項 -/

/-- 第一項: 法第五十二条の二十九第五項に規定する参考となるべき事項のうち特に重要なものの開示に努めた（「特に重要な」
は判断を要する。）。 -/
@[provision "34_27_2/1", term "参考となるべき事項のうち特に重要なもの"
    en "particularly important reference information" status "open"]
def «第三十四条の二十七の二_特に重要な事項の開示に努めた» (w : «第三十四条の二十七の二の事実»)
    («四半期» : Ref «第三十四条の二十七の二の四半期») : Prop :=
  w.«第三十四条の二十七の二_特に重要な事項の開示に努めた» «四半期» = true

instance (w : «第三十四条の二十七の二の事実») (q : Ref «第三十四条の二十七の二の四半期») :
    Decidable («第三十四条の二十七の二_特に重要な事項の開示に努めた» w q) := by
  unfold «第三十四条の二十七の二_特に重要な事項の開示に努めた»; infer_instance

/-- 第一項括弧書: 金融庁長官が別に定める事項の開示に努めた（金融庁長官が別に定める。）。 -/
@[provision "34_27_2/1", term "金融庁長官が別に定める事項" actor "金融庁長官"
    en "matters separately specified by the Commissioner of the Financial Services Agency" status "delegated"]
def «第三十四条の二十七の二_金融庁長官が別に定める事項の開示に努めた» (w : «第三十四条の二十七の二の事実»)
    («四半期» : Ref «第三十四条の二十七の二の四半期») : Prop :=
  w.«第三十四条の二十七の二_金融庁長官が別に定める事項の開示に努めた» «四半期» = true

instance (w : «第三十四条の二十七の二の事実») (q : Ref «第三十四条の二十七の二の四半期») :
    Decidable («第三十四条の二十七の二_金融庁長官が別に定める事項の開示に努めた» w q) := by
  unfold «第三十四条の二十七の二_金融庁長官が別に定める事項の開示に努めた»; infer_instance

/-- 第一項（努力の内容。主体の地位を問わない）: 一の四半期について、特に重要な事項（金融庁長官が別に定める事項を
含む。）の開示に努めた。 -/
@[provision "34_27_2/1", term "法第五十二条の二十九第五項に規定する当該銀行持株会社の子会社である銀行の預金者その他の顧客が当該銀行持株会社及びその子会社等の業務及び財産の状況を知るために参考となるべき事項のうち特に重要なもの（金融庁長官が別に定める事項を含む。）の開示に努め"
    en "strive to disclose particularly important matters among those to be referred to by depositors and other customers of its subsidiary banks to know the status of business and property of the bank holding company and its subsidiaries, etc. under Article 52-29(5) of the Act (including matters separately specified by the Commissioner)"]
def «第三十四条の二十七の二_四半期の開示に努めた» (w : «第三十四条の二十七の二の事実»)
    («四半期» : Ref «第三十四条の二十七の二の四半期») : Prop :=
  «第三十四条の二十七の二_特に重要な事項の開示に努めた» w «四半期» ∧
  «第三十四条の二十七の二_金融庁長官が別に定める事項の開示に努めた» w «四半期»

instance (w : «第三十四条の二十七の二の事実») (q : Ref «第三十四条の二十七の二の四半期») :
    Decidable («第三十四条の二十七の二_四半期の開示に努めた» w q) := by
  unfold «第三十四条の二十七の二_四半期の開示に努めた»; infer_instance

/-- 第一項: 銀行持株会社は、四半期ごとに、法第五十二条の二十九第五項に規定する当該銀行持株会社の子会社である銀行の
預金者その他の顧客が当該銀行持株会社及びその子会社等の業務及び財産の状況を知るために参考となるべき事項のうち特に
重要なもの（金融庁長官が別に定める事項を含む。）の開示に努めなければならない（努力義務。期限の定めのない継続的な
義務で、特定の者に対するものでない。）。法第五十二条の二十九第五項の努力義務を負う銀行持株会社に生ずる。 -/
@[provision "34_27_2/1", term "銀行持株会社は、四半期ごとに、法第五十二条の二十九第五項に規定する当該銀行持株会社の子会社である銀行の預金者その他の顧客が当該銀行持株会社及びその子会社等の業務及び財産の状況を知るために参考となるべき事項のうち特に重要なもの（金融庁長官が別に定める事項を含む。）の開示に努めなければならない"
    en "a bank holding company must strive to disclose, for each quarter, particularly important matters among those to be referred to by depositors and other customers of its subsidiary banks under Article 52-29(5) of the Act (including matters separately specified by the Commissioner)"]
def «第三十四条の二十七の二第一項の開示の努力義務» (w : «第三十四条の二十七の二の事実»)
    («銀行持株会社» : Ref «民法».«人») : Option (Duty «民法».«人» «国家行政組織法».«行政機関») :=
  if («第五十二条の二十九第五項_開示の努力義務» w.«to第五十二条の二十九の事実» «銀行持株会社»).isSome = true then
    some { obligor := .person «銀行持株会社», owedTo := .none, deadline := .continuing }
  else none

/-- 第一項の努力義務を満たす: 義務が生ずるときは、経過した各四半期について開示に努めた。 -/
@[provision "34_27_2/1"]
def «第三十四条の二十七の二第一項の開示の努力義務を満たす» (w : «第三十四条の二十七の二の事実»)
    («銀行持株会社» : Ref «民法».«人») : Prop :=
  ∀ _d ∈ («第三十四条の二十七の二第一項の開示の努力義務» w «銀行持株会社»).toList,
    ∀ q ∈ w.«第三十四条の二十七の二_経過した四半期» «銀行持株会社», «第三十四条の二十七の二_四半期の開示に努めた» w q

instance (w : «第三十四条の二十七の二の事実») (h : Ref «民法».«人») :
    Decidable («第三十四条の二十七の二第一項の開示の努力義務を満たす» w h) := by
  unfold «第三十四条の二十七の二第一項の開示の努力義務を満たす»; infer_instance

end «銀行法施行規則»
