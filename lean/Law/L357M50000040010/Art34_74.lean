import Horei
import Law.L129AC0000000089.Art141
import Law.L356AC0000000059.Art2
import Law.L356AC0000000059.Art52_73
import Law.L357CO0000000040.Art1

/-! # 銀行法施行規則 第三十四条の七十四（紛争解決委員の利害関係等）

法第五十二条の七十三第三項の紛争解決委員の選任について、第一項は除かれる「当事者と利害関係を有する者」の範囲を、
第二項は同項第三号の「内閣府令で定める者」（消費生活に関する専門的な知識経験を有する者）を、第三項は同項第五号の
「内閣府令で定める者」（前各号に掲げる者に準ずる者）を定める。

読み方（関係による符号化。`Horei.Relation`）:

* 紛争解決委員の候補者（規定の引数 `«者»`）と当事者は人（`Ref «民法».«人»`）、申立ては法第五十二条の七十三の実体
  `«第五十二条の七十三第一項の申立て»` である。第一項の「当事者」（法第五十二条の六十五第二項）は、申立てに係る紛争
  の当事者である業者又は顧客のうち法第五十二条の七十三の `«当事者»` に当たる者とし、候補者がそのいずれかと各号の
  関係にあるかを問う。各号の関係は候補者と当事者の間の事実（第四号は申立てを含む三者の間の事実）として
  `«第三十四条の七十四第一項の事実»`（法第五十二条の七十三の `«第五十二条の七十三の紛争解決手続の事実»` と銀行法
  施行令第一条の `«第一条_親族関係の事実»` を拡張する。）に置く（旧符号化は候補者と各当事者との関係の記録の一覧を
  申立ての記録と並べていた。）。
* 第一号・第二号の現在の親族関係（配偶者を含む。）は、施行令第一条の二人の者の間の民法上の親族関係
  （`«第一条_民法上の親族関係の区分»`、民法第七百二十五条・第七百二十六条の PLACEHOLDER）による。その区分は親等の
  ある親族を血族と姻族に分けないが、民法第七百二十五条により姻族は三親等内に限り親族であるから、四親等の親族は
  血族に限られ、「四親等内の血族、三親等内の姻族」は親等のある親族で親等が四以下であることと同じになる（旧符号化の
  血族・姻族の別と「民法第七百二十五条の親族に当たる」の入力は、この区分に置き換えた。）。「同居の親族」の同居は
  候補者と当事者の間の事実とする。「配偶者であつた者」「これらであつた者」（過去の関係）は、候補者と当事者の間の
  かつての親族関係（施行令第一条の区分）の一覧とし、そのときの同居の有無は現在の同居と同じ一の事実（かつての親族関係を
  引数とする。）で問う。第三号の後見人等、第四号の代理人・
  補佐人（申立てに係る紛争について）、第五号の役務の提供による収入の状況も候補者と当事者の間の事実である。
  後見人等と同居は共有の事実の置き場がないので本条の状況に置く。
* 第四号の銀行業務等関連紛争は法第二条第二十九項の `«銀行業務等関連紛争»` を申立てに係る手続の対象である紛争に
  用いる。第五号の「三年を経過しない」は民法第百四十一条の `«民法».«期間が満了した»`（初日不算入）により判断の日（規則の引数。旧符号化は事実の項目と
  していた。）に判断する。
* 法第五十二条の七十三第三項は「当事者と利害関係を有する」かを候補者と当事者の間の事実
  （`«当事者と利害関係を有する»`）として直接読む（委任の定義がない）。本条第一項の
  `«第三十四条の七十四第一項_当事者と利害関係を有する者»` がその内容を定める（照合の際に付け替える。）。
* 第二項・第三項の資格の事実は候補者の事実として `«第三十四条の七十四の紛争解決委員の資格の事実»`（法第五十二条の
  七十三の `«第五十二条の七十三の紛争解決委員の資格の事実»` を拡張する。）に置く。「通算して五年以上」「通算して
  十年以上」は、法第五十二条の七十三と同じく通算した期間を月数で受け取り、六十月・百二十月以上かで判定する。第三項
  第一号・第二号の職歴は職ごとの期間の一覧（その人だけを記述する記録）で問い（同じ期間に二以上の職にあつたときは
  一の職にだけ数える。）、各号に掲げる職の期間を通算する。消費生活相談（消費者契約法第十三条第三項第五号イ）に
  応ずる業務に従事した期間は月数の入力とする。
* 第二項の `«第三十四条の七十四第二項_内閣府令で定める者»` は法の `«第三項第三号該当»` に、第三項の
  `«第三十四条の七十四第三項_内閣府令で定める者»` は法の `«第三項第五号該当»` に答える（`defines`）。
-/


open Horei «銀行法»

namespace «銀行法施行規則»

instrument "357M50000040010" "357M50000040010_20260930_508M60000002086" "府省令" "銀行法施行規則"

/-! ## 第一項 当事者と利害関係を有する者 -/

