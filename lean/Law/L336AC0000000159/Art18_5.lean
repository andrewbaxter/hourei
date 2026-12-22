import Horei
import Law.L129AC0000000089.Persons
import Law.L336AC0000000159.Art18_3

/-!
# 割賦販売法 第十八条の五 — 前受業務保証金の取戻し・供託委託契約の解除（全部・超過額）、大臣の承認、解除の制限、反する特約の無効

* 「基準日において前受金保全措置を講じている」措置は、第十八条の三の、その基準日に係る基準額について講じた
  措置（前受業務保証金の供託・供託委託契約）のうち、講じた日が基準日以前のもの（前の基準日について講じ継続して
  いるものを含む。）。「当該前受金保全措置により…弁済に充てることができる額」は、第十八条の三の
  `«措置により充てることができる額»` を基準日について求めたもの（`«基準日において充てることができる額»`）。
* 第一項: 前受金の合計額の二分の一が営業保証金の額以下（第十八条の三の `«前受金の二分の一が営業保証金の額をこえる»`
  の否定）となつたときは、次の基準日までに、前受業務保証金の全部の取戻し又は供託委託契約の全部の解除をする
  ことができる。第二項: それ以外の場合で、充てることができる額が基準額（`«第十八条の三».«基準額»`）をこえる
  ときは、次の基準日までに、そのこえる額につき取戻し又は解除（全部又は一部）をすることができる。
  比較は第十八条の三と同じく二倍して自然数で行う（`«二倍の基準額»`。基準額が零となるときは零。「当該基準日に係る
  基準額」の語をその項とする。）。
* 「次の基準日までに」は、基準日の翌日から次の基準日（三月三十一日の次は九月三十日、九月三十日の次は翌年の
  三月三十一日）まで。
* 第二項の「そのこえる額につき」は、次の基準日までの間にした取戻しの額と解除により減る委託額の合計がこえる額
  以下であること（`«そのこえる額につき»`。二倍して比較する。参照符号化の補助の定義 `«減る額»`・`«期間内に減る額の合計»` はこれに畳み込んだ。）。
* 第六項ただし書の「第十八条の三第三項に規定する要件」は、解除後に残る契約が `«第十八条の三».«前受業務保証金供託委託契約»`
  であること（一部の解除に限る。）。第七項の特約は特約ごとの事実とする。

関係による符号化（`Horei.Relation`）:
* 許可割賦販売業者は人（`Ref «民法».«人»`）であり、第十八条の三の状況 `«第十八条の三の事実»` を拡張する
  `«第十八条の五の事実»` を判断の時の状況とする。基準日（日付）と基準日の状況（`«第十七条».«第十七条の事実»`。
  営業保証金の額を定める。）は、第十八条の三と同じく規定の引数とする。参照符号化の `«事実»`（業者の記録、基準日に
  おける状況の記録、取戻し又は解除の一覧）、`«取戻し又は解除»`・`«取戻し又は解除の内容»`（供託委託契約の記録を
  含む。）、`«特約»` の記録は廃した。
* 一の取戻し又は解除は実体（`«第十八条の五の取戻し又は解除»`）とし、業者がしたもの（すべて）、その日、取戻しか
  解除かの別、取り戻す額、解除する供託委託契約（第十八条の三の実体）、一部の解除の後に残る契約、経済産業大臣の
  承認（第三項・第五項）を受けたか、第四項の省令の定めに従うかをその事実とする。一部の解除の後に残る契約は、
  変更後の内容（委託額、第十八条の三第三項の内容であるか）を問うため、解除前の契約とは別の実体とする（全部の
  解除では none）。
* 第六項の「前受金保全措置としての供託委託契約」は、業者がその基準日に係る基準額について締結した供託委託契約
  （第十八条の三の事実）であることとする（参照符号化は問うていなかつた。）。
* 特約は実体（`«第十八条の五の特約»`）とし、第六項の規定に反するかをその事実とする。
* 第七項の参照符号化の `«第七項_特約にかかわらず解除することができない»` は第六項に反することを言い直すだけで本文に
  語がないので廃した。
* 参照符号化の `lint: allow field-is-defined 18_5/1`（第三十五条の三の四十一・四十二の「経済産業大臣の承認を受けた」は
  別の承認の定義）は、それらの条が移行されていないので今は何も報告されず、削除した。
-/


open Horei

namespace «割賦販売法»

instrument "336AC0000000159" "336AC0000000159_20250601_504AC0000000068" "法律" "割賦販売法"

namespace «第十八条の五»

/-! ## 事実 -/

/-- 取戻し又は解除の別。 -/
@[provision "18_5/2", term "取り戻し" "解除" en "recover or cancel"]
inductive «取戻し又は解除の別» where
  /-- 前受業務保証金の取戻し。 -/
  | «前受業務保証金の取戻し»
  /-- 供託委託契約の解除。 -/
  | «供託委託契約の解除»
  deriving Repr, DecidableEq
