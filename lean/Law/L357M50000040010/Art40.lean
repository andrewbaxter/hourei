import Horei
import Law.L323AC0000000120.Organs
import Law.L322AC0000000005.Organs
import Law.L410AC1000000130.Organs
import Law.L356AC0000000059.Art2
import Law.L356AC0000000059.Art52_17
import Law.L357CO0000000040.Art17_2
import Law.L357CO0000000040.Art17_3
import Law.L357CO0000000040.Art17_4
import Law.L357CO0000000040.Art17_5
import Law.L357M50000040010.Art5
import Law.L129AC0000000089.Art141

/-! # 銀行法施行規則 第四十条（標準処理期間）

内閣総理大臣又は金融庁長官等が、法、令又はこの府令の規定による認可等（免許、許可、認可、承認、登録、認定又は
指定）に関する申請（予備審査に係るものを除く。）に対する処分を、申請が事務所に到着してから一月以内（第一項各号の
認可等にあつては二月以内）にするよう努める義務（努力義務）と、その期間に算入しない期間（第二項）を符号化する。

読み方（関係による符号化。`Horei.Relation`）:

* 申請は実体（`«第四十条の認可等に関する申請»`）であり、申請者（人）、処分をする者（行政機関）、処分が免許、許可、認可、承認、登録、認定又は指定であるか、
  根拠、予備審査に係るか、到着の日、第二項の各期間の日数、処分をした日はその申請についての事実である
  （`«第四十条の申請の事実»`）。
* 処分をする者は行政機関（`Ref «国家行政組織法».«行政機関»`）であり、「内閣総理大臣又は金融庁長官等」は
  `«第四十条_内閣総理大臣又は金融庁長官等»`（内閣法の `«内閣総理大臣»` 又は第五条の `«金融庁長官等»`）で
  判定する（第三十八条も用いる。）。努力義務はその行政機関が負い、申請者に対して負うものとする。
  条文が「内閣総理大臣又は金融庁長官等」と名指す処分をする者そのものが義務者であり、法第五十九条による権限の
  委任は申請の相手方の事実に既に表れている（相手方として申請が到着した行政機関）。
* 認可等の種類と、それが法、令又はこの府令の規定によるものであるかは申請の事実とする。認可等の根拠のうち
  第一項各号が名指すもの（法第五十二条の六十二第一項の指定、令第十七条の二〜第十七条の五の各第一項の規定に
  より財務局長等が行うもの）は列挙 `«第四十条_認可等の根拠»`（各号が名指さない根拠なら none）で受け、令の各条の長官権限の行使の実体を持たせる。
  その行使が各条第一項の規定により財務局長等に委任されるかは、本条の申請の事実が拡張する各条の状況（令第十七条の三の
  状況は第十七条の二のものを含む。令第十七条の二・第十七条の三は会社分割等の後の状況も規則の引数として受ける。）で、各条の
  `«…第一項_財務局長等に委任される»` を呼ぶ。「他の財務局…の管轄区域に影響を及ぼすと認められる」は申請についての判断（`status "open"`）
  とする。
* 「金融庁長官が別に定める銀行」は告示への委任（`status "delegated"`）で、銀行についての事実とする（参照版の
  番号の一覧はなくなつた。）。第二号の二の「保有者になろうとする」「保有者である会社その他の法人を設立しようと
  する」は人と銀行の間の事実とし、銀行はこの状況の人から探す。現に保有者であるか（法第二条第九項）は
  この状況の人（`«この状況の人»`）から別に定める銀行を探して法第二条の `«銀行の主要株主基準値以上の数の議決権の
  保有者»` で、銀行を子会社とする持株会社であるか（同条第八項・第十二項）は法第五十二条の十七の
  `«銀行を子会社とする持株会社である»` と申請者の子会社の一覧で判断する。
* 第二項の各期間は日数で受け、一月又は二月の期間の末日をその合計日数だけ繰り延べる（期間に含まないものとする）。
* 努力義務の期限は `Deadline.between`（到着の日から、民法第百四十一条の期間の末日を繰り延べた日まで）とし、処分をした日で
  履行を判断する。申請がその事務所に到着した行政機関（内閣総理大臣又は金融庁長官等）は義務の引数で、到着の日は
  申請とその行政機関の関係として問う（「その事務所に到着」）。
-/

open Horei «銀行法» «銀行法施行令»

namespace «銀行法施行規則»

instrument "357M50000040010" "357M50000040010_20260930_508M60000002086" "府省令" "銀行法施行規則"

/-! ## 事実 -/

/-- 第一項: 認可等に関する一の申請。 -/
@[provision "40/1", term "当該申請" en "the application", entity]
structure «第四十条の認可等に関する申請» where
  deriving Repr, DecidableEq

/-- 第一項ただし書: 次に掲げる認可等のうち、その根拠（規定）を各号が名指すもの。令の各条によるものは、その長官権限の
行使を持つ。 -/
@[provision "40/1", term "次に掲げる認可等" en "the authorizations, etc. listed below"]
inductive «第四十条_認可等の根拠» where
  /-- 第一号の二: 法第五十二条の六十二第一項の規定による。 -/
  | «法第五十二条の六十二第一項の指定»
  /-- 第二号: 令第十七条の二第一項の規定による（その長官権限の行使）。 -/
  | «令第十七条の二第一項による認可等» («第四十条_令第十七条の二の権限の行使» : Ref «第十七条の二の長官権限の行使»)
  /-- 第四号: 令第十七条の三第一項の規定による（その長官権限の行使）。 -/
  | «令第十七条の三第一項による認可等» («第四十条_令第十七条の三の権限の行使» : Ref «第十七条の二の長官権限の行使»)
  /-- 第五号: 令第十七条の四第一項の規定による（その長官権限の行使）。 -/
  | «令第十七条の四第一項による認可等» («第四十条_令第十七条の四の権限の行使» : Ref «第十七条の四の長官権限の行使»)
  /-- 第六号: 令第十七条の五第一項の規定による（その長官権限の行使）。 -/
  | «令第十七条の五第一項による認可等» («第四十条_令第十七条の五の権限の行使» : Ref «第十七条の五の長官権限の行使»)
  deriving Repr, DecidableEq
