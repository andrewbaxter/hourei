import Horei
import Law.L129AC0000000089.Persons
import Law.L129AC0000000089.Art141
import Law.L323AC0000000120.Organs
import Law.L336AC0000000159.Art15
import Law.L336AC0000000159.Art30_5_4
import Law.L336AC0000000159.Art32
import Law.L336AC0000000159.Art33_2
import Law.L336AC0000000159.Art35_5
import Law.L336AC0000000159.Art35_2_9

/-!
# 割賦販売法 第三十五条の二の十一（登録の拒否） — 登録少額包括信用購入あつせん業者の登録の拒否

第一項（登録の拒否の義務、第一号〜第十一号、第六号イ〜ホ、第十一号イ・ロ）と第二項（第十五条第二項（資産・
負債の合計額の計算）・第三項（拒否の通知）の準用）を符号化する。

構造（第三十三条の二にならう。第三十五条の二の十二（変更の登録）・第三十五条の二の十四（登録の取消し）・第四十二条
（意見の聴取）が再利用できるよう、各号を別々に呼べる定義とする。）:
* 文言が第三十三条の二第一項の号と同じ号は、その定義を呼ぶ: 第一号は同項第一号、第二号（外国法人の国内の
  営業所）は同項第二号、第五号（この法律又は貸金業法による罰金）は同項第六号、第六号イ・ロ・ハ・ホは同項第七号
  イ・ロ・ハ・ホ、第七号は同項第八号、第八号は同項第九号、第九号（包括信用購入あつせんに係る業務に関し不正又は
  不誠実な行為をするおそれがある法人として経済産業省令で定めるもの）は同項第十号。
* 第十一号イ・ロは第三十条の五の四第一項第一号・第二号と同じ文言であり、算定の方法及び体制
  （`«利用者支払可能見込額の算定の方法及び体制»`。人を持たない記録）についての同項の定義を呼ぶ。第十一号は算定の
  方法及び体制を引数に取る（第三十五条の二の十二第二項が変更に係る方法及び体制について準用する。）。
* 本条に固有の号: 第三号（資産の合計額から負債の合計額を控除した額が経済産業省令で定める要件を満たさない）、
  第四号・第六号ニ（第三十五条の二の十四の登録の取消し）、第十号（体制。経済産業省令への委任）。
* 役員: 第三十二条第一項第四号括弧書の「役員」（「以下この節…において同じ」。本条は第三章第二節にある。）。
* 「暴力団員等」は第三十三条の二第一項第七号ホの `«暴力団員等»`（「以下同じ」）による。

関係による符号化（`Horei.Relation`）:
* 各号は、判断の日（`«基準日»`）、状況 `«第三十五条の二の十一の事実»` とその者（`Ref «民法».«人»`）についての述語
  とする。申請者についても登録少額包括信用購入あつせん業者（第三十五条の二の十四第一項第一号「該当することとなつた
  とき」）についても同じ述語を用いる。参照符号化の記録 `«法人としての事実»`・`«役員等の事実»`・`«登録の取消し»`・
  `«役員であつた登録少額包括信用購入あつせん業者の登録の取消し»`・`«経済産業省令で定める要件の定め»`・
  `«登録の申請の審査に関する事実»`・`«申請に対する処分»` は廃し、人の事実・取消しの事実・申請の事実・規則の引数に
  なつた。
* `«第三十五条の二の十一の事実»` は第三十三条の二の `«第三十三条の二の事実»`（資産・負債・刑・破産・役員・営業所・
  暴力団員との関係・申請に対する処分と通知）と第三十五条の二の九の `«第三十五条の二の三第一項の登録の申請の事実»`
  （第三十五条の二の三第一項の登録を受けようとすること）を拡張する。
* 登録の申請（第三十二条の実体 `«登録の申請»`）は包括信用購入あつせん業者と登録少額包括信用購入あつせん業者に共通で
  あるので、申請書等の虚偽の記載・重要な事実の記載の欠落、申請に対する処分（処分があつた日と別）、第二項の通知の
  事実は第三十三条の二の申請の事実をそのまま用い、同条の `«申請書等の虚偽記載等»`・`«登録を拒否した»` を呼ぶ（本条の同名の定義は置かない。）
  （参照符号化は本条の記録の欄として別に問うていた。）。
* 第四号・第六号ニの登録の取消し（第三十五条の二の十四第一項又は第二項の規定によるもの）は実体
  （`«第三十五条の二の十四の規定による登録の取消し»`）とし、受けたことは人の事実、根拠と取消しの日は取消しの事実と
  する。第三十五条の二の十四は本条を import するので（循環する。）、同条の移行ではこの実体を用いること。第六号ニの
  取り消された者は状況の人（`«この状況の人»`）のうちから探し、「その処分のあつた日前三十日以内に役員であつた」は
  第三十三条の二の `«処分のあつた日前三十日以内に役員であつた»`（第三十二条の役員の地位を退いた日）による。
* 第十号の体制が整備されていると認められるか、第十一号の算定の方法及び体制は、その法人についての事実とする。
* 第三号の「経済産業省令で定める要件」（純資産額の下限）は誰についての事実でもないので規則の引数とする。
* 登録を拒否する義務と第二項の通知の義務は、第三十五条の二の三第一項の登録の権限（第三十五条の二の九の
  `«第三十五条の二の三第一項の登録の権限»`）を行使する行政機関（第四十八条の `«第四十八条_行使者»`）が申請者に対して
  負う（参照符号化は `Option Deadline` を返していた。）。

