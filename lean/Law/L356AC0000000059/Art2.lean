import Horei
import Law.L129AC0000000089.Persons

/-!
# 銀行法 第二条（定義等） — この法律の基本的な定義

第二条第一項から第三十二項までの全定義を、関係による符号化（`Horei.Relation`）で符号化する。

読み方:

* **人** は `Ref «民法».«人»` である（個人も法人も）。個人、法人、外国法人の別は民法の `«人の事実»` の `«人としての事実»` が
  その人に結び付ける `«民法».«人»` で問い、`«民法».«法人»` などで判断する。銀行、議決権の保有者、会社、
  銀行代理業者、電子決済等取扱業者、協会、指定紛争解決機関は型ではなく、人について判断する定義である。
* **繰り返し現れるもの** は実体（`@[entity]`）である: 受け入れる金銭（第三項〜第五項）、議決権の保有
  （第八項・第十一項）、保有する出資（第十二項）、銀行代理業の行為（第十四項）、電子決済等取扱業の行為
  （第十七項）、電子決済等代行業の行為（第二十一項、`«行為»`）、業務（第二十五項）、苦情又は紛争・手続
  （第二十八項〜第三十一項）、契約（第三十二項）。人の営業は、その人が営業として行うこれらの実体の一覧
  （すべてを挙げたもの）として問う。
* **事実** は項の群ごとの状況（`@[situation]`）に置く。`«金銭の受入れの事実»`（第三項〜第五項）、
  `«人及び法人の事実»`（第六項。人の別と法人の形態・議決権の数）、`«銀行の事実»`（第一項・第二項）、
  `«子会社の事実»`（第八項・第十一項）、`«銀行主要株主の事実»`（第九項・第十項）、`«持株会社の事実»`
  （第十二項・第十三項）、`«銀行代理業の事実»`（第十四項〜第十六項）、`«電子決済等取扱業の事実»`
  （第十七項〜第二十項）、`«電子決済等代行業の事実»`（第二十一項〜第二十三項）、`«銀行業務等の事実»`
  （第二十五項〜第二十七項）、`«紛争解決等業務の事実»`（第二十四項、第二十八項〜第三十二項）。
  `«第二条の事実»` はそのすべてを拡張する。後続の条は、読む定義の状況を拡張する。
* 番号による主体の参照（旧 `«主体».«番号»`、`«関係者»`）はなくなった。誰が誰の議決権を保有するか、誰の
  ために代理するか、誰の委託を受けたかは、実体の事実が人を指す（`Ref`）ことで表す。
* 第八項の子会社は、会社とその子会社が保有する議決権から子会社を順に求め、増えなくなるまで繰り返す
  （後段のみなし）。保有者の側から議決権の保有を問うので、子会社の一覧（`«子会社の一覧»`）も求まる。
  繰返しの回数には上限（千回）を置くが、子会社が増えなくなつた時点で止まる。
* 第九項の内閣府令で定める要件、第十項の第五十二条の九の認可は、保有者と会社（銀行）の間の関係として
  問う（旧符号化では保有者の記録に会社の番号の一覧として持たせていた。）。

この法律で定義されない借用概念（会社、株式会社、一般社団法人、預金、為替取引）は、その法令が符号化される
まで、一つの入力を読む `status "external"` の定義として置く（会社法第二条第一号・第二号、一般社団法人及び
一般財団法人に関する法律）。後続の条文（第四条第一項の免許、第十条・第十一条、第五十二条の九、
第五十二条の十七、第五十二条の三十六、第五十二条の六十の三、第五十二条の六十の二十五、第五十二条の六十一の十九、
第五十二条の六十二の各処分）への参照は、それらの条文が本条を参照するので、その処分を受けているかを問う
人の事実として置く。

Source: e-Gov law 356AC0000000059, revision 356AC0000000059_20260812_508AC0000000064.
-/

-- lint: allow reference 2/25 「第十一条の規定により営む業務」は入力 «第十条及び第十一条の規定により営む業務である» で問う。第十一条（Art11）は本条を取り込むので、本条から «第十一条により営むことができる» 等を呼ぶと取り込みが循環する。
-- lint: allow party 2/25 「当該銀行のために銀行代理業を営む者」は «銀行業務» が第十四項の «銀行代理業» と «代理又は媒介の本人» で判断している。提示された «第四条の二の二_当該銀行のために銀行代理業を営む者» は施行令第四条の二の二の定義であり、下位法令で本法から呼べない。

open Horei

namespace «銀行法»

instrument "356AC0000000059" "356AC0000000059_20260812_508AC0000000064" "法律" "銀行法"

/-! ## 第三項〜第五項 定期積金・定期積金等・預金者等 -/

/-- 第二項第一号・第三項・第四項: 営業として受け入れられる一口の金銭（預金、定期積金、掛金など）。
受け入れる者と預け入れた者は、それぞれの人の事実がこれを挙げる。 -/
@[provision "2/3", term "金銭" en "money received", entity]
structure «受け入れる金銭» where
  deriving Repr, DecidableEq

/-- 第三項〜第五項の判断に必要な、受け入れる金銭とそれを預け入れた者に関する事実。 -/
@[provision "2", situation]
structure «金銭の受入れの事実» where
  /-- 第二項第一号: その金銭が預金として受け入れるものであるか（「預金」はこの法律で定義されない。）。 -/
  «預金として受け入れる» : Ref «受け入れる金銭» → Bool
  /-- 第三項: 期限を定めて一定金額の給付を行うことを約して受け入れるか。 -/
  «期限を定めて一定金額の給付を行うことを約する» : Ref «受け入れる金銭» → Bool
  /-- 第三項: 定期に又は一定の期間内において数回にわたり受け入れるか。 -/
  «定期に又は一定の期間内において数回にわたり受け入れる» : Ref «受け入れる金銭» → Bool
  /-- 第四項: 一定の期間を定め、その中途又は満了の時において一定の金額の給付を行うことを約して、当該期間内に
  おいて受け入れる掛金であるか。 -/
  «一定の期間内に受け入れその中途又は満了の時に一定の金額を給付する掛金» : Ref «受け入れる金銭» → Bool
  /-- 第五項: その者が預け入れ、又は払い込んだ金銭（預金、定期積金、掛金など。すべてを挙げる。）。 -/
  «預け入れた金銭» : Ref «民法».«人» → List (Ref «受け入れる金銭»)
attribute [provision "2/3", term "期限を定めて一定金額の給付を行うことを約し" en "is received under a promise to pay a fixed amount at a fixed time"] «銀行法».«金銭の受入れの事実».«期限を定めて一定金額の給付を行うことを約する»
attribute [provision "2/3", term "定期に又は一定の期間内において数回にわたり受け入れる" en "is received periodically or several times within a fixed period"] «銀行法».«金銭の受入れの事実».«定期に又は一定の期間内において数回にわたり受け入れる»
attribute [provision "2/4", term "一定の期間を定め、その中途又は満了の時において一定の金額の給付を行うことを約して、当該期間内において受け入れる掛金" en "installment received within a fixed period under a promise to pay a fixed amount during or at the end of the period"] «銀行法».«金銭の受入れの事実».«一定の期間内に受け入れその中途又は満了の時に一定の金額を給付する掛金»
attribute [provision "2/5", term "預金者及び定期積金の積金者" en "depositors and installment savings holders (money they deposited or paid in)"] «銀行法».«金銭の受入れの事実».«預け入れた金銭»
attribute [provision "2/2/1", term "預金" en "is received as a deposit"] «銀行法».«金銭の受入れの事実».«預金として受け入れる»

/-- 預金。この法律は預金を定義しない（借用概念）。定義する法令が符号化されるまでは入力とする。 -/
@[provision "2/2/1", term "預金" en "deposit" status "external"]
def «預金» (w : «金銭の受入れの事実») (r : Ref «受け入れる金銭») : Prop := w.«預金として受け入れる» r = true

instance (w : «金銭の受入れの事実») (r : Ref «受け入れる金銭») : Decidable («預金» w r) := by
  unfold «預金»; infer_instance

/-- 第三項: 「定期積金」とは、期限を定めて一定金額の給付を行うことを約して、定期に又は
一定の期間内において数回にわたり受け入れる金銭をいう。 -/
@[provision "2/3", term "この法律において「定期積金」とは、期限を定めて一定金額の給付を行うことを約して、定期に又は一定の期間内において数回にわたり受け入れる金銭をいう" en "in this Act, \"installment savings\" means money received periodically or several times within a fixed period under a promise to pay a fixed amount at a fixed time"]
def «定期積金» (w : «金銭の受入れの事実») (r : Ref «受け入れる金銭») : Prop :=
  w.«期限を定めて一定金額の給付を行うことを約する» r = true ∧
  w.«定期に又は一定の期間内において数回にわたり受け入れる» r = true

instance (w : «金銭の受入れの事実») (r : Ref «受け入れる金銭») : Decidable («定期積金» w r) := by
  unfold «定期積金»; infer_instance

/-- 第四項: 「定期積金等」とは、定期積金のほか、一定の期間を定め、その中途又は満了の時に
おいて一定の金額の給付を行うことを約して、当該期間内において受け入れる掛金をいう。 -/
@[provision "2/4", term "この法律において「定期積金等」とは、定期積金のほか、一定の期間を定め、その中途又は満了の時において一定の金額の給付を行うことを約して、当該期間内において受け入れる掛金をいう" en "in this Act, \"installment savings, etc.\" means, besides installment savings, installments received within a fixed period under a promise to pay a fixed amount during or at the end of the period"]
def «定期積金等» (w : «金銭の受入れの事実») (r : Ref «受け入れる金銭») : Prop :=
  «定期積金» w r ∨ w.«一定の期間内に受け入れその中途又は満了の時に一定の金額を給付する掛金» r = true

instance (w : «金銭の受入れの事実») (r : Ref «受け入れる金銭») : Decidable («定期積金等» w r) := by
  unfold «定期積金等»; infer_instance

/-- 第五項: 預金者（預金を預け入れた者）。 -/
@[provision "2/5", term "預金者" en "depositor"]
def «預金者» (w : «金銭の受入れの事実») («預け入れた者» : Ref «民法».«人») : Prop :=
  ∃ r ∈ w.«預け入れた金銭» «預け入れた者», «預金» w r

instance (w : «金銭の受入れの事実») (p : Ref «民法».«人») : Decidable («預金者» w p) := by
  unfold «預金者»; infer_instance

/-- 第五項: 定期積金の積金者（前項に規定する掛金の掛金者を含む。）。 -/
@[provision "2/5", term "定期積金の積金者（前項に規定する掛金の掛金者を含む。）" en "installment savings holder (including payers of the installments under the preceding paragraph)"]
def «定期積金の積金者» (w : «金銭の受入れの事実») («預け入れた者» : Ref «民法».«人») : Prop :=
  ∃ r ∈ w.«預け入れた金銭» «預け入れた者», «定期積金等» w r

instance (w : «金銭の受入れの事実») (p : Ref «民法».«人») : Decidable («定期積金の積金者» w p) := by
  unfold «定期積金の積金者»; infer_instance

/-- 第五項: 「預金者等」とは、預金者及び定期積金の積金者（前項に規定する掛金の掛金者を
含む。）をいう。 -/
@[provision "2/5", term "この法律において「預金者等」とは、預金者及び定期積金の積金者（前項に規定する掛金の掛金者を含む。）をいう" en "in this Act, \"depositors, etc.\" means depositors and installment savings holders (including payers of the installments under the preceding paragraph)"]
def «預金者等» (w : «金銭の受入れの事実») («預け入れた者» : Ref «民法».«人») : Prop :=
  «預金者» w «預け入れた者» ∨ «定期積金の積金者» w «預け入れた者»

instance (w : «金銭の受入れの事実») (p : Ref «民法».«人») : Decidable («預金者等» w p) := by
  unfold «預金者等»; infer_instance

/-! ## 第六項・第七項 人と法人、総株主等の議決権、株式等 -/

/-- 第七項: 出資の単位の別。 -/
@[provision "2/7", term "株式又は持分" en "shares or equity interests"]
inductive «出資の種類» where
  /-- 株式。 -/
  | «株式»
  /-- 持分。 -/
  | «持分»
  deriving Repr, DecidableEq
attribute [provision "2/7", term "株式" en "shares"] «銀行法».«出資の種類».«株式»
attribute [provision "2/7", term "持分" en "equity interests"] «銀行法».«出資の種類».«持分»

/-- 第六項ほか: 人の別（個人、法人、外国法人）と、法人である者の形態及び議決権の数に関する事実。 -/
@[provision "2", situation]
structure «人及び法人の事実» extends «民法».«人の事実» where
  /-- 会社法第二条第一号・第二号: 法人であるその者が会社（外国会社を含む。）であるか（法人である場合に限つて
  問う。）。 -/
  «会社である» : Ref «民法».«人» → Bool
  /-- 会社法第二条第一号: その会社が株式会社（外国会社にあつては、株式会社と同種の又は類似するもの）であるか
  （会社である場合に限つて問う。）。 -/
  «株式会社である» : Ref «民法».«人» → Bool
  /-- 一般社団法人及び一般財団法人に関する法律: 法人であるその者が一般社団法人であるか（法人である場合に限つて
  問う。）。 -/
  «一般社団法人である» : Ref «民法».«人» → Bool
  /-- 第六項: その者の総株主又は総出資者の議決権の数（株式会社にあつては、株主総会において決議を
  することができる事項の全部につき議決権を行使することができない株式についての議決権を除く。）。 -/
  «総株主又は総出資者の議決権の数» : Ref «民法».«人» → Nat
  /-- 第六項: 会社法第八百七十九条第三項（特別清算事件の管轄）の規定により議決権を有するものと
  みなされる株式についての議決権の数（株式会社である場合に限つて問う。）。 -/
  «特別清算事件の管轄に関し議決権を有するものとみなされる株式についての議決権の数» : Ref «民法».«人» → Nat
attribute [provision "2/8", term "会社" en "is a company"] «銀行法».«人及び法人の事実».«会社である»
attribute [provision "2/6", term "株式会社" en "is a stock company"] «銀行法».«人及び法人の事実».«株式会社である»
attribute [provision "2/20", term "一般社団法人" en "is a general incorporated association"] «銀行法».«人及び法人の事実».«一般社団法人である»
attribute [provision "2/6", term "総株主又は総出資者の議決権" en "voting rights of all shareholders or all investors"] «銀行法».«人及び法人の事実».«総株主又は総出資者の議決権の数»
attribute [provision "2/6", term "会社法（平成十七年法律第八十六号）第八百七十九条第三項（特別清算事件の管轄）の規定により議決権を有するものとみなされる株式についての議決権" en "voting rights for shares deemed to carry voting rights under Article 879(3) of the Companies Act"] «銀行法».«人及び法人の事実».«特別清算事件の管轄に関し議決権を有するものとみなされる株式についての議決権の数»

/-! ### 借用概念 -/

/-- 会社（会社法第二条第一号の会社及び同条第二号の外国会社）。会社法が符号化されるまでは
会社であるかを入力とする。 -/
@[provision "2/8", term "会社" en "company" status "external"]
def «会社» (w : «人及び法人の事実») (p : Ref «民法».«人») : Prop :=
  «民法».«法人» (w.«人としての事実» p) ∧
  w.«会社である» p = true

instance (w : «人及び法人の事実») (p : Ref «民法».«人») : Decidable («会社» w p) := by
  unfold «会社»; infer_instance

