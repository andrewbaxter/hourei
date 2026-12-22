import Horei
import Law.L323AC0000000120.Organs
import Law.L356AC0000000059.Art2
import Law.L356AC0000000059.Art13
import Law.L357CO0000000040.Art4
import Law.L357M50000040010.Art5

/-! # 銀行法施行規則 第十四条の三（信用供与等限度額を超えることとなるやむを得ない理由がある場合）

第一項（令第四条第九項第二号の国民経済上特に緊要な事業）、第二項（令第四条第九項第四号の理由）及び
第三項（法第十三条第一項ただし書の承認の申請書と添付書面）を符号化する。

関係による符号化（`Horei.Relation`）:
* 銀行、債務者等（信用の供与等を受けている者）、同一人は人（`Ref «民法».«人»`）である。第一項・第二項の事実は
  状況 `«第十四条の三の事実»` に置く。一般送配電事業を行つているかは債務者等の事実、預金保険法の認定・あつせん、
  合併等・特定合併等、資本金の減少による一時的な自己資本の額の減少と速やかな解消は当該銀行の事実、第二項第三号の
  「金融庁長官が適当と認めるやむを得ない理由」は当該銀行とその債務者等の間の事実とする（令第四条第九項第四号の
  理由が当該銀行の債務者等に対する信用の供与等について問われるため。）。
* 第一項・第二項は、令第四条（`Law.L357CO0000000040.Art4`）の状況 `«第四条第九項の事実»` が委任事項として
  入力で受け取る二つの事実（国民経済上特に緊要な事業を行つているか、第四号の内閣府令で定める理由があるか）に
  答える（`defines`）。
* 電気事業法第二条第一項第八号の一般送配電事業、預金保険法の認定・あつせん（第六十一条第一項、
  第百二十六条の二十九第一項、第六十二条第一項、第百二十六条の三十）、合併等（第五十九条第二項）及び
  特定合併等（第百二十六条の二十八第二項）は未符号化であり、それぞれ一つの事実を読む外部の定義とする
  （PLACEHOLDER）。
* 第二項第二号の「速やかに解消される」、第三号の「金融庁長官が適当と認めるやむを得ない理由」、第三項第三号の
  「金融庁長官が必要と認める事項」は判断を要する事項であり、`status "open"` の入力とする。
* 第三項の承認申請書は実体（`«第十四条の三第三項の承認申請書»`）であり、銀行が同一人に対する信用の供与等に
  ついて提出した承認申請書をすべて挙げる。提出先（行政機関）と添付した書面はその申請書の事実、承認を受けようと
  するかと金融庁長官が必要と認める事項があるかは銀行と同一人の間の事実とする（状況
  `«第十四条の三第三項の事実»`。法第十三条の事実、金融庁長官等の事実、権限の委任の事実を拡張する。）。
* 承認申請書の提出義務は期限の定めがないので `.continuing` とする（施行規則第五条第一項と同じ。）。義務は銀行が
  負い、法第十三条第一項ただし書の承認の権限を行う行政機関（法第五十九条）に対して負う。提出先の金融庁長官等は
  施行規則第五条第一項の定義による。承認の権限の定数（`named% "銀行法第十三条第一項ただし書の承認"`）は法第十三条
  の移行版にないので本条で宣言する（法第十三条が宣言するときは同じ名による。）。

読み方: `«第十四条の三第二項の理由» w 当該銀行 債務者等` は、当該銀行の債務者等に対する信用の供与等について第二項
各号の理由があるかを問う。`«第十四条の三第三項の提出義務» w 銀行 同一人` は、銀行が同一人に対する信用の供与等に
ついて承認を受けようとするときの承認申請書の提出義務である。
-/

open Horei

namespace «銀行法施行規則»

instrument "357M50000040010" "357M50000040010_20260930_508M60000002086" "府省令" "銀行法施行規則"

/-! ## 事実 -/

