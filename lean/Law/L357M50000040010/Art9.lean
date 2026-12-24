import Horei
import Law.L129AC0000000089.Persons
import Law.L132AC0000000048.Offices
import Law.L323AC0000000120.Organs
import Law.L356AC0000000059.Art2
import Law.L356AC0000000059.Art8
import Law.L356AC0000000059.Art15
import Law.L356AC0000000059.Art59
import Law.L357M50000040010.Art5
import Law.L357M50000040010.Art8
import Law.L357M50000040010.Art16

/-! # 銀行法施行規則 第九条（営業所等の設置等の届出等）

第一項（法第八条第一項の届出を要しない内閣府令で定める場合、第一号〜第六号）と第二項（届出書に理由書
その他金融庁長官が必要と認める事項を記載した書面を添付して金融庁長官等に提出する義務）を符号化する。

関係による符号化（`Horei.Relation`）:

* 届出の対象となる行為は法第八条の実体 `«第八条の営業所についての行為»` であり、その行為をしようとする者
  （銀行）、対象の営業所（`«商法».«営業所»`）、行為の種類、行為をしようとする日、届け出た日は同条の事実
  （`«第八条の事実»`）による。規定は状況と銀行と行為を受け取り、当該行為が当該銀行の日本における営業所に
  ついての行為であること（法第八条の `«第八条_日本における営業所についての行為»`）を確かめる。営業所・出張所・
  種類の変更は本規則第八条の定義（`«第八条の営業所»`、`«第八条の出張所»`、`«第八条の種類の変更»`）による
  （旧符号化の行為・施設又は設備の記録と `«主体»` は廃した。）。
* 第一号・第三号の「休日」は法第十五条第一項の休日で、銀行が休日とする日（法第十五条の事実
  `«銀行が休日とする日»`、銀行についての事実）のうち同項により休日とすることができる日
  （`«第十五条_銀行の休日とすることができる日»`）とする。同項の「政令で定める日」は誰についての事実でもない値
  なので規定の引数（政令で定める日の一覧 `List Date`）とする。「営業時間」は本規則第十六条第一項の
  午前九時から午後三時まで（`«第一項の営業時間の始め»`・`«第一項の営業時間の終わり»`）とする。
  営業所が業務を営む日時は、その営業所についての事実として、日ごとの時間帯（時刻は午前零時からの分数）の
  一覧で表し、第一号の「休日又は営業時間以外の時間においてのみ」はその一覧で判定する。第三号の「休日以外の日の
  営業時間の全部においてその業務を営むもの」も同じ一覧で判定する: 休日以外の日に業務を営み、休日以外の日の時間帯は
  いずれも営業時間の全部を含む（業務を営む日のない営業所は営まない。第一号も業務を営む日のない営業所には当たらない。）。
* 第四号の種類の変更は二つの時点を比べる。状況 `w` は行為をしようとする時点（変更前）であり、変更後の時点の
  状況（`«変更後»`。同じ状況の後の時点）を別の引数として受け取る（同じ `Ref` の営業所を比べる。）。そのため
  第一項全体の定義も `«変更後»` を受け取り、法第八条第一項の委任事項（`«第八条第一項の内閣府令で定める場合»`）
  も同じ形（状況、変更後の状況、政令で定める日の一覧、銀行、行為）で受け取る。
* 第五号の「増改築その他のやむを得ない理由」と「変更前の位置に復することが明らか」は判断を要する事項
  （`status "open"`）で、行為についての事実とする。第六号は、今回の位置の変更が変更前の位置に復する先にした
  位置の変更（行為についての事実。同じ実体の別の行為）が、同じ営業所についての第五号の位置の変更であること
  とする（旧符号化は先にした位置の変更の事情を値として持たせていた。）。
* 第一項は法第八条第一項の委任（`«銀行法».«第八条第一項の内閣府令で定める場合»`）に答える
  （`defines` 属性）。
* 第二項の「金融庁長官が必要と認める事項」は判断を要する事項（`status "open"`）とする。届出書の提出は
  届出そのものであり、法第八条第一項の届出義務が生じる場合に、その行為の日までに（あらかじめ）提出する。
  義務は法第八条第一項の届出の受理の権限を法第五十九条により行う行政機関に対して負い、満たすには提出先が
  金融庁長官等（本規則第五条）でなければならない。
