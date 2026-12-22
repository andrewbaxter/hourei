import Horei
import Law.L129AC0000000089.Persons
import Law.L132AC0000000048.Offices
import Law.L323AC0000000120.Organs
import Law.L336AC0000000159.Art16

/-!
# 割賦販売法 第十八条 — 営業の開始後に新たに設置した営業所又は代理店についての営業保証金の供託

* 第一項: 営業の開始後新たに営業所又は代理店を設置した許可割賦販売業者は、当該営業所又は代理店につき
  第十七条第一項の割合による金額（主たる営業所につき十万円、その他の営業所又は代理店ごとに五万円）の営業保証金を
  供託しなければならない。供託の期限は定められていない（`Deadline.continuing`）。特定の者に対して負う義務では
  ない（`.none`）。
* 第二項: 第十六条及び第十七条第二項の準用。準用される第十六条第一項〜第三項は、前項の金額と当該営業所又は
  代理店についての事実に置き換えてここで書く（`applies`）。第十六条の定義は営業保証金の額（第十七条第一項の
  全額）と業者についての事実を用いるため、そのままは呼べない。第三項の準用は当該営業所又は代理店における営業の
  開始について判断する。

読み方（関係による符号化。`Horei.Relation`）:

* 規定は許可割賦販売業者（`Ref «民法».«人»`）と、新たに設置した営業所又は代理店（第十七条と同じく
  `Ref «商法».«営業所»`）を受け取る。営業所であるか代理店であるかは、その者の営業所（`«置く営業所»`）又は代理店
  （`«第十七条_代理店»`）として挙げられていることで定まる（参照符号化の「設置したもの」の別は置かない。）。
  主たる営業所であれば十万円、その他は五万円とする（参照符号化は常に五万円としていた。）。
* 「営業の開始後」は、その者が前払式割賦販売の営業を開始した日（第十六条の `«第十六条_営業を開始した日»`）より後に
  設置したこととする（参照符号化は別の真偽の入力で問うていた。）。営業を開始した日に設置したものは開始時の営業所
  又は代理店として第十六条の営業保証金で手当てされる。
* 一の供託は第十六条の実体 `«第十六条».«営業保証金の供託»` であり、その日・供託物・もよりの供託所への供託であるかは
  第十六条の事実による。当該営業所又は代理店につきした供託、その届出の日、供託書の写しの添附、当該営業所又は
  代理店で営業を開始した日は、当該営業所又は代理店の事実（`«第十八条の事実»`）である。
* 準用される第十六条第二項の届出は、同項の届出を受ける権限（`«第十六条».«第十六条第二項の届出の受理の権限»`）を
  第四十八条により行使する行政機関（`«第四十八条_行使者»`）に対して負う。
* 第二十三条第二項第一号（第十八条第二項において準用する第十六条第三項の違反）は
  `«第二項_第十六条第三項の準用に違反する»` を用いることができる。
* 第二項の準用の定義と準用に係る事実は、準用される第十六条・第十七条第二項の文言を項とする（`applies`）。
-/


-- lint: allow reference 18/1 前条第一項の «営業保証金の額» はその者の全営業所・代理店についての合計額であり、本項は新たに設置した一の営業所又は代理店につき同項の割合（主たる営業所十万円、その他五万円）による金額を問う。同項はその割合を合計額の定義の中でのみ述べるので、割合は «供託すべき金額» が同じ定数で述べる。

open Horei

namespace «割賦販売法»

instrument "336AC0000000159" "336AC0000000159_20250601_504AC0000000068" "法律" "割賦販売法"

namespace «第十八条»

/-! ## 事実 -/

/-- 第十八条の判断に必要な、営業の開始後新たに設置した営業所又は代理店と、それにつき供託した営業保証金に関する
事実（営業所又は代理店ごと）。 -/
@[provision "18", situation]
structure «第十八条の事実» extends «第十六条».«第十六条の事実» where
  /-- 第一項: その営業所又は代理店を設置した日。 -/
  «第十八条_設置した日» : Ref «商法».«営業所» → Date
  /-- 第一項: 当該営業所又は代理店につきした営業保証金の供託（すべて）。 -/
  «第十八条_当該営業所又は代理店についての供託» :
    Ref «商法».«営業所» → List (Ref «第十六条».«営業保証金の供託»)
  /-- 第二項（第十六条第二項の準用）: 当該営業所又は代理店につき供託をした旨を経済産業大臣に届け出た日（届け出て
  いなければ none）。 -/
  «第十八条_供託の届出の日» : Ref «商法».«営業所» → Option Date
  /-- 第二項（第十六条第二項の準用）: 届出に供託物受入れの記載のある供託書の写しを添附したか。 -/
  «第十八条_届出に供託書の写しを添附した» : Ref «商法».«営業所» → Bool
  /-- 第二項（第十六条第三項の準用）: 当該営業所又は代理店で前払式割賦販売の営業を開始した日（開始していなければ
  none）。 -/
  «第十八条_当該営業所又は代理店で営業を開始した日» : Ref «商法».«営業所» → Option Date
