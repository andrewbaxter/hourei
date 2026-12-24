import Horei
import Law.L129AC0000000089.Art141
import Law.L129AC0000000089.Persons
import Law.L132AC0000000048.Offices
import Law.L140AC0000000045.Sentences
import Law.L416AC0000000075.Bankruptcy
import Law.L323AC0000000120.Organs
import Law.L356AC0000000059.Art52_69
import Law.L336AC0000000159.Art15
import Law.L336AC0000000159.Art31
import Law.L336AC0000000159.Art32
import Law.L336AC0000000159.Art48

/-!
# 割賦販売法 第三十三条の二（登録の拒否）

第一項（登録の拒否の義務、第一号〜第十一号、第七号イ〜ホ、「暴力団員等」の定義）と第二項（第十五条
第二項（資産・負債の合計額の計算）・第三項（拒否の通知）の準用）を符号化する。

関係による符号化（`Horei.Relation`）:
* 各号は、判断の日（`«基準日»`）、状況 `«第三十三条の二の事実»` とその者（`Ref «民法».«人»`）についての述語とし
  （第三号は政令で定める金額を規則の引数として受け取る。）、別々に呼べる（第三十三条、第三十四条の二、第三十五条の
  三の二十六、第三十五条の十七の五 等が用いる。）。申請者にも登録包括信用購入あつせん業者にも同じ述語を用いる。
  参照符号化の `«法人としての事実»`・`«役員等の事実»`・`«刑の記録»`・`«政令で定める金額の定め»` の記録は廃し、
  人の事実・刑の事実・規則の引数になつた。
* `«第三十三条の二の事実»` は第十五条の `«第十五条の事実»`（資本金又は出資の額、政令で定めるところにより計算した
  資産・負債の合計額、刑法・破産法のプレースホルダーの事実）、第三十二条の `«第三十一条の登録の申請の事実»`
  （役員、登録の申請、第四十八条の権限の事実）、第三十一条の `«包括信用購入あつせんの登録に関する事実»`、
  銀行法第五十二条の六十九の `«第五十二条の六十九の事実»`（暴力団員との関係）、商法の `«営業所の事実»` を拡張する。
* 第二号の「国内に営業所を有しない」は、その者の置く営業所（`«置く営業所»`）のうちに所在地が外国でないものが
  ないこと（`«第三十三条の二_国内に営業所を有しない»`）。参照符号化の真偽値の欄は廃した。
* 第五号・第七号ニの登録の取消し（第三十四条の二第一項又は第二項の規定によるもの）は実体
  （`«第三十四条の二の規定による登録の取消し»`）とし、受けたことは人の事実、根拠と取消しの日は取消しの事実とする。
  第三十四条の二は本条を import するので（循環する。）、同条の移行ではこの実体を用いること。第七号ニの取り消された
  者は状況の人（`«この状況の人»`）のうちから探す。
* 刑（第六号・第七号ロ・ハ）は刑法のプレースホルダーの共通の事実による。「この法律」は第十五条の `«この法律»`、
  貸金業法・暴力団員による不当な行為の防止等に関する法律・刑法・暴力行為等処罰に関する法律は `Ref «刑法».«法令»`
  の定数、同法第三十二条の三第七項・第三十二条の十一第一項は `Ref «刑法».«法令の規定»` の定数とする。参照符号化の
  `«この法律以外の根拠法令»` の列挙型は廃した。
* 第七号の役員は、状況の人のうち、その法人の第三十二条第一項第四号括弧書の役員（`«役員»`）である者。第七号イは
  破産法の `«破産手続開始の決定を受けて復権を得ない者»` による。第七号ホ・第八号の暴力団員等は銀行法第五十二条の
  六十九の定義（文言が同じ）を呼ぶ。第八号の「その事業活動を支配する」は二人の間の事実
  （`«第三十三条の二_事業活動を支配する»`）とし、支配する者は状況の人のうちから探す。
* 申請に対する処分と通知の事実は第三十二条の登録の申請（`«登録の申請»`）の事実とする。登録を拒否する義務と
  第二項の通知の義務は、第三十一条の登録の権限（`«第三十一条の登録の権限»`）を行使する行政機関（第四十八条の
  `«第四十八条_行使者»`）が申請者に対して負う。

読み方:
* 「その刑の執行を終わり、又は執行を受けることがなくなつた日から五年を経過しない」は、まだ執行を終わらず、執行を
  受けることがなくなつてもいない者（執行中、執行猶予中）を含むと読む（その日が none）。執行猶予期間を経過して刑の
  言渡しが効力を失つた刑は処せられた刑に入れない。第七号ロの拘禁刑以上の刑は日本の法令による刑に限る（第十五条と
  同じ。参照符号化は根拠法令を問わないとしていたが、外国の法令による刑を含めない。）。
* 第七号ハは、刑が違反した規定（いずれか）が列挙された法令に属し、除外される二つの規定でないこと。
* 第七号ニ「その処分のあつた日前三十日以内に…役員であつた」: その法人で第三十二条の役員の地位（業務を執行する
  社員、取締役、執行役又はこれらに準ずる者）を退いた日（民法の `«地位を退いた日»`）が処分の日の三十日前の日以後で
  あり、又はなお役員である。同号括弧書の経済産業省令で定める支配力を有する者については退いた日の事実がないので、
  なお役員であるかだけを問う。
* 第二号: 外国法人である場合に限り、国内に営業所を有するかを問う。
* 第四号「百分の九十に相当する額に満たない」は 10 ×（資産の合計額 − 負債の合計額）< 9 × 資本金又は出資の額
  （整数。第十五条第一項第三号と同じ。）。
* 第九号の「おそれ」は判断を要する事項（`status "open"`）。第三号の政令で定める金額、第十号・第十一号の経済産業省令
  で定めるものは委任事項（`status "delegated"`）。
* 第一項の「重要な事項について虚偽の記載があり、若しくは重要な事実の記載が欠けている」は申請ごとの二つの入力
  （重要であるかは判断を要する。）。
* 登録を拒否する義務には期限の定めがなく `.continuing` とする。基準日は判断をする日。
* 第二項: 第十五条第二項はその定義を本条の状況に適用する。第十五条第三項（不許可の処分の通知）は「不許可の処分」を
  登録の拒否と読む（明示の読替えはない）。同項の定義は第十一条の許可の申請についてのものなので、準用される規定を
  登録の拒否について書き、`applies "15/3"` を付ける。
* 第十五条第三項の準用は、「第十一条の許可の申請」を「第三十二条第一項の規定による登録の申請」と、準用が許可を登録に
  当てるので「許可」を「登録」と読み（`reading`。「不許可の処分」は「不登録の処分」、すなわち登録の拒否になる。）、
  第二項の文全体は実体 `«第三十三条の二第二項の準用»` とする。処分の別・処分をしたこと・登録を拒否したこと・通知の事実の文言はその読み替えた
  規定にある。
* 第七号ホは「暴力団員等」の定義そのものなので、`«暴力団員等»` を用いる（別の定義は置かない。）。
-/


open Horei

namespace «割賦販売法»

instrument "336AC0000000159" "336AC0000000159_20250601_504AC0000000068" "法律" "割賦販売法"

/-! ## 暴力団員等 -/