-/

open Horei «銀行法»

namespace «銀行法施行規則»

instrument "357M50000040010" "357M50000040010_20260930_508M60000002086" "府省令" "銀行法施行規則"

/-! ## 事実 -/

/-- 第一項第一号・第三号: 営業所が業務を営む一の日の一の時間帯（時刻は午前零時からの分数）。 -/
@[provision "9/1/1", term "その業務を営む" en "conducts its business"]
structure «第九条_業務を営む時間帯» where
  /-- 業務を営む日（第三号の「休日以外の日」と比べる日）。 -/
  «第九条_業務を営む日» : Date
  /-- その日に業務を営む時間（開始の時刻と終了の時刻。午前零時からの分数。第一号の「営業時間以外の時間」と
  比べる時間）。 -/
  «第九条_業務を営む時間» : Nat × Nat
  deriving Repr, DecidableEq
attribute [provision "9/1/3", term "その業務を営む" en "the day on which it conducts its business"] «銀行法施行規則».«第九条_業務を営む時間帯».«第九条_業務を営む日»
attribute [provision "9/1/1", term "時間" context "以外の時間に" en "hours (in which it conducts its business: start and end)"] «銀行法施行規則».«第九条_業務を営む時間帯».«第九条_業務を営む時間»

/-- 第二項: 届出書に添付する書面の種類。 -/
@[provision "9/2", term "理由書その他金融庁長官が必要と認める事項を記載した書面"
    en "a statement of reasons and other documents stating matters the Commissioner finds necessary"]
inductive «第九条第二項_届出書の添付書面» where
  /-- 理由書。 -/
  | «理由書»
  /-- その他金融庁長官が必要と認める事項を記載した書面。 -/
  | «金融庁長官が必要と認める事項を記載した書面»
  deriving Repr, DecidableEq
attribute [provision "9/2", term "理由書" en "statement of reasons"] «銀行法施行規則».«第九条第二項_届出書の添付書面».«理由書»
attribute [provision "9/2", term "金融庁長官が必要と認める事項を記載した書面" en "document stating matters the Commissioner finds necessary"] «銀行法施行規則».«第九条第二項_届出書の添付書面».«金融庁長官が必要と認める事項を記載した書面»

/-- 第九条の判断に必要な事実: 法第八条の営業所についての行為の事実、本規則第八条の営業所等の事実、法第十五条の
銀行の休日の事実、金融庁長官等の事実に、営業所が業務を営む日時（営業所ごと）と、位置の変更の事情及び届出書
（行為ごと）を加える。 -/
@[provision "9", situation]
structure «第九条の事実» extends «第八条の事実», «第八条の営業所等の事実», «第十五条の休日の事実»,
    «金融庁長官等の事実» where
  /-- 第一号・第三号: 当該営業所が業務を営む日ごとの時間帯の一覧（設置の場合は設置しようとする営業所の予定）。 -/
  «第九条_業務を営む時間帯の一覧» : Ref «商法».«営業所» → List «第九条_業務を営む時間帯»
  /-- 第五号: 当該位置の変更が増改築その他のやむを得ない理由によるものであるか（判断を要する事項。位置の変更の
  場合に限つて問う。）。 -/
  «第九条_増改築その他のやむを得ない理由による» : Ref «第八条の営業所についての行為» → Bool
  /-- 第五号: 当該位置の変更について、変更前の位置に復することが明らかであるか（判断を要する事項。位置の変更の
  場合に限つて問う。）。 -/
  «第九条_変更前の位置に復することが明らかである» : Ref «第八条の営業所についての行為» → Bool
  /-- 第六号: 当該位置の変更がその変更前の位置に復するものである、先にした位置の変更（行為）。復するもので
  なければ none（位置の変更の場合に限つて問う。）。 -/
  «第九条_変更前の位置に復する先にした位置の変更» :
    Ref «第八条の営業所についての行為» → Option (Ref «第八条の営業所についての行為»)
  /-- 第二項: 届出書を提出した先（届け出た場合に限つて問う。）。 -/
  «第九条第二項_届出書を提出した先» : Ref «第八条の営業所についての行為» → Ref «国家行政組織法».«行政機関»
  /-- 第二項: 届出書に添付した書面。 -/
  «第九条第二項_届出書に添付した書面» : Ref «第八条の営業所についての行為» → List «第九条第二項_届出書の添付書面»
  /-- 第二項: 当該届出について金融庁長官が必要と認める事項があるか（判断を要する事項）。 -/
  «第九条第二項_届出について金融庁長官が必要と認める事項がある» : Ref «第八条の営業所についての行為» → Bool
