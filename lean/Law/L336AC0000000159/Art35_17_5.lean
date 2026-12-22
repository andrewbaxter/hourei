import Horei
import Law.L129AC0000000089.Persons
import Law.L323AC0000000120.Organs
import Law.L336AC0000000159.Art15
import Law.L336AC0000000159.Art32
import Law.L336AC0000000159.Art33_2
import Law.L336AC0000000159.Art35_17_2
import Law.L336AC0000000159.Art35_17_3

/-!
# 割賦販売法 第三十五条の十七の五（登録の拒否） — クレジットカード番号等取扱契約締結事業者の登録の拒否

第一項（登録の拒否の義務、第一号〜第八号、第五号イ〜ホ）と第二項（第十五条第三項（拒否の通知）の準用）を
符号化する。

定義規定:
* 「クレジットカード番号等取扱契約締結事業者」（第一項第五号ニ括弧書「以下同じ。」）と「クレジットカード番号等
  取扱契約」（第一項第八号括弧書「以下同じ。」）の定義規定は本条にあるが、両語は第三十五条の十七の二が既に
  `«クレジットカード番号等取扱契約締結事業者»`・`«クレジットカード番号等取扱契約»`（同条第一項を引用）として
  定義しているので、本条では再定義しない。

関係による符号化（`Horei.Relation`）:
* 各号は、判断の日（`«基準日»`）、状況 `«第三十五条の十七の五の事実»` とその者（`Ref «民法».«人»`）についての
  述語とし、申請者にもクレジットカード番号等取扱契約締結事業者にも同じ述語を用いる（第三十五条の十七の十・十一が
  用いる。）。状況は第三十三条の二の `«第三十三条の二の事実»`（人の別、営業所、刑、破産、役員、暴力団員との関係、
  事業活動の支配、暴力団員等を使用するおそれ、登録の申請とこれに対する処分・通知）と第三十五条の十七の三の
  `«第三十五条の十七の三の事実»`（前条の登録の申請）を拡張する。参照符号化の `«法人としての事実»`（第三十三条の二の
  法人の記録を `«共通»` として持つ。）、`«役員であつたクレジットカード番号等取扱契約締結事業者の登録の取消し»`、
  `«事業者の事実»`、`«登録の申請の審査に関する事実»` と処分の列挙型は廃し、人・取消し・申請の事実になつた。
  第三十五条の十七の十・十一等は、`«事業者の事実»` に代えてこの状況を拡張すること。
* 第三十三条の二と文言が同じ号は同条の号の定義を呼ぶ: 第一号＝同条第一号、第二号＝同条第二号、第五号イ・ロ・ホ＝
  同条第七号イ・ロ・ホ、第六号＝同条第八号、第七号＝同条第九号。文言が異なる号は本条で書く: 第三号（第三十五条の
  十七の十一の取消し）、第四号（この法律の規定による罰金に限る。第三十三条の二第六号は貸金業法を含む。）、第五号ハ
  （貸金業法を含まない。）、第五号ニ（第三十五条の十七の十一の取消し）、第八号（経済産業省令で定める体制）。
* 申請書の虚偽の記載・重要な事実の記載の欠落、申請に対する処分（登録か登録の拒否か）、第二項の通知（日、遅滞
  なく、理由）は、その登録の申請（第三十二条の実体 `«登録の申請»`）の事実であり、第三十三条の二が申請の事実として
  既に問うので、それを用いる（申請が別であれば別の答えになる。）。
* 第五号の「役員」は第三十二条第一項第四号括弧書の `«役員»`（第三章の四第二節において同じ。）。役員は状況の人
  （`«この状況の人»`）のうちから探す。

循環の扱い（第三十五条の十七の五・十・十一）: 第三号・第五号ニは第三十五条の十七の十一第一項又は第二項の規定に
よる登録の取消しを引き、同条第一項第一号・第三十五条の十七の十は本条の号を引く。import を本条→第三十五条の十七の
十・十一の一方向にするため、取消しの実体 `«第三十五条の十七の十一の規定による登録の取消し»` と、受けたこと（人の
事実）・取消しの日（取消しの事実）を本モジュールに置く。同条の移行ではこの実体を用い、同条第三項の通知等は取消しの
事実として同条で置くこと（参照符号化は通知の列挙型 `«第三十五条の十七の十一第三項の通知»` も本条に置いていた。）。
同条による取消しはすべて同条第一項又は第二項によるので、取消しがあればその規定による取消しと読む。

