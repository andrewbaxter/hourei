import Horei
import Law.L356AC0000000059.Art2
import Law.L357M50000040010.Art16

/-! # 銀行法 第十五条（休日及び営業時間）

第一項（銀行の休日は日曜日その他政令で定める日に限る。）と第二項（営業時間の内閣府令への委任）を
符号化する。

関係による符号化（`Horei.Relation`）:
* 銀行は人（`Ref «民法».«人»`）であり、法第二条第一項の `«銀行»` で判定する（引数名が定義を覆うので
  `«銀行法».«銀行»` と書く。）。銀行が休日とする日の一覧はその銀行についての事実（`«第十五条の休日の事実»`）とし、
  そのすべてが日曜日（`Date.weekday` が 0）又は政令で定める日であることを第一項の適合とする。
* 「政令で定める日」（銀行法施行令第五条。同条が本条を参照する）は委任事項（`status "delegated"`）で、誰に
  ついての事実でもない値なので規定の引数（政令で定める日の一覧 `«第十五条第一項の政令で定める日の一覧»`）とし、
  一覧を読むプレースホルダー `«第十五条第一項の政令で定める日»` で問う。
* 第二項の内閣府令は銀行法施行規則第十六条として符号化済みであり、その
  `«銀行法施行規則».«営業時間がこの条の定めるところによる»` を、銀行とその営業所について呼ぶ。 -/

open Horei

namespace «銀行法»

instrument "356AC0000000059" "356AC0000000059_20260812_508AC0000000064" "法律" "銀行法"

/-! ## 第一項 -/

/-- 第一項: 政令で定める日（銀行法施行令第五条により銀行の休日として定められる日）の一覧。委任事項であり、
誰についての事実でもない値なので規定の引数（日の並び）とする。 -/
abbrev «第十五条第一項の政令で定める日の一覧» := List Date

/-- 第一項の判断に必要な、銀行の休日に関する事実（人ごと）。 -/
@[provision "15/1", situation]
structure «第十五条の休日の事実» extends «銀行の事実» where
  /-- 当該銀行が休日とする日（すべてを挙げる。）。 -/
  «銀行が休日とする日» : Ref «民法».«人» → List Date
attribute [provision "15/1", term "銀行の休日" en "bank holiday"] «銀行法».«第十五条の休日の事実».«銀行が休日とする日»

-- Kept as a placeholder: import cycle (銀行法施行令 Art5 imports this module); the answer is the definition there, linked to this one by a `-- defines` line in that module.
-- PLACEHOLDER 357CO0000000040:5 «第十五条第一項の政令で定める日»
/-- 第一項: 日 d が政令で定める日（銀行法施行令第五条）である。同条が本条を参照するので一覧を入力とする。 -/
@[provision "15/1", term "政令で定める日" en "days specified by Cabinet Order"
    status "delegated"]
def «第十五条第一項の政令で定める日» (h : «第十五条第一項の政令で定める日の一覧») (d : Date) : Prop :=
  d ∈ h

instance (h : «第十五条第一項の政令で定める日の一覧») (d : Date) :
    Decidable («第十五条第一項の政令で定める日» h d) := by
  unfold «第十五条第一項の政令で定める日»; infer_instance

/-- 第一項: 日 d が日曜日その他政令で定める日である（銀行の休日とすることができる日）。 -/
@[provision "15/1", term "日曜日その他政令で定める日" en "Sundays and other days specified by Cabinet Order"]
def «第十五条_銀行の休日とすることができる日» (h : «第十五条第一項の政令で定める日の一覧») (d : Date) : Prop :=
  d.weekday = 0 ∨ «第十五条第一項の政令で定める日» h d

instance (h : «第十五条第一項の政令で定める日の一覧») (d : Date) :
    Decidable («第十五条_銀行の休日とすることができる日» h d) := by
  unfold «第十五条_銀行の休日とすることができる日»; infer_instance

/-- 第一項: 銀行の休日は、日曜日その他政令で定める日に限る。銀行が休日とする日がすべてこれに
当たる。 -/
@[provision "15/1", term "銀行の休日は、日曜日その他政令で定める日に限る" en "bank holidays are limited to Sundays and other days specified by Cabinet Order"]
def «第十五条第一項に適合する» (h : «第十五条第一項の政令で定める日の一覧») (w : «第十五条の休日の事実»)
    («銀行» : Ref «民法».«人») : Prop :=
  «銀行法».«銀行» w.«to銀行の事実» «銀行» →
    ∀ d ∈ w.«銀行が休日とする日» «銀行», «第十五条_銀行の休日とすることができる日» h d

instance (h : «第十五条第一項の政令で定める日の一覧») (w : «第十五条の休日の事実») (b : Ref «民法».«人») :
    Decidable («第十五条第一項に適合する» h w b) := by
  unfold «第十五条第一項に適合する»; infer_instance

/-! ## 第二項 -/

/-- 第二項: 銀行の営業時間は、金融取引の状況等を勘案して内閣府令で定める。銀行の当該営業所の営業時間が
内閣府令（銀行法施行規則第十六条）の定めるところによる。 -/
@[provision "15/2", term "銀行の営業時間は、金融取引の状況等を勘案して内閣府令で定める" en "a bank's business hours are specified by Cabinet Office Order in consideration of the state of financial transactions, etc."]
def «第十五条第二項_内閣府令で定める営業時間による» (w : «銀行法施行規則».«営業時間の事実»)
    («銀行» : Ref «民法».«人») («営業所» : Ref «商法».«営業所») : Prop :=
  «銀行法».«銀行» w.«to銀行の事実» «銀行» →
    «銀行法施行規則».«営業時間がこの条の定めるところによる» w «銀行» «営業所»

instance (w : «銀行法施行規則».«営業時間の事実») (b : Ref «民法».«人») (o : Ref «商法».«営業所») :
    Decidable («第十五条第二項_内閣府令で定める営業時間による» w b o) := by
  unfold «第十五条第二項_内閣府令で定める営業時間による»; infer_instance

end «銀行法»
