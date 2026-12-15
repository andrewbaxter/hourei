import Horei
import Law.L356AC0000000059.Art2

/-! # 銀行法 第四十五条（清算の監督）

第一項（裁判所の監督）、第二項（管轄）、第三項（裁判所の検査・命令・特別検査人の選任）、第四項・
第六項（会社法の非訟事件の規定の準用）、第五項（特別検査人の報酬の額の決定）、第七項（清算人の
就任の届出）、第八項（財産目録等の提出）を符号化する。

* 「清算銀行」は清算をしている銀行（`«銀行»`）として、清算をしているかを入力として問う。
* 第四項・第六項の準用先である会社法（平成十七年法律第八十六号）第八百七十条第一項第一号、第八百
  七十一条本文、第八百七十二条第一号・第四号、第八百七十四条第二号、第八百七十五条、第八百七十六条
  は未符号化のため、準用後の文言で規則を書き、`applies` で準用先を示す。
  第八百七十二条第一号の「利害関係人」は入力とする。準用先の文言は会社法の本文（e-Gov 417AC0000000086）で
  確認した。第八百七十条第一項ただし書（申立てを却下する裁判）は、第五項の報酬の額の決定が申立てによる
  裁判でないので問わない。第八百七十一条は本文だけが準用され、同条ただし書の除外はない。
* 会社法第四百七十五条第二号・第三号（第七項第一号）と第四百九十二条第三項（第八項）の参照は
  入力を読む一つの定義として置く（PLACEHOLDER）。
* 第七項の届出先は裁判所であり行政機関ではないので、二週間の末日を休日により延長しない。
-/


open Horei

namespace «銀行法»

instrument "356AC0000000059" "356AC0000000059_20260812_508AC0000000064" "法律" "銀行法"

/-! ## 事実 -/

/-- 第二項: 清算の監督に当たる裁判所に関する事実。 -/
@[provision "45/2"]
structure «清算を監督する裁判所» where
  /-- 地方裁判所であるか。 -/
  «地方裁判所である» : Bool
  /-- 銀行の本店の所在地を管轄するか。 -/
  «銀行の本店の所在地を管轄する» : Bool
  deriving Repr, DecidableEq
attribute [provision "45/2", term "地方裁判所である" paraphrase "銀行の本店の所在地を管轄する地方裁判所" en "is a district court"] «銀行法».«清算を監督する裁判所».«地方裁判所である»
attribute [provision "45/2", term "銀行の本店の所在地を管轄する" en "has jurisdiction over the location of the bank's head office"] «銀行法».«清算を監督する裁判所».«銀行の本店の所在地を管轄する»

/-- 第三項・第五項: 裁判所がする裁判の種類。 -/
@[provision "45/3"]
inductive «清算の監督に係る裁判の種類» where
  /-- 第三項前段: 清算事務及び財産の状況の検査。 -/
  | «清算事務及び財産の状況の検査»
  /-- 第三項前段: 財産の供託の命令。 -/
  | «財産の供託の命令»
  /-- 第三項前段: その他の命令。清算の監督に必要であるか（判断を要する事項）を伴う。 -/
  | «その他の命令» («清算の監督に必要» : Bool)
  /-- 第三項後段: 特別検査人の選任。 -/
  | «特別検査人の選任»
  /-- 第五項: 特別検査人に対して支払う報酬の額の決定。 -/
  | «特別検査人の報酬の額の決定»
  deriving Repr, DecidableEq

/-- 第三項〜第六項: 裁判所がした一の裁判。 -/
@[provision "45/3"]
structure «清算の監督に係る裁判» where
  /-- 裁判の種類。 -/
  «種類» : «清算の監督に係る裁判の種類»
  /-- 裁判の日。 -/
  «裁判の日» : Date
  /-- 第四項（会社法第八百七十一条本文の準用）: 裁判に理由を付したか。 -/
  «理由を付した» : Bool
  /-- 第六項（会社法第八百七十条第一項第一号の準用）: 清算銀行及び報酬を受ける特別検査人の陳述を
  聴いた日。聴いていなければ none。 -/
  «清算銀行及び特別検査人の陳述を聴いた日» : Option Date
  deriving Repr, DecidableEq
