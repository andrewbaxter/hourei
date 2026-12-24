import Horei
import Law.L129AC0000000089.Persons
import Law.L129AC0000000089.Art141
import Law.L140AC0000000045.Sentences
import Law.L416AC0000000075.Bankruptcy
import Law.L323AC0000000120.Organs
import Law.L336AC0000000159.Art11
import Law.L336AC0000000159.Art48

/-!
# 割賦販売法 第十五条（許可の基準） — 許可をしてはならない場合（第一項各号）、資産・負債の計算、不許可の通知

関係による符号化（`Horei.Relation`）。

* 第一項各号の事由は、判断の日（`«日»`）、第二号の政令で定める金額（誰についての事実でもないので規則の
  引数 `«資本金又は出資の額について政令で定める金額»`）、状況 `«第十五条の事実»` とその者
  （`Ref «民法».«人»`）についての述語とする。許可の申請をした者にも許可割賦販売業者にも同じ述語を用いる
  （第二十条第一項、第二十三条第一項第一号が同じ号を用いる。）。参照符号化の `«状況»`（`«前払式割賦販売業者»`
  の記録と法人としての事実の記録の組）と `«役員»`（`party` の記録）は廃し、その者とその者の事実になった。
* `«第十五条の事実»` は第十一条の `«前払式割賦販売の事実»`（人の事実を含む。）、刑法の `«刑の事実»`、
  破産法の `«破産の事実»` を拡張し、法人についての事実（資本金又は出資の額、政令で定めるところにより計算した
  資産・負債の合計額、財産的基礎、前払式割賦販売契約約款、受けた許可の取消し）を人ごとに置く。これらは
  法人である場合に限り問う（`«民法».«法人»` で限定する。）。第一号（法人でない者）は `«民法».«法人»` による。
* 前払式割賦販売契約約款は実体（`«前払式割賦販売契約約款»`）とし、その内容が基準に適合するかはその約款の
  事実とする（第十九条第三項が変更後の約款に同じ基準を当てる。）。
* 第六号・第八号ハの許可の取消し（第二十三条第一項又は第二項によるもの）は実体
  （`«第二十三条の規定による許可の取消し»`）であり、その日は取消しの事実、受けたことは人の事実である。
  第二十三条は本条を import するので本条からは同条の処分の定義を呼べない（循環する。）。同条の移行では
  この実体を用いること。
* 処せられた刑（第七号・第八号ロ）は刑法のプレースホルダー（`Law.L140AC0000000045.Sentences`）の共通の事実
  （`«処せられた刑»`、`«刑の種類»`、`«刑の執行を終わり又は執行を受けることがなくなつた日»`、`«違反した規定»`）
  による。法人の刑（第七号）と役員の刑（第八号ロ）は同じ事実を問う。「この法律の規定により」は、違反した
  規定の属する法令がこの法律（`«この法律»`、`named% "割賦販売法"`）であること。参照符号化の刑の種類の
  列挙型（拘禁刑以上・この法律の罰金・その他）と執行の状況の列挙型は廃した。
* 第八号イは破産法のプレースホルダー（`Law.L416AC0000000075.Bankruptcy`）の
  `«破産手続開始の決定を受けて復権を得ない者»`（判断の日における）による（本号は外国の法令上同様に取り扱われて
  いる者を含めない。）。参照符号化は銀行法の `«自然人»` の記録を問うていた。
* 第八号の役員は、状況の人（`«この状況の人»`）のうち、その法人で役員の地位（`«就いている地位»`）に就いている
  者である（`«第十五条_役員である»`）。第二章は「役員」を定義しない（第三十二条第一項第四号、第三十五条の三の
  二十六第一項第五号の定義は第二章に及ばない。）ので、通常の意味（業務を執行する社員、取締役、執行役、
  会計参与、監査役、理事、監事又はこれらに準ずる者）による。
* 第三項の申請は第十一条の実体 `«第十一条».«許可の申請»` であり、申請者との関係は同条の
  `«提出した許可の申請»`、処分があつた日は同条の `«許可又は不許可の処分があつた日»` による。処分が許可か
  不許可かと通知についての事実は `«第十五条の申請の事実»` に申請の事実として置く。
* 第三項の通知の義務は、第十一条の許可の権限（`«第十一条の許可の権限»`、`named% "割賦販売法第十一条の許可"`。
  第十一条の移行がこの定数を置いていないので本条で置く。）を行使する行政機関（第四十八条の
  `«第四十八条_行使者»`）が申請者に対して負う（`.withoutDelay`）。

読み方の判断:
* 「刑に処せられ、その刑の執行を終わり、又は執行を受けることがなくなつた日から二年を経過しない」は、
  刑の執行を終わつていない者（執行中、執行猶予中の者を含む。）を含むと読む（その日がまだ（none）であれば
  該当する。）。執行猶予期間を経過して刑の言渡しが効力を失つた刑は処せられた刑として入力しない。
  拘禁刑以上の刑は日本の法令による刑に限る（外国の法令による刑を含めない。）。
