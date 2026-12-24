import Horei
import Law.L129AC0000000089.Persons
import Law.L323AC0000000120.Organs
import Law.L336AC0000000159.Art12
import Law.L336AC0000000159.Art15

/-!
# 割賦販売法 第十九条（変更の届出等） — 申請書記載事項の変更の届出、約款の変更の届出、約款の変更命令、添付書類（第十二条第二項・第三項の準用）

関係による符号化（`Horei.Relation`）:

* 業者は人（`Ref «民法».«人»`）であり、許可割賦販売業者であるかは第十五条の `«許可割賦販売業者»` による。
  状況 `«第十九条の事実»` は第十二条の `«第十二条の事実»`（添付書類・記録の事実）、第十五条の `«第十五条の事実»`
  （前払式割賦販売契約約款の実体と、その内容が基準に適合するか）、第四十八条の `«第四十八条の権限の事実»`
  （届出を受ける行政機関）を拡張する。参照符号化の `«事実»` と `«変更»`・`«約款の変更»`・`«第三項の命令»` の記録は
  廃し、それぞれ実体とその事実になつた。
* 第一項の一の変更（`«第十九条_変更»`）は、その者についてあつた変更（`«第十九条_あつた変更»`）として挙げ、変更が
  届出の日、遅滞なく届け出たか、届出書の添付書類（第十二条の実体 `«第十二条».«添付書類»`）は変更の事実とする。
* 第二項の届出は「変更しようとするとき」にするもので、その変更の前に届け出ることを要する。約款の変更の日
  （`«第十九条_約款の変更の日»`。文言「変更」）を変更の事実とし、義務はその日までに（`Deadline.inAdvanceOf`）
  履行する。一の約款の変更（`«第十九条_約款の変更»`）の変更後の約款は第十五条の実体
  `«第十五条».«前払式割賦販売契約約款»` であり、第三項の基準（第十五条第一項第五号の
  `«第十五条».«約款の内容が基準に適合しない»`）はその約款の事実で判断する。「適合しなくなると認める」は、届け出た
  変更後の約款の内容がその基準に適合しないことによる。
* 第一項・第二項の届出は経済産業大臣に対するものであり、届出を受ける権限（`«第十九条第一項の届出の受理の権限»`・
  `«第十九条第二項の届出の受理の権限»`）を第四十八条により行使する行政機関（`«第四十八条_行使者»`）に対して負う。
  第三項の命令の権限は `«第十九条第三項の命令の権限»` とする。
* 第三項の命令は実体（`«第十九条第三項の命令»`）であり、その者が受けた命令（`«第十九条_受けた第三項の命令»`。
  「当該許可割賦販売業者に対し」）を人の事実とする。命令に違反したかは本条の文言になく、それを問う第二十三条
  第二項第三号の事実（`«第二十三条».«第二十三条_第十九条第三項の命令に違反した»`）とした。
* 第四項: 第一項の届出には第十二条第二項及び第三項（`«第十二条».«第二項の書類が添付されている»` は第三項の
  電磁的記録による添付を含む。）を、第二項の届出には第十二条第二項のみを準用する（定款は書面による。）。
* 用語の移行（文言の範囲）で、文言のない参照符号化の欄（変更があつた事項とその別 `«第十二条第一項各号に掲げる
  事項»`、変更があつた日、命令の日。いずれもどの規則も用いない。）と、第十二条第二項の準用の定義に含まれる
  第十二条第三項の準用の定義（`«第二項の書類が添付されている»` が `«定款を添付した»` を通じて第三項を含む。）を
  削除し、命令の違反とその定義 `«第三項の命令に違反した»` を第二十三条に移した。
-/

open Horei

namespace «割賦販売法»

instrument "336AC0000000159" "336AC0000000159_20250601_504AC0000000068" "法律" "割賦販売法"


namespace «第十九条»

/-! ## 事実 -/

/-- 第一項: 第十二条第一項各号に掲げる事項についての一の変更。 -/
@[provision "19/1", term "変更" en "change", entity]
structure «第十九条_変更» where
  deriving Repr, DecidableEq

/-- 第二項: 前払式割賦販売契約約款の一の変更。 -/
@[provision "19/2", term "変更" en "change", entity]
structure «第十九条_約款の変更» where
  deriving Repr, DecidableEq

