import Horei
import Law.L129AC0000000089.Persons
import Law.L129AC0000000089.Art141
import Law.L140AC0000000045.Sentences
import Law.L416AC0000000075.Bankruptcy
import Law.L417AC0000000086.Company
import Law.L336AC0000000159.Art15
import Law.L336AC0000000159.Art35_4

/-!
# 割賦販売法 第三十五条の五（指定の基準） — 指定の欠格事由（第一号〜第七号イ〜ニ）と「指定受託機関」の定義

経済産業大臣は、指定を申請した者が第一号〜第七号のいずれかに該当すると認めるときは、その
指定をしてはならない。

関係による符号化（`Horei.Relation`）:
* 各号は、判断の日（`«基準日»`）、状況 `«第三十五条の五の事実»` とその者（`Ref «民法».«人»`）についての述語
  とする。指定の申請者にも指定受託機関にも同じ述語を用いる（第三十五条の十三・第三十五条の十四第二項第二号が
  同じ号を用いる。）。参照符号化の `«受託機関の事実»`（申請者の `«受託機関»` の記録と各号の事実の記録）、
  `«受託機関の役員»`（`party` の記録）、`«受託機関の組織»`・`«受託機関の書類の内容»`・刑と取消しの記録は廃し、
  その者・その者の役員・取消しの事実になつた。
* `«第三十五条の五の事実»` は第三十五条の四の `«第三十五条の四の事実»`（指定の申請。第十八条の三の指定を含む。）、
  第十五条の `«第十五条».«第十五条の事実»`（刑法・破産法のプレースホルダーの事実と、法人の資本金又は出資の額）、
  会社法の `«会社の事実»` を拡張する。
* 第一号の「資本金の額」は、第十五条の人の事実 `«資本金又は出資の額»`（株式会社にあつてはその資本金の額）を
  用いる（同じ法人についての同じ事実を二度問わない。）。株式会社であることは会社法のプレースホルダー
  （`«会社法».«会社の種類».«株式会社»`）による。
* 第三号の定款・業務方法書・事業計画書は書類の別（`«第三十五条の五第三号の書類»`）とし、その内容が法令に違反
  するか、事業の適正な運営を確保するのに十分であるかは、その者とその書類の別についての事実とする。
* 第五号・第七号ニの指定の取消しは実体（`«受託機関の指定の取消し»`）であり、取消しの日はその取消しの事実、
  第三十五条の十四第二項の規定により受けたことは人の事実である（同条第一項による取消しはこの事実に入れない。
  参照符号化の取消しの根拠の列挙型は、本条の文言にない第一項の別を持つので廃した。）。
* 第六号・第七号ハの刑は刑法のプレースホルダー（`Law.L140AC0000000045.Sentences`）の事実による。「この法律の規定
  により罰金の刑に処せられ」は第十五条の `«この法律の規定による罰金の刑である»`（違反した規定の属する法令が
  `«この法律»`）による。参照符号化の刑の種類の列挙型は廃した。
* 第七号ロは破産法のプレースホルダーの `«破産手続開始の決定を受けて復権を得ない者»`（判断の日における）による
  （本号は外国の法令上同様に取り扱われている者を含めない。）。参照符号化は銀行法の `«自然人»` の記録を問うていた
  ので、銀行法第五十二条の六十一の import は不要になつた。
* 第七号の役員は、状況の人（`«この状況の人»`）のうち、その法人で役員の地位（民法の `«就いている地位»`）に就いて
  いる者である（`«第三十五条の五_役員である»`）。第三章の三は「役員」を定義しない（第三十二条第一項第四号の定義は
  第三章第二節・第三節及び第三章の四第二節に限る。）ので、通常の意味（業務を執行する社員、取締役、執行役、
  会計参与、監査役、理事、監事又はこれらに準ずる者）による。

循環の扱い: 第五号・第七号ニは第三十五条の十四第二項の規定による指定の取消しを引くが、第三十五条の十四は本条の
各号を引く（第二項第二号）。import を一方向にするため、本条は取消しの実体とその日、第三十五条の十四第二項の
規定により受けた取消しの事実を置く。第三十五条の十四の移行ではこの実体を用いること。

