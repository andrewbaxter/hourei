import Horei
import Law.L129AC0000000089.Persons

/-!
# 銀行法 第二条（定義等） — この法律の基本的な定義

第二条第一項から第三十二項までの全定義を符号化する。後続の条文が引数として
受け取る再利用可能な構造は次のとおり。

* `«主体»` — 権利義務の主体一人（個人又は法人、`«民法».«人»` を持つ。）。銀行、議決権の
  保有者、会社、銀行代理業者、電子決済等取扱業者、協会、指定紛争解決機関は
  いずれもこの構造で表し、`«銀行»`・`«会社»` などの定義で判定する。
  主体は `«番号»` で互いを参照する。
* `«関係者»` — 判断に関係する主体の一覧と、議決権の保有の一覧。子会社・持株会社・
  銀行主要株主・銀行代理業・電子決済等取扱業のように他の主体との関係で決まる定義は、
  これを第一引数に取る。
* `«受け入れる金銭»`（第三項・第四項）、`«営業»`（第二項・第十四項・第十七項）、
  `«議決権の保有»`（第六項・第十一項）、`«業務»`（第二十五項〜第二十七項）、
  `«苦情処理等の手続»`（第二十八項〜第三十一項）。

第二十一項・第二十二項（電子決済等代行業）は先に符号化された `«行為»`・`«者»` を
そのまま用いる（他の条文がこれらの名前を使うため）。

この法律で定義されない借用概念（会社、株式会社、一般社団法人、預金、為替取引）は、
その法令が符号化されるまで、一つの入力を読む `status "external"` の定義として置く
（会社法第二条第一号・第二号、一般社団法人及び一般財団法人に関する法律）。
後続の条文（第四条第一項の免許、第十条・第十一条、第五十二条の九、第五十二条の十七、
第五十二条の三十六、第五十二条の六十の三、第五十二条の六十の二十五、第五十二条の六十一の十九、
第五十二条の六十二の各処分）への参照は、それらの条文が本条を参照するので、その処分を受けて
いるかを問う一つの入力として置く。

Source: e-Gov law 356AC0000000059, revision 356AC0000000059_20260812_508AC0000000064.
-/

-- lint: allow reference 2/25 「第十条及び第十一条の規定により営む業務」は業務の区分（«業務の区分»）として問う。第十条・第十一条のモジュールは本条（主体・関係者の共通モデル）をimportするので、本条からその定義を呼べない（循環）。
-- lint: allow duplicate-field 2/1 «主体».«番号» は関係者の中で主体を識別する番号（共通モデル）であり、重複は第十六条の二の «会社の事実».«番号»（同じ主体を指すための番号）の側にある。«会社の事実» は法・施行令・施行規則の三十余りのモジュールが用いており、本条の変更では解消できない。
-- lint: allow unnamed-question 2/1 «番号» は同じ種類の記録を互いに区別するための番号であり、本文に対応する文言がない。


open Horei

namespace «銀行法»

instrument "356AC0000000059" "356AC0000000059_20260812_508AC0000000064" "法律" "銀行法"

/-! ## 第三項〜第五項 定期積金・定期積金等・預金者等 -/

/-- 営業として受け入れる金銭の一つの類型に関する事実（第二項第一号、第三項、第四項）。 -/
@[provision "2/3"]
structure «受け入れる金銭» where
  /-- 第二項第一号: 預金として受け入れる金銭であるか（「預金」はこの法律で定義されない。）。 -/
  «預金として受け入れる» : Bool
  /-- 第三項: 期限を定めて一定金額の給付を行うことを約して受け入れるか。 -/
  «期限を定めて一定金額の給付を行うことを約する» : Bool
  /-- 第三項: 定期に又は一定の期間内において数回にわたり受け入れるか。 -/
  «定期に又は一定の期間内において数回にわたり受け入れる» : Bool
  /-- 第四項: 一定の期間を定め、その中途又は満了の時において一定の金額の給付を行うことを
  約して、当該期間内において受け入れる掛金であるか。 -/
  «一定の期間内に受け入れその中途又は満了の時に一定の金額を給付する掛金» : Bool
  deriving Repr, DecidableEq
attribute [provision "2/3", term "期限を定めて一定金額の給付を行うことを約する" paraphrase "期限を定めて一定金額の給付を行うことを約して" en "is received under a promise to pay a fixed amount at a fixed time"] «銀行法».«受け入れる金銭».«期限を定めて一定金額の給付を行うことを約する»
attribute [provision "2/3", term "定期に又は一定の期間内において数回にわたり受け入れる" en "is received periodically or several times within a fixed period"] «銀行法».«受け入れる金銭».«定期に又は一定の期間内において数回にわたり受け入れる»
attribute [provision "2/4", term "一定の期間を定め、その中途又は満了の時において一定の金額の給付を行うことを約して当該期間内において受け入れる掛金である" paraphrase "一定の期間を定め、その中途又は満了の時において一定の金額の給付を行うことを約して、当該期間内において受け入れる掛金" en "is an installment received within a fixed period under a promise to pay a fixed amount during or at the end of the period"] «銀行法».«受け入れる金銭».«一定の期間内に受け入れその中途又は満了の時に一定の金額を給付する掛金»

/-- 預金。この法律は預金を定義しない（借用概念）。定義する法令が符号化されるまでは入力とする。 -/
@[provision "2/2/1", term "預金" en "deposit" status "external"]
def «預金» (r : «受け入れる金銭») : Prop := r.«預金として受け入れる»

instance (r : «受け入れる金銭») : Decidable («預金» r) := by
  unfold «預金»; infer_instance

/-- 第三項: 「定期積金」とは、期限を定めて一定金額の給付を行うことを約して、定期に又は
一定の期間内において数回にわたり受け入れる金銭をいう。 -/
@[provision "2/3", term "定期積金" en "installment savings"]
def «定期積金» (r : «受け入れる金銭») : Prop :=
  r.«期限を定めて一定金額の給付を行うことを約する» ∧
  r.«定期に又は一定の期間内において数回にわたり受け入れる»

instance (r : «受け入れる金銭») : Decidable («定期積金» r) := by
  unfold «定期積金»; infer_instance

/-- 第四項: 「定期積金等」とは、定期積金のほか、一定の期間を定め、その中途又は満了の時に
おいて一定の金額の給付を行うことを約して、当該期間内において受け入れる掛金をいう。 -/
@[provision "2/4", term "定期積金等" en "installment savings, etc."]
def «定期積金等» (r : «受け入れる金銭») : Prop :=
  «定期積金» r ∨ r.«一定の期間内に受け入れその中途又は満了の時に一定の金額を給付する掛金»

instance (r : «受け入れる金銭») : Decidable («定期積金等» r) := by
  unfold «定期積金等»; infer_instance

/-- 第五項の判断に必要な、金銭を預け入れ又は払い込んだ者に関する事実。 -/
@[provision "2/5", party, aspect «人»]
structure «金銭を預け入れた者» where
  /-- その者。 -/
  «人» : «民法».«人»
  /-- その者から受け入れられている金銭（預金、定期積金、掛金など）。 -/
  «預け入れた金銭» : List «受け入れる金銭»
  deriving Repr, DecidableEq

/-- 第五項: 預金者。 -/
@[provision "2/5", term "預金者" en "depositor"]
def «預金者» (x : «金銭を預け入れた者») : Prop := ∃ r ∈ x.«預け入れた金銭», «預金» r

instance (x : «金銭を預け入れた者») : Decidable («預金者» x) := by
  unfold «預金者»; infer_instance

/-- 第五項: 定期積金の積金者（前項に規定する掛金の掛金者を含む。）。 -/
@[provision "2/5", term "定期積金の積金者" en "installment savings holder"]
def «定期積金の積金者» (x : «金銭を預け入れた者») : Prop :=
  ∃ r ∈ x.«預け入れた金銭», «定期積金等» r

instance (x : «金銭を預け入れた者») : Decidable («定期積金の積金者» x) := by
  unfold «定期積金の積金者»; infer_instance

/-- 第五項: 「預金者等」とは、預金者及び定期積金の積金者（前項に規定する掛金の掛金者を
含む。）をいう。 -/
@[provision "2/5", term "預金者等" en "depositors, etc."]
def «預金者等» (x : «金銭を預け入れた者») : Prop :=
  «預金者» x ∨ «定期積金の積金者» x

instance (x : «金銭を預け入れた者») : Decidable («預金者等» x) := by
  unfold «預金者等»; infer_instance

/-! ## 主体と関係者 -/

/-- 第七項: 出資の単位の別。 -/
@[provision "2/7"]
inductive «出資の種類» where
  /-- 株式。 -/
  | «株式»
  /-- 持分。 -/
  | «持分»
  /-- 株式及び持分以外の出資（優先出資など）。 -/
  | «その他の出資»
  deriving Repr, DecidableEq

/-- 第七項: 「株式等」とは、株式又は持分をいう。 -/
@[provision "2/7", term "株式等" en "shares, etc."]
def «株式等» (k : «出資の種類») : Prop := k = .«株式» ∨ k = .«持分»

instance (k : «出資の種類») : Decidable («株式等» k) := by
  unfold «株式等»; infer_instance

/-- 法人の組織の形態（会社法第二条第一号・第二号、一般社団法人及び一般財団法人に関する
法律）。外国法人にあつては、会社と同種の又は類似する外国の団体（外国会社）である場合に
株式会社又は持分会社のうち近いものを選ぶ。 -/
@[provision "2/8"]
inductive «法人の形態» where
  /-- 株式会社（外国法人にあつては、株式会社と同種の又は類似する外国会社）。 -/
  | «株式会社»
  /-- 合名会社、合資会社又は合同会社（外国法人にあつては、これらと同種の又は類似する外国会社）。 -/
  | «持分会社»
  /-- 一般社団法人。 -/
  | «一般社団法人»
  /-- その他の法人。 -/
  | «その他の法人»
  deriving Repr, DecidableEq

/-- 第十二項: 会社が取得して保有する他の主体の出資一口ごとの事実。 -/
@[provision "2/12"]
structure «保有する出資» where
  /-- 出資の発行者の番号。 -/
  «発行者» : Nat
  /-- 株式、持分その他の出資の別。 -/
  «種類» : «出資の種類»
  /-- 取得価額（円）。 -/
  «取得価額» : Nat
  /-- 最終の貸借対照表において別に付した価額（円）。別に付していなければ none。 -/
  «最終の貸借対照表において別に付した価額» : Option Nat
  deriving Repr, DecidableEq