/-- 第一項第七号ホ: 暴力団員による不当な行為の防止等に関する法律第二条第六号に規定する暴力団員又は暴力団員
でなくなつた日から五年を経過しない者（以下「暴力団員等」という。）（判断の日について）。定義の文言が銀行法
第五十二条の六十九と同じであるので、その定義を呼ぶ。 -/
@[provision "33_2/1/7/5", term "暴力団員による不当な行為の防止等に関する法律第二条第六号に規定する暴力団員（以下この号において「暴力団員」という。）又は暴力団員でなくなつた日から五年を経過しない者（以下「暴力団員等」という" en "organized crime group member as defined in Article 2(vi) of the Act on Prevention of Unjust Acts by Organized Crime Group Members (\"organized crime group member\" in this item) or a person for whom five years have not passed since ceasing to be one (\"organized crime group member, etc.\")"]
def «暴力団員等» («判断の日» : Date) (w : «銀行法».«第五十二条の六十九の事実») («暴力団員等» : Ref «民法».«人») :
    Prop :=
  «銀行法».«暴力団員等» «判断の日» w «暴力団員等»

instance (d : Date) (w : «銀行法».«第五十二条の六十九の事実») (p : Ref «民法».«人») :
    Decidable («暴力団員等» d w p) := by
  unfold «暴力団員等»; infer_instance

namespace «第三十三条の二»

/-! ## 事実 -/

/-- 第五号・第七号ニ: 第三十四条の二第一項又は第二項の規定による一の登録（第三十一条の登録）の取消し。 -/
@[provision "33_2/1/5", term "取消し" en "revocation", entity]
structure «第三十四条の二の規定による登録の取消し» where
  deriving Repr, DecidableEq

/-- 第五号・第七号ニ: 登録の取消しの根拠。 -/
@[provision "33_2/1/5", term "第三十四条の二第一項又は第二項" en "Article 34-2(1) or (2)"]
inductive «登録の取消しの根拠» where
  /-- 第三十四条の二第一項による取消し。 -/
  | «第三十四条の二第一項»
  /-- 第三十四条の二第二項による取消し。 -/
  | «第三十四条の二第二項»
  deriving Repr, DecidableEq
attribute [provision "33_2/1/5", term "第三十四条の二第一項" en "Article 34-2(1)"] «割賦販売法».«第三十三条の二».«登録の取消しの根拠».«第三十四条の二第一項»
attribute [provision "33_2/1/5", term "第二項" en "paragraph (2) (of Article 34-2)"] «割賦販売法».«第三十三条の二».«登録の取消しの根拠».«第三十四条の二第二項»

/-- 第三十二条第一項の規定による登録の申請に対する経済産業大臣の処分の別。 -/
@[provision "33_2/2", applies "15/3" reading "第十一条の許可の申請" "第三十二条第一項の規定による登録の申請" reading "許可" "登録",
  term "処分" en "disposition"]
inductive «第三十三条の二の処分の別» where
  /-- 登録をした。 -/
  | «登録»
  /-- 登録を拒否した。 -/
  | «登録の拒否»
  deriving Repr, DecidableEq
attribute [provision "33_2/1", term "その登録" en "the registration" context "その登録を拒否"] «割賦販売法».«第三十三条の二».«第三十三条の二の処分の別».«登録»
attribute [provision "33_2/2", applies "15/3" reading "第十一条の許可の申請" "第三十二条第一項の規定による登録の申請" reading "許可" "登録", term "不登録" en "non-registration (refusal of registration)"] «割賦販売法».«第三十三条の二».«第三十三条の二の処分の別».«登録の拒否»

/-- 第一項・第二項の判断に必要な、登録の申請をした者又は登録包括信用購入あつせん業者とその役員等に関する事実
（人ごと、取消しごと、申請ごと）。資本金・資産・負債・刑・破産は第十五条、役員・申請は第三十二条、暴力団員との関係は
銀行法第五十二条の六十九、営業所は商法のプレースホルダーの事実による。 -/
@[provision "33_2", situation]
structure «第三十三条の二の事実» extends «第十五条».«第十五条の事実», «第三十一条の登録の申請の事実»,
    «包括信用購入あつせんの登録に関する事実», «銀行法».«第五十二条の六十九の事実», «破産法».«破産法第五条第一項の営業所の事実» where
  /-- 第五号・第七号ニ: その者が第三十四条の二第一項又は第二項の規定により受けた登録の取消し（すべて）。 -/
  «第三十三条の二_受けた登録の取消し» : Ref «民法».«人» → List (Ref «第三十四条の二の規定による登録の取消し»)
  /-- 第五号・第七号ニ: その取消しの根拠。 -/
  «第三十三条の二_登録の取消しの根拠» : Ref «第三十四条の二の規定による登録の取消し» → «登録の取消しの根拠»
  /-- 第五号・第七号ニ: その取消しの日（処分のあつた日）。 -/
  «第三十三条の二_取消しの日» : Ref «第三十四条の二の規定による登録の取消し» → Date
  /-- 第八号: その者（後者）がその法人（前者）の事業活動を支配するか。 -/
  «第三十三条の二_事業活動を支配する» : («法人» : Ref «民法».«人») → («者» : Ref «民法».«人») → Bool
  /-- 第九号: その法人が暴力団員等をその業務に従事させ、又はその業務の補助者として使用するおそれがあるか
  （判断を要する事項）。 -/
  «暴力団員等をその業務に従事させ又は補助者として使用するおそれがある» : Ref «民法».«人» → Bool
  /-- 第十号: その法人が包括信用購入あつせんに係る業務に関し不正又は不誠実な行為をするおそれがあると認めるに足りる
  相当の理由がある法人として経済産業省令で定めるものに該当するか（委任事項）。 -/
  «不正又は不誠実な行為をするおそれがある法人として経済産業省令で定めるものに該当する» : Ref «民法».«人» → Bool
  /-- 第十一号: その法人について、包括信用購入あつせんの公正かつ適確な実施を確保するために必要なものとして経済産業
  省令で定める体制が整備されていると認められるか（委任事項。判断を要する。）。 -/
  «経済産業省令で定める体制が整備されていると認められる» : Ref «民法».«人» → Bool
  /-- 第一項: その申請に対する処分があつた日（処分がなければ none）。 -/
  «第三十三条の二_処分があつた日» : Ref «登録の申請» → Option Date
  /-- 第一項: その申請に対する処分が登録か登録の拒否か（処分があつたときに限り問う。）。 -/
  «第三十三条の二_処分の別» : Ref «登録の申請» → «第三十三条の二の処分の別»
  /-- 第一項: その申請書又はその添付書類のうちに重要な事項について虚偽の記載があるか。 -/
  «申請書又は添付書類に重要な事項について虚偽の記載がある» : Ref «登録の申請» → Bool
  /-- 第一項: その申請書又はその添付書類に重要な事実の記載が欠けているか。 -/
  «申請書又は添付書類に重要な事実の記載が欠けている» : Ref «登録の申請» → Bool
  /-- 第二項（第十五条第三項の準用）: 登録を拒否した旨を申請者に通知した日（通知していなければ none）。 -/
  «第三十三条の二_登録を拒否した旨を通知した日» : Ref «登録の申請» → Option Date
  /-- 第二項（第十五条第三項の準用）: 通知が遅滞なくされたか（判断を要する事項）。 -/
  «第三十三条の二_拒否の旨を遅滞なく通知した» : Ref «登録の申請» → Bool
  /-- 第二項（第十五条第三項の準用）: 通知に拒否の理由を示したか。 -/
  «第三十三条の二_拒否の理由を示した» : Ref «登録の申請» → Bool