/-- 国内の会社（外国会社を除く会社）。 -/
@[provision "2/12", term "国内の会社" en "domestic company" status "external"]
def «国内の会社» (w : «人及び法人の事実») (p : Ref «民法».«人») : Prop :=
  «会社» w p ∧ ¬ «民法».«外国法人» (w.«人としての事実» p)

instance (w : «人及び法人の事実») (p : Ref «民法».«人») : Decidable («国内の会社» w p) := by
  unfold «国内の会社»; infer_instance

/-- 株式会社（会社法第二条第一号）。 -/
@[provision "2/6", term "株式会社" en "stock company" status "external"]
def «株式会社» (w : «人及び法人の事実») (p : Ref «民法».«人») : Prop :=
  «国内の会社» w p ∧ w.«株式会社である» p = true

instance (w : «人及び法人の事実») (p : Ref «民法».«人») : Decidable («株式会社» w p) := by
  unfold «株式会社»; infer_instance

/-- 一般社団法人（一般社団法人及び一般財団法人に関する法律）。 -/
@[provision "2/20", term "一般社団法人" en "general incorporated association" status "external"]
def «一般社団法人» (w : «人及び法人の事実») (p : Ref «民法».«人») : Prop :=
  «民法».«法人» (w.«人としての事実» p) ∧ ¬ «民法».«外国法人» (w.«人としての事実» p) ∧
  w.«一般社団法人である» p = true

instance (w : «人及び法人の事実») (p : Ref «民法».«人») : Decidable («一般社団法人» w p) := by
  unfold «一般社団法人»; infer_instance

/-- 第六項: 「総株主等の議決権」とは、総株主又は総出資者の議決権（株式会社にあつては、
株主総会において決議をすることができる事項の全部につき議決権を行使することができない株式に
ついての議決権を除き、会社法第八百七十九条第三項の規定により議決権を有するものとみなされる
株式についての議決権を含む。）をいう。法人でない者については零とする。 -/
@[provision "2/6", term "この法律において「総株主等の議決権」とは、総株主又は総出資者の議決権（株式会社にあつては、株主総会において決議をすることができる事項の全部につき議決権を行使することができない株式についての議決権を除き、会社法（平成十七年法律第八十六号）第八百七十九条第三項（特別清算事件の管轄）の規定により議決権を有するものとみなされる株式についての議決権を含む。以下同じ。）をいう" en "in this Act, \"voting rights of all shareholders, etc.\" means the voting rights of all shareholders or all investors (for a stock company, excluding voting rights on shares that cannot be exercised on any matter resolvable at a shareholders meeting and including voting rights on shares deemed to carry voting rights under Article 879(3) of the Companies Act)"]
def «総株主等の議決権» (w : «人及び法人の事実») (c : Ref «民法».«人») : Nat :=
  if «民法».«法人» (w.«人としての事実» c) then
    if «株式会社» w c then
      w.«総株主又は総出資者の議決権の数» c +
        w.«特別清算事件の管轄に関し議決権を有するものとみなされる株式についての議決権の数» c
    else w.«総株主又は総出資者の議決権の数» c
  else 0

/-! ## 第一項・第二項 銀行・銀行業 -/

/-- 第一項・第二項の判断に必要な、人の営業と免許に関する事実。 -/
@[provision "2", situation]
structure «銀行の事実» extends «金銭の受入れの事実» where
  /-- 第一項: その者が第四条第一項の内閣総理大臣の免許を受けているか。 -/
  «第四条第一項の免許を受けている» : Ref «民法».«人» → Bool
  /-- 第二項第一号: その者が営業として受け入れる金銭（すべてを挙げる。）。 -/
  «営業として受け入れる金銭» : Ref «民法».«人» → List (Ref «受け入れる金銭»)
  /-- 第二項第一号: その者が資金の貸付け又は手形の割引を営業として行うか。 -/
  «資金の貸付け又は手形の割引を行う» : Ref «民法».«人» → Bool
  /-- 第二項第二号: その者が為替取引を営業として行うか。 -/
  «為替取引を行う» : Ref «民法».«人» → Bool
attribute [provision "2/1", term "第四条第一項の内閣総理大臣の免許を受け" en "has received the license of the Prime Minister under Article 4(1)"] «銀行法».«銀行の事実».«第四条第一項の免許を受けている»
attribute [provision "2/2/1", term "預金又は定期積金の受入れ" en "money accepted in the course of business"] «銀行法».«銀行の事実».«営業として受け入れる金銭»
attribute [provision "2/2/1", term "資金の貸付け又は手形の割引" en "lending of funds or discounting of bills"] «銀行法».«銀行の事実».«資金の貸付け又は手形の割引を行う»
attribute [provision "2/2/2", term "為替取引" en "funds transfer transactions"] «銀行法».«銀行の事実».«為替取引を行う»

/-- 第二項第一号: 預金又は定期積金の受入れと資金の貸付け又は手形の割引とを併せ行うこと。 -/
@[provision "2/2/1", term "預金又は定期積金の受入れと資金の貸付け又は手形の割引とを併せ行うこと"
    en "accepting deposits or installment savings together with lending or discounting bills"]
def «預金等の受入れと貸付け等の併営» (w : «銀行の事実») («営む者» : Ref «民法».«人») : Prop :=
  (∃ r ∈ w.«営業として受け入れる金銭» «営む者»,
    «預金» w.«to金銭の受入れの事実» r ∨ «定期積金» w.«to金銭の受入れの事実» r) ∧
  w.«資金の貸付け又は手形の割引を行う» «営む者» = true

instance (w : «銀行の事実») (p : Ref «民法».«人») : Decidable («預金等の受入れと貸付け等の併営» w p) := by
  unfold «預金等の受入れと貸付け等の併営»; infer_instance

/-- 第二項第二号: 為替取引を行うこと。 -/
@[provision "2/2/2", term "為替取引を行うこと" en "conducting funds transfer transactions" status "external"]
def «為替取引を行うこと» (w : «銀行の事実») («営む者» : Ref «民法».«人») : Prop :=
  w.«為替取引を行う» «営む者» = true

instance (w : «銀行の事実») (p : Ref «民法».«人») : Decidable («為替取引を行うこと» w p) := by
  unfold «為替取引を行うこと»; infer_instance

/-- 第二項: 「銀行業」とは、次に掲げる行為のいずれかを行う営業をいう（その者の営業が銀行業である。）。 -/
@[provision "2/2", term "この法律において「銀行業」とは、次に掲げる行為のいずれかを行う営業をいう" en "in this Act, \"banking business\" means a business conducting any of the following acts"]
def «銀行業» (w : «銀行の事実») («営む者» : Ref «民法».«人») : Prop :=
  «預金等の受入れと貸付け等の併営» w «営む者» ∨ «為替取引を行うこと» w «営む者»

instance (w : «銀行の事実») (p : Ref «民法».«人») : Decidable («銀行業» w p) := by
  unfold «銀行業»; infer_instance

/-- 第一項: 「銀行」とは、第四条第一項の内閣総理大臣の免許を受けて銀行業を営む者をいう。 -/
@[provision "2/1", term "この法律において「銀行」とは、第四条第一項の内閣総理大臣の免許を受けて銀行業を営む者をいう" en "in this Act, \"bank\" means a person conducting banking business under the license of the Prime Minister under Article 4(1)"]
def «銀行» (w : «銀行の事実») (p : Ref «民法».«人») : Prop :=
  w.«第四条第一項の免許を受けている» p = true ∧ «銀行業» w p

instance (w : «銀行の事実») (p : Ref «民法».«人») : Decidable («銀行» w p) := by
  unfold «銀行»; infer_instance

/-! ## 第八項・第十一項 子会社・保有する議決権 -/

/-- 第六項・第八項・第十項・第十一項: 一の保有者が一の発行者について保有する議決権の一口。 -/
@[provision "2/11", term "議決権" en "voting rights held", entity]
structure «議決権の保有» where
  deriving Repr, DecidableEq

/-- 第十一項: 議決権の保有の態様。 -/
@[provision "2/11"]
inductive «保有の態様» where
  /-- 自己の財産として保有する（他人（仮設人を含む。）の名義をもつて保有するものを含む。）。 -/
  | «通常の保有»
  /-- 金銭又は有価証券の信託に係る信託財産として所有する株式等に係る議決権で、委託者又は
  受益者が行使し、又はその行使について保有者に指図を行うことができるもの。 -/
  | «信託財産として所有し委託者又は受益者が行使又は指図できる»
  /-- 内閣府令で定める議決権（前の態様に掲げるものを除く。）。 -/
  | «内閣府令で定める議決権»
  /-- 信託財産である株式等に係る議決権で、保有者が委託者若しくは受益者として行使し、又は
  その行使について指図を行うことができるもの。 -/
  | «委託者又は受益者として行使又は指図できる»
  /-- 社債、株式等の振替に関する法律第百四十七条第一項又は第百四十八条第一項の規定により
  発行者に対抗することができない株式に係る議決権。 -/
  | «振替法により発行者に対抗することができない株式»
  deriving Repr, DecidableEq
attribute [provision "2/11", term "保有する議決権" en "voting rights held"] «銀行法».«保有の態様».«通常の保有»
attribute [provision "2/11", term "信託財産として所有する株式等に係る議決権" en "voting rights on shares owned as trust property"] «銀行法».«保有の態様».«信託財産として所有し委託者又は受益者が行使又は指図できる»
attribute [provision "2/11", term "内閣府令で定める議決権" context "その他内閣府令で定める議決権を含まない" en "voting rights specified by Cabinet Office Ordinance"] «銀行法».«保有の態様».«内閣府令で定める議決権»
attribute [provision "2/11", term "信託財産である株式等に係る議決権で、当該会社又は当該議決権の保有者が委託者若しくは受益者として行使し、又はその行使について指図を行うことができるもの" en "voting rights on shares that are trust property which the company or holder can exercise, or direct the exercise of, as settlor or beneficiary"] «銀行法».«保有の態様».«委託者又は受益者として行使又は指図できる»
attribute [provision "2/11", term "第百四十七条第一項又は第百四十八条第一項の規定により発行者に対抗することができない株式" en "shares that cannot be asserted against the issuer under Article 147(1) or 148(1)"] «銀行法».«保有の態様».«振替法により発行者に対抗することができない株式»

/-- 第八項・第十一項の判断に必要な、議決権の保有に関する事実。 -/
@[provision "2", situation]
structure «子会社の事実» extends «人及び法人の事実» where
  /-- 第八項・第十項・第十一項: その者が保有する議決権（他人（仮設人を含む。）の名義をもつて保有するものを
  含む。発行者ごと、態様ごとに一口として、すべてを挙げる。）。 -/
  «保有する議決権» : Ref «民法».«人» → List (Ref «議決権の保有»)
  /-- その議決権に係る株式等の発行者。 -/
  «議決権の発行者» : Ref «議決権の保有» → Ref «民法».«人»
  /-- その一口の議決権の数。 -/
  «議決権の数» : Ref «議決権の保有» → Nat
  /-- 第十一項: 保有の態様。 -/
  «議決権の保有の態様» : Ref «議決権の保有» → «保有の態様»
  /-- 第十一項括弧書: 委託者又は受益者として行使又は指図できる議決権であつて、内閣府令で定める議決権に
  該当するか（その態様である場合に限つて問う。委任事項）。 -/
  «委託者等として行使できるもののうち内閣府令で定める議決権に該当する» : Ref «議決権の保有» → Bool
attribute [provision "2/11", term "議決権の保有者が保有する議決権" en "voting rights held"] «銀行法».«子会社の事実».«保有する議決権»
attribute [provision "2/11", term "発行者" en "issuer"] «銀行法».«子会社の事実».«議決権の発行者»
attribute [provision "2/10", term "数の議決権" en "number of voting rights"] «銀行法».«子会社の事実».«議決権の数»
attribute [provision "2/11", term "金銭又は有価証券の信託に係る信託財産として所有する株式等に係る議決権" en "manner of holding"] «銀行法».«子会社の事実».«議決権の保有の態様»
attribute [provision "2/11", term "内閣府令で定める議決権" context "内閣府令で定める議決権を除く" en "is a voting right specified by Cabinet Office Ordinance"] «銀行法».«子会社の事実».«委託者等として行使できるもののうち内閣府令で定める議決権に該当する»

/-- 第十一項: 金銭又は有価証券の信託に係る信託財産として所有する株式等に係る議決権（委託者又は
受益者が行使し、又はその行使について当該会社若しくは当該議決権の保有者に指図を行うことが
できるものに限る。）は、保有する議決権に含まない。 -/
@[provision "2/11", term "金銭又は有価証券の信託に係る信託財産として所有する株式等に係る議決権（委託者又は受益者が行使し、又はその行使について当該会社若しくは当該議決権の保有者に指図を行うことができるものに限る。）" en "voting rights on shares owned as trust property in a money or securities trust (limited to those the settlor or beneficiary can exercise or direct)"]
def «信託財産として所有する株式等に係る議決権» (w : «子会社の事実») (h : Ref «議決権の保有») : Prop :=
  w.«議決権の保有の態様» h = .«信託財産として所有し委託者又は受益者が行使又は指図できる»

instance (w : «子会社の事実») (h : Ref «議決権の保有») :
    Decidable («信託財産として所有する株式等に係る議決権» w h) := by
  unfold «信託財産として所有する株式等に係る議決権»; infer_instance

/-- 第十一項: その他内閣府令で定める議決権は、保有する議決権に含まない（委任事項）。 -/
@[provision "2/11", term "その他内閣府令で定める議決権" en "other voting rights specified by Cabinet Office Ordinance" status "delegated"]
def «内閣府令で定める含まない議決権» (w : «子会社の事実») (h : Ref «議決権の保有») : Prop :=
  w.«議決権の保有の態様» h = .«内閣府令で定める議決権»

instance (w : «子会社の事実») (h : Ref «議決権の保有») : Decidable («内閣府令で定める含まない議決権» w h) := by
  unfold «内閣府令で定める含まない議決権»; infer_instance

/-- 第十一項括弧書: 委託者又は受益者として行使できる議決権のうち内閣府令で定めるもの（委任事項）。 -/
@[provision "2/11", term "内閣府令で定める議決権" context "内閣府令で定める議決権を除く" en "voting rights specified by Cabinet Office Ordinance" status "delegated"]
def «委託者等として行使できるもののうち内閣府令で定める議決権» (w : «子会社の事実») (h : Ref «議決権の保有») :
    Prop :=
  w.«委託者等として行使できるもののうち内閣府令で定める議決権に該当する» h = true

instance (w : «子会社の事実») (h : Ref «議決権の保有») :
    Decidable («委託者等として行使できるもののうち内閣府令で定める議決権» w h) := by
  unfold «委託者等として行使できるもののうち内閣府令で定める議決権»; infer_instance

/-- 第十一項: 信託財産である株式等に係る議決権で、保有者が委託者若しくは受益者として行使し、
又はその行使について指図を行うことができるもの（内閣府令で定める議決権を除く。）は、保有する
議決権に含む。 -/
@[provision "2/11", term "信託財産である株式等に係る議決権で、当該会社又は当該議決権の保有者が委託者若しくは受益者として行使し、又はその行使について指図を行うことができるもの（内閣府令で定める議決権を除く。）" en "voting rights on trust-property shares that the company or holder can exercise, or direct, as settlor or beneficiary (excluding those specified by Cabinet Office Ordinance)"]
def «委託者又は受益者として行使し又は指図を行うことができる議決権» (w : «子会社の事実») (h : Ref «議決権の保有») :
    Prop :=
  w.«議決権の保有の態様» h = .«委託者又は受益者として行使又は指図できる» ∧
  ¬ «委託者等として行使できるもののうち内閣府令で定める議決権» w h

