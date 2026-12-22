import Horei
import Law.L129AC0000000089.Persons
import Law.L323AC0000000120.Organs
import Law.L356AC0000000059.Art2
import Law.L356AC0000000059.Art4
import Law.L356AC0000000059.Art8
import Law.L357M50000040010.Art5

/-! # 銀行法施行規則 第十条の二（外国における預金等の受入れを内容とする契約の締結の代理等の委託等の届出）

第一項（法第八条第四項の内閣府令で定める者: 第一号〜第四号の外国銀行）、第二項（「親会社等」「子会社等」の
定義と議決権のみなし）、第三項（法第八条第四項の届出書に添付する書面と金融庁長官等への提出義務）を符号化する。

関係による符号化（`Horei.Relation`）:

* 銀行、外国銀行、親会社等、子会社等、銀行持株会社は人（`Ref «民法».«人»`）であり、型ではなく人について判断する
  定義である。旧符号化の `«主体»`・`«関係者»`（番号による参照）と施行令の受託者の記録は廃した。
* 本条の「外国銀行」は第一項第一号括弧書の定義（外国の法令に準拠して外国において銀行業を営む者）であり、
  法第四条第三項の `«外国において銀行業を営む者»` で判定する（施行令第一条の二の「外国銀行」と異なり、
  銀行等を除かない。）。
* 第一項各号の「銀行」は、法第八条第四項の届出をする当該銀行と読む。第三号の銀行持株会社、第四号の親会社等は
  この状況の人（`«この状況の人»`）のうちから探す。
* 「親会社等」「子会社等」は、法第二条の議決権の保有（`«保有する議決権»`、第十一項により算入されるもの）で判定
  する。法第二条第六項の `«総株主等の議決権»` の百分の五十を超えるかは法第二条第八項の `«過半数の議決権を保有する»`
  （自然数の比較）による。第二項後段のみなし（子会社等が保有する議決権は親会社等が保有するものとみなす。）は、
  法第二条第八項と同様に、親会社等とその子会社等が議決権を保有する発行者を候補として、子会社等が増えなくなるまで
  （千回を上限として）繰り返して適用する。「法人等」は民法の `«法人»`（外国法人を含む。）で判定する。
* 第三項の提出義務は、法第八条第四項の届出義務が生じるとき（`«第八条第四項の届出義務»`）に生じる。届出書の
  提出は届出をしようとするその届出自体であるから、本項は期限を定めない（`.continuing`。同項の「あらかじめ」は
  法第八条第四項の義務が持つ。）。義務は銀行が負い、法第八条第四項の届出の受理の権限を行う行政機関
  （法第五十九条）に対して負う（旧符号化は期限だけを返していた。）。
* 契約の締結と終了のいずれをしようとするかは法第八条の事実が問わないので、委託契約（法第八条の実体
  `«第八条第三項の委託契約»`）についての本条の事実として問う。届出書は実体（`«施行規則第十条の二の届出書»`）
  であり、その委託契約について提出した届出書をすべて挙げる。提出先（行政機関）と添付した書面は届出書についての
  事実であり、提出先が金融庁長官等であるかは施行規則第五条の `«金融庁長官等»` で判断する。
* 「外国銀行代理業者」は、ここでは法第八条第四項の届出に係る委託契約の相手方をいう。
-/

-- lint: allow reference 10_2/2 第二項は第一項第四号及び各号で用いる「親会社等」「子会社等」の定義であり、第一項の各号の定義が第二項の定義を呼ぶ（第二項が第一項を判断に用いるのではない。）。
-- lint: allow party 10_2/1 「内閣府令で定める者」は法第八条第四項の委任事項であり、本条第一項がこれを定める（defines «第八条第四項_その他の内閣府令で定める者»）。法第五十二条の二第二項の外国銀行グループに属する者の委任事項とは別の語である。

open Horei «銀行法»

namespace «銀行法施行規則»

instrument "357M50000040010" "357M50000040010_20260930_508M60000002086" "府省令" "銀行法施行規則"

/-! ## 第二項 親会社等・子会社等 -/

