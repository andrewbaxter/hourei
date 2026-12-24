import Horei
import Law.L323AC0000000120.Organs
import Law.L132AC0000000048.Offices
import Law.L322AC0000000054.Organs
import Law.L410AC1000000130.Art8
import Law.L410AC1000000130.Organs
import Law.L411AC0000000095.Organs
import Law.L411AC0000000098.Organs
import Law.L411AC0000000099.Organs
import Law.L411AC0000000100.Organs
import Law.L421AC0000000048.Organs

/-!
# 内閣府設置法 — 沖縄総合事務局（第四十三条・第四十四条）

第四十三条（地方支分部局）及び第四十四条（総合事務局の所掌事務等）を符号化する。他の法令（銀行法施行規則第十九条の四・
第三十七条 …）が財務局長と並べて名指す沖縄総合事務局長は、第四十三条第一項の「沖縄総合事務局」をその長である行政機関で
表した定数である。

* 行政機関は `«国家行政組織法».«行政機関»` の参照である。沖縄総合事務局は、財務局・財務支局と同じく、その長である
  行政機関（沖縄総合事務局長）で表す。
* 第四十三条第二項の地方支分部局は、第四条第三項に規定する所掌事務を分掌させる必要がある場合に、法律の定めるところにより
  置くことができる。第四条は未符号化なので、その必要があるかは地方支分部局についての事実として問い（開かれた判断）、
  「法律の定めるところにより」置かれるかは委任事項として問う。
* 第四十四条第一項は、総合事務局の分掌する事務を定める: 第四条第三項の掲げる号に掲げる事務（第四条は未符号化なので問う。）
  並びに沖縄に係る第一号・第二号の事務。第一号の地方支分部局等（イ〜ヘ及びその他の地方行政機関）は列挙で表し、
  その事務がいずれの地方支分部局等において所掌することとされているかを問う。第二号の農林水産省設置法第四条第一項の
  掲げる号に掲げる事務（同法は第二条のみ符号化）は外部の事実として問う。
* 第一項の「沖縄に係る次に掲げる事務を分掌する」は、所在地が沖縄（沖縄県）にある事務について、地方支分部局等に代わつて
  総合事務局が分掌することをいう。銀行法施行規則第十九条の四の「所在地を管轄する財務局長」が沖縄県についてこれを呼ぶ。
* 第二項は、第一項の事務の区分に応じて総合事務局の指揮監督をする者を定める。指揮監督をする者は各省設置法等の定数
  （公正取引委員会・財務大臣・金融庁長官・証券取引等監視委員会・農林水産大臣・経済産業大臣・消費者庁長官・国土交通大臣）。
  金融庁・証券取引等監視委員会・消費者庁の所掌に属する事務であるかは、各設置法の所掌事務の条が未符号化なので外部の
  事実として問う。
-/

open Horei

namespace «内閣府設置法»

instrument "411AC0000000089" "411AC0000000089_20261102_508AC0000000062" "法律" "内閣府設置法"

/-! ## 第四十三条（地方支分部局） -/

/-- 第四十三条第一項: 本府（内閣府）に置かれる沖縄総合事務局（その長である沖縄総合事務局長で表す。）。 -/
@[provision "43/1", term "本府に、沖縄総合事務局を置く" en "the Okinawa General Bureau is established in the Cabinet Office"]
def «沖縄総合事務局長» : Ref «国家行政組織法».«行政機関» := named% "沖縄総合事務局長"

/-- 第四十三条の判断に必要な、地方支分部局に関する事実。 -/
@[provision "43", situation]
structure «第四十三条の事実» where
  /-- 第二項: その地方支分部局に、第四条第三項に規定する所掌事務を分掌させる必要があるか（第四条は未符号化なので
  問う。開かれた判断。）。 -/
  «第四十三条_第四条第三項に規定する所掌事務を分掌させる必要がある» : Ref «国家行政組織法».«行政機関» → Bool
  /-- 第二項: その地方支分部局が、法律の定めるところにより置かれるものか（委任事項。置く法律による。）。 -/
  «第四十三条_法律の定めるところにより置く» : Ref «国家行政組織法».«行政機関» → Bool
attribute [provision "43/2", term "第四条第三項に規定する所掌事務を分掌させる必要がある" en "there is a need to have it share the affairs under the jurisdiction prescribed in Article 4(3)" status "open"] «内閣府設置法».«第四十三条の事実».«第四十三条_第四条第三項に規定する所掌事務を分掌させる必要がある»
attribute [provision "43/2", term "法律の定めるところにより" en "as provided for by an Act" status "delegated"] «内閣府設置法».«第四十三条の事実».«第四十三条_法律の定めるところにより置く»

