import Horei
import Law.L129AC0000000089.Persons
import Law.L356AC0000000059.Art2

/-! # 銀行法施行令 第一条の二（外国銀行に係る特殊関係者）

銀行法第四条第三項本文の「政令で定める特殊の関係のある者」（外国銀行と特殊の関係のある者）を
第一号〜第七号として定める。

読み方（関係による符号化。`Horei.Relation`）:

* 判断に関係する者は `Ref «民法».«人»` であり、外国銀行、特殊の関係のある者、銀行業の免許を申請した者は
  規定の引数である（旧符号化では `«特殊関係者の判定に関係する者»` の記録の一覧と番号で互いを参照していた。）。
* 株式等の保有は法第二条の `«持株会社の事実»` の出資（`«出資»`。保有する者の `«保有する出資»`、
  `«出資の発行者»`、`«株式又は持分の別»`）を用い、本条はその出資の株式の数又は出資の額を加える。
  「株式等」（株式又は持分）であるかは法第二条第七項の `«株式等»` で判定する。
* 発行者の側から株式等を保有している者をたどる第三号・第六号のために、発行者の株式等を保有している者
  （すべてを挙げる。）を発行者についての事実とする。保有の数又は額は、保有している者の出資による。
* 「外国銀行」は外国の法令に準拠して外国において銀行業（法第二条第二項）を営む者であつて、法第四条
  第五項に規定する銀行等でないものとする。法第四条（`«銀行法».«銀行等»`）は本条を import して同条第三項
  本文の「特殊の関係のある者」に本条の `«外国銀行と特殊の関係のある者»` を呼ぶので、本条から法第四条を
  import すると循環する。このため銀行等に該当するかは一つの入力を読む定義のまま残す（`PLACEHOLDER`）。
* 「百分の五十を超える」は自然数で `総数 < 2 * 保有数` と比較する。
* 第六号の「主たる営業所の所在地を同一の国とする二以上の者」は、その者と主たる営業所の所在する国を
  同じくする外国銀行の株主等の全体（二以上）で判定する（その全体が百分の五十を超えないなら、そのどの
  部分も超えない。）。国は実体（`«国»`）である（旧符号化では番号で識別していた。）。
* 第七号の内閣府令で定める者は委任事項（`status "delegated"`、府令第三条が答える。）。前各号と同じく外国銀行との
  関係で定まり、府令第三条第一号は銀行業の免許を申請した者の議決権の保有によるので、申請者・外国銀行・その者の間の
  事実とする（旧符号化ではその者だけの事実であつた。）。
-/


open Horei «銀行法»

namespace «銀行法施行令»

instrument "357CO0000000040" "357CO0000000040_20260525_507CO0000000244" "政令" "銀行法施行令"

/-! ## 第一条の二 -/

/-- 第六号: 主たる営業所の所在地の国。 -/
@[provision "1_2/1/6", term "国" context "主たる営業所の所在地を同一の国とする二以上の者" en "country", entity]
structure «国» where
  deriving Repr, DecidableEq

/-- 第一条の二の判断に必要な、外国銀行であるか、株式等の保有及び主たる営業所の所在地の国に関する事実。
株式等の保有は法第二条の出資による。 -/
@[provision "1_2/1", situation]
structure «特殊関係者の判定の事実» extends «持株会社の事実» where
  /-- 第一号: その者が外国の法令に準拠して外国において（銀行業に当たる）営業を営むか。 -/
  «外国の法令に準拠して外国において営業を営む» : Ref «民法».«人» → Bool
  /-- 第一号括弧書: その者が法第四条第五項に規定する銀行等に該当するか。 -/
  «法第四条第五項に規定する銀行等に該当する» : Ref «民法».«人» → Bool
  /-- 第一号: その者の発行済株式の総数又は出資の総額（株式の数又は出資の額）。 -/
  «発行済株式の総数又は出資の総額» : Ref «民法».«人» → Nat
  /-- 第一号: その出資（株式又は持分その他）の株式の数又は出資の額。 -/
  «保有している株式の数又は出資の額» : Ref «出資» → Nat
  /-- 第三号・第六号: その者（発行者）の株式等を保有している者（すべてを挙げる。保有の数又は額は保有して
  いる者の出資による。）。 -/
  «株式等を保有している者» : («発行者» : Ref «民法».«人») → List (Ref «民法».«人»)
  /-- 第六号: その者の主たる営業所の所在地の国。 -/
  «主たる営業所の所在地の国» : Ref «民法».«人» → Ref «国»
  /-- 第七号: その者が、その外国銀行について（その銀行業の免許の申請において）前各号に掲げる者のいずれかに準ずる
  ものとして内閣府令で定める者に該当するか（委任事項。府令第三条第一号は銀行業の免許を申請した者の議決権の保有に
  よるので、柱書が第三号から第五号までの判断に渡す申請者をここでも受け取る。）。 -/
  «前各号に準ずるものとして内閣府令で定める者に該当する» :
    («銀行業の免許を申請した者» : Ref «民法».«人») → («外国銀行» : Ref «民法».«人») →
    («該当する者» : Ref «民法».«人») → Bool
