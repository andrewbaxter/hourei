import Horei
import Law.L336AC0000000159.Art16
import Law.L336AC0000000159.Art15
import Law.L356AC0000000059.Art2

/-!
# 割賦販売法 第十八条の三（前受金保全措置） — 基準日・基準額・前受金保全措置・供託委託契約、保全措置を講じない新規契約の禁止

第十八条の四・第二十条の三・第二十七条等が用いる事実と定義をここで定める（`«第十八条の三»` 名前空間）。

読み方の判断:
* 「基準日の翌日から起算して五十日を経過した日以後」は、基準日の翌日を初日とする五十日の期間の末日
  （基準日の五十日後の日）の翌日以後。
* 「次項の前受金保全措置を講じ」は、その基準日に係る措置で、措置を講じた日までの供託額・委託額の
  合計が基準額以上となるもの（第二項「その措置により…基準額を…弁済に充てることができる」）を講じた
  ことと読む。委託額は、第三項の内容の契約で受託者が第四項の者であるものに限り算入する。
* 第三項の契約の内容（委託者が第二十七条第一項各号の一に該当することとなつた場合又は受託者が第二十条の
  三第三項の指示を受けた場合に、所定の期間、委託額に相当する前受業務保証金を供託することを約する）は、
  契約がその内容のものであるかの入力とする（第二十七条・第二十条の三の判断を契約締結時に行うものでは
  ないため。）。
* 基準額は円未満を含む有理数で計算し、負となるときは零とする。
* 第八条（適用除外）: 第二章でいう前払式割賦販売の契約は第八条の適用除外に当たる割賦販売を含まない。
  前受金の合計額（入力）はそれを除いたものとし、新たに締結した契約は第八条の `«第八条の適用除外»` で除く。
* 第五項の準用は `«第五項_第十六条第一項の準用»`（主たる営業所のもよりの供託所に供託した）と
  `«第五項_第十七条第二項の準用»`（有価証券で充てる額）。第十六条第一項に適合しない供託（もよりの供託所以外への
  供託）は、基準額の弁済に充てることができる額に算入しない。

関係による符号化（`Horei.Relation`）:

* 許可割賦販売業者と受託者は人（`Ref «民法».«人»`）である。状況 `«第十八条の三の事実»` は第十一条の
  `«第十一条の事実»`（許可、営む割賦販売の契約）、第十六条の `«第十六条の事実»`（供託とその供託物・供託所）、
  銀行法第二条の `«銀行法».«銀行の事実»`（受託者が銀行であるか）を拡張する。参照符号化の記録
  `«基準日における状況»`・`«前受金保全措置»`・`«供託委託契約»`・`«受託者»`（受託者を `«銀行法».«主体»` として
  持つ。）・`«事実»` は廃し、次の事実に分解した。
* 基準日は誰についての事実でもないので規定の引数（`«基準日»`）とし、`«基準日»` の定義で毎年三月三十一日又は
  九月三十日であるかを確かめる。前受金の合計額、その基準日に係る基準額について講じた措置（前受業務保証金の供託・
  供託委託契約の締結）と次条第一項の届出の日は、業者と基準日についての事実（日付を引数とする事実）である。
* 「当該基準日における第十七条第一項に規定する営業保証金の額」は基準日の世界の営業所・代理店から第十七条が
  求める。状況は一の時点の世界なので、規定は基準日の状況（`«基準日における状況» : «第十七条».«第十七条の事実»`）と
  判断の時の状況（`w`）を別の引数として取る（同じ業者は両者で同じ `Ref`）。
* 前受業務保証金の供託は、第十六条の供託の実体（`«第十六条».«営業保証金の供託»`）とその事実（供託の日、供託物、
  主たる営業所のもよりの供託所に供託したか）を用いる（第五項が第十六条第一項・第十七条第二項を準用するのは、
  これらの事実を前受業務保証金の供託について問うことである。）。実体の名は営業保証金を名指すが、同じ種類の
  行為である。
* 供託委託契約は実体（`«第十八条の三の供託委託契約»`）であり、締結した日、受託者、委託額、第三項の内容であるかは
  その事実である。受託者が政令で定める金融機関であるか（委任事項）と経済産業大臣の指定を受けた日は受託者の
  事実である（第三十五条の四の指定受託機関の指定も同じ事実で問う。）。