/-- 第二項: 「保有者たち」が（合わせて）、他の法人等 c の総株主等の議決権（法第二条第六項）の百分の五十を超える
議決権を保有する。 -/
@[provision "10_2/2", term "百分の五十を超える議決権を保有する" en "holds more than fifty percent of the voting rights"]
def «第十条の二_百分の五十を超える議決権を保有する» (w : «子会社の事実»)
    («保有者たち» : List (Ref «民法».«人»)) («他の法人等» : Ref «民法».«人») : Prop :=
  «民法».«法人» (w.«人としての事実» «他の法人等») ∧
  «過半数の議決権を保有する» w «保有者たち» «他の法人等»

instance (w : «子会社の事実») (hs : List (Ref «民法».«人»)) (c : Ref «民法».«人») :
    Decidable («第十条の二_百分の五十を超える議決権を保有する» w hs c) := by
  unfold «第十条の二_百分の五十を超える議決権を保有する»; infer_instance

/-- 第二項後段: 子会社等が保有する議決権は、当該子会社等の親会社等が保有する議決権とみなす。法人等及び既に
子会社等とされた法人等 s が合わせて百分の五十を超える議決権を保有する他の法人等（候補は、それらの者が議決権を
保有する発行者である。）を子会社等に加え、子会社等が増えなくなれば、そこで止まる（`n` は繰返しの上限）。 -/
@[provision "10_2/2", term "子会社等が保有する議決権は、当該子会社等の親会社等が保有する議決権とみなす"
    en "voting rights held by a subsidiary entity, etc. are deemed to be held by its parent entity, etc."]
def «第十条の二_子会社等の探索» (w : «子会社の事実») («法人等» : Ref «民法».«人») :
    Nat → List (Ref «民法».«人») → List (Ref «民法».«人»)
  | 0, s => s
  | n + 1, s =>
    let t := ((«法人等» :: s).flatMap (fun h => (w.«保有する議決権» h).map w.«議決権の発行者»)).eraseDups.filter
      (fun c => decide (c ≠ «法人等» ∧
        «第十条の二_百分の五十を超える議決権を保有する» w («法人等» :: s) c))
    if t.length ≤ s.length then s else «第十条の二_子会社等の探索» w «法人等» n t

/-- 第二項: 前項各号に規定する「子会社等」とは、親会社等によりその総株主等の議決権の百分の五十を超える
議決権を保有されている他の法人等をいう。この場合において、子会社等が保有する議決権は、当該子会社等の
親会社等が保有する議決権とみなす。「他の法人等」は「法人等」の子会社等である。後段のみなしを、子会社等が
増えなくなるまで（千回を上限として）繰り返して適用する。法人等でない者は子会社等を持たない。 -/
@[provision "10_2/2", term "前項各号に規定する「子会社等」とは、親会社等によりその総株主等の議決権の百分の五十を超える議決権を保有されている他の法人等をいう。この場合において、子会社等が保有する議決権は、当該子会社等の親会社等が保有する議決権とみなす"
    en "\"subsidiary entity, etc.\" under the items of the preceding paragraph means another juridical person, etc. more than fifty percent of whose voting rights are held by a parent entity, etc.; voting rights held by a subsidiary entity, etc. are deemed held by its parent entity, etc."]
def «第十条の二_子会社等» (w : «子会社の事実») («法人等» «他の法人等» : Ref «民法».«人») : Prop :=
  «他の法人等» ∈
    (if «民法».«法人» (w.«人としての事実» «法人等») then «第十条の二_子会社等の探索» w «法人等» 1000 [] else [])

instance (w : «子会社の事実») (p c : Ref «民法».«人») : Decidable («第十条の二_子会社等» w p c) := by
  unfold «第十条の二_子会社等»; infer_instance

/-- 第二項: 前項第四号に規定する「親会社等」とは、他の法人等の総株主等の議決権の百分の五十を超える
議決権を保有する法人等をいう（子会社等の議決権のみなしを含む。）。「法人等」は「他の法人等」の親会社等である。 -/
@[provision "10_2/2", term "前項第四号に規定する「親会社等」とは、他の法人等の総株主等の議決権（法第二条第六項に規定する総株主等の議決権をいう。第三十四条の六十八第三項及び第三十四条の七十七第二項を除き、以下同じ。）の百分の五十を超える議決権を保有する法人等をいい"
    en "\"parent entity, etc.\" under item (iv) of the preceding paragraph means a juridical person, etc. holding more than fifty percent of the voting rights of all shareholders, etc. (as defined in Article 2(6) of the Act) of another juridical person, etc."]
