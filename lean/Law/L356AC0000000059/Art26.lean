import Horei
import Law.L356AC0000000059.Art2
import Law.L356AC0000000059.Art19
import Law.L356AC0000000059.Art52_84

/-! # 銀行法 第二十六条（業務の停止等）

第一項（内閣総理大臣による改善計画の提出の求め、改善計画の変更命令、業務の停止命令、財産の供託その他
監督上必要な措置の命令）、第二項（自己資本の充実の状況による命令は、内閣府令・財務省令で定める区分に
応じて同令で定めるものでなければならない。いわゆる早期是正措置）を符号化する。

読み方（関係による符号化。`Horei.Relation`）:

* 第一項の命令（改善計画の提出の求めを含む。）の一つ一つは実体（`«第二十六条の命令»`）であり、その相手方、
  判断の基礎とした状況、命令の日と内容、各要件の判断、第二項の自己資本の充実の状況によるものであるかは
  その命令の事実とする（状況 `«第二十六条の命令の事実»`）。規則は命令と、その相手方である銀行（`Ref «民法».«人»`）
  を受け取り、相手方がその銀行であることを確かめる。参照符号化の一の命令の記録（相手方の `«主体»`、
  `«関係者»`、特殊の関係、第二項の `«第二十六条第二項の命令の事実»` の記録を含む。）は、これらの事実に
  置き換わる。
* 銀行であるかは第二条の `«銀行»`、「子会社等」は第十四条の二第二号の定義（`«第十四条の二の子会社等の一覧»`）で
  判定する。状況は第十四条の二の `«第十四条の二の銀行の事実»` を拡張する（参照符号化が第十九条の
  `«第十四条の二第二号の子会社等»` を通じて呼んでいた定義である。）。
* 命令の内容（`«第二十六条第一項の命令»`。業務の停止の範囲は第五十二条の八十四の `«停止の範囲»`）は人を含まない
  値であり、そのまま命令の事実の値とする。
* 「当該銀行の業務の健全かつ適切な運営を確保するため必要があると認める」「その必要の限度において」
  「監督上必要な措置」は判断を要する事項（`status "open"`）とする。
* 第二項の区分及び区分に応じた命令は内閣府令・財務省令で定めるので、命令が区分に応じて
  同令で定めるものであるかを `status "delegated"` の入力とする。
* 本条は内閣総理大臣の権限（「できる」）であり、義務を課さない。命令をすることができるかを `Prop` で
  表す。命令を受けた銀行の義務（改善計画の提出等）は命令の内容によるので、本条では符号化しない。
  第一項の権限は定数（`«第二十六条第一項の命令の権限»`）として名指し、命令をする行政機関は第五十九条により
  定める（`«第二十六条の命令をする行政機関»`）。
-/



open Horei

namespace «銀行法»

instrument "356AC0000000059" "356AC0000000059_20260812_508AC0000000064" "法律" "銀行法"

/-! ## 権限 -/

/-- 第一項: 銀行に対し、改善計画の提出を求め、若しくは提出された改善計画の変更を命じ、又は業務の全部若しくは
一部の停止を命じ、若しくは財産の供託その他監督上必要な措置を命ずる権限。 -/
@[provision "26/1", term "当該銀行に対し、措置を講ずべき事項及び期限を示して、当該銀行の経営の健全性を確保するための改善計画の提出を求め、若しくは提出された改善計画の変更を命じ、又はその必要の限度において、期限を付して当該銀行の業務の全部若しくは一部の停止を命じ、若しくは当該銀行の財産の供託その他監督上必要な措置を命ずることができる"
    en "may, against that bank, request an improvement plan, order its change, or order suspension of business, deposit of assets or other measures necessary for supervision"]
def «第二十六条第一項の命令の権限» : Ref «権限» := named% "銀行法第二十六条第一項の命令"

/-! ## 事実 -/

