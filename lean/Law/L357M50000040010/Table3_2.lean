import Horei
import Law.L129AC0000000089.Persons
import Law.L356AC0000000059.Art2

/-! # 銀行法施行規則 別表第三の二（第三十四条の六十三の八第二項関係）

電子決済等取扱業者の変更の届出のうち、委託銀行の変更及び電子決済等取扱業の業務の内容及び方法の
変更（顧客からの申込みの受付方法の変更に限る。）について、届出事項ごとの記載事項及び添付書類を
定める表。別表第二と同じ形で、行ごとの定義（記載事項の一覧・添付書類の一覧）をデータで符号化する。

読み方（関係による符号化。`Horei.Relation`）:

* 一の届出は実体（`«別表第三の二の届出»`）であり、届出事項、届出書に記載した事項、添付した書類、第三行の
  変更が顧客からの申込みの受付方法の変更であるかはその届出の事実（`«別表第三の二の届出の事実»`）とする。
* 表は届出をした者を名指さない。規定は届出者（`Ref «民法».«人»`）を引数に取る（別表第二・別表第三と同じ。）。
  届出者が電子決済等取扱業者であることやその届出を提出したことは、この表を用いる第三十四条の六十三の八第二項
  （`Law/L357M50000040010/Art34_63_8.lean`）が問う（表自体は届出者を限らない。）。
* 第二行（委託銀行の変更）は、新たに委託銀行から委託を受けることとなる場合（記載事項一）と
  委託銀行が商号を変更する場合（記載事項二）とで記載事項が異なり、委託契約書の案（添付書類二）は
  前者の場合に限る。いずれの場合かは届出事項に伴う区分で受け取る。
* 第三行は、顧客からの申込みの受付方法の変更に限る（別表第三の三第十一行はこれを除く。）。それ以外の
  業務の内容及び方法の変更には行がない（`none`）。
-/

open Horei

namespace «銀行法施行規則»

instrument "357M50000040010" "357M50000040010_20260930_508M60000002086" "府省令" "銀行法施行規則"

/-! ## 表の列 -/

/-- 第二行: 委託銀行の変更の場合の区分（記載事項一又は二）。 -/
@[provision "別表第三の二/2", term "場合" context "新たに委託銀行から委託を受けることとなる場合　イ" en "case"]
inductive «別表第三の二の委託銀行の変更の場合» where
  /-- 一: 新たに委託銀行から委託を受けることとなる場合。 -/
  | «新たに委託銀行から委託を受けることとなる場合»
  /-- 二: 委託銀行が商号を変更する場合。 -/
  | «委託銀行が商号を変更する場合»
  deriving Repr, DecidableEq
attribute [provision "別表第三の二/2", term "新たに委託銀行から委託を受けることとなる" context "新たに委託銀行から委託を受けることとなる場合　イ" en "newly comes to be entrusted by an entrusting bank"] «銀行法施行規則».«別表第三の二の委託銀行の変更の場合».«新たに委託銀行から委託を受けることとなる場合»
attribute [provision "別表第三の二/2", term "委託銀行が商号を変更する" en "the entrusting bank changes its trade name"] «銀行法施行規則».«別表第三の二の委託銀行の変更の場合».«委託銀行が商号を変更する場合»

/-- 届出事項（第一列）。 -/
@[provision "別表第三の二/1", term "届出事項" en "matters notified"]
inductive «別表第三の二の届出事項» where
  /-- 第二行: 委託銀行の変更。いずれの場合であるかを伴う。 -/
  | «委託銀行の変更» («場合» : «別表第三の二の委託銀行の変更の場合»)
  /-- 第三行: 電子決済等取扱業の業務の内容及び方法の変更。 -/
  | «業務の内容及び方法の変更»
  deriving Repr, DecidableEq
attribute [provision "別表第三の二/2", term "委託銀行の変更" en "change of entrusting bank"] «銀行法施行規則».«別表第三の二の届出事項».«委託銀行の変更»
attribute [provision "別表第三の二/3", term "電子決済等取扱業の業務の内容及び方法の変更" en "change of the content and method of electronic payment handling service"] «銀行法施行規則».«別表第三の二の届出事項».«業務の内容及び方法の変更»

