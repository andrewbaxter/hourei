import Horei
import Law.L323AC0000000120.Organs
import Law.L356AC0000000059.Art2

/-! # 銀行法施行規則 第十九条の五（四半期ごとの開示の努力義務）

銀行が四半期ごとに、法第二十一条第七項に規定する参考となるべき事項のうち特に重要なもの（金融庁長官が
別に定める事項を含む。）の開示に努める義務を符号化する。

* 義務を負う銀行は法第二条第一項の `«銀行法».«銀行»` で判断する。
* 開示に努めるべき事項は事項ごとに問う。法第二十一条第七項の「預金者その他の顧客が当該銀行及びその子会社等
  の業務及び財産の状況を知るために参考となるべき事項」は同項の符号化でも定義を持たない（同項は開示に努めた
  かを入力で問う）ので、判断を要する語（`status "open"`）として本条で一の入力に置く。「特に重要なもの」も
  判断を要する語とし、「金融庁長官が別に定める事項」は金融庁長官の定め（告示）への委任として
  `status "delegated"` の入力とする。
* 努力義務には期限の定めがないので、四半期ごとに `.continuing` とし、開示に努めたかは事項ごとの入力とする。
* 法第二十一条第七項は参考となるべき事項の範囲を名指すために引用されている。同項の符号化はその事項を定義する
  定義を持たない（開示に努めたかを入力で問う努力義務のみ）ので、呼ぶべき定義がない（同項の努力義務
  `«第二十一条第七項_開示の努力義務»` は参考となるべき事項全般の開示についての別の義務であり、本条の四半期ごとの
  義務の要件ではない。）。

読み方（関係による符号化。`Horei.Relation`）:

* 銀行は人（`Ref «民法».«人»`）であり、規定はその者を `«銀行»` として受け取る（旧符号化は `«主体»` の記録を
  持たせていた。）。
* その銀行の一の四半期と、開示の対象となり得る一の事項は実体（`«第十九条の五の四半期»`、`«第十九条の五の事項»`）
  である。判断の対象となる四半期を銀行ごとに、四半期の事項を四半期ごとに挙げる。事項が参考となるべき事項か、
  特に重要か、金融庁長官が別に定める事項かは事項の事実、開示に努めたかは四半期と事項の事実とする（旧符号化は
  事項の記録に開示に努めたかを持たせていた。同じ事項を別の四半期について問うことができる。）。
* 努力義務は銀行が負い、特定の者に対して負うものではない。
-/


-- lint: allow reference 19_5/1 法第二十一条第七項は「参考となるべき事項」の範囲を名指すために引かれ、同項の符号化はその事項を定義せず（開示に努めたかを入力で問う）、同項の努力義務 «第二十一条第七項_開示の努力義務» は参考となるべき事項全般の開示についての別の義務で、本条の四半期ごとの義務の要件ではない。

open Horei «銀行法»

namespace «銀行法施行規則»

instrument "357M50000040010" "357M50000040010_20260930_508M60000002086" "府省令" "銀行法施行規則"

/-! ## 事実 -/

/-- 第十九条の五: 銀行の一の四半期。 -/
@[provision "19_5/1", term "四半期" en "quarter", entity]
structure «第十九条の五の四半期» where
  deriving Repr, DecidableEq

/-- 第十九条の五: 開示の対象となり得る一の事項。 -/
@[provision "19_5/1", term "事項" en "matter", entity]
structure «第十九条の五の事項» where
  deriving Repr, DecidableEq

