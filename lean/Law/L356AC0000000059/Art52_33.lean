import Horei
import Law.L356AC0000000059.Art2
import Law.L356AC0000000059.Art52_25
import Law.L356AC0000000059.Art52_29
import Law.L356AC0000000059.Art59

/-! # 銀行法 第五十二条の三十三（銀行持株会社に対する改善計画の提出の求め等）

第一項（内閣総理大臣による銀行持株会社に対する改善計画の提出の求め、改善計画の変更命令、監督上必要な
措置の命令）、第二項（銀行持株会社及びその子会社等の自己資本の充実の状況による命令は、内閣府令・財務省令で
定める区分に応じ同令で定めるものでなければならない）、第三項（第一項の命令をした場合の、子会社である銀行に
対する措置命令）を符号化する。

関係による符号化（`Horei.Relation`）:
* 銀行持株会社と銀行は人（`Ref «民法».«人»`）であり、銀行持株会社であるかは第二条第十三項の `«銀行持株会社»`、
  子会社は同条第八項の `«子会社»`、「子会社等」は第五十二条の二十五の `«第五十二条の二十五の子会社等の一覧»`
  （この節において同じ。）で判定する。状況は第五十二条の二十五の `«第五十二条の二十五の銀行持株会社の事実»` を
  拡張する（`«第五十二条の三十三の事実»`）。
* 第一項の命令（改善計画の提出の求めを含む。）の一つ一つは実体（`«第五十二条の三十三の命令»`）であり、
  その命令に係る子会社である銀行、判断の基礎とした状況、命令の日と内容、各要件の判断はその命令の事実とする。
  命令の相手方の銀行持株会社は規定の引数である。第二項の「自己資本の充実の状況によつて必要があると認めるときに
  するもの」であるか、区分に応じ同令で定めるものであるかも命令の事実とする（参照符号化の
  `«第五十二条の三十三第二項の命令の事実»` の記録は置かない。）。
* 第三項の命令の一つ一つも実体（`«第五十二条の三十三第三項の命令»`）であり、それに先立つ第一項の命令と、
  特に必要があると認めるか、措置が必要なものであるかはその命令の事実とする。相手方の銀行は規定の引数である。
  参照符号化の「第三項の命令がない」場合（`none`）は、第三項の命令の実体がない場合として、規定の対象外となる。
* 参照符号化の `«第五十二条の三十三の銀行持株会社»`（記録から相手方を取り出す補助）は引数に置き換わり、
  `«第五十二条の三十三_番号の者が子会社である銀行»` は、第五十二条の二十九の定義
  `«第五十二条の二十九_子会社である銀行»`（当該銀行持株会社の子会社である銀行）を呼ぶことになる（本条に置いていた
  同じ定義の写しは削除した。）。
* 「必要があると認める」「特に必要があると認める」「その必要の限度において」「監督上必要な措置」
  「業務の健全かつ適切な運営を確保するために必要な措置」は判断を要する事項（`status "open"`）とする。
* 第二項の区分及び区分に応じた命令は内閣府令・財務省令で定めるので、命令が区分に応じて
  同令で定めるものであるかを `status "delegated"` の入力とする。
* 本条は内閣総理大臣の権限（「できる」）であり、義務を課さない。命令をすることができるかを `Prop` で
  表す。命令を受けた者の義務は命令の内容によるので、本条では符号化しない。第一項・第三項の権限は定数
  （`«第五十二条の三十三第一項の命令の権限»`、`«第五十二条の三十三第三項の命令の権限»`）として名指す
  （第五十九条により委任される。）。
-/

-- lint: allow obligors 52_33/2 第二項は「銀行持株会社及びその子会社等の自己資本の充実の状況」によつてする命令の内容の制限であり、銀行持株会社にも子会社等にも義務を課さない。

open Horei

namespace «銀行法»

instrument "356AC0000000059" "356AC0000000059_20260812_508AC0000000064" "法律" "銀行法"

/-! ## 権限 -/