/-- 第一項: 必要があると認める根拠とした状況。 -/
@[provision "26/1", term "銀行の業務若しくは財産又は銀行及びその子会社等の財産の状況"
    en "status of the business or assets of the bank, or of the assets of the bank and its subsidiaries, etc."]
inductive «第二十六条第一項の判断の基礎» where
  /-- 銀行の業務又は財産の状況。 -/
  | «銀行の業務又は財産の状況»
  /-- 銀行及びその子会社等の財産の状況。 -/
  | «銀行及びその子会社等の財産の状況»
  deriving Repr, DecidableEq
attribute [provision "26/1", term "銀行の業務若しくは財産" en "the business or assets of the bank"] «銀行法».«第二十六条第一項の判断の基礎».«銀行の業務又は財産の状況»
attribute [provision "26/1", term "銀行及びその子会社等の財産の状況" en "status of the assets of the bank and its subsidiaries, etc."] «銀行法».«第二十六条第一項の判断の基礎».«銀行及びその子会社等の財産の状況»

/-- 第一項: 内閣総理大臣がする命令（改善計画の提出の求めを含む。）の内容。 -/
@[provision "26/1", term "措置を講ずべき事項及び期限を示して、当該銀行の経営の健全性を確保するための改善計画の提出を求め、若しくは提出された改善計画の変更を命じ、又はその必要の限度において、期限を付して当該銀行の業務の全部若しくは一部の停止を命じ、若しくは当該銀行の財産の供託その他監督上必要な措置"
    en "request for an improvement plan, order to change it, suspension of business, deposit of assets or other measures necessary for supervision"]
inductive «第二十六条第一項の命令» where
  /-- 措置を講ずべき事項及び期限を示して、当該銀行の経営の健全性を確保するための改善計画の提出を
  求めること（示した期限）。 -/
  | «改善計画の提出の求め» («改善計画の提出の求めで示した期限» : Date)
  /-- 提出された改善計画の変更を命ずること。 -/
  | «改善計画の変更の命令»
  /-- 期限を付して当該銀行の業務の全部又は一部の停止を命ずること（範囲と付した期限）。 -/
  | «業務の停止の命令» («第二十六条の業務の停止の範囲» : «停止の範囲»)
      («業務の停止の命令に付した期限» : Date)
  /-- 当該銀行の財産の供託を命ずること。 -/
  | «財産の供託の命令»
  /-- その他監督上必要な措置を命ずること。 -/
  | «その他監督上必要な措置の命令»
  deriving Repr, DecidableEq
attribute [provision "26/1", term "措置を講ずべき事項及び期限を示して、当該銀行の経営の健全性を確保するための改善計画の提出を求め" en "requesting, with the matters for measures and a deadline, an improvement plan to ensure the soundness of the bank's management"] «銀行法».«第二十六条第一項の命令».«改善計画の提出の求め»
attribute [provision "26/1", term "提出された改善計画の変更を命じ" en "ordering a change to the submitted improvement plan"] «銀行法».«第二十六条第一項の命令».«改善計画の変更の命令»
attribute [provision "26/1", term "期限を付して当該銀行の業務の全部若しくは一部の停止を命じ" en "ordering suspension of all or part of the bank's business with a time limit"] «銀行法».«第二十六条第一項の命令».«業務の停止の命令»
attribute [provision "26/1", term "当該銀行の財産の供託" en "deposit of the bank's assets"] «銀行法».«第二十六条第一項の命令».«財産の供託の命令»
attribute [provision "26/1", term "その他監督上必要な措置" en "other measures necessary for supervision"] «銀行法».«第二十六条第一項の命令».«その他監督上必要な措置の命令»

/-- 第二項: 命令の根拠とした自己資本の充実の状況。 -/
@[provision "26/2", term "銀行又は銀行及びその子会社等の自己資本の充実の状況" context "銀行又は銀行及びその子会社等の自己資本の充実の状況によつて"
    en "capital adequacy status of the bank, or of the bank and its subsidiaries, etc."]