def «第十条の二_親会社等» (w : «子会社の事実») («法人等» «他の法人等» : Ref «民法».«人») : Prop :=
  «民法».«法人» (w.«人としての事実» «法人等») ∧ «第十条の二_子会社等» w «法人等» «他の法人等»

instance (w : «子会社の事実») (p c : Ref «民法».«人») : Decidable («第十条の二_親会社等» w p c) := by
  unfold «第十条の二_親会社等»; infer_instance

/-! ## 第一項 法第八条第四項の内閣府令で定める者 -/

/-- 第一項第一号括弧書: 「外国銀行」とは、外国の法令に準拠して外国において銀行業を営む者をいう
（第一項において同じ。）。 -/
@[provision "10_2/1/1", term "外国銀行（外国の法令に準拠して外国において銀行業を営む者をいう。以下この項において同じ。）"
    en "foreign bank (a person carrying on banking business in a foreign state under foreign laws; the same applies in this paragraph)"]
def «第十条の二第一項_外国銀行» (w : «銀行法施行令».«特殊関係者の判定の事実») (p : Ref «民法».«人») : Prop :=
  «外国において銀行業を営む者» w p

instance (w : «銀行法施行令».«特殊関係者の判定の事実») (p : Ref «民法».«人») :
    Decidable («第十条の二第一項_外国銀行» w p) := by
  unfold «第十条の二第一項_外国銀行»; infer_instance

/-- 第一項第一号: 銀行の子会社等である外国銀行。 -/
@[provision "10_2/1/1", term "銀行の子会社等である外国銀行（外国の法令に準拠して外国において銀行業を営む者をいう。以下この項において同じ。）"
    en "a foreign bank that is a subsidiary entity, etc. of the bank"]
def «第十条の二第一項第一号に掲げる者» (w : «銀行法施行令».«特殊関係者の判定の事実»)
    («銀行» «外国銀行» : Ref «民法».«人») : Prop :=
  «銀行法».«銀行» w.«to銀行の事実» «銀行» ∧ «第十条の二第一項_外国銀行» w «外国銀行» ∧
  «第十条の二_子会社等» w.«to子会社の事実» «銀行» «外国銀行»

instance (w : «銀行法施行令».«特殊関係者の判定の事実») (b y : Ref «民法».«人») :
    Decidable («第十条の二第一項第一号に掲げる者» w b y) := by
  unfold «第十条の二第一項第一号に掲げる者»; infer_instance

/-- 第一項第二号: 銀行を子会社等とする外国銀行。 -/
@[provision "10_2/1/2", term "銀行を子会社等とする外国銀行" en "a foreign bank having the bank as its subsidiary entity, etc."]
def «第十条の二第一項第二号に掲げる者» (w : «銀行法施行令».«特殊関係者の判定の事実»)
    («銀行» «外国銀行» : Ref «民法».«人») : Prop :=
  «銀行法».«銀行» w.«to銀行の事実» «銀行» ∧ «第十条の二第一項_外国銀行» w «外国銀行» ∧
  «第十条の二_親会社等» w.«to子会社の事実» «外国銀行» «銀行»

instance (w : «銀行法施行令».«特殊関係者の判定の事実») (b y : Ref «民法».«人») :
    Decidable («第十条の二第一項第二号に掲げる者» w b y) := by
  unfold «第十条の二第一項第二号に掲げる者»; infer_instance

/-- 第一項第三号: 銀行を子会社等とする銀行持株会社の子会社等である外国銀行（前二号に掲げる者を除く。）。
銀行持株会社は、この状況の人のうちから探す。 -/
@[provision "10_2/1/3", term "銀行を子会社等とする銀行持株会社の子会社等である外国銀行（前二号に掲げる者を除く。）"
    en "a foreign bank that is a subsidiary entity, etc. of a bank holding company having the bank as its subsidiary entity, etc. (excluding those in the preceding two items)"]
def «第十条の二第一項第三号に掲げる者» (w : «銀行法施行令».«特殊関係者の判定の事実»)
    («銀行» «外国銀行» : Ref «民法».«人») : Prop :=
  unless'
    («銀行法».«銀行» w.«to銀行の事実» «銀行» ∧ «第十条の二第一項_外国銀行» w «外国銀行» ∧
      ∃ h ∈ w.«この状況の人», «銀行持株会社» w.«to持株会社の事実» h ∧
        «第十条の二_子会社等» w.«to子会社の事実» h «銀行» ∧
        «第十条の二_子会社等» w.«to子会社の事実» h «外国銀行»)
    («第十条の二第一項第一号に掲げる者» w «銀行» «外国銀行» ∨
      «第十条の二第一項第二号に掲げる者» w «銀行» «外国銀行»)