/-- 第一項・第二項の判断に必要な、債務者等と当該銀行についての事実。 -/
@[provision "14_3", situation]
structure «第十四条の三の事実» extends «銀行法».«銀行の事実», «銀行法施行令».«第四条第九項の事実» where
  /-- 第一項: その者（債務者等）が電気事業法第二条第一項第八号に規定する一般送配電事業（自らが維持し、及び運用
  する送電用及び配電用の電気工作物によりその供給区域において託送供給及び電力量調整供給を行う事業等）を
  行つているか。 -/
  «電気事業法第二条第一項第八号の一般送配電事業を行つている» : Ref «民法».«人» → Bool
  /-- 第二項第一号: その者が預金保険法第六十一条第一項の認定（合併等についての適格性の認定）を受けたか。 -/
  «預金保険法第六十一条第一項の認定を受けた» : Ref «民法».«人» → Bool
  /-- 第二項第一号: その者が預金保険法第百二十六条の二十九第一項の認定（特定合併等についての特定適格性認定）を
  受けたか。 -/
  «預金保険法第百二十六条の二十九第一項の認定を受けた» : Ref «民法».«人» → Bool
  /-- 第二項第一号: その者が預金保険法第六十二条第一項のあつせん（合併等のあつせん）を受けたか。 -/
  «預金保険法第六十二条第一項のあつせんを受けた» : Ref «民法».«人» → Bool
  /-- 第二項第一号: その者が預金保険法第百二十六条の三十のあつせん（特定合併等のあつせん）を受けたか。 -/
  «預金保険法第百二十六条の三十のあつせんを受けた» : Ref «民法».«人» → Bool
  /-- 第二項第一号: その者が預金保険法第五十九条第二項に規定する合併等を行うか。 -/
  «預金保険法第五十九条第二項に規定する合併等を行う» : Ref «民法».«人» → Bool
  /-- 第二項第一号: その者が預金保険法第百二十六条の二十八第二項に規定する特定合併等を行うか。 -/
  «預金保険法第百二十六条の二十八第二項に規定する特定合併等を行う» : Ref «民法».«人» → Bool
  /-- 第二項第二号: その者（当該銀行）の資本金の減少により一時的に自己資本の額が減少するか。 -/
  «資本金の減少により一時的に自己資本の額が減少する» : Ref «民法».«人» → Bool
  /-- 第二項第二号括弧書: その者（当該銀行）について、増資等により信用供与等限度額を超えることとなる状態が
  速やかに解消されるか（判断を要する事項）。 -/
  «増資等により信用供与等限度額を超えることとなる状態が速やかに解消される» : Ref «民法».«人» → Bool
  /-- 第二項第三号: 当該銀行のその債務者等に対する信用の供与等について、その他金融庁長官が適当と認めるやむを
  得ない理由があるか（判断を要する事項）。 -/
  «その他金融庁長官が適当と認めるやむを得ない理由がある» :
    («銀行» : Ref «民法».«人») → («債務者等» : Ref «民法».«人») → Bool
attribute [provision "14_3/1", term "電気事業法（昭和三十九年法律第百七十号）第二条第一項第八号に規定する一般送配電事業" en "general electricity transmission and distribution business prescribed in Article 2(1)(viii) of the Electricity Business Act (Act No. 170 of 1964)"] «銀行法施行規則».«第十四条の三の事実».«電気事業法第二条第一項第八号の一般送配電事業を行つている»
attribute [provision "14_3/2/1", term "預金保険法第六十一条第一項" "の認定" en "certification under Article 61(1) of the Deposit Insurance Act"] «銀行法施行規則».«第十四条の三の事実».«預金保険法第六十一条第一項の認定を受けた»
attribute [provision "14_3/2/1", term "第百二十六条の二十九第一項の認定" en "certification under Article 126-29(1)"] «銀行法施行規則».«第十四条の三の事実».«預金保険法第百二十六条の二十九第一項の認定を受けた»
attribute [provision "14_3/2/1", term "同法第六十二条第一項" "のあつせん" en "mediation under Article 62(1) of that Act"] «銀行法施行規則».«第十四条の三の事実».«預金保険法第六十二条第一項のあつせんを受けた»
attribute [provision "14_3/2/1", term "第百二十六条の三十のあつせん" en "mediation under Article 126-30"] «銀行法施行規則».«第十四条の三の事実».«預金保険法第百二十六条の三十のあつせんを受けた»
attribute [provision "14_3/2/1", term "同法第五十九条第二項に規定する合併等" en "merger, etc. prescribed in Article 59(2) of that Act"] «銀行法施行規則».«第十四条の三の事実».«預金保険法第五十九条第二項に規定する合併等を行う»
attribute [provision "14_3/2/1", term "同法第百二十六条の二十八第二項に規定する特定合併等" en "specified merger, etc. prescribed in Article 126-28(2) of that Act"] «銀行法施行規則».«第十四条の三の事実».«預金保険法第百二十六条の二十八第二項に規定する特定合併等を行う»
attribute [provision "14_3/2/2", term "増資等により信用供与等限度額を超えることとなる状態が速やかに解消される" en "the state of exceeding the credit limit is promptly resolved by a capital increase, etc." status "open"] «銀行法施行規則».«第十四条の三の事実».«増資等により信用供与等限度額を超えることとなる状態が速やかに解消される»
attribute [provision "14_3/2/3", term "その他金融庁長官が適当と認めるやむを得ない理由がある" actor "金融庁長官" en "there is another unavoidable reason the Commissioner of the Financial Services Agency finds appropriate" status "open"] «銀行法施行規則».«第十四条の三の事実».«その他金融庁長官が適当と認めるやむを得ない理由がある»
attribute [provision "14_3/2/2", term "資本金の減少により一時的に自己資本の額が減少する" en "its equity capital is temporarily reduced by a reduction of its stated capital"] «銀行法施行規則».«第十四条の三の事実».«資本金の減少により一時的に自己資本の額が減少する»

