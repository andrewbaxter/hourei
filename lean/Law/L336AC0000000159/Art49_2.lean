import Horei
import Law.L129AC0000000089.Persons
import Law.L336AC0000000159.Art35_16

/-!
# 割賦販売法 第四十九条の二（罰則） — クレジットカード番号等の不正提供・盗用、詐取・不正取得、有償での提供等の罪と刑

* 対象がクレジットカード番号等であるかは第三十五条の十六の `«クレジットカード番号等»`（カード等の交付又は付与
  `Ref «カード等の交付又は付与»` について）による。
* 第一項の行為者: クレジットカード番号等取扱業者（`«クレジットカード番号等取扱業者»`）若しくは
  クレジットカード番号等取扱受託業者（`«クレジットカード番号等取扱受託業者»`）自身、又はこれらの役員若しくは職員若しくは
  これらの職にあつた者。「その業務に関して」は「知り得た」にかかると読む（スケルトンの曖昧さの既定の読み方）。
  「不正な利益を図る目的」は評価を要する概念（`status "open"`）。
* 第二項第二号の不正アクセス行為（不正アクセス行為の禁止等に関する法律第二条第四項）は同法が未符号化なので、一の入力を
  読む外部の定義（`status "external"`、PLACEHOLDER）とする。
* 第三項の「正当な理由」は評価を要する概念（`status "open"`）。
* 各項の罪（第二項・第三項は前段・後段ごと）は罪が成立するかの `Prop`、各項の刑（`«第一項の刑»` 等）はその罪が成立する
  ときに第一項の法定刑 `«第四十九条の二».«法定刑»`（三年以下の拘禁刑又は五十万円以下の罰金。併科の定めはない）を返す
  （第二項・第三項の「前項（第一項）と同様とする」）。
* 第四項（刑法その他の罰則の適用を妨げない）は、前三項の罪が成立し、同じ行為が刑法その他の罰則の罪にも当たる（入力）とき、
  両方が適用されることとして定める。

関係による符号化（`Horei.Relation`）:
* 罪に当たるかを問う一の行為（提供、盗用、提供させること、取得、提供の受領、保管）は実体 `«第四十九条の二の行為»` で
  あり、行為をした者、対象の番号等（第三十五条の十六のカード等の交付又は付与）、各項の文言の行為（提供し、盗用し、
  提供させ、取得し、複製を作成し、提供を受け、保管した）、目的、有償であるか、正当な理由があるか等は行為の事実とする
  （状況 `«第四十九条の二の事実»`。第三十五条の十六の事実を拡張する。）。行為の別・取得の方法の列挙型（「その他」を含む）は
  本文の文言ごとの事実に改めた。罪と刑の規定は状況、行為者（`«行為者»`）及び行為を受け取り、行為者がその行為をした者で
  あることを問う。
* 第一項の業者は人であり、行為者がその業者自身、又はその役員若しくは職員若しくはこれらの職にあつた者であるかは二人の間の
  事実で判断する（旧符号化は業者の記録を行為者の事実の中に持ち、業者との関係を列挙型で問うていた。）。業者は状況の人
  （`«この状況の人»`）のうちから探し、行為者がその業者の業務に関してその番号等を知り得たかは行為者・業者・番号等の間の
  事実とする。役員（本条に定義はなく、第三十二条第一項第四号括弧書の定義は第三章第二節・第三節・第三章の四第二節に
  限られるので、法人の役員の通常の意味による。）は共通の事実 `«就いている地位»`、職員は `«法人の職員である»`、
  「これらの職にあつた者」は `«地位を退いた日»`・`«職員の職を退いた日»` による。受託業者であるかは、状況の人のうちの
  取扱業者のいずれかについて `«クレジットカード番号等取扱受託業者»` に当たるかで判断する。
-/

open Horei

namespace «割賦販売法»

instrument "336AC0000000159" "336AC0000000159_20250601_504AC0000000068" "法律" "割賦販売法"

/-! ## 事実 -/

