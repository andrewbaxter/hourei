import Horei
import Law.L132AC0000000048.Offices
import Law.L356AC0000000059.Art2
import Law.L356AC0000000059.Art10
import Law.L356AC0000000059.Art52_2
import Law.L356AC0000000059.Art52_2_7
import Law.L357M50000040010.Art34_2_39

/-! # 銀行法施行規則 第三十四条の二の三十三（外国銀行代理業務の健全化措置）

法第五十二条の二の七の「内閣府令で定めるところにより」外国銀行代理銀行が講ずべき措置（第一項第一号〜第七号）を
定める。

* 外国銀行代理業務・外国銀行代理銀行・所属外国銀行に関する事実と義務は法第五十二条の二の七の
  `«第五十二条の二の七の事実»` 及び `«第五十二条の二の七_措置義務»` をそのまま用い、講じている措置と、号の適用を
  決める事実（代理又は媒介を行おうとする所属外国銀行の業務、為替取引の代理又は媒介に用いる電子決済手段、
  営業所の廃止）を加える。
* 各号の措置を講じているかは入力とする（措置の内容と程度は判断に委ねられる。）。号が適用されない場合（第三号の
  審査の対象となる業務がない場合、第四号の外国電子決済手段の発行による為替取引の代理又は媒介を行わない場合、
  第六号の営業所の廃止がない場合）は問わない。
* 第三号の「法第十条第一項及び第二項に規定する業務」は法第十条の `«第一項の業務»`・`«第二項の業務»` による。
  除かれる「代理又は媒介に係る業務」は、所属外国銀行の当該業務の類型が法第十条第二項第八号・第八号の二・第十三号・
  第十五号・第十七号・第十九号の類型（代理、媒介又は取次ぎの業務）であるもの、「銀行が同項（第八号及び第八号の二を
  除く。）の規定により代理又は媒介を行うことができる業務」は、銀行が行う当該業務の代理又は媒介（一の業務）が
  同項第十三号・第十五号・第十七号・第十九号の業務に当たるものとする。
* 第四号の「外国電子決済手段」（外国において発行される法又は金融機関の信託業務の兼営等に関する法律に相当する
  外国の法令に基づく電子決済手段）は他国の法令による概念であり、一つの入力を読む定義とする。
* 法第五十二条の二の七の委任事項 `«第五十二条の二の七_内閣府令で定める健全化措置»` は本条の措置で答えられる
  （`defines`）。同条の義務を、その入力を本条の措置で置き換えて呼ぶ定義も置く。

読み方（関係による符号化。`Horei.Relation`）:

* 外国銀行代理銀行は人（`Ref «民法».«人»`）、その営む一の外国銀行代理業務は第二条の実体 `«業務»` である。規定は
  `«外国銀行代理銀行»` とその `«外国銀行代理業務»` を受け取る。状況 `«第三十四条の二の三十三の事実»` は法第五十二条の
  二の七の `«第五十二条の二の七の事実»` を拡張する。
* 旧符号化の措置の記録（七つの Bool）は、その外国銀行代理業務についての事実（外国銀行代理銀行が講ずる。`actor`）
  とした。法第五十二条の二の七と同じく、措置を講ずる者はその業務を営む外国銀行代理銀行に定まる。
* 代理又は媒介を行おうとする所属外国銀行の業務は、その外国銀行代理業務についての業務（`Ref «業務»`）の一覧であり、
  その類型は法第十条の `«業務の類型»` による。旧符号化が値として持つていた「当該業務の代理又は媒介の類型」は、
  銀行が行う当該業務の代理又は媒介を一の業務（`«第三十四条の二の三十三_当該業務の代理又は媒介»`）とし、法第十条
  第二項各号の定義をそのまま当てる（第十三号・第十五号・第十七号はその取引も問う。）。
* 為替取引の代理又は媒介に用いる電子決済手段は実体 `«第三十四条の二の三十三の電子決済手段»` とし、外国電子決済
  手段であるかはその事実とした。
* 第六号の営業所の廃止は、廃止する外国銀行代理業務を営む営業所（`«商法».«営業所»`）の一覧とした（旧符号化は
  Bool）。
* 措置義務は法第五十二条の二の七の義務（外国銀行代理銀行が負い、特定の者に対して負うものではない。期限の定めの
  ない継続的な義務）であり、旧符号化の `Option Deadline` は `Option (Duty …)` になつた。
-/

open Horei «銀行法»

namespace «銀行法施行規則»

instrument "357M50000040010" "357M50000040010_20260930_508M60000002086" "府省令" "銀行法施行規則"

/-! ## 実体と事実 -/

/-- 第四号: 顧客との間で行う為替取引の代理又は媒介においてその発行が用いられる一の電子決済手段。 -/
@[provision "34_2_33/1/4", term "電子決済手段" context "外国電子決済手段を取り扱わない" en "electronic payment instrument", entity]
structure «第三十四条の二の三十三の電子決済手段» where
  deriving Repr, DecidableEq