/-- 第三項の規定による一の命令（約款の内容の変更の命令）。 -/
@[provision "19/3", term "その内容の変更を命ずる" en "order to change its content", entity]
structure «第十九条第三項の命令» where
  deriving Repr, DecidableEq

/-- 第四項: 第十二条第二項及び第三項の規定は第一項の規定による変更の届出をする場合に、同条第二項の規定は第二項の
規定による変更の届出をする場合に準用する（一の準用の文。二つの準用の定義はこの中に入る。）。 -/
@[provision "19/4", term "第十二条第二項及び第三項の規定は第一項の規定による変更の届出をする場合に、同条第二項の規定は第二項の規定による変更の届出をする場合に準用する" en "Article 12(2) and (3) apply mutatis mutandis to the notification of changes under paragraph (1), and Article 12(2) to the notification of changes under paragraph (2)", entity]
structure «第十九条第四項の準用» where
  deriving Repr, DecidableEq

/-- 第十九条の判断に必要な、許可割賦販売業者とその変更・約款の変更・命令に関する事実（人ごと、変更ごと、命令
ごと）。添付書類は第十二条、約款とその基準への適合は第十五条、届出を受ける行政機関は第四十八条の事実による。 -/
@[provision "19", situation]
structure «第十九条の事実» extends «第十二条».«第十二条の事実», «第十五条».«第十五条の事実»,
    «第四十八条の権限の事実» where
  /-- 第一項: その者について第十二条第一項各号に掲げる事項についてあつた変更（すべて）。 -/
  «第十九条_あつた変更» : Ref «民法».«人» → List (Ref «第十九条_変更»)
  /-- 第一項: その旨を経済産業大臣に届け出た日（届け出ていなければ none）。 -/
  «第十九条_変更の届出の日» : Ref «第十九条_変更» → Option Date
  /-- 第一項: 遅滞なく届け出たか（判断を要する事項）。 -/
  «第十九条_変更を遅滞なく届け出た» : Ref «第十九条_変更» → Bool
  /-- 第四項: 第一項の届出書に添付した書類（第十二条第二項・第三項の準用）。 -/
  «第十九条_変更の届出の添付書類» : Ref «第十九条_変更» → Ref «第十二条».«添付書類»
  /-- 第二項: その者がしようとする前払式割賦販売契約約款の変更（すべて）。 -/
  «第十九条_しようとする約款の変更» : Ref «民法».«人» → List (Ref «第十九条_約款の変更»)
  /-- 第二項: 約款を変更する日（その変更の効力を生ずる日）。 -/
  «第十九条_約款の変更の日» : Ref «第十九条_約款の変更» → Date
  /-- 第二項・第三項: 変更後の前払式割賦販売契約約款。 -/
  «第十九条_変更後の約款» : Ref «第十九条_約款の変更» → Ref «第十五条».«前払式割賦販売契約約款»
  /-- 第二項: その旨を経済産業大臣に届け出た日（届け出ていなければ none）。 -/
  «第十九条_約款の変更の届出の日» : Ref «第十九条_約款の変更» → Option Date
  /-- 第四項: 第二項の届出書に添付した書類（第十二条第二項の準用）。 -/
  «第十九条_約款の変更の届出の添付書類» : Ref «第十九条_約款の変更» → Ref «第十二条».«添付書類»
  /-- 第三項: その者が受けた第三項の規定による命令（すべて）。 -/
  «第十九条_受けた第三項の命令» : Ref «民法».«人» → List (Ref «第十九条第三項の命令»)