attribute [provision "1_2/1/1", term "外国の法令に準拠して外国において銀行業を営む" en "engages in banking business in a foreign country under foreign laws and regulations"] «銀行法施行令».«特殊関係者の判定の事実».«外国の法令に準拠して外国において営業を営む»

/-- 第一号: その者が外国の法令に準拠して外国において銀行業を営む（法第四条第三項の「外国の法令に準拠して外国において
銀行業を営む者」はこの定義を読む。）。 -/
@[provision "1_2/1/1", term "外国の法令に準拠して外国において銀行業を営む" en "engages in banking business in a foreign country under foreign laws and regulations"]
def «第一条の二_外国の法令に準拠して外国において銀行業を営む» (w : «特殊関係者の判定の事実») (p : Ref «民法».«人») : Prop :=
  w.«外国の法令に準拠して外国において営業を営む» p = true

instance (w : «特殊関係者の判定の事実») (p : Ref «民法».«人») :
    Decidable («第一条の二_外国の法令に準拠して外国において銀行業を営む» w p) := by
  unfold «第一条の二_外国の法令に準拠して外国において銀行業を営む»; infer_instance
attribute [provision "1_2/1/1", term "法第四条第五項に規定する銀行等" en "a bank, etc. as provided in Article 4, paragraph 5 of the Act"] «銀行法施行令».«特殊関係者の判定の事実».«法第四条第五項に規定する銀行等に該当する»
attribute [provision "1_2/1/1", term "数又は額" en "number or amount"] «銀行法施行令».«特殊関係者の判定の事実».«保有している株式の数又は出資の額»
attribute [provision "1_2/1/1", term "株式又は持分（以下この条、第十一条及び第十四条の七において「株式等」という。）を保有している者" en "persons holding shares or equity interests (\"shares, etc.\")"] «銀行法施行令».«特殊関係者の判定の事実».«株式等を保有している者»
attribute [provision "1_2/1/6", term "主たる営業所の所在地" en "location of the principal business office"] «銀行法施行令».«特殊関係者の判定の事実».«主たる営業所の所在地の国»
attribute [provision "1_2/1/1", term "発行済株式の総数又は出資の総額" en "total number of issued shares or total amount of capital contributions"] «銀行法施行令».«特殊関係者の判定の事実».«発行済株式の総数又は出資の総額»
attribute [provision "1_2/1/7", term "前各号に掲げる者のいずれかに準ずるものとして内閣府令で定める者" en "person specified by Cabinet Office Ordinance as equivalent to any of the preceding items"] «銀行法施行令».«特殊関係者の判定の事実».«前各号に準ずるものとして内閣府令で定める者に該当する»

-- PLACEHOLDER 356AC0000000059:4/5 «法第四条第五項に規定する銀行等»
-- Kept: Law.L356AC0000000059.Art4 imports this module (法4/3 calls «外国銀行と特殊の関係のある者»),
-- so calling «銀行法».«銀行等» here would be an import cycle.
/-- 法第四条第五項に規定する銀行等。同条の符号化（`«銀行法».«銀行等»`）は本条を import するので
（循環）、入力とする。 -/
@[provision "1_2/1/1", term "法第四条第五項に規定する銀行等" en "a bank, etc. as provided in Article 4, paragraph 5 of the Act"]
def «法第四条第五項に規定する銀行等» (w : «特殊関係者の判定の事実») (p : Ref «民法».«人») : Prop :=
  w.«法第四条第五項に規定する銀行等に該当する» p = true