/-- 第四十三条第二項: 前項に定めるもののほか、本府には、第四条第三項に規定する所掌事務を分掌させる必要がある場合に
おいては、法律の定めるところにより、地方支分部局を置くことができる。その行政機関を地方支分部局として置くことが
できるか。 -/
@[provision "43/2", term "前項に定めるもののほか、本府には、第四条第三項に規定する所掌事務を分掌させる必要がある場合においては、法律の定めるところにより、地方支分部局を置くことができる" en "in addition to the preceding paragraph, where there is a need to have the affairs under the jurisdiction prescribed in Article 4(3) shared, local branch bureaus may be established in the Cabinet Office as provided for by an Act"]
def «第四十三条第二項_地方支分部局を置くことができる» (w : «第四十三条の事実»)
    («地方支分部局» : Ref «国家行政組織法».«行政機関») : Prop :=
  w.«第四十三条_第四条第三項に規定する所掌事務を分掌させる必要がある» «地方支分部局» = true ∧
  w.«第四十三条_法律の定めるところにより置く» «地方支分部局» = true

instance (w : «第四十三条の事実») (o : Ref «国家行政組織法».«行政機関») :
    Decidable («第四十三条第二項_地方支分部局を置くことができる» w o) := by
  unfold «第四十三条第二項_地方支分部局を置くことができる»; infer_instance

/-! ## 第四十四条（総合事務局の所掌事務等） -/

/-- 第四十四条第一項: 事務（総合事務局が分掌するかを問う一の事務）。 -/
@[provision "44/1", term "事務" context "第二十二号に掲げる事務並びに" en "affair", entity]
structure «第四十四条_事務» where
  deriving Repr, DecidableEq

/-- 第四十四条第一項第一号: 次に掲げる地方支分部局その他の地方行政機関（地方支分部局等）の別。イ〜ヘに掲げる
地方支分部局のほか、その他の地方行政機関を含む。 -/
@[provision "44/1/1", term "次に掲げる地方支分部局その他の地方行政機関（以下「地方支分部局等」という" en "the following local branch bureaus and other local administrative organs (local branch bureaus etc.)"]
inductive «第四十四条第一項第一号の地方支分部局等» where
  | «公正取引委員会の事務総局の地方事務所»
  | «財務局»
  | «地方農政局»
  | «経済産業局»
  | «地方整備局»
  | «地方運輸局»
  | «その他の地方行政機関»
  deriving Repr, DecidableEq
attribute [provision "44/1/1/1", term "公正取引委員会の事務総局の地方事務所" en "local office of the General Secretariat of the Fair Trade Commission"] «内閣府設置法».«第四十四条第一項第一号の地方支分部局等».«公正取引委員会の事務総局の地方事務所»
attribute [provision "44/1/1/2", term "財務局" en "Local Finance Bureau"] «内閣府設置法».«第四十四条第一項第一号の地方支分部局等».«財務局»
attribute [provision "44/1/1/3", term "地方農政局" en "Regional Agricultural Administration Office"] «内閣府設置法».«第四十四条第一項第一号の地方支分部局等».«地方農政局»
attribute [provision "44/1/1/4", term "経済産業局" en "Regional Bureau of Economy, Trade and Industry"] «内閣府設置法».«第四十四条第一項第一号の地方支分部局等».«経済産業局»
attribute [provision "44/1/1/5", term "地方整備局" en "Regional Development Bureau"] «内閣府設置法».«第四十四条第一項第一号の地方支分部局等».«地方整備局»
attribute [provision "44/1/1/6", term "地方運輸局" en "District Transport Bureau"] «内閣府設置法».«第四十四条第一項第一号の地方支分部局等».«地方運輸局»
attribute [provision "44/1/1", term "その他の地方行政機関" en "other local administrative organ"] «内閣府設置法».«第四十四条第一項第一号の地方支分部局等».«その他の地方行政機関»

