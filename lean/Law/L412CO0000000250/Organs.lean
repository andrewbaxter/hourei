import Horei
import Law.L323AC0000000120.Organs
import Law.L132AC0000000048.Offices

/-!
# 財務省組織令 — 財務局及び財務支局の名称、位置、管轄区域及び内部組織

第八十条（財務局の名称、位置及び管轄区域）、第八十一条（財務局の内部組織）及び第八十二条（財務支局の名称、位置及び
管轄区域）を符号化する。財務省設置法第十三条第三項・第十四条第三項の委任（「政令で定める」）に答える政令であり、
他の法令（銀行法第五十七条の七、銀行法施行令第十七条の二、銀行法施行規則第十九条の四・第三十七条 …）が名指す
財務局長・福岡財務支局長の定数はここに置く。

* 行政機関は `«国家行政組織法».«行政機関»` の参照である。財務局・財務支局は、財務省設置法及び他の法令と同じく、
  その長である行政機関（財務局長・財務支局長）で表す。第八十条の表の「名称」の欄の語（「北海道財務局」）が
  その定数の語である。
* 位置（札幌市 …）は実体 `«位置»` の参照で、表の「位置」の欄の語を語とする定数である。
* 管轄区域は、表の「管轄区域」の欄に掲げる都道府県の一覧（`«商法».«所在地»`）である。表の一行は
  `«名称、位置及び管轄区域»` の値で、行の語をその語とする。
* 第八十一条第三項の財務省令（財務省組織規則）は未符号化なので、財務局の内部組織のうち同令で定めるものは
  委任事項として問う。
-/

open Horei

namespace «財務省組織令»

instrument "412CO0000000250" "412CO0000000250_20260401_508CO0000000083" "政令" "財務省組織令"

/-! ## 第八十条（財務局の名称、位置及び管轄区域） -/

/-- 第八十条第一項の表の「位置」: 財務局（財務支局）の置かれる市。 -/
@[provision "80/1", term "位置" context "名称、位置及び管轄区域は" en "location (the city in which a bureau is placed)", entity]
structure «位置» where
  deriving Repr, DecidableEq

/-- 第八十条第一項（第八十二条第一項）の表の一行: 名称（その長である行政機関で表す。）、位置及び管轄区域
（都道府県の一覧）。 -/
@[provision "80/1", term "名称 ｜ 位置 ｜ 管轄区域" en "name | location | jurisdictional district"]
structure «名称、位置及び管轄区域» where
  /-- 名称（その長である行政機関で表す。）。 -/
  «名称» : Ref «国家行政組織法».«行政機関»
  /-- 位置。 -/
  «位置» : Ref «位置»
  /-- 管轄区域（都道府県の一覧）。 -/
  «管轄区域» : List «商法».«所在地»
  deriving Repr, DecidableEq
attribute [provision "80/1", term "名称" context "名称 ｜ 位置 ｜ 管轄区域" en "name"] «財務省組織令».«名称、位置及び管轄区域».«名称»
attribute [provision "80/1", term "位置" context "名称 ｜ 位置 ｜ 管轄区域" en "location"] «財務省組織令».«名称、位置及び管轄区域».«位置»
attribute [provision "80/1", term "管轄区域" context "名称 ｜ 位置 ｜ 管轄区域" en "jurisdictional district"] «財務省組織令».«名称、位置及び管轄区域».«管轄区域»

/-- 北海道財務局（その長である北海道財務局長で表す。）。 -/
@[provision "80/1", term "北海道財務局" en "Hokkaido Local Finance Bureau"]
def «北海道財務局長» : Ref «国家行政組織法».«行政機関» := named% "北海道財務局長"

/-- 札幌市。 -/
@[provision "80/1", term "札幌市" en "Sapporo"]
def «札幌市» : Ref «位置» := named% "札幌市"

/-- 第八十条の表の北海道財務局の行。 -/
@[provision "80/1", term "北海道財務局 ｜ 札幌市 ｜ 北海道" en "Hokkaido Local Finance Bureau | Sapporo | Hokkaido"]
def «第八十条_北海道財務局の行» : «名称、位置及び管轄区域» := ⟨«北海道財務局長», «札幌市», [.«北海道»]⟩