/-- 第一項: 当事者と利害関係を有するかの判断に必要な、紛争解決委員の候補者と当事者との間の事実。 -/
@[provision "34_74/1", situation]
structure «第三十四条の七十四第一項の事実» extends «第五十二条の七十三の紛争解決手続の事実»,
    «銀行法施行令».«第一条_親族関係の事実» where
  /-- 第一号: その者が当事者の配偶者であつた者であるか（現在の配偶者であるかは民法上の親族関係による。）。 -/
  «第三十四条の七十四_当事者の配偶者であつた» : («者» : Ref «民法».«人») → («当事者» : Ref «民法».«人») → Bool
  /-- 第二号: その者が当事者と同居しているか（同居の親族）。`none` は現在、`some r` はかつての親族関係 r の
  とき（「これらであつた者」）について問う。 -/
  «第三十四条の七十四_当事者と同居している» : («者» : Ref «民法».«人») → («当事者» : Ref «民法».«人») →
    («かつての親族関係» : Option «民法».«親族の別») → Bool
  /-- 第二号: その者と当事者との間のかつての親族関係の区分（施行令第一条の区分。すべてを挙げる。）。 -/
  «第三十四条の七十四_当事者とのかつての親族関係» :
    («者» : Ref «民法».«人») → («当事者» : Ref «民法».«人») → List «民法».«親族の別»
  /-- 第三号: その者が当事者の後見人、後見監督人、保佐人、保佐監督人、補助人又は補助監督人であるか。 -/
  «第三十四条の七十四_当事者の後見人後見監督人保佐人保佐監督人補助人又は補助監督人である» :
    («者» : Ref «民法».«人») → («当事者» : Ref «民法».«人») → Bool
  /-- 第四号: その者が当該申立てに係る紛争について当事者の代理人若しくは補佐人又はこれらであつた者であるか。 -/
  «第三十四条の七十四_紛争について当事者の代理人若しくは補佐人又はこれらであつた者である» :
    («申立て» : Ref «第五十二条の七十三第一項の申立て») → («者» : Ref «民法».«人») → («当事者» : Ref «民法».«人») →
      Bool
  /-- 第五号: その者が当事者から役務の提供により収入を得ているか。 -/
  «第三十四条の七十四_当事者から役務の提供により収入を得ている» :
    («者» : Ref «民法».«人») → («当事者» : Ref «民法».«人») → Bool
  /-- 第五号: その者が当事者から役務の提供により収入を得ないこととなつた日（収入を得ていて、それを得ないこととなつた
  ときに限る。そうでなければ `none`）。 -/
  «第三十四条の七十四_収入を得ないこととなつた日» :
    («者» : Ref «民法».«人») → («当事者» : Ref «民法».«人») → Option Date
attribute [provision "34_74/1/1", term "配偶者であつた者" en "former spouse of a party"] «銀行法施行規則».«第三十四条の七十四第一項の事実».«第三十四条の七十四_当事者の配偶者であつた»
attribute [provision "34_74/1/2", term "同居" en "living together with the party (now, or at the time of a former kinship relationship)"] «銀行法施行規則».«第三十四条の七十四第一項の事実».«第三十四条の七十四_当事者と同居している»
attribute [provision "34_74/1/2", term "これらであつた者" en "persons who formerly were such (former kinship relationships with a party)"] «銀行法施行規則».«第三十四条の七十四第一項の事実».«第三十四条の七十四_当事者とのかつての親族関係»
attribute [provision "34_74/1/3", term "当事者の後見人、後見監督人、保佐人、保佐監督人、補助人又は補助監督人" en "is a guardian, supervisor of a guardian, curator, supervisor of a curator, assistant or supervisor of an assistant of a party"] «銀行法施行規則».«第三十四条の七十四第一項の事実».«第三十四条の七十四_当事者の後見人後見監督人保佐人保佐監督人補助人又は補助監督人である»
attribute [provision "34_74/1/4", term "当事者の代理人若しくは補佐人又はこれらであつた者" en "is or was an agent or assistant in court of a party in the dispute"] «銀行法施行規則».«第三十四条の七十四第一項の事実».«第三十四条の七十四_紛争について当事者の代理人若しくは補佐人又はこれらであつた者である»
attribute [provision "34_74/1/5", term "当事者から役務の提供により収入を得ている" en "is receiving income from a party for the provision of services"] «銀行法施行規則».«第三十四条の七十四第一項の事実».«第三十四条の七十四_当事者から役務の提供により収入を得ている»
attribute [provision "34_74/1/5", term "得ないこととなつた日" en "date on which the person ceased to receive that income"] «銀行法施行規則».«第三十四条の七十四第一項の事実».«第三十四条の七十四_収入を得ないこととなつた日»

/-- 第一号: 当事者の配偶者又は配偶者であつた者。 -/
@[provision "34_74/1/1", term "当事者の配偶者又は配偶者であつた者" en "a spouse or former spouse of a party"]
def «第三十四条の七十四第一項第一号» (w : «第三十四条の七十四第一項の事実») («者» «当事者» : Ref «民法».«人») : Prop :=
  «銀行法施行令».«第一条_民法上の親族関係の区分» w.«to第一条_親族関係の事実» «者» «当事者» = some .«配偶者» ∨
  w.«第三十四条の七十四_当事者の配偶者であつた» «者» «当事者» = true

instance (w : «第三十四条の七十四第一項の事実») (m q : Ref «民法».«人») :
    Decidable («第三十四条の七十四第一項第一号» w m q) := by
  unfold «第三十四条の七十四第一項第一号»; infer_instance

/-- 第二号: 親族関係の区分が四親等内の血族又は三親等内の姻族に当たる（姻族は三親等内に限り親族であるから、親等の
ある親族で親等が四以下であること）。 -/
@[provision "34_74/1/2", term "四親等内の血族、三親等内の姻族" en "a relative by blood within the fourth degree or by affinity within the third degree"]
def «第三十四条の七十四第一項第二号の四親等内の血族又は三親等内の姻族» (k : Option «民法».«親族の別») :
    Prop :=
  match k with
  | some (.«親等のある親族» n) => n ≤ 4
  | _ => False

