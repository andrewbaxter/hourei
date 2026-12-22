import Horei
import Law.L323AC0000000120.Organs
import Law.L356AC0000000059.Art2
import Law.L356AC0000000059.Art59

/-! # 銀行法 第五十二条の十四（銀行主要株主に対する改善計画の提出の求め等）

第一項（銀行の総株主の議決権の百分の五十を超える議決権の保有者である銀行主要株主に対する、改善計画の提出の
求め、改善計画の変更の命令、監督上必要な措置の命令）、第二項（第一項の命令をした場合の、当該銀行主要株主が
総株主の議決権の百分の五十を超える議決権の保有者である銀行に対する措置命令）を符号化する。

読み方（関係による符号化。`Horei.Relation`）:

* 第一項の一の命令（改善計画の提出の求めを含む。）は実体（`«銀行主要株主に対する命令»`）であり、その内容、
  命令の日、判断の基礎とした状況、内閣総理大臣の認定等はその命令の事実として問う。規定は、命令の相手方である
  銀行主要株主と業務の健全かつ適切な運営の確保が問題となる当該銀行を `Ref «民法».«人»` として、命令を `Ref`
  として受け取る（旧符号化では命令の事実の中に関係者の全体と相手方・当該銀行の記録を持っていた。）。
* 銀行主要株主は第二条第十項の `«銀行主要株主»`、「総株主の議決権の百分の五十を超える議決権の保有者」は
  同条第八項の `«過半数の議決権を保有する»`（第十一項により算入される議決権による。）、子会社は同項の
  `«子会社»`、法人は `«民法».«法人»` で、同じ人について判断する。
* 「内閣府令で定める特殊の関係のある会社」は委任事項で、銀行主要株主と会社との間の事実（銀行主要株主が法人で
  ある場合に限つて問う。）とする（旧符号化では会社の番号の一覧）。
* 判断の基礎とした状況は、銀行主要株主の業務の状況、その財産の状況、又は（法人である場合に）その子会社その他の
  特殊の関係のある会社の財産の状況のいずれかとし、最後の場合にはその会社を命令の事実として問う。
* 第二項の命令は、第一項の命令と、その相手方となる銀行との組について問う（必要があると認めるか、命ずる措置が
  必要なものであるか）。
* 「特に必要があると認める」「その必要の限度において」「監督上必要な措置」「必要があると認める」
  「業務の健全かつ適切な運営を確保するために必要な措置」は判断を要する事項（`status "open"`）とする。
* 本条は内閣総理大臣の権限（「できる」）であり、義務を課さない。命令をすることができるかを `Prop` で表し、
  命令をする行政機関を第五十九条で定める。命令を受けた者の義務は命令の内容によるので、本条では符号化しない。
-/

open Horei

namespace «銀行法»

instrument "356AC0000000059" "356AC0000000059_20260812_508AC0000000064" "法律" "銀行法"

/-! ## 事実 -/

/-- 第一項・第二項: 内閣総理大臣が銀行主要株主に対してする一の前項（第一項）の規定による命令（改善計画の提出の
求めを含む。）。 -/
@[provision "52_14/2", term "前項の規定による命令" en "order under the preceding paragraph", entity]
structure «銀行主要株主に対する命令» where
  deriving Repr, DecidableEq

/-- 第一項: 特に必要があると認める根拠とした状況。 -/
@[provision "52_14/1", term "業務又は財産の状況（銀行主要株主が会社その他の法人である場合にあつては、当該銀行主要株主の子会社その他の当該銀行主要株主と内閣府令で定める特殊の関係のある会社の財産の状況を含む。）"
    en "business or financial condition (including, where the bank major shareholder is a company or other corporation, the financial condition of its subsidiaries and other companies having a special relationship with it specified by Cabinet Office Order)"]
inductive «第五十二条の十四第一項の判断の基礎» where
  /-- 銀行主要株主の業務の状況。 -/
  | «銀行主要株主の業務の状況»
  /-- 銀行主要株主の財産の状況。 -/
  | «銀行主要株主の財産の状況»
  /-- 銀行主要株主が会社その他の法人である場合の、その子会社その他の内閣府令で定める特殊の関係のある会社の
  財産の状況（その会社は命令の事実として問う。）。 -/
  | «特殊の関係のある会社の財産の状況»
  deriving Repr, DecidableEq