instance (w : «特殊関係者の判定の事実») (p : Ref «民法».«人») : Decidable («法第四条第五項に規定する銀行等» w p) := by
  unfold «法第四条第五項に規定する銀行等»; infer_instance

/-- 第一号: 「外国銀行」とは、外国の法令に準拠して外国において銀行業を営む者（法第四条第五項に規定する
銀行等を除く。）をいう。 -/
@[provision "1_2/1/1", term "外国の法令に準拠して外国において銀行業を営む者（法第四条第五項に規定する銀行等を除く。以下「外国銀行」という" en "a person engaged in banking business in a foreign country under foreign laws and regulations (excluding banks, etc. as provided in Article 4, paragraph 5 of the Act; hereinafter referred to as a \"foreign bank\")"]
def «外国銀行» (w : «特殊関係者の判定の事実») (p : Ref «民法».«人») : Prop :=
  «銀行業» w.«to銀行の事実» p ∧ w.«外国の法令に準拠して外国において営業を営む» p = true ∧
  ¬ «法第四条第五項に規定する銀行等» w p

instance (w : «特殊関係者の判定の事実») (p : Ref «民法».«人») : Decidable («外国銀行» w p) := by
  unfold «外国銀行»; infer_instance

/-- 第一号: 「発行済株式等」とは、発行済株式の総数又は出資の総額をいう。 -/
@[provision "1_2/1/1", term "発行済株式の総数又は出資の総額（以下この条、第十一条及び第十四条の七において「発行済株式等」という" en "the total number of issued shares or the total amount of capital contributions (referred to as \"issued shares, etc.\" in this Article, Article 11 and Article 14-7)"]
def «発行済株式等» (w : «特殊関係者の判定の事実») («発行者» : Ref «民法».«人») : Nat :=
  w.«発行済株式の総数又は出資の総額» «発行者»

/-- 第一号: 保有している者が発行者について保有している株式等（株式又は持分）の数又は額。 -/
@[provision "1_2/1/1", term "株式又は持分（以下この条、第十一条及び第十四条の七において「株式等」という。）" en "shares or equity interests (\"shares, etc.\")"]
def «保有している株式等の数又は額» (w : «特殊関係者の判定の事実») («保有している者» «発行者» : Ref «民法».«人») :
    Nat :=
  ((w.«保有する出資» «保有している者»).filter (fun e =>
    decide (w.«出資の発行者» e = «発行者» ∧ «株式等» w.«to持株会社の事実» e))).map
    w.«保有している株式の数又は出資の額» |>.sum

/-- 第一号〜第六号: 数又は額 n が発行者の発行済株式等の百分の五十を超える。 -/
@[provision "1_2/1/1", term "百分の五十を超える" en "exceeding fifty percent"]
def «百分の五十を超える» (w : «特殊関係者の判定の事実») («発行者» : Ref «民法».«人») (n : Nat) : Prop :=
  «発行済株式等» w «発行者» < 2 * n

instance (w : «特殊関係者の判定の事実») (i : Ref «民法».«人») (n : Nat) : Decidable («百分の五十を超える» w i n) := by
  unfold «百分の五十を超える»; infer_instance

/-- 保有している者が発行者の発行済株式等の百分の五十を超える株式等を保有している。 -/
@[provision "1_2/1/1", term "発行済株式の総数又は出資の総額（以下この条、第十一条及び第十四条の七において「発行済株式等」という。）の百分の五十を超える数又は額の株式又は持分（以下この条、第十一条及び第十四条の七において「株式等」という。）を保有している者" en "a person holding shares, etc. exceeding fifty percent of the issued shares, etc."]
def «過半の株式等を保有している» (w : «特殊関係者の判定の事実») («保有している者» «発行者» : Ref «民法».«人») :
    Prop :=
  «百分の五十を超える» w «発行者» («保有している株式等の数又は額» w «保有している者» «発行者»)