attribute [provision "40/1/1_2", term "法第五十二条の六十二第一項の規定による" en "under Article 52-62, paragraph (1) of the Act"] «銀行法施行規則».«第四十条_認可等の根拠».«法第五十二条の六十二第一項の指定»
attribute [provision "40/1/2", term "令第十七条の二第一項の規定により" en "under Article 17-2, paragraph (1) of the Order"] «銀行法施行規則».«第四十条_認可等の根拠».«令第十七条の二第一項による認可等»
attribute [provision "40/1/4", term "令第十七条の三第一項の規定により" en "under Article 17-3, paragraph (1) of the Order"] «銀行法施行規則».«第四十条_認可等の根拠».«令第十七条の三第一項による認可等»
attribute [provision "40/1/5", term "令第十七条の四第一項の規定により" en "under Article 17-4, paragraph (1) of the Order"] «銀行法施行規則».«第四十条_認可等の根拠».«令第十七条の四第一項による認可等»
attribute [provision "40/1/6", term "令第十七条の五第一項の規定により" en "under Article 17-5, paragraph (1) of the Order"] «銀行法施行規則».«第四十条_認可等の根拠».«令第十七条の五第一項による認可等»

/-- 第四十条の判断に必要な、認可等に関する申請とその処分に関する事実、銀行・持株会社・主要株主に関する事実
（法第二条）及び金融庁長官等の別（第五条）。 -/
@[provision "40", situation]
structure «第四十条の申請の事実» extends «銀行法施行令».«第十七条の三の事実», «銀行法施行令».«第十七条の四の事実»,
    «銀行法施行令».«第十七条の五の事実», «銀行主要株主の事実», «持株会社の事実», «金融庁長官等の事実» where
  /-- 申請者（当該申請をした者）。 -/
  «第四十条_申請者» : Ref «第四十条の認可等に関する申請» → Ref «民法».«人»
  /-- 申請に係る処分が免許、許可、認可、承認、登録、認定又は指定であるか。 -/
  «第四十条_免許、許可、認可、承認、登録、認定又は指定である» : Ref «第四十条の認可等に関する申請» → Bool
  /-- その処分が法、令又はこの府令の規定によるものであるか。 -/
  «第四十条_法令又はこの府令の規定による» : Ref «第四十条の認可等に関する申請» → Bool
  /-- 認可等の根拠のうち第一項各号が名指すもの（いずれでもなければ none）。 -/
  «第四十条_認可等の根拠» : Ref «第四十条の認可等に関する申請» → Option «第四十条_認可等の根拠»
  /-- 第二号・第四号〜第六号: 他の財務局（福岡財務支局を含む。）の管轄区域に影響を及ぼすと認められるか（判断。
  令第十七条の二〜第十七条の五の規定により財務局長等が行う認可等である場合に限つて問う。）。 -/
  «第四十条_他の財務局の管轄区域に影響を及ぼすと認められる» : Ref «第四十条の認可等に関する申請» → Bool
  /-- 申請が予備審査に係るものであるか。 -/
  «第四十条_予備審査に係る» : Ref «第四十条の認可等に関する申請» → Bool
  /-- その銀行が金融庁長官が別に定める銀行であるか（告示への委任）。 -/
  «第四十条_金融庁長官が別に定める銀行である» : Ref «民法».«人» → Bool
  /-- 第二号の二: その者がその銀行の主要株主基準値以上の数の議決権の保有者になろうとする者であるか。 -/
  «第四十条_保有者になろうとする» : («者» : Ref «民法».«人») → («銀行» : Ref «民法».«人») → Bool
  /-- 第二号の二: その者がその銀行の主要株主基準値以上の数の議決権の保有者である会社その他の法人を設立しようと
  する者であるか。 -/
  «第四十条_保有者である法人を設立しようとする» : («者» : Ref «民法».«人») → («銀行» : Ref «民法».«人») → Bool
  /-- 申請がその行政機関（内閣総理大臣又は金融庁長官等）の事務所に到着した日（その事務所に到着していなければ
  none）。到着した行政機関が当該申請に対する処分をする。 -/
  «第四十条_申請が事務所に到着した日» :
    Ref «第四十条の認可等に関する申請» → Ref «国家行政組織法».«行政機関» → Option Date
  /-- 第二項第一号: 当該申請を補正するために要した日数。 -/
  «第四十条_申請を補正するために要した日数» : Ref «第四十条の認可等に関する申請» → Nat
  /-- 第二項第二号: 申請をした者が当該申請の内容を変更するために要した日数。 -/
  «第四十条_申請の内容を変更するために要した日数» : Ref «第四十条の認可等に関する申請» → Nat
  /-- 第二項第三号: 申請をした者が審査に必要と認められる資料を追加するために要した日数。 -/
  «第四十条_審査に必要と認められる資料を追加するために要した日数» : Ref «第四十条の認可等に関する申請» → Nat
  /-- 当該申請に対する処分をした日。していなければ none。 -/
  «第四十条_処分をした日» : Ref «第四十条の認可等に関する申請» → Option Date
