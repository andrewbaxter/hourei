import Horei
import Law.L356AC0000000059.Art2
import Law.L356AC0000000059.Art52_37
import Law.L356AC0000000059.Art52_45

/-! # 銀行法施行規則 第三十四条の三十三（銀行代理業の業務の内容及び方法）

法第五十二条の三十七第二項第二号の「銀行代理業の業務の内容及び方法として内閣府令で定めるもの」
（第一項各号）と、第一項第三号の銀行代理業の実施体制に含むべき体制（第二項）を符号化する。

読み方（関係による符号化。`Horei.Relation`）:

* 規定は許可の申請者（`Ref «民法».«人»`）と、その者が提出した許可申請書（法第五十二条の三十七の実体
  `«銀行代理業の許可申請書»`）を受け取る。業務の内容及び方法を記載した書類はその申請書に添付する一の書類で
  あり、各号の事項・体制が記載されているかは申請書についての事実とする（旧符号化は許可申請の記録と関係者を
  一つの記録にしていた。）。法第五十二条の三十七の `«許可申請書添付第二号_業務の内容及び方法»`（委任事項の
  入力）には本条第一項の判断が `defines` で答え、添付との組合せは同条で判断する。
* 「銀行代理行為」（法第五十二条の四十三）は法第二条第十四項各号に掲げる行為をいい、第二条の
  `«銀行のために行う第十四項各号の行為»` で判断する（法第五十二条の四十三は未符号化）。顧客から財産の交付を
  受ける権限が付与されている契約の締結の代理又は媒介は、申請者についての事実（その一覧）とする。
* 電子計算機を利用して銀行代理業を営むか、兼業業務を営むかは申請者についての事実とする。「兼業業務」
  （銀行代理業及び銀行代理業に付随する業務以外の業務）を営むことは、法第五十二条の三十七第一項第五号の
  「他に業務を営む」（`«銀行代理業のほかに業務を営む»`）場合に限り、そのほかの業務に付随する業務以外のものが
  あるかを問う（旧符号化は営む業務の区分の一覧を受け取り、定義 `«兼業業務»` は区分についての述語であつた。
  同条の事実と矛盾しうる二つ目の問いを避けるため、本符号化では `«兼業業務を営む»` とする。）。
* 第二項の「法第五十二条の四十五各号に掲げる行為…を防止するための体制」は、体制を記載したかを入力とする。
-/

-- lint: allow reference 34_33/2 法第五十二条の四十五各号の行為は防止の対象となる体制の内容を示すだけで、この項の判断は体制を記載したかによる。個々の行為が禁止行為に当たるかは問わない。
-- lint: allow party 34_33/2/2 「当該銀行代理業者」は許可を受けようとする申請者（法第五十二条の三十七）を指し、申請の時点ではまだ銀行代理業者（法第二条第十五項）ではない。誤認防止の体制を記載したかを入力とする。

open Horei «銀行法»

namespace «銀行法施行規則»

instrument "357M50000040010" "357M50000040010_20260930_508M60000002086" "府省令" "銀行法施行規則"

/-! ## 事実 -/