* 第八号ハの「その処分のあつた日前三十日以内にその許可割賦販売業者の役員であつた」は、その者と取消しの間の
  事実（`Bool`）として問う。取り消された者は状況の人のうちから探す（取消しの後は許可割賦販売業者でないので、許可割賦販売業者であることは問わない。）。
* 第二項は、第三号の資産の合計額と負債の合計額の組（`«政令で定めるところにより計算した資産の合計額及び負債の合計額»`）
  を定め、第三号はその組による。
* 第三号の「百分の九十に相当する額に満たない」は 10 ×（資産の合計額 − 負債の合計額）< 9 × 資本金
  （整数で計算。負債が資産を超えるときは負の額。）。
* 第二項（資産・負債の合計額は政令で定めるところにより計算しなければならない）は計算の方法を政令に
  委ねる規定であり、人に義務を課すものではない。資産・負債の合計額を政令（割賦販売法施行令）で
  定めるところにより計算した額を入力とする委任事項の定義とする。
* 第一項の「該当すると認めるとき」は大臣の認定であるが、各号は事実から判断する。第四号の財産的基礎は
  判断を要する事項（`status "open"`）、第二号の政令で定める金額・第五号の基準は委任事項。第一項の禁止に
  違反するかは、許可をした日に申請者が各号のいずれかに該当することによる。
* 第三項の「理由を示して」は通知に理由を付したかの入力。
* 参照符号化の `lint: allow duplicate-field`・`field-is-defined`（第二十三条、第二十八条、第三十五条の十七の五、
  銀行法第五十二条の六十二との区別。役員の一覧）は、それらが移行されていないか、役員の一覧を置かないので
  削除した。
-/

open Horei

namespace «割賦販売法»

instrument "336AC0000000159" "336AC0000000159_20250601_504AC0000000068" "法律" "割賦販売法"

/-- 第一項第八号ハ: 第十一条の許可を受けた者（以下「許可割賦販売業者」という。）。 -/
@[provision "15/1/8/3", term "第十一条の許可を受けた者（以下「許可割賦販売業者」という" en "permitted installment sale business operator"]
def «許可割賦販売業者» (w : «前払式割賦販売の事実») («許可割賦販売業者» : Ref «民法».«人») : Prop :=
  «第十一条の許可を受けた者» w «許可割賦販売業者»

instance (w : «前払式割賦販売の事実») (p : Ref «民法».«人») : Decidable («許可割賦販売業者» w p) := by
  unfold «許可割賦販売業者»; infer_instance

/-- 第一項第七号: この法律（割賦販売法）。 -/
@[provision "15/1/7", term "この法律" en "this Act"]
def «この法律» : Ref «刑法».«法令» := named% "割賦販売法"

/-- 第十一条の許可（経済産業大臣の権限。第十五条第一項は許可をしてはならない場合を、第三項は不許可の通知を
定める。）。第十一条の移行がこの定数を置いていないので本条で置く。 -/
@[provision "11/1", term "経済産業大臣の許可" en "permission of the Minister of Economy, Trade and Industry"]
def «第十一条の許可の権限» : Ref «第四十八条の権限» := named% "割賦販売法第十一条の許可"

namespace «第十五条»

/-! ## 事実 -/

/-- 前払式割賦販売契約約款（一の約款）。 -/
@[provision "15/1/5", term "前払式割賦販売契約約款" en "prepaid installment sale contract terms", entity]
structure «前払式割賦販売契約約款» where
  deriving Repr, DecidableEq

/-- 第二十三条第一項又は第二項の規定による一の許可の取消し。 -/
@[provision "15/1/6", term "取消し" en "revocation", entity]
structure «第二十三条の規定による許可の取消し» where
  deriving Repr, DecidableEq