attribute [provision "40/2/2", term "当該申請をした者" en "the person who filed the application"] «銀行法施行規則».«第四十条の申請の事実».«第四十条_申請者»
attribute [provision "40/1", term "免許、許可、認可、承認、登録、認定又は指定" en "the disposition applied for is a licence, permission, authorization, approval, registration, certification or designation"] «銀行法施行規則».«第四十条の申請の事実».«第四十条_免許、許可、認可、承認、登録、認定又は指定である»
attribute [provision "40/1", term "法、令又はこの府令の規定による" en "is made under the Act, the Order or this Ordinance"] «銀行法施行規則».«第四十条の申請の事実».«第四十条_法令又はこの府令の規定による»
attribute [provision "40/1", term "次に掲げる認可等" en "which of the authorizations, etc. listed below"] «銀行法施行規則».«第四十条の申請の事実».«第四十条_認可等の根拠»
attribute [provision "40/1/2", term "他の財務局（福岡財務支局を含む。）の管轄区域に影響を及ぼすと認められる" actor "内閣総理大臣又は金融庁長官等" en "is deemed to affect the jurisdictional district of another Local Finance Bureau (including the Fukuoka Local Finance Branch Bureau)" status "open"] «銀行法施行規則».«第四十条の申請の事実».«第四十条_他の財務局の管轄区域に影響を及ぼすと認められる»
attribute [provision "40/1", term "予備審査に係る" en "relates to a preliminary examination"] «銀行法施行規則».«第四十条の申請の事実».«第四十条_予備審査に係る»
attribute [provision "40/1/1", term "金融庁長官が別に定める銀行" actor "金融庁長官" en "bank separately specified by the Commissioner of the Financial Services Agency" status "delegated"] «銀行法施行規則».«第四十条の申請の事実».«第四十条_金融庁長官が別に定める銀行である»
attribute [provision "40/1/2_2", term "銀行の主要株主基準値以上の数の議決権の保有者になろうとする" en "intends to become a holder of voting rights in a bank at or above the major shareholder threshold"] «銀行法施行規則».«第四十条の申請の事実».«第四十条_保有者になろうとする»
attribute [provision "40/1/2_2", term "銀行の主要株主基準値以上の数の議決権の保有者である会社その他の法人を設立しようとする" en "intends to incorporate a company or other juridical person that is a holder of voting rights in a bank at or above the major shareholder threshold"] «銀行法施行規則».«第四十条の申請の事実».«第四十条_保有者である法人を設立しようとする»
attribute [provision "40/1", term "その事務所に到着" en "arrival at its office"] «銀行法施行規則».«第四十条の申請の事実».«第四十条_申請が事務所に到着した日»
attribute [provision "40/2/1", term "当該申請を補正するために要する期間" en "period required to amend the application"] «銀行法施行規則».«第四十条の申請の事実».«第四十条_申請を補正するために要した日数»
attribute [provision "40/2/2", term "当該申請の内容を変更するために要する期間" en "period required to change the content of the application"] «銀行法施行規則».«第四十条の申請の事実».«第四十条_申請の内容を変更するために要した日数»
attribute [provision "40/2/3", term "当該申請に係る審査に必要と認められる資料を追加するために要する期間" en "period required to add materials deemed necessary for the examination of the application"] «銀行法施行規則».«第四十条の申請の事実».«第四十条_審査に必要と認められる資料を追加するために要した日数»
attribute [provision "40/1", term "当該申請に対する処分をする" actor "内閣総理大臣又は金融庁長官等" en "date of the disposition on the application"] «銀行法施行規則».«第四十条の申請の事実».«第四十条_処分をした日»

/-! ## 第一項本文 -/

/-- 第一項: 内閣総理大臣又は金融庁長官等（金融庁長官、財務局長又は福岡財務支局長）。 -/
@[provision "40/1", term "内閣総理大臣又は金融庁長官等" en "the Prime Minister or the Commissioner of the Financial Services Agency, etc."]
def «第四十条_内閣総理大臣又は金融庁長官等» (w : «金融庁長官等の事実») («行政機関» : Ref «国家行政組織法».«行政機関») :
    Prop :=
  «行政機関» = «内閣法».«内閣総理大臣» ∨ «金融庁長官等» w «行政機関»

instance (w : «金融庁長官等の事実») (o : Ref «国家行政組織法».«行政機関») :
    Decidable («第四十条_内閣総理大臣又は金融庁長官等» w o) := by
  unfold «第四十条_内閣総理大臣又は金融庁長官等»; infer_instance

/-- 第一項: 「認可等」とは、法、令又はこの府令の規定による免許、許可、認可、承認、登録、認定又は指定をいう。 -/
@[provision "40/1", term "法、令又はこの府令の規定による免許、許可、認可、承認、登録、認定又は指定（以下「認可等」という"
    en "licence, permission, authorization, approval, registration, certification or designation under the Act, the Order or this Ordinance (\"authorization, etc.\")"]
def «第四十条_認可等» (w : «第四十条の申請の事実») («申請» : Ref «第四十条の認可等に関する申請») : Prop :=
  w.«第四十条_法令又はこの府令の規定による» «申請» = true ∧ w.«第四十条_免許、許可、認可、承認、登録、認定又は指定である» «申請» = true

instance (w : «第四十条の申請の事実») (a : Ref «第四十条の認可等に関する申請») : Decidable («第四十条_認可等» w a) := by
  unfold «第四十条_認可等»; infer_instance