読み方:
* 刑の「執行を終わり、又は執行を受けることがなくなつた日から五年を経過しない」は、執行中・執行猶予中を含む
  （第三十三条の二の `«刑の執行終了等から五年を経過しない»`。）。刑は刑法のプレースホルダーの事実による。第四号の
  「この法律の規定により」は第十五条の `«この法律の規定による罰金の刑である»`。第五号ハは、刑が違反した規定（いずれか）
  が列挙された法令（この法律、暴力団員による不当な行為の防止等に関する法律、刑法、暴力行為等処罰に関する法律。定数は
  第三十三条の二のもの）に属し、除外される二つの規定でないこと（参照符号化の根拠法令の列挙型は廃した。）。
* 第五号ニ「その処分のあつた日前三十日以内に…役員であつた」は第三十三条の二の
  `«処分のあつた日前三十日以内に役員であつた»`（第三十二条の役員の地位を退いた日（民法の `«地位を退いた日»`）が処分の
  日の三十日前の日以後であり、又はなお役員である。）。取り消された者は状況の人のうちから探す（取消しの後は
  クレジットカード番号等取扱契約締結事業者でないので、そうであることは問わない。）。参照符号化は取消しの記録に役員の
  記録の写しと役員を退いた日を持つていたが、人の同一性と民法の共通の事実で判断する。
* 第八号の「クレジットカード番号等取扱契約の締結に係る業務及び第三十五条の十七の八第一項又は第三項の規定による
  調査の適確な実施を確保するために必要なものとして経済産業省令で定める体制」は委任事項で、整備されていると
  認められるかをその法人についての一つの入力とする。
* 第一項の拒否の義務には期限の定めがなく `.continuing`。基準日は判断をする日。義務は前条の登録の権限
  （`«第三十五条の十七の二の登録の権限»`）を第四十八条により行使する行政機関（`«第四十八条_行使者»`）が申請者に
  対して負う（第三十三条の二と同じ。）。
* 第二項: 第十五条第三項（不許可の処分の通知）は「不許可の処分」を登録の拒否と読む（明示の読替えはない。）。
  同項の定義は第十一条の許可の申請についてのものなので、準用される規定を登録の拒否について書き、`applies "15/3"` を
  付ける（第三十三条の二第二項と同じ。）。
* 参照符号化の `lint: allow duplicate-field`（第五号ニの役員を退いた日、第一項の申請書の虚偽記載等の欄）は、それらが
  共通の事実・第三十三条の二の申請の事実になつたので削除した。第八号の `lint: allow reference` は、報告されなくなつた
  ので削除した。
-/


open Horei

namespace «割賦販売法»

instrument "336AC0000000159" "336AC0000000159_20250601_504AC0000000068" "法律" "割賦販売法"

/-! ## 第三十五条の十七の十一の取消し（循環のため本モジュールに置く） -/

/-- 第三号・第五号ニ: 第三十五条の十七の十一第一項又は第二項の規定による一の登録（第三十五条の十七の二の登録）の
取消し。 -/
@[provision "35_17_5/1/3", term "取消し" en "rescission", entity]
structure «第三十五条の十七の十一の規定による登録の取消し» where
  deriving Repr, DecidableEq

namespace «第三十五条の十七の五»

/-! ## 事実 -/

/-- 第一項・第二項の判断に必要な、登録の申請をした者又はクレジットカード番号等取扱契約締結事業者とその役員等に
関する事実（人ごと、取消しごと、申請ごと）。第三十三条の二と第三十五条の十七の三の事実を拡張する。 -/
@[provision "35_17_5/1", situation]
structure «第三十五条の十七の五の事実» extends «第三十三条の二».«第三十三条の二の事実»,
    «第三十五条の十七の三の事実» where
  /-- 第三号・第五号ニ: その者が第三十五条の十七の十一第一項又は第二項の規定により受けた登録の取消し（すべて）。 -/
  «第三十五条の十七の十一の規定により受けた登録の取消し» :
    Ref «民法».«人» → List (Ref «第三十五条の十七の十一の規定による登録の取消し»)
  /-- 第三号・第五号ニ: その取消しの日（処分のあつた日）。 -/
  «第三十五条の十七の十一の規定による登録の取消しの日» :
    Ref «第三十五条の十七の十一の規定による登録の取消し» → Date
  /-- 第八号: その法人について、クレジットカード番号等取扱契約の締結に係る業務及び第三十五条の十七の八第一項又は
  第三項の規定による調査の適確な実施を確保するために必要なものとして経済産業省令で定める体制が整備されていると
  認められるか（委任事項。判断を要する。）。 -/
  «クレジットカード番号等取扱契約の締結に係る業務等の体制が整備されていると認められる» : Ref «民法».«人» → Bool
attribute [provision "35_17_5/1/3", term "第三十五条の十七の十一第一項又は第二項の規定により登録を取り消され"
    en "had the registration rescinded under Article 35-17-11(1) or (2)"]
  «割賦販売法».«第三十五条の十七の五».«第三十五条の十七の五の事実».«第三十五条の十七の十一の規定により受けた登録の取消し»
