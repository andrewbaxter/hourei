import Horei
import Law.L323AC0000000120.Organs
import Law.L412CO0000000250.Organs

/-!
# 財務省設置法 — 財務省、財務大臣、財務局、財務支局

第二条（設置）、第十三条（財務局）及び第十四条（財務支局）を符号化する。他の法令（銀行法第五十七条の七、
銀行法施行令第十七条の二、銀行法施行規則第五条・第三十七条 …）が名指す行政機関（財務大臣、財務局長、福岡
財務支局長）はここの定数で表す。

* 行政機関は `«国家行政組織法».«行政機関»` の参照である。財務局・財務支局は、他の法令と同じく、その長である
  行政機関（財務局長・財務支局長）で表す。
* 財務局の名称、位置、管轄区域及び内部組織は政令で定める（第十三条第三項）。財務支局の名称、位置及び管轄区域も
  政令で定める（第十四条第三項）。その政令（財務省組織令）の第八十条・第八十一条・第八十二条は
  `Law/L412CO0000000250/Organs.lean` に符号化してあるので、個々の財務局長（北海道財務局長 …）・福岡財務支局長の
  定数はそこにあり、第十三条第一項の「財務局」・第十四条第一項の「財務支局」の定義は同令の表の名称の欄の一覧で
  計算する。第十三条第三項・第十四条第三項の定める名称、位置、管轄区域（及び内部組織）も同令の表の行・同令第八十一条の
  部から計算する（委任事項としては問わない。）。内部組織のうち財務省令（財務省組織規則）で定めるもの（同令第八十一条
  第三項）は同令の委任事項、財務支局の所掌事務及び内部組織（第十四条第四項）は本法の委任事項として問う。
* 沖縄総合事務局長は内閣府設置法第四十三条第一項の機関（`Law/L411AC0000000089/Organs.lean`）であつて本法の財務局・
  財務支局ではないが、銀行法施行規則第十九条の四等が財務局長と並べて名指すので、同 module の配線
  `«内閣府設置法».«財務局長又は財務支局長»` がそれを含める（同 module が本法を import するので、配線はそちらに置く。）。
* 第十三条第一項が引く本法第四条第一項各号・金融庁設置法第四条第一項各号は未符号化なので、その事務に当たるかは
  事務についての事実として問う。「法令の規定により財務局に属させられた」「別に法令で定めるもの」は他の法令の
  定めによる（委任事項）。
* 第十四条第五項は前条第二項を財務支局に準用する。第十四条の事実は第十三条の事実を拡張し、準用の定義は
  第十三条第二項の定義を財務支局の事実で呼ぶ。
-/

open Horei

namespace «財務省設置法»

instrument "411AC0000000095" "411AC0000000095_20260521_507AC0000000039" "法律" "財務省設置法"

/-! ## 第二条（設置） -/

/-- 第二条第一項: 国家行政組織法第三条第二項の規定に基づいて設置される財務省。 -/
@[provision "2/1", term "国家行政組織法（昭和二十三年法律第百二十号）第三条第二項の規定に基づいて、財務省を設置する" en "the Ministry of Finance is established under Article 3(2) of the National Government Organization Act"]
def «財務省» : Ref «国家行政組織法».«行政機関» := named% "財務省"

/-- 第二条第二項: 財務大臣（財務省の長）。 -/
@[provision "2/2", term "財務省の長は、財務大臣とする" en "the head of the Ministry of Finance is the Minister of Finance"]
def «財務大臣» : Ref «国家行政組織法».«行政機関» := named% "財務大臣"

/-! ## 第十三条（財務局） -/

/-- 第十三条第一項: 財務局（その長である財務局長で表す。）。いずれの行政機関が財務局であるか（名称、位置、
管轄区域）は第三項により政令で定める: 財務省組織令第八十条の表の名称の欄に掲げる財務局であるか。 -/
@[provision "13/1", term "財務局" context "財務局は、財務省" en "Local Finance Bureau"]
def «財務局» («行政機関» : Ref «国家行政組織法».«行政機関») : Prop :=
  «財務省組織令».«財務局» «行政機関»

instance (o : Ref «国家行政組織法».«行政機関») : Decidable («財務局» o) := by
  unfold «財務局»; infer_instance

/-- 第十三条第一項: 事務（財務局がつかさどるかを問う一の事務）。 -/
@[provision "13/1", term "事務" context "掲げる事務を分掌し" en "affair", entity]
structure «第十三条_事務» where
  deriving Repr, DecidableEq

