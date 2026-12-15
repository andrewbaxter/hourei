import Horei
import Law.L356AC0000000059.Art2

/-! # 銀行法 第五十二条の六十の二十六（認定電子決済等取扱事業者協会の業務）

認定電子決済等取扱事業者協会は第一号から第八号までの業務を行うものとする。各号の業務を
行う義務を、協会である限り存続する義務（`Deadline.continuing`）として号ごとに符号化し、
各号の業務を行つているかは判断に委ねられるので入力とする。協会であるかは第二条第二十項の
`«認定電子決済等取扱事業者協会»` で判断する。

「会員」は第五十二条の六十の二十五（未符号化）が定義する語（電子決済等取扱業者である
社員）であり、ここでは各号の業務の内容の一部として文書に記すにとどめる。業務の内容が
適切かどうかを個々の会員について問う規定ではない。 -/

open Horei

namespace «銀行法»

instrument "356AC0000000059" "356AC0000000059_20260812_508AC0000000064" "法律" "銀行法"

/-! ## 第五十二条の六十の二十六（認定電子決済等取扱事業者協会の業務） -/

/-- 第五十二条の六十の二十六の判断に必要な、ある主体（協会）とその業務の実施の状況に関する事実。 -/
@[provision "52_60_26/1"]
structure «認定電子決済等取扱事業者協会の業務の状況» where
  /-- 業務を行うべき者（認定電子決済等取扱事業者協会であるかを第二条第二十項で判断する。）。 -/
  «協会» : «主体»
  /-- 第一号: 会員が電子決済等取扱業を営むに当たり、この法律その他の法令の規定及び第三号の規則を遵守させるための会員に対する指導、勧告その他の業務を行つているか（判断に委ねられる。）。 -/
  «第一号の業務を行つている» : Bool
  /-- 第二号: 会員の営む電子決済等取扱業に関し、契約の内容の適正化その他電子決済等取扱業の顧客の利益の保護を図るために必要な指導、勧告その他の業務を行つているか（判断に委ねられる。）。 -/
  «第二号の業務を行つている» : Bool
  /-- 第三号: 会員の営む電子決済等取扱業の適正化並びにその取り扱う情報の適正な取扱い及び安全管理のために必要な規則の制定を行つているか（判断に委ねられる。）。 -/
  «第三号の業務を行つている» : Bool
  /-- 第四号: 会員のこの法律若しくはこの法律に基づく命令若しくはこれらに基づく処分又は前号の規則の遵守の状況の調査を行つているか（判断に委ねられる。）。 -/
  «第四号の業務を行つている» : Bool
  /-- 第五号: 電子決済等取扱業の顧客の利益を保護するために必要な情報の収集、整理及び提供を行つているか（判断に委ねられる。）。 -/
  «第五号の業務を行つている» : Bool
  /-- 第六号: 会員の営む電子決済等取扱業に関する顧客からの苦情の処理を行つているか（判断に委ねられる。）。 -/
  «第六号の業務を行つている» : Bool
  /-- 第七号: 電子決済等取扱業の顧客に対する広報を行つているか（判断に委ねられる。）。 -/
  «第七号の業務を行つている» : Bool
  /-- 第八号: 前各号に掲げるもののほか、電子決済等取扱業の健全な発展及び電子決済等取扱業の顧客の保護に資する業務を行つているか（判断に委ねられる。）。 -/
  «第八号の業務を行つている» : Bool
  deriving Repr, DecidableEq