/-- 第一項各号の判断に必要な、許可の申請をした者又は許可割賦販売業者とその役員等に関する事実（人ごと、約款
ごと、許可の取消しごと）。刑と破産は刑法・破産法のプレースホルダーの事実による。 -/
@[provision "15/1", situation]
structure «第十五条の事実» extends «前払式割賦販売の事実», «刑法».«刑の事実», «破産法».«破産の事実» where
  /-- 第二号・第三号: その法人の資本金又は出資の額（円）。 -/
  «資本金又は出資の額» : Ref «民法».«人» → Nat
  /-- 第三号・第二項: 政令（割賦販売法施行令）で定めるところにより計算したその法人の資産の合計額（円）。 -/
  «政令で定めるところにより計算した資産の合計額» : Ref «民法».«人» → Nat
  /-- 第三号・第二項: 政令（割賦販売法施行令）で定めるところにより計算したその法人の負債の合計額（円）。 -/
  «政令で定めるところにより計算した負債の合計額» : Ref «民法».«人» → Nat
  /-- 第四号: その法人がその行おうとする前払式割賦販売に係る業務を健全に遂行するに足りる財産的基礎を
  有しないか（判断を要する事項）。 -/
  «業務を健全に遂行するに足りる財産的基礎を有しない» : Ref «民法».«人» → Bool
  /-- 第五号: その法人の前払式割賦販売契約約款。 -/
  «その者の前払式割賦販売契約約款» : Ref «民法».«人» → Ref «前払式割賦販売契約約款»
  /-- 第五号: その約款の内容が経済産業省令・内閣府令で定める基準に適合しないか（委任事項）。 -/
  «内容が経済産業省令内閣府令で定める基準に適合しない» : Ref «前払式割賦販売契約約款» → Bool
  /-- 第六号・第八号ハ: その者が第二十三条第一項又は第二項の規定により受けた許可の取消し（すべて）。 -/
  «受けた許可の取消し» : Ref «民法».«人» → List (Ref «第二十三条の規定による許可の取消し»)
  /-- 第六号・第八号ハ: その取消しの日（処分のあつた日）。 -/
  «取消しの日» : Ref «第二十三条の規定による許可の取消し» → Date
  /-- 第八号ハ: その者が、その取消しの処分のあつた日前三十日以内にその取消しを受けた許可割賦販売業者の役員で
  あつたか。 -/
  «処分のあつた日前三十日以内にその許可割賦販売業者の役員であつた» :
    («役員であつた者» : Ref «民法».«人») →
    («許可の取消し» : Ref «第二十三条の規定による許可の取消し») → Bool
attribute [provision "15/1/2", term "資本金又は出資の額" en "amount of stated capital or contributions"] «割賦販売法».«第十五条».«第十五条の事実».«資本金又は出資の額»
attribute [provision "15/1/5", term "前払式割賦販売契約約款" en "the person's prepaid installment sale contract terms"] «割賦販売法».«第十五条».«第十五条の事実».«その者の前払式割賦販売契約約款»
attribute [provision "15/1/3", term "資産の合計額" en "total assets"] «割賦販売法».«第十五条».«第十五条の事実».«政令で定めるところにより計算した資産の合計額»
attribute [provision "15/1/3", term "負債の合計額" en "total liabilities"] «割賦販売法».«第十五条».«第十五条の事実».«政令で定めるところにより計算した負債の合計額»
attribute [provision "15/1/4", term "業務を健全に遂行するに足りる財産的基礎を有しない" en "does not have a sufficient financial basis to carry out the business soundly"] «割賦販売法».«第十五条».«第十五条の事実».«業務を健全に遂行するに足りる財産的基礎を有しない»
attribute [provision "15/1/5", term "内容が経済産業省令・内閣府令で定める基準に適合しない" en "the content does not conform to the standards specified by Order of the Ministry of Economy, Trade and Industry and Cabinet Office Order"] «割賦販売法».«第十五条».«第十五条の事実».«内容が経済産業省令内閣府令で定める基準に適合しない»
attribute [provision "15/1/6", term "第二十三条第一項又は第二項の規定により許可を取り消され" en "had the permission revoked under Article 23(1) or (2)"] «割賦販売法».«第十五条».«第十五条の事実».«受けた許可の取消し»
attribute [provision "15/1/6", term "取消しの日" en "date of the revocation"] «割賦販売法».«第十五条».«第十五条の事実».«取消しの日»
attribute [provision "15/1/8/3", term "その処分のあつた日前三十日以内にその許可割賦販売業者の役員であつた" en "was an officer of that permitted installment sale business operator within thirty days before the date of the disposition"] «割賦販売法».«第十五条».«第十五条の事実».«処分のあつた日前三十日以内にその許可割賦販売業者の役員であつた»

/-! ## 委任事項・判断を要する事項 -/

/-- 第二号: 資本金又は出資の額が購入者の利益を保護するため必要かつ適当であると認められる金額で
政令で定めるもの（割賦販売法施行令が定める。誰についての事実でもないので規則の引数とする。）。 -/
@[provision "15/1/2", term "購入者の利益を保護するため必要かつ適当であると認められる金額で政令で定めるもの" en "amount specified by Cabinet Order as necessary and appropriate for protecting purchasers' interests" status "delegated"]
def «政令で定める金額» («資本金又は出資の額について政令で定める金額» : Nat) : Nat :=
  «資本金又は出資の額について政令で定める金額»

/-- 第二項: 前項第三号の資産の合計額は、政令で定めるところにより計算しなければならない。 -/
@[provision "15/2", term "資産の合計額" en "total assets" status "delegated"]
def «資産の合計額» (w : «第十五条の事実») («法人» : Ref «民法».«人») : Nat :=
  w.«政令で定めるところにより計算した資産の合計額» «法人»