/-- 第三十四条の三十三の判断に必要な、銀行代理業の許可の申請者が営む業務と、許可申請書に添付する業務の内容及び
方法を記載した書類（法第五十二条の三十七第二項第二号）の記載に関する事実。 -/
@[provision "34_33", situation]
structure «第三十四条の三十三の事実» extends «銀行代理業の許可申請の事実», «銀行代理業の事実» where
  /-- 第一項第一号: その申請書に添付した書類に、取り扱う法第二条第十四項各号に規定する契約の種類（預金の種類
  並びに貸付先の種類及び貸付けに係る資金の使途を含む。）を記載したか。 -/
  «取り扱う契約の種類を記載した» : Ref «銀行代理業の許可申請書» → Bool
  /-- 第一項第二号: その申請書に添付した書類に、取り扱う契約の種類ごとに契約の締結の代理又は媒介のいずれを
  行うかの別（代理及び媒介のいずれも行う場合はその旨）を記載したか。 -/
  «契約の種類ごとに代理又は媒介のいずれを行うかの別を記載した» : Ref «銀行代理業の許可申請書» → Bool
  /-- 第一項第三号: その申請書に添付した書類に、銀行代理業の実施体制を記載したか。 -/
  «銀行代理業の実施体制を記載した» : Ref «銀行代理業の許可申請書» → Bool
  /-- 第二項: 実施体制に、法第五十二条の四十五各号に掲げる行為その他銀行代理業を適正かつ確実に営むことに
  つき支障を及ぼす行為を防止するための体制を含めたか。 -/
  «支障を及ぼす行為を防止するための体制を含めた» : Ref «銀行代理業の許可申請書» → Bool
  /-- 第二項第一号: その者に顧客から金銭その他の財産の交付を受ける権限が付与されている契約の締結の代理又は
  媒介（すべてを挙げる。）。 -/
  «顧客から財産の交付を受ける権限が付与されている代理又は媒介» : Ref «民法».«人» → List (Ref «銀行代理行為»)
  /-- 第二項第二号: その者が電気通信回線に接続している電子計算機を利用して銀行代理業を営むか。 -/
  «電気通信回線に接続している電子計算機を利用して銀行代理業を営む» : Ref «民法».«人» → Bool
  /-- 第二項第三号: その者が銀行代理業のほかに営む業務のうちに、銀行代理業に付随する業務以外の業務があるか。
  銀行代理業のほかに業務を営む場合に限つて問う。 -/
  «銀行代理業及び銀行代理業に付随する業務以外の業務を営む» : Ref «民法».«人» → Bool
  /-- 第二項第一号: 実施体制に、交付を受ける財産と自己の固有財産とを分別して管理するための体制を含めたか。
  第一号の場合に限つて問う。 -/
  «交付を受ける財産と固有財産とを分別して管理するための体制を含めた» : Ref «銀行代理業の許可申請書» → Bool
  /-- 第二項第二号: 実施体制に、顧客が当該銀行代理業者と他の者を誤認することを防止するための体制を含めたか。
  第二号の場合に限つて問う。 -/
  «顧客が銀行代理業者と他の者を誤認することを防止するための体制を含めた» : Ref «銀行代理業の許可申請書» → Bool
  /-- 第二項第三号: 実施体制に、銀行代理行為に関して取得した顧客に関する情報の適正な取扱いのための体制を
  含めたか。第三号の場合に限つて問う。 -/
  «銀行代理行為に関して取得した顧客に関する情報の適正な取扱いのための体制を含めた» :
    Ref «銀行代理業の許可申請書» → Bool
