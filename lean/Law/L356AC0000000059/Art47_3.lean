import Horei
import Law.L129AC0000000089.Persons
import Law.L132AC0000000048.Offices
import Law.L323AC0000000120.Organs
import Law.L356AC0000000059.Art2
import Law.L356AC0000000059.Art47

/-! # 銀行法 第四十七条の三（従たる外国銀行支店の設置等）

外国銀行支店が従たる外国銀行支店の設置、種類の変更又は廃止をしようとするときの、内閣総理大臣の認可を
受ける義務（内閣府令で定める場合を除く。）を符号化する。

関係による符号化（`Horei.Relation`）:
* 外国銀行支店が従たる外国銀行支店についてしようとする一の設置、種類の変更又は廃止は実体
  `«第四十七条の三_設置等の行為»` とし、その種類、対象の営業所（`«商法».«営業所»`）、しようとする日、
  内閣府令で定める場合に当たるか、認可を受けた日、内閣府令で定めるところにより受けたかをその事実とする（状況
  `«第四十七条の三の事実»`。第四十七条の `«第四十七条の外国銀行の事実»` を拡張する。）。その行為がどの外国銀行の
  外国銀行支店のものかも行為の事実とする。旧符号化の営業所の番号は営業所の実体になつた。
* 規則は外国銀行（人）と行為を受け取る。外国銀行支店であるか、従たる外国銀行支店がどれかは第四十七条第二項の
  `«第四十七条第二項_外国銀行支店»`・`«第四十七条_従たる外国銀行支店»` による。外国銀行支店は同項により一の銀行と
  みなされる者（`«第四十七条第二項_一の銀行とみなされる外国銀行支店»`）であり、義務はその者が負う。
* 認可の権限は本条の定める権限 `«第四十七条の三の認可の権限»` で、義務は第五十九条によりこれを行う行政機関に
  対して負う（外国銀行支店について判断する。）。
* 種類の変更又は廃止は既存の従たる外国銀行支店についてするものであり、対象の営業所が従たる外国銀行支店で
  あることを要する。設置は新たに従たる外国銀行支店となる営業所についてするので、この要件を問わない。
* 「内閣府令で定める場合」（除外）と「内閣府令で定めるところにより」（手続）は委任事項（`status
  "delegated"`。施行規則）の、行為についての一の入力とする。
* 「しようとするとき」の認可であり、時期の定めがないので当該行為をしようとする日に対する
  `Deadline.inAdvanceOf` とする。認可の内容（従たる外国銀行支店の設置等をすること）は外国銀行支店の
  地位を問わない定義 `«第四十七条の三_認可を要する行為»` とし、義務はその上に外国銀行支店であることを
  課す。
-/


open Horei

namespace «銀行法»

instrument "356AC0000000059" "356AC0000000059_20260812_508AC0000000064" "法律" "銀行法"

/-! ## 事実 -/

/-- 第四十七条の三: 従たる外国銀行支店についてしようとする行為の種類。 -/
@[provision "47_3/1", term "設置、種類の変更又は廃止" en "establishment, change of type or closure"]
inductive «第四十七条の三_行為の種類» where
  /-- 従たる外国銀行支店の設置。 -/
  | «設置»
  /-- 従たる外国銀行支店の種類の変更。 -/
  | «種類の変更»
  /-- 従たる外国銀行支店の廃止。 -/
  | «廃止»
  deriving Repr, DecidableEq

attribute [provision "47_3/1", term "設置" en "establishment"] «銀行法».«第四十七条の三_行為の種類».«設置»
attribute [provision "47_3/1", term "種類の変更" en "change of type"] «銀行法».«第四十七条の三_行為の種類».«種類の変更»
attribute [provision "47_3/1", term "廃止" en "closure"] «銀行法».«第四十七条の三_行為の種類».«廃止»

/-- 第四十七条の三: 外国銀行支店が従たる外国銀行支店についてしようとする一の設置、種類の変更又は廃止。 -/
@[provision "47_3/1", term "従たる外国銀行支店の設置、種類の変更又は廃止" en "establishment, change of type or closure of a secondary foreign bank branch", entity]
structure «第四十七条の三_設置等の行為» where

