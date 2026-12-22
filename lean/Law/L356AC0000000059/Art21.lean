import Horei
import Law.L323AC0000000120.Organs
import Law.L132AC0000000048.Offices
import Law.L356AC0000000059.Art2
import Law.L356AC0000000059.Art20
import Law.L357M50000040010.Art19_4

/-! # 銀行法 第二十一条（業務及び財産の状況に関する説明書類の縦覧等）

第一項（中間事業年度・事業年度に係る説明書類の作成と営業所での縦覧、前条第一項の書類の縦覧）、第二項（子会社等を
有する銀行の連結した説明書類の作成と縦覧、前条第一項・第二項の書類の縦覧）、第三項（電磁的記録による作成）、
第四項（電磁的記録に記録された情報を営業所で提供する措置と縦覧のみなし）、第五項（第四項の第二項の書類への準用）、
第六項（縦覧の期間その他必要な事項の委任）、第七項（参考となるべき事項の開示の努力義務）を符号化する。

読み方（関係による符号化。`Horei.Relation`）:

* 銀行は人（`Ref «民法».«人»`）であり、銀行であるかは第二条の `«銀行»`、子会社等を有するかは前条の
  `«第二十条第二項_子会社等を有する銀行»`（第十四条の二第二号）でその人について判断する。義務は銀行が負い、
  特定の者に対して負うものではない（`.none`）。
* 一の説明書類（中間事業年度・事業年度に係るもの、連結して記載したもの）は実体（`«第二十一条の説明書類»`）で
  あり、それを作成すべき銀行、書類の別、作成した方式（作成していなければ none）、内閣府令で定める事項を記載
  したかはその書類の事実である。前条の書類（中間貸借対照表等 …）は前条の実体 `«第二十条の書類»` をそのまま
  用いる（旧符号化は一の事業年度の事実の記録に四つの説明書類の記録と前条の事実の記録を持たせていた。）。
  作成の義務は説明書類ごとに、前条の義務と同じ形で定める。
* 営業所は `«商法».«営業所»`、銀行の営業所は `«置く営業所»`、無人の営業所は共通の事実 `«無人である»` による。
  営業所ごとに、備え置き縦覧に供した説明書類・前条の書類と、第四項の措置をとつた説明書類・前条の書類（いずれも
  挙げたものがすべてである。）及びとつた措置の方法（施行規則第十九条の四第五項）を問う。
* 縦覧は施行規則第十九条の四の中間事業年度又は事業年度（実体 `«第十九条の四の中間事業年度又は事業年度»`。
  末日、縦覧を開始した日、翌期まで縦覧に供したか、延期の承認は同条の事実）ごとに判断する。その期間に係る
  説明書類と前条の書類を期間の事実として挙げる。縦覧の義務は期間ごとに、その期間の縦覧に供すべき書類をすべての
  縦覧すべき営業所に備え置き縦覧に供した（又はそうしたものとみなされる）ことと、第六項の内閣府令（施行規則第十九条
  の四第一項の縦覧の開始と継続）に従つたことで満たす。
* 第六項は施行規則第十九条の四の事実を本条の事実から組み立て直す: その期間について作成した書面と公衆の縦覧に
  供した書面（同条の書面の種類の列挙）は、同条が自ら問わず、本条の説明書類・前条の書類の事実から定める（旧符号化と
  同じ。）。縦覧を開始した日、翌期まで縦覧に供したか及び延期の承認は同条の事実であり（旧符号化は本条の事実として
  問うていた。その語は同条の事実が持つ。）、本条は問い直さない。縦覧をする者は本条の銀行で、外国銀行支店（同条の
  `«外国銀行支店»`）でない者として判断される。
* 第一項後段・第二項後段の「前条第一項（第二項）の規定により作成した書類」は、前条の作成義務が生じ（同条第七項の
  適用除外の銀行でなく）、かつ同条により作成された書類とする。
* 縦覧すべき営業所は、当該銀行の営業所で、無人の営業所又は内閣府令で定める営業所（委任事項。施行規則第十九条の二
  第五項。同条は本条を参照する）でないものとする。
* 説明書類に記載すべき事項は内閣府令で定める（`status "delegated"` の入力。施行規則第十九条の二・第十九条の三は
  本条を参照する）。電磁的記録（前条第三項）は前条の `«第二十条第三項_電磁的記録»` で判断する。
* 作成・縦覧の義務には期限の定めがない（縦覧の期間は第六項により内閣府令で定める。）ので `.continuing` とする。
  第七項の努力義務も `.continuing` とし、開示に努めたかは銀行についての入力とする。
* 本条違反の罰則は罰則の各条で符号化する。 -/

-- lint: allow party 21/2 本項の「当該銀行」は同項冒頭の「子会社等を有する」銀行を指し返すだけで、«第三十七条_事項に係る銀行»（第三十七条の認可事項の決議・合併の当事者である銀行）とは無関係。

open Horei

namespace «銀行法»

instrument "356AC0000000059" "356AC0000000059_20260812_508AC0000000064" "法律" "銀行法"

/-! ## 事実 -/

/-- 第一項・第二項（第三項がまとめて掲げる。）: 説明書類の別。 -/
@[provision "21/3", term "第一項前段又は前項前段に規定する中間事業年度に係る説明書類及び事業年度に係る説明書類"
    en "interim and business-year explanatory documents under the first sentence of paragraph 1 or of the preceding paragraph"]
inductive «第二十一条_書類の別» where
  /-- 第一項前段: 当該事業年度の中間事業年度に係る説明書類。 -/
  | «中間事業年度に係る説明書類»
  /-- 第一項前段: 当該事業年度に係る説明書類。 -/
  | «事業年度に係る説明書類»
  /-- 第二項前段: 当該銀行及び子会社等につき連結して記載した中間事業年度に係る説明書類。 -/
  | «連結して記載した中間事業年度に係る説明書類»
  /-- 第二項前段: 当該銀行及び子会社等につき連結して記載した事業年度に係る説明書類。 -/
  | «連結して記載した事業年度に係る説明書類»
  deriving Repr, DecidableEq
attribute [provision "21/1", term "当該事業年度の中間事業年度に係る説明書類" en "explanatory documents for the interim business year of the business year"] «銀行法».«第二十一条_書類の別».«中間事業年度に係る説明書類»
attribute [provision "21/1", term "当該事業年度に係る説明書類" en "explanatory documents for the business year"] «銀行法».«第二十一条_書類の別».«事業年度に係る説明書類»
attribute [provision "21/2", term "連結して記載した当該事業年度の中間事業年度に係る説明書類" en "consolidated explanatory documents for the interim business year"] «銀行法».«第二十一条_書類の別».«連結して記載した中間事業年度に係る説明書類»
attribute [provision "21/2", term "連結して記載した" "当該事業年度に係る説明書類" en "consolidated explanatory documents for the business year"] «銀行法».«第二十一条_書類の別».«連結して記載した事業年度に係る説明書類»

/-- 第一項前段・第二項前段: 一の銀行の一の中間事業年度又は事業年度に係る説明書類（連結して記載したものを
含む。）。 -/
@[provision "21/1", term "説明書類" en "explanatory documents", entity]
structure «第二十一条の説明書類» where
  deriving Repr, DecidableEq