/-- 第三十四条の二の三十三の判断に必要な、外国銀行代理業務について講じている措置と、号の適用を決める事実。 -/
@[provision "34_2_33/1", situation]
structure «第三十四条の二の三十三の事実» extends «第五十二条の二の七の事実» where
  /-- 第一号: その外国銀行代理業務について、外国銀行代理業務に係る所属外国銀行の業務又は財産の状況に関する照会に
  対して速やかに回答できる体制の整備等の措置を講じているか。 -/
  «第三十四条の二の三十三_照会に対して速やかに回答できる体制の整備等の措置» :
    («外国銀行代理業務» : Ref «業務») → Bool
  /-- 第二号: その外国銀行代理業務について、外国銀行代理業務の健全かつ適切な運営を確保するため必要があると認める
  ときには、所属外国銀行との間の委託契約の内容を変更し、又は解除するための措置を講じているか。 -/
  «第三十四条の二の三十三_所属外国銀行との委託契約を変更し又は解除するための措置» :
    («外国銀行代理業務» : Ref «業務») → Bool
  /-- 第三号: その外国銀行代理業務について、代理又は媒介を行おうとする所属外国銀行の業務が法第十条第一項及び
  第二項に規定する業務に該当するかどうかを必要に応じて自ら審査を行うための措置を講じているか。 -/
  «第三十四条の二の三十三_所属外国銀行の業務について自ら審査を行うための措置» :
    («外国銀行代理業務» : Ref «業務») → Bool
  /-- 第四号: その外国銀行代理業務について、外国電子決済手段の特性及び自己の業務体制に照らして、顧客の保護又は
  外国銀行代理業務の適正かつ確実な遂行に支障を及ぼすおそれがあると認められる外国電子決済手段を取り扱わないために
  必要な措置を講じているか。 -/
  «第三十四条の二の三十三_支障を及ぼすおそれのある外国電子決済手段を取り扱わないための措置» :
    («外国銀行代理業務» : Ref «業務») → Bool
  /-- 第五号: その外国銀行代理業務について、所属外国銀行に外国銀行代理銀行から顧客に関する情報を不正に取得させない
  等、顧客情報の適切な管理を確保するための措置を講じているか。 -/
  «第三十四条の二の三十三_顧客情報の適切な管理を確保するための措置» :
    («外国銀行代理業務» : Ref «業務») → Bool
  /-- 第六号: その外国銀行代理業務について、外国銀行代理業務を営む営業所の廃止にあたつて、当該営業所の顧客に係る
  取引が、所属外国銀行を同一とする他の外国銀行代理銀行又は他の営業所へ支障なく引き継がれる等、当該営業所の顧客に
  著しい影響を及ぼさないようにするための措置を講じているか。 -/
  «第三十四条の二の三十三_営業所の廃止にあたり顧客に著しい影響を及ぼさないための措置» :
    («外国銀行代理業務» : Ref «業務») → Bool
  /-- 第七号: その外国銀行代理業務について、外国銀行代理業務に係る所属外国銀行の業務に係る顧客からの苦情を適切かつ
  迅速に処理するために必要な措置を講じているか。 -/
  «第三十四条の二の三十三_苦情を適切かつ迅速に処理するために必要な措置» :
    («外国銀行代理業務» : Ref «業務») → Bool
  /-- 第三号: その外国銀行代理業務により代理又は媒介を行おうとする所属外国銀行の業務（その全部）。 -/
  «第三十四条の二の三十三_代理又は媒介を行おうとする所属外国銀行の業務» :
    («外国銀行代理業務» : Ref «業務») → List (Ref «業務»)
  /-- 第三号括弧書: 所属外国銀行の業務について、銀行が行う当該業務の代理又は媒介（銀行の一の業務。法第十条第二項
  各号のいずれに当たるかの判断に用いる。）。 -/
  «第三十四条の二の三十三_当該業務の代理又は媒介» : («所属外国銀行の業務» : Ref «業務») → Ref «業務»
  /-- 第四号: その外国銀行代理業務において、顧客との間でその発行による為替取引の代理又は媒介を行う電子決済手段
  （その全部）。 -/
  «第三十四条の二の三十三_発行による為替取引の代理又は媒介を行う電子決済手段» :
    («外国銀行代理業務» : Ref «業務») → List (Ref «第三十四条の二の三十三の電子決済手段»)
  /-- 第四号括弧書: 外国において発行される、法又は金融機関の信託業務の兼営等に関する法律に相当する外国の法令に
  基づく電子決済手段であるか。 -/
  «第三十四条の二の三十三_外国において発行される外国の法令に基づく電子決済手段である» :
    Ref «第三十四条の二の三十三の電子決済手段» → Bool
  /-- 第六号: その外国銀行代理業務を営む営業所のうち、廃止する（廃止しようとしている）もの（その全部）。 -/
  «第三十四条の二の三十三_廃止する外国銀行代理業務を営む営業所» :
    («外国銀行代理業務» : Ref «業務») → List (Ref «商法».«営業所»)
