import Horei
import Law.L356AC0000000059.Art2
import Law.L356AC0000000059.Art59

/-! # 銀行法 第六条（商号）

* 第一項: 銀行は、その商号中に銀行という文字を使用しなければならない。期限の定めのない継続的な義務
  （`Deadline.continuing`、特定の者に対して負うものではない。）とし、商号中に銀行という文字を使用しているかで
  満たされたかを判定する。
* 第二項: 銀行でない者は、その名称又は商号中に銀行であることを示す文字を使用してはならない。禁止で
  あり、違反するかを判定する。
* 第三項: 銀行が商号を変更しようとするときは、内閣総理大臣の認可を受けなければならない。変更しようと
  する日に先立つ（`.inAdvanceOf`）義務とし、認可を受けた日で満たされたかを判定する。

関係による符号化（`Horei.Relation`）:
* 名称又は商号を使用する者は人（`Ref «民法».«人»`）であり、銀行であるかは第二条の `«銀行»` でその人について
  判断する。商号中の文字の使用はその人についての事実であり、第一項・第二項の文字の使用は、銀行であるか否かの
  場合に限つて問う。
* 商号を変更しようとする一の行為は実体（`«第六条第三項の商号の変更»`）であり、変更しようとする日と認可を
  受けた日はその行為についての事実、ある銀行が変更しようとする行為（すべて）はその銀行についての事実である。
  状況（`«第六条の事実»`）は第二条の `«銀行の事実»` と第五十九条の `«権限の委任の事実»` を拡張する。
* 第三項の認可の義務は、銀行が、その認可の権限（`«第六条第三項の認可の権限»`）を行う行政機関（第五十九条の
  `«権限を行う行政機関»`）に対して負う。

本条の違反に対する罰則は第六十五条以下にあり、本条では符号化しない。 -/

open Horei

namespace «銀行法»

instrument "356AC0000000059" "356AC0000000059_20260812_508AC0000000064" "法律" "銀行法"

/-! ## 事実 -/

/-- 第三項: 銀行がその商号を変更しようとする一の行為。 -/
@[provision "6/3", term "商号を変更" en "change of trade name", entity]
structure «第六条第三項の商号の変更» where
  deriving Repr, DecidableEq

/-- 第六条の判断に必要な、名称又は商号を使用する者とその商号の変更に関する事実。 -/
@[provision "6", situation]
structure «第六条の事実» extends «銀行の事実», «権限の委任の事実» where
  /-- 第一項: その者がその商号中に銀行という文字を使用しているか（銀行である場合に限つて問う。）。 -/
  «商号中に銀行という文字を使用している» : Ref «民法».«人» → Bool
  /-- 第二項: その者がその名称又は商号中に銀行であることを示す文字を使用しているか（銀行でない場合に限つて
  問う。）。 -/
  «名称又は商号中に銀行であることを示す文字を使用している» : Ref «民法».«人» → Bool
  /-- 第三項: その者がその商号を変更しようとする行為（すべてを挙げる。）。 -/
  «第六条_商号の変更» : Ref «民法».«人» → List (Ref «第六条第三項の商号の変更»)
  /-- 第三項: 商号を変更しようとする日（変更の効力を生ずる日）。 -/
  «商号を変更しようとする日» : Ref «第六条第三項の商号の変更» → Date
  /-- 第三項: 当該商号の変更について内閣総理大臣の認可を受けた日（受けていなければない。）。 -/
  «商号の変更の認可を受けた日» : Ref «第六条第三項の商号の変更» → Option Date
attribute [provision "6/1", term "その商号中に銀行という文字を使用し" en "uses the word \"bank\" in its trade name"] «銀行法».«第六条の事実».«商号中に銀行という文字を使用している»
attribute [provision "6/2", term "その名称又は商号中に銀行であることを示す文字を使用し" en "uses characters indicating a bank in its name or trade name"] «銀行法».«第六条の事実».«名称又は商号中に銀行であることを示す文字を使用している»
attribute [provision "6/3", term "商号を変更しようとする" en "intends to change its trade name"] «銀行法».«第六条の事実».«第六条_商号の変更»
attribute [provision "6/3", term "商号を変更しようとするとき" en "when (the date on which) the trade name is to be changed"] «銀行法».«第六条の事実».«商号を変更しようとする日»
attribute [provision "6/3", term "内閣総理大臣の認可を受け" en "date on which authorization of the change was obtained"] «銀行法».«第六条の事実».«商号の変更の認可を受けた日»

/-! ## 第一項 -/

/-- 第一項: 銀行は、その商号中に銀行という文字を使用しなければならない。期限の定めのない継続的な義務であり、
特定の者に対して負うものではない。銀行でなければ none。 -/
@[provision "6/1", term "銀行は、その商号中に銀行という文字を使用しなければならない" en "a bank must use the word \"bank\" in its trade name"]
def «第六条第一項の銀行という文字を使用する義務» (w : «第六条の事実») («銀行» : Ref «民法».«人») :
    Option (Duty «民法».«人» «国家行政組織法».«行政機関») :=
  if «銀行法».«銀行» w.«to銀行の事実» «銀行» then
    some { obligor := .person «銀行», owedTo := .none, deadline := .continuing }
  else none