/-- 第一項: 認可等に関する申請（予備審査に係るものを除く。）。 -/
@[provision "40/1", term "法、令又はこの府令の規定による免許、許可、認可、承認、登録、認定又は指定（以下「認可等」という。）に関する申請（予備審査に係るものを除く。）"
    en "application concerning an authorization, etc. (excluding one relating to a preliminary examination)"]
def «第四十条_認可等に関する申請» (w : «第四十条の申請の事実») («申請» : Ref «第四十条の認可等に関する申請») : Prop :=
  unless' («第四十条_認可等» w «申請») (w.«第四十条_予備審査に係る» «申請» = true)

instance (w : «第四十条の申請の事実») (a : Ref «第四十条の認可等に関する申請») :
    Decidable («第四十条_認可等に関する申請» w a) := by
  unfold «第四十条_認可等に関する申請»; infer_instance

/-! ## 第一項各号 -/

/-- 第一号等: 金融庁長官が別に定める銀行（告示への委任）。 -/
@[provision "40/1/1", term "金融庁長官が別に定める銀行"
    en "bank separately specified by the Commissioner (Article 40)" status "delegated"]
def «第四十条_金融庁長官が別に定める銀行» (w : «第四十条の申請の事実») («銀行» : Ref «民法».«人») : Prop :=
  «銀行法».«銀行» w.«to銀行の事実» «銀行» ∧ w.«第四十条_金融庁長官が別に定める銀行である» «銀行» = true

instance (w : «第四十条の申請の事実») (b : Ref «民法».«人») : Decidable («第四十条_金融庁長官が別に定める銀行» w b) := by
  unfold «第四十条_金融庁長官が別に定める銀行»; infer_instance

/-- 金融庁長官に対してする申請。 -/
@[provision "40/1/1", term "金融庁長官に対してする申請" en "application filed with the Commissioner"]
def «第四十条_金融庁長官に対してする申請» (w : «第四十条の申請の事実») («申請» : Ref «第四十条の認可等に関する申請») :
    Prop :=
  (w.«第四十条_申請が事務所に到着した日» «申請» «金融庁設置法».«金融庁長官»).isSome = true

instance (w : «第四十条の申請の事実») (a : Ref «第四十条の認可等に関する申請») :
    Decidable («第四十条_金融庁長官に対してする申請» w a) := by
  unfold «第四十条_金融庁長官に対してする申請»; infer_instance

/-- 第一号: 金融庁長官が別に定める銀行が金融庁長官に対してする申請に対する認可等。 -/
@[provision "40/1/1", term "金融庁長官が別に定める銀行が金融庁長官に対してする申請に対する認可等"
    en "authorization, etc. on an application filed with the Commissioner by a bank separately specified by the Commissioner"]
def «第四十条第一項第一号» (w : «第四十条の申請の事実») («申請» : Ref «第四十条の認可等に関する申請») : Prop :=
  «第四十条_金融庁長官に対してする申請» w «申請» ∧
  «第四十条_金融庁長官が別に定める銀行» w (w.«第四十条_申請者» «申請»)

instance (w : «第四十条の申請の事実») (a : Ref «第四十条の認可等に関する申請») : Decidable («第四十条第一項第一号» w a) := by
  unfold «第四十条第一項第一号»; infer_instance

/-- 第一号の二: 法第五十二条の六十二第一項の規定による指定。 -/
@[provision "40/1/1_2", term "法第五十二条の六十二第一項の規定による指定"
    en "designation under Article 52-62, paragraph (1) of the Act"]
def «第四十条第一項第一号の二» (w : «第四十条の申請の事実») («申請» : Ref «第四十条の認可等に関する申請») : Prop :=
  w.«第四十条_認可等の根拠» «申請» = some .«法第五十二条の六十二第一項の指定»

instance (w : «第四十条の申請の事実») (a : Ref «第四十条の認可等に関する申請») :
    Decidable («第四十条第一項第一号の二» w a) := by
  unfold «第四十条第一項第一号の二»; infer_instance

/-- 第二号・第四号〜第六号: 他の財務局（福岡財務支局を含む。）の管轄区域に影響を及ぼすと認められる（判断）。 -/
@[provision "40/1/2", term "他の財務局（福岡財務支局を含む。）の管轄区域に影響を及ぼすと認められる"
    actor "内閣総理大臣又は金融庁長官等"
    en "is deemed to affect the jurisdictional district of another Local Finance Bureau (including the Fukuoka Local Finance Branch Bureau)" status "open"]
def «第四十条_他の財務局の管轄区域に影響を及ぼすと認められる» (w : «第四十条の申請の事実»)
    («申請» : Ref «第四十条の認可等に関する申請») : Prop :=
  w.«第四十条_他の財務局の管轄区域に影響を及ぼすと認められる» «申請» = true

instance (w : «第四十条の申請の事実») (a : Ref «第四十条の認可等に関する申請») :
    Decidable («第四十条_他の財務局の管轄区域に影響を及ぼすと認められる» w a) := by
  unfold «第四十条_他の財務局の管轄区域に影響を及ぼすと認められる»; infer_instance

/-- 第二号: 令第十七条の二第一項の規定により財務局長又は福岡財務支局長が行う認可等。 -/
@[provision "40/1/2", term "令第十七条の二第一項の規定により財務局長又は福岡財務支局長が行う認可等"
    en "authorization, etc. made by a Director-General of a Local Finance Bureau or of the Fukuoka Local Finance Branch Bureau under Article 17-2, paragraph (1) of the Order"]