/-- 第一項: 銀行持株会社に対し、改善計画の提出を求め、若しくは提出された改善計画の変更を命じ、又は監督上
必要な措置を命ずる権限。 -/
@[provision "52_33/1", term "当該銀行持株会社に対し、措置を講ずべき事項及び期限を示して、当該銀行の経営の健全性を確保するための改善計画の提出を求め、若しくは提出された改善計画の変更を命じ、又はその必要の限度において監督上必要な措置を命ずることができる"
    en "may order the bank holding company, indicating the matters for measures and a deadline, to submit an improvement plan to ensure the soundness of the bank's management, change a submitted plan, or, to the extent necessary, take measures necessary for supervision"]
def «第五十二条の三十三第一項の命令の権限» : Ref «権限» := named% "銀行法第五十二条の三十三第一項の命令"

/-- 第三項: 銀行持株会社の子会社である銀行に対し、必要な措置を命ずる権限。 -/
@[provision "52_33/3", term "当該銀行持株会社の子会社である銀行に対し、その業務の健全かつ適切な運営を確保するために必要な措置を命ずることができる"
    en "may order the subsidiary bank of the bank holding company to take measures necessary to ensure the sound and appropriate management of its business"]
def «第五十二条の三十三第三項の命令の権限» : Ref «権限» := named% "銀行法第五十二条の三十三第三項の命令"

/-! ## 事実 -/

/-- 第一項: 必要があると認める根拠とした状況。 -/
@[provision "52_33/1", term "銀行持株会社の業務又は銀行持株会社及びその子会社等の財産の状況"
    en "status of the business of the bank holding company or of the property of it and its subsidiaries, etc. (basis of the judgment)"]
inductive «第五十二条の三十三第一項の判断の基礎» where
  /-- 銀行持株会社の業務の状況。 -/
  | «銀行持株会社の業務の状況»
  /-- 銀行持株会社及びその子会社等の財産の状況。 -/
  | «銀行持株会社及びその子会社等の財産の状況»
  deriving Repr, DecidableEq
attribute [provision "52_33/1", term "銀行持株会社の業務" en "the business of the bank holding company"] «銀行法».«第五十二条の三十三第一項の判断の基礎».«銀行持株会社の業務の状況»
attribute [provision "52_33/1", term "銀行持株会社及びその子会社等の財産の状況" en "status of the property of the bank holding company and its subsidiaries, etc."] «銀行法».«第五十二条の三十三第一項の判断の基礎».«銀行持株会社及びその子会社等の財産の状況»

/-- 第一項: 内閣総理大臣が銀行持株会社に対してする命令（改善計画の提出の求めを含む。）の内容。 -/
@[provision "52_33/1", term "措置を講ずべき事項及び期限を示して、当該銀行の経営の健全性を確保するための改善計画の提出を求め、若しくは提出された改善計画の変更を命じ、又はその必要の限度において監督上必要な措置"
    en "request for an improvement plan, order to change it, or order of measures necessary for supervision (kind of order)"]
inductive «第五十二条の三十三第一項の命令» where
  /-- 措置を講ずべき事項及び期限を示して、当該銀行の経営の健全性を確保するための改善計画の提出を
  求めること（示した期限）。 -/
  | «改善計画の提出の求め» («第五十二条の三十三の改善計画の提出の求めで示した期限» : Date)
  /-- 提出された改善計画の変更を命ずること。 -/
  | «改善計画の変更の命令»
  /-- その必要の限度において監督上必要な措置を命ずること。 -/
  | «監督上必要な措置の命令»
  deriving Repr, DecidableEq
attribute [provision "52_33/1", term "措置を講ずべき事項及び期限を示して、当該銀行の経営の健全性を確保するための改善計画の提出を求め" en "requesting, with the matters for measures and a deadline, an improvement plan to ensure the soundness of the bank's management"] «銀行法».«第五十二条の三十三第一項の命令».«改善計画の提出の求め»
attribute [provision "52_33/1", term "提出された改善計画の変更を命じ" en "ordering a change to the submitted improvement plan"] «銀行法».«第五十二条の三十三第一項の命令».«改善計画の変更の命令»
attribute [provision "52_33/1", term "その必要の限度において監督上必要な措置" en "measures necessary for supervision, to the extent necessary"] «銀行法».«第五十二条の三十三第一項の命令».«監督上必要な措置の命令»