/-- 第十九条の五の判断に必要な、銀行の事実（法第二条）と四半期及び事項に関する事実。 -/
@[provision "19_5/1", situation]
structure «第十九条の五の事実» extends «銀行法».«銀行の事実» where
  /-- 判断の対象となるその銀行の四半期（すべてを挙げる。）。 -/
  «第十九条の五_四半期» : Ref «民法».«人» → List (Ref «第十九条の五の四半期»)
  /-- 当該四半期について開示の対象となり得る事項（すべてを挙げる。）。 -/
  «第十九条の五_四半期の事項» : Ref «第十九条の五の四半期» → List (Ref «第十九条の五の事項»)
  /-- 法第二十一条第七項に規定する預金者その他の顧客が当該銀行及びその子会社等の業務及び財産の状況を知る
  ために参考となるべき事項であるか（判断を要する。）。 -/
  «第十九条の五_顧客が業務及び財産の状況を知るために参考となるべき事項である» : Ref «第十九条の五の事項» → Bool
  /-- その参考となるべき事項のうち特に重要なものであるか（判断を要する。）。 -/
  «第十九条の五_特に重要なものである» : Ref «第十九条の五の事項» → Bool
  /-- 金融庁長官が別に定める事項であるか（金融庁長官の定めに委ねられる。）。 -/
  «第十九条の五_金融庁長官が別に定める事項である» : Ref «第十九条の五の事項» → Bool
  /-- 当該四半期について、当該事項の開示に努めたか（努力義務の履行。判断を要する。）。 -/
  «第十九条の五_当該事項の開示に努めた» :
    («四半期» : Ref «第十九条の五の四半期») → («事項» : Ref «第十九条の五の事項») → Bool
attribute [provision "19_5/1", term "開示に努め" en "endeavour to disclose"] «銀行法施行規則».«第十九条の五の事実».«第十九条の五_当該事項の開示に努めた»
attribute [provision "19_5/1", term "四半期ごとに" en "every quarter"] «銀行法施行規則».«第十九条の五の事実».«第十九条の五_四半期»
attribute [provision "19_5/1", term "事項" en "matters"] «銀行法施行規則».«第十九条の五の事実».«第十九条の五_四半期の事項»
attribute [provision "19_5/1", term "法第二十一条第七項に規定する預金者その他の顧客が当該銀行及びその子会社等の業務及び財産の状況を知るために参考となるべき事項" en "matters prescribed in Article 21(7) of the Act which serve as reference for depositors and other customers to know the state of business and assets of the bank and its subsidiaries, etc."] «銀行法施行規則».«第十九条の五の事実».«第十九条の五_顧客が業務及び財産の状況を知るために参考となるべき事項である»
attribute [provision "19_5/1", term "特に重要なもの" en "particularly important ones"] «銀行法施行規則».«第十九条の五の事実».«第十九条の五_特に重要なものである»
attribute [provision "19_5/1", term "金融庁長官が別に定める事項" en "matters separately specified by the Commissioner of the Financial Services Agency"] «銀行法施行規則».«第十九条の五の事実».«第十九条の五_金融庁長官が別に定める事項である»

/-! ## 開示に努めるべき事項 -/

/-- 法第二十一条第七項に規定する預金者その他の顧客が当該銀行及びその子会社等の業務及び財産の状況を知るために
参考となるべき事項（判断を要する語）。 -/
@[provision "19_5/1", term "法第二十一条第七項に規定する預金者その他の顧客が当該銀行及びその子会社等の業務及び財産の状況を知るために参考となるべき事項"
    en "matters prescribed in Article 21(7) of the Act which serve as reference for depositors and other customers to know the state of business and assets of the bank and its subsidiaries, etc." status "open"]
def «第十九条の五_参考となるべき事項» (w : «第十九条の五の事実») («事項» : Ref «第十九条の五の事項») : Prop :=
  w.«第十九条の五_顧客が業務及び財産の状況を知るために参考となるべき事項である» «事項» = true

instance (w : «第十九条の五の事実») (k : Ref «第十九条の五の事項») : Decidable («第十九条の五_参考となるべき事項» w k) := by
  unfold «第十九条の五_参考となるべき事項»; infer_instance

/-- 参考となるべき事項のうち特に重要なもの（判断を要する語）。 -/
@[provision "19_5/1", term "特に重要なもの" en "particularly important ones"
    status "open"]
def «第十九条の五_特に重要なもの» (w : «第十九条の五の事実») («事項» : Ref «第十九条の五の事項») : Prop :=
  w.«第十九条の五_特に重要なものである» «事項» = true

instance (w : «第十九条の五の事実») (k : Ref «第十九条の五の事項») : Decidable («第十九条の五_特に重要なもの» w k) := by
  unfold «第十九条の五_特に重要なもの»; infer_instance