/-- 第二項: 前項第三号の負債の合計額は、政令で定めるところにより計算しなければならない。 -/
@[provision "15/2", term "負債の合計額" en "total liabilities" status "delegated"]
def «負債の合計額» (w : «第十五条の事実») («法人» : Ref «民法».«人») : Nat :=
  w.«政令で定めるところにより計算した負債の合計額» «法人»

/-- 第二項: 前項第三号の資産の合計額及び負債の合計額は、政令で定めるところにより計算しなければならない
（資産の合計額と負債の合計額の組）。 -/
@[provision "15/2", term "前項第三号の資産の合計額及び負債の合計額は、政令で定めるところにより計算しなければならない" en "the total assets and total liabilities under item (iii) of the preceding paragraph shall be calculated as specified by Cabinet Order"]
def «政令で定めるところにより計算した資産の合計額及び負債の合計額» (w : «第十五条の事実») («法人» : Ref «民法».«人») :
    Nat × Nat :=
  («資産の合計額» w «法人», «負債の合計額» w «法人»)


/-- 第五号: 前払式割賦販売契約約款の内容が経済産業省令・内閣府令で定める基準（割賦販売法施行規則等が
定める。）に適合しない。 -/
@[provision "15/1/5", term "内容が経済産業省令・内閣府令で定める基準に適合しない" en "the content does not conform to the standards specified by Order of the Ministry of Economy, Trade and Industry and Cabinet Office Order" status "delegated"]
def «約款の内容が基準に適合しない» (w : «第十五条の事実») («約款» : Ref «前払式割賦販売契約約款») : Prop :=
  w.«内容が経済産業省令内閣府令で定める基準に適合しない» «約款» = true

instance (w : «第十五条の事実») (y : Ref «前払式割賦販売契約約款») :
    Decidable («約款の内容が基準に適合しない» w y) := by
  unfold «約款の内容が基準に適合しない»; infer_instance

/-- 第四号: その行おうとする前払式割賦販売に係る業務を健全に遂行するに足りる財産的基礎を有しない
（判断を要する事項）。 -/
@[provision "15/1/4", term "前払式割賦販売に係る業務を健全に遂行するに足りる財産的基礎を有しない"
    en "does not have a financial basis sufficient to soundly conduct the prepaid installment sale business" status "open"]
def «財産的基礎を有しない» (w : «第十五条の事実») («法人» : Ref «民法».«人») : Prop :=
  w.«業務を健全に遂行するに足りる財産的基礎を有しない» «法人» = true

instance (w : «第十五条の事実») (p : Ref «民法».«人») : Decidable («財産的基礎を有しない» w p) := by
  unfold «財産的基礎を有しない»; infer_instance

/-! ## 刑・役員 -/

/-- 第七号・第八号ロ: その刑の執行を終わり、又は執行を受けることがなくなつた日から二年を経過しない（執行を
終わつていないときを含む。）。 -/
@[provision "15/1/7", term "その刑の執行を終わり、又は執行を受けることがなくなつた日から二年を経過しない"
    en "two years have not elapsed since the day on which execution of the sentence was completed or ceased to apply"]
def «執行を終わつた日から二年を経過しない» («日» : Date) (w : «刑法».«刑の事実») (k : Ref «刑法».«刑») : Prop :=
  match w.«刑の執行を終わり又は執行を受けることがなくなつた日» k with
  | none => True
  | some d => ¬ «民法».«期間が満了した» { «期間» := .years 2, «期間の初日» := d, «午前零時から始まる» := false } «日»

instance («日» : Date) (w : «刑法».«刑の事実») (k : Ref «刑法».«刑») :
    Decidable («執行を終わつた日から二年を経過しない» «日» w k) := by
  unfold «執行を終わつた日から二年を経過しない»; split <;> infer_instance

/-- 第七号・第八号ロ: この法律の規定により罰金の刑に処せられた（その刑）。 -/
@[provision "15/1/7", term "この法律の規定により罰金の刑に処せられ"
    en "was sentenced to a fine under the provisions of this Act"]
def «この法律の規定による罰金の刑である» (w : «刑法».«刑の事実») (k : Ref «刑法».«刑») : Prop :=
  w.«刑の種類» k = «刑法».«刑の種類».«罰金» ∧ «刑法».«法令の規定に違反した刑である» w k [«この法律»]

instance (w : «刑法».«刑の事実») (k : Ref «刑法».«刑») :
    Decidable («この法律の規定による罰金の刑である» w k) := by
  unfold «この法律の規定による罰金の刑である»; infer_instance