attribute [provision "45/3", term "裁判の種類" paraphrase "財産の供託を命じ、その他清算の監督に必要な命令" en "type of ruling"] «銀行法».«清算の監督に係る裁判».«種類»
attribute [provision "45/3", term "裁判の日" paraphrase "清算の監督に必要な命令をすることができる" en "date of the ruling"] «銀行法».«清算の監督に係る裁判».«裁判の日»
attribute [provision "45/4", term "理由を付した" paraphrase "会社法第八百七十一条本文（理由の付記）" en "gave reasons"] «銀行法».«清算の監督に係る裁判».«理由を付した»
attribute [provision "45/6", term "清算銀行及び特別検査人の陳述を聴いた日" paraphrase "会社法第八百七十条第一項（第一号に係る部分に限る。）（陳述の聴取）" en "date of hearing the statements of the bank in liquidation and the special inspector"] «銀行法».«清算の監督に係る裁判».«清算銀行及び特別検査人の陳述を聴いた日»

/-- 第四項・第六項: 裁判に対する即時抗告その他の不服申立てをする者に関する事実。 -/
@[provision "45/4", party]
structure «不服を申し立てる者» where
  /-- 会社法第八百七十二条第一号の利害関係人であるか（判断を要する事項）。 -/
  «利害関係人である» : Bool
  /-- 当該清算銀行であるか。 -/
  «清算銀行である» : Bool
  /-- 報酬を受ける特別検査人であるか。 -/
  «報酬を受ける特別検査人である» : Bool
  deriving Repr, DecidableEq
attribute [provision "45/4", term "利害関係人である" paraphrase "第八百七十二条（第一号に係る部分に限る。）（即時抗告）" en "is an interested party"] «銀行法».«不服を申し立てる者».«利害関係人である»
attribute [provision "45/3", term "当該清算銀行である" paraphrase "当該清算銀行" en "is the bank in liquidation"] «銀行法».«不服を申し立てる者».«清算銀行である»
attribute [provision "45/5", term "当該特別検査人である" paraphrase "清算銀行が当該特別検査人に対して支払う報酬" en "is the special inspector receiving the remuneration"] «銀行法».«不服を申し立てる者».«報酬を受ける特別検査人である»

/-- 第七項: 清算人の就任と届出に関する事実。 -/
@[provision "45/7"]
structure «清算人の就任の届出» where
  /-- 清算人が就任した日。 -/
  «就任の日» : Date
  /-- 裁判所に届け出た日。届け出ていなければ none。 -/
  «裁判所に届け出た日» : Option Date
  /-- 第一号: 清算銀行が会社法第四百七十五条第二号又は第三号に掲げる場合に該当することとなつたもので
  あるか（会社法は未符号化）。 -/
  «会社法第四百七十五条第二号又は第三号に掲げる場合に該当する» : Bool
  /-- 第一号: 届出に解散の事由を記載したか。会社法第四百七十五条第二号又は第三号の場合でないときに
  限つて問う。 -/
  «解散の事由を届け出た» : Bool
  /-- 第一号: 届出に会社法第四百七十五条第二号又は第三号に掲げる場合に該当することとなつた旨を記載
  したか。その場合に限つて問う。 -/
  «第四百七十五条第二号又は第三号に該当することとなつた旨を届け出た» : Bool
  /-- 第一号: 届出にその年月日を記載したか。 -/
  «解散の年月日を届け出た» : Bool
  /-- 第二号: 届出に清算人の氏名及び住所を記載したか。 -/
  «清算人の氏名及び住所を届け出た» : Bool
  deriving Repr, DecidableEq