読み方:
* 第一号「資本金の額が五千万円以上の株式会社」: 内国法人であつて会社法上の株式会社（外国会社を含まない。）で
  あり、資本金の額が五千万円以上であるもの。個人・外国法人・法人でない社団又は財団はこれに当たらない。
  会社法のプレースホルダーには会社でない法人の別がないので、会社でない内国法人は会社の種類を株式会社以外として
  答えることになる（参照符号化の `«会社以外»` に当たる。）。
* 第二号「前号に掲げるもののほか」: 第一号に該当しない者のうち、財産的基礎を有しない者。
  「健全に遂行するに足りる財産的基礎」は判断を要する事項（`status "open"`）。
* 第三号: 定款の規定、業務方法書の内容、事業計画書の内容のそれぞれについて、法令に違反するか、
  事業の適正な運営を確保するのに十分であるか（後者は判断を要する事項）を問う。
* 第六号・第七号ハ「その刑の執行を終わり、又は執行を受けることがなくなつた日から三年を経過しない者」: 刑に
  処せられ、まだ執行を終わらず執行を受けることがなくなつてもいない者（執行中、執行猶予中）も含むと読む（その日が
  none）。執行猶予の期間を経過して刑の言渡しが効力を失つた刑は「処せられた刑」に入れない。
* 第七号ハの「拘禁刑以上の刑」は根拠法令を問わないが、日本の法令による刑に限る（第十五条と同じ。）。罰金の刑は
  「この法律の規定により」に限る。
* 第七号ニ「その処分のあつた日前三十日以内にその指定受託機関の役員であつた者」: 取り消された者は状況の人のうち
  から探し、その者がその法人で役員の地位を退いた日（民法の `«地位を退いた日»`）が処分の日の三十日前の日以後で
  あるか、なおその地位に就いていること（銀行法第五十二条の六十一の五と同じ計算）。取消しの後は指定受託機関で
  ないので、取り消された者が指定受託機関であることは問わない。
* 「認めるとき」: 各号の該当性を基準日の事実で判断する（判断を要する部分は各号の open/delegated の入力に置く。）。

委任・未符号化:
* 第四号「経済産業省令で定める基準」、第七号イ「経済産業省令で定める者」は割賦販売法施行規則への委任事項
  （`status "delegated"`）。
* 「前受業務保証金供託委託契約約款」は第十八条の三第三項の前受業務保証金供託委託契約の約款。その内容が経済産業
  省令で定める基準に適合するかはその者の委任事項の事実である。
-/

open Horei

namespace «割賦販売法»

instrument "336AC0000000159" "336AC0000000159_20250601_504AC0000000068" "法律" "割賦販売法"

/-! ## 事実 -/

/-- 第五号・第七号ニ: 第三十五条の十四第二項の規定による一の指定の取消し。 -/
@[provision "35_5/1/5", term "取消し" en "revocation", entity]
structure «受託機関の指定の取消し» where
  deriving Repr, DecidableEq

/-- 第三号: 定款、業務方法書又は事業計画書の別。 -/
@[provision "35_5/1/3", term "定款の規定又は業務方法書若しくは事業計画書"
    en "provisions of the articles of incorporation, statement of business procedures or business plan"]
inductive «第三十五条の五第三号の書類» where
  /-- 定款（その規定）。 -/
  | «定款»
  /-- 業務方法書（その内容）。 -/
  | «業務方法書»
  /-- 事業計画書（その内容）。 -/
  | «事業計画書»
  deriving Repr, DecidableEq
attribute [provision "35_5/1/3", term "定款の規定" en "provisions of the articles of incorporation"] «割賦販売法».«第三十五条の五第三号の書類».«定款»
attribute [provision "35_5/1/3", term "業務方法書" en "statement of business procedures"] «割賦販売法».«第三十五条の五第三号の書類».«業務方法書»
attribute [provision "35_5/1/3", term "事業計画書" en "business plan"] «割賦販売法».«第三十五条の五第三号の書類».«事業計画書»