attribute [provision "18/1", term "設置した" en "established (date of establishment)"] «割賦販売法».«第十八条».«第十八条の事実».«第十八条_設置した日»
attribute [provision "18/1", term "当該営業所又は代理店につき前条第一項に規定する割合による金額の営業保証金を供託" en "deposits made for the business office or agency"] «割賦販売法».«第十八条».«第十八条の事実».«第十八条_当該営業所又は代理店についての供託»
attribute [provision "18/2", applies "16/2", term "その旨を経済産業大臣に届け出" en "notified the Minister of Economy, Trade and Industry to that effect (date, for the new business office or agency)"] «割賦販売法».«第十八条».«第十八条の事実».«第十八条_供託の届出の日»
attribute [provision "18/2", applies "16/2", term "供託物受入れの記載のある供託書の写しを添附し" en "attached a copy of the deposit certificate stating the receipt of the deposited property (for the new business office or agency)"] «割賦販売法».«第十八条».«第十八条の事実».«第十八条_届出に供託書の写しを添附した»
attribute [provision "18/2", applies "16/3", term "前払式割賦販売の営業を開始し" en "commenced the business of prepaid instalment sale (date, at the new business office or agency)"] «割賦販売法».«第十八条».«第十八条の事実».«第十八条_当該営業所又は代理店で営業を開始した日»

/-! ## 第一項 -/

/-- 第一項: その営業所又は代理店が、その者の営業所又は代理店である（その者の営業所又は代理店として挙げられて
いる。）。 -/
@[provision "18/1", term "営業所又は代理店" en "business office or agency established"]
def «当該営業所又は代理店» (w : «第十八条の事実») («許可割賦販売業者» : Ref «民法».«人»)
    («営業所又は代理店» : Ref «商法».«営業所») : Prop :=
  «営業所又は代理店» ∈ w.«置く営業所» «許可割賦販売業者» ∨
  «営業所又は代理店» ∈ w.«第十七条_代理店» «許可割賦販売業者»

instance (w : «第十八条の事実») (p : Ref «民法».«人») (o : Ref «商法».«営業所») :
    Decidable («当該営業所又は代理店» w p o) := by
  unfold «当該営業所又は代理店»; infer_instance

/-- 第一項: 当該営業所又は代理店につき前条第一項に規定する割合による金額（主たる営業所につき十万円、その他の
営業所又は代理店につき五万円）。 -/
@[provision "18/1", term "前条第一項に規定する割合による金額" en "amount at the rate prescribed in paragraph (1) of the preceding Article"]
def «供託すべき金額» (w : «第十八条の事実») («許可割賦販売業者» : Ref «民法».«人»)
    («営業所又は代理店» : Ref «商法».«営業所») : Nat :=
  if w.«主たる営業所» «許可割賦販売業者» = some «営業所又は代理店» then 100000 else 50000

/-- 第一項: 許可割賦販売業者が、営業の開始後新たに営業所又は代理店を設置した（その者の営業所又は代理店であり、
その者が営業を開始した日より後に設置した。）。 -/
@[provision "18/1", term "営業の開始後新たに営業所又は代理店を設置した"
    en "has newly established a business office or agency after commencing business"]
def «営業の開始後新たに設置した» (w : «第十八条の事実») («許可割賦販売業者» : Ref «民法».«人»)
    («営業所又は代理店» : Ref «商法».«営業所») : Prop :=
  «割賦販売法».«許可割賦販売業者» w.«to前払式割賦販売の事実» «許可割賦販売業者» ∧
  «当該営業所又は代理店» w «許可割賦販売業者» «営業所又は代理店» ∧
  ∃ s ∈ (w.«第十六条_営業を開始した日» «許可割賦販売業者»).toList,
    s < w.«第十八条_設置した日» «営業所又は代理店»

instance (w : «第十八条の事実») (p : Ref «民法».«人») (o : Ref «商法».«営業所») :
    Decidable («営業の開始後新たに設置した» w p o) := by
  unfold «営業の開始後新たに設置した»; infer_instance