読み方:
* 第三号の「経済産業省令で定める要件」は、資産の合計額から負債の合計額を控除した額（純資産額。整数で負にも
  なる。）がその額以上であるべき下限として省令が定めるものと読み（委任事項 `status "delegated"`）、その下限を
  引数とする。
* 第十号の「第三十五条の十六第一項及び第三項に規定する措置その他この法律に定める措置」は、体制が何のために必要か
  を示すにとどまる（体制は省令への委任事項）。第三十三条の二第一項第十一号とは文言が異なる（第三十条の二第一項
  本文の調査を含まない）ので、別の委任事項とする。
* 第一項の「重要な事項について虚偽の記載があり、若しくは重要な事実の記載が欠けている」は申請ごとの二つの入力。
  登録を拒否する義務には期限の定めがなく `.continuing` とする。基準日は判断をする日。
* 「第三十五条の二の九第一項の申請書を提出した者」: 第三十五条の二の三第一項の登録を受けようとする者が、その申請の
  申請書を経済産業大臣（その登録の権限を第四十八条により行使する行政機関）に提出した。
* 第二項: 第十五条第二項はその定義を本条の状況に適用する。第十五条第三項（不許可の処分の通知）は「不許可の
  処分」を登録の拒否と読む（明示の読替えはない）。同項の定義は第十一条の許可の申請についてのものなので、準用される
  規定を登録の拒否について書き、`applies "15/3"` を付ける（第三十三条の二第二項と同じ）。
* 参照符号化の `lint: allow duplicate-field`（第四号・第六号ニの取消しの記録の欄）は、記録が実体と事実になり報告
  されなくなつたので削除した。第十号の `lint: allow reference`（第三十五条の十六の措置は体制が何のために必要かを示すにとどまる。）は下に残す。
-/


open Horei

namespace «割賦販売法»

instrument "336AC0000000159" "336AC0000000159_20250601_504AC0000000068" "法律" "割賦販売法"

namespace «第三十五条の二の十一»

/-! ## 事実 -/

/-- 第四号・第六号ニ: 第三十五条の二の十四第一項又は第二項の規定による一の登録（第三十五条の二の三第一項の
登録）の取消し。 -/
@[provision "35_2_11/1/4", term "取消し" en "revocation", entity]
structure «第三十五条の二の十四の規定による登録の取消し» where
  deriving Repr, DecidableEq

/-- 第四号・第六号ニ: 登録の取消しの根拠。 -/
@[provision "35_2_11/1/4", term "第三十五条の二の十四第一項又は第二項" en "Article 35-2-14(1) or (2)"]
inductive «登録の取消しの根拠» where
  /-- 第三十五条の二の十四第一項による取消し。 -/
  | «第三十五条の二の十四第一項»
  /-- 第三十五条の二の十四第二項による取消し。 -/
  | «第三十五条の二の十四第二項»
  deriving Repr, DecidableEq
attribute [provision "35_2_11/1/4", term "第三十五条の二の十四第一項" en "Article 35-2-14(1)"] «割賦販売法».«第三十五条の二の十一».«登録の取消しの根拠».«第三十五条の二の十四第一項»
attribute [provision "35_2_11/1/4", term "第二項" en "paragraph (2) (of Article 35-2-14)"] «割賦販売法».«第三十五条の二の十一».«登録の取消しの根拠».«第三十五条の二の十四第二項»

/-- 第一項・第二項の判断に必要な、登録の申請をした者又は登録少額包括信用購入あつせん業者とその役員等に関する事実
（人ごと、取消しごと、申請ごと）。第三十三条の二の事実（資産・負債・刑・破産・役員・営業所・暴力団員との関係・申請に
対する処分と通知）と第三十五条の二の九の申請の事実を拡張する。 -/
@[provision "35_2_11/1", situation]
structure «第三十五条の二の十一の事実» extends «第三十三条の二».«第三十三条の二の事実»,
    «第三十五条の二の三第一項の登録の申請の事実» where
  /-- 第四号・第六号ニ: その者が第三十五条の二の十四第一項又は第二項の規定により受けた登録の取消し（すべて）。 -/
  «第三十五条の二の十一_受けた登録の取消し» :
    Ref «民法».«人» → List (Ref «第三十五条の二の十四の規定による登録の取消し»)
  /-- 第四号・第六号ニ: その取消しの根拠。 -/
  «第三十五条の二の十一_登録の取消しの根拠» :
    Ref «第三十五条の二の十四の規定による登録の取消し» → «登録の取消しの根拠»
  /-- 第四号・第六号ニ: その取消しの日（処分のあつた日）。 -/
  «第三十五条の二の十一_取消しの日» : Ref «第三十五条の二の十四の規定による登録の取消し» → Date
  /-- 第十号: その法人について、包括信用購入あつせんの公正かつ適確な実施を確保するために必要なものとして経済産業
  省令で定める体制（本条についての省令の定め）が整備されていると認められるか（委任事項。判断を要する。）。 -/
  «少額包括信用購入あつせんの登録について経済産業省令で定める体制が整備されていると認められる» :
    Ref «民法».«人» → Bool
  /-- 第十一号: その法人の利用者支払可能見込額の算定の方法及び体制（第三十条の五の四の記録）。 -/
  «第三十五条の二の十一_利用者支払可能見込額の算定の方法及び体制» :
    Ref «民法».«人» → «利用者支払可能見込額の算定の方法及び体制»
