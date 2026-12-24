import Horei
import Law.L129AC0000000089.Persons
import Law.L132AC0000000048.Offices
import Law.L336AC0000000159.Art11
import Law.L416AC0000000075.Bankruptcy

/-!
# 割賦販売法 第十七条 — 営業保証金の額と有価証券による充当

* 第一項: 営業保証金の額（主たる営業所十万円、その他の営業所又は代理店ごとに五万円の合計）。
* 第二項: 営業保証金は経済産業省令で定める有価証券をもつて充てることができる。供託物により営業保証金に
  充てた額（`«供託物により充てた額»`）を定義する。第十八条の三第五項・第二十条の三第六項はこれを前受業務
  保証金に準用する。

読み方（関係による符号化。`Horei.Relation`）:

* 営業所は `«商法».«営業所»` の実体であり、その者の営業所（`«置く営業所»`）と主たる営業所（`«主たる営業所»`）は
  `«商法».«営業所の事実»` の事実である。その他の営業所は、置く営業所のうち主たる営業所でないものとする。
  代理店はその者のために業務を行う場所であり、営業所と同じ種類の実体として、その者の代理店（`«第十七条_代理店»`、
  すべてを挙げる。）を本条の事実とする。参照符号化は営業所と代理店の数を一つの記録（`«営業所及び代理店»`）で
  問うていたが、額は挙げられた営業所・代理店のそれぞれについての割合による金額（`«割合による金額»`。第十八条第一項も用いる。）の合計とする。
  主たる営業所がない（`none`）ときは、主たる営業所についての十万円は加えない。
* 営業所及び代理店はその時点の状況の事実であり、第十六条（供託の時）、第十八条の二（廃止の前後）、第十八条の三
  （基準日）はそれぞれの時点の状況でこの額を求める。
* 供託物は実体（`«供託物»`）であり、金銭か有価証券かの別、金銭の額、有価証券が経済産業省令で定める有価証券で
  あるか、省令で定めるところにより充てる額は供託物の事実である（参照符号化は供託物を値（金銭の額又は有価証券の
  記録）としていた。）。供託をしたのが誰か、いつかは供託を定める第十六条等が置く。
* 「経済産業省令で定める有価証券」と「経済産業省令で定めるところにより」充てる額（有価証券の評価額）
  は委任事項（割賦販売法施行規則、営業保証金規則等）であり入力とする。振替債（社債、株式等の振替に
  関する法律第二百七十八条第一項）は省令で定める有価証券に含まれる（括弧書は「有価証券」を広げる。）。
* 「前条第一項の営業保証金」の供託義務（第十六条第一項）は第十六条で符号化する。
-/

open Horei

namespace «割賦販売法»

instrument "336AC0000000159" "336AC0000000159_20250601_504AC0000000068" "法律" "割賦販売法"

namespace «第十七条»

/-! ## 事実 -/

/-- 営業保証金（前受業務保証金）として供託する一の供託物（金銭又は有価証券）。法がこれを名指す文言は第十六条
第二項の「供託物」（「供託物受入れの記載のある供託書」）であり、本条第二項はその種類（有価証券）と充てる額を
定める。 -/
@[provision "16/2", term "供託物" en "an item of deposited property (money or securities deposited as the business security deposit)", entity]
structure «供託物» where
  deriving Repr, DecidableEq

/-- 第二項: 供託物が金銭であるか有価証券であるかの別。 -/
@[provision "17/2", term "有価証券（社債、株式等の振替に関する法律（平成十三年法律第七十五号）第二百七十八条第一項に規定する振替債を含む。）" en "securities (including book-entry transfer bonds) as the kind of deposited property (otherwise money)"]
inductive «供託物の別» where
  /-- 金銭。 -/
  | «金銭»
  /-- 有価証券（振替債を含む。）。 -/
  | «有価証券»
  deriving Repr, DecidableEq
attribute [provision "17/1", term "営業保証金" en "money (the business security deposit itself, as opposed to securities covering it)"] «割賦販売法».«第十七条».«供託物の別».«金銭»
attribute [provision "17/2", term "有価証券" en "securities"] «割賦販売法».«第十七条».«供託物の別».«有価証券»