/-! ## 第一項 国民経済上特に緊要な事業 -/

-- PLACEHOLDER 339AC0000000170:2/1/8 «電気事業法の一般送配電事業を行つている»
/-- 電気事業法第二条第一項第八号: 一般送配電事業を行つている（電気事業法が符号化されるまでは入力とする。）。 -/
@[provision "14_3/1", term "電気事業法（昭和三十九年法律第百七十号）第二条第一項第八号に規定する一般送配電事業"
    en "general electricity transmission and distribution business prescribed in Article 2(1)(viii) of the Electricity Business Act (Act No. 170 of 1964)"
    status "external"]
def «電気事業法の一般送配電事業を行つている» (w : «第十四条の三の事実») («債務者等» : Ref «民法».«人») : Prop :=
  w.«電気事業法第二条第一項第八号の一般送配電事業を行つている» «債務者等» = true

instance (w : «第十四条の三の事実») (p : Ref «民法».«人») :
    Decidable («電気事業法の一般送配電事業を行つている» w p) := by
  unfold «電気事業法の一般送配電事業を行つている»; infer_instance

/-- 第一項: 令第四条第九項第二号に規定する内閣府令で定める国民経済上特に緊要な事業は、電気事業法第二条第一項
第八号に規定する一般送配電事業とする（債務者等がその事業を行つている。）。 -/
@[provision "14_3/1", term "令第四条第九項第二号に規定する内閣府令で定める国民経済上特に緊要な事業は、電気事業法（昭和三十九年法律第百七十号）第二条第一項第八号に規定する一般送配電事業とする"
    en "the business of particular national economic urgency specified by Cabinet Office Order under Article 4(9)(ii) of the Order is the general electricity transmission and distribution business prescribed in Article 2(1)(viii) of the Electricity Business Act (Act No. 170 of 1964)",
  defines «銀行法施行令».«国民経済上特に緊要な事業を行つている債務者等»]
def «第十四条の三第一項の国民経済上特に緊要な事業を行つている» (w : «第十四条の三の事実»)
    («債務者等» : Ref «民法».«人») : Prop :=
  «電気事業法の一般送配電事業を行つている» w «債務者等»

instance (w : «第十四条の三の事実») (p : Ref «民法».«人») :
    Decidable («第十四条の三第一項の国民経済上特に緊要な事業を行つている» w p) := by
  unfold «第十四条の三第一項の国民経済上特に緊要な事業を行つている»; infer_instance

/-! ## 第二項 令第四条第九項第四号の理由 -/

-- PLACEHOLDER 346AC0000000034:61/1 «預金保険法第六十一条第一項の認定を受けている»
/-- 預金保険法第六十一条第一項: 合併等について内閣総理大臣の認定を受けている（未符号化のため入力とする。）。 -/
@[provision "14_3/2/1", term "預金保険法第六十一条第一項" "の認定" en "certification under Article 61(1) of the Deposit Insurance Act"
    status "external"]
def «預金保険法第六十一条第一項の認定を受けている» (w : «第十四条の三の事実») («銀行» : Ref «民法».«人») : Prop :=
  w.«預金保険法第六十一条第一項の認定を受けた» «銀行» = true

instance (w : «第十四条の三の事実») (p : Ref «民法».«人») :
    Decidable («預金保険法第六十一条第一項の認定を受けている» w p) := by
  unfold «預金保険法第六十一条第一項の認定を受けている»; infer_instance

