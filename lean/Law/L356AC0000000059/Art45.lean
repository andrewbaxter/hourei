import Horei
import Law.L129AC0000000089.Art141
import Law.L356AC0000000059.Art2
import Law.L356AC0000000059.Art52_61_7

/-! # 銀行法 第四十五条（清算の監督）

第一項（裁判所の監督）、第二項（管轄）、第三項（裁判所の検査・命令・特別検査人の選任）、第四項・
第六項（会社法の非訟事件の規定の準用）、第五項（特別検査人の報酬の額の決定）、第七項（清算人の
就任の届出）、第八項（財産目録等の提出）を符号化する。

読み方（関係による符号化。`Horei.Relation`）:

* 清算をする銀行、清算人、特別検査人、不服を申し立てる者は人（`Ref «民法».«人»`）である。「清算銀行」は
  清算をしている銀行（第二条第一項の `«銀行»`）であり、清算をしているかはその人の事実である。清算人は
  第五十二条の六十一の七がすでに置く法人の清算人の事実（`«清算人»`、すべてを挙げる。）を用い、その状況を
  拡張する（清算人は会社法の事実であり、共通の状況に移すのが望ましい。）。
* 裁判所は人でも行政機関でもないので、実体の種類 `«裁判所»` をこの条に置く（裁判所法が符号化されるまで）。
  清算の監督をする裁判所は清算をする銀行の事実であり、地方裁判所であるかは裁判所の事実、銀行の本店の所在地を
  管轄するかは裁判所と銀行との事実である。裁判所が負い、又は裁判所に対して負う義務は
  `Option (Duty «民法».«人» «裁判所»)` とし、裁判所を `Party.organ` で示す。
* 裁判所がした裁判（検査、命令、特別検査人の選任、報酬の額の決定）は実体（`«清算の監督に係る裁判»`）であり、
  清算をする銀行について裁判所がした裁判を `«清算について裁判所がした裁判»` がすべて挙げる。裁判の種類、日、
  理由を付したか、選任し又は報酬を受ける特別検査人は裁判の事実、陳述を聴いた日は裁判と陳述をした者との事実で
  ある。旧符号化は不服を申し立てる者が清算銀行・特別検査人であるかを真偽値で問うていたが、人の同一で判断する。
  第五項の「第三項後段の規定により特別検査人を選任した場合」は、報酬を受ける特別検査人を選任する裁判がある
  場合とする（旧符号化はいずれかの選任があるかで判断していた。）。
* 第四項・第六項の準用先である会社法（平成十七年法律第八十六号）第八百七十条第一項第一号、第八百
  七十一条本文、第八百七十二条第一号・第四号、第八百七十四条第二号、第八百七十五条、第八百七十六条
  は未符号化のため、準用後の文言で規則を書き、`applies` で準用先を示す。
  第八百七十二条第一号の「利害関係人」はその者と清算をする銀行との事実（判断を要する事項）とする。準用先の文言は
  会社法の本文（e-Gov 417AC0000000086）で確認した。第八百七十条第一項ただし書（申立てを却下する裁判）は、
  第五項の報酬の額の決定が申立てによる裁判でないので問わない。第八百七十一条は本文だけが準用され、同条ただし書の
  除外はない。理由の付記は命令を受ける清算銀行に対して、陳述の聴取は陳述をする各人に対して負う。
* 第七項の就任の日、届け出た日と届け出た事項は清算銀行と清算人との事実であり、義務は清算人の各人が負う。
  会社法第四百七十五条第二号・第三号に該当することとなつたかは清算銀行の事実である。
* 第八項の財産目録等は実体（`«財産目録等»`）であり、清算銀行の財産目録等を `«清算銀行の財産目録等»` が
  すべて挙げる。承認を受けた日、提出の日、提出したもの、遅滞なく提出したかは財産目録等の事実であり、提出義務は
  清算人の各人が負い、いずれかの提出で満たされる。
* 会社法第四百七十五条第二号・第三号（第七項第一号）と第四百九十二条第三項（第八項）の参照は
  入力を読む一つの定義として置く（PLACEHOLDER）。
* 第七項の届出先は裁判所であり行政機関ではないので、二週間の末日を休日により延長しない。二週間の末日は民法第百四十一条の
  `«民法».«期間の末日»`（初日不算入）による。
-/

open Horei

namespace «銀行法»

instrument "356AC0000000059" "356AC0000000059_20260812_508AC0000000064" "法律" "銀行法"

/-! ## 事実 -/

/-- 第一項・第二項: 裁判所（一の裁判所。裁判所法が符号化されるまでこの条に置く。）。 -/
@[provision "45/1", term "裁判所" en "court", entity]
structure «裁判所» where
  deriving Repr, DecidableEq

/-- 第三項〜第六項: 裁判所が清算の監督についてした一の裁判。 -/
@[provision "45/1", term "裁判所の監督" en "supervision by the court (one ruling made in it)", entity]
structure «清算の監督に係る裁判» where
  deriving Repr, DecidableEq

/-- 第八項: 清算銀行の一の財産目録等（会社法第四百九十二条第一項に規定する財産目録等）。 -/
@[provision "45/8", term "財産目録等" context "同項に規定する財産目録等について" en "inventory of property, etc.", entity]
structure «財産目録等» where
  deriving Repr, DecidableEq

/-- 第三項・第五項: 裁判所がする裁判の種類。 -/
@[provision "45/3", term "清算事務及び財産の状況を検査するとともに、当該清算銀行に対し、財産の供託を命じ、その他清算の監督に必要な命令"
    en "inspecting the state of liquidation affairs and property, ordering the deposit of property, or other orders necessary for supervising the liquidation (kind of ruling)"]
inductive «清算の監督に係る裁判の種類» where
  /-- 第三項前段: 清算事務及び財産の状況の検査。 -/
  | «清算事務及び財産の状況の検査»
  /-- 第三項前段: 財産の供託の命令。 -/
  | «財産の供託の命令»
  /-- 第三項前段: その他の命令（清算の監督に必要であるかは `«清算の監督に必要»` による。）。 -/
  | «その他の命令»
  /-- 第三項後段: 特別検査人の選任。 -/
  | «特別検査人の選任»
  /-- 第五項: 特別検査人に対して支払う報酬の額の決定。 -/
  | «特別検査人の報酬の額の決定»
  deriving Repr, DecidableEq
