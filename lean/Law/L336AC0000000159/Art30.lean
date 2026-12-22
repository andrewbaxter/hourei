import Horei
import Law.L129AC0000000089.Persons
import Law.L323AC0000000120.Organs
import Law.L336AC0000000159.Art2
import Law.L336AC0000000159.Art29_2
import Law.L336AC0000000159.Art35_3_60

/-!
# 割賦販売法 第三十条（包括信用購入あつせんの取引条件に関する情報の提供等）

第一項から第四項まで（カード等の交付・付与時の取引条件に関する情報の提供、書面の交付、
広告の表示）を符号化する。第三章第一節の後続条文（第三十条の二から第三十条の六まで、
第三十一条以下）が再利用する次の語彙もここで定める。

関係による符号化（`Horei.Relation`）:
* 包括信用購入あつせん業者、利用者は人（`Ref «民法».«人»`）である。
* `«包括信用購入あつせん業者の事実»`（第三十五条の三の六十の `«第三章の適用除外に係る事実»` を拡張する。）—
  その者が包括信用購入あつせんを業とするか、その者が主体として（販売業者等に代金に相当する額を交付し購入者等
  から受領する者として）行う取引（第二条の `Ref «取引»`。すべて）。「包括信用購入あつせん業者」は本条第一項の
  括弧書が「包括信用購入あつせんを業とする者」と定義する（第三十一条の登録の有無は問わない）。
  `«包括信用購入あつせん業者»` は、業として行い、主体として行う取引のうちに第二条第三項の包括信用購入あつせん
  （取引の代金に相当する額の交付をする者がその者であるもの）で第三十五条の三の六十第一項の適用除外に当たらない
  ものがあることと読む。参照符号化の `«包括信用購入あつせんをする者»`（人の記録）と、取引と適用除外の事実の組
  （`«主体として行う取引の事実»`）は廃した。取引ごとの適用除外の事実は第三十五条の三の六十・第八条の取引と人の
  事実になり、参照符号化の `«あつせんをする者の別»`（その語「包括信用購入あつせんをする者の別」を含む。）は
  第八条の人の事実 `«国又は地方公共団体である»`・`«次の団体である»`・`«団体の別»` になつた（同じ事実を二度宣言しない。）。
* `«包括信用購入あつせんのカード等の交付等の事実»`（上と第二十九条の二の `«第二十九条の二の事実»` を拡張する。）—
  カード等の一回の交付又は付与は第二条の実体（`Ref «カード等の交付又は付与»`）であり、交付し又は付与した者・
  受けた者は第二条の事実、交付又は付与の日は第二十九条の二の事実 `«交付又は付与の日»`（同じ実体の同じ事実）
  で問う。本条が加えるのは、第二条第三項第一号・第二号のいずれの包括信用購入あつせんをするためのものかである。参照符号化の `«包括信用購入あつせん業者によるカード等の交付等»`（交付等をする者の
  記録と交付等の事実の組）は廃した。カード等の交付等の時に定まる適用除外の事実（参照符号化の
  `«適用除外に係る事実»` の欄）は、第三十五条の三の六十の `«カード等の交付等に係る第一項の適用除外»` が交付し又は
  付与した者と受けた者について第八条の事実で問う。
* カード等の交付若しくは付与又は極度額の増額の実体（`«カード等の交付等又は極度額の増額»`）、交付又は付与の
  極度額と増額の事実は、その文言のある第三十条の二で定める（本条の文言にない。）。
* 情報の提供は実体（`«第三十条の情報の提供»`。第三十条の二の三等の情報の提供にも用いることができる。）とし、
  提供した日、提供した事項、府令で定めるところにより提供したかをその事実とする。交付又は付与ごとに、その際に
  交付等をした者が利用者に提供した情報を挙げる。書面は第二十九条の二の書面（`«第二十九条の二の書面»`）と
  その事実（交付した日、府令で定めるところにより交付したか、交付又は付与に際して交付した書面）を用い、
  記載した事項と遅滞なく交付したかを加える。広告は第二十九条の二の広告（`«第二十九条の二の広告»`）とその事実
  （広告をした者、府令で定めるところにより表示したか）を用い、包括信用購入あつせんの取引条件についての広告で
  あるかと表示した事項を加える。参照符号化の事項の種類を引数に取る記録（`«情報の提供» κ` 等）は、これらの実体と
  事実になつた。
* 参照符号化の `-- lint: allow duplicate-field`（第二十九条の二の交付等の日・書面・広告との区別）は、同じ実体の
  同じ事実を用いることにしたので削除した。参照符号化の情報の提供の「遅滞なく情報を提供した」の欄は本条では
  読まれない（第一項・第二項の期限は「あらかじめ」）ので置かない（第三十条の二の三が要するときはそこで置く。）。
* 義務は包括信用購入あつせん業者が利用者に対して負い（第一項〜第三項）、第四項の表示義務は特定の者に対して
  負うものでない。

読み方の判断:
* 「交付し又は付与するときは…提供しなければならない」は、交付又は付与の時まで（遅くとも
  交付又は付与の日）に提供する義務とし、`Deadline.inAdvanceOf`（交付等の日）で表す。
* 「経済産業省令・内閣府令で定めるところにより」（提供・交付・表示の方法）は、府令の
  定めに従つたかを入力とする。第二号の料率の算定方法、第三号の事項の内容は府令が定め、
  それに係る情報を提供したかを、提供した事項の一覧で問う。
* 第四項の表示義務は広告をしている間を通じた義務（`.continuing`）とする。
* 利用者は第二条第三項の `«第三項の利用者»`、カード等は `«第三項のカード等»` による
  （第三章第一節）。