instance (w : «銀行法施行令».«特殊関係者の判定の事実») (b y : Ref «民法».«人») :
    Decidable («第十条の二第一項第三号に掲げる者» w b y) := by
  unfold «第十条の二第一項第三号に掲げる者»; infer_instance

/-- 第一項第四号: 銀行を子会社等とする親会社等の子会社等である外国銀行（前三号に掲げる者を除く。）。
親会社等は、この状況の人のうちから探す。 -/
@[provision "10_2/1/4", term "銀行を子会社等とする親会社等の子会社等である外国銀行（前三号に掲げる者を除く。）"
    en "a foreign bank that is a subsidiary entity, etc. of a parent entity, etc. having the bank as its subsidiary entity, etc. (excluding those in the preceding three items)"]
def «第十条の二第一項第四号に掲げる者» (w : «銀行法施行令».«特殊関係者の判定の事実»)
    («銀行» «外国銀行» : Ref «民法».«人») : Prop :=
  unless'
    («銀行法».«銀行» w.«to銀行の事実» «銀行» ∧ «第十条の二第一項_外国銀行» w «外国銀行» ∧
      ∃ p ∈ w.«この状況の人», «第十条の二_親会社等» w.«to子会社の事実» p «銀行» ∧
        «第十条の二_子会社等» w.«to子会社の事実» p «外国銀行»)
    («第十条の二第一項第一号に掲げる者» w «銀行» «外国銀行» ∨
      «第十条の二第一項第二号に掲げる者» w «銀行» «外国銀行» ∨
      «第十条の二第一項第三号に掲げる者» w «銀行» «外国銀行»)

instance (w : «銀行法施行令».«特殊関係者の判定の事実») (b y : Ref «民法».«人») :
    Decidable («第十条の二第一項第四号に掲げる者» w b y) := by
  unfold «第十条の二第一項第四号に掲げる者»; infer_instance

/-- 第一項: 法第八条第四項に規定する内閣府令で定める者は、次に掲げる者（第一号〜第四号）とする。
「外国銀行」は「銀行」について同項の内閣府令で定める者である。 -/
@[provision "10_2/1", term "法第八条第四項に規定する内閣府令で定める者は、次に掲げる者とする"
    en "the persons specified by Cabinet Office Order under Article 8(4) of the Act are the following persons",
  defines «銀行法».«第八条第四項_その他の内閣府令で定める者»]
def «第十条の二第一項に掲げる者» (w : «銀行法施行令».«特殊関係者の判定の事実»)
    («銀行» «外国銀行» : Ref «民法».«人») : Prop :=
  «第十条の二第一項第一号に掲げる者» w «銀行» «外国銀行» ∨
  «第十条の二第一項第二号に掲げる者» w «銀行» «外国銀行» ∨
  «第十条の二第一項第三号に掲げる者» w «銀行» «外国銀行» ∨
  «第十条の二第一項第四号に掲げる者» w «銀行» «外国銀行»

instance (w : «銀行法施行令».«特殊関係者の判定の事実») (b y : Ref «民法».«人») :
    Decidable («第十条の二第一項に掲げる者» w b y) := by
  unfold «第十条の二第一項に掲げる者»; infer_instance

/-! ## 第三項 届出書の添付書面と提出 -/

/-- 第三項各号: 銀行が外国銀行代理業者との間で委託契約を締結しようとするか、終了しようとするか。 -/
@[provision "10_2/3", term "次の各号に掲げる場合の区分" en "the classification of cases listed in the following items"]
inductive «第十条の二_委託契約の締結又は終了の別» where
  /-- 第一号: 委託契約を締結しようとする場合。 -/
  | «締結»
  /-- 第二号: 委託契約を終了しようとする場合。 -/
  | «終了»
  deriving Repr, DecidableEq
attribute [provision "10_2/3/1", term "締結しようとする" en "is to conclude"] «銀行法施行規則».«第十条の二_委託契約の締結又は終了の別».«締結»
attribute [provision "10_2/3/2", term "終了しようとする" en "is to terminate"] «銀行法施行規則».«第十条の二_委託契約の締結又は終了の別».«終了»