/-- 第十三条第一項各号: 財務局が分掌する、次に掲げる事務の別。 -/
@[provision "13/1"]
inductive «第十三条第一項各号に掲げる事務» where
  | «国の予算の作成»
  | «国家公務員の旅費の制度»
  | «国内資金運用の調整»
  | «日本銀行の国庫金の取扱事務の監督»
  | «財政融資資金の管理及び運用»
  | «所掌事務に関する外国為替の取引の管理及び調整»
  | «金の政府買入れ»
  deriving Repr, DecidableEq
attribute [provision "13/1/1", term "国の予算の作成に関すること" en "matters concerning the preparation of the national budget"] «財務省設置法».«第十三条第一項各号に掲げる事務».«国の予算の作成»
attribute [provision "13/1/2", term "国家公務員の旅費の制度に関すること" en "matters concerning the travel expense system for national public employees"] «財務省設置法».«第十三条第一項各号に掲げる事務».«国家公務員の旅費の制度»
attribute [provision "13/1/3", term "国内資金運用の調整に関すること" en "matters concerning the coordination of domestic fund management"] «財務省設置法».«第十三条第一項各号に掲げる事務».«国内資金運用の調整»
attribute [provision "13/1/4", term "日本銀行の国庫金の取扱事務を監督すること" en "supervising the Bank of Japan's handling of treasury funds"] «財務省設置法».«第十三条第一項各号に掲げる事務».«日本銀行の国庫金の取扱事務の監督»
attribute [provision "13/1/5", term "財政融資資金の管理及び運用に関すること" en "matters concerning the management and investment of the Fiscal Loan Fund"] «財務省設置法».«第十三条第一項各号に掲げる事務».«財政融資資金の管理及び運用»
attribute [provision "13/1/6", term "所掌事務に関する外国為替の取引の管理及び調整に関すること" en "matters concerning the control and coordination of foreign exchange transactions within its jurisdiction"] «財務省設置法».«第十三条第一項各号に掲げる事務».«所掌事務に関する外国為替の取引の管理及び調整»
attribute [provision "13/1/7", term "金の政府買入れに関すること" en "matters concerning government purchases of gold"] «財務省設置法».«第十三条第一項各号に掲げる事務».«金の政府買入れ»

/-- 第十三条の判断に必要な、事務及び財務局に関する事実。 -/
@[provision "13", situation]
structure «第十三条の事実» where
  /-- 第一項: その事務が、財務省の所掌事務のうち第四条第一項第一号、第三号、第六号、第八号、第十号、第十二号、
  第十四号、第十五号、第三十二号、第三十五号、第三十六号、第四十号、第四十一号、第四十二号（製造たばこの特定販売業、
  塩特定販売業及び特殊用塩特定販売業を営む者の監督に関することを除く。）から第四十六号まで、第六十一号及び
  第六十五号に掲げる事務であるか（第四条は未符号化なので問う。）。 -/
  «第十三条_第四条第一項の掲げる号に掲げる事務である» : Ref «第十三条_事務» → Bool
  /-- 第一項: その事務が、同項各号に掲げる事務のいずれかに該当するか。 -/
  «第十三条_次に掲げる事務に該当する» : Ref «第十三条_事務» → Bool
  /-- 第一項: 同項各号に掲げる事務のいずれに当たるか（該当するときに読む。）。 -/
  «第十三条_次に掲げる事務の別» : Ref «第十三条_事務» → «第十三条第一項各号に掲げる事務»
  /-- 第一項: その事務が、金融庁設置法第四条第一項各号に掲げる事務のうち法令の規定により財務局に属させられた
  事務であるか（委任事項。属させる法令による。）。 -/
  «第十三条_法令の規定により財務局に属させられた事務である» : Ref «第十三条_事務» → Bool
  /-- 第二項: その事務が、金融庁長官の指揮監督から別に法令で定めるものとして除かれるか（委任事項）。 -/
  «第十三条_別に法令で定めるものである» : Ref «第十三条_事務» → Bool