-- PLACEHOLDER 346AC0000000034:126_29/1 «預金保険法第百二十六条の二十九第一項の認定を受けている»
/-- 預金保険法第百二十六条の二十九第一項: 特定合併等について内閣総理大臣の認定を受けている（未符号化のため
入力とする。）。 -/
@[provision "14_3/2/1", term "第百二十六条の二十九第一項の認定"
    en "certification under Article 126-29(1) (of the Deposit Insurance Act)" status "external"]
def «預金保険法第百二十六条の二十九第一項の認定を受けている» (w : «第十四条の三の事実»)
    («銀行» : Ref «民法».«人») : Prop :=
  w.«預金保険法第百二十六条の二十九第一項の認定を受けた» «銀行» = true

instance (w : «第十四条の三の事実») (p : Ref «民法».«人») :
    Decidable («預金保険法第百二十六条の二十九第一項の認定を受けている» w p) := by
  unfold «預金保険法第百二十六条の二十九第一項の認定を受けている»; infer_instance

-- PLACEHOLDER 346AC0000000034:62/1 «預金保険法第六十二条第一項のあつせんを受けている»
/-- 預金保険法第六十二条第一項: 内閣総理大臣の合併等のあつせんを受けている（未符号化のため入力とする。）。 -/
@[provision "14_3/2/1", term "同法第六十二条第一項" "のあつせん"
    en "mediation under Article 62(1) of that Act (the Deposit Insurance Act)" status "external"]
def «預金保険法第六十二条第一項のあつせんを受けている» (w : «第十四条の三の事実») («銀行» : Ref «民法».«人») :
    Prop :=
  w.«預金保険法第六十二条第一項のあつせんを受けた» «銀行» = true

instance (w : «第十四条の三の事実») (p : Ref «民法».«人») :
    Decidable («預金保険法第六十二条第一項のあつせんを受けている» w p) := by
  unfold «預金保険法第六十二条第一項のあつせんを受けている»; infer_instance

-- PLACEHOLDER 346AC0000000034:126_30 «預金保険法第百二十六条の三十のあつせんを受けている»
/-- 預金保険法第百二十六条の三十: 内閣総理大臣の特定合併等のあつせんを受けている（未符号化のため入力と
する。）。 -/
@[provision "14_3/2/1", term "第百二十六条の三十のあつせん"
    en "mediation under Article 126-30 (of the Deposit Insurance Act)" status "external"]
def «預金保険法第百二十六条の三十のあつせんを受けている» (w : «第十四条の三の事実») («銀行» : Ref «民法».«人») :
    Prop :=
  w.«預金保険法第百二十六条の三十のあつせんを受けた» «銀行» = true

instance (w : «第十四条の三の事実») (p : Ref «民法».«人») :
    Decidable («預金保険法第百二十六条の三十のあつせんを受けている» w p) := by
  unfold «預金保険法第百二十六条の三十のあつせんを受けている»; infer_instance

-- PLACEHOLDER 346AC0000000034:59/2 «預金保険法第五十九条第二項の合併等を行う»
/-- 預金保険法第五十九条第二項: 同項に規定する合併等を行う（未符号化のため入力とする。）。 -/
@[provision "14_3/2/1", term "同法第五十九条第二項に規定する合併等" en "merger, etc. prescribed in Article 59(2) of that Act (the Deposit Insurance Act)" status "external"]
def «預金保険法第五十九条第二項の合併等を行う» (w : «第十四条の三の事実») («銀行» : Ref «民法».«人») : Prop :=
  w.«預金保険法第五十九条第二項に規定する合併等を行う» «銀行» = true

instance (w : «第十四条の三の事実») (p : Ref «民法».«人») :
    Decidable («預金保険法第五十九条第二項の合併等を行う» w p) := by
  unfold «預金保険法第五十九条第二項の合併等を行う»; infer_instance

-- PLACEHOLDER 346AC0000000034:126_28/2 «預金保険法第百二十六条の二十八第二項の特定合併等を行う»
/-- 預金保険法第百二十六条の二十八第二項: 同項に規定する特定合併等を行う（未符号化のため入力とする。）。 -/
@[provision "14_3/2/1", term "同法第百二十六条の二十八第二項に規定する特定合併等"
    en "specified merger, etc. prescribed in Article 126-28(2) of that Act (the Deposit Insurance Act)"
    status "external"]
def «預金保険法第百二十六条の二十八第二項の特定合併等を行う» (w : «第十四条の三の事実»)
    («銀行» : Ref «民法».«人») : Prop :=
  w.«預金保険法第百二十六条の二十八第二項に規定する特定合併等を行う» «銀行» = true