attribute [provision "19/1", term "第十二条第一項各号に掲げる事項について変更があつた" en "there has been a change in the matters listed in the items of Article 12(1)"] «割賦販売法».«第十九条».«第十九条の事実».«第十九条_あつた変更»
attribute [provision "19/1", term "その旨を経済産業大臣に届け出" en "notify the Minister of Economy, Trade and Industry to that effect"] «割賦販売法».«第十九条».«第十九条の事実».«第十九条_変更の届出の日»
attribute [provision "19/1", term "遅滞なく、その旨を経済産業大臣に届け出" en "notify the Minister of Economy, Trade and Industry to that effect without delay" status "open"] «割賦販売法».«第十九条».«第十九条の事実».«第十九条_変更を遅滞なく届け出た»
attribute [provision "19/4", term "第一項の規定による変更の届出" en "documents attached to the notification of changes under paragraph (1)"] «割賦販売法».«第十九条».«第十九条の事実».«第十九条_変更の届出の添付書類»
attribute [provision "19/2", term "前払式割賦販売契約約款を変更しようとするとき" en "when it intends to change the prepaid installment sale contract terms"] «割賦販売法».«第十九条».«第十九条の事実».«第十九条_しようとする約款の変更»
attribute [provision "19/2", term "その旨を経済産業大臣に届け出" en "notify the Minister of Economy, Trade and Industry to that effect"] «割賦販売法».«第十九条».«第十九条の事実».«第十九条_約款の変更の届出の日»
attribute [provision "19/2", term "変更" en "change"] «割賦販売法».«第十九条».«第十九条の事実».«第十九条_約款の変更の日»
attribute [provision "19/4", term "第二項の規定による変更の届出" en "documents attached to the notification of changes under paragraph (2)"] «割賦販売法».«第十九条».«第十九条の事実».«第十九条_約款の変更の届出の添付書類»
attribute [provision "19/3", term "変更後の前払式割賦販売契約約款" en "contract terms after the change"] «割賦販売法».«第十九条».«第十九条の事実».«第十九条_変更後の約款»
attribute [provision "19/3", term "当該許可割賦販売業者に対し" en "to the licensed installment seller concerned"] «割賦販売法».«第十九条».«第十九条の事実».«第十九条_受けた第三項の命令»

/-! ## 権限 -/

/-- 第一項: 変更の届出を受ける経済産業大臣の権限。 -/
@[provision "19/1", term "経済産業大臣に届け出"
    en "notify the Minister of Economy, Trade and Industry (the Minister's authority to receive it)"]
def «第十九条第一項の届出の受理の権限» : Ref «第四十八条の権限» := named% "割賦販売法第十九条第一項の届出の受理"

/-- 第二項: 前払式割賦販売契約約款の変更の届出を受ける経済産業大臣の権限。 -/
@[provision "19/2", term "経済産業大臣に届け出"
    en "notify the Minister of Economy, Trade and Industry (the Minister's authority to receive it)"]
def «第十九条第二項の届出の受理の権限» : Ref «第四十八条の権限» := named% "割賦販売法第十九条第二項の届出の受理"

/-- 第三項: 前払式割賦販売契約約款の内容の変更を命ずる経済産業大臣の権限。 -/
@[provision "19/3", term "その内容の変更を命ずることができる"
    en "may order the change of its content"]
def «第十九条第三項の命令の権限» : Ref «第四十八条の権限» := named% "割賦販売法第十九条第三項の命令"

/-! ## 第一項・第二項 -/

/-- 第一項: 許可割賦販売業者は、第十二条第一項各号に掲げる事項について変更があつたときは、遅滞なく、その旨を
経済産業大臣に届け出なければならない（変更ごと。届出を受ける権限を第四十八条により行使する行政機関に対して
負う。）。 -/
@[provision "19/1", term "許可割賦販売業者は、第十二条第一項各号に掲げる事項について変更があつたときは、遅滞なく、その旨を経済産業大臣に届け出なければならない"
    en "a licensed installment seller must, when there has been a change in the matters listed in the items of Article 12(1), notify the Minister of Economy, Trade and Industry to that effect without delay"]
def «第一項の義務» (w : «第十九条の事実») («許可割賦販売業者» : Ref «民法».«人»)
    («変更» : Ref «第十九条_変更») : Option (Duty «民法».«人» «国家行政組織法».«行政機関») :=
  if «割賦販売法».«許可割賦販売業者» w.«to前払式割賦販売の事実» «許可割賦販売業者» ∧
      «変更» ∈ w.«第十九条_あつた変更» «許可割賦販売業者» then
    some { obligor := .person «許可割賦販売業者»,
           owedTo := .organ («第四十八条_行使者» w.«to第四十八条の権限の事実»
             «第十九条第一項の届出の受理の権限» «許可割賦販売業者»),
           deadline := .withoutDelay }
  else none