/-- 第三項各号: 届出書に添付する書面の種類。 -/
@[provision "10_2/3", term "当該各号に定める書面" en "the documents specified in the respective items"]
inductive «第十条の二_届出書の添付書面» where
  /-- 第一号イ・第二号イ: 理由書。 -/
  | «理由書»
  /-- 第一号ロ・第二号ロ: 外国銀行代理業者の商号又は名称を記載した書面。 -/
  | «外国銀行代理業者の商号又は名称を記載した書面»
  /-- 第一号ハ: 銀行と外国銀行代理業者との間の資本関係を記載した書面。 -/
  | «銀行と外国銀行代理業者との間の資本関係を記載した書面»
  /-- 第一号ニ: 銀行と外国銀行代理業者との間の当該届出に係る委託契約の内容を記載した書面。 -/
  | «届出に係る委託契約の内容を記載した書面»
  /-- 第一号ホ: ニの規定による委託契約の締結予定日を記載した書面。 -/
  | «委託契約の締結予定日を記載した書面»
  /-- 第一号ヘ・第二号ハ: 外国銀行代理業者の委託業務の内容及び方法を記載した書面。 -/
  | «外国銀行代理業者の委託業務の内容及び方法を記載した書面»
  /-- 第二号ニ: 当該銀行及び外国銀行代理業者との委託契約の終了予定日を記載した書面。 -/
  | «委託契約の終了予定日を記載した書面»
  deriving Repr, DecidableEq
attribute [provision "10_2/3/1/1", term "理由書" en "statement of reasons"] «銀行法施行規則».«第十条の二_届出書の添付書面».«理由書»
attribute [provision "10_2/3/1/2", term "外国銀行代理業者の商号又は名称を記載した書面" en "document stating the trade name or name of the foreign bank agent"] «銀行法施行規則».«第十条の二_届出書の添付書面».«外国銀行代理業者の商号又は名称を記載した書面»
attribute [provision "10_2/3/1/3", term "銀行と外国銀行代理業者との間の資本関係を記載した書面" en "document stating the capital relationship between the bank and the foreign bank agent"] «銀行法施行規則».«第十条の二_届出書の添付書面».«銀行と外国銀行代理業者との間の資本関係を記載した書面»
attribute [provision "10_2/3/1/4", term "銀行と外国銀行代理業者との間の当該届出に係る委託契約の内容を記載した書面" en "document stating the contents of the entrustment contract between the bank and the foreign bank agent pertaining to the notification"] «銀行法施行規則».«第十条の二_届出書の添付書面».«届出に係る委託契約の内容を記載した書面»
attribute [provision "10_2/3/1/5", term "ニの規定による委託契約の締結予定日を記載した書面" en "document stating the scheduled date of conclusion of the entrustment contract under (d)"] «銀行法施行規則».«第十条の二_届出書の添付書面».«委託契約の締結予定日を記載した書面»
attribute [provision "10_2/3/1/6", term "外国銀行代理業者の委託業務の内容及び方法を記載した書面" en "document stating the contents and methods of the entrusted business of the foreign bank agent"] «銀行法施行規則».«第十条の二_届出書の添付書面».«外国銀行代理業者の委託業務の内容及び方法を記載した書面»
attribute [provision "10_2/3/2/4", term "当該銀行及び外国銀行代理業者との委託契約の終了予定日を記載した書面" en "document stating the scheduled date of termination of the entrustment contract between the bank and the foreign bank agent"] «銀行法施行規則».«第十条の二_届出書の添付書面».«委託契約の終了予定日を記載した書面»

/-- 第三項: 法第八条第四項の規定による届出のために提出した一の届出書。 -/
@[provision "10_2/3", term "届出書" en "notification", entity]
structure «施行規則第十条の二の届出書» where
  deriving Repr, DecidableEq