/-- 第三十五条の五の各号の判断に要する、指定の申請者又は指定受託機関とその役員等に関する事実（人ごと、取消し
ごと）。刑・破産・資本金又は出資の額は第十五条の状況、会社の種類は会社法の状況による。 -/
@[provision "35_5/1", situation]
structure «第三十五条の五の事実» extends «第三十五条の四の事実», «第十五条».«第十五条の事実»,
    «会社法».«会社の事実» where
  /-- 第二号: その者がその行おうとする受託事業を健全に遂行するに足りる財産的基礎を有するか（判断を要する
  事項）。 -/
  «第三十五条の五_受託事業を健全に遂行するに足りる財産的基礎を有する» : Ref «民法».«人» → Bool
  /-- 第三号: その者の定款の規定、業務方法書又は事業計画書の内容が法令に違反するか。 -/
  «第三十五条の五_内容が法令に違反する» :
    («者» : Ref «民法».«人») → («書類» : «第三十五条の五第三号の書類») → Bool
  /-- 第三号: その者の定款の規定、業務方法書又は事業計画書の内容が事業の適正な運営を確保するのに十分であるか
  （判断を要する事項）。 -/
  «第三十五条の五_事業の適正な運営を確保するのに十分である» :
    («者» : Ref «民法».«人») → («書類» : «第三十五条の五第三号の書類») → Bool
  /-- 第四号: その者の前受業務保証金供託委託契約約款の内容が経済産業省令で定める基準に適合するか（委任事項）。 -/
  «第三十五条の五_約款の内容が経済産業省令で定める基準に適合する» : Ref «民法».«人» → Bool
  /-- 第五号・第七号ニ: その者が受けた第三十五条の十四第二項の規定による指定の取消し（すべて。同条第一項による
  取消しを含まない。）。 -/
  «第三十五条の五_受けた指定の取消し» : Ref «民法».«人» → List (Ref «受託機関の指定の取消し»)
  /-- 第五号・第七号ニ: その取消しの日（処分のあつた日）。 -/
  «第三十五条の五_指定の取消しの日» : Ref «受託機関の指定の取消し» → Date
  /-- 第七号イ: その者が心身の故障のため職務を適正に執行することができない者として経済産業省令で定める者に
  該当するか（委任事項）。 -/
  «第三十五条の五_心身の故障のため職務を適正に執行できない者として経済産業省令で定める者» :
    Ref «民法».«人» → Bool
attribute [provision "35_5/1/2", term "受託事業を健全に遂行するに足りる財産的基礎を有し" en "has a financial basis sufficient to soundly carry out the trust business" status "open"] «割賦販売法».«第三十五条の五の事実».«第三十五条の五_受託事業を健全に遂行するに足りる財産的基礎を有する»
attribute [provision "35_5/1/3", term "法令に違反し" en "violates laws and regulations"] «割賦販売法».«第三十五条の五の事実».«第三十五条の五_内容が法令に違反する»
attribute [provision "35_5/1/3", term "事業の適正な運営を確保するのに十分" en "sufficient to ensure the proper operation of the business" status "open"] «割賦販売法».«第三十五条の五の事実».«第三十五条の五_事業の適正な運営を確保するのに十分である»
attribute [provision "35_5/1/4", term "前受業務保証金供託委託契約約款の内容が経済産業省令で定める基準に適合し" en "the content of the advance-payment business deposit entrustment contract terms conforms to the standards specified by Order of METI" status "delegated"] «割賦販売法».«第三十五条の五の事実».«第三十五条の五_約款の内容が経済産業省令で定める基準に適合する»
attribute [provision "35_5/1/5", term "第三十五条の十四第二項の規定により指定を取り消され" en "had the designation revoked under Article 35-14, paragraph 2"] «割賦販売法».«第三十五条の五の事実».«第三十五条の五_受けた指定の取消し»
attribute [provision "35_5/1/5", term "取消しの日" en "date of the revocation"] «割賦販売法».«第三十五条の五の事実».«第三十五条の五_指定の取消しの日»
attribute [provision "35_5/1/7/1", term "心身の故障のため職務を適正に執行することができない者として経済産業省令で定める者" en "person specified by Order of METI as unable to properly perform duties due to a mental or physical disorder" status "delegated"] «割賦販売法».«第三十五条の五の事実».«第三十五条の五_心身の故障のため職務を適正に執行できない者として経済産業省令で定める者»

/-! ## 指定受託機関 -/

/-- 第七号ニ: 「指定受託機関」とは、指定を受けた者（第十八条の三第四項の経済産業大臣の指定する者）をいう。 -/
@[provision "35_5/1/7/4", term "指定を受けた者（以下「指定受託機関」という" en "a person who has received the designation (hereinafter \"designated trust institution\")"]
def «指定受託機関» (w : «第十八条の三».«第十八条の三の事実») («指定受託機関» : Ref «民法».«人») : Prop :=
  «第十八条の三».«経済産業大臣の指定する者» w «指定受託機関»

