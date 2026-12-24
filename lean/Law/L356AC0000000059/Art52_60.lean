import Horei
import Law.L129AC0000000089.Persons
import Law.L132AC0000000048.Offices
import Law.L323AC0000000120.Organs
import Law.L356AC0000000059.Art2
import Law.L416AC0000000075.Bankruptcy
import Law.L356AC0000000059.Art21

/-! # 銀行法 第五十二条の六十（銀行代理業者の原簿）

* 第一項: 所属銀行の、当該所属銀行に係る銀行代理業者に関する原簿を、内閣府令で定めるところにより、営業所
  （無人の営業所その他の内閣府令で定める営業所を除く。）に備え置く義務。期限の定めのない継続的な義務
  （`.continuing`）で、特定の者に対して負うものではない。
* 第二項: 預金者等その他の利害関係人が、必要があるときに、所属銀行に対して原簿の閲覧を求めることができる
  こと（権能）。

読み方（関係による符号化。`Horei.Relation`）:

* 原簿を備え置く銀行は人（`Ref «民法».«人»`）であり、所属銀行であるかは第二条第十六項の `«所属銀行»` で
  判断する: この状況の人（`«この状況の人»`）のうちに、その銀行を所属銀行とする銀行代理業者がある。
* 営業所は商法の実体 `«商法».«営業所»` であり、銀行の営業所は共通の事実 `«置く営業所»` がすべて挙げる。無人の
  営業所であるか、内閣府令で定める営業所に当たるか、原簿を備え置いているかは営業所の事実である。原簿が内閣府令で
  定めるところによるかは銀行の事実である。
* 閲覧の一の求めは実体（`«第五十二条の六十の閲覧の求め»`）であり、求める者と求められた銀行（人）、必要がある
  かはその求めの事実である。旧符号化は求められた銀行を表していなかつた（本条の銀行を前提とした）。
  預金者等であるかは第二条第五項の `«預金者等»` で、求める者について判断する。利害関係を有するかは、求める者と
  その銀行との間の事実である。
* 原簿の記載事項・様式と備置きの方法（「内閣府令で定めるところにより」）及び除かれる営業所（「その他の内閣府令で
  定める営業所」）は施行規則（第三十四条の六十三の二。未符号化）に委ねられ、`status "delegated"` の入力とする。
  「利害関係人」「必要があるとき」は判断を要する事項（`status "open"`）とする。 -/

open Horei

namespace «銀行法»

instrument "356AC0000000059" "356AC0000000059_20260812_508AC0000000064" "法律" "銀行法"

/-! ## 事実 -/

/-- 第二項: 所属銀行に対する原簿の閲覧の一の求め。 -/
@[provision "52_60/2", term "前項の原簿の閲覧" en "inspection of the register referred to in the preceding paragraph", entity]
structure «第五十二条の六十の閲覧の求め» where
  deriving Repr, DecidableEq