attribute [provision "9/1/1", term "その業務を営む" en "time slots in which it conducts its business, day by day"] «銀行法施行規則».«第九条の事実».«第九条_業務を営む時間帯の一覧»
attribute [provision "9/1/5", term "増改築その他のやむを得ない理由" en "extension, reconstruction or other unavoidable reason"] «銀行法施行規則».«第九条の事実».«第九条_増改築その他のやむを得ない理由による»
attribute [provision "9/1/5", term "変更前の位置に復することが明らか" en "clearly to return to the former location"] «銀行法施行規則».«第九条の事実».«第九条_変更前の位置に復することが明らかである»
attribute [provision "9/1/6", term "変更前の位置に復する" en "restores the office to its location before the change"] «銀行法施行規則».«第九条の事実».«第九条_変更前の位置に復する先にした位置の変更»
attribute [provision "9/2", term "金融庁長官等に提出" en "submitted to the Commissioner, etc."] «銀行法施行規則».«第九条の事実».«第九条第二項_届出書を提出した先»
attribute [provision "9/2", term "届出書に理由書その他金融庁長官が必要と認める事項を記載した書面を添付" en "attach to the notification a statement of reasons and other documents stating matters the Commissioner finds necessary"] «銀行法施行規則».«第九条の事実».«第九条第二項_届出書に添付した書面»
attribute [provision "9/2", term "金融庁長官が必要と認める事項" en "matters the Commissioner finds necessary"] «銀行法施行規則».«第九条の事実».«第九条第二項_届出について金融庁長官が必要と認める事項がある»

/-! ## 第一項 休日と営業時間 -/

/-- 第一号・第三号: 日 d が当該銀行の法第十五条第一項に規定する休日である（銀行が休日とする日であつて、
日曜日その他政令で定める日であるもの）。 -/
@[provision "9/1/1", term "法第十五条第一項に規定する休日" en "holiday prescribed in Article 15(1) of the Act"]
def «第九条_法第十五条第一項の休日» (h : List Date) (w : «第九条の事実»)
    («銀行» : Ref «民法».«人») (d : Date) : Prop :=
  d ∈ w.«銀行が休日とする日» «銀行» ∧ «第十五条_銀行の休日とすることができる日» h d

instance (h : List Date) (w : «第九条の事実») (b : Ref «民法».«人»)
    (d : Date) : Decidable («第九条_法第十五条第一項の休日» h w b d) := by
  unfold «第九条_法第十五条第一項の休日»; infer_instance

/-- 第一号: 時間帯 t が第十六条第一項に規定する営業時間（午前九時から午後三時まで）以外の時間に
限られる。 -/
@[provision "9/1/1", term "第十六条第一項に規定する営業時間以外の時間"
    en "hours other than the business hours prescribed in Article 16(1)"]
def «第九条_営業時間以外の時間帯» (t : «第九条_業務を営む時間帯») : Prop :=
  t.«第九条_業務を営む時間».2 ≤ «第一項の営業時間の始め» ∨
  «第一項の営業時間の終わり» ≤ t.«第九条_業務を営む時間».1

instance (t : «第九条_業務を営む時間帯») : Decidable («第九条_営業時間以外の時間帯» t) := by
  unfold «第九条_営業時間以外の時間帯»; infer_instance

/-- 第一号: 当該銀行の営業所 o が法第十五条第一項に規定する休日又は第十六条第一項に規定する営業時間以外の
時間においてのみその業務を営む（業務を営む時間帯の一覧による。業務を営む日のない営業所は営まない。）。 -/
@[provision "9/1/1",
    term "法第十五条第一項に規定する休日又は第十六条第一項に規定する営業時間以外の時間においてのみその業務を営む"
    en "conducts its business only on holidays prescribed in Article 15(1) of the Act or outside the business hours prescribed in Article 16(1)"]