attribute [provision "18_5/3", term "前受業務保証金の取戻し" en "recovery of the advance-payment security deposit"] «割賦販売法».«第十八条の五».«取戻し又は解除の別».«前受業務保証金の取戻し»
attribute [provision "18_5/5", term "供託委託契約の解除" en "cancellation of the entrustment contract"] «割賦販売法».«第十八条の五».«取戻し又は解除の別».«供託委託契約の解除»

/-- 一の前受業務保証金の取戻し又は供託委託契約の解除。 -/
@[provision "18_5/2", term "前受業務保証金を取り戻し、又は供託委託契約の全部若しくは一部を解除" en "recover the advance-payment security deposit, or cancel all or part of the entrustment contract", entity]
structure «第十八条の五の取戻し又は解除» where
  deriving Repr, DecidableEq

/-- 第七項: 供託委託契約の一の特約。 -/
@[provision "18_5/7", term "特約" en "special agreement", entity]
structure «第十八条の五の特約» where
  deriving Repr, DecidableEq

/-- 第十八条の五の判断に必要な、許可割賦販売業者がした前受業務保証金の取戻し又は供託委託契約の解除と特約に
関する事実。第十八条の三の事実を拡張する。 -/
@[provision "18_5", situation]
structure «第十八条の五の事実» extends «第十八条の三».«第十八条の三の事実» where
  /-- その者がした前受業務保証金の取戻し又は供託委託契約の解除（すべて）。 -/
  «第十八条の五_取戻し又は解除» : Ref «民法».«人» → List (Ref «第十八条の五の取戻し又は解除»)
  /-- 取戻し又は解除の日。 -/
  «第十八条の五_取戻し又は解除の日» : Ref «第十八条の五の取戻し又は解除» → Date
  /-- 取戻し又は解除の別。 -/
  «第十八条の五_取戻し又は解除の別» : Ref «第十八条の五の取戻し又は解除» → «取戻し又は解除の別»
  /-- 前受業務保証金の取戻しであるときは、取り戻す額（円）。 -/
  «第十八条の五_取り戻す額» : Ref «第十八条の五の取戻し又は解除» → Nat
  /-- 供託委託契約の解除であるときは、解除する供託委託契約。 -/
  «第十八条の五_解除する供託委託契約» :
    Ref «第十八条の五の取戻し又は解除» → Ref «第十八条の三».«第十八条の三の供託委託契約»
  /-- 供託委託契約の一部の解除であるときは、解除の後に残る契約（変更後の内容のもの。全部の解除なら none）。 -/
  «第十八条の五_解除後の供託委託契約» :
    Ref «第十八条の五の取戻し又は解除» → Option (Ref «第十八条の三».«第十八条の三の供託委託契約»)
  /-- 第三項・第五項: 経済産業省令で定めるところにより経済産業大臣の承認を受けたか。 -/
  «第十八条の五_経済産業大臣の承認を受けた» : Ref «第十八条の五の取戻し又は解除» → Bool
  /-- 第四項: 取戻しが法務省令・経済産業省令で定めるところに従うか（委任事項）。 -/
  «第十八条の五_前受業務保証金の取戻しに関し省令で定めるところに従う» : Ref «第十八条の五の取戻し又は解除» → Bool
  /-- 第七項: その特約が供託委託契約の解除として定める（することができるものとする）取戻し又は解除。 -/
  «第十八条の五_特約が定める解除» : Ref «第十八条の五の特約» → List (Ref «第十八条の五の取戻し又は解除»)
attribute [provision "18_5/1", term "前受業務保証金の全部を取り戻し" "供託委託契約の全部を解除" en "recoveries of the advance-payment security deposit and cancellations of entrustment contracts made by the person"] «割賦販売法».«第十八条の五».«第十八条の五の事実».«第十八条の五_取戻し又は解除»
attribute [provision "18_5/1", term "取り戻し" "解除" en "date of the recovery or cancellation"] «割賦販売法».«第十八条の五».«第十八条の五の事実».«第十八条の五_取戻し又は解除の日»
attribute [provision "18_5/2", term "前受業務保証金を取り戻し" "供託委託契約の全部若しくは一部を解除" en "whether it recovers the advance-payment security deposit or cancels all or part of the entrustment contract"] «割賦販売法».«第十八条の五».«第十八条の五の事実».«第十八条の五_取戻し又は解除の別»
attribute [provision "18_5/2", term "前受業務保証金" en "advance-payment security deposit (amount recovered)"] «割賦販売法».«第十八条の五».«第十八条の五の事実».«第十八条の五_取り戻す額»
attribute [provision "18_5/2", term "供託委託契約" en "entrustment contract (cancelled)"] «割賦販売法».«第十八条の五».«第十八条の五の事実».«第十八条の五_解除する供託委託契約»
attribute [provision "18_5/6", term "なお当該供託委託契約" en "the entrustment contract as it still stands (after the partial cancellation)"] «割賦販売法».«第十八条の五».«第十八条の五の事実».«第十八条の五_解除後の供託委託契約»
attribute [provision "18_5/3", term "経済産業大臣の承認を受け" en "obtain the approval of the Minister of Economy, Trade and Industry"] «割賦販売法».«第十八条の五».«第十八条の五の事実».«第十八条の五_経済産業大臣の承認を受けた»
attribute [provision "18_5/4", term "法務省令・経済産業省令で定める" en "specified by Order of the Ministry of Justice and Order of the Ministry of Economy, Trade and Industry"] «割賦販売法».«第十八条の五».«第十八条の五の事実».«第十八条の五_前受業務保証金の取戻しに関し省令で定めるところに従う»
attribute [provision "18_5/7", term "特約" en "special agreement (the cancellations of the entrustment contract it provides for)"] «割賦販売法».«第十八条の五».«第十八条の五の事実».«第十八条の五_特約が定める解除»