attribute [provision "34_2_33/1/1", term "外国銀行代理業務に係る所属外国銀行の業務又は財産の状況に関する照会に対して速やかに回答できる体制の整備等の措置" actor "外国銀行代理銀行" en "has taken measures such as establishing a system to respond promptly to inquiries about the business or financial condition of the affiliated foreign bank relating to the foreign bank agency services"] «銀行法施行規則».«第三十四条の二の三十三の事実».«第三十四条の二の三十三_照会に対して速やかに回答できる体制の整備等の措置»
attribute [provision "34_2_33/1/2", term "所属外国銀行との間の委託契約の内容を変更し、又は解除するための措置" actor "外国銀行代理銀行" en "has taken measures to amend or terminate the entrustment contract with the affiliated foreign bank"] «銀行法施行規則».«第三十四条の二の三十三の事実».«第三十四条の二の三十三_所属外国銀行との委託契約を変更し又は解除するための措置»
attribute [provision "34_2_33/1/3", term "必要に応じて自ら審査を行うための措置" actor "外国銀行代理銀行" en "has taken measures to examine on its own as needed"] «銀行法施行規則».«第三十四条の二の三十三の事実».«第三十四条の二の三十三_所属外国銀行の業務について自ら審査を行うための措置»
attribute [provision "34_2_33/1/4", term "外国電子決済手段の特性及び自己の業務体制に照らして、顧客の保護又は外国銀行代理業務の適正かつ確実な遂行に支障を及ぼすおそれがあると認められる外国電子決済手段を取り扱わないために必要な措置" actor "外国銀行代理銀行" en "has taken the measures necessary not to handle foreign electronic payment instruments found, in light of their characteristics and its own business system, likely to impair the protection of customers or the proper and reliable conduct of the foreign bank agency services"] «銀行法施行規則».«第三十四条の二の三十三の事実».«第三十四条の二の三十三_支障を及ぼすおそれのある外国電子決済手段を取り扱わないための措置»
attribute [provision "34_2_33/1/5", term "所属外国銀行に外国銀行代理銀行から顧客に関する情報を不正に取得させない等、顧客情報の適切な管理を確保するための措置" actor "外国銀行代理銀行" en "has taken measures to ensure proper management of customer information, such as not letting the affiliated foreign bank wrongfully obtain information on customers from the foreign bank agency bank"] «銀行法施行規則».«第三十四条の二の三十三の事実».«第三十四条の二の三十三_顧客情報の適切な管理を確保するための措置»
attribute [provision "34_2_33/1/6", term "当該営業所の顧客に係る取引が、所属外国銀行を同一とする他の外国銀行代理銀行又は他の営業所へ支障なく引き継がれる等、当該営業所の顧客に著しい影響を及ぼさないようにするための措置" actor "外国銀行代理銀行" en "has taken measures so that the office's customers are not significantly affected, such as the transactions of the office's customers being handed over without hindrance to another foreign bank agency bank with the same affiliated foreign bank or to another office"] «銀行法施行規則».«第三十四条の二の三十三の事実».«第三十四条の二の三十三_営業所の廃止にあたり顧客に著しい影響を及ぼさないための措置»
attribute [provision "34_2_33/1/7", term "外国銀行代理業務に係る所属外国銀行の業務に係る顧客からの苦情を適切かつ迅速に処理するために必要な措置" actor "外国銀行代理銀行" en "has taken the measures necessary to handle appropriately and promptly complaints from customers of the affiliated foreign bank's business relating to the foreign bank agency services"] «銀行法施行規則».«第三十四条の二の三十三の事実».«第三十四条の二の三十三_苦情を適切かつ迅速に処理するために必要な措置»
attribute [provision "34_2_33/1/6", term "外国銀行代理業務を営む営業所の廃止" en "abolition of an office conducting foreign bank agency services"] «銀行法施行規則».«第三十四条の二の三十三の事実».«第三十四条の二の三十三_廃止する外国銀行代理業務を営む営業所»
attribute [provision "34_2_33/1/3", term "代理又は媒介を行おうとする所属外国銀行の業務" en "the affiliated foreign bank's business for which agency or intermediary services are to be conducted"] «銀行法施行規則».«第三十四条の二の三十三の事実».«第三十四条の二の三十三_代理又は媒介を行おうとする所属外国銀行の業務»
attribute [provision "34_2_33/1/4", term "顧客との間で外国電子決済手段（外国において発行される法又は金融機関の信託業務の兼営等に関する法律に相当する外国の法令に基づく電子決済手段をいう。以下この号において同じ。）の発行による為替取引の代理又は媒介を行う" en "conducting, with customers, agency or intermediary services for exchange transactions by issuance of the electronic payment instruments"] «銀行法施行規則».«第三十四条の二の三十三の事実».«第三十四条の二の三十三_発行による為替取引の代理又は媒介を行う電子決済手段»
attribute [provision "34_2_33/1/4", term "外国において発行される法又は金融機関の信託業務の兼営等に関する法律に相当する外国の法令に基づく電子決済手段" en "electronic payment instrument issued in a foreign state under foreign laws equivalent to the Act or the Act on Engagement in Trust Business by Financial Institutions"] «銀行法施行規則».«第三十四条の二の三十三の事実».«第三十四条の二の三十三_外国において発行される外国の法令に基づく電子決済手段である»
attribute [provision "34_2_33/1/3", term "代理又は媒介" context "の規定により代理又は媒介を行うことができる業務" en "agency or intermediary service (by a bank, of the business)"] «銀行法施行規則».«第三十四条の二の三十三の事実».«第三十四条の二の三十三_当該業務の代理又は媒介»