/-- 第四十九条の二: 罪に当たるかを問う、クレジットカード番号等についての一の行為（提供し、又は盗用した行為。第二項・
第三項の提供させ、取得し、提供を受け、保管した行為も同じ実体で表す。）。 -/
@[provision "49_2/1", term "提供し、又は盗用した" en "the act of providing or misappropriating", entity]
structure «第四十九条の二の行為» where
  deriving Repr, DecidableEq

/-- 第四十九条の二の判断に要する、行為と行為者、業者に関する事実。第三十五条の十六の事実を拡張する。 -/
@[provision "49_2", situation]
structure «第四十九条の二の事実» extends «第三十五条の十六の事実» where
  /-- その行為をした者。 -/
  «第四十九条の二_行為をした者» : Ref «第四十九条の二の行為» → Ref «民法».«人»
  /-- その行為の対象である番号等（その付与）。 -/
  «第四十九条の二_対象の番号等» : Ref «第四十九条の二の行為» → Ref «カード等の交付又は付与»
  /-- 第一項・第三項: その行為が番号等を提供したものか。 -/
  «第四十九条の二_提供した» : Ref «第四十九条の二の行為» → Bool
  /-- 第一項: その行為が番号等を盗用したものか。 -/
  «第四十九条の二_盗用した» : Ref «第四十九条の二の行為» → Bool
  /-- 第一項: その者が、その業者の業務に関して、その番号等を知り得たか。 -/
  «第四十九条の二_業務に関して知り得た» : («者» : Ref «民法».«人») → («業者» : Ref «民法».«人») →
    («番号等» : Ref «カード等の交付又は付与») → Bool
  /-- 第一項: その行為が自己若しくは第三者の不正な利益を図る目的でされたか（評価を要する）。 -/
  «第四十九条の二_不正な利益を図る目的があつた» : Ref «第四十九条の二の行為» → Bool
  /-- 第二項前段: その行為が人を欺いて番号等を提供させたものか。 -/
  «第四十九条の二_人を欺いて提供させた» : Ref «第四十九条の二の行為» → Bool
  /-- 第二項後段: その行為が番号等を取得したものか。 -/
  «第四十九条の二_取得した» : Ref «第四十九条の二の行為» → Bool
  /-- 第二項第一号: その取得が、番号等が記載され、又は記録された書面又は記録媒体の記載又は記録の複製を作成するもの
  か。 -/
  «第四十九条の二_複製を作成した» : Ref «第四十九条の二の行為» → Bool
  /-- 第二項第一号: 複製の作成について、書面又は記録媒体を管理する人の承諾を得たか。 -/
  «第四十九条の二_複製について管理する人の承諾を得た» : Ref «第四十九条の二の行為» → Bool
  /-- 第二項第二号: その取得が不正アクセス行為の禁止等に関する法律第二条第四項に規定する不正アクセス行為を行うもの
  か（同法は未符号化）。 -/
  «不正アクセス行為の禁止等に関する法律第二条第四項の不正アクセス行為である» : Ref «第四十九条の二の行為» → Bool
  /-- 第三項前段: その行為が番号等の提供を受けたものか。 -/
  «第四十九条の二_提供を受けた» : Ref «第四十九条の二の行為» → Bool
  /-- 第三項後段: その行為が番号等を保管したものか。 -/
  «第四十九条の二_保管した» : Ref «第四十九条の二の行為» → Bool
  /-- 第三項前段: その提供又は提供の受領が有償であるか。 -/
  «第四十九条の二_有償で行つた» : Ref «第四十九条の二の行為» → Bool
  /-- 第三項後段: その保管が有償で提供する目的でされたか。 -/
  «第四十九条の二_有償で提供する目的があつた» : Ref «第四十九条の二の行為» → Bool
  /-- 第三項: その行為に正当な理由があるか（評価を要する）。 -/
  «第四十九条の二_正当な理由がある» : Ref «第四十九条の二の行為» → Bool
  /-- 第四項: 同じ行為が刑法その他の罰則の罪にも当たるか（それらは未符号化）。 -/
  «第四十九条の二_刑法その他の罰則の罪にも当たる» : Ref «第四十九条の二の行為» → Bool