/-- 第八号: その者がその法人の役員である（業務を執行する社員、取締役、執行役、会計参与、監査役、理事、監事
又はこれらに準ずる者の地位に就いている。第二章は「役員」を定義しないので通常の意味による。）。 -/
@[provision "15/1/8", term "役員" context "役員のうちに次のいずれかに該当する者" en "officer"]
def «第十五条_役員である» (w : «第十五条の事実») («法人» «役員» : Ref «民法».«人») : Prop :=
  (w.«就いている地位» «法人» «役員»).any (fun k => decide (k ∈
    [.«業務を執行する社員», .«取締役», .«執行役», .«会計参与», .«監査役», .«理事», .«監事»,
     .«これらに準ずる者»]))

instance (w : «第十五条の事実») (c p : Ref «民法».«人») : Decidable («第十五条_役員である» w c p) := by
  unfold «第十五条_役員である»; infer_instance

/-! ## 第一項各号 -/

/-- 第一項第一号: 法人でない者。 -/
@[provision "15/1/1", term "法人でない者" en "person that is not a corporation"]
def «第一項第一号» (w : «第十五条の事実») («申請者» : Ref «民法».«人») : Prop :=
  ¬ «民法».«法人» (w.«人としての事実» «申請者»)

instance (w : «第十五条の事実») (p : Ref «民法».«人») : Decidable («第一項第一号» w p) := by
  unfold «第一項第一号»; infer_instance

/-- 第一項第二号: 資本金又は出資の額が購入者の利益を保護するため必要かつ適当であると認められる金額で
政令で定めるものに満たない法人。 -/
@[provision "15/1/2", term "資本金又は出資の額が購入者の利益を保護するため必要かつ適当であると認められる金額で政令で定めるものに満たない法人" en "corporation whose stated capital or contributions are less than the amount specified by Cabinet Order"]
def «第一項第二号» («資本金又は出資の額について政令で定める金額» : Nat) (w : «第十五条の事実»)
    («申請者» : Ref «民法».«人») : Prop :=
  «民法».«法人» (w.«人としての事実» «申請者») ∧
  w.«資本金又は出資の額» «申請者» < «政令で定める金額» «資本金又は出資の額について政令で定める金額»

instance (a : Nat) (w : «第十五条の事実») (p : Ref «民法».«人») : Decidable («第一項第二号» a w p) := by
  unfold «第一項第二号»; infer_instance

/-- 第一項第三号: 資産の合計額から負債の合計額を控除した額が資本金又は出資の額の百分の九十に相当
する額に満たない法人。 -/
@[provision "15/1/3", term "資産の合計額から負債の合計額を控除した額が資本金又は出資の額の百分の九十に相当する額に満たない法人" en "corporation whose total assets minus total liabilities are less than ninety percent of its stated capital or contributions"]
def «第一項第三号» (w : «第十五条の事実») («申請者» : Ref «民法».«人») : Prop :=
  «民法».«法人» (w.«人としての事実» «申請者») ∧
  10 * (((«政令で定めるところにより計算した資産の合計額及び負債の合計額» w «申請者»).1 : Int) -
    ((«政令で定めるところにより計算した資産の合計額及び負債の合計額» w «申請者»).2 : Int)) <
    9 * (w.«資本金又は出資の額» «申請者» : Int)

instance (w : «第十五条の事実») (p : Ref «民法».«人») : Decidable («第一項第三号» w p) := by
  unfold «第一項第三号»; infer_instance

/-- 第一項第四号: 前二号に掲げるもののほか、その行おうとする前払式割賦販売に係る業務を健全に遂行する
に足りる財産的基礎を有しない法人。 -/
@[provision "15/1/4", term "前二号に掲げるもののほか、その行おうとする前払式割賦販売に係る業務を健全に遂行するに足りる財産的基礎を有しない法人" en "corporation that, beyond the preceding two items, does not have a sufficient financial basis"]
def «第一項第四号» (w : «第十五条の事実») («申請者» : Ref «民法».«人») : Prop :=
  «民法».«法人» (w.«人としての事実» «申請者») ∧ «財産的基礎を有しない» w «申請者»

instance (w : «第十五条の事実») (p : Ref «民法».«人») : Decidable («第一項第四号» w p) := by
  unfold «第一項第四号»; infer_instance

/-- 第一項第五号: 前払式割賦販売契約約款の内容が経済産業省令・内閣府令で定める基準に適合しない法人。 -/
@[provision "15/1/5", term "前払式割賦販売契約約款の内容が経済産業省令・内閣府令で定める基準に適合しない法人" en "corporation whose prepaid installment sale contract terms do not conform to the standards"]
def «第一項第五号» (w : «第十五条の事実») («申請者» : Ref «民法».«人») : Prop :=
  «民法».«法人» (w.«人としての事実» «申請者») ∧
  «約款の内容が基準に適合しない» w (w.«その者の前払式割賦販売契約約款» «申請者»)

instance (w : «第十五条の事実») (p : Ref «民法».«人») : Decidable («第一項第五号» w p) := by
  unfold «第一項第五号»; infer_instance