/-! ## 基準日と措置の額 -/

/-- 第一項・第二項: 基準日 d の次の基準日（三月三十一日の次は九月三十日、九月三十日の次は翌年の三月三十一日）。 -/
@[provision "18_5/1", term "次の基準日" en "the next reference date"]
def «次の基準日» (d : Date) : Date :=
  if d.month = 3 then ⟨d.year, 9, 30⟩ else ⟨d.year + 1, 3, 31⟩

/-- 第一項・第二項: 基準日の翌日から次の基準日までの間（「次の基準日までに」）に「日」がある。 -/
@[provision "18_5/1", term "次の基準日までに" en "by the next reference date"]
def «次の基準日までの間» («日» : Date) («基準日» : Date) : Prop :=
  «基準日» < «日» ∧ «日» ≤ «次の基準日» «基準日»

instance («日» «基準日» : Date) : Decidable («次の基準日までの間» «日» «基準日») := by
  unfold «次の基準日までの間»; infer_instance

/-- 第一項・第二項: 基準日において前受金保全措置を講じている（その基準日に係る措置で、基準日以前に講じたものが
ある。）。 -/
@[provision "18_5/1", term "前受金保全措置を講じている" en "has taken advance-payment security measures"]
def «前受金保全措置を講じている» («基準日» : Date) (w : «第十八条の五の事実»)
    («許可割賦販売業者» : Ref «民法».«人») : Prop :=
  (∃ k ∈ w.«第十八条の三_前受業務保証金の供託» «許可割賦販売業者» «基準日», w.«第十六条_供託の日» k ≤ «基準日») ∨
  ∃ c ∈ w.«第十八条の三_締結した供託委託契約» «許可割賦販売業者» «基準日»,
    w.«第十八条の三_供託委託契約を締結した日» c ≤ «基準日»

instance («基準日» : Date) (w : «第十八条の五の事実») (p : Ref «民法».«人») :
    Decidable («前受金保全措置を講じている» «基準日» w p) := by
  unfold «前受金保全措置を講じている»; infer_instance

/-- 第二項: 基準日において当該前受金保全措置により前払式割賦販売の契約によつて生じた債務の弁済に充てることが
できる額（基準日以前に講じた措置の合計）。 -/
@[provision "18_5/2", term "当該前受金保全措置により前払式割賦販売の契約によつて生じた債務の弁済に充てることができる額" en "the amount that can be appropriated, through those advance-payment security measures, to the performance of obligations arising from contracts of prepaid instalment sale"]
def «基準日において充てることができる額» («基準日» : Date) (w : «第十八条の五の事実»)
    («許可割賦販売業者» : Ref «民法».«人») : Nat :=
  «第十八条の三».«措置により充てることができる額» «基準日» «基準日» w.«to第十八条の三の事実» «許可割賦販売業者»

/-- 第一項: 前受業務保証金の全部（基準日以前にした前受業務保証金の供託により充てた額の合計）。 -/
@[provision "18_5/1", term "前受業務保証金の全部" en "all of the advance-payment security deposit"]
def «前受業務保証金の全部の額» («基準日» : Date) (w : «第十八条の五の事実»)
    («許可割賦販売業者» : Ref «民法».«人») : Nat :=
  (((w.«第十八条の三_前受業務保証金の供託» «許可割賦販売業者» «基準日»).filter
      (fun k => decide (w.«第十六条_供託の日» k ≤ «基準日»))).map
    («第十八条の三».«前受業務保証金の供託により充てることができる額» w.«to第十八条の三の事実»)).sum