def «第四十条_令第十七条の二第一項により財務局長等が行う» (v : «第十七条の二の事実»)
    («会社分割等の後» : «第十六条の二の事実») (r : Option «第四十条_認可等の根拠») («判断の日» : Date) : Prop :=
  match r with
  | some (.«令第十七条の二第一項による認可等» e) => «第十七条の二第一項_財務局長等に委任される» v «会社分割等の後» e «判断の日»
  | _ => False

instance (v : «第十七条の二の事実») (u : «第十六条の二の事実») (r : Option «第四十条_認可等の根拠») (d : Date) :
    Decidable («第四十条_令第十七条の二第一項により財務局長等が行う» v u r d) := by
  unfold «第四十条_令第十七条の二第一項により財務局長等が行う»; split <;> infer_instance

/-- 第二号: 令第十七条の二第一項の規定により財務局長又は福岡財務支局長が行う認可等のうち、他の財務局（福岡財務
支局を含む。）の管轄区域に影響を及ぼすと認められる認可等。 -/
@[provision "40/1/2", term "令第十七条の二第一項の規定により財務局長又は福岡財務支局長が行う認可等のうち、他の財務局（福岡財務支局を含む。）の管轄区域に影響を及ぼすと認められる認可等"
    en "authorization, etc. made under Article 17-2, paragraph (1) of the Order by a Director-General of a Local Finance Bureau or of the Fukuoka Local Finance Branch Bureau that is deemed to affect the jurisdictional district of another Local Finance Bureau (including the Fukuoka Local Finance Branch Bureau)"]
def «第四十条第一項第二号» (w : «第四十条の申請の事実»)
    («会社分割等の後» : «第十六条の二の事実») («申請» : Ref «第四十条の認可等に関する申請») («判断の日» : Date) : Prop :=
  «第四十条_令第十七条の二第一項により財務局長等が行う» w.«to第十七条の二の事実» «会社分割等の後» (w.«第四十条_認可等の根拠» «申請») «判断の日» ∧
  «第四十条_他の財務局の管轄区域に影響を及ぼすと認められる» w «申請»

instance (w : «第四十条の申請の事実») (u : «第十六条の二の事実»)
    (a : Ref «第四十条の認可等に関する申請») (d : Date) : Decidable («第四十条第一項第二号» w u a d) := by
  unfold «第四十条第一項第二号»; infer_instance

/-- 第二号の二: 金融庁長官が別に定める銀行の主要株主基準値以上の数の議決権の保有者になろうとする者又は銀行の主要
株主基準値以上の数の議決権の保有者である会社その他の法人を設立しようとする者若しくは銀行の主要株主基準値以上の数の
議決権の保有者（現に保有者であるかは法第二条第九項。銀行はこの状況の人から探す。）。 -/
@[provision "40/1/2_2", term "金融庁長官が別に定める銀行の主要株主基準値以上の数の議決権の保有者になろうとする者又は銀行の主要株主基準値以上の数の議決権の保有者である会社その他の法人を設立しようとする者若しくは銀行の主要株主基準値以上の数の議決権の保有者"
    en "person intending to become a holder of voting rights at or above the major shareholder threshold in a bank separately specified by the Commissioner, person intending to incorporate a company or other juridical person that is such a holder, or such a holder"]
def «第四十条_別に定める銀行の主要株主基準値以上の数の議決権の保有者等» (w : «第四十条の申請の事実»)
    («者» : Ref «民法».«人») : Prop :=
  ∃ b ∈ w.«この状況の人», «第四十条_金融庁長官が別に定める銀行» w b ∧
    (w.«第四十条_保有者になろうとする» «者» b = true ∨ w.«第四十条_保有者である法人を設立しようとする» «者» b = true ∨
      «銀行の主要株主基準値以上の数の議決権の保有者» w.«to銀行主要株主の事実» «者» b)

instance (w : «第四十条の申請の事実») (p : Ref «民法».«人») :
    Decidable («第四十条_別に定める銀行の主要株主基準値以上の数の議決権の保有者等» w p) := by
  unfold «第四十条_別に定める銀行の主要株主基準値以上の数の議決権の保有者等»; infer_instance

/-- 第二号の二: 金融庁長官が別に定める銀行の主要株主基準値以上の数の議決権の保有者になろうとする者又は銀行の主要
株主基準値以上の数の議決権の保有者である会社その他の法人を設立しようとする者若しくは銀行の主要株主基準値以上の数の
議決権の保有者が金融庁長官に対してする申請に対する認可等。 -/
@[provision "40/1/2_2", term "金融庁長官が別に定める銀行の主要株主基準値以上の数の議決権の保有者になろうとする者又は銀行の主要株主基準値以上の数の議決権の保有者である会社その他の法人を設立しようとする者若しくは銀行の主要株主基準値以上の数の議決権の保有者が金融庁長官に対してする申請に対する認可等"
    en "authorization, etc. on an application filed with the Commissioner by such a person intending to become, or to incorporate, or being a holder of voting rights at or above the major shareholder threshold"]
def «第四十条第一項第二号の二» (w : «第四十条の申請の事実») («申請» : Ref «第四十条の認可等に関する申請») : Prop :=
  «第四十条_金融庁長官に対してする申請» w «申請» ∧
  «第四十条_別に定める銀行の主要株主基準値以上の数の議決権の保有者等» w (w.«第四十条_申請者» «申請»)

instance (w : «第四十条の申請の事実») (a : Ref «第四十条の認可等に関する申請») :
    Decidable («第四十条第一項第二号の二» w a) := by
  unfold «第四十条第一項第二号の二»; infer_instance

