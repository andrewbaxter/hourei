import Horei
import Law.L356AC0000000059.Art2
import Law.L357M50000040010.Art16

/-! # 銀行法 第十五条（休日及び営業時間）

第一項（銀行の休日は日曜日その他政令で定める日に限る。）と第二項（営業時間の内閣府令への委任）を
符号化する。

* 銀行は法第二条の `«主体»` として受け取り `«銀行»` で判定する。銀行が休日とする日の一覧を入力とし、
  そのすべてが日曜日（`Date.weekday` が 0）又は政令で定める日であることを第一項の適合とする。
* 「政令で定める日」（銀行法施行令第五条。同条が本条を参照する）は委任事項（`status "delegated"`）とし、
  政令で定める日の一覧を一つの入力とするプレースホルダー `«第十五条第一項の政令で定める日»` で問う。
* 第二項の内閣府令は銀行法施行規則第十六条として符号化済みであり、その
  `«銀行法施行規則».«営業時間がこの条の定めるところによる»` を呼ぶ。 -/

open Horei

namespace «銀行法»

instrument "356AC0000000059" "356AC0000000059_20260812_508AC0000000064" "法律" "銀行法"

/-! ## 第一項 -/

/-- 第一項: 政令で定める日（銀行法施行令第五条）の一覧。委任事項であり入力とする。 -/
@[provision "15/1"]
structure «第十五条第一項の政令で定める日の一覧» where
  /-- 銀行法施行令第五条により銀行の休日として定められる日。 -/
  «銀行の休日として政令で定める日» : List Date
  deriving Repr, DecidableEq
attribute [provision "15/1", term "政令で定める日" en "days specified by Cabinet Order"] «銀行法».«第十五条第一項の政令で定める日の一覧».«銀行の休日として政令で定める日»

/-- 第一項の判断に必要な、銀行の休日に関する事実。 -/
@[provision "15/1"]
structure «第十五条の銀行の休日» where
  /-- 休日を定める者（銀行であるかは法第二条第一項による。）。 -/
  «休日を定める銀行» : «主体»
  /-- 当該銀行が休日とする日。 -/
  «銀行が休日とする日» : List Date
  /-- 政令で定める日の一覧。 -/
  «第十五条の政令で定める日» : «第十五条第一項の政令で定める日の一覧»
  deriving Repr, DecidableEq
attribute [provision "15/1", term "銀行の休日" en "bank holiday"] «銀行法».«第十五条の銀行の休日».«銀行が休日とする日»

-- Kept as a placeholder: import cycle (銀行法施行令 Art5 imports this module); the answer is the definition there, linked to this one by a `-- defines` line in that module.
-- PLACEHOLDER 357CO0000000040:5 «第十五条第一項の政令で定める日»
/-- 第一項: 日 d が政令で定める日（銀行法施行令第五条）である。同条が本条を参照するので一覧を入力とする。 -/
@[provision "15/1", term "政令で定める日" context "銀行の休日" en "days specified by Cabinet Order (bank holidays)"
    status "delegated"]
def «第十五条第一項の政令で定める日» (h : «第十五条第一項の政令で定める日の一覧») (d : Date) : Prop :=
  d ∈ h.«銀行の休日として政令で定める日»

instance (h : «第十五条第一項の政令で定める日の一覧») (d : Date) :
    Decidable («第十五条第一項の政令で定める日» h d) := by
  unfold «第十五条第一項の政令で定める日»; infer_instance

/-- 第一項: 日 d が日曜日その他政令で定める日である（銀行の休日とすることができる日）。 -/
@[provision "15/1", term "銀行の休日" en "bank holiday"]
def «第十五条_銀行の休日とすることができる日» (x : «第十五条の銀行の休日») (d : Date) : Prop :=
  d.weekday = 0 ∨ «第十五条第一項の政令で定める日» x.«第十五条の政令で定める日» d

instance (x : «第十五条の銀行の休日») (d : Date) :
    Decidable («第十五条_銀行の休日とすることができる日» x d) := by
  unfold «第十五条_銀行の休日とすることができる日»; infer_instance

/-- 第一項: 銀行の休日は、日曜日その他政令で定める日に限る。銀行が休日とする日がすべてこれに
当たる。 -/
@[provision "15/1"]
def «第十五条第一項に適合する» (x : «第十五条の銀行の休日») : Prop :=
  «銀行» x.«休日を定める銀行» →
    ∀ d ∈ x.«銀行が休日とする日», «第十五条_銀行の休日とすることができる日» x d

instance (x : «第十五条の銀行の休日») : Decidable («第十五条第一項に適合する» x) := by
  unfold «第十五条第一項に適合する»; infer_instance

/-! ## 第二項 -/

/-- 第二項: 銀行の営業時間は、金融取引の状況等を勘案して内閣府令で定める。当該営業所の営業時間が
内閣府令（銀行法施行規則第十六条）の定めるところによる。 -/
@[provision "15/2", term "銀行の営業時間" en "business hours of a bank"]
def «第十五条第二項_内閣府令で定める営業時間による»
    (x : «銀行法施行規則».«営業時間を定める営業所») : Prop :=
  «銀行» x.«営業所を置く者» → «銀行法施行規則».«営業時間がこの条の定めるところによる» x

instance (x : «銀行法施行規則».«営業時間を定める営業所») :
    Decidable («第十五条第二項_内閣府令で定める営業時間による» x) := by
  unfold «第十五条第二項_内閣府令で定める営業時間による»; infer_instance

end «銀行法»