attribute [provision "49_2/1", term "クレジットカード番号等取扱業者若しくはクレジットカード番号等取扱受託業者又はこれらの役員若しくは職員若しくはこれらの職にあつた者" en "the person who does the act (the operator or contractor, or its officer, employee or former officer or employee)"] «割賦販売法».«第四十九条の二の事実».«第四十九条の二_行為をした者»
attribute [provision "49_2/1", term "クレジットカード番号等" context "知り得たクレジットカード番号等を" en "the credit card number etc. the act concerns"] «割賦販売法».«第四十九条の二の事実».«第四十九条の二_対象の番号等»
attribute [provision "49_2/1", term "提供し" en "provided"] «割賦販売法».«第四十九条の二の事実».«第四十九条の二_提供した»
attribute [provision "49_2/1", term "盗用した" en "misappropriated"] «割賦販売法».«第四十九条の二の事実».«第四十九条の二_盗用した»
attribute [provision "49_2/1", term "その業務に関して知り得たクレジットカード番号等" en "credit card number etc. learned in the course of the business"] «割賦販売法».«第四十九条の二の事実».«第四十九条の二_業務に関して知り得た»
attribute [provision "49_2/1", term "自己若しくは第三者の不正な利益を図る目的" en "purpose of obtaining a wrongful gain for oneself or a third party"] «割賦販売法».«第四十九条の二の事実».«第四十九条の二_不正な利益を図る目的があつた»
attribute [provision "49_2/2", term "人を欺いてクレジットカード番号等を提供させた" en "caused a person to provide the credit card number etc. by deception"] «割賦販売法».«第四十九条の二の事実».«第四十九条の二_人を欺いて提供させた»
attribute [provision "49_2/2", term "取得した" en "acquired"] «割賦販売法».«第四十九条の二の事実».«第四十九条の二_取得した»
attribute [provision "49_2/2/1", term "その複製を作成" en "made a copy of it"] «割賦販売法».«第四十九条の二の事実».«第四十九条の二_複製を作成した»
attribute [provision "49_2/2/1", term "その承諾を得" en "obtained the consent of that person"] «割賦販売法».«第四十九条の二の事実».«第四十九条の二_複製について管理する人の承諾を得た»
attribute [provision "49_2/2/2", term "不正アクセス行為（不正アクセス行為の禁止等に関する法律（平成十一年法律第百二十八号）第二条第四項に規定する不正アクセス行為をいう" en "unauthorized computer access (as defined in Article 2(4) of the Act on Prohibition of Unauthorized Computer Access)"] «割賦販売法».«第四十九条の二の事実».«不正アクセス行為の禁止等に関する法律第二条第四項の不正アクセス行為である»
attribute [provision "49_2/3", term "その提供を受けた" en "received the provision of it"] «割賦販売法».«第四十九条の二の事実».«第四十九条の二_提供を受けた»
attribute [provision "49_2/3", term "保管した" en "kept"] «割賦販売法».«第四十九条の二の事実».«第四十九条の二_保管した»
attribute [provision "49_2/3", term "有償で" context "有償で、" en "for consideration"] «割賦販売法».«第四十九条の二の事実».«第四十九条の二_有償で行つた»
attribute [provision "49_2/3", term "有償で提供する目的" en "purpose of providing for consideration"] «割賦販売法».«第四十九条の二の事実».«第四十九条の二_有償で提供する目的があつた»
attribute [provision "49_2/3", term "正当な理由" context "正当な理由がないのに、有償で、" en "justifiable grounds"] «割賦販売法».«第四十九条の二の事実».«第四十九条の二_正当な理由がある»
attribute [provision "49_2/4", term "刑法その他の罰則の適用" en "application of the Penal Code and other penal provisions"] «割賦販売法».«第四十九条の二の事実».«第四十九条の二_刑法その他の罰則の罪にも当たる»

namespace «第四十九条の二»

/-! ## 第一項 -/