instance (w : «特殊関係者の判定の事実») (h i : Ref «民法».«人») : Decidable («過半の株式等を保有している» w h i) := by
  unfold «過半の株式等を保有している»; infer_instance

/-- 第一号: 外国銀行の発行済株式等の百分の五十を超える数又は額の株式等を保有している者。 -/
@[provision "1_2/1/1", term "外国の法令に準拠して外国において銀行業を営む者（法第四条第五項に規定する銀行等を除く。以下「外国銀行」という。）の発行済株式の総数又は出資の総額（以下この条、第十一条及び第十四条の七において「発行済株式等」という。）の百分の五十を超える数又は額の株式又は持分（以下この条、第十一条及び第十四条の七において「株式等」という。）を保有している者" en "a person holding shares, etc. exceeding fifty percent of the issued shares, etc. of a foreign bank"]
def «第一条の二第一号に掲げる者» (w : «特殊関係者の判定の事実») («外国銀行» «該当する者» : Ref «民法».«人») :
    Prop :=
  «銀行法施行令».«外国銀行» w «外国銀行» ∧ «過半の株式等を保有している» w «該当する者» «外国銀行»

instance (w : «特殊関係者の判定の事実») (f y : Ref «民法».«人») : Decidable («第一条の二第一号に掲げる者» w f y) := by
  unfold «第一条の二第一号に掲げる者»; infer_instance

/-- 第二号: 前号に掲げる者の発行済株式等の百分の五十を超える株式等を保有している者（前号に掲げる者は、
その者が出資を保有する発行者のうちにある。）。 -/
@[provision "1_2/1/2", term "前号に掲げる者の発行済株式等の百分の五十を超える株式等を保有している者" en "a person holding shares, etc. exceeding fifty percent of the issued shares, etc. of a person listed in the preceding item"]
def «第一条の二第二号に掲げる者» (w : «特殊関係者の判定の事実») («外国銀行» «該当する者» : Ref «民法».«人») :
    Prop :=
  ∃ z ∈ (w.«保有する出資» «該当する者»).map w.«出資の発行者»,
    «第一条の二第一号に掲げる者» w «外国銀行» z ∧ «過半の株式等を保有している» w «該当する者» z

instance (w : «特殊関係者の判定の事実») (f y : Ref «民法».«人») : Decidable («第一条の二第二号に掲げる者» w f y) := by
  unfold «第一条の二第二号に掲げる者»; infer_instance

/-- 第三号: 第一号に掲げる者により発行済株式等の百分の五十を超える株式等を保有されている法人（第一号に
掲げる者は、外国銀行の株式等を保有している者のうちにある。）。 -/
@[provision "1_2/1/3", term "第一号に掲げる者により発行済株式等の百分の五十を超える株式等を保有されている法人" en "a corporation whose shares, etc. exceeding fifty percent of its issued shares, etc. are held by a person listed in item 1"]
def «第一条の二第三号に掲げる者» (w : «特殊関係者の判定の事実») («外国銀行» «該当する者» : Ref «民法».«人») :
    Prop :=
  «民法».«法人» (w.«人としての事実» «該当する者») ∧
  ∃ z ∈ w.«株式等を保有している者» «外国銀行»,
    «第一条の二第一号に掲げる者» w «外国銀行» z ∧ «過半の株式等を保有している» w z «該当する者»

instance (w : «特殊関係者の判定の事実») (f y : Ref «民法».«人») : Decidable («第一条の二第三号に掲げる者» w f y) := by
  unfold «第一条の二第三号に掲げる者»; infer_instance

/-- 第四号: 外国銀行により発行済株式等の百分の五十を超える株式等を保有されている法人。 -/
@[provision "1_2/1/4", term "外国銀行により発行済株式等の百分の五十を超える株式等を保有されている法人" en "a corporation whose shares, etc. exceeding fifty percent of its issued shares, etc. are held by a foreign bank"]
def «第一条の二第四号に掲げる者» (w : «特殊関係者の判定の事実») («外国銀行» «該当する者» : Ref «民法».«人») :
    Prop :=
  «民法».«法人» (w.«人としての事実» «該当する者») ∧ «銀行法施行令».«外国銀行» w «外国銀行» ∧
  «過半の株式等を保有している» w «外国銀行» «該当する者»