/-- 東北財務局（その長である東北財務局長で表す。）。 -/
@[provision "80/1", term "東北財務局" en "Tohoku Local Finance Bureau"]
def «東北財務局長» : Ref «国家行政組織法».«行政機関» := named% "東北財務局長"

/-- 仙台市。 -/
@[provision "80/1", term "仙台市" en "Sendai"]
def «仙台市» : Ref «位置» := named% "仙台市"

/-- 第八十条の表の東北財務局の行。 -/
@[provision "80/1", term "東北財務局 ｜ 仙台市 ｜ 青森県　岩手県　宮城県　秋田県　山形県　福島県" en "Tohoku Local Finance Bureau | Sendai | Aomori, Iwate, Miyagi, Akita, Yamagata, Fukushima"]
def «第八十条_東北財務局の行» : «名称、位置及び管轄区域» :=
  ⟨«東北財務局長», «仙台市», [.«青森県», .«岩手県», .«宮城県», .«秋田県», .«山形県», .«福島県»]⟩

/-- 関東財務局（その長である関東財務局長で表す。）。 -/
@[provision "80/1", term "関東財務局" en "Kanto Local Finance Bureau"]
def «関東財務局長» : Ref «国家行政組織法».«行政機関» := named% "関東財務局長"

/-- さいたま市。 -/
@[provision "80/1", term "さいたま市" en "Saitama"]
def «さいたま市» : Ref «位置» := named% "さいたま市"

/-- 第八十条の表の関東財務局の行。 -/
@[provision "80/1", term "関東財務局 ｜ さいたま市 ｜ 茨城県　栃木県　群馬県　埼玉県　千葉県　東京都　神奈川県　新潟県　山梨県　長野県" en "Kanto Local Finance Bureau | Saitama | Ibaraki, Tochigi, Gunma, Saitama, Chiba, Tokyo, Kanagawa, Niigata, Yamanashi, Nagano"]
def «第八十条_関東財務局の行» : «名称、位置及び管轄区域» :=
  ⟨«関東財務局長», «さいたま市»,
    [.«茨城県», .«栃木県», .«群馬県», .«埼玉県», .«千葉県», .«東京都», .«神奈川県», .«新潟県», .«山梨県», .«長野県»]⟩

/-- 北陸財務局（その長である北陸財務局長で表す。）。 -/
@[provision "80/1", term "北陸財務局" en "Hokuriku Local Finance Bureau"]
def «北陸財務局長» : Ref «国家行政組織法».«行政機関» := named% "北陸財務局長"

/-- 金沢市。 -/
@[provision "80/1", term "金沢市" en "Kanazawa"]
def «金沢市» : Ref «位置» := named% "金沢市"

/-- 第八十条の表の北陸財務局の行。 -/
@[provision "80/1", term "北陸財務局 ｜ 金沢市 ｜ 富山県　石川県　福井県" en "Hokuriku Local Finance Bureau | Kanazawa | Toyama, Ishikawa, Fukui"]
def «第八十条_北陸財務局の行» : «名称、位置及び管轄区域» :=
  ⟨«北陸財務局長», «金沢市», [.«富山県», .«石川県», .«福井県»]⟩

/-- 東海財務局（その長である東海財務局長で表す。）。 -/
@[provision "80/1", term "東海財務局" en "Tokai Local Finance Bureau"]
def «東海財務局長» : Ref «国家行政組織法».«行政機関» := named% "東海財務局長"

/-- 名古屋市。 -/
@[provision "80/1", term "名古屋市" en "Nagoya"]
def «名古屋市» : Ref «位置» := named% "名古屋市"

/-- 第八十条の表の東海財務局の行。 -/
@[provision "80/1", term "東海財務局 ｜ 名古屋市 ｜ 岐阜県　静岡県　愛知県　三重県" en "Tokai Local Finance Bureau | Nagoya | Gifu, Shizuoka, Aichi, Mie"]
def «第八十条_東海財務局の行» : «名称、位置及び管轄区域» :=
  ⟨«東海財務局長», «名古屋市», [.«岐阜県», .«静岡県», .«愛知県», .«三重県»]⟩