* 第一項の「新たに前払式割賦販売の契約を締結」は、業者が営む割賦販売の契約（第十一条の事実）のうち前払式割賦
  販売であり第八条の適用除外に当たらないもので、契約を締結した日（第二条の事実）が五十日を経過した日以後の
  ものとする。参照符号化は締結した日の一覧を「次の基準日に係る規律に移るまで」の入力としていたが、本文は
  禁止の終期を定めておらず、措置を講じ届け出た後でなければ禁止が続くので、終期は置かない。
* 参照符号化の `«基準日における状況».«基準日»`・`«事実».«新たに締結した契約の日»` の用語は、規定の引数（基準日）と
  定義 `«新たに締結した前払式割賦販売の契約»` に移した。
* 参照符号化の `lint: allow` のうち、移行木でまだ報告されないもの（理由のみ記す。）: 次条第一項の届出は本条を
  import する次条が義務を定め、本条はその日（`«第十八条の三_届出の日»`）を記録する（reference 18_3/1）。第二十七条・
  第二十条の三は本条を import する。第三項は契約の内容（約定）を定めるもので、各号該当・指示の有無を契約締結時に
  判断するものではない（reference 18_3/3）。「委託者たる許可割賦販売業者」は契約の内容（当事者）を述べるもので、
  委託者の地位は第一項・第二項の定義で判断する（party 18_3/3）。
-/

-- lint: allow reference 18_3/1 次条第一項の届出の義務は本条を import する第十八条の四が定め（循環するので呼べない。）、本条は届け出た日を業者と基準日の事実 «第十八条の三_届出の日» として問う。
-- lint: allow reference 18_3/3 第三項は供託委託契約の内容（受託者が供託することを約する事由）を定めるもので、委託者が第二十七条第一項各号の一に該当したか否かを判断しない。各号該当は本条を import する第二十七条（«第一項各号のいずれかに該当する»）が、契約の事実 «第十八条の三_第三項の場合に委託額に相当する前受業務保証金を供託することを約する» を前提に判断する（循環するので呼べない。）。第二十条の三第三項の指示を受けたか否かも同じく、本条を import する第二十条の三（«第三項の指示をすることができる»・«第三項の指示である»）が判断する。

open Horei

namespace «割賦販売法»

instrument "336AC0000000159" "336AC0000000159_20250601_504AC0000000068" "法律" "割賦販売法"


namespace «第十八条の三»

/-! ## 事実 -/

/-- 第三項: 前受金保全措置として締結する一の前受業務保証金供託委託契約。 -/
@[provision "18_3/3", term "前受業務保証金供託委託契約" en "advance-payment business security deposit entrustment contract (one contract)", entity]
structure «第十八条の三の供託委託契約» where
  deriving Repr, DecidableEq

/-- 第十八条の三の判断に必要な、許可割賦販売業者の前受金、前受金保全措置（前受業務保証金の供託・供託委託契約）、
受託者と届出に関する事実（業者と基準日ごと、契約ごと、受託者ごと）。 -/
@[provision "18_3", situation]
structure «第十八条の三の事実» extends «第十一条».«第十一条の事実», «第十六条».«第十六条の事実»,
    «銀行法».«銀行の事実» where
  /-- 第一項: 基準日において前払式割賦販売の契約を締結している者から基準日までにその契約に係る商品の代金の
  全部又は一部として受領した前受金の合計額（円。第八条の適用除外に当たる割賦販売の契約に係るものを除く。）。 -/
  «第十八条の三_前受金の合計額» : («許可割賦販売業者» : Ref «民法».«人») → («基準日» : Date) → Nat
  /-- 第二項: 当該基準日に係る基準額について前受金保全措置として行つた前受業務保証金の供託（すべて）。 -/
  «第十八条の三_前受業務保証金の供託» :
    («許可割賦販売業者» : Ref «民法».«人») → («基準日» : Date) → List (Ref «第十六条».«営業保証金の供託»)
  /-- 第二項: 当該基準日に係る基準額について前受金保全措置として締結した前受業務保証金供託委託契約（すべて）。 -/
  «第十八条の三_締結した供託委託契約» :
    («許可割賦販売業者» : Ref «民法».«人») → («基準日» : Date) → List (Ref «第十八条の三の供託委託契約»)
  /-- 第二項: その供託委託契約を締結した日（前受金保全措置を講じた日）。 -/
  «第十八条の三_供託委託契約を締結した日» : Ref «第十八条の三の供託委託契約» → Date
  /-- 第三項・第四項: その供託委託契約の受託者。 -/
  «第十八条の三_受託者» : Ref «第十八条の三の供託委託契約» → Ref «民法».«人»
  /-- 第三項: その供託委託契約の委託額（円）。 -/
  «第十八条の三_委託額» : Ref «第十八条の三の供託委託契約» → Nat
  /-- 第三項: 次条第一項の規定による届出の翌日以降次の基準日の翌日から起算して五十日を経過する日（その日前に
  当該次の基準日に係る基準額について同項の届出があつたときは、その届出の日）までの間に、委託者たる
  許可割賦販売業者が第二十七条第一項各号の一に該当することとなつた場合又は受託者が第二十条の三第三項の
  規定による指示を受けた場合において、受託者が委託者のために委託額に相当する額の前受業務保証金を
  供託することを約する契約であるか。 -/
  «第十八条の三_第三項の場合に委託額に相当する前受業務保証金を供託することを約する» :
    Ref «第十八条の三の供託委託契約» → Bool
  /-- 第四項: その者が銀行以外の金融機関で政令（割賦販売法施行令）で定めるものであるか（委任事項）。 -/
  «第十八条の三_政令で定める金融機関である» : Ref «民法».«人» → Bool
  /-- 第四項: その者が経済産業大臣の指定（第三十五条の四第一項の申請による指定）を受けた日（受けていなければ
  none）。 -/
  «第十八条の三_経済産業大臣の指定を受けた日» : Ref «民法».«人» → Option Date
  /-- 第一項・第三項: 当該基準日に係る基準額についての次条第一項の規定による届出の日（届け出ていなければ
  none）。 -/
  «第十八条の三_届出の日» : («許可割賦販売業者» : Ref «民法».«人») → («基準日» : Date) → Option Date