instance (w : «第十八条の三».«第十八条の三の事実») (p : Ref «民法».«人») : Decidable («指定受託機関» w p) := by
  unfold «指定受託機関»; infer_instance

/-! ## 共通の判断 -/

/-- 第六号・第七号ハ: その刑の執行を終わり、又は執行を受けることがなくなつた日から三年を経過しない（まだ執行を
終わらず、執行を受けることがなくなつてもいないときを含む。）。 -/
@[provision "35_5/1/6", term "その刑の執行を終わり、又は執行を受けることがなくなつた日から三年を経過しない"
    en "three years have not elapsed since the day on which execution of the sentence was completed or ceased to apply"]
def «刑の執行終了等から三年を経過しない» («基準日» : Date) (w : «刑法».«刑の事実») (k : Ref «刑法».«刑») : Prop :=
  match w.«刑の執行を終わり又は執行を受けることがなくなつた日» k with
  | none => True
  | some d => ¬ «民法».«期間が満了した» { «期間» := .years 3, «期間の初日» := d, «午前零時から始まる» := false } «基準日»

instance («基準日» : Date) (w : «刑法».«刑の事実») (k : Ref «刑法».«刑») :
    Decidable («刑の執行終了等から三年を経過しない» «基準日» w k) := by
  unfold «刑の執行終了等から三年を経過しない»; split <;> infer_instance

/-- 第七号: その者がその法人の役員である（業務を執行する社員、取締役、執行役、会計参与、監査役、理事、監事
又はこれらに準ずる者の地位に就いている。第三章の三は「役員」を定義しないので通常の意味による。）。 -/
@[provision "35_5/1/7", term "役員" context "役員のうちに" en "officer"]
def «第三十五条の五_役員である» (w : «民法».«人の事実») («法人» «役員» : Ref «民法».«人») : Prop :=
  (w.«就いている地位» «法人» «役員»).any (fun k => decide (k ∈
    [.«業務を執行する社員», .«取締役», .«執行役», .«会計参与», .«監査役», .«理事», .«監事», .«これらに準ずる者»]))

instance (w : «民法».«人の事実») (c p : Ref «民法».«人») : Decidable («第三十五条の五_役員である» w c p) := by
  unfold «第三十五条の五_役員である»; infer_instance

/-! ## 第一項各号 -/

/-- 第一号: 資本金の額が五千万円以上の株式会社である（内国法人であつて会社法上の株式会社であり、資本金の額が
五千万円以上のもの）。 -/
@[provision "35_5/1/1", term "資本金の額が五千万円以上の株式会社" en "stock company whose amount of stated capital is fifty million yen or more"]
def «資本金の額が五千万円以上の株式会社» (w : «第三十五条の五の事実») («者» : Ref «民法».«人») : Prop :=
  «民法».«法人» (w.«人としての事実» «者») ∧ ¬ «民法».«外国法人» (w.«人としての事実» «者») ∧
  (w.«会社としての事実» «者»).«種類» = .«株式会社» ∧ 50000000 ≤ w.«資本金又は出資の額» «者»

instance (w : «第三十五条の五の事実») (p : Ref «民法».«人») :
    Decidable («資本金の額が五千万円以上の株式会社» w p) := by
  unfold «資本金の額が五千万円以上の株式会社»; infer_instance

/-- 第一号: 資本金の額が五千万円以上の株式会社でない者。 -/
@[provision "35_5/1/1", term "資本金の額が五千万円以上の株式会社でない者" en "person that is not a stock company whose stated capital is fifty million yen or more"]
def «第三十五条の五第一号» (w : «第三十五条の五の事実») («申請者» : Ref «民法».«人») : Prop :=
  ¬ «資本金の額が五千万円以上の株式会社» w «申請者»

instance (w : «第三十五条の五の事実») (p : Ref «民法».«人») : Decidable («第三十五条の五第一号» w p) := by
  unfold «第三十五条の五第一号»; infer_instance

/-- 第二号: その行おうとする受託事業を健全に遂行するに足りる財産的基礎を有する（判断を要する事項）。 -/
@[provision "35_5/1/2", term "受託事業を健全に遂行するに足りる財産的基礎を有し"
    en "has a financial basis sufficient to soundly carry out the trust business" status "open"]