第三十五条の三の六十第一項（適用除外）の及び方（読み方の判断）:
* 一の購入等に係る規定（第三十条の二の三〜第三十条の五、第三十条の五の七、第三十五条の二の六、第三十五条の三の
  五十六）は、取引について同条の `«第一項の適用除外»` で限定する。
* カード等の交付等に係る規定（本条第一項〜第三項、第三十条の二、第三十条の二の二、第三十条の五の五、第三十条の五の
  六、第三十五条の二の四、第三十五条の二の五）: 同項第二号〜第五号（利用者が本邦外に在る、交付等をする者が国・
  地方公共団体、団体がその構成員に、事業者がその従業者に）は、カード等の交付等の時に定まり、そのカード等による
  包括信用購入あつせんのすべてに及ぶので、その交付等に係る義務・禁止も生じないと読む。第一号（営業のための契約）・
  第六号（不動産の販売）は個々の販売契約ごとに定まり、カード等の交付等の規定を外さない。
  第三十五条の三の六十の `«カード等の交付等に係る第一項の適用除外»`（極度額の増額は、増額するカード等の交付等
  （`«交付等又は増額に係るカード等の交付又は付与»`）による。）で各義務・禁止を限定する（条件を先に置く。）。
  本条では第一項〜第三項の義務。
* 包括信用購入あつせん業者（本条第一項括弧書の「業とする者」）と第三十一条の「業として営む」: 第十一条と同じく、
  適用除外に当たらない包括信用購入あつせんだけを数える（国・地方公共団体、構成員に対してだけ行う団体は業者に
  当たらない。第四項の広告の義務、第三十一条の登録、第三十五条の十六のクレジットカード等購入あつせん業者も
  これを通じて限定される。）。第三十一条ただし書（同項第四号の団体）は、第三十五条の三の六十の
  `«第一項第四号の団体»` をその者について呼ぶ。
-/

open Horei

namespace «割賦販売法»

instrument "336AC0000000159" "336AC0000000159_20250601_504AC0000000068" "法律" "割賦販売法"

/-! ## 包括信用購入あつせん業者 -/

/-- 第一項: 包括信用購入あつせん業者に当たるかの判断に必要な、人と取引についての事実。第三十五条の三の六十の
適用除外に係る事実（第二条の取引の事実、第八条の人の事実を含む。）を拡張する。 -/
@[provision "30/1", situation]
structure «包括信用購入あつせん業者の事実» extends «第三十五条の三の六十».«第三章の適用除外に係る事実» where
  /-- その者が包括信用購入あつせんを業として（反復継続する意思をもつて）行うか。 -/
  «包括信用購入あつせんを業として行う» : Ref «民法».«人» → Bool
  /-- その者が主体として（販売業者又は役務提供事業者に代金又は対価に相当する額を交付し、購入者等から受領する
  者として）行い、又は行おうとする取引（すべて）。 -/
  «包括信用購入あつせんの主体として行う取引» : Ref «民法».«人» → List (Ref «取引»)
attribute [provision "30/1", term "包括信用購入あつせんを業とする" en "conducts comprehensive credit purchase intermediation as a business"] «割賦販売法».«包括信用購入あつせん業者の事実».«包括信用購入あつせんを業として行う»
attribute [provision "30/1", term "包括信用購入あつせん" en "comprehensive credit purchase intermediation (that the person conducts as principal)"] «割賦販売法».«包括信用購入あつせん業者の事実».«包括信用購入あつせんの主体として行う取引»

/-- 第一項: 包括信用購入あつせんを業とする者（以下「包括信用購入あつせん業者」という。）。業として
行い、主体として行う取引のうちに、その者が代金に相当する額の交付をする包括信用購入あつせんで、第三十五条の
三の六十第一項の適用除外に当たらないものがある（適用除外に当たる包括信用購入あつせんには第三章の規定が
適用されない。第十一条と同じ。）。 -/
@[provision "30/1", term "包括信用購入あつせんを業とする者（以下「包括信用購入あつせん業者」という"
    en "a person who conducts comprehensive credit purchase intermediation as a business (hereinafter a \"comprehensive credit purchase intermediary\")"]
def «包括信用購入あつせん業者» (w : «包括信用購入あつせん業者の事実»)
    («包括信用購入あつせん業者» : Ref «民法».«人») : Prop :=
  w.«包括信用購入あつせんを業として行う» «包括信用購入あつせん業者» = true ∧
  ∃ t ∈ w.«包括信用購入あつせんの主体として行う取引» «包括信用購入あつせん業者»,
    «包括信用購入あつせん» w.«to取引の事実» t ∧
    w.«代金に相当する額の交付をする者» t = «包括信用購入あつせん業者» ∧
    ¬ «第三十五条の三の六十».«第一項の適用除外» w.«to第三章の適用除外に係る事実» t

instance (w : «包括信用購入あつせん業者の事実») (p : Ref «民法».«人») :
    Decidable («包括信用購入あつせん業者» w p) := by
  unfold «包括信用購入あつせん業者»; infer_instance

/-! ## カード等の交付等 -/

/-- 包括信用購入あつせんのためのカード等の交付又は付与に関する事実。第二十九条の二の事実
（交付又は付与の日、書面、広告）を拡張する。 -/
@[provision "30", situation]
structure «包括信用購入あつせんのカード等の交付等の事実» extends «包括信用購入あつせん業者の事実»,
    «第二十九条の二の事実» where
  /-- その交付又は付与が、第二条第三項第一号に規定する包括信用購入あつせん（あらかじめ定められた時期までに
  代金相当額を受領するもの）をするためのものか。 -/
  «第二条第三項第一号に規定する包括信用購入あつせんをするため» : Ref «カード等の交付又は付与» → Bool
  /-- その交付又は付与が、第二条第三項第二号に規定する包括信用購入あつせん（時期ごとに合計額を基礎として算定
  した金額を受領するもの）をするためのものか。 -/
  «第二条第三項第二号に規定する包括信用購入あつせんをするため» : Ref «カード等の交付又は付与» → Bool