/-- 第十七条の判断に必要な、営業所・代理店と供託物に関する事実。 -/
@[provision "17", situation]
structure «第十七条の事実» extends «破産法».«破産法第五条第一項の営業所の事実» where
  /-- 第一項: その者の代理店（その者のために業務を行う場所。挙げたものがすべてである。）。 -/
  «第十七条_代理店» : Ref «民法».«人» → List (Ref «商法».«営業所»)
  /-- 第二項: その供託物が金銭であるか有価証券であるか。 -/
  «供託物の種類» : Ref «供託物» → «供託物の別»
  /-- 第二項: 金銭である供託物の額（円。金銭である場合に限つて問う。金銭で供託するのは前項の営業保証金そのもの
  であり、その額を問う。）。 -/
  «金銭の額» : Ref «供託物» → Nat
  /-- 第二項: 有価証券である供託物が、国債証券、地方債証券その他の経済産業省令で定める有価証券（社債、株式等の
  振替に関する法律第二百七十八条第一項に規定する振替債を含む。）であるか（委任事項。有価証券である場合に限つて
  問う。）。 -/
  «経済産業省令で定める有価証券である» : Ref «供託物» → Bool
  /-- 第二項: 経済産業省令で定めるところにより、その有価証券をもつて営業保証金に充てる額（円、委任事項）。 -/
  «経済産業省令で定めるところにより充てる額» : Ref «供託物» → Nat
attribute [provision "17/2", term "有価証券（社債、株式等の振替に関する法律（平成十三年法律第七十五号）第二百七十八条第一項に規定する振替債を含む。）" en "whether the deposited property is securities (otherwise money)"] «割賦販売法».«第十七条».«第十七条の事実».«供託物の種類»
attribute [provision "17/1", term "代理店" context "営業所又は代理店ごとに" en "agencies"] «割賦販売法».«第十七条».«第十七条の事実».«第十七条_代理店»
attribute [provision "17/2", term "前項の営業保証金" en "amount of the business security deposit under the preceding paragraph deposited in money"] «割賦販売法».«第十七条».«第十七条の事実».«金銭の額»
attribute [provision "17/2", term "経済産業省令で定める有価証券（社債、株式等の振替に関する法律（平成十三年法律第七十五号）第二百七十八条第一項に規定する振替債を含む。）" en "whether the securities are ones specified by Order of the Ministry of Economy, Trade and Industry (including book-entry transfer bonds)"] «割賦販売法».«第十七条».«第十七条の事実».«経済産業省令で定める有価証券である»
attribute [provision "17/2", term "経済産業省令で定めるところにより" en "the amount covered by the securities as specified by Order of the Ministry of Economy, Trade and Industry"] «割賦販売法».«第十七条».«第十七条の事実».«経済産業省令で定めるところにより充てる額»

/-! ## 第一項 -/

/-- 第一項: 一の営業所又は代理店につき、主たる営業所につき十万円、その他の営業所又は代理店につき五万円の
割合による金額。第十八条第一項（「前条第一項に規定する割合による金額」）はこれを一の営業所又は代理店について
用いる。 -/
@[provision "17/1", term "主たる営業所につき十万円、その他の営業所又は代理店につき営業所又は代理店ごとに五万円の割合による金額" en "the amount at the rate of 100,000 yen for the principal business office and 50,000 yen for each other business office or agency"]
def «割合による金額» (w : «第十七条の事実») («許可割賦販売業者» : Ref «民法».«人»)
    («営業所又は代理店» : Ref «商法».«営業所») : Nat :=
  if w.«主たる営業所» «許可割賦販売業者» = some «営業所又は代理店» then 100000 else 50000