attribute [provision "13/1", term "財務省の所掌事務のうち第四条第一項第一号、第三号、第六号、第八号、第十号、第十二号、第十四号、第十五号、第三十二号、第三十五号、第三十六号、第四十号、第四十一号、第四十二号（製造たばこの特定販売業、塩特定販売業及び特殊用塩特定販売業を営む者の監督に関することを除く。）から第四十六号まで、第六十一号及び第六十五号に掲げる事務" en "is an affair under the listed items of Article 4(1) among the affairs under the jurisdiction of the Ministry of Finance (excluding supervision of specified sellers of manufactured tobacco and of salt)"] «財務省設置法».«第十三条の事実».«第十三条_第四条第一項の掲げる号に掲げる事務である»
attribute [provision "13/1", term "次に掲げる事務" en "is one of the following affairs"] «財務省設置法».«第十三条の事実».«第十三条_次に掲げる事務に該当する»
attribute [provision "13/1", term "金融庁設置法（平成十年法律第百三十号）第四条第一項各号に掲げる事務のうち法令の規定により財務局に属させられた事務" en "is an affair under the items of Article 4(1) of the Act for Establishment of the Financial Services Agency assigned to a Local Finance Bureau by laws and regulations" status "delegated"] «財務省設置法».«第十三条の事実».«第十三条_法令の規定により財務局に属させられた事務である»
attribute [provision "13/2", term "別に法令で定めるもの" en "is one separately provided for by laws and regulations" status "delegated"] «財務省設置法».«第十三条の事実».«第十三条_別に法令で定めるものである»

/-- 第十三条第一項: 財務局は、財務省の所掌事務のうち第四条第一項の掲げる号に掲げる事務並びに同項各号に掲げる
事務を分掌し、並びに金融庁設置法第四条第一項各号に掲げる事務のうち法令の規定により財務局に属させられた事務を
つかさどる。その事務が財務局のつかさどる事務であるか。 -/
@[provision "13/1", term "財務局は、財務省の所掌事務のうち第四条第一項第一号、第三号、第六号、第八号、第十号、第十二号、第十四号、第十五号、第三十二号、第三十五号、第三十六号、第四十号、第四十一号、第四十二号（製造たばこの特定販売業、塩特定販売業及び特殊用塩特定販売業を営む者の監督に関することを除く。）から第四十六号まで、第六十一号及び第六十五号に掲げる事務並びに次に掲げる事務を分掌し、並びに金融庁設置法（平成十年法律第百三十号）第四条第一項各号に掲げる事務のうち法令の規定により財務局に属させられた事務をつかさどる" en "a Local Finance Bureau shares the listed affairs of the Ministry of Finance and the following affairs, and administers the affairs under Article 4(1) of the Act for Establishment of the Financial Services Agency assigned to it by laws and regulations"]
def «第十三条第一項_財務局がつかさどる事務» (w : «第十三条の事実») («事務» : Ref «第十三条_事務») : Prop :=
  w.«第十三条_第四条第一項の掲げる号に掲げる事務である» «事務» = true ∨
  w.«第十三条_次に掲げる事務に該当する» «事務» = true ∨
  w.«第十三条_法令の規定により財務局に属させられた事務である» «事務» = true

instance (w : «第十三条の事実») (j : Ref «第十三条_事務») : Decidable («第十三条第一項_財務局がつかさどる事務» w j) := by
  unfold «第十三条第一項_財務局がつかさどる事務»; infer_instance

/-- 第十三条第二項: 財務局は、前項に規定する財務局に属させられた事務については、別に法令で定めるものを除き、
金融庁長官の指揮監督を受ける。その事務について財務局が金融庁長官の指揮監督を受けるか。 -/
@[provision "13/2", term "財務局は、前項に規定する財務局に属させられた事務については、別に法令で定めるものを除き、金融庁長官の指揮監督を受けるものとする" en "with regard to the affairs assigned to it under the preceding paragraph, a Local Finance Bureau is subject to the direction and supervision of the Commissioner of the Financial Services Agency, except as separately provided for by laws and regulations"]
def «第十三条第二項_金融庁長官の指揮監督を受ける» (w : «第十三条の事実») («事務» : Ref «第十三条_事務») : Prop :=
  w.«第十三条_法令の規定により財務局に属させられた事務である» «事務» = true ∧
  w.«第十三条_別に法令で定めるものである» «事務» = false

instance (w : «第十三条の事実») (j : Ref «第十三条_事務») : Decidable («第十三条第二項_金融庁長官の指揮監督を受ける» w j) := by
  unfold «第十三条第二項_金融庁長官の指揮監督を受ける»; infer_instance

