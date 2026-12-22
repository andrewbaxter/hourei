import Horei
import Law.L129AC0000000089.Persons
import Law.L322AC0000000005.Organs
import Law.L323AC0000000120.Organs
import Law.L356AC0000000059.Art2

/-! # 銀行法 第五十七条の七（財務大臣への資料提出等）

財務大臣が、その所掌に係る金融破綻処理制度及び金融危機管理に関し、銀行に係る制度の企画又は立案をするため、
内閣総理大臣に対し資料の提出及び説明を求めること（第一項）、並びに銀行、銀行主要株主、銀行持株会社、銀行代理
業者その他の関係者に対し資料の提出、説明その他の協力を求めること（第二項）ができる場合を符号化する。

* 銀行・銀行主要株主・銀行持株会社・銀行代理業者は第二条の定義による。
* 「必要があると認める」「特に必要があると認める」「その必要の限度において」「その他の関係者」は評価を要する
  概念（`status "open"`）として入力とする。
* 求めが財務大臣の所掌に係る金融破綻処理制度及び金融危機管理に関し、銀行に係る制度の企画又は立案をするための
  ものであるかは事実として問う。
* 本条は財務大臣の権限（「求めることができる」）を定めるだけで義務を課さないので、義務（`Duty`）は置かない。

関係による符号化（`Horei.Relation`）:

* 一の求めは実体（`«第五十七条の七の求め»`）であり、求めをした行政機関、求めるものの種類、目的、財務大臣の
  認定、必要の限度は、その求めについての事実（`«第五十七条の七の事実»`。第二条の `«銀行主要株主の事実»`、
  `«持株会社の事実»`、`«銀行代理業の事実»` を拡張する。）とする。
* 求めの相手方は行政機関（第一項: 内閣総理大臣）か人（第二項: 関係者）かであり、求めを受けた行政機関
  （第一項の「内閣総理大臣に対し」）と求めを受けた者（`Ref «民法».«人»`、第二項の「…その他の関係者に対し」）を
  それぞれ `Option` で問う（相手方でない方は none。旧符号化の相手方の別の列挙は本文に語がないので除いた。）。第二項の規定は
  相手方を役割の語（`«関係者»`）で名付けた引数として受け取り、その者が求めを受けた者であることを要件とする。
* 銀行主要株主はいずれかの銀行についての主要株主であり、その銀行は状況の人（`«この状況の人»`）から探す。
* 本条が名指す財務大臣は行政機関の定数であり、財務省設置法の定数がまだないので本モジュールで
  `named% "財務大臣"` として置く（同じ名の宣言は同じ実体である。）。内閣総理大臣は `«内閣法».«内閣総理大臣»`。
  旧符号化は求めをした者を問わなかつたが、本条の権限は財務大臣のものなので、求めをした行政機関が財務大臣で
  あることを要件とする。 -/

open Horei

namespace «銀行法»

instrument "356AC0000000059" "356AC0000000059_20260812_508AC0000000064" "法律" "銀行法"

-- lint: allow party 57_7/1 「銀行に係る制度の企画又は立案」の「銀行」は企画又は立案する制度の対象を述べる語であり、本項の相手方は内閣総理大臣（«内閣法».«内閣総理大臣» で確かめる。）であつて、銀行である者を本項は判断しない。

/-! ## 実体と事実 -/

/-- 第一項・第二項: 財務大臣（財務省設置法の定数が置かれるまで、本条が名指す行政機関としてここに置く。）。 -/
@[provision "57_7/1", term "財務大臣" en "Minister of Finance"]
def «財務大臣» : Ref «国家行政組織法».«行政機関» := named% "財務大臣"

/-- 第一項・第二項: 財務大臣の一の求め。 -/
@[provision "57_7/1", term "求め" en "request", entity]
structure «第五十七条の七の求め» where
  deriving Repr, DecidableEq

/-- 第一項・第二項: 財務大臣が求めるものの種類。 -/
@[provision "57_7/2", term "資料の提出、説明その他の協力" en "materials, explanations or other cooperation"]
inductive «第五十七条の七の求めの内容» where
  /-- 資料の提出。 -/
  | «資料の提出»
  /-- 説明。 -/
  | «説明»
  /-- 第二項: その他の協力。 -/
  | «その他の協力»
  deriving Repr, DecidableEq
attribute [provision "57_7/2", term "資料の提出" en "submission of materials"] «銀行法».«第五十七条の七の求めの内容».«資料の提出»
attribute [provision "57_7/2", term "説明" en "explanation"] «銀行法».«第五十七条の七の求めの内容».«説明»
attribute [provision "57_7/2", term "その他の協力" en "other cooperation"] «銀行法».«第五十七条の七の求めの内容».«その他の協力»