attribute [provision "2/12", term "株式等の発行者" paraphrase "子会社（国内の会社に限る。）の株式等" en "issuer"] «銀行法».«保有する出資».«発行者»
attribute [provision "2/7", term "株式又は持分の別" paraphrase "株式又は持分" en "whether it is shares or an equity interest"] «銀行法».«保有する出資».«種類»
attribute [provision "2/12", term "取得価額" en "acquisition price"] «銀行法».«保有する出資».«取得価額»
attribute [provision "2/12", term "最終の貸借対照表において別に付した価額" en "value separately assigned in the latest balance sheet"] «銀行法».«保有する出資».«最終の貸借対照表において別に付した価額»

/-- 法人である主体に限つて問う事実。 -/
@[provision "2/6"]
structure «法人としての事実» where
  /-- 会社法第二条第一号・第二号等: 組織の形態。 -/
  «形態» : «法人の形態»
  /-- 第六項: 総株主又は総出資者の議決権の数（株式会社にあつては、株主総会において決議を
  することができる事項の全部につき議決権を行使することができない株式についての議決権を
  除く。）。 -/
  «総株主又は総出資者の議決権の数» : Nat
  /-- 第六項: 会社法第八百七十九条第三項（特別清算事件の管轄）の規定により議決権を有する
  ものとみなされる株式についての議決権の数。株式会社である場合に限つて問う。 -/
  «特別清算事件の管轄に関し議決権を有するものとみなされる株式についての議決権の数» : Nat
  /-- 第十二項: 保有する株式等その他の出資。 -/
  «保有する出資» : List «保有する出資»
  /-- 第十二項: 総資産の額（内閣府令で定める方法による資産の合計金額、円）。 -/
  «内閣府令で定める方法による資産の合計金額» : Nat
  /-- 第十二項: 内閣府令で定める資産の額（内閣府令で定めるところにより算出した額、円）。 -/
  «内閣府令で定める資産の額» : Nat
  deriving Repr, DecidableEq
attribute [provision "2/6", term "組織の形態" paraphrase "株式会社にあつては" en "form of organization"] «銀行法».«法人としての事実».«形態»
attribute [provision "2/6", term "総株主又は総出資者の議決権の数" paraphrase "総株主又は総出資者の議決権" en "number of voting rights of all shareholders or all investors"] «銀行法».«法人としての事実».«総株主又は総出資者の議決権の数»
attribute [provision "2/6", term "議決権を有するものとみなされる株式についての議決権の数" paraphrase "議決権を有するものとみなされる株式についての議決権" en "number of voting rights for shares deemed to carry voting rights under Article 879(3) of the Companies Act"] «銀行法».«法人としての事実».«特別清算事件の管轄に関し議決権を有するものとみなされる株式についての議決権の数»

/-- 第十四項: 銀行代理業の行為において締結の代理又は媒介を行う契約の内容。 -/
@[provision "2/14"]
inductive «代理又は媒介を行う契約の内容» where
  /-- 金銭の受入れを内容とする契約。 -/
  | «金銭の受入れ»
  /-- 資金の貸付け又は手形の割引を内容とする契約。 -/
  | «資金の貸付け又は手形の割引»
  /-- 為替取引を内容とする契約。 -/
  | «為替取引»
  /-- その他の契約。 -/
  | «その他»
  deriving Repr, DecidableEq

/-- 第十四項: 他の者のために営業として行う契約の締結の代理又は媒介の一類型に関する事実。 -/
@[provision "2/14"]
structure «銀行代理行為» where
  /-- 代理又は媒介を誰のために行うか（その者の番号）。 -/
  «本人» : Nat
  /-- 締結の代理又は媒介を行う契約の内容。 -/
  «契約の内容» : «代理又は媒介を行う契約の内容»
  /-- 金銭の受入れを内容とする契約である場合に、受け入れる金銭。 -/
  «受け入れる金銭» : «受け入れる金銭»
  deriving Repr, DecidableEq
attribute [provision "2/14", term "代理又は媒介の本人" paraphrase "銀行のために" en "principal for whom the agency or intermediation is performed"] «銀行法».«銀行代理行為».«本人»
attribute [provision "2/14", term "契約の内容" paraphrase "を内容とする契約の締結の代理又は媒介" en "subject matter of the contract"] «銀行法».«銀行代理行為».«契約の内容»

/-- 第十七項: 営業として行う、預金債権の額の増減に係る行為の一類型に関する事実。 -/
@[provision "2/17"]
structure «電子決済等取扱行為» where
  /-- 第一号: 委託をした者（その者の番号）。 -/
  «委託をした者» : Nat
  /-- 第一号: 委託を受けて、当該委託をした者に代わつて、その者に預金の口座を開設している
  預金者との間で、第一号イ又はロの事項を行うことについて合意をするか。 -/
  «委託者に代わつて預金者との間で合意をする» : Bool
  /-- 第一号: 当該事項を電子情報処理組織を使用する方法により行うことについての合意か。 -/
  «電子情報処理組織を使用する方法により行うことについての合意» : Bool
  /-- 第一号イ: 合意の事項に、当該口座に係る資金を移動させ、当該資金の額に相当する預金債権の
  額を減少させることを含むか。 -/
  «資金を移動させ預金債権の額を減少させることを含む» : Bool
  /-- 第一号ロ: 合意の事項に、為替取引により受け取つた資金の額に相当する預金債権の額を
  増加させることを含むか。 -/
  «為替取引により受け取つた資金の額に相当する預金債権の額を増加させることを含む» : Bool
  /-- 第一号: 当該合意に基づき預金債権の額を増加させ、又は減少させるか。 -/
  «合意に基づき預金債権の額を増加させ又は減少させる» : Bool
  /-- 第二号: その行う第一号の行為に関して、委託をした者のために預金の受入れを内容とする
  契約の締結の媒介を行うか。 -/
  «委託をした者のために預金の受入れを内容とする契約の締結の媒介を行う» : Bool
  deriving Repr, DecidableEq
attribute [provision "2/17/1", term "委託をした銀行" paraphrase "銀行の委託を受けて" en "bank that entrusted the act"] «銀行法».«電子決済等取扱行為».«委託をした者»
attribute [provision "2/17/1", term "銀行に代わつて預金者との間で合意をする" paraphrase "当該銀行に代わつて当該銀行に預金の口座を開設している預金者との間で" en "reaches an agreement with the depositor on behalf of the entrusting bank"] «銀行法».«電子決済等取扱行為».«委託者に代わつて預金者との間で合意をする»
attribute [provision "2/17/1", term "電子情報処理組織を使用する方法により行うことについての合意である" paraphrase "電子情報処理組織を使用する方法により行うことについて合意をし" en "is an agreement to carry out the matters by means of an electronic data processing system"] «銀行法».«電子決済等取扱行為».«電子情報処理組織を使用する方法により行うことについての合意»
attribute [provision "2/17/1", term "合意に基づき預金債権の額を増加させ、又は減少させる" paraphrase "の額を増加させ、又は減少させる" en "increases or decreases the deposit claim on the basis of the agreement"] «銀行法».«電子決済等取扱行為».«合意に基づき預金債権の額を増加させ又は減少させる»
attribute [provision "2/17/2", term "預金の受入れを内容とする契約の締結の媒介を行う" en "acts as an intermediary in concluding deposit contracts for the entrusting bank"] «銀行法».«電子決済等取扱行為».«委託をした者のために預金の受入れを内容とする契約の締結の媒介を行う»

/-- 第二項・第十四項・第十七項: ある主体が営業として行う行為。 -/
@[provision "2/2"]
structure «営業» where
  /-- 第二項第一号: 営業として受け入れる金銭の類型。 -/
  «受け入れる金銭» : List «受け入れる金銭»
  /-- 第二項第一号: 資金の貸付け又は手形の割引を営業として行うか。 -/
  «資金の貸付け又は手形の割引を行う» : Bool
  /-- 第二項第二号: 為替取引を営業として行うか。 -/
  «為替取引を行う» : Bool
  /-- 第十四項: 営業として行う契約の締結の代理又は媒介。 -/
  «代理又は媒介» : List «銀行代理行為»
  /-- 第十七項: 営業として行う預金債権の額の増減に係る行為。 -/
  «預金債権の額の増減に係る行為» : List «電子決済等取扱行為»
  deriving Repr, DecidableEq
attribute [provision "2/2/1", term "資金の貸付け又は手形の割引を行う" paraphrase "資金の貸付け又は手形の割引とを併せ行う" en "conducts lending of funds or discounting of bills"] «銀行法».«営業».«資金の貸付け又は手形の割引を行う»

/-- 主体が受けている免許、許可、登録、認可、認定及び指定。それぞれ本条を参照する後続の
条文による処分であり、その処分を受けているかを問う。 -/
@[provision "2/1"]
structure «処分» where
  /-- 第一項: 第四条第一項の内閣総理大臣の免許を受けているか。 -/
  «第四条第一項の免許» : Bool
  /-- 第十項: 第五十二条の九第一項の認可を受けて設立され、又は同項若しくは同条第二項ただし書の
  認可を受けている場合の、その認可に係る銀行の番号。 -/
  «第五十二条の九の認可に係る銀行» : List Nat
  /-- 第十三項: 第五十二条の十七第一項の認可を受けて設立され、又は同項若しくは同条第三項
  ただし書の認可を受けているか。 -/
  «第五十二条の十七の認可» : Bool
  /-- 第十五項: 第五十二条の三十六第一項の内閣総理大臣の許可を受けているか。 -/
  «第五十二条の三十六第一項の許可» : Bool
  /-- 第十八項: 第五十二条の六十の三の登録を受けているか。 -/
  «第五十二条の六十の三の登録» : Bool
  /-- 第十九項: この法律に相当する外国の法令の規定により当該外国において第五十二条の六十の三の
  登録と同種類の登録（当該登録に類するその他の行政処分を含む。）を受けているか。 -/
  «外国の法令による同種類の登録» : Bool
  /-- 第二十項: 第五十二条の六十の二十五の規定による認定を受けているか。 -/
  «第五十二条の六十の二十五の認定» : Bool
  /-- 第二十三項: 第五十二条の六十一の十九の規定による認定を受けているか。 -/
  «第五十二条の六十一の十九の認定» : Bool
  /-- 第二十四項: 第五十二条の六十二第一項の規定による指定を受けているか。 -/
  «第五十二条の六十二第一項の指定» : Bool
  deriving Repr, DecidableEq