attribute [provision "35_17_5/1/3", term "取消しの日"
    en "date of the rescission of registration"]
  «割賦販売法».«第三十五条の十七の五».«第三十五条の十七の五の事実».«第三十五条の十七の十一の規定による登録の取消しの日»
attribute [provision "35_17_5/1/8", term "クレジットカード番号等取扱契約（第三十五条の十七の二各号に規定する契約をいう。以下同じ。）の締結に係る業務及び第三十五条の十七の八第一項又は第三項の規定による調査の適確な実施を確保するために必要なものとして経済産業省令で定める体制が整備されていると認められ"
    en "found to have in place the systems specified by METI Order as necessary to ensure proper conduct of the business of concluding credit card number handling contracts and of investigations under Article 35-17-8(1) or (3)"]
  «割賦販売法».«第三十五条の十七の五».«第三十五条の十七の五の事実».«クレジットカード番号等取扱契約の締結に係る業務等の体制が整備されていると認められる»

/-! ## 委任事項 -/

/-- 第八号: クレジットカード番号等取扱契約の締結に係る業務及び第三十五条の十七の八第一項又は第三項の規定による調査
の適確な実施を確保するために必要なものとして経済産業省令で定める体制が整備されている（割賦販売法施行規則が
定める。）。 -/
@[provision "35_17_5/1/8", term "クレジットカード番号等取扱契約（第三十五条の十七の二各号に規定する契約をいう。以下同じ。）の締結に係る業務及び第三十五条の十七の八第一項又は第三項の規定による調査の適確な実施を確保するために必要なものとして経済産業省令で定める体制" en "systems specified by METI Order as necessary to ensure proper conduct of credit card number handling contract business and investigations" status "delegated"]
def «体制が整備されている» (w : «第三十五条の十七の五の事実») («法人» : Ref «民法».«人») : Prop :=
  w.«クレジットカード番号等取扱契約の締結に係る業務等の体制が整備されていると認められる» «法人» = true

instance (w : «第三十五条の十七の五の事実») (p : Ref «民法».«人») : Decidable («体制が整備されている» w p) := by
  unfold «体制が整備されている»; infer_instance

/-! ## 刑 -/

/-- 第五号ハ: この法律若しくは暴力団員による不当な行為の防止等に関する法律の規定（同法第三十二条の三第七項及び
第三十二条の十一第一項の規定を除く。）に違反し、又は刑法若しくは暴力行為等処罰に関する法律の罪を犯し、処せられた
罰金の刑である。 -/
@[provision "35_17_5/1/5/3", term "この法律若しくは暴力団員による不当な行為の防止等に関する法律の規定（同法第三十二条の三第七項及び第三十二条の十一第一項の規定を除く。）に違反し、又は刑法若しくは暴力行為等処罰に関する法律の罪を犯し、罰金の刑に処せられ"
    en "fined for violating this Act or the Act on Prevention of Unjust Acts by Organized Crime Group Members (excluding Article 32-3(7) and Article 32-11(1) of that Act), or for committing a crime under the Penal Code or the Act on Punishment of Physical Violence and Others"]
def «第五号ハの罰金の刑» (w : «刑法».«刑の事実») (k : Ref «刑法».«刑») : Prop :=
  «刑法».«罰金の刑である» w k ∧
  ∃ r ∈ w.«違反した規定» k,
    w.«規定の属する法令» r ∈
      [«この法律», «第三十三条の二».«第三十三条の二_暴力団員による不当な行為の防止等に関する法律»,
       «第三十三条の二».«第三十三条の二_刑法», «第三十三条の二».«第三十三条の二_暴力行為等処罰に関する法律»] ∧
    r ∉ [«第三十三条の二».«暴力団員による不当な行為の防止等に関する法律第三十二条の三第七項»,
         «第三十三条の二».«暴力団員による不当な行為の防止等に関する法律第三十二条の十一第一項»]

instance (w : «刑法».«刑の事実») (k : Ref «刑法».«刑») : Decidable («第五号ハの罰金の刑» w k) := by
  unfold «第五号ハの罰金の刑»; infer_instance

/-! ## 第一項各号 -/

/-- 第一号: 法人でない者（第三十三条の二第一号と同じ。）。 -/
@[provision "35_17_5/1/1", term "法人でない者"
    en "a person that is not a juridical person"]
def «第一号» (w : «第三十五条の十七の五の事実») («申請者» : Ref «民法».«人») : Prop :=
  «第三十三条の二».«第一号» w.«to第三十三条の二の事実» «申請者»

instance (w : «第三十五条の十七の五の事実») (p : Ref «民法».«人») : Decidable («第一号» w p) := by
  unfold «第一号»; infer_instance