/-- 第二十一条の判断に必要な、銀行（子会社等、営業所）、その説明書類と前条の書類、営業所における縦覧と措置、
及び施行規則第十九条の四の中間事業年度又は事業年度ごとの縦覧に関する事実。 -/
@[provision "21", situation]
structure «第二十一条の事実» extends «第二十条の事実», «銀行法施行規則».«第十九条の四の事実» where
  /-- 第一項前段・第二項前段: その説明書類を作成すべき銀行。 -/
  «第二十一条_説明書類を作成すべき者» : Ref «第二十一条の説明書類» → Ref «民法».«人»
  /-- 第一項前段・第二項前段: その説明書類の別。 -/
  «第二十一条_説明書類の別» : Ref «第二十一条の説明書類» → «第二十一条_書類の別»
  /-- 第一項前段・第二項前段・第三項: その説明書類を作成した方式（書面又は電磁的記録。作成していなければ
  none）。 -/
  «第二十一条_説明書類を作成した方式» : Ref «第二十一条の説明書類» → Option «第二十条_作成の方式»
  /-- 第三項: その説明書類の記録が、電子計算機による情報処理の用に供されるものとして内閣府令で定めるもの（前条第三項の
  電磁的記録の定義）であるか（委任事項。電子的方式等で作られる記録である場合に限つて問う。）。 -/
  «第二十一条_説明書類が電子計算機による情報処理の用に供されるものとして内閣府令で定めるものである» : Ref «第二十一条の説明書類» → Bool
  /-- 第一項前段・第二項前段: 業務及び財産の状況に関する事項として内閣府令で定めるもの（第二項の説明書類に
  あつては、当該銀行及び子会社等につき連結して）を記載したか（委任事項）。 -/
  «第二十一条_内閣府令で定める事項を記載した» : Ref «第二十一条の説明書類» → Bool
  /-- 第一項・第二項・第六項: その中間事業年度又は事業年度に係る説明書類（`inl`）及び前条の書類（`inr`）（挙げたものが
  すべてである。）。 -/
  «第二十一条_期間に係る書類» :
    Ref «銀行法施行規則».«第十九条の四の中間事業年度又は事業年度» →
      List (Ref «第二十一条の説明書類» ⊕ Ref «第二十条の書類»)
  /-- 第一項括弧書: その営業所が内閣府令で定める営業所（縦覧を要しない営業所）に当たるか（委任事項）。 -/
  «第二十一条_内閣府令で定める営業所に当たる» : Ref «商法».«営業所» → Bool
  /-- 第一項・第二項・第四項: その営業所に備え置き、公衆の縦覧に供した説明書類（`inl`）及び前条の書類（`inr`）
  （挙げたものがすべてである。）。 -/
  «第二十一条_備え置き縦覧に供した書類» : Ref «商法».«営業所» → List (Ref «第二十一条の説明書類» ⊕ Ref «第二十条の書類»)
  /-- 第四項・第五項: その営業所において、電磁的記録に記録された情報を電磁的方法により不特定多数の者が提供を
  受けることができる状態に置く措置をとつた説明書類（`inl`）及び前条の書類（`inr`）（挙げたものがすべてである。）。 -/
  «第二十一条_措置をとつた書類» : Ref «商法».«営業所» → List (Ref «第二十一条の説明書類» ⊕ Ref «第二十条の書類»)
  /-- 第七項: その銀行が参考となるべき事項の開示に努めているか（評価を要する。）。 -/
  «第二十一条_参考となるべき事項の開示に努めている» : Ref «民法».«人» → Bool
attribute [provision "21/1", term "銀行は、事業年度ごとに、業務及び財産の状況に関する事項として内閣府令で定めるものを記載した当該事業年度の中間事業年度に係る説明書類及び当該事業年度に係る説明書類を作成し" en "a bank shall, for each business year, prepare explanatory documents ... (the bank that prepares them)"] «銀行法».«第二十一条の事実».«第二十一条_説明書類を作成すべき者»
attribute [provision "21/1", term "当該事業年度の中間事業年度に係る説明書類及び当該事業年度に係る説明書類" en "explanatory documents for the interim business year of the business year and for the business year (which of them)"] «銀行法».«第二十一条の事実».«第二十一条_説明書類の別»
attribute [provision "21/3", term "電磁的記録をもつて作成" en "prepared in the form of an electronic or magnetic record (form of preparation)"] «銀行法».«第二十一条の事実».«第二十一条_説明書類を作成した方式»attribute [provision "21/3", term "電磁的記録" en "electronic or magnetic record (whether the record is one specified by Cabinet Office Order under Article 20(3))" status "delegated"] «銀行法».«第二十一条の事実».«第二十一条_説明書類が電子計算機による情報処理の用に供されるものとして内閣府令で定めるものである»

attribute [provision "21/1", term "業務及び財産の状況に関する事項として内閣府令で定めるものを記載した" en "stating the matters specified by Cabinet Office Order as matters concerning the business and assets"] «銀行法».«第二十一条の事実».«第二十一条_内閣府令で定める事項を記載した»
attribute [provision "21/6", term "第一項又は第二項の書類を公衆の縦覧に供する期間" en "period during which the documents under paragraph 1 or 2 are made available for public inspection (documents of the period)"] «銀行法».«第二十一条の事実».«第二十一条_期間に係る書類»
attribute [provision "21/1", term "内閣府令で定める営業所" en "office specified by Cabinet Office Order"] «銀行法».«第二十一条の事実».«第二十一条_内閣府令で定める営業所に当たる»
attribute [provision "21/4", term "同項の規定により備え置き、公衆の縦覧に供した" en "kept and made available for public inspection under that paragraph"] «銀行法».«第二十一条の事実».«第二十一条_備え置き縦覧に供した書類»
attribute [provision "21/4", term "当該電磁的記録に記録された情報" en "the information recorded in the electronic or magnetic record"] «銀行法».«第二十一条の事実».«第二十一条_措置をとつた書類»
attribute [provision "21/7", term "参考となるべき事項の開示に努め" en "endeavour to disclose matters that serve as a reference"] «銀行法».«第二十一条の事実».«第二十一条_参考となるべき事項の開示に努めている»

/-- 第二項: 銀行が子会社等を有する場合（前条第二項と同じ判断）。 -/
@[provision "21/2", term "銀行が子会社等を有する場合" en "where a bank has subsidiaries, etc."]
def «第二十一条第二項_子会社等を有する銀行» (w : «第二十一条の事実») («銀行» : Ref «民法».«人») : Prop :=
  «第二十条第二項_子会社等を有する銀行» w.«to第二十条の事実» «銀行»

instance (w : «第二十一条の事実») (p : Ref «民法».«人») :
    Decidable («第二十一条第二項_子会社等を有する銀行» w p) := by
  unfold «第二十一条第二項_子会社等を有する銀行»; infer_instance

/-- 書類が中間事業年度に係るものであるか（そうでなければ事業年度に係るもの）。 -/
@[provision "21/1", term "中間事業年度" en "interim business year"]
def «第二十一条_中間事業年度に係る書類» (k : «第二十一条_書類の別») : Bool :=
  match k with
  | .«中間事業年度に係る説明書類» => true
  | .«連結して記載した中間事業年度に係る説明書類» => true
  | _ => false

/-! ## 第一項前段・第二項前段・第三項 説明書類の作成 -/

/-- 第一項前段・第二項前段: 業務及び財産の状況に関する事項として内閣府令で定めるもの（第二項にあつては
連結して記載するもの）を記載している（委任事項）。 -/
@[provision "21/1", term "業務及び財産の状況に関する事項として内閣府令で定めるものを記載した" en "stating the matters specified by Cabinet Office Order as matters concerning the business and assets" status "delegated"]
def «第二十一条第一項_内閣府令で定める事項を記載した» (w : «第二十一条の事実»)
    («説明書類» : Ref «第二十一条の説明書類») : Prop :=
  w.«第二十一条_内閣府令で定める事項を記載した» «説明書類» = true

instance (w : «第二十一条の事実») (d : Ref «第二十一条の説明書類») :
    Decidable («第二十一条第一項_内閣府令で定める事項を記載した» w d) := by
  unfold «第二十一条第一項_内閣府令で定める事項を記載した»; infer_instance

/-- 第三項: 第一項前段又は前項前段に規定する中間事業年度に係る説明書類及び事業年度に係る説明書類は、電磁的
記録（前条第三項）をもつて作成することができる。書面又は電磁的記録をもつて作成した。 -/
@[provision "21/3", term "第一項前段又は前項前段に規定する中間事業年度に係る説明書類及び事業年度に係る説明書類は、電磁的記録をもつて作成することができる"
    en "the interim and business-year explanatory documents under the first sentence of paragraph 1 or of the preceding paragraph may be prepared in the form of an electronic or magnetic record"]