attribute [provision "33_2/1/5", term "第三十四条の二第一項又は第二項の規定により登録を取り消され" en "had the registration revoked under Article 34-2(1) or (2)"] «割賦販売法».«第三十三条の二».«第三十三条の二の事実».«第三十三条の二_受けた登録の取消し»
attribute [provision "33_2/1/5", term "第三十四条の二第一項又は第二項の規定により" en "under Article 34-2(1) or (2)"] «割賦販売法».«第三十三条の二».«第三十三条の二の事実».«第三十三条の二_登録の取消しの根拠»
attribute [provision "33_2/1/5", term "取消しの日" en "date of the revocation"] «割賦販売法».«第三十三条の二».«第三十三条の二の事実».«第三十三条の二_取消しの日»
attribute [provision "33_2/1/8", term "その事業活動を支配する" en "controls the business activities"] «割賦販売法».«第三十三条の二».«第三十三条の二の事実».«第三十三条の二_事業活動を支配する»
attribute [provision "33_2/1", term "重要な事項について虚偽の記載があり" en "contains a false statement on an important matter"] «割賦販売法».«第三十三条の二».«第三十三条の二の事実».«申請書又は添付書類に重要な事項について虚偽の記載がある»
attribute [provision "33_2/1", term "重要な事実の記載が欠けている" en "lacks a statement of an important fact"] «割賦販売法».«第三十三条の二».«第三十三条の二の事実».«申請書又は添付書類に重要な事実の記載が欠けている»
attribute [provision "33_2/2", applies "15/3" reading "第十一条の許可の申請" "第三十二条第一項の規定による登録の申請" reading "許可" "登録", term "処分をした" actor "経済産業大臣" en "made a disposition"] «割賦販売法».«第三十三条の二».«第三十三条の二の事実».«第三十三条の二_処分があつた日»
attribute [provision "33_2/2", applies "15/3" reading "第十一条の許可の申請" "第三十二条第一項の規定による登録の申請" reading "許可" "登録", term "処分" actor "経済産業大臣" en "the disposition on the application"] «割賦販売法».«第三十三条の二».«第三十三条の二の事実».«第三十三条の二_処分の別»
attribute [provision "33_2/2", applies "15/3" reading "第十一条の許可の申請" "第三十二条第一項の規定による登録の申請" reading "許可" "登録", term "その旨を申請者に通知し" actor "経済産業大臣" en "notified the applicant thereof"] «割賦販売法».«第三十三条の二».«第三十三条の二の事実».«第三十三条の二_登録を拒否した旨を通知した日»
attribute [provision "33_2/2", applies "15/3" reading "第十一条の許可の申請" "第三十二条第一項の規定による登録の申請" reading "許可" "登録", term "遅滞なく" actor "経済産業大臣" en "without delay" status "open"] «割賦販売法».«第三十三条の二».«第三十三条の二の事実».«第三十三条の二_拒否の旨を遅滞なく通知した»
attribute [provision "33_2/2", applies "15/3" reading "第十一条の許可の申請" "第三十二条第一項の規定による登録の申請" reading "許可" "登録", term "その理由を示し" actor "経済産業大臣" en "stated the reasons"] «割賦販売法».«第三十三条の二».«第三十三条の二の事実».«第三十三条の二_拒否の理由を示した»

attribute [provision "33_2/1/9", term "暴力団員等をその業務に従事させ、又はその業務の補助者として使用するおそれ" en "risk of engaging organized crime group members, etc. in the business" status "open"] «割賦販売法».«第三十三条の二».«第三十三条の二の事実».«暴力団員等をその業務に従事させ又は補助者として使用するおそれがある»
attribute [provision "33_2/1/10", term "不正又は不誠実な行為をするおそれがあると認めるに足りる相当の理由がある法人として経済産業省令で定めるもの" en "juridical person specified by METI Order as likely to commit wrongful or unfaithful acts" status "delegated"] «割賦販売法».«第三十三条の二».«第三十三条の二の事実».«不正又は不誠実な行為をするおそれがある法人として経済産業省令で定めるものに該当する»
attribute [provision "33_2/1/11", term "包括信用購入あつせんの公正かつ適確な実施を確保するために必要なものとして経済産業省令で定める体制" en "systems specified by METI Order as necessary to ensure fair and proper comprehensive credit purchase intermediation" status "delegated"] «割賦販売法».«第三十三条の二».«第三十三条の二の事実».«経済産業省令で定める体制が整備されていると認められる»

/-- 第二項: 第十五条第二項及び第三項の規定は、第三十二条第一項の規定による登録の申請があつた場合に準用する。 -/
@[provision "33_2/2", term "第十五条第二項及び第三項の規定は、第三十二条第一項の規定による登録の申請があつた場合に準用する" en "Article 15(2) and (3) apply mutatis mutandis where an application for registration under Article 32(1) has been filed", entity]
structure «第三十三条の二第二項の準用» where
  deriving Repr, DecidableEq

/-! ## 法令 -/

/-- 第六号・第七号ハ: 貸金業法（昭和五十八年法律第三十二号）。 -/
@[provision "33_2/1/6", term "貸金業法" en "Money Lending Business Act"]
def «第三十三条の二_貸金業法» : Ref «刑法».«法令» := named% "貸金業法"

/-- 第七号ハ: 暴力団員による不当な行為の防止等に関する法律（平成三年法律第七十七号）。 -/
@[provision "33_2/1/7/3", term "暴力団員による不当な行為の防止等に関する法律" en "Act on Prevention of Unjust Acts by Organized Crime Group Members"]
def «第三十三条の二_暴力団員による不当な行為の防止等に関する法律» : Ref «刑法».«法令» :=
  named% "暴力団員による不当な行為の防止等に関する法律"

/-- 第七号ハ: 刑法（明治四十年法律第四十五号）。 -/
@[provision "33_2/1/7/3", term "刑法" en "Penal Code"]
def «第三十三条の二_刑法» : Ref «刑法».«法令» := named% "刑法"

/-- 第七号ハ: 暴力行為等処罰に関する法律（大正十五年法律第六十号）。 -/
@[provision "33_2/1/7/3", term "暴力行為等処罰に関する法律" en "Act on Punishment of Physical Violence and Others"]
def «第三十三条の二_暴力行為等処罰に関する法律» : Ref «刑法».«法令» := named% "暴力行為等処罰に関する法律"

/-- 第七号ハ括弧書: 暴力団員による不当な行為の防止等に関する法律第三十二条の三第七項（除かれる規定）。 -/
@[provision "33_2/1/7/3", term "同法第三十二条の三第七項" en "Article 32-3(7) of that Act"]
def «暴力団員による不当な行為の防止等に関する法律第三十二条の三第七項» : Ref «刑法».«法令の規定» :=
  named% "暴力団員による不当な行為の防止等に関する法律第三十二条の三第七項"

/-- 第七号ハ括弧書: 暴力団員による不当な行為の防止等に関する法律第三十二条の十一第一項（除かれる規定）。 -/
@[provision "33_2/1/7/3", term "第三十二条の十一第一項" en "Article 32-11(1) (of that Act)"]
def «暴力団員による不当な行為の防止等に関する法律第三十二条の十一第一項» : Ref «刑法».«法令の規定» :=
  named% "暴力団員による不当な行為の防止等に関する法律第三十二条の十一第一項"

/-! ## 委任事項・判断を要する事項 -/