inductive «第二十六条第二項の自己資本の充実の状況» where
  /-- 銀行の自己資本の充実の状況。 -/
  | «銀行の自己資本の充実の状況»
  /-- 銀行及びその子会社等の自己資本の充実の状況。 -/
  | «銀行及びその子会社等の自己資本の充実の状況»
  deriving Repr, DecidableEq
attribute [provision "26/2", term "銀行" context "であつて、銀行又は" en "the bank (alone, whose capital adequacy status is concerned)"] «銀行法».«第二十六条第二項の自己資本の充実の状況».«銀行の自己資本の充実の状況»
attribute [provision "26/2", term "銀行及びその子会社等" context "銀行又は銀行及びその子会社等の自己資本の充実の状況によつて" en "the bank and its subsidiaries, etc. (whose capital adequacy status is concerned)"] «銀行法».«第二十六条第二項の自己資本の充実の状況».«銀行及びその子会社等の自己資本の充実の状況»

/-- 第一項: 内閣総理大臣が銀行に対してし、又はしようとする一の命令（改善計画の提出の求めを含む。）。 -/
@[provision "26/2", term "前項の規定による命令（改善計画の提出を求めることを含む。）"
    en "an order under the preceding paragraph (including a request to submit an improvement plan)", entity]
structure «第二十六条の命令» where
  deriving Repr, DecidableEq

/-- 第二十六条の判断に必要な、銀行に対する命令に関する事実（命令ごと）。銀行であるか、子会社等は第十四条の二の
状況により、命令をする行政機関は第五十九条の権限の委任の事実による。 -/
@[provision "26", situation]
structure «第二十六条の命令の事実» extends «第十四条の二の銀行の事実», «権限の委任の事実» where
  /-- 第一項: その命令の相手方（「当該銀行に対し」）。 -/
  «第二十六条の命令の相手方» : Ref «第二十六条の命令» → Ref «民法».«人»
  /-- 第一項: 必要があると認める根拠とした状況。 -/
  «第二十六条の判断の基礎とした状況» : Ref «第二十六条の命令» → «第二十六条第一項の判断の基礎»
  /-- 第一項: 内閣総理大臣が、当該状況に照らして、当該銀行の業務の健全かつ適切な運営を確保するため必要がある
  と認めるか（判断を要する事項）。 -/
  «第二十六条_業務の健全かつ適切な運営を確保するため必要があると認める» : Ref «第二十六条の命令» → Bool
  /-- 第一項: 命令の日。 -/
  «第二十六条の命令の日» : Ref «第二十六条の命令» → Date
  /-- 第一項: 命令の内容。 -/
  «第二十六条の命令の内容» : Ref «第二十六条の命令» → «第二十六条第一項の命令»
  /-- 第一項: 改善計画の提出を求めるとき、措置を講ずべき事項を示したか。 -/
  «第二十六条_措置を講ずべき事項を示した» : Ref «第二十六条の命令» → Bool
  /-- 第一項: 改善計画の変更を命ずるとき、当該銀行から改善計画が提出されているか。 -/
  «第二十六条_改善計画が提出されている» : Ref «第二十六条の命令» → Bool
  /-- 第一項: 業務の停止、財産の供託その他の措置の命令が、その必要の限度においてするものであるか（判断を
  要する事項）。 -/
  «第二十六条_その必要の限度においてする» : Ref «第二十六条の命令» → Bool
  /-- 第一項: その他の措置の命令について、命ずる措置が監督上必要なものであるか（判断を要する事項）。 -/
  «第二十六条_命ずる措置が監督上必要である» : Ref «第二十六条の命令» → Bool
  /-- 第二項: 命令が自己資本の充実の状況によつて必要があると認めてするものであれば、その根拠とした自己資本の
  充実の状況（銀行のもの、又は銀行及びその子会社等のもの）。そうでなければ none。 -/
  «第二十六条第二項の命令の根拠とした状況» :
    Ref «第二十六条の命令» → Option «第二十六条第二項の自己資本の充実の状況»
  /-- 第二項: 命令が、内閣府令・財務省令で定める自己資本の充実の状況に係る区分に応じ、同令で定めるもので
  あるか（委任事項。自己資本の充実の状況による命令についてのみ問う。）。 -/
  «区分に応じ内閣府令・財務省令で定める命令である» : Ref «第二十六条の命令» → Bool
