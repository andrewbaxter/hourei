import Horei
import Law.L129AC0000000089.Persons
import Law.L323AC0000000120.Organs
import Law.L336AC0000000159.Art15
import Law.L336AC0000000159.Art48

/-!
# 割賦販売法 第十八条の六（承継） — 事業の全部の譲渡・合併・分割による許可割賦販売業者の地位の承継と、承継の届出

* 第一項: 許可割賦販売業者の事業の全部の譲渡、合併又は事業の全部を承継させる分割があつたときは、事業の全部を
  譲り受けた法人、合併後存続し若しくは合併により設立した法人又は分割により事業の全部を承継した法人は、その
  地位を承継する。ただし、その法人が第十五条第一項第二号又は第六号から第八号までのいずれかに該当するときは、
  この限りでない（譲渡、合併又は分割の日に判断する。）。
* 第二項: 承継した者は、遅滞なく、その事実を証する書面を添附して、経済産業大臣に届け出なければならない
  （遅滞なく届け出たかは判断を要する事項として入力。）。

関係による符号化（`Horei.Relation`）:

* 承継させた許可割賦販売業者と承継した法人はいずれも人（`Ref «民法».«人»`）である。許可割賦販売業者であるかは
  第十五条の `«許可割賦販売業者»`（第十一条の許可を受けた者）、法人であるかは `«民法».«法人»`、ただし書の各号は
  第十五条の `«第十五条».«第一項第二号»` 等をその法人について呼ぶ。参照符号化の `«事実»` の記録（承継させた者の
  `«前払式割賦販売業者»` の記録と承継した法人の `«第十五条».«状況»` を含む。）は廃し、状況 `«第十八条の六の事実»`
  （第十五条の `«第十五条の事実»` と第四十八条の `«第四十八条の権限の事実»` を拡張する。）と人の事実になった。
* 事業の全部の譲渡、合併又は分割は実体（`«第十八条の六の譲渡等»`）であり、許可割賦販売業者と承継した法人の間の
  事実 `«譲渡合併又は分割»` がそれを挙げる（同じ二者の間に複数ありうる。）。原因（譲渡・合併・分割と、分割が事業の
  全部を承継させるものか）、その日、第二項の届出（届出の日、遅滞なくされたか、書面の添附）はその実体の事実とする。
* 状況は譲渡、合併又は分割の時の世界であり、承継させた者が許可割賦販売業者であるかと、承継した法人がただし書の
  各号に該当するかを同じ状況で問う。第十五条第一項第二号の「政令で定める金額」は誰についての事実でもないので
  規定の引数（`«資本金又は出資の額について政令で定める金額»`）とする（参照符号化は第十五条の記録に含めていた。）。
* 第二項の届出は経済産業大臣に対してするが、届出を受ける権限（`«第十八条の六第二項の届出の受理の権限»`、
  `named% "割賦販売法第十八条の六第二項の届出の受理"`）は第四十八条第一項により政令で地方支分部局の長に
  行わせることができるので、義務はその権限を行使する行政機関（`«第四十八条_行使者»`）に対して負う
  （第十六条と同じ。）。
-/

open Horei

namespace «割賦販売法»

instrument "336AC0000000159" "336AC0000000159_20250601_504AC0000000068" "法律" "割賦販売法"

namespace «第十八条の六»

/-- 承継の原因の別。 -/
@[provision "18_6/1", term "事業の全部を譲渡し、又は許可割賦販売業者について合併若しくは分割（当該事業の全部を承継させるものに限る。）" en "transfer of the entire business, or merger or split (limited to one that makes another succeed to the entire business)"]
inductive «承継の原因の別» where
  /-- 事業の全部の譲渡。 -/
  | «事業の全部の譲渡»
  /-- 合併（合併後存続する法人又は合併により設立した法人が承継する。）。 -/
  | «合併»
  /-- 分割（当該事業の全部を承継させるものであるかは状況の事実 `«分割が事業の全部を承継させるものである»` で問う。）。 -/
  | «分割»
  deriving Repr, DecidableEq