/-- 第二項: 当該基準日に係る基準額（第十八条の三の `«基準額»`）を、自然数で比較するため二倍した額（前受金の
合計額から営業保証金の額の二倍を差し引いた額。負となるときは零。）。 -/
@[provision "18_5/2", term "当該基準日に係る基準額" en "the base amount for that reference date (doubled, to compare in natural numbers)"]
def «二倍の基準額» («基準日» : Date) («基準日における状況» : «第十七条».«第十七条の事実»)
    (w : «第十八条の五の事実») («許可割賦販売業者» : Ref «民法».«人») : Nat :=
  w.«第十八条の三_前受金の合計額» «許可割賦販売業者» «基準日» -
    2 * «第十八条の三».«基準日における営業保証金の額» «基準日における状況» «許可割賦販売業者»

/-! ## 第一項 -/

/-- 第一項: 前受金保全措置を講じている許可割賦販売業者は、基準日において…前受金の合計額の二分の一に相当する
額が当該基準日における第十七条第一項に規定する営業保証金の額以下となつた。 -/
@[provision "18_5/1", term "前受金保全措置を講じている許可割賦販売業者は、基準日において前払式割賦販売の契約を締結している者から当該基準日までにその契約に係る商品の代金の全部又は一部として受領した前受金の合計額の二分の一に相当する額が当該基準日における第十七条第一項に規定する営業保証金の額以下となつたときは" en "where, for a permitted instalment seller that has taken advance-payment security measures, half of the total advance payments received by a reference date from persons with whom it has contracts of prepaid instalment sale on that date has become no more than the business security deposit under Article 17(1) on that date"]
def «第一項の要件» («基準日» : Date) («基準日における状況» : «第十七条».«第十七条の事実»)
    (w : «第十八条の五の事実») («許可割賦販売業者» : Ref «民法».«人») : Prop :=
  «割賦販売法».«許可割賦販売業者» w.«to前払式割賦販売の事実» «許可割賦販売業者» ∧
  «第十八条の三».«基準日» «基準日» ∧
  «前受金保全措置を講じている» «基準日» w «許可割賦販売業者» ∧
  ¬ «第十八条の三».«前受金の二分の一が営業保証金の額をこえる» «基準日» «基準日における状況»
    w.«to第十八条の三の事実» «許可割賦販売業者»

instance («基準日» : Date) (s : «第十七条».«第十七条の事実») (w : «第十八条の五の事実») (p : Ref «民法».«人») :
    Decidable («第一項の要件» «基準日» s w p) := by
  unfold «第一項の要件»; infer_instance

/-- 第一項: 前受業務保証金の全部の取戻し又は供託委託契約の全部の解除である。 -/
@[provision "18_5/1", term "前受業務保証金の全部を取り戻し、又は供託委託契約の全部を解除" en "recover all of the advance-payment security deposit, or cancel all of the entrustment contract"]
def «全部の取戻し又は全部の解除» («基準日» : Date) (w : «第十八条の五の事実»)
    («許可割賦販売業者» : Ref «民法».«人») («取戻し又は解除» : Ref «第十八条の五の取戻し又は解除») : Prop :=
  match w.«第十八条の五_取戻し又は解除の別» «取戻し又は解除» with
  | .«前受業務保証金の取戻し» =>
    w.«第十八条の五_取り戻す額» «取戻し又は解除» = «前受業務保証金の全部の額» «基準日» w «許可割賦販売業者»
  | .«供託委託契約の解除» => (w.«第十八条の五_解除後の供託委託契約» «取戻し又は解除»).isNone = true

instance («基準日» : Date) (w : «第十八条の五の事実») (p : Ref «民法».«人»)
    (a : Ref «第十八条の五の取戻し又は解除») : Decidable («全部の取戻し又は全部の解除» «基準日» w p a) := by
  unfold «全部の取戻し又は全部の解除»; split <;> infer_instance

/-- 第一項: 次の基準日までに、前受業務保証金の全部を取り戻し、又は供託委託契約の全部を解除することができる。
業者がした取戻し又は解除は、第一項によりすることができるものである。 -/
@[provision "18_5/1", term "前受金保全措置を講じている許可割賦販売業者は、基準日において前払式割賦販売の契約を締結している者から当該基準日までにその契約に係る商品の代金の全部又は一部として受領した前受金の合計額の二分の一に相当する額が当該基準日における第十七条第一項に規定する営業保証金の額以下となつたときは、次の基準日までに、前受業務保証金の全部を取り戻し、又は供託委託契約の全部を解除することができる" en "a permitted instalment seller that has taken advance-payment security measures may, where half of the total advance payments on a reference date has become no more than the business security deposit, recover all of the advance-payment security deposit or cancel all of the entrustment contract by the next reference date"]
def «第一項_することができる» («基準日» : Date) («基準日における状況» : «第十七条».«第十七条の事実»)
    (w : «第十八条の五の事実») («許可割賦販売業者» : Ref «民法».«人»)
    («取戻し又は解除» : Ref «第十八条の五の取戻し又は解除») : Prop :=
  «第一項の要件» «基準日» «基準日における状況» w «許可割賦販売業者» ∧
  «取戻し又は解除» ∈ w.«第十八条の五_取戻し又は解除» «許可割賦販売業者» ∧
  «次の基準日までの間» (w.«第十八条の五_取戻し又は解除の日» «取戻し又は解除») «基準日» ∧
  «全部の取戻し又は全部の解除» «基準日» w «許可割賦販売業者» «取戻し又は解除»