attribute [provision "26/1", term "当該銀行に対し" en "against that bank"] «銀行法».«第二十六条の命令の事実».«第二十六条の命令の相手方»
attribute [provision "26/1", term "銀行の業務若しくは財産又は銀行及びその子会社等の財産の状況に照らして" en "in light of the status of the business or assets of the bank, or of the assets of the bank and its subsidiaries, etc."] «銀行法».«第二十六条の命令の事実».«第二十六条の判断の基礎とした状況»
attribute [provision "26/1", term "当該銀行の業務の健全かつ適切な運営を確保するため必要があると認める" actor "内閣総理大臣" en "deems it necessary to ensure the sound and appropriate operation of the bank's business"] «銀行法».«第二十六条の命令の事実».«第二十六条_業務の健全かつ適切な運営を確保するため必要があると認める»
attribute [provision "26/1", term "命ずる" actor "内閣総理大臣" en "orders (date of the order)"] «銀行法».«第二十六条の命令の事実».«第二十六条の命令の日»
attribute [provision "26/1", term "措置を講ずべき事項及び期限を示して、当該銀行の経営の健全性を確保するための改善計画の提出を求め、若しくは提出された改善計画の変更を命じ、又はその必要の限度において、期限を付して当該銀行の業務の全部若しくは一部の停止を命じ、若しくは当該銀行の財産の供託その他監督上必要な措置を命ずる" en "orders a request for an improvement plan, its change, suspension of business, deposit of assets or other measures (content of the order)"] «銀行法».«第二十六条の命令の事実».«第二十六条の命令の内容»
attribute [provision "26/1", term "措置を講ずべき事項及び期限を示し" actor "内閣総理大臣" en "indicates the matters for which measures are to be taken and the deadline"] «銀行法».«第二十六条の命令の事実».«第二十六条_措置を講ずべき事項を示した»
attribute [provision "26/1", term "提出された改善計画" en "a submitted improvement plan"] «銀行法».«第二十六条の命令の事実».«第二十六条_改善計画が提出されている»
attribute [provision "26/1", term "その必要の限度において" en "to the extent necessary"] «銀行法».«第二十六条の命令の事実».«第二十六条_その必要の限度においてする»
attribute [provision "26/1", term "監督上必要な措置" en "measures necessary for supervision"] «銀行法».«第二十六条の命令の事実».«第二十六条_命ずる措置が監督上必要である»
attribute [provision "26/2", term "銀行又は銀行及びその子会社等の自己資本の充実の状況によつて必要があると認めるとき" en "when deemed necessary in light of the capital adequacy status of the bank or of the bank and its subsidiaries, etc."] «銀行法».«第二十六条の命令の事実».«第二十六条第二項の命令の根拠とした状況»
attribute [provision "26/2", term "内閣府令・財務省令で定める銀行又は銀行及びその子会社等の自己資本の充実の状況に係る区分に応じ、それぞれ内閣府令・財務省令で定めるもの" en "what is specified by Cabinet Office Order and Ministry of Finance Order according to the category of capital adequacy"] «銀行法».«第二十六条の命令の事実».«区分に応じ内閣府令・財務省令で定める命令である»

