import Horei
import Law.L336AC0000000159.Art18_3

/-!
# 割賦販売法 第十八条の四 — 基準日ごとの前受金保全措置の届出（書面）、新たな措置についての供託書・契約書の写しの添附

* 届出は第十八条の三第一項の「次条第一項の規定によりその旨を経済産業大臣に届け出た」の届出であり、その日は
  同条の事実 `«第十八条の三_届出の日»`（業者と基準日ごと）による。
* 「前受金保全措置を講じた許可割賦販売業者」は、判断の日までに当該基準日に係る基準額について前受金保全
  措置を講じた（`«第十八条の三».«許可割賦販売業者が前受金保全措置を講じた»`）許可割賦販売業者。届出の期限は
  本条に定めがない（`Deadline.continuing`。第十八条の三第一項により、届出の前は新たな契約が制限される。）。
* 「新たな前受金保全措置」は、前の基準日に係る届出で届け出た措置（前の基準日に係る措置）に含まれない
  措置と読む（前の基準日に係る届出がなければ全ての措置が新たな措置）。

関係による符号化（`Horei.Relation`）:

* 許可割賦販売業者は人（`Ref «民法».«人»`）。状況 `«第十八条の四の事実»` は第十八条の三の `«第十八条の三の事実»`
  （講じた措置、届出の日、第四十八条の権限の事実を含む。）を拡張する。参照符号化の記録 `«事実»`（業者の記録、
  基準日の状況・前の基準日の状況の記録を値として持つ。）は廃した。基準日は規定の引数、基準日の営業保証金の額は
  第十八条の三と同じく基準日の状況（`«基準日における状況» : «第十七条».«第十七条の事実»`）を別の引数とする。
* 前の基準日は基準日から定まる（`«新たな前受金保全措置»` の中で: 三月三十一日の前は前年九月三十日、九月三十日の前は同年三月
  三十一日）。前の基準日に係る届出と措置は、同じ業者のその基準日についての第十八条の三の事実で問う（参照符号化の
  「前の基準日における状況」の入力は要しない。）。
* 一の前受金保全措置（`«第十八条の四の前受金保全措置»`）は第十八条の三の実体を持つ: 前受業務保証金の供託
  （`«第十六条».«営業保証金の供託»`）又は供託委託契約（`«第十八条の三の供託委託契約»`）。届出の書面にそれぞれの写しを
  添附したかは、業者・基準日・その供託又は契約についての事実とする（参照符号化の「措置と書類の組の一覧」に代わる。
  供託について契約書の写しを添附する等の組合せは生じないので、問わない。）。書面で届け出たかは業者と基準日の事実。
* 第一項の届出は経済産業大臣に対するものであり、届出を受ける権限（`«第十八条の四第一項の届出の受理の権限»`、
  `named% "割賦販売法第十八条の四第一項の届出の受理"`）を第四十八条により行使する行政機関（`«第四十八条_行使者»`）に
  対して負う。第二項の添附は届出の書面についての義務であり、同じ行政機関に対して負う。
-/

open Horei

namespace «割賦販売法»

instrument "336AC0000000159" "336AC0000000159_20250601_504AC0000000068" "法律" "割賦販売法"

namespace «第十八条の四»

/-- 第二項: 届出の書面に添附する書類の別。 -/
@[provision "18_4/2", term "供託物受入れの記載のある供託書の写しを、供託委託契約の締結であるときは当該契約書の写し" en "the documents to attach: a copy of the deposit certificate or a copy of the contract"]
inductive «書類» where
  /-- 供託物受入れの記載のある供託書の写し。 -/
  | «供託物受入れの記載のある供託書の写し»
  /-- 供託委託契約の契約書の写し。 -/
  | «契約書の写し»
  deriving Repr, DecidableEq
attribute [provision "18_4/2", term "供託物受入れの記載のある供託書の写し" en "a copy of the deposit certificate stating the receipt of the deposited property"] «割賦販売法».«第十八条の四».«書類».«供託物受入れの記載のある供託書の写し»
attribute [provision "18_4/2", term "当該契約書の写し" en "a copy of that contract"] «割賦販売法».«第十八条の四».«書類».«契約書の写し»

/-- 第二項: 一の前受金保全措置（前受業務保証金の供託又は供託委託契約の締結）。 -/
@[provision "18_4/2", term "当該前受金保全措置" en "the measure to secure advance payments concerned"]
inductive «第十八条の四の前受金保全措置» where
  /-- 前受業務保証金の供託（その供託）。 -/
  | «前受業務保証金の供託» («供託» : Ref «第十六条».«営業保証金の供託»)
  /-- 供託委託契約の締結（その契約）。 -/
  | «供託委託契約の締結» («契約» : Ref «第十八条の三».«第十八条の三の供託委託契約»)
  deriving Repr, DecidableEq