instance (w : «子会社の事実») (h : Ref «議決権の保有») :
    Decidable («委託者又は受益者として行使し又は指図を行うことができる議決権» w h) := by
  unfold «委託者又は受益者として行使し又は指図を行うことができる議決権»; infer_instance

/-- 第十一項: 社債、株式等の振替に関する法律第百四十七条第一項又は第百四十八条第一項の規定に
より発行者に対抗することができない株式に係る議決権は、保有する議決権に含む。 -/
@[provision "2/11", term "社債、株式等の振替に関する法律（平成十三年法律第七十五号）第百四十七条第一項又は第百四十八条第一項の規定により発行者に対抗することができない株式に係る議決権" en "voting rights on shares that cannot be asserted against the issuer under Article 147(1) or 148(1) of the Act on Book-Entry Transfer of Company Bonds, Shares, etc."]
def «発行者に対抗することができない株式に係る議決権» (w : «子会社の事実») (h : Ref «議決権の保有») : Prop :=
  w.«議決権の保有の態様» h = .«振替法により発行者に対抗することができない株式»

instance (w : «子会社の事実») (h : Ref «議決権の保有») :
    Decidable («発行者に対抗することができない株式に係る議決権» w h) := by
  unfold «発行者に対抗することができない株式に係る議決権»; infer_instance

/-- 第十一項: 第八項又は第十項の場合において、会社又は議決権の保有者が保有する議決権に算入
される議決権。含まないもの（信託財産として所有するもの、内閣府令で定めるもの）を除き、通常の
保有、委託者又は受益者として行使できるもの及び発行者に対抗することができない株式に係る
ものを含む。 -/
@[provision "2/11", term "第八項又は前項の場合において、会社又は議決権の保有者が保有する議決権には、金銭又は有価証券の信託に係る信託財産として所有する株式等に係る議決権（委託者又は受益者が行使し、又はその行使について当該会社若しくは当該議決権の保有者に指図を行うことができるものに限る。）その他内閣府令で定める議決権を含まないものとし、信託財産である株式等に係る議決権で、当該会社又は当該議決権の保有者が委託者若しくは受益者として行使し、又はその行使について指図を行うことができるもの（内閣府令で定める議決権を除く。）及び社債、株式等の振替に関する法律（平成十三年法律第七十五号）第百四十七条第一項又は第百四十八条第一項の規定により発行者に対抗することができない株式に係る議決権を含むものとする" en "in the cases of paragraph (8) or the preceding paragraph, the voting rights held by a company or holder exclude trust-property voting rights the settlor or beneficiary can exercise or direct and others specified by Cabinet Office Ordinance, and include those the company or holder can exercise or direct as settlor or beneficiary and those on shares not assertable against the issuer"]
def «保有する議決権に算入される» (w : «子会社の事実») (h : Ref «議決権の保有») : Prop :=
  unless'
    (w.«議決権の保有の態様» h = .«通常の保有» ∨
      «委託者又は受益者として行使し又は指図を行うことができる議決権» w h ∨
      «発行者に対抗することができない株式に係る議決権» w h)
    («信託財産として所有する株式等に係る議決権» w h ∨ «内閣府令で定める含まない議決権» w h)

instance (w : «子会社の事実») (h : Ref «議決権の保有») : Decidable («保有する議決権に算入される» w h) := by
  unfold «保有する議決権に算入される»; infer_instance

/-- 第八項・第十項・第十一項: 「保有者たち」が合わせて発行者 c について保有する議決権の数の合計
（第十一項により算入されるものに限る。）。 -/
@[provision "2/11", term "会社又は議決権の保有者が保有する議決権" en "voting rights held by the company or the holder"]
def «保有する議決権の数の合計» (w : «子会社の事実») («保有者たち» : List (Ref «民法».«人»))
    (c : Ref «民法».«人») : Nat :=
  ((«保有者たち».flatMap w.«保有する議決権»).filter (fun h =>
      decide (w.«議決権の発行者» h = c ∧ «保有する議決権に算入される» w h))).map w.«議決権の数» |>.sum

/-- 第十項・第十一項: 議決権の保有者が会社 c について保有する議決権の数。 -/
@[provision "2/10", term "数の議決権の保有者" en "number of voting rights of a holder"]
def «保有する議決権の数» (w : «子会社の事実») («議決権の保有者» : Ref «民法».«人») (c : Ref «民法».«人») : Nat :=
  «保有する議決権の数の合計» w [«議決権の保有者»] c

/-- 第八項: 「保有者たち」が、会社 c の総株主等の議決権の百分の五十を超える議決権を保有する。 -/
@[provision "2/8", term "総株主等の議決権の百分の五十を超える議決権を保有する"
    en "holding more than fifty percent of the voting rights"]
def «過半数の議決権を保有する» (w : «子会社の事実») («保有者たち» : List (Ref «民法».«人»))
    (c : Ref «民法».«人») : Prop :=
  «保有する議決権の数の合計» w «保有者たち» c * 100 > «総株主等の議決権» w.«to人及び法人の事実» c * 50

instance (w : «子会社の事実») (hs : List (Ref «民法».«人»)) (c : Ref «民法».«人») :
    Decidable («過半数の議決権を保有する» w hs c) := by
  unfold «過半数の議決権を保有する»; infer_instance

/-- 第八項: 「他の会社」（当該会社以外の会社）である。 -/
@[provision "2/8", term "他の会社" en "another company"]
def «第二条第八項_他の会社» (w : «人及び法人の事実») («当該会社» «他の会社» : Ref «民法».«人») : Prop :=
  «他の会社» ≠ «当該会社» ∧ «会社» w «他の会社»

instance (w : «人及び法人の事実») (p c : Ref «民法».«人») : Decidable («第二条第八項_他の会社» w p c) := by
  unfold «第二条第八項_他の会社»; infer_instance

/-- 第八項後段: 当該会社及び既に子会社とされた会社 s が合わせて過半数の議決権を保有する他の会社。
候補は、それらの者が議決権を保有する発行者である。当該会社単独の場合（前段）、当該会社及びその子会社の
場合、子会社のみの場合を含む（議決権の数は保有者を加えて減ることがないため、合わせた数で判定すれば
足りる。）。 -/
@[provision "2/8", term "会社及びその一若しくは二以上の子会社又は当該会社の一若しくは二以上の子会社がその総株主等の議決権の百分の五十を超える議決権を保有する他の会社" en "another company more than fifty percent of whose voting rights are held by the company and one or more subsidiaries, or by one or more subsidiaries"]
def «子会社とされる会社» (w : «子会社の事実») («当該会社» : Ref «民法».«人») (s : List (Ref «民法».«人»)) :
    List (Ref «民法».«人») :=
  ((«当該会社» :: s).flatMap (fun h => (w.«保有する議決権» h).map w.«議決権の発行者»)).eraseDups.filter
    (fun c => decide («第二条第八項_他の会社» w.«to人及び法人の事実» «当該会社» c ∧
      «過半数の議決権を保有する» w («当該会社» :: s) c))

/-- 第八項後段: みなしを繰り返し適用する。子会社が増えなくなれば、そこで止まる（`n` は繰返しの上限）。 -/
@[provision "2/8", term "当該会社の子会社とみなす" en "deemed subsidiaries of the company"]
def «子会社の探索» (w : «子会社の事実») («当該会社» : Ref «民法».«人») :
    Nat → List (Ref «民法».«人») → List (Ref «民法».«人»)
  | 0, s => s
  | n + 1, s =>
    let t := «子会社とされる会社» w «当該会社» s
    if t.length ≤ s.length then s else «子会社の探索» w «当該会社» n t

/-- 第八項: 当該会社の子会社の一覧。後段のみなしを、子会社が増えなくなるまで（千回を上限として）
繰り返して適用する。会社でない者は子会社を持たない。 -/
@[provision "2/8", term "この場合において、会社及びその一若しくは二以上の子会社又は当該会社の一若しくは二以上の子会社がその総株主等の議決権の百分の五十を超える議決権を保有する他の会社は、当該会社の子会社とみなす" en "in this case, another company more than fifty percent of whose voting rights are held by the company and its subsidiaries, or by its subsidiaries, is deemed its subsidiary"]
def «子会社の一覧» (w : «子会社の事実») («当該会社» : Ref «民法».«人») : List (Ref «民法».«人») :=
  if «会社» w.«to人及び法人の事実» «当該会社» then «子会社の探索» w «当該会社» 1000 [] else []

/-- 第八項: 「子会社」とは、会社がその総株主等の議決権の百分の五十を超える議決権を保有する
他の会社をいう。この場合において、会社及びその一若しくは二以上の子会社又は当該会社の一若しくは
二以上の子会社がその総株主等の議決権の百分の五十を超える議決権を保有する他の会社は、当該会社の
子会社とみなす。「他の会社」は「当該会社」の子会社である。 -/
@[provision "2/8", term "この法律において「子会社」とは、会社がその総株主等の議決権の百分の五十を超える議決権を保有する他の会社をいう。この場合において、会社及びその一若しくは二以上の子会社又は当該会社の一若しくは二以上の子会社がその総株主等の議決権の百分の五十を超える議決権を保有する他の会社は、当該会社の子会社とみなす" en "in this Act, \"subsidiary company\" means another company more than fifty percent of whose voting rights are held by a company; another company in which the company and its subsidiaries, or its subsidiaries, hold more than fifty percent is deemed its subsidiary"]
def «子会社» (w : «子会社の事実») («当該会社» «他の会社» : Ref «民法».«人») : Prop :=
  «会社» w.«to人及び法人の事実» «他の会社» ∧ «他の会社» ∈ «子会社の一覧» w «当該会社»

instance (w : «子会社の事実») (p c : Ref «民法».«人») : Decidable («子会社» w p c) := by
  unfold «子会社»; infer_instance

/-! ## 第九項・第十項 主要株主基準値・銀行主要株主 -/

/-- 第九項・第十項の判断に必要な、議決権の保有者と会社（銀行）との間の事実。 -/
@[provision "2", situation]
structure «銀行主要株主の事実» extends «銀行の事実», «子会社の事実» where
  /-- 第九項括弧書: 保有者が、その会社の財務及び営業の方針の決定に対して重要な影響を与えることが推測される
  事実が存在するものとして内閣府令で定める要件に該当するか（委任事項）。 -/
  «内閣府令で定める重要な影響の要件に該当する» :
    («議決権の保有者» : Ref «民法».«人») → («会社» : Ref «民法».«人») → Bool
  /-- 第十項: 保有者が、その銀行に係る第五十二条の九第一項の認可を受けて設立され、又は同項若しくは同条
  第二項ただし書の認可を受けているか。 -/
  «第五十二条の九第一項の認可等を受けている» :
    («議決権の保有者» : Ref «民法».«人») → («銀行» : Ref «民法».«人») → Bool
attribute [provision "2/9", term "会社の財務及び営業の方針の決定に対して重要な影響を与えることが推測される事実が存在するものとして内閣府令で定める要件に該当する" en "meets the requirements specified by Cabinet Office Ordinance as facts presumed to have a material influence on the company's financial and business policy decisions"] «銀行法».«銀行主要株主の事実».«内閣府令で定める重要な影響の要件に該当する»
attribute [provision "2/10", term "第五十二条の九第一項の認可を受けて設立され、又は同項若しくは同条第二項ただし書の認可を受けている" en "was incorporated with, or has received, the authorization under Article 52-9(1) or the proviso to (2)"] «銀行法».«銀行主要株主の事実».«第五十二条の九第一項の認可等を受けている»

/-- 第九項括弧書: 議決権の保有者が、会社の財務及び営業の方針の決定に対して重要な影響を与える
ことが推測される事実が存在するものとして内閣府令で定める要件に該当する（委任事項）。 -/
@[provision "2/9", term "会社の財務及び営業の方針の決定に対して重要な影響を与えることが推測される事実が存在するものとして内閣府令で定める要件に該当する者が当該会社の議決権の保有者である" en "a person meeting the requirements specified by Cabinet Office Ordinance as indicating material influence is a holder of the company's voting rights" status "delegated"]
def «内閣府令で定める要件に該当する» (w : «銀行主要株主の事実») («議決権の保有者» c : Ref «民法».«人») : Prop :=
  w.«内閣府令で定める重要な影響の要件に該当する» «議決権の保有者» c = true

instance (w : «銀行主要株主の事実») (h c : Ref «民法».«人») : Decidable («内閣府令で定める要件に該当する» w h c) := by
  unfold «内閣府令で定める要件に該当する»; infer_instance

/-- 第九項: 主要株主基準値の総株主の議決権に対する割合（百分率）。百分の二十。内閣府令で定める要件に
該当する者が当該会社の議決権の保有者である場合にあつては、百分の十五。 -/
@[provision "2/9", term "百分の二十（会社の財務及び営業の方針の決定に対して重要な影響を与えることが推測される事実が存在するものとして内閣府令で定める要件に該当する者が当該会社の議決権の保有者である場合にあつては、百分の十五）" en "twenty percent (fifteen percent where a person meeting the Cabinet Office Ordinance requirements holds the company's voting rights)"]
def «主要株主基準値の百分率» (w : «銀行主要株主の事実») («議決権の保有者» c : Ref «民法».«人») : Nat :=
  if «内閣府令で定める要件に該当する» w «議決権の保有者» c then 15 else 20

/-- 第九項: 「主要株主基準値」とは、総株主の議決権の百分の二十（会社の財務及び営業の方針の決定に対して
重要な影響を与えることが推測される事実が存在するものとして内閣府令で定める要件に該当する者が当該会社の
議決権の保有者である場合にあつては、百分の十五）をいう。議決権の保有者について、会社 c の値。 -/
@[provision "2/9", term "この法律において「主要株主基準値」とは、総株主の議決権の百分の二十（会社の財務及び営業の方針の決定に対して重要な影響を与えることが推測される事実が存在するものとして内閣府令で定める要件に該当する者が当該会社の議決権の保有者である場合にあつては、百分の十五）をいう" en "in this Act, \"major shareholder threshold\" means twenty percent of the voting rights of all shareholders (fifteen percent where a person meeting the Cabinet Office Ordinance requirements holds the company's voting rights)"]
def «主要株主基準値» (w : «銀行主要株主の事実») («議決権の保有者» c : Ref «民法».«人») : Rat :=
  («総株主等の議決権» w.«to人及び法人の事実» c * «主要株主基準値の百分率» w «議決権の保有者» c : Nat) / 100

/-- 第十項: 銀行の主要株主基準値以上の数の議決権の保有者（他人（仮設人を含む。）の名義を
もつて保有する者を含む。）。主要株主基準値以上であることを、百倍して自然数で比べる。 -/
@[provision "2/10", term "銀行の主要株主基準値以上の数の議決権の保有者（他人（仮設人を含む。）の名義をもつて保有する者を含む。以下同じ。）" en "holder of voting rights of a bank at or above the major shareholder threshold (including one holding in another's name, fictitious persons included)"]
def «銀行の主要株主基準値以上の数の議決権の保有者» (w : «銀行主要株主の事実»)
    («議決権の保有者» «当該銀行» : Ref «民法».«人») : Prop :=
  «銀行» w.«to銀行の事実» «当該銀行» ∧
  «保有する議決権の数» w.«to子会社の事実» «議決権の保有者» «当該銀行» * 100 ≥
    «総株主等の議決権» w.«to人及び法人の事実» «当該銀行» * «主要株主基準値の百分率» w «議決権の保有者» «当該銀行»

