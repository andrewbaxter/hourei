import Horei
import Law.L129AC0000000089.Persons
import Law.L323AC0000000120.Organs
import Law.L356AC0000000059.Art2
import Law.L356AC0000000059.Art12_2
import Law.L356AC0000000059.Art52_21
import Law.L356AC0000000059.Art59

/-! # 銀行法 第五十二条の二十一の二（銀行持株会社グループに属する会社に共通する業務の代行）

第一項（経営管理を行う銀行持株会社が、グループに属する二以上の会社（銀行を含む。）に共通する
内閣府令で定める業務を当該会社に代わつて行うことができること。前条第二項の業務範囲の特例）と、
第二項（その業務を行おうとするときの内閣総理大臣の認可。内閣府令で定める軽易な業務を除く。）を、
関係による符号化（`Horei.Relation`）で符号化する。

読み方:

* 銀行持株会社は `Ref «民法».«人»` であり、銀行持株会社・会社・銀行・子会社は第二条の定義、経営管理は前条第四項の
  `«経営管理を行つている»` で、その人について判断する。
* 代わつて行う共通業務は、銀行持株会社が営む（営もうとする）一の業務であり、第二条第二十五項の実体 `«業務»` と
  する（前条の `«銀行持株会社が営む業務»` が挙げる業務と同じ実体である。）。代わつて行う相手方の会社
  （`«代わつて業務を行う相手方の会社»`、人を指す。）、内閣府令で定める業務に当たるか、行おうとする日、認可を受けた
  日はその業務の事実である（旧符号化は前条の事実の記録と会社の番号の一覧を一の記録に持たせていた。）。
* 「銀行持株会社グループ」は第十二条の二第三項第一号の定義（「…第五十二条の二十一の二第一項において同じ。」）
  による（`«第十二条の二第三項の銀行持株会社グループに属する»`。旧符号化は前条の PLACEHOLDER を用いていた。）。
* 「前条第二項の規定にかかわらず」は、銀行持株会社の営む一の業務が、前条第二項により営むことができる業務で
  あるか、本項により代わつて行うことができる業務であれば営むことができるものとし、営む業務のすべてがそう
  であるかを判断する（旧符号化は前条第二項の全体の適合と本項とのいずれかとしていた。）。
* 第一項の「内閣府令で定める」共通業務と第二項ただし書の「内閣府令で定める軽易な業務」は
  施行規則に委任されているので、それぞれ一つの入力を読む `status "delegated"` の定義とする。
* 第二項の認可を受ける義務には期限の定めがなく「あらかじめ」とあるので、業務を行おうとする日に対する
  `Deadline.inAdvanceOf` とする。認可は内閣総理大臣の権限（`named% "銀行法第五十二条の二十一の二第二項の認可"`）
  であり、義務は第五十九条によりその権限を行う行政機関に対して負う。
-/

open Horei

namespace «銀行法»

instrument "356AC0000000059" "356AC0000000059_20260812_508AC0000000064" "法律" "銀行法"

/-! ## 事実 -/

/-- 第一項・第二項の判断に必要な、銀行持株会社がグループに属する会社に代わつて行う共通業務に関する事実。 -/
@[provision "52_21_2", situation]
structure «第五十二条の二十一の二の事実» extends «第五十二条の二十一の事実», «権限の委任の事実» where
  /-- 第一項: その業務を代わつて行う相手方である会社（銀行持株会社グループに属する二以上の会社。代わつて行う
  業務でなければ空）。 -/
  «代わつて業務を行う相手方の会社» : Ref «業務» → List (Ref «民法».«人»)
  /-- 第一項: その業務が、当該二以上の会社に共通する業務であつて、当該業務を当該銀行持株会社において行うことが
  当該銀行持株会社グループの業務の一体的かつ効率的な運営に資するものとして内閣府令で定めるものに該当するか
  （内閣府令に委任）。 -/
  «一体的かつ効率的な運営に資する共通業務として内閣府令で定めるものに該当する» : Ref «業務» → Bool
  /-- 第二項ただし書: その業務が内閣府令で定める軽易な業務に該当するか（内閣府令に委任）。 -/
  «共通業務のうち内閣府令で定める軽易な業務に該当する» : Ref «業務» → Bool
  /-- 第二項: その業務を行おうとする日（業務の開始の日）。 -/
  «共通業務を行おうとする日» : Ref «業務» → Date
  /-- 第二項: その業務について内閣総理大臣の認可を受けた日（受けていなければ none）。 -/
  «共通業務の代行の認可を受けた日» : Ref «業務» → Option Date