/-- 第四十四条の判断に必要な、事務に関する事実。 -/
@[provision "44", situation]
structure «第四十四条の事実» where
  /-- 第一項: その事務が、内閣府の所掌事務のうち第四条第三項第十八号、第二十号及び第二十二号に掲げる事務であるか
  （第四条は未符号化なので問う。）。 -/
  «第四十四条_第四条第三項第十八号、第二十号及び第二十二号に掲げる事務である» : Ref «第四十四条_事務» → Bool
  /-- 第一項: その事務が沖縄に係るものであるか。 -/
  «第四十四条_沖縄に係る» : Ref «第四十四条_事務» → Bool
  /-- 第一項第一号: その事務が、地方支分部局等において所掌することとされている事務であるか。 -/
  «第四十四条_地方支分部局等において所掌することとされている事務である» : Ref «第四十四条_事務» → Bool
  /-- 第一項第一号: その事務がいずれの地方支分部局等において所掌することとされているか（該当するときに読む。）。 -/
  «第四十四条_所掌することとされている地方支分部局等の別» : Ref «第四十四条_事務» → «第四十四条第一項第一号の地方支分部局等»
  /-- 第一項第二号: その事務が、農林水産省設置法第四条第一項第三号に掲げる事務であるか（同法第四条は未符号化なので、
  外部の事実として問う。）。 -/
  «第四十四条_農林水産省設置法第四条第一項第三号に掲げる事務である» : Ref «第四十四条_事務» → Bool
  /-- 第一項第二号: その事務が地方農政局の所掌に属するものであるか（外部の事実）。 -/
  «第四十四条_地方農政局の所掌に属する» : Ref «第四十四条_事務» → Bool
  /-- 第一項第二号: その事務が、農林水産省設置法第四条第一項第五十七号、第六十一号、第六十二号、第六十三号、第六十五号、
  第六十七号、第六十八号、第七十四号から第七十六号まで又は第七十九号から第八十二号までに掲げる事務であるか（外部の事実）。 -/
  «第四十四条_農林水産省設置法第四条第一項第五十七号等に掲げる事務である» : Ref «第四十四条_事務» → Bool
  /-- 第一項第二号イ: その事務が民有林野に係るものであるか。 -/
  «第四十四条_民有林野に係る» : Ref «第四十四条_事務» → Bool
  /-- 第一項第二号イ（１）: 森林資源の確保及び総合的な利用に関することであるか。 -/
  «第四十四条_森林資源の確保及び総合的な利用に関する» : Ref «第四十四条_事務» → Bool
  /-- 第一項第二号イ（２）: 林野の造林及び治水、林道の開設及び改良その他の森林の整備に関することであるか。 -/
  «第四十四条_林野の造林及び治水、林道の開設及び改良その他の森林の整備に関する» : Ref «第四十四条_事務» → Bool
  /-- 第一項第二号イ（２）括弧書: 国営に係る森林治水事業を実施することであるか（除かれる。）。 -/
  «第四十四条_国営に係る森林治水事業を実施する» : Ref «第四十四条_事務» → Bool
  /-- 第一項第二号イ（３）: 保安林に関することであるか。 -/
  «第四十四条_保安林に関する» : Ref «第四十四条_事務» → Bool
  /-- 第一項第二号イ（４）: 森林病害虫の駆除及び予防その他の森林の保護に関することであるか。 -/
  «第四十四条_森林病害虫の駆除及び予防その他の森林の保護に関する» : Ref «第四十四条_事務» → Bool
  /-- 第一項第二号イ（５）: 林野の保全に係る地すべり防止に関する事業に関することであるか。 -/
  «第四十四条_林野の保全に係る地すべり防止に関する事業に関する» : Ref «第四十四条_事務» → Bool
  /-- 第一項第二号イ（５）括弧書: 国営に係る地すべり防止に関する事業の実施に関することであるか（除かれる。）。 -/
  «第四十四条_国営に係る地すべり防止に関する事業の実施に関する» : Ref «第四十四条_事務» → Bool
  /-- 第一項第二号イ（６）: 林野の保全に係るぼた山の崩壊の防止に関する事業の助成及び監督に関することであるか。 -/
  «第四十四条_林野の保全に係るぼた山の崩壊の防止に関する事業の助成及び監督に関する» : Ref «第四十四条_事務» → Bool
  /-- 第一項第二号ロ: 林業技術の改良及び発達並びに普及交換に関することであるか。 -/
  «第四十四条_林業技術の改良及び発達並びに普及交換に関する» : Ref «第四十四条_事務» → Bool
  /-- 第一項第二号ハ: 持続的な養殖生産の確保に関することであるか。 -/
  «第四十四条_持続的な養殖生産の確保に関する» : Ref «第四十四条_事務» → Bool
  /-- 第一項第二号ニ: 栽培漁業の促進に関することであるか。 -/
  «第四十四条_栽培漁業の促進に関する» : Ref «第四十四条_事務» → Bool
  /-- 第一項第二号ホ: 水産に関する技術の改良及び発達並びに普及交換に関することであるか。 -/
  «第四十四条_水産に関する技術の改良及び発達並びに普及交換に関する» : Ref «第四十四条_事務» → Bool
  /-- 第二項第二号: その事務が金融庁の所掌に属する事務であるか（金融庁設置法第四条は未符号化なので、外部の事実として
  問う。）。 -/
  «第四十四条_金融庁の所掌に属する事務である» : Ref «第四十四条_事務» → Bool
  /-- 第二項第二号: その事務が証券取引等監視委員会の所掌に属する事務であるか（外部の事実）。 -/
  «第四十四条_証券取引等監視委員会の所掌に属する事務である» : Ref «第四十四条_事務» → Bool
  /-- 第二項第四号: その事務が消費者庁の所掌に属する事務であるか（消費者庁及び消費者委員会設置法第四条は未符号化なので、
  外部の事実として問う。）。 -/
  «第四十四条_消費者庁の所掌に属する事務である» : Ref «第四十四条_事務» → Bool