def «受託事業を健全に遂行するに足りる財産的基礎を有する» (w : «第三十五条の五の事実»)
    («者» : Ref «民法».«人») : Prop :=
  w.«第三十五条の五_受託事業を健全に遂行するに足りる財産的基礎を有する» «者» = true

instance (w : «第三十五条の五の事実») (p : Ref «民法».«人») :
    Decidable («受託事業を健全に遂行するに足りる財産的基礎を有する» w p) := by
  unfold «受託事業を健全に遂行するに足りる財産的基礎を有する»; infer_instance

/-- 第二号: 前号に掲げるもののほか、その行おうとする受託事業を健全に遂行するに足りる財産的基礎を有しない者。 -/
@[provision "35_5/1/2", term "前号に掲げるもののほか、その行おうとする受託事業を健全に遂行するに足りる財産的基礎を有しない者"
    en "person that, beyond the preceding item, does not have a financial basis sufficient to soundly carry out the trust business it intends to conduct"]
def «第三十五条の五第二号» (w : «第三十五条の五の事実») («申請者» : Ref «民法».«人») : Prop :=
  ¬ «第三十五条の五第一号» w «申請者» ∧ ¬ «受託事業を健全に遂行するに足りる財産的基礎を有する» w «申請者»

instance (w : «第三十五条の五の事実») (p : Ref «民法».«人») : Decidable («第三十五条の五第二号» w p) := by
  unfold «第三十五条の五第二号»; infer_instance

/-- 第三号: 事業の適正な運営を確保するのに十分である（判断を要する事項）。 -/
@[provision "35_5/1/3", term "事業の適正な運営を確保するのに十分"
    en "sufficient to ensure the proper operation of the business" status "open"]
def «事業の適正な運営を確保するのに十分» (w : «第三十五条の五の事実») («者» : Ref «民法».«人»)
    («書類» : «第三十五条の五第三号の書類») : Prop :=
  w.«第三十五条の五_事業の適正な運営を確保するのに十分である» «者» «書類» = true

instance (w : «第三十五条の五の事実») (p : Ref «民法».«人») (d : «第三十五条の五第三号の書類») :
    Decidable («事業の適正な運営を確保するのに十分» w p d) := by
  unfold «事業の適正な運営を確保するのに十分»; infer_instance

/-- 第三号: 一の書類（定款の規定、業務方法書又は事業計画書）の内容が法令に違反し、又は事業の適正な運営を確保
するのに十分でない。 -/
@[provision "35_5/1/3", term "内容が法令に違反し、又は事業の適正な運営を確保するのに十分でない"
    en "the content violates laws and regulations or is not sufficient to ensure the proper operation of the business"]
def «書類の内容が法令に違反し又は十分でない» (w : «第三十五条の五の事実») («者» : Ref «民法».«人»)
    («書類» : «第三十五条の五第三号の書類») : Prop :=
  w.«第三十五条の五_内容が法令に違反する» «者» «書類» = true ∨ ¬ «事業の適正な運営を確保するのに十分» w «者» «書類»

instance (w : «第三十五条の五の事実») (p : Ref «民法».«人») (d : «第三十五条の五第三号の書類») :
    Decidable («書類の内容が法令に違反し又は十分でない» w p d) := by
  unfold «書類の内容が法令に違反し又は十分でない»; infer_instance

/-- 第三号: 定款の規定又は業務方法書若しくは事業計画書の内容が法令に違反し、又は事業の適正な運営を確保するのに
十分でない者。 -/
@[provision "35_5/1/3", term "定款の規定又は業務方法書若しくは事業計画書の内容が法令に違反し、又は事業の適正な運営を確保するのに十分でない者"
    en "person whose articles of incorporation, statement of business procedures or business plan violate laws and regulations or are not sufficient to ensure the proper operation of the business"]
def «第三十五条の五第三号» (w : «第三十五条の五の事実») («申請者» : Ref «民法».«人») : Prop :=
  «書類の内容が法令に違反し又は十分でない» w «申請者» .«定款» ∨
  «書類の内容が法令に違反し又は十分でない» w «申請者» .«業務方法書» ∨
  «書類の内容が法令に違反し又は十分でない» w «申請者» .«事業計画書»

instance (w : «第三十五条の五の事実») (p : Ref «民法».«人») : Decidable («第三十五条の五第三号» w p) := by
  unfold «第三十五条の五第三号»; infer_instance

