import Horei
import Law.L129AC0000000089.Persons
import Law.L132AC0000000048.Offices
import Law.L356AC0000000059.Art2
import Law.L356AC0000000059.Art8
import Law.L356AC0000000059.Art10

/-! # 銀行法施行規則 第八条（営業所等の定義等）

第一項（法第八条第一項・第二項の「営業所」）、第二項（同条第一項の「本店」）、第三項（同条第一項・
第二項の「支店」）、第四項（同条第一項・第二項の「種類の変更」と「出張所」）の定義を符号化する。

関係による符号化（`Horei.Relation`）:

* 銀行は人（`Ref «民法».«人»`）であり、銀行であるかは法第二条第一項の `«銀行»` による。定義は状況と銀行と、
  一の施設又は設備を受け取る。施設又は設備は商法の実体 `«商法».«営業所»`（ある者が業を営む場所）とし、
  それが本条の営業所・本店・支店・出張所に当たるかを各定義が判定する（旧符号化の施設又は設備の記録と
  `«主体»` は廃した。）。
* 施設であるか、設備であるか、除かれる設備（携帯型の設備、銀行以外の者が占有し又は管理する設備）であるか
  の別、その施設又は設備で営む業務、統括・登記・従属・名義・計算の別は、施設又は設備の事実
  （`«第八条の営業所等の事実»`）である。
* 営む業務は法第二条第二十五項の実体 `«業務»` であり、法第十条第一項各号の業務であるかは同条の
  `«第一項の業務»`（業務の類型と、預金等の受入れにあつては受け入れる金銭）で判定する。
* 種類の変更（第四項）は、変更前と変更後の二つの時点の状況（`«変更前»` と `w`）で同一の施設（同じ `Ref`）を
  比べて判定する（旧符号化は二つの記録を比べており、同一の営業所であることを表せなかった。）。
  法第八条の `«第八条_営業所についての行為の種類»`（設置、位置の変更、種類の変更、廃止の別）は入力の列挙
  であり、その「種類の変更」の意味を本条第四項が定める。
-/


-- lint: allow reference 8/1 「第二項」は「法第八条第一項及び第二項」の法第八条第二項であり、本条第二項（本店）ではない。
-- lint: allow reference 8/2 「法第八条第一項に規定する本店」は定義する語の所在を示すにとどまり、同項の届出の要件の判断を用いない。
-- lint: allow reference 8/3 「第二項」は「法第八条第一項及び第二項」の法第八条第二項であり、本条第二項（本店）ではない。
-- lint: allow reference 8/4 「第二項」は「法第八条第一項及び第二項」の法第八条第二項であり、本条第二項（本店）ではない（第一項・第三項と同じ。）。

open Horei «銀行法»

namespace «銀行法施行規則»

instrument "357M50000040010" "357M50000040010_20260930_508M60000002086" "府省令" "銀行法施行規則"

/-! ## 事実 -/

/-- 第一項: 施設であるか、設備であるか、除かれる設備（携帯型の設備、銀行以外の者が占有し又は管理する設備）
であるかの別。 -/
@[provision "8/1", term "施設又は設備" en "facility or equipment"]
inductive «第八条_施設又は設備の別» where
  /-- 施設。 -/
  | «施設»
  /-- 設備（除かれる設備でないもの）。 -/
  | «設備»
  /-- 携帯型の設備（除かれる。）。 -/
  | «携帯型の設備»
  /-- 銀行以外の者が占有し又は管理する設備（除かれる。）。 -/
  | «銀行以外の者が占有し又は管理する設備»
  deriving Repr, DecidableEq
attribute [provision "8/1", term "施設" en "facility"] «銀行法施行規則».«第八条_施設又は設備の別».«施設»
attribute [provision "8/1", term "設備" en "equipment"] «銀行法施行規則».«第八条_施設又は設備の別».«設備»
attribute [provision "8/1", term "携帯型の設備" en "portable equipment"] «銀行法施行規則».«第八条_施設又は設備の別».«携帯型の設備»
attribute [provision "8/1", term "銀行以外の者が占有し又は管理する設備" en "equipment possessed or managed by a person other than the bank"] «銀行法施行規則».«第八条_施設又は設備の別».«銀行以外の者が占有し又は管理する設備»