attribute [provision "52_21_2/1", term "当該二以上の会社" en "the two or more companies on whose behalf the business is performed"] «銀行法».«第五十二条の二十一の二の事実».«代わつて業務を行う相手方の会社»
attribute [provision "52_21_2/1", term "当該業務を当該銀行持株会社において行うことが当該銀行持株会社グループの業務の一体的かつ効率的な運営に資するものとして内閣府令で定めるもの" en "business specified by Cabinet Office Ordinance as conducive to the integrated and efficient operation of the business of the group when performed by the bank holding company"] «銀行法».«第五十二条の二十一の二の事実».«一体的かつ効率的な運営に資する共通業務として内閣府令で定めるものに該当する»
attribute [provision "52_21_2/2", term "内閣府令で定める軽易な業務" en "minor business specified by Cabinet Office Ordinance"] «銀行法».«第五十二条の二十一の二の事実».«共通業務のうち内閣府令で定める軽易な業務に該当する»
attribute [provision "52_21_2/2", term "前項に規定する内閣府令で定める業務を行おうとするとき" en "when it intends to perform the business specified by Cabinet Office Ordinance under the preceding paragraph"] «銀行法».«第五十二条の二十一の二の事実».«共通業務を行おうとする日»
attribute [provision "52_21_2/2", term "内閣総理大臣の認可を受け" en "obtains the authorization of the Prime Minister"] «銀行法».«第五十二条の二十一の二の事実».«共通業務の代行の認可を受けた日»

/-! ## 委任事項 -/

/-- 第一項: 二以上の会社に共通する業務であつて、当該業務を当該銀行持株会社において行うことが当該
銀行持株会社グループの業務の一体的かつ効率的な運営に資するものとして内閣府令で定めるもの
（内閣府令が定める。）。 -/
@[provision "52_21_2/1", term "当該業務を当該銀行持株会社において行うことが当該銀行持株会社グループの業務の一体的かつ効率的な運営に資するものとして内閣府令で定めるもの"
    en "business specified by Cabinet Office Ordinance as conducive to the integrated and efficient operation of the business of the group when performed by the bank holding company" status "delegated"]
def «第五十二条の二十一の二_内閣府令で定める共通業務» (w : «第五十二条の二十一の二の事実») (u : Ref «業務») : Prop :=
  w.«一体的かつ効率的な運営に資する共通業務として内閣府令で定めるものに該当する» u = true

instance (w : «第五十二条の二十一の二の事実») (u : Ref «業務») :
    Decidable («第五十二条の二十一の二_内閣府令で定める共通業務» w u) := by
  unfold «第五十二条の二十一の二_内閣府令で定める共通業務»; infer_instance

/-- 第二項ただし書: 内閣府令で定める軽易な業務（内閣府令が定める。）。 -/
@[provision "52_21_2/2", term "内閣府令で定める軽易な業務"
    en "minor services specified by Cabinet Office Ordinance" status "delegated"]
def «第五十二条の二十一の二_内閣府令で定める軽易な業務» (w : «第五十二条の二十一の二の事実») (u : Ref «業務») :
    Prop :=
  w.«共通業務のうち内閣府令で定める軽易な業務に該当する» u = true

instance (w : «第五十二条の二十一の二の事実») (u : Ref «業務») :
    Decidable («第五十二条の二十一の二_内閣府令で定める軽易な業務» w u) := by
  unfold «第五十二条の二十一の二_内閣府令で定める軽易な業務»; infer_instance

/-! ## 第一項 共通業務の代行 -/

/-- 第一項括弧書: 銀行持株会社（当該銀行持株会社の属する銀行持株会社グループの経営管理を行うものに
限る。第二項において同じ。）。 -/
@[provision "52_21_2/1", term "銀行持株会社（当該銀行持株会社の属する銀行持株会社グループの経営管理を行うものに限る。次項において同じ。）"
    en "a bank holding company (limited to one carrying out business management of the bank holding company group to which it belongs)"]
def «第五十二条の二十一の二_経営管理を行う銀行持株会社» (w : «第五十二条の二十一の二の事実»)
    («銀行持株会社» : Ref «民法».«人») : Prop :=
  «銀行法».«銀行持株会社» w.«to持株会社の事実» «銀行持株会社» ∧
  «経営管理を行つている» w.«to第五十二条の二十一の事実» «銀行持株会社»