instance (w : «第十四条の三の事実») (p : Ref «民法».«人») :
    Decidable («預金保険法第百二十六条の二十八第二項の特定合併等を行う» w p) := by
  unfold «預金保険法第百二十六条の二十八第二項の特定合併等を行う»; infer_instance

/-- 第二項第一号: 当該銀行が預金保険法第六十一条第一項若しくは第百二十六条の二十九第一項の認定又は同法
第六十二条第一項若しくは第百二十六条の三十のあつせんを受け、同法第五十九条第二項に規定する合併等又は同法
第百二十六条の二十八第二項に規定する特定合併等を行うこと。 -/
@[provision "14_3/2/1", term "当該銀行が預金保険法第六十一条第一項若しくは第百二十六条の二十九第一項の認定又は同法第六十二条第一項若しくは第百二十六条の三十のあつせんを受け、同法第五十九条第二項に規定する合併等又は同法第百二十六条の二十八第二項に規定する特定合併等を行うこと" en "the bank receives a certification under Article 61(1) or 126-29(1) of the Deposit Insurance Act or a mediation under Article 62(1) or 126-30 of that Act and carries out a merger, etc. prescribed in Article 59(2) of that Act or a specified merger, etc. prescribed in Article 126-28(2) of that Act"]
def «第十四条の三第二項第一号の理由» (w : «第十四条の三の事実») («当該銀行» : Ref «民法».«人») : Prop :=
  «銀行法».«銀行» w.«to銀行の事実» «当該銀行» ∧
  («預金保険法第六十一条第一項の認定を受けている» w «当該銀行» ∨
    «預金保険法第百二十六条の二十九第一項の認定を受けている» w «当該銀行» ∨
    «預金保険法第六十二条第一項のあつせんを受けている» w «当該銀行» ∨
    «預金保険法第百二十六条の三十のあつせんを受けている» w «当該銀行») ∧
  («預金保険法第五十九条第二項の合併等を行う» w «当該銀行» ∨
    «預金保険法第百二十六条の二十八第二項の特定合併等を行う» w «当該銀行»)

instance (w : «第十四条の三の事実») (b : Ref «民法».«人») :
    Decidable («第十四条の三第二項第一号の理由» w b) := by
  unfold «第十四条の三第二項第一号の理由»; infer_instance

/-- 第二項第二号括弧書: 増資等により信用供与等限度額を超えることとなる状態が速やかに解消される（判断を要する
事項）。 -/
@[provision "14_3/2/2", term "増資等により信用供与等限度額を超えることとなる状態が速やかに解消される" en "the state of exceeding the credit limit is promptly resolved by a capital increase, etc." status "open"]
def «第十四条の三_限度額を超える状態が速やかに解消される» (w : «第十四条の三の事実»)
    («当該銀行» : Ref «民法».«人») : Prop :=
  w.«増資等により信用供与等限度額を超えることとなる状態が速やかに解消される» «当該銀行» = true

instance (w : «第十四条の三の事実») (b : Ref «民法».«人») :
    Decidable («第十四条の三_限度額を超える状態が速やかに解消される» w b) := by
  unfold «第十四条の三_限度額を超える状態が速やかに解消される»; infer_instance

/-- 第二項第二号: 当該銀行の資本金の減少により一時的に自己資本の額が減少すること（増資等により信用供与等
限度額を超えることとなる状態が速やかに解消される場合に限る。）。 -/
@[provision "14_3/2/2", term "当該銀行の資本金の減少により一時的に自己資本の額が減少すること（増資等により信用供与等限度額を超えることとなる状態が速やかに解消される場合に限る" en "the bank's equity capital is temporarily reduced by a reduction of its stated capital (limited to cases where the state of exceeding the credit limit is promptly resolved by a capital increase, etc.)"]
def «第十四条の三第二項第二号の理由» (w : «第十四条の三の事実») («当該銀行» : Ref «民法».«人») : Prop :=
  «銀行法».«銀行» w.«to銀行の事実» «当該銀行» ∧
  w.«資本金の減少により一時的に自己資本の額が減少する» «当該銀行» = true ∧
  «第十四条の三_限度額を超える状態が速やかに解消される» w «当該銀行»

instance (w : «第十四条の三の事実») (b : Ref «民法».«人») :
    Decidable («第十四条の三第二項第二号の理由» w b) := by
  unfold «第十四条の三第二項第二号の理由»; infer_instance