def «第二十一条第三項_作成することができる方式» (w : «第二十一条の事実») («説明書類» : Ref «第二十一条の説明書類») : Prop :=
  ∃ m ∈ (w.«第二十一条_説明書類を作成した方式» «説明書類»).toList,
    (m = .«書面» ∨ (m = .«電子的方式等で作られる記録» ∧
      w.«第二十一条_説明書類が電子計算機による情報処理の用に供されるものとして内閣府令で定めるものである» «説明書類» = true))

instance (w : «第二十一条の事実») (d : Ref «第二十一条の説明書類») :
    Decidable («第二十一条第三項_作成することができる方式» w d) := by
  unfold «第二十一条第三項_作成することができる方式»; infer_instance

/-- 第一項前段・第二項前段・第三項: 説明書類を書面又は電磁的記録をもつて作成し、内閣府令で定める事項を記載した。 -/
@[provision "21/1", term "業務及び財産の状況に関する事項として内閣府令で定めるものを記載した当該事業年度の中間事業年度に係る説明書類及び当該事業年度に係る説明書類を作成し"
    en "prepare explanatory documents stating the matters specified by Cabinet Office Order"]
def «第二十一条_説明書類を作成した» (w : «第二十一条の事実») («説明書類» : Ref «第二十一条の説明書類») : Prop :=
  «第二十一条第三項_作成することができる方式» w «説明書類» ∧
  «第二十一条第一項_内閣府令で定める事項を記載した» w «説明書類»

instance (w : «第二十一条の事実») (d : Ref «第二十一条の説明書類») :
    Decidable («第二十一条_説明書類を作成した» w d) := by
  unfold «第二十一条_説明書類を作成した»; infer_instance

/-- 第一項前段: 銀行は、事業年度ごとに、当該事業年度の中間事業年度に係る説明書類及び当該事業年度に係る説明書類を
作成しなければならない（期限の定めのない継続的な義務。特定の者に対して負うものではない。）。 -/
@[provision "21/1", term "銀行は、事業年度ごとに、業務及び財産の状況に関する事項として内閣府令で定めるものを記載した当該事業年度の中間事業年度に係る説明書類及び当該事業年度に係る説明書類を作成し" "なければならない"
    en "a bank shall, for each business year, prepare explanatory documents ... for the interim business year and for the business year"]
def «第二十一条第一項_説明書類の作成義務» (w : «第二十一条の事実») («銀行» : Ref «民法».«人»)
    («説明書類» : Ref «第二十一条の説明書類») : Option (Duty «民法».«人» «国家行政組織法».«行政機関») :=
  if «銀行法».«銀行» w.«to銀行の事実» «銀行» ∧
      w.«第二十一条_説明書類を作成すべき者» «説明書類» = «銀行» ∧
      w.«第二十一条_説明書類の別» «説明書類» ∈ [.«中間事業年度に係る説明書類», .«事業年度に係る説明書類»] then
    some { obligor := .person «銀行», owedTo := .none, deadline := .continuing }
  else none

/-- 第一項前段: 説明書類の作成義務を満たす（義務が生じない場合を含む。）。 -/
@[provision "21/1"]
def «第二十一条第一項_説明書類の作成義務を満たす» (w : «第二十一条の事実») («銀行» : Ref «民法».«人»)
    («説明書類» : Ref «第二十一条の説明書類») : Prop :=
  ∀ _d ∈ («第二十一条第一項_説明書類の作成義務» w «銀行» «説明書類»).toList,
    «第二十一条_説明書類を作成した» w «説明書類»

instance (w : «第二十一条の事実») (p : Ref «民法».«人») (d : Ref «第二十一条の説明書類») :
    Decidable («第二十一条第一項_説明書類の作成義務を満たす» w p d) := by
  unfold «第二十一条第一項_説明書類の作成義務を満たす»; infer_instance

/-- 第二項前段: 銀行が子会社等を有する場合には、当該銀行は、事業年度ごとに、当該銀行及び当該子会社等の業務及び
財産の状況に関する事項として内閣府令で定めるものを連結して記載した中間事業年度に係る説明書類及び事業年度に係る
説明書類を作成しなければならない（期限の定めのない継続的な義務）。 -/
@[provision "21/2", term "銀行が子会社等を有する場合には、当該銀行は、事業年度ごとに、当該銀行及び当該子会社等の業務及び財産の状況に関する事項として内閣府令で定めるものを当該銀行及び当該子会社等につき連結して記載した当該事業年度の中間事業年度に係る説明書類及び当該事業年度に係る説明書類を作成し" "なければならない"
    en "where a bank has subsidiaries, etc., the bank shall, for each business year, prepare consolidated explanatory documents ..."]
def «第二十一条第二項_説明書類の作成義務» (w : «第二十一条の事実») («銀行» : Ref «民法».«人»)
    («説明書類» : Ref «第二十一条の説明書類») : Option (Duty «民法».«人» «国家行政組織法».«行政機関») :=
  if «第二十一条第二項_子会社等を有する銀行» w «銀行» ∧
      w.«第二十一条_説明書類を作成すべき者» «説明書類» = «銀行» ∧
      w.«第二十一条_説明書類の別» «説明書類» ∈ [.«連結して記載した中間事業年度に係る説明書類», .«連結して記載した事業年度に係る説明書類»] then
    some { obligor := .person «銀行», owedTo := .none, deadline := .continuing }
  else none

/-- 第二項前段: 連結して記載した説明書類の作成義務を満たす（義務が生じない場合を含む。）。 -/
@[provision "21/2"]
def «第二十一条第二項_説明書類の作成義務を満たす» (w : «第二十一条の事実») («銀行» : Ref «民法».«人»)
    («説明書類» : Ref «第二十一条の説明書類») : Prop :=
  ∀ _d ∈ («第二十一条第二項_説明書類の作成義務» w «銀行» «説明書類»).toList,
    «第二十一条_説明書類を作成した» w «説明書類»

instance (w : «第二十一条の事実») (p : Ref «民法».«人») (d : Ref «第二十一条の説明書類») :
    Decidable («第二十一条第二項_説明書類の作成義務を満たす» w p d) := by
  unfold «第二十一条第二項_説明書類の作成義務を満たす»; infer_instance

/-- 第一項前段・第二項前段: 本条の規定により作成した説明書類（作成の義務が生じ、作成した。）。 -/
@[provision "21/6", term "第一項又は第二項の書類" en "the documents under paragraph 1 or 2"]
def «第二十一条_本条の規定により作成した» (w : «第二十一条の事実») («銀行» : Ref «民法».«人»)
    («説明書類» : Ref «第二十一条の説明書類») : Prop :=
  ((«第二十一条第一項_説明書類の作成義務» w «銀行» «説明書類»).isSome = true ∨
    («第二十一条第二項_説明書類の作成義務» w «銀行» «説明書類»).isSome = true) ∧
  «第二十一条_説明書類を作成した» w «説明書類»

instance (w : «第二十一条の事実») (p : Ref «民法».«人») (d : Ref «第二十一条の説明書類») :
    Decidable («第二十一条_本条の規定により作成した» w p d) := by
  unfold «第二十一条_本条の規定により作成した»; infer_instance

/-! ## 縦覧すべき書類 -/

/-- 第一項後段: 前条第一項の規定により作成した書類（前条第一項の作成義務が生じ、同条により作成された書類）。 -/
@[provision "21/1", term "前条第一項の規定により作成した書類" en "documents prepared under paragraph 1 of the preceding Article"]
def «第二十一条_前条第一項の規定により作成した» (w : «第二十一条の事実») («銀行» : Ref «民法».«人»)
    («書類» : Ref «第二十条の書類») : Prop :=
  ((«第二十条第一項_中間貸借対照表等の作成義務» w.«to第二十条の事実» «銀行» «書類»).isSome = true ∨
    («第二十条第一項_貸借対照表等の作成義務» w.«to第二十条の事実» «銀行» «書類»).isSome = true) ∧
  (w.«第二十条_書類を内閣府令で定めるところにより作成した» «書類» = true ∧
    «第二十条第三項_作成することができる方式» w.«to第二十条の事実» «書類»)