attribute [provision "30/1", term "第二条第三項第一号に規定する包括信用購入あつせんをするためカード等を利用者に交付し又は付与する" en "is issued or granted for comprehensive credit purchase intermediation under Article 2(3)(i)"] «割賦販売法».«包括信用購入あつせんのカード等の交付等の事実».«第二条第三項第一号に規定する包括信用購入あつせんをするため»
attribute [provision "30/2", term "第二条第三項第二号に規定する包括信用購入あつせんをするためカード等を利用者に交付し又は付与する" en "is issued or granted for comprehensive credit purchase intermediation under Article 2(3)(ii)"] «割賦販売法».«包括信用購入あつせんのカード等の交付等の事実».«第二条第三項第二号に規定する包括信用購入あつせんをするため»

/-- 包括信用購入あつせん業者が、包括信用購入あつせんをするためカード等を利用者に交付し又は付与する（第三章
第一節の各条に共通する場合）: 交付又は付与をした者が包括信用購入あつせん業者であり、利用者がその交付又は
付与について第二条第三項の利用者である。 -/
@[provision "30/1", term "カード等を利用者に交付し又は付与する" en "issues or grants a card to a user"]
def «包括信用購入あつせん業者がカード等を利用者に交付等する»
    (w : «包括信用購入あつせんのカード等の交付等の事実»)
    («包括信用購入あつせん業者» «利用者» : Ref «民法».«人») («交付等» : Ref «カード等の交付又は付与») : Prop :=
  w.«交付し又は付与した者» «交付等» = «包括信用購入あつせん業者» ∧
  «割賦販売法».«包括信用購入あつせん業者» w.«to包括信用購入あつせん業者の事実» «包括信用購入あつせん業者» ∧
  «第三項の利用者» w.«toカード等の交付の事実» «利用者» «交付等»

instance (w : «包括信用購入あつせんのカード等の交付等の事実») (p q : Ref «民法».«人»)
    (k : Ref «カード等の交付又は付与») :
    Decidable («包括信用購入あつせん業者がカード等を利用者に交付等する» w p q k) := by
  unfold «包括信用購入あつせん業者がカード等を利用者に交付等する»; infer_instance

/-! ## 情報の提供、書面、広告（共通の事実） -/

/-- 第一項・第二項: 交付等をした者が利用者にした一の情報の提供（第三十条の二の三等の情報の提供にも用いる
ことができる。）。 -/
@[provision "30/1", term "当該包括信用購入あつせんをする場合における取引条件に関する次の事項に係る情報" en "information on the following matters concerning the terms of transactions for that comprehensive credit purchase intermediation", entity]
structure «第三十条の情報の提供» where
  deriving Repr, DecidableEq

/-- 第一項各号・第二項各号の事項。 -/
@[provision "30/1", term "取引条件" en "terms of transactions (the listed matters)"]
inductive «第三十条の取引条件の事項» where
  /-- 第一項第一号: 代金又は対価（手数料を含む。）の支払の期間及び回数。 -/
  | «支払の期間及び回数»
  /-- 第一項第二号・第二項第二号: 府令で定める方法により算定した手数料の料率。 -/
  | «手数料の料率»
  /-- 第一項第三号: 第一項の府令で定める事項。 -/
  | «第一項の府令で定める事項»
  /-- 第二項第一号: 利用者が弁済をすべき時期及び当該時期ごとの弁済金の額の算定方法。 -/
  | «弁済をすべき時期及び弁済金の額の算定方法»
  /-- 第二項第三号: 第二項の府令で定める事項。 -/
  | «第二項の府令で定める事項»
  deriving Repr, DecidableEq
attribute [provision "30/1/1", term "支払の期間及び回数" en "period and number of payments"] «割賦販売法».«第三十条の取引条件の事項».«支払の期間及び回数»
attribute [provision "30/1/2", term "手数料の料率" en "rate of the fee"] «割賦販売法».«第三十条の取引条件の事項».«手数料の料率»
attribute [provision "30/1/3", term "経済産業省令・内閣府令で定める事項" en "matters specified by ordinance (Art. 30(1)(iii))"] «割賦販売法».«第三十条の取引条件の事項».«第一項の府令で定める事項»
attribute [provision "30/2/1", term "弁済をすべき時期及び当該時期ごとの弁済金の額の算定方法" en "times of repayment and the method of calculating the amount of each repayment"] «割賦販売法».«第三十条の取引条件の事項».«弁済をすべき時期及び弁済金の額の算定方法»
attribute [provision "30/2/3", term "経済産業省令・内閣府令で定める事項" en "matters specified by ordinance (Art. 30(2)(iii))"] «割賦販売法».«第三十条の取引条件の事項».«第二項の府令で定める事項»