/-- 第一項: クレジットカード番号等取扱業者若しくはクレジットカード番号等取扱受託業者（受託業者は、状況の人のうちの
いずれかの取扱業者から委託を受けた者）。 -/
@[provision "49_2/1", term "クレジットカード番号等取扱業者若しくはクレジットカード番号等取扱受託業者" en "a credit card number handling business operator or a credit card number handling contractor"]
def «取扱業者又は取扱受託業者» (w : «第四十九条の二の事実») («業者» : Ref «民法».«人») : Prop :=
  «クレジットカード番号等取扱業者» w.«to第三十五条の十六の事実» «業者» ∨
  ∃ x ∈ w.«この状況の人», «クレジットカード番号等取扱業者» w.«to第三十五条の十六の事実» x ∧
    «クレジットカード番号等取扱受託業者» w.«to第三十五条の十六の事実» x «業者»

instance (w : «第四十九条の二の事実») (b : Ref «民法».«人») : Decidable («取扱業者又は取扱受託業者» w b) := by
  unfold «取扱業者又は取扱受託業者»; infer_instance

/-- 第一項: その者がその業者の役員である（本条に定義はなく、法人の役員の通常の意味による。）。 -/
@[provision "49_2/1", term "役員" en "officer"]
def «役員» (w : «第四十九条の二の事実») («業者» «者» : Ref «民法».«人») : Prop :=
  «民法».«通常の意味の役員» w.«to人の事実» «業者» «者»

instance (w : «第四十九条の二の事実») (b p : Ref «民法».«人») : Decidable («役員» w b p) := by
  unfold «役員»; infer_instance

/-- 第一項: その者がその業者の役員又は職員の職にあつた者である（役員の地位（取締役、執行役、会計参与、監査役、理事、
監事、業務を執行する社員その他これらに準ずる者）又は職員の職を退いた。）。 -/
@[provision "49_2/1", term "これらの職にあつた者" en "a person who formerly held such a position"]
def «これらの職にあつた者» (w : «第四十九条の二の事実») («業者» «者» : Ref «民法».«人») : Prop :=
  [«民法».«法人における地位».«取締役», «民法».«法人における地位».«執行役»,
   «民法».«法人における地位».«会計参与», «民法».«法人における地位».«監査役»,
   «民法».«法人における地位».«理事», «民法».«法人における地位».«監事»,
   «民法».«法人における地位».«業務を執行する社員», «民法».«法人における地位».«これらに準ずる者»].any
    (fun k => (w.«地位を退いた日» «業者» «者» k).isSome) = true ∨
  (w.«職員の職を退いた日» «業者» «者»).isSome = true

instance (w : «第四十九条の二の事実») (b p : Ref «民法».«人») : Decidable («これらの職にあつた者» w b p) := by
  unfold «これらの職にあつた者»; infer_instance

/-- 第一項: その行為をした者が、取扱業者若しくは取扱受託業者である業者自身、又はその役員若しくは職員若しくはこれらの職に
あつた者である。 -/
@[provision "49_2/1", term "クレジットカード番号等取扱業者若しくはクレジットカード番号等取扱受託業者又はこれらの役員若しくは職員若しくはこれらの職にあつた者" en "a credit card number handling business operator or contractor, or its officer or employee or a person who formerly held such a position"]
def «業者又はその役員等» (w : «第四十九条の二の事実») («業者» : Ref «民法».«人») («行為» : Ref «第四十九条の二の行為») :
    Prop :=
  «取扱業者又は取扱受託業者» w «業者» ∧
  (w.«第四十九条の二_行為をした者» «行為» = «業者» ∨ «役員» w «業者» (w.«第四十九条の二_行為をした者» «行為») ∨
    w.«法人の職員である» «業者» (w.«第四十九条の二_行為をした者» «行為») = true ∨
    «これらの職にあつた者» w «業者» (w.«第四十九条の二_行為をした者» «行為»))

instance (w : «第四十九条の二の事実») (b : Ref «民法».«人») (a : Ref «第四十九条の二の行為») :
    Decidable («業者又はその役員等» w b a) := by
  unfold «業者又はその役員等»; infer_instance