instance (k : Option «民法».«親族の別») :
    Decidable («第三十四条の七十四第一項第二号の四親等内の血族又は三親等内の姻族» k) := by
  unfold «第三十四条の七十四第一項第二号の四親等内の血族又は三親等内の姻族»; split <;> infer_instance

/-- 第二号: その者と当事者との親族関係の区分 k（現在のもの、又はかつての親族関係 r のときのもの）と、そのときの同居の
有無（本条の事実）が、四親等内の血族、三親等内の姻族又は同居の親族に当たる。 -/
@[provision "34_74/1/2", term "四親等内の血族、三親等内の姻族若しくは同居の親族" en "a relative by blood within the fourth degree, by affinity within the third degree, or a relative living together"]
def «第三十四条の七十四第一項第二号の親族関係» (w : «第三十四条の七十四第一項の事実») («者» «当事者» : Ref «民法».«人»)
    (k : Option «民法».«親族の別») (r : Option «民法».«親族の別») : Prop :=
  «第三十四条の七十四第一項第二号の四親等内の血族又は三親等内の姻族» k ∨
  (w.«第三十四条の七十四_当事者と同居している» «者» «当事者» r = true ∧ k ≠ none)

instance (w : «第三十四条の七十四第一項の事実») (m q : Ref «民法».«人») (k : Option «民法».«親族の別»)
    (r : Option «民法».«親族の別») :
    Decidable («第三十四条の七十四第一項第二号の親族関係» w m q k r) := by
  unfold «第三十四条の七十四第一項第二号の親族関係»; infer_instance

/-- 第二号: 当事者の四親等内の血族、三親等内の姻族若しくは同居の親族又はこれらであつた者。 -/
@[provision "34_74/1/2", term "当事者の四親等内の血族、三親等内の姻族若しくは同居の親族又はこれらであつた者" en "a relative of a party by blood within the fourth degree, by affinity within the third degree or living together, or a person who formerly was such"]
def «第三十四条の七十四第一項第二号» (w : «第三十四条の七十四第一項の事実») («者» «当事者» : Ref «民法».«人») : Prop :=
  «第三十四条の七十四第一項第二号の親族関係» w «者» «当事者»
    («銀行法施行令».«第一条_民法上の親族関係の区分» w.«to第一条_親族関係の事実» «者» «当事者») none ∨
  ∃ k ∈ w.«第三十四条の七十四_当事者とのかつての親族関係» «者» «当事者»,
    «第三十四条の七十四第一項第二号の親族関係» w «者» «当事者» (some k) (some k)

instance (w : «第三十四条の七十四第一項の事実») (m q : Ref «民法».«人») :
    Decidable («第三十四条の七十四第一項第二号» w m q) := by
  unfold «第三十四条の七十四第一項第二号»; infer_instance

/-- 第三号: 当事者の後見人、後見監督人、保佐人、保佐監督人、補助人又は補助監督人。 -/
@[provision "34_74/1/3", term "当事者の後見人、後見監督人、保佐人、保佐監督人、補助人又は補助監督人" en "a guardian, supervisor of a guardian, curator, supervisor of a curator, assistant or supervisor of an assistant of a party"]
def «第三十四条の七十四第一項第三号» (w : «第三十四条の七十四第一項の事実») («者» «当事者» : Ref «民法».«人») : Prop :=
  w.«第三十四条の七十四_当事者の後見人後見監督人保佐人保佐監督人補助人又は補助監督人である» «者» «当事者» = true

instance (w : «第三十四条の七十四第一項の事実») (m q : Ref «民法».«人») :
    Decidable («第三十四条の七十四第一項第三号» w m q) := by
  unfold «第三十四条の七十四第一項第三号»; infer_instance

/-- 第四号: 当該申立てに係る銀行業務等関連紛争（法第二条第二十九項）について当事者の代理人若しくは補佐人又は
これらであつた者。 -/
@[provision "34_74/1/4", term "当該申立てに係る銀行業務等関連紛争（法第二条第二十九項に規定する銀行業務等関連紛争をいう。次条において同じ。）について当事者の代理人若しくは補佐人又はこれらであつた者" en "an agent or assistant in court of a party, or a person who formerly was such, in the bank-related dispute concerning the petition"]
def «第三十四条の七十四第一項第四号» (w : «第三十四条の七十四第一項の事実»)
    («申立て» : Ref «第五十二条の七十三第一項の申立て») («者» «当事者» : Ref «民法».«人») : Prop :=
  «銀行業務等関連紛争» w.«to紛争解決等業務の事実» (w.«手続の対象» («申立てに係る手続» w.«to第五十二条の七十三の紛争解決手続の事実» «申立て»)) ∧
  w.«第三十四条の七十四_紛争について当事者の代理人若しくは補佐人又はこれらであつた者である» «申立て» «者» «当事者» =
    true

instance (w : «第三十四条の七十四第一項の事実») (a : Ref «第五十二条の七十三第一項の申立て») (m q : Ref «民法».«人») :
    Decidable («第三十四条の七十四第一項第四号» w a m q) := by
  unfold «第三十四条の七十四第一項第四号»; infer_instance

/-- 第五号: 収入を得ないこととなつた日から経過しない年数（三年）。 -/
@[provision "34_74/1/5", term "三年" en "three years"]
def «第三十四条の七十四第一項第五号の年数» : Nat := 3