/-- 第三十条の判断に必要な、カード等の交付又は付与に伴う情報の提供、書面の交付と、取引条件の広告に関する
事実。 -/
@[provision "30", situation]
structure «第三十条の事実» extends «包括信用購入あつせんのカード等の交付等の事実» where
  /-- 第一項・第二項: そのカード等の交付又は付与に当たり、交付し又は付与した者が受けた者に提供した情報
  （挙げたものがすべて）。 -/
  «カード等の交付又は付与に際して提供した情報» :
    Ref «カード等の交付又は付与» → List (Ref «第三十条の情報の提供»)
  /-- その情報を提供した日。 -/
  «情報を提供した日» : Ref «第三十条の情報の提供» → Date
  /-- その情報に係る事項（各号）。 -/
  «提供した取引条件の事項» : Ref «第三十条の情報の提供» → List «第三十条の取引条件の事項»
  /-- その情報を経済産業省令・内閣府令で定めるところにより提供したか（府令が定める方法による）。 -/
  «経済産業省令・内閣府令で定めるところにより提供した» : Ref «第三十条の情報の提供» → Bool
  /-- 第三項: そのカード等の交付時又は付与時において、利用者から第一項各号又は第二項各号の事項を記載した書面の
  交付を求められたか。 -/
  «書面の交付を求められた» : Ref «カード等の交付又は付与» → Bool
  /-- 第三項ただし書: その交付又は付与について、当該利用者の保護に支障を生ずることがない場合として
  経済産業省令・内閣府令で定める場合に該当するか（委任事項）。 -/
  «保護に支障を生ずることがない場合として府令で定める場合に該当する» : Ref «カード等の交付又は付与» → Bool
  /-- 第三項: その書面に記載した第一項各号・第二項各号の事項。 -/
  «記載した取引条件の事項» : Ref «第二十九条の二の書面» → List «第三十条の取引条件の事項»
  /-- 第三項: その書面を遅滞なく交付したか（判断を要する事項）。 -/
  «書面を遅滞なく交付した» : Ref «第二十九条の二の書面» → Bool
  /-- 第四項: その広告が第二条第三項第一号に規定する包括信用購入あつせんをする場合の取引条件についての広告か。 -/
  «第二条第三項第一号に規定する包括信用購入あつせんの取引条件についての広告» : Ref «第二十九条の二の広告» → Bool
  /-- 第四項: その広告が第二条第三項第二号に規定する包括信用購入あつせんをする場合の取引条件についての広告か。 -/
  «第二条第三項第二号に規定する包括信用購入あつせんの取引条件についての広告» : Ref «第二十九条の二の広告» → Bool
  /-- 第四項: その広告に表示した第一項各号・第二項各号の事項。 -/
  «表示した取引条件の事項» : Ref «第二十九条の二の広告» → List «第三十条の取引条件の事項»
attribute [provision "30/1", term "当該利用者に提供し" en "provided to the user"] «割賦販売法».«第三十条の事実».«カード等の交付又は付与に際して提供した情報»
attribute [provision "30/1", term "提供し" en "(date on which the information was) provided"] «割賦販売法».«第三十条の事実».«情報を提供した日»
attribute [provision "30/1", term "経済産業省令・内閣府令で定めるところにより" en "provided in the manner specified by ordinance (Art. 30(1), (2))"] «割賦販売法».«第三十条の事実».«経済産業省令・内閣府令で定めるところにより提供した»
attribute [provision "30/3", term "当該利用者の保護に支障を生ずることがない場合として経済産業省令・内閣府令で定める場合" en "falls under the cases specified by ordinance as causing no hindrance to the protection of the user"] «割賦販売法».«第三十条の事実».«保護に支障を生ずることがない場合として府令で定める場合に該当する»
attribute [provision "30/1", term "次の事項" en "the following matters (those the information concerns)"] «割賦販売法».«第三十条の事実».«提供した取引条件の事項»
attribute [provision "30/3", term "書面の交付を求められた" en "has been asked to deliver a document"] «割賦販売法».«第三十条の事実».«書面の交付を求められた»
attribute [provision "30/3", term "記載した" en "stated (the matters stated in the document)"] «割賦販売法».«第三十条の事実».«記載した取引条件の事項»
attribute [provision "30/3", term "遅滞なく" en "without delay"] «割賦販売法».«第三十条の事実».«書面を遅滞なく交付した»
attribute [provision "30/4", term "第一項" "に規定する包括信用購入あつせんをする場合の取引条件について広告をする" en "advertises the terms of transactions for the comprehensive credit purchase intermediation under paragraph (1)"] «割賦販売法».«第三十条の事実».«第二条第三項第一号に規定する包括信用購入あつせんの取引条件についての広告»
attribute [provision "30/4", term "第二項に規定する包括信用購入あつせんをする場合の取引条件について広告をする" en "advertises the terms of transactions for the comprehensive credit purchase intermediation under paragraph (2)"] «割賦販売法».«第三十条の事実».«第二条第三項第二号に規定する包括信用購入あつせんの取引条件についての広告»
attribute [provision "30/4", term "表示し" en "displayed (the matters displayed in the advertisement)"] «割賦販売法».«第三十条の事実».«表示した取引条件の事項»

/-- 第三項: 経済産業省令・内閣府令で定めるところにより（書面を交付する。第二十九条の二の書面の事実による。）。 -/
@[provision "30/3", term "経済産業省令・内閣府令で定めるところにより" en "in the manner specified by ordinance (Art. 30(3))" status "delegated"]
def «第三十条第三項の省令で定めるところによる» (w : «第三十条の事実») (s : Ref «第二十九条の二の書面») : Prop :=
  w.«経済産業省令・内閣府令で定めるところにより交付した» s = true

instance (w : «第三十条の事実») (s : Ref «第二十九条の二の書面») :
    Decidable («第三十条第三項の省令で定めるところによる» w s) := by
  unfold «第三十条第三項の省令で定めるところによる»; infer_instance

/-- 第四項: 経済産業省令・内閣府令で定めるところにより（広告に表示する。第二十九条の二の広告の事実による。）。 -/
@[provision "30/4", term "経済産業省令・内閣府令で定めるところにより" en "in the manner specified by ordinance (Art. 30(4))" status "delegated"]
def «第三十条第四項の省令で定めるところによる» (w : «第三十条の事実») (a : Ref «第二十九条の二の広告») : Prop :=
  w.«経済産業省令・内閣府令で定めるところにより表示した» a = true