/-- 第一項: 内閣総理大臣が銀行持株会社に対してし、又はしようとする一の命令（改善計画の提出の求めを含む。）。 -/
@[provision "52_33/2", term "前項の規定による命令（改善計画の提出を求めることを含む。次項において同じ。）"
    en "an order under the preceding paragraph (including a request to submit an improvement plan)", entity]
structure «第五十二条の三十三の命令» where
  deriving Repr, DecidableEq

/-- 第三項: 内閣総理大臣が銀行持株会社の子会社である銀行に対してし、又はしようとする一の措置命令。 -/
@[provision "52_33/3", term "その業務の健全かつ適切な運営を確保するために必要な措置を命ずる"
    en "an order to take measures necessary to ensure the sound and appropriate management of its business", entity]
structure «第五十二条の三十三第三項の命令» where
  deriving Repr, DecidableEq

/-- 第五十二条の三十三の判断に必要な、銀行持株会社に対する命令とその子会社である銀行に対する命令に関する
事実（命令ごと）。 -/
@[provision "52_33", situation]
structure «第五十二条の三十三の事実» extends «第五十二条の二十五の銀行持株会社の事実» where
  /-- 第一項: その命令によりその業務の健全かつ適切な運営の確保が問題となる、当該銀行持株会社の子会社である
  銀行。 -/
  «第五十二条の三十三の命令に係る銀行» : Ref «第五十二条の三十三の命令» → Ref «民法».«人»
  /-- 第一項: 必要があると認める根拠とした状況。 -/
  «第五十二条の三十三の判断の基礎とした状況» : Ref «第五十二条の三十三の命令» → «第五十二条の三十三第一項の判断の基礎»
  /-- 第一項: 内閣総理大臣が、当該状況に照らして、当該銀行の業務の健全かつ適切な運営を確保するため必要がある
  と認めるか（判断を要する事項）。 -/
  «第五十二条の三十三_業務の健全かつ適切な運営を確保するため必要があると認める» :
    Ref «第五十二条の三十三の命令» → Bool
  /-- 第一項: 命令の日。 -/
  «第五十二条の三十三の命令の日» : Ref «第五十二条の三十三の命令» → Date
  /-- 第一項: 命令の内容。 -/
  «第五十二条の三十三の命令の内容» : Ref «第五十二条の三十三の命令» → «第五十二条の三十三第一項の命令»
  /-- 第一項: 改善計画の提出を求めるとき、措置を講ずべき事項を示したか。 -/
  «第五十二条の三十三_措置を講ずべき事項を示した» : Ref «第五十二条の三十三の命令» → Bool
  /-- 第一項: 改善計画の変更を命ずるとき、当該銀行持株会社から改善計画が提出されているか。 -/
  «第五十二条の三十三_改善計画が提出されている» : Ref «第五十二条の三十三の命令» → Bool
  /-- 第一項: 監督上必要な措置の命令が、その必要の限度においてするものであるか（判断を要する事項）。 -/
  «第五十二条の三十三_その必要の限度においてする» : Ref «第五十二条の三十三の命令» → Bool
  /-- 第一項: 命ずる措置が監督上必要なものであるか（判断を要する事項）。 -/
  «第五十二条の三十三_命ずる措置が監督上必要である» : Ref «第五十二条の三十三の命令» → Bool
  /-- 第二項: 命令が、銀行持株会社及びその子会社等の自己資本の充実の状況によつて必要があると認めてするもので
  あるか。 -/
  «第五十二条の三十三_自己資本の充実の状況によつて必要があると認めてする» : Ref «第五十二条の三十三の命令» → Bool
  /-- 第二項: 命令が、内閣府令・財務省令で定める銀行持株会社及びその子会社等の自己資本の充実の状況に係る
  区分に応じ、同令で定めるものであるか（委任事項。自己資本の充実の状況による命令についてのみ問う。）。 -/
  «第五十二条の三十三_区分に応じ内閣府令・財務省令で定める命令である» : Ref «第五十二条の三十三の命令» → Bool
  /-- 第三項: その命令に先立つ、当該銀行持株会社に対する第一項の規定による命令。 -/
  «第五十二条の三十三第三項の命令に先立つ第一項の命令» :
    Ref «第五十二条の三十三第三項の命令» → Ref «第五十二条の三十三の命令»
  /-- 第三項: 内閣総理大臣が、第一項の命令に係る措置の実施の状況に照らして特に必要があると認めるか（判断を
  要する事項）。 -/
  «第五十二条の三十三第三項_措置の実施の状況に照らして特に必要があると認める» :
    Ref «第五十二条の三十三第三項の命令» → Bool
  /-- 第三項: 命ずる措置が、当該銀行の業務の健全かつ適切な運営を確保するために必要なものであるか（判断を
  要する事項）。 -/
  «第五十二条の三十三第三項_命ずる措置が業務の健全かつ適切な運営を確保するために必要である» :
    Ref «第五十二条の三十三第三項の命令» → Bool