/-- 第五十七条の七の判断に必要な、財務大臣の求めと関係者に関する事実。 -/
@[provision "57_7", situation]
structure «第五十七条の七の事実» extends «銀行主要株主の事実», «持株会社の事実», «銀行代理業の事実» where
  /-- その求めをした行政機関。 -/
  «第五十七条の七_求めをした行政機関» : Ref «第五十七条の七の求め» → Ref «国家行政組織法».«行政機関»
  /-- その求めを受けた行政機関（相手方が行政機関でなければ none。）。 -/
  «第五十七条の七_求めを受けた行政機関» : Ref «第五十七条の七の求め» → Option (Ref «国家行政組織法».«行政機関»)
  /-- その求めを受けた者（相手方が人でなければ none。）。 -/
  «第五十七条の七_求めを受けた者» : Ref «第五十七条の七の求め» → Option (Ref «民法».«人»)
  /-- その求めで求めるものの種類。 -/
  «第五十七条の七_求めの内容» : Ref «第五十七条の七の求め» → «第五十七条の七の求めの内容»
  /-- その求めが、財務大臣の所掌に係る金融破綻処理制度及び金融危機管理に関し、銀行に係る制度の企画又は立案を
  するためのものであるか。 -/
  «第五十七条の七_金融破綻処理制度及び金融危機管理に関し銀行に係る制度の企画又は立案をするためのものである» :
    Ref «第五十七条の七の求め» → Bool
  /-- 第一項: 財務大臣が、銀行に係る制度の企画又は立案をするため必要があると認めたか。 -/
  «第五十七条の七_財務大臣が必要があると認めた» : Ref «第五十七条の七の求め» → Bool
  /-- 第二項: 財務大臣が、銀行に係る制度の企画又は立案をするため特に必要があると認めたか。 -/
  «第五十七条の七_財務大臣が特に必要があると認めた» : Ref «第五十七条の七の求め» → Bool
  /-- 第二項: 求めがその必要の限度においてのものであるか。 -/
  «第五十七条の七第二項の求めがその必要の限度においてのものである» : Ref «第五十七条の七の求め» → Bool
  /-- 第二項: 求めを受けた者が、その求めについて「その他の関係者」に当たるか（銀行、銀行主要株主、銀行持株会社、
  銀行代理業者でない場合に問う。）。 -/
  «第五十七条の七_相手方がその他の関係者に当たる» : Ref «第五十七条の七の求め» → Bool
attribute [provision "57_7/1", term "求めることができる" actor "財務大臣" en "organ that made the request"] «銀行法».«第五十七条の七の事実».«第五十七条の七_求めをした行政機関»
attribute [provision "57_7/1", term "内閣総理大臣に対し" en "organ to which the request is made"] «銀行法».«第五十七条の七の事実».«第五十七条の七_求めを受けた行政機関»
attribute [provision "57_7/2", term "銀行、銀行主要株主、銀行持株会社、銀行代理業者その他の関係者に対し" en "person to whom the request is made (banks, … and other persons concerned)"] «銀行法».«第五十七条の七の事実».«第五十七条の七_求めを受けた者»
attribute [provision "57_7/2", term "資料の提出、説明その他の協力" en "kind of materials, explanations or other cooperation requested"] «銀行法».«第五十七条の七の事実».«第五十七条の七_求めの内容»
attribute [provision "57_7/1", term "その所掌に係る金融破綻処理制度及び金融危機管理に関し、銀行に係る制度の企画又は立案をするため" en "for planning or drafting bank-related systems concerning financial failure resolution and financial crisis management under its jurisdiction"] «銀行法».«第五十七条の七の事実».«第五十七条の七_金融破綻処理制度及び金融危機管理に関し銀行に係る制度の企画又は立案をするためのものである»
attribute [provision "57_7/1", term "必要があると認める" en "deems it necessary"] «銀行法».«第五十七条の七の事実».«第五十七条の七_財務大臣が必要があると認めた»
attribute [provision "57_7/2", term "特に必要があると認める" en "deems it particularly necessary"] «銀行法».«第五十七条の七の事実».«第五十七条の七_財務大臣が特に必要があると認めた»
attribute [provision "57_7/2", term "その必要の限度において" en "to the extent necessary"] «銀行法».«第五十七条の七の事実».«第五十七条の七第二項の求めがその必要の限度においてのものである»
attribute [provision "57_7/2", term "その他の関係者" en "other persons concerned"] «銀行法».«第五十七条の七の事実».«第五十七条の七_相手方がその他の関係者に当たる»