/-- 第一項: 命令をする行政機関（第五十九条により、第一項の権限を当該銀行について行う行政機関）。 -/
@[provision "26/1", term "内閣総理大臣" en "the Prime Minister (the organ exercising the power under Article 59)"]
def «第二十六条の命令をする行政機関» (w : «第二十六条の命令の事実») («銀行» : Ref «民法».«人») :
    Ref «国家行政組織法».«行政機関» :=
  «権限を行う行政機関» w.«to権限の委任の事実» «第二十六条第一項の命令の権限» «銀行»

/-! ## 第一項 -/

/-- 子会社等: 当該銀行が子会社等（第十四条の二第二号）を有する。 -/
@[provision "26/1", term "その子会社等" en "its subsidiaries, etc. (the bank has some)"]
def «第二十六条_銀行が子会社等を有する» (w : «第二十六条の命令の事実») («銀行» : Ref «民法».«人») : Prop :=
  ∃ c ∈ «第十四条の二の子会社等の一覧» w.«to第十四条の二の銀行の事実» «銀行», c ≠ «銀行»

instance (w : «第二十六条の命令の事実») (b : Ref «民法».«人») :
    Decidable («第二十六条_銀行が子会社等を有する» w b) := by
  unfold «第二十六条_銀行が子会社等を有する»; infer_instance

/-- 第一項: 銀行の業務若しくは財産又は銀行及びその子会社等の財産の状況に照らして、当該銀行の業務の
健全かつ適切な運営を確保するため必要があると認めるとき（判断を要する事項。命令の相手方が当該銀行であり、
銀行及びその子会社等の財産の状況に照らす場合は、当該銀行が子会社等を有することを前提とする。）。 -/
@[provision "26/1", term "銀行の業務若しくは財産又は銀行及びその子会社等の財産の状況に照らして、当該銀行の業務の健全かつ適切な運営を確保するため必要があると認めるとき"
    en "when, in light of the status of the business or assets of the bank or of the assets of the bank and its subsidiaries, etc., it is deemed necessary to ensure the sound and appropriate operation of the bank's business" status "open"]
def «第二十六条_必要があると認めるとき» (w : «第二十六条の命令の事実») («銀行» : Ref «民法».«人»)
    («命令» : Ref «第二十六条の命令») : Prop :=
  «銀行法».«銀行» w.«to銀行の事実» «銀行» ∧
  w.«第二十六条の命令の相手方» «命令» = «銀行» ∧
  (match w.«第二十六条の判断の基礎とした状況» «命令» with
    | .«銀行の業務又は財産の状況» => True
    | .«銀行及びその子会社等の財産の状況» => «第二十六条_銀行が子会社等を有する» w «銀行») ∧
  w.«第二十六条_業務の健全かつ適切な運営を確保するため必要があると認める» «命令» = true

instance (w : «第二十六条の命令の事実») (b : Ref «民法».«人») (o : Ref «第二十六条の命令») :
    Decidable («第二十六条_必要があると認めるとき» w b o) := by
  unfold «第二十六条_必要があると認めるとき»; split <;> infer_instance

/-- 第一項: その必要の限度において（判断を要する事項）。 -/
@[provision "26/1", term "その必要の限度において"
    en "to the extent necessary" status "open"]
def «第二十六条_その必要の限度» (w : «第二十六条の命令の事実») («命令» : Ref «第二十六条の命令») : Prop :=
  w.«第二十六条_その必要の限度においてする» «命令» = true

instance (w : «第二十六条の命令の事実») (o : Ref «第二十六条の命令») :
    Decidable («第二十六条_その必要の限度» w o) := by
  unfold «第二十六条_その必要の限度»; infer_instance

/-- 第一項: 監督上必要な措置（判断を要する事項）。 -/
@[provision "26/1", term "監督上必要な措置"
    en "measures necessary for supervision" status "open"]
def «第二十六条_監督上必要な措置» (w : «第二十六条の命令の事実») («命令» : Ref «第二十六条の命令») : Prop :=
  w.«第二十六条_命ずる措置が監督上必要である» «命令» = true