/-- 第五号: 当事者から役務の提供により収入を得ている者又は得ないこととなつた日から三年を経過しない者。 -/
@[provision "34_74/1/5", term "当事者から役務の提供により収入を得ている者又は得ないこととなつた日から三年を経過しない者" en "a person receiving income from a party for the provision of services, or one for whom three years have not elapsed since ceasing to receive it"]
def «第三十四条の七十四第一項第五号» («判断の日» : Date) (w : «第三十四条の七十四第一項の事実»)
    («者» «当事者» : Ref «民法».«人») : Prop :=
  w.«第三十四条の七十四_当事者から役務の提供により収入を得ている» «者» «当事者» = true ∨
  match w.«第三十四条の七十四_収入を得ないこととなつた日» «者» «当事者» with
  | some d =>
    ¬ «民法».«期間が満了した»
      { «期間» := .years «第三十四条の七十四第一項第五号の年数», «期間の初日» := d, «午前零時から始まる» := false } «判断の日»
  | none => False

instance (d : Date) (w : «第三十四条の七十四第一項の事実») (m q : Ref «民法».«人») :
    Decidable («第三十四条の七十四第一項第五号» d w m q) := by
  unfold «第三十四条の七十四第一項第五号»; split <;> infer_instance

/-- 第一項: 候補者と当事者との関係が第一号から第五号までのいずれかに該当する。 -/
@[provision "34_74/1", term "次に掲げる者のいずれかに該当する者" en "a person falling under any of the following"]
def «第三十四条の七十四第一項_各号のいずれかに該当する関係» («判断の日» : Date) (w : «第三十四条の七十四第一項の事実»)
    («申立て» : Ref «第五十二条の七十三第一項の申立て») («者» «当事者» : Ref «民法».«人») : Prop :=
  «第三十四条の七十四第一項第一号» w «者» «当事者» ∨ «第三十四条の七十四第一項第二号» w «者» «当事者» ∨
  «第三十四条の七十四第一項第三号» w «者» «当事者» ∨ «第三十四条の七十四第一項第四号» w «申立て» «者» «当事者» ∨
  «第三十四条の七十四第一項第五号» «判断の日» w «者» «当事者»

instance (d : Date) (w : «第三十四条の七十四第一項の事実») (a : Ref «第五十二条の七十三第一項の申立て»)
    (m q : Ref «民法».«人») : Decidable («第三十四条の七十四第一項_各号のいずれかに該当する関係» d w a m q) := by
  unfold «第三十四条の七十四第一項_各号のいずれかに該当する関係»; infer_instance

/-- 第一項: 法第五十二条の七十三第三項に規定する同条第一項の申立てに係る法第五十二条の六十五第二項に規定する当事者
（以下この項において単に「当事者」という。）: 法第五十二条の七十三の `«当事者»`（その申立ての紛争の当事者である業者又は
顧客のうち、申立先の機関について法第五十二条の六十五第二項の当事者に当たる者）である。 -/
@[provision "34_74/1", term "法第五十二条の七十三第三項に規定する同条第一項の申立てに係る法第五十二条の六十五第二項に規定する当事者（以下この項において単に「当事者」という" en "a party (under Article 52-65(2) of the Act) to the petition under Article 52-73(1) of the Act referred to in Article 52-73(3) (hereinafter simply a \"party\" in this paragraph)"]
def «第三十四条の七十四第一項の当事者» (w : «第三十四条の七十四第一項の事実»)
    («申立て» : Ref «第五十二条の七十三第一項の申立て») («者» : Ref «民法».«人») : Prop :=
  «当事者» w.«to第五十二条の七十三の紛争解決手続の事実» «申立て» «者»

instance (w : «第三十四条の七十四第一項の事実») (a : Ref «第五十二条の七十三第一項の申立て») (m : Ref «民法».«人») :
    Decidable («第三十四条の七十四第一項の当事者» w a m) := by
  unfold «第三十四条の七十四第一項の当事者»; infer_instance

/-- 第一項: 法第五十二条の七十三第三項に規定する同条第一項の申立てに係る当事者（法第五十二条の六十五第二項）と
利害関係を有する者とは、次に掲げる者のいずれかに該当する者とする。申立てに係る紛争の当事者である業者又は顧客の
うち当事者に当たる者のいずれかと、その者が各号のいずれかの関係にある。 -/
@[provision "34_74/1", term "法第五十二条の七十三第三項に規定する同条第一項の申立てに係る法第五十二条の六十五第二項に規定する当事者（以下この項において単に「当事者」という。）と利害関係を有する者とは、次に掲げる者のいずれかに該当する者とする" en "a person having an interest in a party (under Article 52-65(2) of the Act) to the petition under Article 52-73(1) of the Act, referred to in Article 52-73(3), is a person falling under any of the following"]
def «第三十四条の七十四第一項_当事者と利害関係を有する者» («判断の日» : Date) (w : «第三十四条の七十四第一項の事実»)
    («申立て» : Ref «第五十二条の七十三第一項の申立て») («者» : Ref «民法».«人») : Prop :=
  ∃ q ∈ [w.«第五十二条の七十三_紛争の当事者である業者» «申立て», w.«第五十二条の七十三_紛争の当事者である顧客» «申立て»],
    «第三十四条の七十四第一項の当事者» w «申立て» q ∧
    «第三十四条の七十四第一項_各号のいずれかに該当する関係» «判断の日» w «申立て» «者» q

instance (d : Date) (w : «第三十四条の七十四第一項の事実») (a : Ref «第五十二条の七十三第一項の申立て»)
    (m : Ref «民法».«人») : Decidable («第三十四条の七十四第一項_当事者と利害関係を有する者» d w a m) := by
  unfold «第三十四条の七十四第一項_当事者と利害関係を有する者»; infer_instance