/-- 第三号: 包括信用購入あつせん関係販売業者又は包括信用購入あつせん関係役務提供事業者を保護するため必要
かつ適当であると認められる金額で政令で定めるもの（割賦販売法施行令が定める。誰についての事実でもないので規則の
引数とする。）。 -/
@[provision "33_2/1/3", term "包括信用購入あつせん関係販売業者又は包括信用購入あつせん関係役務提供事業者を保護するため必要かつ適当であると認められる金額で政令で定めるもの" en "amount specified by Cabinet Order as necessary and appropriate for protecting comprehensive credit purchase intermediation-related sellers or service providers" status "delegated"]
def «政令で定める金額» («包括信用購入あつせん業者の登録の基準として政令で定める資本金又は出資の額» : Nat) : Nat :=
  «包括信用購入あつせん業者の登録の基準として政令で定める資本金又は出資の額»

/-- 第二項（第十五条第二項の準用）: 資産の合計額は、政令で定めるところにより計算しなければならない。 -/
@[provision "33_2/2", applies "15/2", term "資産の合計額" en "total assets"]
def «資産の合計額» (w : «第三十三条の二の事実») («法人» : Ref «民法».«人») : Nat :=
  «第十五条».«資産の合計額» w.«to第十五条の事実» «法人»

/-- 第二項（第十五条第二項の準用）: 負債の合計額は、政令で定めるところにより計算しなければならない。 -/
@[provision "33_2/2", applies "15/2", term "負債の合計額" en "total liabilities"]
def «負債の合計額» (w : «第三十三条の二の事実») («法人» : Ref «民法».«人») : Nat :=
  «第十五条».«負債の合計額» w.«to第十五条の事実» «法人»

/-- 第九号: 暴力団員等をその業務に従事させ、又はその業務の補助者として使用するおそれ（判断を要する事項）。 -/
@[provision "33_2/1/9", term "暴力団員等をその業務に従事させ、又はその業務の補助者として使用するおそれ" en "risk of engaging organized crime group members, etc. in the business" status "open"]
def «暴力団員等を使用するおそれがある» (w : «第三十三条の二の事実») («法人» : Ref «民法».«人») : Prop :=
  w.«暴力団員等をその業務に従事させ又は補助者として使用するおそれがある» «法人» = true

instance (w : «第三十三条の二の事実») (p : Ref «民法».«人») : Decidable («暴力団員等を使用するおそれがある» w p) := by
  unfold «暴力団員等を使用するおそれがある»; infer_instance

/-- 第十号: 包括信用購入あつせんに係る業務に関し不正又は不誠実な行為をするおそれがあると認めるに足りる
相当の理由がある法人として経済産業省令で定めるもの（割賦販売法施行規則が定める。）。 -/
@[provision "33_2/1/10", term "不正又は不誠実な行為をするおそれがあると認めるに足りる相当の理由がある法人として経済産業省令で定めるもの" en "juridical person specified by METI Order as likely to commit wrongful or unfaithful acts" status "delegated"]
def «不正又は不誠実な行為をするおそれがある法人» (w : «第三十三条の二の事実») («法人» : Ref «民法».«人») : Prop :=
  w.«不正又は不誠実な行為をするおそれがある法人として経済産業省令で定めるものに該当する» «法人» = true

instance (w : «第三十三条の二の事実») (p : Ref «民法».«人») :
    Decidable («不正又は不誠実な行為をするおそれがある法人» w p) := by
  unfold «不正又は不誠実な行為をするおそれがある法人»; infer_instance

/-- 第十一号: 第三十条の二第一項本文に規定する調査、第三十五条の十六第一項及び第三項に規定する措置その他
この法律に定める措置の円滑な実施を確保するために必要な体制、利用者又は購入者若しくは役務の提供を受ける者の
苦情を適切かつ迅速に処理するために必要な体制その他の包括信用購入あつせんの公正かつ適確な実施を確保するため
に必要なものとして経済産業省令で定める体制が整備されていると認められる（委任事項。施行規則が定める。）。 -/
@[provision "33_2/1/11", term "包括信用購入あつせんの公正かつ適確な実施を確保するために必要なものとして経済産業省令で定める体制"
    en "systems specified by METI Order as necessary to ensure fair and proper comprehensive credit purchase intermediation"
    status "delegated"]
def «体制が整備されている» (w : «第三十三条の二の事実») («法人» : Ref «民法».«人») : Prop :=
  w.«経済産業省令で定める体制が整備されていると認められる» «法人» = true

instance (w : «第三十三条の二の事実») (p : Ref «民法».«人») : Decidable («体制が整備されている» w p) := by
  unfold «体制が整備されている»; infer_instance

/-! ## 営業所・刑・役員 -/

/-- 第二号: その者が国内に営業所を有しない（置く営業所のすべての所在地が外国である。）。 -/
@[provision "33_2/1/2", term "国内に営業所を有しない" en "has no business office in Japan"]
def «第三十三条の二_国内に営業所を有しない» (w : «第三十三条の二の事実») («法人» : Ref «民法».«人») : Prop :=
  ∀ o ∈ w.«置く営業所» «法人», w.«営業所の所在地» o = .«外国»

instance (w : «第三十三条の二の事実») (p : Ref «民法».«人») :
    Decidable («第三十三条の二_国内に営業所を有しない» w p) := by
  unfold «第三十三条の二_国内に営業所を有しない»; infer_instance

/-- 第六号・第七号ロ・ハ: その刑の執行を終わり、又は執行を受けることがなくなつた日から五年を経過しない
（まだ執行を終わらず、執行を受けることがなくなつてもいないときを含む。）。 -/
@[provision "33_2/1/6", term "その刑の執行を終わり、又は執行を受けることがなくなつた日から五年を経過しない"
  en "five years have not passed since the date the execution of the sentence was completed or ceased to be enforced"]
def «刑の執行終了等から五年を経過しない» («基準日» : Date) (w : «刑法».«刑の事実») (k : Ref «刑法».«刑») : Prop :=
  match w.«刑の執行を終わり又は執行を受けることがなくなつた日» k with
  | none => True
  | some e => ¬ «民法».«期間が満了した» { «期間» := .years 5, «期間の初日» := e, «午前零時から始まる» := false } «基準日»

instance («基準日» : Date) (w : «刑法».«刑の事実») (k : Ref «刑法».«刑») :
    Decidable («刑の執行終了等から五年を経過しない» «基準日» w k) := by
  unfold «刑の執行終了等から五年を経過しない»; split <;> infer_instance

/-- 第六号: この法律又は貸金業法の規定による罰金の刑である。 -/
@[provision "33_2/1/6", term "この法律又は貸金業法（昭和五十八年法律第三十二号）の規定により罰金の刑に処せられ"
  en "sentenced to a fine under this Act or the Money Lending Business Act"]
def «この法律又は貸金業法の規定による罰金の刑» (w : «刑法».«刑の事実») (k : Ref «刑法».«刑») : Prop :=
  w.«刑の種類» k = «刑法».«刑の種類».«罰金» ∧
  «刑法».«法令の規定に違反した刑である» w k [«この法律», «第三十三条の二_貸金業法»]

instance (w : «刑法».«刑の事実») (k : Ref «刑法».«刑») :
    Decidable («この法律又は貸金業法の規定による罰金の刑» w k) := by
  unfold «この法律又は貸金業法の規定による罰金の刑»; infer_instance