attribute [provision "52_33/1", term "当該銀行持株会社の子会社である銀行" en "subsidiary bank of the bank holding company"] «銀行法».«第五十二条の三十三の事実».«第五十二条の三十三の命令に係る銀行»
attribute [provision "52_33/1", term "銀行持株会社の業務又は銀行持株会社及びその子会社等の財産の状況に照らして" en "in light of the status of the business of the bank holding company or of the property of it and its subsidiaries, etc."] «銀行法».«第五十二条の三十三の事実».«第五十二条の三十三の判断の基礎とした状況»
attribute [provision "52_33/1", term "業務の健全かつ適切な運営を確保するため必要があると認める" actor "内閣総理大臣" en "deems it necessary to ensure the sound and appropriate management of the bank's business"] «銀行法».«第五十二条の三十三の事実».«第五十二条の三十三_業務の健全かつ適切な運営を確保するため必要があると認める»
attribute [provision "52_33/1", term "命ずる" actor "内閣総理大臣" en "orders (date of the order)"] «銀行法».«第五十二条の三十三の事実».«第五十二条の三十三の命令の日»
attribute [provision "52_33/1", term "措置を講ずべき事項及び期限を示して、当該銀行の経営の健全性を確保するための改善計画の提出を求め、若しくは提出された改善計画の変更を命じ、又はその必要の限度において監督上必要な措置を命ずる" en "orders a request for an improvement plan, its change, or measures necessary for supervision (content of the order)"] «銀行法».«第五十二条の三十三の事実».«第五十二条の三十三の命令の内容»
attribute [provision "52_33/1", term "措置を講ずべき事項及び期限を示し" actor "内閣総理大臣" en "indicates the matters for which measures are to be taken and the deadline"] «銀行法».«第五十二条の三十三の事実».«第五十二条の三十三_措置を講ずべき事項を示した»
attribute [provision "52_33/1", term "提出された改善計画" en "a submitted improvement plan"] «銀行法».«第五十二条の三十三の事実».«第五十二条の三十三_改善計画が提出されている»
attribute [provision "52_33/3", term "銀行持株会社に対し第一項の規定による命令をした" actor "内閣総理大臣" en "made an order under paragraph (1) to the bank holding company"] «銀行法».«第五十二条の三十三の事実».«第五十二条の三十三第三項の命令に先立つ第一項の命令»
attribute [provision "52_33/1", term "その必要の限度において" en "to the extent necessary" status "open"] «銀行法».«第五十二条の三十三の事実».«第五十二条の三十三_その必要の限度においてする»
attribute [provision "52_33/1", term "監督上必要な措置" en "measures necessary for supervision" status "open"] «銀行法».«第五十二条の三十三の事実».«第五十二条の三十三_命ずる措置が監督上必要である»
attribute [provision "52_33/2", term "銀行持株会社及びその子会社等の自己資本の充実の状況によつて必要があると認めるとき" actor "内閣総理大臣" en "when deemed necessary in light of the capital adequacy status of the bank holding company and its subsidiaries, etc."] «銀行法».«第五十二条の三十三の事実».«第五十二条の三十三_自己資本の充実の状況によつて必要があると認めてする»
attribute [provision "52_33/2", term "内閣府令・財務省令で定める銀行持株会社及びその子会社等の自己資本の充実の状況に係る区分に応じ内閣府令・財務省令で定めるもの" en "what is specified by Cabinet Office Order and Ministry of Finance Order according to the category of capital adequacy" status "delegated"] «銀行法».«第五十二条の三十三の事実».«第五十二条の三十三_区分に応じ内閣府令・財務省令で定める命令である»
attribute [provision "52_33/3", term "当該命令に係る措置の実施の状況に照らして特に必要があると認めるとき" actor "内閣総理大臣" en "when deemed particularly necessary in light of the implementation of the measures under that order" status "open"] «銀行法».«第五十二条の三十三の事実».«第五十二条の三十三第三項_措置の実施の状況に照らして特に必要があると認める»
attribute [provision "52_33/3", term "業務の健全かつ適切な運営を確保するために必要な措置" en "measures necessary to ensure the sound and appropriate management of its business" status "open"] «銀行法».«第五十二条の三十三の事実».«第五十二条の三十三第三項_命ずる措置が業務の健全かつ適切な運営を確保するために必要である»