attribute [provision "44/1", term "第四条第三項第十八号、第二十号及び第二十二号に掲げる事務" en "is an affair listed in Article 4(3)(xviii), (xx) or (xxii)"] «内閣府設置法».«第四十四条の事実».«第四十四条_第四条第三項第十八号、第二十号及び第二十二号に掲げる事務である»
attribute [provision "44/1", term "沖縄に係る" en "relates to Okinawa"] «内閣府設置法».«第四十四条の事実».«第四十四条_沖縄に係る»
attribute [provision "44/1/1", term "次に掲げる地方支分部局その他の地方行政機関（以下「地方支分部局等」という。）において所掌することとされている事務" en "is an affair to be administered by one of the following local branch bureaus or another local administrative organ (local branch bureaus etc.)"] «内閣府設置法».«第四十四条の事実».«第四十四条_地方支分部局等において所掌することとされている事務である»
attribute [provision "44/1/2", term "農林水産省設置法（平成十一年法律第九十八号）第四条第一項第三号に掲げる事務" en "is an affair listed in Article 4(1)(iii) of the Act for Establishment of the Ministry of Agriculture, Forestry and Fisheries" status "external"] «内閣府設置法».«第四十四条の事実».«第四十四条_農林水産省設置法第四条第一項第三号に掲げる事務である»
attribute [provision "44/1/2", term "地方農政局の所掌に属する" en "falls under the jurisdiction of a Regional Agricultural Administration Office" status "external"] «内閣府設置法».«第四十四条の事実».«第四十四条_地方農政局の所掌に属する»
attribute [provision "44/1/2", term "同項第五十七号、第六十一号、第六十二号、第六十三号、第六十五号、第六十七号、第六十八号、第七十四号から第七十六号まで及び第七十九号から第八十二号までに掲げる事務" en "is an affair listed in item (lvii), (lxi), (lxii), (lxiii), (lxv), (lxvii), (lxviii), (lxxiv) to (lxxvi) or (lxxix) to (lxxxii) of that paragraph" status "external"] «内閣府設置法».«第四十四条の事実».«第四十四条_農林水産省設置法第四条第一項第五十七号等に掲げる事務である»
attribute [provision "44/1/2/1", term "民有林野に係る" en "relates to privately owned forests"] «内閣府設置法».«第四十四条の事実».«第四十四条_民有林野に係る»
attribute [provision "44/1/2/1/1", term "森林資源の確保及び総合的な利用に関すること" en "matters concerning the securing and comprehensive use of forest resources"] «内閣府設置法».«第四十四条の事実».«第四十四条_森林資源の確保及び総合的な利用に関する»
attribute [provision "44/1/2/1/2", term "林野の造林及び治水、林道の開設及び改良その他の森林の整備に関すること" en "matters concerning afforestation and flood control of forests, the opening and improvement of forest roads and other forest development"] «内閣府設置法».«第四十四条の事実».«第四十四条_林野の造林及び治水、林道の開設及び改良その他の森林の整備に関する»
attribute [provision "44/1/2/1/2", term "国営に係る森林治水事業を実施すること" en "carrying out state-run forest flood control projects"] «内閣府設置法».«第四十四条の事実».«第四十四条_国営に係る森林治水事業を実施する»
attribute [provision "44/1/2/1/3", term "保安林に関すること" en "matters concerning protection forests"] «内閣府設置法».«第四十四条の事実».«第四十四条_保安林に関する»
attribute [provision "44/1/2/1/4", term "森林病害虫の駆除及び予防その他の森林の保護に関すること" en "matters concerning the extermination and prevention of forest pests and other forest protection"] «内閣府設置法».«第四十四条の事実».«第四十四条_森林病害虫の駆除及び予防その他の森林の保護に関する»
attribute [provision "44/1/2/1/5", term "林野の保全に係る地すべり防止に関する事業に関すること" en "matters concerning landslide prevention projects for forest conservation"] «内閣府設置法».«第四十四条の事実».«第四十四条_林野の保全に係る地すべり防止に関する事業に関する»
attribute [provision "44/1/2/1/5", term "国営に係る地すべり防止に関する事業の実施に関すること" en "matters concerning the carrying out of state-run landslide prevention projects"] «内閣府設置法».«第四十四条の事実».«第四十四条_国営に係る地すべり防止に関する事業の実施に関する»
attribute [provision "44/1/2/1/6", term "林野の保全に係るぼた山の崩壊の防止に関する事業の助成及び監督に関すること" en "matters concerning the subsidising and supervision of projects to prevent the collapse of waste heaps for forest conservation"] «内閣府設置法».«第四十四条の事実».«第四十四条_林野の保全に係るぼた山の崩壊の防止に関する事業の助成及び監督に関する»
attribute [provision "44/1/2/2", term "林業技術の改良及び発達並びに普及交換に関すること" en "matters concerning the improvement, development, dissemination and exchange of forestry techniques"] «内閣府設置法».«第四十四条の事実».«第四十四条_林業技術の改良及び発達並びに普及交換に関する»
attribute [provision "44/1/2/3", term "持続的な養殖生産の確保に関すること" en "matters concerning the securing of sustainable aquaculture production"] «内閣府設置法».«第四十四条の事実».«第四十四条_持続的な養殖生産の確保に関する»
attribute [provision "44/1/2/4", term "栽培漁業の促進に関すること" en "matters concerning the promotion of stock-enhancement fisheries"] «内閣府設置法».«第四十四条の事実».«第四十四条_栽培漁業の促進に関する»
attribute [provision "44/1/2/5", term "水産に関する技術の改良及び発達並びに普及交換に関すること" en "matters concerning the improvement, development, dissemination and exchange of fisheries techniques"] «内閣府設置法».«第四十四条の事実».«第四十四条_水産に関する技術の改良及び発達並びに普及交換に関する»
attribute [provision "44/2/2", term "金融庁の所掌に属する事務" en "is an affair under the jurisdiction of the Financial Services Agency" status "external"] «内閣府設置法».«第四十四条の事実».«第四十四条_金融庁の所掌に属する事務である»
attribute [provision "44/2/2", term "証券取引等監視委員会の所掌に属する事務" en "is an affair under the jurisdiction of the Securities and Exchange Surveillance Commission" status "external"] «内閣府設置法».«第四十四条の事実».«第四十四条_証券取引等監視委員会の所掌に属する事務である»
attribute [provision "44/2/4", term "消費者庁の所掌に属する事務" en "is an affair under the jurisdiction of the Consumer Affairs Agency" status "external"] «内閣府設置法».«第四十四条の事実».«第四十四条_消費者庁の所掌に属する事務である»