/-- 第二号: 外国法人である場合には、国内に営業所を有しない者（第三十三条の二第二号と同じ。）。 -/
@[provision "35_17_5/1/2", term "外国法人である場合には、国内に営業所を有しない者"
    en "in the case of a foreign juridical person, a person that has no business office in Japan"]
def «第二号» (w : «第三十五条の十七の五の事実») («申請者» : Ref «民法».«人») : Prop :=
  «第三十三条の二».«第二号» w.«to第三十三条の二の事実» «申請者»

instance (w : «第三十五条の十七の五の事実») (p : Ref «民法».«人») : Decidable («第二号» w p) := by
  unfold «第二号»; infer_instance

/-- 第三号: 第三十五条の十七の十一第一項又は第二項の規定により登録を取り消され、その取消しの日から五年を経過しない
法人。 -/
@[provision "35_17_5/1/3", term "第三十五条の十七の十一第一項又は第二項の規定により登録を取り消され、その取消しの日から五年を経過しない法人"
    en "a juridical person whose registration was rescinded under Article 35-17-11(1) or (2), where five years have not passed since the date of rescission"]
def «第三号» («基準日» : Date) (w : «第三十五条の十七の五の事実») («申請者» : Ref «民法».«人») : Prop :=
  «民法».«法人» (w.«人としての事実» «申請者») ∧
  ∃ c ∈ w.«第三十五条の十七の十一の規定により受けた登録の取消し» «申請者»,
    notYetElapsedYears (w.«第三十五条の十七の十一の規定による登録の取消しの日» c) 5 «基準日»

instance («基準日» : Date) (w : «第三十五条の十七の五の事実») (p : Ref «民法».«人») :
    Decidable («第三号» «基準日» w p) := by
  unfold «第三号»; infer_instance

/-- 第四号: この法律の規定により罰金の刑に処せられ、その刑の執行を終わり、又は執行を受けることがなくなつた日から
五年を経過しない法人。 -/
@[provision "35_17_5/1/4", term "この法律の規定により罰金の刑に処せられ、その刑の執行を終わり、又は執行を受けることがなくなつた日から五年を経過しない法人"
    en "a juridical person sentenced to a fine under this Act, where five years have not passed since the date the sentence was served or ceased to be enforceable"]
def «第四号» («基準日» : Date) (w : «第三十五条の十七の五の事実») («申請者» : Ref «民法».«人») : Prop :=
  «民法».«法人» (w.«人としての事実» «申請者») ∧
  ∃ k ∈ w.«処せられた刑» «申請者»,
    «第十五条».«この法律の規定による罰金の刑である» w.«to刑の事実» k ∧
    «第三十三条の二».«刑の執行終了等から五年を経過しない» «基準日» w.«to刑の事実» k

instance («基準日» : Date) (w : «第三十五条の十七の五の事実») (p : Ref «民法».«人») :
    Decidable («第四号» «基準日» w p) := by
  unfold «第四号»; infer_instance

/-- 第五号イ: 破産手続開始の決定を受けて復権を得ない者（第三十三条の二第七号イと同じ。）。 -/
@[provision "35_17_5/1/5/1", term "破産手続開始の決定を受けて復権を得ない者"
    en "a person subject to an order commencing bankruptcy proceedings who has not been restored to rights"]
def «第五号イ» («基準日» : Date) (w : «第三十五条の十七の五の事実») («役員» : Ref «民法».«人») : Prop :=
  «第三十三条の二».«第七号イ» «基準日» w.«to第三十三条の二の事実» «役員»

instance («基準日» : Date) (w : «第三十五条の十七の五の事実») (p : Ref «民法».«人») :
    Decidable («第五号イ» «基準日» w p) := by
  unfold «第五号イ»; infer_instance

/-- 第五号ロ: 拘禁刑以上の刑に処せられ、その刑の執行を終わり、又は執行を受けることがなくなつた日から五年を経過
しない者（第三十三条の二第七号ロと同じ。）。 -/
@[provision "35_17_5/1/5/2", term "拘禁刑以上の刑に処せられ、その刑の執行を終わり、又は執行を受けることがなくなつた日から五年を経過しない者"
    en "a person sentenced to imprisonment or a heavier punishment, where five years have not passed since the date the sentence was served or ceased to be enforceable"]
def «第五号ロ» («基準日» : Date) (w : «第三十五条の十七の五の事実») («役員» : Ref «民法».«人») : Prop :=
  «第三十三条の二».«第七号ロ» «基準日» w.«to第三十三条の二の事実» «役員»

instance («基準日» : Date) (w : «第三十五条の十七の五の事実») (p : Ref «民法».«人») :
    Decidable («第五号ロ» «基準日» w p) := by
  unfold «第五号ロ»; infer_instance