/-- 第三号: 金融庁長官が別に定める銀行を子会社とする持株会社が金融庁長官に対してする申請に対する認可等。 -/
@[provision "40/1/3", term "金融庁長官が別に定める銀行を子会社とする持株会社が金融庁長官に対してする申請に対する認可等"
    en "authorization, etc. on an application filed with the Commissioner by a holding company having as its subsidiary a bank separately specified by the Commissioner"]
def «第四十条第一項第三号» (w : «第四十条の申請の事実») («申請» : Ref «第四十条の認可等に関する申請») : Prop :=
  «第四十条_金融庁長官に対してする申請» w «申請» ∧
  «銀行を子会社とする持株会社である» w.«to持株会社の事実» (w.«第四十条_申請者» «申請») ∧
  ∃ b ∈ «子会社の一覧» w.«to子会社の事実» (w.«第四十条_申請者» «申請»), «第四十条_金融庁長官が別に定める銀行» w b ∧
    «子会社» w.«to子会社の事実» (w.«第四十条_申請者» «申請») b

instance (w : «第四十条の申請の事実») (a : Ref «第四十条の認可等に関する申請») : Decidable («第四十条第一項第三号» w a) := by
  unfold «第四十条第一項第三号»; infer_instance

/-- 第四号: 令第十七条の三第一項の規定により財務局長又は福岡財務支局長が行う認可等。 -/
@[provision "40/1/4", term "令第十七条の三第一項の規定により財務局長又は福岡財務支局長が行う認可等"
    en "authorization, etc. made by a Director-General of a Local Finance Bureau or of the Fukuoka Local Finance Branch Bureau under Article 17-3, paragraph (1) of the Order"]
def «第四十条_令第十七条の三第一項により財務局長等が行う» (v : «第十七条の三の事実»)
    («会社分割等の後» : «第十六条の二の事実») (r : Option «第四十条_認可等の根拠») («判断の日» : Date) : Prop :=
  match r with
  | some (.«令第十七条の三第一項による認可等» e) => «第十七条の三第一項_財務局長等に委任される» v «会社分割等の後»
      (v.«第十七条の二_行使する長官権限» e) (v.«第十七条の三_権限に係る持株会社» e) «判断の日»
  | _ => False

instance (v : «第十七条の三の事実») (u : «第十六条の二の事実») (r : Option «第四十条_認可等の根拠») (d : Date) :
    Decidable («第四十条_令第十七条の三第一項により財務局長等が行う» v u r d) := by
  unfold «第四十条_令第十七条の三第一項により財務局長等が行う»; split <;> infer_instance

/-- 第四号: 令第十七条の三第一項の規定により財務局長又は福岡財務支局長が行う認可等のうち、他の財務局（福岡財務
支局を含む。）の管轄区域に影響を及ぼすと認められる認可等。 -/
@[provision "40/1/4", term "令第十七条の三第一項の規定により財務局長又は福岡財務支局長が行う認可等のうち、他の財務局（福岡財務支局を含む。）の管轄区域に影響を及ぼすと認められる認可等"
    en "authorization, etc. made under Article 17-3, paragraph (1) of the Order by a Director-General of a Local Finance Bureau or of the Fukuoka Local Finance Branch Bureau that is deemed to affect the jurisdictional district of another Local Finance Bureau (including the Fukuoka Local Finance Branch Bureau)"]
def «第四十条第一項第四号» (w : «第四十条の申請の事実»)
    («会社分割等の後» : «第十六条の二の事実») («申請» : Ref «第四十条の認可等に関する申請») («判断の日» : Date) : Prop :=
  «第四十条_令第十七条の三第一項により財務局長等が行う» w.«to第十七条の三の事実» «会社分割等の後» (w.«第四十条_認可等の根拠» «申請») «判断の日» ∧
  «第四十条_他の財務局の管轄区域に影響を及ぼすと認められる» w «申請»

instance (w : «第四十条の申請の事実») (u : «第十六条の二の事実»)
    (a : Ref «第四十条の認可等に関する申請») (d : Date) : Decidable («第四十条第一項第四号» w u a d) := by
  unfold «第四十条第一項第四号»; infer_instance

/-- 第五号: 令第十七条の四第一項の規定により財務局長又は福岡財務支局長が行う認可等。 -/
@[provision "40/1/5", term "令第十七条の四第一項の規定により財務局長又は福岡財務支局長が行う認可等"
    en "authorization, etc. made by a Director-General of a Local Finance Bureau or of the Fukuoka Local Finance Branch Bureau under Article 17-4, paragraph (1) of the Order"]
def «第四十条_令第十七条の四第一項により財務局長等が行う» (v : «第十七条の四の事実») (r : Option «第四十条_認可等の根拠») :
    Prop :=
  match r with
  | some (.«令第十七条の四第一項による認可等» e) => «第十七条の四第一項_財務局長等に委任される» v
      (v.«第十七条の四_行使する長官権限» e) (v.«第十七条の四_権限に係る者» e)
  | _ => False

instance (v : «第十七条の四の事実») (r : Option «第四十条_認可等の根拠») :
    Decidable («第四十条_令第十七条の四第一項により財務局長等が行う» v r) := by
  unfold «第四十条_令第十七条の四第一項により財務局長等が行う»; split <;> infer_instance

/-- 第五号: 令第十七条の四第一項の規定により財務局長又は福岡財務支局長が行う認可等のうち、他の財務局（福岡財務
支局を含む。）の管轄区域に影響を及ぼすと認められる認可等。 -/
@[provision "40/1/5", term "令第十七条の四第一項の規定により財務局長又は福岡財務支局長が行う認可等のうち、他の財務局（福岡財務支局を含む。）の管轄区域に影響を及ぼすと認められる認可等"
    en "authorization, etc. made under Article 17-4, paragraph (1) of the Order by a Director-General of a Local Finance Bureau or of the Fukuoka Local Finance Branch Bureau that is deemed to affect the jurisdictional district of another Local Finance Bureau (including the Fukuoka Local Finance Branch Bureau)"]