/-- 第四十四条第一項第二号イ（２）: 林野の造林及び治水、林道の開設及び改良その他の森林の整備に関すること
（国営に係る森林治水事業を実施することを除く。）。 -/
@[provision "44/1/2/1/2", term "林野の造林及び治水、林道の開設及び改良その他の森林の整備に関すること（国営に係る森林治水事業を実施することを除く。）" en "matters concerning afforestation and flood control of forests, the opening and improvement of forest roads and other forest development (excluding carrying out state-run forest flood control projects)"]
def «第四十四条第一項第二号イ（２）» (w : «第四十四条の事実») («事務» : Ref «第四十四条_事務») : Prop :=
  w.«第四十四条_林野の造林及び治水、林道の開設及び改良その他の森林の整備に関する» «事務» = true ∧
  w.«第四十四条_国営に係る森林治水事業を実施する» «事務» = false

instance (w : «第四十四条の事実») (j : Ref «第四十四条_事務») : Decidable («第四十四条第一項第二号イ（２）» w j) := by
  unfold «第四十四条第一項第二号イ（２）»; infer_instance

/-- 第四十四条第一項第二号イ（５）: 林野の保全に係る地すべり防止に関する事業に関すること（国営に係る地すべり防止に
関する事業の実施に関することを除く。）。 -/
@[provision "44/1/2/1/5", term "林野の保全に係る地すべり防止に関する事業に関すること（国営に係る地すべり防止に関する事業の実施に関することを除く。）" en "matters concerning landslide prevention projects for forest conservation (excluding matters concerning the carrying out of state-run landslide prevention projects)"]
def «第四十四条第一項第二号イ（５）» (w : «第四十四条の事実») («事務» : Ref «第四十四条_事務») : Prop :=
  w.«第四十四条_林野の保全に係る地すべり防止に関する事業に関する» «事務» = true ∧
  w.«第四十四条_国営に係る地すべり防止に関する事業の実施に関する» «事務» = false

instance (w : «第四十四条の事実») (j : Ref «第四十四条_事務») : Decidable («第四十四条第一項第二号イ（５）» w j) := by
  unfold «第四十四条第一項第二号イ（５）»; infer_instance

/-- 第四十四条第一項第二号イ: 民有林野に係る次に掲げる事務（（１）〜（６））。 -/
@[provision "44/1/2/1", term "民有林野に係る次に掲げる事務" en "the following affairs relating to privately owned forests"]
def «第四十四条第一項第二号イ» (w : «第四十四条の事実») («事務» : Ref «第四十四条_事務») : Prop :=
  w.«第四十四条_民有林野に係る» «事務» = true ∧
  (w.«第四十四条_森林資源の確保及び総合的な利用に関する» «事務» = true ∨
   «第四十四条第一項第二号イ（２）» w «事務» ∨
   w.«第四十四条_保安林に関する» «事務» = true ∨
   w.«第四十四条_森林病害虫の駆除及び予防その他の森林の保護に関する» «事務» = true ∨
   «第四十四条第一項第二号イ（５）» w «事務» ∨
   w.«第四十四条_林野の保全に係るぼた山の崩壊の防止に関する事業の助成及び監督に関する» «事務» = true)