attribute [provision "45/7", term "就任の日" en "date of assumption of office"] «銀行法».«清算人の就任の届出».«就任の日»
attribute [provision "45/7", term "裁判所に届け出た日" paraphrase "次に掲げる事項を裁判所に届け出なければならない" en "date of notification to the court"] «銀行法».«清算人の就任の届出».«裁判所に届け出た日»
attribute [provision "45/7/1", term "解散の事由を届け出た" paraphrase "解散の事由" en "has notified the ground for dissolution"] «銀行法».«清算人の就任の届出».«解散の事由を届け出た»
attribute [provision "45/7/1", term "会社法第四百七十五条第二号又は第三号に掲げる場合に該当することとなつた旨を届け出た" paraphrase "会社法第四百七十五条第二号又は第三号（清算の開始原因）に掲げる場合に該当することとなつた清算銀行にあつては、その旨" en "has notified that it has come to fall under item 2 or 3 of Article 475 of the Companies Act"] «銀行法».«清算人の就任の届出».«第四百七十五条第二号又は第三号に該当することとなつた旨を届け出た»
attribute [provision "45/7/1", term "解散の年月日を届け出た" paraphrase "及びその年月日" en "has notified the date of dissolution"] «銀行法».«清算人の就任の届出».«解散の年月日を届け出た»
attribute [provision "45/7/2", term "清算人の氏名及び住所を届け出た" paraphrase "清算人の氏名及び住所" en "has notified the names and addresses of the liquidators"] «銀行法».«清算人の就任の届出».«清算人の氏名及び住所を届け出た»

/-- 第八項: 財産目録等の承認と提出に関する事実。 -/
@[provision "45/8"]
structure «財産目録等の提出» where
  /-- 会社法第四百九十二条第三項の規定により財産目録等について株主総会の承認を受けた日。受けて
  いなければ none（会社法は未符号化）。 -/
  «会社法第四百九十二条第三項の株主総会の承認を受けた日» : Option Date
  /-- 裁判所に提出した日。提出していなければ none。 -/
  «提出の日» : Option Date
  /-- 提出したものが、財産目録等（電磁的記録をもつて作成されている場合にあつては、当該電磁的記録に
  記録された事項を記載した書面）であるか。 -/
  «所定の財産目録等又は書面を提出した» : Bool
  /-- 遅滞なく提出したか（判断を要する事項）。 -/
  «遅滞なく提出した» : Bool
  deriving Repr, DecidableEq
attribute [provision "45/8", term "提出の日" paraphrase "裁判所に提出しなければならない" en "date of submission"] «銀行法».«財産目録等の提出».«提出の日»
attribute [provision "45/8", term "財産目録等又は書面を提出した" paraphrase "当該財産目録等（当該財産目録等が電磁的記録をもつて作成されている場合にあつては、当該電磁的記録に記録された事項を記載した書面）を裁判所に提出しなければならない" en "has submitted the inventory of property, etc. or the document stating its recorded contents"] «銀行法».«財産目録等の提出».«所定の財産目録等又は書面を提出した»
attribute [provision "45/8", term "遅滞なく提出した" paraphrase "遅滞なく、当該財産目録等" en "submitted without delay"] «銀行法».«財産目録等の提出».«遅滞なく提出した»

/-- 第四十五条: 一の銀行の清算とその監督に関する事実。 -/
@[provision "45/1"]
structure «銀行の清算» where
  /-- 清算をする銀行。 -/
  «清算をする者» : «主体»
  /-- 清算をしている（清算中である）か。 -/
  «清算をしている» : Bool
  /-- 清算の監督をする裁判所。 -/
  «裁判所» : «清算を監督する裁判所»
  /-- 裁判所がした裁判。 -/
  «裁判» : List «清算の監督に係る裁判»
  /-- 第七項: 清算人の就任の届出。 -/
  «清算人の就任の届出» : List «清算人の就任の届出»
  /-- 第八項: 財産目録等の提出。 -/
  «財産目録等の提出» : List «財産目録等の提出»
  deriving Repr, DecidableEq