/-- 第四号: 前受業務保証金供託委託契約約款の内容が経済産業省令で定める基準に適合する（委任事項。施行規則が
符号化されるまでは入力。）。 -/
@[provision "35_5/1/4", term "前受業務保証金供託委託契約約款の内容が経済産業省令で定める基準に適合し"
    en "the content of the advance-payment business deposit entrustment contract terms conforms to the standards specified by Order of METI"
    status "delegated"]
def «約款の内容が経済産業省令で定める基準に適合する» (w : «第三十五条の五の事実») («者» : Ref «民法».«人») : Prop :=
  w.«第三十五条の五_約款の内容が経済産業省令で定める基準に適合する» «者» = true

instance (w : «第三十五条の五の事実») (p : Ref «民法».«人») :
    Decidable («約款の内容が経済産業省令で定める基準に適合する» w p) := by
  unfold «約款の内容が経済産業省令で定める基準に適合する»; infer_instance

/-- 第四号: 前受業務保証金供託委託契約約款の内容が経済産業省令で定める基準に適合しない者。 -/
@[provision "35_5/1/4", term "前受業務保証金供託委託契約約款の内容が経済産業省令で定める基準に適合しない者"
    en "person whose advance-payment business deposit entrustment contract terms do not conform to the standards specified by Order of METI"]
def «第三十五条の五第四号» (w : «第三十五条の五の事実») («申請者» : Ref «民法».«人») : Prop :=
  ¬ «約款の内容が経済産業省令で定める基準に適合する» w «申請者»

instance (w : «第三十五条の五の事実») (p : Ref «民法».«人») : Decidable («第三十五条の五第四号» w p) := by
  unfold «第三十五条の五第四号»; infer_instance

/-- 第五号: 第三十五条の十四第二項の規定により指定を取り消され、その取消しの日から三年を経過しない者。 -/
@[provision "35_5/1/5", term "第三十五条の十四第二項の規定により指定を取り消され、その取消しの日から三年を経過しない者"
    en "person whose designation was revoked under Article 35-14, paragraph 2, and for whom three years have not elapsed since the date of the revocation"]
def «第三十五条の五第五号» («基準日» : Date) (w : «第三十五条の五の事実») («申請者» : Ref «民法».«人») : Prop :=
  ∃ c ∈ w.«第三十五条の五_受けた指定の取消し» «申請者»,
    ¬ «民法».«期間が満了した» { «期間» := .years 3, «期間の初日» := (w.«第三十五条の五_指定の取消しの日» c), «午前零時から始まる» := false } «基準日»

instance («基準日» : Date) (w : «第三十五条の五の事実») (p : Ref «民法».«人») :
    Decidable («第三十五条の五第五号» «基準日» w p) := by
  unfold «第三十五条の五第五号»; infer_instance

/-- 第六号: この法律の規定により罰金の刑に処せられ、その刑の執行を終わり、又は執行を受けることがなくなつた日
から三年を経過しない者。 -/
@[provision "35_5/1/6", term "この法律の規定により罰金の刑に処せられ、その刑の執行を終わり、又は執行を受けることがなくなつた日から三年を経過しない者"
    en "person sentenced to a fine under this Act, for whom three years have not elapsed since execution was completed or ceased to apply"]
def «第三十五条の五第六号» («基準日» : Date) (w : «第三十五条の五の事実») («申請者» : Ref «民法».«人») : Prop :=
  ∃ k ∈ w.«処せられた刑» «申請者»,
    «第十五条».«この法律の規定による罰金の刑である» w.«to刑の事実» k ∧
    «刑の執行終了等から三年を経過しない» «基準日» w.«to刑の事実» k

instance («基準日» : Date) (w : «第三十五条の五の事実») (p : Ref «民法».«人») :
    Decidable («第三十五条の五第六号» «基準日» w p) := by
  unfold «第三十五条の五第六号»; infer_instance

/-- 第七号イ: 心身の故障のため職務を適正に執行することができない者として経済産業省令で定める者（委任事項。
施行規則が符号化されるまでは入力。）。 -/
@[provision "35_5/1/7/1",
  term "心身の故障のため職務を適正に執行することができない者として経済産業省令で定める者"
    en "person specified by Order of METI as unable to properly perform duties due to a mental or physical disorder"
    status "delegated"]
def «第三十五条の五第七号イ» (w : «第三十五条の五の事実») («役員» : Ref «民法».«人») : Prop :=
  w.«第三十五条の五_心身の故障のため職務を適正に執行できない者として経済産業省令で定める者» «役員» = true