/-- 第三項の判断に必要な、法第八条第四項の届出に係る委託契約と、その届出書の提出に関する事実。法第八条の事実と
金融庁長官等の事実を拡張する。 -/
@[provision "10_2/3", situation]
structure «第十条の二第三項の事実» extends «第八条の事実», «金融庁長官等の事実» where
  /-- 第三項各号: その委託契約を締結しようとするか、終了しようとするか。 -/
  «第十条の二_委託契約の締結又は終了» :
    Ref «第八条第三項の委託契約» → «第十条の二_委託契約の締結又は終了の別»
  /-- 第三項: その委託契約について法第八条第四項の規定による届出のために提出した届出書（すべてを挙げる。）。 -/
  «第十条の二_委託契約の届出書» : Ref «第八条第三項の委託契約» → List (Ref «施行規則第十条の二の届出書»)
  /-- 第三項: その届出書を提出した先の行政機関。 -/
  «第十条の二_委託契約の届出書を提出した先» :
    Ref «施行規則第十条の二の届出書» → Ref «国家行政組織法».«行政機関»
  /-- 第三項: その届出書に添付した書面。 -/
  «第十条の二_委託契約の届出書に添付した書面» :
    Ref «施行規則第十条の二の届出書» → List «第十条の二_届出書の添付書面»
attribute [provision "10_2/3", term "次の各号に掲げる場合の区分" en "which of the cases listed in the following items applies to the entrustment contract"] «銀行法施行規則».«第十条の二第三項の事実».«第十条の二_委託契約の締結又は終了»
attribute [provision "10_2/3", term "届出書" en "notification submitted"] «銀行法施行規則».«第十条の二第三項の事実».«第十条の二_委託契約の届出書»
attribute [provision "10_2/3", term "金融庁長官等に提出" en "authority to which the notification was submitted"] «銀行法施行規則».«第十条の二第三項の事実».«第十条の二_委託契約の届出書を提出した先»
attribute [provision "10_2/3", term "当該各号に定める書面を添付し" en "documents attached to the notification"] «銀行法施行規則».«第十条の二第三項の事実».«第十条の二_委託契約の届出書に添付した書面»

/-- 第三項: 銀行が、その委託契約について法第八条第四項の規定による届出をしようとする（同項の届出義務が
生じる。）。 -/
@[provision "10_2/3", term "法第八条第四項の規定による届出をしようとする" en "intends to make the notification under Article 8(4) of the Act"]
def «第十条の二第三項の届出をしようとする» (w : «第十条の二第三項の事実») («銀行» : Ref «民法».«人»)
    (x : Ref «第八条第三項の委託契約») : Prop :=
  «銀行法».«銀行» w.«to銀行の事実» «銀行» ∧
  («第八条第四項の届出義務» w.«to第八条の事実» «銀行» x).isSome = true

instance (w : «第十条の二第三項の事実») (b : Ref «民法».«人») (x : Ref «第八条第三項の委託契約») :
    Decidable («第十条の二第三項の届出をしようとする» w b x) := by
  unfold «第十条の二第三項の届出をしようとする»; infer_instance

/-! ### 第一号 委託契約を締結しようとする場合 -/

/-- 第一号: 銀行が外国銀行代理業者との間で委託契約を締結しようとする場合。 -/
@[provision "10_2/3/1", term "銀行が外国銀行代理業者との間で委託契約を締結しようとする場合"
    en "where the bank is to conclude an entrustment contract with a foreign bank agent"]
def «第十条の二第三項第一号の場合» (w : «第十条の二第三項の事実») («銀行» : Ref «民法».«人»)
    (x : Ref «第八条第三項の委託契約») : Prop :=
  «銀行法».«銀行» w.«to銀行の事実» «銀行» ∧ w.«第十条の二_委託契約の締結又は終了» x = .«締結»

instance (w : «第十条の二第三項の事実») (b : Ref «民法».«人») (x : Ref «第八条第三項の委託契約») :
    Decidable («第十条の二第三項第一号の場合» w b x) := by
  unfold «第十条の二第三項第一号の場合»; infer_instance

/-- 第一号: 次に掲げる書面（イ〜ヘ）をすべて添付した。 -/
@[provision "10_2/3/1", term "次に掲げる書面" en "the following documents"]
def «第十条の二第三項第一号の書面をすべて添付した» (w : «第十条の二第三項の事実»)
    («届出書» : Ref «施行規則第十条の二の届出書») : Prop :=
  ∀ s ∈ [.«理由書», .«外国銀行代理業者の商号又は名称を記載した書面»,
      .«銀行と外国銀行代理業者との間の資本関係を記載した書面», .«届出に係る委託契約の内容を記載した書面»,
      .«委託契約の締結予定日を記載した書面», .«外国銀行代理業者の委託業務の内容及び方法を記載した書面»],
    s ∈ w.«第十条の二_委託契約の届出書に添付した書面» «届出書»