instance (w : «第五十二条の二十一の二の事実») (h : Ref «民法».«人») :
    Decidable («第五十二条の二十一の二_経営管理を行う銀行持株会社» w h) := by
  unfold «第五十二条の二十一の二_経営管理を行う銀行持株会社»; infer_instance

/-- 第一項: 者 c が、当該銀行持株会社の銀行持株会社グループに属する会社（当該銀行持株会社以外の会社。代わつて
業務を行う相手方である。）である。 -/
@[provision "52_21_2/1", term "当該銀行持株会社の銀行持株会社グループに属する"
    en "belongs to the bank holding company group of the bank holding company"]
def «第五十二条の二十一の二_グループに属する他の会社» (w : «第五十二条の二十一の二の事実»)
    («銀行持株会社» c : Ref «民法».«人») : Prop :=
  c ≠ «銀行持株会社» ∧
  «第十二条の二第三項の銀行持株会社グループに属する» w.«to持株会社の事実» «銀行持株会社» c ∧
  «会社» w.«to人及び法人の事実» c

instance (w : «第五十二条の二十一の二の事実») (h c : Ref «民法».«人») :
    Decidable («第五十二条の二十一の二_グループに属する他の会社» w h c) := by
  unfold «第五十二条の二十一の二_グループに属する他の会社»; infer_instance

/-- 第一項: その業務を代わつて行う相手方が、当該銀行持株会社の銀行持株会社グループに属する二以上の会社
（銀行を含む場合に限る。）である。 -/
@[provision "52_21_2/1", term "当該銀行持株会社の銀行持株会社グループに属する二以上の会社（銀行を含む場合に限る。）"
    en "two or more companies belonging to the bank holding company group of the bank holding company (limited to cases including a bank)"]
def «第五十二条の二十一の二_銀行を含む二以上のグループ会社» (w : «第五十二条の二十一の二の事実»)
    («銀行持株会社» : Ref «民法».«人») (u : Ref «業務») : Prop :=
  2 ≤ (w.«代わつて業務を行う相手方の会社» u).eraseDups.length ∧
  (∀ c ∈ w.«代わつて業務を行う相手方の会社» u,
    «第五十二条の二十一の二_グループに属する他の会社» w «銀行持株会社» c) ∧
  ∃ c ∈ w.«代わつて業務を行う相手方の会社» u, «銀行» w.«to銀行の事実» c

instance (w : «第五十二条の二十一の二の事実») (h : Ref «民法».«人») (u : Ref «業務») :
    Decidable («第五十二条の二十一の二_銀行を含む二以上のグループ会社» w h u) := by
  unfold «第五十二条の二十一の二_銀行を含む二以上のグループ会社»; infer_instance

/-- 第一項: 銀行持株会社は、前条第二項の規定にかかわらず、当該銀行持株会社の銀行持株会社グループに
属する二以上の会社（銀行を含む場合に限る。）に共通する業務であつて内閣府令で定めるものを、当該
二以上の会社に代わつて行うことができる。 -/
@[provision "52_21_2/1", term "銀行持株会社（当該銀行持株会社の属する銀行持株会社グループの経営管理を行うものに限る。次項において同じ。）は、前条第二項の規定にかかわらず、当該銀行持株会社の銀行持株会社グループに属する二以上の会社（銀行を含む場合に限る。）に共通する業務であつて、当該業務を当該銀行持株会社において行うことが当該銀行持株会社グループの業務の一体的かつ効率的な運営に資するものとして内閣府令で定めるものを、当該二以上の会社に代わつて行うことができる"
    en "a bank holding company may, notwithstanding paragraph (2) of the preceding Article, perform on behalf of two or more companies of its group (including a bank) business common to them that is specified by Cabinet Office Ordinance"]
def «第五十二条の二十一の二第一項_共通業務を代わつて行うことができる» (w : «第五十二条の二十一の二の事実»)
    («銀行持株会社» : Ref «民法».«人») (u : Ref «業務») : Prop :=
  «第五十二条の二十一の二_経営管理を行う銀行持株会社» w «銀行持株会社» ∧
  «第五十二条の二十一の二_銀行を含む二以上のグループ会社» w «銀行持株会社» u ∧
  «第五十二条の二十一の二_内閣府令で定める共通業務» w u

instance (w : «第五十二条の二十一の二の事実») (h : Ref «民法».«人») (u : Ref «業務») :
    Decidable («第五十二条の二十一の二第一項_共通業務を代わつて行うことができる» w h u) := by
  unfold «第五十二条の二十一の二第一項_共通業務を代わつて行うことができる»; infer_instance