attribute [provision "45/3", term "清算事務及び財産の状況を検査" en "inspect the state of liquidation affairs and property"] «銀行法».«清算の監督に係る裁判の種類».«清算事務及び財産の状況の検査»
attribute [provision "45/3", term "財産の供託を命じ" en "order the deposit of property"] «銀行法».«清算の監督に係る裁判の種類».«財産の供託の命令»
attribute [provision "45/3", term "その他清算の監督に必要な命令" en "other orders necessary for supervising the liquidation"] «銀行法».«清算の監督に係る裁判の種類».«その他の命令»
attribute [provision "45/3", term "特別検査人を選任" en "appoint a special inspector"] «銀行法».«清算の監督に係る裁判の種類».«特別検査人の選任»
attribute [provision "45/5", term "報酬の額を定め" en "determine the amount of remuneration"] «銀行法».«清算の監督に係る裁判の種類».«特別検査人の報酬の額の決定»

/-- 第四十五条の判断に必要な、銀行の清算とその監督に関する事実。 -/
@[provision "45", situation]
structure «第四十五条の事実» extends «第五十二条の六十一の七の事実», «銀行の事実» where
  /-- 第一項: その者が清算をしている（清算中である）か。 -/
  «清算をしている» : Ref «民法».«人» → Bool
  /-- 第一項・第二項: その者の清算の監督をする裁判所。 -/
  «清算の監督をする裁判所» : Ref «民法».«人» → Ref «裁判所»
  /-- 第二項: その裁判所が地方裁判所であるか。 -/
  «地方裁判所である» : Ref «裁判所» → Bool
  /-- 第二項: その裁判所がその銀行の本店の所在地を管轄するか。 -/
  «銀行の本店の所在地を管轄する» : («裁判所» : Ref «裁判所») → («銀行» : Ref «民法».«人») → Bool
  /-- 第三項・第五項: その者の清算について裁判所がした裁判（すべてを挙げる。）。 -/
  «清算について裁判所がした裁判» : Ref «民法».«人» → List (Ref «清算の監督に係る裁判»)
  /-- 第三項・第五項: 裁判の種類。 -/
  «裁判の種類» : Ref «清算の監督に係る裁判» → «清算の監督に係る裁判の種類»
  /-- 第三項前段: その命令が清算の監督に必要であるか（判断を要する事項。その他の命令である場合に限つて問う。）。 -/
  «清算の監督に必要» : Ref «清算の監督に係る裁判» → Bool
  /-- 第三項・第六項: 裁判の日。 -/
  «裁判の日» : Ref «清算の監督に係る裁判» → Date
  /-- 第四項（会社法第八百七十一条本文の準用）: 裁判に理由を付したか。 -/
  «理由を付した» : Ref «清算の監督に係る裁判» → Bool
  /-- 第三項後段・第五項: 選任された特別検査人（選任の裁判）、又は報酬を受ける特別検査人（報酬の額の決定）。
  これらの裁判である場合に限つて問う。 -/
  «裁判に係る特別検査人» : Ref «清算の監督に係る裁判» → Ref «民法».«人»
  /-- 第六項（会社法第八百七十条第一項第一号の準用）: 裁判所がその者の陳述を聴いた日。聴いていなければ none。 -/
  «陳述を聴いた日» :
    («裁判» : Ref «清算の監督に係る裁判») → («陳述をする者» : Ref «民法».«人») → Option Date
  /-- 第四項（会社法第八百七十二条第一号の準用）: その者が清算をする銀行についての命令の利害関係人であるか
  （判断を要する事項）。 -/
  «利害関係人である» : («不服を申し立てる者» : Ref «民法».«人») → («清算銀行» : Ref «民法».«人») → Bool
  /-- 第七項: 清算人が清算銀行の清算人に就任した日。 -/
  «就任の日» : («清算銀行» : Ref «民法».«人») → («清算人» : Ref «民法».«人») → Date
  /-- 第七項: 清算人が裁判所に届け出た日。届け出ていなければ none。 -/
  «裁判所に届け出た日» : («清算銀行» : Ref «民法».«人») → («清算人» : Ref «民法».«人») → Option Date
  /-- 第七項第一号: 清算銀行が会社法第四百七十五条第二号又は第三号に掲げる場合に該当することとなつたもので
  あるか（会社法は未符号化）。 -/
  «会社法第四百七十五条第二号又は第三号に掲げる場合に該当する» : Ref «民法».«人» → Bool
  /-- 第七項第一号: 届出に解散の事由を記載したか。会社法第四百七十五条第二号又は第三号の場合でないときに
  限つて問う。 -/
  «解散の事由を届け出た» : («清算銀行» : Ref «民法».«人») → («清算人» : Ref «民法».«人») → Bool
  /-- 第七項第一号: 届出に会社法第四百七十五条第二号又は第三号に掲げる場合に該当することとなつた旨を記載
  したか。その場合に限つて問う。 -/
  «第四百七十五条第二号又は第三号に該当することとなつた旨を届け出た» :
    («清算銀行» : Ref «民法».«人») → («清算人» : Ref «民法».«人») → Bool
  /-- 第七項第一号: 届出に解散の年月日を記載したか。 -/
  «解散の年月日を届け出た» : («清算銀行» : Ref «民法».«人») → («清算人» : Ref «民法».«人») → Bool
  /-- 第七項第二号: 届出に清算人の氏名及び住所を記載したか。 -/
  «清算人の氏名及び住所を届け出た» : («清算銀行» : Ref «民法».«人») → («清算人» : Ref «民法».«人») → Bool
  /-- 第八項: その者の財産目録等（すべてを挙げる。）。 -/
  «清算銀行の財産目録等» : Ref «民法».«人» → List (Ref «財産目録等»)
  /-- 第八項: 会社法第四百九十二条第三項の規定により財産目録等について株主総会の承認を受けた日。受けて
  いなければ none（会社法は未符号化）。 -/
  «会社法第四百九十二条第三項の株主総会の承認を受けた日» : Ref «財産目録等» → Option Date
  /-- 第八項: 裁判所に提出した日。提出していなければ none。 -/
  «提出の日» : Ref «財産目録等» → Option Date
  /-- 第八項: 提出したものが、財産目録等（電磁的記録をもつて作成されている場合にあつては、当該電磁的記録に
  記録された事項を記載した書面）であるか。 -/
  «所定の財産目録等又は書面を提出した» : Ref «財産目録等» → Bool
  /-- 第八項: 遅滞なく提出したか（判断を要する事項）。 -/
  «遅滞なく提出した» : Ref «財産目録等» → Bool