attribute [provision "45/1", term "清算をしている" paraphrase "銀行の清算" en "is in liquidation"] «銀行法».«銀行の清算».«清算をしている»

/-! ## 第一項・第二項 -/

/-- 清算銀行: 清算をしている銀行。 -/
@[provision "45/3", term "清算銀行" en "bank in liquidation"]
def «清算銀行» (x : «銀行の清算») : Prop := «銀行» x.«清算をする者» ∧ x.«清算をしている»

instance (x : «銀行の清算») : Decidable («清算銀行» x) := by
  unfold «清算銀行»; infer_instance

/-- 第一項: 銀行の清算は、裁判所の監督に属する。 -/
@[provision "45/1", term "清算の監督" en "supervision of liquidation"]
def «清算が裁判所の監督に属する» (x : «銀行の清算») : Prop := «清算銀行» x

instance (x : «銀行の清算») : Decidable («清算が裁判所の監督に属する» x) := by
  unfold «清算が裁判所の監督に属する»; infer_instance

/-- 第二項: 銀行の清算の監督は、銀行の本店の所在地を管轄する地方裁判所の管轄に属する。 -/
@[provision "45/2", term "銀行の本店の所在地を管轄する地方裁判所の管轄に属する" en "falls under the jurisdiction of the district court having jurisdiction over the location of the bank's head office"]
def «清算の監督の管轄裁判所である» (x : «銀行の清算») : Prop :=
  «清算が裁判所の監督に属する» x ∧
  x.«裁判所».«地方裁判所である» ∧ x.«裁判所».«銀行の本店の所在地を管轄する»

instance (x : «銀行の清算») : Decidable («清算の監督の管轄裁判所である» x) := by
  unfold «清算の監督の管轄裁判所である»; infer_instance

/-! ## 第三項 -/

/-- 第三項前段: 清算の監督に必要な命令（判断を要する事項であり入力とする。）。 -/
@[provision "45/3", term "清算の監督に必要な命令" en "order necessary for supervising liquidation"
    status "open"]
def «清算の監督に必要な命令» (j : «清算の監督に係る裁判») : Prop :=
  match j.«種類» with
  | .«その他の命令» b => b = true
  | _ => False

instance (j : «清算の監督に係る裁判») : Decidable («清算の監督に必要な命令» j) := by
  unfold «清算の監督に必要な命令»; split <;> infer_instance

/-- 第三項前段の規定による命令: 財産の供託の命令その他清算の監督に必要な命令。 -/
@[provision "45/3"]
def «第三項前段の命令» (j : «清算の監督に係る裁判») : Prop :=
  j.«種類» = .«財産の供託の命令» ∨ «清算の監督に必要な命令» j

instance (j : «清算の監督に係る裁判») : Decidable («第三項前段の命令» j) := by
  unfold «第三項前段の命令»; infer_instance

/-- 第三項後段の規定による特別検査人の選任。 -/
@[provision "45/3", term "特別検査人" en "special inspector"]
def «第三項後段の特別検査人の選任» (j : «清算の監督に係る裁判») : Prop :=
  j.«種類» = .«特別検査人の選任»

instance (j : «清算の監督に係る裁判») : Decidable («第三項後段の特別検査人の選任» j) := by
  unfold «第三項後段の特別検査人の選任»; infer_instance

/-- 第五項: 特別検査人の報酬の額の決定。 -/
@[provision "45/5"]
def «第五項の報酬の額の決定» (j : «清算の監督に係る裁判») : Prop :=
  j.«種類» = .«特別検査人の報酬の額の決定»

instance (j : «清算の監督に係る裁判») : Decidable («第五項の報酬の額の決定» j) := by
  unfold «第五項の報酬の額の決定»; infer_instance