attribute [provision "52_60_26/1/1", term "法令等の遵守のための指導、勧告その他の業務を行つている" paraphrase "遵守させるための会員に対する指導、勧告その他の業務" en "conducts guidance, recommendations and other services to members for compliance with laws and regulations and its rules"] «銀行法».«認定電子決済等取扱事業者協会の業務の状況».«第一号の業務を行つている»
attribute [provision "52_60_26/1/2", term "顧客の利益の保護を図るために必要な指導、勧告その他の業務を行つている" paraphrase "顧客の利益の保護を図るために必要な指導、勧告その他の業務" en "conducts guidance, recommendations and other services necessary for protecting customers' interests"] «銀行法».«認定電子決済等取扱事業者協会の業務の状況».«第二号の業務を行つている»
attribute [provision "52_60_26/1/3", term "必要な規則の制定を行つている" paraphrase "安全管理のために必要な規則の制定" en "establishes rules necessary for the proper conduct of members' business and the proper handling and security management of information"] «銀行法».«認定電子決済等取扱事業者協会の業務の状況».«第三号の業務を行つている»
attribute [provision "52_60_26/1/4", term "遵守の状況の調査を行つている" paraphrase "前号の規則の遵守の状況の調査" en "investigates members' compliance with laws, dispositions and its rules"] «銀行法».«認定電子決済等取扱事業者協会の業務の状況».«第四号の業務を行つている»
attribute [provision "52_60_26/1/5", term "情報の収集、整理及び提供を行つている" paraphrase "情報の収集、整理及び提供" en "collects, organizes and provides information necessary to protect customers' interests"] «銀行法».«認定電子決済等取扱事業者協会の業務の状況».«第五号の業務を行つている»
attribute [provision "52_60_26/1/6", term "顧客からの苦情の処理を行つている" paraphrase "顧客からの苦情の処理" en "handles complaints from customers concerning members' business"] «銀行法».«認定電子決済等取扱事業者協会の業務の状況».«第六号の業務を行つている»
attribute [provision "52_60_26/1/7", term "顧客に対する広報を行つている" paraphrase "電子決済等取扱業の顧客に対する広報" en "conducts public relations for customers"] «銀行法».«認定電子決済等取扱事業者協会の業務の状況».«第七号の業務を行つている»
attribute [provision "52_60_26/1/8", term "顧客の保護に資する業務を行つている" paraphrase "健全な発展及び電子決済等取扱業の顧客の保護に資する業務" en "conducts other services contributing to the sound development of the business and the protection of customers"] «銀行法».«認定電子決済等取扱事業者協会の業務の状況».«第八号の業務を行つている»

/-- 第一号: 認定電子決済等取扱事業者協会は、会員が電子決済等取扱業を営むに当たり、この法律その他の法令の規定及び第三号の規則を遵守させるための会員に対する指導、勧告その他の業務を行うものとする。協会である限り
存続する義務。 -/
@[provision "52_60_26/1/1", term "遵守させるための会員に対する指導、勧告その他の業務" en "guidance, recommendations and other services to members for compliance with laws and regulations"]
def «第一号_法令等の遵守のための指導勧告等を行う義務» (x : «認定電子決済等取扱事業者協会の業務の状況») : Option Deadline :=
  if «認定電子決済等取扱事業者協会» x.«協会» then some .continuing else none

/-- 第一号の業務を行う義務を満たす（義務がないとき、又は業務を行つているとき）。 -/
@[provision "52_60_26/1/1"]
def «第一号_法令等の遵守のための指導勧告等を行う義務を満たす» (x : «認定電子決済等取扱事業者協会の業務の状況») : Prop :=
  ∀ _d ∈ («第一号_法令等の遵守のための指導勧告等を行う義務» x).toList,
    x.«第一号の業務を行つている» = true

instance (x : «認定電子決済等取扱事業者協会の業務の状況») : Decidable («第一号_法令等の遵守のための指導勧告等を行う義務を満たす» x) := by
  unfold «第一号_法令等の遵守のための指導勧告等を行う義務を満たす»; infer_instance

/-- 第二号: 認定電子決済等取扱事業者協会は、会員の営む電子決済等取扱業に関し、契約の内容の適正化その他電子決済等取扱業の顧客の利益の保護を図るために必要な指導、勧告その他の業務を行うものとする。協会である限り
存続する義務。 -/
@[provision "52_60_26/1/2", term "顧客の利益の保護を図るために必要な指導、勧告その他の業務" en "guidance, recommendations and other services necessary for protecting customers' interests"]
def «第二号_顧客の利益の保護のための指導勧告等を行う義務» (x : «認定電子決済等取扱事業者協会の業務の状況») : Option Deadline :=
  if «認定電子決済等取扱事業者協会» x.«協会» then some .continuing else none

/-- 第二号の業務を行う義務を満たす（義務がないとき、又は業務を行つているとき）。 -/
@[provision "52_60_26/1/2"]
def «第二号_顧客の利益の保護のための指導勧告等を行う義務を満たす» (x : «認定電子決済等取扱事業者協会の業務の状況») : Prop :=
  ∀ _d ∈ («第二号_顧客の利益の保護のための指導勧告等を行う義務» x).toList,
    x.«第二号の業務を行つている» = true

instance (x : «認定電子決済等取扱事業者協会の業務の状況») : Decidable («第二号_顧客の利益の保護のための指導勧告等を行う義務を満たす» x) := by
  unfold «第二号_顧客の利益の保護のための指導勧告等を行う義務を満たす»; infer_instance