/-- 第一項・第二項: 財務大臣の所掌に係る金融破綻処理制度及び金融危機管理に関し、銀行に係る制度の企画又は立案を
するための、財務大臣の求めである。 -/
@[provision "57_7/1", term "財務大臣は、その所掌に係る金融破綻処理制度及び金融危機管理に関し、銀行に係る制度の企画又は立案をするため" en "the Minister of Finance, for planning or drafting bank-related systems concerning financial failure resolution and financial crisis management under its jurisdiction"]
def «第五十七条の七_制度の企画又は立案のための求め» (w : «第五十七条の七の事実») («求め» : Ref «第五十七条の七の求め») :
    Prop :=
  w.«第五十七条の七_求めをした行政機関» «求め» = «財務大臣» ∧
  w.«第五十七条の七_金融破綻処理制度及び金融危機管理に関し銀行に係る制度の企画又は立案をするためのものである»
    «求め» = true

instance (w : «第五十七条の七の事実») (x : Ref «第五十七条の七の求め») :
    Decidable («第五十七条の七_制度の企画又は立案のための求め» w x) := by
  unfold «第五十七条の七_制度の企画又は立案のための求め»; infer_instance

/-! ## 第一項 内閣総理大臣への求め -/

/-- 第一項: 銀行に係る制度の企画又は立案をするため必要があると認めるとき（評価を要する概念）。 -/
@[provision "57_7/1", term "必要があると認める" actor "財務大臣" en "deems it necessary" status "open"]
def «第五十七条の七第一項の必要があると認める» (w : «第五十七条の七の事実») («求め» : Ref «第五十七条の七の求め») :
    Prop :=
  w.«第五十七条の七_財務大臣が必要があると認めた» «求め» = true

instance (w : «第五十七条の七の事実») (x : Ref «第五十七条の七の求め») :
    Decidable («第五十七条の七第一項の必要があると認める» w x) := by
  unfold «第五十七条の七第一項の必要があると認める»; infer_instance

/-- 第一項: 財務大臣は、その所掌に係る金融破綻処理制度及び金融危機管理に関し、銀行に係る制度の企画又は立案を
するため必要があると認めるときは、内閣総理大臣に対し、必要な資料の提出及び説明を求めることができる。 -/
@[provision "57_7/1", term "財務大臣は、その所掌に係る金融破綻処理制度及び金融危機管理に関し、銀行に係る制度の企画又は立案をするため必要があると認めるときは、内閣総理大臣に対し、必要な資料の提出及び説明を求めることができる" en "when the Minister of Finance deems it necessary for planning or drafting bank-related systems concerning financial failure resolution and financial crisis management under its jurisdiction, it may request the Prime Minister to submit necessary materials and give explanations"]
def «第五十七条の七第一項_資料の提出及び説明を求めることができる» (w : «第五十七条の七の事実»)
    («求め» : Ref «第五十七条の七の求め») : Prop :=
  w.«第五十七条の七_求めを受けた行政機関» «求め» = some «内閣法».«内閣総理大臣» ∧
  (w.«第五十七条の七_求めの内容» «求め» = .«資料の提出» ∨ w.«第五十七条の七_求めの内容» «求め» = .«説明») ∧
  «第五十七条の七_制度の企画又は立案のための求め» w «求め» ∧
  «第五十七条の七第一項の必要があると認める» w «求め»

instance (w : «第五十七条の七の事実») (x : Ref «第五十七条の七の求め») :
    Decidable («第五十七条の七第一項_資料の提出及び説明を求めることができる» w x) := by
  unfold «第五十七条の七第一項_資料の提出及び説明を求めることができる»; infer_instance

/-! ## 第二項 銀行その他の関係者への求め -/

/-- 第二項: 特に必要があると認めるとき（評価を要する概念）。 -/
@[provision "57_7/2", term "特に必要があると認める" actor "財務大臣" en "deems it particularly necessary" status "open"]
def «第五十七条の七第二項の特に必要があると認める» (w : «第五十七条の七の事実»)
    («求め» : Ref «第五十七条の七の求め») : Prop :=
  w.«第五十七条の七_財務大臣が特に必要があると認めた» «求め» = true

instance (w : «第五十七条の七の事実») (x : Ref «第五十七条の七の求め») :
    Decidable («第五十七条の七第二項の特に必要があると認める» w x) := by
  unfold «第五十七条の七第二項の特に必要があると認める»; infer_instance

/-- 第二項: その必要の限度において（評価を要する概念）。 -/
@[provision "57_7/2", term "その必要の限度において"
    en "to the extent necessary" status "open"]
def «第五十七条の七第二項の必要の限度において» (w : «第五十七条の七の事実») («求め» : Ref «第五十七条の七の求め») :
    Prop :=
  w.«第五十七条の七第二項の求めがその必要の限度においてのものである» «求め» = true

instance (w : «第五十七条の七の事実») (x : Ref «第五十七条の七の求め») :
    Decidable («第五十七条の七第二項の必要の限度において» w x) := by
  unfold «第五十七条の七第二項の必要の限度において»; infer_instance