/-- 第五項: 第三項後段の規定により特別検査人を選任した。 -/
@[provision "45/5"]
def «特別検査人を選任した» (x : «銀行の清算») : Prop :=
  ∃ j ∈ x.«裁判», «第三項後段の特別検査人の選任» j

instance (x : «銀行の清算») : Decidable («特別検査人を選任した» x) := by
  unfold «特別検査人を選任した»; infer_instance

/-- 第三項・第五項: 裁判所は、清算銀行の清算事務及び財産の状況を検査するとともに、当該清算銀行に
対し、財産の供託を命じ、その他清算の監督に必要な命令をすることができる。この場合においては、検査を
させるため、特別検査人を選任することができる。第五項: 特別検査人を選任した場合には、報酬の額を
定めることができる。 -/
@[provision "45/3", term "清算の監督に係る裁判をすることができる" paraphrase "その他清算の監督に必要な命令をすることができる" en "court may make rulings in supervising liquidation"]
def «裁判所がすることができる» (x : «銀行の清算») (j : «清算の監督に係る裁判») : Prop :=
  «清算銀行» x ∧ «清算の監督の管轄裁判所である» x ∧
  (j.«種類» = .«清算事務及び財産の状況の検査» ∨ «第三項前段の命令» j ∨
    «第三項後段の特別検査人の選任» j ∨ («第五項の報酬の額の決定» j ∧ «特別検査人を選任した» x))

instance (x : «銀行の清算») (j : «清算の監督に係る裁判») : Decidable («裁判所がすることができる» x j) := by
  unfold «裁判所がすることができる»; infer_instance

/-! ## 第四項〜第六項 準用 -/

/-- 第五項: 裁判所は、第三項後段の規定により特別検査人を選任した場合には、清算銀行が当該特別検査人に
対して支払う報酬の額を定めることができる。 -/
@[provision "45/5", term "報酬の額を定めることができる" en "the court may determine the amount of remuneration of the special inspector"]
def «報酬の額を定めることができる» (x : «銀行の清算») : Prop :=
  «清算銀行» x ∧ «清算の監督の管轄裁判所である» x ∧ «特別検査人を選任した» x

instance (x : «銀行の清算») : Decidable («報酬の額を定めることができる» x) := by
  unfold «報酬の額を定めることができる»; infer_instance

/-- 第四項（会社法第八百七十一条本文の準用）: 第三項前段の規定による命令には、理由を付さなければ
ならない。期限は裁判の時であり、別の期限の定めはないので `.continuing` とする。 -/
@[provision "45/4", applies "417AC0000000086:871", term "理由の付記" en "statement of reasons"]
def «命令の理由の付記義務» (x : «銀行の清算») (j : «清算の監督に係る裁判») : Option Deadline :=
  if «清算銀行» x ∧ «第三項前段の命令» j then some .continuing else none

/-- 第四項の理由の付記義務を満たす: 裁判所がした第三項前段の命令のすべてに理由を付した。 -/
@[provision "45/4", applies "417AC0000000086:871"]
def «命令の理由の付記義務を満たす» (x : «銀行の清算») : Prop :=
  ∀ j ∈ x.«裁判», ∀ _d ∈ («命令の理由の付記義務» x j).toList, j.«理由を付した» = true

instance (x : «銀行の清算») : Decidable («命令の理由の付記義務を満たす» x) := by
  unfold «命令の理由の付記義務を満たす»; infer_instance

/-- 第四項（会社法第八百七十二条第一号の準用）: 第三項前段の規定による命令に対しては、利害関係人に
限り、即時抗告をすることができる。 -/
@[provision "45/4", applies "417AC0000000086:872/1", term "即時抗告" en "immediate appeal"]
def «命令に対し即時抗告をすることができる» (x : «銀行の清算») (j : «清算の監督に係る裁判»)
    (p : «不服を申し立てる者») : Prop :=
  «清算銀行» x ∧ «第三項前段の命令» j ∧ p.«利害関係人である»