/-- 第二項第三号: その他金融庁長官が適当と認めるやむを得ない理由があること（当該銀行のその債務者等に対する
信用の供与等について。判断を要する事項）。 -/
@[provision "14_3/2/3", term "その他金融庁長官が適当と認めるやむを得ない理由があること" actor "金融庁長官"
    en "there is another unavoidable reason the Commissioner of the Financial Services Agency finds appropriate" status "open"]
def «第十四条の三第二項第三号の理由» (w : «第十四条の三の事実») («当該銀行» «債務者等» : Ref «民法».«人») :
    Prop :=
  w.«その他金融庁長官が適当と認めるやむを得ない理由がある» «当該銀行» «債務者等» = true

instance (w : «第十四条の三の事実») (b d : Ref «民法».«人») :
    Decidable («第十四条の三第二項第三号の理由» w b d) := by
  unfold «第十四条の三第二項第三号の理由»; infer_instance

/-- 第二項: 令第四条第九項第四号に規定する内閣府令で定める理由は、次に掲げる理由とする（当該銀行の債務者等に
対する信用の供与等について）。 -/
@[provision "14_3/2", term "令第四条第九項第四号に規定する内閣府令で定める理由は、次に掲げる理由とする"
    en "the reasons specified by Cabinet Office Order under Article 4(9)(iv) of the Order are the following",
  defines «銀行法施行令».«第九項第四号の理由»]
def «第十四条の三第二項の理由» (w : «第十四条の三の事実») («当該銀行» «債務者等» : Ref «民法».«人») : Prop :=
  «第十四条の三第二項第一号の理由» w «当該銀行» ∨ «第十四条の三第二項第二号の理由» w «当該銀行» ∨
  «第十四条の三第二項第三号の理由» w «当該銀行» «債務者等»

instance (w : «第十四条の三の事実») (b d : Ref «民法».«人») :
    Decidable («第十四条の三第二項の理由» w b d) := by
  unfold «第十四条の三第二項の理由»; infer_instance

/-! ## 第三項 承認の申請 -/

/-- 第三項: 内閣総理大臣が、同一人に対する信用の供与等の額が信用供与等限度額を超えることを承認する権限
（法第十三条第一項ただし書。第五十九条により、権限を行う行政機関が承認する。）。 -/
@[provision "14_3/3", term "信用供与等限度額を超えることの承認"
    en "approval of exceeding the credit limit"]
def «第十三条第一項ただし書の承認の権限» : Ref «銀行法».«権限» := named% "銀行法第十三条第一項ただし書の承認"

/-- 第三項各号: 承認申請書に添付する書面の種類。 -/
@[provision "14_3/3", term "次に掲げる書面" en "the following documents"]
inductive «信用供与等限度額超過の承認申請の添付書面» where
  /-- 第一号: 理由書。 -/
  | «理由書»
  /-- 第二号: 信用の供与等を受ける者の資金計画を記載した書面。 -/
  | «信用の供与等を受ける者の資金計画を記載した書面»
  /-- 第三号: その他金融庁長官が必要と認める事項を記載した書面。 -/
  | «金融庁長官が必要と認める事項を記載した書面»
  deriving Repr, DecidableEq
attribute [provision "14_3/3/1", term "理由書" en "statement of reasons"] «銀行法施行規則».«信用供与等限度額超過の承認申請の添付書面».«理由書»
attribute [provision "14_3/3/2", term "信用の供与等を受ける者の資金計画を記載した書面" en "a document stating the financing plan of the recipient of the credit extension, etc."] «銀行法施行規則».«信用供与等限度額超過の承認申請の添付書面».«信用の供与等を受ける者の資金計画を記載した書面»
attribute [provision "14_3/3/3", term "その他金融庁長官が必要と認める事項を記載した書面" en "a document stating other matters the Commissioner of the Financial Services Agency finds necessary"] «銀行法施行規則».«信用供与等限度額超過の承認申請の添付書面».«金融庁長官が必要と認める事項を記載した書面»

/-- 第三項: 法第十三条第一項ただし書の承認を受けるために提出した一の承認申請書。 -/
@[provision "14_3/3", term "承認申請書" en "application for approval", entity]
structure «第十四条の三第三項の承認申請書» where
  deriving Repr, DecidableEq