/-- 第一項「前条第二項の規定にかかわらず」: 銀行持株会社であるときは、その営む業務がすべて、前条第二項により
営むことができる業務であるか、又は本項により代わつて行うことができる共通業務である（前条第二項の業務範囲の
特例）。 -/
@[provision "52_21_2/1", term "前条第二項の規定にかかわらず"
    en "notwithstanding paragraph (2) of the preceding Article"]
def «第五十二条の二十一の二第一項_特例を含む業務範囲に適合する» (w : «第五十二条の二十一の二の事実»)
    («銀行持株会社» : Ref «民法».«人») : Prop :=
  «銀行法».«銀行持株会社» w.«to持株会社の事実» «銀行持株会社» →
    ∀ u ∈ w.«銀行持株会社が営む業務» «銀行持株会社»,
      («第二項の営むことができる業務» w.«to第五十二条の二十一の事実» «銀行持株会社» u ∨
        «第五十二条の二十一の二第一項_共通業務を代わつて行うことができる» w «銀行持株会社» u)

instance (w : «第五十二条の二十一の二の事実») (h : Ref «民法».«人») :
    Decidable («第五十二条の二十一の二第一項_特例を含む業務範囲に適合する» w h) := by
  unfold «第五十二条の二十一の二第一項_特例を含む業務範囲に適合する»; infer_instance

/-! ## 第二項 認可 -/

/-- 第二項: 共通業務の代行の認可をする権限。 -/
@[provision "52_21_2/2", term "認可"
    en "authorization"]
def «第五十二条の二十一の二第二項の認可の権限» : Ref «権限» :=
  named% "銀行法第五十二条の二十一の二第二項の認可"

/-- 第二項: 銀行持株会社は、前項に規定する内閣府令で定める業務を行おうとするときは、あらかじめ、
内閣総理大臣の認可を受けなければならない。ただし、内閣府令で定める軽易な業務については、この
限りでない（認可の権限を行う行政機関に対して負う。）。 -/
@[provision "52_21_2/2", term "銀行持株会社は、前項に規定する内閣府令で定める業務を行おうとするときは、あらかじめ、内閣総理大臣の認可を受けなければならない。ただし、内閣府令で定める軽易な業務については、この限りでない"
    en "a bank holding company must obtain the authorization of the Prime Minister in advance when it intends to perform the business specified by Cabinet Office Ordinance under the preceding paragraph; this does not apply to minor business specified by Cabinet Office Ordinance"]
def «第五十二条の二十一の二第二項_認可を受ける義務» (w : «第五十二条の二十一の二の事実»)
    («銀行持株会社» : Ref «民法».«人») (u : Ref «業務») : Option (Duty «民法».«人» «国家行政組織法».«行政機関») :=
  if «第五十二条の二十一の二_経営管理を行う銀行持株会社» w «銀行持株会社» ∧
      «第五十二条の二十一の二_内閣府令で定める共通業務» w u ∧
      ¬ «第五十二条の二十一の二_内閣府令で定める軽易な業務» w u then
    some { obligor := .person «銀行持株会社»
           owedTo := .organ («権限を行う行政機関» w.«to権限の委任の事実»
             «第五十二条の二十一の二第二項の認可の権限» «銀行持株会社»)
           deadline := .inAdvanceOf (w.«共通業務を行おうとする日» u) }
  else none

/-- 第二項: 認可を受ける義務を履行している（業務を行おうとする日までに認可を受けた。）。 -/
@[provision "52_21_2/2", term "あらかじめ、内閣総理大臣の認可を受け"
    en "obtains the authorization of the Prime Minister in advance"]
def «第五十二条の二十一の二第二項_認可を受ける義務を履行している» (w : «第五十二条の二十一の二の事実»)
    («銀行持株会社» : Ref «民法».«人») (u : Ref «業務») : Prop :=
  ∀ d ∈ («第五十二条の二十一の二第二項_認可を受ける義務» w «銀行持株会社» u).toList,
    ∃ a ∈ (w.«共通業務の代行の認可を受けた日» u).toList, d.deadline.metBy a false = true

instance (w : «第五十二条の二十一の二の事実») (h : Ref «民法».«人») (u : Ref «業務») :
    Decidable («第五十二条の二十一の二第二項_認可を受ける義務を履行している» w h u) := by
  unfold «第五十二条の二十一の二第二項_認可を受ける義務を履行している»; infer_instance

end «銀行法»