/-- 第七号ハ: この法律、貸金業法若しくは暴力団員による不当な行為の防止等に関する法律の規定（同法第三十二条の
三第七項及び第三十二条の十一第一項の規定を除く。）に違反し、又は刑法若しくは暴力行為等処罰に関する法律の罪を
犯し、処せられた罰金の刑である。 -/
@[provision "33_2/1/7/3", term "この法律、貸金業法若しくは暴力団員による不当な行為の防止等に関する法律（平成三年法律第七十七号）の規定（同法第三十二条の三第七項及び第三十二条の十一第一項の規定を除く。）に違反し、又は刑法（明治四十年法律第四十五号）若しくは暴力行為等処罰に関する法律（大正十五年法律第六十号）の罪を犯し、罰金の刑に処せられ"
  en "sentenced to a fine for violating this Act, the Money Lending Business Act or the Act on Prevention of Unjust Acts by Organized Crime Group Members (except Articles 32-3(7) and 32-11(1)), or for a crime under the Penal Code or the Act on Punishment of Physical Violence and Others"]
def «第七号ハの罰金の刑» (w : «刑法».«刑の事実») (k : Ref «刑法».«刑») : Prop :=
  w.«刑の種類» k = «刑法».«刑の種類».«罰金» ∧
  ∃ r ∈ w.«違反した規定» k,
    w.«規定の属する法令» r ∈
      [«この法律», «第三十三条の二_貸金業法», «第三十三条の二_暴力団員による不当な行為の防止等に関する法律»,
       «第三十三条の二_刑法», «第三十三条の二_暴力行為等処罰に関する法律»] ∧
    r ∉ [«暴力団員による不当な行為の防止等に関する法律第三十二条の三第七項»,
         «暴力団員による不当な行為の防止等に関する法律第三十二条の十一第一項»]

instance (w : «刑法».«刑の事実») (k : Ref «刑法».«刑») : Decidable («第七号ハの罰金の刑» w k) := by
  unfold «第七号ハの罰金の刑»; infer_instance

/-- 第七号ニ: その処分のあつた日前三十日以内にその法人の役員であつた（第三十二条の役員の地位を退いた日が処分の日
の三十日前の日以後であり、又はなお役員である。）。 -/
@[provision "33_2/1/7/4", term "その処分のあつた日前三十日以内にその登録包括信用購入あつせん業者の役員であつた"
  en "was an officer of that registered comprehensive credit purchase intermediary within thirty days before the date of the disposition"]
def «処分のあつた日前三十日以内に役員であつた» (w : «第三十三条の二の事実») («処分の日» : Date)
    («法人» «役員» : Ref «民法».«人») : Prop :=
  «割賦販売法».«役員» w.«to第三十二条の役員の事実» «法人» «役員» ∨
  ∃ k ∈ [«民法».«法人における地位».«業務を執行する社員», «民法».«法人における地位».«取締役»,
          «民法».«法人における地位».«執行役», «民法».«法人における地位».«これらに準ずる者»],
    ∃ d ∈ (w.«地位を退いた日» «法人» «役員» k).toList, «処分の日».subDays 30 ≤ d

instance (w : «第三十三条の二の事実») (d : Date) (c p : Ref «民法».«人») :
    Decidable («処分のあつた日前三十日以内に役員であつた» w d c p) := by
  unfold «処分のあつた日前三十日以内に役員であつた»; infer_instance

/-! ## 第一項各号 -/

/-- 第一号: 法人でない者。 -/
@[provision "33_2/1/1", term "法人でない者"
  en "person that is not a corporation"]
def «第一号» (w : «第三十三条の二の事実») («申請者» : Ref «民法».«人») : Prop :=
  ¬ «民法».«法人» (w.«人としての事実» «申請者»)

instance (w : «第三十三条の二の事実») (p : Ref «民法».«人») : Decidable («第一号» w p) := by
  unfold «第一号»; infer_instance

/-- 第二号: 外国法人である場合には、国内に営業所を有しない者。 -/
@[provision "33_2/1/2", term "外国法人である場合には、国内に営業所を有しない者"
  en "person that, being a foreign corporation, has no business office in Japan"]
def «第二号» (w : «第三十三条の二の事実») («申請者» : Ref «民法».«人») : Prop :=
  «民法».«外国法人» (w.«人としての事実» «申請者») ∧ «第三十三条の二_国内に営業所を有しない» w «申請者»

instance (w : «第三十三条の二の事実») (p : Ref «民法».«人») : Decidable («第二号» w p) := by
  unfold «第二号»; infer_instance

/-- 第三号: 資本金又は出資の額が包括信用購入あつせん関係販売業者又は包括信用購入あつせん関係役務提供事業者を
保護するため必要かつ適当であると認められる金額で政令で定めるものに満たない法人。 -/
@[provision "33_2/1/3", term "資本金又は出資の額が包括信用購入あつせん関係販売業者又は包括信用購入あつせん関係役務提供事業者を保護するため必要かつ適当であると認められる金額で政令で定めるものに満たない法人"
  en "corporation whose stated capital or contributions are less than the amount specified by Cabinet Order"]
def «第三号» («包括信用購入あつせん業者の登録の基準として政令で定める資本金又は出資の額» : Nat)
    (w : «第三十三条の二の事実») («申請者» : Ref «民法».«人») : Prop :=
  «民法».«法人» (w.«人としての事実» «申請者») ∧
  w.«資本金又は出資の額» «申請者» <
    «政令で定める金額» «包括信用購入あつせん業者の登録の基準として政令で定める資本金又は出資の額»

instance (a : Nat) (w : «第三十三条の二の事実») (p : Ref «民法».«人») : Decidable («第三号» a w p) := by
  unfold «第三号»; infer_instance

/-- 第四号: 資産の合計額から負債の合計額を控除した額が資本金又は出資の額の百分の九十に相当する額に満たない
法人。 -/
@[provision "33_2/1/4", term "資産の合計額から負債の合計額を控除した額が資本金又は出資の額の百分の九十に相当する額に満たない法人"
  en "corporation whose total assets minus total liabilities are less than ninety percent of its stated capital or contributions"]
def «第四号» (w : «第三十三条の二の事実») («申請者» : Ref «民法».«人») : Prop :=
  «民法».«法人» (w.«人としての事実» «申請者») ∧
  10 * ((«資産の合計額» w «申請者» : Int) - («負債の合計額» w «申請者» : Int)) <
    9 * (w.«資本金又は出資の額» «申請者» : Int)

instance (w : «第三十三条の二の事実») (p : Ref «民法».«人») : Decidable («第四号» w p) := by
  unfold «第四号»; infer_instance

/-- 第五号: 第三十四条の二第一項又は第二項の規定により登録を取り消され、その取消しの日から五年を経過しない
法人。 -/
@[provision "33_2/1/5", term "第三十四条の二第一項又は第二項の規定により登録を取り消され、その取消しの日から五年を経過しない法人"
  en "corporation whose registration was revoked under Article 34-2(1) or (2), less than five years after the revocation"]
def «第五号» («基準日» : Date) (w : «第三十三条の二の事実») («申請者» : Ref «民法».«人») : Prop :=
  «民法».«法人» (w.«人としての事実» «申請者») ∧
  ∃ c ∈ w.«第三十三条の二_受けた登録の取消し» «申請者»,
    ¬ «民法».«期間が満了した» { «期間» := .years 5, «期間の初日» := w.«第三十三条の二_取消しの日» c, «午前零時から始まる» := false } «基準日»

instance («基準日» : Date) (w : «第三十三条の二の事実») (p : Ref «民法».«人») :
    Decidable («第五号» «基準日» w p) := by
  unfold «第五号»; infer_instance