attribute [provision "2/1", term "第四条第一項の内閣総理大臣の免許を受けている" paraphrase "第四条第一項の内閣総理大臣の免許を受けて" en "has received the license of the Prime Minister under Article 4(1)"] «銀行法».«処分».«第四条第一項の免許»
attribute [provision "2/10", term "認可に係る銀行" paraphrase "第五十二条の九第一項の認可を受けて設立され、又は同項若しくは同条第二項ただし書の認可を受けている" en "bank to which the authorization under Article 52-9 relates"] «銀行法».«処分».«第五十二条の九の認可に係る銀行»
attribute [provision "2/19", term "外国の法令の規定により同種類の登録を受けている" paraphrase "この法律に相当する外国の法令の規定により当該外国において第五十二条の六十の三の登録と同種類の登録" en "has received, under foreign laws equivalent to this Act, a registration of the same kind as the registration under Article 52-60-3"] «銀行法».«処分».«外国の法令による同種類の登録»
attribute [provision "2/20", term "第五十二条の六十の二十五の規定による認定を受けた" en "has received the certification under Article 52-60-25"] «銀行法».«処分».«第五十二条の六十の二十五の認定»
attribute [provision "2/23", term "第五十二条の六十一の十九の規定による認定を受けた" en "has received the certification under Article 52-61-19"] «銀行法».«処分».«第五十二条の六十一の十九の認定»

/-- 権利義務の主体一人に関する事実。銀行、議決権の保有者、会社、銀行代理業者、
電子決済等取扱業者、協会及び指定紛争解決機関は、いずれもこの構造で表す。 -/
@[provision "2/1", party, aspect «人»]
structure «主体» where
  /-- 関係者の中でこの主体を識別する番号。 -/
  «番号» : Nat
  /-- 個人、法人、外国法人の別。 -/
  «人» : «民法».«人»
  /-- 法人である場合に限つて問う事実。 -/
  «法人としての事実» : «法人としての事実»
  /-- 営業として行う行為。 -/
  «営業» : «営業»
  /-- 受けている処分。 -/
  «処分» : «処分»
  /-- 第九項: 会社の財務及び営業の方針の決定に対して重要な影響を与えることが推測される事実が
  存在するものとして内閣府令で定める要件に該当する場合の、その会社の番号。 -/
  «内閣府令で定める重要な影響の要件に該当する会社» : List Nat
  /-- 第十九項: 外国の法令に準拠して電子決済等取扱業に相当する業務を営むか。 -/
  «外国の法令に準拠して電子決済等取扱業に相当する業務を営む» : Bool
  deriving Repr, DecidableEq
attribute [provision "2/9", term "重要な影響を与えることが推測される事実が存在する会社" paraphrase "会社の財務及び営業の方針の決定に対して重要な影響を与えることが推測される事実が存在するものとして内閣府令で定める要件" en "company on whose financial and business policy decisions it is presumed to have a material influence"] «銀行法».«主体».«内閣府令で定める重要な影響の要件に該当する会社»
attribute [provision "2/19", term "外国の法令に準拠して電子決済等取扱業に相当する業務を営む" paraphrase "当該外国の法令に準拠してこれに相当する業務を営む" en "conducts business equivalent to electronic settlement handling business under foreign laws"] «銀行法».«主体».«外国の法令に準拠して電子決済等取扱業に相当する業務を営む»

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

/-- 第六項・第八項・第十項・第十一項: 一の保有者が一の発行者について保有する議決権の一口。 -/
@[provision "2/11"]
structure «議決権の保有» where
  /-- 保有者の番号（他人（仮設人を含む。）の名義をもつて保有する者を含む。）。 -/
  «保有者» : Nat
  /-- 議決権に係る株式等の発行者の番号。 -/
  «発行者» : Nat
  /-- 議決権の数。 -/
  «議決権の数» : Nat
  /-- 保有の態様。 -/
  «態様» : «保有の態様»
  /-- 第十一項括弧書: 委託者又は受益者として行使又は指図できる議決権であつて、内閣府令で定める
  議決権に該当するか。その態様である場合に限つて問う。 -/
  «委託者等として行使できるもののうち内閣府令で定める議決権» : Bool
  deriving Repr, DecidableEq
attribute [provision "2/10", term "議決権の保有者" en "holder of the voting rights"] «銀行法».«議決権の保有».«保有者»
attribute [provision "2/11", term "発行者" en "issuer"] «銀行法».«議決権の保有».«発行者»
attribute [provision "2/10", term "議決権の数" paraphrase "主要株主基準値以上の数の議決権" en "number of voting rights"] «銀行法».«議決権の保有».«議決権の数»
attribute [provision "2/11", term "保有の態様" paraphrase "金銭又は有価証券の信託に係る信託財産として所有する株式等に係る議決権" en "manner of holding"] «銀行法».«議決権の保有».«態様»

/-- 判断に関係する主体と、その間の議決権の保有。子会社、持株会社、銀行主要株主、
銀行代理業、電子決済等取扱業など、他の主体との関係で決まる定義はこれを引数に取る。
主体の番号は互いに異なるものとする。 -/
@[provision "2/8"]
structure «関係者» where
  /-- 関係する主体。 -/
  «主体» : List «主体»
  /-- 議決権の保有。 -/
  «議決権の保有» : List «議決権の保有»
  deriving Repr, DecidableEq

/-! ## 借用概念 -/

/-- 会社（会社法第二条第一号の会社及び同条第二号の外国会社）。会社法が符号化されるまでは
法人の形態を入力とする。 -/
@[provision "2/8", term "会社" en "company" status "external"]
def «会社» (p : «主体») : Prop :=
  «民法».«法人» p.«人» ∧
  (p.«法人としての事実».«形態» = .«株式会社» ∨ p.«法人としての事実».«形態» = .«持分会社»)

instance (p : «主体») : Decidable («会社» p) := by
  unfold «会社»; infer_instance

/-- 国内の会社（外国会社を除く会社）。 -/
@[provision "2/12", term "国内の会社" en "domestic company" status "external"]
def «国内の会社» (p : «主体») : Prop := «会社» p ∧ ¬ «民法».«外国法人» p.«人»

instance (p : «主体») : Decidable («国内の会社» p) := by
  unfold «国内の会社»; infer_instance

/-- 株式会社（会社法第二条第一号）。 -/
@[provision "2/6", term "株式会社" en "stock company" status "external"]
def «株式会社» (p : «主体») : Prop :=
  «国内の会社» p ∧ p.«法人としての事実».«形態» = .«株式会社»

instance (p : «主体») : Decidable («株式会社» p) := by
  unfold «株式会社»; infer_instance

/-- 一般社団法人（一般社団法人及び一般財団法人に関する法律）。 -/
@[provision "2/20", term "一般社団法人" en "general incorporated association" status "external"]
def «一般社団法人» (p : «主体») : Prop :=
  «民法».«法人» p.«人» ∧ ¬ «民法».«外国法人» p.«人» ∧
  p.«法人としての事実».«形態» = .«一般社団法人»

instance (p : «主体») : Decidable («一般社団法人» p) := by
  unfold «一般社団法人»; infer_instance

/-! ## 第一項・第二項 銀行・銀行業 -/

/-- 第二項第一号: 預金又は定期積金の受入れと資金の貸付け又は手形の割引とを併せ行うこと。 -/
@[provision "2/2/1", term "預金又は定期積金の受入れと資金の貸付け又は手形の割引とを併せ行うこと"
    en "accepting deposits or installment savings together with lending or discounting bills"]
def «預金等の受入れと貸付け等の併営» (x : «営業») : Prop :=
  (∃ r ∈ x.«受け入れる金銭», «預金» r ∨ «定期積金» r) ∧ x.«資金の貸付け又は手形の割引を行う»

instance (x : «営業») : Decidable («預金等の受入れと貸付け等の併営» x) := by
  unfold «預金等の受入れと貸付け等の併営»; infer_instance

/-- 第二項第二号: 為替取引を行うこと。 -/
@[provision "2/2/2", term "為替取引" en "funds transfer transactions" status "external"]
def «為替取引を行うこと» (x : «営業») : Prop := x.«為替取引を行う»

instance (x : «営業») : Decidable («為替取引を行うこと» x) := by
  unfold «為替取引を行うこと»; infer_instance

/-- 第二項: 「銀行業」とは、次に掲げる行為のいずれかを行う営業をいう。 -/
@[provision "2/2", term "銀行業" en "banking business"]
def «銀行業» (x : «営業») : Prop :=
  «預金等の受入れと貸付け等の併営» x ∨ «為替取引を行うこと» x

instance (x : «営業») : Decidable («銀行業» x) := by
  unfold «銀行業»; infer_instance

/-- 第一項: 「銀行」とは、第四条第一項の内閣総理大臣の免許を受けて銀行業を営む者をいう。 -/
@[provision "2/1", term "銀行" en "bank"]
def «銀行» (p : «主体») : Prop :=
  p.«処分».«第四条第一項の免許» ∧ «銀行業» p.«営業»

instance (p : «主体») : Decidable («銀行» p) := by
  unfold «銀行»; infer_instance

/-- 関係者のうち番号 n の主体が銀行である。 -/
@[provision "2/1"]
def «番号の者が銀行である» (w : «関係者») (n : Nat) : Prop :=
  ∃ b ∈ w.«主体», b.«番号» = n ∧ «銀行» b

instance (w : «関係者») (n : Nat) : Decidable («番号の者が銀行である» w n) := by
  unfold «番号の者が銀行である»; infer_instance

/-! ## 第六項・第十一項 議決権 -/

/-- 第六項: 「総株主等の議決権」とは、総株主又は総出資者の議決権（株式会社にあつては、
株主総会において決議をすることができる事項の全部につき議決権を行使することができない株式に
ついての議決権を除き、会社法第八百七十九条第三項の規定により議決権を有するものとみなされる
株式についての議決権を含む。）をいう。法人でない者については零とする。 -/
@[provision "2/6", term "総株主等の議決権" en "voting rights of all shareholders, etc."]
def «総株主等の議決権» (c : «主体») : Nat :=
  if «民法».«法人» c.«人» then
    if «株式会社» c then
      c.«法人としての事実».«総株主又は総出資者の議決権の数» +
        c.«法人としての事実».«特別清算事件の管轄に関し議決権を有するものとみなされる株式についての議決権の数»
    else c.«法人としての事実».«総株主又は総出資者の議決権の数»
  else 0