instance (w : «第二十六条の命令の事実») (o : Ref «第二十六条の命令») :
    Decidable («第二十六条_監督上必要な措置» w o) := by
  unfold «第二十六条_監督上必要な措置»; infer_instance

/-- 第一項: 内閣総理大臣は、必要があると認めるときは、当該銀行に対し、措置を講ずべき事項及び期限を
示して改善計画の提出を求め、若しくは提出された改善計画の変更を命じ、又はその必要の限度において、期限を
付して業務の全部若しくは一部の停止を命じ、若しくは財産の供託その他監督上必要な措置を命ずることが
できる。 -/
@[provision "26/1", term "内閣総理大臣は、銀行の業務若しくは財産又は銀行及びその子会社等の財産の状況に照らして、当該銀行の業務の健全かつ適切な運営を確保するため必要があると認めるときは、当該銀行に対し、措置を講ずべき事項及び期限を示して、当該銀行の経営の健全性を確保するための改善計画の提出を求め、若しくは提出された改善計画の変更を命じ、又はその必要の限度において、期限を付して当該銀行の業務の全部若しくは一部の停止を命じ、若しくは当該銀行の財産の供託その他監督上必要な措置を命ずることができる"
    en "The Prime Minister may, when, in light of the status of the business or assets of a bank or of the assets of the bank and its subsidiaries, etc., deeming it necessary to ensure the sound and appropriate operation of the bank's business, request an improvement plan, order its change, or, to the extent necessary, order suspension of business, deposit of assets or other measures necessary for supervision"]
def «第二十六条第一項の命令をすることができる» (w : «第二十六条の命令の事実») («銀行» : Ref «民法».«人»)
    («命令» : Ref «第二十六条の命令») : Prop :=
  «第二十六条_必要があると認めるとき» w «銀行» «命令» ∧
  (match w.«第二十六条の命令の内容» «命令» with
    | .«改善計画の提出の求め» t =>
      w.«第二十六条_措置を講ずべき事項を示した» «命令» = true ∧ w.«第二十六条の命令の日» «命令» ≤ t
    | .«改善計画の変更の命令» => w.«第二十六条_改善計画が提出されている» «命令» = true
    | .«業務の停止の命令» _ t =>
      «第二十六条_その必要の限度» w «命令» ∧ w.«第二十六条の命令の日» «命令» ≤ t
    | .«財産の供託の命令» => «第二十六条_その必要の限度» w «命令»
    | .«その他監督上必要な措置の命令» =>
      «第二十六条_その必要の限度» w «命令» ∧ «第二十六条_監督上必要な措置» w «命令»)

instance (w : «第二十六条の命令の事実») (b : Ref «民法».«人») (o : Ref «第二十六条の命令») :
    Decidable («第二十六条第一項の命令をすることができる» w b o) := by
  unfold «第二十六条第一項の命令をすることができる»; split <;> infer_instance

/-- 第一項: 当該命令が業務の全部又は一部の停止の命令である（第二十八条が参照する。）。 -/
@[provision "26/1", term "当該銀行の業務の全部若しくは一部の停止" en "suspension of all or part of the bank's business (the order is one)"]
def «第二十六条第一項の業務の停止の命令である» (w : «第二十六条の命令の事実») («命令» : Ref «第二十六条の命令») :
    Prop :=
  match w.«第二十六条の命令の内容» «命令» with
  | .«業務の停止の命令» _ _ => True
  | _ => False

instance (w : «第二十六条の命令の事実») (o : Ref «第二十六条の命令») :
    Decidable («第二十六条第一項の業務の停止の命令である» w o) := by
  unfold «第二十六条第一項の業務の停止の命令である»; split <;> infer_instance

/-! ## 第二項 -/