instance (x : «銀行の清算») (j : «清算の監督に係る裁判») (p : «不服を申し立てる者») :
    Decidable («命令に対し即時抗告をすることができる» x j p) := by
  unfold «命令に対し即時抗告をすることができる»; infer_instance

/-- 第四項（会社法第八百七十四条第二号の準用）: 第三項後段の規定による特別検査人の選任の裁判に対して
は、不服を申し立てることができない。 -/
@[provision "45/4", applies "417AC0000000086:874/2", term "不服申立ての制限" en "restriction on appeals"]
def «特別検査人の選任に不服を申し立てることができない» (x : «銀行の清算»)
    (j : «清算の監督に係る裁判») : Prop :=
  «清算銀行» x ∧ «第三項後段の特別検査人の選任» j

instance (x : «銀行の清算») (j : «清算の監督に係る裁判») :
    Decidable («特別検査人の選任に不服を申し立てることができない» x j) := by
  unfold «特別検査人の選任に不服を申し立てることができない»; infer_instance

/-- 第四項・第六項（会社法第八百七十五条の準用）: 第三項前段の命令、同項後段の特別検査人の選任及び
第五項の報酬の額の決定に係る事件については、非訟事件手続法第四十条及び第五十七条第二項第二号の
規定は、適用しない。 -/
@[provision "45/4", applies "417AC0000000086:875",
    term "非訟事件手続法の規定の適用除外" en "exclusion of provisions of the Non-Contentious Cases Procedure Act"]
def «非訟事件手続法の規定の適用除外» (x : «銀行の清算») (j : «清算の監督に係る裁判») : Prop :=
  «清算銀行» x ∧
  («第三項前段の命令» j ∨ «第三項後段の特別検査人の選任» j ∨ «第五項の報酬の額の決定» j)

instance (x : «銀行の清算») (j : «清算の監督に係る裁判») :
    Decidable («非訟事件手続法の規定の適用除外» x j) := by
  unfold «非訟事件手続法の規定の適用除外»; infer_instance

/-- 第四項・第六項（会社法第八百七十六条の準用）: これらの裁判の手続に関し必要な事項は、最高裁判所
規則で定める（委任事項）。適用を受ける裁判であることを判定する。 -/
@[provision "45/4", applies "417AC0000000086:876",
    term "最高裁判所規則で定める事項" en "matters prescribed by Supreme Court Rules" status "delegated"]
def «最高裁判所規則の対象となる裁判» (x : «銀行の清算») (j : «清算の監督に係る裁判») : Prop :=
  «非訟事件手続法の規定の適用除外» x j

instance (x : «銀行の清算») (j : «清算の監督に係る裁判») :
    Decidable («最高裁判所規則の対象となる裁判» x j) := by
  unfold «最高裁判所規則の対象となる裁判»; infer_instance

/-- 第六項（会社法第八百七十条第一項第一号の準用）: 裁判所は、第五項の報酬の額の決定をする場合には、
清算銀行及び報酬を受ける特別検査人の陳述を聴かなければならない（決定に先立つて）。 -/
@[provision "45/6", applies "417AC0000000086:870/1/1", term "陳述の聴取" en "hearing of statements"]
def «報酬の決定の陳述の聴取義務» (x : «銀行の清算») (j : «清算の監督に係る裁判») :
    Option Deadline :=
  if «清算銀行» x ∧ «第五項の報酬の額の決定» j then some (.inAdvanceOf j.«裁判の日») else none

/-- 第六項の陳述の聴取義務を満たす。 -/
@[provision "45/6", applies "417AC0000000086:870/1/1"]
def «報酬の決定の陳述の聴取義務を満たす» (x : «銀行の清算») : Prop :=
  ∀ j ∈ x.«裁判», ∀ d ∈ («報酬の決定の陳述の聴取義務» x j).toList,
    ∃ f ∈ j.«清算銀行及び特別検査人の陳述を聴いた日».toList, d.metBy f false = true

