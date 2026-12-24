import Horei
import Law.L129AC0000000089.Persons
import Law.L129AC0000000089.Art141

/-!
# 刑法 — 刑（第五条、第八条、第九条、第十条、第三十四条の二）

Many provisions of other instruments disqualify a person who has been sentenced
(「拘禁刑以上の刑に処せられ、その執行を終わり、又は執行を受けることがなくなつた日から五年を経過しない者」,
「この法律…の規定に違反し、罰金の刑に処せられ…」). This module encodes the provisions of 刑法 (pinned snapshot
140AC0000000045_20260521_507AC0000000039) that state what those borrowing provisions rely on, so every instrument
asks the same facts once:

* 第九条 — the kinds of punishment (主刑・付加刑); 第十条 — their order (which decides 「拘禁刑以上」「罰金以上」);
* 第三十四条の二 — a person 刑に処せられ, the sentence's 執行を終わり又はその執行の免除を得た day, and the lapse of
  the sentence; 「執行を受けることがなくなつた」 of the borrowing laws is 「その執行の免除を得た」 here (時効による
  執行の免除, 第三十一条・第三十二条; 恩赦による刑の執行の免除);
* 第五条 — a sentence pronounced abroad (外国において言い渡された刑);
* 第八条 — the application of this Part to crimes under other laws (他の法令の罪): the laws and their provisions are
  entities named by `named%` (`named% "銀行法"`, `named% "刑法第二百四条"`).

`«刑の事実»` bundles the facts of these provisions; a borrowing instrument's situation `extends` it. The field names
kept from the earlier placeholder (`«刑の執行を終わり又は執行を受けることがなくなつた日»`, `«外国の法令による刑である»`)
are the borrowing laws' words; their terms are this law's wording.
-/

open Horei

namespace «刑法»

instrument "140AC0000000045" "140AC0000000045_20260521_507AC0000000039" "法律" "刑法"

/-! ## 第九条（刑の種類） -/

/-- 第九条: 刑の種類。死刑、拘禁刑、罰金、拘留及び科料を主刑とし、没収を付加刑とする。 -/
@[provision "9/1", term "死刑、拘禁刑、罰金、拘留及び科料を主刑とし、没収を付加刑とする" en "the death penalty, imprisonment, fine, misdemeanour detention and petty fine are principal punishments, and confiscation is a supplementary punishment"]
inductive «刑の種類» where
  | «死刑»
  | «拘禁刑»
  | «罰金»
  | «拘留»
  | «科料»
  | «没収»
  deriving Repr, DecidableEq
attribute [provision "9/1", term "死刑" en "death penalty"] «刑法».«刑の種類».«死刑»
attribute [provision "9/1", term "拘禁刑" en "imprisonment"] «刑法».«刑の種類».«拘禁刑»
attribute [provision "9/1", term "罰金" en "fine"] «刑法».«刑の種類».«罰金»
attribute [provision "9/1", term "拘留" en "misdemeanour detention"] «刑法».«刑の種類».«拘留»
attribute [provision "9/1", term "科料" en "petty fine"] «刑法».«刑の種類».«科料»
attribute [provision "9/1", term "没収" en "confiscation"] «刑法».«刑の種類».«没収»

/-- 第九条: 主刑（死刑、拘禁刑、罰金、拘留及び科料）である。 -/
@[provision "9/1", term "死刑、拘禁刑、罰金、拘留及び科料を主刑と" en "the death penalty, imprisonment, fine, misdemeanour detention and petty fine are principal punishments"]
def «主刑» (k : «刑の種類») : Prop :=
  k ∈ [.«死刑», .«拘禁刑», .«罰金», .«拘留», .«科料»]

instance (k : «刑の種類») : Decidable («主刑» k) := by unfold «主刑»; infer_instance

/-- 第九条: 付加刑（没収）である。 -/
@[provision "9/1", term "没収を付加刑と" en "confiscation is a supplementary punishment"]
def «付加刑» (k : «刑の種類») : Prop := k = .«没収»

instance (k : «刑の種類») : Decidable («付加刑» k) := by unfold «付加刑»; infer_instance