/-- 第五十二条の六十の判断に必要な、所属銀行とその営業所、原簿の閲覧の求めに関する事実。 -/
@[provision "52_60", situation]
structure «第五十二条の六十の事実» extends «銀行代理業の事実», «民法».«人の事実», «破産法».«破産法第五条第一項の営業所の事実», «銀行法».«第二十一条第一項の営業所の事実» where
  /-- 第一項: その営業所が無人の営業所であるか。 -/
  «第五十二条の六十_無人の営業所である» : Ref «商法».«営業所» → Bool
  /-- 第一項: その営業所が、無人の営業所のほか内閣府令で定める原簿の備置きを要しない営業所に当たるか
  （委任事項）。 -/
  «第五十二条の六十_内閣府令で定める営業所に当たる» : Ref «商法».«営業所» → Bool
  /-- 第一項: その営業所に銀行代理業者に関する原簿を備え置いているか。 -/
  «第五十二条の六十_原簿を備え置いている» : Ref «商法».«営業所» → Bool
  /-- 第一項: その者の原簿が内閣府令で定めるところ（記載事項・様式・備置きの方法）により作成され備え置かれて
  いるか（委任事項）。 -/
  «第五十二条の六十_原簿が内閣府令で定めるところによる» : Ref «民法».«人» → Bool
  /-- 第二項: その求めにおいて閲覧を求める者。 -/
  «第五十二条の六十_閲覧を求める者» : Ref «第五十二条の六十の閲覧の求め» → Ref «民法».«人»
  /-- 第二項: その求めにおいて閲覧を求められた銀行。 -/
  «第五十二条の六十_閲覧を求められた銀行» : Ref «第五十二条の六十の閲覧の求め» → Ref «民法».«人»
  /-- 第二項: その者が、その銀行の原簿について利害関係を有する者であるか（判断を要する事項）。 -/
  «第五十二条の六十_原簿について利害関係を有する» :
    («利害関係人» : Ref «民法».«人») → («所属銀行» : Ref «民法».«人») → Bool
  /-- 第二項: その求めについて、閲覧を求める必要があるか（判断を要する事項）。 -/
  «第五十二条の六十_閲覧の必要がある» : Ref «第五十二条の六十の閲覧の求め» → Bool
attribute [provision "52_60/1", term "無人の営業所" en "is an unstaffed business office"] «銀行法».«第五十二条の六十の事実».«第五十二条の六十_無人の営業所である»
attribute [provision "52_60/1", term "当該所属銀行に係る銀行代理業者に関する原簿を、当該所属銀行の営業所（無人の営業所その他の内閣府令で定める営業所を除く。）に備え置か" en "keeps the register of the bank agents of the bank at its business office"] «銀行法».«第五十二条の六十の事実».«第五十二条の六十_原簿を備え置いている»
attribute [provision "52_60/2", term "預金者等その他の利害関係人は、必要があるときは、所属銀行に対して、前項の原簿の閲覧を求め" en "depositors etc. or other interested persons who request inspection of the register (the person requesting)"] «銀行法».«第五十二条の六十の事実».«第五十二条の六十_閲覧を求める者»
attribute [provision "52_60/2", term "所属銀行に対して、前項の原簿の閲覧を求め" en "requesting inspection of the register from the bank (the bank requested)"] «銀行法».«第五十二条の六十の事実».«第五十二条の六十_閲覧を求められた銀行»
attribute [provision "52_60/1", term "内閣府令で定める営業所" en "business offices specified by Cabinet Office Order" status "delegated"] «銀行法».«第五十二条の六十の事実».«第五十二条の六十_内閣府令で定める営業所に当たる»
attribute [provision "52_60/1", term "内閣府令で定めるところにより" en "in the manner specified by Cabinet Office Order" status "delegated"] «銀行法».«第五十二条の六十の事実».«第五十二条の六十_原簿が内閣府令で定めるところによる»
attribute [provision "52_60/2", term "利害関係人" en "interested person" status "open"] «銀行法».«第五十二条の六十の事実».«第五十二条の六十_原簿について利害関係を有する»
attribute [provision "52_60/2", term "必要がある" en "has a need" status "open"] «銀行法».«第五十二条の六十の事実».«第五十二条の六十_閲覧の必要がある»

/-! ## 第一項 -/

/-- 第一項: その者が所属銀行である（この状況の人のうちに、その者を所属銀行とする銀行代理業者がある。）。 -/
@[provision "52_60/1", term "所属銀行" context "所属銀行は、内閣府令" en "bank represented by a bank agent (principal bank)"]
def «第五十二条の六十_所属銀行である» (w : «第五十二条の六十の事実») («所属銀行» : Ref «民法».«人») : Prop :=
  ∃ a ∈ w.«この状況の人», «銀行法».«所属銀行» w.«to銀行代理業の事実» a «所属銀行»