instance (w : «銀行主要株主の事実») (h b : Ref «民法».«人») :
    Decidable («銀行の主要株主基準値以上の数の議決権の保有者» w h b) := by
  unfold «銀行の主要株主基準値以上の数の議決権の保有者»; infer_instance

/-- 第十項: 第五十二条の九第一項の認可を受けて設立され、又は同項若しくは同条第二項ただし書の
認可を受けている（当該銀行に係るもの）。第五十二条の九は本条を参照するので入力とする。 -/
@[provision "2/10", term "第五十二条の九第一項の認可を受けて設立され、又は同項若しくは同条第二項ただし書の認可を受けている" en "was incorporated with, or has received, the authorization under Article 52-9(1) or the proviso to (2)"]
def «第五十二条の九の認可を受けている» (w : «銀行主要株主の事実») («議決権の保有者» «当該銀行» : Ref «民法».«人») :
    Prop :=
  w.«第五十二条の九第一項の認可等を受けている» «議決権の保有者» «当該銀行» = true

instance (w : «銀行主要株主の事実») (h b : Ref «民法».«人») : Decidable («第五十二条の九の認可を受けている» w h b) := by
  unfold «第五十二条の九の認可を受けている»; infer_instance

/-- 第十項: 「銀行主要株主」とは、銀行の主要株主基準値以上の数の議決権の保有者であつて、
第五十二条の九第一項の認可を受けて設立され、又は同項若しくは同条第二項ただし書の認可を受けている
ものをいう。議決権の保有者は当該銀行の銀行主要株主である。 -/
@[provision "2/10", term "この法律において「銀行主要株主」とは、銀行の主要株主基準値以上の数の議決権の保有者（他人（仮設人を含む。）の名義をもつて保有する者を含む。以下同じ。）であつて、第五十二条の九第一項の認可を受けて設立され、又は同項若しくは同条第二項ただし書の認可を受けているものをいう" en "in this Act, \"bank major shareholder\" means a holder of voting rights of a bank at or above the major shareholder threshold that was incorporated with, or has received, the authorization under Article 52-9(1) or the proviso to (2)"]
def «銀行主要株主» (w : «銀行主要株主の事実») («議決権の保有者» «当該銀行» : Ref «民法».«人») : Prop :=
  «銀行の主要株主基準値以上の数の議決権の保有者» w «議決権の保有者» «当該銀行» ∧
  «第五十二条の九の認可を受けている» w «議決権の保有者» «当該銀行»

instance (w : «銀行主要株主の事実») (h b : Ref «民法».«人») : Decidable («銀行主要株主» w h b) := by
  unfold «銀行主要株主»; infer_instance

/-! ## 第十二項・第十三項 持株会社・銀行持株会社 -/

/-- 第十二項: 会社が取得して保有する出資（株式、持分その他）の一口。 -/
@[provision "2/12", term "株式等" en "shares, etc.", entity]
structure «出資» where
  deriving Repr, DecidableEq

/-- 第十二項・第十三項の判断に必要な、保有する出資と資産に関する事実。 -/
@[provision "2", situation]
structure «持株会社の事実» extends «銀行の事実», «子会社の事実» where
  /-- 第十二項: その者が保有する株式等その他の出資（すべてを挙げる。）。 -/
  «保有する出資» : Ref «民法».«人» → List (Ref «出資»)
  /-- 出資の発行者。 -/
  «出資の発行者» : Ref «出資» → Ref «民法».«人»
  /-- 第七項: その出資が株式又は持分（株式等）であるか。 -/
  «株式等である» : Ref «出資» → Bool
  /-- 第七項: 株式か持分かの別（株式等である場合に限つて問う。）。 -/
  «株式又は持分の別» : Ref «出資» → «出資の種類»
  /-- 第十二項: 取得価額（円）。 -/
  «取得価額» : Ref «出資» → Nat
  /-- 第十二項: 最終の貸借対照表において別に付した価額（円）。別に付していなければ none。 -/
  «最終の貸借対照表において別に付した価額» : Ref «出資» → Option Nat
  /-- 第十二項: その者の総資産の額（内閣府令で定める方法による資産の合計金額、円）。 -/
  «内閣府令で定める方法による資産の合計金額» : Ref «民法».«人» → Nat
  /-- 第十二項: その者の内閣府令で定める資産の額（内閣府令で定めるところにより算出した額、円）。 -/
  «内閣府令で定める資産の額» : Ref «民法».«人» → Nat
  /-- 第十三項: その者が第五十二条の十七第一項の認可を受けて設立され、又は同項若しくは同条第三項ただし書の
  認可を受けているか。 -/
  «第五十二条の十七第一項の認可等を受けている» : Ref «民法».«人» → Bool
attribute [provision "2/12", term "株式等" en "shares, etc. held"] «銀行法».«持株会社の事実».«保有する出資»
attribute [provision "2/12", term "子会社（国内の会社に限る。）の株式等" en "issuer of the shares, etc."] «銀行法».«持株会社の事実».«出資の発行者»
attribute [provision "2/7", term "株式等" en "is shares, etc."] «銀行法».«持株会社の事実».«株式等である»
attribute [provision "2/7", term "株式又は持分" en "whether it is shares or an equity interest"] «銀行法».«持株会社の事実».«株式又は持分の別»

/-- 第七項: 「株式等」とは、株式又は持分をいう（その出資が株式等である。）。 -/
@[provision "2/7", term "この法律において「株式等」とは、株式又は持分をいう" en "in this Act, \"shares, etc.\" means shares or equity interests"]
def «株式等» (w : «持株会社の事実») (e : Ref «出資») : Prop := w.«株式等である» e = true

instance (w : «持株会社の事実») (e : Ref «出資») : Decidable («株式等» w e) := by
  unfold «株式等»; infer_instance
attribute [provision "2/12", term "取得価額" en "acquisition price"] «銀行法».«持株会社の事実».«取得価額»
attribute [provision "2/12", term "最終の貸借対照表において別に付した価額" en "value separately assigned in the latest balance sheet"] «銀行法».«持株会社の事実».«最終の貸借対照表において別に付した価額»
attribute [provision "2/12", term "内閣府令で定める方法による資産の合計金額" en "total assets by the method specified by Cabinet Office Ordinance"] «銀行法».«持株会社の事実».«内閣府令で定める方法による資産の合計金額»
attribute [provision "2/12", term "内閣府令で定める資産の額" en "amount of assets specified by Cabinet Office Ordinance"] «銀行法».«持株会社の事実».«内閣府令で定める資産の額»
attribute [provision "2/13", term "第五十二条の十七第一項の認可を受けて設立され、又は同項若しくは同条第三項ただし書の認可を受けている" en "was incorporated with, or has received, the authorization under Article 52-17(1) or the proviso to (3)"] «銀行法».«持株会社の事実».«第五十二条の十七第一項の認可等を受けている»

/-- 第十二項: 株式等の取得価額（最終の貸借対照表において別に付した価額があるときは、その価額）。 -/
@[provision "2/12", term "取得価額（最終の貸借対照表において別に付した価額があるときは、その価額）" en "acquisition price (or the value separately assigned in the latest balance sheet)"]
def «株式等の取得価額» (w : «持株会社の事実») (e : Ref «出資») : Nat :=
  (w.«最終の貸借対照表において別に付した価額» e).getD (w.«取得価額» e)

/-- 第十二項: 当該会社が保有する、子会社（国内の会社に限る。）の株式等であるか。 -/
@[provision "2/12", term "子会社（国内の会社に限る。）の株式等" en "shares, etc. of subsidiary companies (domestic companies only)"]
def «国内の子会社の株式等» (w : «持株会社の事実») («当該会社» : Ref «民法».«人») (e : Ref «出資») : Prop :=
  «株式等» w e ∧
  «国内の会社» w.«to人及び法人の事実» (w.«出資の発行者» e) ∧
  «子会社» w.«to子会社の事実» «当該会社» (w.«出資の発行者» e)

instance (w : «持株会社の事実») (p : Ref «民法».«人») (e : Ref «出資») :
    Decidable («国内の子会社の株式等» w p e) := by
  unfold «国内の子会社の株式等»; infer_instance

/-- 第十二項: 子会社（国内の会社に限る。）の株式等の取得価額の合計額。 -/
@[provision "2/12", term "子会社（国内の会社に限る。）の株式等の取得価額（最終の貸借対照表において別に付した価額があるときは、その価額）の合計額" en "total acquisition price of shares, etc. of domestic subsidiary companies"]
def «子会社の株式等の取得価額の合計額» (w : «持株会社の事実») («当該会社» : Ref «民法».«人») : Nat :=
  (((w.«保有する出資» «当該会社»).filter (fun e => decide («国内の子会社の株式等» w «当該会社» e))).map
    («株式等の取得価額» w)).sum

/-- 第十二項: 総資産の額（内閣府令で定める方法による資産の合計金額をいう。）（委任事項）。 -/
@[provision "2/12", term "総資産の額（内閣府令で定める方法による資産の合計金額をいう。）" en "total assets (total assets by the method specified by Cabinet Office Ordinance)" status "delegated"]
def «総資産の額» (w : «持株会社の事実») («当該会社» : Ref «民法».«人») : Nat :=
  w.«内閣府令で定める方法による資産の合計金額» «当該会社»

/-- 第十二項: 内閣府令で定める資産の額（内閣府令で定めるところにより算出した額をいう。）（委任事項）。 -/
@[provision "2/12", term "内閣府令で定める資産の額（内閣府令で定めるところにより算出した額をいう。）" en "amount of assets specified by Cabinet Office Ordinance (calculated as it specifies)" status "delegated"]
def «除かれる資産の額» (w : «持株会社の事実») («当該会社» : Ref «民法».«人») : Nat :=
  w.«内閣府令で定める資産の額» «当該会社»

/-- 第十二項: 「持株会社」とは、子会社（国内の会社に限る。）の株式等の取得価額の合計額の、
総資産の額から内閣府令で定める資産の額を除いた額に対する割合が百分の五十を超える会社をいう。
（除いた額が零で合計額が正のときは、割合は百分の五十を超えるものとする。） -/
@[provision "2/12", term "この法律において「持株会社」とは、子会社（国内の会社に限る。）の株式等の取得価額（最終の貸借対照表において別に付した価額があるときは、その価額）の合計額の総資産の額（内閣府令で定める方法による資産の合計金額をいう。）から内閣府令で定める資産の額（内閣府令で定めるところにより算出した額をいう。）を除いた額に対する割合が百分の五十を超える会社をいう" en "in this Act, \"holding company\" means a company whose total acquisition price of shares, etc. of domestic subsidiaries exceeds fifty percent of its total assets less the assets specified by Cabinet Office Ordinance"]
def «持株会社» (w : «持株会社の事実») («当該会社» : Ref «民法».«人») : Prop :=
  «会社» w.«to人及び法人の事実» «当該会社» ∧
  «子会社の株式等の取得価額の合計額» w «当該会社» * 100 >
    («総資産の額» w «当該会社» - «除かれる資産の額» w «当該会社») * 50

instance (w : «持株会社の事実») (p : Ref «民法».«人») : Decidable («持株会社» w p) := by
  unfold «持株会社»; infer_instance

/-- 第十三項: 第五十二条の十七第一項の認可を受けて設立され、又は同項若しくは同条第三項ただし書の
認可を受けている。第五十二条の十七は本条を参照するので入力とする。 -/
@[provision "2/13", term "第五十二条の十七第一項の認可を受けて設立され、又は同項若しくは同条第三項ただし書の認可を受けている" en "was incorporated with, or has received, the authorization under Article 52-17(1) or the proviso to (3)"]
def «第五十二条の十七の認可を受けている» (w : «持株会社の事実») («当該会社» : Ref «民法».«人») : Prop :=
  w.«第五十二条の十七第一項の認可等を受けている» «当該会社» = true

instance (w : «持株会社の事実») (p : Ref «民法».«人») : Decidable («第五十二条の十七の認可を受けている» w p) := by
  unfold «第五十二条の十七の認可を受けている»; infer_instance

/-- 第十三項: 「銀行持株会社」とは、銀行を子会社とする持株会社であつて、第五十二条の十七第一項の
認可を受けて設立され、又は同項若しくは同条第三項ただし書の認可を受けているものをいう。
（銀行を子会社とする: 当該会社の子会社の一覧に銀行がある。） -/
@[provision "2/13", term "この法律において「銀行持株会社」とは、銀行を子会社とする持株会社であつて、第五十二条の十七第一項の認可を受けて設立され、又は同項若しくは同条第三項ただし書の認可を受けているものをいう" en "in this Act, \"bank holding company\" means a holding company having a bank as its subsidiary that was incorporated with, or has received, the authorization under Article 52-17(1) or the proviso to (3)"]
def «銀行持株会社» (w : «持株会社の事実») («当該会社» : Ref «民法».«人») : Prop :=
  «持株会社» w «当該会社» ∧
  (∃ b ∈ «子会社の一覧» w.«to子会社の事実» «当該会社», «銀行» w.«to銀行の事実» b) ∧
  «第五十二条の十七の認可を受けている» w «当該会社»

instance (w : «持株会社の事実») (p : Ref «民法».«人») : Decidable («銀行持株会社» w p) := by
  unfold «銀行持株会社»; infer_instance

/-! ## 第十四項〜第十六項 銀行代理業 -/

/-- 第十四項: 銀行代理業の行為において締結の代理又は媒介を行う契約の内容。 -/
@[provision "2/16", term "同項各号に規定する契約" en "contract prescribed in the items of that paragraph"]
inductive «代理又は媒介を行う契約の内容» where
  /-- 金銭の受入れを内容とする契約。 -/
  | «金銭の受入れ»
  /-- 資金の貸付け又は手形の割引を内容とする契約。 -/
  | «資金の貸付け又は手形の割引»
  /-- 為替取引を内容とする契約。 -/
  | «為替取引»
  deriving Repr, DecidableEq
attribute [provision "2/14/1", term "預金又は定期積金等の受入れ" en "acceptance of deposits or installment savings, etc."] «銀行法».«代理又は媒介を行う契約の内容».«金銭の受入れ»
attribute [provision "2/14/2", term "資金の貸付け又は手形の割引" en "lending of funds or discounting of bills"] «銀行法».«代理又は媒介を行う契約の内容».«資金の貸付け又は手形の割引»
attribute [provision "2/14/3", term "為替取引" en "funds transfer transactions"] «銀行法».«代理又は媒介を行う契約の内容».«為替取引»

/-- 第十四項: 他の者のために営業として行う、契約の締結の代理又は媒介の一類型。 -/
@[provision "2/14", term "次に掲げる行為" en "act of agency or intermediation", entity]
structure «銀行代理行為» where
  deriving Repr, DecidableEq