instance (x : «銀行の清算») : Decidable («報酬の決定の陳述の聴取義務を満たす» x) := by
  unfold «報酬の決定の陳述の聴取義務を満たす»; infer_instance

/-- 第六項（会社法第八百七十二条第四号の準用）: 第五項の報酬の額の決定に対しては、清算銀行及び報酬を
受ける特別検査人に限り、即時抗告をすることができる。 -/
@[provision "45/6", applies "417AC0000000086:872/4"]
def «報酬の決定に対し即時抗告をすることができる» (x : «銀行の清算») (j : «清算の監督に係る裁判»)
    (p : «不服を申し立てる者») : Prop :=
  «清算銀行» x ∧ «第五項の報酬の額の決定» j ∧
  (p.«清算銀行である» ∨ p.«報酬を受ける特別検査人である»)

instance (x : «銀行の清算») (j : «清算の監督に係る裁判») (p : «不服を申し立てる者») :
    Decidable («報酬の決定に対し即時抗告をすることができる» x j p) := by
  unfold «報酬の決定に対し即時抗告をすることができる»; infer_instance

/-- 第六項（会社法第八百七十五条・第八百七十六条の準用）: 報酬の額の決定についての非訟事件手続法の
規定の適用除外と最高裁判所規則。 -/
@[provision "45/6", applies "417AC0000000086:875"]
def «報酬の決定に非訟事件手続法の規定を適用しない» (x : «銀行の清算») (j : «清算の監督に係る裁判») :
    Prop :=
  «第五項の報酬の額の決定» j ∧ «非訟事件手続法の規定の適用除外» x j

instance (x : «銀行の清算») (j : «清算の監督に係る裁判») :
    Decidable («報酬の決定に非訟事件手続法の規定を適用しない» x j) := by
  unfold «報酬の決定に非訟事件手続法の規定を適用しない»; infer_instance

/-! ## 第七項 清算人の届出 -/

-- PLACEHOLDER 417AC0000000086:475 «会社法第四百七十五条第二号又は第三号に掲げる場合»
/-- 第七項第一号: 会社法第四百七十五条第二号又は第三号（清算の開始原因）に掲げる場合（会社法は
未符号化であり入力とする。）。 -/
@[provision "45/7/1", term "会社法第四百七十五条第二号又は第三号に掲げる場合"
    en "cases listed in Article 475(ii) or (iii) of the Companies Act" status "external"]
def «会社法第四百七十五条第二号又は第三号に掲げる場合» (r : «清算人の就任の届出») : Prop :=
  r.«会社法第四百七十五条第二号又は第三号に掲げる場合に該当する»

instance (r : «清算人の就任の届出») :
    Decidable («会社法第四百七十五条第二号又は第三号に掲げる場合» r) := by
  unfold «会社法第四百七十五条第二号又は第三号に掲げる場合»; infer_instance

/-- 第七項第一号: 解散の事由（会社法第四百七十五条第二号又は第三号に掲げる場合に該当することとなつた
清算銀行にあつては、その旨）及びその年月日。 -/
@[provision "45/7/1"]
def «第四十五条第七項第一号の事項を届け出た» (r : «清算人の就任の届出») : Prop :=
  (if «会社法第四百七十五条第二号又は第三号に掲げる場合» r then
    r.«第四百七十五条第二号又は第三号に該当することとなつた旨を届け出た» = true
  else r.«解散の事由を届け出た» = true) ∧
  r.«解散の年月日を届け出た»

instance (r : «清算人の就任の届出») : Decidable («第四十五条第七項第一号の事項を届け出た» r) := by
  unfold «第四十五条第七項第一号の事項を届け出た»; infer_instance

/-- 第七項第二号: 清算人の氏名及び住所。 -/
@[provision "45/7/2"]
def «第四十五条第七項第二号の事項を届け出た» (r : «清算人の就任の届出») : Prop :=
  r.«清算人の氏名及び住所を届け出た»