/-- 刑（ある者が処せられた一の刑。外国において言い渡された刑を含む。第三十四条の二第一項「刑の言渡し」の刑。）。 -/
@[provision "34_2/1", entity, term "刑" context "刑の言渡しは、効力を失う" en "sentence (punishment)"]
structure «刑» where
  deriving Repr, DecidableEq

/-- 第九条の事実。 -/
@[provision "9", situation]
structure «刑法第九条の事実» where
  /-- その刑の種類（外国において言い渡された刑は、これに相当する刑の種類）。 -/
  «刑の種類» : Ref «刑» → «刑の種類»

/-! ## 第十条（刑の軽重） -/

/-- 第十条の事実。長期・短期は月数、多額・寡額は円で問う（その刑にないものは none）。 -/
@[provision "10", situation]
structure «刑法第十条の事実» where
  /-- 第二項: その刑の長期（月数。長期のない刑は none）。 -/
  «長期» : Ref «刑» → Option Nat
  /-- 第二項: その刑の多額（円。多額のない刑は none）。 -/
  «多額» : Ref «刑» → Option Nat
  /-- 第二項: その刑の短期（月数。短期のない刑は none）。 -/
  «短期» : Ref «刑» → Option Nat
  /-- 第二項: その刑の寡額（円。寡額のない刑は none）。 -/
  «寡額» : Ref «刑» → Option Nat
  /-- 第三項: 犯情によって前の刑を後の刑より重いと定めるか。 -/
  «犯情によって重い» : Ref «刑» → Ref «刑» → Bool
attribute [provision "10/2", term "長期" context "長期の長いもの" en "maximum term"] «刑法».«刑法第十条の事実».«長期»
attribute [provision "10/2", term "多額" context "多額の多いもの" en "maximum amount"] «刑法».«刑法第十条の事実».«多額»
attribute [provision "10/2", term "短期" en "minimum term"] «刑法».«刑法第十条の事実».«短期»
attribute [provision "10/2", term "寡額" en "minimum amount"] «刑法».«刑法第十条の事実».«寡額»
attribute [provision "10/3", term "犯情によってその軽重を定める" en "their relative weight is determined by the circumstances of the crime" status "open"] «刑法».«刑法第十条の事実».«犯情によって重い»

/-- 第一項: 前条に規定する順序（死刑、拘禁刑、罰金、拘留、科料の順。没収は主刑でない。）。 -/
@[provision "10/1", term "前条に規定する順序" en "the order provided in the preceding Article"]
def «前条に規定する順序» (k : «刑の種類») : Nat :=
  match k with
  | .«死刑» => 1
  | .«拘禁刑» => 2
  | .«罰金» => 3
  | .«拘留» => 4
  | .«科料» => 5
  | .«没収» => 6

/-- 第一項: 主刑の軽重は、前条に規定する順序による。前の主刑が後の主刑より重い。 -/
@[provision "10/1", term "主刑の軽重は、前条に規定する順序による" en "the relative weight of principal punishments follows the order provided in the preceding Article"]
def «主刑がより重い» (a b : «刑の種類») : Prop :=
  «主刑» a ∧ «主刑» b ∧ «前条に規定する順序» a < «前条に規定する順序» b

instance (a b : «刑の種類») : Decidable («主刑がより重い» a b) := by unfold «主刑がより重い»; infer_instance

/-! ## 第三十四条の二（刑の消滅） -/

/-- 第三十四条の二の事実。 -/
@[provision "34_2", situation]
structure «刑法第三十四条の二の事実» where
  /-- 第一項: その者が処せられた刑（挙げたものがすべてである。外国において言い渡された刑を含む。）。 -/
  «処せられた刑» : Ref «民法».«人» → List (Ref «刑»)
  /-- 第一項: その刑に処せられた日（刑の言渡しが確定した日）。 -/
  «処せられた日» : Ref «刑» → Date
  /-- 第一項: その刑の執行を終わり、又はその執行の免除を得た日（まだであれば none）。借用する法令の「執行を受ける
  ことがなくなつた日」。 -/
  «刑の執行を終わり又は執行を受けることがなくなつた日» : Ref «刑» → Option Date
  /-- 第二項: その者が刑の免除の言渡しを受けたか。 -/
  «刑の免除の言渡しを受けた» : Ref «民法».«人» → Bool
  /-- 第二項: その者の受けた刑の免除の言渡しが確定した日（確定していなければ none）。 -/
  «その言渡しが確定した日» : Ref «民法».«人» → Option Date