instance (w : «第十条の二第三項の事実») (a : Ref «施行規則第十条の二の届出書») :
    Decidable («第十条の二第三項第一号の書面をすべて添付した» w a) := by
  unfold «第十条の二第三項第一号の書面をすべて添付した»; infer_instance

/-! ### 第二号 委託契約を終了しようとする場合 -/

/-- 第二号: 銀行が外国銀行代理業者との間で委託契約を終了しようとする場合。 -/
@[provision "10_2/3/2", term "銀行が外国銀行代理業者との間で委託契約を終了しようとする場合"
    en "where the bank is to terminate an entrustment contract with a foreign bank agent"]
def «第十条の二第三項第二号の場合» (w : «第十条の二第三項の事実») («銀行» : Ref «民法».«人»)
    (x : Ref «第八条第三項の委託契約») : Prop :=
  «銀行法».«銀行» w.«to銀行の事実» «銀行» ∧ w.«第十条の二_委託契約の締結又は終了» x = .«終了»

instance (w : «第十条の二第三項の事実») (b : Ref «民法».«人») (x : Ref «第八条第三項の委託契約») :
    Decidable («第十条の二第三項第二号の場合» w b x) := by
  unfold «第十条の二第三項第二号の場合»; infer_instance

/-- 第二号イ: 理由書を添付した。 -/
@[provision "10_2/3/2/1", term "理由書" en "statement of reasons"]
def «第十条の二第三項第二号イの書面を添付した» (w : «第十条の二第三項の事実»)
    («届出書» : Ref «施行規則第十条の二の届出書») : Prop :=
  .«理由書» ∈ w.«第十条の二_委託契約の届出書に添付した書面» «届出書»

instance (w : «第十条の二第三項の事実») (a : Ref «施行規則第十条の二の届出書») :
    Decidable («第十条の二第三項第二号イの書面を添付した» w a) := by
  unfold «第十条の二第三項第二号イの書面を添付した»; infer_instance

/-- 第二号ロ: 外国銀行代理業者の商号又は名称を記載した書面を添付した。 -/
@[provision "10_2/3/2/2", term "外国銀行代理業者の商号又は名称を記載した書面"
    en "document stating the trade name or name of the foreign bank agent"]
def «第十条の二第三項第二号ロの書面を添付した» (w : «第十条の二第三項の事実»)
    («届出書» : Ref «施行規則第十条の二の届出書») : Prop :=
  .«外国銀行代理業者の商号又は名称を記載した書面» ∈ w.«第十条の二_委託契約の届出書に添付した書面» «届出書»

instance (w : «第十条の二第三項の事実») (a : Ref «施行規則第十条の二の届出書») :
    Decidable («第十条の二第三項第二号ロの書面を添付した» w a) := by
  unfold «第十条の二第三項第二号ロの書面を添付した»; infer_instance

/-- 第二号ハ: 外国銀行代理業者の委託業務の内容及び方法を記載した書面を添付した。 -/
@[provision "10_2/3/2/3", term "外国銀行代理業者の委託業務の内容及び方法を記載した書面"
    en "document stating the contents and methods of the entrusted business of the foreign bank agent"]
def «第十条の二第三項第二号ハの書面を添付した» (w : «第十条の二第三項の事実»)
    («届出書» : Ref «施行規則第十条の二の届出書») : Prop :=
  .«外国銀行代理業者の委託業務の内容及び方法を記載した書面» ∈ w.«第十条の二_委託契約の届出書に添付した書面» «届出書»

instance (w : «第十条の二第三項の事実») (a : Ref «施行規則第十条の二の届出書») :
    Decidable («第十条の二第三項第二号ハの書面を添付した» w a) := by
  unfold «第十条の二第三項第二号ハの書面を添付した»; infer_instance

/-- 第二号: 次に掲げる書面（イ〜ニ）をすべて添付した。ニの書面は `«委託契約の終了予定日を記載した書面»`。 -/
@[provision "10_2/3/2", term "次に掲げる書面" en "the following documents"]
def «第十条の二第三項第二号の書面をすべて添付した» (w : «第十条の二第三項の事実»)
    («届出書» : Ref «施行規則第十条の二の届出書») : Prop :=
  «第十条の二第三項第二号イの書面を添付した» w «届出書» ∧ «第十条の二第三項第二号ロの書面を添付した» w «届出書» ∧
  «第十条の二第三項第二号ハの書面を添付した» w «届出書» ∧
  .«委託契約の終了予定日を記載した書面» ∈ w.«第十条の二_委託契約の届出書に添付した書面» «届出書»