instance (r : «清算人の就任の届出») : Decidable («第四十五条第七項第二号の事項を届け出た» r) := by
  unfold «第四十五条第七項第二号の事項を届け出た»; infer_instance

/-- 第七項: 清算銀行の清算人は、その就任の日から二週間以内に、次に掲げる事項を裁判所に届け出なければ
ならない。 -/
@[provision "45/7", term "清算人の就任の届出" paraphrase "次に掲げる事項を裁判所に届け出なければならない" en "notification of assumption of office by liquidator"]
def «清算人の就任の届出義務» (x : «銀行の清算») (r : «清算人の就任の届出») : Option Deadline :=
  if «清算銀行» x then some (Deadline.within r.«就任の日» (.weeks 2)) else none

/-- 第七項の届出義務を満たす: 二週間以内に、第一号及び第二号の事項を届け出た。 -/
@[provision "45/7"]
def «清算人の就任の届出義務を満たす» (x : «銀行の清算») : Prop :=
  ∀ r ∈ x.«清算人の就任の届出», ∀ d ∈ («清算人の就任の届出義務» x r).toList,
    (∃ f ∈ r.«裁判所に届け出た日».toList, d.metBy f false = true) ∧
    «第四十五条第七項第一号の事項を届け出た» r ∧ «第四十五条第七項第二号の事項を届け出た» r

instance (x : «銀行の清算») : Decidable («清算人の就任の届出義務を満たす» x) := by
  unfold «清算人の就任の届出義務を満たす»; infer_instance

/-! ## 第八項 財産目録等の提出 -/

-- PLACEHOLDER 417AC0000000086:492/3 «会社法第四百九十二条第三項の規定による株主総会の承認»
/-- 第八項: 会社法第四百九十二条第三項（財産目録等の作成等）の規定により同項に規定する財産目録等に
ついて株主総会の承認を受けた（会社法は未符号化であり入力とする。）。 -/
@[provision "45/8", term "会社法第四百九十二条第三項の規定による株主総会の承認"
    en "approval of the shareholders meeting under Article 492(3) of the Companies Act" status "external"]
def «会社法第四百九十二条第三項の規定による株主総会の承認» (s : «財産目録等の提出») : Option Date :=
  s.«会社法第四百九十二条第三項の株主総会の承認を受けた日»

/-- 第八項: 清算銀行の清算人は、会社法第四百九十二条第三項の規定により財産目録等について株主総会の
承認を受けた場合には、遅滞なく、当該財産目録等（電磁的記録をもつて作成されている場合にあつては、
当該電磁的記録に記録された事項を記載した書面）を裁判所に提出しなければならない。 -/
@[provision "45/8", term "財産目録等の提出" paraphrase "裁判所に提出しなければならない" en "submission of the inventory of property, etc."]
def «財産目録等の提出義務» (x : «銀行の清算») (s : «財産目録等の提出») : Option Deadline :=
  if «清算銀行» x then («会社法第四百九十二条第三項の規定による株主総会の承認» s).map fun _ => .withoutDelay
  else none

/-- 第八項の提出義務を満たす: 承認の後、遅滞なく、所定の財産目録等又は書面を提出した。 -/
@[provision "45/8"]
def «財産目録等の提出義務を満たす» (x : «銀行の清算») : Prop :=
  ∀ s ∈ x.«財産目録等の提出», ∀ d ∈ («財産目録等の提出義務» x s).toList,
    (∃ f ∈ s.«提出の日».toList, d.metBy f s.«遅滞なく提出した» = true) ∧
    s.«所定の財産目録等又は書面を提出した»

instance (x : «銀行の清算») : Decidable («財産目録等の提出義務を満たす» x) := by
  unfold «財産目録等の提出義務を満たす»; infer_instance

end «銀行法»