attribute [provision "35_2_11/1/10", term "整備されていると認められ" actor "経済産業大臣" en "found to have been established"] «割賦販売法».«第三十五条の二の十一».«第三十五条の二の十一の事実».«少額包括信用購入あつせんの登録について経済産業省令で定める体制が整備されていると認められる»
attribute [provision "35_2_11/1/4", term "第三十五条の二の十四第一項又は第二項の規定により登録を取り消され" en "had the registration revoked under Article 35-2-14(1) or (2)"] «割賦販売法».«第三十五条の二の十一».«第三十五条の二の十一の事実».«第三十五条の二の十一_受けた登録の取消し»
attribute [provision "35_2_11/1/4", term "第三十五条の二の十四第一項又は第二項の規定により" en "under Article 35-2-14(1) or (2)"] «割賦販売法».«第三十五条の二の十一».«第三十五条の二の十一の事実».«第三十五条の二の十一_登録の取消しの根拠»
attribute [provision "35_2_11/1/4", term "取消しの日" en "date of the revocation"] «割賦販売法».«第三十五条の二の十一».«第三十五条の二の十一の事実».«第三十五条の二の十一_取消しの日»
attribute [provision "35_2_11/1/11", term "利用者支払可能見込額の算定" en "calculation of the user's estimated payable amount"] «割賦販売法».«第三十五条の二の十一».«第三十五条の二の十一の事実».«第三十五条の二の十一_利用者支払可能見込額の算定の方法及び体制»

/-! ## 委任事項 -/

/-- 第三号: 資産の合計額から負債の合計額を控除した額 n が経済産業省令で定める要件を満たす（施行規則が定める。
その額が省令の定める下限以上である。下限は誰についての事実でもないので規則の引数とする。）。 -/
@[provision "35_2_11/1/3", term "経済産業省令で定める要件" en "net asset requirement for registration of small-amount comprehensive credit purchase intermediaries specified by METI Order" status "delegated"]
def «経済産業省令で定める要件を満たす» («資産の合計額から負債の合計額を控除した額の下限» : Int) (n : Int) : Prop :=
  «資産の合計額から負債の合計額を控除した額の下限» ≤ n

instance (g n : Int) : Decidable («経済産業省令で定める要件を満たす» g n) := by
  unfold «経済産業省令で定める要件を満たす»; infer_instance

/-- 第二項（第十五条第二項の準用）: 資産の合計額は、政令で定めるところにより計算しなければならない。 -/
@[provision "35_2_11/2", applies "15/2", term "資産の合計額" en "total assets"]
def «資産の合計額» (w : «第三十五条の二の十一の事実») («法人» : Ref «民法».«人») : Nat :=
  «第十五条».«資産の合計額» w.«to第十五条の事実» «法人»

/-- 第二項（第十五条第二項の準用）: 負債の合計額は、政令で定めるところにより計算しなければならない。 -/
@[provision "35_2_11/2", applies "15/2", term "負債の合計額" en "total liabilities"]
def «負債の合計額» (w : «第三十五条の二の十一の事実») («法人» : Ref «民法».«人») : Nat :=
  «第十五条».«負債の合計額» w.«to第十五条の事実» «法人»

/-- 第十号: 第三十五条の十六第一項及び第三項に規定する措置その他この法律に定める措置の円滑な実施を確保するために
必要な体制、利用者又は購入者若しくは役務の提供を受ける者の苦情を適切かつ迅速に処理するために必要な体制その他の
包括信用購入あつせんの公正かつ適確な実施を確保するために必要なものとして経済産業省令で定める体制が整備されている
と認められる（委任事項。施行規則が定める。）。 -/
@[provision "35_2_11/1/10", term "包括信用購入あつせんの公正かつ適確な実施を確保するために必要なものとして経済産業省令で定める体制が整備されていると認められ"
    en "the systems specified by METI Order as necessary to ensure fair and proper comprehensive credit purchase intermediation are found to have been established"
    status "delegated"]
def «体制が整備されている» (w : «第三十五条の二の十一の事実») («法人» : Ref «民法».«人») : Prop :=
  w.«少額包括信用購入あつせんの登録について経済産業省令で定める体制が整備されていると認められる» «法人» = true

instance (w : «第三十五条の二の十一の事実») (p : Ref «民法».«人») : Decidable («体制が整備されている» w p) := by
  unfold «体制が整備されている»; infer_instance

/-! ## 第一項各号 -/

/-- 第一号: 法人でない者（第三十三条の二第一項第一号と同じ。）。 -/
@[provision "35_2_11/1/1", term "法人でない者"
    en "a person that is not a juridical person"]
def «第一号» (w : «第三十五条の二の十一の事実») («申請者» : Ref «民法».«人») : Prop :=
  «第三十三条の二».«第一号» w.«to第三十三条の二の事実» «申請者»

instance (w : «第三十五条の二の十一の事実») (p : Ref «民法».«人») : Decidable («第一号» w p) := by
  unfold «第一号»; infer_instance

/-- 第二号: 外国法人である場合には、国内に営業所を有しない者（第三十三条の二第一項第二号と同じ。）。 -/
@[provision "35_2_11/1/2", term "外国法人である場合には、国内に営業所を有しない者"
    en "in the case of a foreign juridical person, a person that has no business office in Japan"]
def «第二号» (w : «第三十五条の二の十一の事実») («申請者» : Ref «民法».«人») : Prop :=
  «第三十三条の二».«第二号» w.«to第三十三条の二の事実» «申請者»

instance (w : «第三十五条の二の十一の事実») (p : Ref «民法».«人») : Decidable («第二号» w p) := by
  unfold «第二号»; infer_instance