instance («基準日» : Date) (s : «第十七条».«第十七条の事実») (w : «第十八条の五の事実») (p : Ref «民法».«人»)
    (a : Ref «第十八条の五の取戻し又は解除») : Decidable («第一項_することができる» «基準日» s w p a) := by
  unfold «第一項_することができる»; infer_instance

/-! ## 第二項 -/

/-- 第二項: 前項に定める場合を除き、前受金保全措置を講じている許可割賦販売業者は、基準日において当該前受金
保全措置により…弁済に充てることができる額が当該基準日に係る基準額をこえることとなつた。 -/
@[provision "18_5/2", term "前項に定める場合を除き、前受金保全措置を講じている許可割賦販売業者は、基準日において当該前受金保全措置により前払式割賦販売の契約によつて生じた債務の弁済に充てることができる額が当該基準日に係る基準額をこえることとなつたときは" en "except in the case under the preceding paragraph, where, for a permitted instalment seller that has taken advance-payment security measures, the amount that can be appropriated through them on a reference date has come to exceed the base amount for that reference date"]
def «第二項の要件» («基準日» : Date) («基準日における状況» : «第十七条».«第十七条の事実»)
    (w : «第十八条の五の事実») («許可割賦販売業者» : Ref «民法».«人») : Prop :=
  ¬ «第一項の要件» «基準日» «基準日における状況» w «許可割賦販売業者» ∧
  «割賦販売法».«許可割賦販売業者» w.«to前払式割賦販売の事実» «許可割賦販売業者» ∧
  «第十八条の三».«基準日» «基準日» ∧
  «前受金保全措置を講じている» «基準日» w «許可割賦販売業者» ∧
  «二倍の基準額» «基準日» «基準日における状況» w «許可割賦販売業者» <
    2 * «基準日において充てることができる額» «基準日» w «許可割賦販売業者»

instance («基準日» : Date) (s : «第十七条».«第十七条の事実») (w : «第十八条の五の事実») (p : Ref «民法».«人») :
    Decidable («第二項の要件» «基準日» s w p) := by
  unfold «第二項の要件»; infer_instance

/-- 第二項: そのこえる額（充てることができる額から基準額を差し引いた額。要件を満たさないときは none）。 -/
@[provision "18_5/2", term "そのこえる額" en "the excess amount"]
def «第二項_こえる額» («基準日» : Date) («基準日における状況» : «第十七条».«第十七条の事実»)
    (w : «第十八条の五の事実») («許可割賦販売業者» : Ref «民法».«人») : Option Rat :=
  if «第二項の要件» «基準日» «基準日における状況» w «許可割賦販売業者» then
    some ((«基準日において充てることができる額» «基準日» w «許可割賦販売業者» : Rat) -
      «第十八条の三».«基準額» «基準日» «基準日における状況» w.«to第十八条の三の事実» «許可割賦販売業者»)
  else none

/-- 第二項: そのこえる額につき（業者が次の基準日までの間にした取戻しの額と解除により減る委託額の合計が、こえる額
（充てることができる額から基準額を差し引いた額）以下である。）。 -/
@[provision "18_5/2", term "そのこえる額につき" en "for the excess amount"]
def «そのこえる額につき» («基準日» : Date) («基準日における状況» : «第十七条».«第十七条の事実»)
    (w : «第十八条の五の事実») («許可割賦販売業者» : Ref «民法».«人») : Prop :=
  2 * (((w.«第十八条の五_取戻し又は解除» «許可割賦販売業者»).filter
      (fun a => decide («次の基準日までの間» (w.«第十八条の五_取戻し又は解除の日» a) «基準日»))).map
    (fun a => if w.«第十八条の五_取戻し又は解除の別» a = .«前受業務保証金の取戻し» then
        w.«第十八条の五_取り戻す額» a
      else
        w.«第十八条の三_委託額» (w.«第十八条の五_解除する供託委託契約» a) -
          ((w.«第十八条の五_解除後の供託委託契約» a).map w.«第十八条の三_委託額»).getD 0)).sum +
      «二倍の基準額» «基準日» «基準日における状況» w «許可割賦販売業者» ≤
    2 * «基準日において充てることができる額» «基準日» w «許可割賦販売業者»