attribute [provision "45/1", term "銀行の清算" en "liquidation of the bank (the person is in liquidation)"] «銀行法».«第四十五条の事実».«清算をしている»
attribute [provision "45/1", term "裁判所の監督に属する" en "belongs to the supervision of the court (the court supervising the liquidation)"] «銀行法».«第四十五条の事実».«清算の監督をする裁判所»
attribute [provision "45/2", term "地方裁判所" en "district court"] «銀行法».«第四十五条の事実».«地方裁判所である»
attribute [provision "45/2", term "銀行の本店の所在地を管轄する" en "has jurisdiction over the location of the bank's head office"] «銀行法».«第四十五条の事実».«銀行の本店の所在地を管轄する»
attribute [provision "45/1", term "裁判所の監督" en "supervision by the court (the rulings made in supervising the liquidation)"] «銀行法».«第四十五条の事実».«清算について裁判所がした裁判»
attribute [provision "45/3", term "清算事務及び財産の状況を検査するとともに、当該清算銀行に対し、財産の供託を命じ、その他清算の監督に必要な命令" en "inspect the state of liquidation affairs and property, and order the deposit of property or give other orders necessary for supervising the liquidation (which of these the ruling is)"] «銀行法».«第四十五条の事実».«裁判の種類»
attribute [provision "45/3", term "清算の監督に必要" en "necessary for supervising the liquidation" status "open"] «銀行法».«第四十五条の事実».«清算の監督に必要»
attribute [provision "45/6", term "報酬の額の決定" en "determination of the amount of remuneration (date it is made)"] «銀行法».«第四十五条の事実».«裁判の日»
attribute [provision "45/4", applies "417AC0000000086:871", term "理由を付さ" en "give reasons"] «銀行法».«第四十五条の事実».«理由を付した»
attribute [provision "45/5", term "当該特別検査人" en "the special inspector concerned"] «銀行法».«第四十五条の事実».«裁判に係る特別検査人»
attribute [provision "45/6", applies "417AC0000000086:870/1/1", term "陳述を聴" en "hear the statement (date heard)"] «銀行法».«第四十五条の事実».«陳述を聴いた日»
attribute [provision "45/4", applies "417AC0000000086:872/1/1", term "利害関係人" en "interested party"] «銀行法».«第四十五条の事実».«利害関係人である»
attribute [provision "45/7", term "就任の日" en "date of assumption of office"] «銀行法».«第四十五条の事実».«就任の日»
attribute [provision "45/7", term "裁判所に届け出" en "notify the court (date notified)"] «銀行法».«第四十五条の事実».«裁判所に届け出た日»
attribute [provision "45/7/1", term "解散の事由" en "ground for dissolution (whether notified)"] «銀行法».«第四十五条の事実».«解散の事由を届け出た»
attribute [provision "45/7/1", term "該当することとなつた清算銀行にあつては、その旨" en "for a bank in liquidation that has come to fall under those cases, that fact (whether notified)"] «銀行法».«第四十五条の事実».«第四百七十五条第二号又は第三号に該当することとなつた旨を届け出た»
attribute [provision "45/7/1", term "その年月日" en "its date (whether notified)"] «銀行法».«第四十五条の事実».«解散の年月日を届け出た»
attribute [provision "45/7/2", term "清算人の氏名及び住所" en "names and addresses of the liquidators (whether notified)"] «銀行法».«第四十五条の事実».«清算人の氏名及び住所を届け出た»
attribute [provision "45/8", term "同項に規定する財産目録等" en "inventory of property, etc. prescribed in that paragraph"] «銀行法».«第四十五条の事実».«清算銀行の財産目録等»
attribute [provision "45/8", term "裁判所に提出" en "submit to the court (date submitted)"] «銀行法».«第四十五条の事実».«提出の日»
attribute [provision "45/8", term "当該財産目録等（当該財産目録等が電磁的記録をもつて作成されている場合にあつては、当該電磁的記録に記録された事項を記載した書面）" en "the inventory of property, etc. (where prepared as an electronic record, a document stating the matters recorded in it) (whether that is what was submitted)"] «銀行法».«第四十五条の事実».«所定の財産目録等又は書面を提出した»
attribute [provision "45/8", term "遅滞なく" en "without delay"] «銀行法».«第四十五条の事実».«遅滞なく提出した»
attribute [provision "45/7/1", term "会社法第四百七十五条第二号又は第三号（清算の開始原因）に掲げる場合" en "cases listed in Article 475(ii) or (iii) of the Companies Act"] «銀行法».«第四十五条の事実».«会社法第四百七十五条第二号又は第三号に掲げる場合に該当する»
attribute [provision "45/8", term "会社法第四百九十二条第三項（財産目録等の作成等）の規定により同項に規定する財産目録等について株主総会の承認を受け" en "received approval of the shareholders meeting for the inventory of property, etc. under Article 492(3) of the Companies Act (date)"] «銀行法».«第四十五条の事実».«会社法第四百九十二条第三項の株主総会の承認を受けた日»

/-! ## 第一項・第二項 -/

/-- 清算銀行: 清算をしている銀行。 -/
@[provision "45/3", term "清算銀行" context "清算銀行の清算事務" en "bank in liquidation"]
def «清算銀行» (w : «第四十五条の事実») («銀行» : Ref «民法».«人») : Prop :=
  «銀行法».«銀行» w.«to銀行の事実» «銀行» ∧ w.«清算をしている» «銀行» = true