/-- 第八条の判断に必要な、施設又は設備（`«商法».«営業所»`）に関する事実（施設又は設備ごと）。営む業務が
法第十条第一項各号の業務であるかは法第十条の事実、銀行であるかは法第二条の事実による。 -/
@[provision "8", situation]
structure «第八条の営業所等の事実» extends «第十条の事実» where
  /-- 第一項: 施設であるか、設備であるか、除かれる設備であるかの別。 -/
  «第八条_施設又は設備の種別» : Ref «商法».«営業所» → «第八条_施設又は設備の別»
  /-- 第一項: 当該施設又は設備で営む業務。 -/
  «第八条_施設又は設備で営む業務» : Ref «商法».«営業所» → List (Ref «業務»)
  /-- 第二項: 銀行の業務を統括する施設であるか。 -/
  «第八条_銀行の業務を統括する» : Ref «商法».«営業所» → Bool
  /-- 第二項: 本店として登記がなされているか。 -/
  «第八条_本店として登記がなされている» : Ref «商法».«営業所» → Bool
  /-- 第三項: 本店に従属するか。 -/
  «第八条_本店に従属する» : Ref «商法».«営業所» → Bool
  /-- 第三項: 当該営業所の名において銀行の業務を営むか。 -/
  «第八条_当該営業所の名において業務を営む» : Ref «商法».«営業所» → Bool
  /-- 第三項: 当該営業所の計算において銀行の業務を営むか。 -/
  «第八条_当該営業所の計算において業務を営む» : Ref «商法».«営業所» → Bool
attribute [provision "8/1", term "施設又は設備" en "facility or equipment"] «銀行法施行規則».«第八条の営業所等の事実».«第八条_施設又は設備の種別»
attribute [provision "8/1", term "銀行が法第十条第一項各号に掲げる業務の全部又は一部を営む" en "the bank conducts all or part of the business listed in the items of Article 10(1) of the Act (the business conducted there)"] «銀行法施行規則».«第八条の営業所等の事実».«第八条_施設又は設備で営む業務»
attribute [provision "8/2", term "銀行の業務を統括する" en "oversees the bank's business"] «銀行法施行規則».«第八条の営業所等の事実».«第八条_銀行の業務を統括する»
attribute [provision "8/2", term "本店として登記がなされている" en "is registered as the head office"] «銀行法施行規則».«第八条の営業所等の事実».«第八条_本店として登記がなされている»
attribute [provision "8/3", term "本店に従属し" en "is subordinate to the head office"] «銀行法施行規則».«第八条の営業所等の事実».«第八条_本店に従属する»
attribute [provision "8/3", term "当該営業所の名において" en "in the name of the business office"] «銀行法施行規則».«第八条の営業所等の事実».«第八条_当該営業所の名において業務を営む»
attribute [provision "8/3", term "その計算において" en "for its account"] «銀行法施行規則».«第八条の営業所等の事実».«第八条_当該営業所の計算において業務を営む»

/-! ## 第一項 営業所 -/

/-- 第一項: 施設又は設備（携帯型の設備及び銀行以外の者が占有し又は管理する設備を除く。）。 -/
@[provision "8/1", term "施設又は設備（携帯型の設備及び銀行以外の者が占有し又は管理する設備を除く。以下同じ。）"
    en "facility or equipment (excluding portable equipment and equipment possessed or managed by a person other than the bank; the same applies below)"]
def «第八条_除かれない施設又は設備» (w : «第八条の営業所等の事実») (x : Ref «商法».«営業所») : Prop :=
  match w.«第八条_施設又は設備の種別» x with
  | .«施設» => True
  | .«設備» => True
  | .«携帯型の設備» => False
  | .«銀行以外の者が占有し又は管理する設備» => False

instance (w : «第八条の営業所等の事実») (x : Ref «商法».«営業所») :
    Decidable («第八条_除かれない施設又は設備» w x) := by
  unfold «第八条_除かれない施設又は設備»; split <;> infer_instance

/-- 第一項: 法第八条第一項及び第二項に規定する営業所とは、銀行が法第十条第一項各号に掲げる業務の全部
又は一部を営む施設又は設備（携帯型の設備及び銀行以外の者が占有し又は管理する設備を除く。）をいう。 -/
@[provision "8/1", term "法第八条第一項及び第二項に規定する営業所とは、銀行が法第十条第一項各号に掲げる業務の全部又は一部を営む施設又は設備（携帯型の設備及び銀行以外の者が占有し又は管理する設備を除く。以下同じ。）をいう"
    en "the business office prescribed in Article 8(1) and (2) of the Act means a facility or equipment (excluding portable equipment and equipment possessed or managed by a person other than the bank) where a bank conducts all or part of the business listed in the items of Article 10(1) of the Act"]
def «第八条の営業所» (w : «第八条の営業所等の事実») («銀行» : Ref «民法».«人»)
    (x : Ref «商法».«営業所») : Prop :=
  «銀行法».«銀行» w.«to銀行の事実» «銀行» ∧ «第八条_除かれない施設又は設備» w x ∧
  ∃ u ∈ w.«第八条_施設又は設備で営む業務» x, «第一項の業務» w.«to第十条の事実» u

instance (w : «第八条の営業所等の事実») (b : Ref «民法».«人») (x : Ref «商法».«営業所») :
    Decidable («第八条の営業所» w b x) := by
  unfold «第八条の営業所»; infer_instance

/-! ## 第二項 本店 -/