/-- 第一項第六号: 第二十三条第一項又は第二項の規定により許可を取り消され、その取消しの日から二年を
経過しない法人。 -/
@[provision "15/1/6", term "第二十三条第一項又は第二項の規定により許可を取り消され、その取消しの日から二年を経過しない法人" en "corporation whose permission was revoked under Article 23(1) or (2) less than two years ago"]
def «第一項第六号» («日» : Date) (w : «第十五条の事実») («申請者» : Ref «民法».«人») : Prop :=
  «民法».«法人» (w.«人としての事実» «申請者») ∧
  ∃ r ∈ w.«受けた許可の取消し» «申請者»,
    ¬ «民法».«期間が満了した»
      { «期間» := .years 2, «期間の初日» := w.«取消しの日» r, «午前零時から始まる» := false } «日»

instance («日» : Date) (w : «第十五条の事実») (p : Ref «民法».«人») :
    Decidable («第一項第六号» «日» w p) := by
  unfold «第一項第六号»; infer_instance

/-- 第一項第七号: この法律の規定により罰金の刑に処せられ、その刑の執行を終わり、又は執行を受ける
ことがなくなつた日から二年を経過しない法人。 -/
@[provision "15/1/7", term "この法律の規定により罰金の刑に処せられ、その刑の執行を終わり、又は執行を受けることがなくなつた日から二年を経過しない法人" en "corporation sentenced to a fine under this Act, less than two years after completion of execution"]
def «第一項第七号» («日» : Date) (w : «第十五条の事実») («申請者» : Ref «民法».«人») : Prop :=
  «民法».«法人» (w.«人としての事実» «申請者») ∧
  ∃ k ∈ w.«処せられた刑» «申請者»,
    «この法律の規定による罰金の刑である» w.«to刑の事実» k ∧
    «執行を終わつた日から二年を経過しない» «日» w.«to刑の事実» k

instance («日» : Date) (w : «第十五条の事実») (p : Ref «民法».«人») :
    Decidable («第一項第七号» «日» w p) := by
  unfold «第一項第七号»; infer_instance

/-- 第一項第八号イ: 破産手続開始の決定を受けて復権を得ない者。 -/
@[provision "15/1/8/1", term "破産手続開始の決定を受けて復権を得ない者" en "person subject to an order commencing bankruptcy proceedings who has not had their rights restored"]
def «第一項第八号イ» («日» : Date) (w : «第十五条の事実») («役員» : Ref «民法».«人») : Prop :=
  «破産法».«破産手続開始の決定を受けて復権を得ない者» w.«to破産の事実» «日» «役員»

instance («日» : Date) (w : «第十五条の事実») (p : Ref «民法».«人») :
    Decidable («第一項第八号イ» «日» w p) := by
  unfold «第一項第八号イ»; infer_instance

/-- 第一項第八号ロ: 拘禁刑以上の刑に処せられ、又はこの法律の規定により罰金の刑に処せられ、その刑の
執行を終わり、又は執行を受けることがなくなつた日から二年を経過しない者。 -/
@[provision "15/1/8/2", term "拘禁刑以上の刑に処せられ、又はこの法律の規定により罰金の刑に処せられ、その刑の執行を終わり、又は執行を受けることがなくなつた日から二年を経過しない者" en "person sentenced to imprisonment or a heavier punishment, or to a fine under this Act, less than two years after completion of execution"]
def «第一項第八号ロ» («日» : Date) (w : «第十五条の事実») («役員» : Ref «民法».«人») : Prop :=
  ∃ k ∈ w.«処せられた刑» «役員»,
    ((w.«外国の法令による刑である» k = false ∧ «刑法».«拘禁刑以上の刑である» w.«to刑の事実» k) ∨
      «この法律の規定による罰金の刑である» w.«to刑の事実» k) ∧
    «執行を終わつた日から二年を経過しない» «日» w.«to刑の事実» k

instance («日» : Date) (w : «第十五条の事実») (p : Ref «民法».«人») :
    Decidable («第一項第八号ロ» «日» w p) := by
  unfold «第一項第八号ロ»; infer_instance

/-- 第一項第八号ハ: 許可割賦販売業者が第二十三条第一項又は第二項の規定により許可を取り消された場合に
おいて、その処分のあつた日前三十日以内にその許可割賦販売業者の役員であつた者で、その処分のあつた日
から二年を経過しないもの。取り消された者は状況の人のうちから探す。 -/
@[provision "15/1/8/3", term "第十一条の許可を受けた者（以下「許可割賦販売業者」という。）が第二十三条第一項又は第二項の規定により許可を取り消された場合において、その処分のあつた日前三十日以内にその許可割賦販売業者の役員であつた者で、その処分のあつた日から二年を経過しないもの" en "person who was an officer of a permitted installment sale business operator within thirty days before its permission was revoked, less than two years after the disposition"]
def «第一項第八号ハ» («日» : Date) (w : «第十五条の事実») («役員» : Ref «民法».«人») : Prop :=
  ∃ q ∈ w.«この状況の人», ∃ r ∈ w.«受けた許可の取消し» q,
    w.«処分のあつた日前三十日以内にその許可割賦販売業者の役員であつた» «役員» r = true ∧
    ¬ «民法».«期間が満了した»
      { «期間» := .years 2, «期間の初日» := w.«取消しの日» r, «午前零時から始まる» := false } «日»