/-- 第五号ハ: この法律若しくは暴力団員による不当な行為の防止等に関する法律の規定（同法第三十二条の三第七項及び
第三十二条の十一第一項の規定を除く。）に違反し、又は刑法若しくは暴力行為等処罰に関する法律の罪を犯し、罰金の刑に
処せられ、その刑の執行を終わり、又は執行を受けることがなくなつた日から五年を経過しない者。 -/
@[provision "35_17_5/1/5/3", term "この法律若しくは暴力団員による不当な行為の防止等に関する法律の規定（同法第三十二条の三第七項及び第三十二条の十一第一項の規定を除く。）に違反し、又は刑法若しくは暴力行為等処罰に関する法律の罪を犯し、罰金の刑に処せられ、その刑の執行を終わり、又は執行を受けることがなくなつた日から五年を経過しない者"
    en "a person fined for the listed violations or crimes, where five years have not passed since the date the sentence was served or ceased to be enforceable"]
def «第五号ハ» («基準日» : Date) (w : «第三十五条の十七の五の事実») («役員» : Ref «民法».«人») : Prop :=
  ∃ k ∈ w.«処せられた刑» «役員»,
    «第五号ハの罰金の刑» w.«to刑の事実» k ∧
    «第三十三条の二».«刑の執行終了等から五年を経過しない» «基準日» w.«to刑の事実» k

instance («基準日» : Date) (w : «第三十五条の十七の五の事実») (p : Ref «民法».«人») :
    Decidable («第五号ハ» «基準日» w p) := by
  unfold «第五号ハ»; infer_instance

/-- 第五号ニ: クレジットカード番号等取扱契約締結事業者が第三十五条の十七の十一第一項又は第二項の規定により登録を
取り消された場合において、その処分のあつた日前三十日以内にそのクレジットカード番号等取扱契約締結事業者の役員で
あつた者で、その処分のあつた日から五年を経過しないもの。取り消された者は状況の人のうちから探す。 -/
@[provision "35_17_5/1/5/4", term "クレジットカード番号等取扱契約締結事業者（第三十五条の十七の二の登録を受けた者をいう。以下同じ。）が第三十五条の十七の十一第一項又は第二項の規定により登録を取り消された場合において、その処分のあつた日前三十日以内にそのクレジットカード番号等取扱契約締結事業者の役員であつた者で、その処分のあつた日から五年を経過しないもの"
    en "where a credit card number handling contract concluding business operator (a person registered under Article 35-17-2) has had its registration rescinded under Article 35-17-11(1) or (2), a person who was its officer within 30 days before the disposition, where five years have not passed since the disposition"]
def «第五号ニ» («基準日» : Date) (w : «第三十五条の十七の五の事実») («役員» : Ref «民法».«人») : Prop :=
  ∃ q ∈ w.«この状況の人», ∃ c ∈ w.«第三十五条の十七の十一の規定により受けた登録の取消し» q,
    «第三十三条の二».«処分のあつた日前三十日以内に役員であつた» w.«to第三十三条の二の事実»
      (w.«第三十五条の十七の十一の規定による登録の取消しの日» c) q «役員» ∧
    notYetElapsedYears (w.«第三十五条の十七の十一の規定による登録の取消しの日» c) 5 «基準日»

instance («基準日» : Date) (w : «第三十五条の十七の五の事実») (p : Ref «民法».«人») :
    Decidable («第五号ニ» «基準日» w p) := by
  unfold «第五号ニ»; infer_instance

/-- 第五号ホ: 暴力団員等（第三十三条の二第七号ホと同じ。）。 -/
@[provision "35_17_5/1/5/5", term "暴力団員等"
    en "organized crime group member, etc."]
def «第五号ホ» («基準日» : Date) (w : «第三十五条の十七の五の事実») («役員» : Ref «民法».«人») : Prop :=
  «割賦販売法».«暴力団員等» «基準日» w.«to第三十三条の二の事実».«to第五十二条の六十九の事実» «役員»

instance («基準日» : Date) (w : «第三十五条の十七の五の事実») (p : Ref «民法».«人») :
    Decidable («第五号ホ» «基準日» w p) := by
  unfold «第五号ホ»; infer_instance

/-- 第五号: その法人の役員であつて、イからホまでのいずれかに該当する者。 -/
@[provision "35_17_5/1/5", term "役員のうちに次のいずれかに該当する者"
    en "an officer who falls under any of the following"]
def «欠格の役員» («基準日» : Date) (w : «第三十五条の十七の五の事実») («法人» «役員» : Ref «民法».«人») :
    Prop :=
  «割賦販売法».«役員» w.«to第三十二条の役員の事実» «法人» «役員» ∧
  («第五号イ» «基準日» w «役員» ∨ «第五号ロ» «基準日» w «役員» ∨ «第五号ハ» «基準日» w «役員» ∨
    «第五号ニ» «基準日» w «役員» ∨ «第五号ホ» «基準日» w «役員»)