/-! ## 第一項 -/

/-- 第一項: 当該銀行持株会社が子会社等（第五十二条の二十五）を有する。 -/
@[provision "52_33/1", term "その子会社等" en "its subsidiaries, etc. (the bank holding company has some)"]
def «第五十二条の三十三_銀行持株会社が子会社等を有する» (w : «第五十二条の三十三の事実»)
    («銀行持株会社» : Ref «民法».«人») : Prop :=
  ∃ c ∈ «第五十二条の二十五の子会社等の一覧» w.«to第五十二条の二十五の銀行持株会社の事実» «銀行持株会社»,
    c ≠ «銀行持株会社»

instance (w : «第五十二条の三十三の事実») (h : Ref «民法».«人») :
    Decidable («第五十二条の三十三_銀行持株会社が子会社等を有する» w h) := by
  unfold «第五十二条の三十三_銀行持株会社が子会社等を有する»; infer_instance

/-- 第一項: 銀行持株会社の業務又は銀行持株会社及びその子会社等の財産の状況に照らして、当該銀行持株会社の
子会社である銀行の業務の健全かつ適切な運営を確保するため必要があると認めるとき（判断を要する事項）。 -/
@[provision "52_33/1", term "銀行持株会社の業務又は銀行持株会社及びその子会社等の財産の状況に照らして、当該銀行持株会社の子会社である銀行の業務の健全かつ適切な運営を確保するため必要があると認めるとき"
    en "when deemed necessary, in light of the status of the business of the bank holding company or of the property of it and its subsidiaries, etc., to ensure the sound and appropriate management of the business of its subsidiary bank"
    status "open"]
def «第五十二条の三十三_必要があると認めるとき» (w : «第五十二条の三十三の事実») («銀行持株会社» : Ref «民法».«人»)
    («命令» : Ref «第五十二条の三十三の命令») : Prop :=
  «銀行法».«銀行持株会社» w.«to持株会社の事実» «銀行持株会社» ∧
  «第五十二条の二十九_子会社である銀行» w.«to持株会社の事実» «銀行持株会社»
    (w.«第五十二条の三十三の命令に係る銀行» «命令») ∧
  (match w.«第五十二条の三十三の判断の基礎とした状況» «命令» with
    | .«銀行持株会社の業務の状況» => True
    | .«銀行持株会社及びその子会社等の財産の状況» =>
      «第五十二条の三十三_銀行持株会社が子会社等を有する» w «銀行持株会社») ∧
  w.«第五十二条の三十三_業務の健全かつ適切な運営を確保するため必要があると認める» «命令» = true

instance (w : «第五十二条の三十三の事実») (h : Ref «民法».«人») (k : Ref «第五十二条の三十三の命令») :
    Decidable («第五十二条の三十三_必要があると認めるとき» w h k) := by
  unfold «第五十二条の三十三_必要があると認めるとき»; split <;> infer_instance

/-- 第一項: その必要の限度において（判断を要する事項）。 -/
@[provision "52_33/1", term "その必要の限度において"
    en "to the extent necessary" status "open"]