def «第四十条第一項第五号» (w : «第四十条の申請の事実»)
    («申請» : Ref «第四十条の認可等に関する申請») : Prop :=
  «第四十条_令第十七条の四第一項により財務局長等が行う» w.«to第十七条の四の事実» (w.«第四十条_認可等の根拠» «申請») ∧
  «第四十条_他の財務局の管轄区域に影響を及ぼすと認められる» w «申請»

instance (w : «第四十条の申請の事実») (a : Ref «第四十条の認可等に関する申請») :
    Decidable («第四十条第一項第五号» w a) := by
  unfold «第四十条第一項第五号»; infer_instance

/-- 第六号: 令第十七条の五第一項の規定により財務局長又は福岡財務支局長が行う認可等。 -/
@[provision "40/1/6", term "令第十七条の五第一項の規定により財務局長又は福岡財務支局長が行う認可等"
    en "authorization, etc. made by a Director-General of a Local Finance Bureau or of the Fukuoka Local Finance Branch Bureau under Article 17-5, paragraph (1) of the Order"]
def «第四十条_令第十七条の五第一項により財務局長等が行う» (v : «第十七条の五の事実») (r : Option «第四十条_認可等の根拠») :
    Prop :=
  match r with
  | some (.«令第十七条の五第一項による認可等» e) => «第十七条の五第一項_財務局長等に委任される» v
      (v.«第十七条の五_行使する長官権限» e) (v.«第十七条の五_権限に係る者» e)
  | _ => False

instance (v : «第十七条の五の事実») (r : Option «第四十条_認可等の根拠») :
    Decidable («第四十条_令第十七条の五第一項により財務局長等が行う» v r) := by
  unfold «第四十条_令第十七条の五第一項により財務局長等が行う»; split <;> infer_instance

/-- 第六号: 令第十七条の五第一項の規定により財務局長又は福岡財務支局長が行う認可等のうち、他の財務局（福岡財務
支局を含む。）の管轄区域に影響を及ぼすと認められる認可等。 -/
@[provision "40/1/6", term "令第十七条の五第一項の規定により財務局長又は福岡財務支局長が行う認可等のうち、他の財務局（福岡財務支局を含む。）の管轄区域に影響を及ぼすと認められる認可等"
    en "authorization, etc. made under Article 17-5, paragraph (1) of the Order by a Director-General of a Local Finance Bureau or of the Fukuoka Local Finance Branch Bureau that is deemed to affect the jurisdictional district of another Local Finance Bureau (including the Fukuoka Local Finance Branch Bureau)"]
def «第四十条第一項第六号» (w : «第四十条の申請の事実»)
    («申請» : Ref «第四十条の認可等に関する申請») : Prop :=
  «第四十条_令第十七条の五第一項により財務局長等が行う» w.«to第十七条の五の事実» (w.«第四十条_認可等の根拠» «申請») ∧
  «第四十条_他の財務局の管轄区域に影響を及ぼすと認められる» w «申請»

instance (w : «第四十条の申請の事実») (a : Ref «第四十条の認可等に関する申請») :
    Decidable («第四十条第一項第六号» w a) := by
  unfold «第四十条第一項第六号»; infer_instance

/-- 第一項ただし書: 次に掲げる認可等（第一号から第六号まで）のいずれかに関する申請。令第十七条の二・第十七条の三の
長官権限の行使は本条の状況が拡張する令第十七条の三の状況（第十七条の二のものを含む。）とその会社分割等の後の状況で、
令第十七条の四・第十七条の五のものは同じく拡張するそれぞれの状況で判断する。 -/
@[provision "40/1", term "次に掲げる認可等に関する申請" en "application concerning any of the authorizations, etc. listed below"]
def «第四十条第一項各号に掲げる認可等» (w : «第四十条の申請の事実»)
    («会社分割等の後» : «第十六条の二の事実») («申請» : Ref «第四十条の認可等に関する申請») («判断の日» : Date) : Prop :=
  «第四十条第一項第一号» w «申請» ∨ «第四十条第一項第一号の二» w «申請» ∨
  «第四十条第一項第二号» w «会社分割等の後» «申請» «判断の日» ∨
  «第四十条第一項第二号の二» w «申請» ∨ «第四十条第一項第三号» w «申請» ∨
  «第四十条第一項第四号» w «会社分割等の後» «申請» «判断の日» ∨
  «第四十条第一項第五号» w «申請» ∨ «第四十条第一項第六号» w «申請»

instance (w : «第四十条の申請の事実») (u : «第十六条の二の事実») (a : Ref «第四十条の認可等に関する申請») (d : Date) :
    Decidable («第四十条第一項各号に掲げる認可等» w u a d) := by
  unfold «第四十条第一項各号に掲げる認可等»; infer_instance

/-! ## 期間 -/

/-- 第一項本文: 一月。 -/
@[provision "40/1", term "一月" en "one month"]
def «第四十条_一月» : Period := .months 1

/-- 第一項ただし書: 二月。 -/
@[provision "40/1", term "二月" en "two months"]
def «第四十条_二月» : Period := .months 2