/-! ## 第一項各号 -/

/-- 第一号: 外国銀行代理業務に係る所属外国銀行の業務又は財産の状況に関する照会に対して速やかに回答できる体制の
整備等の措置を講じている。 -/
@[provision "34_2_33/1/1", term "外国銀行代理業務に係る所属外国銀行の業務又は財産の状況に関する照会に対して速やかに回答できる体制の整備等の措置" en "measures such as establishing a system to respond promptly to inquiries about the business or financial condition of the affiliated foreign bank relating to the foreign bank agency services"]
def «第三十四条の二の三十三第一項第一号の措置» (w : «第三十四条の二の三十三の事実»)
    («外国銀行代理業務» : Ref «業務») : Prop :=
  «第五十二条の二の所属外国銀行» w.«to第十条の事実» «外国銀行代理業務»
      («第五十二条の二の二_所属外国銀行» w.«to第五十二条の二の二の事実» «外国銀行代理業務») →
    w.«第三十四条の二の三十三_照会に対して速やかに回答できる体制の整備等の措置» «外国銀行代理業務» = true

instance (w : «第三十四条の二の三十三の事実») (u : Ref «業務») :
    Decidable («第三十四条の二の三十三第一項第一号の措置» w u) := by
  unfold «第三十四条の二の三十三第一項第一号の措置»; infer_instance

/-- 第二号: 外国銀行代理業務の健全かつ適切な運営を確保するため必要があると認めるときには、所属外国銀行との間の
委託契約の内容を変更し、又は解除するための措置を講じている。 -/
@[provision "34_2_33/1/2", term "外国銀行代理業務の健全かつ適切な運営を確保するため必要があると認めるときには、所属外国銀行との間の委託契約の内容を変更し、又は解除するための措置" en "measures to amend or terminate the entrustment contract with the affiliated foreign bank when it finds it necessary to ensure sound and appropriate operation of the foreign bank agency services"]
def «第三十四条の二の三十三第一項第二号の措置» (w : «第三十四条の二の三十三の事実»)
    («外国銀行代理業務» : Ref «業務») : Prop :=
  «第五十二条の二の所属外国銀行» w.«to第十条の事実» «外国銀行代理業務»
      («第五十二条の二の二_所属外国銀行» w.«to第五十二条の二の二の事実» «外国銀行代理業務») →
    w.«第三十四条の二の三十三_所属外国銀行との委託契約を変更し又は解除するための措置» «外国銀行代理業務» = true

instance (w : «第三十四条の二の三十三の事実») (u : Ref «業務») :
    Decidable («第三十四条の二の三十三第一項第二号の措置» w u) := by
  unfold «第三十四条の二の三十三第一項第二号の措置»; infer_instance

/-- 第三号括弧書: 代理又は媒介に係る業務（所属外国銀行の当該業務の類型が法第十条第二項第八号・第八号の二・
第十三号・第十五号・第十七号・第十九号の類型であるもの）。 -/
@[provision "34_2_33/1/3", term "代理又は媒介に係る業務" en "business relating to agency or intermediary services"]
def «第三十四条の二の三十三_代理又は媒介に係る業務» (w : «第三十四条の二の三十三の事実»)
    («所属外国銀行の業務» : Ref «業務») : Prop :=
  w.«業務の類型» «所属外国銀行の業務» ∈
    [.«業務の代理又は媒介», .«デリバティブ取引の媒介等», .«金融等デリバティブ取引の媒介等»,
      .«有価証券関連店頭デリバティブ取引の媒介等», .«物件を使用させる業務の代理又は媒介»]

instance (w : «第三十四条の二の三十三の事実») (u : Ref «業務») :
    Decidable («第三十四条の二の三十三_代理又は媒介に係る業務» w u) := by
  unfold «第三十四条の二の三十三_代理又は媒介に係る業務»; infer_instance