/-- 記載事項（第二列）に掲げる事項。 -/
@[provision "別表第三の二/1", term "記載事項" en "matters to be stated"]
inductive «別表第三の二の記載事項» where
  /-- 第二行一イ: 当該委託銀行の商号。 -/
  | «委託銀行の商号»
  /-- 第二行一ロ: 当該委託を受けて電子決済等取扱業を営む営業所の名称及び所在地。 -/
  | «委託を受けて電子決済等取扱業を営む営業所の名称及び所在地»
  /-- 第二行一ハ: 当該営業所で営む電子決済等取扱業の業務の内容。 -/
  | «当該営業所で営む電子決済等取扱業の業務の内容»
  /-- 第二行一ニ: 当該委託を受ける業務を開始する年月日。 -/
  | «委託を受ける業務を開始する年月日»
  /-- 第二行二イ: 変更後の商号。 -/
  | «変更後の商号»
  /-- 第二行二ロ: 変更前の商号。 -/
  | «変更前の商号»
  /-- 第二行二ハ・第三行二: 変更年月日。 -/
  | «変更年月日»
  /-- 第三行一: 変更の内容。 -/
  | «変更の内容»
  deriving Repr, DecidableEq
attribute [provision "別表第三の二/2", term "当該委託銀行の商号" en "trade name of that entrusting bank"] «銀行法施行規則».«別表第三の二の記載事項».«委託銀行の商号»
attribute [provision "別表第三の二/2", term "当該委託を受けて電子決済等取扱業を営む営業所の名称及び所在地" en "name and location of the business office conducting electronic payment handling service under that entrustment"] «銀行法施行規則».«別表第三の二の記載事項».«委託を受けて電子決済等取扱業を営む営業所の名称及び所在地»
attribute [provision "別表第三の二/2", term "当該営業所で営む電子決済等取扱業の業務の内容" en "content of the electronic payment handling service conducted at that business office"] «銀行法施行規則».«別表第三の二の記載事項».«当該営業所で営む電子決済等取扱業の業務の内容»
attribute [provision "別表第三の二/2", term "当該委託を受ける業務を開始する年月日" en "date of commencing the business under that entrustment"] «銀行法施行規則».«別表第三の二の記載事項».«委託を受ける業務を開始する年月日»
attribute [provision "別表第三の二/2", term "変更後の商号" en "trade name after the change"] «銀行法施行規則».«別表第三の二の記載事項».«変更後の商号»
attribute [provision "別表第三の二/2", term "変更前の商号" en "trade name before the change"] «銀行法施行規則».«別表第三の二の記載事項».«変更前の商号»
attribute [provision "別表第三の二/2", term "変更年月日" en "date of the change"] «銀行法施行規則».«別表第三の二の記載事項».«変更年月日»
attribute [provision "別表第三の二/3", term "変更の内容" en "content of the change"] «銀行法施行規則».«別表第三の二の記載事項».«変更の内容»

/-- 添付書類（第三列）に掲げる書類。 -/
@[provision "別表第三の二/1", term "添付書類" en "documents to be attached"]
inductive «別表第三の二の添付書類» where
  /-- 第二行一・第三行一: 理由書。 -/
  | «理由書»
  /-- 第二行二: 新たに委託銀行から委託を受けることとなる場合の、その委託契約書の案。 -/
  | «委託契約書の案»
  /-- 第三行二: 変更後の電子決済等取扱業の業務の内容及び方法を記載した書面。 -/
  | «変更後の業務の内容及び方法を記載した書面»
  /-- 第三行三: 電子決済等取扱業の業務の内容及び方法を記載した書面の変更箇所の新旧対照表。 -/
  | «変更箇所の新旧対照表»
  deriving Repr, DecidableEq