/-- 第一項: 自己若しくは第三者の不正な利益を図る目的（評価を要する概念）。 -/
@[provision "49_2/1", term "自己若しくは第三者の不正な利益を図る目的" en "purpose of obtaining a wrongful gain for oneself or a third party" status "open"]
def «不正な利益を図る目的» (w : «第四十九条の二の事実») («行為» : Ref «第四十九条の二の行為») : Prop :=
  w.«第四十九条の二_不正な利益を図る目的があつた» «行為» = true

instance (w : «第四十九条の二の事実») (a : Ref «第四十九条の二の行為») : Decidable («不正な利益を図る目的» w a) := by
  unfold «不正な利益を図る目的»; infer_instance

/-- 第一項: 取扱業者若しくは取扱受託業者又はこれらの役員若しくは職員若しくはこれらの職にあつた者が、その業務に関して
知り得たクレジットカード番号等を自己若しくは第三者の不正な利益を図る目的で、提供し、又は盗用した。業者は状況の人の
うちから探す。 -/
@[provision "49_2/1", term "クレジットカード番号等取扱業者若しくはクレジットカード番号等取扱受託業者又はこれらの役員若しくは職員若しくはこれらの職にあつた者が、その業務に関して知り得たクレジットカード番号等を自己若しくは第三者の不正な利益を図る目的で、提供し、又は盗用した" en "a credit card number handling business operator or contractor, or its officer or employee or a person who formerly held such a position, provides or misappropriates a credit card number etc. learned in the course of the business for the purpose of obtaining a wrongful gain for oneself or a third party"]
def «第一項の罪» (w : «第四十九条の二の事実») («行為者» : Ref «民法».«人») («行為» : Ref «第四十九条の二の行為») :
    Prop :=
  w.«第四十九条の二_行為をした者» «行為» = «行為者» ∧
  «クレジットカード番号等» w.«to第三十五条の十六の事実» (w.«第四十九条の二_対象の番号等» «行為») ∧
  (w.«第四十九条の二_提供した» «行為» = true ∨ w.«第四十九条の二_盗用した» «行為» = true) ∧
  (∃ b ∈ w.«この状況の人», «業者又はその役員等» w b «行為» ∧
    w.«第四十九条の二_業務に関して知り得た» «行為者» b (w.«第四十九条の二_対象の番号等» «行為») = true) ∧
  «不正な利益を図る目的» w «行為»

instance (w : «第四十九条の二の事実») (p : Ref «民法».«人») (a : Ref «第四十九条の二の行為») : Decidable («第一項の罪» w p a) := by
  unfold «第一項の罪»; infer_instance

/-- 第一項の法定刑: 三年以下の拘禁刑又は五十万円以下の罰金（併科の定めはない）。第二項・第三項（同様とする）もこれに
よる。 -/
@[provision "49_2/1", term "三年以下の拘禁刑又は五十万円以下の罰金" en "imprisonment for not more than three years or a fine of not more than 500,000 yen"]
def «法定刑» : Sanction := .criminal (some 36) (some 500000) false

/-- 第一項: 第一項の罪が成立するときは、三年以下の拘禁刑又は五十万円以下の罰金に処する。成立しなければ none。 -/
@[provision "49_2/1", term "クレジットカード番号等取扱業者若しくはクレジットカード番号等取扱受託業者又はこれらの役員若しくは職員若しくはこれらの職にあつた者が、その業務に関して知り得たクレジットカード番号等を自己若しくは第三者の不正な利益を図る目的で、提供し、又は盗用したときは、三年以下の拘禁刑又は五十万円以下の罰金に処する" en "where a credit card number handling business operator or contractor, or its officer or employee or a person who formerly held such a position, provides or misappropriates a credit card number etc. learned in the course of the business for the purpose of obtaining a wrongful gain, the offender is punished by imprisonment for not more than three years or a fine of not more than 500,000 yen"]
def «第一項の刑» (w : «第四十九条の二の事実») («行為者» : Ref «民法».«人») («行為» : Ref «第四十九条の二の行為») :
    Option Sanction :=
  if «第一項の罪» w «行為者» «行為» then some «法定刑» else none