/-- 第十四項〜第十六項の判断に必要な、契約の締結の代理又は媒介に関する事実。 -/
@[provision "2", situation]
structure «銀行代理業の事実» extends «銀行の事実» where
  /-- 第十四項: その者が営業として行う契約の締結の代理又は媒介（すべてを挙げる。）。 -/
  «営業として行う代理又は媒介» : Ref «民法».«人» → List (Ref «銀行代理行為»)
  /-- 第十四項: 代理又は媒介を誰のために行うか。 -/
  «代理又は媒介の本人» : Ref «銀行代理行為» → Ref «民法».«人»
  /-- 第十四項各号・第十六項: 第十四項各号に掲げる行為（同項各号に規定する契約の締結の代理又は媒介）であるか。 -/
  «第十四項各号に掲げる行為である» : Ref «銀行代理行為» → Bool
  /-- 第十四項各号: 締結の代理又は媒介を行う契約の内容（第十四項各号に掲げる行為である場合に限つて問う。）。 -/
  «契約の内容» : Ref «銀行代理行為» → «代理又は媒介を行う契約の内容»
  /-- 第十四項第一号: 金銭の受入れを内容とする契約である場合に、受け入れる金銭（その場合に限つて問う。）。 -/
  «受入れの対象となる金銭» : Ref «銀行代理行為» → Ref «受け入れる金銭»
  /-- 第十五項: その者が第五十二条の三十六第一項の内閣総理大臣の許可を受けているか。 -/
  «第五十二条の三十六第一項の許可を受けている» : Ref «民法».«人» → Bool
attribute [provision "2/14", term "銀行代理業" en "agency or intermediation conducted in the course of business"] «銀行法».«銀行代理業の事実».«営業として行う代理又は媒介»
attribute [provision "2/14", term "銀行のために" en "principal for whom the agency or intermediation is performed"] «銀行法».«銀行代理業の事実».«代理又は媒介の本人»
attribute [provision "2/16", term "第十四項各号に掲げる行為" en "is an act listed in the items of paragraph (14)"] «銀行法».«銀行代理業の事実».«第十四項各号に掲げる行為である»
attribute [provision "2/16", term "同項各号に規定する契約" en "subject matter of the contract"] «銀行法».«銀行代理業の事実».«契約の内容»
attribute [provision "2/14/1", term "預金又は定期積金等" en "money (deposits or installment savings, etc.) to be accepted under the contract"] «銀行法».«銀行代理業の事実».«受入れの対象となる金銭»
attribute [provision "2/15", term "第五十二条の三十六第一項の内閣総理大臣の許可を受け" en "has received the permission of the Prime Minister under Article 52-36(1)"] «銀行法».«銀行代理業の事実».«第五十二条の三十六第一項の許可を受けている»

/-- 第十四項第一号: 預金又は定期積金等の受入れを内容とする契約の締結の代理又は媒介。 -/
@[provision "2/14/1", term "預金又は定期積金等の受入れを内容とする契約の締結の代理又は媒介"
    en "agency or intermediation for contracts accepting deposits or installment savings, etc."]
def «預金等の受入れの代理又は媒介» (w : «銀行代理業の事実») (a : Ref «銀行代理行為») : Prop :=
  w.«第十四項各号に掲げる行為である» a = true ∧ w.«契約の内容» a = .«金銭の受入れ» ∧
  («預金» w.«to金銭の受入れの事実» (w.«受入れの対象となる金銭» a) ∨
    «定期積金等» w.«to金銭の受入れの事実» (w.«受入れの対象となる金銭» a))

instance (w : «銀行代理業の事実») (a : Ref «銀行代理行為») : Decidable («預金等の受入れの代理又は媒介» w a) := by
  unfold «預金等の受入れの代理又は媒介»; infer_instance

/-- 第十四項第二号: 資金の貸付け又は手形の割引を内容とする契約の締結の代理又は媒介。 -/
@[provision "2/14/2", term "資金の貸付け又は手形の割引を内容とする契約の締結の代理又は媒介"
    en "agency or intermediation for loan or bill discount contracts"]
def «貸付け等の代理又は媒介» (w : «銀行代理業の事実») (a : Ref «銀行代理行為») : Prop :=
  w.«第十四項各号に掲げる行為である» a = true ∧ w.«契約の内容» a = .«資金の貸付け又は手形の割引»

instance (w : «銀行代理業の事実») (a : Ref «銀行代理行為») : Decidable («貸付け等の代理又は媒介» w a) := by
  unfold «貸付け等の代理又は媒介»; infer_instance

/-- 第十四項第三号: 為替取引を内容とする契約の締結の代理又は媒介。 -/
@[provision "2/14/3", term "為替取引を内容とする契約の締結の代理又は媒介"
    en "agency or intermediation for funds transfer contracts"]
def «為替取引の代理又は媒介» (w : «銀行代理業の事実») (a : Ref «銀行代理行為») : Prop :=
  w.«第十四項各号に掲げる行為である» a = true ∧ w.«契約の内容» a = .«為替取引»

instance (w : «銀行代理業の事実») (a : Ref «銀行代理行為») : Decidable («為替取引の代理又は媒介» w a) := by
  unfold «為替取引の代理又は媒介»; infer_instance

/-- 第十四項: 銀行のために第十四項各号に掲げる行為のいずれかを行う（代理又は媒介の本人が銀行である。）。 -/
@[provision "2/14", term "銀行のために次に掲げる行為のいずれかを行う" en "conducts any of the following acts for a bank"]
def «銀行のために行う第十四項各号の行為» (w : «銀行代理業の事実») (a : Ref «銀行代理行為») : Prop :=
  «銀行» w.«to銀行の事実» (w.«代理又は媒介の本人» a) ∧
  («預金等の受入れの代理又は媒介» w a ∨ «貸付け等の代理又は媒介» w a ∨ «為替取引の代理又は媒介» w a)

instance (w : «銀行代理業の事実») (a : Ref «銀行代理行為») :
    Decidable («銀行のために行う第十四項各号の行為» w a) := by
  unfold «銀行のために行う第十四項各号の行為»; infer_instance

/-- 第十四項: 「銀行代理業」とは、銀行のために次に掲げる行為のいずれかを行う営業をいう（その者の営業が
銀行代理業である。）。 -/
@[provision "2/14", term "この法律において「銀行代理業」とは、銀行のために次に掲げる行為のいずれかを行う営業をいう" en "in this Act, \"bank agency services\" means a business conducting any of the following acts for a bank"]
def «銀行代理業» (w : «銀行代理業の事実») («営む者» : Ref «民法».«人») : Prop :=
  ∃ a ∈ w.«営業として行う代理又は媒介» «営む者», «銀行のために行う第十四項各号の行為» w a

instance (w : «銀行代理業の事実») (p : Ref «民法».«人») : Decidable («銀行代理業» w p) := by
  unfold «銀行代理業»; infer_instance

/-- 第十五項: 「銀行代理業者」とは、第五十二条の三十六第一項の内閣総理大臣の許可を受けて銀行代理業を
営む者をいう。 -/
@[provision "2/15", term "この法律において「銀行代理業者」とは、第五十二条の三十六第一項の内閣総理大臣の許可を受けて銀行代理業を営む者をいう" en "in this Act, \"bank agent\" means a person conducting bank agency services with the permission of the Prime Minister under Article 52-36(1)"]
def «銀行代理業者» (w : «銀行代理業の事実») (p : Ref «民法».«人») : Prop :=
  w.«第五十二条の三十六第一項の許可を受けている» p = true ∧ «銀行代理業» w p

instance (w : «銀行代理業の事実») (p : Ref «民法».«人») : Decidable («銀行代理業者» w p) := by
  unfold «銀行代理業者»; infer_instance

/-- 第十六項: 「所属銀行」とは、銀行代理業者が行う第十四項各号に掲げる行為により、同項各号に規定する
契約において同項各号の預金若しくは定期積金等の受入れ、資金の貸付け若しくは手形の割引又は為替取引を
行う銀行をいう。「当該銀行」は「代理業者」の所属銀行である。 -/
@[provision "2/16", term "この法律において「所属銀行」とは、銀行代理業者が行う第十四項各号に掲げる行為により、同項各号に規定する契約において同項各号の預金若しくは定期積金等の受入れ、資金の貸付け若しくは手形の割引又は為替取引を行う銀行をいう" en "in this Act, \"principal bank\" means a bank that, through the acts of a bank agent under the items of paragraph (14), accepts deposits or installment savings, etc., lends funds or discounts bills, or conducts funds transfers under the contracts prescribed there"]
def «所属銀行» (w : «銀行代理業の事実») («代理業者» «当該銀行» : Ref «民法».«人») : Prop :=
  «銀行代理業者» w «代理業者» ∧ «銀行» w.«to銀行の事実» «当該銀行» ∧
  ∃ a ∈ w.«営業として行う代理又は媒介» «代理業者»,
    w.«代理又は媒介の本人» a = «当該銀行» ∧ «銀行のために行う第十四項各号の行為» w a

instance (w : «銀行代理業の事実») (p b : Ref «民法».«人») : Decidable («所属銀行» w p b) := by
  unfold «所属銀行»; infer_instance

/-! ## 第十七項〜第二十項 電子決済等取扱業 -/

/-- 第十七項: 営業として行う、預金債権の額の増減に係る行為の一類型。 -/
@[provision "2/17", term "次に掲げる行為" en "act of electronic payment handling", entity]
structure «電子決済等取扱行為» where
  deriving Repr, DecidableEq

/-- 第十七項〜第二十項の判断に必要な、預金債権の額の増減に係る行為と登録等に関する事実。 -/
@[provision "2", situation]
structure «電子決済等取扱業の事実» extends «銀行の事実», «人及び法人の事実» where
  /-- 第十七項: その者が営業として行う預金債権の額の増減に係る行為（すべてを挙げる。）。 -/
  «営業として行う預金債権の額の増減に係る行為» : Ref «民法».«人» → List (Ref «電子決済等取扱行為»)
  /-- 第十七項第一号: その行為について委託をした者。 -/
  «委託をした者» : Ref «電子決済等取扱行為» → Ref «民法».«人»
  /-- 第十七項第一号: 委託を受けて、当該委託をした者に代わつて、その者に預金の口座を開設している預金者との
  間で、第一号イ又はロの事項を行うことについて合意をするか。 -/
  «委託者に代わつて預金者との間で合意をする» : Ref «電子決済等取扱行為» → Bool
  /-- 第十七項第一号: 当該事項を電子情報処理組織を使用する方法により行うことについての合意か。 -/
  «電子情報処理組織を使用する方法により行うことについての合意» : Ref «電子決済等取扱行為» → Bool
  /-- 第十七項第一号イ: 合意の事項に、当該口座に係る資金を移動させ、当該資金の額に相当する預金債権の額を
  減少させることを含むか。 -/
  «資金を移動させ預金債権の額を減少させることを含む» : Ref «電子決済等取扱行為» → Bool
  /-- 第十七項第一号ロ: 合意の事項に、為替取引により受け取つた資金の額に相当する預金債権の額を増加させる
  ことを含むか。 -/
  «為替取引により受け取つた資金の額に相当する預金債権の額を増加させることを含む» : Ref «電子決済等取扱行為» → Bool
  /-- 第十七項第一号: 当該合意に基づき預金債権の額を増加させ、又は減少させるか。 -/
  «合意に基づき預金債権の額を増加させ又は減少させる» : Ref «電子決済等取扱行為» → Bool
  /-- 第十七項第二号: その行う第一号の行為に関して、委託をした者のために預金の受入れを内容とする契約の締結の
  媒介を行うか。 -/
  «委託をした者のために預金の受入れを内容とする契約の締結の媒介を行う» : Ref «電子決済等取扱行為» → Bool
  /-- 第十八項: その者が第五十二条の六十の三の登録を受けているか。 -/
  «第五十二条の六十の三の登録を受けている» : Ref «民法».«人» → Bool
  /-- 第十九項: その者がこの法律に相当する外国の法令の規定により当該外国において第五十二条の六十の三の登録と
  同種類の登録（当該登録に類するその他の行政処分を含む。）を受けているか。 -/
  «外国の法令による同種類の登録を受けている» : Ref «民法».«人» → Bool
  /-- 第十九項: その者が外国の法令に準拠して電子決済等取扱業に相当する業務を営むか。 -/
  «外国の法令に準拠して電子決済等取扱業に相当する業務を営む» : Ref «民法».«人» → Bool
  /-- 第二十項: その者が第五十二条の六十の二十五の規定による認定を受けているか。 -/
  «第五十二条の六十の二十五の認定を受けている» : Ref «民法».«人» → Bool
attribute [provision "2/17", term "電子決済等取扱業" en "acts concerning deposit claims conducted in the course of business"] «銀行法».«電子決済等取扱業の事実».«営業として行う預金債権の額の増減に係る行為»
attribute [provision "2/17/1", term "銀行の委託" en "entrustment by the bank"] «銀行法».«電子決済等取扱業の事実».«委託をした者»
attribute [provision "2/17/1", term "当該銀行に代わつて当該銀行に預金の口座を開設している預金者との間で" en "with a depositor holding an account at the bank, on behalf of the bank"] «銀行法».«電子決済等取扱業の事実».«委託者に代わつて預金者との間で合意をする»
attribute [provision "2/17/1", term "電子情報処理組織を使用する方法により行うことについて合意をし" en "agrees to carry out the matters by means of an electronic data processing system"] «銀行法».«電子決済等取扱業の事実».«電子情報処理組織を使用する方法により行うことについての合意»
attribute [provision "2/17/1", term "当該合意に基づき預金契約に基づく債権（以下この号において「預金債権」という。）の額を増加させ、又は減少させる" en "on the basis of the agreement, increases or decreases the claim under the deposit contract (deposit claim)"] «銀行法».«電子決済等取扱業の事実».«合意に基づき預金債権の額を増加させ又は減少させる»
attribute [provision "2/17/2", term "その行う前号に掲げる行為に関して、同号の銀行（以下「委託銀行」という。）のために預金の受入れを内容とする契約の締結の媒介を行うこと" en "in connection with that act, intermediating the conclusion of deposit contracts for the bank of that item (entrusting bank)"] «銀行法».«電子決済等取扱業の事実».«委託をした者のために預金の受入れを内容とする契約の締結の媒介を行う»
attribute [provision "2/18", term "第五十二条の六十の三の登録を受け" en "has been registered under Article 52-60-3"] «銀行法».«電子決済等取扱業の事実».«第五十二条の六十の三の登録を受けている»
attribute [provision "2/19", term "この法律に相当する外国の法令の規定により当該外国において第五十二条の六十の三の登録と同種類の登録（当該登録に類するその他の行政処分を含む。）を受け" en "has received, under foreign laws equivalent to this Act, a registration of the same kind as that under Article 52-60-3 (including similar administrative dispositions)"] «銀行法».«電子決済等取扱業の事実».«外国の法令による同種類の登録を受けている»
attribute [provision "2/19", term "当該外国の法令に準拠してこれに相当する業務を営む" en "conducts equivalent business in compliance with the foreign laws"] «銀行法».«電子決済等取扱業の事実».«外国の法令に準拠して電子決済等取扱業に相当する業務を営む»
attribute [provision "2/20", term "第五十二条の六十の二十五の規定による認定を受けた" en "has received the certification under Article 52-60-25"] «銀行法».«電子決済等取扱業の事実».«第五十二条の六十の二十五の認定を受けている»
attribute [provision "2/17/1/1", term "当該口座に係る資金を移動させ、当該資金の額に相当する預金債権の額を減少させること" en "moving funds in the account and reducing the deposit claim by the corresponding amount"] «銀行法».«電子決済等取扱業の事実».«資金を移動させ預金債権の額を減少させることを含む»
attribute [provision "2/17/1/2", term "為替取引により受け取つた資金の額に相当する預金債権の額を増加させること" en "increasing the deposit claim by the funds received by funds transfer"] «銀行法».«電子決済等取扱業の事実».«為替取引により受け取つた資金の額に相当する預金債権の額を増加させることを含む»