def «第九条_休日又は営業時間以外の時間においてのみ営む» (h : List Date)
    (w : «第九条の事実») («銀行» : Ref «民法».«人») (o : Ref «商法».«営業所») : Prop :=
  w.«第九条_業務を営む時間帯の一覧» o ≠ [] ∧
  ∀ t ∈ w.«第九条_業務を営む時間帯の一覧» o,
    «第九条_法第十五条第一項の休日» h w «銀行» t.«第九条_業務を営む日» ∨ «第九条_営業時間以外の時間帯» t

instance (h : List Date) (w : «第九条の事実») (b : Ref «民法».«人»)
    (o : Ref «商法».«営業所») : Decidable («第九条_休日又は営業時間以外の時間においてのみ営む» h w b o) := by
  unfold «第九条_休日又は営業時間以外の時間においてのみ営む»; infer_instance

/-- 第三号: 当該銀行の営業所 o が法第十五条第一項に規定する休日以外の日の第十六条第一項に規定する営業時間の全部において
その業務を営むものである（業務を営む時間帯の一覧による: 休日以外の日に業務を営み、休日以外の日に業務を営む時間帯は
いずれも営業時間の全部を含む。業務を営む日のない営業所は営まない。）。 -/
@[provision "9/1/3",
    term "法第十五条第一項に規定する休日以外の日の第十六条第一項に規定する営業時間の全部においてその業務を営む"
    en "conducts its business during all of the business hours prescribed in Article 16(1) on days other than holidays prescribed in Article 15(1) of the Act"]
def «第九条_休日以外の日の営業時間の全部において営む» (h : List Date)
    (w : «第九条の事実») («銀行» : Ref «民法».«人») (o : Ref «商法».«営業所») : Prop :=
  (∃ t ∈ w.«第九条_業務を営む時間帯の一覧» o, ¬ «第九条_法第十五条第一項の休日» h w «銀行» t.«第九条_業務を営む日») ∧
  ∀ t ∈ w.«第九条_業務を営む時間帯の一覧» o,
    «第九条_法第十五条第一項の休日» h w «銀行» t.«第九条_業務を営む日» ∨
    (t.«第九条_業務を営む時間».1 ≤ «第一項の営業時間の始め» ∧ «第一項の営業時間の終わり» ≤ t.«第九条_業務を営む時間».2)

instance (h : List Date) (w : «第九条の事実») (b : Ref «民法».«人»)
    (o : Ref «商法».«営業所») : Decidable («第九条_休日以外の日の営業時間の全部において営む» h w b o) := by
  unfold «第九条_休日以外の日の営業時間の全部において営む»; infer_instance

/-! ## 第一項各号 -/

/-- 第一号に規定する営業所: 営業所（法第十五条第一項に規定する休日又は第十六条第一項に規定する営業時間
以外の時間においてのみその業務を営むものに限る。）。 -/
@[provision "9/1/1",
    term "営業所（法第十五条第一項に規定する休日又は第十六条第一項に規定する営業時間以外の時間においてのみその業務を営むものに限る。）"
    en "office (limited to one conducting its business only on holidays prescribed in Article 15(1) of the Act or outside the business hours prescribed in Article 16(1))"]
def «第九条第一項第一号に規定する営業所» (h : List Date)
    (w : «第九条の事実») («銀行» : Ref «民法».«人») (o : Ref «商法».«営業所») : Prop :=
  «第八条の営業所» w.«to第八条の営業所等の事実» «銀行» o ∧
  «第九条_休日又は営業時間以外の時間においてのみ営む» h w «銀行» o

instance (h : List Date) (w : «第九条の事実») (b : Ref «民法».«人»)
    (o : Ref «商法».«営業所») : Decidable («第九条第一項第一号に規定する営業所» h w b o) := by
  unfold «第九条第一項第一号に規定する営業所»; infer_instance

/-- 第一号: 営業所（休日又は営業時間以外の時間においてのみ業務を営むものに限る。）の設置、位置の変更
又は廃止をする場合。 -/
@[provision "9/1/1",
    term "営業所（法第十五条第一項に規定する休日又は第十六条第一項に規定する営業時間以外の時間においてのみその業務を営むものに限る。）の設置、位置の変更又は廃止をする場合"
    en "where an office (limited to one conducting its business only on holidays or outside business hours) is established, relocated or abolished"]