attribute [provision "52_14/1", term "業務" "の状況" en "business condition"] «銀行法».«第五十二条の十四第一項の判断の基礎».«銀行主要株主の業務の状況»
attribute [provision "52_14/1", term "財産の状況" en "financial condition"] «銀行法».«第五十二条の十四第一項の判断の基礎».«銀行主要株主の財産の状況»
attribute [provision "52_14/1", term "当該銀行主要株主の子会社その他の当該銀行主要株主と内閣府令で定める特殊の関係のある会社の財産の状況" en "financial condition of a subsidiary or other company having a special relationship"] «銀行法».«第五十二条の十四第一項の判断の基礎».«特殊の関係のある会社の財産の状況»

/-- 第一項: 命令の内容。 -/
@[provision "52_14/1", term "当該銀行の経営の健全性を確保するための改善計画の提出を求め、若しくは提出された改善計画の変更を命じ、又はその必要の限度において監督上必要な措置を命ずる"
    en "requesting submission of an improvement plan to ensure the soundness of the bank's management, ordering changes to a submitted improvement plan, or ordering measures necessary for supervision"]
inductive «第五十二条の十四第一項の命令» where
  /-- 措置を講ずべき事項及び期限を示して、当該銀行の経営の健全性を確保するための改善計画の提出を求めること
  （示した期限）。 -/
  | «改善計画の提出の求め» («第五十二条の十四の改善計画の提出の求めで示した期限» : Date)
  /-- 提出された改善計画の変更を命ずること。 -/
  | «改善計画の変更の命令»
  /-- 監督上必要な措置を命ずること。 -/
  | «監督上必要な措置の命令»
  deriving Repr, DecidableEq
attribute [provision "52_14/1", term "当該銀行の経営の健全性を確保するための改善計画の提出を求め" en "request submission of an improvement plan to ensure the soundness of the bank's management"] «銀行法».«第五十二条の十四第一項の命令».«改善計画の提出の求め»
attribute [provision "52_14/1", term "提出された改善計画の変更を命じ" en "order changes to a submitted improvement plan"] «銀行法».«第五十二条の十四第一項の命令».«改善計画の変更の命令»
attribute [provision "52_14/1", term "監督上必要な措置を命ずる" en "order measures necessary for supervision"] «銀行法».«第五十二条の十四第一項の命令».«監督上必要な措置の命令»