attribute [provision "34_2/1", term "処せられ" context "罰金以上の刑に処せられないで十年" en "sentenced to"] «刑法».«刑法第三十四条の二の事実».«処せられた刑»
attribute [provision "34_2/1", term "処せられ" context "罰金以上の刑に処せられないで五年" en "sentenced to (date)"] «刑法».«刑法第三十四条の二の事実».«処せられた日»
attribute [provision "34_2/1", term "執行を終わり又はその執行の免除を得た" context "拘禁刑以上の刑の執行を終わり又はその執行の免除を得た者" en "completed the execution of the sentence or was granted remission of its execution"] «刑法».«刑法第三十四条の二の事実».«刑の執行を終わり又は執行を受けることがなくなつた日»
attribute [provision "34_2/2", term "刑の免除の言渡しを受けた" en "received a judgment of remission of punishment"] «刑法».«刑法第三十四条の二の事実».«刑の免除の言渡しを受けた»
attribute [provision "34_2/2", term "その言渡しが確定した" en "that judgment became final"] «刑法».«刑法第三十四条の二の事実».«その言渡しが確定した日»

/-! ## 第五条（外国判決の効力） -/

/-- 第五条の事実。 -/
@[provision "5", situation]
structure «刑法第五条の事実» where
  /-- その者が外国において確定裁判を受けたか。 -/
  «外国において確定裁判を受けた» : Ref «民法».«人» → Bool
  /-- その刑が外国において言い渡された刑（外国の法令による刑）であるか。 -/
  «外国の法令による刑である» : Ref «刑» → Bool
  /-- その刑（外国において言い渡された刑）の全部又は一部の執行を受けたか。 -/
  «全部又は一部の執行を受けた» : Ref «刑» → Bool
attribute [provision "5/1", term "外国において確定裁判を受けた" en "received a final judgment in a foreign country"] «刑法».«刑法第五条の事実».«外国において確定裁判を受けた»
attribute [provision "5/1", term "外国において言い渡された刑" en "sentence pronounced in a foreign country"] «刑法».«刑法第五条の事実».«外国の法令による刑である»
attribute [provision "5/1", term "全部又は一部の執行を受けた" en "has undergone all or part of the execution"] «刑法».«刑法第五条の事実».«全部又は一部の執行を受けた»

/-! ## 第八条（他の法令の罪に対する適用） -/

/-- 法令（`named% "<法令名>"`）。 -/
@[provision "8/1", entity, term "法令" context "他の法令の罪" en "law or regulation"]
structure «法令» where
  deriving Repr, DecidableEq

/-- 法令の規定（`named% "<法令名><条項>"`）。 -/
@[provision "8/1", entity, term "規定" context "特別の規定" en "provision of a law or regulation"]
structure «法令の規定» where
  deriving Repr, DecidableEq

/-- 第八条の事実。 -/
@[provision "8", situation]
structure «刑法第八条の事実» where
  /-- その刑に係る罪の規定（違反した法令の規定。挙げたものがすべてである。）。 -/
  «違反した規定» : Ref «刑» → List (Ref «法令の規定»)
  /-- その規定（罪）の属する法令。 -/
  «規定の属する法令» : Ref «法令の規定» → Ref «法令»
  /-- その法令にこの編の規定の適用を排する特別の規定があるか。 -/
  «その法令に特別の規定がある» : Ref «法令» → Bool
attribute [provision "8/1", term "罪" context "他の法令の罪" en "crime (the provision violated)"] «刑法».«刑法第八条の事実».«違反した規定»
attribute [provision "8/1", term "法令の罪" en "the law whose crime it is"] «刑法».«刑法第八条の事実».«規定の属する法令»
attribute [provision "8/1", term "その法令に特別の規定がある" en "that law has special provisions"] «刑法».«刑法第八条の事実».«その法令に特別の規定がある»