/-- 第三項: 法第十三条第一項ただし書の承認の申請に関する事実。法第十三条の事実、金融庁長官等の事実、権限の
委任の事実を拡張する。 -/
@[provision "14_3/3", situation]
structure «第十四条の三第三項の事実» extends «銀行法».«第十三条の事実», «金融庁長官等の事実»,
    «銀行法».«権限の委任の事実» where
  /-- その銀行が、その同一人に対する信用の供与等の額が信用供与等限度額を超えることについて、法第十三条第一項
  ただし書の承認を受けようとするか。 -/
  «信用供与等限度額を超えることの承認を受けようとする» :
    («銀行» : Ref «民法».«人») → («同一人» : Ref «民法».«人») → Bool
  /-- その銀行がその同一人に対する信用の供与等について提出した承認申請書（すべてを挙げる。）。 -/
  «信用供与等限度額超過の承認申請書» :
    («銀行» : Ref «民法».«人») → («同一人» : Ref «民法».«人») → List (Ref «第十四条の三第三項の承認申請書»)
  /-- その承認申請書を提出した先の行政機関。 -/
  «信用供与等限度額超過の承認申請書を提出した先» :
    Ref «第十四条の三第三項の承認申請書» → Ref «国家行政組織法».«行政機関»
  /-- その承認申請書に添付した書面。 -/
  «信用供与等限度額超過の承認申請書に添付した書面» :
    Ref «第十四条の三第三項の承認申請書» → List «信用供与等限度額超過の承認申請の添付書面»
  /-- 第三号: その銀行のその同一人に対する信用の供与等の承認の申請について、金融庁長官が記載を必要と認める
  事項があるか（判断を要する事項）。 -/
  «信用供与等限度額超過の承認申請について金融庁長官が必要と認める事項がある» :
    («銀行» : Ref «民法».«人») → («同一人» : Ref «民法».«人») → Bool
attribute [provision "14_3/3", term "信用供与等限度額を超えることの承認を受けようとする" en "seeks approval for the credit extension to exceed the credit limit"] «銀行法施行規則».«第十四条の三第三項の事実».«信用供与等限度額を超えることの承認を受けようとする»
attribute [provision "14_3/3", term "承認申請書" en "application for approval submitted"] «銀行法施行規則».«第十四条の三第三項の事実».«信用供与等限度額超過の承認申請書»
attribute [provision "14_3/3", term "金融庁長官等に提出" en "submits to the Commissioner of the Financial Services Agency, etc. (recipient)"] «銀行法施行規則».«第十四条の三第三項の事実».«信用供与等限度額超過の承認申請書を提出した先»
attribute [provision "14_3/3", term "承認申請書に次に掲げる書面を添付" en "attaches the following documents to the application for approval"] «銀行法施行規則».«第十四条の三第三項の事実».«信用供与等限度額超過の承認申請書に添付した書面»
attribute [provision "14_3/3/3", term "金融庁長官が必要と認める事項" actor "金融庁長官" en "matters the Commissioner of the Financial Services Agency finds necessary" status "open"] «銀行法施行規則».«第十四条の三第三項の事実».«信用供与等限度額超過の承認申請について金融庁長官が必要と認める事項がある»

/-- 第三項: 銀行が、法第十三条第一項ただし書の規定による同一人に対する信用の供与等の額が同項本文に規定する
信用供与等限度額を超えることの承認を受けようとする（ただし書の原因又はやむを得ない理由のある場合に限る。）。 -/
@[provision "14_3/3", term "銀行は、法第十三条第一項ただし書の規定による同一人に対する信用の供与等の額が同項本文に規定する信用供与等限度額を超えることの承認を受けようとする" en "a bank seeks approval under the proviso to Article 13(1) of the Act for the amount of credit extension, etc. to the same person to exceed the credit limit prescribed in the main clause of that paragraph"]
def «第十四条の三第三項の申請者» (w : «第十四条の三第三項の事実») («銀行» «同一人» : Ref «民法».«人») : Prop :=
  «銀行法».«銀行» w.«to銀行の事実» «銀行» ∧
  w.«信用供与等限度額を超えることの承認を受けようとする» «銀行» «同一人» = true

instance (w : «第十四条の三第三項の事実») (b s : Ref «民法».«人») :
    Decidable («第十四条の三第三項の申請者» w b s) := by
  unfold «第十四条の三第三項の申請者»; infer_instance

/-- 第三項第三号: 金融庁長官が必要と認める事項（判断を要する事項）。 -/
@[provision "14_3/3/3", term "金融庁長官が必要と認める事項" actor "金融庁長官"
    en "matters the Commissioner finds necessary" status "open"]