/-- 第十七項第一号イ: 当該口座に係る資金を移動させ、当該資金の額に相当する預金債権の額を減少させること。 -/
@[provision "2/17/1/1", term "当該口座に係る資金を移動させ、当該資金の額に相当する預金債権の額を減少させること" en "moving funds in the account and reducing the deposit claim by the corresponding amount"]
def «イ_預金債権の額の減少» (w : «電子決済等取扱業の事実») (x : Ref «電子決済等取扱行為») : Prop :=
  w.«資金を移動させ預金債権の額を減少させることを含む» x = true

instance (w : «電子決済等取扱業の事実») (x : Ref «電子決済等取扱行為») : Decidable («イ_預金債権の額の減少» w x) := by
  unfold «イ_預金債権の額の減少»; infer_instance

/-- 第十七項第一号ロ: 為替取引により受け取つた資金の額に相当する預金債権の額を増加させること。 -/
@[provision "2/17/1/2", term "為替取引により受け取つた資金の額に相当する預金債権の額を増加させること"
    en "increasing the deposit claim by funds received by funds transfer"]
def «ロ_預金債権の額の増加» (w : «電子決済等取扱業の事実») (x : Ref «電子決済等取扱行為») : Prop :=
  w.«為替取引により受け取つた資金の額に相当する預金債権の額を増加させることを含む» x = true

instance (w : «電子決済等取扱業の事実») (x : Ref «電子決済等取扱行為») : Decidable («ロ_預金債権の額の増加» w x) := by
  unfold «ロ_預金債権の額の増加»; infer_instance

/-- 第十七項第一号: 銀行の委託を受けて、当該銀行に代わつて当該銀行に預金の口座を開設している預金者
との間でイ又はロの事項のいずれかを電子情報処理組織を使用する方法により行うことについて合意をし、
かつ、当該合意に基づき預金債権の額を増加させ、又は減少させること。 -/
@[provision "2/17/1", term "銀行の委託を受けて、当該銀行に代わつて当該銀行に預金の口座を開設している預金者との間で次に掲げる事項のいずれかを電子情報処理組織を使用する方法により行うことについて合意をし、かつ、当該合意に基づき預金契約に基づく債権（以下この号において「預金債権」という。）の額を増加させ、又は減少させること" en "entrusted by a bank, agreeing on its behalf with its depositors to carry out any of the following by electronic data processing, and increasing or decreasing deposit claims on the basis of the agreement"]
def «第十七項第一号の行為» (w : «電子決済等取扱業の事実») (x : Ref «電子決済等取扱行為») : Prop :=
  «銀行» w.«to銀行の事実» (w.«委託をした者» x) ∧
  w.«委託者に代わつて預金者との間で合意をする» x = true ∧
  w.«電子情報処理組織を使用する方法により行うことについての合意» x = true ∧
  («イ_預金債権の額の減少» w x ∨ «ロ_預金債権の額の増加» w x) ∧
  w.«合意に基づき預金債権の額を増加させ又は減少させる» x = true

instance (w : «電子決済等取扱業の事実») (x : Ref «電子決済等取扱行為») : Decidable («第十七項第一号の行為» w x) := by
  unfold «第十七項第一号の行為»; infer_instance

/-- 第十七項第二号: その行う前号に掲げる行為に関して、同号の銀行（委託銀行）のために預金の受入れを
内容とする契約の締結の媒介を行うこと。「電子決済等関連預金媒介業務」とは、この行為をいう。 -/
@[provision "2/17", term "「電子決済等関連預金媒介業務」とは、第二号に掲げる行為をいう" en "\"deposit intermediation related to electronic payment handling\" means the act listed in item (ii)"]
def «電子決済等関連預金媒介業務» (w : «電子決済等取扱業の事実») (x : Ref «電子決済等取扱行為») : Prop :=
  «第十七項第一号の行為» w x ∧ w.«委託をした者のために預金の受入れを内容とする契約の締結の媒介を行う» x = true

instance (w : «電子決済等取扱業の事実») (x : Ref «電子決済等取扱行為») :
    Decidable («電子決済等関連預金媒介業務» w x) := by
  unfold «電子決済等関連預金媒介業務»; infer_instance

/-- 第十七項第二号: 「委託銀行」とは、第一号の行為に係る委託をした銀行をいう。「当該銀行」は行為 x の委託銀行。 -/
@[provision "2/17/2", term "同号の銀行（以下「委託銀行」という" en "the bank of that item (\"entrusting bank\")"]
def «委託銀行» (w : «電子決済等取扱業の事実») (x : Ref «電子決済等取扱行為») («当該銀行» : Ref «民法».«人») : Prop :=
  «第十七項第一号の行為» w x ∧ «銀行» w.«to銀行の事実» «当該銀行» ∧ «当該銀行» = w.«委託をした者» x

instance (w : «電子決済等取扱業の事実») (x : Ref «電子決済等取扱行為») (b : Ref «民法».«人») :
    Decidable («委託銀行» w x b) := by
  unfold «委託銀行»; infer_instance

/-- 第十七項: 「電子決済等取扱業」とは、次に掲げる行為を行う営業をいう（各号の行為をいずれも行う）。 -/
@[provision "2/17", term "この法律において「電子決済等取扱業」とは、次に掲げる行為を行う営業をいい" en "in this Act, \"electronic payment handling services\" means a business conducting the following acts"]
def «電子決済等取扱業» (w : «電子決済等取扱業の事実») («営む者» : Ref «民法».«人») : Prop :=
  ∃ a ∈ w.«営業として行う預金債権の額の増減に係る行為» «営む者»,
    «第十七項第一号の行為» w a ∧ «電子決済等関連預金媒介業務» w a

instance (w : «電子決済等取扱業の事実») (p : Ref «民法».«人») : Decidable («電子決済等取扱業» w p) := by
  unfold «電子決済等取扱業»; infer_instance

/-- 第十八項: 「電子決済等取扱業者」とは、第五十二条の六十の三の登録を受けて電子決済等取扱業を営む者をいう。 -/
@[provision "2/18", term "この法律において「電子決済等取扱業者」とは、第五十二条の六十の三の登録を受けて電子決済等取扱業を営む者をいう" en "in this Act, \"electronic payment handling service provider\" means a person registered under Article 52-60-3 conducting electronic payment handling services"]
def «電子決済等取扱業者» (w : «電子決済等取扱業の事実») (p : Ref «民法».«人») : Prop :=
  w.«第五十二条の六十の三の登録を受けている» p = true ∧ «電子決済等取扱業» w p

instance (w : «電子決済等取扱業の事実») (p : Ref «民法».«人») : Decidable («電子決済等取扱業者» w p) := by
  unfold «電子決済等取扱業者»; infer_instance

/-- 第十九項: 「外国電子決済等取扱業者」とは、この法律に相当する外国の法令の規定により当該外国において
第五十二条の六十の三の登録と同種類の登録（当該登録に類するその他の行政処分を含む。）を受けて
電子決済等取扱業を営む者又は当該外国の法令に準拠してこれに相当する業務を営む者をいう。 -/
@[provision "2/19", term "この法律において「外国電子決済等取扱業者」とは、この法律に相当する外国の法令の規定により当該外国において第五十二条の六十の三の登録と同種類の登録（当該登録に類するその他の行政処分を含む。）を受けて電子決済等取扱業を営む者又は当該外国の法令に準拠してこれに相当する業務を営む者をいう" en "in this Act, \"foreign electronic payment handling service provider\" means a person conducting electronic payment handling services with a registration of the same kind under foreign laws equivalent to this Act, or conducting equivalent business in compliance with those laws"]
def «外国電子決済等取扱業者» (w : «電子決済等取扱業の事実») (p : Ref «民法».«人») : Prop :=
  (w.«外国の法令による同種類の登録を受けている» p = true ∧ «電子決済等取扱業» w p) ∨
  w.«外国の法令に準拠して電子決済等取扱業に相当する業務を営む» p = true

instance (w : «電子決済等取扱業の事実») (p : Ref «民法».«人») : Decidable («外国電子決済等取扱業者» w p) := by
  unfold «外国電子決済等取扱業者»; infer_instance

/-- 第二十項: 「認定電子決済等取扱事業者協会」とは、第五十二条の六十の二十五の規定による認定を受けた
一般社団法人をいう。 -/
@[provision "2/20", term "この法律において「認定電子決済等取扱事業者協会」とは、第五十二条の六十の二十五の規定による認定を受けた一般社団法人をいう" en "in this Act, \"certified association of electronic payment handling service providers\" means a general incorporated association certified under Article 52-60-25"]
def «認定電子決済等取扱事業者協会» (w : «電子決済等取扱業の事実») (p : Ref «民法».«人») : Prop :=
  «一般社団法人» w.«to人及び法人の事実» p ∧ w.«第五十二条の六十の二十五の認定を受けている» p = true

instance (w : «電子決済等取扱業の事実») (p : Ref «民法».«人») : Decidable («認定電子決済等取扱事業者協会» w p) := by
  unfold «認定電子決済等取扱事業者協会»; infer_instance

/-! ## 第二十一項〜第二十三項 電子決済等代行業 -/

/-- 第二条第二十一項各号: 行為を委託した者の別。第一号は預金者、第二号は預金者等
（預金者を含む。）の委託を要件とするので、一つの事実として問う。 -/
@[provision "2/21/1", term "銀行に預金の口座を開設している預金者の委託" en "person entrusting the act"]
inductive «委託者» where
  /-- 銀行に預金の口座を開設している預金者。 -/
  | «預金者»
  /-- 銀行に定期積金等の口座のみを開設している預金者等。 -/
  | «定期積金等のみの預金者等»
  deriving Repr, DecidableEq
attribute [provision "2/21/1", term "銀行に預金の口座を開設している預金者" en "depositor holding a deposit account at a bank"] «銀行法».«委託者».«預金者»
attribute [provision "2/21/2", term "定期積金等の口座を開設している預金者等" en "depositor, etc. holding an installment savings, etc. account"] «銀行法».«委託者».«定期積金等のみの預金者等»

/-- 第二条第二十一項に掲げる行為の判断に必要な、営業として行う一つの行為類型。 -/
@[provision "2/21", term "次に掲げる行為" en "act conducted in the course of business", entity]
structure «行為» where
  deriving Repr, DecidableEq

/-- 第二十一項〜第二十三項の判断に必要な、電子決済等代行業の行為と登録等に関する事実。 -/
@[provision "2", situation]
structure «電子決済等代行業の事実» extends «人及び法人の事実» where
  /-- 第二十一項: その者が営業として行う行為（すべてを挙げる。）。 -/
  «営む行為» : Ref «民法».«人» → List (Ref «行為»)
  /-- 第一号・第二号: 銀行に預金又は定期積金等の口座を開設している預金者等の委託（二以上の段階にわたる委託を
  含む。）を受けているか。 -/
  «預金者等の委託を受けた» : Ref «行為» → Bool
  /-- 第一号・第二号: 委託をした預金者等の別（委託を受けている場合に限つて問う。）。 -/
  «委託をした者の別» : Ref «行為» → «委託者»
  /-- 第一号・第二号: 電子情報処理組織を使用する方法によるか。 -/
  «電子情報処理組織を使用する» : Ref «行為» → Bool
  /-- 第一号: 口座に係る資金を移動させる為替取引を行うことの銀行に対する指図（内容のみを含む。）の伝達を受け、
  これを銀行に伝達するか。 -/
  «為替取引の指図の伝達を受け銀行に伝達する» : Ref «行為» → Bool
  /-- 第一号括弧書: 伝達するのは指図の内容のみか。 -/
  «指図の内容のみの伝達である» : Ref «行為» → Bool
  /-- 第一号括弧書: 指図の内容のみの伝達が内閣府令で定める方法によるか（内容のみの伝達である場合にだけ問う。）。 -/
  «内容のみの伝達が内閣府令で定める方法による» : Ref «行為» → Bool
  /-- 第二号: 銀行から口座に係る情報を取得し、これを預金者等に提供するか（他の者を介する提供及び加工した情報の
  提供を含む。）。 -/
  «口座情報を銀行から取得し預金者等に提供する» : Ref «行為» → Bool
  /-- 柱書括弧書: 預金者による特定の者に対する定期的な支払を目的として行う第一号の行為その他の利用者の保護に
  欠けるおそれが少ないと認められるものとして内閣府令で定める行為に該当するか。 -/
  «内閣府令で定める除外行為に該当する» : Ref «行為» → Bool
  /-- 第二十二項: その者が第五十二条の六十一の二の登録を受けているか。 -/
  «第五十二条の六十一の二の登録を受けている» : Ref «民法».«人» → Bool
  /-- 第二十三項: その者が第五十二条の六十一の十九の規定による認定を受けているか。 -/
  «第五十二条の六十一の十九の認定を受けている» : Ref «民法».«人» → Bool
attribute [provision "2/21", term "電子決済等代行業" en "acts conducted in the course of business"] «銀行法».«電子決済等代行業の事実».«営む行為»
attribute [provision "2/21/2", term "委託（二以上の段階にわたる委託を含む。）を受け" en "entrusted (including through two or more stages)"] «銀行法».«電子決済等代行業の事実».«預金者等の委託を受けた»
attribute [provision "2/21/1", term "電子情報処理組織を使用する" en "uses an electronic data processing system"] «銀行法».«電子決済等代行業の事実».«電子情報処理組織を使用する»
attribute [provision "2/21/1", term "これを当該銀行に対して伝達する" en "relays it to the bank"] «銀行法».«電子決済等代行業の事実».«為替取引の指図の伝達を受け銀行に伝達する»
attribute [provision "2/21/1", term "当該指図の内容のみの伝達" en "relay of the content of the instruction only"] «銀行法».«電子決済等代行業の事実».«指図の内容のみの伝達である»
attribute [provision "2/21/2", term "当該銀行から当該口座に係る情報を取得し、これを当該預金者等に提供する" en "obtains information on the account from the bank and provides it to the depositor"] «銀行法».«電子決済等代行業の事実».«口座情報を銀行から取得し預金者等に提供する»
attribute [provision "2/22", term "第五十二条の六十一の二の登録を受け" en "has been registered under Article 52-61-2"] «銀行法».«電子決済等代行業の事実».«第五十二条の六十一の二の登録を受けている»
attribute [provision "2/23", term "第五十二条の六十一の十九の規定による認定を受けた" en "has received the certification under Article 52-61-19"] «銀行法».«電子決済等代行業の事実».«第五十二条の六十一の十九の認定を受けている»
attribute [provision "2/21/1", term "内閣府令で定める方法による" en "is by the method specified by Cabinet Office Ordinance"] «銀行法».«電子決済等代行業の事実».«内容のみの伝達が内閣府令で定める方法による»
attribute [provision "2/21", term "利用者の保護に欠けるおそれが少ないと認められるものとして内閣府令で定める行為" en "is an act specified by Cabinet Office Ordinance as posing little risk to user protection"] «銀行法».«電子決済等代行業の事実».«内閣府令で定める除外行為に該当する»