instance (w : «第三十条の事実») (a : Ref «第二十九条の二の広告») :
    Decidable («第三十条第四項の省令で定めるところによる» w a) := by
  unfold «第三十条第四項の省令で定めるところによる»; infer_instance

/-! ## 第一項 -/

/-- 第一項第一号: 包括信用購入あつせんに係る商品若しくは権利の代金又は役務の対価（包括信用
購入あつせんの手数料を含む。）の支払の期間及び回数。 -/
@[provision "30/1/1", term "包括信用購入あつせんに係る商品若しくは権利の代金又は役務の対価（包括信用購入あつせんの手数料を含む。）の支払の期間及び回数" en "the period and number of payments of the price of goods or rights or the consideration for services relating to comprehensive credit purchase intermediation (including its fee)"]
def «第三十条第一項第一号» (ks : List «第三十条の取引条件の事項») : Prop :=
  «第三十条の取引条件の事項».«支払の期間及び回数» ∈ ks

instance (ks : List «第三十条の取引条件の事項») : Decidable («第三十条第一項第一号» ks) := by
  unfold «第三十条第一項第一号»; infer_instance

/-- 第一項第二号: 経済産業省令・内閣府令で定める方法により算定した包括信用購入あつせんの
手数料の料率。 -/
@[provision "30/1/2", term "経済産業省令・内閣府令で定める方法により算定した包括信用購入あつせんの手数料の料率" en "the rate of the fee for comprehensive credit purchase intermediation calculated by the method specified by ordinance"]
def «第三十条第一項第二号» (ks : List «第三十条の取引条件の事項») : Prop :=
  «第三十条の取引条件の事項».«手数料の料率» ∈ ks

instance (ks : List «第三十条の取引条件の事項») : Decidable («第三十条第一項第二号» ks) := by
  unfold «第三十条第一項第二号»; infer_instance

/-- 第一項第三号: 前二号に掲げるもののほか、経済産業省令・内閣府令で定める事項（府令が
定める）。 -/
@[provision "30/1/3", term "前二号に掲げるもののほか、経済産業省令・内閣府令で定める事項" en "besides the preceding two items, matters specified by ordinance (Art. 30(1)(iii))" status "delegated"]
def «第三十条第一項第三号» (ks : List «第三十条の取引条件の事項») : Prop :=
  «第三十条の取引条件の事項».«第一項の府令で定める事項» ∈ ks

instance (ks : List «第三十条の取引条件の事項») : Decidable («第三十条第一項第三号» ks) := by
  unfold «第三十条第一項第三号»; infer_instance

/-- 第一項各号の事項のすべてを含む。 -/
@[provision "30/1", term "当該包括信用購入あつせんをする場合における取引条件に関する次の事項" en "the following matters concerning the terms of transactions for that comprehensive credit purchase intermediation"]
def «第三十条第一項各号の事項» (ks : List «第三十条の取引条件の事項») : Prop :=
  «第三十条第一項第一号» ks ∧ «第三十条第一項第二号» ks ∧ «第三十条第一項第三号» ks

instance (ks : List «第三十条の取引条件の事項») : Decidable («第三十条第一項各号の事項» ks) := by
  unfold «第三十条第一項各号の事項»; infer_instance

/-- 第一項: 包括信用購入あつせん業者は、第二条第三項第一号に規定する包括信用購入あつせんを
するためカード等を利用者に交付し又は付与するときは、府令で定めるところにより、取引条件に
関する第一項各号の事項に係る情報を当該利用者に提供しなければならない（交付又は付与の時
まで。包括信用購入あつせん業者が利用者に対して負う。）。 -/
@[provision "30/1", term "包括信用購入あつせんを業とする者（以下「包括信用購入あつせん業者」という。）は、第二条第三項第一号に規定する包括信用購入あつせんをするためカード等を利用者に交付し又は付与するときは、経済産業省令・内閣府令で定めるところにより、当該包括信用購入あつせんをする場合における取引条件に関する次の事項に係る情報を当該利用者に提供しなければならない" en "a comprehensive credit purchase intermediary that issues or grants a card to a user for comprehensive credit purchase intermediation under Article 2(3)(i) must provide the user, as specified by ordinance, with information on the following matters concerning the terms of transactions"]
def «第三十条第一項の義務» (w : «第三十条の事実») («包括信用購入あつせん業者» «利用者» : Ref «民法».«人»)
    («交付等» : Ref «カード等の交付又は付与») : Option (Duty «民法».«人» «国家行政組織法».«行政機関») :=
  if ¬ «第三十五条の三の六十».«カード等の交付等に係る第一項の適用除外» w.«to第三章の適用除外に係る事実» «交付等» ∧
      «包括信用購入あつせん業者がカード等を利用者に交付等する» w.«to包括信用購入あつせんのカード等の交付等の事実»
        «包括信用購入あつせん業者» «利用者» «交付等» ∧
      w.«第二条第三項第一号に規定する包括信用購入あつせんをするため» «交付等» = true then
    some { obligor := .person «包括信用購入あつせん業者», owedTo := .person «利用者»,
           deadline := .inAdvanceOf
             (w.«交付又は付与の日» «交付等») }
  else none

/-- 第一項の義務が生じたときは、期限内に、府令で定めるところにより、第一項各号の事項に係る
情報を提供した（その交付又は付与に際して提供した情報のいずれかによる。）。 -/
@[provision "30/1", term "経済産業省令・内閣府令で定めるところにより、当該包括信用購入あつせんをする場合における取引条件に関する次の事項に係る情報を当該利用者に提供し" en "provided the user, as specified by ordinance, with information on the following matters concerning the terms of transactions"]
def «第三十条第一項の義務を履行した» (w : «第三十条の事実») («包括信用購入あつせん業者» «利用者» : Ref «民法».«人»)
    («交付等» : Ref «カード等の交付又は付与») : Prop :=
  ∀ d ∈ («第三十条第一項の義務» w «包括信用購入あつせん業者» «利用者» «交付等»).toList,
    ∃ i ∈ w.«カード等の交付又は付与に際して提供した情報» «交付等»,
      d.deadline.metBy (w.«情報を提供した日» i) false = true ∧
      «第三十条第一項各号の事項» (w.«提供した取引条件の事項» i) ∧
      w.«経済産業省令・内閣府令で定めるところにより提供した» i = true