/-- 近畿財務局（その長である近畿財務局長で表す。）。 -/
@[provision "80/1", term "近畿財務局" en "Kinki Local Finance Bureau"]
def «近畿財務局長» : Ref «国家行政組織法».«行政機関» := named% "近畿財務局長"

/-- 大阪市。 -/
@[provision "80/1", term "大阪市" en "Osaka"]
def «大阪市» : Ref «位置» := named% "大阪市"

/-- 第八十条の表の近畿財務局の行。 -/
@[provision "80/1", term "近畿財務局 ｜ 大阪市 ｜ 滋賀県　京都府　大阪府　兵庫県　奈良県　和歌山県" en "Kinki Local Finance Bureau | Osaka | Shiga, Kyoto, Osaka, Hyogo, Nara, Wakayama"]
def «第八十条_近畿財務局の行» : «名称、位置及び管轄区域» :=
  ⟨«近畿財務局長», «大阪市», [.«滋賀県», .«京都府», .«大阪府», .«兵庫県», .«奈良県», .«和歌山県»]⟩

/-- 中国財務局（その長である中国財務局長で表す。）。 -/
@[provision "80/1", term "中国財務局" en "Chugoku Local Finance Bureau"]
def «中国財務局長» : Ref «国家行政組織法».«行政機関» := named% "中国財務局長"

/-- 広島市。 -/
@[provision "80/1", term "広島市" en "Hiroshima"]
def «広島市» : Ref «位置» := named% "広島市"

/-- 第八十条の表の中国財務局の行。 -/
@[provision "80/1", term "中国財務局 ｜ 広島市 ｜ 鳥取県　島根県　岡山県　広島県　山口県" en "Chugoku Local Finance Bureau | Hiroshima | Tottori, Shimane, Okayama, Hiroshima, Yamaguchi"]
def «第八十条_中国財務局の行» : «名称、位置及び管轄区域» :=
  ⟨«中国財務局長», «広島市», [.«鳥取県», .«島根県», .«岡山県», .«広島県», .«山口県»]⟩

/-- 四国財務局（その長である四国財務局長で表す。）。 -/
@[provision "80/1", term "四国財務局" en "Shikoku Local Finance Bureau"]
def «四国財務局長» : Ref «国家行政組織法».«行政機関» := named% "四国財務局長"

/-- 高松市。 -/
@[provision "80/1", term "高松市" en "Takamatsu"]
def «高松市» : Ref «位置» := named% "高松市"

/-- 第八十条の表の四国財務局の行。 -/
@[provision "80/1", term "四国財務局 ｜ 高松市 ｜ 徳島県　香川県　愛媛県　高知県" en "Shikoku Local Finance Bureau | Takamatsu | Tokushima, Kagawa, Ehime, Kochi"]
def «第八十条_四国財務局の行» : «名称、位置及び管轄区域» :=
  ⟨«四国財務局長», «高松市», [.«徳島県», .«香川県», .«愛媛県», .«高知県»]⟩

/-- 九州財務局（その長である九州財務局長で表す。）。 -/
@[provision "80/1", term "九州財務局" en "Kyushu Local Finance Bureau"]
def «九州財務局長» : Ref «国家行政組織法».«行政機関» := named% "九州財務局長"

/-- 熊本市。 -/
@[provision "80/1", term "熊本市" en "Kumamoto"]
def «熊本市» : Ref «位置» := named% "熊本市"

/-- 第八十条の表の九州財務局の行。 -/
@[provision "80/1", term "九州財務局 ｜ 熊本市 ｜ 福岡県　佐賀県　長崎県　熊本県　大分県　宮崎県　鹿児島県" en "Kyushu Local Finance Bureau | Kumamoto | Fukuoka, Saga, Nagasaki, Kumamoto, Oita, Miyazaki, Kagoshima"]
def «第八十条_九州財務局の行» : «名称、位置及び管轄区域» :=
  ⟨«九州財務局長», «熊本市», [.«福岡県», .«佐賀県», .«長崎県», .«熊本県», .«大分県», .«宮崎県», .«鹿児島県»]⟩