/-- 第四十七条の三: 外国銀行支店が従たる外国銀行支店についてしようとする行為と、その認可に関する事実（行為ごと）。
外国銀行とその営業所の事実は第四十七条による。 -/
@[provision "47_3/1", situation]
structure «第四十七条の三の事実» extends «第四十七条の外国銀行の事実» where
  /-- その行為をしようとする外国銀行支店に係る外国銀行。 -/
  «第四十七条の三_行為をしようとする外国銀行» : Ref «第四十七条の三_設置等の行為» → Ref «民法».«人»
  /-- しようとする行為（設置、種類の変更又は廃止）。 -/
  «第四十七条の三_しようとする行為の種類» :
    Ref «第四十七条の三_設置等の行為» → «第四十七条の三_行為の種類»
  /-- 当該行為の対象となる営業所（設置にあつては新たに設置する営業所）。 -/
  «第四十七条の三_対象の営業所» : Ref «第四十七条の三_設置等の行為» → Ref «商法».«営業所»
  /-- 当該行為をしようとする日。 -/
  «第四十七条の三_行為をしようとする日» : Ref «第四十七条の三_設置等の行為» → Date
  /-- 当該行為が認可を要しない内閣府令で定める場合に該当するか（委任事項）。 -/
  «第四十七条の三_内閣府令で定める場合に該当する» : Ref «第四十七条の三_設置等の行為» → Bool
  /-- 内閣総理大臣の認可を受けた日。受けていなければ none。 -/
  «第四十七条の三_従たる外国銀行支店の設置等の認可を受けた日» :
    Ref «第四十七条の三_設置等の行為» → Option Date
  /-- 内閣府令で定めるところにより認可を受けたか（委任事項）。 -/
  «第四十七条の三_内閣府令で定めるところにより認可を受けた» :
    Ref «第四十七条の三_設置等の行為» → Bool
attribute [provision "47_3/1", term "外国銀行支店は、従たる外国銀行支店の設置、種類の変更又は廃止をしようとするとき" en "when the foreign bank branch intends to establish, change the type of or close a secondary foreign bank branch (the foreign bank whose branch intends the act)"] «銀行法».«第四十七条の三の事実».«第四十七条の三_行為をしようとする外国銀行»
attribute [provision "47_3/1", term "内閣府令で定める場合" en "cases specified by Cabinet Office Order"] «銀行法».«第四十七条の三の事実».«第四十七条の三_内閣府令で定める場合に該当する»
attribute [provision "47_3/1", term "内閣府令で定めるところにより" en "in the manner specified by Cabinet Office Order"] «銀行法».«第四十七条の三の事実».«第四十七条の三_内閣府令で定めるところにより認可を受けた»
attribute [provision "47_3/1", term "設置、種類の変更又は廃止" en "establishment, change of type or closure"] «銀行法».«第四十七条の三の事実».«第四十七条の三_しようとする行為の種類»
attribute [provision "47_3/1", term "従たる外国銀行支店" en "secondary foreign bank branch concerned"] «銀行法».«第四十七条の三の事実».«第四十七条の三_対象の営業所»
attribute [provision "47_3/1", term "従たる外国銀行支店の設置、種類の変更又は廃止をしようとするとき" en "when it intends to establish, change the type of or close a secondary foreign bank branch (date of the intended act)"] «銀行法».«第四十七条の三の事実».«第四十七条の三_行為をしようとする日»
attribute [provision "47_3/1", term "内閣総理大臣の認可を受け" en "obtaining the authorization of the Prime Minister (date obtained)"] «銀行法».«第四十七条の三の事実».«第四十七条の三_従たる外国銀行支店の設置等の認可を受けた日»

/-! ## 第一項 -/

/-- 第一項: 従たる外国銀行支店の設置、種類の変更又は廃止を認可する内閣総理大臣の権限。 -/
@[provision "47_3/1", term "内閣総理大臣の認可"
    en "authority to authorize establishment etc. of secondary branches of a foreign bank"]