attribute [provision "18_6/1", term "事業の全部を譲渡" en "transfer the entire business"] «割賦販売法».«第十八条の六».«承継の原因の別».«事業の全部の譲渡»
attribute [provision "18_6/1", term "合併" en "merger"] «割賦販売法».«第十八条の六».«承継の原因の別».«合併»
attribute [provision "18_6/1", term "分割" en "split"] «割賦販売法».«第十八条の六».«承継の原因の別».«分割»

/-- 第一項: 許可割賦販売業者の事業の全部の譲渡、又は許可割賦販売業者についての合併若しくは分割（一の事象）。 -/
@[provision "18_6/1", term "事業の全部を譲渡し、又は許可割賦販売業者について合併若しくは分割" en "transfer of the entire business, or merger or split of the permitted instalment seller", entity]
structure «第十八条の六の譲渡等» where
  deriving Repr, DecidableEq

/-- 第十八条の六の判断に必要な、許可割賦販売業者の事業の譲渡、合併又は分割と、それを承継した法人、承継の届出に
関する事実（人ごと、二者の間、譲渡等ごと）。 -/
@[provision "18_6", situation]
structure «第十八条の六の事実» extends «第十五条».«第十五条の事実», «第四十八条の権限の事実» where
  /-- 許可割賦販売業者がした事業の全部の譲渡、又はその者についての合併若しくは分割で、その法人が事業の全部を
  譲り受け、合併後存続し、合併により設立され、又は分割により事業を承継したもの。 -/
  «譲渡合併又は分割» : («許可割賦販売業者» : Ref «民法».«人») → («承継した法人» : Ref «民法».«人») →
    List (Ref «第十八条の六の譲渡等»)
  /-- 承継の原因（譲渡、合併又は分割）。 -/
  «承継の原因» : Ref «第十八条の六の譲渡等» → «承継の原因の別»
  /-- 第一項括弧書: その分割が当該事業の全部を承継させるものであるか（分割のときに限り問う。）。 -/
  «分割が事業の全部を承継させるものである» : Ref «第十八条の六の譲渡等» → Bool
  /-- 譲渡、合併又は分割の日。 -/
  «承継の日» : Ref «第十八条の六の譲渡等» → Date
  /-- 第二項: 承継の旨を経済産業大臣に届け出た日（届け出ていなければ none）。 -/
  «承継の届出の日» : Ref «第十八条の六の譲渡等» → Option Date
  /-- 第二項: 届出が遅滞なくされたか（判断を要する事項）。 -/
  «承継の届出が遅滞なくされた» : Ref «第十八条の六の譲渡等» → Bool
  /-- 第二項: その事実を証する書面を添附したか。 -/
  «事実を証する書面を添附した» : Ref «第十八条の六の譲渡等» → Bool
attribute [provision "18_6/1", term "許可割賦販売業者が事業の全部を譲渡し、又は許可割賦販売業者について合併若しくは分割（当該事業の全部を承継させるものに限る。）" en "the permitted instalment seller transfers its entire business, or a merger or split (limited to one that makes another succeed to the entire business) of it"] «割賦販売法».«第十八条の六».«第十八条の六の事実».«譲渡合併又は分割»
attribute [provision "18_6/1", term "事業の全部を譲渡し" "合併若しくは分割" en "transfer of the entire business, or merger or split (which of them)"] «割賦販売法».«第十八条の六».«第十八条の六の事実».«承継の原因»
attribute [provision "18_6/1", term "当該事業の全部を承継させるもの" en "one that makes another succeed to the entire business (the split)"] «割賦販売法».«第十八条の六».«第十八条の六の事実».«分割が事業の全部を承継させるものである»
attribute [provision "18_6/1", term "があつた" en "(date on which it) occurred"] «割賦販売法».«第十八条の六».«第十八条の六の事実».«承継の日»
attribute [provision "18_6/2", term "その旨を経済産業大臣に届け出" en "notify the Minister of Economy, Trade and Industry to that effect"] «割賦販売法».«第十八条の六».«第十八条の六の事実».«承継の届出の日»
attribute [provision "18_6/2", term "遅滞なく" en "without delay"] «割賦販売法».«第十八条の六».«第十八条の六の事実».«承継の届出が遅滞なくされた»
attribute [provision "18_6/2", term "その事実を証する書面を添附し" en "attach a document proving the fact"] «割賦販売法».«第十八条の六».«第十八条の六の事実».«事実を証する書面を添附した»