/-- 第十一項: 金銭又は有価証券の信託に係る信託財産として所有する株式等に係る議決権（委託者又は
受益者が行使し、又はその行使について当該会社若しくは当該議決権の保有者に指図を行うことが
できるものに限る。）は、保有する議決権に含まない。 -/
@[provision "2/11", term "信託財産として所有する株式等に係る議決権"
    en "voting rights on shares held as trust property"]
def «信託財産として所有する株式等に係る議決権» (h : «議決権の保有») : Prop :=
  h.«態様» = .«信託財産として所有し委託者又は受益者が行使又は指図できる»

instance (h : «議決権の保有») : Decidable («信託財産として所有する株式等に係る議決権» h) := by
  unfold «信託財産として所有する株式等に係る議決権»; infer_instance

/-- 第十一項: その他内閣府令で定める議決権は、保有する議決権に含まない（委任事項）。 -/
@[provision "2/11", term "内閣府令で定める議決権" en "voting rights specified by Cabinet Office Ordinance"
    status "delegated"]
def «内閣府令で定める含まない議決権» (h : «議決権の保有») : Prop :=
  h.«態様» = .«内閣府令で定める議決権»

instance (h : «議決権の保有») : Decidable («内閣府令で定める含まない議決権» h) := by
  unfold «内閣府令で定める含まない議決権»; infer_instance

/-- 第十一項括弧書: 委託者又は受益者として行使できる議決権のうち内閣府令で定めるもの（委任事項）。 -/
@[provision "2/11", term "内閣府令で定める議決権を除く" en "excluding voting rights specified by Cabinet Office Ordinance"
    status "delegated"]
def «委託者等として行使できるもののうち内閣府令で定める議決権» (h : «議決権の保有») : Prop :=
  h.«委託者等として行使できるもののうち内閣府令で定める議決権»

instance (h : «議決権の保有») :
    Decidable («委託者等として行使できるもののうち内閣府令で定める議決権» h) := by
  unfold «委託者等として行使できるもののうち内閣府令で定める議決権»; infer_instance

/-- 第十一項: 信託財産である株式等に係る議決権で、保有者が委託者若しくは受益者として行使し、
又はその行使について指図を行うことができるもの（内閣府令で定める議決権を除く。）は、保有する
議決権に含む。 -/
@[provision "2/11", term "委託者若しくは受益者として行使し、又はその行使について指図を行うことができる" en "can be exercised, or its exercise directed, as settlor or beneficiary"]
def «委託者又は受益者として行使し又は指図を行うことができる議決権» (h : «議決権の保有») : Prop :=
  h.«態様» = .«委託者又は受益者として行使又は指図できる» ∧
  ¬ «委託者等として行使できるもののうち内閣府令で定める議決権» h

instance (h : «議決権の保有») :
    Decidable («委託者又は受益者として行使し又は指図を行うことができる議決権» h) := by
  unfold «委託者又は受益者として行使し又は指図を行うことができる議決権»; infer_instance

/-- 第十一項: 社債、株式等の振替に関する法律第百四十七条第一項又は第百四十八条第一項の規定に
より発行者に対抗することができない株式に係る議決権は、保有する議決権に含む。 -/
@[provision "2/11", term "発行者に対抗することができない株式に係る議決権"
    en "voting rights on shares not assertable against the issuer"]
def «発行者に対抗することができない株式に係る議決権» (h : «議決権の保有») : Prop :=
  h.«態様» = .«振替法により発行者に対抗することができない株式»

instance (h : «議決権の保有») : Decidable («発行者に対抗することができない株式に係る議決権» h) := by
  unfold «発行者に対抗することができない株式に係る議決権»; infer_instance

/-- 第十一項: 第八項又は第十項の場合において、会社又は議決権の保有者が保有する議決権に算入
される議決権。含まないもの（信託財産として所有するもの、内閣府令で定めるもの）を除き、通常の
保有、委託者又は受益者として行使できるもの及び発行者に対抗することができない株式に係る
ものを含む。 -/
@[provision "2/11", term "保有する議決権" en "voting rights held"]
def «保有する議決権に算入される» (h : «議決権の保有») : Prop :=
  unless'
    (h.«態様» = .«通常の保有» ∨
      «委託者又は受益者として行使し又は指図を行うことができる議決権» h ∨
      «発行者に対抗することができない株式に係る議決権» h)
    («信託財産として所有する株式等に係る議決権» h ∨ «内閣府令で定める含まない議決権» h)

instance (h : «議決権の保有») : Decidable («保有する議決権に算入される» h) := by
  unfold «保有する議決権に算入される»; infer_instance

/-- 第八項・第十項・第十一項: 番号が「保有者たち」に含まれる者が、番号 c の発行者について
保有する議決権の数の合計（第十一項により算入されるものに限る。）。 -/
@[provision "2/11"]
def «保有する議決権の数の合計» (w : «関係者») («保有者たち» : List Nat) (c : Nat) : Nat :=
  ((w.«議決権の保有».filter (fun h =>
      decide (h.«保有者» ∈ «保有者たち» ∧ h.«発行者» = c ∧ «保有する議決権に算入される» h))).map
    (fun h => h.«議決権の数»)).sum

/-- 第十項・第十一項: 保有者 h が会社 c について保有する議決権の数。 -/
@[provision "2/10", term "議決権の保有者" en "holder of voting rights"]
def «保有する議決権の数» (w : «関係者») (h c : «主体») : Nat :=
  «保有する議決権の数の合計» w [h.«番号»] c.«番号»

/-! ## 第八項 子会社 -/

/-- 第八項: 番号が「保有者たち」に含まれる者が、会社 c の総株主等の議決権の百分の五十を
超える議決権を保有する。 -/
@[provision "2/8", term "総株主等の議決権の百分の五十を超える議決権を保有する"
    en "holding more than fifty percent of the voting rights"]
def «過半数の議決権を保有する» (w : «関係者») («保有者たち» : List Nat) (c : «主体») : Prop :=
  «保有する議決権の数の合計» w «保有者たち» c.«番号» * 100 > «総株主等の議決権» c * 50

instance (w : «関係者») (hs : List Nat) (c : «主体») : Decidable («過半数の議決権を保有する» w hs c) := by
  unfold «過半数の議決権を保有する»; infer_instance

/-- 第八項: 「他の会社」（会社 p 以外の会社）である。 -/
@[provision "2/8", term "他の会社" en "another company"]
def «第二条第八項_他の会社» (p c : «主体») : Prop := c.«番号» ≠ p.«番号» ∧ «会社» c

instance (p c : «主体») : Decidable («第二条第八項_他の会社» p c) := by
  unfold «第二条第八項_他の会社»; infer_instance

/-- 第八項後段: 会社 p 及び既に子会社とされた会社（番号 s）が合わせて過半数の議決権を保有する
他の会社の番号。p 単独の場合（前段）、p 及びその子会社の場合、子会社のみの場合を含む
（議決権の数は保有者を加えて減ることがないため、合わせた数で判定すれば足りる。）。 -/
@[provision "2/8"]
def «子会社とされる会社の番号» (w : «関係者») (p : «主体») (s : List Nat) : List Nat :=
  (w.«主体».filter (fun c =>
      decide («第二条第八項_他の会社» p c ∧ «過半数の議決権を保有する» w (p.«番号» :: s) c))).map
    (fun c => c.«番号»)

/-- 第八項: 会社 p の子会社の番号。後段のみなしを、関係者の数だけ繰り返して適用する。 -/
@[provision "2/8"]
def «子会社の番号» (w : «関係者») (p : «主体») : List Nat :=
  if «会社» p then
    (List.range w.«主体».length).foldl (fun s _ => «子会社とされる会社の番号» w p s) []
  else []

/-- 第八項: 「子会社」とは、会社がその総株主等の議決権の百分の五十を超える議決権を保有する
他の会社をいう。この場合において、会社及びその一若しくは二以上の子会社又は当該会社の一若しくは
二以上の子会社がその総株主等の議決権の百分の五十を超える議決権を保有する他の会社は、当該会社の
子会社とみなす。c は p の子会社である。 -/
@[provision "2/8", term "子会社" en "subsidiary company"]
def «子会社» (w : «関係者») (p c : «主体») : Prop :=
  «会社» c ∧ c.«番号» ∈ «子会社の番号» w p

instance (w : «関係者») (p c : «主体») : Decidable («子会社» w p c) := by
  unfold «子会社»; infer_instance

/-! ## 第九項・第十項 主要株主基準値・銀行主要株主 -/

/-- 第九項括弧書: 保有者 h が、会社 c の財務及び営業の方針の決定に対して重要な影響を与える
ことが推測される事実が存在するものとして内閣府令で定める要件に該当する（委任事項）。 -/
@[provision "2/9", term "重要な影響を与えることが推測される事実が存在するものとして内閣府令で定める要件"
    en "requirements specified by Cabinet Office Ordinance as indicating significant influence"
    status "delegated"]
def «内閣府令で定める要件に該当する» (h c : «主体») : Prop :=
  c.«番号» ∈ h.«内閣府令で定める重要な影響の要件に該当する会社»

instance (h c : «主体») : Decidable («内閣府令で定める要件に該当する» h c) := by
  unfold «内閣府令で定める要件に該当する»; infer_instance

/-- 第九項: 主要株主基準値の総株主の議決権に対する割合（百分率）。百分の二十。内閣府令で定める要件に
該当する者が当該会社の議決権の保有者である場合にあつては、百分の十五。 -/
@[provision "2/9"]
def «主要株主基準値の百分率» (h c : «主体») : Nat :=
  if «内閣府令で定める要件に該当する» h c then 15 else 20

/-- 第九項: 「主要株主基準値」とは、総株主の議決権の百分の二十（会社の財務及び営業の方針の決定に対して
重要な影響を与えることが推測される事実が存在するものとして内閣府令で定める要件に該当する者が当該会社の
議決権の保有者である場合にあつては、百分の十五）をいう。保有者 h について、会社 c の値。 -/
@[provision "2/9", term "主要株主基準値" en "major shareholder threshold"]
def «主要株主基準値» (h c : «主体») : Rat :=
  («総株主等の議決権» c * «主要株主基準値の百分率» h c : Nat) / 100