/-- 第五十二条の十四の判断に必要な、銀行主要株主に対する命令と銀行に対する措置命令に関する事実。議決権の保有、
子会社、銀行主要株主であるかは第二条の事実で、命令をする行政機関は第五十九条の事実で判断する。 -/
@[provision "52_14", situation]
structure «第五十二条の十四の命令の事実» extends «銀行主要株主の事実», «権限の委任の事実» where
  /-- 第一項括弧書: その会社が、その銀行主要株主と内閣府令で定める特殊の関係のある会社であるか（銀行主要株主が
  法人である場合に限つて問う。委任事項）。 -/
  «第五十二条の十四_内閣府令で定める特殊の関係のある会社である» :
    («銀行主要株主» : Ref «民法».«人») → («会社» : Ref «民法».«人») → Bool
  /-- 特に必要があると認める根拠とした状況。 -/
  «第五十二条の十四の判断の基礎とした状況» :
    Ref «銀行主要株主に対する命令» → «第五十二条の十四第一項の判断の基礎»
  /-- 特殊の関係のある会社の財産の状況を根拠とした場合の、その会社（その場合に限つて問う。）。 -/
  «第五十二条の十四_財産の状況を判断の基礎とした会社» : Ref «銀行主要株主に対する命令» → Ref «民法».«人»
  /-- 内閣総理大臣が、当該状況に照らして、当該銀行の業務の健全かつ適切な運営を確保するため特に必要がある
  と認めるか（判断を要する事項）。 -/
  «第五十二条の十四_業務の健全かつ適切な運営を確保するため特に必要があると認める» :
    Ref «銀行主要株主に対する命令» → Bool
  /-- 命令の日。 -/
  «第五十二条の十四の命令の日» : Ref «銀行主要株主に対する命令» → Date
  /-- 命令の内容。 -/
  «第五十二条の十四の命令の内容» : Ref «銀行主要株主に対する命令» → «第五十二条の十四第一項の命令»
  /-- 改善計画の提出を求めるとき、措置を講ずべき事項を示したか。 -/
  «第五十二条の十四_措置を講ずべき事項を示した» : Ref «銀行主要株主に対する命令» → Bool
  /-- 改善計画の変更を命ずるとき、当該銀行主要株主から改善計画が提出されているか。 -/
  «第五十二条の十四_改善計画が提出されている» : Ref «銀行主要株主に対する命令» → Bool
  /-- 命令（改善計画の提出の求めを含む。）が、その必要の限度においてするものであるか（判断を要する事項）。 -/
  «第五十二条の十四_その必要の限度においてする» : Ref «銀行主要株主に対する命令» → Bool
  /-- 命ずる措置が監督上必要なものであるか（判断を要する事項）。 -/
  «第五十二条の十四_命ずる措置が監督上必要である» : Ref «銀行主要株主に対する命令» → Bool
  /-- 第二項: 内閣総理大臣が、前項の命令に係る措置の実施の状況に照らして、その銀行に対して措置を命ずる必要が
  あると認めるか（判断を要する事項）。 -/
  «第五十二条の十四第二項_措置の実施の状況に照らして必要があると認める» :
    («命令» : Ref «銀行主要株主に対する命令») → («銀行» : Ref «民法».«人») → Bool
  /-- 第二項: その銀行に命ずる措置が、当該銀行の業務の健全かつ適切な運営を確保するために必要なものであるか
  （判断を要する事項）。 -/
  «第五十二条の十四第二項_命ずる措置が業務の健全かつ適切な運営を確保するために必要である» :
    («命令» : Ref «銀行主要株主に対する命令») → («銀行» : Ref «民法».«人») → Bool
attribute [provision "52_14/1", term "当該銀行主要株主と内閣府令で定める特殊の関係のある会社" en "company having a special relationship with the bank major shareholder specified by Cabinet Office Order" status "delegated"] «銀行法».«第五十二条の十四の命令の事実».«第五十二条の十四_内閣府令で定める特殊の関係のある会社である»
attribute [provision "52_14/1", term "業務又は財産の状況（銀行主要株主が会社その他の法人である場合にあつては、当該銀行主要株主の子会社その他の当該銀行主要株主と内閣府令で定める特殊の関係のある会社の財産の状況を含む。）" en "business or financial condition relied on"] «銀行法».«第五十二条の十四の命令の事実».«第五十二条の十四の判断の基礎とした状況»
attribute [provision "52_14/1", term "会社" context "特殊の関係のある会社の財産" en "company (whose financial condition was relied on)"] «銀行法».«第五十二条の十四の命令の事実».«第五十二条の十四_財産の状況を判断の基礎とした会社»
attribute [provision "52_14/1", term "当該銀行の業務の健全かつ適切な運営を確保するため特に必要があると認めるとき" actor "内閣総理大臣" en "when deemed particularly necessary to ensure the sound and appropriate management of the bank's business" status "open"] «銀行法».«第五十二条の十四の命令の事実».«第五十二条の十四_業務の健全かつ適切な運営を確保するため特に必要があると認める»
attribute [provision "52_14/2", term "前項の規定による命令をした" actor "内閣総理大臣" en "has issued an order under the preceding paragraph (date)"] «銀行法».«第五十二条の十四の命令の事実».«第五十二条の十四の命令の日»
attribute [provision "52_14/1", term "当該銀行の経営の健全性を確保するための改善計画の提出を求め、若しくは提出された改善計画の変更を命じ、又はその必要の限度において監督上必要な措置を命ずる" en "content of the order"] «銀行法».«第五十二条の十四の命令の事実».«第五十二条の十四の命令の内容»
attribute [provision "52_14/1", term "措置を講ずべき事項" "を示し" actor "内閣総理大臣" en "indicating the matters on which measures are to be taken"] «銀行法».«第五十二条の十四の命令の事実».«第五十二条の十四_措置を講ずべき事項を示した»
attribute [provision "52_14/1", term "提出された改善計画" en "a submitted improvement plan"] «銀行法».«第五十二条の十四の命令の事実».«第五十二条の十四_改善計画が提出されている»
attribute [provision "52_14/1", term "その必要の限度において" en "to the extent necessary" status "open"] «銀行法».«第五十二条の十四の命令の事実».«第五十二条の十四_その必要の限度においてする»
attribute [provision "52_14/1", term "監督上必要な措置" en "measures necessary for supervision" status "open"] «銀行法».«第五十二条の十四の命令の事実».«第五十二条の十四_命ずる措置が監督上必要である»
attribute [provision "52_14/2", term "当該命令に係る措置の実施の状況に照らして必要があると認めるとき" actor "内閣総理大臣" en "when deemed necessary in light of the implementation of the measures under the order" status "open"] «銀行法».«第五十二条の十四の命令の事実».«第五十二条の十四第二項_措置の実施の状況に照らして必要があると認める»
attribute [provision "52_14/2", term "業務の健全かつ適切な運営を確保するために必要な措置" en "measures necessary to ensure the sound and appropriate management of its business" status "open"] «銀行法».«第五十二条の十四の命令の事実».«第五十二条の十四第二項_命ずる措置が業務の健全かつ適切な運営を確保するために必要である»