/-- 第三号括弧書: 銀行が法第十条第二項（第八号及び第八号の二を除く。）の規定により代理又は媒介を行うことができる
業務。銀行が行う当該業務の代理又は媒介が同項第十三号・第十五号・第十七号・第十九号の業務に当たる。 -/
@[provision "34_2_33/1/3", term "銀行が同項（第八号及び第八号の二を除く。）の規定により代理又は媒介を行うことができる業務" en "business for which a bank may conduct agency or intermediary services under that paragraph (excluding items 8 and 8-2)"]
def «第三十四条の二の三十三_銀行が代理又は媒介を行うことができる業務» (w : «第三十四条の二の三十三の事実»)
    («所属外国銀行の業務» : Ref «業務») : Prop :=
  «第二項第十三号の業務» w.«to第十条の事実»
      (w.«第三十四条の二の三十三_当該業務の代理又は媒介» «所属外国銀行の業務») ∨
  «第二項第十五号の業務» w.«to第十条の事実»
      (w.«第三十四条の二の三十三_当該業務の代理又は媒介» «所属外国銀行の業務») ∨
  «第二項第十七号の業務» w.«to第十条の事実»
      (w.«第三十四条の二の三十三_当該業務の代理又は媒介» «所属外国銀行の業務») ∨
  «第二項第十九号の業務» w.«to第十条の事実»
      (w.«第三十四条の二の三十三_当該業務の代理又は媒介» «所属外国銀行の業務»)

instance (w : «第三十四条の二の三十三の事実») (u : Ref «業務») :
    Decidable («第三十四条の二の三十三_銀行が代理又は媒介を行うことができる業務» w u) := by
  unfold «第三十四条の二の三十三_銀行が代理又は媒介を行うことができる業務»; infer_instance

/-- 第三号: 審査の対象となる業務。代理又は媒介を行おうとする所属外国銀行の業務のうち、代理又は媒介に係る業務及び
銀行が法第十条第二項（第八号及び第八号の二を除く。）の規定により代理又は媒介を行うことができる業務を除いたもの。 -/
@[provision "34_2_33/1/3", term "代理又は媒介に係る業務及び銀行が同項（第八号及び第八号の二を除く。）の規定により代理又は媒介を行うことができる業務を除く" en "excluding business relating to agency or intermediary services and business for which a bank may conduct agency or intermediary services under that paragraph (excluding items 8 and 8-2)"]
def «第三十四条の二の三十三_審査の対象となる業務» (w : «第三十四条の二の三十三の事実»)
    («所属外国銀行の業務» : Ref «業務») : Prop :=
  ¬ «第三十四条の二の三十三_代理又は媒介に係る業務» w «所属外国銀行の業務» ∧
  ¬ «第三十四条の二の三十三_銀行が代理又は媒介を行うことができる業務» w «所属外国銀行の業務»

instance (w : «第三十四条の二の三十三の事実») (u : Ref «業務») :
    Decidable («第三十四条の二の三十三_審査の対象となる業務» w u) := by
  unfold «第三十四条の二の三十三_審査の対象となる業務»; infer_instance

/-- 第三号: 審査で問われること。当該業務が法第十条第一項及び第二項に規定する業務に該当する。 -/
@[provision "34_2_33/1/3", term "法第十条第一項及び第二項に規定する業務" en "business prescribed in Article 10(1) and (2) of the Act"]
def «第三十四条の二の三十三_法第十条第一項及び第二項に規定する業務に該当する» (w : «第三十四条の二の三十三の事実»)
    («所属外国銀行の業務» : Ref «業務») : Prop :=
  «第一項の業務» w.«to第十条の事実» «所属外国銀行の業務» ∨
  «第二項の業務» w.«to第十条の事実» «所属外国銀行の業務»

instance (w : «第三十四条の二の三十三の事実») (u : Ref «業務») :
    Decidable («第三十四条の二の三十三_法第十条第一項及び第二項に規定する業務に該当する» w u) := by
  unfold «第三十四条の二の三十三_法第十条第一項及び第二項に規定する業務に該当する»; infer_instance

/-- 第三号: 代理又は媒介を行おうとする所属外国銀行の業務について、法第十条第一項及び第二項に規定する業務（括弧書の
業務を除く。）に該当するかどうかを必要に応じて自ら審査を行うための措置を講じている。審査の対象となる業務がなければ
問わない。 -/
@[provision "34_2_33/1/3", term "代理又は媒介を行おうとする所属外国銀行の業務について、法第十条第一項及び第二項に規定する業務（代理又は媒介に係る業務及び銀行が同項（第八号及び第八号の二を除く。）の規定により代理又は媒介を行うことができる業務を除く。）に該当するかどうかを必要に応じて自ら審査を行うための措置" en "measures to examine on its own as needed whether the affiliated foreign bank's business for which agency or intermediary services are to be conducted falls under the business prescribed in Article 10(1) and (2) of the Act (excluding business relating to agency or intermediary services and business for which a bank may conduct agency or intermediary services under paragraph (2), excluding items 8 and 8-2)"]
def «第三十四条の二の三十三第一項第三号の措置» (w : «第三十四条の二の三十三の事実»)
    («外国銀行代理業務» : Ref «業務») : Prop :=
  («第五十二条の二の所属外国銀行» w.«to第十条の事実» «外国銀行代理業務»
      («第五十二条の二の二_所属外国銀行» w.«to第五十二条の二の二の事実» «外国銀行代理業務») ∧
    ∃ g ∈ w.«第三十四条の二の三十三_代理又は媒介を行おうとする所属外国銀行の業務» «外国銀行代理業務»,
      «第三十四条の二の三十三_審査の対象となる業務» w g) →
    w.«第三十四条の二の三十三_所属外国銀行の業務について自ら審査を行うための措置» «外国銀行代理業務» = true