/-! ## 第二項・第三項の事実 -/

/-- 第二項各号: 消費生活に関する資格。 -/
@[provision "34_74/2", term "次に掲げるいずれかの資格" en "any of the following qualifications"]
inductive «第三十四条の七十四_消費生活に関する資格» where
  /-- 第一号: 独立行政法人国民生活センターが付与する消費生活専門相談員の資格。 -/
  | «消費生活専門相談員»
  /-- 第二号: 一般財団法人日本産業協会が付与する消費生活アドバイザーの資格。 -/
  | «消費生活アドバイザー»
  /-- 第三号: 一般財団法人日本消費者協会が付与する消費生活コンサルタントの資格。 -/
  | «消費生活コンサルタント»
  deriving Repr, DecidableEq
attribute [provision "34_74/2/1", term "消費生活専門相談員の資格" en "qualification of consumer affairs consultant"] «銀行法施行規則».«第三十四条の七十四_消費生活に関する資格».«消費生活専門相談員»
attribute [provision "34_74/2/2", term "消費生活アドバイザーの資格" en "qualification of consumer affairs adviser"] «銀行法施行規則».«第三十四条の七十四_消費生活に関する資格».«消費生活アドバイザー»
attribute [provision "34_74/2/3", term "消費生活コンサルタントの資格" en "qualification of consumer affairs consultant (Japan Consumers' Association)"] «銀行法施行規則».«第三十四条の七十四_消費生活に関する資格».«消費生活コンサルタント»

/-- 第三項第一号・第二号: 職の別。 -/
@[provision "34_74/3/1", term "職" en "position"]
inductive «第三十四条の七十四_職» where
  /-- 第一号イ: 判事。 -/
  | «判事»
  /-- 第一号ロ: 判事補。 -/
  | «判事補»
  /-- 第一号ハ: 検事。 -/
  | «検事»
  /-- 第一号ニ: 弁護士。 -/
  | «弁護士»
  /-- 第一号ホ: 学校教育法による大学の学部、専攻科又は大学院の法律学に属する科目の教授又は准教授。 -/
  | «法律学の教授又は准教授»
  /-- 第二号イ: 公認会計士。 -/
  | «公認会計士»
  /-- 第二号ロ: 税理士。 -/
  | «税理士»
  /-- 第二号ハ: 学校教育法による大学の学部、専攻科又は大学院の経済学又は商学に属する科目の教授又は准教授。 -/
  | «経済学又は商学の教授又は准教授»
  deriving Repr, DecidableEq
attribute [provision "34_74/3/1/1", term "判事" en "judge"] «銀行法施行規則».«第三十四条の七十四_職».«判事»
attribute [provision "34_74/3/1/2", term "判事補" en "assistant judge"] «銀行法施行規則».«第三十四条の七十四_職».«判事補»
attribute [provision "34_74/3/1/3", term "検事" en "public prosecutor"] «銀行法施行規則».«第三十四条の七十四_職».«検事»
attribute [provision "34_74/3/1/4", term "弁護士" en "attorney"] «銀行法施行規則».«第三十四条の七十四_職».«弁護士»
attribute [provision "34_74/3/1/5", term "学校教育法（昭和二十二年法律第二十六号）による大学の学部、専攻科又は大学院の法律学に属する科目の教授又は准教授" en "professor or associate professor of law at a university faculty, graduate course or graduate school under the School Education Act"] «銀行法施行規則».«第三十四条の七十四_職».«法律学の教授又は准教授»
attribute [provision "34_74/3/2/1", term "公認会計士" en "certified public accountant"] «銀行法施行規則».«第三十四条の七十四_職».«公認会計士»
attribute [provision "34_74/3/2/2", term "税理士" en "certified public tax accountant"] «銀行法施行規則».«第三十四条の七十四_職».«税理士»
attribute [provision "34_74/3/2/3", term "学校教育法による大学の学部、専攻科又は大学院の経済学又は商学に属する科目の教授又は准教授" en "professor or associate professor of economics or commerce at a university faculty, graduate course or graduate school under the School Education Act"] «銀行法施行規則».«第三十四条の七十四_職».«経済学又は商学の教授又は准教授»

/-- 第三項第一号・第二号: 一の職にあつた期間（その人の職歴の一項目）。 -/
@[provision "34_74/3/1", term "次に掲げる職の一又は二以上にあつて" en "having held one or more of the following positions"]
structure «第三十四条の七十四_職歴» where
  /-- 職。 -/
  «第三十四条の七十四_職歴の職» : «第三十四条の七十四_職»
  /-- その職にあつた期間（月数。同じ期間に二以上の職にあつたときは、一の職歴にだけ数える。）。 -/
  «第三十四条の七十四_職にあつた期間の月数» : Nat
  deriving Repr, DecidableEq
attribute [provision "34_74/3/1", term "職" en "position"] «銀行法施行規則».«第三十四条の七十四_職歴».«第三十四条の七十四_職歴の職»
attribute [provision "34_74/3/1", term "その年数" en "the length of time in the position (in months)"] «銀行法施行規則».«第三十四条の七十四_職歴».«第三十四条の七十四_職にあつた期間の月数»