instance (w : «第三十条の事実») (p q : Ref «民法».«人») (k : Ref «カード等の交付又は付与») :
    Decidable («第三十条第一項の義務を履行した» w p q k) := by
  unfold «第三十条第一項の義務を履行した»; infer_instance

/-! ## 第二項 -/

/-- 第二項第一号: 利用者が弁済をすべき時期及び当該時期ごとの弁済金の額の算定方法。 -/
@[provision "30/2/1", term "利用者が弁済をすべき時期及び当該時期ごとの弁済金の額の算定方法" en "the times at which the user is to make repayments and the method of calculating the amount of each repayment"]
def «第三十条第二項第一号» (ks : List «第三十条の取引条件の事項») : Prop :=
  «第三十条の取引条件の事項».«弁済をすべき時期及び弁済金の額の算定方法» ∈ ks

instance (ks : List «第三十条の取引条件の事項») : Decidable («第三十条第二項第一号» ks) := by
  unfold «第三十条第二項第一号»; infer_instance

/-- 第二項第二号: 経済産業省令・内閣府令で定める方法により算定した包括信用購入あつせんの
手数料の料率。 -/
@[provision "30/2/2", term "経済産業省令・内閣府令で定める方法により算定した包括信用購入あつせんの手数料の料率" en "the rate of the fee for comprehensive credit purchase intermediation calculated by the method specified by ordinance"]
def «第三十条第二項第二号» (ks : List «第三十条の取引条件の事項») : Prop :=
  «第三十条の取引条件の事項».«手数料の料率» ∈ ks

instance (ks : List «第三十条の取引条件の事項») : Decidable («第三十条第二項第二号» ks) := by
  unfold «第三十条第二項第二号»; infer_instance

/-- 第二項第三号: 前二号に掲げるもののほか、経済産業省令・内閣府令で定める事項（府令が
定める）。 -/
@[provision "30/2/3", term "前二号に掲げるもののほか、経済産業省令・内閣府令で定める事項" en "besides the preceding two items, matters specified by ordinance (Art. 30(2)(iii))" status "delegated"]
def «第三十条第二項第三号» (ks : List «第三十条の取引条件の事項») : Prop :=
  «第三十条の取引条件の事項».«第二項の府令で定める事項» ∈ ks

instance (ks : List «第三十条の取引条件の事項») : Decidable («第三十条第二項第三号» ks) := by
  unfold «第三十条第二項第三号»; infer_instance

/-- 第二項各号の事項のすべてを含む。 -/
@[provision "30/2", term "当該包括信用購入あつせんをする場合における取引条件に関する次の事項" en "the following matters concerning the terms of transactions for that comprehensive credit purchase intermediation"]
def «第三十条第二項各号の事項» (ks : List «第三十条の取引条件の事項») : Prop :=
  «第三十条第二項第一号» ks ∧ «第三十条第二項第二号» ks ∧ «第三十条第二項第三号» ks

instance (ks : List «第三十条の取引条件の事項») : Decidable («第三十条第二項各号の事項» ks) := by
  unfold «第三十条第二項各号の事項»; infer_instance

/-- 第二項: 包括信用購入あつせん業者は、第二条第三項第二号に規定する包括信用購入あつせんを
するためカード等を利用者に交付し又は付与するときは、府令で定めるところにより、取引条件に
関する第二項各号の事項に係る情報を当該利用者に提供しなければならない（交付又は付与の時
まで。包括信用購入あつせん業者が利用者に対して負う。）。 -/
@[provision "30/2", term "包括信用購入あつせん業者は、第二条第三項第二号に規定する包括信用購入あつせんをするためカード等を利用者に交付し又は付与するときは、経済産業省令・内閣府令で定めるところにより、当該包括信用購入あつせんをする場合における取引条件に関する次の事項に係る情報を当該利用者に提供しなければならない" en "a comprehensive credit purchase intermediary that issues or grants a card to a user for comprehensive credit purchase intermediation under Article 2(3)(ii) must provide the user, as specified by ordinance, with information on the following matters concerning the terms of transactions"]
def «第三十条第二項の義務» (w : «第三十条の事実») («包括信用購入あつせん業者» «利用者» : Ref «民法».«人»)
    («交付等» : Ref «カード等の交付又は付与») : Option (Duty «民法».«人» «国家行政組織法».«行政機関») :=
  if ¬ «第三十五条の三の六十».«カード等の交付等に係る第一項の適用除外» w.«to第三章の適用除外に係る事実» «交付等» ∧
      «包括信用購入あつせん業者がカード等を利用者に交付等する» w.«to包括信用購入あつせんのカード等の交付等の事実»
        «包括信用購入あつせん業者» «利用者» «交付等» ∧
      w.«第二条第三項第二号に規定する包括信用購入あつせんをするため» «交付等» = true then
    some { obligor := .person «包括信用購入あつせん業者», owedTo := .person «利用者»,
           deadline := .inAdvanceOf
             (w.«交付又は付与の日» «交付等») }
  else none