def «第四十七条の三の認可の権限» : Ref «権限» := named% "銀行法第四十七条の三の認可"

/-- 第一項: 外国銀行支店である（外国銀行が第四十七条第一項の規定により免許を受け、その外国銀行支店がある。）。 -/
@[provision "47_3/1", term "外国銀行支店" context "外国銀行支店は、" en "foreign bank branch"]
def «第四十七条の三_外国銀行支店である» (w : «第四十七条の三の事実») («外国銀行» : Ref «民法».«人») : Prop :=
  «第四十七条第二項_外国銀行支店» w.«to第四十七条の外国銀行の事実» «外国銀行» ≠ []

instance (w : «第四十七条の三の事実») (f : Ref «民法».«人») :
    Decidable («第四十七条の三_外国銀行支店である» w f) := by
  unfold «第四十七条の三_外国銀行支店である»; infer_instance

/-- 第一項: 認可を要しない内閣府令で定める場合（委任事項であり入力とする。）。 -/
@[provision "47_3/1", term "内閣府令で定める場合" en "cases specified by Cabinet Office Order exempt from authorization of establishment etc. of secondary branches of a foreign bank" status "delegated"]
def «第四十七条の三_内閣府令で定める場合» (w : «第四十七条の三の事実»)
    («設置等» : Ref «第四十七条の三_設置等の行為») : Prop :=
  w.«第四十七条の三_内閣府令で定める場合に該当する» «設置等» = true

instance (w : «第四十七条の三の事実») (a : Ref «第四十七条の三_設置等の行為») :
    Decidable («第四十七条の三_内閣府令で定める場合» w a) := by
  unfold «第四十七条の三_内閣府令で定める場合»; infer_instance

/-- 第一項: 内閣府令で定めるところにより認可を受けた（委任事項）。 -/
@[provision "47_3/1", term "内閣府令で定めるところにより" en "in the manner specified by Cabinet Office Order" status "delegated"]
def «第四十七条の三_内閣府令で定めるところによる» (w : «第四十七条の三の事実»)
    («設置等» : Ref «第四十七条の三_設置等の行為») : Prop :=
  w.«第四十七条の三_内閣府令で定めるところにより認可を受けた» «設置等» = true

instance (w : «第四十七条の三の事実») (a : Ref «第四十七条の三_設置等の行為») :
    Decidable («第四十七条の三_内閣府令で定めるところによる» w a) := by
  unfold «第四十七条の三_内閣府令で定めるところによる»; infer_instance

/-- 第一項: しようとする行為が当該外国銀行の従たる外国銀行支店の設置、種類の変更又は廃止である（種類の変更又は
廃止は対象の営業所がその従たる外国銀行支店であるものに限る。）。 -/
@[provision "47_3/1", term "従たる外国銀行支店の設置、種類の変更又は廃止をしようとする" en "intending to establish, change the type of or close a secondary foreign bank branch"]
def «第四十七条の三_従たる外国銀行支店の設置等» (w : «第四十七条の三の事実») («外国銀行» : Ref «民法».«人»)
    («設置等» : Ref «第四十七条の三_設置等の行為») : Prop :=
  w.«第四十七条の三_しようとする行為の種類» «設置等» = .«設置» ∨
  w.«第四十七条の三_対象の営業所» «設置等» ∈
    «第四十七条_従たる外国銀行支店» w.«to第四十七条の外国銀行の事実» «外国銀行»

instance (w : «第四十七条の三の事実») (f : Ref «民法».«人»)
    (a : Ref «第四十七条の三_設置等の行為») :
    Decidable («第四十七条の三_従たる外国銀行支店の設置等» w f a) := by
  unfold «第四十七条の三_従たる外国銀行支店の設置等»; infer_instance