instance (w : «第四十四条の事実») (j : Ref «第四十四条_事務») : Decidable («第四十四条第一項第二号イ» w j) := by
  unfold «第四十四条第一項第二号イ»; infer_instance

/-- 第四十四条第一項第二号: 農林水産省設置法第四条第一項第三号に掲げる事務（地方農政局の所掌に属するものを除く。）、
同項第五十七号等に掲げる事務並びにイ〜ホに掲げる事務。 -/
@[provision "44/1/2", term "農林水産省設置法（平成十一年法律第九十八号）第四条第一項第三号に掲げる事務（地方農政局の所掌に属するものを除く。）、同項第五十七号、第六十一号、第六十二号、第六十三号、第六十五号、第六十七号、第六十八号、第七十四号から第七十六号まで及び第七十九号から第八十二号までに掲げる事務並びに次に掲げる事務" en "the affairs listed in Article 4(1)(iii) of the Act for Establishment of the Ministry of Agriculture, Forestry and Fisheries (excluding those under the jurisdiction of a Regional Agricultural Administration Office), the affairs listed in the other listed items of that paragraph, and the following affairs"]
def «第四十四条第一項第二号» (w : «第四十四条の事実») («事務» : Ref «第四十四条_事務») : Prop :=
  (w.«第四十四条_農林水産省設置法第四条第一項第三号に掲げる事務である» «事務» = true ∧
   w.«第四十四条_地方農政局の所掌に属する» «事務» = false) ∨
  w.«第四十四条_農林水産省設置法第四条第一項第五十七号等に掲げる事務である» «事務» = true ∨
  «第四十四条第一項第二号イ» w «事務» ∨
  w.«第四十四条_林業技術の改良及び発達並びに普及交換に関する» «事務» = true ∨
  w.«第四十四条_持続的な養殖生産の確保に関する» «事務» = true ∨
  w.«第四十四条_栽培漁業の促進に関する» «事務» = true ∨
  w.«第四十四条_水産に関する技術の改良及び発達並びに普及交換に関する» «事務» = true

instance (w : «第四十四条の事実») (j : Ref «第四十四条_事務») : Decidable («第四十四条第一項第二号» w j) := by
  unfold «第四十四条第一項第二号»; infer_instance

/-- 第四十四条第一項: 沖縄に係る次に掲げる事務（第一号: 地方支分部局等において所掌することとされている事務）を、
その地方支分部局等に代わつて分掌する行政機関（その長で表す。）: 所在地が沖縄（沖縄県）にある事務について総合事務局。
銀行法施行規則第十九条の四第二項の「所在地を管轄する財務局長」は、いずれの財務局の管轄区域でもない沖縄県について
これを財務局で呼ぶ。 -/
@[provision "44/1", term "沖縄に係る次に掲げる事務を分掌する" en "shares the following affairs relating to Okinawa"]
def «第四十四条第一項_地方支分部局等の沖縄に係る事務を分掌する者»
    («地方支分部局等» : «第四十四条第一項第一号の地方支分部局等») («所在地» : «商法».«所在地») :
    Option (Ref «国家行政組織法».«行政機関») :=
  if «所在地» = .«沖縄県» then some «沖縄総合事務局長» else none

/-- 第四十四条第一項: 総合事務局は、内閣府の所掌事務のうち、第四条第三項第十八号、第二十号及び第二十二号に掲げる事務
並びに沖縄に係る第一号・第二号の事務を分掌する。その事務を総合事務局が分掌するか。 -/
@[provision "44/1", term "沖縄総合事務局（以下「総合事務局」という。）は、内閣府の所掌事務のうち、第四条第三項第十八号、第二十号及び第二十二号に掲げる事務並びに沖縄に係る次に掲げる事務を分掌する" en "the Okinawa General Bureau (the General Bureau) shares, among the affairs under the jurisdiction of the Cabinet Office, the affairs listed in Article 4(3)(xviii), (xx) and (xxii) and the following affairs relating to Okinawa"]
def «第四十四条第一項_総合事務局が分掌する事務» (w : «第四十四条の事実») («事務» : Ref «第四十四条_事務») : Prop :=
  w.«第四十四条_第四条第三項第十八号、第二十号及び第二十二号に掲げる事務である» «事務» = true ∨
  (w.«第四十四条_沖縄に係る» «事務» = true ∧
   (w.«第四十四条_地方支分部局等において所掌することとされている事務である» «事務» = true ∨
    «第四十四条第一項第二号» w «事務»))

instance (w : «第四十四条の事実») (j : Ref «第四十四条_事務») : Decidable («第四十四条第一項_総合事務局が分掌する事務» w j) := by
  unfold «第四十四条第一項_総合事務局が分掌する事務»; infer_instance