/-! ## 権限 -/

/-- 第一項: 銀行主要株主に対し改善計画の提出を求め、その変更を命じ、又は監督上必要な措置を命ずる権限。 -/
@[provision "52_14/1", term "当該銀行主要株主に対し、措置を講ずべき事項及び期限を示して、当該銀行の経営の健全性を確保するための改善計画の提出を求め、若しくは提出された改善計画の変更を命じ、又はその必要の限度において監督上必要な措置を命ずることができる"
    en "may, indicating the matters on which measures are to be taken and the deadline, request the bank major shareholder to submit an improvement plan, order changes to it, or order measures necessary for supervision (authority)"]
def «第五十二条の十四第一項の命令の権限» : Ref «権限» := named% "銀行法第五十二条の十四第一項の命令"

/-- 第二項: 銀行に対しその業務の健全かつ適切な運営を確保するために必要な措置を命ずる権限。 -/
@[provision "52_14/2", term "その業務の健全かつ適切な運営を確保するために必要な措置を命ずることができる"
    en "may order measures necessary to ensure the sound and appropriate management of its business (authority)"]
def «第五十二条の十四第二項の命令の権限» : Ref «権限» := named% "銀行法第五十二条の十四第二項の命令"

/-! ## 第一項 -/

/-- 第一項括弧書: 銀行主要株主（銀行の総株主の議決権の百分の五十を超える議決権の保有者に限る。以下この条に
おいて同じ。）。その者は当該銀行のこの条の銀行主要株主である。 -/
@[provision "52_14/1", term "銀行主要株主（銀行の総株主の議決権の百分の五十を超える議決権の保有者に限る。以下この条において同じ。）"
    en "bank major shareholder (limited to holders of more than fifty percent of all shareholders' voting rights in the bank; the same applies hereinafter in this Article)"]
def «第五十二条の十四の銀行主要株主» (w : «銀行主要株主の事実») («銀行主要株主» «当該銀行» : Ref «民法».«人») :
    Prop :=
  «銀行法».«銀行主要株主» w «銀行主要株主» «当該銀行» ∧
  «過半数の議決権を保有する» w.«to子会社の事実» [«銀行主要株主»] «当該銀行»

instance (w : «銀行主要株主の事実») (h b : Ref «民法».«人») :
    Decidable («第五十二条の十四の銀行主要株主» w h b) := by
  unfold «第五十二条の十四の銀行主要株主»; infer_instance

/-- 第一項括弧書: 銀行主要株主が会社その他の法人である場合に、その会社が当該銀行主要株主と内閣府令で定める
特殊の関係のある会社である（委任事項）。 -/
@[provision "52_14/1", term "銀行主要株主と内閣府令で定める特殊の関係のある会社"
    en "company having a special relationship with the bank major shareholder specified by Cabinet Office Order"
    status "delegated"]