instance (w : «第二十一条の事実») (p : Ref «民法».«人») (d : Ref «第二十条の書類») :
    Decidable («第二十一条_前条第一項の規定により作成した» w p d) := by
  unfold «第二十一条_前条第一項の規定により作成した»; infer_instance

/-- 第二項後段: 前条第二項の規定により作成した書類（前条第二項の作成義務が生じ、同条により作成された書類）。 -/
@[provision "21/2", term "前条" "第二項の規定により作成した書類" en "documents prepared under paragraph 2 of the preceding Article"]
def «第二十一条_前条第二項の規定により作成した» (w : «第二十一条の事実») («銀行» : Ref «民法».«人»)
    («書類» : Ref «第二十条の書類») : Prop :=
  ((«第二十条第二項_中間連結貸借対照表等の作成義務» w.«to第二十条の事実» «銀行» «書類»).isSome = true ∨
    («第二十条第二項_連結貸借対照表等の作成義務» w.«to第二十条の事実» «銀行» «書類»).isSome = true) ∧
  (w.«第二十条_書類を内閣府令で定めるところにより作成した» «書類» = true ∧
    «第二十条第三項_作成することができる方式» w.«to第二十条の事実» «書類»)

instance (w : «第二十一条の事実») (p : Ref «民法».«人») (d : Ref «第二十条の書類») :
    Decidable («第二十一条_前条第二項の規定により作成した» w p d) := by
  unfold «第二十一条_前条第二項の規定により作成した»; infer_instance

/-- 第一項前段: 第一項の規定により縦覧に供すべき説明書類（銀行の中間事業年度・事業年度に係る説明書類）。 -/
@[provision "21/1", term "業務及び財産の状況に関する事項として内閣府令で定めるものを記載した当該事業年度の中間事業年度に係る説明書類及び当該事業年度に係る説明書類"
    en "the explanatory documents for the interim business year and for the business year stating the matters specified by Cabinet Office Order"]
def «第二十一条第一項_縦覧に供すべき説明書類» (w : «第二十一条の事実») («銀行» : Ref «民法».«人»)
    («説明書類» : Ref «第二十一条の説明書類») : Prop :=
  «銀行法».«銀行» w.«to銀行の事実» «銀行» ∧
  w.«第二十一条_説明書類を作成すべき者» «説明書類» = «銀行» ∧
      w.«第二十一条_説明書類の別» «説明書類» ∈ [.«中間事業年度に係る説明書類», .«事業年度に係る説明書類»]

instance (w : «第二十一条の事実») (p : Ref «民法».«人») (d : Ref «第二十一条の説明書類») :
    Decidable («第二十一条第一項_縦覧に供すべき説明書類» w p d) := by
  unfold «第二十一条第一項_縦覧に供すべき説明書類»; infer_instance

/-- 第一項後段: 第一項の規定により縦覧に供すべき前条の書類（前条第一項の規定により作成した書類）。 -/
@[provision "21/1", term "前条第一項の規定により作成した書類についても、同様とする"
    en "the same applies to documents prepared under paragraph 1 of the preceding Article"]
def «第二十一条第一項_縦覧に供すべき前条の書類» (w : «第二十一条の事実») («銀行» : Ref «民法».«人»)
    («書類» : Ref «第二十条の書類») : Prop :=
  «銀行法».«銀行» w.«to銀行の事実» «銀行» ∧ «第二十一条_前条第一項の規定により作成した» w «銀行» «書類»

instance (w : «第二十一条の事実») (p : Ref «民法».«人») (d : Ref «第二十条の書類») :
    Decidable («第二十一条第一項_縦覧に供すべき前条の書類» w p d) := by
  unfold «第二十一条第一項_縦覧に供すべき前条の書類»; infer_instance

/-- 第二項前段: 第二項の規定により縦覧に供すべき説明書類（子会社等を有する銀行の連結して記載した説明書類）。 -/
@[provision "21/2", term "当該銀行及び当該子会社等の業務及び財産の状況に関する事項として内閣府令で定めるものを当該銀行及び当該子会社等につき連結して記載した当該事業年度の中間事業年度に係る説明書類及び当該事業年度に係る説明書類"
    en "the explanatory documents in which the matters specified by Cabinet Office Order are stated on a consolidated basis for the bank and its subsidiaries, etc."]
def «第二十一条第二項_縦覧に供すべき説明書類» (w : «第二十一条の事実») («銀行» : Ref «民法».«人»)
    («説明書類» : Ref «第二十一条の説明書類») : Prop :=
  «第二十一条第二項_子会社等を有する銀行» w «銀行» ∧
  w.«第二十一条_説明書類を作成すべき者» «説明書類» = «銀行» ∧
      w.«第二十一条_説明書類の別» «説明書類» ∈ [.«連結して記載した中間事業年度に係る説明書類», .«連結して記載した事業年度に係る説明書類»]

instance (w : «第二十一条の事実») (p : Ref «民法».«人») (d : Ref «第二十一条の説明書類») :
    Decidable («第二十一条第二項_縦覧に供すべき説明書類» w p d) := by
  unfold «第二十一条第二項_縦覧に供すべき説明書類»; infer_instance

/-- 第二項後段: 第二項の規定により縦覧に供すべき前条の書類（前条第一項及び第二項の規定により作成した書類）。 -/
@[provision "21/2", term "前条第一項及び第二項の規定により作成した書類についても、同様とする"
    en "the same applies to documents prepared under paragraphs 1 and 2 of the preceding Article"]
def «第二十一条第二項_縦覧に供すべき前条の書類» (w : «第二十一条の事実») («銀行» : Ref «民法».«人»)
    («書類» : Ref «第二十条の書類») : Prop :=
  «第二十一条第二項_子会社等を有する銀行» w «銀行» ∧
  («第二十一条_前条第一項の規定により作成した» w «銀行» «書類» ∨
    «第二十一条_前条第二項の規定により作成した» w «銀行» «書類»)

instance (w : «第二十一条の事実») (p : Ref «民法».«人») (d : Ref «第二十条の書類») :
    Decidable («第二十一条第二項_縦覧に供すべき前条の書類» w p d) := by
  unfold «第二十一条第二項_縦覧に供すべき前条の書類»; infer_instance

/-- 第二項: 第二項の縦覧に供すべき説明書類と、それとともに備え置く前項前段の規定により作成した書類（説明書類）。 -/
@[provision "21/2", term "前項前段の規定により作成した書類とともに"
    en "together with the documents prepared under the first sentence of the preceding paragraph"]
def «第二十一条第二項_前項前段の書類とともに備え置くべき説明書類» (w : «第二十一条の事実»)
    («銀行» : Ref «民法».«人») («説明書類» : Ref «第二十一条の説明書類») : Prop :=
  «第二十一条第二項_縦覧に供すべき説明書類» w «銀行» «説明書類» ∨
    («第二十一条第二項_子会社等を有する銀行» w «銀行» ∧
      w.«第二十一条_説明書類を作成すべき者» «説明書類» = «銀行» ∧
      w.«第二十一条_説明書類の別» «説明書類» ∈ [.«中間事業年度に係る説明書類», .«事業年度に係る説明書類»])

instance (w : «第二十一条の事実») (p : Ref «民法».«人») (d : Ref «第二十一条の説明書類») :
    Decidable («第二十一条第二項_前項前段の書類とともに備え置くべき説明書類» w p d) := by
  unfold «第二十一条第二項_前項前段の書類とともに備え置くべき説明書類»; infer_instance

/-! ## 縦覧すべき営業所 -/

/-- 第一項括弧書: 無人の営業所。 -/
@[provision "21/1", term "無人の営業所" en "unmanned office"]
def «第二十一条第一項_無人の営業所» (w : «第二十一条の事実») («営業所» : Ref «商法».«営業所») : Prop :=
  w.«無人である» «営業所» = true

instance (w : «第二十一条の事実») (o : Ref «商法».«営業所») : Decidable («第二十一条第一項_無人の営業所» w o) := by
  unfold «第二十一条第一項_無人の営業所»; infer_instance