attribute [provision "18_3/1", term "前払式割賦販売の契約を締結している者から基準日までにその契約に係る商品の代金の全部又は一部として受領した前受金の合計額" en "total amount of advance payments received, by the reference date, as all or part of the price of goods, from persons who are parties to prepaid instalment sale contracts on the reference date"] «割賦販売法».«第十八条の三».«第十八条の三の事実».«第十八条の三_前受金の合計額»
attribute [provision "18_3/2", term "前受業務保証金の供託" en "deposits of the advance-payment business security deposit"] «割賦販売法».«第十八条の三».«第十八条の三の事実».«第十八条の三_前受業務保証金の供託»
attribute [provision "18_3/2", term "前受業務保証金供託委託契約の締結" en "deposit entrustment contracts concluded"] «割賦販売法».«第十八条の三».«第十八条の三の事実».«第十八条の三_締結した供託委託契約»
attribute [provision "18_3/3", term "締結する" en "conclude (the date the contract is concluded)"] «割賦販売法».«第十八条の三».«第十八条の三の事実».«第十八条の三_供託委託契約を締結した日»
attribute [provision "18_3/4", term "受託者" en "trustee"] «割賦販売法».«第十八条の三».«第十八条の三の事実».«第十八条の三_受託者»
attribute [provision "18_3/3", term "委託額" en "entrusted amount"] «割賦販売法».«第十八条の三».«第十八条の三の事実».«第十八条の三_委託額»
attribute [provision "18_3/3", term "次条第一項の規定による届出の翌日以降次の基準日の翌日から起算して五十日を経過する日（その日前に当該次の基準日に係る基準額について同項の規定による届出があつたときは、その届出の日）までの間に、委託者たる許可割賦販売業者が第二十七条第一項各号の一に該当することとなつた場合又は受託者が第二十条の三第三項の規定による指示を受けた場合において、受託者が委託者のために委託額に相当する額の前受業務保証金を供託することを約する" en "provides that, where during the period from the day after the notification under Article 18-4(1) until the fiftieth day counted from the day after the next reference date (or the date of an earlier notification for that next reference date) the entrusting licensed instalment seller falls under any item of Article 27(1) or the trustee receives an instruction under Article 20-3(3), the trustee will deposit for the entrusting party the advance-payment business security deposit in an amount equal to the entrusted amount"] «割賦販売法».«第十八条の三».«第十八条の三の事実».«第十八条の三_第三項の場合に委託額に相当する前受業務保証金を供託することを約する»
attribute [provision "18_3/4", term "政令で定める金融機関" en "a financial institution specified by Cabinet Order"] «割賦販売法».«第十八条の三».«第十八条の三の事実».«第十八条の三_政令で定める金融機関である»
attribute [provision "18_3/4", term "指定する" actor "経済産業大臣" en "designates (the date of the designation)"] «割賦販売法».«第十八条の三».«第十八条の三の事実».«第十八条の三_経済産業大臣の指定を受けた日»
attribute [provision "18_3/1", term "次条第一項の規定によりその旨を経済産業大臣に届け出た" en "has notified the Minister of Economy, Trade and Industry to that effect under Article 18-4(1) (the date)"] «割賦販売法».«第十八条の三».«第十八条の三の事実».«第十八条の三_届出の日»