def «第五十二条の三十三_その必要の限度» (w : «第五十二条の三十三の事実») («命令» : Ref «第五十二条の三十三の命令») :
    Prop :=
  w.«第五十二条の三十三_その必要の限度においてする» «命令» = true

instance (w : «第五十二条の三十三の事実») (k : Ref «第五十二条の三十三の命令») :
    Decidable («第五十二条の三十三_その必要の限度» w k) := by
  unfold «第五十二条の三十三_その必要の限度»; infer_instance

/-- 第一項: 監督上必要な措置（判断を要する事項）。 -/
@[provision "52_33/1", term "監督上必要な措置"
    en "measures necessary for supervision" status "open"]
def «第五十二条の三十三_監督上必要な措置» (w : «第五十二条の三十三の事実») («命令» : Ref «第五十二条の三十三の命令») :
    Prop :=
  w.«第五十二条の三十三_命ずる措置が監督上必要である» «命令» = true

instance (w : «第五十二条の三十三の事実») (k : Ref «第五十二条の三十三の命令») :
    Decidable («第五十二条の三十三_監督上必要な措置» w k) := by
  unfold «第五十二条の三十三_監督上必要な措置»; infer_instance

/-- 第一項: 内閣総理大臣は、銀行持株会社の業務又は銀行持株会社及びその子会社等の財産の状況に照らして、
当該銀行持株会社の子会社である銀行の業務の健全かつ適切な運営を確保するため必要があると認めるときは、
当該銀行持株会社に対し、措置を講ずべき事項及び期限を示して、当該銀行の経営の健全性を確保するための
改善計画の提出を求め、若しくは提出された改善計画の変更を命じ、又はその必要の限度において監督上必要な
措置を命ずることができる。 -/
@[provision "52_33/1", term "内閣総理大臣は、銀行持株会社の業務又は銀行持株会社及びその子会社等の財産の状況に照らして、当該銀行持株会社の子会社である銀行の業務の健全かつ適切な運営を確保するため必要があると認めるときは、当該銀行持株会社に対し、措置を講ずべき事項及び期限を示して、当該銀行の経営の健全性を確保するための改善計画の提出を求め、若しくは提出された改善計画の変更を命じ、又はその必要の限度において監督上必要な措置を命ずることができる"
    en "the Prime Minister may, when deemed necessary in light of the status of the business of a bank holding company or of the property of it and its subsidiaries, etc. to ensure the sound and appropriate management of the business of its subsidiary bank, order the holding company, indicating the matters for measures and a deadline, to submit an improvement plan, change a submitted plan, or, to the extent necessary, take measures necessary for supervision"]
def «第五十二条の三十三第一項の命令をすることができる» (w : «第五十二条の三十三の事実»)
    («銀行持株会社» : Ref «民法».«人») («命令» : Ref «第五十二条の三十三の命令») : Prop :=
  «第五十二条の三十三_必要があると認めるとき» w «銀行持株会社» «命令» ∧
  (match w.«第五十二条の三十三の命令の内容» «命令» with
    | .«改善計画の提出の求め» t =>
      w.«第五十二条の三十三_措置を講ずべき事項を示した» «命令» = true ∧ w.«第五十二条の三十三の命令の日» «命令» ≤ t
    | .«改善計画の変更の命令» => w.«第五十二条の三十三_改善計画が提出されている» «命令» = true
    | .«監督上必要な措置の命令» =>
      «第五十二条の三十三_その必要の限度» w «命令» ∧ «第五十二条の三十三_監督上必要な措置» w «命令»)

instance (w : «第五十二条の三十三の事実») (h : Ref «民法».«人») (k : Ref «第五十二条の三十三の命令») :
    Decidable («第五十二条の三十三第一項の命令をすることができる» w h k) := by
  unfold «第五十二条の三十三第一項の命令をすることができる»; split <;> infer_instance

/-! ## 第二項 -/