/-- 第四十四条第二項第一号: 公正取引委員会の事務総局の地方事務所において所掌することとされている事務については、
公正取引委員会の指揮監督を受ける。その事務がこの区分に当たり、その者が当該号に定める者であるか。 -/
@[provision "44/2/1", term "公正取引委員会の事務総局の地方事務所において所掌することとされている事務公正取引委員会" en "affairs to be administered by a local office of the General Secretariat of the Fair Trade Commission: the Fair Trade Commission"]
def «第四十四条第二項第一号» (w : «第四十四条の事実») («事務» : Ref «第四十四条_事務»)
    («者» : Ref «国家行政組織法».«行政機関») : Prop :=
  w.«第四十四条_地方支分部局等において所掌することとされている事務である» «事務» = true ∧
  w.«第四十四条_所掌することとされている地方支分部局等の別» «事務» = .«公正取引委員会の事務総局の地方事務所» ∧
  «者» = «私的独占の禁止及び公正取引の確保に関する法律».«公正取引委員会»

instance (w : «第四十四条の事実») (j : Ref «第四十四条_事務») (o : Ref «国家行政組織法».«行政機関») :
    Decidable («第四十四条第二項第一号» w j o) := by
  unfold «第四十四条第二項第一号»; infer_instance

/-- 第四十四条第二項第二号: 財務局において所掌することとされている事務については、財務大臣（金融庁の所掌に属する事務
（証券取引等監視委員会の所掌に属するものを除く。）については金融庁長官とし、証券取引等監視委員会の所掌に属する事務に
ついては証券取引等監視委員会とする。）の指揮監督を受ける。 -/
@[provision "44/2/2", term "財務局において所掌することとされている事務財務大臣（金融庁の所掌に属する事務（証券取引等監視委員会の所掌に属するものを除く。）については金融庁長官とし、証券取引等監視委員会の所掌に属する事務については証券取引等監視委員会とする。）" en "affairs to be administered by a Local Finance Bureau: the Minister of Finance (the Commissioner of the Financial Services Agency for affairs under the jurisdiction of the Financial Services Agency other than those of the Securities and Exchange Surveillance Commission, and the Commission for affairs under its jurisdiction)"]
def «第四十四条第二項第二号» (w : «第四十四条の事実») («事務» : Ref «第四十四条_事務»)
    («者» : Ref «国家行政組織法».«行政機関») : Prop :=
  w.«第四十四条_地方支分部局等において所掌することとされている事務である» «事務» = true ∧
  w.«第四十四条_所掌することとされている地方支分部局等の別» «事務» = .«財務局» ∧
  «者» = (if w.«第四十四条_証券取引等監視委員会の所掌に属する事務である» «事務» = true then
            «金融庁設置法».«証券取引等監視委員会»
          else if w.«第四十四条_金融庁の所掌に属する事務である» «事務» = true then «金融庁設置法».«金融庁長官»
          else «財務省設置法».«財務大臣»)

instance (w : «第四十四条の事実») (j : Ref «第四十四条_事務») (o : Ref «国家行政組織法».«行政機関») :
    Decidable («第四十四条第二項第二号» w j o) := by
  unfold «第四十四条第二項第二号»; infer_instance

/-- 第四十四条第二項第三号: 地方農政局において所掌することとされている事務及び前項第二号に掲げる事務については、
農林水産大臣の指揮監督を受ける。 -/
@[provision "44/2/3", term "地方農政局において所掌することとされている事務及び前項第二号に掲げる事務農林水産大臣" en "affairs to be administered by a Regional Agricultural Administration Office and the affairs listed in item (ii) of the preceding paragraph: the Minister of Agriculture, Forestry and Fisheries"]
def «第四十四条第二項第三号» (w : «第四十四条の事実») («事務» : Ref «第四十四条_事務»)
    («者» : Ref «国家行政組織法».«行政機関») : Prop :=
  ((w.«第四十四条_地方支分部局等において所掌することとされている事務である» «事務» = true ∧
    w.«第四十四条_所掌することとされている地方支分部局等の別» «事務» = .«地方農政局») ∨
   «第四十四条第一項第二号» w «事務») ∧
  «者» = «農林水産省設置法».«農林水産大臣»

instance (w : «第四十四条の事実») (j : Ref «第四十四条_事務») (o : Ref «国家行政組織法».«行政機関») :
    Decidable («第四十四条第二項第三号» w j o) := by
  unfold «第四十四条第二項第三号»; infer_instance