/-! ## 基準日 -/

/-- 第一項: 毎年三月三十一日及び九月三十日（以下これらの日を「基準日」という。）。 -/
@[provision "18_3/1", term "毎年三月三十一日及び九月三十日（以下これらの日を「基準日」という" en "March 31 and September 30 of each year (hereinafter \"reference dates\")"]
def «基準日» (d : Date) : Prop :=
  (d.month = 3 ∧ d.day = 31) ∨ (d.month = 9 ∧ d.day = 30)

instance (d : Date) : Decidable («基準日» d) := by
  unfold «基準日»; infer_instance

/-- 第一項・第二十七条第一項第一号: 基準日の翌日から起算して五十日を経過する日。 -/
@[provision "18_3/1", term "基準日の翌日から起算して五十日を経過" en "the lapse of fifty days counted from the day after the reference date"]
def «五十日を経過する日» (d : Date) : Date := Period.endFrom (d.addDays 1) (.days 50)

/-! ## 受託者と供託委託契約 -/

/-- 第四項: 経済産業大臣の指定する者（第三十五条の四第一項の申請による指定を受けた者）。 -/
@[provision "18_3/4", term "経済産業大臣の指定する者" en "person designated by the Minister of Economy, Trade and Industry"]
def «経済産業大臣の指定する者» (w : «第十八条の三の事実») («受託者» : Ref «民法».«人») : Prop :=
  (w.«第十八条の三_経済産業大臣の指定を受けた日» «受託者»).isSome = true

instance (w : «第十八条の三の事実») (p : Ref «民法».«人») : Decidable («経済産業大臣の指定する者» w p) := by
  unfold «経済産業大臣の指定する者»; infer_instance

/-- 第四項: 政令で定める金融機関（割賦販売法施行令が定める。）。 -/
@[provision "18_3/4", term "政令で定める金融機関" en "financial institutions specified by Cabinet Order as trustees" status "delegated"]
def «政令で定める金融機関» (w : «第十八条の三の事実») («受託者» : Ref «民法».«人») : Prop :=
  w.«第十八条の三_政令で定める金融機関である» «受託者» = true

instance (w : «第十八条の三の事実») (p : Ref «民法».«人») : Decidable («政令で定める金融機関» w p) := by
  unfold «政令で定める金融機関»; infer_instance

/-- 第四項: 銀行その他政令で定める金融機関又は経済産業大臣の指定する者でなければ、供託委託契約の受託者と
なることができない。その者は受託者となることができる（銀行であるかは銀行法第二条第一項による。）。 -/
@[provision "18_3/4", term "銀行その他政令で定める金融機関又は経済産業大臣の指定する者" en "a bank or other financial institution specified by Cabinet Order, or a person designated by the Minister of Economy, Trade and Industry"]
def «第四項_受託者となることができる» (w : «第十八条の三の事実») («受託者» : Ref «民法».«人») : Prop :=
  «銀行法».«銀行» w.«to銀行の事実» «受託者» ∨ «政令で定める金融機関» w «受託者» ∨
    «経済産業大臣の指定する者» w «受託者»

instance (w : «第十八条の三の事実») (p : Ref «民法».«人») :
    Decidable («第四項_受託者となることができる» w p) := by
  unfold «第四項_受託者となることができる»; infer_instance

/-- 第三項: 前受金保全措置として締結する前受業務保証金供託委託契約は、…受託者が委託者のために委託額に
相当する額の前受業務保証金を供託することを約する契約とする。 -/
@[provision "18_3/3", term "前受金保全措置として締結する前受業務保証金供託委託契約は、次条第一項の規定による届出の翌日以降次の基準日の翌日から起算して五十日を経過する日（その日前に当該次の基準日に係る基準額について同項の規定による届出があつたときは、その届出の日）までの間に、委託者たる許可割賦販売業者が第二十七条第一項各号の一に該当することとなつた場合又は受託者が第二十条の三第三項の規定による指示を受けた場合において、受託者が委託者のために委託額に相当する額の前受業務保証金を供託することを約する契約とする" en "the advance-payment business security deposit entrustment contract concluded as a measure to secure advance payments is a contract under which the trustee promises to deposit for the entrusting party the deposit equal to the entrusted amount where, during the stated period, the entrusting seller falls under Article 27(1) or the trustee receives an instruction under Article 20-3(3)"]
def «前受業務保証金供託委託契約» (w : «第十八条の三の事実») («契約» : Ref «第十八条の三の供託委託契約») :
    Prop :=
  w.«第十八条の三_第三項の場合に委託額に相当する前受業務保証金を供託することを約する» «契約» = true