/-- 第一項括弧書: 内閣府令で定める営業所（委任事項）。無人の営業所はその一例である。 -/
@[provision "21/1", term "内閣府令で定める営業所" en "office specified by Cabinet Office Order" status "delegated"]
def «第二十一条第一項_内閣府令で定める営業所» (w : «第二十一条の事実»)
    («営業所» : Ref «商法».«営業所») : Prop :=
  w.«第二十一条_内閣府令で定める営業所に当たる» «営業所» = true

instance (w : «第二十一条の事実») (o : Ref «商法».«営業所») :
    Decidable («第二十一条第一項_内閣府令で定める営業所» w o) := by
  unfold «第二十一条第一項_内閣府令で定める営業所»; infer_instance

/-- 第一項括弧書: 無人の営業所、又はその他の内閣府令で定める営業所。 -/
@[provision "21/1", term "無人の営業所その他の内閣府令で定める営業所" en "unmanned office or other office specified by Cabinet Office Order"]
def «第二十一条第一項_無人の営業所その他の内閣府令で定める営業所» (w : «第二十一条の事実») («営業所» : Ref «商法».«営業所») : Prop :=
  «第二十一条第一項_無人の営業所» w «営業所» ∨ «第二十一条第一項_内閣府令で定める営業所» w «営業所»

instance (w : «第二十一条の事実») (o : Ref «商法».«営業所») :
    Decidable («第二十一条第一項_無人の営業所その他の内閣府令で定める営業所» w o) := by
  unfold «第二十一条第一項_無人の営業所その他の内閣府令で定める営業所»; infer_instance

/-- 第一項・第二項・第四項: 当該銀行の営業所（無人の営業所その他の内閣府令で定める営業所を除く。）。 -/
@[provision "21/1", term "当該銀行の営業所（無人の営業所その他の内閣府令で定める営業所を除く。次項及び第四項において同じ。）"
    en "the offices of the bank (excluding unmanned offices and other offices specified by Cabinet Office Order)"]
def «第二十一条_縦覧すべき営業所» (w : «第二十一条の事実») («銀行» : Ref «民法».«人»)
    («営業所» : Ref «商法».«営業所») : Prop :=
  «銀行法».«銀行» w.«to銀行の事実» «銀行» ∧ «営業所» ∈ w.«置く営業所» «銀行» ∧
    ¬ «第二十一条第一項_無人の営業所その他の内閣府令で定める営業所» w «営業所»

instance (w : «第二十一条の事実») (p : Ref «民法».«人») (o : Ref «商法».«営業所») :
    Decidable («第二十一条_縦覧すべき営業所» w p o) := by
  unfold «第二十一条_縦覧すべき営業所»; infer_instance

/-! ## 第四項・第五項 電磁的方法による措置 -/

/-- 第四項・第五項: 説明書類が電磁的記録（前条第三項）をもつて作成されている。 -/
@[provision "21/4", term "第一項前段に規定する中間事業年度に係る説明書類及び事業年度に係る説明書類" "が電磁的記録をもつて作成されている"
    en "the explanatory documents under the first sentence of paragraph 1 are prepared in the form of an electronic or magnetic record"]
def «第二十一条第四項_説明書類が電磁的記録をもつて作成されている» (w : «第二十一条の事実»)
    («説明書類» : Ref «第二十一条の説明書類») : Prop :=
  ∃ m ∈ (w.«第二十一条_説明書類を作成した方式» «説明書類»).toList,
    m = .«電子的方式等で作られる記録» ∧
      w.«第二十一条_説明書類が電子計算機による情報処理の用に供されるものとして内閣府令で定めるものである» «説明書類» = true

instance (w : «第二十一条の事実») (d : Ref «第二十一条の説明書類») :
    Decidable («第二十一条第四項_説明書類が電磁的記録をもつて作成されている» w d) := by
  unfold «第二十一条第四項_説明書類が電磁的記録をもつて作成されている»; infer_instance

/-- 第四項・第五項: 前条の書類が電磁的記録（前条第三項）をもつて作成されている。 -/
@[provision "21/4", term "同項後段に規定する書類が電磁的記録をもつて作成されている"
    en "the documents under the second sentence of that paragraph are prepared in the form of an electronic or magnetic record"]
def «第二十一条第四項_前条の書類が電磁的記録をもつて作成されている» (w : «第二十一条の事実»)
    («書類» : Ref «第二十条の書類») : Prop :=
  «第二十条第三項_電磁的記録» w.«to第二十条の事実» «書類»

instance (w : «第二十一条の事実») (d : Ref «第二十条の書類») :
    Decidable («第二十一条第四項_前条の書類が電磁的記録をもつて作成されている» w d) := by
  unfold «第二十一条第四項_前条の書類が電磁的記録をもつて作成されている»; infer_instance

/-- 第四項前段: 当該電磁的記録に記録された情報を電磁的方法により不特定多数の者が提供を受けることができる状態に置く
措置として内閣府令で定めるもの（委任事項。施行規則第十九条の四第五項が定め、その営業所の事実は同条の状況が持つ。）
をその営業所においてとつた。 -/
@[provision "21/4", term "当該電磁的記録に記録された情報を電磁的方法により不特定多数の者が提供を受けることができる状態に置く措置として内閣府令で定めるもの"
    en "the measure specified by Cabinet Office Order as a measure to put the information recorded in the electronic or magnetic record in a state where many and unspecified persons may receive it by electronic or magnetic means" status "delegated"]
def «第二十一条第四項_内閣府令で定める措置» (w : «第二十一条の事実») («営業所» : Ref «商法».«営業所») : Prop :=
  «銀行法施行規則».«法第二十一条第四項の内閣府令で定める措置» w.«to第十九条の四の事実» «営業所»

instance (w : «第二十一条の事実») (o : Ref «商法».«営業所») : Decidable («第二十一条第四項_内閣府令で定める措置» w o) := by
  unfold «第二十一条第四項_内閣府令で定める措置»; infer_instance

/-- 第四項前段: 銀行の営業所においてとつた措置が、電磁的記録に記録された情報を電磁的方法により不特定多数の者が
提供を受けることができる状態に置く措置として内閣府令で定めるもの（施行規則第十九条の四第五項）である。 -/
@[provision "21/4", term "銀行の営業所において、当該電磁的記録に記録された情報を電磁的方法により不特定多数の者が提供を受けることができる状態に置く措置として内閣府令で定めるものをとることができる"
    en "may take, at an office of the bank, the measure specified by Cabinet Office Order as a measure to put the recorded information in a state where many and unspecified persons may receive it by electronic or magnetic means"]
def «第二十一条第四項_内閣府令で定める措置をとつた営業所» (w : «第二十一条の事実») («銀行» : Ref «民法».«人»)
    («営業所» : Ref «商法».«営業所») : Prop :=
  «第二十一条_縦覧すべき営業所» w «銀行» «営業所» ∧
  «第二十一条第四項_内閣府令で定める措置» w «営業所»

instance (w : «第二十一条の事実») (p : Ref «民法».«人») (o : Ref «商法».«営業所») :
    Decidable («第二十一条第四項_内閣府令で定める措置をとつた営業所» w p o) := by
  unfold «第二十一条第四項_内閣府令で定める措置をとつた営業所»; infer_instance

/-- 第四項前段: 説明書類が電磁的記録をもつて作成されているときに、銀行の営業所において内閣府令で定める措置を
とつた。 -/
@[provision "21/4", term "第一項前段に規定する中間事業年度に係る説明書類及び事業年度に係る説明書類" "ときは、銀行の営業所において、当該電磁的記録に記録された情報を電磁的方法により不特定多数の者が提供を受けることができる状態に置く措置として内閣府令で定めるものをとることができる"
    en "where the explanatory documents are prepared as an electronic or magnetic record, the measure may be taken at an office of the bank"]
def «第二十一条第四項_説明書類について措置をとつた» (w : «第二十一条の事実») («銀行» : Ref «民法».«人»)
    («営業所» : Ref «商法».«営業所») («説明書類» : Ref «第二十一条の説明書類») : Prop :=
  «第二十一条第四項_説明書類が電磁的記録をもつて作成されている» w «説明書類» ∧
  Sum.inl «説明書類» ∈ w.«第二十一条_措置をとつた書類» «営業所» ∧
  «第二十一条第四項_内閣府令で定める措置をとつた営業所» w «銀行» «営業所»