instance (w : «第三十五条の五の事実») (p : Ref «民法».«人») : Decidable («第三十五条の五第七号イ» w p) := by
  unfold «第三十五条の五第七号イ»; infer_instance

/-- 第七号ロ: 破産手続開始の決定を受けて復権を得ない者。 -/
@[provision "35_5/1/7/2", term "破産手続開始の決定を受けて復権を得ない者"
    en "person subject to an order commencing bankruptcy proceedings who has not had their rights restored"]
def «第三十五条の五第七号ロ» («基準日» : Date) (w : «第三十五条の五の事実») («役員» : Ref «民法».«人») : Prop :=
  «破産法».«破産手続開始の決定を受けて復権を得ない者» w.«to破産の事実» «基準日» «役員»

instance («基準日» : Date) (w : «第三十五条の五の事実») (p : Ref «民法».«人») :
    Decidable («第三十五条の五第七号ロ» «基準日» w p) := by
  unfold «第三十五条の五第七号ロ»; infer_instance

/-- 第七号ハ: 拘禁刑以上の刑に処せられ、又はこの法律の規定により罰金の刑に処せられ、その刑の執行を終わり、
又は執行を受けることがなくなつた日から三年を経過しない者。 -/
@[provision "35_5/1/7/3", term "拘禁刑以上の刑に処せられ、又はこの法律の規定により罰金の刑に処せられ、その刑の執行を終わり、又は執行を受けることがなくなつた日から三年を経過しない者"
    en "person sentenced to imprisonment or a heavier punishment, or to a fine under this Act, for whom three years have not elapsed since execution was completed or ceased to apply"]
def «第三十五条の五第七号ハ» («基準日» : Date) (w : «第三十五条の五の事実») («役員» : Ref «民法».«人») : Prop :=
  ∃ k ∈ w.«処せられた刑» «役員»,
    ((w.«外国の法令による刑である» k = false ∧ «刑法».«拘禁刑以上の刑である» w.«to刑の事実» k) ∨
      «第十五条».«この法律の規定による罰金の刑である» w.«to刑の事実» k) ∧
    «刑の執行終了等から三年を経過しない» «基準日» w.«to刑の事実» k

instance («基準日» : Date) (w : «第三十五条の五の事実») (p : Ref «民法».«人») :
    Decidable («第三十五条の五第七号ハ» «基準日» w p) := by
  unfold «第三十五条の五第七号ハ»; infer_instance

/-- 第七号ニ: その処分のあつた日前三十日以内にその法人の役員であつた（役員の地位を退いた日が処分の日の三十日前の
日以後であり、又はなおその地位に就いている。）。 -/
@[provision "35_5/1/7/4", term "その処分のあつた日前三十日以内にその指定受託機関の役員であつた"
    en "was an officer of that designated trust institution within thirty days before the date of the disposition"]
def «処分のあつた日前三十日以内に役員であつた» (w : «民法».«人の事実») («処分の日» : Date)
    («法人» «役員» : Ref «民法».«人») : Prop :=
  «第三十五条の五_役員である» w «法人» «役員» ∨
  ∃ k ∈ ([.«業務を執行する社員», .«取締役», .«執行役», .«会計参与», .«監査役», .«理事», .«監事», .«これらに準ずる者»] : List «民法».«法人における地位»),
    ∃ d ∈ (w.«地位を退いた日» «法人» «役員» k).toList, «処分の日».subDays 30 ≤ d

instance (w : «民法».«人の事実») (d : Date) (c p : Ref «民法».«人») :
    Decidable («処分のあつた日前三十日以内に役員であつた» w d c p) := by
  unfold «処分のあつた日前三十日以内に役員であつた»; infer_instance

/-- 第七号ニ: 指定受託機関が第三十五条の十四第二項の規定により指定を取り消された場合において、その処分のあつた
日前三十日以内にその指定受託機関の役員であつた者で、その処分のあつた日から三年を経過しないもの。取り消された者は
状況の人のうちから探す。 -/
@[provision "35_5/1/7/4", term "指定を受けた者（以下「指定受託機関」という。）が第三十五条の十四第二項の規定により指定を取り消された場合において、その処分のあつた日前三十日以内にその指定受託機関の役員であつた者で、その処分のあつた日から三年を経過しないもの"
    en "person who was an officer of a designated trust institution within thirty days before its designation was revoked under Article 35-14, paragraph 2, for whom three years have not elapsed since the disposition"]