instance (w : «第四十五条の事実») (b : Ref «民法».«人») : Decidable («清算銀行» w b) := by
  unfold «清算銀行»; infer_instance

/-- 第一項: 銀行の清算は、裁判所の監督に属する。 -/
@[provision "45/1", term "銀行の清算は、裁判所の監督に属する" en "the liquidation of a bank belongs to the supervision of the court"]
def «清算が裁判所の監督に属する» (w : «第四十五条の事実») («銀行» : Ref «民法».«人») : Prop :=
  «清算銀行» w «銀行»

instance (w : «第四十五条の事実») (b : Ref «民法».«人») : Decidable («清算が裁判所の監督に属する» w b) := by
  unfold «清算が裁判所の監督に属する»; infer_instance

/-- 第二項: 銀行の清算の監督は、銀行の本店の所在地を管轄する地方裁判所の管轄に属する（その銀行の清算の監督を
する裁判所がこれに当たる。）。 -/
@[provision "45/2", term "銀行の清算の監督は、銀行の本店の所在地を管轄する地方裁判所の管轄に属する" en "the supervision of the liquidation of a bank falls under the jurisdiction of the district court having jurisdiction over the location of the bank's head office"]
def «清算の監督の管轄裁判所である» (w : «第四十五条の事実») («銀行» : Ref «民法».«人») : Prop :=
  «清算が裁判所の監督に属する» w «銀行» ∧
  w.«地方裁判所である» (w.«清算の監督をする裁判所» «銀行») = true ∧
  w.«銀行の本店の所在地を管轄する» (w.«清算の監督をする裁判所» «銀行») «銀行» = true

instance (w : «第四十五条の事実») (b : Ref «民法».«人») : Decidable («清算の監督の管轄裁判所である» w b) := by
  unfold «清算の監督の管轄裁判所である»; infer_instance

/-! ## 第三項 -/

/-- 第三項前段: 清算の監督に必要な命令（判断を要する事項であり入力とする。）。 -/
@[provision "45/3", term "清算の監督に必要な命令" en "order necessary for supervising liquidation"
    status "open"]
def «清算の監督に必要な命令» (w : «第四十五条の事実») (j : Ref «清算の監督に係る裁判») : Prop :=
  w.«裁判の種類» j = .«その他の命令» ∧ w.«清算の監督に必要» j = true

instance (w : «第四十五条の事実») (j : Ref «清算の監督に係る裁判») : Decidable («清算の監督に必要な命令» w j) := by
  unfold «清算の監督に必要な命令»; infer_instance

/-- 第三項前段の規定による命令: 財産の供託の命令その他清算の監督に必要な命令。 -/
@[provision "45/4", term "前項前段の規定による命令" en "order under the first sentence of the preceding paragraph"]
def «第三項前段の命令» (w : «第四十五条の事実») (j : Ref «清算の監督に係る裁判») : Prop :=
  w.«裁判の種類» j = .«財産の供託の命令» ∨ «清算の監督に必要な命令» w j

instance (w : «第四十五条の事実») (j : Ref «清算の監督に係る裁判») : Decidable («第三項前段の命令» w j) := by
  unfold «第三項前段の命令»; infer_instance

/-- 第三項後段の規定による特別検査人の選任。 -/
@[provision "45/4", term "同項後段の規定による特別検査人の選任" en "appointment of a special inspector under the second sentence of that paragraph"]
def «第三項後段の特別検査人の選任» (w : «第四十五条の事実») (j : Ref «清算の監督に係る裁判») : Prop :=
  w.«裁判の種類» j = .«特別検査人の選任»

instance (w : «第四十五条の事実») (j : Ref «清算の監督に係る裁判») :
    Decidable («第三項後段の特別検査人の選任» w j) := by
  unfold «第三項後段の特別検査人の選任»; infer_instance

/-- 第五項: 特別検査人の報酬の額の決定。 -/
@[provision "45/6", term "前項の報酬の額の決定" en "determination of the amount of remuneration under the preceding paragraph"]
def «第五項の報酬の額の決定» (w : «第四十五条の事実») (j : Ref «清算の監督に係る裁判») : Prop :=
  w.«裁判の種類» j = .«特別検査人の報酬の額の決定»

instance (w : «第四十五条の事実») (j : Ref «清算の監督に係る裁判») : Decidable («第五項の報酬の額の決定» w j) := by
  unfold «第五項の報酬の額の決定»; infer_instance

/-- 第五項: 第三項後段の規定により当該特別検査人を選任した（その銀行の清算について、その者を特別検査人に選任する
裁判がある。）。 -/
@[provision "45/5", term "第三項後段の規定により特別検査人を選任した場合" en "where the court has appointed a special inspector under the second sentence of paragraph 3"]
def «特別検査人を選任した» (w : «第四十五条の事実») («銀行» «特別検査人» : Ref «民法».«人») : Prop :=
  ∃ j ∈ w.«清算について裁判所がした裁判» «銀行»,
    «第三項後段の特別検査人の選任» w j ∧ w.«裁判に係る特別検査人» j = «特別検査人»

instance (w : «第四十五条の事実») (b s : Ref «民法».«人») : Decidable («特別検査人を選任した» w b s) := by
  unfold «特別検査人を選任した»; infer_instance

/-- 第三項・第五項: 裁判所は、清算銀行の清算事務及び財産の状況を検査するとともに、当該清算銀行に対し、財産の
供託を命じ、その他清算の監督に必要な命令をすることができる。この場合においては、検査をさせるため、特別検査人を
選任することができる（第五項の報酬の額の決定は «報酬の額を定めることができる» による。）。 -/
@[provision "45/3", term "裁判所は、清算銀行の清算事務及び財産の状況を検査するとともに、当該清算銀行に対し、財産の供託を命じ、その他清算の監督に必要な命令をすることができる。この場合においては、当該検査をさせるため、特別検査人を選任することができる"
    en "the court may inspect the state of liquidation affairs and property of a bank in liquidation and order it to deposit property or give other orders necessary for supervising the liquidation; in this case it may appoint a special inspector to have the inspection conducted"]