/-! ## 第二項 -/

/-- 第二項前段: 人を欺いてクレジットカード番号等を提供させた者。 -/
@[provision "49_2/2", term "人を欺いてクレジットカード番号等を提供させた者" en "a person who causes another to provide a credit card number etc. by deception"]
def «第二項前段の罪» (w : «第四十九条の二の事実») («行為者» : Ref «民法».«人») («行為» : Ref «第四十九条の二の行為») :
    Prop :=
  w.«第四十九条の二_行為をした者» «行為» = «行為者» ∧
  «クレジットカード番号等» w.«to第三十五条の十六の事実» (w.«第四十九条の二_対象の番号等» «行為») ∧
  w.«第四十九条の二_人を欺いて提供させた» «行為» = true

instance (w : «第四十九条の二の事実») (p : Ref «民法».«人») (a : Ref «第四十九条の二の行為») : Decidable («第二項前段の罪» w p a) := by
  unfold «第二項前段の罪»; infer_instance

/-- 第二項第一号: 番号等が記載され、又は記録された人の管理に係る書面又は記録媒体の記載又は記録について、その承諾を
得ずにその複製を作成すること。 -/
@[provision "49_2/2/1", term "クレジットカード番号等が記載され、又は記録された人の管理に係る書面又は記録媒体の記載又は記録について、その承諾を得ずにその複製を作成すること" en "making a copy, without the consent of the person, of what is stated or recorded in a document or recording medium under the control of a person in which a credit card number etc. is stated or recorded"]
def «第二項第一号» (w : «第四十九条の二の事実») («行為» : Ref «第四十九条の二の行為») : Prop :=
  w.«第四十九条の二_複製を作成した» «行為» = true ∧
  w.«第四十九条の二_複製について管理する人の承諾を得た» «行為» = false

instance (w : «第四十九条の二の事実») (a : Ref «第四十九条の二の行為») : Decidable («第二項第一号» w a) := by
  unfold «第二項第一号»; infer_instance

-- PLACEHOLDER 411AC0000000128:2/4 «第四十九条の二».«不正アクセス行為»
/-- 第二項第二号括弧書: 不正アクセス行為（不正アクセス行為の禁止等に関する法律第二条第四項に規定する不正アクセス
行為。同法が符号化されるまでは入力による。）。 -/
@[provision "49_2/2/2", term "不正アクセス行為（不正アクセス行為の禁止等に関する法律（平成十一年法律第百二十八号）第二条第四項に規定する不正アクセス行為をいう" en "unauthorized computer access (meaning unauthorized computer access as defined in Article 2(4) of the Act on Prohibition of Unauthorized Computer Access (Act No. 128 of 1999))" status "external"]
def «不正アクセス行為» (w : «第四十九条の二の事実») («行為» : Ref «第四十九条の二の行為») : Prop :=
  w.«不正アクセス行為の禁止等に関する法律第二条第四項の不正アクセス行為である» «行為» = true

instance (w : «第四十九条の二の事実») (a : Ref «第四十九条の二の行為») : Decidable («不正アクセス行為» w a) := by
  unfold «不正アクセス行為»; infer_instance

/-- 第二項第二号: 不正アクセス行為を行うこと。 -/
@[provision "49_2/2/2", term "不正アクセス行為（不正アクセス行為の禁止等に関する法律（平成十一年法律第百二十八号）第二条第四項に規定する不正アクセス行為をいう。）を行うこと" en "conducting unauthorized computer access"]
def «第二項第二号» (w : «第四十九条の二の事実») («行為» : Ref «第四十九条の二の行為») : Prop :=
  «不正アクセス行為» w «行為»

instance (w : «第四十九条の二の事実») (a : Ref «第四十九条の二の行為») : Decidable («第二項第二号» w a) := by
  unfold «第二項第二号»; infer_instance

