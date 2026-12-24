import Horei
import Law.L356AC0000000059.Art2
import Law.L356AC0000000059.Art59

/-! # 銀行法 第五十二条の二十五（銀行持株会社に係る銀行の経営の健全性の確保）

第一項（内閣総理大臣が、銀行持株会社及びその子会社等の経営の健全性を判断するための基準であつて
銀行の経営の健全性の判断のために参考となるべきものを定める権限と、この節の「子会社等」の定義）を
符号化する。

読み方（関係による符号化。`Horei.Relation`）:

* 銀行持株会社は `Ref «民法».«人»` であり、銀行持株会社であるかは第二条第十三項の `«銀行持株会社»`、
  子会社は同条第八項の `«子会社»`（`«子会社の一覧»`）で判断する（旧符号化では `«主体»` の記録と番号で
  表していた。）。
* 「当該銀行持株会社と内閣府令で定める特殊の関係のある会社」（施行規則）は委任事項として、銀行持株会社に
  ついての事実（その会社のすべてを挙げる。）を読む `status "delegated"` の定義に置く。
* 内閣総理大臣が定める基準の内容（いわゆる持株会社の自己資本比率告示）はこの法律の外にあり、銀行
  持株会社及びその子会社等がその基準に照らして自己資本の充実の状況が適当であるかは、その銀行持株会社に
  ついての `status "delegated"` の入力とする。「その他の」基準も同じ。
* 「定めることができる」は権限であり、義務ではない。定める基準は実体（`«第五十二条の二十五の基準»`）で
  あり、経営の健全性を判断するための基準であるかと、「銀行の業務の健全な運営に資するため」のものであるか、「銀行の経営の健全性の判断の
  ために参考となるべきもの」であるか（判断を要する事項。`status "open"`）はその基準についての事実とする。
  権限は定数（`«第五十二条の二十五第一項の基準を定める権限»`）として名指す。
-/

open Horei

namespace «銀行法»

instrument "356AC0000000059" "356AC0000000059_20260812_508AC0000000064" "法律" "銀行法"

/-! ## 第五十二条の二十五 -/

/-- 第一項: 経営の健全性の判断の対象となる銀行持株会社と、その子会社等及び自己資本の充実の状況に関する
事実。 -/
@[provision "52_25/1", situation]
structure «第五十二条の二十五の銀行持株会社の事実» extends «持株会社の事実» where
  /-- その銀行持株会社と内閣府令で定める特殊の関係のある会社（すべてを挙げる。委任事項）。 -/
  «第五十二条の二十五の内閣府令で定める特殊の関係のある会社» :
    («銀行持株会社» : Ref «民法».«人») → List (Ref «民法».«人»)
  /-- その銀行持株会社及びその子会社等の保有する資産等に照らし、当該銀行持株会社及びその子会社等の
  自己資本の充実の状況が、内閣総理大臣の定める基準に照らして適当であるか（基準の内容は内閣総理大臣が
  定める。）。 -/
  «第五十二条の二十五の基準に照らし銀行持株会社及び子会社等の自己資本の充実の状況が適当である» :
    Ref «民法».«人» → Bool
  /-- その銀行持株会社が、内閣総理大臣が定めるその他の銀行持株会社及びその子会社等の経営の健全性を判断する
  ための基準に適合するか（基準の内容は内閣総理大臣が定める。）。 -/
  «第五十二条の二十五のその他の基準に適合する» : Ref «民法».«人» → Bool
attribute [provision "52_25/1", term "当該銀行持株会社と内閣府令で定める特殊の関係のある会社" en "company having a special relationship with the bank holding company specified by Cabinet Office Ordinance"] «銀行法».«第五十二条の二十五の銀行持株会社の事実».«第五十二条の二十五の内閣府令で定める特殊の関係のある会社»
attribute [provision "52_25/1", term "銀行持株会社が銀行持株会社及びその子会社その他の当該銀行持株会社と内閣府令で定める特殊の関係のある会社（以下この節において「子会社等」という。）の保有する資産等に照らし当該銀行持株会社及びその子会社等の自己資本の充実の状況が適当であるかどうか" en "whether, in light of the assets, etc. held by the bank holding company and its subsidiary companies, etc., the adequacy of the capital of the bank holding company and its subsidiary companies, etc. is appropriate"] «銀行法».«第五十二条の二十五の銀行持株会社の事実».«第五十二条の二十五の基準に照らし銀行持株会社及び子会社等の自己資本の充実の状況が適当である»
attribute [provision "52_25/1", term "その他銀行持株会社及びその子会社等の経営の健全性を判断するための基準" en "other standards for judging the soundness of management of the bank holding company and its subsidiary companies, etc."] «銀行法».«第五十二条の二十五の銀行持株会社の事実».«第五十二条の二十五のその他の基準に適合する»