instance (w : «第三十四条の二の三十三の事実») (u : Ref «業務») :
    Decidable («第三十四条の二の三十三第一項第三号の措置» w u) := by
  unfold «第三十四条の二の三十三第一項第三号の措置»; infer_instance

/-- 第四号括弧書: 「外国電子決済手段」とは、外国において発行される法又は金融機関の信託業務の兼営等に関する法律に
相当する外国の法令に基づく電子決済手段をいう（以下この号において同じ。）。外国の法令による概念であり入力とする。 -/
@[provision "34_2_33/1/4", term "外国電子決済手段（外国において発行される法又は金融機関の信託業務の兼営等に関する法律に相当する外国の法令に基づく電子決済手段をいう。以下この号において同じ。）" en "foreign electronic payment instrument (an electronic payment instrument issued in a foreign state under foreign laws equivalent to the Act or the Act on Engagement in Trust Business by Financial Institutions; the same applies in this item)"]
def «第三十四条の二の三十三_外国電子決済手段» (w : «第三十四条の二の三十三の事実»)
    («電子決済手段» : Ref «第三十四条の二の三十三の電子決済手段») : Prop :=
  w.«第三十四条の二の三十三_外国において発行される外国の法令に基づく電子決済手段である» «電子決済手段» = true

instance (w : «第三十四条の二の三十三の事実») (e : Ref «第三十四条の二の三十三の電子決済手段») :
    Decidable («第三十四条の二の三十三_外国電子決済手段» w e) := by
  unfold «第三十四条の二の三十三_外国電子決済手段»; infer_instance

/-- 第四号: 顧客との間で外国電子決済手段の発行による為替取引の代理又は媒介を行う場合。 -/
@[provision "34_2_33/1/4", term "顧客との間で外国電子決済手段（外国において発行される法又は金融機関の信託業務の兼営等に関する法律に相当する外国の法令に基づく電子決済手段をいう。以下この号において同じ。）の発行による為替取引の代理又は媒介を行う場合" en "where it conducts, with customers, agency or intermediary services for exchange transactions by issuance of foreign electronic payment instruments"]
def «第三十四条の二の三十三_外国電子決済手段の発行による為替取引の代理又は媒介を行う»
    (w : «第三十四条の二の三十三の事実») («外国銀行代理業務» : Ref «業務») : Prop :=
  ∃ e ∈ w.«第三十四条の二の三十三_発行による為替取引の代理又は媒介を行う電子決済手段» «外国銀行代理業務»,
    «第三十四条の二の三十三_外国電子決済手段» w e

instance (w : «第三十四条の二の三十三の事実») (u : Ref «業務») :
    Decidable («第三十四条の二の三十三_外国電子決済手段の発行による為替取引の代理又は媒介を行う» w u) := by
  unfold «第三十四条の二の三十三_外国電子決済手段の発行による為替取引の代理又は媒介を行う»; infer_instance

/-- 第四号: 顧客との間で外国電子決済手段の発行による為替取引の代理又は媒介を行う場合には、外国電子決済手段の特性
及び自己の業務体制に照らして、顧客の保護又は外国銀行代理業務の適正かつ確実な遂行に支障を及ぼすおそれがあると
認められる外国電子決済手段を取り扱わないために必要な措置を講じている。その場合でなければ問わない。 -/
@[provision "34_2_33/1/4", term "顧客との間で外国電子決済手段（外国において発行される法又は金融機関の信託業務の兼営等に関する法律に相当する外国の法令に基づく電子決済手段をいう。以下この号において同じ。）の発行による為替取引の代理又は媒介を行う場合には、外国電子決済手段の特性及び自己の業務体制に照らして、顧客の保護又は外国銀行代理業務の適正かつ確実な遂行に支障を及ぼすおそれがあると認められる外国電子決済手段を取り扱わないために必要な措置" en "where it conducts, with customers, agency or intermediary services for exchange transactions by issuance of foreign electronic payment instruments, the measures necessary not to handle foreign electronic payment instruments found likely to impair customer protection or the proper and reliable conduct of the services"]
def «第三十四条の二の三十三第一項第四号の措置» (w : «第三十四条の二の三十三の事実»)
    («外国銀行代理業務» : Ref «業務») : Prop :=
  «第三十四条の二の三十三_外国電子決済手段の発行による為替取引の代理又は媒介を行う» w «外国銀行代理業務» →
    w.«第三十四条の二の三十三_支障を及ぼすおそれのある外国電子決済手段を取り扱わないための措置»
      «外国銀行代理業務» = true

instance (w : «第三十四条の二の三十三の事実») (u : Ref «業務») :
    Decidable («第三十四条の二の三十三第一項第四号の措置» w u) := by
  unfold «第三十四条の二の三十三第一項第四号の措置»; infer_instance