/-- 第十項: 銀行 b の主要株主基準値以上の数の議決権の保有者（他人（仮設人を含む。）の名義を
もつて保有する者を含む。）。主要株主基準値以上であることを、百倍して自然数で比べる。 -/
@[provision "2/10", term "主要株主基準値以上の数の議決権の保有者"
    en "holder of voting rights at or above the major shareholder threshold"]
def «銀行の主要株主基準値以上の数の議決権の保有者» (w : «関係者») (h b : «主体») : Prop :=
  «銀行» b ∧
  «保有する議決権の数» w h b * 100 ≥ «総株主等の議決権» b * «主要株主基準値の百分率» h b

instance (w : «関係者») (h b : «主体») :
    Decidable («銀行の主要株主基準値以上の数の議決権の保有者» w h b) := by
  unfold «銀行の主要株主基準値以上の数の議決権の保有者»; infer_instance

/-- 第十項: 第五十二条の九第一項の認可を受けて設立され、又は同項若しくは同条第二項ただし書の
認可を受けている（銀行 b に係るもの）。第五十二条の九は本条を参照するので入力とする。 -/
@[provision "2/10", term "第五十二条の九第一項の認可" en "authorization under Article 52-9(1)"]
def «第五十二条の九の認可を受けている» (h b : «主体») : Prop :=
  b.«番号» ∈ h.«処分».«第五十二条の九の認可に係る銀行»

instance (h b : «主体») : Decidable («第五十二条の九の認可を受けている» h b) := by
  unfold «第五十二条の九の認可を受けている»; infer_instance

/-- 第十項: 「銀行主要株主」とは、銀行の主要株主基準値以上の数の議決権の保有者であつて、
第五十二条の九第一項の認可を受けて設立され、又は同項若しくは同条第二項ただし書の認可を受けている
ものをいう。h は銀行 b の銀行主要株主である。 -/
@[provision "2/10", term "銀行主要株主" en "bank major shareholder"]
def «銀行主要株主» (w : «関係者») (h b : «主体») : Prop :=
  «銀行の主要株主基準値以上の数の議決権の保有者» w h b ∧ «第五十二条の九の認可を受けている» h b

instance (w : «関係者») (h b : «主体») : Decidable («銀行主要株主» w h b) := by
  unfold «銀行主要株主»; infer_instance

/-! ## 第十二項・第十三項 持株会社・銀行持株会社 -/

/-- 第十二項: 株式等の取得価額（最終の貸借対照表において別に付した価額があるときは、その価額）。 -/
@[provision "2/12", term "取得価額" en "acquisition cost"]
def «株式等の取得価額» (e : «保有する出資») : Nat :=
  e.«最終の貸借対照表において別に付した価額».getD e.«取得価額»

/-- 第十二項: 会社 p が保有する、子会社（国内の会社に限る。）の株式等であるか。 -/
@[provision "2/12"]
def «国内の子会社の株式等» (w : «関係者») (p : «主体») (e : «保有する出資») : Prop :=
  «株式等» e.«種類» ∧ ∃ c ∈ w.«主体», c.«番号» = e.«発行者» ∧ «国内の会社» c ∧ «子会社» w p c

instance (w : «関係者») (p : «主体») (e : «保有する出資») :
    Decidable («国内の子会社の株式等» w p e) := by
  unfold «国内の子会社の株式等»; infer_instance

/-- 第十二項: 子会社（国内の会社に限る。）の株式等の取得価額の合計額。 -/
@[provision "2/12"]
def «子会社の株式等の取得価額の合計額» (w : «関係者») (p : «主体») : Nat :=
  ((p.«法人としての事実».«保有する出資».filter (fun e => decide («国内の子会社の株式等» w p e))).map
    «株式等の取得価額»).sum

/-- 第十二項: 総資産の額（内閣府令で定める方法による資産の合計金額をいう。）（委任事項）。 -/
@[provision "2/12", term "総資産の額" en "total assets" status "delegated"]
def «総資産の額» (p : «主体») : Nat :=
  p.«法人としての事実».«内閣府令で定める方法による資産の合計金額»

/-- 第十二項: 内閣府令で定める資産の額（内閣府令で定めるところにより算出した額をいう。）（委任事項）。 -/
@[provision "2/12", term "内閣府令で定める資産の額" en "assets specified by Cabinet Office Ordinance"
    status "delegated"]
def «除かれる資産の額» (p : «主体») : Nat :=
  p.«法人としての事実».«内閣府令で定める資産の額»

/-- 第十二項: 「持株会社」とは、子会社（国内の会社に限る。）の株式等の取得価額の合計額の、
総資産の額から内閣府令で定める資産の額を除いた額に対する割合が百分の五十を超える会社をいう。
（除いた額が零で合計額が正のときは、割合は百分の五十を超えるものとする。） -/
@[provision "2/12", term "持株会社" en "holding company"]
def «持株会社» (w : «関係者») (p : «主体») : Prop :=
  «会社» p ∧
  «子会社の株式等の取得価額の合計額» w p * 100 > («総資産の額» p - «除かれる資産の額» p) * 50

instance (w : «関係者») (p : «主体») : Decidable («持株会社» w p) := by
  unfold «持株会社»; infer_instance

/-- 第十三項: 第五十二条の十七第一項の認可を受けて設立され、又は同項若しくは同条第三項ただし書の
認可を受けている。第五十二条の十七は本条を参照するので入力とする。 -/
@[provision "2/13", term "第五十二条の十七第一項の認可" en "authorization under Article 52-17(1)"]
def «第五十二条の十七の認可を受けている» (p : «主体») : Prop := p.«処分».«第五十二条の十七の認可»

instance (p : «主体») : Decidable («第五十二条の十七の認可を受けている» p) := by
  unfold «第五十二条の十七の認可を受けている»; infer_instance

/-- 第十三項: 「銀行持株会社」とは、銀行を子会社とする持株会社であつて、第五十二条の十七第一項の
認可を受けて設立され、又は同項若しくは同条第三項ただし書の認可を受けているものをいう。 -/
@[provision "2/13", term "銀行持株会社" en "bank holding company"]
def «銀行持株会社» (w : «関係者») (p : «主体») : Prop :=
  «持株会社» w p ∧ (∃ b ∈ w.«主体», «銀行» b ∧ «子会社» w p b) ∧
  «第五十二条の十七の認可を受けている» p

instance (w : «関係者») (p : «主体») : Decidable («銀行持株会社» w p) := by
  unfold «銀行持株会社»; infer_instance

/-! ## 第十四項〜第十六項 銀行代理業 -/

/-- 第十四項第一号: 預金又は定期積金等の受入れを内容とする契約の締結の代理又は媒介。 -/
@[provision "2/14/1", term "預金又は定期積金等の受入れを内容とする契約の締結の代理又は媒介"
    en "agency or intermediation for contracts accepting deposits or installment savings, etc."]
def «預金等の受入れの代理又は媒介» (x : «銀行代理行為») : Prop :=
  x.«契約の内容» = .«金銭の受入れ» ∧ («預金» x.«受け入れる金銭» ∨ «定期積金等» x.«受け入れる金銭»)

instance (x : «銀行代理行為») : Decidable («預金等の受入れの代理又は媒介» x) := by
  unfold «預金等の受入れの代理又は媒介»; infer_instance

/-- 第十四項第二号: 資金の貸付け又は手形の割引を内容とする契約の締結の代理又は媒介。 -/
@[provision "2/14/2", term "資金の貸付け又は手形の割引を内容とする契約の締結の代理又は媒介"
    en "agency or intermediation for loan or bill discount contracts"]
def «貸付け等の代理又は媒介» (x : «銀行代理行為») : Prop :=
  x.«契約の内容» = .«資金の貸付け又は手形の割引»

instance (x : «銀行代理行為») : Decidable («貸付け等の代理又は媒介» x) := by
  unfold «貸付け等の代理又は媒介»; infer_instance

/-- 第十四項第三号: 為替取引を内容とする契約の締結の代理又は媒介。 -/
@[provision "2/14/3", term "為替取引を内容とする契約の締結の代理又は媒介"
    en "agency or intermediation for funds transfer contracts"]
def «為替取引の代理又は媒介» (x : «銀行代理行為») : Prop :=
  x.«契約の内容» = .«為替取引»

instance (x : «銀行代理行為») : Decidable («為替取引の代理又は媒介» x) := by
  unfold «為替取引の代理又は媒介»; infer_instance

/-- 第十四項: 銀行のために第十四項各号に掲げる行為のいずれかを行う。 -/
@[provision "2/14"]
def «銀行のために行う第十四項各号の行為» (w : «関係者») (x : «銀行代理行為») : Prop :=
  «番号の者が銀行である» w x.«本人» ∧
  («預金等の受入れの代理又は媒介» x ∨ «貸付け等の代理又は媒介» x ∨ «為替取引の代理又は媒介» x)

instance (w : «関係者») (x : «銀行代理行為») : Decidable («銀行のために行う第十四項各号の行為» w x) := by
  unfold «銀行のために行う第十四項各号の行為»; infer_instance

/-- 第十四項: 「銀行代理業」とは、銀行のために次に掲げる行為のいずれかを行う営業をいう。 -/
@[provision "2/14", term "銀行代理業" en "bank agency services"]
def «銀行代理業» (w : «関係者») (x : «営業») : Prop :=
  ∃ a ∈ x.«代理又は媒介», «銀行のために行う第十四項各号の行為» w a

instance (w : «関係者») (x : «営業») : Decidable («銀行代理業» w x) := by
  unfold «銀行代理業»; infer_instance

/-- 第十五項: 「銀行代理業者」とは、第五十二条の三十六第一項の内閣総理大臣の許可を受けて銀行代理業を
営む者をいう。 -/
@[provision "2/15", term "銀行代理業者" en "bank agent"]
def «銀行代理業者» (w : «関係者») (p : «主体») : Prop :=
  p.«処分».«第五十二条の三十六第一項の許可» ∧ «銀行代理業» w p.«営業»

instance (w : «関係者») (p : «主体») : Decidable («銀行代理業者» w p) := by
  unfold «銀行代理業者»; infer_instance