instance (w : «第二十一条の事実») (p : Ref «民法».«人») (o : Ref «商法».«営業所»)
    (d : Ref «第二十一条の説明書類») : Decidable («第二十一条第四項_説明書類について措置をとつた» w p o d) := by
  unfold «第二十一条第四項_説明書類について措置をとつた»; infer_instance

/-- 第四項前段: 前条の書類が電磁的記録をもつて作成されているときに、銀行の営業所において内閣府令で定める措置を
とつた。 -/
@[provision "21/4", term "同項後段に規定する書類が電磁的記録をもつて作成されているときは、銀行の営業所において、当該電磁的記録に記録された情報を電磁的方法により不特定多数の者が提供を受けることができる状態に置く措置として内閣府令で定めるものをとることができる"
    en "where the documents under the second sentence of that paragraph are prepared as an electronic or magnetic record, the measure may be taken at an office of the bank"]
def «第二十一条第四項_前条の書類について措置をとつた» (w : «第二十一条の事実») («銀行» : Ref «民法».«人»)
    («営業所» : Ref «商法».«営業所») («書類» : Ref «第二十条の書類») : Prop :=
  «第二十一条第四項_前条の書類が電磁的記録をもつて作成されている» w «書類» ∧
  Sum.inr «書類» ∈ w.«第二十一条_措置をとつた書類» «営業所» ∧
  «第二十一条第四項_内閣府令で定める措置をとつた営業所» w «銀行» «営業所»

instance (w : «第二十一条の事実») (p : Ref «民法».«人») (o : Ref «商法».«営業所»)
    (d : Ref «第二十条の書類») : Decidable («第二十一条第四項_前条の書類について措置をとつた» w p o d) := by
  unfold «第二十一条第四項_前条の書類について措置をとつた»; infer_instance

/-- 第四項後段: この場合においては、第一項前段の説明書類を、同項の規定により備え置き、公衆の縦覧に供したものと
みなす。 -/
@[provision "21/4", term "この場合においては、同項前段に規定する中間事業年度に係る説明書類及び事業年度に係る説明書類" "を、同項の規定により備え置き、公衆の縦覧に供したものとみなす"
    en "in this case, the explanatory documents under the first sentence of that paragraph are deemed to have been kept and made available for public inspection under that paragraph"]
def «第二十一条第四項_説明書類を縦覧に供したものとみなす» (w : «第二十一条の事実») («銀行» : Ref «民法».«人»)
    («営業所» : Ref «商法».«営業所») («説明書類» : Ref «第二十一条の説明書類») : Prop :=
  «第二十一条第一項_縦覧に供すべき説明書類» w «銀行» «説明書類» ∧
  «第二十一条第四項_説明書類について措置をとつた» w «銀行» «営業所» «説明書類»

instance (w : «第二十一条の事実») (p : Ref «民法».«人») (o : Ref «商法».«営業所»)
    (d : Ref «第二十一条の説明書類») :
    Decidable («第二十一条第四項_説明書類を縦覧に供したものとみなす» w p o d) := by
  unfold «第二十一条第四項_説明書類を縦覧に供したものとみなす»; infer_instance

/-- 第四項後段: この場合においては、同項後段の書類（前条第一項の規定により作成した書類）を、同項の規定により
備え置き、公衆の縦覧に供したものとみなす。 -/
@[provision "21/4", term "同項後段に規定する書類を、同項の規定により備え置き、公衆の縦覧に供したものとみなす"
    en "the documents under the second sentence of that paragraph are deemed to have been kept and made available for public inspection under that paragraph"]
def «第二十一条第四項_前条の書類を縦覧に供したものとみなす» (w : «第二十一条の事実»)
    («銀行» : Ref «民法».«人») («営業所» : Ref «商法».«営業所») («書類» : Ref «第二十条の書類») : Prop :=
  «第二十一条第一項_縦覧に供すべき前条の書類» w «銀行» «書類» ∧
  «第二十一条第四項_前条の書類について措置をとつた» w «銀行» «営業所» «書類»

instance (w : «第二十一条の事実») (p : Ref «民法».«人») (o : Ref «商法».«営業所»)
    (d : Ref «第二十条の書類») :
    Decidable («第二十一条第四項_前条の書類を縦覧に供したものとみなす» w p o d) := by
  unfold «第二十一条第四項_前条の書類を縦覧に供したものとみなす»; infer_instance

/-- 第五項: 前項の規定は、第二項前段に規定する中間事業年度に係る説明書類及び事業年度に係る説明書類又は同項後段に
規定する書類について準用する（読み替えの定めはない。）。 -/
@[provision "21/5", term "前項の規定は、第二項前段に規定する中間事業年度に係る説明書類及び事業年度に係る説明書類又は同項後段に規定する書類について準用する"
    en "the provisions of the preceding paragraph apply mutatis mutandis to the explanatory documents under the first sentence of paragraph 2 or the documents under the second sentence of that paragraph", entity]
structure «第二十一条第五項の準用» where
  deriving Repr, DecidableEq

/-- 第五項: 前項の規定は、第二項前段の説明書類について準用する。これらの書類が電磁的記録をもつて作成されている
ときに営業所において内閣府令で定める措置をとつた場合には、同項の規定により備え置き、公衆の縦覧に供したものと
みなす。 -/
@[provision "21/5", applies "21/4", term "第二項前段に規定する中間事業年度に係る説明書類及び事業年度に係る説明書類"
    en "the explanatory documents under the first sentence of paragraph 2"]
def «第二十一条第五項_説明書類を縦覧に供したものとみなす» (w : «第二十一条の事実») («銀行» : Ref «民法».«人»)
    («営業所» : Ref «商法».«営業所») («説明書類» : Ref «第二十一条の説明書類») : Prop :=
  «第二十一条第二項_縦覧に供すべき説明書類» w «銀行» «説明書類» ∧
  «第二十一条第四項_説明書類について措置をとつた» w «銀行» «営業所» «説明書類»

instance (w : «第二十一条の事実») (p : Ref «民法».«人») (o : Ref «商法».«営業所»)
    (d : Ref «第二十一条の説明書類») :
    Decidable («第二十一条第五項_説明書類を縦覧に供したものとみなす» w p o d) := by
  unfold «第二十一条第五項_説明書類を縦覧に供したものとみなす»; infer_instance

/-- 第五項: 前項の規定は、第二項後段の書類（前条第一項及び第二項の規定により作成した書類）について準用する。 -/
@[provision "21/5", applies "21/4", term "同項後段に規定する書類"
    en "the documents under the second sentence of that paragraph (paragraph 2)"]
def «第二十一条第五項_前条の書類を縦覧に供したものとみなす» (w : «第二十一条の事実»)
    («銀行» : Ref «民法».«人») («営業所» : Ref «商法».«営業所») («書類» : Ref «第二十条の書類») : Prop :=
  «第二十一条第二項_縦覧に供すべき前条の書類» w «銀行» «書類» ∧
  «第二十一条第四項_前条の書類について措置をとつた» w «銀行» «営業所» «書類»

instance (w : «第二十一条の事実») (p : Ref «民法».«人») (o : Ref «商法».«営業所»)
    (d : Ref «第二十条の書類») :
    Decidable («第二十一条第五項_前条の書類を縦覧に供したものとみなす» w p o d) := by
  unfold «第二十一条第五項_前条の書類を縦覧に供したものとみなす»; infer_instance

/-! ## 営業所における縦覧 -/

/-- 第一項・第四項・第五項: 縦覧すべき全ての営業所に説明書類を備え置き、公衆の縦覧に供した（又は第四項・第五項により
そうしたものとみなされる）。 -/
@[provision "21/1", term "当該銀行の営業所（無人の営業所その他の内閣府令で定める営業所を除く。次項及び第四項において同じ。）に備え置き、公衆の縦覧に供し"
    en "kept at the offices of the bank and made available for public inspection (explanatory documents)"]