def «裁判所がすることができる» (w : «第四十五条の事実») («清算銀行» : Ref «民法».«人»)
    (j : Ref «清算の監督に係る裁判») : Prop :=
  «銀行法».«清算銀行» w «清算銀行» ∧ «清算の監督の管轄裁判所である» w «清算銀行» ∧
  (w.«裁判の種類» j = .«清算事務及び財産の状況の検査» ∨ «第三項前段の命令» w j ∨
    «第三項後段の特別検査人の選任» w j)

instance (w : «第四十五条の事実») (b : Ref «民法».«人») (j : Ref «清算の監督に係る裁判») :
    Decidable («裁判所がすることができる» w b j) := by
  unfold «裁判所がすることができる»; infer_instance

/-! ## 第四項〜第六項 準用 -/

/-- 第五項: 裁判所は、第三項後段の規定により特別検査人を選任した場合には、清算銀行が当該特別検査人に
対して支払う報酬の額を定めることができる。 -/
@[provision "45/5", term "裁判所は、第三項後段の規定により特別検査人を選任した場合には、清算銀行が当該特別検査人に対して支払う報酬の額を定めることができる"
    en "where the court has appointed a special inspector under the second sentence of paragraph 3, it may determine the amount of remuneration the bank in liquidation pays to that special inspector"]
def «報酬の額を定めることができる» (w : «第四十五条の事実») («清算銀行» «特別検査人» : Ref «民法».«人») : Prop :=
  «銀行法».«清算銀行» w «清算銀行» ∧ «清算の監督の管轄裁判所である» w «清算銀行» ∧
  «特別検査人を選任した» w «清算銀行» «特別検査人»

instance (w : «第四十五条の事実») (b s : Ref «民法».«人») : Decidable («報酬の額を定めることができる» w b s) := by
  unfold «報酬の額を定めることができる»; infer_instance

/-- 第四項: 会社法の非訟事件の規定の準用（読み替えの定めはない。）。 -/
@[provision "45/4", term "会社法第八百七十一条本文（理由の付記）、第八百七十二条（第一号に係る部分に限る。）（即時抗告）、第八百七十五条（非訟事件手続法の規定の適用除外）及び第八百七十六条（最高裁判所規則）の規定は前項前段の規定による命令について、同法第八百七十四条（第二号に係る部分に限る。）（不服申立ての制限）、第八百七十五条及び第八百七十六条の規定は同項後段の規定による特別検査人の選任について、それぞれ準用する"
    en "Articles 871 main text, 872 (item 1), 875 and 876 of the Companies Act apply mutatis mutandis to orders under the first sentence of the preceding paragraph, and Articles 874 (item 2), 875 and 876 to the appointment of a special inspector under its second sentence", entity]
structure «第四十五条第四項の準用» where
  deriving Repr, DecidableEq

/-- 第四項（会社法第八百七十一条本文の準用）: 第三項前段の規定による命令には、理由を付さなければ
ならない（裁判所が、命令を受ける清算銀行に対して負う。）。期限は裁判の時であり、別の期限の定めはないので
`.continuing` とする。 -/
@[provision "45/4", applies "417AC0000000086:871" reading "この法律の規定による非訟事件についての裁判" "前項前段の規定による命令", term "理由を付さなければならない" en "must give reasons (as applied)"]
def «命令の理由の付記義務» (w : «第四十五条の事実») («清算銀行» : Ref «民法».«人»)
    (j : Ref «清算の監督に係る裁判») : Option (Duty «民法».«人» «裁判所») :=
  if «銀行法».«清算銀行» w «清算銀行» ∧ «第三項前段の命令» w j then
    some { obligor := .organ (w.«清算の監督をする裁判所» «清算銀行»), owedTo := .person «清算銀行»
           deadline := .continuing }
  else none

/-- 第四項の理由の付記義務を満たす: 裁判所がした第三項前段の命令のすべてに理由を付した。 -/
@[provision "45/4", applies "417AC0000000086:871" reading "この法律の規定による非訟事件についての裁判" "前項前段の規定による命令"]
def «命令の理由の付記義務を満たす» (w : «第四十五条の事実») («清算銀行» : Ref «民法».«人») : Prop :=
  ∀ j ∈ w.«清算について裁判所がした裁判» «清算銀行»,
    ∀ _d ∈ («命令の理由の付記義務» w «清算銀行» j).toList, w.«理由を付した» j = true

instance (w : «第四十五条の事実») (b : Ref «民法».«人») : Decidable («命令の理由の付記義務を満たす» w b) := by
  unfold «命令の理由の付記義務を満たす»; infer_instance

/-- 第四項（会社法第八百七十二条第一号の準用）: 第三項前段の規定による命令に対しては、利害関係人に
限り、即時抗告をすることができる。 -/
@[provision "45/4", applies "417AC0000000086:872/1/1", term "即時抗告をすることができる" en "may file an immediate appeal (as applied)"]
def «命令に対し即時抗告をすることができる» (w : «第四十五条の事実») («清算銀行» : Ref «民法».«人»)
    (j : Ref «清算の監督に係る裁判») («不服を申し立てる者» : Ref «民法».«人») : Prop :=
  «銀行法».«清算銀行» w «清算銀行» ∧ «第三項前段の命令» w j ∧
  w.«利害関係人である» «不服を申し立てる者» «清算銀行» = true

instance (w : «第四十五条の事実») (b : Ref «民法».«人») (j : Ref «清算の監督に係る裁判») (p : Ref «民法».«人») :
    Decidable («命令に対し即時抗告をすることができる» w b j p) := by
  unfold «命令に対し即時抗告をすることができる»; infer_instance

/-- 第四項（会社法第八百七十四条第二号の準用）: 第三項後段の規定による特別検査人の選任の裁判に対して
は、不服を申し立てることができない。 -/
@[provision "45/4", applies "417AC0000000086:874/1/2", term "不服を申し立てることができない" en "no appeal may be entered (as applied)"]
def «特別検査人の選任に不服を申し立てることができない» (w : «第四十五条の事実») («清算銀行» : Ref «民法».«人»)
    (j : Ref «清算の監督に係る裁判») : Prop :=
  «銀行法».«清算銀行» w «清算銀行» ∧ «第三項後段の特別検査人の選任» w j