/-- 第十六項: 「所属銀行」とは、銀行代理業者が行う第十四項各号に掲げる行為により、同項各号に規定する
契約において同項各号の預金若しくは定期積金等の受入れ、資金の貸付け若しくは手形の割引又は為替取引を
行う銀行をいう。b は銀行代理業者 p の所属銀行である。 -/
@[provision "2/16", term "所属銀行" en "principal bank"]
def «所属銀行» (w : «関係者») (p b : «主体») : Prop :=
  «銀行代理業者» w p ∧ «銀行» b ∧
  ∃ a ∈ p.«営業».«代理又は媒介», a.«本人» = b.«番号» ∧ «銀行のために行う第十四項各号の行為» w a

instance (w : «関係者») (p b : «主体») : Decidable («所属銀行» w p b) := by
  unfold «所属銀行»; infer_instance

/-! ## 第十七項〜第二十項 電子決済等取扱業 -/

/-- 第十七項第一号イ: 当該口座に係る資金を移動させ、当該資金の額に相当する預金債権の額を減少させること。 -/
@[provision "2/17/1/1", term "当該口座に係る資金を移動させ、当該資金の額に相当する預金債権の額を減少させる" en "moves funds in the account and reduces the deposit claim by the corresponding amount"]
def «イ_預金債権の額の減少» (x : «電子決済等取扱行為») : Prop :=
  x.«資金を移動させ預金債権の額を減少させることを含む»

instance (x : «電子決済等取扱行為») : Decidable («イ_預金債権の額の減少» x) := by
  unfold «イ_預金債権の額の減少»; infer_instance

/-- 第十七項第一号ロ: 為替取引により受け取つた資金の額に相当する預金債権の額を増加させること。 -/
@[provision "2/17/1/2", term "為替取引により受け取つた資金の額に相当する預金債権の額を増加させること"
    en "increasing the deposit claim by funds received by funds transfer"]
def «ロ_預金債権の額の増加» (x : «電子決済等取扱行為») : Prop :=
  x.«為替取引により受け取つた資金の額に相当する預金債権の額を増加させることを含む»

instance (x : «電子決済等取扱行為») : Decidable («ロ_預金債権の額の増加» x) := by
  unfold «ロ_預金債権の額の増加»; infer_instance

/-- 第十七項第一号: 銀行の委託を受けて、当該銀行に代わつて当該銀行に預金の口座を開設している預金者
との間でイ又はロの事項のいずれかを電子情報処理組織を使用する方法により行うことについて合意をし、
かつ、当該合意に基づき預金債権の額を増加させ、又は減少させること。 -/
@[provision "2/17/1", term "電子決済等取扱業第一号の行為" paraphrase "当該銀行に代わつて当該銀行に預金の口座を開設している預金者との間で" en "act listed in Article 2(17)(i)"]
def «第十七項第一号の行為» (w : «関係者») (x : «電子決済等取扱行為») : Prop :=
  «番号の者が銀行である» w x.«委託をした者» ∧
  x.«委託者に代わつて預金者との間で合意をする» ∧
  x.«電子情報処理組織を使用する方法により行うことについての合意» ∧
  («イ_預金債権の額の減少» x ∨ «ロ_預金債権の額の増加» x) ∧
  x.«合意に基づき預金債権の額を増加させ又は減少させる»

instance (w : «関係者») (x : «電子決済等取扱行為») : Decidable («第十七項第一号の行為» w x) := by
  unfold «第十七項第一号の行為»; infer_instance

/-- 第十七項第二号: その行う前号に掲げる行為に関して、同号の銀行（委託銀行）のために預金の受入れを
内容とする契約の締結の媒介を行うこと。「電子決済等関連預金媒介業務」とは、この行為をいう。 -/
@[provision "2/17/2", term "電子決済等関連預金媒介業務" en "deposit intermediation related to electronic payment handling"]
def «電子決済等関連預金媒介業務» (w : «関係者») (x : «電子決済等取扱行為») : Prop :=
  «第十七項第一号の行為» w x ∧ x.«委託をした者のために預金の受入れを内容とする契約の締結の媒介を行う»

instance (w : «関係者») (x : «電子決済等取扱行為») : Decidable («電子決済等関連預金媒介業務» w x) := by
  unfold «電子決済等関連預金媒介業務»; infer_instance

/-- 第十七項第二号: 「委託銀行」とは、第一号の行為に係る委託をした銀行をいう。b は行為 x の委託銀行。 -/
@[provision "2/17/2", term "委託銀行" en "entrusting bank"]
def «委託銀行» (w : «関係者») (x : «電子決済等取扱行為») (b : «主体») : Prop :=
  «第十七項第一号の行為» w x ∧ «銀行» b ∧ b.«番号» = x.«委託をした者»

instance (w : «関係者») (x : «電子決済等取扱行為») (b : «主体») : Decidable («委託銀行» w x b) := by
  unfold «委託銀行»; infer_instance

/-- 第十七項: 「電子決済等取扱業」とは、次に掲げる行為を行う営業をいう（各号の行為をいずれも行う）。 -/
@[provision "2/17", term "電子決済等取扱業" en "electronic payment handling services"]
def «電子決済等取扱業» (w : «関係者») (x : «営業») : Prop :=
  ∃ a ∈ x.«預金債権の額の増減に係る行為», «第十七項第一号の行為» w a ∧ «電子決済等関連預金媒介業務» w a

instance (w : «関係者») (x : «営業») : Decidable («電子決済等取扱業» w x) := by
  unfold «電子決済等取扱業»; infer_instance

/-- 第十八項: 「電子決済等取扱業者」とは、第五十二条の六十の三の登録を受けて電子決済等取扱業を営む者をいう。 -/
@[provision "2/18", term "電子決済等取扱業者" en "electronic payment handling service provider"]
def «電子決済等取扱業者» (w : «関係者») (p : «主体») : Prop :=
  p.«処分».«第五十二条の六十の三の登録» ∧ «電子決済等取扱業» w p.«営業»

instance (w : «関係者») (p : «主体») : Decidable («電子決済等取扱業者» w p) := by
  unfold «電子決済等取扱業者»; infer_instance

/-- 第十九項: 「外国電子決済等取扱業者」とは、この法律に相当する外国の法令の規定により当該外国において
第五十二条の六十の三の登録と同種類の登録（当該登録に類するその他の行政処分を含む。）を受けて
電子決済等取扱業を営む者又は当該外国の法令に準拠してこれに相当する業務を営む者をいう。 -/
@[provision "2/19", term "外国電子決済等取扱業者" en "foreign electronic payment handling service provider"]
def «外国電子決済等取扱業者» (w : «関係者») (p : «主体») : Prop :=
  (p.«処分».«外国の法令による同種類の登録» ∧ «電子決済等取扱業» w p.«営業») ∨
  p.«外国の法令に準拠して電子決済等取扱業に相当する業務を営む»

instance (w : «関係者») (p : «主体») : Decidable («外国電子決済等取扱業者» w p) := by
  unfold «外国電子決済等取扱業者»; infer_instance

/-- 第二十項: 「認定電子決済等取扱事業者協会」とは、第五十二条の六十の二十五の規定による認定を受けた
一般社団法人をいう。 -/
@[provision "2/20", term "認定電子決済等取扱事業者協会"
    en "certified association of electronic payment handling service providers"]
def «認定電子決済等取扱事業者協会» (p : «主体») : Prop :=
  «一般社団法人» p ∧ p.«処分».«第五十二条の六十の二十五の認定»

instance (p : «主体») : Decidable («認定電子決済等取扱事業者協会» p) := by
  unfold «認定電子決済等取扱事業者協会»; infer_instance

/-! ## 第二十一項・第二十二項 電子決済等代行業 -/

/-- 第二条第二十一項各号: 行為を委託した者。第一号は預金者、第二号は預金者等
（預金者を含む。）の委託を要件とするので、一つの事実として問う。
Who entrusted the act. Item (i) requires a depositor, item (ii) a depositor or
holder of an installment savings account; a depositor is both, so this is one
fact, not two. -/
@[provision "2/21"]
inductive «委託者» where
  /-- 銀行に預金の口座を開設している預金者。 -/
  | «預金者»
  /-- 銀行に定期積金等の口座のみを開設している預金者等。 -/
  | «定期積金等のみの預金者等»
  /-- いずれの委託も受けていない。 -/
  | «その他»
  deriving Repr, DecidableEq

/-- 第二条第二十一項に掲げる行為の判断に必要な事実。営業として行う一つの行為類型を表す。
Facts about one kind of act a business performs, as needed to decide whether it
falls under Article 2(21). -/
@[provision "2/21"]
structure «行為» where
  /-- 第一号・第二号: 誰の委託（二以上の段階にわたる委託を含む。）を受けているか。 -/
  «委託者» : «委託者»
  /-- 第一号・第二号: 電子情報処理組織を使用する方法によるか。 -/
  «電子情報処理組織を使用する» : Bool
  /-- 第一号: 口座に係る資金を移動させる為替取引を行うことの銀行に対する指図（内容のみを含む。）の伝達を受け、これを銀行に伝達するか。 -/
  «為替取引の指図の伝達を受け銀行に伝達する» : Bool
  /-- 第一号括弧書: 伝達するのは指図の内容のみか。 -/
  «指図の内容のみの伝達である» : Bool
  /-- 第一号括弧書: 指図の内容のみの伝達が内閣府令で定める方法によるか。内容のみの伝達である場合にだけ問う。 -/
  «内容のみの伝達が内閣府令で定める方法による» : Bool
  /-- 第二号: 銀行から口座に係る情報を取得し、これを預金者等に提供するか（他の者を介する提供及び加工した情報の提供を含む。）。 -/
  «口座情報を銀行から取得し預金者等に提供する» : Bool
  /-- 柱書括弧書: 預金者による特定の者に対する定期的な支払を目的として行う第一号の行為その他の利用者の保護に欠けるおそれが少ないと認められるものとして内閣府令で定める行為に該当するか。 -/
  «内閣府令で定める除外行為に該当する» : Bool
  deriving Repr, DecidableEq