instance (w : «第五十二条の六十の事実») (p : Ref «民法».«人») : Decidable («第五十二条の六十_所属銀行である» w p) := by
  unfold «第五十二条の六十_所属銀行である»; infer_instance

/-- 第一項括弧書: 内閣府令で定める営業所（無人の営業所のほか、原簿の備置きを要しないもの）。 -/
@[provision "52_60/1", term "内閣府令で定める営業所" en "business offices specified by Cabinet Office Order" status "delegated"]
def «第五十二条の六十第一項_内閣府令で定める営業所» (w : «第五十二条の六十の事実») (o : Ref «商法».«営業所») : Prop :=
  w.«第五十二条の六十_内閣府令で定める営業所に当たる» o = true

instance (w : «第五十二条の六十の事実») (o : Ref «商法».«営業所») :
    Decidable («第五十二条の六十第一項_内閣府令で定める営業所» w o) := by
  unfold «第五十二条の六十第一項_内閣府令で定める営業所»; infer_instance

/-- 第一項括弧書: 原簿の備置きから除かれる営業所（無人の営業所その他の内閣府令で定める営業所）。 -/
@[provision "52_60/1", term "無人の営業所その他の内閣府令で定める営業所" en "unstaffed business offices and other business offices specified by Cabinet Office Order"]
def «第五十二条の六十第一項_除かれる営業所» (w : «第五十二条の六十の事実») (o : Ref «商法».«営業所») : Prop :=
  w.«第五十二条の六十_無人の営業所である» o = true ∨ «第五十二条の六十第一項_内閣府令で定める営業所» w o

instance (w : «第五十二条の六十の事実») (o : Ref «商法».«営業所») :
    Decidable («第五十二条の六十第一項_除かれる営業所» w o) := by
  unfold «第五十二条の六十第一項_除かれる営業所»; infer_instance

/-- 第一項: 原簿が内閣府令で定めるところによる（記載事項・様式・備置きの方法は内閣府令で定める）。 -/
@[provision "52_60/1", term "内閣府令で定めるところにより" en "in the manner specified by Cabinet Office Order" status "delegated"]
def «第五十二条の六十第一項_内閣府令で定めるところによる» (w : «第五十二条の六十の事実»)
    (p : Ref «民法».«人») : Prop :=
  w.«第五十二条の六十_原簿が内閣府令で定めるところによる» p = true

instance (w : «第五十二条の六十の事実») (p : Ref «民法».«人») :
    Decidable («第五十二条の六十第一項_内閣府令で定めるところによる» w p) := by
  unfold «第五十二条の六十第一項_内閣府令で定めるところによる»; infer_instance

/-- 第一項: 所属銀行は、内閣府令で定めるところにより、当該所属銀行に係る銀行代理業者に関する原簿を、当該
所属銀行の営業所（無人の営業所その他の内閣府令で定める営業所を除く。）に備え置かなければならない。期限の
定めはなく、特定の者に対して負うものではない。 -/
@[provision "52_60/1", term "所属銀行は、内閣府令で定めるところにより、当該所属銀行に係る銀行代理業者に関する原簿を、当該所属銀行の営業所（無人の営業所その他の内閣府令で定める営業所を除く。）に備え置かなければならない" en "a principal bank shall keep the register of its bank agents at its business offices (excluding unstaffed offices and other offices specified by Cabinet Office Order) in the manner specified by Cabinet Office Order"]
def «第五十二条の六十第一項の原簿の備置義務» (w : «第五十二条の六十の事実») («所属銀行» : Ref «民法».«人») :
    Option (Duty «民法».«人» «国家行政組織法».«行政機関») :=
  if «第五十二条の六十_所属銀行である» w «所属銀行» then
    some { obligor := .person «所属銀行», owedTo := .none, deadline := .continuing }
  else none