/-! ## 刑の事実（共有の束） -/

/-- 刑に関する事実（第五条、第八条、第九条、第十条、第三十四条の二）。借用する法令の状況はこれを `extends` する。 -/
@[provision "9", situation]
structure «刑の事実» extends «刑法第九条の事実», «刑法第十条の事実», «刑法第三十四条の二の事実», «刑法第五条の事実»,
    «刑法第八条の事実»

/-! ## 第十条第二項・第三項 -/

/-- 第二項: 同種の刑は、長期の長いもの又は多額の多いものを重い刑とし、長期又は多額が同じであるときは、短期の長いもの
又は寡額の多いものを重い刑とする。前の刑が後の刑より重い。 -/
@[provision "10/2", term "同種の刑は、長期の長いもの又は多額の多いものを重い刑とし、長期又は多額が同じであるときは、短期の長いもの又は寡額の多いものを重い刑とする" en "between punishments of the same kind, the one with the longer maximum term or the larger maximum amount is the heavier; when the maximum terms or amounts are equal, the one with the longer minimum term or the larger minimum amount is the heavier"]
def «同種の刑がより重い» (w : «刑の事実») (a b : Ref «刑») : Prop :=
  w.«刑の種類» a = w.«刑の種類» b ∧
  ((∃ x ∈ (w.«長期» a).toList, ∃ y ∈ (w.«長期» b).toList, y < x) ∨
   (∃ x ∈ (w.«多額» a).toList, ∃ y ∈ (w.«多額» b).toList, y < x) ∨
   ((∀ x ∈ (w.«長期» a).toList, ∀ y ∈ (w.«長期» b).toList, x = y) ∧
    (∀ x ∈ (w.«多額» a).toList, ∀ y ∈ (w.«多額» b).toList, x = y) ∧
    ((∃ x ∈ (w.«短期» a).toList, ∃ y ∈ (w.«短期» b).toList, y < x) ∨
     (∃ x ∈ (w.«寡額» a).toList, ∃ y ∈ (w.«寡額» b).toList, y < x))))

instance (w : «刑の事実») (a b : Ref «刑») : Decidable («同種の刑がより重い» w a b) := by
  unfold «同種の刑がより重い»; infer_instance

/-- 第三項: 二個以上の死刑又は長期若しくは多額及び短期若しくは寡額が同じである同種の刑は、犯情によってその軽重を
定める。前の刑が後の刑より犯情によって重い。 -/
@[provision "10/3", term "二個以上の死刑又は長期若しくは多額及び短期若しくは寡額が同じである同種の刑は、犯情によってその軽重を定める" en "between two or more death penalties, or punishments of the same kind whose maximum and minimum terms or amounts are equal, the relative weight is determined by the circumstances of the crime"]
def «犯情によってより重い» (w : «刑の事実») (a b : Ref «刑») : Prop :=
  w.«刑の種類» a = w.«刑の種類» b ∧
  (w.«刑の種類» a = .«死刑» ∨
   ((∀ x ∈ (w.«長期» a).toList, ∀ y ∈ (w.«長期» b).toList, x = y) ∧
    (∀ x ∈ (w.«多額» a).toList, ∀ y ∈ (w.«多額» b).toList, x = y) ∧
    (∀ x ∈ (w.«短期» a).toList, ∀ y ∈ (w.«短期» b).toList, x = y) ∧
    (∀ x ∈ (w.«寡額» a).toList, ∀ y ∈ (w.«寡額» b).toList, x = y))) ∧
  w.«犯情によって重い» a b = true

instance (w : «刑の事実») (a b : Ref «刑») : Decidable («犯情によってより重い» w a b) := by
  unfold «犯情によってより重い»; infer_instance

/-! ## 第三十四条の二の規律 -/