attribute [provision "2/21/1", term "委託をした者" paraphrase "預金者の委託" en "person who entrusted the act"] «銀行法».«行為».«委託者»
attribute [provision "2/21/1", term "電子情報処理組織を使用する" en "uses an electronic data processing system"] «銀行法».«行為».«電子情報処理組織を使用する»
attribute [provision "2/21/1", term "為替取引の指図の伝達を受け、これを銀行に対して伝達する" paraphrase "これを当該銀行に対して伝達する" en "receives instructions to the bank for exchange transactions and relays them to the bank"] «銀行法».«行為».«為替取引の指図の伝達を受け銀行に伝達する»
attribute [provision "2/21/1", term "指図の内容のみの伝達である" paraphrase "当該指図の内容のみの伝達" en "relays only the content of the instruction"] «銀行法».«行為».«指図の内容のみの伝達である»
attribute [provision "2/21/2", term "当該銀行から当該口座に係る情報を取得し、これを当該預金者等に提供する" en "obtains information on the account from the bank and provides it to the depositor"] «銀行法».«行為».«口座情報を銀行から取得し預金者等に提供する»

/-- 第一号: 銀行に預金の口座を開設している預金者の委託を受けている。 -/
@[provision "2/21/1", term "預金者の委託" en "entrusted by a depositor"]
def «預金者の委託を受けている» (x : «行為») : Prop := x.«委託者» = .«預金者»

instance (x : «行為») : Decidable («預金者の委託を受けている» x) := by
  unfold «預金者の委託を受けている»; infer_instance

/-- 第二号: 銀行に預金又は定期積金等の口座を開設している預金者等の委託を受けている。 -/
@[provision "2/21/2", term "預金者等の委託" en "entrusted by a depositor or installment savings holder"]
def «預金者等の委託を受けている» (x : «行為») : Prop :=
  x.«委託者» = .«預金者» ∨ x.«委託者» = .«定期積金等のみの預金者等»

instance (x : «行為») : Decidable («預金者等の委託を受けている» x) := by
  unfold «預金者等の委託を受けている»; infer_instance

/-- 第一号括弧書: 指図の内容のみを伝達する場合の方法。内閣府令への委任事項であり、
入力とする。 -/
@[provision "2/21/1", term "内閣府令で定める方法" en "method specified by Cabinet Office Ordinance"
    status "delegated"]
def «内閣府令で定める方法による» (x : «行為») : Prop := x.«内容のみの伝達が内閣府令で定める方法による»

instance (x : «行為») : Decidable («内閣府令で定める方法による» x) := by
  unfold «内閣府令で定める方法による»; infer_instance

/-- 第二条第二十一項第一号の行為（為替取引の指図の伝達）。指図の内容のみを伝達する
ものは、内閣府令で定める方法による場合に限る。 -/
@[provision "2/21/1", term "第一号に掲げる行為" paraphrase "当該口座に係る資金を移動させる為替取引を行うことの当該銀行に対する指図" en "act listed in item (i): relaying payment instructions"]
def «第一号行為» (x : «行為») : Prop :=
  «預金者の委託を受けている» x ∧
  x.«電子情報処理組織を使用する» ∧
  x.«為替取引の指図の伝達を受け銀行に伝達する» ∧
  (x.«指図の内容のみの伝達である» → «内閣府令で定める方法による» x)

instance (x : «行為») : Decidable («第一号行為» x) := by
  unfold «第一号行為»; infer_instance

/-- 第二条第二十一項第二号の行為（口座情報の取得及び提供）。 -/
@[provision "2/21/2", term "第二号に掲げる行為" en "act listed in item (ii): obtaining and providing account information"]
def «第二号行為» (x : «行為») : Prop :=
  «預金者等の委託を受けている» x ∧
  x.«電子情報処理組織を使用する» ∧
  x.«口座情報を銀行から取得し預金者等に提供する»

instance (x : «行為») : Decidable («第二号行為» x) := by
  unfold «第二号行為»; infer_instance

/-- 柱書括弧書の除外行為。内閣府令への委任事項であり入力とする。 -/
@[provision "2/21", term "利用者の保護に欠けるおそれが少ないと認められるものとして内閣府令で定める行為"
    en "acts specified by Cabinet Office Ordinance as posing little risk to user protection"
    status "delegated"]
def «除外行為» (x : «行為») : Prop := x.«内閣府令で定める除外行為に該当する»

instance (x : «行為») : Decidable («除外行為» x) := by
  unfold «除外行為»; infer_instance

/-- 第二条第二十一項: 電子決済等代行業とは、第一号又は第二号の行為（除外行為を除く。）のいずれかを行う営業をいう。 -/
@[provision "2/21", term "電子決済等代行業" en "electronic payment intermediary services"]
def «電子決済等代行業» («営む行為» : List «行為») : Prop :=
  ∃ x ∈ «営む行為», unless' («第一号行為» x ∨ «第二号行為» x) («除外行為» x)

instance (acts : List «行為») : Decidable («電子決済等代行業» acts) := by
  unfold «電子決済等代行業»; infer_instance

/-- 電子決済等代行業者かどうかを判断するための、ある者に関する事実。 -/
@[provision "2/22", party]
structure «者» where
  /-- 第五十二条の六十一の二の登録を受けているか。 -/
  «第五十二条の六十一の二の登録を受けている» : Bool
  /-- 営業として行う行為。 -/
  «営む行為» : List «行為»
  deriving Repr, DecidableEq
attribute [provision "2/22", term "第五十二条の六十一の二の登録を受けている" paraphrase "第五十二条の六十一の二の登録を受けて" en "has been registered under Article 52-61-2"] «銀行法».«者».«第五十二条の六十一の二の登録を受けている»

/-- 第二条第二十二項: 電子決済等代行業者とは、第五十二条の六十一の二の登録を受けて電子決済等代行業を営む者をいう。 -/
@[provision "2/22", term "電子決済等代行業者" en "electronic payment intermediary service provider"]
def «電子決済等代行業者» (p : «者») : Prop :=
  p.«第五十二条の六十一の二の登録を受けている» ∧ «電子決済等代行業» p.«営む行為»

instance (p : «者») : Decidable («電子決済等代行業者» p) := by
  unfold «電子決済等代行業者»; infer_instance


/-! ## 第二十三項・第二十四項 認定電子決済等代行事業者協会・指定紛争解決機関 -/

/-- 第二十三項: 「認定電子決済等代行事業者協会」とは、第五十二条の六十一の十九の規定による認定を受けた
一般社団法人をいう。 -/
@[provision "2/23", term "認定電子決済等代行事業者協会"
    en "certified association of electronic payment intermediary service providers"]
def «認定電子決済等代行事業者協会» (p : «主体») : Prop :=
  «一般社団法人» p ∧ p.«処分».«第五十二条の六十一の十九の認定»

instance (p : «主体») : Decidable («認定電子決済等代行事業者協会» p) := by
  unfold «認定電子決済等代行事業者協会»; infer_instance

/-- 第二十四項: 「指定紛争解決機関」とは、第五十二条の六十二第一項の規定による指定を受けた者をいう。 -/
@[provision "2/24", term "指定紛争解決機関" en "designated dispute resolution organization"]
def «指定紛争解決機関» (p : «主体») : Prop := p.«処分».«第五十二条の六十二第一項の指定»

instance (p : «主体») : Decidable («指定紛争解決機関» p) := by
  unfold «指定紛争解決機関»; infer_instance

/-! ## 第二十五項〜第二十七項 銀行業務・電子決済等取扱業務・銀行業務等 -/

/-- 第二十五項・第二十六項: 業務の区分。 -/
@[provision "2/25"]
inductive «業務の区分» where
  /-- 第十条及び第十一条の規定により営む業務。 -/
  | «第十条又は第十一条の規定により営む業務»
  /-- 担保付社債信託法その他の法律により営む業務。 -/
  | «担保付社債信託法その他の法律により営む業務»
  /-- 銀行代理業として行う行為に係る業務。 -/
  | «銀行代理業»
  /-- 第十七項各号に掲げる行為に係る業務。 -/
  | «第十七項各号に掲げる行為に係る業務»
  /-- その他の業務。 -/
  | «その他の業務»
  deriving Repr, DecidableEq

/-- 第二十五項〜第二十七項: ある主体が営む一の業務に関する事実。 -/
@[provision "2/25"]
structure «業務» where
  /-- 業務を営む者の番号。 -/
  «営む者» : Nat
  /-- 業務の区分。 -/
  «区分» : «業務の区分»
  /-- 区分が銀行代理業である場合に、その業務に係る行為。 -/
  «銀行代理業の行為» : «銀行代理行為»
  /-- 区分が第十七項各号に掲げる行為に係る業務である場合に、その業務に係る行為。 -/
  «第十七項の行為» : «電子決済等取扱行為»
  deriving Repr, DecidableEq
attribute [provision "2/25", term "業務を営む者" paraphrase "銀行代理業を営む者" en "person conducting the business"] «銀行法».«業務».«営む者»
attribute [provision "2/25", term "業務の区分" paraphrase "第十条及び第十一条の規定により営む業務" en "category of business"] «銀行法».«業務».«区分»

/-- 第二十五項: 「銀行業務」とは、銀行が第十条及び第十一条の規定により営む業務並びに担保付社債信託法
その他の法律により営む業務並びに当該銀行のために銀行代理業を営む者が営む銀行代理業をいう。
u は銀行 b の銀行業務である。 -/
@[provision "2/25", term "銀行業務" en "banking services"]
def «銀行業務» (w : «関係者») (b : «主体») (u : «業務») : Prop :=
  «銀行» b ∧
  (((u.«区分» = .«第十条又は第十一条の規定により営む業務» ∨
      u.«区分» = .«担保付社債信託法その他の法律により営む業務») ∧ u.«営む者» = b.«番号») ∨
    (u.«区分» = .«銀行代理業» ∧ u.«銀行代理業の行為».«本人» = b.«番号» ∧
      ∃ p ∈ w.«主体», p.«番号» = u.«営む者» ∧ «銀行代理業» w p.«営業» ∧
        u.«銀行代理業の行為» ∈ p.«営業».«代理又は媒介» ∧
        «銀行のために行う第十四項各号の行為» w u.«銀行代理業の行為»))

instance (w : «関係者») (b : «主体») (u : «業務») : Decidable («銀行業務» w b u) := by
  unfold «銀行業務»; infer_instance