def «第五十二条の十四_内閣府令で定める特殊の関係のある会社» (w : «第五十二条の十四の命令の事実»)
    («銀行主要株主» «会社» : Ref «民法».«人») : Prop :=
  «民法».«法人» (w.«人としての事実» «銀行主要株主») ∧
    w.«第五十二条の十四_内閣府令で定める特殊の関係のある会社である» «銀行主要株主» «会社» = true

instance (w : «第五十二条の十四の命令の事実») (h c : Ref «民法».«人») :
    Decidable («第五十二条の十四_内閣府令で定める特殊の関係のある会社» w h c) := by
  unfold «第五十二条の十四_内閣府令で定める特殊の関係のある会社»; infer_instance

/-- 第一項括弧書: 銀行主要株主が会社その他の法人である場合に、その会社が当該銀行主要株主の子会社その他の
当該銀行主要株主と内閣府令で定める特殊の関係のある会社である。 -/
@[provision "52_14/1", term "当該銀行主要株主の子会社その他の当該銀行主要株主と内閣府令で定める特殊の関係のある会社"
    en "a subsidiary or other company having a special relationship with the bank major shareholder specified by Cabinet Office Order"]
def «第五十二条の十四_子会社その他の特殊の関係のある会社» (w : «第五十二条の十四の命令の事実»)
    («銀行主要株主» «会社» : Ref «民法».«人») : Prop :=
  «民法».«法人» (w.«人としての事実» «銀行主要株主») ∧
    («子会社» w.«to銀行主要株主の事実».«to子会社の事実» «銀行主要株主» «会社» ∨
      «第五十二条の十四_内閣府令で定める特殊の関係のある会社» w «銀行主要株主» «会社»)

instance (w : «第五十二条の十四の命令の事実») (h c : Ref «民法».«人») :
    Decidable («第五十二条の十四_子会社その他の特殊の関係のある会社» w h c) := by
  unfold «第五十二条の十四_子会社その他の特殊の関係のある会社»; infer_instance

/-- 第一項: 判断の基礎とした状況が、銀行主要株主の業務又は財産の状況（銀行主要株主が会社その他の法人である
場合にあつては、その子会社その他の特殊の関係のある会社の財産の状況を含む。）に当たる。 -/
@[provision "52_14/1", term "銀行主要株主（銀行の総株主の議決権の百分の五十を超える議決権の保有者に限る。以下この条において同じ。）の業務又は財産の状況（銀行主要株主が会社その他の法人である場合にあつては、当該銀行主要株主の子会社その他の当該銀行主要株主と内閣府令で定める特殊の関係のある会社の財産の状況を含む。）"
    en "the business or financial condition of the bank major shareholder (including that of its subsidiaries and other specially related companies)"]
def «第五十二条の十四_業務又は財産の状況» (w : «第五十二条の十四の命令の事実») («銀行主要株主» : Ref «民法».«人»)
    («命令» : Ref «銀行主要株主に対する命令») : Prop :=
  match w.«第五十二条の十四の判断の基礎とした状況» «命令» with
  | .«銀行主要株主の業務の状況» => True
  | .«銀行主要株主の財産の状況» => True
  | .«特殊の関係のある会社の財産の状況» =>
    «第五十二条の十四_子会社その他の特殊の関係のある会社» w «銀行主要株主»
      (w.«第五十二条の十四_財産の状況を判断の基礎とした会社» «命令»)

instance (w : «第五十二条の十四の命令の事実») (h : Ref «民法».«人») (o : Ref «銀行主要株主に対する命令») :
    Decidable («第五十二条の十四_業務又は財産の状況» w h o) := by
  unfold «第五十二条の十四_業務又は財産の状況»; split <;> infer_instance

/-- 第一項: 銀行主要株主の業務又は財産の状況に照らして、当該銀行の業務の健全かつ適切な運営を確保するため
特に必要があると認めるとき（判断を要する事項）。 -/
@[provision "52_14/1", term "銀行主要株主（銀行の総株主の議決権の百分の五十を超える議決権の保有者に限る。以下この条において同じ。）の業務又は財産の状況（銀行主要株主が会社その他の法人である場合にあつては、当該銀行主要株主の子会社その他の当該銀行主要株主と内閣府令で定める特殊の関係のある会社の財産の状況を含む。）に照らして、当該銀行の業務の健全かつ適切な運営を確保するため特に必要があると認めるとき" actor "内閣総理大臣"
    en "when, in light of the business or financial condition of the bank major shareholder, deemed particularly necessary to ensure the sound and appropriate management of the bank's business"]