/-! ### 子会社等 -/

/-- 第一項: 会社が、銀行持株会社と内閣府令で定める特殊の関係のある会社である（内閣府令に委任。
委任事項であり入力とする。）。 -/
@[provision "52_25/1", term "当該銀行持株会社と内閣府令で定める特殊の関係のある会社"
    en "company having a special relationship with the bank holding company specified by Cabinet Office Order"
    status "delegated"]
def «第五十二条の二十五_内閣府令で定める特殊の関係のある会社»
    (w : «第五十二条の二十五の銀行持株会社の事実») («銀行持株会社» «会社» : Ref «民法».«人») : Prop :=
  «会社» ∈ w.«第五十二条の二十五の内閣府令で定める特殊の関係のある会社» «銀行持株会社» ∧
  «銀行法».«会社» w.«to人及び法人の事実» «会社»

instance (w : «第五十二条の二十五の銀行持株会社の事実») (h c : Ref «民法».«人») :
    Decidable («第五十二条の二十五_内閣府令で定める特殊の関係のある会社» w h c) := by
  unfold «第五十二条の二十五_内閣府令で定める特殊の関係のある会社»; infer_instance

/-- 第一項: 「子会社等」とは、銀行持株会社の子会社その他の当該銀行持株会社と内閣府令で定める特殊の
関係のある会社をいう（この節において同じ。）。会社は銀行持株会社の子会社等である。 -/
@[provision "52_25/1", term "銀行持株会社及びその子会社その他の当該銀行持株会社と内閣府令で定める特殊の関係のある会社（以下この節において「子会社等」という"
    en "the bank holding company and its subsidiaries and other companies having a special relationship with it specified by Cabinet Office Order (hereinafter in this Section referred to as \"subsidiary companies, etc.\")"]
def «第五十二条の二十五の子会社等» (w : «第五十二条の二十五の銀行持株会社の事実»)
    («銀行持株会社» «会社» : Ref «民法».«人») : Prop :=
  «銀行法».«銀行持株会社» w.«to持株会社の事実» «銀行持株会社» ∧
  («子会社» w.«to子会社の事実» «銀行持株会社» «会社» ∨
    «第五十二条の二十五_内閣府令で定める特殊の関係のある会社» w «銀行持株会社» «会社»)

instance (w : «第五十二条の二十五の銀行持株会社の事実») (h c : Ref «民法».«人») :
    Decidable («第五十二条の二十五の子会社等» w h c) := by
  unfold «第五十二条の二十五の子会社等»; infer_instance

/-- 第一項: 銀行持株会社の子会社等の一覧（子会社の一覧と、内閣府令で定める特殊の関係のある会社のうち
子会社等に当たるもの）。 -/
@[provision "52_25/1", term "その子会社等" context "その子会社等の自己資本" en "its subsidiary companies, etc."]
def «第五十二条の二十五の子会社等の一覧» (w : «第五十二条の二十五の銀行持株会社の事実»)
    («銀行持株会社» : Ref «民法».«人») : List (Ref «民法».«人») :=
  ((«子会社の一覧» w.«to子会社の事実» «銀行持株会社») ++
      w.«第五十二条の二十五の内閣府令で定める特殊の関係のある会社» «銀行持株会社»).eraseDups.filter
    (fun c => decide («第五十二条の二十五の子会社等» w «銀行持株会社» c))

/-! ### 経営の健全性を判断するための基準 -/

/-- 第一項: 銀行持株会社及びその子会社等の保有する資産等に照らし当該銀行持株会社及びその子会社等の
自己資本の充実の状況が適当であるかどうかの基準に照らし、適当である（基準の内容は内閣総理大臣が
定める。）。判断の対象となる子会社等は `«第五十二条の二十五の子会社等の一覧»` の者である。 -/
@[provision "52_25/1",
    term "銀行持株会社が銀行持株会社及びその子会社その他の当該銀行持株会社と内閣府令で定める特殊の関係のある会社（以下この節において「子会社等」という。）の保有する資産等に照らし当該銀行持株会社及びその子会社等の自己資本の充実の状況が適当であるかどうか"
    en "whether, in light of the assets, etc. held by the bank holding company and its subsidiary companies, etc., the adequacy of the capital of the bank holding company and its subsidiary companies, etc. is appropriate" status "delegated"]
def «第五十二条の二十五_自己資本の充実の状況の基準に適合する»
    (w : «第五十二条の二十五の銀行持株会社の事実») («銀行持株会社» : Ref «民法».«人») : Prop :=
  w.«第五十二条の二十五の基準に照らし銀行持株会社及び子会社等の自己資本の充実の状況が適当である»
    «銀行持株会社» = true