/-- 第一項: 許可割賦販売業者は、営業の開始後新たに営業所又は代理店を設置したときは、当該営業所又は代理店に
つき前条第一項に規定する割合による金額の営業保証金を供託しなければならない（期限の定めはない。特定の者に対して
負うものではない。）。 -/
@[provision "18/1", term "許可割賦販売業者は、営業の開始後新たに営業所又は代理店を設置したときは、当該営業所又は代理店につき前条第一項に規定する割合による金額の営業保証金を供託しなければならない" en "a licensed instalment seller that newly establishes a business office or agency after commencing business shall deposit for it a business security deposit at the rate prescribed in paragraph (1) of the preceding Article"]
def «第一項の義務» (w : «第十八条の事実») («許可割賦販売業者» : Ref «民法».«人»)
    («営業所又は代理店» : Ref «商法».«営業所») : Option (Duty «民法».«人» «国家行政組織法».«行政機関») :=
  if «営業の開始後新たに設置した» w «許可割賦販売業者» «営業所又は代理店» then
    some { obligor := .person «許可割賦販売業者», owedTo := .none, deadline := .continuing }
  else none

/-! ## 第二項 -/

/-- 第二項: 前条第二項の規定は、前項の規定により供託する場合に準用する。一の供託の供託物により営業保証金に
充てた額（有価証券は経済産業省令で定めるものに限り、省令で定めるところによる額）。 -/
@[provision "18/2", applies "17/2", term "これに充てる" en "amount applied to the business security deposit (for the new business office or agency)"]
def «第二項_第十七条第二項の準用» (w : «第十八条の事実») («供託» : Ref «第十六条».«営業保証金の供託») : Nat :=
  «第十七条».«供託物により充てた額» w.«to第十七条の事実» (w.«第十六条_供託物» «供託»)

/-- 第二項: 第十六条第一項の規定は、前項の規定により供託する場合に準用する。当該営業所又は代理店につき、設置した日
以後「日」までに主たる営業所のもよりの供託所（`«第十六条».«第一項_もよりの供託所への供託»`）にした供託により
充てた額の合計。 -/
@[provision "18/2", applies "16/1", term "主たる営業所のもよりの供託所に供託" en "amount deposited at the deposit office nearest to the principal business office (for the new business office or agency)"]
def «第二項_第十六条第一項の準用_供託した額» («日» : Date) (w : «第十八条の事実»)
    («営業所又は代理店» : Ref «商法».«営業所») : Nat :=
  (((w.«第十八条_当該営業所又は代理店についての供託» «営業所又は代理店»).filter
      (fun g => decide (w.«第十八条_設置した日» «営業所又は代理店» ≤ w.«第十六条_供託の日» g ∧
        w.«第十六条_供託の日» g ≤ «日» ∧
        «第十六条».«第一項_もよりの供託所への供託» w.«to第十六条の事実» g))).map
    («第二項_第十七条第二項の準用» w)).sum

/-- 第一項・第二項: 「日」までに、当該営業所又は代理店につき前項の金額の営業保証金を主たる営業所のもよりの供託所
に供託した。 -/
@[provision "18/2", applies "16/1", term "営業保証金を主たる営業所のもよりの供託所に供託" en "has deposited the business security deposit at the deposit office nearest to the principal business office (for the new business office or agency)"]
def «第二項_営業保証金を供託した» («日» : Date) (w : «第十八条の事実») («許可割賦販売業者» : Ref «民法».«人»)
    («営業所又は代理店» : Ref «商法».«営業所») : Prop :=
  «営業の開始後新たに設置した» w «許可割賦販売業者» «営業所又は代理店» ∧
  «供託すべき金額» w «許可割賦販売業者» «営業所又は代理店» ≤
    «第二項_第十六条第一項の準用_供託した額» «日» w «営業所又は代理店»

instance («日» : Date) (w : «第十八条の事実») (p : Ref «民法».«人») (o : Ref «商法».«営業所») :
    Decidable («第二項_営業保証金を供託した» «日» w p o) := by
  unfold «第二項_営業保証金を供託した»; infer_instance

/-- 第一項の義務が生じたときは、「日」までに供託した。 -/
@[provision "18/1", term "営業保証金を供託" en "has deposited the business security deposit (performing the duty)"]
def «第一項の義務を履行した» («日» : Date) (w : «第十八条の事実») («許可割賦販売業者» : Ref «民法».«人»)
    («営業所又は代理店» : Ref «商法».«営業所») : Prop :=
  ∀ _d ∈ («第一項の義務» w «許可割賦販売業者» «営業所又は代理店»).toList,
    «第二項_営業保証金を供託した» «日» w «許可割賦販売業者» «営業所又は代理店»

instance («日» : Date) (w : «第十八条の事実») (p : Ref «民法».«人») (o : Ref «商法».«営業所») :
    Decidable («第一項の義務を履行した» «日» w p o) := by
  unfold «第一項の義務を履行した»; infer_instance