attribute [provision "18_4/2", term "前受業務保証金の供託" en "deposit of the advance-payment business security deposit"] «割賦販売法».«第十八条の四».«第十八条の四の前受金保全措置».«前受業務保証金の供託»
attribute [provision "18_4/2", term "供託委託契約の締結" en "conclusion of a deposit entrustment contract"] «割賦販売法».«第十八条の四».«第十八条の四の前受金保全措置».«供託委託契約の締結»

/-- 第十八条の四の判断に必要な、許可割賦販売業者の基準日ごとの届出（書面、添附した写し）に関する事実。 -/
@[provision "18_4", situation]
structure «第十八条の四の事実» extends «第十八条の三».«第十八条の三の事実» where
  /-- 第一項: 当該基準日に係る基準額についての前受金保全措置につき、書面で届け出たか。 -/
  «第十八条の四_書面で届け出た» : («許可割賦販売業者» : Ref «民法».«人») → («基準日» : Date) → Bool
  /-- 第二項: 当該基準日に係る届出の書面に、その前受金保全措置の書類の写し（供託であるときは供託物受入れの記載の
  ある供託書の写し、供託委託契約であるときは当該契約書の写し）を添附したか。 -/
  «第十八条の四_書類を添附した» : («許可割賦販売業者» : Ref «民法».«人») → («基準日» : Date) →
    («措置» : «第十八条の四の前受金保全措置») → Bool
attribute [provision "18_4/1", term "書面で" en "in writing (the notification was made in writing)"] «割賦販売法».«第十八条の四».«第十八条の四の事実».«第十八条の四_書面で届け出た»
attribute [provision "18_4/2", term "同項の書面に添附" en "has attached (the document for the measure) to the written notification under that paragraph"] «割賦販売法».«第十八条の四».«第十八条の四の事実».«第十八条の四_書類を添附した»

/-- 第一項: 前受金保全措置の届出を受ける経済産業大臣の権限。 -/
@[provision "18_4/1", term "経済産業大臣"
    en "the Minister of Economy, Trade and Industry (authority to receive the notification of measures to secure advance payments)"]
def «第十八条の四第一項の届出の受理の権限» : Ref «第四十八条の権限» :=
  named% "割賦販売法第十八条の四第一項の届出の受理"

/-! ## 第一項 -/

/-- 第一項: 前受金保全措置を講じた許可割賦販売業者（「日」までに、当該基準日に係る基準額について）。 -/
@[provision "18_4/1", term "前受金保全措置を講じた許可割賦販売業者" en "a licensed instalment seller that has taken measures to secure advance payments"]
def «第一項_前受金保全措置を講じた許可割賦販売業者» («日» : Date) («基準日» : Date)
    («基準日における状況» : «第十七条».«第十七条の事実») (w : «第十八条の四の事実»)
    («許可割賦販売業者» : Ref «民法».«人») : Prop :=
  «第十八条の三».«基準日» «基準日» ∧
  «第十八条の三».«許可割賦販売業者が前受金保全措置を講じた» «日» «基準日» «基準日における状況»
    w.«to第十八条の三の事実» «許可割賦販売業者»

instance («日» «基準日» : Date) (s : «第十七条».«第十七条の事実») (w : «第十八条の四の事実»)
    (p : Ref «民法».«人») :
    Decidable («第一項_前受金保全措置を講じた許可割賦販売業者» «日» «基準日» s w p) := by
  unfold «第一項_前受金保全措置を講じた許可割賦販売業者»; infer_instance

/-- 第一項: 前受金保全措置を講じた許可割賦販売業者は、基準日ごとに、当該基準日に係る基準額についての前受金
保全措置につき、書面で、経済産業大臣に届け出なければならない（期限の定めはない。届出を受ける権限を第四十八条に
より行使する行政機関に対して負う。）。 -/
@[provision "18_4/1", term "前受金保全措置を講じた許可割賦販売業者は、基準日ごとに、当該基準日に係る基準額についての前受金保全措置につき、書面で、経済産業大臣に届け出なければならない" en "a licensed instalment seller that has taken measures to secure advance payments shall notify the Minister of Economy, Trade and Industry in writing, for each reference date, of the measures for the reference amount of that date"]
def «第一項の義務» («日» : Date) («基準日» : Date) («基準日における状況» : «第十七条».«第十七条の事実»)
    (w : «第十八条の四の事実») («許可割賦販売業者» : Ref «民法».«人») :
    Option (Duty «民法».«人» «国家行政組織法».«行政機関») :=
  if «第一項_前受金保全措置を講じた許可割賦販売業者» «日» «基準日» «基準日における状況» w «許可割賦販売業者» then
    some { obligor := .person «許可割賦販売業者»,
           owedTo := .organ («第四十八条_行使者» w.«to第四十八条の権限の事実»
             «第十八条の四第一項の届出の受理の権限» «許可割賦販売業者»),
           deadline := .continuing }
  else none