instance (w : «第五十二条の二十五の銀行持株会社の事実») (h : Ref «民法».«人») :
    Decidable («第五十二条の二十五_自己資本の充実の状況の基準に適合する» w h) := by
  unfold «第五十二条の二十五_自己資本の充実の状況の基準に適合する»; infer_instance

/-- 第一項: 自己資本の充実の状況の基準以外の、銀行持株会社及びその子会社等の経営の健全性を判断する
ための基準に適合する（基準の内容は内閣総理大臣が定める。）。 -/
@[provision "52_25/1", term "その他銀行持株会社及びその子会社等の経営の健全性を判断するための基準" en "other standards for judging the soundness of management of the bank holding company and its subsidiary companies, etc." status "delegated"]
def «第五十二条の二十五_その他の基準に適合する» (w : «第五十二条の二十五の銀行持株会社の事実»)
    («銀行持株会社» : Ref «民法».«人») : Prop :=
  w.«第五十二条の二十五のその他の基準に適合する» «銀行持株会社» = true

instance (w : «第五十二条の二十五の銀行持株会社の事実») (h : Ref «民法».«人») :
    Decidable («第五十二条の二十五_その他の基準に適合する» w h) := by
  unfold «第五十二条の二十五_その他の基準に適合する»; infer_instance

/-- 第一項: 銀行持株会社及びその子会社等が、内閣総理大臣が定めた経営の健全性を判断するための基準
（自己資本の充実の状況の基準その他の基準）のすべてに照らし、経営が健全であると判断される。 -/
@[provision "52_25/1", term "銀行持株会社が銀行持株会社及びその子会社その他の当該銀行持株会社と内閣府令で定める特殊の関係のある会社（以下この節において「子会社等」という。）の保有する資産等に照らし当該銀行持株会社及びその子会社等の自己資本の充実の状況が適当であるかどうかその他銀行持株会社及びその子会社等の経営の健全性を判断するための基準"
    en "standards for judging the soundness of management of the bank holding company and its subsidiary companies, etc., such as whether its capital adequacy is appropriate"]
def «第五十二条の二十五_経営の健全性の基準に適合する» (w : «第五十二条の二十五の銀行持株会社の事実»)
    («銀行持株会社» : Ref «民法».«人») : Prop :=
  «銀行法».«銀行持株会社» w.«to持株会社の事実» «銀行持株会社» ∧
  «第五十二条の二十五_自己資本の充実の状況の基準に適合する» w «銀行持株会社» ∧
  «第五十二条の二十五_その他の基準に適合する» w «銀行持株会社»

instance (w : «第五十二条の二十五の銀行持株会社の事実») (h : Ref «民法».«人») :
    Decidable («第五十二条の二十五_経営の健全性の基準に適合する» w h) := by
  unfold «第五十二条の二十五_経営の健全性の基準に適合する»; infer_instance

/-! ### 基準を定める権限 -/

/-- 第一項: 銀行持株会社及びその子会社等の経営の健全性を判断するための基準を定める権限。 -/
@[provision "52_25/1", term "銀行の経営の健全性の判断のために参考となるべきものを定めることができる"
    en "may set what is useful as a reference for judging the soundness of bank management"]
def «第五十二条の二十五第一項の基準を定める権限» : Ref «権限» :=
  named% "銀行法第五十二条の二十五第一項の基準の制定"

/-- 第一項: 内閣総理大臣が定め、又は定めようとする一の基準。 -/
@[provision "52_25/1", term "基準" en "standard", entity]
structure «第五十二条の二十五の基準» where
  deriving Repr, DecidableEq

/-- 第一項: 内閣総理大臣が基準を定めることに関する事実（基準ごと）。 -/
@[provision "52_25/1", situation]
structure «第五十二条の二十五の基準の制定» where
  /-- その基準が、銀行持株会社及びその子会社等の経営の健全性を判断するための基準（自己資本の充実の状況が
  適当であるかどうかの基準その他の基準）であるか。 -/
  «第五十二条の二十五の基準が経営の健全性を判断するための基準である» : Ref «第五十二条の二十五の基準» → Bool
  /-- その基準を定めることが銀行の業務の健全な運営に資するためであるか（判断を要する事項）。 -/
  «第五十二条の二十五の基準が銀行の業務の健全な運営に資するためのものである» :
    Ref «第五十二条の二十五の基準» → Bool
  /-- その基準が銀行の経営の健全性の判断のために参考となるべきものであるか（判断を要する事項）。 -/
  «第五十二条の二十五の基準が銀行の経営の健全性の判断のために参考となるべきものである» :
    Ref «第五十二条の二十五の基準» → Bool