/-- 第八十条第一項: 財務局の名称、位置及び管轄区域は、次のとおりとする（表の各行）。 -/
@[provision "80/1", term "財務局の名称、位置及び管轄区域は、次のとおりとする" en "the names, locations and jurisdictional districts of the Local Finance Bureaus are as follows"]
def «第八十条_財務局の名称、位置及び管轄区域» : List «名称、位置及び管轄区域» :=
  [«第八十条_北海道財務局の行», «第八十条_東北財務局の行», «第八十条_関東財務局の行», «第八十条_北陸財務局の行»,
   «第八十条_東海財務局の行», «第八十条_近畿財務局の行», «第八十条_中国財務局の行», «第八十条_四国財務局の行»,
   «第八十条_九州財務局の行»]

/-- 第八十条第一項: 財務局（表の「名称」の欄に掲げる財務局であるか。その長である行政機関で表す。）。財務省設置法
第十三条第一項の「財務局」はこれを呼ぶ。 -/
@[provision "80/1", term "財務局" context "財務局の名称、位置及び管轄区域は" en "Local Finance Bureau"]
def «財務局» («行政機関» : Ref «国家行政組織法».«行政機関») : Prop :=
  «行政機関» ∈ «第八十条_財務局の名称、位置及び管轄区域».map (·.«名称»)

instance (o : Ref «国家行政組織法».«行政機関») : Decidable («財務局» o) := by
  unfold «財務局»; infer_instance

/-! ## 第八十一条（財務局の内部組織） -/

/-- 第八十一条第一項・第二項: 財務局に置く部の別。 -/
@[provision "81/1", term "次の三部" en "the following three departments"]
inductive «部» where
  | «総務部»
  | «理財部»
  | «管財部»
  | «管財第一部»
  | «管財第二部»
  deriving Repr, DecidableEq
attribute [provision "81/1", term "総務部" en "General Affairs Department"] «財務省組織令».«部».«総務部»
attribute [provision "81/1", term "理財部" en "Financial Affairs Department"] «財務省組織令».«部».«理財部»
attribute [provision "81/1", term "管財部" en "Property Management Department"] «財務省組織令».«部».«管財部»
attribute [provision "81/2", term "管財第一部" en "First Property Management Department"] «財務省組織令».«部».«管財第一部»
attribute [provision "81/2", term "管財第二部" en "Second Property Management Department"] «財務省組織令».«部».«管財第二部»

/-- 第八十一条第一項: 財務局に、次の三部（総務部、理財部及び管財部）を置く。 -/
@[provision "81/1", term "財務局に、次の三部を置く" en "the following three departments are placed in each Local Finance Bureau"]
def «第八十一条第一項_財務局に置く部» : List «部» := [.«総務部», .«理財部», .«管財部»]

/-- 第八十一条第二項: 前項の規定にかかわらず、関東財務局にあっては管財部に代え、管財第一部及び管財第二部を置き、
北陸財務局にあっては総務部を置かない。その財務局に置く部（他の財務局は前項のとおり。）。 -/
@[provision "81/2", term "前項の規定にかかわらず、関東財務局にあっては管財部に代え、管財第一部及び管財第二部を置き、北陸財務局にあっては総務部を置かない" en "notwithstanding the preceding paragraph, the Kanto Local Finance Bureau has a First and a Second Property Management Department in place of the Property Management Department, and the Hokuriku Local Finance Bureau has no General Affairs Department"]
def «第八十一条第二項_財務局に置く部» («財務局» : Ref «国家行政組織法».«行政機関») : List «部» :=
  if «財務局» = «関東財務局長» then
    «第八十一条第一項_財務局に置く部».filter (· ≠ .«管財部») ++ [.«管財第一部», .«管財第二部»]
  else if «財務局» = «北陸財務局長» then «第八十一条第一項_財務局に置く部».filter (· ≠ .«総務部»)
  else «第八十一条第一項_財務局に置く部»