/-- 第三号: 資産の合計額から負債の合計額を控除した額が経済産業省令で定める要件を満たさない法人。 -/
@[provision "35_2_11/1/3", term "資産の合計額から負債の合計額を控除した額が経済産業省令で定める要件を満たさない法人"
    en "a juridical person whose total assets less total liabilities do not satisfy the requirements specified by METI Order"]
def «第三号» («資産の合計額から負債の合計額を控除した額の下限» : Int) (w : «第三十五条の二の十一の事実»)
    («申請者» : Ref «民法».«人») : Prop :=
  «民法».«法人» (w.«人としての事実» «申請者») ∧
  ¬ «経済産業省令で定める要件を満たす» «資産の合計額から負債の合計額を控除した額の下限»
    ((«資産の合計額» w «申請者» : Int) - («負債の合計額» w «申請者» : Int))

instance (g : Int) (w : «第三十五条の二の十一の事実») (p : Ref «民法».«人») : Decidable («第三号» g w p) := by
  unfold «第三号»; infer_instance

/-- 第四号: 第三十五条の二の十四第一項又は第二項の規定により登録を取り消され、その取消しの日から五年を経過しない
法人。 -/
@[provision "35_2_11/1/4", term "第三十五条の二の十四第一項又は第二項の規定により登録を取り消され、その取消しの日から五年を経過しない法人"
    en "a juridical person whose registration was revoked under Article 35-2-14(1) or (2), where five years have not passed since the date of the revocation"]
def «第四号» («基準日» : Date) (w : «第三十五条の二の十一の事実») («申請者» : Ref «民法».«人») : Prop :=
  «民法».«法人» (w.«人としての事実» «申請者») ∧
  ∃ c ∈ w.«第三十五条の二の十一_受けた登録の取消し» «申請者»,
    ¬ «民法».«期間が満了した»
      { «期間» := .years 5, «期間の初日» := w.«第三十五条の二の十一_取消しの日» c, «午前零時から始まる» := false } «基準日»

instance («基準日» : Date) (w : «第三十五条の二の十一の事実») (p : Ref «民法».«人») :
    Decidable («第四号» «基準日» w p) := by
  unfold «第四号»; infer_instance

/-- 第五号: この法律又は貸金業法の規定により罰金の刑に処せられ、その刑の執行を終わり、又は執行を受けることが
なくなつた日から五年を経過しない法人（第三十三条の二第一項第六号と同じ。）。 -/
@[provision "35_2_11/1/5", term "この法律又は貸金業法の規定により罰金の刑に処せられ、その刑の執行を終わり、又は執行を受けることがなくなつた日から五年を経過しない法人"
    en "a juridical person sentenced to a fine under this Act or the Money Lending Business Act, where five years have not passed since the sentence was served or ceased to be enforceable"]
def «第五号» («基準日» : Date) (w : «第三十五条の二の十一の事実») («申請者» : Ref «民法».«人») : Prop :=
  «第三十三条の二».«第六号» «基準日» w.«to第三十三条の二の事実» «申請者»

instance («基準日» : Date) (w : «第三十五条の二の十一の事実») (p : Ref «民法».«人») :
    Decidable («第五号» «基準日» w p) := by
  unfold «第五号»; infer_instance

/-- 第六号イ: 破産手続開始の決定を受けて復権を得ない者（第三十三条の二第一項第七号イと同じ。）。 -/
@[provision "35_2_11/1/6/1", term "破産手続開始の決定を受けて復権を得ない者"
    en "a person subject to an order commencing bankruptcy proceedings who has not had their rights restored"]
def «第六号イ» («基準日» : Date) (w : «第三十五条の二の十一の事実») («役員» : Ref «民法».«人») : Prop :=
  «第三十三条の二».«第七号イ» «基準日» w.«to第三十三条の二の事実» «役員»

instance («基準日» : Date) (w : «第三十五条の二の十一の事実») (p : Ref «民法».«人») :
    Decidable («第六号イ» «基準日» w p) := by
  unfold «第六号イ»; infer_instance

/-- 第六号ロ: 拘禁刑以上の刑に処せられ、その刑の執行を終わり、又は執行を受けることがなくなつた日から五年を
経過しない者（第三十三条の二第一項第七号ロと同じ。）。 -/
@[provision "35_2_11/1/6/2", term "拘禁刑以上の刑に処せられ、その刑の執行を終わり、又は執行を受けることがなくなつた日から五年を経過しない者"
    en "a person sentenced to imprisonment or a heavier punishment, where five years have not passed since the sentence was served or ceased to be enforceable"]
def «第六号ロ» («基準日» : Date) (w : «第三十五条の二の十一の事実») («役員» : Ref «民法».«人») : Prop :=
  «第三十三条の二».«第七号ロ» «基準日» w.«to第三十三条の二の事実» «役員»

instance («基準日» : Date) (w : «第三十五条の二の十一の事実») (p : Ref «民法».«人») :
    Decidable («第六号ロ» «基準日» w p) := by
  unfold «第六号ロ»; infer_instance