/-- 第二項: 承継の届出を受ける経済産業大臣の権限。 -/
@[provision "18_6/2", term "経済産業大臣に届け出"
    en "(the authority to receive what is) notified to the Minister of Economy, Trade and Industry"]
def «第十八条の六第二項の届出の受理の権限» : Ref «第四十八条の権限» :=
  named% "割賦販売法第十八条の六第二項の届出の受理"

/-- 第一項: 許可割賦販売業者が事業の全部を譲渡し、又は許可割賦販売業者について合併若しくは分割（当該事業の
全部を承継させるものに限る。）があつた（その譲渡等により承継した法人が事業を承継した。）。 -/
@[provision "18_6/1", term "許可割賦販売業者が事業の全部を譲渡し、又は許可割賦販売業者について合併若しくは分割（当該事業の全部を承継させるものに限る。）があつたときは" en "where the permitted instalment seller has transferred its entire business, or a merger or split (limited to one that makes another succeed to the entire business) of it has occurred"]
def «譲渡合併又は分割があつた» (w : «第十八条の六の事実») («許可割賦販売業者» «承継した法人» : Ref «民法».«人»)
    («譲渡等» : Ref «第十八条の六の譲渡等») : Prop :=
  «譲渡等» ∈ w.«譲渡合併又は分割» «許可割賦販売業者» «承継した法人» ∧
  «割賦販売法».«許可割賦販売業者» w.«to第十五条の事実».«to前払式割賦販売の事実» «許可割賦販売業者» ∧
  match w.«承継の原因» «譲渡等» with
  | .«事業の全部の譲渡» => True
  | .«合併» => True
  | .«分割» => w.«分割が事業の全部を承継させるものである» «譲渡等» = true

instance (w : «第十八条の六の事実») (a b : Ref «民法».«人») (x : Ref «第十八条の六の譲渡等») :
    Decidable («譲渡合併又は分割があつた» w a b x) := by
  unfold «譲渡合併又は分割があつた»; split <;> infer_instance

/-- 第一項ただし書: 当該法人が第十五条第一項第二号又は同項第六号から第八号までのいずれかに該当する（譲渡、合併
又は分割の日に判断する。）。 -/
@[provision "18_6/1", term "ただし、当該事業の全部を譲り受けた法人又は合併後存続する法人若しくは合併により設立した法人若しくは分割により当該事業の全部を承継した法人が第十五条第一項第二号又は同項第六号から第八号までのいずれかに該当するときは、この限りでない" en "provided that this does not apply where the successor corporation falls under Article 15(1)(ii) or any of items (vi) to (viii) of that paragraph"]
def «第一項ただし書» («資本金又は出資の額について政令で定める金額» : Nat) (w : «第十八条の六の事実»)
    («承継した法人» : Ref «民法».«人») («譲渡等» : Ref «第十八条の六の譲渡等») : Prop :=
  «第十五条».«第一項第二号» «資本金又は出資の額について政令で定める金額» w.«to第十五条の事実» «承継した法人» ∨
  «第十五条».«第一項第六号» (w.«承継の日» «譲渡等») w.«to第十五条の事実» «承継した法人» ∨
  «第十五条».«第一項第七号» (w.«承継の日» «譲渡等») w.«to第十五条の事実» «承継した法人» ∨
  «第十五条».«第一項第八号» (w.«承継の日» «譲渡等») w.«to第十五条の事実» «承継した法人»

instance (a : Nat) (w : «第十八条の六の事実») (b : Ref «民法».«人») (x : Ref «第十八条の六の譲渡等») :
    Decidable («第一項ただし書» a w b x) := by
  unfold «第一項ただし書»; infer_instance