/-- 第五号: 所属外国銀行に外国銀行代理銀行から顧客に関する情報を不正に取得させない等、顧客情報の適切な管理を
確保するための措置を講じている。 -/
@[provision "34_2_33/1/5", term "所属外国銀行に外国銀行代理銀行から顧客に関する情報を不正に取得させない等、顧客情報の適切な管理を確保するための措置" en "measures to ensure proper management of customer information, such as not letting the affiliated foreign bank wrongfully obtain information on customers from the foreign bank agency bank"]
def «第三十四条の二の三十三第一項第五号の措置» (w : «第三十四条の二の三十三の事実»)
    («外国銀行代理業務» : Ref «業務») : Prop :=
  «第五十二条の二の所属外国銀行» w.«to第十条の事実» «外国銀行代理業務»
      («第五十二条の二の二_所属外国銀行» w.«to第五十二条の二の二の事実» «外国銀行代理業務») →
    w.«第三十四条の二の三十三_顧客情報の適切な管理を確保するための措置» «外国銀行代理業務» = true

instance (w : «第三十四条の二の三十三の事実») (u : Ref «業務») :
    Decidable («第三十四条の二の三十三第一項第五号の措置» w u) := by
  unfold «第三十四条の二の三十三第一項第五号の措置»; infer_instance

/-- 第六号: 外国銀行代理業務を営む営業所の廃止にあたつては、当該営業所の顧客に係る取引が、所属外国銀行を同一と
する他の外国銀行代理銀行又は他の営業所へ支障なく引き継がれる等、当該営業所の顧客に著しい影響を及ぼさないように
するための措置を講じている。廃止がなければ問わない。 -/
@[provision "34_2_33/1/6", term "外国銀行代理業務を営む営業所の廃止にあたつては、当該営業所の顧客に係る取引が、所属外国銀行を同一とする他の外国銀行代理銀行又は他の営業所へ支障なく引き継がれる等、当該営業所の顧客に著しい影響を及ぼさないようにするための措置" en "on abolition of an office conducting foreign bank agency services, measures so that the office's customers are not significantly affected, such as handing over their transactions without hindrance to another foreign bank agency bank with the same affiliated foreign bank or to another office"]
def «第三十四条の二の三十三第一項第六号の措置» (w : «第三十四条の二の三十三の事実»)
    («外国銀行代理業務» : Ref «業務») : Prop :=
  («第五十二条の二の所属外国銀行» w.«to第十条の事実» «外国銀行代理業務»
      («第五十二条の二の二_所属外国銀行» w.«to第五十二条の二の二の事実» «外国銀行代理業務») ∧
    (w.«第三十四条の二の三十三_廃止する外国銀行代理業務を営む営業所» «外国銀行代理業務»).isEmpty = false) →
    w.«第三十四条の二の三十三_営業所の廃止にあたり顧客に著しい影響を及ぼさないための措置»
      «外国銀行代理業務» = true

instance (w : «第三十四条の二の三十三の事実») (u : Ref «業務») :
    Decidable («第三十四条の二の三十三第一項第六号の措置» w u) := by
  unfold «第三十四条の二の三十三第一項第六号の措置»; infer_instance

/-- 第七号: 外国銀行代理業務に係る所属外国銀行の業務に係る顧客からの苦情を適切かつ迅速に処理するために必要な措置を
講じている。 -/
@[provision "34_2_33/1/7", term "外国銀行代理業務に係る所属外国銀行の業務に係る顧客からの苦情を適切かつ迅速に処理するために必要な措置" en "measures necessary to handle appropriately and promptly complaints from customers of the affiliated foreign bank's business relating to the foreign bank agency services"]
def «第三十四条の二の三十三第一項第七号の措置» (w : «第三十四条の二の三十三の事実»)
    («外国銀行代理業務» : Ref «業務») : Prop :=
  «第五十二条の二の所属外国銀行» w.«to第十条の事実» «外国銀行代理業務»
      («第五十二条の二の二_所属外国銀行» w.«to第五十二条の二の二の事実» «外国銀行代理業務») →
    w.«第三十四条の二の三十三_苦情を適切かつ迅速に処理するために必要な措置» «外国銀行代理業務» = true

instance (w : «第三十四条の二の三十三の事実») (u : Ref «業務») :
    Decidable («第三十四条の二の三十三第一項第七号の措置» w u) := by
  unfold «第三十四条の二の三十三第一項第七号の措置»; infer_instance

/-! ## 第一項 -/