instance (w : «第十八条の三の事実») (k : Ref «第十八条の三の供託委託契約») :
    Decidable («前受業務保証金供託委託契約» w k) := by
  unfold «前受業務保証金供託委託契約»; infer_instance

/-- 第四項: 前項の前受業務保証金供託委託契約（以下単に「供託委託契約」という。）で、受託者が受託者と
なることができる者であるもの。 -/
@[provision "18_3/4", term "銀行その他政令で定める金融機関又は経済産業大臣の指定する者でなければ、前項の前受業務保証金供託委託契約（以下単に「供託委託契約」という。）の受託者となることができない" en "no one other than a bank or other financial institution specified by Cabinet Order or a person designated by the Minister of Economy, Trade and Industry may be the trustee of the deposit entrustment contract"]
def «有効な供託委託契約» (w : «第十八条の三の事実») («契約» : Ref «第十八条の三の供託委託契約») : Prop :=
  «前受業務保証金供託委託契約» w «契約» ∧ «第四項_受託者となることができる» w (w.«第十八条の三_受託者» «契約»)

instance (w : «第十八条の三の事実») (k : Ref «第十八条の三の供託委託契約») :
    Decidable («有効な供託委託契約» w k) := by
  unfold «有効な供託委託契約»; infer_instance

/-! ## 第五項 準用 -/

/-- 第五項: 第十七条第二項の規定は、前受金保全措置として前受業務保証金を供託する場合に準用する。供託物に
より前受業務保証金に充てた額（有価証券は経済産業省令で定めるものに限り、省令で定めるところによる額）。 -/
@[provision "18_3/5", applies "17/2" reading "営業保証金" "前受業務保証金", term "これに充てることができる" en "may be appropriated to it (amount appropriated by the deposited property)"]
def «第五項_第十七条第二項の準用» (w : «第十七条».«第十七条の事実») (ms : List (Ref «第十七条».«供託物»)) :
    Nat :=
  «第十七条».«供託物により充てた額» w ms

/-- 第五項: 第十六条第一項の規定は、前受金保全措置として前受業務保証金を供託する場合に準用する。前受業務保証金
を主たる営業所のもよりの供託所に供託した。 -/
@[provision "18_3/5", applies "16/1" reading "営業保証金" "前受業務保証金", term "前受業務保証金を主たる営業所のもよりの供託所に供託" en "deposit the advance-payment business security deposit at the deposit office nearest to the principal business office"]
def «第五項_第十六条第一項の準用» (w : «第十六条».«第十六条の事実») («供託» : Ref «第十六条».«営業保証金の供託») :
    Prop :=
  «第十六条».«第一項_もよりの供託所への供託» w «供託»

instance (w : «第十六条».«第十六条の事実») (k : Ref «第十六条».«営業保証金の供託») :
    Decidable («第五項_第十六条第一項の準用» w k) := by
  unfold «第五項_第十六条第一項の準用»; infer_instance

/-! ## 基準額と前受金保全措置 -/

/-- 第一項: 当該基準日における第十七条第一項に規定する営業保証金の額（基準日の状況の営業所・代理店による。）。 -/
@[provision "18_3/1", term "当該基準日における第十七条第一項に規定する営業保証金の額" en "the amount of the business security deposit under Article 17(1) as of that reference date"]
def «基準日における営業保証金の額» («基準日における状況» : «第十七条».«第十七条の事実»)
    («許可割賦販売業者» : Ref «民法».«人») : Nat :=
  «第十七条».«営業保証金の額» «基準日における状況» «許可割賦販売業者»

/-- 第一項: 前受金の合計額の二分の一に相当する額が当該基準日における営業保証金の額をこえる。 -/
@[provision "18_3/1", term "前払式割賦販売の契約を締結している者から基準日までにその契約に係る商品の代金の全部又は一部として受領した前受金の合計額の二分の一に相当する額が当該基準日における第十七条第一項に規定する営業保証金の額をこえるときは" en "where one half of the total advance payments received exceeds the amount of the business security deposit as of that reference date"]
def «前受金の二分の一が営業保証金の額をこえる» («基準日» : Date)
    («基準日における状況» : «第十七条».«第十七条の事実») (w : «第十八条の三の事実»)
    («許可割賦販売業者» : Ref «民法».«人») : Prop :=
  2 * «基準日における営業保証金の額» «基準日における状況» «許可割賦販売業者» <
    w.«第十八条の三_前受金の合計額» «許可割賦販売業者» «基準日»