/-- 第四項: 第十二条第二項及び第三項の規定は、第一項の規定による変更の届出をする場合に準用する（届出書に
定款（電磁的記録を含む。）その他の書類を添付する。）。 -/
@[provision "19/4", applies "12/2",
    term "第十二条第二項及び第三項の規定は第一項の規定による変更の届出をする場合に"
    en "Article 12(2) and (3) apply to the notification of changes under paragraph (1)"]
def «第四項_第十二条第二項及び第三項の準用_第一項の届出» (w : «第十九条の事実») («変更» : Ref «第十九条_変更») :
    Prop :=
  «第十二条».«第二項の書類が添付されている» w.«to第十二条の事実» (w.«第十九条_変更の届出の添付書類» «変更»)

instance (w : «第十九条の事実») (c : Ref «第十九条_変更») :
    Decidable («第四項_第十二条第二項及び第三項の準用_第一項の届出» w c) := by
  unfold «第四項_第十二条第二項及び第三項の準用_第一項の届出»; infer_instance

/-- 第一項の義務が生じたときは、遅滞なく、所定の書類を添付して届け出た。 -/
@[provision "19/1", term "遅滞なく、その旨を経済産業大臣に届け出なければならない"
    en "must notify the Minister of Economy, Trade and Industry to that effect without delay"]
def «第一項の義務を履行した» (w : «第十九条の事実») («許可割賦販売業者» : Ref «民法».«人»)
    («変更» : Ref «第十九条_変更») : Prop :=
  ∀ d ∈ («第一項の義務» w «許可割賦販売業者» «変更»).toList,
    (∃ f ∈ (w.«第十九条_変更の届出の日» «変更»).toList,
      d.deadline.metBy f (w.«第十九条_変更を遅滞なく届け出た» «変更») = true) ∧
    «第四項_第十二条第二項及び第三項の準用_第一項の届出» w «変更»

instance (w : «第十九条の事実») (p : Ref «民法».«人») (c : Ref «第十九条_変更») :
    Decidable («第一項の義務を履行した» w p c) := by
  unfold «第一項の義務を履行した»; infer_instance

/-- 第二項: 許可割賦販売業者は、前払式割賦販売契約約款を変更しようとするときは、その旨を経済産業大臣に届け出
なければならない（変更の前に。届出を受ける権限を第四十八条により行使する行政機関に対して負う。）。 -/
@[provision "19/2", term "許可割賦販売業者は、前払式割賦販売契約約款を変更しようとするときは、その旨を経済産業大臣に届け出なければならない"
    en "a licensed installment seller must, when it intends to change the prepaid installment sale contract terms, notify the Minister of Economy, Trade and Industry to that effect"]
def «第二項の義務» (w : «第十九条の事実») («許可割賦販売業者» : Ref «民法».«人»)
    («約款の変更» : Ref «第十九条_約款の変更») : Option (Duty «民法».«人» «国家行政組織法».«行政機関») :=
  if «割賦販売法».«許可割賦販売業者» w.«to前払式割賦販売の事実» «許可割賦販売業者» ∧
      «約款の変更» ∈ w.«第十九条_しようとする約款の変更» «許可割賦販売業者» then
    some { obligor := .person «許可割賦販売業者»,
           owedTo := .organ («第四十八条_行使者» w.«to第四十八条の権限の事実»
             «第十九条第二項の届出の受理の権限» «許可割賦販売業者»),
           deadline := .inAdvanceOf (w.«第十九条_約款の変更の日» «約款の変更») }
  else none

/-- 第四項: 第十二条第二項の規定は、第二項の規定による変更の届出をする場合に準用する（第三項は準用しない
ため、定款は書面で添付する。）。 -/
@[provision "19/4", applies "12/2",
    term "同条第二項の規定は第二項の規定による変更の届出をする場合に準用する"
    en "Article 12(2) applies mutatis mutandis to the notification of changes under paragraph (2)"]
def «第四項_第十二条第二項の準用_第二項の届出» (w : «第十九条の事実») («約款の変更» : Ref «第十九条_約款の変更») :
    Prop :=
  w.«第十二条_定款の添付» (w.«第十九条_約款の変更の届出の添付書類» «約款の変更») = some .«書面を添付した» ∧
  (w.«第十二条_登記事項証明書を添付した» (w.«第十九条_約款の変更の届出の添付書類» «約款の変更») = true ∨
    «第十二条».«第二項ただし書» w.«to第十二条の事実» (w.«第十九条_約款の変更の届出の添付書類» «約款の変更»)) ∧
  w.«前払式割賦販売契約約款を添付した» (w.«第十九条_約款の変更の届出の添付書類» «約款の変更») = true ∧
  w.«第十二条_経済産業省令で定める書類を添付した» (w.«第十九条_約款の変更の届出の添付書類» «約款の変更») = true