/-- 第一項: 拘禁刑以上の刑（死刑又は拘禁刑。第十条第一項の順序による。）である。 -/
@[provision "34_2/1", term "拘禁刑以上の刑" en "imprisonment or a heavier punishment"]
def «拘禁刑以上の刑である» (w : «刑の事実») (k : Ref «刑») : Prop :=
  w.«刑の種類» k = .«拘禁刑» ∨ «主刑がより重い» (w.«刑の種類» k) .«拘禁刑»

instance (w : «刑の事実») (k : Ref «刑») : Decidable («拘禁刑以上の刑である» w k) := by
  unfold «拘禁刑以上の刑である»; infer_instance

/-- 第一項: 罰金以上の刑（死刑、拘禁刑又は罰金）である。 -/
@[provision "34_2/1", term "罰金以上の刑" context "罰金以上の刑に処せられないで十年" en "a fine or a heavier punishment"]
def «罰金以上の刑である» (w : «刑の事実») (k : Ref «刑») : Prop :=
  w.«刑の種類» k = .«罰金» ∨ «主刑がより重い» (w.«刑の種類» k) .«罰金»

instance (w : «刑の事実») (k : Ref «刑») : Decidable («罰金以上の刑である» w k) := by
  unfold «罰金以上の刑である»; infer_instance

/-- 第一項: 罰金以下の刑（罰金、拘留又は科料）である。 -/
@[provision "34_2/1", term "罰金以下の刑" en "a fine or a lighter punishment"]
def «罰金以下の刑である» (w : «刑の事実») (k : Ref «刑») : Prop :=
  w.«刑の種類» k = .«罰金» ∨ «主刑がより重い» .«罰金» (w.«刑の種類» k)

instance (w : «刑の事実») (k : Ref «刑») : Decidable («罰金以下の刑である» w k) := by
  unfold «罰金以下の刑である»; infer_instance

/-- 第一項: その者が、起算の日（執行を終わり又はその執行の免除を得た日）から罰金以上の刑に処せられないで十年を経過
した（判断の日において）。期間の計算は民法第百四十条〜第百四十三条による。 -/
@[provision "34_2/1", term "罰金以上の刑に処せられないで十年を経過した" en "ten years have passed without being sentenced to a fine or a heavier punishment"]
def «罰金以上の刑に処せられないで十年を経過した» (w : «刑の事実») («判断の日» : Date) («者» : Ref «民法».«人»)
    («起算の日» : Date) : Prop :=
  «民法».«期間が満了した» { «期間» := .years 10, «期間の初日» := «起算の日», «午前零時から始まる» := false } «判断の日» ∧
  ¬ ∃ k ∈ w.«処せられた刑» «者», «罰金以上の刑である» w k ∧ «起算の日» < w.«処せられた日» k ∧
    w.«処せられた日» k ≤ «民法».«期間の末日» { «期間» := .years 10, «期間の初日» := «起算の日», «午前零時から始まる» := false }

instance (w : «刑の事実») (d : Date) (p : Ref «民法».«人») (e : Date) :
    Decidable («罰金以上の刑に処せられないで十年を経過した» w d p e) := by
  unfold «罰金以上の刑に処せられないで十年を経過した»; infer_instance

/-- 第一項後段: その者が、起算の日から罰金以上の刑に処せられないで五年を経過した（判断の日において）。 -/
@[provision "34_2/1", term "罰金以上の刑に処せられないで五年を経過した" en "five years have passed without being sentenced to a fine or a heavier punishment"]
def «罰金以上の刑に処せられないで五年を経過した» (w : «刑の事実») («判断の日» : Date) («者» : Ref «民法».«人»)
    («起算の日» : Date) : Prop :=
  «民法».«期間が満了した» { «期間» := .years 5, «期間の初日» := «起算の日», «午前零時から始まる» := false } «判断の日» ∧
  ¬ ∃ k ∈ w.«処せられた刑» «者», «罰金以上の刑である» w k ∧ «起算の日» < w.«処せられた日» k ∧
    w.«処せられた日» k ≤ «民法».«期間の末日» { «期間» := .years 5, «期間の初日» := «起算の日», «午前零時から始まる» := false }