/-- 第一項: …事業の全部を譲り受けた法人又は合併後存続する法人若しくは合併により設立した法人若しくは分割により
当該事業の全部を承継した法人は、その許可割賦販売業者の地位を承継する。ただし、ただし書に該当するときは、この限り
でない。 -/
@[provision "18_6/1", term "許可割賦販売業者が事業の全部を譲渡し、又は許可割賦販売業者について合併若しくは分割（当該事業の全部を承継させるものに限る。）があつたときは、当該事業の全部を譲り受けた法人又は合併後存続する法人若しくは合併により設立した法人若しくは分割により当該事業の全部を承継した法人は、その許可割賦販売業者の地位を承継する" en "where a permitted instalment seller transfers its entire business, or a merger or split of it occurs, the successor corporation succeeds to its status as a permitted instalment seller; provided that this does not apply where the successor falls under Article 15(1)(ii) or (vi) to (viii)"]
def «第一項_地位を承継する» («資本金又は出資の額について政令で定める金額» : Nat) (w : «第十八条の六の事実»)
    («許可割賦販売業者» «承継した法人» : Ref «民法».«人») («譲渡等» : Ref «第十八条の六の譲渡等») : Prop :=
  «譲渡合併又は分割があつた» w «許可割賦販売業者» «承継した法人» «譲渡等» ∧
  «民法».«法人» (w.«人としての事実» «承継した法人») ∧
  ¬ «第一項ただし書» «資本金又は出資の額について政令で定める金額» w «承継した法人» «譲渡等»

instance (n : Nat) (w : «第十八条の六の事実») (a b : Ref «民法».«人») (x : Ref «第十八条の六の譲渡等») :
    Decidable («第一項_地位を承継する» n w a b x) := by
  unfold «第一項_地位を承継する»; infer_instance

/-- 第二項: 前項の規定により許可割賦販売業者の地位を承継した者は、遅滞なく、その事実を証する書面を添附して、
その旨を経済産業大臣に届け出なければならない（届出を受ける権限を行使する行政機関（第四十八条）に対して負う。）。 -/
@[provision "18_6/2", term "前項の規定により許可割賦販売業者の地位を承継した者は、遅滞なく、その事実を証する書面を添附して、その旨を経済産業大臣に届け出なければならない" en "a person who has succeeded to the status of a permitted instalment seller under the preceding paragraph shall, without delay, notify the Minister of Economy, Trade and Industry to that effect, attaching a document proving the fact"]
def «第二項の義務» («資本金又は出資の額について政令で定める金額» : Nat) (w : «第十八条の六の事実»)
    («許可割賦販売業者» «承継した法人» : Ref «民法».«人») («譲渡等» : Ref «第十八条の六の譲渡等») :
    Option (Duty «民法».«人» «国家行政組織法».«行政機関») :=
  if «第一項_地位を承継する» «資本金又は出資の額について政令で定める金額» w «許可割賦販売業者» «承継した法人»
      «譲渡等» then
    some { obligor := .person «承継した法人»,
           owedTo := .organ («第四十八条_行使者» w.«to第四十八条の権限の事実»
             «第十八条の六第二項の届出の受理の権限» «承継した法人»),
           deadline := .withoutDelay }
  else none

/-- 第二項の義務が生じたときは、遅滞なく、その事実を証する書面を添附して届け出た。 -/
@[provision "18_6/2", term "遅滞なく、その事実を証する書面を添附して、その旨を経済産業大臣に届け出" en "notify the Minister to that effect without delay, attaching a document proving the fact"]
def «第二項の義務を履行した» («資本金又は出資の額について政令で定める金額» : Nat) (w : «第十八条の六の事実»)
    («許可割賦販売業者» «承継した法人» : Ref «民法».«人») («譲渡等» : Ref «第十八条の六の譲渡等») : Prop :=
  ∀ d ∈ («第二項の義務» «資本金又は出資の額について政令で定める金額» w «許可割賦販売業者» «承継した法人»
      «譲渡等»).toList,
    (∃ f ∈ (w.«承継の届出の日» «譲渡等»).toList,
      d.deadline.metBy f (w.«承継の届出が遅滞なくされた» «譲渡等») = true) ∧
    w.«事実を証する書面を添附した» «譲渡等» = true

instance (n : Nat) (w : «第十八条の六の事実») (a b : Ref «民法».«人») (x : Ref «第十八条の六の譲渡等») :
    Decidable («第二項の義務を履行した» n w a b x) := by
  unfold «第二項の義務を履行した»; infer_instance

end «第十八条の六»

end «割賦販売法»