/-- 第二項の義務が生じたときは、期限内に、府令で定めるところにより、第二項各号の事項に係る
情報を提供した。 -/
@[provision "30/2", term "経済産業省令・内閣府令で定めるところにより、当該包括信用購入あつせんをする場合における取引条件に関する次の事項に係る情報を当該利用者に提供し" en "provided the user, as specified by ordinance, with information on the following matters concerning the terms of transactions"]
def «第三十条第二項の義務を履行した» (w : «第三十条の事実») («包括信用購入あつせん業者» «利用者» : Ref «民法».«人»)
    («交付等» : Ref «カード等の交付又は付与») : Prop :=
  ∀ d ∈ («第三十条第二項の義務» w «包括信用購入あつせん業者» «利用者» «交付等»).toList,
    ∃ i ∈ w.«カード等の交付又は付与に際して提供した情報» «交付等»,
      d.deadline.metBy (w.«情報を提供した日» i) false = true ∧
      «第三十条第二項各号の事項» (w.«提供した取引条件の事項» i) ∧
      w.«経済産業省令・内閣府令で定めるところにより提供した» i = true

instance (w : «第三十条の事実») (p q : Ref «民法».«人») (k : Ref «カード等の交付又は付与») :
    Decidable («第三十条第二項の義務を履行した» w p q k) := by
  unfold «第三十条第二項の義務を履行した»; infer_instance

/-! ## 第三項 -/

/-- 第三項ただし書: 当該利用者の保護に支障を生ずることがない場合として経済産業省令・内閣府令
で定める場合（府令が定める）。 -/
@[provision "30/3", term "ただし、当該利用者の保護に支障を生ずることがない場合として経済産業省令・内閣府令で定める場合は、この限りでない" en "provided that this does not apply in cases specified by ordinance as cases with no hindrance to the protection of the user" status "delegated"]
def «第三十条第三項ただし書» (w : «第三十条の事実») («交付等» : Ref «カード等の交付又は付与») : Prop :=
  w.«保護に支障を生ずることがない場合として府令で定める場合に該当する» «交付等» = true

instance (w : «第三十条の事実») (k : Ref «カード等の交付又は付与») : Decidable («第三十条第三項ただし書» w k) := by
  unfold «第三十条第三項ただし書»; infer_instance

/-- 第三項: 前二項に規定するカード等の交付時又は付与時（第一項又は第二項の義務が生ずる交付
又は付与）。 -/
@[provision "30/3", term "前二項に規定するカード等の交付時又は付与時" en "at the time of issuing or granting a card under the preceding two paragraphs"]
def «第三十条第三項_前二項に規定するカード等の交付時又は付与時» (w : «第三十条の事実»)
    («包括信用購入あつせん業者» «利用者» : Ref «民法».«人») («交付等» : Ref «カード等の交付又は付与») : Prop :=
  («第三十条第一項の義務» w «包括信用購入あつせん業者» «利用者» «交付等»).isSome ∨
  («第三十条第二項の義務» w «包括信用購入あつせん業者» «利用者» «交付等»).isSome

instance (w : «第三十条の事実») (p q : Ref «民法».«人») (k : Ref «カード等の交付又は付与») :
    Decidable («第三十条第三項_前二項に規定するカード等の交付時又は付与時» w p q k) := by
  unfold «第三十条第三項_前二項に規定するカード等の交付時又は付与時»; infer_instance

/-- 第三項: 包括信用購入あつせん業者は、前二項に規定するカード等の交付時又は付与時において
利用者から第一項各号又は前項各号の事項を記載した書面の交付を求められたときは、遅滞なく、
府令で定めるところにより、当該書面を交付しなければならない。ただし、当該利用者の保護に支障を
生ずることがない場合として府令で定める場合は、この限りでない（包括信用購入あつせん業者が利用者に
対して負う。）。 -/
@[provision "30/3", term "包括信用購入あつせん業者は、前二項に規定するカード等の交付時又は付与時において利用者から第一項各号又は前項各号の事項を記載した書面の交付を求められたときは、遅滞なく、経済産業省令・内閣府令で定めるところにより、当該書面を交付しなければならない" en "a comprehensive credit purchase intermediary asked by a user, at the time of issuing or granting a card under the preceding two paragraphs, for a document stating the matters of the items of paragraph (1) or (2) must deliver it without delay as specified by ordinance"]
def «第三十条第三項の義務» (w : «第三十条の事実») («包括信用購入あつせん業者» «利用者» : Ref «民法».«人»)
    («交付等» : Ref «カード等の交付又は付与») : Option (Duty «民法».«人» «国家行政組織法».«行政機関») :=
  if ¬ «第三十五条の三の六十».«カード等の交付等に係る第一項の適用除外» w.«to第三章の適用除外に係る事実» «交付等» ∧
      «包括信用購入あつせん業者がカード等を利用者に交付等する» w.«to包括信用購入あつせんのカード等の交付等の事実»
        «包括信用購入あつせん業者» «利用者» «交付等» ∧
      «第三十条第三項_前二項に規定するカード等の交付時又は付与時» w «包括信用購入あつせん業者» «利用者» «交付等» ∧
      w.«書面の交付を求められた» «交付等» = true ∧
      ¬ «第三十条第三項ただし書» w «交付等» then
    some { obligor := .person «包括信用購入あつせん業者», owedTo := .person «利用者», deadline := .withoutDelay }
  else none