instance («日» : Date) (w : «第十五条の事実») (p : Ref «民法».«人») :
    Decidable («第一項第八号ハ» «日» w p) := by
  unfold «第一項第八号ハ»; infer_instance

/-- 第一項第八号: 役員のうちに次のいずれか（イ・ロ・ハ）に該当する者のある法人。役員は状況の人のうち、その法人
で役員の地位に就いている者。 -/
@[provision "15/1/8", term "役員のうちに次のいずれかに該当する者のある法人" en "corporation with an officer falling under any of the following"]
def «第一項第八号» («日» : Date) (w : «第十五条の事実») («申請者» : Ref «民法».«人») : Prop :=
  «民法».«法人» (w.«人としての事実» «申請者») ∧
  ∃ o ∈ w.«この状況の人», «第十五条_役員である» w «申請者» o ∧
    («第一項第八号イ» «日» w o ∨ «第一項第八号ロ» «日» w o ∨ «第一項第八号ハ» «日» w o)

instance («日» : Date) (w : «第十五条の事実») (p : Ref «民法».«人») :
    Decidable («第一項第八号» «日» w p) := by
  unfold «第一項第八号»; infer_instance

/-- 第一項: 次の各号のいずれかに該当する。 -/
@[provision "15/1", term "次の各号のいずれかに該当する" en "falls under any of the following items"]
def «第一項各号のいずれかに該当する» («日» : Date) («資本金又は出資の額について政令で定める金額» : Nat)
    (w : «第十五条の事実») («申請者» : Ref «民法».«人») : Prop :=
  «第一項第一号» w «申請者» ∨
  «第一項第二号» «資本金又は出資の額について政令で定める金額» w «申請者» ∨
  «第一項第三号» w «申請者» ∨ «第一項第四号» w «申請者» ∨ «第一項第五号» w «申請者» ∨
  «第一項第六号» «日» w «申請者» ∨ «第一項第七号» «日» w «申請者» ∨ «第一項第八号» «日» w «申請者»

instance («日» : Date) (a : Nat) (w : «第十五条の事実») (p : Ref «民法».«人») :
    Decidable («第一項各号のいずれかに該当する» «日» a w p) := by
  unfold «第一項各号のいずれかに該当する»; infer_instance

/-! ## 申請と処分 -/

/-- 第十一条の許可の申請に対する処分の別。 -/
@[provision "15/3", term "処分" en "disposition"]
inductive «第十五条の処分の別» where
  /-- 許可をした。 -/
  | «許可»
  /-- 不許可の処分をした。 -/
  | «不許可»
  deriving Repr, DecidableEq
attribute [provision "15/1", term "同条の許可" en "the permission under that Article"] «割賦販売法».«第十五条».«第十五条の処分の別».«許可»
attribute [provision "15/3", term "不許可" en "refusal of permission"] «割賦販売法».«第十五条».«第十五条の処分の別».«不許可»

/-- 第一項・第三項の判断に必要な、第十一条の許可の申請に対する処分と通知に関する事実（申請ごと）。申請者と
処分があつた日は第十一条の事実、権限を行使する行政機関は第四十八条の事実による。 -/
@[provision "15/3", situation]
structure «第十五条の申請の事実» extends «第十五条の事実», «第十一条».«第十一条の事実»,
    «第四十八条の権限の事実» where
  /-- その申請に対する処分が許可か不許可か（処分があつたときに限り問う。）。 -/
  «処分の別» : Ref «第十一条».«許可の申請» → «第十五条の処分の別»
  /-- 第三項: 不許可の旨を申請者に通知した日（通知していなければ none）。 -/
  «不許可の旨を通知した日» : Ref «第十一条».«許可の申請» → Option Date
  /-- 第三項: 通知が遅滞なくされたか（判断を要する事項）。 -/
  «遅滞なく通知した» : Ref «第十一条».«許可の申請» → Bool
  /-- 第三項: 通知にその理由を示したか。 -/
  «理由を示した» : Ref «第十一条».«許可の申請» → Bool
attribute [provision "15/3", term "処分をした" actor "経済産業大臣" en "disposition made"] «割賦販売法».«第十五条».«第十五条の申請の事実».«処分の別»
attribute [provision "15/3", term "その旨を申請者に通知し" actor "経済産業大臣" en "date of notifying the applicant thereof"] «割賦販売法».«第十五条».«第十五条の申請の事実».«不許可の旨を通知した日»
attribute [provision "15/3", term "遅滞なく" actor "経済産業大臣" en "without delay" status "open"] «割賦販売法».«第十五条».«第十五条の申請の事実».«遅滞なく通知した»
attribute [provision "15/3", term "その理由を示し" actor "経済産業大臣" en "has stated the reasons"] «割賦販売法».«第十五条».«第十五条の申請の事実».«理由を示した»