def «第五十二条の十四_特に必要があると認めるとき» (w : «第五十二条の十四の命令の事実»)
    («銀行主要株主» «当該銀行» : Ref «民法».«人») («命令» : Ref «銀行主要株主に対する命令») : Prop :=
  «第五十二条の十四の銀行主要株主» w.«to銀行主要株主の事実» «銀行主要株主» «当該銀行» ∧
    «第五十二条の十四_業務又は財産の状況» w «銀行主要株主» «命令» ∧
    w.«第五十二条の十四_業務の健全かつ適切な運営を確保するため特に必要があると認める» «命令» = true

instance (w : «第五十二条の十四の命令の事実») (h b : Ref «民法».«人») (o : Ref «銀行主要株主に対する命令») :
    Decidable («第五十二条の十四_特に必要があると認めるとき» w h b o) := by
  unfold «第五十二条の十四_特に必要があると認めるとき»; infer_instance

/-- 第一項: その必要の限度において（判断を要する事項）。 -/
@[provision "52_14/1", term "その必要の限度において"
    en "to the extent necessary" status "open"]
def «第五十二条の十四_その必要の限度» (w : «第五十二条の十四の命令の事実»)
    («命令» : Ref «銀行主要株主に対する命令») : Prop :=
  w.«第五十二条の十四_その必要の限度においてする» «命令» = true

instance (w : «第五十二条の十四の命令の事実») (o : Ref «銀行主要株主に対する命令») :
    Decidable («第五十二条の十四_その必要の限度» w o) := by
  unfold «第五十二条の十四_その必要の限度»; infer_instance

/-- 第一項: 監督上必要な措置（判断を要する事項）。 -/
@[provision "52_14/1", term "監督上必要な措置"
    en "measures necessary for supervision" status "open"]
def «第五十二条の十四_監督上必要な措置» (w : «第五十二条の十四の命令の事実»)
    («命令» : Ref «銀行主要株主に対する命令») : Prop :=
  w.«第五十二条の十四_命ずる措置が監督上必要である» «命令» = true

instance (w : «第五十二条の十四の命令の事実») (o : Ref «銀行主要株主に対する命令») :
    Decidable («第五十二条の十四_監督上必要な措置» w o) := by
  unfold «第五十二条の十四_監督上必要な措置»; infer_instance

/-- 第一項: 内閣総理大臣は、銀行主要株主の業務又は財産の状況に照らして、当該銀行の業務の健全かつ適切な運営を
確保するため特に必要があると認めるときは、その必要の限度において、当該銀行主要株主に対し、措置を講ずべき事項
及び期限を示して、当該銀行の経営の健全性を確保するための改善計画の提出を求め、若しくは提出された改善計画の
変更を命じ、又はその必要の限度において監督上必要な措置を命ずることができる。いずれもその必要の限度において
すること。改善計画の提出の求めは措置を講ずべき事項及び期限（命令の日以後）を示してすること、変更の命令は提出
された改善計画についてすること、監督上必要な措置の命令は監督上必要な措置を命ずること。 -/
@[provision "52_14/1", term "内閣総理大臣は、銀行主要株主（銀行の総株主の議決権の百分の五十を超える議決権の保有者に限る。以下この条において同じ。）の業務又は財産の状況（銀行主要株主が会社その他の法人である場合にあつては、当該銀行主要株主の子会社その他の当該銀行主要株主と内閣府令で定める特殊の関係のある会社の財産の状況を含む。）に照らして、当該銀行の業務の健全かつ適切な運営を確保するため特に必要があると認めるときは、その必要の限度において、当該銀行主要株主に対し、措置を講ずべき事項及び期限を示して、当該銀行の経営の健全性を確保するための改善計画の提出を求め、若しくは提出された改善計画の変更を命じ、又はその必要の限度において監督上必要な措置を命ずることができる"
    en "the Prime Minister may, when, in light of the business or financial condition of a bank major shareholder (limited to holders of more than half of the voting rights), deemed particularly necessary to ensure the sound and appropriate management of the bank's business, to the extent necessary, indicating the matters on which measures are to be taken and the deadline, request the bank major shareholder to submit an improvement plan to ensure the soundness of the bank's management, order changes to a submitted improvement plan, or, to the extent necessary, order measures necessary for supervision"]