def «第九条第一項第一号の場合» (h : List Date) (w : «第九条の事実»)
    («銀行» : Ref «民法».«人») (x : Ref «第八条の営業所についての行為») : Prop :=
  «第八条_日本における営業所についての行為» w.«to第八条の事実» «銀行» x ∧
  «第八条の営業所» w.«to第八条の営業所等の事実» «銀行» (w.«第八条_行為の対象の営業所» x) ∧
  w.«第八条_営業所についてしようとする行為の種類» x ∈ [.«設置», .«位置の変更», .«廃止»] ∧
  «第九条第一項第一号に規定する営業所» h w «銀行» (w.«第八条_行為の対象の営業所» x)

instance (h : List Date) (w : «第九条の事実») (b : Ref «民法».«人»)
    (x : Ref «第八条の営業所についての行為») : Decidable («第九条第一項第一号の場合» h w b x) := by
  unfold «第九条第一項第一号の場合»; infer_instance

/-- 第二号に規定する出張所: 出張所（前号に規定する営業所に該当するものを除く。）。 -/
@[provision "9/1/2", term "出張所（前号に規定する営業所に該当するものを除く。）"
    en "branch office (excluding one falling under the office prescribed in the preceding item)"]
def «第九条第一項第二号に規定する出張所» (h : List Date)
    (w : «第九条の事実») («銀行» : Ref «民法».«人») (o : Ref «商法».«営業所») : Prop :=
  «第八条の出張所» w.«to第八条の営業所等の事実» «銀行» o ∧ ¬ «第九条第一項第一号に規定する営業所» h w «銀行» o

instance (h : List Date) (w : «第九条の事実») (b : Ref «民法».«人»)
    (o : Ref «商法».«営業所») : Decidable («第九条第一項第二号に規定する出張所» h w b o) := by
  unfold «第九条第一項第二号に規定する出張所»; infer_instance

/-- 第二号: 出張所（前号に規定する営業所に該当するものを除く。）の設置、位置の変更又は廃止をする場合。 -/
@[provision "9/1/2", term "出張所（前号に規定する営業所に該当するものを除く。）の設置、位置の変更又は廃止をする場合"
    en "where a branch office (excluding one falling under the office prescribed in the preceding item) is established, relocated or abolished"]
def «第九条第一項第二号の場合» (h : List Date) (w : «第九条の事実»)
    («銀行» : Ref «民法».«人») (x : Ref «第八条の営業所についての行為») : Prop :=
  «第八条_日本における営業所についての行為» w.«to第八条の事実» «銀行» x ∧
  «第八条の営業所» w.«to第八条の営業所等の事実» «銀行» (w.«第八条_行為の対象の営業所» x) ∧
  w.«第八条_営業所についてしようとする行為の種類» x ∈ [.«設置», .«位置の変更», .«廃止»] ∧
  «第九条第一項第二号に規定する出張所» h w «銀行» (w.«第八条_行為の対象の営業所» x)

instance (h : List Date) (w : «第九条の事実») (b : Ref «民法».«人»)
    (x : Ref «第八条の営業所についての行為») : Decidable («第九条第一項第二号の場合» h w b x) := by
  unfold «第九条第一項第二号の場合»; infer_instance

/-- 第三号: 営業所（第一号に規定する営業所及び前号に規定する出張所を除き、法第十五条第一項に規定する
休日以外の日の第十六条第一項に規定する営業時間の全部においてその業務を営むものに限る。）の設置を
する場合。 -/
@[provision "9/1/3",
    term "営業所（第一号に規定する営業所及び前号に規定する出張所を除き、法第十五条第一項に規定する休日以外の日の第十六条第一項に規定する営業時間の全部においてその業務を営むものに限る。）の設置をする場合"
    en "where an office (excluding those in the first item and the preceding item, and limited to one conducting its business during all business hours on non-holidays) is established"]