instance (w : «刑の事実») (d : Date) (p : Ref «民法».«人») (e : Date) :
    Decidable («罰金以上の刑に処せられないで五年を経過した» w d p e) := by
  unfold «罰金以上の刑に処せられないで五年を経過した»; infer_instance

/-- 第一項: その者の刑の言渡しが効力を失った（判断の日において）。拘禁刑以上の刑はその執行を終わり又はその執行の免除
を得た日から罰金以上の刑に処せられないで十年、罰金以下の刑は同じく五年を経過したとき。 -/
@[provision "34_2/1", term "拘禁刑以上の刑の執行を終わり又はその執行の免除を得た者が罰金以上の刑に処せられないで十年を経過したときは、刑の言渡しは、効力を失う。罰金以下の刑の執行を終わり又はその執行の免除を得た者が罰金以上の刑に処せられないで五年を経過したときも、同様とする" en "when a person who has completed the execution of imprisonment or a heavier punishment, or has been granted remission of its execution, passes ten years without being sentenced to a fine or a heavier punishment, the sentence ceases to have effect; the same applies to a fine or a lighter punishment after five years"]
def «刑の言渡しは効力を失う» (w : «刑の事実») («判断の日» : Date) («者» : Ref «民法».«人») (k : Ref «刑») : Prop :=
  k ∈ w.«処せられた刑» «者» ∧
  ∃ e ∈ (w.«刑の執行を終わり又は執行を受けることがなくなつた日» k).toList,
    ((«拘禁刑以上の刑である» w k ∧ «罰金以上の刑に処せられないで十年を経過した» w «判断の日» «者» e) ∨
     («罰金以下の刑である» w k ∧ «罰金以上の刑に処せられないで五年を経過した» w «判断の日» «者» e))

instance (w : «刑の事実») (d : Date) (p : Ref «民法».«人») (k : Ref «刑») :
    Decidable («刑の言渡しは効力を失う» w d p k) := by
  unfold «刑の言渡しは効力を失う»; infer_instance

/-- 第二項: その者が、起算の日（刑の免除の言渡しが確定した日）から罰金以上の刑に処せられないで二年を経過した
（判断の日において）。 -/
@[provision "34_2/2", term "罰金以上の刑に処せられないで二年を経過した" en "two years have passed without being sentenced to a fine or a heavier punishment"]
def «罰金以上の刑に処せられないで二年を経過した» (w : «刑の事実») («判断の日» : Date) («者» : Ref «民法».«人»)
    («起算の日» : Date) : Prop :=
  «民法».«期間が満了した» { «期間» := .years 2, «期間の初日» := «起算の日», «午前零時から始まる» := false } «判断の日» ∧
  ¬ ∃ k ∈ w.«処せられた刑» «者», «罰金以上の刑である» w k ∧ «起算の日» < w.«処せられた日» k ∧
    w.«処せられた日» k ≤ «民法».«期間の末日» { «期間» := .years 2, «期間の初日» := «起算の日», «午前零時から始まる» := false }

instance (w : «刑の事実») (d : Date) (p : Ref «民法».«人») (e : Date) :
    Decidable («罰金以上の刑に処せられないで二年を経過した» w d p e) := by
  unfold «罰金以上の刑に処せられないで二年を経過した»; infer_instance

/-- 第二項: その者の受けた刑の免除の言渡しが効力を失った（判断の日において）。 -/
@[provision "34_2/2", term "刑の免除の言渡しを受けた者が、その言渡しが確定した後、罰金以上の刑に処せられないで二年を経過したときは、刑の免除の言渡しは、効力を失う" en "when a person who received a judgment of remission of punishment passes two years after it became final without being sentenced to a fine or a heavier punishment, the judgment of remission ceases to have effect"]
def «刑の免除の言渡しは効力を失う» (w : «刑の事実») («判断の日» : Date) («者» : Ref «民法».«人») : Prop :=
  w.«刑の免除の言渡しを受けた» «者» = true ∧
  ∃ d ∈ (w.«その言渡しが確定した日» «者»).toList, «罰金以上の刑に処せられないで二年を経過した» w «判断の日» «者» d