/-- 第一項: 認可を要する行為。従たる外国銀行支店の設置、種類の変更又は廃止をしようとするとき（内閣府令で
定める場合を除く。）。外国銀行支店であるかは問わない（義務の側で問う。）。 -/
@[provision "47_3/1", term "外国銀行支店は、従たる外国銀行支店の設置、種類の変更又は廃止をしようとするときは、内閣府令で定める場合を除き" en "when a foreign bank branch intends to establish, change the type of or close a secondary foreign bank branch, except in cases specified by Cabinet Office Order"]
def «第四十七条の三_認可を要する行為» (w : «第四十七条の三の事実») («外国銀行» : Ref «民法».«人»)
    («設置等» : Ref «第四十七条の三_設置等の行為») : Prop :=
  unless' («第四十七条の三_従たる外国銀行支店の設置等» w «外国銀行» «設置等»)
    («第四十七条の三_内閣府令で定める場合» w «設置等»)

instance (w : «第四十七条の三の事実») (f : Ref «民法».«人»)
    (a : Ref «第四十七条の三_設置等の行為») :
    Decidable («第四十七条の三_認可を要する行為» w f a) := by
  unfold «第四十七条の三_認可を要する行為»; infer_instance

/-- 第一項: 外国銀行支店は、従たる外国銀行支店の設置、種類の変更又は廃止をしようとするときは、内閣府令で
定める場合を除き、内閣府令で定めるところにより、内閣総理大臣の認可を受けなければならない。「しようとする
とき」の認可であり、当該行為をする日までに（あらかじめ）受ける。義務は一の銀行とみなされる外国銀行支店が、
認可の権限を第五十九条により行う行政機関に対して負う。 -/
@[provision "47_3/1", term "外国銀行支店は、従たる外国銀行支店の設置、種類の変更又は廃止をしようとするときは、内閣府令で定める場合を除き、内閣府令で定めるところにより、内閣総理大臣の認可を受けなければならない" en "a foreign bank branch intending to establish, change the type of or close a secondary foreign bank branch shall, except in cases specified by Cabinet Office Order, obtain the authorization of the Prime Minister in the manner specified by Cabinet Office Order"]
def «第四十七条の三_認可を受ける義務» (w : «第四十七条の三の事実») («外国銀行» : Ref «民法».«人»)
    («設置等» : Ref «第四十七条の三_設置等の行為») :
    Option (Duty «民法».«人» «国家行政組織法».«行政機関») :=
  if w.«第四十七条の三_行為をしようとする外国銀行» «設置等» = «外国銀行» ∧
      «第四十七条の三_外国銀行支店である» w «外国銀行» ∧
      «第四十七条の三_認可を要する行為» w «外国銀行» «設置等» then
    some { obligor := .person
             («第四十七条第二項_一の銀行とみなされる外国銀行支店» w.«to第四十七条の外国銀行の事実» «外国銀行»)
           owedTo := .organ («権限を行う行政機関» w.«to権限の委任の事実» «第四十七条の三の認可の権限»
             («第四十七条第二項_一の銀行とみなされる外国銀行支店» w.«to第四十七条の外国銀行の事実» «外国銀行»))
           deadline := .inAdvanceOf (w.«第四十七条の三_行為をしようとする日» «設置等») }
  else none

/-- 第一項の義務を満たす: 当該行為をする日までに、内閣府令で定めるところにより認可を受けた。 -/
@[provision "47_3/1"]
def «第四十七条の三_認可を受ける義務を満たす» (w : «第四十七条の三の事実») («外国銀行» : Ref «民法».«人»)
    («設置等» : Ref «第四十七条の三_設置等の行為») : Prop :=
  ∀ d ∈ («第四十七条の三_認可を受ける義務» w «外国銀行» «設置等»).toList,
    ∃ f ∈ (w.«第四十七条の三_従たる外国銀行支店の設置等の認可を受けた日» «設置等»).toList,
      d.deadline.metBy f false = true ∧ «第四十七条の三_内閣府令で定めるところによる» w «設置等»

instance (w : «第四十七条の三の事実») (f : Ref «民法».«人»)
    (a : Ref «第四十七条の三_設置等の行為») :
    Decidable («第四十七条の三_認可を受ける義務を満たす» w f a) := by
  unfold «第四十七条の三_認可を受ける義務を満たす»; infer_instance

end «銀行法»