/-- 第一号: 銀行に預金の口座を開設している預金者の委託を受けている。 -/
@[provision "2/21/1", term "銀行に預金の口座を開設している預金者の委託（二以上の段階にわたる委託を含む。）を受け" en "entrusted (including through two or more stages) by a depositor holding a deposit account at a bank"]
def «預金者の委託を受けている» (w : «電子決済等代行業の事実») (x : Ref «行為») : Prop :=
  w.«預金者等の委託を受けた» x = true ∧ w.«委託をした者の別» x = .«預金者»

instance (w : «電子決済等代行業の事実») (x : Ref «行為») : Decidable («預金者の委託を受けている» w x) := by
  unfold «預金者の委託を受けている»; infer_instance

/-- 第二号: 銀行に預金又は定期積金等の口座を開設している預金者等の委託を受けている。 -/
@[provision "2/21/2", term "銀行に預金又は定期積金等の口座を開設している預金者等の委託（二以上の段階にわたる委託を含む。）を受け" en "entrusted (including through two or more stages) by a depositor, etc. holding a deposit or installment savings, etc. account at a bank"]
def «預金者等の委託を受けている» (w : «電子決済等代行業の事実») (x : Ref «行為») : Prop :=
  w.«預金者等の委託を受けた» x = true

instance (w : «電子決済等代行業の事実») (x : Ref «行為») : Decidable («預金者等の委託を受けている» w x) := by
  unfold «預金者等の委託を受けている»; infer_instance

/-- 第一号括弧書: 指図の内容のみを伝達する場合の方法。内閣府令への委任事項であり、
入力とする。 -/
@[provision "2/21/1", term "内閣府令で定める方法" en "method specified by Cabinet Office Ordinance"
    status "delegated"]
def «内閣府令で定める方法による» (w : «電子決済等代行業の事実») (x : Ref «行為») : Prop :=
  w.«内容のみの伝達が内閣府令で定める方法による» x = true

instance (w : «電子決済等代行業の事実») (x : Ref «行為») : Decidable («内閣府令で定める方法による» w x) := by
  unfold «内閣府令で定める方法による»; infer_instance

/-- 第二条第二十一項第一号の行為（為替取引の指図の伝達）。指図の内容のみを伝達する
ものは、内閣府令で定める方法による場合に限る。 -/
@[provision "2/21/1", term "銀行に預金の口座を開設している預金者の委託（二以上の段階にわたる委託を含む。）を受けて、電子情報処理組織を使用する方法により、当該口座に係る資金を移動させる為替取引を行うことの当該銀行に対する指図（当該指図の内容のみを含む。）の伝達（当該指図の内容のみの伝達にあつては、内閣府令で定める方法によるものに限る。）を受け、これを当該銀行に対して伝達すること" en "entrusted by a depositor, receiving by electronic data processing the relay of instructions to the bank for funds transfers moving funds in the account, and relaying them to the bank"]
def «第一号行為» (w : «電子決済等代行業の事実») (x : Ref «行為») : Prop :=
  «預金者の委託を受けている» w x ∧
  w.«電子情報処理組織を使用する» x = true ∧
  w.«為替取引の指図の伝達を受け銀行に伝達する» x = true ∧
  (w.«指図の内容のみの伝達である» x = true → «内閣府令で定める方法による» w x)

instance (w : «電子決済等代行業の事実») (x : Ref «行為») : Decidable («第一号行為» w x) := by
  unfold «第一号行為»; infer_instance

/-- 第二条第二十一項第二号の行為（口座情報の取得及び提供）。 -/
@[provision "2/21/2", term "銀行に預金又は定期積金等の口座を開設している預金者等の委託（二以上の段階にわたる委託を含む。）を受けて、電子情報処理組織を使用する方法により、当該銀行から当該口座に係る情報を取得し、これを当該預金者等に提供すること（他の者を介する方法により提供すること及び当該情報を加工した情報を提供することを含む。）" en "entrusted by a depositor, etc., obtaining account information from the bank by electronic data processing and providing it to the depositor, etc. (including through others and processed information)"]
def «第二号行為» (w : «電子決済等代行業の事実») (x : Ref «行為») : Prop :=
  «預金者等の委託を受けている» w x ∧
  w.«電子情報処理組織を使用する» x = true ∧
  w.«口座情報を銀行から取得し預金者等に提供する» x = true

instance (w : «電子決済等代行業の事実») (x : Ref «行為») : Decidable («第二号行為» w x) := by
  unfold «第二号行為»; infer_instance

/-- 柱書括弧書の除外行為。内閣府令への委任事項であり入力とする。 -/
@[provision "2/21", term "第一号に規定する預金者による特定の者に対する定期的な支払を目的として行う同号に掲げる行為その他の利用者の保護に欠けるおそれが少ないと認められるものとして内閣府令で定める行為" en "acts under item (i) for periodic payments by a depositor to a specific person and other acts specified by Cabinet Office Ordinance as posing little risk to user protection" status "delegated"]
def «除外行為» (w : «電子決済等代行業の事実») (x : Ref «行為») : Prop :=
  w.«内閣府令で定める除外行為に該当する» x = true

instance (w : «電子決済等代行業の事実») (x : Ref «行為») : Decidable («除外行為» w x) := by
  unfold «除外行為»; infer_instance

/-- 第二条第二十一項: 電子決済等代行業とは、第一号又は第二号の行為（除外行為を除く。）のいずれかを行う営業を
いう（その者の営業が電子決済等代行業である。）。 -/
@[provision "2/21", term "この法律において「電子決済等代行業」とは、次に掲げる行為（第一号に規定する預金者による特定の者に対する定期的な支払を目的として行う同号に掲げる行為その他の利用者の保護に欠けるおそれが少ないと認められるものとして内閣府令で定める行為を除く。）のいずれかを行う営業をいう" en "in this Act, \"electronic payment intermediary services\" means a business conducting any of the following acts (excluding acts specified by Cabinet Office Ordinance as posing little risk to user protection)"]
def «電子決済等代行業» (w : «電子決済等代行業の事実») («営む者» : Ref «民法».«人») : Prop :=
  ∃ x ∈ w.«営む行為» «営む者», unless' («第一号行為» w x ∨ «第二号行為» w x) («除外行為» w x)

instance (w : «電子決済等代行業の事実») (p : Ref «民法».«人») : Decidable («電子決済等代行業» w p) := by
  unfold «電子決済等代行業»; infer_instance

/-- 第二条第二十二項: 電子決済等代行業者とは、第五十二条の六十一の二の登録を受けて電子決済等代行業を営む者をいう。 -/
@[provision "2/22", term "この法律において「電子決済等代行業者」とは、第五十二条の六十一の二の登録を受けて電子決済等代行業を営む者をいう" en "in this Act, \"electronic payment intermediary service provider\" means a person registered under Article 52-61-2 conducting electronic payment intermediary services"]
def «電子決済等代行業者» (w : «電子決済等代行業の事実») (p : Ref «民法».«人») : Prop :=
  w.«第五十二条の六十一の二の登録を受けている» p = true ∧ «電子決済等代行業» w p

instance (w : «電子決済等代行業の事実») (p : Ref «民法».«人») : Decidable («電子決済等代行業者» w p) := by
  unfold «電子決済等代行業者»; infer_instance

/-- 第二十三項: 「認定電子決済等代行事業者協会」とは、第五十二条の六十一の十九の規定による認定を受けた
一般社団法人をいう。 -/
@[provision "2/23", term "この法律において「認定電子決済等代行事業者協会」とは、第五十二条の六十一の十九の規定による認定を受けた一般社団法人をいう" en "in this Act, \"certified association of electronic payment intermediary service providers\" means a general incorporated association certified under Article 52-61-19"]
def «認定電子決済等代行事業者協会» (w : «電子決済等代行業の事実») (p : Ref «民法».«人») : Prop :=
  «一般社団法人» w.«to人及び法人の事実» p ∧ w.«第五十二条の六十一の十九の認定を受けている» p = true

instance (w : «電子決済等代行業の事実») (p : Ref «民法».«人») : Decidable («認定電子決済等代行事業者協会» w p) := by
  unfold «認定電子決済等代行事業者協会»; infer_instance

/-! ## 第二十五項〜第二十七項 銀行業務・電子決済等取扱業務・銀行業務等 -/

/-- 第二十五項〜第二十七項: ある者が営む一の業務。 -/
@[provision "2/25", term "業務" en "business", entity]
structure «業務» where
  deriving Repr, DecidableEq

/-- 第二十五項〜第二十七項の判断に必要な、業務に関する事実。 -/
@[provision "2", situation]
structure «銀行業務等の事実» extends «銀行代理業の事実», «電子決済等取扱業の事実» where
  /-- その業務を営む者。 -/
  «業務を営む者» : Ref «業務» → Ref «民法».«人»
  /-- 第二十五項: 第十条及び第十一条の規定により営む業務であるか。 -/
  «第十条及び第十一条の規定により営む業務である» : Ref «業務» → Bool
  /-- 第二十五項: 担保付社債信託法その他の法律により営む業務であるか。 -/
  «担保付社債信託法その他の法律により営む業務である» : Ref «業務» → Bool
  /-- 第二十五項: 銀行代理業を営む者が営む銀行代理業（銀行代理業として行う行為に係る業務）であるか。 -/
  «銀行代理業の業務である» : Ref «業務» → Bool
  /-- 第二十六項: 第十七項各号に掲げる行為に係る業務であるか。 -/
  «第十七項各号に掲げる行為に係る業務である» : Ref «業務» → Bool
  /-- 銀行代理業の業務である場合に、その業務に係る代理又は媒介の行為（その場合に限つて問う。）。 -/
  «業務に係る銀行代理行為» : Ref «業務» → Ref «銀行代理行為»
  /-- 第十七項各号に掲げる行為に係る業務である場合に、その業務に係る行為（その場合に限つて問う。）。 -/
  «業務に係る電子決済等取扱行為» : Ref «業務» → Ref «電子決済等取扱行為»
attribute [provision "2/25", term "営む業務" en "person conducting the business"] «銀行法».«銀行業務等の事実».«業務を営む者»
attribute [provision "2/25", term "第十条及び第十一条の規定により営む業務" en "is business conducted under Articles 10 and 11"] «銀行法».«銀行業務等の事実».«第十条及び第十一条の規定により営む業務である»
attribute [provision "2/25", term "担保付社債信託法（明治三十八年法律第五十二号）その他の法律により営む業務" en "is business conducted under the Secured Bonds Trust Act and other laws"] «銀行法».«銀行業務等の事実».«担保付社債信託法その他の法律により営む業務である»
attribute [provision "2/25", term "銀行代理業を営む者が営む銀行代理業" en "is bank agency services conducted by a bank agent"] «銀行法».«銀行業務等の事実».«銀行代理業の業務である»
attribute [provision "2/26", term "第十七項各号に掲げる行為に係る業務" en "is business relating to the acts listed in the items of paragraph (17)"] «銀行法».«銀行業務等の事実».«第十七項各号に掲げる行為に係る業務である»
attribute [provision "2/25", term "銀行代理業" en "act of bank agency to which the business relates"] «銀行法».«銀行業務等の事実».«業務に係る銀行代理行為»
attribute [provision "2/26", term "第十七項各号に掲げる行為" en "act under paragraph (17) to which the business relates"] «銀行法».«銀行業務等の事実».«業務に係る電子決済等取扱行為»

/-- 第二十五項: 「銀行業務」とは、銀行が第十条及び第十一条の規定により営む業務並びに担保付社債信託法
その他の法律により営む業務並びに当該銀行のために銀行代理業を営む者が営む銀行代理業をいう。
業務 u は「当該銀行」の銀行業務である。 -/
@[provision "2/25", term "この法律において「銀行業務」とは、銀行が第十条及び第十一条の規定により営む業務並びに担保付社債信託法（明治三十八年法律第五十二号）その他の法律により営む業務並びに当該銀行のために銀行代理業を営む者が営む銀行代理業をいう" en "in this Act, \"banking services\" means the business a bank conducts under Articles 10 and 11 and under the Secured Bonds Trust Act and other laws, and the bank agency services conducted by bank agents for the bank"]
def «銀行業務» (w : «銀行業務等の事実») («当該銀行» : Ref «民法».«人») (u : Ref «業務») : Prop :=
  «銀行» w.«to銀行の事実» «当該銀行» ∧
  (((w.«第十条及び第十一条の規定により営む業務である» u = true ∨
      w.«担保付社債信託法その他の法律により営む業務である» u = true) ∧ w.«業務を営む者» u = «当該銀行») ∨
    (w.«銀行代理業の業務である» u = true ∧
      w.«代理又は媒介の本人» (w.«業務に係る銀行代理行為» u) = «当該銀行» ∧
      «銀行代理業» w.«to銀行代理業の事実» (w.«業務を営む者» u) ∧
      w.«業務に係る銀行代理行為» u ∈ w.«営業として行う代理又は媒介» (w.«業務を営む者» u) ∧
      «銀行のために行う第十四項各号の行為» w.«to銀行代理業の事実» (w.«業務に係る銀行代理行為» u)))

instance (w : «銀行業務等の事実») (b : Ref «民法».«人») (u : Ref «業務») : Decidable («銀行業務» w b u) := by
  unfold «銀行業務»; infer_instance

/-- 第二十六項: 「電子決済等取扱業務」とは、電子決済等取扱業者が営む第十七項各号に掲げる行為に係る
業務をいう。 -/
@[provision "2/26", term "この法律において「電子決済等取扱業務」とは、電子決済等取扱業者が営む第十七項各号に掲げる行為に係る業務をいう" en "in this Act, \"electronic payment handling operations\" means business relating to the acts listed in the items of paragraph (17) conducted by electronic payment handling service providers"]
def «電子決済等取扱業務» (w : «銀行業務等の事実») (u : Ref «業務») : Prop :=
  w.«第十七項各号に掲げる行為に係る業務である» u = true ∧
  «電子決済等取扱業者» w.«to電子決済等取扱業の事実» (w.«業務を営む者» u) ∧
  w.«業務に係る電子決済等取扱行為» u ∈
    w.«営業として行う預金債権の額の増減に係る行為» (w.«業務を営む者» u) ∧
  («第十七項第一号の行為» w.«to電子決済等取扱業の事実» (w.«業務に係る電子決済等取扱行為» u) ∨
    «電子決済等関連預金媒介業務» w.«to電子決済等取扱業の事実» (w.«業務に係る電子決済等取扱行為» u))

instance (w : «銀行業務等の事実») (u : Ref «業務») : Decidable («電子決済等取扱業務» w u) := by
  unfold «電子決済等取扱業務»; infer_instance

/-- 第二十七項: 「銀行業務等」とは、銀行業務又は電子決済等取扱業務をいう。銀行業務であるのは、業務を営む
銀行の業務か、銀行代理業にあつてはその本人である銀行の業務である。 -/
@[provision "2/27", term "この法律において「銀行業務等」とは、銀行業務又は電子決済等取扱業務をいう" en "in this Act, \"banking services, etc.\" means banking services or electronic payment handling operations"]
def «銀行業務等» (w : «銀行業務等の事実») (u : Ref «業務») : Prop :=
  «銀行業務» w (w.«業務を営む者» u) u ∨
  (w.«銀行代理業の業務である» u = true ∧
    «銀行業務» w (w.«代理又は媒介の本人» (w.«業務に係る銀行代理行為» u)) u) ∨
  «電子決済等取扱業務» w u