/-- 第三号: 認定電子決済等取扱事業者協会は、会員の営む電子決済等取扱業の適正化並びにその取り扱う情報の適正な取扱い及び安全管理のために必要な規則の制定を行うものとする。協会である限り
存続する義務。 -/
@[provision "52_60_26/1/3", term "規則の制定" context "認定電子決済等取扱事業者協会の業務"
    en "certified association's duty (item 3) under Article 52-60-26"]
def «第三号_規則の制定を行う義務» (x : «認定電子決済等取扱事業者協会の業務の状況») : Option Deadline :=
  if «認定電子決済等取扱事業者協会» x.«協会» then some .continuing else none

/-- 第三号の業務を行う義務を満たす（義務がないとき、又は業務を行つているとき）。 -/
@[provision "52_60_26/1/3"]
def «第三号_規則の制定を行う義務を満たす» (x : «認定電子決済等取扱事業者協会の業務の状況») : Prop :=
  ∀ _d ∈ («第三号_規則の制定を行う義務» x).toList,
    x.«第三号の業務を行つている» = true

instance (x : «認定電子決済等取扱事業者協会の業務の状況») : Decidable («第三号_規則の制定を行う義務を満たす» x) := by
  unfold «第三号_規則の制定を行う義務を満たす»; infer_instance

/-- 第四号: 認定電子決済等取扱事業者協会は、会員のこの法律若しくはこの法律に基づく命令若しくはこれらに基づく処分又は前号の規則の遵守の状況の調査を行うものとする。協会である限り
存続する義務。 -/
@[provision "52_60_26/1/4", term "遵守の状況の調査" context "認定電子決済等取扱事業者協会の業務"
    en "certified association's duty (item 4) under Article 52-60-26"]
def «第四号_遵守の状況の調査を行う義務» (x : «認定電子決済等取扱事業者協会の業務の状況») : Option Deadline :=
  if «認定電子決済等取扱事業者協会» x.«協会» then some .continuing else none

/-- 第四号の業務を行う義務を満たす（義務がないとき、又は業務を行つているとき）。 -/
@[provision "52_60_26/1/4"]
def «第四号_遵守の状況の調査を行う義務を満たす» (x : «認定電子決済等取扱事業者協会の業務の状況») : Prop :=
  ∀ _d ∈ («第四号_遵守の状況の調査を行う義務» x).toList,
    x.«第四号の業務を行つている» = true

instance (x : «認定電子決済等取扱事業者協会の業務の状況») : Decidable («第四号_遵守の状況の調査を行う義務を満たす» x) := by
  unfold «第四号_遵守の状況の調査を行う義務を満たす»; infer_instance

/-- 第五号: 認定電子決済等取扱事業者協会は、電子決済等取扱業の顧客の利益を保護するために必要な情報の収集、整理及び提供を行うものとする。協会である限り
存続する義務。 -/
@[provision "52_60_26/1/5", term "情報の収集、整理及び提供" en "collection, organization and provision of information"]
def «第五号_情報の収集整理及び提供を行う義務» (x : «認定電子決済等取扱事業者協会の業務の状況») : Option Deadline :=
  if «認定電子決済等取扱事業者協会» x.«協会» then some .continuing else none

/-- 第五号の業務を行う義務を満たす（義務がないとき、又は業務を行つているとき）。 -/
@[provision "52_60_26/1/5"]
def «第五号_情報の収集整理及び提供を行う義務を満たす» (x : «認定電子決済等取扱事業者協会の業務の状況») : Prop :=
  ∀ _d ∈ («第五号_情報の収集整理及び提供を行う義務» x).toList,
    x.«第五号の業務を行つている» = true

instance (x : «認定電子決済等取扱事業者協会の業務の状況») : Decidable («第五号_情報の収集整理及び提供を行う義務を満たす» x) := by
  unfold «第五号_情報の収集整理及び提供を行う義務を満たす»; infer_instance

/-- 第六号: 認定電子決済等取扱事業者協会は、会員の営む電子決済等取扱業に関する顧客からの苦情の処理を行うものとする。協会である限り
存続する義務。 -/
@[provision "52_60_26/1/6", term "苦情の処理" context "認定電子決済等取扱事業者協会の業務"
    en "certified association's duty (item 6) under Article 52-60-26"]
def «第六号_苦情の処理を行う義務» (x : «認定電子決済等取扱事業者協会の業務の状況») : Option Deadline :=
  if «認定電子決済等取扱事業者協会» x.«協会» then some .continuing else none

/-- 第六号の業務を行う義務を満たす（義務がないとき、又は業務を行つているとき）。 -/
@[provision "52_60_26/1/6"]
def «第六号_苦情の処理を行う義務を満たす» (x : «認定電子決済等取扱事業者協会の業務の状況») : Prop :=
  ∀ _d ∈ («第六号_苦情の処理を行う義務» x).toList,
    x.«第六号の業務を行つている» = true