instance («基準日» : Date) (s : «第十七条».«第十七条の事実») (w : «第十八条の五の事実») (p : Ref «民法».«人») :
    Decidable («そのこえる額につき» «基準日» s w p) := by
  unfold «そのこえる額につき»; infer_instance

/-- 第二項: 次の基準日までに、そのこえる額につき、前受業務保証金を取り戻し、又は供託委託契約の全部若しくは一部を
解除することができる。業者がした取戻し又は解除は、第二項によりすることができるものである。 -/
@[provision "18_5/2", term "前項に定める場合を除き、前受金保全措置を講じている許可割賦販売業者は、基準日において当該前受金保全措置により前払式割賦販売の契約によつて生じた債務の弁済に充てることができる額が当該基準日に係る基準額をこえることとなつたときは、次の基準日までに、そのこえる額につき、前受業務保証金を取り戻し、又は供託委託契約の全部若しくは一部を解除することができる" en "except in the case under the preceding paragraph, a permitted instalment seller whose appropriable amount on a reference date has come to exceed the base amount may, by the next reference date and for the excess amount, recover the advance-payment security deposit or cancel all or part of the entrustment contract"]
def «第二項_することができる» («基準日» : Date) («基準日における状況» : «第十七条».«第十七条の事実»)
    (w : «第十八条の五の事実») («許可割賦販売業者» : Ref «民法».«人»)
    («取戻し又は解除» : Ref «第十八条の五の取戻し又は解除») : Prop :=
  «第二項の要件» «基準日» «基準日における状況» w «許可割賦販売業者» ∧
  «取戻し又は解除» ∈ w.«第十八条の五_取戻し又は解除» «許可割賦販売業者» ∧
  «次の基準日までの間» (w.«第十八条の五_取戻し又は解除の日» «取戻し又は解除») «基準日» ∧
  «そのこえる額につき» «基準日» «基準日における状況» w «許可割賦販売業者»

instance («基準日» : Date) (s : «第十七条».«第十七条の事実») (w : «第十八条の五の事実») (p : Ref «民法».«人»)
    (a : Ref «第十八条の五の取戻し又は解除») : Decidable («第二項_することができる» «基準日» s w p a) := by
  unfold «第二項_することができる»; infer_instance

/-- 第一項又は第二項の規定によるものである。 -/
@[provision "18_5/3", term "前二項の規定による" en "under the preceding two paragraphs"]
def «前二項の規定による» («基準日» : Date) («基準日における状況» : «第十七条».«第十七条の事実»)
    (w : «第十八条の五の事実») («許可割賦販売業者» : Ref «民法».«人»)
    («取戻し又は解除» : Ref «第十八条の五の取戻し又は解除») : Prop :=
  «第一項_することができる» «基準日» «基準日における状況» w «許可割賦販売業者» «取戻し又は解除» ∨
  «第二項_することができる» «基準日» «基準日における状況» w «許可割賦販売業者» «取戻し又は解除»

instance («基準日» : Date) (s : «第十七条».«第十七条の事実») (w : «第十八条の五の事実») (p : Ref «民法».«人»)
    (a : Ref «第十八条の五の取戻し又は解除») : Decidable («前二項の規定による» «基準日» s w p a) := by
  unfold «前二項の規定による»; infer_instance

/-! ## 第三項・第四項（取戻し） -/

/-- 第四項: 前項に定めるもののほか、第一項又は第二項の規定による前受業務保証金の取戻しに関し必要な事項は、
法務省令・経済産業省令で定める（委任事項）。 -/
@[provision "18_5/4", term "前受業務保証金の取戻しに関し必要な事項" en "matters necessary for the recovery of the advance-payment security deposit" status "delegated"]
def «第四項_省令で定めるところに従う» (w : «第十八条の五の事実»)
    («取戻し又は解除» : Ref «第十八条の五の取戻し又は解除») : Prop :=
  w.«第十八条の五_前受業務保証金の取戻しに関し省令で定めるところに従う» «取戻し又は解除» = true

instance (w : «第十八条の五の事実») (a : Ref «第十八条の五の取戻し又は解除») :
    Decidable («第四項_省令で定めるところに従う» w a) := by
  unfold «第四項_省令で定めるところに従う»; infer_instance

/-- 第四項: 第一項又は第二項の規定による前受業務保証金の取戻しであるときは、法務省令・経済産業省令で定めるところに
従う。 -/
@[provision "18_5/4", term "前項に定めるもののほか、第一項又は第二項の規定による前受業務保証金の取戻しに関し必要な事項は、法務省令・経済産業省令で定める" en "beyond what the preceding paragraph provides, matters necessary for the recovery of the advance-payment security deposit under paragraph (1) or (2) are specified by Order of the Ministry of Justice and Order of the Ministry of Economy, Trade and Industry"]
def «第四項_取戻しが省令に従う» («基準日» : Date) («基準日における状況» : «第十七条».«第十七条の事実»)
    (w : «第十八条の五の事実») («許可割賦販売業者» : Ref «民法».«人»)
    («取戻し又は解除» : Ref «第十八条の五の取戻し又は解除») : Prop :=
  «前二項の規定による» «基準日» «基準日における状況» w «許可割賦販売業者» «取戻し又は解除» →
    «第四項_省令で定めるところに従う» w «取戻し又は解除»