/-- 第六号ハ: この法律、貸金業法若しくは暴力団員による不当な行為の防止等に関する法律の規定（同法第三十二条の
三第七項及び第三十二条の十一第一項の規定を除く。）に違反し、又は刑法若しくは暴力行為等処罰に関する法律の罪を
犯し、罰金の刑に処せられ、その刑の執行を終わり、又は執行を受けることがなくなつた日から五年を経過しない者
（第三十三条の二第一項第七号ハと同じ。）。 -/
@[provision "35_2_11/1/6/3", term "この法律、貸金業法若しくは暴力団員による不当な行為の防止等に関する法律の規定（同法第三十二条の三第七項及び第三十二条の十一第一項の規定を除く。）に違反し、又は刑法若しくは暴力行為等処罰に関する法律の罪を犯し、罰金の刑に処せられ、その刑の執行を終わり、又は執行を受けることがなくなつた日から五年を経過しない者"
    en "a person sentenced to a fine for violating this Act, the Money Lending Business Act or the Act on Prevention of Unjust Acts by Organized Crime Group Members (excluding Articles 32-3(7) and 32-11(1) of that Act), or for a crime under the Penal Code or the Act on Punishment of Physical Violence and Others, where five years have not passed since the sentence was served or ceased to be enforceable"]
def «第六号ハ» («基準日» : Date) (w : «第三十五条の二の十一の事実») («役員» : Ref «民法».«人») : Prop :=
  «第三十三条の二».«第七号ハ» «基準日» w.«to第三十三条の二の事実» «役員»

instance («基準日» : Date) (w : «第三十五条の二の十一の事実») (p : Ref «民法».«人») :
    Decidable («第六号ハ» «基準日» w p) := by
  unfold «第六号ハ»; infer_instance

/-- 第六号ニ: 登録少額包括信用購入あつせん業者が第三十五条の二の十四第一項又は第二項の規定により登録を取り消さ
れた場合において、その処分のあつた日前三十日以内にその登録少額包括信用購入あつせん業者の役員であつた者で、その
処分のあつた日から五年を経過しないもの。取り消された者は状況の人のうちから探す（取消しの後は登録少額包括信用購入
あつせん業者でないので、そうであることは問わない。）。 -/
@[provision "35_2_11/1/6/4", term "登録少額包括信用購入あつせん業者が第三十五条の二の十四第一項又は第二項の規定により登録を取り消された場合において、その処分のあつた日前三十日以内にその登録少額包括信用購入あつせん業者の役員であつた者で、その処分のあつた日から五年を経過しないもの"
    en "where the registration of a registered small-amount comprehensive credit purchase intermediary was revoked under Article 35-2-14(1) or (2), a person who was its officer within 30 days before the date of the disposition and for whom five years have not passed since that date"]
def «第六号ニ» («基準日» : Date) (w : «第三十五条の二の十一の事実») («役員» : Ref «民法».«人») : Prop :=
  ∃ q ∈ w.«この状況の人», ∃ c ∈ w.«第三十五条の二の十一_受けた登録の取消し» q,
    «第三十三条の二».«処分のあつた日前三十日以内に役員であつた» w.«to第三十三条の二の事実»
      (w.«第三十五条の二の十一_取消しの日» c) q «役員» ∧
    ¬ «民法».«期間が満了した»
      { «期間» := .years 5, «期間の初日» := w.«第三十五条の二の十一_取消しの日» c, «午前零時から始まる» := false } «基準日»

instance («基準日» : Date) (w : «第三十五条の二の十一の事実») (p : Ref «民法».«人») :
    Decidable («第六号ニ» «基準日» w p) := by
  unfold «第六号ニ»; infer_instance

/-- 第六号ホ: 暴力団員等（第三十三条の二第一項第七号ホと同じ。）。 -/
@[provision "35_2_11/1/6/5", term "暴力団員等"
    en "an organized crime group member, etc."]
def «第六号ホ» («基準日» : Date) (w : «第三十五条の二の十一の事実») («役員» : Ref «民法».«人») : Prop :=
  «割賦販売法».«暴力団員等» «基準日» w.«to第三十三条の二の事実».«to第五十二条の六十九の事実» «役員»

instance («基準日» : Date) (w : «第三十五条の二の十一の事実») (p : Ref «民法».«人») :
    Decidable («第六号ホ» «基準日» w p) := by
  unfold «第六号ホ»; infer_instance

/-- 第六号: その法人の役員（第三十二条第一項第四号括弧書）であつて、イからホまでのいずれかに該当する者。 -/
@[provision "35_2_11/1/6", term "役員のうちに次のいずれかに該当する者"
    en "an officer falling under any of the following"]
def «欠格の役員» («基準日» : Date) (w : «第三十五条の二の十一の事実») («法人» «役員» : Ref «民法».«人») : Prop :=
  «割賦販売法».«役員» w.«to第三十二条の役員の事実» «法人» «役員» ∧
  («第六号イ» «基準日» w «役員» ∨ «第六号ロ» «基準日» w «役員» ∨ «第六号ハ» «基準日» w «役員» ∨
    «第六号ニ» «基準日» w «役員» ∨ «第六号ホ» «基準日» w «役員»)

instance («基準日» : Date) (w : «第三十五条の二の十一の事実») (c p : Ref «民法».«人») :
    Decidable («欠格の役員» «基準日» w c p) := by
  unfold «欠格の役員»; infer_instance

/-- 第六号: 役員のうちに次のいずれかに該当する者のある法人。役員は状況の人のうちから探す。 -/
@[provision "35_2_11/1/6", term "役員のうちに次のいずれかに該当する者のある法人"
    en "a juridical person any of whose officers falls under any of the following"]
def «第六号» («基準日» : Date) (w : «第三十五条の二の十一の事実») («申請者» : Ref «民法».«人») : Prop :=
  «民法».«法人» (w.«人としての事実» «申請者») ∧
  ∃ o ∈ w.«この状況の人», «欠格の役員» «基準日» w «申請者» o