/-- 第二項後段: クレジットカード番号等を次の各号のいずれかに掲げる方法で取得した者。 -/
@[provision "49_2/2", term "クレジットカード番号等を次の各号のいずれかに掲げる方法で取得した者" en "a person who acquires a credit card number etc. by any of the methods listed in the following items"]
def «第二項後段の罪» (w : «第四十九条の二の事実») («行為者» : Ref «民法».«人») («行為» : Ref «第四十九条の二の行為») :
    Prop :=
  w.«第四十九条の二_行為をした者» «行為» = «行為者» ∧
  «クレジットカード番号等» w.«to第三十五条の十六の事実» (w.«第四十九条の二_対象の番号等» «行為») ∧
  w.«第四十九条の二_取得した» «行為» = true ∧ («第二項第一号» w «行為» ∨ «第二項第二号» w «行為»)

instance (w : «第四十九条の二の事実») (p : Ref «民法».«人») (a : Ref «第四十九条の二の行為») : Decidable («第二項後段の罪» w p a) := by
  unfold «第二項後段の罪»; infer_instance

/-- 第二項: 人を欺いてクレジットカード番号等を提供させた者も、前項と同様とする。クレジットカード番号等を各号の
いずれかに掲げる方法で取得した者も、同様とする。 -/
@[provision "49_2/2", term "人を欺いてクレジットカード番号等を提供させた者も、前項と同様とする。クレジットカード番号等を次の各号のいずれかに掲げる方法で取得した者も、同様とする" en "a person who causes another to provide a credit card number etc. by deception is punished in the same way as the preceding paragraph; the same applies to a person who acquires a credit card number etc. by any of the methods listed in the following items"]
def «第二項の刑» (w : «第四十九条の二の事実») («行為者» : Ref «民法».«人») («行為» : Ref «第四十九条の二の行為») :
    Option Sanction :=
  if «第二項前段の罪» w «行為者» «行為» ∨ «第二項後段の罪» w «行為者» «行為» then some «法定刑» else none

/-! ## 第三項 -/

/-- 第三項: 正当な理由（評価を要する概念）。 -/
@[provision "49_2/3", term "正当な理由" context "正当な理由がないのに、有償で、" en "justifiable grounds" status "open"]
def «正当な理由がある» (w : «第四十九条の二の事実») («行為» : Ref «第四十九条の二の行為») : Prop :=
  w.«第四十九条の二_正当な理由がある» «行為» = true

instance (w : «第四十九条の二の事実») (a : Ref «第四十九条の二の行為») : Decidable («正当な理由がある» w a) := by
  unfold «正当な理由がある»; infer_instance

/-- 第三項前段: 正当な理由がないのに、有償で、クレジットカード番号等を提供し、又はその提供を受けた者。 -/
@[provision "49_2/3", term "正当な理由がないのに、有償で、クレジットカード番号等を提供し、又はその提供を受けた者" en "a person who, without justifiable grounds, provides a credit card number etc. or receives its provision for consideration"]
def «第三項前段の罪» (w : «第四十九条の二の事実») («行為者» : Ref «民法».«人») («行為» : Ref «第四十九条の二の行為») :
    Prop :=
  w.«第四十九条の二_行為をした者» «行為» = «行為者» ∧
  «クレジットカード番号等» w.«to第三十五条の十六の事実» (w.«第四十九条の二_対象の番号等» «行為») ∧
  ¬ «正当な理由がある» w «行為» ∧ w.«第四十九条の二_有償で行つた» «行為» = true ∧
  (w.«第四十九条の二_提供した» «行為» = true ∨ w.«第四十九条の二_提供を受けた» «行為» = true)

instance (w : «第四十九条の二の事実») (p : Ref «民法».«人») (a : Ref «第四十九条の二の行為») : Decidable («第三項前段の罪» w p a) := by
  unfold «第三項前段の罪»; infer_instance