def «第五十二条の十四第一項の命令をすることができる» (w : «第五十二条の十四の命令の事実»)
    («銀行主要株主» «当該銀行» : Ref «民法».«人») («命令» : Ref «銀行主要株主に対する命令») : Prop :=
  «第五十二条の十四_特に必要があると認めるとき» w «銀行主要株主» «当該銀行» «命令» ∧
  «第五十二条の十四_その必要の限度» w «命令» ∧
  match w.«第五十二条の十四の命令の内容» «命令» with
  | .«改善計画の提出の求め» t =>
    w.«第五十二条の十四_措置を講ずべき事項を示した» «命令» = true ∧ w.«第五十二条の十四の命令の日» «命令» ≤ t
  | .«改善計画の変更の命令» => w.«第五十二条の十四_改善計画が提出されている» «命令» = true
  | .«監督上必要な措置の命令» => «第五十二条の十四_監督上必要な措置» w «命令»

instance (w : «第五十二条の十四の命令の事実») (h b : Ref «民法».«人») (o : Ref «銀行主要株主に対する命令») :
    Decidable («第五十二条の十四第一項の命令をすることができる» w h b o) := by
  unfold «第五十二条の十四第一項の命令をすることができる»; split <;> infer_instance

/-- 第一項: 命令をする行政機関（第五十九条により、この権限を当該銀行主要株主について行う行政機関）。 -/
@[provision "52_14/1", term "内閣総理大臣" en "the Prime Minister (organ issuing the order, under Article 59)"]
def «第五十二条の十四第一項の命令をする行政機関» (w : «第五十二条の十四の命令の事実»)
    («銀行主要株主» : Ref «民法».«人») : Ref «国家行政組織法».«行政機関» :=
  «権限を行う行政機関» w.«to権限の委任の事実» «第五十二条の十四第一項の命令の権限» «銀行主要株主»

/-! ## 第二項 -/

/-- 第二項: その銀行が、当該銀行主要株主がその総株主の議決権の百分の五十を超える議決権の保有者である銀行で
ある。 -/
@[provision "52_14/2", term "当該銀行主要株主がその総株主の議決権の百分の五十を超える議決権の保有者である銀行"
    en "bank in which the bank major shareholder holds more than fifty percent of the voting rights"]
def «第五十二条の十四第二項_過半数の議決権を保有される銀行» (w : «銀行主要株主の事実»)
    («銀行主要株主» «銀行» : Ref «民法».«人») : Prop :=
  «銀行法».«銀行» w.«to銀行の事実» «銀行» ∧
    «過半数の議決権を保有する» w.«to子会社の事実» [«銀行主要株主»] «銀行»

instance (w : «銀行主要株主の事実») (h b : Ref «民法».«人») :
    Decidable («第五十二条の十四第二項_過半数の議決権を保有される銀行» w h b) := by
  unfold «第五十二条の十四第二項_過半数の議決権を保有される銀行»; infer_instance

/-- 第二項: 前項の命令に係る措置の実施の状況に照らして必要があると認めるとき（判断を要する事項）。 -/
@[provision "52_14/2", term "当該命令に係る措置の実施の状況に照らして必要があると認めるとき"
    actor "内閣総理大臣"
    en "when deemed necessary in light of the implementation of the measures under the order"
    status "open"]
def «第五十二条の十四第二項_必要があると認めるとき» (w : «第五十二条の十四の命令の事実»)
    («命令» : Ref «銀行主要株主に対する命令») («銀行» : Ref «民法».«人») : Prop :=
  w.«第五十二条の十四第二項_措置の実施の状況に照らして必要があると認める» «命令» «銀行» = true