/-- 第二項・第三項の判断に必要な、紛争解決委員の候補者（人）の資格に関する事実。 -/
@[provision "34_74", situation]
structure «第三十四条の七十四の紛争解決委員の資格の事実» extends «第五十二条の七十三の紛争解決委員の資格の事実» where
  /-- 第二項: その者が有する消費生活に関する資格。 -/
  «第三十四条の七十四_有する消費生活に関する資格» : Ref «民法».«人» → List «第三十四条の七十四_消費生活に関する資格»
  /-- 第二項: その者が消費生活相談（消費者契約法第十三条第三項第五号イに規定する消費生活相談）に応ずる業務に
  従事した期間の通算（月数）。 -/
  «第三十四条の七十四_消費生活相談に応ずる業務に従事した期間の月数» : Ref «民法».«人» → Nat
  /-- 第三項第一号・第二号: その者の職歴（すべてを挙げる。）。 -/
  «第三十四条の七十四_職歴の一覧» : Ref «民法».«人» → List «第三十四条の七十四_職歴»
  /-- 第三項第三号: その者が銀行業務等関連苦情を処理する業務又は銀行業務等関連苦情の処理に関する業務を行う法人に
  おいて、顧客の保護を図るため必要な調査、指導、勧告、規則の制定その他の業務に従事した期間の通算（月数）。 -/
  «第三十四条の七十四_苦情処理に関する業務を行う法人において顧客保護の業務に従事した期間の月数» :
    Ref «民法».«人» → Nat
  /-- 第三項第四号: 金融庁長官がその者を前三号に掲げる者のいずれかに該当する者と同等以上の知識及び経験を有すると
  認めたか。 -/
  «第三十四条の七十四_金融庁長官が同等以上の知識及び経験を有すると認めた» : Ref «民法».«人» → Bool
attribute [provision "34_74/2", term "次に掲げるいずれかの資格を有し" en "holds any of the following qualifications"] «銀行法施行規則».«第三十四条の七十四の紛争解決委員の資格の事実».«第三十四条の七十四_有する消費生活に関する資格»
attribute [provision "34_74/2", term "消費生活相談（消費者契約法（平成十二年法律第六十一号）第十三条第三項第五号イに規定する消費生活相談をいう。）に応ずる業務に従事した期間" en "period of engagement in work responding to consumer affairs consultation (as defined in Article 13(3)(v)(a) of the Consumer Contract Act)"] «銀行法施行規則».«第三十四条の七十四の紛争解決委員の資格の事実».«第三十四条の七十四_消費生活相談に応ずる業務に従事した期間の月数»
attribute [provision "34_74/3/1", term "次に掲げる職の一又は二以上にあつて" en "positions held"] «銀行法施行規則».«第三十四条の七十四の紛争解決委員の資格の事実».«第三十四条の七十四_職歴の一覧»
attribute [provision "34_74/3/3", term "銀行業務等関連苦情を処理する業務又は銀行業務等関連苦情の処理に関する業務を行う法人において、顧客の保護を図るため必要な調査、指導、勧告、規則の制定その他の業務に従事した期間" en "period of engagement in investigation, guidance, recommendations, rulemaking and other work necessary for customer protection"] «銀行法施行規則».«第三十四条の七十四の紛争解決委員の資格の事実».«第三十四条の七十四_苦情処理に関する業務を行う法人において顧客保護の業務に従事した期間の月数»
attribute [provision "34_74/3/4", term "金融庁長官が前三号に掲げる者のいずれかに該当する者と同等以上の知識及び経験を有すると認めた" actor "金融庁長官" en "has been recognized by the Commissioner as having knowledge and experience equal to or greater than a person under any of the preceding three items"] «銀行法施行規則».«第三十四条の七十四の紛争解決委員の資格の事実».«第三十四条の七十四_金融庁長官が同等以上の知識及び経験を有すると認めた»

/-! ## 第二項 消費生活に関する専門的な知識経験を有する者 -/

/-- 第一号: 独立行政法人国民生活センターが付与する消費生活専門相談員の資格を有する。 -/
@[provision "34_74/2/1", term "独立行政法人国民生活センターが付与する消費生活専門相談員の資格" en "the consumer affairs consultant qualification granted by the National Consumer Affairs Center of Japan"]
def «第三十四条の七十四第二項第一号» (w : «第三十四条の七十四の紛争解決委員の資格の事実») («者» : Ref «民法».«人») :
    Prop :=
  .«消費生活専門相談員» ∈ w.«第三十四条の七十四_有する消費生活に関する資格» «者»

instance (w : «第三十四条の七十四の紛争解決委員の資格の事実») (m : Ref «民法».«人») :
    Decidable («第三十四条の七十四第二項第一号» w m) := by
  unfold «第三十四条の七十四第二項第一号»; infer_instance

/-- 第二号: 一般財団法人日本産業協会が付与する消費生活アドバイザーの資格を有する。 -/
@[provision "34_74/2/2", term "一般財団法人日本産業協会が付与する消費生活アドバイザーの資格" en "the consumer affairs adviser qualification granted by the Japan Industrial Association"]
def «第三十四条の七十四第二項第二号» (w : «第三十四条の七十四の紛争解決委員の資格の事実») («者» : Ref «民法».«人») :
    Prop :=
  .«消費生活アドバイザー» ∈ w.«第三十四条の七十四_有する消費生活に関する資格» «者»

instance (w : «第三十四条の七十四の紛争解決委員の資格の事実») (m : Ref «民法».«人») :
    Decidable («第三十四条の七十四第二項第二号» w m) := by
  unfold «第三十四条の七十四第二項第二号»; infer_instance