/-- 第二十六項: 「電子決済等取扱業務」とは、電子決済等取扱業者が営む第十七項各号に掲げる行為に係る
業務をいう。 -/
@[provision "2/26", term "電子決済等取扱業務" en "electronic payment handling operations"]
def «電子決済等取扱業務» (w : «関係者») (u : «業務») : Prop :=
  u.«区分» = .«第十七項各号に掲げる行為に係る業務» ∧
  ∃ p ∈ w.«主体», p.«番号» = u.«営む者» ∧ «電子決済等取扱業者» w p ∧
    u.«第十七項の行為» ∈ p.«営業».«預金債権の額の増減に係る行為» ∧
    («第十七項第一号の行為» w u.«第十七項の行為» ∨ «電子決済等関連預金媒介業務» w u.«第十七項の行為»)

instance (w : «関係者») (u : «業務») : Decidable («電子決済等取扱業務» w u) := by
  unfold «電子決済等取扱業務»; infer_instance

/-- 第二十七項: 「銀行業務等」とは、銀行業務又は電子決済等取扱業務をいう。 -/
@[provision "2/27", term "銀行業務等" en "banking services, etc."]
def «銀行業務等» (w : «関係者») (u : «業務») : Prop :=
  (∃ b ∈ w.«主体», «銀行業務» w b u) ∨ «電子決済等取扱業務» w u

instance (w : «関係者») (u : «業務») : Decidable («銀行業務等» w u) := by
  unfold «銀行業務等»; infer_instance

/-! ## 第二十八項〜第三十一項 苦情処理手続・紛争解決手続・紛争解決等業務 -/

/-- 第二十八項・第二十九項: 苦情か紛争かの別。 -/
@[provision "2/28"]
inductive «苦情又は紛争の別» where
  /-- 苦情。 -/
  | «苦情»
  /-- 紛争。 -/
  | «紛争»
  deriving Repr, DecidableEq

/-- 第二十八項・第二十九項: 一の苦情又は紛争に関する事実。 -/
@[provision "2/28"]
structure «苦情又は紛争» where
  /-- 苦情又は紛争の別。 -/
  «別» : «苦情又は紛争の別»
  /-- 苦情又は紛争が関する業務。 -/
  «業務» : «業務»
  /-- 第二十九項: 当事者が和解をすることができるものか。紛争である場合に限つて問う。 -/
  «当事者が和解をすることができる» : Bool
  deriving Repr, DecidableEq
attribute [provision "2/28", term "苦情又は紛争の別" paraphrase "銀行業務等に関する苦情" en "whether it is a complaint or a dispute"] «銀行法».«苦情又は紛争».«別»
attribute [provision "2/29", term "当事者が和解をすることができる" en "is one that the parties can settle"] «銀行法».«苦情又は紛争».«当事者が和解をすることができる»

/-- 第二十八項: 銀行業務等関連苦情（銀行業務等に関する苦情をいう。）。 -/
@[provision "2/28", term "銀行業務等関連苦情" en "complaint related to banking services, etc."]
def «銀行業務等関連苦情» (w : «関係者») (x : «苦情又は紛争») : Prop :=
  x.«別» = .«苦情» ∧ «銀行業務等» w x.«業務»

instance (w : «関係者») (x : «苦情又は紛争») : Decidable («銀行業務等関連苦情» w x) := by
  unfold «銀行業務等関連苦情»; infer_instance

/-- 第二十九項: 銀行業務等関連紛争（銀行業務等に関する紛争で当事者が和解をすることができるものをいう。）。 -/
@[provision "2/29", term "銀行業務等関連紛争" en "dispute related to banking services, etc."]
def «銀行業務等関連紛争» (w : «関係者») (x : «苦情又は紛争») : Prop :=
  x.«別» = .«紛争» ∧ «銀行業務等» w x.«業務» ∧ x.«当事者が和解をすることができる»

instance (w : «関係者») (x : «苦情又は紛争») : Decidable («銀行業務等関連紛争» w x) := by
  unfold «銀行業務等関連紛争»; infer_instance

/-- 第二十八項・第二十九項: 手続の内容。 -/
@[provision "2/29"]
inductive «手続の内容» where
  /-- 苦情を処理する。 -/
  | «処理する»
  /-- 訴訟手続によらずに解決を図る。 -/
  | «訴訟手続によらずに解決を図る»
  /-- その他。 -/
  | «その他»
  deriving Repr, DecidableEq

/-- 第二十八項〜第三十一項: 一の手続に関する事実。 -/
@[provision "2/28"]
structure «苦情処理等の手続» where
  /-- 手続の対象である苦情又は紛争。 -/
  «対象» : «苦情又は紛争»
  /-- 手続の内容。 -/
  «内容» : «手続の内容»
  deriving Repr, DecidableEq
attribute [provision "2/28", term "手続の内容" paraphrase "を処理する手続" en "content of the procedure"] «銀行法».«苦情処理等の手続».«内容»

/-- 第二十八項: 「苦情処理手続」とは、銀行業務等関連苦情を処理する手続をいう。 -/
@[provision "2/28", term "苦情処理手続" en "complaint handling procedure"]
def «苦情処理手続» (w : «関係者») (t : «苦情処理等の手続») : Prop :=
  t.«内容» = .«処理する» ∧ «銀行業務等関連苦情» w t.«対象»

instance (w : «関係者») (t : «苦情処理等の手続») : Decidable («苦情処理手続» w t) := by
  unfold «苦情処理手続»; infer_instance

/-- 第二十九項: 「紛争解決手続」とは、銀行業務等関連紛争について訴訟手続によらずに解決を図る手続をいう。 -/
@[provision "2/29", term "紛争解決手続" en "dispute resolution procedure"]
def «紛争解決手続» (w : «関係者») (t : «苦情処理等の手続») : Prop :=
  t.«内容» = .«訴訟手続によらずに解決を図る» ∧ «銀行業務等関連紛争» w t.«対象»

instance (w : «関係者») (t : «苦情処理等の手続») : Decidable («紛争解決手続» w t) := by
  unfold «紛争解決手続»; infer_instance

/-- 第三十項: 「紛争解決等業務」とは、苦情処理手続及び紛争解決手続に係る業務並びにこれに付随する
業務をいう。手続 t に係る業務（これに付随する業務を含む。）が紛争解決等業務である。 -/
@[provision "2/30", term "紛争解決等業務" en "dispute resolution services"]
def «紛争解決等業務» (w : «関係者») (t : «苦情処理等の手続») : Prop :=
  «苦情処理手続» w t ∨ «紛争解決手続» w t

instance (w : «関係者») (t : «苦情処理等の手続») : Decidable («紛争解決等業務» w t) := by
  unfold «紛争解決等業務»; infer_instance

/-- 第三十一項: 紛争解決等業務の種別。 -/
@[provision "2/31", term "紛争解決等業務の種別" en "type of dispute resolution services"]
inductive «紛争解決等業務の種別» where
  /-- 銀行業務に係る紛争解決等業務。 -/
  | «銀行業務»
  /-- 電子決済等取扱業務に係る紛争解決等業務。 -/
  | «電子決済等取扱業務»
  deriving Repr, DecidableEq

/-- 第三十一項: 「紛争解決等業務の種別」とは、紛争解決等業務に係る銀行業務及び電子決済等取扱業務の
種別をいう。手続 t に係る紛争解決等業務が種別 k に属する。 -/
@[provision "2/31"]
def «紛争解決等業務の種別に属する» (w : «関係者») (t : «苦情処理等の手続»)
    (k : «紛争解決等業務の種別») : Prop :=
  «紛争解決等業務» w t ∧
  (k = .«銀行業務» ∧ (∃ b ∈ w.«主体», «銀行業務» w b t.«対象».«業務») ∨
    k = .«電子決済等取扱業務» ∧ «電子決済等取扱業務» w t.«対象».«業務»)

instance (w : «関係者») (t : «苦情処理等の手続») (k : «紛争解決等業務の種別») :
    Decidable («紛争解決等業務の種別に属する» w t k) := by
  unfold «紛争解決等業務の種別に属する»; infer_instance

/-! ## 第三十二項 手続実施基本契約 -/

/-- 第三十二項: 「銀行業関係業者」とは、銀行又は電子決済等取扱業者をいう。 -/
@[provision "2/32", term "銀行業関係業者" en "banking-related business operator"]
def «銀行業関係業者» (w : «関係者») (p : «主体») : Prop :=
  «銀行» p ∨ «電子決済等取扱業者» w p

instance (w : «関係者») (p : «主体») : Decidable («銀行業関係業者» w p) := by
  unfold «銀行業関係業者»; infer_instance

/-- 第三十二項: 一の契約に関する事実。 -/
@[provision "2/32"]
structure «締結される契約» where
  /-- 契約の一方の当事者の番号。 -/
  «一方の当事者» : Nat
  /-- 契約の他方の当事者の番号。 -/
  «他方の当事者» : Nat
  /-- 紛争解決等業務の実施に関する契約であるか。 -/
  «紛争解決等業務の実施に関する» : Bool
  deriving Repr, DecidableEq
attribute [provision "2/32", term "指定紛争解決機関" en "designated dispute resolution organization"] «銀行法».«締結される契約».«一方の当事者»
attribute [provision "2/32", term "銀行業関係業者" en "bank-related business operator"] «銀行法».«締結される契約».«他方の当事者»
attribute [provision "2/32", term "紛争解決等業務の実施に関する契約である" paraphrase "紛争解決等業務の実施に関し" en "is a contract concerning the performance of dispute resolution services"] «銀行法».«締結される契約».«紛争解決等業務の実施に関する»

/-- 第三十二項: 「手続実施基本契約」とは、紛争解決等業務の実施に関し指定紛争解決機関と銀行業関係業者
との間で締結される契約をいう。 -/
@[provision "2/32", term "手続実施基本契約" en "basic contract for implementation of procedures"]
def «手続実施基本契約» (w : «関係者») (c : «締結される契約») : Prop :=
  c.«紛争解決等業務の実施に関する» ∧
  (∃ a ∈ w.«主体», a.«番号» = c.«一方の当事者» ∧ «指定紛争解決機関» a) ∧
  (∃ p ∈ w.«主体», p.«番号» = c.«他方の当事者» ∧ «銀行業関係業者» w p)

instance (w : «関係者») (c : «締結される契約») : Decidable («手続実施基本契約» w c) := by
  unfold «手続実施基本契約»; infer_instance

end «銀行法»