/-- 第一項の義務が生じたときは、書面で届け出た。 -/
@[provision "18_4/1", term "書面で、経済産業大臣に届け出" en "notified the Minister of Economy, Trade and Industry in writing"]
def «第一項の義務を履行した» («日» : Date) («基準日» : Date) («基準日における状況» : «第十七条».«第十七条の事実»)
    (w : «第十八条の四の事実») («許可割賦販売業者» : Ref «民法».«人») : Prop :=
  ∀ d ∈ («第一項の義務» «日» «基準日» «基準日における状況» w «許可割賦販売業者»).toList,
    ∃ f ∈ (w.«第十八条の三_届出の日» «許可割賦販売業者» «基準日»).toList,
      d.deadline.metBy f (w.«第十八条の四_書面で届け出た» «許可割賦販売業者» «基準日») = true

instance («日» «基準日» : Date) (s : «第十七条».«第十七条の事実») (w : «第十八条の四の事実»)
    (p : Ref «民法».«人») : Decidable («第一項の義務を履行した» «日» «基準日» s w p) := by
  unfold «第一項の義務を履行した»; infer_instance

/-! ## 第二項 -/

/-- 第二項: 当該基準日に係る基準額について講じた前受金保全措置である。 -/
@[provision "18_4/1", term "当該基準日に係る基準額についての前受金保全措置" en "measures to secure advance payments for the reference amount of that reference date"]
def «当該基準日に係る措置» (w : «第十八条の四の事実») («許可割賦販売業者» : Ref «民法».«人») («基準日» : Date)
    (m : «第十八条の四の前受金保全措置») : Prop :=
  match m with
  | .«前受業務保証金の供託» k => k ∈ w.«第十八条の三_前受業務保証金の供託» «許可割賦販売業者» «基準日»
  | .«供託委託契約の締結» c => c ∈ w.«第十八条の三_締結した供託委託契約» «許可割賦販売業者» «基準日»

instance (w : «第十八条の四の事実») (p : Ref «民法».«人») (d : Date) (m : «第十八条の四の前受金保全措置») :
    Decidable («当該基準日に係る措置» w p d m) := by
  unfold «当該基準日に係る措置»; split <;> infer_instance

/-- 第二項: 措置 m が新たな前受金保全措置である（前の基準日に係る届出をしたときは、その基準日に係る措置に
含まれない。）。前の基準日は、三月三十一日の前は前年の九月三十日、九月三十日の前は同年の三月三十一日。 -/
@[provision "18_4/2", term "新たな前受金保全措置" en "new measure to secure advance payments"]
def «新たな前受金保全措置» (w : «第十八条の四の事実») («許可割賦販売業者» : Ref «民法».«人») («基準日» : Date)
    (m : «第十八条の四の前受金保全措置») : Prop :=
  let «前の基準日» : Date :=
    if «基準日».month = 3 then ⟨«基準日».year - 1, 9, 30⟩ else ⟨«基準日».year, 3, 31⟩
  ∀ _f ∈ (w.«第十八条の三_届出の日» «許可割賦販売業者» «前の基準日»).toList,
    ¬ «当該基準日に係る措置» w «許可割賦販売業者» «前の基準日» m

instance (w : «第十八条の四の事実») (p : Ref «民法».«人») (d : Date) (m : «第十八条の四の前受金保全措置») :
    Decidable («新たな前受金保全措置» w p d m) := by
  unfold «新たな前受金保全措置»; infer_instance

/-- 第二項: 当該前受金保全措置が、前受業務保証金の供託であるときは供託物受入れの記載のある供託書の写しを、
供託委託契約の締結であるときは当該契約書の写しを添附する。 -/
@[provision "18_4/2", term "前受業務保証金の供託であるときは供託物受入れの記載のある供託書の写しを、供託委託契約の締結であるときは当該契約書の写し" en "a copy of the deposit certificate where the measure is a deposit, a copy of the contract where it is a deposit entrustment contract"]
def «添附すべき書類» (m : «第十八条の四の前受金保全措置») : «書類» :=
  match m with
  | .«前受業務保証金の供託» _ => .«供託物受入れの記載のある供託書の写し»
  | .«供託委託契約の締結» _ => .«契約書の写し»