/-- 第一項: 外国銀行代理業務の健全かつ適切な運営を確保するため、次に掲げる措置（第一号〜第七号）をすべて講じている。 -/
@[provision "34_2_33/1", term "次に掲げる措置を講じ" en "takes the following measures", defines «銀行法».«第五十二条の二の七_内閣府令で定める健全化措置»]
def «第三十四条の二の三十三第一項の措置をすべて講じている» (w : «第三十四条の二の三十三の事実»)
    («外国銀行代理業務» : Ref «業務») : Prop :=
  «第三十四条の二の三十三第一項第一号の措置» w «外国銀行代理業務» ∧
  «第三十四条の二の三十三第一項第二号の措置» w «外国銀行代理業務» ∧
  «第三十四条の二の三十三第一項第三号の措置» w «外国銀行代理業務» ∧
  «第三十四条の二の三十三第一項第四号の措置» w «外国銀行代理業務» ∧
  «第三十四条の二の三十三第一項第五号の措置» w «外国銀行代理業務» ∧
  «第三十四条の二の三十三第一項第六号の措置» w «外国銀行代理業務» ∧
  «第三十四条の二の三十三第一項第七号の措置» w «外国銀行代理業務»

instance (w : «第三十四条の二の三十三の事実») (u : Ref «業務») :
    Decidable («第三十四条の二の三十三第一項の措置をすべて講じている» w u) := by
  unfold «第三十四条の二の三十三第一項の措置をすべて講じている»; infer_instance

/-- 第一項: 外国銀行代理銀行は、法第五十二条の二の七の規定により、外国銀行代理業務の健全かつ適切な運営を確保する
ため、次に掲げる措置を講じなければならない。外国銀行代理銀行であるとき、外国銀行代理銀行が負う期限のない継続的な
義務が生ずる（法第五十二条の二の七の義務。特定の者に対して負うものではない。）。 -/
@[provision "34_2_33/1", term "外国銀行代理銀行は、法第五十二条の二の七の規定により、外国銀行代理業務の健全かつ適切な運営を確保するため、次に掲げる措置を講じなければならない" en "a foreign bank agency bank must, pursuant to Article 52-2-7 of the Act, take the following measures to ensure sound and appropriate operation of the foreign bank agency services"]
def «第三十四条の二の三十三第一項_外国銀行代理銀行の措置義務» (w : «第三十四条の二の三十三の事実»)
    («外国銀行代理銀行» : Ref «民法».«人») («外国銀行代理業務» : Ref «業務») :
    Option (Duty «民法».«人» «国家行政組織法».«行政機関») :=
  if «法第五十二条の二の五の外国銀行代理銀行» w.«to第五十二条の二の七の事実».«to第五十二条の二の二の事実» «外国銀行代理銀行»
      «外国銀行代理業務» then
    «第五十二条の二の七_措置義務» w.«to第五十二条の二の七の事実» «外国銀行代理銀行» «外国銀行代理業務»
  else none

/-- 第一項の義務を満たす: 義務が生じていれば、各号の措置をすべて講じている。 -/
@[provision "34_2_33/1"]
def «第三十四条の二の三十三第一項_外国銀行代理銀行の措置義務を満たす» (w : «第三十四条の二の三十三の事実»)
    («外国銀行代理銀行» : Ref «民法».«人») («外国銀行代理業務» : Ref «業務») : Prop :=
  ∀ _d ∈ («第三十四条の二の三十三第一項_外国銀行代理銀行の措置義務» w «外国銀行代理銀行» «外国銀行代理業務»).toList,
    «第三十四条の二の三十三第一項の措置をすべて講じている» w «外国銀行代理業務»

instance (w : «第三十四条の二の三十三の事実») (b : Ref «民法».«人») (u : Ref «業務») :
    Decidable («第三十四条の二の三十三第一項_外国銀行代理銀行の措置義務を満たす» w b u) := by
  unfold «第三十四条の二の三十三第一項_外国銀行代理銀行の措置義務を満たす»; infer_instance

/-- 法第五十二条の二の七: 同条の「内閣府令で定めるところにより措置を講じている」を本条第一項の措置で置き換えて、
外国銀行代理銀行の措置義務を果たしているか（顧客への説明の措置を含む。）を判断する。 -/
@[provision "34_2_33/1", term "法第五十二条の二の七の規定により" en "pursuant to Article 52-2-7 of the Act (fulfilling the duty under that Article with these measures)"]
def «第三十四条の二の三十三第一項_法第五十二条の二の七の措置義務を果たしている»
    (w : «第三十四条の二の三十三の事実») («外国銀行代理銀行» : Ref «民法».«人»)
    («外国銀行代理業務» : Ref «業務») : Prop :=
  «第五十二条の二の七_措置義務を満たす»
    { w.«to第五十二条の二の七の事実» with
      «第五十二条の二の七_内閣府令で定めるその他の健全化措置を講じている» := fun u =>
        decide («第三十四条の二の三十三第一項の措置をすべて講じている» w u) }
    «外国銀行代理銀行» «外国銀行代理業務»

instance (w : «第三十四条の二の三十三の事実») (b : Ref «民法».«人») (u : Ref «業務») :
    Decidable («第三十四条の二の三十三第一項_法第五十二条の二の七の措置義務を果たしている» w b u) := by
  unfold «第三十四条の二の三十三第一項_法第五十二条の二の七の措置義務を果たしている»; infer_instance

end «銀行法施行規則»