instance («基準日» : Date) (s : «第十七条».«第十七条の事実») (w : «第十八条の五の事実») (p : Ref «民法».«人»)
    (a : Ref «第十八条の五の取戻し又は解除») : Decidable («第四項_取戻しが省令に従う» «基準日» s w p a) := by
  unfold «第四項_取戻しが省令に従う»; infer_instance

/-- 第三項: 前二項の規定による前受業務保証金の取戻しは、経済産業省令で定めるところにより、経済産業大臣の承認を
受けなければ、することができない（第四項の省令の定めにも従う。）。前受業務保証金の取戻しをすることができる。 -/
@[provision "18_5/3", term "前二項の規定による前受業務保証金の取戻しは、経済産業省令で定めるところにより、経済産業大臣の承認を受けなければ、することができない" en "a recovery of the advance-payment security deposit under the preceding two paragraphs may not be made without the approval of the Minister of Economy, Trade and Industry, as specified by Order of the Ministry of Economy, Trade and Industry"]
def «第三項_取戻しをすることができる» («基準日» : Date) («基準日における状況» : «第十七条».«第十七条の事実»)
    (w : «第十八条の五の事実») («許可割賦販売業者» : Ref «民法».«人»)
    («取戻し又は解除» : Ref «第十八条の五の取戻し又は解除») : Prop :=
  w.«第十八条の五_取戻し又は解除の別» «取戻し又は解除» = .«前受業務保証金の取戻し» ∧
  «前二項の規定による» «基準日» «基準日における状況» w «許可割賦販売業者» «取戻し又は解除» ∧
  w.«第十八条の五_経済産業大臣の承認を受けた» «取戻し又は解除» = true ∧
  «第四項_取戻しが省令に従う» «基準日» «基準日における状況» w «許可割賦販売業者» «取戻し又は解除»

instance («基準日» : Date) (s : «第十七条».«第十七条の事実») (w : «第十八条の五の事実») (p : Ref «民法».«人»)
    (a : Ref «第十八条の五の取戻し又は解除») : Decidable («第三項_取戻しをすることができる» «基準日» s w p a) := by
  unfold «第三項_取戻しをすることができる»; infer_instance

/-! ## 第五項〜第七項（解除） -/

/-- 第五項: 第一項又は第二項の規定による供託委託契約の解除は、経済産業省令で定めるところにより、経済産業大臣の
承認を受けなければ、その効力を生じない。前二項の規定による解除が効力を生ずる。 -/
@[provision "18_5/5", term "第一項又は第二項の規定による供託委託契約の解除は、経済産業省令で定めるところにより、経済産業大臣の承認を受けなければ、その効力を生じない" en "a cancellation of the entrustment contract under paragraph (1) or (2) does not take effect without the approval of the Minister of Economy, Trade and Industry, as specified by Order of the Ministry of Economy, Trade and Industry"]
def «第五項_解除が効力を生ずる» («基準日» : Date) («基準日における状況» : «第十七条».«第十七条の事実»)
    (w : «第十八条の五の事実») («許可割賦販売業者» : Ref «民法».«人»)
    («取戻し又は解除» : Ref «第十八条の五の取戻し又は解除») : Prop :=
  w.«第十八条の五_取戻し又は解除の別» «取戻し又は解除» = .«供託委託契約の解除» ∧
  «前二項の規定による» «基準日» «基準日における状況» w «許可割賦販売業者» «取戻し又は解除» ∧
  w.«第十八条の五_経済産業大臣の承認を受けた» «取戻し又は解除» = true

instance («基準日» : Date) (s : «第十七条».«第十七条の事実») (w : «第十八条の五の事実») (p : Ref «民法».«人»)
    (a : Ref «第十八条の五の取戻し又は解除») : Decidable («第五項_解除が効力を生ずる» «基準日» s w p a) := by
  unfold «第五項_解除が効力を生ずる»; infer_instance

/-- 第六項ただし書: 当該供託委託契約の一部を解除した場合において、なお当該供託委託契約が第十八条の三第三項に
規定する要件を満たすものである。 -/
@[provision "18_5/6", term "ただし、当該供託委託契約の一部を解除した場合において、なお当該供託委託契約が第十八条の三第三項に規定する要件を満たすものであるときは、この限りでない" en "provided that this does not apply where, after part of the entrustment contract is cancelled, the contract still meets the requirements under Article 18-3(3)"]
def «第六項ただし書» (w : «第十八条の五の事実») («取戻し又は解除» : Ref «第十八条の五の取戻し又は解除») : Prop :=
  match w.«第十八条の五_解除後の供託委託契約» «取戻し又は解除» with
  | some r => «第十八条の三».«前受業務保証金供託委託契約» w.«to第十八条の三の事実» r
  | none => False