/-- 第二項: 法第八条第一項に規定する本店とは、銀行の業務を統括する施設であつて、本店として登記が
なされているものをいう。 -/
@[provision "8/2", term "法第八条第一項に規定する本店とは、銀行の業務を統括する施設であつて、本店として登記がなされているものをいう"
    en "the head office prescribed in Article 8(1) of the Act means a facility that oversees the bank's business and is registered as the head office"]
def «第八条の本店» (w : «第八条の営業所等の事実») («銀行» : Ref «民法».«人»)
    (x : Ref «商法».«営業所») : Prop :=
  «銀行法».«銀行» w.«to銀行の事実» «銀行» ∧
  w.«第八条_施設又は設備の種別» x = .«施設» ∧
  w.«第八条_銀行の業務を統括する» x = true ∧ w.«第八条_本店として登記がなされている» x = true

instance (w : «第八条の営業所等の事実») (b : Ref «民法».«人») (x : Ref «商法».«営業所») :
    Decidable («第八条の本店» w b x) := by
  unfold «第八条の本店»; infer_instance

/-! ## 第三項 支店 -/

/-- 第三項: 法第八条第一項及び第二項に規定する支店とは、営業所のうち本店に従属し、当該営業所の名に
おいて、かつ、その計算において、銀行の業務を営む施設をいう。 -/
@[provision "8/3", term "法第八条第一項及び第二項に規定する支店とは、営業所のうち本店に従属し、当該営業所の名において、かつ、その計算において、銀行の業務を営む施設をいう"
    en "the branch office prescribed in Article 8(1) and (2) of the Act means a facility, among business offices, that is subordinate to the head office and conducts banking business in the name and for the account of that business office"]
def «第八条の支店» (w : «第八条の営業所等の事実») («銀行» : Ref «民法».«人»)
    (x : Ref «商法».«営業所») : Prop :=
  «第八条の営業所» w «銀行» x ∧ w.«第八条_施設又は設備の種別» x = .«施設» ∧
  w.«第八条_本店に従属する» x = true ∧
  w.«第八条_当該営業所の名において業務を営む» x = true ∧
  w.«第八条_当該営業所の計算において業務を営む» x = true

instance (w : «第八条の営業所等の事実») (b : Ref «民法».«人») (x : Ref «商法».«営業所») :
    Decidable («第八条の支店» w b x) := by
  unfold «第八条の支店»; infer_instance

/-! ## 第四項 出張所・種類の変更 -/

/-- 第四項: 銀行の本店（第二項に規定する本店）及び支店（前項に規定する支店）以外の営業所（「出張所」）。 -/
@[provision "8/4", term "銀行の本店（第二項に規定する本店をいう。以下同じ。）及び支店（前項に規定する支店をいう。以下同じ。）以外の営業所（以下「出張所」という"
    en "business offices other than the bank's head office (prescribed in paragraph 2) and branch offices (prescribed in the preceding paragraph) (\"sub-branch offices\")"]
def «第八条の出張所» (w : «第八条の営業所等の事実») («銀行» : Ref «民法».«人»)
    (x : Ref «商法».«営業所») : Prop :=
  «第八条の営業所» w «銀行» x ∧ ¬ «第八条の本店» w «銀行» x ∧ ¬ «第八条の支店» w «銀行» x

instance (w : «第八条の営業所等の事実») (b : Ref «民法».«人») (x : Ref «商法».«営業所») :
    Decidable («第八条の出張所» w b x) := by
  unfold «第八条の出張所»; infer_instance

/-- 第四項: 法第八条第一項及び第二項に規定する種類の変更とは、出張所から支店へ並びに支店から出張所への
変更をいう。`«変更前»` は変更前の時点の状況、`w` は変更後の時点の状況であり、銀行の同一の営業所 x（同じ
`Ref`）を比べる。 -/
@[provision "8/4", term "法第八条第一項及び第二項に規定する種類の変更とは、銀行の本店（第二項に規定する本店をいう。以下同じ。）及び支店（前項に規定する支店をいう。以下同じ。）以外の営業所（以下「出張所」という。）から支店へ並びに支店から出張所への変更をいう"
    en "the change of type prescribed in Article 8(1) and (2) of the Act means a change from a sub-branch office to a branch office or from a branch office to a sub-branch office"]
def «第八条の種類の変更» («変更前» w : «第八条の営業所等の事実») («銀行» : Ref «民法».«人»)
    (x : Ref «商法».«営業所») : Prop :=
  («第八条の出張所» «変更前» «銀行» x ∧ «第八条の支店» w «銀行» x) ∨
  («第八条の支店» «変更前» «銀行» x ∧ «第八条の出張所» w «銀行» x)

instance («変更前» w : «第八条の営業所等の事実») (b : Ref «民法».«人») (x : Ref «商法».«営業所») :
    Decidable («第八条の種類の変更» «変更前» w b x) := by
  unfold «第八条の種類の変更»; infer_instance

end «銀行法施行規則»