instance (w : «刑の事実») (d : Date) (p : Ref «民法».«人») : Decidable («刑の免除の言渡しは効力を失う» w d p) := by
  unfold «刑の免除の言渡しは効力を失う»; infer_instance

/-! ## 第五条の規律 -/

/-- 本文: 外国において確定裁判を受けた者であっても、同一の行為について更に処罰することを妨げない（外国において
確定裁判を受けた者が、更に国内の刑 k に処せられた。）。 -/
@[provision "5/1", term "外国において確定裁判を受けた者であっても、同一の行為について更に処罰することを妨げない" en "even where a person has received a final judgment in a foreign country, this does not preclude further punishment for the same act"]
def «同一の行為について更に処罰することを妨げない» (w : «刑の事実») («者» : Ref «民法».«人») (k : Ref «刑») : Prop :=
  w.«外国において確定裁判を受けた» «者» = true ∧ k ∈ w.«処せられた刑» «者» ∧ w.«外国の法令による刑である» k = false

instance (w : «刑の事実») (p : Ref «民法».«人») (k : Ref «刑») :
    Decidable («同一の行為について更に処罰することを妨げない» w p k) := by
  unfold «同一の行為について更に処罰することを妨げない»; infer_instance

/-- ただし書: 犯人が既に外国において言い渡された刑の全部又は一部の執行を受けたときは、刑（その犯人の処せられた
国内の刑）の執行を減軽し、又は免除する。 -/
@[provision "5/1", term "ただし、犯人が既に外国において言い渡された刑の全部又は一部の執行を受けたときは、刑の執行を減軽し、又は免除する" en "provided that when the offender has already undergone all or part of the execution of a sentence pronounced in a foreign country, the execution of the punishment is reduced or remitted"]
def «刑の執行を減軽し又は免除する» (w : «刑の事実») («犯人» : Ref «民法».«人») (k : Ref «刑») : Prop :=
  k ∈ w.«処せられた刑» «犯人» ∧ w.«外国の法令による刑である» k = false ∧
  ∃ f ∈ w.«処せられた刑» «犯人», w.«外国の法令による刑である» f = true ∧ w.«全部又は一部の執行を受けた» f = true

instance (w : «刑の事実») (p : Ref «民法».«人») (k : Ref «刑») : Decidable («刑の執行を減軽し又は免除する» w p k) := by
  unfold «刑の執行を減軽し又は免除する»; infer_instance

/-! ## 第八条の規律 -/

/-- その刑がその法令（いずれか）の罪によるものである（その刑に係る罪の規定のいずれかがその法令に属する。）。 -/
@[provision "8/1", term "他の法令の罪" en "a crime under (one of) the given laws"]
def «法令の規定に違反した刑である» (w : «刑の事実») (k : Ref «刑») (ls : List (Ref «法令»)) : Prop :=
  ∃ r ∈ w.«違反した規定» k, w.«規定の属する法令» r ∈ ls

instance (w : «刑の事実») (k : Ref «刑») (ls : List (Ref «法令»)) :
    Decidable («法令の規定に違反した刑である» w k ls) := by
  unfold «法令の規定に違反した刑である»; infer_instance

/-- 第八条: この編の規定は、他の法令の罪についても、適用する。ただし、その法令に特別の規定があるときは、この限りで
ない。その罪（規定）にこの編の規定が適用される。 -/
@[provision "8/1", term "この編の規定は、他の法令の罪についても、適用する。ただし、その法令に特別の規定があるときは、この限りでない" en "the provisions of this Part also apply to crimes under other laws and regulations, unless that law or regulation has special provisions"]
def «この編の規定は他の法令の罪についても適用する» (w : «刑の事実») (r : Ref «法令の規定») : Prop :=
  w.«その法令に特別の規定がある» (w.«規定の属する法令» r) = false

instance (w : «刑の事実») (r : Ref «法令の規定») : Decidable («この編の規定は他の法令の罪についても適用する» w r) := by
  unfold «この編の規定は他の法令の罪についても適用する»; infer_instance

end «刑法»