instance (w : «第十八条の五の事実») (a : Ref «第十八条の五の取戻し又は解除») : Decidable («第六項ただし書» w a) := by
  unfold «第六項ただし書»; split <;> infer_instance

/-- 第六項: 供託委託契約の解除で、第一項又は第二項の規定による場合でなく、ただし書にも当たらないもの（業者の供託委託
契約を解除するものであつて、解除することができないもの）。 -/
@[provision "18_5/6", term "その全部又は一部を解除することができない" en "may not be cancelled in whole or in part (the cancellation is one that may not be made)"]
def «第六項_解除することができない» («基準日» : Date) («基準日における状況» : «第十七条».«第十七条の事実»)
    (w : «第十八条の五の事実») («許可割賦販売業者» : Ref «民法».«人»)
    («取戻し又は解除» : Ref «第十八条の五の取戻し又は解除») : Prop :=
  «割賦販売法».«許可割賦販売業者» w.«to前払式割賦販売の事実» «許可割賦販売業者» ∧
  w.«第十八条の五_取戻し又は解除の別» «取戻し又は解除» = .«供託委託契約の解除» ∧
  w.«第十八条の五_解除する供託委託契約» «取戻し又は解除» ∈
    w.«第十八条の三_締結した供託委託契約» «許可割賦販売業者» «基準日» ∧
  ¬ «前二項の規定による» «基準日» «基準日における状況» w «許可割賦販売業者» «取戻し又は解除» ∧
  ¬ «第六項ただし書» w «取戻し又は解除»

instance («基準日» : Date) (s : «第十七条».«第十七条の事実») (w : «第十八条の五の事実») (p : Ref «民法».«人»)
    (a : Ref «第十八条の五の取戻し又は解除») : Decidable («第六項_解除することができない» «基準日» s w p a) := by
  unfold «第六項_解除することができない»; infer_instance

/-- 第六項: 前受金保全措置としての供託委託契約は、第一項又は第二項の規定による場合のほか、その全部又は一部を解除
することができない。ただし、一部を解除した場合においてなお第十八条の三第三項の要件を満たすときは、この限りでない。
業者がした解除は第六項に反する。 -/
@[provision "18_5/6", term "前受金保全措置としての供託委託契約は、第一項又は第二項の規定による場合のほか、その全部又は一部を解除することができない" en "an entrustment contract as an advance-payment security measure may not be cancelled in whole or in part except under paragraph (1) or (2); provided that this does not apply where, after a partial cancellation, the contract still meets the requirements under Article 18-3(3)"]
def «第六項に反する» («基準日» : Date) («基準日における状況» : «第十七条».«第十七条の事実»)
    (w : «第十八条の五の事実») («許可割賦販売業者» : Ref «民法».«人»)
    («取戻し又は解除» : Ref «第十八条の五の取戻し又は解除») : Prop :=
  «取戻し又は解除» ∈ w.«第十八条の五_取戻し又は解除» «許可割賦販売業者» ∧
  «第六項_解除することができない» «基準日» «基準日における状況» w «許可割賦販売業者» «取戻し又は解除»

instance («基準日» : Date) (s : «第十七条».«第十七条の事実») (w : «第十八条の五の事実») (p : Ref «民法».«人»)
    (a : Ref «第十八条の五の取戻し又は解除») : Decidable («第六項に反する» «基準日» s w p a) := by
  unfold «第六項に反する»; infer_instance

/-- 第七項: 前項の規定に反する特約は、無効とする（その特約が定める解除のうちに、前項により解除することができない
ものがある。）。 -/
@[provision "18_5/7", term "前項の規定に反する特約は、無効とする" en "a special agreement contrary to the provisions of the preceding paragraph is void"]
def «第七項_無効である» («基準日» : Date) («基準日における状況» : «第十七条».«第十七条の事実»)
    (w : «第十八条の五の事実») («許可割賦販売業者» : Ref «民法».«人») («特約» : Ref «第十八条の五の特約») : Prop :=
  ∃ a ∈ w.«第十八条の五_特約が定める解除» «特約»,
    «第六項_解除することができない» «基準日» «基準日における状況» w «許可割賦販売業者» a

instance («基準日» : Date) (s : «第十七条».«第十七条の事実») (w : «第十八条の五の事実») (p : Ref «民法».«人»)
    (k : Ref «第十八条の五の特約») : Decidable («第七項_無効である» «基準日» s w p k) := by
  unfold «第七項_無効である»; infer_instance

end «第十八条の五»

end «割賦販売法»