def «第九条第一項第三号の場合» (h : List Date) (w : «第九条の事実»)
    («銀行» : Ref «民法».«人») (x : Ref «第八条の営業所についての行為») : Prop :=
  «第八条_日本における営業所についての行為» w.«to第八条の事実» «銀行» x ∧
  «第八条の営業所» w.«to第八条の営業所等の事実» «銀行» (w.«第八条_行為の対象の営業所» x) ∧
  w.«第八条_営業所についてしようとする行為の種類» x = .«設置» ∧
  ¬ «第九条第一項第一号に規定する営業所» h w «銀行» (w.«第八条_行為の対象の営業所» x) ∧
  ¬ «第九条第一項第二号に規定する出張所» h w «銀行» (w.«第八条_行為の対象の営業所» x) ∧
  «第九条_休日以外の日の営業時間の全部において営む» h w «銀行» (w.«第八条_行為の対象の営業所» x)

instance (h : List Date) (w : «第九条の事実») (b : Ref «民法».«人»)
    (x : Ref «第八条の営業所についての行為») : Decidable («第九条第一項第三号の場合» h w b x) := by
  unfold «第九条第一項第三号の場合»; infer_instance

/-- 第四号: 出張所の種類の変更をする場合（行為をしようとする時点 `w` で出張所である営業所が、変更後の時点
`«変更後»` との比較で第八条第四項の種類の変更に当たる。）。 -/
@[provision "9/1/4", term "出張所の種類の変更をする場合" en "where the type of a branch office is changed"]
def «第九条第一項第四号の場合» (w «変更後» : «第九条の事実»)
    («銀行» : Ref «民法».«人») (x : Ref «第八条の営業所についての行為») : Prop :=
  «第八条_日本における営業所についての行為» w.«to第八条の事実» «銀行» x ∧
  «第八条の営業所» w.«to第八条の営業所等の事実» «銀行» (w.«第八条_行為の対象の営業所» x) ∧
  w.«第八条_営業所についてしようとする行為の種類» x = .«種類の変更» ∧
  «第八条の出張所» w.«to第八条の営業所等の事実» «銀行» (w.«第八条_行為の対象の営業所» x) ∧
  «第八条の種類の変更» w.«to第八条の営業所等の事実» «変更後».«to第八条の営業所等の事実» «銀行»
    (w.«第八条_行為の対象の営業所» x)