/-- 第二項第一号: 当該申請を補正するために要する期間（日数）。 -/
@[provision "40/2/1", term "当該申請を補正するために要する期間" en "period required to amend the application"]
def «第四十条第二項第一号の期間» (w : «第四十条の申請の事実») («申請» : Ref «第四十条の認可等に関する申請») : Nat :=
  w.«第四十条_申請を補正するために要した日数» «申請»

/-- 第二項第二号: 当該申請をした者が当該申請の内容を変更するために要する期間（日数）。 -/
@[provision "40/2/2", term "当該申請をした者が当該申請の内容を変更するために要する期間"
    en "period required by the applicant to change the content of the application"]
def «第四十条第二項第二号の期間» (w : «第四十条の申請の事実») («申請» : Ref «第四十条の認可等に関する申請») : Nat :=
  w.«第四十条_申請の内容を変更するために要した日数» «申請»

/-- 第二項第三号: 当該申請をした者が当該申請に係る審査に必要と認められる資料を追加するために要する期間（日数）。 -/
@[provision "40/2/3", term "当該申請をした者が当該申請に係る審査に必要と認められる資料を追加するために要する期間"
    en "period required by the applicant to add materials deemed necessary for the examination of the application"]
def «第四十条第二項第三号の期間» (w : «第四十条の申請の事実») («申請» : Ref «第四十条の認可等に関する申請») : Nat :=
  w.«第四十条_審査に必要と認められる資料を追加するために要した日数» «申請»

/-- 第二項: 前項に規定する期間には、次に掲げる期間を含まないものとする（含まない期間の合計日数）。 -/
@[provision "40/2", term "前項に規定する期間には、次に掲げる期間を含まないものとする"
    en "the period provided in the preceding paragraph does not include the following periods"]
def «第四十条第二項_含まない期間の日数» (w : «第四十条の申請の事実») («申請» : Ref «第四十条の認可等に関する申請») :
    Nat :=
  «第四十条第二項第一号の期間» w «申請» + «第四十条第二項第二号の期間» w «申請» + «第四十条第二項第三号の期間» w «申請»

/-! ## 努力義務 -/

/-- 第一項: 内閣総理大臣又は金融庁長官等は、認可等に関する申請（予備審査に係るものを除く。）がその事務所に到着
してから一月以内に、当該申請に対する処分をするよう努めるものとする。ただし、次に掲げる認可等に関する申請に対する
処分は、二月以内にするよう努めるものとする（努力義務。処分をする行政機関が申請者に対して負う。期間の末日は第二項の
期間の日数だけ繰り延べる。）。 -/
@[provision "40/1", term "内閣総理大臣又は金融庁長官等は、法、令又はこの府令の規定による免許、許可、認可、承認、登録、認定又は指定（以下「認可等」という。）に関する申請（予備審査に係るものを除く。）がその事務所に到着してから一月以内に、当該申請に対する処分をするよう努めるものとする。ただし、次に掲げる認可等に関する申請に対する処分は、二月以内にするよう努めるものとする"
    en "the Prime Minister or the Commissioner of the Financial Services Agency, etc. shall endeavour to make a disposition on an application concerning an authorization, etc. within one month after it arrives at their office, or within two months for the authorizations, etc. listed below"]
def «第四十条_処分をするよう努める義務» (w : «第四十条の申請の事実»)
    («会社分割等の後» : «第十六条の二の事実») («申請» : Ref «第四十条の認可等に関する申請»)
    («内閣総理大臣又は金融庁長官等» : Ref «国家行政組織法».«行政機関») («判断の日» : Date) :
    Option (Duty «民法».«人» «国家行政組織法».«行政機関») :=
  match w.«第四十条_申請が事務所に到着した日» «申請» «内閣総理大臣又は金融庁長官等» with
  | none => none
  | some «到着の日» =>
    if «第四十条_内閣総理大臣又は金融庁長官等» w.«to金融庁長官等の事実» «内閣総理大臣又は金融庁長官等» ∧
        «第四十条_認可等に関する申請» w «申請» then
      let «期間» := if «第四十条第一項各号に掲げる認可等» w «会社分割等の後» «申請» «判断の日» then «第四十条_二月» else «第四十条_一月»
      some {
        obligor := .organ «内閣総理大臣又は金融庁長官等»
        owedTo := .person (w.«第四十条_申請者» «申請»)
        deadline := .between «到着の日»
          ((«民法».«期間の末日» { «期間» := «期間», «期間の初日» := «到着の日», «午前零時から始まる» := false }).addDays
            («第四十条第二項_含まない期間の日数» w «申請»)) }
    else none

/-- 第一項の努力義務を満たす: 期間内に当該申請に対する処分をした。 -/
@[provision "40/1"]
def «第四十条_処分をするよう努める義務を満たす» (w : «第四十条の申請の事実»)
    («会社分割等の後» : «第十六条の二の事実») («申請» : Ref «第四十条の認可等に関する申請»)
    («内閣総理大臣又は金融庁長官等» : Ref «国家行政組織法».«行政機関») («判断の日» : Date) : Prop :=
  ∀ d ∈ («第四十条_処分をするよう努める義務» w «会社分割等の後» «申請» «内閣総理大臣又は金融庁長官等» «判断の日»).toList,
    ∃ f ∈ (w.«第四十条_処分をした日» «申請»).toList, d.deadline.metBy f false = true

instance (w : «第四十条の申請の事実») (u : «第十六条の二の事実») (a : Ref «第四十条の認可等に関する申請»)
    (o : Ref «国家行政組織法».«行政機関») (d : Date) :
    Decidable («第四十条_処分をするよう努める義務を満たす» w u a o d) := by
  unfold «第四十条_処分をするよう努める義務を満たす»; infer_instance

end «銀行法施行規則»