instance («基準日» : Date) (s : «第十七条».«第十七条の事実») (w : «第十八条の三の事実»)
    (p : Ref «民法».«人») : Decidable («前受金の二分の一が営業保証金の額をこえる» «基準日» s w p) := by
  unfold «前受金の二分の一が営業保証金の額をこえる»; infer_instance

/-- 第二項: 前受金の合計額の二分の一に相当する額から当該基準日における第十七条第一項に規定する営業保証金
の額を差し引いた額に相当する額（以下「基準額」という。）。負となるときは零。 -/
@[provision "18_3/2", term "基準日において前払式割賦販売の契約を締結している者から当該基準日までにその契約に係る商品の代金の全部又は一部として受領した前受金の合計額の二分の一に相当する額から当該基準日における第十七条第一項に規定する営業保証金の額を差し引いた額に相当する額（以下「基準額」という" en "the amount equal to one half of the total advance payments received minus the business security deposit as of that reference date (hereinafter \"reference amount\")"]
def «基準額» («基準日» : Date) («基準日における状況» : «第十七条».«第十七条の事実») (w : «第十八条の三の事実»)
    («許可割賦販売業者» : Ref «民法».«人») : Rat :=
  max 0 (((w.«第十八条の三_前受金の合計額» «許可割賦販売業者» «基準日» : Nat) : Rat) / 2 -
    ((«基準日における営業保証金の額» «基準日における状況» «許可割賦販売業者» : Nat) : Rat))

/-- 第二項: 一の前受業務保証金の供託により債務の弁済に充てることができる額（第五項で準用する第十六条第一項の
供託所への供託に限り、第十七条第二項による額）。 -/
@[provision "18_3/5", term "第十六条第一項及び第十七条第二項の規定は、前受金保全措置として前受業務保証金を供託する場合に準用する" en "Article 16(1) and Article 17(2) apply mutatis mutandis where the advance-payment business security deposit is deposited as a measure to secure advance payments"]
def «前受業務保証金の供託により充てることができる額» (w : «第十八条の三の事実»)
    («供託» : Ref «第十六条».«営業保証金の供託») : Nat :=
  if «第五項_第十六条第一項の準用» w.«to第十六条の事実» «供託» then
    «第五項_第十七条第二項の準用» w.«to第十六条の事実».«to第十七条の事実» (w.«第十六条_供託物» «供託»)
  else 0

/-- 第二項: 一の供託委託契約により債務の弁済に充てることができる額（有効な供託委託契約の委託額）。 -/
@[provision "18_3/3", term "委託額に相当する額" en "an amount equal to the entrusted amount"]
def «供託委託契約により充てることができる額» (w : «第十八条の三の事実»)
    («契約» : Ref «第十八条の三の供託委託契約») : Nat :=
  if «有効な供託委託契約» w «契約» then w.«第十八条の三_委託額» «契約» else 0

/-- 第二項: 「日」までに当該基準日に係る基準額について講じた措置（供託の日・契約を締結した日が「日」以前の
もの）により債務の弁済に充てることができる額の合計。 -/
@[provision "18_3/2", term "その契約によつて生じた債務の弁済に充てることができる" en "can be appropriated to the performance of obligations arising from those contracts (the amount)"]
def «措置により充てることができる額» («日» : Date) («基準日» : Date) (w : «第十八条の三の事実»)
    («許可割賦販売業者» : Ref «民法».«人») : Nat :=
  (((w.«第十八条の三_前受業務保証金の供託» «許可割賦販売業者» «基準日»).filter
      (fun k => decide (w.«第十六条_供託の日» k ≤ «日»))).map
    («前受業務保証金の供託により充てることができる額» w)).sum +
  (((w.«第十八条の三_締結した供託委託契約» «許可割賦販売業者» «基準日»).filter
      (fun k => decide (w.«第十八条の三_供託委託契約を締結した日» k ≤ «日»))).map
    («供託委託契約により充てることができる額» w)).sum