attribute [provision "52_25/1", term "銀行持株会社及びその子会社等の経営の健全性を判断するための基準" en "is a standard for judging the soundness of management of the bank holding company and its subsidiary companies, etc., such as whether its capital adequacy is appropriate"] «銀行法».«第五十二条の二十五の基準の制定».«第五十二条の二十五の基準が経営の健全性を判断するための基準である»
attribute [provision "52_25/1", term "銀行の業務の健全な運営に資するため" en "is in order to contribute to the sound management of banking business"] «銀行法».«第五十二条の二十五の基準の制定».«第五十二条の二十五の基準が銀行の業務の健全な運営に資するためのものである»
attribute [provision "52_25/1", term "銀行の経営の健全性の判断のために参考となるべきもの" en "is useful as a reference for judging the soundness of bank management"] «銀行法».«第五十二条の二十五の基準の制定».«第五十二条の二十五の基準が銀行の経営の健全性の判断のために参考となるべきものである»

/-- 第一項: 銀行の業務の健全な運営に資するため（判断を要する事項）。 -/
@[provision "52_25/1", term "銀行の業務の健全な運営に資するため"
    en "in order to contribute to the sound management of banking business"
    status "open"]
def «第五十二条の二十五_銀行の業務の健全な運営に資する» (w : «第五十二条の二十五の基準の制定»)
    («基準» : Ref «第五十二条の二十五の基準») : Prop :=
  w.«第五十二条の二十五の基準が銀行の業務の健全な運営に資するためのものである» «基準» = true

instance (w : «第五十二条の二十五の基準の制定») (k : Ref «第五十二条の二十五の基準») :
    Decidable («第五十二条の二十五_銀行の業務の健全な運営に資する» w k) := by
  unfold «第五十二条の二十五_銀行の業務の健全な運営に資する»; infer_instance

/-- 第一項: 銀行の経営の健全性の判断のために参考となるべきもの（判断を要する事項）。 -/
@[provision "52_25/1", term "銀行の経営の健全性の判断のために参考となるべきもの"
    en "useful as a reference for judging the soundness of bank management" status "open"]
def «第五十二条の二十五_銀行の経営の健全性の判断のために参考となるべきもの»
    (w : «第五十二条の二十五の基準の制定») («基準» : Ref «第五十二条の二十五の基準») : Prop :=
  w.«第五十二条の二十五の基準が銀行の経営の健全性の判断のために参考となるべきものである» «基準» = true

instance (w : «第五十二条の二十五の基準の制定») (k : Ref «第五十二条の二十五の基準») :
    Decidable («第五十二条の二十五_銀行の経営の健全性の判断のために参考となるべきもの» w k) := by
  unfold «第五十二条の二十五_銀行の経営の健全性の判断のために参考となるべきもの»; infer_instance

/-- 第一項: 内閣総理大臣は、銀行の業務の健全な運営に資するため、銀行持株会社が銀行持株会社及びその
子会社等の保有する資産等に照らし当該銀行持株会社及びその子会社等の自己資本の充実の状況が適当であるか
どうかその他銀行持株会社及びその子会社等の経営の健全性を判断するための基準であつて、銀行の経営の
健全性の判断のために参考となるべきものを定めることができる。 -/
@[provision "52_25/1", term "内閣総理大臣は、銀行の業務の健全な運営に資するため、銀行持株会社が銀行持株会社及びその子会社その他の当該銀行持株会社と内閣府令で定める特殊の関係のある会社（以下この節において「子会社等」という。）の保有する資産等に照らし当該銀行持株会社及びその子会社等の自己資本の充実の状況が適当であるかどうかその他銀行持株会社及びその子会社等の経営の健全性を判断するための基準であつて、銀行の経営の健全性の判断のために参考となるべきものを定めることができる"
    en "the Prime Minister may, in order to contribute to the sound management of banking business, set standards for judging the soundness of management of a bank holding company and its subsidiary companies, etc., such as whether its capital adequacy is appropriate in light of their assets, that are useful as a reference for judging the soundness of bank management"]
def «第五十二条の二十五_内閣総理大臣が基準を定めることができる» (w : «第五十二条の二十五の基準の制定»)
    («基準» : Ref «第五十二条の二十五の基準») : Prop :=
  «第五十二条の二十五_銀行の業務の健全な運営に資する» w «基準» ∧
  w.«第五十二条の二十五の基準が経営の健全性を判断するための基準である» «基準» = true ∧
  «第五十二条の二十五_銀行の経営の健全性の判断のために参考となるべきもの» w «基準»

instance (w : «第五十二条の二十五の基準の制定») (k : Ref «第五十二条の二十五の基準») :
    Decidable («第五十二条の二十五_内閣総理大臣が基準を定めることができる» w k) := by
  unfold «第五十二条の二十五_内閣総理大臣が基準を定めることができる»; infer_instance

end «銀行法»