attribute [provision "34_33/1/1", term "取り扱う法第二条第十四項各号に規定する契約の種類（預金の種類並びに貸付先の種類及び貸付けに係る資金の使途を含む。）" en "the types of contracts set forth in the items of Article 2, paragraph (14) of the Act that it handles (including the types of deposits, the types of borrowers and the uses of loaned funds)"] «銀行法施行規則».«第三十四条の三十三の事実».«取り扱う契約の種類を記載した»
attribute [provision "34_33/1/2", term "取り扱う法第二条第十四項各号に規定する契約の種類ごとに契約の締結の代理又は媒介のいずれを行うかの別（代理及び媒介のいずれも行う場合はその旨）" en "for each type of contract set forth in the items of Article 2, paragraph (14) of the Act that it handles, whether it acts as agent or intermediary for concluding the contract (or, if both, a statement to that effect)"] «銀行法施行規則».«第三十四条の三十三の事実».«契約の種類ごとに代理又は媒介のいずれを行うかの別を記載した»
attribute [provision "34_33/1/3", term "銀行代理業の実施体制" en "the system for conducting bank agency business"] «銀行法施行規則».«第三十四条の三十三の事実».«銀行代理業の実施体制を記載した»
attribute [provision "34_33/2", term "法第五十二条の四十五各号に掲げる行為その他銀行代理業を適正かつ確実に営むことにつき支障を及ぼす行為を防止するための体制" en "a system for preventing the acts listed in the items of Article 52-45 of the Act and other acts that would hinder the proper and secure conduct of bank agency business"] «銀行法施行規則».«第三十四条の三十三の事実».«支障を及ぼす行為を防止するための体制を含めた»
attribute [provision "34_33/2/1", term "顧客から金銭その他の財産の交付を受ける権限が付与されている" en "is authorized to receive money or other property from customers"] «銀行法施行規則».«第三十四条の三十三の事実».«顧客から財産の交付を受ける権限が付与されている代理又は媒介»
attribute [provision "34_33/2/2", term "電気通信回線に接続している電子計算機を利用して銀行代理業を営む" en "conducts bank agency business using a computer connected to a telecommunications line"] «銀行法施行規則».«第三十四条の三十三の事実».«電気通信回線に接続している電子計算機を利用して銀行代理業を営む»
attribute [provision "34_33/2/3", term "銀行代理業及び銀行代理業に付随する業務以外の業務" en "business other than bank agency business and business incidental to bank agency business"] «銀行法施行規則».«第三十四条の三十三の事実».«銀行代理業及び銀行代理業に付随する業務以外の業務を営む»
attribute [provision "34_33/2/1", term "当該交付を受ける財産と自己の固有財産とを分別して管理するための体制" en "a system for managing the delivered property separately from its own property"] «銀行法施行規則».«第三十四条の三十三の事実».«交付を受ける財産と固有財産とを分別して管理するための体制を含めた»
attribute [provision "34_33/2/2", term "顧客が当該銀行代理業者と他の者を誤認することを防止するための体制" en "a system for preventing customers from mistaking the bank agent for another person"] «銀行法施行規則».«第三十四条の三十三の事実».«顧客が銀行代理業者と他の者を誤認することを防止するための体制を含めた»
attribute [provision "34_33/2/3", term "銀行代理行為に関して取得した顧客に関する情報の適正な取扱いのための体制" en "a system for the proper handling of customer information obtained in connection with bank agency acts"] «銀行法施行規則».«第三十四条の三十三の事実».«銀行代理行為に関して取得した顧客に関する情報の適正な取扱いのための体制を含めた»

/-! ## 用語 -/

/-- 第二項第一号括弧書: 「銀行代理行為」とは、法第五十二条の四十三に規定する銀行代理行為（法第二条
第十四項各号に掲げる行為）をいう。 -/
@[provision "34_33/2/1", term "銀行代理行為（法第五十二条の四十三に規定する銀行代理行為をいう。以下同じ。）" en "bank agency act (meaning a bank agency act prescribed in Article 52-43 of the Act; the same applies below)"]
def «第三十四条の三十三の銀行代理行為» (w : «銀行代理業の事実») (a : Ref «銀行代理行為») : Prop :=
  «銀行のために行う第十四項各号の行為» w a

instance (w : «銀行代理業の事実») (a : Ref «銀行代理行為») :
    Decidable («第三十四条の三十三の銀行代理行為» w a) := by
  unfold «第三十四条の三十三の銀行代理行為»; infer_instance

/-- 第二項第三号括弧書: 「兼業業務」とは、銀行代理業及び銀行代理業に付随する業務以外の業務をいう。その者が
兼業業務を営む（銀行代理業のほかに業務を営み、そのうちに銀行代理業に付随する業務以外のものがある。）。 -/
@[provision "34_33/2/3", term "兼業業務（銀行代理業及び銀行代理業に付随する業務以外の業務をいう。以下この節及び次節において同じ。）を営む" en "conducts concurrent business (meaning business other than bank agency business and business incidental to it; the same applies in this Section and the next)"]
def «兼業業務を営む» (w : «第三十四条の三十三の事実») («申請者» : Ref «民法».«人») : Prop :=
  w.«銀行代理業のほかに業務を営む» «申請者» = true ∧
    w.«銀行代理業及び銀行代理業に付随する業務以外の業務を営む» «申請者» = true

instance (w : «第三十四条の三十三の事実») (p : Ref «民法».«人») : Decidable («兼業業務を営む» w p) := by
  unfold «兼業業務を営む»; infer_instance

/-! ## 第二項 実施体制に含むべき体制 -/