/-- 第二項: 命令が、内閣府令・財務省令で定める銀行持株会社及びその子会社等の自己資本の充実の状況に
係る区分に応じ、同令で定めるものである（委任事項）。 -/
@[provision "52_33/2",
    term "内閣府令・財務省令で定める銀行持株会社及びその子会社等の自己資本の充実の状況に係る区分に応じ内閣府令・財務省令で定めるもの" en "order specified by Cabinet Office Order and Ministry of Finance Order according to the category of capital adequacy of a bank holding company and its subsidiaries" status "delegated"]
def «第五十二条の三十三第二項の区分に応じ定める命令» (w : «第五十二条の三十三の事実»)
    («命令» : Ref «第五十二条の三十三の命令») : Prop :=
  w.«第五十二条の三十三_区分に応じ内閣府令・財務省令で定める命令である» «命令» = true

instance (w : «第五十二条の三十三の事実») (k : Ref «第五十二条の三十三の命令») :
    Decidable («第五十二条の三十三第二項の区分に応じ定める命令» w k) := by
  unfold «第五十二条の三十三第二項の区分に応じ定める命令»; infer_instance

/-- 第二項: 前項の規定による命令（改善計画の提出を求めることを含む。）であつて、銀行持株会社及びその
子会社等の自己資本の充実の状況によつて必要があると認めるときにするものは、内閣府令・財務省令で定める
区分に応じ同令で定めるものでなければならない。自己資本の充実の状況によらない命令には適用がない。 -/
@[provision "52_33/2", term "銀行持株会社及びその子会社等の自己資本の充実の状況によつて必要があると認めるときにするものは、内閣府令・財務省令で定める銀行持株会社及びその子会社等の自己資本の充実の状況に係る区分に応じ内閣府令・財務省令で定めるもの"
    en "an order made when deemed necessary in light of capital adequacy is one specified by Cabinet Office Order and Ministry of Finance Order according to the category of capital adequacy"]
def «第五十二条の三十三第二項に適合する» (w : «第五十二条の三十三の事実») («銀行持株会社» : Ref «民法».«人»)
    («命令» : Ref «第五十二条の三十三の命令») : Prop :=
  w.«第五十二条の三十三_自己資本の充実の状況によつて必要があると認めてする» «命令» = true →
    «第五十二条の三十三_銀行持株会社が子会社等を有する» w «銀行持株会社» ∧
    «第五十二条の三十三第二項の区分に応じ定める命令» w «命令»

instance (w : «第五十二条の三十三の事実») (h : Ref «民法».«人») (k : Ref «第五十二条の三十三の命令») :
    Decidable («第五十二条の三十三第二項に適合する» w h k) := by
  unfold «第五十二条の三十三第二項に適合する»; infer_instance

/-- 第一項・第二項: 内閣総理大臣が銀行持株会社に対し当該命令をすることができる（第一項の要件を満たし、
第二項に適合する。）。 -/
@[provision "52_33/2", term "前項の規定による命令（改善計画の提出を求めることを含む。次項において同じ。）であつて、銀行持株会社及びその子会社等の自己資本の充実の状況によつて必要があると認めるときにするものは、内閣府令・財務省令で定める銀行持株会社及びその子会社等の自己資本の充実の状況に係る区分に応じ内閣府令・財務省令で定めるものでなければならない"
    en "an order under the preceding paragraph (including a request for an improvement plan) made when deemed necessary in light of the capital adequacy of the bank holding company and its subsidiaries, etc. must be one specified by Cabinet Office Order and Ministry of Finance Order according to the category of capital adequacy"]
def «第五十二条の三十三の命令をすることができる» (w : «第五十二条の三十三の事実») («銀行持株会社» : Ref «民法».«人»)
    («命令» : Ref «第五十二条の三十三の命令») : Prop :=
  «第五十二条の三十三第一項の命令をすることができる» w «銀行持株会社» «命令» ∧
  «第五十二条の三十三第二項に適合する» w «銀行持株会社» «命令»

instance (w : «第五十二条の三十三の事実») (h : Ref «民法».«人») (k : Ref «第五十二条の三十三の命令») :
    Decidable («第五十二条の三十三の命令をすることができる» w h k) := by
  unfold «第五十二条の三十三の命令をすることができる»; infer_instance

/-! ## 第三項 -/