instance (w : «第十九条の事実») (c : Ref «第十九条_約款の変更») :
    Decidable («第四項_第十二条第二項の準用_第二項の届出» w c) := by
  unfold «第四項_第十二条第二項の準用_第二項の届出»; infer_instance

/-- 第二項の義務が生じたときは、変更の日までに、所定の書類を添付して届け出た。 -/
@[provision "19/2", term "その旨を経済産業大臣に届け出なければならない"
    en "must notify the Minister of Economy, Trade and Industry to that effect"]
def «第二項の義務を履行した» (w : «第十九条の事実») («許可割賦販売業者» : Ref «民法».«人»)
    («約款の変更» : Ref «第十九条_約款の変更») : Prop :=
  ∀ d ∈ («第二項の義務» w «許可割賦販売業者» «約款の変更»).toList,
    (∃ f ∈ (w.«第十九条_約款の変更の届出の日» «約款の変更»).toList, d.deadline.metBy f false = true) ∧
    «第四項_第十二条第二項の準用_第二項の届出» w «約款の変更»

instance (w : «第十九条の事実») (p : Ref «民法».«人») (c : Ref «第十九条_約款の変更») :
    Decidable («第二項の義務を履行した» w p c) := by
  unfold «第二項の義務を履行した»; infer_instance

/-! ## 第三項 -/

/-- 第三項: 前項の規定による変更の届出があつた。 -/
@[provision "19/3", term "前項の規定による変更の届出があつた場合において"
    en "where a notification of changes under the preceding paragraph has been made"]
def «前項の届出があつた» (w : «第十九条の事実») («許可割賦販売業者» : Ref «民法».«人»)
    («約款の変更» : Ref «第十九条_約款の変更») : Prop :=
  («第二項の義務» w «許可割賦販売業者» «約款の変更»).isSome ∧
  (w.«第十九条_約款の変更の届出の日» «約款の変更»).isSome

instance (w : «第十九条の事実») (p : Ref «民法».«人») (c : Ref «第十九条_約款の変更») :
    Decidable («前項の届出があつた» w p c) := by
  unfold «前項の届出があつた»; infer_instance

/-- 第三項: 経済産業大臣は、前項の規定による変更の届出があつた場合において、その変更後の前払式割賦販売契約
約款の内容が第十五条第一項第五号の経済産業省令・内閣府令で定める基準に適合しなくなると認めるときは、当該
許可割賦販売業者に対し、その内容の変更を命ずることができる。 -/
@[provision "19/3", term "経済産業大臣は、前項の規定による変更の届出があつた場合において、その変更後の前払式割賦販売契約約款の内容が第十五条第一項第五号の経済産業省令・内閣府令で定める基準に適合しなくなると認めるときは、当該許可割賦販売業者に対し、その内容の変更を命ずることができる"
    en "where a notification under the preceding paragraph has been made and the Minister finds that the content of the changed contract terms no longer conforms to the standards under Article 15(1)(v), the Minister may order the licensed installment seller to change it"]
def «第三項の命令をすることができる» (w : «第十九条の事実») («許可割賦販売業者» : Ref «民法».«人»)
    («約款の変更» : Ref «第十九条_約款の変更») : Prop :=
  «割賦販売法».«許可割賦販売業者» w.«to前払式割賦販売の事実» «許可割賦販売業者» ∧
  «前項の届出があつた» w «許可割賦販売業者» «約款の変更» ∧
  «第十五条».«約款の内容が基準に適合しない» w.«to第十五条の事実» (w.«第十九条_変更後の約款» «約款の変更»)

instance (w : «第十九条の事実») (p : Ref «民法».«人») (c : Ref «第十九条_約款の変更») :
    Decidable («第三項の命令をすることができる» w p c) := by
  unfold «第三項の命令をすることができる»; infer_instance

end «第十九条»

end «割賦販売法»