instance (w : «特殊関係者の判定の事実») (f y : Ref «民法».«人») : Decidable («第一条の二第四号に掲げる者» w f y) := by
  unfold «第一条の二第四号に掲げる者»; infer_instance

/-- 第五号: 前号に掲げる法人により発行済株式等の百分の五十を超える株式等を保有されている法人（前号に
掲げる法人は、外国銀行が出資を保有する発行者のうちにある。）。 -/
@[provision "1_2/1/5", term "前号に掲げる法人により発行済株式等の百分の五十を超える株式等を保有されている法人" en "a corporation whose shares, etc. exceeding fifty percent of its issued shares, etc. are held by a corporation listed in the preceding item"]
def «第一条の二第五号に掲げる者» (w : «特殊関係者の判定の事実») («外国銀行» «該当する者» : Ref «民法».«人») :
    Prop :=
  «民法».«法人» (w.«人としての事実» «該当する者») ∧
  ∃ z ∈ (w.«保有する出資» «外国銀行»).map w.«出資の発行者»,
    «第一条の二第四号に掲げる者» w «外国銀行» z ∧ «過半の株式等を保有している» w z «該当する者»

instance (w : «特殊関係者の判定の事実») (f y : Ref «民法».«人») : Decidable («第一条の二第五号に掲げる者» w f y) := by
  unfold «第一条の二第五号に掲げる者»; infer_instance

/-- 第六号: 外国銀行の株式等を保有している者のうち、主たる営業所の所在地の国が c である者。 -/
@[provision "1_2/1/6", term "主たる営業所の所在地を同一の国とする二以上の者" en "two or more persons whose principal business offices are located in the same country"]
def «主たる営業所の所在地を同一の国とする株主等» (w : «特殊関係者の判定の事実») («外国銀行» : Ref «民法».«人»)
    (c : Ref «国») : List (Ref «民法».«人») :=
  (w.«株式等を保有している者» «外国銀行»).eraseDups.filter (fun z =>
    decide (w.«主たる営業所の所在地の国» z = c ∧ 0 < «保有している株式等の数又は額» w z «外国銀行»))

/-- 第六号: 主たる営業所の所在地を同一の国とする二以上の者により合計して外国銀行の発行済株式等の
百分の五十を超える株式等が保有されている場合における当該二以上の者のいずれかに該当する者。 -/
@[provision "1_2/1/6", term "主たる営業所の所在地を同一の国とする二以上の者により合計して外国銀行の発行済株式等の百分の五十を超える株式等が保有されている場合における当該二以上の者のいずれかに該当する者" en "where two or more persons whose principal business offices are located in the same country together hold shares, etc. exceeding fifty percent of the issued shares, etc. of a foreign bank, a person falling under any of those two or more persons"]
def «第一条の二第六号に掲げる者» (w : «特殊関係者の判定の事実») («外国銀行» «該当する者» : Ref «民法».«人») :
    Prop :=
  «銀行法施行令».«外国銀行» w «外国銀行» ∧
  0 < «保有している株式等の数又は額» w «該当する者» «外国銀行» ∧
  2 ≤ («主たる営業所の所在地を同一の国とする株主等» w «外国銀行» (w.«主たる営業所の所在地の国» «該当する者»)).length ∧
  «百分の五十を超える» w «外国銀行»
    ((«主たる営業所の所在地を同一の国とする株主等» w «外国銀行» (w.«主たる営業所の所在地の国» «該当する者»)).map
      (fun z => «保有している株式等の数又は額» w z «外国銀行»)).sum

instance (w : «特殊関係者の判定の事実») (f y : Ref «民法».«人») : Decidable («第一条の二第六号に掲げる者» w f y) := by
  unfold «第一条の二第六号に掲げる者»; infer_instance