def «第二十一条_全ての営業所で説明書類を縦覧に供した» (w : «第二十一条の事実») («銀行» : Ref «民法».«人»)
    («説明書類» : Ref «第二十一条の説明書類») : Prop :=
  ∀ o ∈ w.«置く営業所» «銀行», «第二十一条_縦覧すべき営業所» w «銀行» o →
    (Sum.inl «説明書類» ∈ w.«第二十一条_備え置き縦覧に供した書類» o ∨
      «第二十一条第四項_説明書類を縦覧に供したものとみなす» w «銀行» o «説明書類» ∨
      «第二十一条第五項_説明書類を縦覧に供したものとみなす» w «銀行» o «説明書類»)

instance (w : «第二十一条の事実») (p : Ref «民法».«人») (d : Ref «第二十一条の説明書類») :
    Decidable («第二十一条_全ての営業所で説明書類を縦覧に供した» w p d) := by
  unfold «第二十一条_全ての営業所で説明書類を縦覧に供した»; infer_instance

/-- 第一項後段・第四項・第五項: 縦覧すべき全ての営業所に前条の書類を備え置き、公衆の縦覧に供した（又は第四項・
第五項によりそうしたものとみなされる）。 -/
@[provision "21/1", term "同様とする"
    en "the same applies (kept at the offices of the bank and made available for public inspection)"]
def «第二十一条_全ての営業所で前条の書類を縦覧に供した» (w : «第二十一条の事実») («銀行» : Ref «民法».«人»)
    («書類» : Ref «第二十条の書類») : Prop :=
  ∀ o ∈ w.«置く営業所» «銀行», «第二十一条_縦覧すべき営業所» w «銀行» o →
    (Sum.inr «書類» ∈ w.«第二十一条_備え置き縦覧に供した書類» o ∨
      «第二十一条第四項_前条の書類を縦覧に供したものとみなす» w «銀行» o «書類» ∨
      «第二十一条第五項_前条の書類を縦覧に供したものとみなす» w «銀行» o «書類»)

instance (w : «第二十一条の事実») (p : Ref «民法».«人») (d : Ref «第二十条の書類») :
    Decidable («第二十一条_全ての営業所で前条の書類を縦覧に供した» w p d) := by
  unfold «第二十一条_全ての営業所で前条の書類を縦覧に供した»; infer_instance

/-! ## 第六項 縦覧の期間その他必要な事項（施行規則第十九条の四） -/

/-- 第六項: その中間事業年度又は事業年度の縦覧について、施行規則第十九条の四の事実を本条の事実から組み立てる
（作成した書面と公衆の縦覧に供した書面は本条の事実から定め、その他は同条の事実による。）。 -/
@[provision "21/6", term "第一項又は第二項の書類を公衆の縦覧に供する期間その他これらの規定の適用に関し必要な事項"
    en "the period during which the documents under paragraph 1 or 2 are made available for public inspection and other matters necessary for the application of those provisions"]
def «第二十一条第六項_第十九条の四の事実» (w : «第二十一条の事実») («銀行» : Ref «民法».«人»)
    («期間» : Ref «銀行法施行規則».«第十九条の四の中間事業年度又は事業年度») :
    «銀行法施行規則».«第十九条の四の事実» :=
  -- 説明書類と前条の書類の、施行規則第十九条の四の書面の種類としての別。
  let «説明書類の種類» : «第二十一条_書類の別» → «銀行法施行規則».«第十九条の四の書面の種類» := fun k =>
    match k with
    | .«中間事業年度に係る説明書類» => .«法第二十一条第一項の書面»
    | .«事業年度に係る説明書類» => .«法第二十一条第一項の書面»
    | .«連結して記載した中間事業年度に係る説明書類» => .«法第二十一条第二項の書面»
    | .«連結して記載した事業年度に係る説明書類» => .«法第二十一条第二項の書面»
  let «前条の書類の種類» : «第二十条_書類の種類» → «銀行法施行規則».«第十九条の四の書面の種類» := fun k =>
    match k with
    | .«中間貸借対照表等» => .«法第二十条第一項の書面»
    | .«貸借対照表等» => .«法第二十条第一項の書面»
    | .«中間連結貸借対照表等» => .«法第二十条第二項の書面»
    | .«連結貸借対照表等» => .«法第二十条第二項の書面»
  -- その期間について、本条及び前条の規定により作成した書面。
  let «作成した書面» :=
    (((w.«第二十一条_期間に係る書類» «期間»).filterMap Sum.getLeft?).filter
        (fun d => decide («第二十一条_本条の規定により作成した» w «銀行» d))).map
      (fun d => «説明書類の種類» (w.«第二十一条_説明書類の別» d)) ++
    (((w.«第二十一条_期間に係る書類» «期間»).filterMap Sum.getRight?).filter
        (fun d => decide («第二十一条_前条第一項の規定により作成した» w «銀行» d ∨
          «第二十一条_前条第二項の規定により作成した» w «銀行» d))).map
      (fun d => «前条の書類の種類» (w.«第二十条_書類の別» d))
  -- その期間について、縦覧すべき全ての営業所で公衆の縦覧に供した書面。
  let «縦覧に供した書面» :=
    (((w.«第二十一条_期間に係る書類» «期間»).filterMap Sum.getLeft?).filter
        (fun d => decide («第二十一条_全ての営業所で説明書類を縦覧に供した» w «銀行» d))).map
      (fun d => «説明書類の種類» (w.«第二十一条_説明書類の別» d)) ++
    (((w.«第二十一条_期間に係る書類» «期間»).filterMap Sum.getRight?).filter
        (fun d => decide («第二十一条_全ての営業所で前条の書類を縦覧に供した» w «銀行» d))).map
      (fun d => «前条の書類の種類» (w.«第二十条_書類の別» d))
  { w.«to第十九条の四の事実» with
    «第十九条の四_作成した書面» := fun q =>
      if q = «期間» then «作成した書面» else w.«第十九条の四_作成した書面» q
    «第十九条の四_公衆の縦覧に供した書面» := fun q =>
      if q = «期間» then «縦覧に供した書面» else w.«第十九条の四_公衆の縦覧に供した書面» q }

/-- 第六項: 前各項に定めるもののほか、第一項又は第二項の書類を公衆の縦覧に供する期間その他これらの規定の適用に
関し必要な事項は、内閣府令で定める。その中間事業年度又は事業年度について、施行規則第十九条の四第一項の縦覧の
開始と継続の義務を満たす。 -/
@[provision "21/6", term "前各項に定めるもののほか、第一項又は第二項の書類を公衆の縦覧に供する期間その他これらの規定の適用に関し必要な事項は、内閣府令で定める"
    en "beyond what is provided in the preceding paragraphs, the period of public inspection of the documents under paragraph 1 or 2 and other necessary matters are specified by Cabinet Office Order"]
def «第二十一条第六項_内閣府令で定める事項に従つた» (w : «第二十一条の事実») («銀行» : Ref «民法».«人»)
    («期間» : Ref «銀行法施行規則».«第十九条の四の中間事業年度又は事業年度») : Prop :=
  «銀行法施行規則».«第十九条の四第一項の縦覧開始義務を満たす»
    («第二十一条第六項_第十九条の四の事実» w «銀行» «期間») «銀行» «期間» ∧
  «銀行法施行規則».«第十九条の四第一項の縦覧継続義務を満たす»
    («第二十一条第六項_第十九条の四の事実» w «銀行» «期間») «銀行» «期間»

instance (w : «第二十一条の事実») (p : Ref «民法».«人»)
    (q : Ref «銀行法施行規則».«第十九条の四の中間事業年度又は事業年度») :
    Decidable («第二十一条第六項_内閣府令で定める事項に従つた» w p q) := by
  unfold «第二十一条第六項_内閣府令で定める事項に従つた»; infer_instance

/-! ## 第一項・第二項 縦覧の義務 -/