instance (w w' : «第九条の事実») (b : Ref «民法».«人»)
    (x : Ref «第八条の営業所についての行為») : Decidable («第九条第一項第四号の場合» w w' b x) := by
  unfold «第九条第一項第四号の場合»; infer_instance

/-- 第五号: 増改築その他のやむを得ない理由（判断を要する事項）。 -/
@[provision "9/1/5", term "増改築その他のやむを得ない理由" en "extension, reconstruction or other unavoidable reason"
    status "open"]
def «第九条_増改築その他のやむを得ない理由» (w : «第九条の事実»)
    (x : Ref «第八条の営業所についての行為») : Prop :=
  w.«第九条_増改築その他のやむを得ない理由による» x = true

instance (w : «第九条の事実») (x : Ref «第八条の営業所についての行為») :
    Decidable («第九条_増改築その他のやむを得ない理由» w x) := by
  unfold «第九条_増改築その他のやむを得ない理由»; infer_instance

/-- 第五号: 変更前の位置に復することが明らかである（判断を要する事項）。 -/
@[provision "9/1/5", term "変更前の位置に復することが明らか" en "clearly to return to the former location"
    status "open"]
def «第九条_変更前の位置に復することが明らか» (w : «第九条の事実»)
    (x : Ref «第八条の営業所についての行為») : Prop :=
  w.«第九条_変更前の位置に復することが明らかである» x = true

instance (w : «第九条の事実») (x : Ref «第八条の営業所についての行為») :
    Decidable («第九条_変更前の位置に復することが明らか» w x) := by
  unfold «第九条_変更前の位置に復することが明らか»; infer_instance

/-- 第五号: 増改築その他のやむを得ない理由により営業所の位置の変更をする場合（変更前の位置に復することが
明らかな場合に限る。）。 -/
@[provision "9/1/5",
    term "増改築その他のやむを得ない理由により営業所の位置の変更をする場合（変更前の位置に復することが明らかな場合に限る。）"
    en "where an office is relocated for extension, reconstruction or other unavoidable reason (limited to where it is clear that it will return to the former location)"]
def «第九条第一項第五号の場合» (w : «第九条の事実») («銀行» : Ref «民法».«人»)
    (x : Ref «第八条の営業所についての行為») : Prop :=
  «第八条_日本における営業所についての行為» w.«to第八条の事実» «銀行» x ∧
  «第八条の営業所» w.«to第八条の営業所等の事実» «銀行» (w.«第八条_行為の対象の営業所» x) ∧
  w.«第八条_営業所についてしようとする行為の種類» x = .«位置の変更» ∧
  «第九条_増改築その他のやむを得ない理由» w x ∧ «第九条_変更前の位置に復することが明らか» w x

instance (w : «第九条の事実») (b : Ref «民法».«人») (x : Ref «第八条の営業所についての行為») :
    Decidable («第九条第一項第五号の場合» w b x) := by
  unfold «第九条第一項第五号の場合»; infer_instance

/-- 第六号: 前号に規定する位置の変更に係る営業所を変更前の位置に復する場合（今回の位置の変更が変更前の位置に
復する先にした位置の変更が、同じ営業所についての前号に規定する位置の変更である。）。 -/
@[provision "9/1/6", term "前号に規定する位置の変更に係る営業所を変更前の位置に復する場合"
    en "where the office relocated as prescribed in the preceding item is returned to its former location"]
def «第九条第一項第六号の場合» (w : «第九条の事実») («銀行» : Ref «民法».«人»)
    (x : Ref «第八条の営業所についての行為») : Prop :=
  «第八条_日本における営業所についての行為» w.«to第八条の事実» «銀行» x ∧
  «第八条の営業所» w.«to第八条の営業所等の事実» «銀行» (w.«第八条_行為の対象の営業所» x) ∧
  w.«第八条_営業所についてしようとする行為の種類» x = .«位置の変更» ∧
  (match w.«第九条_変更前の位置に復する先にした位置の変更» x with
   | some y =>
     w.«第八条_行為の対象の営業所» y = w.«第八条_行為の対象の営業所» x ∧ «第九条第一項第五号の場合» w «銀行» y
   | none => False)

instance (w : «第九条の事実») (b : Ref «民法».«人») (x : Ref «第八条の営業所についての行為») :
    Decidable («第九条第一項第六号の場合» w b x) := by
  unfold «第九条第一項第六号の場合»; split <;> infer_instance

/-- 第一項: 法第八条第一項に規定する内閣府令で定める場合は、第一号から第六号までに掲げる場合とする。状況 `w`（行為を
しようとする時点）、変更後の状況、政令で定める日の一覧、銀行、行為を法第八条第一項の委任事項と同じ順に受け取る。 -/
@[provision "9/1", term "法第八条第一項に規定する内閣府令で定める場合は、次に掲げる場合とする"
    en "the cases specified by Cabinet Office Order under Article 8(1) of the Act are the following cases",
    defines «銀行法».«第八条第一項の内閣府令で定める場合»]
def «第九条第一項の内閣府令で定める場合» (w «変更後» : «第九条の事実») (h : List Date)
    («銀行» : Ref «民法».«人») (x : Ref «第八条の営業所についての行為») : Prop :=
  «第九条第一項第一号の場合» h w «銀行» x ∨ «第九条第一項第二号の場合» h w «銀行» x ∨
  «第九条第一項第三号の場合» h w «銀行» x ∨ «第九条第一項第四号の場合» w «変更後» «銀行» x ∨
  «第九条第一項第五号の場合» w «銀行» x ∨ «第九条第一項第六号の場合» w «銀行» x

instance (w w' : «第九条の事実») (h : List Date)
    (b : Ref «民法».«人») (x : Ref «第八条の営業所についての行為») :
    Decidable («第九条第一項の内閣府令で定める場合» w w' h b x) := by
  unfold «第九条第一項の内閣府令で定める場合»; infer_instance

/-! ## 第二項 届出書の提出 -/

/-- 第二項: その他金融庁長官が必要と認める事項（判断を要する事項）。 -/
@[provision "9/2", term "金融庁長官が必要と認める事項" actor "金融庁長官"
    en "matters the Commissioner finds necessary" status "open"]
def «第九条第二項_金融庁長官が必要と認める事項がある» (w : «第九条の事実»)
    (x : Ref «第八条の営業所についての行為») : Prop :=
  w.«第九条第二項_届出について金融庁長官が必要と認める事項がある» x = true

instance (w : «第九条の事実») (x : Ref «第八条の営業所についての行為») :
    Decidable («第九条第二項_金融庁長官が必要と認める事項がある» w x) := by
  unfold «第九条第二項_金融庁長官が必要と認める事項がある»; infer_instance

/-- 第二項: 届出書に理由書を添付し、金融庁長官が必要と認める事項があるときはそれを記載した書面を
添付した。 -/
@[provision "9/2", term "届出書に理由書その他金融庁長官が必要と認める事項を記載した書面を添付"
    en "attach to the notification a statement of reasons and other documents stating matters the Commissioner finds necessary"]
def «第九条第二項の書面を添付した» (w : «第九条の事実») (x : Ref «第八条の営業所についての行為») :
    Prop :=
  .«理由書» ∈ w.«第九条第二項_届出書に添付した書面» x ∧
  («第九条第二項_金融庁長官が必要と認める事項がある» w x →
    .«金融庁長官が必要と認める事項を記載した書面» ∈ w.«第九条第二項_届出書に添付した書面» x)

instance (w : «第九条の事実») (x : Ref «第八条の営業所についての行為») :
    Decidable («第九条第二項の書面を添付した» w x) := by
  unfold «第九条第二項の書面を添付した»; infer_instance

/-- 第二項: 銀行は、法第八条第一項の規定による営業所の設置、位置の変更、種類の変更又は廃止の届出を
しようとするときは、届出書に理由書その他金融庁長官が必要と認める事項を記載した書面を添付して
金融庁長官等に提出しなければならない。法第八条第一項の届出義務が生じる場合に、その行為をする日までに
（あらかじめ）提出する。届出の受理の権限を行う行政機関（法第五十九条）に対して負う。 -/
@[provision "9/2",
    term "銀行は、法第八条第一項の規定による営業所の設置、位置の変更、種類の変更又は廃止の届出をしようとするときは、届出書に理由書その他金融庁長官が必要と認める事項を記載した書面を添付して金融庁長官等に提出しなければならない"
    en "a bank intending to notify the establishment, relocation, change of type or abolition of an office under Article 8(1) of the Act shall submit the notification to the Commissioner, etc. with a statement of reasons and other documents stating matters the Commissioner finds necessary attached"]
def «第九条第二項の届出書の提出義務» (w «変更後» : «第九条の事実») (h : List Date)
    («銀行» : Ref «民法».«人») (x : Ref «第八条の営業所についての行為») :
    Option (Duty «民法».«人» «国家行政組織法».«行政機関») :=
  if «銀行法».«銀行» w.«to銀行の事実» «銀行» ∧
      («第八条第一項の届出義務» w.«to第八条の事実» «変更後».«to第八条の事実» h «銀行» x).isSome then
    some { obligor := .person «銀行»
           owedTo := .organ («権限を行う行政機関» w.«to権限の委任の事実» «第八条第一項の届出の受理の権限» «銀行»)
           deadline := .inAdvanceOf (w.«第八条_営業所について行為をしようとする日» x) }
  else none

/-- 第二項の義務を満たす: 行為の日までに、書面を添付した届出書を金融庁長官等に提出した。 -/
@[provision "9/2"]
def «第九条第二項の届出書の提出義務を満たす» (w «変更後» : «第九条の事実») (h : List Date)
    («銀行» : Ref «民法».«人») (x : Ref «第八条の営業所についての行為») : Prop :=
  ∀ d ∈ («第九条第二項の届出書の提出義務» w «変更後» h «銀行» x).toList,
    (∃ f ∈ (w.«第八条第一項_営業所の設置等を届け出た日» x).toList, d.deadline.metBy f false = true) ∧
    «金融庁長官等» w.«to金融庁長官等の事実» (w.«第九条第二項_届出書を提出した先» x) ∧
    «第九条第二項の書面を添付した» w x

instance (w w' : «第九条の事実») (h : List Date) (b : Ref «民法».«人»)
    (x : Ref «第八条の営業所についての行為») :
    Decidable («第九条第二項の届出書の提出義務を満たす» w w' h b x) := by
  unfold «第九条第二項の届出書の提出義務を満たす»; infer_instance

end «銀行法施行規則»