/-- 第七号: 前各号に掲げる者のいずれかに準ずるものとして内閣府令で定める者。内閣府令への委任事項（府令第三条が
`defines` で答える。）。府令第三条第一号は銀行業の免許を申請した者の議決権の保有によるので、柱書が第三号から第五号
までの判断に渡す申請者を受け取る。 -/
@[provision "1_2/1/7",
  term "前各号に掲げる者のいずれかに準ずるものとして内閣府令で定める者"
    en "person specified by Cabinet Office Ordinance as equivalent to any of the preceding items"
    status "delegated"]
def «第一条の二第七号に掲げる者» (w : «特殊関係者の判定の事実»)
    («銀行業の免許を申請した者» «外国銀行» «該当する者» : Ref «民法».«人») : Prop :=
  w.«前各号に準ずるものとして内閣府令で定める者に該当する» «銀行業の免許を申請した者» «外国銀行» «該当する者» = true

instance (w : «特殊関係者の判定の事実») (a f y : Ref «民法».«人») : Decidable («第一条の二第七号に掲げる者» w a f y) := by
  unfold «第一条の二第七号に掲げる者»; infer_instance

/-- 第一項括弧書: 銀行業の免許を申請した者の株式の全部又は一部を保有している。 -/
@[provision "1_2/1", term "銀行業の免許を申請した者の株式の全部又は一部を保有している" en "holds all or part of the shares of the person who applied for a banking license"]
def «免許を申請した者の株式を保有している» (w : «特殊関係者の判定の事実»)
    («銀行業の免許を申請した者» «該当する者» : Ref «民法».«人») : Prop :=
  ∃ e ∈ w.«保有する出資» «該当する者», w.«出資の発行者» e = «銀行業の免許を申請した者» ∧
    w.«株式等である» e = true ∧ w.«株式又は持分の別» e = .«株式» ∧ 0 < w.«保有している株式の数又は出資の額» e

instance (w : «特殊関係者の判定の事実») (a y : Ref «民法».«人») :
    Decidable («免許を申請した者の株式を保有している» w a y) := by
  unfold «免許を申請した者の株式を保有している»; infer_instance

/-- 第一項: 法第四条第三項本文に規定する政令で定める特殊の関係のある者（外国銀行と特殊の関係の
ある者）は、次に掲げる者（第三号から第五号までに掲げる者については、銀行業の免許を申請した者の
株式の全部又は一部を保有している者に限る。）とする。 -/
@[provision "1_2/1", term "法第四条第三項本文に規定する政令で定める特殊の関係のある者は、次に掲げる者（第三号から第五号までに掲げる者については、銀行業の免許を申請した者の株式の全部又は一部を保有している者に限る。）とする" en "persons in a special relationship specified by Cabinet Order under the main clause of Article 4(3) of the Act are the following persons (for persons in items 3 to 5, limited to those holding all or part of the shares of the person who applied for a banking license)"]
def «外国銀行と特殊の関係のある者» (w : «特殊関係者の判定の事実»)
    («銀行業の免許を申請した者» «外国銀行» «該当する者» : Ref «民法».«人») : Prop :=
  «銀行法施行令».«外国銀行» w «外国銀行» ∧
  («第一条の二第一号に掲げる者» w «外国銀行» «該当する者» ∨ «第一条の二第二号に掲げる者» w «外国銀行» «該当する者» ∨
    («免許を申請した者の株式を保有している» w «銀行業の免許を申請した者» «該当する者» ∧
      («第一条の二第三号に掲げる者» w «外国銀行» «該当する者» ∨ «第一条の二第四号に掲げる者» w «外国銀行» «該当する者» ∨
        «第一条の二第五号に掲げる者» w «外国銀行» «該当する者»)) ∨
    «第一条の二第六号に掲げる者» w «外国銀行» «該当する者» ∨
    «第一条の二第七号に掲げる者» w «銀行業の免許を申請した者» «外国銀行» «該当する者»)

instance (w : «特殊関係者の判定の事実») (a f y : Ref «民法».«人») :
    Decidable («外国銀行と特殊の関係のある者» w a f y) := by
  unfold «外国銀行と特殊の関係のある者»; infer_instance

end «銀行法施行令»