/-- 第六号: この法律又は貸金業法の規定により罰金の刑に処せられ、その刑の執行を終わり、又は執行を受けることが
なくなつた日から五年を経過しない法人。 -/
@[provision "33_2/1/6", term "この法律又は貸金業法（昭和五十八年法律第三十二号）の規定により罰金の刑に処せられ、その刑の執行を終わり、又は執行を受けることがなくなつた日から五年を経過しない法人"
  en "corporation sentenced to a fine under this Act or the Money Lending Business Act, less than five years after completion of execution"]
def «第六号» («基準日» : Date) (w : «第三十三条の二の事実») («申請者» : Ref «民法».«人») : Prop :=
  «民法».«法人» (w.«人としての事実» «申請者») ∧
  ∃ k ∈ w.«処せられた刑» «申請者»,
    «この法律又は貸金業法の規定による罰金の刑» w.«to刑の事実» k ∧
    «刑の執行終了等から五年を経過しない» «基準日» w.«to刑の事実» k

instance («基準日» : Date) (w : «第三十三条の二の事実») (p : Ref «民法».«人») :
    Decidable («第六号» «基準日» w p) := by
  unfold «第六号»; infer_instance

/-- 第七号イ: 破産手続開始の決定を受けて復権を得ない者。 -/
@[provision "33_2/1/7/1", term "破産手続開始の決定を受けて復権を得ない者"
  en "person subject to an order commencing bankruptcy proceedings who has not had their rights restored"]
def «第七号イ» («基準日» : Date) (w : «第三十三条の二の事実») («役員» : Ref «民法».«人») : Prop :=
  «破産法».«破産手続開始の決定を受けて復権を得ない者» w.«to破産の事実» «基準日» «役員»

instance («基準日» : Date) (w : «第三十三条の二の事実») (p : Ref «民法».«人») :
    Decidable («第七号イ» «基準日» w p) := by
  unfold «第七号イ»; infer_instance

/-- 第七号ロ: 拘禁刑以上の刑に処せられ、その刑の執行を終わり、又は執行を受けることがなくなつた日から五年を
経過しない者。 -/
@[provision "33_2/1/7/2", term "拘禁刑以上の刑に処せられ、その刑の執行を終わり、又は執行を受けることがなくなつた日から五年を経過しない者"
  en "person sentenced to imprisonment or a heavier punishment, less than five years after completion of execution"]
def «第七号ロ» («基準日» : Date) (w : «第三十三条の二の事実») («役員» : Ref «民法».«人») : Prop :=
  ∃ k ∈ w.«処せられた刑» «役員»,
    (w.«外国の法令による刑である» k = false ∧ «刑法».«拘禁刑以上の刑である» w.«to刑の事実» k) ∧
    «刑の執行終了等から五年を経過しない» «基準日» w.«to刑の事実» k

instance («基準日» : Date) (w : «第三十三条の二の事実») (p : Ref «民法».«人») :
    Decidable («第七号ロ» «基準日» w p) := by
  unfold «第七号ロ»; infer_instance

/-- 第七号ハ: この法律、貸金業法若しくは暴力団員による不当な行為の防止等に関する法律の規定（同法第三十二条の
三第七項及び第三十二条の十一第一項の規定を除く。）に違反し、又は刑法若しくは暴力行為等処罰に関する法律の罪を
犯し、罰金の刑に処せられ、その刑の執行を終わり、又は執行を受けることがなくなつた日から五年を経過しない者。 -/
@[provision "33_2/1/7/3", term "この法律、貸金業法若しくは暴力団員による不当な行為の防止等に関する法律（平成三年法律第七十七号）の規定（同法第三十二条の三第七項及び第三十二条の十一第一項の規定を除く。）に違反し、又は刑法（明治四十年法律第四十五号）若しくは暴力行為等処罰に関する法律（大正十五年法律第六十号）の罪を犯し、罰金の刑に処せられ、その刑の執行を終わり、又は執行を受けることがなくなつた日から五年を経過しない者"
  en "person sentenced to a fine for the listed violations or crimes, less than five years after completion of execution"]
def «第七号ハ» («基準日» : Date) (w : «第三十三条の二の事実») («役員» : Ref «民法».«人») : Prop :=
  ∃ k ∈ w.«処せられた刑» «役員»,
    «第七号ハの罰金の刑» w.«to刑の事実» k ∧ «刑の執行終了等から五年を経過しない» «基準日» w.«to刑の事実» k

instance («基準日» : Date) (w : «第三十三条の二の事実») (p : Ref «民法».«人») :
    Decidable («第七号ハ» «基準日» w p) := by
  unfold «第七号ハ»; infer_instance

/-- 第七号ニ: 登録包括信用購入あつせん業者が第三十四条の二第一項又は第二項の規定により登録を取り消された場合
において、その処分のあつた日前三十日以内にその登録包括信用購入あつせん業者の役員であつた者で、その処分の
あつた日から五年を経過しないもの。取り消された者は状況の人のうちから探す（取消しの後は登録包括信用購入あつせん
業者でないので、そうであることは問わない。）。 -/
@[provision "33_2/1/7/4", term "登録包括信用購入あつせん業者が第三十四条の二第一項又は第二項の規定により登録を取り消された場合において、その処分のあつた日前三十日以内にその登録包括信用購入あつせん業者の役員であつた者で、その処分のあつた日から五年を経過しないもの"
  en "person who was an officer of a registered comprehensive credit purchase intermediary within thirty days before its registration was revoked, less than five years after the disposition"]
def «第七号ニ» («基準日» : Date) (w : «第三十三条の二の事実») («役員» : Ref «民法».«人») : Prop :=
  ∃ q ∈ w.«この状況の人», ∃ c ∈ w.«第三十三条の二_受けた登録の取消し» q,
    «処分のあつた日前三十日以内に役員であつた» w (w.«第三十三条の二_取消しの日» c) q «役員» ∧
    ¬ «民法».«期間が満了した» { «期間» := .years 5, «期間の初日» := w.«第三十三条の二_取消しの日» c, «午前零時から始まる» := false } «基準日»

instance («基準日» : Date) (w : «第三十三条の二の事実») (p : Ref «民法».«人») :
    Decidable («第七号ニ» «基準日» w p) := by
  unfold «第七号ニ»; infer_instance

/-- 第七号: その法人の役員であつて、イからホまでのいずれかに該当する者。 -/
@[provision "33_2/1/7", term "役員のうちに次のいずれかに該当する者"
  en "officer falling under any of the following"]
def «欠格の役員» («基準日» : Date) (w : «第三十三条の二の事実») («法人» «役員» : Ref «民法».«人») : Prop :=
  «割賦販売法».«役員» w.«to第三十二条の役員の事実» «法人» «役員» ∧
  («第七号イ» «基準日» w «役員» ∨ «第七号ロ» «基準日» w «役員» ∨ «第七号ハ» «基準日» w «役員» ∨
    «第七号ニ» «基準日» w «役員» ∨ «暴力団員等» «基準日» w.«to第五十二条の六十九の事実» «役員»)

instance («基準日» : Date) (w : «第三十三条の二の事実») (c p : Ref «民法».«人») :
    Decidable («欠格の役員» «基準日» w c p) := by
  unfold «欠格の役員»; infer_instance

/-- 第七号: 役員のうちに次のいずれかに該当する者のある法人。役員は状況の人のうちから探す。 -/
@[provision "33_2/1/7", term "役員のうちに次のいずれかに該当する者のある法人"
  en "corporation with an officer falling under any of the following"]
def «第七号» («基準日» : Date) (w : «第三十三条の二の事実») («申請者» : Ref «民法».«人») : Prop :=
  «民法».«法人» (w.«人としての事実» «申請者») ∧
  ∃ o ∈ w.«この状況の人», «欠格の役員» «基準日» w «申請者» o