def «第十四条の三第三項第三号の必要と認める事項がある» (w : «第十四条の三第三項の事実»)
    («銀行» «同一人» : Ref «民法».«人») : Prop :=
  w.«信用供与等限度額超過の承認申請について金融庁長官が必要と認める事項がある» «銀行» «同一人» = true

instance (w : «第十四条の三第三項の事実») (b s : Ref «民法».«人») :
    Decidable («第十四条の三第三項第三号の必要と認める事項がある» w b s) := by
  unfold «第十四条の三第三項第三号の必要と認める事項がある»; infer_instance

/-- 第三項各号: 銀行のその同一人に対する承認の申請について、承認申請書に添付した書面に、各号に掲げる書面（理由書、
信用の供与等を受ける者の資金計画を記載した書面、金融庁長官が必要と認める事項（第三号。その申請についての事実）がある
ときはそれを記載した書面）がすべて含まれる。これを準用する規定（第三十四条の十五第六項）からも用いる。 -/
@[provision "14_3/3", term "承認申請書に次に掲げる書面を添付" en "attaches the following documents to the application for approval"]
def «第十四条の三第三項各号の書面が含まれる» (w : «第十四条の三第三項の事実») («銀行» «同一人» : Ref «民法».«人»)
    («承認申請書» : Ref «第十四条の三第三項の承認申請書») : Prop :=
  .«理由書» ∈ w.«信用供与等限度額超過の承認申請書に添付した書面» «承認申請書» ∧
  .«信用の供与等を受ける者の資金計画を記載した書面» ∈ w.«信用供与等限度額超過の承認申請書に添付した書面» «承認申請書» ∧
  («第十四条の三第三項第三号の必要と認める事項がある» w «銀行» «同一人» →
    .«金融庁長官が必要と認める事項を記載した書面» ∈ w.«信用供与等限度額超過の承認申請書に添付した書面» «承認申請書»)

instance (w : «第十四条の三第三項の事実») (b s : Ref «民法».«人») (a : Ref «第十四条の三第三項の承認申請書») :
    Decidable («第十四条の三第三項各号の書面が含まれる» w b s a) := by
  unfold «第十四条の三第三項各号の書面が含まれる»; infer_instance

/-- 第三項: 銀行は、法第十三条第一項ただし書の承認を受けようとするときは、承認申請書に各号の書面を添付して
金融庁長官等に提出しなければならない。期限の定めはない。銀行が、その承認の権限を行う行政機関（法第五十九条）に
対して負う。 -/
@[provision "14_3/3", term "銀行は、法第十三条第一項ただし書の規定による同一人に対する信用の供与等の額が同項本文に規定する信用供与等限度額を超えることの承認を受けようとするときは、承認申請書に次に掲げる書面を添付して金融庁長官等に提出しなければならない" en "a bank seeking approval for the credit extension, etc. to the same person to exceed the credit limit must submit an application for approval with the following documents attached to the Commissioner of the Financial Services Agency, etc."]
def «第十四条の三第三項の提出義務» (w : «第十四条の三第三項の事実») («銀行» «同一人» : Ref «民法».«人») :
    Option (Duty «民法».«人» «国家行政組織法».«行政機関») :=
  if «第十四条の三第三項の申請者» w «銀行» «同一人» then
    some { obligor := .person «銀行»
           owedTo := .organ («銀行法».«権限を行う行政機関» w.«to権限の委任の事実»
             «第十三条第一項ただし書の承認の権限» «銀行»)
           deadline := .continuing }
  else none

/-- 第三項の義務を満たす: 各号の書面を添付した承認申請書を金融庁長官等に提出した（義務が生じない場合を
含む。）。 -/
@[provision "14_3/3"]
def «第十四条の三第三項の提出義務を満たす» (w : «第十四条の三第三項の事実») («銀行» «同一人» : Ref «民法».«人») :
    Prop :=
  ∀ _d ∈ («第十四条の三第三項の提出義務» w «銀行» «同一人»).toList,
    ∃ a ∈ w.«信用供与等限度額超過の承認申請書» «銀行» «同一人»,
      «金融庁長官等» w.«to金融庁長官等の事実» (w.«信用供与等限度額超過の承認申請書を提出した先» a) ∧
      «第十四条の三第三項各号の書面が含まれる» w «銀行» «同一人» a

instance (w : «第十四条の三第三項の事実») (b s : Ref «民法».«人») :
    Decidable («第十四条の三第三項の提出義務を満たす» w b s) := by
  unfold «第十四条の三第三項の提出義務を満たす»; infer_instance

end «銀行法施行規則»