instance (w : «第十条の二第三項の事実») (a : Ref «施行規則第十条の二の届出書») :
    Decidable («第十条の二第三項第二号の書面をすべて添付した» w a) := by
  unfold «第十条の二第三項第二号の書面をすべて添付した»; infer_instance

/-! ### 提出義務 -/

/-- 第三項: 次の各号に掲げる場合の区分に応じ当該各号に定める書面を、その届出書に添付した。 -/
@[provision "10_2/3", term "次の各号に掲げる場合の区分に応じ当該各号に定める書面を添付し"
    en "attached the documents specified in the respective items according to the classification of cases listed in the following items"]
def «第十条の二第三項の書面を添付した» (w : «第十条の二第三項の事実») («銀行» : Ref «民法».«人»)
    (x : Ref «第八条第三項の委託契約») («届出書» : Ref «施行規則第十条の二の届出書») : Prop :=
  («第十条の二第三項第一号の場合» w «銀行» x → «第十条の二第三項第一号の書面をすべて添付した» w «届出書») ∧
  («第十条の二第三項第二号の場合» w «銀行» x → «第十条の二第三項第二号の書面をすべて添付した» w «届出書»)

instance (w : «第十条の二第三項の事実») (b : Ref «民法».«人») (x : Ref «第八条第三項の委託契約»)
    (a : Ref «施行規則第十条の二の届出書») : Decidable («第十条の二第三項の書面を添付した» w b x a) := by
  unfold «第十条の二第三項の書面を添付した»; infer_instance

/-- 第三項: 銀行は、法第八条第四項の規定による届出をしようとするときは、届出書に、次の各号に掲げる場合の
区分に応じ当該各号に定める書面を添付して金融庁長官等に提出しなければならない。届出をしようとするときの
届出書の提出はその届出自体であり、本項は期限を定めない（`.continuing`。「あらかじめ」は法第八条第四項の
義務が持つ。）。銀行が、法第八条第四項の届出の受理の権限を行う行政機関（法第五十九条）
に対して負う。 -/
@[provision "10_2/3", term "銀行は、法第八条第四項の規定による届出をしようとするときは、届出書に、次の各号に掲げる場合の区分に応じ当該各号に定める書面を添付して金融庁長官等に提出しなければならない"
    en "a bank intending to make the notification under Article 8(4) of the Act must submit to the Commissioner of the Financial Services Agency, etc. a notification with the documents specified in the respective items attached"]
def «第十条の二第三項の提出義務» (w : «第十条の二第三項の事実») («銀行» : Ref «民法».«人»)
    (x : Ref «第八条第三項の委託契約») : Option (Duty «民法».«人» «国家行政組織法».«行政機関») :=
  if «第十条の二第三項の届出をしようとする» w «銀行» x then
    some { obligor := .person «銀行»
           owedTo := .organ («権限を行う行政機関» w.«to権限の委任の事実» «第八条第四項の届出の受理の権限» «銀行»)
           deadline := .continuing }
  else none

/-- 第三項の義務を満たす: 区分に応じた書面を添付した届出書を金融庁長官等に提出した（義務が
生じない場合を含む。）。 -/
@[provision "10_2/3"]
def «第十条の二第三項の提出義務を満たす» (w : «第十条の二第三項の事実») («銀行» : Ref «民法».«人»)
    (x : Ref «第八条第三項の委託契約») : Prop :=
  ∀ _d ∈ («第十条の二第三項の提出義務» w «銀行» x).toList,
    ∃ a ∈ w.«第十条の二_委託契約の届出書» x,
      «金融庁長官等» w.«to金融庁長官等の事実» (w.«第十条の二_委託契約の届出書を提出した先» a) ∧
      «第十条の二第三項の書面を添付した» w «銀行» x a

instance (w : «第十条の二第三項の事実») (b : Ref «民法».«人») (x : Ref «第八条第三項の委託契約») :
    Decidable («第十条の二第三項の提出義務を満たす» w b x) := by
  unfold «第十条の二第三項の提出義務を満たす»; infer_instance

end «銀行法施行規則»