/-- 第二項: 前受金保全措置は、前受業務保証金の供託又は前受業務保証金供託委託契約の締結であつて、その措置
により、許可割賦販売業者が…基準額をその契約によつて生じた債務の弁済に充てることができるものとする。
「日」までに講じた措置により基準額を弁済に充てることができる。
（充てることができる額の合計が基準額以上であることを、二倍して整数で比較する: 2 ×（合計 + 営業保証金の額）≥ 前受金の合計額。） -/
@[provision "18_3/2", term "前受金保全措置は、前受業務保証金の供託又は前受業務保証金供託委託契約の締結であつて、その措置により、許可割賦販売業者が、基準日において前払式割賦販売の契約を締結している者から当該基準日までにその契約に係る商品の代金の全部又は一部として受領した前受金の合計額の二分の一に相当する額から当該基準日における第十七条第一項に規定する営業保証金の額を差し引いた額に相当する額（以下「基準額」という。）をその契約によつて生じた債務の弁済に充てることができるものとする" en "measures to secure advance payments are the deposit of the advance-payment business security deposit or the conclusion of a deposit entrustment contract by which the seller can appropriate the reference amount to the performance of obligations arising from prepaid instalment sale contracts"]
def «前受金保全措置を講じた» («日» : Date) («基準日» : Date) («基準日における状況» : «第十七条».«第十七条の事実»)
    (w : «第十八条の三の事実») («許可割賦販売業者» : Ref «民法».«人») : Prop :=
  w.«第十八条の三_前受金の合計額» «許可割賦販売業者» «基準日» ≤
    2 * («措置により充てることができる額» «日» «基準日» w «許可割賦販売業者» +
      «基準日における営業保証金の額» «基準日における状況» «許可割賦販売業者»)

instance («日» «基準日» : Date) (s : «第十七条».«第十七条の事実») (w : «第十八条の三の事実»)
    (p : Ref «民法».«人») : Decidable («前受金保全措置を講じた» «日» «基準日» s w p) := by
  unfold «前受金保全措置を講じた»; infer_instance

/-- 第二項: 許可割賦販売業者が、「日」までに、当該基準日に係る基準額について前受金保全措置を講じた。 -/
@[provision "18_3/1", term "次項の前受金保全措置を講じ" en "has taken the measures to secure advance payments under the following paragraph"]
def «許可割賦販売業者が前受金保全措置を講じた» («日» : Date) («基準日» : Date)
    («基準日における状況» : «第十七条».«第十七条の事実») (w : «第十八条の三の事実»)
    («許可割賦販売業者» : Ref «民法».«人») : Prop :=
  «割賦販売法».«許可割賦販売業者» w.«to前払式割賦販売の事実» «許可割賦販売業者» ∧
    «前受金保全措置を講じた» «日» «基準日» «基準日における状況» w «許可割賦販売業者»

instance («日» «基準日» : Date) (s : «第十七条».«第十七条の事実») (w : «第十八条の三の事実»)
    (p : Ref «民法».«人») : Decidable («許可割賦販売業者が前受金保全措置を講じた» «日» «基準日» s w p) := by
  unfold «許可割賦販売業者が前受金保全措置を講じた»; infer_instance

/-! ## 第一項 -/

/-- 第一項: 「日」に新たに契約を締結することについて、前受金保全措置を講じ、次条第一項の規定によりその旨を
届け出た後である。 -/
@[provision "18_3/1", term "次項の前受金保全措置を講じ、次条第一項の規定によりその旨を経済産業大臣に届け出た後" en "after taking the measures to secure advance payments and notifying the Minister to that effect under Article 18-4(1)"]
def «措置を講じ届け出た後である» («日» : Date) («基準日» : Date)
    («基準日における状況» : «第十七条».«第十七条の事実») (w : «第十八条の三の事実»)
    («許可割賦販売業者» : Ref «民法».«人») : Prop :=
  «許可割賦販売業者が前受金保全措置を講じた» «日» «基準日» «基準日における状況» w «許可割賦販売業者» ∧
    ∃ f ∈ (w.«第十八条の三_届出の日» «許可割賦販売業者» «基準日»).toList, f ≤ «日»

instance («日» «基準日» : Date) (s : «第十七条».«第十七条の事実») (w : «第十八条の三の事実»)
    (p : Ref «民法».«人») : Decidable («措置を講じ届け出た後である» «日» «基準日» s w p) := by
  unfold «措置を講じ届け出た後である»; infer_instance