/-- 第二項: その他の関係者（評価を要する概念）。 -/
@[provision "57_7/2", term "その他の関係者"
    en "other persons concerned" status "open"]
def «第五十七条の七第二項のその他の関係者» (w : «第五十七条の七の事実») («求め» : Ref «第五十七条の七の求め») :
    Prop :=
  w.«第五十七条の七_相手方がその他の関係者に当たる» «求め» = true

instance (w : «第五十七条の七の事実») (x : Ref «第五十七条の七の求め») :
    Decidable («第五十七条の七第二項のその他の関係者» w x) := by
  unfold «第五十七条の七第二項のその他の関係者»; infer_instance

/-- 第二項: その者が、銀行、銀行主要株主（この状況のいずれかの銀行の）、銀行持株会社又は銀行代理業者である。 -/
@[provision "57_7/2", term "銀行、銀行主要株主、銀行持株会社、銀行代理業者" en "a bank, major shareholder of a bank, bank holding company or bank agent"]
def «第五十七条の七第二項の銀行等» (w : «第五十七条の七の事実») («関係者» : Ref «民法».«人») : Prop :=
  «銀行» w.«to銀行の事実» «関係者» ∨
  (∃ b ∈ w.«この状況の人», «銀行» w.«to銀行の事実» b ∧ «銀行主要株主» w.«to銀行主要株主の事実» «関係者» b) ∨
  «銀行持株会社» w.«to持株会社の事実» «関係者» ∨
  «銀行代理業者» w.«to銀行代理業の事実» «関係者»

instance (w : «第五十七条の七の事実») (p : Ref «民法».«人») : Decidable («第五十七条の七第二項の銀行等» w p) := by
  unfold «第五十七条の七第二項の銀行等»; infer_instance

/-- 第二項: その求めの相手方が人であり、その者が求めを受けた者であつて、銀行、銀行主要株主、銀行持株会社、
銀行代理業者その他の関係者である。 -/
@[provision "57_7/2", term "銀行、銀行主要株主、銀行持株会社、銀行代理業者その他の関係者に対し" en "to banks, major shareholders of banks, bank holding companies, bank agents and other persons concerned"]
def «第五十七条の七第二項の相手方» (w : «第五十七条の七の事実») («求め» : Ref «第五十七条の七の求め»)
    («関係者» : Ref «民法».«人») : Prop :=
  w.«第五十七条の七_求めを受けた者» «求め» = some «関係者» ∧
  («第五十七条の七第二項の銀行等» w «関係者» ∨ «第五十七条の七第二項のその他の関係者» w «求め»)

instance (w : «第五十七条の七の事実») (x : Ref «第五十七条の七の求め») (p : Ref «民法».«人») :
    Decidable («第五十七条の七第二項の相手方» w x p) := by
  unfold «第五十七条の七第二項の相手方»; infer_instance

/-- 第二項: 財務大臣は、その所掌に係る金融破綻処理制度及び金融危機管理に関し、銀行に係る制度の企画又は立案を
するため特に必要があると認めるときは、その必要の限度において、銀行、銀行主要株主、銀行持株会社、銀行代理業者
その他の関係者に対し、資料の提出、説明その他の協力を求めることができる。 -/
@[provision "57_7/2", term "財務大臣は、その所掌に係る金融破綻処理制度及び金融危機管理に関し、銀行に係る制度の企画又は立案をするため特に必要があると認めるときは、その必要の限度において、銀行、銀行主要株主、銀行持株会社、銀行代理業者その他の関係者に対し、資料の提出、説明その他の協力を求めることができる" en "when the Minister of Finance deems it particularly necessary for planning or drafting bank-related systems concerning financial failure resolution and financial crisis management under its jurisdiction, it may, to the extent necessary, request materials, explanations or other cooperation from banks, major shareholders of banks, bank holding companies, bank agents and other persons concerned"]
def «第五十七条の七第二項_資料の提出、説明その他の協力を求めることができる» (w : «第五十七条の七の事実»)
    («求め» : Ref «第五十七条の七の求め») («関係者» : Ref «民法».«人») : Prop :=
  «第五十七条の七第二項の相手方» w «求め» «関係者» ∧
  «第五十七条の七_制度の企画又は立案のための求め» w «求め» ∧
  «第五十七条の七第二項の特に必要があると認める» w «求め» ∧
  «第五十七条の七第二項の必要の限度において» w «求め»

instance (w : «第五十七条の七の事実») (x : Ref «第五十七条の七の求め») (p : Ref «民法».«人») :
    Decidable («第五十七条の七第二項_資料の提出、説明その他の協力を求めることができる» w x p) := by
  unfold «第五十七条の七第二項_資料の提出、説明その他の協力を求めることができる»; infer_instance

end «銀行法»