instance (x : «認定電子決済等取扱事業者協会の業務の状況») : Decidable («第六号_苦情の処理を行う義務を満たす» x) := by
  unfold «第六号_苦情の処理を行う義務を満たす»; infer_instance

/-- 第七号: 認定電子決済等取扱事業者協会は、電子決済等取扱業の顧客に対する広報を行うものとする。協会である限り
存続する義務。 -/
@[provision "52_60_26/1/7", term "顧客に対する広報" context "認定電子決済等取扱事業者協会の業務"
    en "certified association's duty (item 7) under Article 52-60-26"]
def «第七号_顧客に対する広報を行う義務» (x : «認定電子決済等取扱事業者協会の業務の状況») : Option Deadline :=
  if «認定電子決済等取扱事業者協会» x.«協会» then some .continuing else none

/-- 第七号の業務を行う義務を満たす（義務がないとき、又は業務を行つているとき）。 -/
@[provision "52_60_26/1/7"]
def «第七号_顧客に対する広報を行う義務を満たす» (x : «認定電子決済等取扱事業者協会の業務の状況») : Prop :=
  ∀ _d ∈ («第七号_顧客に対する広報を行う義務» x).toList,
    x.«第七号の業務を行つている» = true

instance (x : «認定電子決済等取扱事業者協会の業務の状況») : Decidable («第七号_顧客に対する広報を行う義務を満たす» x) := by
  unfold «第七号_顧客に対する広報を行う義務を満たす»; infer_instance

/-- 第八号: 認定電子決済等取扱事業者協会は、前各号に掲げるもののほか、電子決済等取扱業の健全な発展及び電子決済等取扱業の顧客の保護に資する業務を行うものとする。協会である限り
存続する義務。 -/
@[provision "52_60_26/1/8", term "電子決済等取扱業の健全な発展及び電子決済等取扱業の顧客の保護に資する業務" en "services contributing to the sound development of electronic payment handling services and the protection of their customers"]
def «第八号_健全な発展及び顧客の保護に資する業務を行う義務» (x : «認定電子決済等取扱事業者協会の業務の状況») : Option Deadline :=
  if «認定電子決済等取扱事業者協会» x.«協会» then some .continuing else none

/-- 第八号の業務を行う義務を満たす（義務がないとき、又は業務を行つているとき）。 -/
@[provision "52_60_26/1/8"]
def «第八号_健全な発展及び顧客の保護に資する業務を行う義務を満たす» (x : «認定電子決済等取扱事業者協会の業務の状況») : Prop :=
  ∀ _d ∈ («第八号_健全な発展及び顧客の保護に資する業務を行う義務» x).toList,
    x.«第八号の業務を行つている» = true

instance (x : «認定電子決済等取扱事業者協会の業務の状況») : Decidable («第八号_健全な発展及び顧客の保護に資する業務を行う義務を満たす» x) := by
  unfold «第八号_健全な発展及び顧客の保護に資する業務を行う義務を満たす»; infer_instance

/-- 第一項: 認定電子決済等取扱事業者協会は、次に掲げる業務（第一号〜第八号）を行うものとする。
そのすべてを満たす。 -/
@[provision "52_60_26/1", term "認定電子決済等取扱事業者協会の業務" paraphrase "次に掲げる業務を行うものとする" en "services of a certified association of electronic payment handling service providers"]
def «認定電子決済等取扱事業者協会の業務を行う義務を満たす» (x : «認定電子決済等取扱事業者協会の業務の状況») : Prop :=
  «第一号_法令等の遵守のための指導勧告等を行う義務を満たす» x ∧
  «第二号_顧客の利益の保護のための指導勧告等を行う義務を満たす» x ∧
  «第三号_規則の制定を行う義務を満たす» x ∧
  «第四号_遵守の状況の調査を行う義務を満たす» x ∧
  «第五号_情報の収集整理及び提供を行う義務を満たす» x ∧
  «第六号_苦情の処理を行う義務を満たす» x ∧
  «第七号_顧客に対する広報を行う義務を満たす» x ∧
  «第八号_健全な発展及び顧客の保護に資する業務を行う義務を満たす» x

instance (x : «認定電子決済等取扱事業者協会の業務の状況») : Decidable («認定電子決済等取扱事業者協会の業務を行う義務を満たす» x) := by
  unfold «認定電子決済等取扱事業者協会の業務を行う義務を満たす»; infer_instance

end «銀行法»