instance (w : «銀行業務等の事実») (u : Ref «業務») : Decidable («銀行業務等» w u) := by
  unfold «銀行業務等»; infer_instance

/-! ## 第二十四項、第二十八項〜第三十二項 指定紛争解決機関・苦情処理手続・紛争解決手続・手続実施基本契約 -/

/-- 第二十八項・第二十九項: 一の苦情又は紛争。 -/
@[provision "2/28", term "銀行業務等に関する苦情" en "complaint or dispute", entity]
structure «苦情又は紛争» where
  deriving Repr, DecidableEq

/-- 第二十八項〜第三十一項: 一の手続。 -/
@[provision "2/28", term "手続" en "procedure", entity]
structure «苦情処理等の手続» where
  deriving Repr, DecidableEq

/-- 第三十二項: 締結される一の契約。 -/
@[provision "2/32", term "締結される契約" en "contract concluded", entity]
structure «締結される契約» where
  deriving Repr, DecidableEq

/-- 第二十四項・第二十八項〜第三十二項の判断に必要な、指定、苦情又は紛争、手続及び契約に関する事実。 -/
@[provision "2", situation]
structure «紛争解決等業務の事実» extends «銀行業務等の事実» where
  /-- 第二十四項: その者が第五十二条の六十二第一項の規定による指定を受けているか。 -/
  «第五十二条の六十二第一項の指定を受けている» : Ref «民法».«人» → Bool
  /-- 第二十八項: 苦情であるか。 -/
  «苦情である» : Ref «苦情又は紛争» → Bool
  /-- 第二十九項: 紛争であるか。 -/
  «紛争である» : Ref «苦情又は紛争» → Bool
  /-- 苦情又は紛争が関する業務。 -/
  «苦情又は紛争に係る業務» : Ref «苦情又は紛争» → Ref «業務»
  /-- 第二十九項: 当事者が和解をすることができるものか（紛争である場合に限つて問う。）。 -/
  «当事者が和解をすることができる» : Ref «苦情又は紛争» → Bool
  /-- 手続の対象である苦情又は紛争。 -/
  «手続の対象» : Ref «苦情処理等の手続» → Ref «苦情又は紛争»
  /-- 第二十八項: 苦情を処理する手続であるか。 -/
  «処理する手続である» : Ref «苦情処理等の手続» → Bool
  /-- 第二十九項: 紛争について訴訟手続によらずに解決を図る手続であるか。 -/
  «訴訟手続によらずに解決を図る手続である» : Ref «苦情処理等の手続» → Bool
  /-- 第三十二項: 契約の一方の当事者。 -/
  «契約の一方の当事者» : Ref «締結される契約» → Ref «民法».«人»
  /-- 第三十二項: 契約の他方の当事者。 -/
  «契約の他方の当事者» : Ref «締結される契約» → Ref «民法».«人»
  /-- 第三十二項: 紛争解決等業務の実施に関する契約であるか。 -/
  «紛争解決等業務の実施に関する» : Ref «締結される契約» → Bool
attribute [provision "2/24", term "第五十二条の六十二第一項の規定による指定を受けた" en "has received the designation under Article 52-62(1)"] «銀行法».«紛争解決等業務の事実».«第五十二条の六十二第一項の指定を受けている»
attribute [provision "2/28", term "苦情" context "銀行業務等に関する苦情" en "is a complaint"] «銀行法».«紛争解決等業務の事実».«苦情である»
attribute [provision "2/29", term "紛争" context "銀行業務等に関する紛争" en "is a dispute"] «銀行法».«紛争解決等業務の事実».«紛争である»
attribute [provision "2/28", term "銀行業務等に関する苦情" en "business to which the complaint or dispute relates"] «銀行法».«紛争解決等業務の事実».«苦情又は紛争に係る業務»
attribute [provision "2/29", term "当事者が和解をすることができる" en "is one that the parties can settle"] «銀行法».«紛争解決等業務の事実».«当事者が和解をすることができる»
attribute [provision "2/28", term "処理する手続" en "complaint or dispute that the procedure deals with"] «銀行法».«紛争解決等業務の事実».«手続の対象»
attribute [provision "2/28", term "処理する" en "handles the complaint"] «銀行法».«紛争解決等業務の事実».«処理する手続である»
attribute [provision "2/29", term "訴訟手続によらずに解決を図る" en "seeks resolution without court proceedings"] «銀行法».«紛争解決等業務の事実».«訴訟手続によらずに解決を図る手続である»
attribute [provision "2/32", term "指定紛争解決機関" en "designated dispute resolution organization"] «銀行法».«紛争解決等業務の事実».«契約の一方の当事者»
attribute [provision "2/32", term "銀行業関係業者" en "bank-related business operator"] «銀行法».«紛争解決等業務の事実».«契約の他方の当事者»
attribute [provision "2/32", term "紛争解決等業務の実施に関し" en "concerning the performance of dispute resolution services"] «銀行法».«紛争解決等業務の事実».«紛争解決等業務の実施に関する»

/-- 第二十四項: 「指定紛争解決機関」とは、第五十二条の六十二第一項の規定による指定を受けた者をいう。 -/
@[provision "2/24", term "この法律において「指定紛争解決機関」とは、第五十二条の六十二第一項の規定による指定を受けた者をいう" en "in this Act, \"designated dispute resolution organization\" means a person designated under Article 52-62(1)"]
def «指定紛争解決機関» (w : «紛争解決等業務の事実») (p : Ref «民法».«人») : Prop :=
  w.«第五十二条の六十二第一項の指定を受けている» p = true

instance (w : «紛争解決等業務の事実») (p : Ref «民法».«人») : Decidable («指定紛争解決機関» w p) := by
  unfold «指定紛争解決機関»; infer_instance

/-- 第二十八項: 銀行業務等関連苦情（銀行業務等に関する苦情をいう。）。 -/
@[provision "2/28", term "銀行業務等関連苦情（銀行業務等に関する苦情をいう。第五十二条の六十七、第五十二条の六十八及び第五十二条の七十二において同じ。）" en "complaint related to banking services, etc. (a complaint concerning banking services, etc.)"]
def «銀行業務等関連苦情» (w : «紛争解決等業務の事実») (x : Ref «苦情又は紛争») : Prop :=
  w.«苦情である» x = true ∧ «銀行業務等» w.«to銀行業務等の事実» (w.«苦情又は紛争に係る業務» x)

instance (w : «紛争解決等業務の事実») (x : Ref «苦情又は紛争») : Decidable («銀行業務等関連苦情» w x) := by
  unfold «銀行業務等関連苦情»; infer_instance

/-- 第二十九項: 銀行業務等関連紛争（銀行業務等に関する紛争で当事者が和解をすることができるものをいう。）。 -/
@[provision "2/29", term "銀行業務等関連紛争（銀行業務等に関する紛争で当事者が和解をすることができるものをいう。第五十二条の六十七、第五十二条の六十八及び第五十二条の七十三から第五十二条の七十五までにおいて同じ。）" en "dispute related to banking services, etc. (a dispute concerning banking services, etc. that the parties can settle)"]
def «銀行業務等関連紛争» (w : «紛争解決等業務の事実») (x : Ref «苦情又は紛争») : Prop :=
  w.«紛争である» x = true ∧ «銀行業務等» w.«to銀行業務等の事実» (w.«苦情又は紛争に係る業務» x) ∧
  w.«当事者が和解をすることができる» x = true

instance (w : «紛争解決等業務の事実») (x : Ref «苦情又は紛争») : Decidable («銀行業務等関連紛争» w x) := by
  unfold «銀行業務等関連紛争»; infer_instance

/-- 第二十八項: 「苦情処理手続」とは、銀行業務等関連苦情を処理する手続をいう。 -/
@[provision "2/28", term "この法律において「苦情処理手続」とは、銀行業務等関連苦情（銀行業務等に関する苦情をいう。第五十二条の六十七、第五十二条の六十八及び第五十二条の七十二において同じ。）を処理する手続をいう" en "in this Act, \"complaint handling procedure\" means a procedure handling complaints related to banking services, etc."]
def «苦情処理手続» (w : «紛争解決等業務の事実») (t : Ref «苦情処理等の手続») : Prop :=
  w.«処理する手続である» t = true ∧ «銀行業務等関連苦情» w (w.«手続の対象» t)

instance (w : «紛争解決等業務の事実») (t : Ref «苦情処理等の手続») : Decidable («苦情処理手続» w t) := by
  unfold «苦情処理手続»; infer_instance

/-- 第二十九項: 「紛争解決手続」とは、銀行業務等関連紛争について訴訟手続によらずに解決を図る手続をいう。 -/
@[provision "2/29", term "この法律において「紛争解決手続」とは、銀行業務等関連紛争（銀行業務等に関する紛争で当事者が和解をすることができるものをいう。第五十二条の六十七、第五十二条の六十八及び第五十二条の七十三から第五十二条の七十五までにおいて同じ。）について訴訟手続によらずに解決を図る手続をいう" en "in this Act, \"dispute resolution procedure\" means a procedure seeking resolution of disputes related to banking services, etc. without court proceedings"]
def «紛争解決手続» (w : «紛争解決等業務の事実») (t : Ref «苦情処理等の手続») : Prop :=
  w.«訴訟手続によらずに解決を図る手続である» t = true ∧ «銀行業務等関連紛争» w (w.«手続の対象» t)

instance (w : «紛争解決等業務の事実») (t : Ref «苦情処理等の手続») : Decidable («紛争解決手続» w t) := by
  unfold «紛争解決手続»; infer_instance

/-- 第三十項: 「紛争解決等業務」とは、苦情処理手続及び紛争解決手続に係る業務並びにこれに付随する
業務をいう。手続 t に係る業務（これに付随する業務を含む。）が紛争解決等業務である。 -/
@[provision "2/30", term "この法律において「紛争解決等業務」とは、苦情処理手続及び紛争解決手続に係る業務並びにこれに付随する業務をいう" en "in this Act, \"dispute resolution services\" means business relating to complaint handling and dispute resolution procedures and business incidental to it"]
def «紛争解決等業務» (w : «紛争解決等業務の事実») (t : Ref «苦情処理等の手続») : Prop :=
  «苦情処理手続» w t ∨ «紛争解決手続» w t

instance (w : «紛争解決等業務の事実») (t : Ref «苦情処理等の手続») : Decidable («紛争解決等業務» w t) := by
  unfold «紛争解決等業務»; infer_instance

/-- 第三十一項: 紛争解決等業務の種別。 -/
@[provision "2/31", term "この法律において「紛争解決等業務の種別」とは、紛争解決等業務に係る銀行業務及び電子決済等取扱業務の種別をいう" en "in this Act, \"type of dispute resolution services\" means the type, banking services or electronic payment handling operations, to which dispute resolution services relate"]
inductive «紛争解決等業務の種別» where
  /-- 銀行業務に係る紛争解決等業務。 -/
  | «銀行業務»
  /-- 電子決済等取扱業務に係る紛争解決等業務。 -/
  | «電子決済等取扱業務»
  deriving Repr, DecidableEq
attribute [provision "2/31", term "銀行業務" en "banking services"] «銀行法».«紛争解決等業務の種別».«銀行業務»
attribute [provision "2/31", term "電子決済等取扱業務" en "electronic payment handling operations"] «銀行法».«紛争解決等業務の種別».«電子決済等取扱業務»

/-- 第三十一項: 「紛争解決等業務の種別」とは、紛争解決等業務に係る銀行業務及び電子決済等取扱業務の
種別をいう。手続 t に係る紛争解決等業務が種別 k に属する。 -/
@[provision "2/31", term "紛争解決等業務に係る銀行業務及び電子決済等取扱業務の種別" en "type of banking services and electronic payment handling operations to which dispute resolution services relate"]
def «紛争解決等業務の種別に属する» (w : «紛争解決等業務の事実») (t : Ref «苦情処理等の手続»)
    (k : «紛争解決等業務の種別») : Prop :=
  «紛争解決等業務» w t ∧
  (k = .«銀行業務» ∧
      («銀行業務» w.«to銀行業務等の事実»
          (w.«業務を営む者» (w.«苦情又は紛争に係る業務» (w.«手続の対象» t)))
          (w.«苦情又は紛争に係る業務» (w.«手続の対象» t)) ∨
        (w.«銀行代理業の業務である» (w.«苦情又は紛争に係る業務» (w.«手続の対象» t)) = true ∧
          «銀行業務» w.«to銀行業務等の事実»
            (w.«代理又は媒介の本人» (w.«業務に係る銀行代理行為» (w.«苦情又は紛争に係る業務» (w.«手続の対象» t))))
            (w.«苦情又は紛争に係る業務» (w.«手続の対象» t)))) ∨
    k = .«電子決済等取扱業務» ∧
      «電子決済等取扱業務» w.«to銀行業務等の事実» (w.«苦情又は紛争に係る業務» (w.«手続の対象» t)))

instance (w : «紛争解決等業務の事実») (t : Ref «苦情処理等の手続») (k : «紛争解決等業務の種別») :
    Decidable («紛争解決等業務の種別に属する» w t k) := by
  unfold «紛争解決等業務の種別に属する»; infer_instance

/-- 第三十二項: 「銀行業関係業者」とは、銀行又は電子決済等取扱業者をいう。 -/
@[provision "2/32", term "銀行業関係業者（銀行又は電子決済等取扱業者をいう。以下同じ。）" en "bank-related business operator (a bank or electronic payment handling service provider)"]
def «銀行業関係業者» (w : «電子決済等取扱業の事実») (p : Ref «民法».«人») : Prop :=
  «銀行» w.«to銀行の事実» p ∨ «電子決済等取扱業者» w p

instance (w : «電子決済等取扱業の事実») (p : Ref «民法».«人») : Decidable («銀行業関係業者» w p) := by
  unfold «銀行業関係業者»; infer_instance

/-- 第三十二項: 「手続実施基本契約」とは、紛争解決等業務の実施に関し指定紛争解決機関と銀行業関係業者
との間で締結される契約をいう。 -/
@[provision "2/32", term "この法律において「手続実施基本契約」とは、紛争解決等業務の実施に関し指定紛争解決機関と銀行業関係業者（銀行又は電子決済等取扱業者をいう。以下同じ。）との間で締結される契約をいう" en "in this Act, \"basic contract for implementation of procedures\" means a contract concluded between a designated dispute resolution organization and a bank-related business operator concerning the performance of dispute resolution services"]
def «手続実施基本契約» (w : «紛争解決等業務の事実») (c : Ref «締結される契約») : Prop :=
  w.«紛争解決等業務の実施に関する» c = true ∧
  «指定紛争解決機関» w (w.«契約の一方の当事者» c) ∧
  «銀行業関係業者» w.«to電子決済等取扱業の事実» (w.«契約の他方の当事者» c)

instance (w : «紛争解決等業務の事実») (c : Ref «締結される契約») : Decidable («手続実施基本契約» w c) := by
  unfold «手続実施基本契約»; infer_instance

/-! ## 第二条の事実 -/

/-- 第二条のすべての定義が読む事実（後続の条は、必要な部分の状況又はこれを拡張する。）。 -/
@[provision "2", situation]
structure «第二条の事実» extends «銀行主要株主の事実», «持株会社の事実», «電子決済等代行業の事実»,
    «紛争解決等業務の事実» where

end «銀行法»