/-- 第一項: 銀行は、説明書類（後段: 前条第一項の規定により作成した書類についても同様）を、当該銀行の営業所に
備え置き、公衆の縦覧に供しなければならない（縦覧の期間は第六項により内閣府令で定める。継続的な義務。特定の者に
対して負うものではない。）。 -/
@[provision "21/1", term "銀行は、事業年度ごとに、業務及び財産の状況に関する事項として内閣府令で定めるものを記載した当該事業年度の中間事業年度に係る説明書類及び当該事業年度に係る説明書類を作成し、当該銀行の営業所（無人の営業所その他の内閣府令で定める営業所を除く。次項及び第四項において同じ。）に備え置き、公衆の縦覧に供しなければならない。前条第一項の規定により作成した書類についても、同様とする"
    en "a bank shall keep the explanatory documents at its offices and make them available for public inspection; the same applies to documents under paragraph 1 of the preceding Article"]
def «第二十一条第一項_縦覧義務» (w : «第二十一条の事実») («銀行» : Ref «民法».«人») :
    Option (Duty «民法».«人» «国家行政組織法».«行政機関») :=
  if «銀行法».«銀行» w.«to銀行の事実» «銀行» then
    some { obligor := .person «銀行», owedTo := .none, deadline := .continuing }
  else none

/-- 第一項・第四項・第六項: その中間事業年度又は事業年度について第一項の縦覧義務を満たす。その期間に係る第一項の
縦覧に供すべき説明書類と前条の書類を、縦覧すべき営業所ごとに備え置き縦覧に供し（又は第四項によりそうしたものと
みなされ）、第六項の内閣府令で定める事項に従つた。 -/
@[provision "21/1"]
def «第二十一条第一項_縦覧義務を満たす» (w : «第二十一条の事実») («銀行» : Ref «民法».«人»)
    («期間» : Ref «銀行法施行規則».«第十九条の四の中間事業年度又は事業年度») : Prop :=
  ∀ _d ∈ («第二十一条第一項_縦覧義務» w «銀行»).toList,
    (∀ s ∈ ((w.«第二十一条_期間に係る書類» «期間»).filterMap Sum.getLeft?),
      «第二十一条第一項_縦覧に供すべき説明書類» w «銀行» s →
        «第二十一条_全ての営業所で説明書類を縦覧に供した» w «銀行» s) ∧
    (∀ b ∈ ((w.«第二十一条_期間に係る書類» «期間»).filterMap Sum.getRight?),
      «第二十一条第一項_縦覧に供すべき前条の書類» w «銀行» b →
        «第二十一条_全ての営業所で前条の書類を縦覧に供した» w «銀行» b) ∧
    «第二十一条第六項_内閣府令で定める事項に従つた» w «銀行» «期間»

instance (w : «第二十一条の事実») (p : Ref «民法».«人»)
    (q : Ref «銀行法施行規則».«第十九条の四の中間事業年度又は事業年度») :
    Decidable («第二十一条第一項_縦覧義務を満たす» w p q) := by
  unfold «第二十一条第一項_縦覧義務を満たす»; infer_instance

/-- 第二項: 子会社等を有する銀行は、連結して記載した説明書類（後段: 前条第一項及び第二項の規定により作成した
書類についても同様）を、前項前段の規定により作成した書類とともに当該銀行の営業所に備え置き、公衆の縦覧に供しな
ければならない（継続的な義務）。 -/
@[provision "21/2", term "銀行が子会社等を有する場合には、当該銀行は、事業年度ごとに、当該銀行及び当該子会社等の業務及び財産の状況に関する事項として内閣府令で定めるものを当該銀行及び当該子会社等につき連結して記載した当該事業年度の中間事業年度に係る説明書類及び当該事業年度に係る説明書類を作成し、前項前段の規定により作成した書類とともに当該銀行の営業所に備え置き、公衆の縦覧に供しなければならない。前条第一項及び第二項の規定により作成した書類についても、同様とする"
    en "a bank with subsidiaries, etc. shall keep the consolidated explanatory documents together with the documents under paragraph 1 at its offices and make them available for public inspection; the same applies to documents under paragraphs 1 and 2 of the preceding Article"]
def «第二十一条第二項_縦覧義務» (w : «第二十一条の事実») («銀行» : Ref «民法».«人») :
    Option (Duty «民法».«人» «国家行政組織法».«行政機関») :=
  if «第二十一条第二項_子会社等を有する銀行» w «銀行» then
    some { obligor := .person «銀行», owedTo := .none, deadline := .continuing }
  else none

/-- 第二項・第五項・第六項: その中間事業年度又は事業年度について第二項の縦覧義務を満たす。その期間に係る第二項の
縦覧に供すべき説明書類と前項前段の説明書類、及び第二項の縦覧に供すべき前条の書類を、縦覧すべき営業所ごとに
備え置き縦覧に供し（又は第四項・第五項によりそうしたものとみなされ）、第六項の内閣府令で定める事項に従つた。 -/
@[provision "21/2"]
def «第二十一条第二項_縦覧義務を満たす» (w : «第二十一条の事実») («銀行» : Ref «民法».«人»)
    («期間» : Ref «銀行法施行規則».«第十九条の四の中間事業年度又は事業年度») : Prop :=
  ∀ _d ∈ («第二十一条第二項_縦覧義務» w «銀行»).toList,
    (∀ s ∈ ((w.«第二十一条_期間に係る書類» «期間»).filterMap Sum.getLeft?),
      «第二十一条第二項_前項前段の書類とともに備え置くべき説明書類» w «銀行» s →
        «第二十一条_全ての営業所で説明書類を縦覧に供した» w «銀行» s) ∧
    (∀ b ∈ ((w.«第二十一条_期間に係る書類» «期間»).filterMap Sum.getRight?),
      «第二十一条第二項_縦覧に供すべき前条の書類» w «銀行» b →
        «第二十一条_全ての営業所で前条の書類を縦覧に供した» w «銀行» b) ∧
    «第二十一条第六項_内閣府令で定める事項に従つた» w «銀行» «期間»

instance (w : «第二十一条の事実») (p : Ref «民法».«人»)
    (q : Ref «銀行法施行規則».«第十九条の四の中間事業年度又は事業年度») :
    Decidable («第二十一条第二項_縦覧義務を満たす» w p q) := by
  unfold «第二十一条第二項_縦覧義務を満たす»; infer_instance

/-! ## 第七項 開示の努力義務 -/

/-- 第七項: 銀行は、前各項に規定する事項のほか、預金者その他の顧客が当該銀行及びその子会社等の業務及び財産の
状況を知るために参考となるべき事項の開示に努めなければならない（努力義務。期限の定めのない継続的な義務。特定の
者に対して負うものではない。）。 -/
@[provision "21/7", term "銀行は、前各項に規定する事項のほか、預金者その他の顧客が当該銀行及びその子会社等の業務及び財産の状況を知るために参考となるべき事項の開示に努めなければならない"
    en "a bank shall endeavour to disclose matters that serve as a reference for depositors and other customers to know the business and assets of the bank and its subsidiaries, etc."]
def «第二十一条第七項_開示の努力義務» (w : «第二十一条の事実») («銀行» : Ref «民法».«人») :
    Option (Duty «民法».«人» «国家行政組織法».«行政機関») :=
  if «銀行法».«銀行» w.«to銀行の事実» «銀行» then
    some { obligor := .person «銀行», owedTo := .none, deadline := .continuing }
  else none

/-- 第七項: 開示の努力義務を満たす（参考となるべき事項の開示に努めている。評価を要する。）。 -/
@[provision "21/7"]
def «第二十一条第七項_開示の努力義務を満たす» (w : «第二十一条の事実») («銀行» : Ref «民法».«人») : Prop :=
  ∀ _d ∈ («第二十一条第七項_開示の努力義務» w «銀行»).toList,
    w.«第二十一条_参考となるべき事項の開示に努めている» «銀行» = true

instance (w : «第二十一条の事実») (p : Ref «民法».«人») :
    Decidable («第二十一条第七項_開示の努力義務を満たす» w p) := by
  unfold «第二十一条第七項_開示の努力義務を満たす»; infer_instance

end «銀行法»