/-- 第十三条第三項: 財務局の名称、位置、管轄区域及び内部組織は、政令で定める。その行政機関（財務局）について政令
（財務省組織令）が定める名称、位置及び管轄区域（同令第八十条の表のその財務局の行）並びに内部組織（同令第八十一条
第一項・第二項によりその財務局に置く部）。財務局でなければない。内部組織のうち財務省令で定めるもの（同令第八十一条
第三項）は同令の委任事項であつて、ここでは読まない。 -/
@[provision "13/3", term "財務局の名称、位置、管轄区域及び内部組織は、政令で定める" en "the name, location, jurisdictional district and internal organization of a Local Finance Bureau are specified by Cabinet Order"]
def «第十三条第三項_政令で定める財務局の名称、位置、管轄区域及び内部組織» («行政機関» : Ref «国家行政組織法».«行政機関») :
    Option («財務省組織令».«名称、位置及び管轄区域» × List «財務省組織令».«部») :=
  («財務省組織令».«第八十条_財務局の名称、位置及び管轄区域».find? (fun r => decide (r.«名称» = «行政機関»))).map
    fun r => (r, «財務省組織令».«第八十一条第二項_財務局に置く部» «行政機関»)

/-! ## 第十四条（財務支局） -/

/-- 第十四条第一項: 財務支局（財務局の所掌事務の一部を分掌させるため、所要の地に置かれるもの。その長である
財務支局長で表す。）。いずれの行政機関が財務支局であるか（名称、位置、管轄区域）は第三項により政令で定める:
財務省組織令第八十二条の表の名称の欄に掲げる財務支局であるか。 -/
@[provision "14/1", term "財務局の所掌事務の一部を分掌させるため、所要の地に、財務支局を置く" en "Local Finance Branch Bureaus are established at necessary places to share part of the affairs of Local Finance Bureaus"]
def «財務支局» («行政機関» : Ref «国家行政組織法».«行政機関») : Prop :=
  «財務省組織令».«財務支局» «行政機関»

instance (o : Ref «国家行政組織法».«行政機関») : Decidable («財務支局» o) := by
  unfold «財務支局»; infer_instance

/-- 第十四条の判断に必要な、事務及び財務支局に関する事実（第五項が前条第二項を準用するので、第十三条の事実を
拡張する。）。 -/
@[provision "14", situation]
structure «第十四条の事実» extends «第十三条の事実» where
  /-- 第二項: その事務が、金融庁設置法第四条第一項各号に掲げる事務のうち法令の規定により財務支局に属させられた
  事務であるか（委任事項。属させる法令による。）。 -/
  «第十四条_法令の規定により財務支局に属させられた事務である» : Ref «第十三条_事務» → Bool
  /-- 第四項: その行政機関（財務支局）が、財務省令で定める所掌事務及び内部組織を有するか（委任事項。財務省組織
  規則による。）。 -/
  «第十四条_財務省令で定める所掌事務及び内部組織を有する» : Ref «国家行政組織法».«行政機関» → Bool
attribute [provision "14/2", term "金融庁設置法第四条第一項各号に掲げる事務のうち法令の規定により財務支局に属させられた事務" en "is an affair under the items of Article 4(1) of the Act for Establishment of the Financial Services Agency assigned to a Local Finance Branch Bureau by laws and regulations" status "delegated"] «財務省設置法».«第十四条の事実».«第十四条_法令の規定により財務支局に属させられた事務である»
attribute [provision "14/4", term "財務支局の所掌事務及び内部組織" en "has the affairs under the jurisdiction and the internal organization of a Local Finance Branch Bureau (as specified by Ministry of Finance Order)" status "delegated"] «財務省設置法».«第十四条の事実».«第十四条_財務省令で定める所掌事務及び内部組織を有する»

/-- 第十四条第二項: 前項に定めるもののほか、財務支局は、金融庁設置法第四条第一項各号に掲げる事務のうち法令の
規定により財務支局に属させられた事務をつかさどる。その事務が財務支局のつかさどる事務であるか。 -/
@[provision "14/2", term "前項に定めるもののほか、財務支局は、金融庁設置法第四条第一項各号に掲げる事務のうち法令の規定により財務支局に属させられた事務をつかさどる" en "in addition to the preceding paragraph, a Local Finance Branch Bureau administers the affairs under Article 4(1) of the Act for Establishment of the Financial Services Agency assigned to it by laws and regulations"]
def «第十四条第二項_財務支局がつかさどる事務» (w : «第十四条の事実») («事務» : Ref «第十三条_事務») : Prop :=
  w.«第十四条_法令の規定により財務支局に属させられた事務である» «事務» = true