instance («基準日» : Date) (w : «第三十五条の十七の五の事実») (c p : Ref «民法».«人») :
    Decidable («欠格の役員» «基準日» w c p) := by
  unfold «欠格の役員»; infer_instance

/-- 第五号: 役員のうちに次のいずれかに該当する者のある法人。役員は状況の人のうちから探す。 -/
@[provision "35_17_5/1/5", term "役員のうちに次のいずれかに該当する者のある法人"
    en "a juridical person with an officer who falls under any of the following"]
def «第五号» («基準日» : Date) (w : «第三十五条の十七の五の事実») («申請者» : Ref «民法».«人») : Prop :=
  «民法».«法人» (w.«人としての事実» «申請者») ∧
  ∃ o ∈ w.«この状況の人», «欠格の役員» «基準日» w «申請者» o

instance («基準日» : Date) (w : «第三十五条の十七の五の事実») (p : Ref «民法».«人») :
    Decidable («第五号» «基準日» w p) := by
  unfold «第五号»; infer_instance

/-- 第六号: 暴力団員等がその事業活動を支配する法人（第三十三条の二第八号と同じ。）。 -/
@[provision "35_17_5/1/6", term "暴力団員等がその事業活動を支配する法人"
    en "a juridical person whose business activities are controlled by an organized crime group member, etc."]
def «第六号» («基準日» : Date) (w : «第三十五条の十七の五の事実») («申請者» : Ref «民法».«人») : Prop :=
  «第三十三条の二».«第八号» «基準日» w.«to第三十三条の二の事実» «申請者»

instance («基準日» : Date) (w : «第三十五条の十七の五の事実») (p : Ref «民法».«人») :
    Decidable («第六号» «基準日» w p) := by
  unfold «第六号»; infer_instance

/-- 第七号: 暴力団員等をその業務に従事させ、又はその業務の補助者として使用するおそれのある法人（第三十三条の二
第九号と同じ。）。 -/
@[provision "35_17_5/1/7", term "暴力団員等をその業務に従事させ、又はその業務の補助者として使用するおそれのある法人"
    en "a juridical person likely to engage organized crime group members, etc. in its business or use them as assistants in its business"]
def «第七号» (w : «第三十五条の十七の五の事実») («申請者» : Ref «民法».«人») : Prop :=
  «第三十三条の二».«第九号» w.«to第三十三条の二の事実» «申請者»

instance (w : «第三十五条の十七の五の事実») (p : Ref «民法».«人») : Decidable («第七号» w p) := by
  unfold «第七号»; infer_instance

/-- 第八号: クレジットカード番号等取扱契約（第三十五条の十七の二各号に規定する契約をいう。以下同じ。）の締結に係る
業務及び第三十五条の十七の八第一項又は第三項の規定による調査の適確な実施を確保するために必要なものとして経済
産業省令で定める体制が整備されていると認められない法人。 -/
@[provision "35_17_5/1/8", term "クレジットカード番号等取扱契約（第三十五条の十七の二各号に規定する契約をいう。以下同じ。）の締結に係る業務及び第三十五条の十七の八第一項又は第三項の規定による調査の適確な実施を確保するために必要なものとして経済産業省令で定める体制が整備されていると認められない法人"
    en "a juridical person not found to have in place the systems specified by METI Order as necessary to ensure proper conduct of the business of concluding credit card number handling contracts and of investigations under Article 35-17-8(1) or (3)"]
def «第八号» (w : «第三十五条の十七の五の事実») («申請者» : Ref «民法».«人») : Prop :=
  «民法».«法人» (w.«人としての事実» «申請者») ∧ ¬ «体制が整備されている» w «申請者»

instance (w : «第三十五条の十七の五の事実») (p : Ref «民法».«人») : Decidable («第八号» w p) := by
  unfold «第八号»; infer_instance

/-- 第一項: 次の各号のいずれかに該当する。 -/
@[provision "35_17_5/1", term "次の各号のいずれかに該当する"
    en "falls under any of the following items"]
def «各号のいずれかに該当する» («基準日» : Date) (w : «第三十五条の十七の五の事実») («申請者» : Ref «民法».«人») :
    Prop :=
  «第一号» w «申請者» ∨ «第二号» w «申請者» ∨ «第三号» «基準日» w «申請者» ∨ «第四号» «基準日» w «申請者» ∨
  «第五号» «基準日» w «申請者» ∨ «第六号» «基準日» w «申請者» ∨ «第七号» w «申請者» ∨ «第八号» w «申請者»