/-- 第二項: 第十六条第二項の規定の準用。許可割賦販売業者は、前項の規定により営業保証金を供託したときは、供託書の
写しを添附して、その旨を経済産業大臣に届け出なければならない（期限の定めはない。届出を受ける権限を第四十八条に
より行使する行政機関に対して負う。）。 -/
@[provision "18/2", applies "16/2", term "許可割賦販売業者は、営業保証金を供託したときは、供託物受入れの記載のある供託書の写しを添附して、その旨を経済産業大臣に届け出なければならない" en "a licensed instalment seller that has deposited the business security deposit shall notify the Minister of Economy, Trade and Industry, attaching a copy of the deposit certificate (applied to the new business office or agency)"]
def «第二項_第十六条第二項の準用» («日» : Date) (w : «第十八条の事実») («許可割賦販売業者» : Ref «民法».«人»)
    («営業所又は代理店» : Ref «商法».«営業所») : Option (Duty «民法».«人» «国家行政組織法».«行政機関») :=
  if «第二項_営業保証金を供託した» «日» w «許可割賦販売業者» «営業所又は代理店» then
    some { obligor := .person «許可割賦販売業者»,
           owedTo := .organ («第四十八条_行使者» w.«to第四十八条の権限の事実»
             «第十六条».«第十六条第二項の届出の受理の権限» «許可割賦販売業者»),
           deadline := .continuing }
  else none

/-- 第二項（第十六条第二項の準用）: 「日」までに、供託した後、供託書の写しを添附して届出をした。 -/
@[provision "18/2", applies "16/2", term "供託書の写しを添附して、その旨を経済産業大臣に届け出" en "has notified, attaching a copy of the deposit certificate (for the new business office or agency)"]
def «第二項_届出をした» («日» : Date) (w : «第十八条の事実») («許可割賦販売業者» : Ref «民法».«人»)
    («営業所又は代理店» : Ref «商法».«営業所») : Prop :=
  ∃ f ∈ (w.«第十八条_供託の届出の日» «営業所又は代理店»).toList,
    f ≤ «日» ∧ «第二項_営業保証金を供託した» f w «許可割賦販売業者» «営業所又は代理店» ∧
    w.«第十八条_届出に供託書の写しを添附した» «営業所又は代理店» = true

instance («日» : Date) (w : «第十八条の事実») (p : Ref «民法».«人») (o : Ref «商法».«営業所») :
    Decidable («第二項_届出をした» «日» w p o) := by
  unfold «第二項_届出をした»; infer_instance

/-- 第二項（第十六条第二項の準用）の義務が生じたときは、「日」までに届出をした。 -/
@[provision "18/2", applies "16/2", term "経済産業大臣に届け出" en "has notified the Minister (performing the duty, for the new business office or agency)"]
def «第二項_第十六条第二項の準用の義務を履行した» («日» : Date) (w : «第十八条の事実»)
    («許可割賦販売業者» : Ref «民法».«人») («営業所又は代理店» : Ref «商法».«営業所») : Prop :=
  ∀ _d ∈ («第二項_第十六条第二項の準用» «日» w «許可割賦販売業者» «営業所又は代理店»).toList,
    «第二項_届出をした» «日» w «許可割賦販売業者» «営業所又は代理店»

instance («日» : Date) (w : «第十八条の事実») (p : Ref «民法».«人») (o : Ref «商法».«営業所») :
    Decidable («第二項_第十六条第二項の準用の義務を履行した» «日» w p o) := by
  unfold «第二項_第十六条第二項の準用の義務を履行した»; infer_instance

/-- 第二項: 第十六条第三項の規定の準用。許可割賦販売業者は、前項の届出をした後でなければ、当該営業所又は代理店で
前払式割賦販売の営業を開始してはならない。営業を開始した日に届出をした後でなかつた。 -/
@[provision "18/2", applies "16/3", term "許可割賦販売業者は、前項の規定による届出をした後でなければ、前払式割賦販売の営業を開始してはならない" en "a licensed instalment seller shall not commence business (at the new business office or agency) before making the notification under the preceding paragraph"]
def «第二項_第十六条第三項の準用に違反する» (w : «第十八条の事実») («許可割賦販売業者» : Ref «民法».«人»)
    («営業所又は代理店» : Ref «商法».«営業所») : Prop :=
  «営業の開始後新たに設置した» w «許可割賦販売業者» «営業所又は代理店» ∧
  ∃ s ∈ (w.«第十八条_当該営業所又は代理店で営業を開始した日» «営業所又は代理店»).toList,
    ¬ «第二項_届出をした» s w «許可割賦販売業者» «営業所又は代理店»

instance (w : «第十八条の事実») (p : Ref «民法».«人») (o : Ref «商法».«営業所») :
    Decidable («第二項_第十六条第三項の準用に違反する» w p o) := by
  unfold «第二項_第十六条第三項の準用に違反する»; infer_instance

end «第十八条»

end «割賦販売法»