instance (w : «第四十五条の事実») (b : Ref «民法».«人») (j : Ref «清算の監督に係る裁判») :
    Decidable («特別検査人の選任に不服を申し立てることができない» w b j) := by
  unfold «特別検査人の選任に不服を申し立てることができない»; infer_instance

/-- 第四項（会社法第八百七十五条の準用）: 第三項前段の命令及び同項後段の特別検査人の選任に係る事件については、非訟事件手続法第四十条及び第五十七条第二項第二号の
規定は、適用しない。 -/
@[provision "45/4", applies "417AC0000000086:875",
    term "非訟事件手続法第四十条及び第五十七条第二項第二号の規定は、適用しない"
    en "Articles 40 and 57(2)(ii) of the Non-Contentious Cases Procedure Act do not apply (as applied)"]
def «非訟事件手続法の規定の適用除外» (w : «第四十五条の事実») («清算銀行» : Ref «民法».«人»)
    (j : Ref «清算の監督に係る裁判») : Prop :=
  «銀行法».«清算銀行» w «清算銀行» ∧
  («第三項前段の命令» w j ∨ «第三項後段の特別検査人の選任» w j)

instance (w : «第四十五条の事実») (b : Ref «民法».«人») (j : Ref «清算の監督に係る裁判») :
    Decidable («非訟事件手続法の規定の適用除外» w b j) := by
  unfold «非訟事件手続法の規定の適用除外»; infer_instance

/-- 第四項（会社法第八百七十六条の準用）: これらの裁判の手続に関し必要な事項は、最高裁判所
規則で定める（委任事項）。適用を受ける裁判であることを判定する。 -/
@[provision "45/4", applies "417AC0000000086:876",
    term "最高裁判所規則で定める" en "prescribed by Supreme Court Rules (as applied)" status "delegated"]
def «最高裁判所規則の対象となる裁判» (w : «第四十五条の事実») («清算銀行» : Ref «民法».«人»)
    (j : Ref «清算の監督に係る裁判») : Prop :=
  «非訟事件手続法の規定の適用除外» w «清算銀行» j

instance (w : «第四十五条の事実») (b : Ref «民法».«人») (j : Ref «清算の監督に係る裁判») :
    Decidable («最高裁判所規則の対象となる裁判» w b j) := by
  unfold «最高裁判所規則の対象となる裁判»; infer_instance

/-- 第六項: 会社法の非訟事件の規定の準用（読み替えの定めはない。）。 -/
@[provision "45/6", term "会社法第八百七十条第一項（第一号に係る部分に限る。）（陳述の聴取）、第八百七十二条（第四号に係る部分に限る。）（即時抗告）、第八百七十五条（非訟事件手続法の規定の適用除外）及び第八百七十六条（最高裁判所規則）の規定は、前項の報酬の額の決定について準用する"
    en "Articles 870(1) (item 1), 872 (item 4), 875 and 876 of the Companies Act apply mutatis mutandis to the determination of the amount of remuneration under the preceding paragraph", entity]
structure «第四十五条第六項の準用» where
  deriving Repr, DecidableEq

/-- 第六項（会社法第八百七十条第一項第一号）: 陳述を聴かなければならない者（清算銀行及び報酬を受ける特別検査人）。 -/
@[provision "45/6", applies "417AC0000000086:870/1/1", term "当該各号に定める者" en "the persons specified in the item (as applied)"]
def «陳述を聴くべき者» (w : «第四十五条の事実») («清算銀行» : Ref «民法».«人»)
    (j : Ref «清算の監督に係る裁判») : List (Ref «民法».«人») :=
  [«清算銀行», w.«裁判に係る特別検査人» j]

/-- 第六項（会社法第八百七十条第一項第一号の準用）: 裁判所は、第五項の報酬の額の決定をする場合には、
清算銀行及び報酬を受ける特別検査人の陳述を聴かなければならない（決定に先立つて、陳述をする各人に対して負う。）。 -/
@[provision "45/6", applies "417AC0000000086:870/1/1", term "陳述を聴かなければならない" en "must hear the statements (as applied)"]
def «報酬の決定の陳述の聴取義務» (w : «第四十五条の事実») («清算銀行» : Ref «民法».«人»)
    (j : Ref «清算の監督に係る裁判») («陳述をする者» : Ref «民法».«人») : Option (Duty «民法».«人» «裁判所») :=
  if «銀行法».«清算銀行» w «清算銀行» ∧ «第五項の報酬の額の決定» w j ∧
      «陳述をする者» ∈ «陳述を聴くべき者» w «清算銀行» j then
    some { obligor := .organ (w.«清算の監督をする裁判所» «清算銀行»), owedTo := .person «陳述をする者»
           deadline := .inAdvanceOf (w.«裁判の日» j) }
  else none

/-- 第六項の陳述の聴取義務を満たす: 報酬の額の決定のすべてについて、清算銀行及び特別検査人の陳述を決定に先立つて
聴いた。 -/
@[provision "45/6", applies "417AC0000000086:870/1/1" reading "この法律の規定（第二編第九章第二節を除く。）による非訟事件についての裁判のうち、次の各号に掲げる裁判" "前項の報酬の額の決定"]
def «報酬の決定の陳述の聴取義務を満たす» (w : «第四十五条の事実») («清算銀行» : Ref «民法».«人») : Prop :=
  ∀ j ∈ w.«清算について裁判所がした裁判» «清算銀行», ∀ p ∈ «陳述を聴くべき者» w «清算銀行» j,
    ∀ d ∈ («報酬の決定の陳述の聴取義務» w «清算銀行» j p).toList,
      ∃ f ∈ (w.«陳述を聴いた日» j p).toList, d.deadline.metBy f false = true