def «第三十五条の五第七号ニ» («基準日» : Date) (w : «第三十五条の五の事実») («役員» : Ref «民法».«人») : Prop :=
  ∃ q ∈ w.«この状況の人», ∃ c ∈ w.«第三十五条の五_受けた指定の取消し» q,
    «処分のあつた日前三十日以内に役員であつた» w.«to人の事実» (w.«第三十五条の五_指定の取消しの日» c) q «役員» ∧
    ¬ «民法».«期間が満了した» { «期間» := .years 3, «期間の初日» := (w.«第三十五条の五_指定の取消しの日» c), «午前零時から始まる» := false } «基準日»

instance («基準日» : Date) (w : «第三十五条の五の事実») (p : Ref «民法».«人») :
    Decidable («第三十五条の五第七号ニ» «基準日» w p) := by
  unfold «第三十五条の五第七号ニ»; infer_instance

/-- 第七号: 役員のうちに次のいずれか（イ〜ニ）に該当する者のある者。役員は状況の人のうち、その法人で役員の地位に
就いている者。 -/
@[provision "35_5/1/7", term "役員のうちに次のいずれかに該当する者のある者"
    en "person with an officer falling under any of the following"]
def «第三十五条の五第七号» («基準日» : Date) (w : «第三十五条の五の事実») («申請者» : Ref «民法».«人») : Prop :=
  «民法».«法人» (w.«人としての事実» «申請者») ∧
  ∃ o ∈ w.«この状況の人», «第三十五条の五_役員である» w.«to人の事実» «申請者» o ∧
    («第三十五条の五第七号イ» w o ∨ «第三十五条の五第七号ロ» «基準日» w o ∨
      «第三十五条の五第七号ハ» «基準日» w o ∨ «第三十五条の五第七号ニ» «基準日» w o)

instance («基準日» : Date) (w : «第三十五条の五の事実») (p : Ref «民法».«人») :
    Decidable («第三十五条の五第七号» «基準日» w p) := by
  unfold «第三十五条の五第七号»; infer_instance

/-! ## 第一項 -/

/-- 第一項: 次の各号（第一号〜第七号）のいずれかに該当する。 -/
@[provision "35_5/1", term "次の各号のいずれかに該当する" en "falls under any of the following items"]
def «第三十五条の五各号のいずれかに該当する» («基準日» : Date) (w : «第三十五条の五の事実»)
    («申請者» : Ref «民法».«人») : Prop :=
  «第三十五条の五第一号» w «申請者» ∨ «第三十五条の五第二号» w «申請者» ∨ «第三十五条の五第三号» w «申請者» ∨
  «第三十五条の五第四号» w «申請者» ∨ «第三十五条の五第五号» «基準日» w «申請者» ∨
  «第三十五条の五第六号» «基準日» w «申請者» ∨ «第三十五条の五第七号» «基準日» w «申請者»

instance («基準日» : Date) (w : «第三十五条の五の事実») (p : Ref «民法».«人») :
    Decidable («第三十五条の五各号のいずれかに該当する» «基準日» w p) := by
  unfold «第三十五条の五各号のいずれかに該当する»; infer_instance

/-- 第一項: 経済産業大臣は、指定を申請した者が次の各号のいずれかに該当すると認めるときは、その指定をしては
ならない。基準日はその判断をする日。 -/
@[provision "35_5/1", term "経済産業大臣は、指定を申請した者が次の各号のいずれかに該当すると認めるときは、その指定をしてはならない"
    en "the Minister of Economy, Trade and Industry shall not grant the designation when finding that the applicant falls under any of the following items"]
def «受託事業の指定をしてはならない» («基準日» : Date) (w : «第三十五条の五の事実»)
    («指定を申請した者» : Ref «民法».«人») : Prop :=
  «指定を申請した» w.«to第三十五条の四の指定の申請の事実» «指定を申請した者» ∧
  «第三十五条の五各号のいずれかに該当する» «基準日» w «指定を申請した者»

instance («基準日» : Date) (w : «第三十五条の五の事実») (p : Ref «民法».«人») :
    Decidable («受託事業の指定をしてはならない» «基準日» w p) := by
  unfold «受託事業の指定をしてはならない»; infer_instance

end «割賦販売法»