/-- 括弧書: 金融庁長官が別に定める事項（金融庁長官の定めに委ねられる。）。 -/
@[provision "19_5/1", term "金融庁長官が別に定める事項"
    en "matters separately specified by the Commissioner of the Financial Services Agency" status "delegated"]
def «第十九条の五_金融庁長官が別に定める事項» (w : «第十九条の五の事実») («事項» : Ref «第十九条の五の事項») : Prop :=
  w.«第十九条の五_金融庁長官が別に定める事項である» «事項» = true

instance (w : «第十九条の五の事実») (k : Ref «第十九条の五の事項») :
    Decidable («第十九条の五_金融庁長官が別に定める事項» w k) := by
  unfold «第十九条の五_金融庁長官が別に定める事項»; infer_instance

/-- 開示に努めるべき事項: 法第二十一条第七項に規定する参考となるべき事項のうち特に重要なもの（金融庁長官が
別に定める事項を含む。）。 -/
@[provision "19_5/1", term "法第二十一条第七項に規定する預金者その他の顧客が当該銀行及びその子会社等の業務及び財産の状況を知るために参考となるべき事項のうち特に重要なもの（金融庁長官が別に定める事項を含む。）"
    en "particularly important ones among the matters prescribed in Article 21(7) of the Act (including matters separately specified by the Commissioner)"]
def «第十九条の五_開示に努めるべき事項» (w : «第十九条の五の事実») («事項» : Ref «第十九条の五の事項») : Prop :=
  («第十九条の五_参考となるべき事項» w «事項» ∧ «第十九条の五_特に重要なもの» w «事項») ∨
  «第十九条の五_金融庁長官が別に定める事項» w «事項»

instance (w : «第十九条の五の事実») (k : Ref «第十九条の五の事項») :
    Decidable («第十九条の五_開示に努めるべき事項» w k) := by
  unfold «第十九条の五_開示に努めるべき事項»; infer_instance

/-! ## 努力義務 -/

/-- 第十九条の五: 銀行は、四半期ごとに、開示に努めるべき事項の開示に努めなければならない（努力義務。期限の
定めがないので四半期ごとに `.continuing` とする。銀行が負い、特定の者に対して負うものではない。）。 -/
@[provision "19_5/1", term "銀行は、四半期ごとに、法第二十一条第七項に規定する預金者その他の顧客が当該銀行及びその子会社等の業務及び財産の状況を知るために参考となるべき事項のうち特に重要なもの（金融庁長官が別に定める事項を含む。）の開示に努めなければならない"
    en "a bank must endeavour to disclose, every quarter, particularly important matters among those prescribed in Article 21(7) of the Act (including matters separately specified by the Commissioner)"]
def «第十九条の五_四半期ごとの開示の努力義務» (w : «第十九条の五の事実») («銀行» : Ref «民法».«人»)
    (_q : Ref «第十九条の五の四半期») : Option (Duty «民法».«人» «国家行政組織法».«行政機関») :=
  if «銀行法».«銀行» w.«to銀行の事実» «銀行» then
    some { obligor := .person «銀行», owedTo := .none, deadline := .continuing }
  else none

/-- 第十九条の五の義務を満たす: 義務が生ずる四半期ごとに、開示に努めるべき事項のすべての開示に努めた。 -/
@[provision "19_5/1"]
def «第十九条の五_四半期ごとの開示の努力義務を満たす» (w : «第十九条の五の事実») («銀行» : Ref «民法».«人») : Prop :=
  ∀ q ∈ w.«第十九条の五_四半期» «銀行», ∀ _d ∈ («第十九条の五_四半期ごとの開示の努力義務» w «銀行» q).toList,
    ∀ k ∈ w.«第十九条の五_四半期の事項» q, «第十九条の五_開示に努めるべき事項» w k →
      w.«第十九条の五_当該事項の開示に努めた» q k = true

instance (w : «第十九条の五の事実») (p : Ref «民法».«人») :
    Decidable («第十九条の五_四半期ごとの開示の努力義務を満たす» w p) := by
  unfold «第十九条の五_四半期ごとの開示の努力義務を満たす»; infer_instance

end «銀行法施行規則»