instance (w : «第四十五条の事実») (b : Ref «民法».«人») : Decidable («報酬の決定の陳述の聴取義務を満たす» w b) := by
  unfold «報酬の決定の陳述の聴取義務を満たす»; infer_instance

/-- 第六項（会社法第八百七十二条第四号の準用）: 第五項の報酬の額の決定に対しては、清算銀行及び報酬を
受ける特別検査人に限り、即時抗告をすることができる。 -/
@[provision "45/6", applies "417AC0000000086:872/1/4", term "即時抗告をすることができる" en "may file an immediate appeal (as applied)"]
def «報酬の決定に対し即時抗告をすることができる» (w : «第四十五条の事実») («清算銀行» : Ref «民法».«人»)
    (j : Ref «清算の監督に係る裁判») («不服を申し立てる者» : Ref «民法».«人») : Prop :=
  «銀行法».«清算銀行» w «清算銀行» ∧ «第五項の報酬の額の決定» w j ∧
  («不服を申し立てる者» = «清算銀行» ∨ «不服を申し立てる者» = w.«裁判に係る特別検査人» j)

instance (w : «第四十五条の事実») (b : Ref «民法».«人») (j : Ref «清算の監督に係る裁判») (p : Ref «民法».«人») :
    Decidable («報酬の決定に対し即時抗告をすることができる» w b j p) := by
  unfold «報酬の決定に対し即時抗告をすることができる»; infer_instance

/-- 第六項（会社法第八百七十五条の準用）: 報酬の額の決定に係る事件については、非訟事件手続法第四十条及び
第五十七条第二項第二号の規定は、適用しない。 -/
@[provision "45/6", applies "417AC0000000086:875", term "非訟事件手続法第四十条及び第五十七条第二項第二号の規定は、適用しない"
    en "Articles 40 and 57(2)(ii) of the Non-Contentious Cases Procedure Act do not apply (as applied)"]
def «報酬の決定に非訟事件手続法の規定を適用しない» (w : «第四十五条の事実») («清算銀行» : Ref «民法».«人»)
    (j : Ref «清算の監督に係る裁判») : Prop :=
  «銀行法».«清算銀行» w «清算銀行» ∧ «第五項の報酬の額の決定» w j

instance (w : «第四十五条の事実») (b : Ref «民法».«人») (j : Ref «清算の監督に係る裁判») :
    Decidable («報酬の決定に非訟事件手続法の規定を適用しない» w b j) := by
  unfold «報酬の決定に非訟事件手続法の規定を適用しない»; infer_instance

/-- 第六項（会社法第八百七十六条の準用）: 報酬の額の決定の手続に関し必要な事項は、最高裁判所規則で定める
（委任事項）。適用を受ける裁判であることを判定する。 -/
@[provision "45/6", applies "417AC0000000086:876",
    term "最高裁判所規則で定める" en "prescribed by Supreme Court Rules (as applied)" status "delegated"]
def «報酬の決定について最高裁判所規則の対象となる裁判» (w : «第四十五条の事実») («清算銀行» : Ref «民法».«人»)
    (j : Ref «清算の監督に係る裁判») : Prop :=
  «報酬の決定に非訟事件手続法の規定を適用しない» w «清算銀行» j

instance (w : «第四十五条の事実») (b : Ref «民法».«人») (j : Ref «清算の監督に係る裁判») :
    Decidable («報酬の決定について最高裁判所規則の対象となる裁判» w b j) := by
  unfold «報酬の決定について最高裁判所規則の対象となる裁判»; infer_instance

/-! ## 第七項 清算人の届出 -/

-- PLACEHOLDER 417AC0000000086:475 «会社法第四百七十五条第二号又は第三号に掲げる場合»
/-- 第七項第一号: 会社法第四百七十五条第二号又は第三号（清算の開始原因）に掲げる場合（会社法は
未符号化であり入力とする。）。 -/
@[provision "45/7/1", term "会社法第四百七十五条第二号又は第三号（清算の開始原因）に掲げる場合"
    en "cases listed in Article 475(ii) or (iii) of the Companies Act" status "external"]
def «会社法第四百七十五条第二号又は第三号に掲げる場合» (w : «第四十五条の事実») («清算銀行» : Ref «民法».«人») :
    Prop :=
  w.«会社法第四百七十五条第二号又は第三号に掲げる場合に該当する» «清算銀行» = true

instance (w : «第四十五条の事実») (b : Ref «民法».«人») :
    Decidable («会社法第四百七十五条第二号又は第三号に掲げる場合» w b) := by
  unfold «会社法第四百七十五条第二号又は第三号に掲げる場合»; infer_instance

/-- 第七項第一号: 解散の事由（会社法第四百七十五条第二号又は第三号に掲げる場合に該当することとなつた
清算銀行にあつては、その旨）及びその年月日。 -/
@[provision "45/7/1", term "解散の事由（会社法第四百七十五条第二号又は第三号（清算の開始原因）に掲げる場合に該当することとなつた清算銀行にあつては、その旨）及びその年月日"
    en "the ground for dissolution (for a bank in liquidation that has come to fall under Article 475(ii) or (iii) of the Companies Act, that fact) and its date"]
def «第四十五条第七項第一号の事項を届け出た» (w : «第四十五条の事実») («清算銀行» «清算人» : Ref «民法».«人») :
    Prop :=
  (if «会社法第四百七十五条第二号又は第三号に掲げる場合» w «清算銀行» then
    w.«第四百七十五条第二号又は第三号に該当することとなつた旨を届け出た» «清算銀行» «清算人» = true
  else w.«解散の事由を届け出た» «清算銀行» «清算人» = true) ∧
  w.«解散の年月日を届け出た» «清算銀行» «清算人» = true

instance (w : «第四十五条の事実») (b r : Ref «民法».«人») :
    Decidable («第四十五条第七項第一号の事項を届け出た» w b r) := by
  unfold «第四十五条第七項第一号の事項を届け出た»; infer_instance