/-- 第八十一条の判断に必要な、財務局の内部組織に関する事実。 -/
@[provision "81", situation]
structure «第八十一条の事実» where
  /-- 第三項: その行政機関（財務局）が、前二項に定めるもののほか財務省令で定める内部組織を有するか（委任事項。
  財務省組織規則による。）。 -/
  «第八十一条_財務省令で定める内部組織を有する» : Ref «国家行政組織法».«行政機関» → Bool
attribute [provision "81/3", term "財務局の内部組織" en "has the internal organization of a Local Finance Bureau (as specified by Ministry of Finance Order)" status "delegated"] «財務省組織令».«第八十一条の事実».«第八十一条_財務省令で定める内部組織を有する»

/-- 第八十一条第三項: 前二項に定めるもののほか、財務局の内部組織は、財務省令で定める。その行政機関が、財務省令で
定める内部組織を有する財務局であるか（委任事項。財務省組織規則による。）。 -/
@[provision "81/3", term "前二項に定めるもののほか、財務局の内部組織は、財務省令で定める" en "beyond the preceding two paragraphs, the internal organization of a Local Finance Bureau is specified by Ministry of Finance Order" status "delegated"]
def «第八十一条第三項_財務省令で定める内部組織を有する財務局» (w : «第八十一条の事実»)
    («行政機関» : Ref «国家行政組織法».«行政機関») : Prop :=
  «財務局» «行政機関» ∧ w.«第八十一条_財務省令で定める内部組織を有する» «行政機関» = true

instance (w : «第八十一条の事実») (o : Ref «国家行政組織法».«行政機関») :
    Decidable («第八十一条第三項_財務省令で定める内部組織を有する財務局» w o) := by
  unfold «第八十一条第三項_財務省令で定める内部組織を有する財務局»; infer_instance

/-! ## 第八十二条（財務支局の名称、位置及び管轄区域） -/

/-- 福岡財務支局（その長である福岡財務支局長で表す。）。 -/
@[provision "82/1", term "福岡財務支局" en "Fukuoka Local Finance Branch Bureau"]
def «福岡財務支局長» : Ref «国家行政組織法».«行政機関» := named% "福岡財務支局長"

/-- 福岡市。 -/
@[provision "82/1", term "福岡市" en "Fukuoka"]
def «福岡市» : Ref «位置» := named% "福岡市"

/-- 第八十二条の表の福岡財務支局の行。 -/
@[provision "82/1", term "福岡財務支局 ｜ 福岡市 ｜ 福岡県　佐賀県　長崎県" en "Fukuoka Local Finance Branch Bureau | Fukuoka | Fukuoka, Saga, Nagasaki"]
def «第八十二条_福岡財務支局の行» : «名称、位置及び管轄区域» :=
  ⟨«福岡財務支局長», «福岡市», [.«福岡県», .«佐賀県», .«長崎県»]⟩

/-- 第八十二条第一項: 財務支局の名称、位置及び管轄区域は、次のとおりとする（表の各行）。 -/
@[provision "82/1", term "財務支局の名称、位置及び管轄区域は、次のとおりとする" en "the names, locations and jurisdictional districts of the Local Finance Branch Bureaus are as follows"]
def «第八十二条_財務支局の名称、位置及び管轄区域» : List «名称、位置及び管轄区域» := [«第八十二条_福岡財務支局の行»]

/-- 第八十二条第一項: 財務支局（表の「名称」の欄に掲げる財務支局であるか。その長である行政機関で表す。）。財務省
設置法第十四条第一項の「財務支局」はこれを呼ぶ。 -/
@[provision "82/1", term "財務支局" context "財務支局の名称、位置及び管轄区域は" en "Local Finance Branch Bureau"]
def «財務支局» («行政機関» : Ref «国家行政組織法».«行政機関») : Prop :=
  «行政機関» ∈ «第八十二条_財務支局の名称、位置及び管轄区域».map (·.«名称»)

instance (o : Ref «国家行政組織法».«行政機関») : Decidable («財務支局» o) := by
  unfold «財務支局»; infer_instance

end «財務省組織令»