/-- 第二項第一号: 銀行代理行為に関して顧客から金銭その他の財産の交付を受ける権限が付与されている場合。 -/
@[provision "34_33/2/1", term "銀行代理行為（法第五十二条の四十三に規定する銀行代理行為をいう。以下同じ。）に関して顧客から金銭その他の財産の交付を受ける権限が付与されている場合" en "where it is authorized to receive money or other property from customers in connection with bank agency acts"]
def «第三十四条の三十三第二項第一号の場合» (w : «第三十四条の三十三の事実») («申請者» : Ref «民法».«人») : Prop :=
  ∃ a ∈ w.«顧客から財産の交付を受ける権限が付与されている代理又は媒介» «申請者»,
    «第三十四条の三十三の銀行代理行為» w.«to銀行代理業の事実» a

instance (w : «第三十四条の三十三の事実») (p : Ref «民法».«人») :
    Decidable («第三十四条の三十三第二項第一号の場合» w p) := by
  unfold «第三十四条の三十三第二項第一号の場合»; infer_instance

/-- 第二項第一号: 当該交付を受ける財産と自己の固有財産とを分別して管理するための体制を含む。 -/
@[provision "34_33/2/1", term "銀行代理行為（法第五十二条の四十三に規定する銀行代理行為をいう。以下同じ。）に関して顧客から金銭その他の財産の交付を受ける権限が付与されている場合当該交付を受ける財産と自己の固有財産とを分別して管理するための体制" en "where authorized to receive property from customers in connection with bank agency acts: a system for managing the delivered property separately from its own property"]
def «第三十四条の三十三第二項第一号の体制» (w : «第三十四条の三十三の事実») («申請者» : Ref «民法».«人»)
    («申請書» : Ref «銀行代理業の許可申請書») : Prop :=
  «第三十四条の三十三第二項第一号の場合» w «申請者» →
    w.«交付を受ける財産と固有財産とを分別して管理するための体制を含めた» «申請書» = true

instance (w : «第三十四条の三十三の事実») (p : Ref «民法».«人») (a : Ref «銀行代理業の許可申請書») :
    Decidable («第三十四条の三十三第二項第一号の体制» w p a) := by
  unfold «第三十四条の三十三第二項第一号の体制»; infer_instance

/-- 第二項第二号: 電気通信回線に接続している電子計算機を利用して銀行代理業を営む場合は、顧客が当該銀行
代理業者と他の者を誤認することを防止するための体制を含む。 -/
@[provision "34_33/2/2", term "電気通信回線に接続している電子計算機を利用して銀行代理業を営む場合顧客が当該銀行代理業者と他の者を誤認することを防止するための体制" en "where conducting bank agency business using a computer connected to a telecommunications line: a system for preventing customers from mistaking the bank agent for another person"]
def «第三十四条の三十三第二項第二号の体制» (w : «第三十四条の三十三の事実») («申請者» : Ref «民法».«人»)
    («申請書» : Ref «銀行代理業の許可申請書») : Prop :=
  w.«電気通信回線に接続している電子計算機を利用して銀行代理業を営む» «申請者» = true →
    w.«顧客が銀行代理業者と他の者を誤認することを防止するための体制を含めた» «申請書» = true

instance (w : «第三十四条の三十三の事実») (p : Ref «民法».«人») (a : Ref «銀行代理業の許可申請書») :
    Decidable («第三十四条の三十三第二項第二号の体制» w p a) := by
  unfold «第三十四条の三十三第二項第二号の体制»; infer_instance

/-- 第二項第三号: 兼業業務を営む場合は、銀行代理行為に関して取得した顧客に関する情報の適正な取扱いの
ための体制を含む。 -/
@[provision "34_33/2/3", term "兼業業務（銀行代理業及び銀行代理業に付随する業務以外の業務をいう。以下この節及び次節において同じ。）を営む場合銀行代理行為に関して取得した顧客に関する情報の適正な取扱いのための体制"
    en "where conducting concurrent business: a system for the proper handling of customer information obtained in connection with bank agency acts"]