instance («基準日» : Date) (w : «第三十五条の十七の五の事実») (p : Ref «民法».«人») :
    Decidable («各号のいずれかに該当する» «基準日» w p) := by
  unfold «各号のいずれかに該当する»; infer_instance

/-! ## 申請と処分 -/

/-- 第一項: 第三十五条の十七の三第一項の申請書を提出した者（第三十五条の十七の二の登録を受けようとする者が、その
申請（前条の登録の申請）の申請書を経済産業大臣（前条の登録の権限を第四十八条により行使する行政機関）に提出した。）。 -/
@[provision "35_17_5/1", term "第三十五条の十七の三第一項の申請書を提出した者"
    en "a person who has submitted the written application under Article 35-17-3(1)"]
def «第三十五条の十七の三第一項の申請書を提出した者» (w : «第三十五条の十七の五の事実»)
    («申請者» : Ref «民法».«人») («登録の申請» : Ref «登録の申請») : Prop :=
  «第三十五条の十七の三».«前条の登録を受けようとする者» w.«to第三十五条の十七の三の事実» «申請者» ∧
  «第三十五条の十七の三».«提出した前条の登録の申請» w.«to第三十五条の十七の三の事実» «申請者» «登録の申請» ∧
  «第三十五条の十七の三».«申請書を経済産業大臣に提出した» w.«to第三十五条の十七の三の事実» «申請者» «登録の申請»

instance (w : «第三十五条の十七の五の事実») (p : Ref «民法».«人») (a : Ref «登録の申請») :
    Decidable («第三十五条の十七の三第一項の申請書を提出した者» w p a) := by
  unfold «第三十五条の十七の三第一項の申請書を提出した者»; infer_instance

/-- 第一項: 当該申請書若しくはその添付書類のうちに重要な事項について虚偽の記載があり、若しくは重要な事実の記載が
欠けている（申請の事実。第三十三条の二と同じ問い。）。 -/
@[provision "35_17_5/1", term "当該申請書若しくはその添付書類のうちに重要な事項について虚偽の記載があり、若しくは重要な事実の記載が欠けている"
    en "the application or its attachments contain a false statement on an important matter or lack a statement of an important fact"]
def «申請書等の虚偽記載等» (w : «第三十五条の十七の五の事実») («登録の申請» : Ref «登録の申請») : Prop :=
  «第三十三条の二».«申請書等の虚偽記載等» w.«to第三十三条の二の事実» «登録の申請»

instance (w : «第三十五条の十七の五の事実») (a : Ref «登録の申請») : Decidable («申請書等の虚偽記載等» w a) := by
  unfold «申請書等の虚偽記載等»; infer_instance

/-- 第一項: 申請書を提出した者が各号のいずれかに該当するとき、又は申請書等に虚偽の記載等があるとき（登録を拒否
すべき場合）。 -/
@[provision "35_17_5/1", term "第三十五条の十七の三第一項の申請書を提出した者が次の各号のいずれかに該当するとき、又は当該申請書若しくはその添付書類のうちに重要な事項について虚偽の記載があり、若しくは重要な事実の記載が欠けているとき"
    en "where the person who submitted the written application under Article 35-17-3(1) falls under any of the following items, or the application or its attachments contain a false statement on an important matter or lack a statement of an important fact"]
def «登録を拒否すべき場合» («基準日» : Date) (w : «第三十五条の十七の五の事実») («申請者» : Ref «民法».«人»)
    («登録の申請» : Ref «登録の申請») : Prop :=
  «第三十五条の十七の三第一項の申請書を提出した者» w «申請者» «登録の申請» ∧
  («各号のいずれかに該当する» «基準日» w «申請者» ∨ «申請書等の虚偽記載等» w «登録の申請»)

instance («基準日» : Date) (w : «第三十五条の十七の五の事実») (p : Ref «民法».«人») (a : Ref «登録の申請») :
    Decidable («登録を拒否すべき場合» «基準日» w p a) := by
  unfold «登録を拒否すべき場合»; infer_instance

/-- 第一項: 経済産業大臣は、…ときは、その登録を拒否しなければならない。前条の登録の権限を行使する行政機関
（第四十八条）が申請者に対して負う。期限の定めはない。 -/
@[provision "35_17_5/1", term "経済産業大臣は、第三十五条の十七の三第一項の申請書を提出した者が次の各号のいずれかに該当するとき、又は当該申請書若しくはその添付書類のうちに重要な事項について虚偽の記載があり、若しくは重要な事実の記載が欠けているときは、その登録を拒否しなければならない"
    en "the Minister of Economy, Trade and Industry shall refuse registration where the applicant falls under any of the items, or the application or its attachments contain a false statement on an important matter or lack a statement of an important fact"]