/-- 第一項の義務を満たす: 義務が生じていれば、内閣府令で定めるところによる原簿を、除かれる営業所以外の
その銀行のすべての営業所に備え置いている。 -/
@[provision "52_60/1"]
def «第五十二条の六十第一項の備置義務を満たす» (w : «第五十二条の六十の事実») («所属銀行» : Ref «民法».«人») :
    Prop :=
  ∀ _d ∈ («第五十二条の六十第一項の原簿の備置義務» w «所属銀行»).toList,
    «第五十二条の六十第一項_内閣府令で定めるところによる» w «所属銀行» ∧
    ∀ o ∈ w.«置く営業所» «所属銀行»,
      ¬ «第五十二条の六十第一項_除かれる営業所» w o → w.«第五十二条の六十_原簿を備え置いている» o = true

instance (w : «第五十二条の六十の事実») (p : Ref «民法».«人») :
    Decidable («第五十二条の六十第一項の備置義務を満たす» w p) := by
  unfold «第五十二条の六十第一項の備置義務を満たす»; infer_instance

/-! ## 第二項 -/

/-- 第二項: 利害関係人（預金者等はその一例。その銀行の原簿について利害関係を有する者。判断を要する事項）。 -/
@[provision "52_60/2", term "利害関係人" en "interested person" status "open"]
def «第五十二条の六十第二項_利害関係人» (w : «第五十二条の六十の事実»)
    («利害関係人» «所属銀行» : Ref «民法».«人») : Prop :=
  w.«第五十二条の六十_原簿について利害関係を有する» «利害関係人» «所属銀行» = true

instance (w : «第五十二条の六十の事実») (p b : Ref «民法».«人») :
    Decidable («第五十二条の六十第二項_利害関係人» w p b) := by
  unfold «第五十二条の六十第二項_利害関係人»; infer_instance

/-- 第二項: 必要があるとき（判断を要する事項）。 -/
@[provision "52_60/2", term "必要がある" en "has a need" status "open"]
def «第五十二条の六十第二項_必要があるとき» (w : «第五十二条の六十の事実») (r : Ref «第五十二条の六十の閲覧の求め») :
    Prop :=
  w.«第五十二条の六十_閲覧の必要がある» r = true

instance (w : «第五十二条の六十の事実») (r : Ref «第五十二条の六十の閲覧の求め») :
    Decidable («第五十二条の六十第二項_必要があるとき» w r) := by
  unfold «第五十二条の六十第二項_必要があるとき»; infer_instance

/-- 第二項: 預金者等その他の利害関係人は、必要があるときは、所属銀行に対して、前項の原簿の閲覧を求めることが
できる。r の求めがこれに当たる（求められた銀行が所属銀行であり、求める者が預金者等又はその銀行の原簿について
利害関係を有する者であり、必要がある。）。 -/
@[provision "52_60/2", term "預金者等その他の利害関係人は、必要があるときは、所属銀行に対して、前項の原簿の閲覧を求めることができる" en "depositors etc. and other interested persons may, when necessary, request the principal bank to allow inspection of the register referred to in the preceding paragraph"]
def «第五十二条の六十第二項_原簿の閲覧を求めることができる» (w : «第五十二条の六十の事実»)
    (r : Ref «第五十二条の六十の閲覧の求め») : Prop :=
  «第五十二条の六十_所属銀行である» w (w.«第五十二条の六十_閲覧を求められた銀行» r) ∧
  («預金者等» w.«to金銭の受入れの事実» (w.«第五十二条の六十_閲覧を求める者» r) ∨
    «第五十二条の六十第二項_利害関係人» w (w.«第五十二条の六十_閲覧を求める者» r)
      (w.«第五十二条の六十_閲覧を求められた銀行» r)) ∧
  «第五十二条の六十第二項_必要があるとき» w r

instance (w : «第五十二条の六十の事実») (r : Ref «第五十二条の六十の閲覧の求め») :
    Decidable («第五十二条の六十第二項_原簿の閲覧を求めることができる» w r) := by
  unfold «第五十二条の六十第二項_原簿の閲覧を求めることができる»; infer_instance

end «銀行法»