/-- 第一項: 義務が生じていれば、その商号中に銀行という文字を使用している。 -/
@[provision "6/1"]
def «第六条第一項の義務を満たす» (w : «第六条の事実») («銀行» : Ref «民法».«人») : Prop :=
  ∀ _d ∈ («第六条第一項の銀行という文字を使用する義務» w «銀行»).toList,
    w.«商号中に銀行という文字を使用している» «銀行» = true

instance (w : «第六条の事実») (p : Ref «民法».«人») : Decidable («第六条第一項の義務を満たす» w p) := by
  unfold «第六条第一項の義務を満たす»; infer_instance

/-! ## 第二項 -/

/-- 第二項: 銀行でない者は、その名称又は商号中に銀行であることを示す文字を使用してはならない。
銀行でない者がこれを使用している（禁止に違反する）。 -/
@[provision "6/2", term "銀行でない者は、その名称又は商号中に銀行であることを示す文字を使用してはならない" en "a person that is not a bank must not use characters indicating a bank in its name or trade name"]
def «第六条第二項に違反する» (w : «第六条の事実») («銀行でない者» : Ref «民法».«人») : Prop :=
  ¬ «銀行法».«銀行» w.«to銀行の事実» «銀行でない者» ∧
  w.«名称又は商号中に銀行であることを示す文字を使用している» «銀行でない者» = true

instance (w : «第六条の事実») (p : Ref «民法».«人») : Decidable («第六条第二項に違反する» w p) := by
  unfold «第六条第二項に違反する»; infer_instance

/-! ## 第三項 -/

/-- 第三項: 銀行が商号を変更しようとするときに認可をする内閣総理大臣の権限。 -/
@[provision "6/3", term "内閣総理大臣の認可"
    en "authorization by the Prime Minister (authority to authorize a change of trade name)"]
def «第六条第三項の認可の権限» : Ref «権限» := named% "銀行法第六条第三項の認可"

/-- 第三項: 銀行は、その商号を変更しようとするときは、内閣総理大臣の認可を受けなければならない。
変更しようとする日までに（あらかじめ）、その認可の権限を行う行政機関の認可を受ける義務。銀行でなければ、
又はその銀行が変更しようとする行為でなければ none。 -/
@[provision "6/3", term "銀行は、その商号を変更しようとするときは、内閣総理大臣の認可を受けなければならない" en "a bank intending to change its trade name must obtain authorization from the Prime Minister"]
def «第六条第三項の認可を受ける義務» (w : «第六条の事実») («銀行» : Ref «民法».«人»)
    («変更» : Ref «第六条第三項の商号の変更») : Option (Duty «民法».«人» «国家行政組織法».«行政機関») :=
  if «銀行法».«銀行» w.«to銀行の事実» «銀行» ∧ «変更» ∈ w.«第六条_商号の変更» «銀行» then
    some { obligor := .person «銀行»
           owedTo := .organ («権限を行う行政機関» w.«to権限の委任の事実» «第六条第三項の認可の権限» «銀行»)
           deadline := .inAdvanceOf (w.«商号を変更しようとする日» «変更») }
  else none

/-- 第三項: 認可を受ける義務が生じていれば、変更しようとする日までに認可を受けた。 -/
@[provision "6/3"]
def «第六条第三項の認可を受ける義務を満たす» (w : «第六条の事実») («銀行» : Ref «民法».«人»)
    («変更» : Ref «第六条第三項の商号の変更») : Prop :=
  ∀ d ∈ («第六条第三項の認可を受ける義務» w «銀行» «変更»).toList,
    ∃ a ∈ (w.«商号の変更の認可を受けた日» «変更»).toList, d.deadline.metBy a false = true

instance (w : «第六条の事実») (p : Ref «民法».«人») (r : Ref «第六条第三項の商号の変更») :
    Decidable («第六条第三項の認可を受ける義務を満たす» w p r) := by
  unfold «第六条第三項の認可を受ける義務を満たす»; infer_instance

/-- 第三項: 銀行が商号を変更しようとする行為のいずれについても（変更しようとするときは）認可を受ける義務を満たす。 -/
@[provision "6/3", term "その商号を変更しようとするときは、内閣総理大臣の認可を受け" en "obtains authorization whenever it intends to change its trade name"]
def «第六条第三項の義務をすべて満たす» (w : «第六条の事実») («銀行» : Ref «民法».«人») : Prop :=
  ∀ r ∈ w.«第六条_商号の変更» «銀行», «第六条第三項の認可を受ける義務を満たす» w «銀行» r

instance (w : «第六条の事実») (p : Ref «民法».«人») : Decidable («第六条第三項の義務をすべて満たす» w p) := by
  unfold «第六条第三項の義務をすべて満たす»; infer_instance

end «銀行法»