/-- 第七項第二号: 清算人の氏名及び住所。 -/
@[provision "45/7/2", term "清算人の氏名及び住所" en "names and addresses of the liquidators"]
def «第四十五条第七項第二号の事項を届け出た» (w : «第四十五条の事実») («清算銀行» «清算人» : Ref «民法».«人») :
    Prop :=
  w.«清算人の氏名及び住所を届け出た» «清算銀行» «清算人» = true

instance (w : «第四十五条の事実») (b r : Ref «民法».«人») :
    Decidable («第四十五条第七項第二号の事項を届け出た» w b r) := by
  unfold «第四十五条第七項第二号の事項を届け出た»; infer_instance

/-- 第七項: 清算銀行の清算人は、その就任の日から二週間以内に、次に掲げる事項を裁判所に届け出なければ
ならない（清算人の各人が、清算の監督をする裁判所に対して負う。）。 -/
@[provision "45/7", term "清算銀行の清算人は、その就任の日から二週間以内に、次に掲げる事項を裁判所に届け出なければならない"
    en "must notify the court of the following matters within two weeks from the date of assumption of office"]
def «清算人の就任の届出義務» (w : «第四十五条の事実») («清算銀行» «清算人» : Ref «民法».«人») :
    Option (Duty «民法».«人» «裁判所») :=
  if «銀行法».«清算銀行» w «清算銀行» ∧ «清算人» ∈ w.«清算人» «清算銀行» then
    some { obligor := .person «清算人», owedTo := .organ (w.«清算の監督をする裁判所» «清算銀行»)
           deadline := .between (w.«就任の日» «清算銀行» «清算人»)
             («民法».«期間の末日» { «期間» := .weeks 2, «期間の初日» := w.«就任の日» «清算銀行» «清算人»,
                                  «午前零時から始まる» := false }) }
  else none

/-- 第七項の届出義務を満たす: 清算人の各人が、二週間以内に、第一号及び第二号の事項を届け出た。 -/
@[provision "45/7"]
def «清算人の就任の届出義務を満たす» (w : «第四十五条の事実») («清算銀行» : Ref «民法».«人») : Prop :=
  ∀ r ∈ w.«清算人» «清算銀行», ∀ d ∈ («清算人の就任の届出義務» w «清算銀行» r).toList,
    (∃ f ∈ (w.«裁判所に届け出た日» «清算銀行» r).toList, d.deadline.metBy f false = true) ∧
    «第四十五条第七項第一号の事項を届け出た» w «清算銀行» r ∧ «第四十五条第七項第二号の事項を届け出た» w «清算銀行» r

instance (w : «第四十五条の事実») (b : Ref «民法».«人») : Decidable («清算人の就任の届出義務を満たす» w b) := by
  unfold «清算人の就任の届出義務を満たす»; infer_instance

/-! ## 第八項 財産目録等の提出 -/

-- PLACEHOLDER 417AC0000000086:492/3 «会社法第四百九十二条第三項の規定による株主総会の承認»
/-- 第八項: 会社法第四百九十二条第三項（財産目録等の作成等）の規定により同項に規定する財産目録等に
ついて株主総会の承認を受けた（会社法は未符号化であり入力とする。）。 -/
@[provision "45/8", term "会社法第四百九十二条第三項（財産目録等の作成等）の規定により同項に規定する財産目録等について株主総会の承認を受け"
    en "approval of the shareholders meeting under Article 492(3) of the Companies Act" status "external"]
def «会社法第四百九十二条第三項の規定による株主総会の承認» (w : «第四十五条の事実») (s : Ref «財産目録等») :
    Option Date :=
  w.«会社法第四百九十二条第三項の株主総会の承認を受けた日» s

/-- 第八項: 清算銀行の清算人は、会社法第四百九十二条第三項の規定により財産目録等について株主総会の
承認を受けた場合には、遅滞なく、当該財産目録等（電磁的記録をもつて作成されている場合にあつては、
当該電磁的記録に記録された事項を記載した書面）を裁判所に提出しなければならない（清算人の各人が、清算の監督を
する裁判所に対して負う。）。 -/
@[provision "45/8", term "清算銀行の清算人は、会社法第四百九十二条第三項（財産目録等の作成等）の規定により同項に規定する財産目録等について株主総会の承認を受けた場合には、遅滞なく、当該財産目録等（当該財産目録等が電磁的記録をもつて作成されている場合にあつては、当該電磁的記録に記録された事項を記載した書面）を裁判所に提出しなければならない"
    en "must submit the inventory of property, etc. (or the document stating its recorded contents) to the court without delay"]
def «財産目録等の提出義務» (w : «第四十五条の事実») («清算銀行» «清算人» : Ref «民法».«人») (s : Ref «財産目録等») :
    Option (Duty «民法».«人» «裁判所») :=
  if «銀行法».«清算銀行» w «清算銀行» ∧ «清算人» ∈ w.«清算人» «清算銀行» ∧
      s ∈ w.«清算銀行の財産目録等» «清算銀行» then
    («会社法第四百九十二条第三項の規定による株主総会の承認» w s).map fun _ =>
      { obligor := .person «清算人», owedTo := .organ (w.«清算の監督をする裁判所» «清算銀行»)
        deadline := .withoutDelay }
  else none

/-- 第八項の提出義務を満たす: 承認を受けた財産目録等のすべてについて、遅滞なく、所定の財産目録等又は書面を
提出した（清算人のいずれかが提出すれば足りる。）。 -/
@[provision "45/8"]
def «財産目録等の提出義務を満たす» (w : «第四十五条の事実») («清算銀行» : Ref «民法».«人») : Prop :=
  ∀ r ∈ w.«清算人» «清算銀行», ∀ s ∈ w.«清算銀行の財産目録等» «清算銀行»,
    ∀ d ∈ («財産目録等の提出義務» w «清算銀行» r s).toList,
      (∃ f ∈ (w.«提出の日» s).toList, d.deadline.metBy f (w.«遅滞なく提出した» s) = true) ∧
      w.«所定の財産目録等又は書面を提出した» s = true

instance (w : «第四十五条の事実») (b : Ref «民法».«人») : Decidable («財産目録等の提出義務を満たす» w b) := by
  unfold «財産目録等の提出義務を満たす»; infer_instance

end «銀行法»