/-- 第一項: その業者が営む割賦販売の契約のうち、前払式割賦販売の契約（第八条の適用除外に当たる割賦販売の契約を
除く。）。 -/
@[provision "18_3/1", term "新たに前払式割賦販売の契約" en "new prepaid instalment sale contract"]
def «新たに締結した前払式割賦販売の契約» (w : «第十八条の三の事実») («許可割賦販売業者» : Ref «民法».«人»)
    («契約» : Ref «取引») : Prop :=
  «契約» ∈ w.«営む割賦販売の契約» «許可割賦販売業者» ∧
    «前払式割賦販売» w.«to前払式割賦販売の事実» «契約» ∧
    ¬ «第八条の適用除外» w.«to前払式割賦販売の事実».«to適用除外に係る事実» «契約»

instance (w : «第十八条の三の事実») (p : Ref «民法».«人») (t : Ref «取引») :
    Decidable («新たに締結した前払式割賦販売の契約» w p t) := by
  unfold «新たに締結した前払式割賦販売の契約»; infer_instance

/-- 第一項: 許可割賦販売業者は、基準日において…前受金の合計額の二分の一に相当する額が当該基準日における
第十七条第一項に規定する営業保証金の額をこえるときは、次項の前受金保全措置を講じ、次条第一項の規定により
その旨を経済産業大臣に届け出た後でなければ、基準日の翌日から起算して五十日を経過した日以後においては、
新たに前払式割賦販売の契約を締結してはならない。その契約を、この禁止に違反して締結した。 -/
@[provision "18_3/1", term "許可割賦販売業者は、毎年三月三十一日及び九月三十日（以下これらの日を「基準日」という。）において前払式割賦販売の契約を締結している者から基準日までにその契約に係る商品の代金の全部又は一部として受領した前受金の合計額の二分の一に相当する額が当該基準日における第十七条第一項に規定する営業保証金の額をこえるときは、次項の前受金保全措置を講じ、次条第一項の規定によりその旨を経済産業大臣に届け出た後でなければ、基準日の翌日から起算して五十日を経過した日以後においては、新たに前払式割賦販売の契約を締結してはならない" en "a licensed instalment seller whose half of advance payments received exceeds the business security deposit as of a reference date shall not conclude new prepaid instalment sale contracts on or after the fiftieth day counted from the day after the reference date unless it has taken the measures and notified the Minister"]
def «第一項の禁止に違反して締結した» («基準日» : Date) («基準日における状況» : «第十七条».«第十七条の事実»)
    (w : «第十八条の三の事実») («許可割賦販売業者» : Ref «民法».«人») («契約» : Ref «取引») : Prop :=
  «割賦販売法».«許可割賦販売業者» w.«to前払式割賦販売の事実» «許可割賦販売業者» ∧
  «第十八条の三».«基準日» «基準日» ∧
  «前受金の二分の一が営業保証金の額をこえる» «基準日» «基準日における状況» w «許可割賦販売業者» ∧
  «新たに締結した前払式割賦販売の契約» w «許可割賦販売業者» «契約» ∧
  «五十日を経過する日» «基準日» < w.«契約を締結した日» «契約» ∧
  ¬ «措置を講じ届け出た後である» (w.«契約を締結した日» «契約») «基準日» «基準日における状況» w
    «許可割賦販売業者»

instance («基準日» : Date) (s : «第十七条».«第十七条の事実») (w : «第十八条の三の事実»)
    (p : Ref «民法».«人») (t : Ref «取引») :
    Decidable («第一項の禁止に違反して締結した» «基準日» s w p t) := by
  unfold «第一項の禁止に違反して締結した»; infer_instance

/-- 第一項: 許可割賦販売業者が、その基準日について、前受金保全措置を講じ届け出た後でなければ新たに前払式割賦
販売の契約を締結してはならないとの禁止に違反して、いずれかの契約を締結した。 -/
@[provision "18_3/1", term "新たに前払式割賦販売の契約を締結してはならない" en "shall not conclude new prepaid instalment sale contracts (some contract was concluded in breach)"]
def «第一項の禁止に違反する» («基準日» : Date) («基準日における状況» : «第十七条».«第十七条の事実»)
    (w : «第十八条の三の事実») («許可割賦販売業者» : Ref «民法».«人») : Prop :=
  ∃ t ∈ w.«営む割賦販売の契約» «許可割賦販売業者»,
    «第一項の禁止に違反して締結した» «基準日» «基準日における状況» w «許可割賦販売業者» t

instance («基準日» : Date) (s : «第十七条».«第十七条の事実») (w : «第十八条の三の事実»)
    (p : Ref «民法».«人») : Decidable («第一項の禁止に違反する» «基準日» s w p) := by
  unfold «第一項の禁止に違反する»; infer_instance

end «第十八条の三»

end «割賦販売法»