instance (w : «第五十二条の十四の命令の事実») (o : Ref «銀行主要株主に対する命令») (b : Ref «民法».«人») :
    Decidable («第五十二条の十四第二項_必要があると認めるとき» w o b) := by
  unfold «第五十二条の十四第二項_必要があると認めるとき»; infer_instance

/-- 第二項: その業務の健全かつ適切な運営を確保するために必要な措置（判断を要する事項）。 -/
@[provision "52_14/2", term "業務の健全かつ適切な運営を確保するために必要な措置"
    en "measures necessary to ensure the sound and appropriate management of its business"
    status "open"]
def «第五十二条の十四第二項_業務の健全かつ適切な運営を確保するために必要な措置» (w : «第五十二条の十四の命令の事実»)
    («命令» : Ref «銀行主要株主に対する命令») («銀行» : Ref «民法».«人») : Prop :=
  w.«第五十二条の十四第二項_命ずる措置が業務の健全かつ適切な運営を確保するために必要である» «命令» «銀行» = true

instance (w : «第五十二条の十四の命令の事実») (o : Ref «銀行主要株主に対する命令») (b : Ref «民法».«人») :
    Decidable («第五十二条の十四第二項_業務の健全かつ適切な運営を確保するために必要な措置» w o b) := by
  unfold «第五十二条の十四第二項_業務の健全かつ適切な運営を確保するために必要な措置»; infer_instance

/-- 第二項: 内閣総理大臣は、銀行主要株主に対し前項の規定による命令をした場合において、当該命令に係る措置の
実施の状況に照らして必要があると認めるときは、当該銀行主要株主がその総株主の議決権の百分の五十を超える
議決権の保有者である銀行に対し、その業務の健全かつ適切な運営を確保するために必要な措置を命ずることができる。
前項の命令（その要件を満たすもの）があることを前提とする。 -/
@[provision "52_14/2", term "内閣総理大臣は、銀行主要株主に対し前項の規定による命令をした場合において、当該命令に係る措置の実施の状況に照らして必要があると認めるときは、当該銀行主要株主がその総株主の議決権の百分の五十を超える議決権の保有者である銀行に対し、その業務の健全かつ適切な運営を確保するために必要な措置を命ずることができる"
    en "the Prime Minister may, having issued an order under the preceding paragraph to a bank major shareholder, when deemed necessary in light of the implementation of the measures under that order, order a bank in which that shareholder holds more than fifty percent of all shareholders' voting rights to take measures necessary to ensure the sound and appropriate management of its business"]
def «第五十二条の十四第二項の命令をすることができる» (w : «第五十二条の十四の命令の事実»)
    («銀行主要株主» «当該銀行» : Ref «民法».«人») («命令» : Ref «銀行主要株主に対する命令»)
    («銀行» : Ref «民法».«人») : Prop :=
  «第五十二条の十四第一項の命令をすることができる» w «銀行主要株主» «当該銀行» «命令» ∧
    «第五十二条の十四第二項_過半数の議決権を保有される銀行» w.«to銀行主要株主の事実» «銀行主要株主» «銀行» ∧
    «第五十二条の十四第二項_必要があると認めるとき» w «命令» «銀行» ∧
    «第五十二条の十四第二項_業務の健全かつ適切な運営を確保するために必要な措置» w «命令» «銀行»

instance (w : «第五十二条の十四の命令の事実») (h b₀ : Ref «民法».«人») (o : Ref «銀行主要株主に対する命令»)
    (b : Ref «民法».«人») : Decidable («第五十二条の十四第二項の命令をすることができる» w h b₀ o b) := by
  unfold «第五十二条の十四第二項の命令をすることができる»; infer_instance

/-- 第二項: 命令をする行政機関（第五十九条により、この権限をその銀行について行う行政機関）。 -/
@[provision "52_14/2", term "内閣総理大臣" en "the Prime Minister (organ issuing the order, under Article 59)"]
def «第五十二条の十四第二項の命令をする行政機関» (w : «第五十二条の十四の命令の事実»)
    («銀行» : Ref «民法».«人») : Ref «国家行政組織法».«行政機関» :=
  «権限を行う行政機関» w.«to権限の委任の事実» «第五十二条の十四第二項の命令の権限» «銀行»

end «銀行法»