instance («基準日» : Date) (w : «第三十三条の二の事実») (p : Ref «民法».«人») :
    Decidable («第七号» «基準日» w p) := by
  unfold «第七号»; infer_instance

/-- 第八号: 暴力団員等がその事業活動を支配する法人。支配する者は状況の人のうちから探す。 -/
@[provision "33_2/1/8", term "暴力団員等がその事業活動を支配する法人"
  en "corporation whose business activities are controlled by an organized crime group member, etc."]
def «第八号» («基準日» : Date) (w : «第三十三条の二の事実») («申請者» : Ref «民法».«人») : Prop :=
  «民法».«法人» (w.«人としての事実» «申請者») ∧
  ∃ s ∈ w.«この状況の人», w.«第三十三条の二_事業活動を支配する» «申請者» s = true ∧
    «暴力団員等» «基準日» w.«to第五十二条の六十九の事実» s

instance («基準日» : Date) (w : «第三十三条の二の事実») (p : Ref «民法».«人») :
    Decidable («第八号» «基準日» w p) := by
  unfold «第八号»; infer_instance

/-- 第九号: 暴力団員等をその業務に従事させ、又はその業務の補助者として使用するおそれのある法人。 -/
@[provision "33_2/1/9", term "暴力団員等をその業務に従事させ、又はその業務の補助者として使用するおそれのある法人"
  en "corporation likely to engage organized crime group members, etc. in its business or use them as assistants"]
def «第九号» (w : «第三十三条の二の事実») («申請者» : Ref «民法».«人») : Prop :=
  «民法».«法人» (w.«人としての事実» «申請者») ∧ «暴力団員等を使用するおそれがある» w «申請者»

instance (w : «第三十三条の二の事実») (p : Ref «民法».«人») : Decidable («第九号» w p) := by
  unfold «第九号»; infer_instance

/-- 第十号: 包括信用購入あつせんに係る業務に関し不正又は不誠実な行為をするおそれがあると認めるに足りる相当の
理由がある法人として経済産業省令で定めるもの。 -/
@[provision "33_2/1/10", term "包括信用購入あつせんに係る業務に関し不正又は不誠実な行為をするおそれがあると認めるに足りる相当の理由がある法人として経済産業省令で定めるもの"
  en "corporation specified by METI Order as having reasonable grounds to suspect wrongful or unfaithful acts in comprehensive credit purchase intermediation business"]
def «第十号» (w : «第三十三条の二の事実») («申請者» : Ref «民法».«人») : Prop :=
  «民法».«法人» (w.«人としての事実» «申請者») ∧ «不正又は不誠実な行為をするおそれがある法人» w «申請者»

instance (w : «第三十三条の二の事実») (p : Ref «民法».«人») : Decidable («第十号» w p) := by
  unfold «第十号»; infer_instance

/-- 第十一号: 第三十条の二第一項本文に規定する調査、第三十五条の十六第一項及び第三項に規定する措置その他この
法律に定める措置の円滑な実施を確保するために必要な体制、苦情を適切かつ迅速に処理するために必要な体制その他の
経済産業省令で定める体制が整備されていると認められない法人。 -/
@[provision "33_2/1/11", term "第三十条の二第一項本文に規定する調査、第三十五条の十六第一項及び第三項に規定する措置その他この法律に定める措置の円滑な実施を確保するために必要な体制、利用者又は購入者若しくは役務の提供を受ける者の苦情を適切かつ迅速に処理するために必要な体制その他の包括信用購入あつせんの公正かつ適確な実施を確保するために必要なものとして経済産業省令で定める体制が整備されていると認められない法人"
  en "corporation not found to have established the systems specified by METI Order"]
def «第十一号» (w : «第三十三条の二の事実») («申請者» : Ref «民法».«人») : Prop :=
  «民法».«法人» (w.«人としての事実» «申請者») ∧ ¬ «体制が整備されている» w «申請者»

instance (w : «第三十三条の二の事実») (p : Ref «民法».«人») : Decidable («第十一号» w p) := by
  unfold «第十一号»; infer_instance

/-- 第一項: 次の各号のいずれかに該当する。 -/
@[provision "33_2/1", term "次の各号のいずれかに該当する"
  en "falls under any of the following items"]
def «各号のいずれかに該当する» («基準日» : Date)
    («包括信用購入あつせん業者の登録の基準として政令で定める資本金又は出資の額» : Nat)
    (w : «第三十三条の二の事実») («申請者» : Ref «民法».«人») : Prop :=
  «第一号» w «申請者» ∨ «第二号» w «申請者» ∨
  «第三号» «包括信用購入あつせん業者の登録の基準として政令で定める資本金又は出資の額» w «申請者» ∨
  «第四号» w «申請者» ∨ «第五号» «基準日» w «申請者» ∨ «第六号» «基準日» w «申請者» ∨
  «第七号» «基準日» w «申請者» ∨ «第八号» «基準日» w «申請者» ∨ «第九号» w «申請者» ∨
  «第十号» w «申請者» ∨ «第十一号» w «申請者»

instance («基準日» : Date) (a : Nat) (w : «第三十三条の二の事実») (p : Ref «民法».«人») :
    Decidable («各号のいずれかに該当する» «基準日» a w p) := by
  unfold «各号のいずれかに該当する»; infer_instance

/-! ## 申請と処分 -/

/-- 第一項: 第三十二条第一項の申請書を提出した者（第三十一条の登録を受けようとする者が、その申請の申請書を
経済産業大臣（その登録の権限を第四十八条により行使する行政機関）に提出した。）。 -/
@[provision "33_2/1", term "第三十二条第一項の申請書を提出した者"
  en "person who has submitted the written application under Article 32(1)"]
def «第三十二条第一項の申請書を提出した者» (w : «第三十三条の二の事実») («申請者» : Ref «民法».«人»)
    («登録の申請» : Ref «登録の申請») : Prop :=
  «第三十二条».«前条の登録を受けようとする者» w.«to第三十一条の登録の申請の事実» «申請者» ∧
  «登録の申請» ∈ w.«提出した登録の申請» «申請者» ∧
  «申請書を経済産業大臣に提出した» w.«to第三十二条の登録の申請の事実» «第三十一条の登録の権限» «申請者» «登録の申請»

instance (w : «第三十三条の二の事実») (p : Ref «民法».«人») (a : Ref «登録の申請») :
    Decidable («第三十二条第一項の申請書を提出した者» w p a) := by
  unfold «第三十二条第一項の申請書を提出した者»; infer_instance

/-- 第一項: 当該申請書若しくはその添付書類のうちに重要な事項について虚偽の記載があり、若しくは重要な事実の
記載が欠けている。 -/
@[provision "33_2/1", term "当該申請書若しくはその添付書類のうちに重要な事項について虚偽の記載があり、若しくは重要な事実の記載が欠けている"
  en "the application or its attached documents contain a false statement on an important matter or lack a statement of an important fact"]
def «申請書等の虚偽記載等» (w : «第三十三条の二の事実») («登録の申請» : Ref «登録の申請») : Prop :=
  w.«申請書又は添付書類に重要な事項について虚偽の記載がある» «登録の申請» = true ∨
  w.«申請書又は添付書類に重要な事実の記載が欠けている» «登録の申請» = true

instance (w : «第三十三条の二の事実») (a : Ref «登録の申請») : Decidable («申請書等の虚偽記載等» w a) := by
  unfold «申請書等の虚偽記載等»; infer_instance