/-- 申請者がその申請をした（第十一条の許可の申請）。 -/
@[provision "15/1", term "第十一条の許可の申請をした者" en "person who has applied for the permission under Article 11"]
def «申請をした» (w : «第十五条の申請の事実») («申請者» : Ref «民法».«人»)
    («許可の申請» : Ref «第十一条».«許可の申請») : Prop :=
  «許可の申請» ∈ w.«提出した許可の申請» «申請者»

instance (w : «第十五条の申請の事実») (p : Ref «民法».«人») (a : Ref «第十一条».«許可の申請») :
    Decidable («申請をした» w p a) := by
  unfold «申請をした»; infer_instance

/-- 第一項: 経済産業大臣は、第十一条の許可の申請をした者が次の各号のいずれかに該当すると認めるときは、
同条の許可をしてはならない。許可をした日に各号のいずれかに該当する申請者に許可をした（第一項に違反する）。 -/
@[provision "15/1", term "経済産業大臣は、第十一条の許可の申請をした者が次の各号のいずれかに該当すると認めるときは、同条の許可をしてはならない" en "the Minister of Economy, Trade and Industry shall not grant the permission under Article 11 when finding that the applicant falls under any of the following items"]
def «第一項の禁止に違反する» («資本金又は出資の額について政令で定める金額» : Nat) (w : «第十五条の申請の事実»)
    («申請者» : Ref «民法».«人») («許可の申請» : Ref «第十一条».«許可の申請») : Prop :=
  «申請をした» w «申請者» «許可の申請» ∧
  ∃ d ∈ (w.«許可又は不許可の処分があつた日» «許可の申請»).toList,
    w.«処分の別» «許可の申請» = .«許可» ∧
    «第一項各号のいずれかに該当する» d «資本金又は出資の額について政令で定める金額» w.«to第十五条の事実»
      «申請者»

instance (a : Nat) (w : «第十五条の申請の事実») (p : Ref «民法».«人») (x : Ref «第十一条».«許可の申請») :
    Decidable («第一項の禁止に違反する» a w p x) := by
  unfold «第一項の禁止に違反する»; infer_instance

/-- 第三項: 経済産業大臣は、第十一条の許可の申請があつた場合において、不許可の処分をしたときは、
遅滞なく、その理由を示して、その旨を申請者に通知しなければならない。第十一条の許可の権限を行使する行政機関
（第四十八条）が申請者に対して負う。 -/
@[provision "15/3", term "経済産業大臣は、第十一条の許可の申請があつた場合において、不許可の処分をしたときは、遅滞なく、その理由を示して、その旨を申請者に通知しなければならない" en "when the Minister of Economy, Trade and Industry has refused an application for the permission under Article 11, the Minister shall notify the applicant thereof without delay, stating the reasons"]
def «第三項の義務» (w : «第十五条の申請の事実») («申請者» : Ref «民法».«人»)
    («許可の申請» : Ref «第十一条».«許可の申請») :
    Option (Duty «民法».«人» «国家行政組織法».«行政機関») :=
  if «申請をした» w «申請者» «許可の申請» ∧
      (w.«許可又は不許可の処分があつた日» «許可の申請»).isSome ∧
      w.«処分の別» «許可の申請» = .«不許可» then
    some { obligor := .organ («第四十八条_行使者» w.«to第四十八条の権限の事実» «第十一条の許可の権限» «申請者»),
           owedTo := .person «申請者», deadline := .withoutDelay }
  else none

/-- 第三項の義務が生じたときは、遅滞なく、理由を示して通知した。 -/
@[provision "15/3", term "遅滞なく、その理由を示して、その旨を申請者に通知し" en "notified the applicant without delay, stating the reasons"]
def «第三項の義務を履行した» (w : «第十五条の申請の事実») («申請者» : Ref «民法».«人»)
    («許可の申請» : Ref «第十一条».«許可の申請») : Prop :=
  ∀ d ∈ («第三項の義務» w «申請者» «許可の申請»).toList,
    (∃ f ∈ (w.«不許可の旨を通知した日» «許可の申請»).toList,
      d.deadline.metBy f (w.«遅滞なく通知した» «許可の申請») = true) ∧
    w.«理由を示した» «許可の申請» = true

instance (w : «第十五条の申請の事実») (p : Ref «民法».«人») (a : Ref «第十一条».«許可の申請») :
    Decidable («第三項の義務を履行した» w p a) := by
  unfold «第三項の義務を履行した»; infer_instance

end «第十五条»

end «割賦販売法»