/-- 第三項: 書面 s に記載すべき事項（第一項の義務が生ずるときは第一項各号の事項、第二項の義務が
生ずるときは第二項各号の事項）を記載した。 -/
@[provision "30/3", term "第一項各号又は前項各号の事項を記載した" en "stating the matters of the items of paragraph (1) or the preceding paragraph"]
def «第三十条第三項の記載事項を記載した» (w : «第三十条の事実»)
    («包括信用購入あつせん業者» «利用者» : Ref «民法».«人») («交付等» : Ref «カード等の交付又は付与»)
    (s : Ref «第二十九条の二の書面») : Prop :=
  (∀ _d ∈ («第三十条第一項の義務» w «包括信用購入あつせん業者» «利用者» «交付等»).toList,
    «第三十条第一項各号の事項» (w.«記載した取引条件の事項» s)) ∧
  (∀ _d ∈ («第三十条第二項の義務» w «包括信用購入あつせん業者» «利用者» «交付等»).toList,
    «第三十条第二項各号の事項» (w.«記載した取引条件の事項» s))

instance (w : «第三十条の事実») (p q : Ref «民法».«人») (k : Ref «カード等の交付又は付与»)
    (s : Ref «第二十九条の二の書面») : Decidable («第三十条第三項の記載事項を記載した» w p q k s) := by
  unfold «第三十条第三項の記載事項を記載した»; infer_instance

/-- 第三項の義務が生じたときは、遅滞なく、府令で定めるところにより、記載事項を記載した書面を
交付した（その交付又は付与に際して交付した書面のいずれかによる。）。 -/
@[provision "30/3", term "遅滞なく、経済産業省令・内閣府令で定めるところにより、当該書面を交付し" en "delivered the document without delay as specified by ordinance"]
def «第三十条第三項の義務を履行した» (w : «第三十条の事実») («包括信用購入あつせん業者» «利用者» : Ref «民法».«人»)
    («交付等» : Ref «カード等の交付又は付与») : Prop :=
  ∀ d ∈ («第三十条第三項の義務» w «包括信用購入あつせん業者» «利用者» «交付等»).toList,
    ∃ s ∈ w.«カード等の交付又は付与に際して交付した書面» «交付等»,
      d.deadline.metBy (w.«書面を交付した日» s) (w.«書面を遅滞なく交付した» s) = true ∧
      «第三十条第三項の記載事項を記載した» w «包括信用購入あつせん業者» «利用者» «交付等» s ∧
      «第三十条第三項の省令で定めるところによる» w s

instance (w : «第三十条の事実») (p q : Ref «民法».«人») (k : Ref «カード等の交付又は付与») :
    Decidable («第三十条第三項の義務を履行した» w p q k) := by
  unfold «第三十条第三項の義務を履行した»; infer_instance

/-! ## 第四項 -/

/-- 第四項: 包括信用購入あつせん業者は、第一項又は第二項に規定する包括信用購入あつせんを
する場合の取引条件について広告をするときは、府令で定めるところにより、当該広告に、それぞれ
第一項各号又は第二項各号の事項を表示しなければならない（広告をしている間を通じた義務で、特定の者に
対して負うものでない。）。 -/
@[provision "30/4", term "包括信用購入あつせん業者は、第一項又は第二項に規定する包括信用購入あつせんをする場合の取引条件について広告をするときは、経済産業省令・内閣府令で定めるところにより、当該広告に、それぞれ第一項各号又は第二項各号の事項を表示しなければならない" en "a comprehensive credit purchase intermediary that advertises the terms of transactions for comprehensive credit purchase intermediation under paragraph (1) or (2) must display in the advertisement, as specified by ordinance, the matters of the items of paragraph (1) or (2) respectively"]
def «第三十条第四項の義務» (w : «第三十条の事実») («包括信用購入あつせん業者» : Ref «民法».«人»)
    («広告» : Ref «第二十九条の二の広告») : Option (Duty «民法».«人» «国家行政組織法».«行政機関») :=
  if w.«広告をした者» «広告» = «包括信用購入あつせん業者» ∧
      «割賦販売法».«包括信用購入あつせん業者»
        w.«to包括信用購入あつせんのカード等の交付等の事実».«to包括信用購入あつせん業者の事実»
        «包括信用購入あつせん業者» ∧
      (w.«第二条第三項第一号に規定する包括信用購入あつせんの取引条件についての広告» «広告» = true ∨
        w.«第二条第三項第二号に規定する包括信用購入あつせんの取引条件についての広告» «広告» = true) then
    some { obligor := .person «包括信用購入あつせん業者», owedTo := .none, deadline := .continuing }
  else none

/-- 第四項の義務が生じているときは、府令で定めるところにより、第一項に規定する包括信用購入
あつせんの取引条件の広告には第一項各号の事項を、第二項に規定するものの広告には第二項各号の
事項を表示している。 -/
@[provision "30/4", term "経済産業省令・内閣府令で定めるところにより、当該広告に、それぞれ第一項各号又は第二項各号の事項を表示し" en "displays in the advertisement, as specified by ordinance, the matters of the items of paragraph (1) or (2) respectively"]
def «第三十条第四項の義務を守っている» (w : «第三十条の事実») («包括信用購入あつせん業者» : Ref «民法».«人»)
    («広告» : Ref «第二十九条の二の広告») : Prop :=
  ∀ _d ∈ («第三十条第四項の義務» w «包括信用購入あつせん業者» «広告»).toList,
    (w.«第二条第三項第一号に規定する包括信用購入あつせんの取引条件についての広告» «広告» = true →
      «第三十条第一項各号の事項» (w.«表示した取引条件の事項» «広告»)) ∧
    (w.«第二条第三項第二号に規定する包括信用購入あつせんの取引条件についての広告» «広告» = true →
      «第三十条第二項各号の事項» (w.«表示した取引条件の事項» «広告»)) ∧
    «第三十条第四項の省令で定めるところによる» w «広告»

instance (w : «第三十条の事実») (p : Ref «民法».«人») (a : Ref «第二十九条の二の広告») :
    Decidable («第三十条第四項の義務を守っている» w p a) := by
  unfold «第三十条第四項の義務を守っている»; infer_instance

end «割賦販売法»