instance («基準日» : Date) (w : «第三十五条の二の十一の事実») (p : Ref «民法».«人») :
    Decidable («第六号» «基準日» w p) := by
  unfold «第六号»; infer_instance

/-- 第七号: 暴力団員等がその事業活動を支配する法人（第三十三条の二第一項第八号と同じ。）。 -/
@[provision "35_2_11/1/7", term "暴力団員等がその事業活動を支配する法人"
    en "a juridical person whose business activities are controlled by organized crime group members, etc."]
def «第七号» («基準日» : Date) (w : «第三十五条の二の十一の事実») («申請者» : Ref «民法».«人») : Prop :=
  «第三十三条の二».«第八号» «基準日» w.«to第三十三条の二の事実» «申請者»

instance («基準日» : Date) (w : «第三十五条の二の十一の事実») (p : Ref «民法».«人») :
    Decidable («第七号» «基準日» w p) := by
  unfold «第七号»; infer_instance

/-- 第八号: 暴力団員等をその業務に従事させ、又はその業務の補助者として使用するおそれのある法人（第三十三条の二
第一項第九号と同じ。）。 -/
@[provision "35_2_11/1/8", term "暴力団員等をその業務に従事させ、又はその業務の補助者として使用するおそれのある法人"
    en "a juridical person likely to engage organized crime group members, etc. in its business or use them as assistants in its business"]
def «第八号» (w : «第三十五条の二の十一の事実») («申請者» : Ref «民法».«人») : Prop :=
  «第三十三条の二».«第九号» w.«to第三十三条の二の事実» «申請者»

instance (w : «第三十五条の二の十一の事実») (p : Ref «民法».«人») : Decidable («第八号» w p) := by
  unfold «第八号»; infer_instance

/-- 第九号: 包括信用購入あつせんに係る業務に関し不正又は不誠実な行為をするおそれがあると認めるに足りる相当の
理由がある法人として経済産業省令で定めるもの（第三十三条の二第一項第十号と同じ。）。 -/
@[provision "35_2_11/1/9", term "包括信用購入あつせんに係る業務に関し不正又は不誠実な行為をするおそれがあると認めるに足りる相当の理由がある法人として経済産業省令で定めるもの"
    en "a juridical person specified by METI Order as one for which there are reasonable grounds to find it likely to commit wrongful or unfaithful acts in the business of comprehensive credit purchase intermediation"]
def «第九号» (w : «第三十五条の二の十一の事実») («申請者» : Ref «民法».«人») : Prop :=
  «第三十三条の二».«第十号» w.«to第三十三条の二の事実» «申請者»

instance (w : «第三十五条の二の十一の事実») (p : Ref «民法».«人») : Decidable («第九号» w p) := by
  unfold «第九号»; infer_instance

/-- 第十号: 第三十五条の十六第一項及び第三項に規定する措置その他この法律に定める措置の円滑な実施を確保するために
必要な体制、苦情を適切かつ迅速に処理するために必要な体制その他の経済産業省令で定める体制が整備されていると認め
られない法人。 -/
@[provision "35_2_11/1/10", term "第三十五条の十六第一項及び第三項に規定する措置その他この法律に定める措置の円滑な実施を確保するために必要な体制、利用者又は購入者若しくは役務の提供を受ける者の苦情を適切かつ迅速に処理するために必要な体制その他の包括信用購入あつせんの公正かつ適確な実施を確保するために必要なものとして経済産業省令で定める体制が整備されていると認められない法人"
    en "a juridical person not found to have established the systems specified by METI Order as necessary to ensure fair and proper comprehensive credit purchase intermediation, such as systems necessary to ensure smooth implementation of the measures under Article 35-16(1) and (3) and other measures under this Act, and systems necessary to handle complaints appropriately and promptly"]
def «第十号» (w : «第三十五条の二の十一の事実») («申請者» : Ref «民法».«人») : Prop :=
  «民法».«法人» (w.«人としての事実» «申請者») ∧ ¬ «体制が整備されている» w «申請者»

instance (w : «第三十五条の二の十一の事実») (p : Ref «民法».«人») : Decidable («第十号» w p) := by
  unfold «第十号»; infer_instance

/-- 第十一号イ: 当該算定の方法が、利用者の支払能力に関する情報を高度な技術的手法を用いて分析することにより
利用者支払可能見込額を適確に算定することを可能とするものとして経済産業省令で定める基準に適合しないもので
あること（第三十条の五の四第一項第一号の基準）。 -/
@[provision "35_2_11/1/11/1", term "当該算定の方法が、利用者の支払能力に関する情報を高度な技術的手法を用いて分析することにより利用者支払可能見込額を適確に算定することを可能とするものとして経済産業省令で定める基準に適合しないものであること"
    en "the calculation method does not conform to the standard specified by METI Order as enabling accurate calculation of the user's estimated payable amount by analysing information on users' ability to pay with advanced technical methods"]
def «第十一号イ» (m : «利用者支払可能見込額の算定の方法及び体制») : Prop :=
  ¬ «第三十条の五の四».«第一号の基準に適合する» m

instance (m : «利用者支払可能見込額の算定の方法及び体制») : Decidable («第十一号イ» m) := by
  unfold «第十一号イ»; infer_instance