attribute [provision "別表第三の二/2", term "理由書" en "statement of reasons"] «銀行法施行規則».«別表第三の二の添付書類».«理由書»
attribute [provision "別表第三の二/2", term "その委託契約書の案" en "draft of the entrustment contract"] «銀行法施行規則».«別表第三の二の添付書類».«委託契約書の案»
attribute [provision "別表第三の二/3", term "変更後の電子決済等取扱業の業務の内容及び方法を記載した書面" en "document stating the content and method of electronic payment handling service after the change"] «銀行法施行規則».«別表第三の二の添付書類».«変更後の業務の内容及び方法を記載した書面»
attribute [provision "別表第三の二/3", term "電子決済等取扱業の業務の内容及び方法を記載した書面の変更箇所の新旧対照表" en "comparison table of the changed parts of the document stating the content and method of electronic payment handling service"] «銀行法施行規則».«別表第三の二の添付書類».«変更箇所の新旧対照表»

/-- 別表第三の二による一の届出（届出書とその添付書類）。 -/
@[provision "別表第三の二/1", term "届出" en "notification", entity]
structure «別表第三の二の届出» where
  deriving Repr, DecidableEq

/-- 別表第三の二の判断に必要な、届出に関する事実。 -/
@[provision "別表第三の二", situation]
structure «別表第三の二の届出の事実» where
  /-- 届出事項（表の第一列のいずれに当たる届出か）。 -/
  «別表第三の二_届出事項» : Ref «別表第三の二の届出» → «別表第三の二の届出事項»
  /-- 届出書に記載した事項（すべてを挙げる。）。 -/
  «別表第三の二_記載した事項» : Ref «別表第三の二の届出» → List «別表第三の二の記載事項»
  /-- 添付した書類（すべてを挙げる。）。 -/
  «別表第三の二_添付した書類» : Ref «別表第三の二の届出» → List «別表第三の二の添付書類»
  /-- 第三行括弧書: 業務の内容及び方法の変更の届出が、顧客からの申込みの受付方法の変更であるか（第三行の届出に
  限つて問う。）。 -/
  «別表第三の二_顧客からの申込みの受付方法の変更である» : Ref «別表第三の二の届出» → Bool
attribute [provision "別表第三の二/1", term "届出事項" en "matter notified"] «銀行法施行規則».«別表第三の二の届出の事実».«別表第三の二_届出事項»
attribute [provision "別表第三の二/1", term "記載事項" en "matters stated"] «銀行法施行規則».«別表第三の二の届出の事実».«別表第三の二_記載した事項»
attribute [provision "別表第三の二/1", term "添付書類" en "attached documents"] «銀行法施行規則».«別表第三の二の届出の事実».«別表第三の二_添付した書類»
attribute [provision "別表第三の二/3", term "顧客からの申込みの受付方法の変更" en "change in the method of accepting applications from customers"] «銀行法施行規則».«別表第三の二の届出の事実».«別表第三の二_顧客からの申込みの受付方法の変更である»

/-! ## 行ごとの内容 -/

/-- 第二行: 委託銀行の変更 ｜ 一 新たに委託銀行から委託を受けることとなる場合 イ 当該委託銀行の商号
ロ 当該委託を受けて電子決済等取扱業を営む営業所の名称及び所在地 ハ 当該営業所で営む電子決済等取扱業の業務の
内容 ニ 当該委託を受ける業務を開始する年月日 二 委託銀行が商号を変更する場合 イ 変更後の商号 ロ 変更前の商号
ハ 変更年月日 ｜ 一 理由書 二 新たに委託銀行から委託を受けることとなる場合には、その委託契約書の案。 -/
@[provision "別表第三の二/2", term "委託銀行の変更 ｜ 一　新たに委託銀行から委託を受けることとなる場合　イ　当該委託銀行の商号　ロ　当該委託を受けて電子決済等取扱業を営む営業所の名称及び所在地　ハ　当該営業所で営む電子決済等取扱業の業務の内容　ニ　当該委託を受ける業務を開始する年月日　二　委託銀行が商号を変更する場合　イ　変更後の商号　ロ　変更前の商号　ハ　変更年月日 ｜ 一　理由書　二　新たに委託銀行から委託を受けることとなる場合には、その委託契約書の案" en "row 2: change of entrusting bank | matters to be stated | documents to be attached"]
def «別表第三の二第二行» («場合» : «別表第三の二の委託銀行の変更の場合») :
    List «別表第三の二の記載事項» × List «別表第三の二の添付書類» :=
  match «場合» with
  | .«新たに委託銀行から委託を受けることとなる場合» =>
    ([.«委託銀行の商号», .«委託を受けて電子決済等取扱業を営む営業所の名称及び所在地»,
      .«当該営業所で営む電子決済等取扱業の業務の内容», .«委託を受ける業務を開始する年月日»],
     [.«理由書», .«委託契約書の案»])
  | .«委託銀行が商号を変更する場合» =>
    ([.«変更後の商号», .«変更前の商号», .«変更年月日»], [.«理由書»])