instance (w : «第十四条の事実») (j : Ref «第十三条_事務») : Decidable («第十四条第二項_財務支局がつかさどる事務» w j) := by
  unfold «第十四条第二項_財務支局がつかさどる事務»; infer_instance

/-- 第十四条第三項: 財務支局の名称、位置及び管轄区域は、政令で定める。その行政機関（財務支局）について政令
（財務省組織令第八十二条の表のその財務支局の行）が定める名称、位置及び管轄区域。財務支局でなければない。 -/
@[provision "14/3", term "財務支局の名称、位置及び管轄区域は、政令で定める" en "the name, location and jurisdictional district of a Local Finance Branch Bureau are specified by Cabinet Order"]
def «第十四条第三項_政令で定める財務支局の名称、位置及び管轄区域» («行政機関» : Ref «国家行政組織法».«行政機関») :
    Option «財務省組織令».«名称、位置及び管轄区域» :=
  «財務省組織令».«第八十二条_財務支局の名称、位置及び管轄区域».find? (fun r => decide (r.«名称» = «行政機関»))

/-- 第十四条第四項: 財務支局の所掌事務及び内部組織は、財務省令で定める。その行政機関が、財務省令で定める所掌事務
及び内部組織を有する財務支局であるか（委任事項。財務省組織規則による。）。 -/
@[provision "14/4", term "財務支局の所掌事務及び内部組織は、財務省令で定める" en "the affairs under the jurisdiction and the internal organization of a Local Finance Branch Bureau are specified by Ministry of Finance Order" status "delegated"]
def «第十四条第四項_財務省令で定める所掌事務及び内部組織を有する財務支局» (w : «第十四条の事実») («行政機関» : Ref «国家行政組織法».«行政機関») : Prop :=
  «財務支局» «行政機関» ∧ w.«第十四条_財務省令で定める所掌事務及び内部組織を有する» «行政機関» = true

instance (w : «第十四条の事実») (o : Ref «国家行政組織法».«行政機関») : Decidable («第十四条第四項_財務省令で定める所掌事務及び内部組織を有する財務支局» w o) := by
  unfold «第十四条第四項_財務省令で定める所掌事務及び内部組織を有する財務支局»; infer_instance

/-- 第十四条第五項: 前条第二項の規定は、第二項に規定する財務支局に属させられた事務について準用する。 -/
@[provision "14/5", term "前条第二項の規定は、第二項に規定する財務支局に属させられた事務について準用する" en "Article 13(2) applies mutatis mutandis to the affairs assigned to a Local Finance Branch Bureau under paragraph (2)", entity]
structure «第十四条第五項の準用» where
  deriving Repr, DecidableEq

/-- 第十四条第五項において準用する前条第二項: 財務支局は、第二項に規定する財務支局に属させられた事務については、
別に法令で定めるものを除き、金融庁長官の指揮監督を受ける。前条第二項の定義を、財務支局に属させられた事務を
財務局に属させられた事務と読み替えた事実で呼ぶ。 -/
@[provision "14/5", applies "13/2" reading "財務局" "財務支局" reading "前項に規定する財務局に属させられた事務" "第二項に規定する財務支局に属させられた事務", term "財務支局は、第二項に規定する財務支局に属させられた事務については、別に法令で定めるものを除き、金融庁長官の指揮監督を受けるものとする" en "with regard to the affairs assigned to it under paragraph (2), a Local Finance Branch Bureau is subject to the direction and supervision of the Commissioner of the Financial Services Agency, except as separately provided for by laws and regulations"]
def «第十四条第五項において準用する第十三条第二項_金融庁長官の指揮監督を受ける» (w : «第十四条の事実»)
    («事務» : Ref «第十三条_事務») : Prop :=
  «第十三条第二項_金融庁長官の指揮監督を受ける»
    { w.«to第十三条の事実» with
      «第十三条_法令の規定により財務局に属させられた事務である» := fun j =>
        decide («第十四条第二項_財務支局がつかさどる事務» w j) }
    «事務»

instance (w : «第十四条の事実») (j : Ref «第十三条_事務») :
    Decidable («第十四条第五項において準用する第十三条第二項_金融庁長官の指揮監督を受ける» w j) := by
  unfold «第十四条第五項において準用する第十三条第二項_金融庁長官の指揮監督を受ける»; infer_instance

end «財務省設置法»