/-- 第二項: 許可割賦販売業者が新たな前受金保全措置を講じて前項の規定による届出をする場合においては、当該
前受金保全措置が、前受業務保証金の供託であるときは供託物受入れの記載のある供託書の写しを、供託委託契約の
締結であるときは当該契約書の写しをそれぞれ同項の書面に添附しなければならない（新たな措置 m ごと。届出と
ともに、届出を受ける行政機関に対して）。 -/
@[provision "18_4/2", term "許可割賦販売業者が新たな前受金保全措置を講じて前項の規定による届出をする場合においては、当該前受金保全措置が、前受業務保証金の供託であるときは供託物受入れの記載のある供託書の写しを、供託委託契約の締結であるときは当該契約書の写しをそれぞれ同項の書面に添附しなければならない" en "where a licensed instalment seller takes a new measure to secure advance payments and makes the notification under the preceding paragraph, it shall attach to the written notification a copy of the deposit certificate or a copy of the contract, according to the measure"]
def «第二項の義務» («日» : Date) («基準日» : Date) («基準日における状況» : «第十七条».«第十七条の事実»)
    (w : «第十八条の四の事実») («許可割賦販売業者» : Ref «民法».«人») (m : «第十八条の四の前受金保全措置») :
    Option (Duty «民法».«人» «国家行政組織法».«行政機関») :=
  match «第一項の義務» «日» «基準日» «基準日における状況» w «許可割賦販売業者» with
  | some d =>
      if «当該基準日に係る措置» w «許可割賦販売業者» «基準日» m ∧
          «新たな前受金保全措置» w «許可割賦販売業者» «基準日» m then
        some d
      else none
  | none => none

/-- 第二項の義務が生じたときは、届出の書面に措置 m の書類の写し（措置が供託であるときは供託書の写し、供託委託契約であるときは契約書の写し）を添附した。 -/
@[provision "18_4/2", term "同項の書面に添附" en "attached to the written notification under that paragraph"]
def «第二項の義務を履行した» («日» : Date) («基準日» : Date) («基準日における状況» : «第十七条».«第十七条の事実»)
    (w : «第十八条の四の事実») («許可割賦販売業者» : Ref «民法».«人») (m : «第十八条の四の前受金保全措置») :
    Prop :=
  ∀ _d ∈ («第二項の義務» «日» «基準日» «基準日における状況» w «許可割賦販売業者» m).toList,
    w.«第十八条の四_書類を添附した» «許可割賦販売業者» «基準日» m = true

instance («日» «基準日» : Date) (s : «第十七条».«第十七条の事実») (w : «第十八条の四の事実»)
    (p : Ref «民法».«人») (m : «第十八条の四の前受金保全措置») :
    Decidable («第二項の義務を履行した» «日» «基準日» s w p m) := by
  unfold «第二項の義務を履行した»
  infer_instance

/-- 第二項: 当該基準日に係る新たな前受金保全措置の全て（供託と供託委託契約）について、書類を添附した。 -/
@[provision "18_4/2", term "それぞれ同項の書面に添附" en "attached each to the written notification under that paragraph (for every new measure)"]
def «第二項の義務を全て履行した» («日» : Date) («基準日» : Date)
    («基準日における状況» : «第十七条».«第十七条の事実») (w : «第十八条の四の事実»)
    («許可割賦販売業者» : Ref «民法».«人») : Prop :=
  (∀ k ∈ w.«第十八条の三_前受業務保証金の供託» «許可割賦販売業者» «基準日»,
    «第二項の義務を履行した» «日» «基準日» «基準日における状況» w «許可割賦販売業者» (.«前受業務保証金の供託» k)) ∧
  (∀ c ∈ w.«第十八条の三_締結した供託委託契約» «許可割賦販売業者» «基準日»,
    «第二項の義務を履行した» «日» «基準日» «基準日における状況» w «許可割賦販売業者» (.«供託委託契約の締結» c))

instance («日» «基準日» : Date) (s : «第十七条».«第十七条の事実») (w : «第十八条の四の事実»)
    (p : Ref «民法».«人») : Decidable («第二項の義務を全て履行した» «日» «基準日» s w p) := by
  unfold «第二項の義務を全て履行した»; infer_instance

end «第十八条の四»

end «割賦販売法»