/-- 第三項: 第一項の命令に係る措置の実施の状況に照らして特に必要があると認めるとき（判断を要する
事項）。 -/
@[provision "52_33/3", term "当該命令に係る措置の実施の状況に照らして特に必要があると認めるとき" actor "内閣総理大臣"
    en "when deemed particularly necessary in light of the implementation of the measures under that order"
    status "open"]
def «第五十二条の三十三第三項_特に必要があると認めるとき» (w : «第五十二条の三十三の事実»)
    («第三項の命令» : Ref «第五十二条の三十三第三項の命令») : Prop :=
  w.«第五十二条の三十三第三項_措置の実施の状況に照らして特に必要があると認める» «第三項の命令» = true

instance (w : «第五十二条の三十三の事実») (c : Ref «第五十二条の三十三第三項の命令») :
    Decidable («第五十二条の三十三第三項_特に必要があると認めるとき» w c) := by
  unfold «第五十二条の三十三第三項_特に必要があると認めるとき»; infer_instance

/-- 第三項: 当該銀行の業務の健全かつ適切な運営を確保するために必要な措置（判断を要する事項）。 -/
@[provision "52_33/3", term "業務の健全かつ適切な運営を確保するために必要な措置"
    en "measures necessary to ensure the sound and appropriate management of its business"
    status "open"]
def «第五十二条の三十三第三項_業務の健全かつ適切な運営を確保するために必要な措置» (w : «第五十二条の三十三の事実»)
    («第三項の命令» : Ref «第五十二条の三十三第三項の命令») : Prop :=
  w.«第五十二条の三十三第三項_命ずる措置が業務の健全かつ適切な運営を確保するために必要である» «第三項の命令» = true

instance (w : «第五十二条の三十三の事実») (c : Ref «第五十二条の三十三第三項の命令») :
    Decidable («第五十二条の三十三第三項_業務の健全かつ適切な運営を確保するために必要な措置» w c) := by
  unfold «第五十二条の三十三第三項_業務の健全かつ適切な運営を確保するために必要な措置»; infer_instance

/-- 第三項: 内閣総理大臣は、銀行持株会社に対し第一項の規定による命令をした場合において、当該命令に
係る措置の実施の状況に照らして特に必要があると認めるときは、当該銀行持株会社の子会社である銀行に対し、
その業務の健全かつ適切な運営を確保するために必要な措置を命ずることができる。先立つ第一項の命令は、その
銀行持株会社に対してすることができたものでなければならない。 -/
@[provision "52_33/3", term "内閣総理大臣は、銀行持株会社に対し第一項の規定による命令をした場合において、当該命令に係る措置の実施の状況に照らして特に必要があると認めるときは、当該銀行持株会社の子会社である銀行に対し、その業務の健全かつ適切な運営を確保するために必要な措置を命ずることができる"
    en "the Prime Minister may, having made an order under paragraph (1) to a bank holding company, when deemed particularly necessary in light of the implementation of the measures under that order, order its subsidiary bank to take measures necessary to ensure the sound and appropriate management of its business"]
def «第五十二条の三十三第三項の命令をすることができる» (w : «第五十二条の三十三の事実»)
    («銀行持株会社» «銀行» : Ref «民法».«人») («第三項の命令» : Ref «第五十二条の三十三第三項の命令») : Prop :=
  «第五十二条の三十三の命令をすることができる» w «銀行持株会社»
    (w.«第五十二条の三十三第三項の命令に先立つ第一項の命令» «第三項の命令») ∧
  «第五十二条の二十九_子会社である銀行» w.«to持株会社の事実» «銀行持株会社» «銀行» ∧
  «第五十二条の三十三第三項_特に必要があると認めるとき» w «第三項の命令» ∧
  «第五十二条の三十三第三項_業務の健全かつ適切な運営を確保するために必要な措置» w «第三項の命令»

instance (w : «第五十二条の三十三の事実») (h b : Ref «民法».«人») (c : Ref «第五十二条の三十三第三項の命令») :
    Decidable («第五十二条の三十三第三項の命令をすることができる» w h b c) := by
  unfold «第五十二条の三十三第三項の命令をすることができる»; infer_instance

end «銀行法»