/-- 第三号: 一般財団法人日本消費者協会が付与する消費生活コンサルタントの資格を有する。 -/
@[provision "34_74/2/3", term "一般財団法人日本消費者協会が付与する消費生活コンサルタントの資格" en "the consumer affairs consultant qualification granted by the Japan Consumers' Association"]
def «第三十四条の七十四第二項第三号» (w : «第三十四条の七十四の紛争解決委員の資格の事実») («者» : Ref «民法».«人») :
    Prop :=
  .«消費生活コンサルタント» ∈ w.«第三十四条の七十四_有する消費生活に関する資格» «者»

instance (w : «第三十四条の七十四の紛争解決委員の資格の事実») (m : Ref «民法».«人») :
    Decidable («第三十四条の七十四第二項第三号» w m) := by
  unfold «第三十四条の七十四第二項第三号»; infer_instance

/-- 第二項: 消費生活相談に応ずる業務に従事した期間（通算して五年＝六十月）。 -/
@[provision "34_74/2", term "五年" en "five years (60 months)"]
def «第三十四条の七十四第二項の期間の月数» : Nat := 60

/-- 第二項: 法第五十二条の七十三第三項第三号に規定する内閣府令で定める者は、次に掲げるいずれかの資格を有し、
かつ、消費生活相談（消費者契約法第十三条第三項第五号イ）に応ずる業務に従事した期間が通算して五年以上である者
とする。 -/
@[provision "34_74/2", term "法第五十二条の七十三第三項第三号に規定する内閣府令で定める者は、次に掲げるいずれかの資格を有し、かつ、消費生活相談（消費者契約法（平成十二年法律第六十一号）第十三条第三項第五号イに規定する消費生活相談をいう。）に応ずる業務に従事した期間が通算して五年以上である者とする"
    en "the persons specified by Cabinet Office Order under Article 52-73(3)(iii) of the Act are those who hold any of the following qualifications and have engaged in work responding to consumer affairs consultation for five years or more in total", defines «銀行法».«第三項第三号該当»]
def «第三十四条の七十四第二項_内閣府令で定める者» (w : «第三十四条の七十四の紛争解決委員の資格の事実»)
    («者» : Ref «民法».«人») : Prop :=
  («第三十四条の七十四第二項第一号» w «者» ∨ «第三十四条の七十四第二項第二号» w «者» ∨
    «第三十四条の七十四第二項第三号» w «者») ∧
  «第三十四条の七十四第二項の期間の月数» ≤ w.«第三十四条の七十四_消費生活相談に応ずる業務に従事した期間の月数» «者»

instance (w : «第三十四条の七十四の紛争解決委員の資格の事実») (m : Ref «民法».«人») :
    Decidable («第三十四条の七十四第二項_内閣府令で定める者» w m) := by
  unfold «第三十四条の七十四第二項_内閣府令で定める者»; infer_instance

/-! ## 第三項 前各号に掲げる者に準ずる者 -/

/-- 第一号: 第一号イからホまでに掲げる職である。 -/
@[provision "34_74/3/1", term "次に掲げる職" en "the following positions"]
def «第三十四条の七十四第三項第一号に掲げる職» (k : «第三十四条の七十四_職») : Prop :=
  k = .«判事» ∨ k = .«判事補» ∨ k = .«検事» ∨ k = .«弁護士» ∨ k = .«法律学の教授又は准教授»

instance (k : «第三十四条の七十四_職») : Decidable («第三十四条の七十四第三項第一号に掲げる職» k) := by
  unfold «第三十四条の七十四第三項第一号に掲げる職»; infer_instance

/-- 第二号: 第二号イからハまでに掲げる職である。 -/
@[provision "34_74/3/2", term "次に掲げる職" en "the following positions"]
def «第三十四条の七十四第三項第二号に掲げる職» (k : «第三十四条の七十四_職») : Prop :=
  k = .«公認会計士» ∨ k = .«税理士» ∨ k = .«経済学又は商学の教授又は准教授»

instance (k : «第三十四条の七十四_職») : Decidable («第三十四条の七十四第三項第二号に掲げる職» k) := by
  unfold «第三十四条の七十四第三項第二号に掲げる職»; infer_instance

/-- 第一号・第二号: 通算して五年（六十月）。 -/
@[provision "34_74/3/1", term "五年" en "five years (60 months)"]
def «第三十四条の七十四第三項第一号及び第二号の期間の月数» : Nat := 60

/-- 第三号: 通算して十年（百二十月）。 -/
@[provision "34_74/3/3", term "十年" en "ten years (120 months)"]
def «第三十四条の七十四第三項第三号の期間の月数» : Nat := 120

/-- 第一号: 第一号に掲げる職にあつた期間の通算（月数）。 -/
@[provision "34_74/3/1", term "その年数が通算して" en "those periods added together"]
def «第三十四条の七十四第三項第一号の職にあつた月数» (w : «第三十四条の七十四の紛争解決委員の資格の事実»)
    («者» : Ref «民法».«人») : Nat :=
  (((w.«第三十四条の七十四_職歴の一覧» «者»).filter
    (fun h => decide («第三十四条の七十四第三項第一号に掲げる職» h.«第三十四条の七十四_職歴の職»))).map
    (fun h => h.«第三十四条の七十四_職にあつた期間の月数»)).sum

/-- 第二号: 第二号に掲げる職にあつた期間の通算（月数）。 -/
@[provision "34_74/3/2", term "その年数が通算して" en "those periods added together"]
def «第三十四条の七十四第三項第二号の職にあつた月数» (w : «第三十四条の七十四の紛争解決委員の資格の事実»)
    («者» : Ref «民法».«人») : Nat :=
  (((w.«第三十四条の七十四_職歴の一覧» «者»).filter
    (fun h => decide («第三十四条の七十四第三項第二号に掲げる職» h.«第三十四条の七十四_職歴の職»))).map
    (fun h => h.«第三十四条の七十四_職にあつた期間の月数»)).sum