def «登録を拒否する義務» («基準日» : Date) (w : «第三十五条の十七の五の事実») («申請者» : Ref «民法».«人»)
    («登録の申請» : Ref «登録の申請») : Option (Duty «民法».«人» «国家行政組織法».«行政機関») :=
  if «登録を拒否すべき場合» «基準日» w «申請者» «登録の申請» then
    some { obligor := .organ («第四十八条_行使者» w.«to第四十八条の権限の事実» «第三十五条の十七の二の登録の権限» «申請者»)
           owedTo := .person «申請者»
           deadline := .continuing }
  else none

/-- 第一項の義務を満たす: 義務が生じていれば、登録を拒否した。 -/
@[provision "35_17_5/1"]
def «登録を拒否する義務を満たす» («基準日» : Date) (w : «第三十五条の十七の五の事実») («申請者» : Ref «民法».«人»)
    («登録の申請» : Ref «登録の申請») : Prop :=
  ∀ _d ∈ («登録を拒否する義務» «基準日» w «申請者» «登録の申請»).toList, «第三十三条の二».«登録を拒否した» w.«to第三十三条の二の事実» «登録の申請»

instance («基準日» : Date) (w : «第三十五条の十七の五の事実») (p : Ref «民法».«人») (a : Ref «登録の申請») :
    Decidable («登録を拒否する義務を満たす» «基準日» w p a) := by
  unfold «登録を拒否する義務を満たす»; infer_instance

/-! ## 第二項 -/

/-- 第二項（第十五条第三項の準用）: 経済産業大臣は、第三十五条の十七の三第一項の規定による登録の申請があつた場合
において、登録を拒否したときは、遅滞なく、その理由を示して、その旨を申請者に通知しなければならない。前条の登録の
権限を行使する行政機関（第四十八条）が申請者に対して負う。 -/
@[provision "35_17_5/2", term "第十五条第三項の規定は、第三十五条の十七の三第一項の規定による登録の申請があつた場合に準用する" en "Article 15(3) applies mutatis mutandis where an application for registration under Article 35-17-3(1) has been filed", entity]
structure «第三十五条の十七の五第二項の準用» where
  deriving Repr, DecidableEq

@[provision "35_17_5/2", applies "15/3" reading "第十一条の許可の申請" "第三十五条の十七の三第一項の規定による登録の申請" reading "許可" "登録",
  term "経済産業大臣は、第三十五条の十七の三第一項の規定による登録の申請があつた場合において、不登録の処分をしたときは、遅滞なく、その理由を示して、その旨を申請者に通知しなければならない"
  en "where an application for registration under Article 35-17-3(1) has been filed and the Minister of Economy, Trade and Industry has made a disposition of non-registration, the Minister shall notify the applicant to that effect without delay, stating the reasons"]
def «拒否の通知の義務» (w : «第三十五条の十七の五の事実») («申請者» : Ref «民法».«人»)
    («登録の申請» : Ref «登録の申請») : Option (Duty «民法».«人» «国家行政組織法».«行政機関») :=
  if «第三十五条の十七の三第一項の申請書を提出した者» w «申請者» «登録の申請» ∧ «第三十三条の二».«登録を拒否した» w.«to第三十三条の二の事実» «登録の申請» then
    some { obligor := .organ («第四十八条_行使者» w.«to第四十八条の権限の事実» «第三十五条の十七の二の登録の権限» «申請者»)
           owedTo := .person «申請者»
           deadline := .withoutDelay }
  else none

/-- 第二項（第十五条第三項の準用）の義務を満たす: 義務が生じたときは、遅滞なく、理由を示して通知した。 -/
@[provision "35_17_5/2", applies "15/3" reading "第十一条の許可の申請" "第三十五条の十七の三第一項の規定による登録の申請" reading "許可" "登録"]
def «拒否の通知の義務を満たす» (w : «第三十五条の十七の五の事実») («申請者» : Ref «民法».«人»)
    («登録の申請» : Ref «登録の申請») : Prop :=
  ∀ d ∈ («拒否の通知の義務» w «申請者» «登録の申請»).toList,
    (∃ f ∈ (w.«第三十三条の二_登録を拒否した旨を通知した日» «登録の申請»).toList,
      d.deadline.metBy f (w.«第三十三条の二_拒否の旨を遅滞なく通知した» «登録の申請») = true) ∧
    w.«第三十三条の二_拒否の理由を示した» «登録の申請» = true

instance (w : «第三十五条の十七の五の事実») (p : Ref «民法».«人») (a : Ref «登録の申請») :
    Decidable («拒否の通知の義務を満たす» w p a) := by
  unfold «拒否の通知の義務を満たす»; infer_instance

end «第三十五条の十七の五»

end «割賦販売法»