/-- 第三行: 電子決済等取扱業の業務の内容及び方法の変更（顧客からの申込みの受付方法の変更に限る。） ｜
一 変更の内容 二 変更年月日 ｜ 一 理由書 二 変更後の電子決済等取扱業の業務の内容及び方法を記載した書面
三 電子決済等取扱業の業務の内容及び方法を記載した書面の変更箇所の新旧対照表。受付方法の変更でなければ
この行に当たらない（`none`）。 -/
@[provision "別表第三の二/3", term "電子決済等取扱業の業務の内容及び方法の変更（顧客からの申込みの受付方法の変更に限る。） ｜ 一　変更の内容　二　変更年月日 ｜ 一　理由書　二　変更後の電子決済等取扱業の業務の内容及び方法を記載した書面　三　電子決済等取扱業の業務の内容及び方法を記載した書面の変更箇所の新旧対照表" en "row 3: change of the content and method of electronic payment handling service (limited to changes in the method of accepting applications from customers) | matters to be stated | documents to be attached"]
def «別表第三の二第三行» (w : «別表第三の二の届出の事実») («届出» : Ref «別表第三の二の届出») :
    Option (List «別表第三の二の記載事項» × List «別表第三の二の添付書類») :=
  if w.«別表第三の二_顧客からの申込みの受付方法の変更である» «届出» then
    some ([.«変更の内容», .«変更年月日»],
      [.«理由書», .«変更後の業務の内容及び方法を記載した書面», .«変更箇所の新旧対照表»])
  else none

/-! ## 表の適用 -/

/-- 別表第三の二（届出事項 ｜ 記載事項 ｜ 添付書類）: 届出者がした届出が表のいずれかの行の届出事項に当たり、
その行の記載事項がすべて届出書に記載され、その行の添付書類がすべて添付されている（届出者は表の文言に現れず、
この表を用いる規定が届出との結び付きを問う。）。 -/
@[provision "別表第三の二/1", term "届出事項 ｜ 記載事項 ｜ 添付書類" en "matters notified | matters to be stated | documents to be attached"]
def «別表第三の二に適合する» (w : «別表第三の二の届出の事実») («届出者» : Ref «民法».«人»)
    («届出» : Ref «別表第三の二の届出») : Prop :=
  let «行» : Option (List «別表第三の二の記載事項» × List «別表第三の二の添付書類») :=
    match w.«別表第三の二_届出事項» «届出» with
    | .«委託銀行の変更» c => some («別表第三の二第二行» c)
    | .«業務の内容及び方法の変更» => «別表第三の二第三行» w «届出»
  ∃ r ∈ «行».toList,
    (∀ i ∈ r.1, i ∈ w.«別表第三の二_記載した事項» «届出») ∧
    (∀ d ∈ r.2, d ∈ w.«別表第三の二_添付した書類» «届出»)

instance (w : «別表第三の二の届出の事実») (p : Ref «民法».«人») (n : Ref «別表第三の二の届出») :
    Decidable («別表第三の二に適合する» w p n) := by
  unfold «別表第三の二に適合する»; infer_instance

end «銀行法施行規則»