/-- 第一項: 申請書を提出した者が各号のいずれかに該当するとき、又は申請書等に虚偽の記載等があるとき（登録を
拒否すべき場合）。 -/
@[provision "33_2/1", term "第三十二条第一項の申請書を提出した者が次の各号のいずれかに該当するとき、又は当該申請書若しくはその添付書類のうちに重要な事項について虚偽の記載があり、若しくは重要な事実の記載が欠けているとき"
  en "when the person who submitted the written application under Article 32(1) falls under any of the following items, or the application or its attached documents contain a false statement on an important matter or lack a statement of an important fact"]
def «登録を拒否すべき場合» («基準日» : Date)
    («包括信用購入あつせん業者の登録の基準として政令で定める資本金又は出資の額» : Nat)
    (w : «第三十三条の二の事実») («申請者» : Ref «民法».«人») («登録の申請» : Ref «登録の申請») : Prop :=
  «第三十二条第一項の申請書を提出した者» w «申請者» «登録の申請» ∧
  («各号のいずれかに該当する» «基準日» «包括信用購入あつせん業者の登録の基準として政令で定める資本金又は出資の額»
      w «申請者» ∨
    «申請書等の虚偽記載等» w «登録の申請»)

instance («基準日» : Date) (a : Nat) (w : «第三十三条の二の事実») (p : Ref «民法».«人») (x : Ref «登録の申請») :
    Decidable («登録を拒否すべき場合» «基準日» a w p x) := by
  unfold «登録を拒否すべき場合»; infer_instance

/-- 第一項: 経済産業大臣は、…ときは、その登録を拒否しなければならない。第三十一条の登録の権限を行使する
行政機関（第四十八条）が申請者に対して負う。期限の定めはない。 -/
@[provision "33_2/1", term "経済産業大臣は、第三十二条第一項の申請書を提出した者が次の各号のいずれかに該当するとき、又は当該申請書若しくはその添付書類のうちに重要な事項について虚偽の記載があり、若しくは重要な事実の記載が欠けているときは、その登録を拒否しなければならない"
  en "the Minister of Economy, Trade and Industry shall refuse the registration when the applicant falls under any of the following items or the application contains a false statement or lacks an important fact"]
def «登録を拒否する義務» («基準日» : Date)
    («包括信用購入あつせん業者の登録の基準として政令で定める資本金又は出資の額» : Nat)
    (w : «第三十三条の二の事実») («申請者» : Ref «民法».«人») («登録の申請» : Ref «登録の申請») :
    Option (Duty «民法».«人» «国家行政組織法».«行政機関») :=
  if «登録を拒否すべき場合» «基準日» «包括信用購入あつせん業者の登録の基準として政令で定める資本金又は出資の額»
      w «申請者» «登録の申請» then
    some { obligor := .organ («第四十八条_行使者» w.«to第四十八条の権限の事実» «第三十一条の登録の権限» «申請者»),
           owedTo := .person «申請者», deadline := .continuing }
  else none

/-- 第一項: その申請に対する処分があり、それが登録の拒否である。 -/
@[provision "33_2/2", applies "15/3" reading "第十一条の許可の申請" "第三十二条第一項の規定による登録の申請" reading "許可" "登録",
  term "不登録の処分をした" actor "経済産業大臣" en "made the disposition of non-registration (refusal)"]
def «登録を拒否した» (w : «第三十三条の二の事実») («登録の申請» : Ref «登録の申請») : Prop :=
  (w.«第三十三条の二_処分があつた日» «登録の申請»).isSome ∧
  w.«第三十三条の二_処分の別» «登録の申請» = .«登録の拒否»

instance (w : «第三十三条の二の事実») (a : Ref «登録の申請») : Decidable («登録を拒否した» w a) := by
  unfold «登録を拒否した»; infer_instance

/-- 第一項の義務を満たす: 義務が生じていれば、登録を拒否した。 -/
@[provision "33_2/1"]
def «登録を拒否する義務を満たす» («基準日» : Date)
    («包括信用購入あつせん業者の登録の基準として政令で定める資本金又は出資の額» : Nat)
    (w : «第三十三条の二の事実») («申請者» : Ref «民法».«人») («登録の申請» : Ref «登録の申請») : Prop :=
  ∀ _d ∈ («登録を拒否する義務» «基準日» «包括信用購入あつせん業者の登録の基準として政令で定める資本金又は出資の額»
      w «申請者» «登録の申請»).toList,
    «登録を拒否した» w «登録の申請»

instance («基準日» : Date) (a : Nat) (w : «第三十三条の二の事実») (p : Ref «民法».«人») (x : Ref «登録の申請») :
    Decidable («登録を拒否する義務を満たす» «基準日» a w p x) := by
  unfold «登録を拒否する義務を満たす»; infer_instance

/-- 第二項（第十五条第三項の準用）: 経済産業大臣は、第三十二条第一項の規定による登録の申請があつた場合に
おいて、登録を拒否したときは、遅滞なく、その理由を示して、その旨を申請者に通知しなければならない。第三十一条の
登録の権限を行使する行政機関（第四十八条）が申請者に対して負う。 -/
@[provision "33_2/2", applies "15/3" reading "第十一条の許可の申請" "第三十二条第一項の規定による登録の申請" reading "許可" "登録",
  term "経済産業大臣は、第三十二条第一項の規定による登録の申請があつた場合において、不登録の処分をしたときは、遅滞なく、その理由を示して、その旨を申請者に通知しなければならない"
  en "where an application for registration under Article 32(1) has been filed and the Minister of Economy, Trade and Industry has made a disposition of non-registration, the Minister shall notify the applicant to that effect without delay, stating the reasons"]
def «拒否の通知の義務» (w : «第三十三条の二の事実») («申請者» : Ref «民法».«人»)
    («登録の申請» : Ref «登録の申請») : Option (Duty «民法».«人» «国家行政組織法».«行政機関») :=
  if «第三十二条第一項の申請書を提出した者» w «申請者» «登録の申請» ∧ «登録を拒否した» w «登録の申請» then
    some { obligor := .organ («第四十八条_行使者» w.«to第四十八条の権限の事実» «第三十一条の登録の権限» «申請者»),
           owedTo := .person «申請者», deadline := .withoutDelay }
  else none

/-- 第二項（第十五条第三項の準用）の義務を満たす: 義務が生じたときは、遅滞なく、理由を示して通知した。 -/
@[provision "33_2/2", applies "15/3" reading "第十一条の許可の申請" "第三十二条第一項の規定による登録の申請" reading "許可" "登録"]
def «拒否の通知の義務を満たす» (w : «第三十三条の二の事実») («申請者» : Ref «民法».«人»)
    («登録の申請» : Ref «登録の申請») : Prop :=
  ∀ d ∈ («拒否の通知の義務» w «申請者» «登録の申請»).toList,
    (∃ f ∈ (w.«第三十三条の二_登録を拒否した旨を通知した日» «登録の申請»).toList,
      d.deadline.metBy f (w.«第三十三条の二_拒否の旨を遅滞なく通知した» «登録の申請») = true) ∧
    w.«第三十三条の二_拒否の理由を示した» «登録の申請» = true

instance (w : «第三十三条の二の事実») (p : Ref «民法».«人») (a : Ref «登録の申請») :
    Decidable («拒否の通知の義務を満たす» w p a) := by
  unfold «拒否の通知の義務を満たす»; infer_instance

end «第三十三条の二»

end «割賦販売法»