/-- 第二項: 命令が、内閣府令・財務省令で定める銀行又は銀行及びその子会社等の自己資本の充実の状況に係る
区分に応じ、それぞれ同令で定めるものである（委任事項）。 -/
@[provision "26/2", term "内閣府令・財務省令で定める銀行又は銀行及びその子会社等の自己資本の充実の状況に係る区分に応じ、それぞれ内閣府令・財務省令で定めるもの" en "order specified by Cabinet Office Order and Ministry of Finance Order according to the category of capital adequacy" status "delegated"]
def «第二十六条第二項の区分に応じ定める命令» (w : «第二十六条の命令の事実») («命令» : Ref «第二十六条の命令») :
    Prop :=
  w.«区分に応じ内閣府令・財務省令で定める命令である» «命令» = true

instance (w : «第二十六条の命令の事実») (o : Ref «第二十六条の命令») :
    Decidable («第二十六条第二項の区分に応じ定める命令» w o) := by
  unfold «第二十六条第二項の区分に応じ定める命令»; infer_instance

/-- 第二項: 前項の規定による命令（改善計画の提出を求めることを含む。）であつて、銀行又は銀行及びその
子会社等の自己資本の充実の状況によつて必要があると認めるときにするものは、内閣府令・財務省令で定める
区分に応じ、それぞれ同令で定めるものでなければならない。自己資本の充実の状況によらない命令には
適用がない。 -/
@[provision "26/2", term "銀行又は銀行及びその子会社等の自己資本の充実の状況によつて必要があると認めるときにするものは、内閣府令・財務省令で定める銀行又は銀行及びその子会社等の自己資本の充実の状況に係る区分に応じ、それぞれ内閣府令・財務省令で定めるもの"
    en "those made when deemed necessary in light of capital adequacy status are what is specified according to the category of capital adequacy"]
def «第二十六条第二項に適合する» (w : «第二十六条の命令の事実») («銀行» : Ref «民法».«人»)
    («命令» : Ref «第二十六条の命令») : Prop :=
  ∀ s ∈ (w.«第二十六条第二項の命令の根拠とした状況» «命令»).toList,
    (s = .«銀行及びその子会社等の自己資本の充実の状況» → «第二十六条_銀行が子会社等を有する» w «銀行») ∧
    «第二十六条第二項の区分に応じ定める命令» w «命令»

instance (w : «第二十六条の命令の事実») (b : Ref «民法».«人») (o : Ref «第二十六条の命令») :
    Decidable («第二十六条第二項に適合する» w b o) := by
  unfold «第二十六条第二項に適合する»; infer_instance

/-- 第一項・第二項: 内閣総理大臣が当該銀行に対し当該命令をすることができる（第一項の要件を満たし、第二項に
適合する。）。 -/
@[provision "26/2", term "前項の規定による命令（改善計画の提出を求めることを含む。）であつて、銀行又は銀行及びその子会社等の自己資本の充実の状況によつて必要があると認めるときにするものは、内閣府令・財務省令で定める銀行又は銀行及びその子会社等の自己資本の充実の状況に係る区分に応じ、それぞれ内閣府令・財務省令で定めるものでなければならない"
    en "An order under the preceding paragraph (including a request for an improvement plan) made when deemed necessary in light of capital adequacy status must be what is specified according to the category of capital adequacy"]
def «第二十六条の命令をすることができる» (w : «第二十六条の命令の事実») («銀行» : Ref «民法».«人»)
    («命令» : Ref «第二十六条の命令») : Prop :=
  «第二十六条第一項の命令をすることができる» w «銀行» «命令» ∧ «第二十六条第二項に適合する» w «銀行» «命令»

instance (w : «第二十六条の命令の事実») (b : Ref «民法».«人») (o : Ref «第二十六条の命令») :
    Decidable («第二十六条の命令をすることができる» w b o) := by
  unfold «第二十六条の命令をすることができる»; infer_instance

end «銀行法»