/-- 第一項: 前条第一項の営業保証金の額は、主たる営業所につき十万円、その他の営業所又は代理店に
つき営業所又は代理店ごとに五万円の割合による金額の合計額とする。その者の主たる営業所、その他の営業所（置く
営業所のうち主たる営業所でないもの）及び代理店のそれぞれについての割合による金額の合計。 -/
@[provision "17/1", term "前条第一項の営業保証金の額は、主たる営業所につき十万円、その他の営業所又は代理店につき営業所又は代理店ごとに五万円の割合による金額の合計額とする" en "the amount of the business security deposit under paragraph (1) of the preceding Article is the total of 100,000 yen for the principal business office and 50,000 yen for each other business office or agency"]
def «営業保証金の額» (w : «第十七条の事実») («許可割賦販売業者» : Ref «民法».«人») : Nat :=
  (((w.«主たる営業所» «許可割賦販売業者»).toList ++
      (w.«置く営業所» «許可割賦販売業者»).filter
        (fun o => w.«主たる営業所» «許可割賦販売業者» != some o) ++
      w.«第十七条_代理店» «許可割賦販売業者»).map («割合による金額» w «許可割賦販売業者»)).sum

/-! ## 第二項 -/

/-- 第二項: 国債証券、地方債証券その他の経済産業省令で定める有価証券（振替債を含む。）。 -/
@[provision "17/2", term "経済産業省令で定める有価証券（社債、株式等の振替に関する法律（平成十三年法律第七十五号）第二百七十八条第一項に規定する振替債を含む。）" en "securities specified by Order of the Ministry of Economy, Trade and Industry (including book-entry transfer bonds)" status "delegated"]
def «経済産業省令で定める有価証券» (w : «第十七条の事実») (s : Ref «供託物») : Prop :=
  w.«経済産業省令で定める有価証券である» s = true

instance (w : «第十七条の事実») (s : Ref «供託物») : Decidable («経済産業省令で定める有価証券» w s) := by
  unfold «経済産業省令で定める有価証券»; infer_instance

/-- 第二項: 経済産業省令で定めるところにより有価証券をもつて充てる額（委任事項）。 -/
@[provision "17/2", term "経済産業省令で定めるところにより" en "(the amount covered by securities) as specified by Order of the Ministry of Economy, Trade and Industry" status "delegated"]
def «有価証券をもつて充てる額» (w : «第十七条の事実») (s : Ref «供託物») : Nat :=
  w.«経済産業省令で定めるところにより充てる額» s

/-- 第二項: 前項の営業保証金は、経済産業省令で定めるところにより、国債証券、地方債証券その他の
経済産業省令で定める有価証券（振替債を含む。）をもつて、これに充てることができる。供託物を
営業保証金に充てることができる（金銭は常に、有価証券は省令で定めるものに限る。）。 -/
@[provision "17/2", term "前項の営業保証金は、経済産業省令で定めるところにより、国債証券、地方債証券その他の経済産業省令で定める有価証券（社債、株式等の振替に関する法律（平成十三年法律第七十五号）第二百七十八条第一項に規定する振替債を含む。）をもつて、これに充てることができる" en "the business security deposit under the preceding paragraph may be covered, as specified by METI Order, by national government bonds, local government bonds and other securities specified by METI Order (including book-entry transfer bonds)"]
def «第二項_充てることができる» (w : «第十七条の事実») (m : Ref «供託物») : Prop :=
  match w.«供託物の種類» m with
  | .«金銭» => True
  | .«有価証券» => «経済産業省令で定める有価証券» w m

instance (w : «第十七条の事実») (m : Ref «供託物») : Decidable («第二項_充てることができる» w m) := by
  unfold «第二項_充てることができる»; split <;> infer_instance

/-- 第二項: 供託物の全体により営業保証金に充てた額（金銭はその額、有価証券は省令で定めるところにより充てる額。
充てることができないものは零）。 -/
@[provision "17/2", term "これに充てる" en "amount applied to the business security deposit by the deposited property"]
def «供託物により充てた額» (w : «第十七条の事実») (ms : List (Ref «供託物»)) : Nat :=
  (ms.map (fun m => match w.«供託物の種類» m with
    | .«金銭» => w.«金銭の額» m
    | .«有価証券» =>
      if «経済産業省令で定める有価証券» w m then «有価証券をもつて充てる額» w m else 0)).sum

end «第十七条»

end «割賦販売法»