/-- 第一号: 判事、判事補、検事、弁護士又は法律学の教授若しくは准教授の職の一又は二以上にあつてその年数が通算して
五年以上である者。 -/
@[provision "34_74/3/1", term "次に掲げる職の一又は二以上にあつてその年数が通算して五年以上である者" en "a person who has held one or more of the following positions for five years or more in total"]
def «第三十四条の七十四第三項第一号» (w : «第三十四条の七十四の紛争解決委員の資格の事実») («者» : Ref «民法».«人») :
    Prop :=
  «第三十四条の七十四第三項第一号及び第二号の期間の月数» ≤ «第三十四条の七十四第三項第一号の職にあつた月数» w «者»

instance (w : «第三十四条の七十四の紛争解決委員の資格の事実») (m : Ref «民法».«人») :
    Decidable («第三十四条の七十四第三項第一号» w m) := by
  unfold «第三十四条の七十四第三項第一号»; infer_instance

/-- 第二号: 公認会計士、税理士又は経済学若しくは商学の教授若しくは准教授の職の一又は二以上にあつてその年数が
通算して五年以上である者。 -/
@[provision "34_74/3/2", term "次に掲げる職の一又は二以上にあつてその年数が通算して五年以上である者" en "a person who has held one or more of the following positions for five years or more in total"]
def «第三十四条の七十四第三項第二号» (w : «第三十四条の七十四の紛争解決委員の資格の事実») («者» : Ref «民法».«人») :
    Prop :=
  «第三十四条の七十四第三項第一号及び第二号の期間の月数» ≤ «第三十四条の七十四第三項第二号の職にあつた月数» w «者»

instance (w : «第三十四条の七十四の紛争解決委員の資格の事実») (m : Ref «民法».«人») :
    Decidable («第三十四条の七十四第三項第二号» w m) := by
  unfold «第三十四条の七十四第三項第二号»; infer_instance

/-- 第三号: 銀行業務等関連苦情を処理する業務又は銀行業務等関連苦情の処理に関する業務を行う法人において、顧客の
保護を図るため必要な調査、指導、勧告、規則の制定その他の業務に従事した期間が通算して十年以上である者。 -/
@[provision "34_74/3/3", term "銀行業務等関連苦情を処理する業務又は銀行業務等関連苦情の処理に関する業務を行う法人において、顧客の保護を図るため必要な調査、指導、勧告、規則の制定その他の業務に従事した期間が通算して十年以上である者" en "a person who has engaged for ten years or more in total in investigation, guidance, recommendations, rulemaking and other work necessary for customer protection at a juridical person handling bank-related complaints"]
def «第三十四条の七十四第三項第三号» (w : «第三十四条の七十四の紛争解決委員の資格の事実») («者» : Ref «民法».«人») :
    Prop :=
  «第三十四条の七十四第三項第三号の期間の月数» ≤
    w.«第三十四条の七十四_苦情処理に関する業務を行う法人において顧客保護の業務に従事した期間の月数» «者»

instance (w : «第三十四条の七十四の紛争解決委員の資格の事実») (m : Ref «民法».«人») :
    Decidable («第三十四条の七十四第三項第三号» w m) := by
  unfold «第三十四条の七十四第三項第三号»; infer_instance

/-- 第四号: 金融庁長官が前三号に掲げる者のいずれかに該当する者と同等以上の知識及び経験を有すると認めた者。 -/
@[provision "34_74/3/4", term "金融庁長官が前三号に掲げる者のいずれかに該当する者と同等以上の知識及び経験を有すると認めた者" actor "金融庁長官" en "a person whom the Commissioner has recognized as having knowledge and experience equal to or greater than a person under any of the preceding three items"]
def «第三十四条の七十四第三項第四号» (w : «第三十四条の七十四の紛争解決委員の資格の事実») («者» : Ref «民法».«人») :
    Prop :=
  w.«第三十四条の七十四_金融庁長官が同等以上の知識及び経験を有すると認めた» «者» = true

instance (w : «第三十四条の七十四の紛争解決委員の資格の事実») (m : Ref «民法».«人») :
    Decidable («第三十四条の七十四第三項第四号» w m) := by
  unfold «第三十四条の七十四第三項第四号»; infer_instance

/-- 第三項: 法第五十二条の七十三第三項第五号に規定する内閣府令で定める者は、次に掲げる者とする。 -/
@[provision "34_74/3", term "法第五十二条の七十三第三項第五号に規定する内閣府令で定める者は、次に掲げる者とする"
    en "the persons specified by Cabinet Office Order under Article 52-73(3)(v) of the Act are the following", defines «銀行法».«第三項第五号該当»]
def «第三十四条の七十四第三項_内閣府令で定める者» (w : «第三十四条の七十四の紛争解決委員の資格の事実»)
    («者» : Ref «民法».«人») : Prop :=
  «第三十四条の七十四第三項第一号» w «者» ∨ «第三十四条の七十四第三項第二号» w «者» ∨
  «第三十四条の七十四第三項第三号» w «者» ∨ «第三十四条の七十四第三項第四号» w «者»

instance (w : «第三十四条の七十四の紛争解決委員の資格の事実») (m : Ref «民法».«人») :
    Decidable («第三十四条の七十四第三項_内閣府令で定める者» w m) := by
  unfold «第三十四条の七十四第三項_内閣府令で定める者»; infer_instance

end «銀行法施行規則»