/-- 第十一号ロ: 当該算定を行う体制が、経済産業省令で定める基準に適合しないものであること（第三十条の五の四
第一項第二号の基準）。 -/
@[provision "35_2_11/1/11/2", term "当該算定を行う体制が、経済産業省令で定める基準に適合しないものであること"
    en "the system for performing the calculation does not conform to the standard specified by METI Order"]
def «第十一号ロ» (m : «利用者支払可能見込額の算定の方法及び体制») : Prop :=
  ¬ «第三十条の五の四».«第二号の基準に適合する» m

instance (m : «利用者支払可能見込額の算定の方法及び体制») : Decidable («第十一号ロ» m) := by
  unfold «第十一号ロ»; infer_instance

/-- 第十一号: 利用者支払可能見込額の算定について、次のいずれかに該当する法人（算定の方法及び体制 m について。
第三十五条の二の十二第二項が変更に係る方法及び体制について準用する。）。 -/
@[provision "35_2_11/1/11", term "利用者支払可能見込額の算定について、次のいずれかに該当する法人"
    en "a juridical person that, regarding the calculation of the user's estimated payable amount, falls under either of the following"]
def «第十一号» (w : «第三十五条の二の十一の事実») («申請者» : Ref «民法».«人»)
    (m : «利用者支払可能見込額の算定の方法及び体制») : Prop :=
  «民法».«法人» (w.«人としての事実» «申請者») ∧ («第十一号イ» m ∨ «第十一号ロ» m)

instance (w : «第三十五条の二の十一の事実») (p : Ref «民法».«人») (m : «利用者支払可能見込額の算定の方法及び体制») :
    Decidable («第十一号» w p m) := by
  unfold «第十一号»; infer_instance

/-- 第一項: 次の各号のいずれかに該当する（第十一号はその法人の算定の方法及び体制について）。 -/
@[provision "35_2_11/1", term "次の各号のいずれかに該当する"
    en "falls under any of the following items"]
def «各号のいずれかに該当する» («基準日» : Date) («資産の合計額から負債の合計額を控除した額の下限» : Int)
    (w : «第三十五条の二の十一の事実») («申請者» : Ref «民法».«人») : Prop :=
  «第一号» w «申請者» ∨ «第二号» w «申請者» ∨
  «第三号» «資産の合計額から負債の合計額を控除した額の下限» w «申請者» ∨
  «第四号» «基準日» w «申請者» ∨ «第五号» «基準日» w «申請者» ∨ «第六号» «基準日» w «申請者» ∨
  «第七号» «基準日» w «申請者» ∨ «第八号» w «申請者» ∨ «第九号» w «申請者» ∨ «第十号» w «申請者» ∨
  «第十一号» w «申請者» (w.«第三十五条の二の十一_利用者支払可能見込額の算定の方法及び体制» «申請者»)

instance («基準日» : Date) (g : Int) (w : «第三十五条の二の十一の事実») (p : Ref «民法».«人») :
    Decidable («各号のいずれかに該当する» «基準日» g w p) := by
  unfold «各号のいずれかに該当する»; infer_instance

/-! ## 申請と処分 -/

/-- 第一項: 第三十五条の二の九第一項の申請書を提出した者（第三十五条の二の三第一項の登録を受けようとする者が、
その申請の申請書を経済産業大臣（その登録の権限を第四十八条により行使する行政機関）に提出した。）。 -/
@[provision "35_2_11/1", term "第三十五条の二の九第一項の申請書を提出した者"
    en "a person who has submitted the written application under Article 35-2-9(1)"]
def «第三十五条の二の九第一項の申請書を提出した者» (w : «第三十五条の二の十一の事実») («申請者» : Ref «民法».«人»)
    («登録の申請» : Ref «登録の申請») : Prop :=
  «第三十五条の二の三第一項の登録を受けようとする者» w.«to第三十五条の二の三第一項の登録の申請の事実» «申請者» ∧
  «登録の申請» ∈ w.«提出した登録の申請» «申請者» ∧
  «申請書を経済産業大臣に提出した» w.«to第三十二条の登録の申請の事実» «第三十五条の二の三第一項の登録の権限» «申請者»
    «登録の申請»

instance (w : «第三十五条の二の十一の事実») (p : Ref «民法».«人») (a : Ref «登録の申請») :
    Decidable («第三十五条の二の九第一項の申請書を提出した者» w p a) := by
  unfold «第三十五条の二の九第一項の申請書を提出した者»; infer_instance

/-- 第一項: 申請書を提出した者が各号のいずれかに該当するとき、又は申請書等に虚偽の記載等があるとき（登録を
拒否すべき場合）。 -/
@[provision "35_2_11/1", term "第三十五条の二の九第一項の申請書を提出した者が次の各号のいずれかに該当するとき、又は当該申請書若しくはその添付書類のうちに重要な事項について虚偽の記載があり、若しくは重要な事実の記載が欠けているとき"
    en "where a person who has submitted the written application under Article 35-2-9(1) falls under any of the following items, or where the application or its attachments contain a false statement on an important matter or lack a statement of an important fact"]
def «登録を拒否すべき場合» («基準日» : Date) («資産の合計額から負債の合計額を控除した額の下限» : Int)
    (w : «第三十五条の二の十一の事実») («申請者» : Ref «民法».«人») («登録の申請» : Ref «登録の申請») : Prop :=
  «第三十五条の二の九第一項の申請書を提出した者» w «申請者» «登録の申請» ∧
  («各号のいずれかに該当する» «基準日» «資産の合計額から負債の合計額を控除した額の下限» w «申請者» ∨
    «第三十三条の二».«申請書等の虚偽記載等» w.«to第三十三条の二の事実» «登録の申請»)