def «第三十四条の三十三第二項第三号の体制» (w : «第三十四条の三十三の事実») («申請者» : Ref «民法».«人»)
    («申請書» : Ref «銀行代理業の許可申請書») : Prop :=
  «兼業業務を営む» w «申請者» →
    w.«銀行代理行為に関して取得した顧客に関する情報の適正な取扱いのための体制を含めた» «申請書» = true

instance (w : «第三十四条の三十三の事実») (p : Ref «民法».«人») (a : Ref «銀行代理業の許可申請書») :
    Decidable («第三十四条の三十三第二項第三号の体制» w p a) := by
  unfold «第三十四条の三十三第二項第三号の体制»; infer_instance

/-- 第二項: 前項第三号に規定する銀行代理業の実施体制には、法第五十二条の四十五各号に掲げる行為その他
銀行代理業を適正かつ確実に営むことにつき支障を及ぼす行為を防止するための体制のほか、次の各号に掲げる
場合の区分に応じ、当該各号に掲げる体制を含むものとする。 -/
@[provision "34_33/2", term "前項第三号に規定する銀行代理業の実施体制には、法第五十二条の四十五各号に掲げる行為その他銀行代理業を適正かつ確実に営むことにつき支障を及ぼす行為を防止するための体制のほか、次の各号に掲げる場合の区分に応じ、当該各号に掲げる体制を含むものとする" en "the bank agency implementation system set forth in item (iii) of the preceding paragraph includes, besides a system for preventing the acts listed in the items of Article 52-45 of the Act and other acts hindering the proper and secure conduct of bank agency business, the systems listed in the following items according to the cases listed there"]
def «第三十四条の三十三第二項の体制を含む» (w : «第三十四条の三十三の事実») («申請者» : Ref «民法».«人»)
    («申請書» : Ref «銀行代理業の許可申請書») : Prop :=
  w.«支障を及ぼす行為を防止するための体制を含めた» «申請書» = true ∧
  «第三十四条の三十三第二項第一号の体制» w «申請者» «申請書» ∧
  «第三十四条の三十三第二項第二号の体制» w «申請者» «申請書» ∧
  «第三十四条の三十三第二項第三号の体制» w «申請者» «申請書»

instance (w : «第三十四条の三十三の事実») (p : Ref «民法».«人») (a : Ref «銀行代理業の許可申請書») :
    Decidable («第三十四条の三十三第二項の体制を含む» w p a) := by
  unfold «第三十四条の三十三第二項の体制を含む»; infer_instance

/-! ## 第一項 業務の内容及び方法 -/

/-- 第一項: 法第五十二条の三十七第二項第二号に規定する内閣府令で定めるもの（銀行代理業の業務の内容及び
方法）は、次に掲げるものとする。申請書に添付した書類に各号の事項がすべて記載され、第三号の実施体制は
第二項の体制を含む。 -/
@[provision "34_33/1", term "法第五十二条の三十七第二項第二号に規定する内閣府令で定めるものは、次に掲げるものとする" en "what is specified by Cabinet Office Order as provided in Article 52-37, paragraph (2), item (ii) of the Act is the following",
  defines «銀行法».«許可申請書添付第二号_業務の内容及び方法»]
def «法第五十二条の三十七第二項第二号の内閣府令で定めるものを記載している» (w : «第三十四条の三十三の事実»)
    («申請者» : Ref «民法».«人») («申請書» : Ref «銀行代理業の許可申請書») : Prop :=
  w.«取り扱う契約の種類を記載した» «申請書» = true ∧
  w.«契約の種類ごとに代理又は媒介のいずれを行うかの別を記載した» «申請書» = true ∧
  w.«銀行代理業の実施体制を記載した» «申請書» = true ∧
  «第三十四条の三十三第二項の体制を含む» w «申請者» «申請書»

instance (w : «第三十四条の三十三の事実») (p : Ref «民法».«人») (a : Ref «銀行代理業の許可申請書») :
    Decidable («法第五十二条の三十七第二項第二号の内閣府令で定めるものを記載している» w p a) := by
  unfold «法第五十二条の三十七第二項第二号の内閣府令で定めるものを記載している»; infer_instance

end «銀行法施行規則»