/-- 第三項後段: 正当な理由がないのに、有償で提供する目的で、クレジットカード番号等を保管した者。 -/
@[provision "49_2/3", term "正当な理由がないのに、有償で提供する目的で、クレジットカード番号等を保管した者" en "a person who, without justifiable grounds, keeps a credit card number etc. for the purpose of providing it for consideration"]
def «第三項後段の罪» (w : «第四十九条の二の事実») («行為者» : Ref «民法».«人») («行為» : Ref «第四十九条の二の行為») :
    Prop :=
  w.«第四十九条の二_行為をした者» «行為» = «行為者» ∧
  «クレジットカード番号等» w.«to第三十五条の十六の事実» (w.«第四十九条の二_対象の番号等» «行為») ∧
  ¬ «正当な理由がある» w «行為» ∧ w.«第四十九条の二_有償で提供する目的があつた» «行為» = true ∧
  w.«第四十九条の二_保管した» «行為» = true

instance (w : «第四十九条の二の事実») (p : Ref «民法».«人») (a : Ref «第四十九条の二の行為») : Decidable («第三項後段の罪» w p a) := by
  unfold «第三項後段の罪»; infer_instance

/-- 第三項: 正当な理由がないのに、有償で、クレジットカード番号等を提供し、又はその提供を受けた者も、第一項と同様と
する。有償で提供する目的で、クレジットカード番号等を保管した者も、同様とする。 -/
@[provision "49_2/3", term "正当な理由がないのに、有償で、クレジットカード番号等を提供し、又はその提供を受けた者も、第一項と同様とする。正当な理由がないのに、有償で提供する目的で、クレジットカード番号等を保管した者も、同様とする" en "a person who, without justifiable grounds, provides a credit card number etc. or receives its provision for consideration is punished in the same way as paragraph (1); the same applies to a person who, without justifiable grounds, keeps a credit card number etc. for the purpose of providing it for consideration"]
def «第三項の刑» (w : «第四十九条の二の事実») («行為者» : Ref «民法».«人») («行為» : Ref «第四十九条の二の行為») :
    Option Sanction :=
  if «第三項前段の罪» w «行為者» «行為» ∨ «第三項後段の罪» w «行為者» «行為» then some «法定刑» else none

/-! ## 第四項 -/

/-- 第四項: 前三項の規定（の罪）。第一項から第三項までのいずれかの罪が成立する。 -/
@[provision "49_2/4", term "前三項の規定" en "the provisions of the preceding three paragraphs"]
def «前三項の罪» (w : «第四十九条の二の事実») («行為者» : Ref «民法».«人») («行為» : Ref «第四十九条の二の行為») :
    Prop :=
  «第一項の罪» w «行為者» «行為» ∨ «第二項前段の罪» w «行為者» «行為» ∨ «第二項後段の罪» w «行為者» «行為» ∨
    «第三項前段の罪» w «行為者» «行為» ∨ «第三項後段の罪» w «行為者» «行為»

instance (w : «第四十九条の二の事実») (p : Ref «民法».«人») (a : Ref «第四十九条の二の行為») : Decidable («前三項の罪» w p a) := by
  unfold «前三項の罪»; infer_instance

/-- 第四項: 前三項の規定は、刑法その他の罰則の適用を妨げない（前三項の罪が成立し、同じ行為が刑法その他の罰則の罪にも
当たるときは、それらの罰則も適用される。）。 -/
@[provision "49_2/4", term "前三項の規定は、刑法その他の罰則の適用を妨げない" en "the provisions of the preceding three paragraphs do not preclude the application of the Penal Code or other penal provisions"]
def «第四項_他の罰則も適用される» (w : «第四十九条の二の事実») («行為者» : Ref «民法».«人»)
    («行為» : Ref «第四十九条の二の行為») : Prop :=
  «前三項の罪» w «行為者» «行為» ∧ w.«第四十九条の二_刑法その他の罰則の罪にも当たる» «行為» = true

instance (w : «第四十九条の二の事実») (p : Ref «民法».«人») (a : Ref «第四十九条の二の行為») : Decidable («第四項_他の罰則も適用される» w p a) := by
  unfold «第四項_他の罰則も適用される»; infer_instance

end «第四十九条の二»

end «割賦販売法»