instance («基準日» : Date) (g : Int) (w : «第三十五条の二の十一の事実») (p : Ref «民法».«人»)
    (a : Ref «登録の申請») : Decidable («登録を拒否すべき場合» «基準日» g w p a) := by
  unfold «登録を拒否すべき場合»; infer_instance

/-- 第一項: 経済産業大臣は、…ときは、その登録を拒否しなければならない。第三十五条の二の三第一項の登録の権限を
行使する行政機関（第四十八条）が申請者に対して負う。期限の定めはない。 -/
@[provision "35_2_11/1", term "経済産業大臣は、第三十五条の二の九第一項の申請書を提出した者が次の各号のいずれかに該当するとき、又は当該申請書若しくはその添付書類のうちに重要な事項について虚偽の記載があり、若しくは重要な事実の記載が欠けているときは、その登録を拒否しなければならない"
    en "the Minister of Economy, Trade and Industry shall refuse the registration where a person who has submitted the written application under Article 35-2-9(1) falls under any of the following items, or where the application or its attachments contain a false statement on an important matter or lack a statement of an important fact"]
def «登録を拒否する義務» («基準日» : Date) («資産の合計額から負債の合計額を控除した額の下限» : Int)
    (w : «第三十五条の二の十一の事実») («申請者» : Ref «民法».«人») («登録の申請» : Ref «登録の申請») :
    Option (Duty «民法».«人» «国家行政組織法».«行政機関») :=
  if «登録を拒否すべき場合» «基準日» «資産の合計額から負債の合計額を控除した額の下限» w «申請者» «登録の申請» then
    some { obligor := .organ («第四十八条_行使者» w.«to第四十八条の権限の事実»
             «第三十五条の二の三第一項の登録の権限» «申請者»)
           owedTo := .person «申請者»
           deadline := .continuing }
  else none

/-- 第一項の義務を満たす: 義務が生じていれば、登録を拒否した。 -/
@[provision "35_2_11/1"]
def «登録を拒否する義務を満たす» («基準日» : Date) («資産の合計額から負債の合計額を控除した額の下限» : Int)
    (w : «第三十五条の二の十一の事実») («申請者» : Ref «民法».«人») («登録の申請» : Ref «登録の申請») : Prop :=
  ∀ _d ∈ («登録を拒否する義務» «基準日» «資産の合計額から負債の合計額を控除した額の下限» w «申請者»
      «登録の申請»).toList,
    «第三十三条の二».«登録を拒否した» w.«to第三十三条の二の事実» «登録の申請»

instance («基準日» : Date) (g : Int) (w : «第三十五条の二の十一の事実») (p : Ref «民法».«人»)
    (a : Ref «登録の申請») : Decidable («登録を拒否する義務を満たす» «基準日» g w p a) := by
  unfold «登録を拒否する義務を満たす»; infer_instance

/-- 第二項（第十五条第三項の準用）: 経済産業大臣は、第三十五条の二の九第一項の規定による登録の申請があつた場合
において、登録を拒否したときは、遅滞なく、その理由を示して、その旨を申請者に通知しなければならない。第三十五条の
二の三第一項の登録の権限を行使する行政機関（第四十八条）が申請者に対して負う。 -/
@[provision "35_2_11/2", applies "15/3",
    term "第十五条第二項及び第三項の規定は、第三十五条の二の九第一項の規定による登録の申請があつた場合に準用する"
    en "Article 15(2) and (3) apply mutatis mutandis where an application for registration under Article 35-2-9(1) has been filed (the Minister shall notify a refused applicant without delay, stating the reasons)"]
def «拒否の通知の義務» (w : «第三十五条の二の十一の事実») («申請者» : Ref «民法».«人»)
    («登録の申請» : Ref «登録の申請») : Option (Duty «民法».«人» «国家行政組織法».«行政機関») :=
  if «第三十五条の二の九第一項の申請書を提出した者» w «申請者» «登録の申請» ∧
      «第三十三条の二».«登録を拒否した» w.«to第三十三条の二の事実» «登録の申請» then
    some { obligor := .organ («第四十八条_行使者» w.«to第四十八条の権限の事実»
             «第三十五条の二の三第一項の登録の権限» «申請者»)
           owedTo := .person «申請者»
           deadline := .withoutDelay }
  else none

/-- 第二項（第十五条第三項の準用）の義務を満たす: 義務が生じたときは、遅滞なく、理由を示して通知した（通知の
事実は登録の申請に共通の第三十三条の二の事実による。）。 -/
@[provision "35_2_11/2", applies "15/3"]
def «拒否の通知の義務を満たす» (w : «第三十五条の二の十一の事実») («申請者» : Ref «民法».«人»)
    («登録の申請» : Ref «登録の申請») : Prop :=
  ∀ d ∈ («拒否の通知の義務» w «申請者» «登録の申請»).toList,
    (∃ f ∈ (w.«第三十三条の二_登録を拒否した旨を通知した日» «登録の申請»).toList,
      d.deadline.metBy f (w.«第三十三条の二_拒否の旨を遅滞なく通知した» «登録の申請») = true) ∧
    w.«第三十三条の二_拒否の理由を示した» «登録の申請» = true

instance (w : «第三十五条の二の十一の事実») (p : Ref «民法».«人») (a : Ref «登録の申請») :
    Decidable («拒否の通知の義務を満たす» w p a) := by
  unfold «拒否の通知の義務を満たす»; infer_instance

end «第三十五条の二の十一»

end «割賦販売法»