/-- 第四十四条第二項第四号: 経済産業局において所掌することとされている事務については、経済産業大臣（消費者庁の所掌に
属する事務については、消費者庁長官とする。）の指揮監督を受ける。 -/
@[provision "44/2/4", term "経済産業局において所掌することとされている事務経済産業大臣（消費者庁の所掌に属する事務については、消費者庁長官とする。）" en "affairs to be administered by a Regional Bureau of Economy, Trade and Industry: the Minister of Economy, Trade and Industry (the Commissioner of the Consumer Affairs Agency for affairs under the jurisdiction of the Consumer Affairs Agency)"]
def «第四十四条第二項第四号» (w : «第四十四条の事実») («事務» : Ref «第四十四条_事務»)
    («者» : Ref «国家行政組織法».«行政機関») : Prop :=
  w.«第四十四条_地方支分部局等において所掌することとされている事務である» «事務» = true ∧
  w.«第四十四条_所掌することとされている地方支分部局等の別» «事務» = .«経済産業局» ∧
  «者» = (if w.«第四十四条_消費者庁の所掌に属する事務である» «事務» = true then
            «消費者庁及び消費者委員会設置法».«消費者庁長官»
          else «経済産業省設置法».«経済産業大臣»)

instance (w : «第四十四条の事実») (j : Ref «第四十四条_事務») (o : Ref «国家行政組織法».«行政機関») :
    Decidable («第四十四条第二項第四号» w j o) := by
  unfold «第四十四条第二項第四号»; infer_instance

/-- 第四十四条第二項第五号: 地方整備局及び地方運輸局において所掌することとされている事務については、国土交通大臣の
指揮監督を受ける。 -/
@[provision "44/2/5", term "地方整備局及び地方運輸局において所掌することとされている事務国土交通大臣" en "affairs to be administered by a Regional Development Bureau or a District Transport Bureau: the Minister of Land, Infrastructure, Transport and Tourism"]
def «第四十四条第二項第五号» (w : «第四十四条の事実») («事務» : Ref «第四十四条_事務»)
    («者» : Ref «国家行政組織法».«行政機関») : Prop :=
  w.«第四十四条_地方支分部局等において所掌することとされている事務である» «事務» = true ∧
  (w.«第四十四条_所掌することとされている地方支分部局等の別» «事務» = .«地方整備局» ∨
   w.«第四十四条_所掌することとされている地方支分部局等の別» «事務» = .«地方運輸局») ∧
  «者» = «国土交通省設置法».«国土交通大臣»

instance (w : «第四十四条の事実») (j : Ref «第四十四条_事務») (o : Ref «国家行政組織法».«行政機関») :
    Decidable («第四十四条第二項第五号» w j o) := by
  unfold «第四十四条第二項第五号»; infer_instance

/-- 第四十四条第二項: 総合事務局は、前項の事務について、次の各号に掲げる事務の区分に応じて、当該各号に定める者の
指揮監督を受ける。その事務について、その者の指揮監督を受けるか。 -/
@[provision "44/2", term "総合事務局は、前項の事務について、次の各号に掲げる事務の区分に応じて、当該各号に定める者の指揮監督を受けるものとする" en "with regard to the affairs under the preceding paragraph, the General Bureau is subject to the direction and supervision of the person specified in each of the following items for the category of affairs listed in that item"]
def «第四十四条第二項_指揮監督を受ける» (w : «第四十四条の事実») («事務» : Ref «第四十四条_事務»)
    («者» : Ref «国家行政組織法».«行政機関») : Prop :=
  «第四十四条第一項_総合事務局が分掌する事務» w «事務» ∧
  («第四十四条第二項第一号» w «事務» «者» ∨ «第四十四条第二項第二号» w «事務» «者» ∨
   «第四十四条第二項第三号» w «事務» «者» ∨ «第四十四条第二項第四号» w «事務» «者» ∨
   «第四十四条第二項第五号» w «事務» «者»)

instance (w : «第四十四条の事実») (j : Ref «第四十四条_事務») (o : Ref «国家行政組織法».«行政機関») :
    Decidable («第四十四条第二項_指揮監督を受ける» w j o) := by
  unfold «第四十四条第二項_指揮監督を受ける»; infer_instance

/-! ## 配線 -/

/-- 財務局長又は財務支局長（第四十三条第一項の沖縄総合事務局長を含む。）。他の法令（銀行法施行規則第三十四条の五十九・
第三十四条の六十三の六十三・第三十七条）が提出先の別を判断するのに用いる配線で、それ自体は条文の語を持たない。
（財務省設置法の module から移した: 本 module が財務省設置法を import するため。） -/
@[plumbing "配線: 財務省組織令の財務局・財務支局と内閣府設置法の沖縄総合事務局長を並べるだけで、条文の語を持たない"]
def «財務局長又は財務支局長» (o : Ref «国家行政組織法».«行政機関») : Prop :=
  «財務省設置法».«財務局» o ∨ «財務省設置法».«財務支局» o ∨ o = «沖縄総合事務局長»

instance (o : Ref «国家行政組織法».«行政機関») : Decidable («財務局長又は財務支局長» o) := by
  unfold «財務局長又は財務支局長»; infer_instance

end «内閣府設置法»
