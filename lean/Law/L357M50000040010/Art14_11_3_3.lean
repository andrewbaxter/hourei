import Horei
import Law.L323AC0000000120.Organs
import Law.L356AC0000000059.Art2
import Law.L356AC0000000059.Art13_3_2
import Law.L357M50000040010.Art14_11_3_2

/-! # 銀行法施行規則 第十四条の十一の三の三（顧客の利益が不当に害されることのないよう必要な措置）

法第十三条の三の二第一項の「内閣府令で定めるところにより」講ずべき措置（第一項各号）、記録の保存期間
（第二項）及び「対象取引」の定義（第三項）を符号化する。

読み方（関係による符号化。`Horei.Relation`）:

* 銀行、銀行代理業者、所属銀行、親金融機関等（法第十三条の三の二第二項）・子金融機関等（同条第三項）は人
  （`Ref «民法».«人»`）についての定義であり、法第十三条の三の二の状況 `«第十三条の三の二の事実»` で判断する。
  本条の状況 `«第十四条の十一の三の三の事実»` はそれと、銀行関連業務（第十四条の十一の三の二）の判断に要する
  法第十二条の状況 `«第十二条の他業禁止の事実»` を拡張する。
* 取引は法第十三条の三の二の実体 `«第十三条の三の二の取引»` であり、取引を行う者、顧客の利益が害されるおそれの
  ある業務を行う者は同条の事実による。当該銀行について問題となる取引は同条の
  `«第十三条の三の二の当該銀行に係る取引»` が挙げる（参照符号化の「取引の一覧」に当たる。）。顧客に係る業務は
  法第二条第二十五項の実体 `«業務»` で、銀行関連業務であるかを第十四条の十一の三の二の `«銀行関連業務»` で
  判断する。本条が新たに問う取引の事実（業務、不当に害されるおそれ、特定、講じた方法、記録）は取引について問う。
* 第一項第四号の記録は実体 `«第十四条の十一の三の三の記録»` とし、「その作成の日から五年間保存」したかをその
  事実とする（参照符号化では取引の中の記録の値であつた。）。取引ごとの記録は挙げたものがすべてである。
* 銀行ごとの体制の整備・方針の策定・概要の公表は銀行の事実とする。
* 参照符号化の番号による関係者の対応（`«主体»` の番号）は、人を直接指す事実となつた。義務を負う「銀行」は、
  規定が受け取る人が法第二条の銀行であることとなる。
* 「不当に害されるおそれ」「適切な方法」「適正に確保」は判断を要する事項（`status "open"`）の入力とする。
* 第一項の措置を講ずる義務、第二項の保存の義務は銀行が負い、特定の者に対して負うものではなく、期限の定めが
  ないので `.continuing` とする（参照符号化は期限だけを返していた。）。第一項の措置の内容
  （`«第十四条の十一の三の三第一項の措置を講じている»`）は法第十三条の三の二第一項の措置の一部（`defines part`）
  に答える。
* 第一項第二号の方法は「次に掲げる方法その他の方法」で、イからニまでの方法はその列挙の構成子とする。いずれの
  方法でもよいので、方法を講じたかは講じた方法が挙げられているかで判断する。
-/


open Horei «銀行法»

namespace «銀行法施行規則»

instrument "357M50000040010" "357M50000040010_20260930_508M60000002086" "府省令" "銀行法施行規則"

/-! ## 実体と事実 -/

/-- 第一項第二号: 顧客の保護を適正に確保するための方法の別。 -/
@[provision "14_11_3_3/1/2", term "次に掲げる方法その他の方法" en "the following methods and other methods"]
inductive «第十四条の十一の三の三の保護の方法» where
  /-- イ: 対象取引を行う部門と当該顧客との取引を行う部門を分離する方法。 -/
  | «部門を分離する方法»
  /-- ロ: 対象取引又は当該顧客との取引の条件又は方法を変更する方法。 -/
  | «取引の条件又は方法を変更する方法»
  /-- ハ: 対象取引又は当該顧客との取引を中止する方法。 -/
  | «取引を中止する方法»
  /-- ニ: 対象取引に伴い当該顧客の利益が不当に害されるおそれがあることについて、当該顧客に適切に開示する方法。 -/
  | «顧客に適切に開示する方法»
  /-- その他の方法。 -/
  | «その他の方法»
  deriving Repr, DecidableEq
attribute [provision "14_11_3_3/1/2/1", term "対象取引を行う部門と当該顧客との取引を行う部門を分離する方法" en "method of separating the division conducting covered transactions from the division conducting transactions with the customer"] «銀行法施行規則».«第十四条の十一の三の三の保護の方法».«部門を分離する方法»
attribute [provision "14_11_3_3/1/2/2", term "対象取引又は当該顧客との取引の条件又は方法を変更する方法" en "method of changing the terms or manner of the covered transaction or of the transaction with the customer"] «銀行法施行規則».«第十四条の十一の三の三の保護の方法».«取引の条件又は方法を変更する方法»
attribute [provision "14_11_3_3/1/2/3", term "対象取引又は当該顧客との取引を中止する方法" en "method of discontinuing the covered transaction or the transaction with the customer"] «銀行法施行規則».«第十四条の十一の三の三の保護の方法».«取引を中止する方法»
attribute [provision "14_11_3_3/1/2/4", term "対象取引に伴い、当該顧客の利益が不当に害されるおそれがあることについて、当該顧客に適切に開示する方法" en "method of appropriately disclosing to the customer that the customer's interests risk being unjustly harmed by the covered transaction"] «銀行法施行規則».«第十四条の十一の三の三の保護の方法».«顧客に適切に開示する方法»
attribute [provision "14_11_3_3/1/2", term "その他の方法" en "other methods"] «銀行法施行規則».«第十四条の十一の三の三の保護の方法».«その他の方法»

/-- 第一項第四号・第二項: 保存すべき記録（対象取引の特定に係る記録又は顧客の保護を適正に確保するための措置に
係る記録）の一。 -/
@[provision "14_11_3_3/2", term "前項第四号に規定する記録" en "records prescribed in item 4 of the preceding paragraph", entity]
structure «第十四条の十一の三の三の記録» where
  deriving Repr, DecidableEq

/-- 第十四条の十一の三の三の判断に必要な、銀行、その取引と記録に関する事実。法第十三条の三の二の事実
（関係者、親金融機関等・子金融機関等、取引）と、銀行関連業務の判断に要する法第十二条の事実を拡張する。 -/
@[provision "14_11_3_3", situation]
structure «第十四条の十一の三の三の事実» extends «第十三条の三の二の事実», «第十二条の他業禁止の事実» where
  /-- 第三項: 当該取引に伴い利益が害されるおそれのある顧客に係る業務（銀行関連業務であるかを問う。）。 -/
  «第十四条の十一の三の三_顧客に係る業務» : Ref «第十三条の三の二の取引» → Ref «銀行法».«業務»
  /-- 第三項: 当該取引に伴い、当該業務に係る顧客の利益が不当に害されるおそれがあるか（判断を要する事項）。 -/
  «第十四条の十一の三の三_顧客の利益が不当に害されるおそれがある» : Ref «第十三条の三の二の取引» → Bool
  /-- 第一項第四号イ: 第一号の体制の下で、当該取引について対象取引の特定を実施したか。 -/
  «第十四条の十一の三の三_第一号の体制の下で特定した» : Ref «第十三条の三の二の取引» → Bool
  /-- 第一項第二号: 第二号の体制の下で、当該顧客の保護を適正に確保するために当該取引について講じた方法。 -/
  «第十四条の十一の三の三_講じた保護の方法» :
    Ref «第十三条の三の二の取引» → List «第十四条の十一の三の三の保護の方法»
  /-- 第一項第四号イ: 当該取引について作成した、対象取引の特定に係る記録（挙げたものがすべてである。）。 -/
  «第十四条の十一の三の三_特定に係る記録» :
    Ref «第十三条の三の二の取引» → List (Ref «第十四条の十一の三の三の記録»)
  /-- 第一項第四号ロ: 当該取引について作成した、顧客の保護を適正に確保するための措置に係る記録（挙げたものが
  すべてである。）。 -/
  «第十四条の十一の三の三_保護の措置に係る記録» :
    Ref «第十三条の三の二の取引» → List (Ref «第十四条の十一の三の三の記録»)
  /-- 第二項: 記録を、その作成の日から五年間保存したか（現に保存していて五年を経過していないものを含む。）。 -/
  «第十四条の十一の三の三_作成の日から五年間保存した» : Ref «第十四条の十一の三の三の記録» → Bool
  /-- 第一項第一号: その銀行が対象取引を適切な方法により特定するための体制を整備しているか（判断を要する事項）。 -/
  «第十四条の十一の三の三_対象取引を適切な方法により特定するための体制を整備している» :
    Ref «民法».«人» → Bool
  /-- 第一項第二号: その銀行が当該顧客の保護を適正に確保するための体制を整備しているか（判断を要する事項）。 -/
  «第十四条の十一の三の三_顧客の保護を適正に確保するための体制を整備している» : Ref «民法».«人» → Bool
  /-- 第一項第三号: その銀行が前二号に掲げる措置の実施の方針を策定しているか。 -/
  «第十四条の十一の三の三_措置の実施の方針を策定している» : Ref «民法».«人» → Bool
  /-- 第一項第三号: その銀行が方針の概要を適切な方法により公表しているか（判断を要する事項）。 -/
  «第十四条の十一の三の三_方針の概要を適切な方法により公表している» : Ref «民法».«人» → Bool
attribute [provision "14_11_3_3/3", term "銀行関連業務に係る顧客の利益が不当に害されるおそれがある" en "the bank-related business whose customers' interests risk being unjustly harmed"] «銀行法施行規則».«第十四条の十一の三の三の事実».«第十四条の十一の三の三_顧客に係る業務»
attribute [provision "14_11_3_3/3", term "顧客の利益が不当に害されるおそれがある" en "customers' interests risk being unjustly harmed"] «銀行法施行規則».«第十四条の十一の三の三の事実».«第十四条の十一の三の三_顧客の利益が不当に害されるおそれがある»
attribute [provision "14_11_3_3/1/4/1", term "第一号の体制の下で実施した対象取引の特定" en "identification of covered transactions carried out under the system in item 1"] «銀行法施行規則».«第十四条の十一の三の三の事実».«第十四条の十一の三の三_第一号の体制の下で特定した»
attribute [provision "14_11_3_3/1/2", term "次に掲げる方法その他の方法" en "the following methods and other methods (taken for the transaction)"] «銀行法施行規則».«第十四条の十一の三の三の事実».«第十四条の十一の三の三_講じた保護の方法»
attribute [provision "14_11_3_3/1/4/1", term "第一号の体制の下で実施した対象取引の特定に係る記録" en "records of the identification of covered transactions carried out under the system in item 1"] «銀行法施行規則».«第十四条の十一の三の三の事実».«第十四条の十一の三の三_特定に係る記録»
attribute [provision "14_11_3_3/1/4/2", term "第二号の体制の下で実施した顧客の保護を適正に確保するための措置に係る記録" en "records of the measures to properly ensure the protection of customers carried out under the system in item 2"] «銀行法施行規則».«第十四条の十一の三の三の事実».«第十四条の十一の三の三_保護の措置に係る記録»
attribute [provision "14_11_3_3/2", term "その作成の日から五年間保存" en "retained for five years from the date of its creation"] «銀行法施行規則».«第十四条の十一の三の三の事実».«第十四条の十一の三の三_作成の日から五年間保存した»
attribute [provision "14_11_3_3/1/1", term "対象取引を適切な方法により特定するための体制" en "system for identifying covered transactions by appropriate methods"] «銀行法施行規則».«第十四条の十一の三の三の事実».«第十四条の十一の三の三_対象取引を適切な方法により特定するための体制を整備している»
attribute [provision "14_11_3_3/1/2", term "当該顧客の保護を適正に確保するための体制" en "system for properly ensuring the protection of the customers"] «銀行法施行規則».«第十四条の十一の三の三の事実».«第十四条の十一の三の三_顧客の保護を適正に確保するための体制を整備している»
attribute [provision "14_11_3_3/1/3", term "前二号に掲げる措置の実施の方針の策定" en "formulation of a policy for implementing the measures in the preceding two items"] «銀行法施行規則».«第十四条の十一の三の三の事実».«第十四条の十一の三の三_措置の実施の方針を策定している»
attribute [provision "14_11_3_3/1/3", term "その概要の適切な方法による公表" en "publication of its outline by appropriate methods"] «銀行法施行規則».«第十四条の十一の三の三の事実».«第十四条の十一の三の三_方針の概要を適切な方法により公表している»

/-! ## 第三項 対象取引 -/

/-- 第一項・第三項: その者が当該銀行を所属銀行とする銀行代理業者である（法第十三条の三の二による。）。 -/
@[provision "14_11_3_3/1", term "当該銀行を所属銀行とする銀行代理業者" context "銀行は、当該銀行、当該銀行を所属銀行とする銀行代理業者" en "bank agent whose principal bank is the bank"]
def «第十四条の十一の三の三_当該銀行を所属銀行とする銀行代理業者» (w : «第十三条の三の二の事実»)
    («当該銀行» «者» : Ref «民法».«人») : Prop :=
  «銀行代理業者» w.«to銀行代理業の事実» «者» ∧ «所属銀行» w.«to銀行代理業の事実» «者» «当該銀行»

instance (w : «第十三条の三の二の事実») (b p : Ref «民法».«人») :
    Decidable («第十四条の十一の三の三_当該銀行を所属銀行とする銀行代理業者» w b p) := by
  unfold «第十四条の十一の三の三_当該銀行を所属銀行とする銀行代理業者»; infer_instance

/-- 第一項括弧書: その者が当該銀行の親金融機関等（法第十三条の三の二第二項に規定する親金融機関等）である。 -/
@[provision "14_11_3_3/1", term "親金融機関等（法第十三条の三の二第二項に規定する親金融機関等をいう。以下この条において同じ。）" en "parent financial institution, etc. (as defined in Article 13-3-2(2) of the Act)"]
def «第十四条の十一の三の三_親金融機関等である» (w : «第十三条の三の二の事実») («当該銀行» «者» : Ref «民法».«人») :
    Prop :=
  «親金融機関等» w «当該銀行» «者»

instance (w : «第十三条の三の二の事実») (b p : Ref «民法».«人») :
    Decidable («第十四条の十一の三の三_親金融機関等である» w b p) := by
  unfold «第十四条の十一の三の三_親金融機関等である»; infer_instance

/-- 第一項括弧書: その者が当該銀行の子金融機関等（法第十三条の三の二第三項に規定する子金融機関等）である。 -/
@[provision "14_11_3_3/1", term "子金融機関等（同条第三項に規定する子金融機関等をいう。以下この条において同じ。）" en "subsidiary financial institution, etc. (as defined in paragraph 3 of that Article)"]
def «第十四条の十一の三の三_子金融機関等である» (w : «第十三条の三の二の事実») («当該銀行» «者» : Ref «民法».«人») :
    Prop :=
  «子金融機関等» w «当該銀行» «者»

instance (w : «第十三条の三の二の事実») (b p : Ref «民法».«人») :
    Decidable («第十四条の十一の三の三_子金融機関等である» w b p) := by
  unfold «第十四条の十一の三の三_子金融機関等である»; infer_instance

/-- 第三項: 取引を行う者: 当該銀行、当該銀行を所属銀行とする銀行代理業者又は当該銀行の親金融機関等若しくは
子金融機関等。 -/
@[provision "14_11_3_3/3", term "銀行、当該銀行を所属銀行とする銀行代理業者又は当該銀行の親金融機関等若しくは子金融機関等が行う取引" en "transactions conducted by the bank, a bank agent whose principal bank is the bank, or a parent or subsidiary financial institution, etc. of the bank"]
def «第十四条の十一の三の三_取引を行う者に当たる» (w : «第十三条の三の二の事実») («当該銀行» «者» : Ref «民法».«人») :
    Prop :=
  «者» = «当該銀行» ∨ «第十四条の十一の三の三_当該銀行を所属銀行とする銀行代理業者» w «当該銀行» «者» ∨
  «第十四条の十一の三の三_親金融機関等である» w «当該銀行» «者» ∨
  «第十四条の十一の三の三_子金融機関等である» w «当該銀行» «者»

instance (w : «第十三条の三の二の事実») (b p : Ref «民法».«人») :
    Decidable («第十四条の十一の三の三_取引を行う者に当たる» w b p) := by
  unfold «第十四条の十一の三の三_取引を行う者に当たる»; infer_instance

/-- 第三項: 銀行関連業務を行う者: 当該銀行、当該銀行を所属銀行とする銀行代理業者又は当該銀行の
子金融機関等。 -/
@[provision "14_11_3_3/3", term "当該銀行、当該銀行を所属銀行とする銀行代理業者又は当該銀行の子金融機関等が行う" en "conducted by the bank, a bank agent whose principal bank is the bank, or a subsidiary financial institution, etc. of the bank"]
def «第十四条の十一の三の三_銀行関連業務を行う者に当たる» (w : «第十三条の三の二の事実»)
    («当該銀行» «者» : Ref «民法».«人») : Prop :=
  «者» = «当該銀行» ∨ «第十四条の十一の三の三_当該銀行を所属銀行とする銀行代理業者» w «当該銀行» «者» ∨
  «第十四条の十一の三の三_子金融機関等である» w «当該銀行» «者»

instance (w : «第十三条の三の二の事実») (b p : Ref «民法».«人») :
    Decidable («第十四条の十一の三の三_銀行関連業務を行う者に当たる» w b p) := by
  unfold «第十四条の十一の三の三_銀行関連業務を行う者に当たる»; infer_instance

/-- 第三項: 当該取引に伴い、銀行関連業務に係る顧客の利益が不当に害されるおそれがある（判断を要する事項）。 -/
@[provision "14_11_3_3/3", term "顧客の利益が不当に害されるおそれがある"
    en "customers' interests risk being unjustly harmed" status "open"]
def «第十四条の十一の三の三_顧客の利益が不当に害されるおそれ» (w : «第十四条の十一の三の三の事実»)
    («取引» : Ref «第十三条の三の二の取引») : Prop :=
  w.«第十四条の十一の三の三_顧客の利益が不当に害されるおそれがある» «取引» = true

instance (w : «第十四条の十一の三の三の事実») (t : Ref «第十三条の三の二の取引») :
    Decidable («第十四条の十一の三の三_顧客の利益が不当に害されるおそれ» w t) := by
  unfold «第十四条の十一の三の三_顧客の利益が不当に害されるおそれ»; infer_instance

/-- 第三項: 第一項の「対象取引」とは、銀行（当該銀行）、当該銀行を所属銀行とする銀行代理業者又は当該銀行の
親金融機関等若しくは子金融機関等が行う取引に伴い、当該銀行、当該銀行を所属銀行とする銀行代理業者又は当該銀行の
子金融機関等が行う銀行関連業務に係る顧客の利益が不当に害されるおそれがある場合における当該取引をいう。 -/
@[provision "14_11_3_3/3", term "第一項の「対象取引」とは、銀行、当該銀行を所属銀行とする銀行代理業者又は当該銀行の親金融機関等若しくは子金融機関等が行う取引に伴い、当該銀行、当該銀行を所属銀行とする銀行代理業者又は当該銀行の子金融機関等が行う銀行関連業務に係る顧客の利益が不当に害されるおそれがある場合における当該取引をいう" en "a covered transaction in paragraph 1 means a transaction conducted by the bank, its bank agent, or its parent or subsidiary financial institution, etc. where the interests of customers of bank-related business conducted by the bank, its bank agent or its subsidiary financial institution, etc. risk being unjustly harmed by it"]
def «第十四条の十一の三の三_対象取引» (w : «第十四条の十一の三の三の事実») («当該銀行» : Ref «民法».«人»)
    («取引» : Ref «第十三条の三の二の取引») : Prop :=
  «第十四条の十一の三の三_取引を行う者に当たる» w.«to第十三条の三の二の事実» «当該銀行»
    (w.«第十三条の三の二の取引を行う者» «取引») ∧
  «第十四条の十一の三の三_銀行関連業務を行う者に当たる» w.«to第十三条の三の二の事実» «当該銀行»
    (w.«顧客の利益が害されるおそれのある業務を行う者» «取引») ∧
  «銀行関連業務» w.«to第十二条の他業禁止の事実» «当該銀行» (w.«第十四条の十一の三の三_顧客に係る業務» «取引») ∧
  «第十四条の十一の三の三_顧客の利益が不当に害されるおそれ» w «取引»

instance (w : «第十四条の十一の三の三の事実») (b : Ref «民法».«人») (t : Ref «第十三条の三の二の取引») :
    Decidable («第十四条の十一の三の三_対象取引» w b t) := by
  unfold «第十四条の十一の三の三_対象取引»; infer_instance

/-! ## 第一項各号 -/

/-- 第一項第一号: 銀行が対象取引を適切な方法により特定するための体制を整備している（判断を要する事項）。 -/
@[provision "14_11_3_3/1/1", term "対象取引を適切な方法により特定するための体制"
    en "system for identifying covered transactions by appropriate methods" status "open"]
def «第十四条の十一の三の三第一項第一号_特定のための体制» (w : «第十四条の十一の三の三の事実»)
    («銀行» : Ref «民法».«人») : Prop :=
  w.«第十四条の十一の三の三_対象取引を適切な方法により特定するための体制を整備している» «銀行» = true

instance (w : «第十四条の十一の三の三の事実») (b : Ref «民法».«人») :
    Decidable («第十四条の十一の三の三第一項第一号_特定のための体制» w b) := by
  unfold «第十四条の十一の三の三第一項第一号_特定のための体制»; infer_instance

/-- 第一項第一号: 対象取引を適切な方法により特定するための体制の整備。体制を整備し、当該銀行に係る対象取引の
それぞれをその体制の下で特定している。 -/
@[provision "14_11_3_3/1/1", term "対象取引を適切な方法により特定するための体制の整備" en "establishment of a system for identifying covered transactions by appropriate methods"]
def «第十四条の十一の三の三第一項第一号の措置» (w : «第十四条の十一の三の三の事実») («銀行» : Ref «民法».«人») :
    Prop :=
  «第十四条の十一の三の三第一項第一号_特定のための体制» w «銀行» ∧
  ∀ t ∈ w.«第十三条の三の二の当該銀行に係る取引» «銀行»,
    «第十四条の十一の三の三_対象取引» w «銀行» t →
      w.«第十四条の十一の三の三_第一号の体制の下で特定した» t = true

instance (w : «第十四条の十一の三の三の事実») (b : Ref «民法».«人») :
    Decidable («第十四条の十一の三の三第一項第一号の措置» w b) := by
  unfold «第十四条の十一の三の三第一項第一号の措置»; infer_instance

/-- 第一項第二号: 銀行が当該顧客の保護を適正に確保するための体制を整備している（判断を要する事項）。 -/
@[provision "14_11_3_3/1/2", term "当該顧客の保護を適正に確保するための体制"
    en "system for properly ensuring the protection of customers" status "open"]
def «第十四条の十一の三の三第一項第二号_保護のための体制» (w : «第十四条の十一の三の三の事実»)
    («銀行» : Ref «民法».«人») : Prop :=
  w.«第十四条の十一の三の三_顧客の保護を適正に確保するための体制を整備している» «銀行» = true

instance (w : «第十四条の十一の三の三の事実») (b : Ref «民法».«人») :
    Decidable («第十四条の十一の三の三第一項第二号_保護のための体制» w b) := by
  unfold «第十四条の十一の三の三第一項第二号_保護のための体制»; infer_instance

/-- 第一項第二号: 次に掲げる方法その他の方法により当該顧客の保護を適正に確保するための体制の整備。体制を
整備し、当該銀行に係る対象取引のそれぞれについていずれかの方法（イからニまでの方法又はその他の方法）を講じて
いる。 -/
@[provision "14_11_3_3/1/2", term "次に掲げる方法その他の方法により当該顧客の保護を適正に確保するための体制の整備" en "establishment of a system for properly ensuring the protection of the customers by the following methods or other methods"]
def «第十四条の十一の三の三第一項第二号の措置» (w : «第十四条の十一の三の三の事実») («銀行» : Ref «民法».«人») :
    Prop :=
  «第十四条の十一の三の三第一項第二号_保護のための体制» w «銀行» ∧
  ∀ t ∈ w.«第十三条の三の二の当該銀行に係る取引» «銀行»,
    «第十四条の十一の三の三_対象取引» w «銀行» t →
      (w.«第十四条の十一の三の三_講じた保護の方法» t).isEmpty = false

instance (w : «第十四条の十一の三の三の事実») (b : Ref «民法».«人») :
    Decidable («第十四条の十一の三の三第一項第二号の措置» w b) := by
  unfold «第十四条の十一の三の三第一項第二号の措置»; infer_instance

/-- 第一項第三号: 前二号に掲げる措置の実施の方針の概要を適切な方法により公表している（判断を要する事項）。 -/
@[provision "14_11_3_3/1/3", term "その概要の適切な方法による公表" en "publication of an outline of the policy by appropriate methods" status "open"]
def «第十四条の十一の三の三第一項第三号_概要の適切な方法による公表» (w : «第十四条の十一の三の三の事実»)
    («銀行» : Ref «民法».«人») : Prop :=
  w.«第十四条の十一の三の三_方針の概要を適切な方法により公表している» «銀行» = true

instance (w : «第十四条の十一の三の三の事実») (b : Ref «民法».«人») :
    Decidable («第十四条の十一の三の三第一項第三号_概要の適切な方法による公表» w b) := by
  unfold «第十四条の十一の三の三第一項第三号_概要の適切な方法による公表»; infer_instance

/-- 第一項第三号: 前二号に掲げる措置の実施の方針の策定及びその概要の適切な方法による公表。 -/
@[provision "14_11_3_3/1/3", term "前二号に掲げる措置の実施の方針の策定及びその概要の適切な方法による公表" en "formulation of a policy for implementing the measures in the preceding two items and publication of its outline by appropriate methods"]
def «第十四条の十一の三の三第一項第三号の措置» (w : «第十四条の十一の三の三の事実») («銀行» : Ref «民法».«人») :
    Prop :=
  w.«第十四条の十一の三の三_措置の実施の方針を策定している» «銀行» = true ∧
  «第十四条の十一の三の三第一項第三号_概要の適切な方法による公表» w «銀行»

instance (w : «第十四条の十一の三の三の事実») (b : Ref «民法».«人») :
    Decidable («第十四条の十一の三の三第一項第三号の措置» w b) := by
  unfold «第十四条の十一の三の三第一項第三号の措置»; infer_instance

/-! ## 第二項 保存期間 -/

/-- 第二項: 記録を、その作成の日から五年間保存した。 -/
@[provision "14_11_3_3/2", term "その作成の日から五年間保存" en "retained for five years from the date of its creation"]
def «第十四条の十一の三の三_記録を五年間保存した» (w : «第十四条の十一の三の三の事実»)
    («記録» : Ref «第十四条の十一の三の三の記録») : Prop :=
  w.«第十四条の十一の三の三_作成の日から五年間保存した» «記録» = true

instance (w : «第十四条の十一の三の三の事実») (r : Ref «第十四条の十一の三の三の記録») :
    Decidable («第十四条の十一の三の三_記録を五年間保存した» w r) := by
  unfold «第十四条の十一の三の三_記録を五年間保存した»; infer_instance

/-! ## 第一項第四号 記録の保存 -/

/-- 第一項第四号イ: 取引について、第一号の体制の下で実施した対象取引の特定に係る記録（作成したもの）。 -/
@[provision "14_11_3_3/1/4/1", term "第一号の体制の下で実施した対象取引の特定に係る記録" en "records of the identification of covered transactions carried out under the system in item 1"]
def «第十四条の十一の三の三第一項第四号イ_特定に係る記録» (w : «第十四条の十一の三の三の事実»)
    («取引» : Ref «第十三条の三の二の取引») : List (Ref «第十四条の十一の三の三の記録») :=
  w.«第十四条の十一の三の三_特定に係る記録» «取引»

/-- 第一項第四号ロ: 取引について、第二号の体制の下で実施した顧客の保護を適正に確保するための措置に係る
記録（作成したもの）。 -/
@[provision "14_11_3_3/1/4/2", term "第二号の体制の下で実施した顧客の保護を適正に確保するための措置に係る記録" en "records of the measures to properly ensure the protection of customers carried out under the system in item 2"]
def «第十四条の十一の三の三第一項第四号ロ_保護の措置に係る記録» (w : «第十四条の十一の三の三の事実»)
    («取引» : Ref «第十三条の三の二の取引») : List (Ref «第十四条の十一の三の三の記録») :=
  w.«第十四条の十一の三の三_保護の措置に係る記録» «取引»

/-- 第一項第四号: 次に掲げる記録の保存。当該銀行に係る各取引について、特定を実施したときはイの記録があり、
いずれかの方法を講じたときはロの記録があり、それぞれ第二項の期間保存している。 -/
@[provision "14_11_3_3/1/4", term "次に掲げる記録の保存" en "retention of the following records"]
def «第十四条の十一の三の三第一項第四号の措置» (w : «第十四条の十一の三の三の事実») («銀行» : Ref «民法».«人») :
    Prop :=
  ∀ t ∈ w.«第十三条の三の二の当該銀行に係る取引» «銀行»,
    (w.«第十四条の十一の三の三_第一号の体制の下で特定した» t = true →
      («第十四条の十一の三の三第一項第四号イ_特定に係る記録» w t).isEmpty = false ∧
      ∀ r ∈ «第十四条の十一の三の三第一項第四号イ_特定に係る記録» w t, «第十四条の十一の三の三_記録を五年間保存した» w r) ∧
    ((w.«第十四条の十一の三の三_講じた保護の方法» t).isEmpty = false →
      («第十四条の十一の三の三第一項第四号ロ_保護の措置に係る記録» w t).isEmpty = false ∧
      ∀ r ∈ «第十四条の十一の三の三第一項第四号ロ_保護の措置に係る記録» w t,
        «第十四条の十一の三の三_記録を五年間保存した» w r)

instance (w : «第十四条の十一の三の三の事実») (b : Ref «民法».«人») :
    Decidable («第十四条の十一の三の三第一項第四号の措置» w b) := by
  unfold «第十四条の十一の三の三第一項第四号の措置»; infer_instance

/-! ## 第一項 措置義務 -/

/-- 第一項: 次に掲げる措置（第一号から第四号まで）を講じている。当該銀行に係る対象取引について判断する。 -/
@[provision "14_11_3_3/1", term "次に掲げる措置を講じ" en "takes the following measures", defines part «銀行法».«第十三条の三の二の体制の整備その他必要な措置を講じている»]
def «第十四条の十一の三の三第一項の措置を講じている» (w : «第十四条の十一の三の三の事実»)
    («銀行» : Ref «民法».«人») : Prop :=
  «第十四条の十一の三の三第一項第一号の措置» w «銀行» ∧ «第十四条の十一の三の三第一項第二号の措置» w «銀行» ∧
  «第十四条の十一の三の三第一項第三号の措置» w «銀行» ∧ «第十四条の十一の三の三第一項第四号の措置» w «銀行»

instance (w : «第十四条の十一の三の三の事実») (b : Ref «民法».«人») :
    Decidable («第十四条の十一の三の三第一項の措置を講じている» w b) := by
  unfold «第十四条の十一の三の三第一項の措置を講じている»; infer_instance

/-- 第一項: 銀行は、当該銀行、当該銀行を所属銀行とする銀行代理業者又は当該銀行の親金融機関等若しくは子金融
機関等が行う取引に伴い、当該銀行、当該銀行を所属銀行とする銀行代理業者又は当該銀行の子金融機関等が行う銀行
関連業務に係る顧客の利益が不当に害されることのないよう、次に掲げる措置を講じなければならない。当該銀行が負い、
特定の者に対して負うものではない、期限の定めのない継続的な義務。 -/
@[provision "14_11_3_3/1", term "銀行は、当該銀行、当該銀行を所属銀行とする銀行代理業者又は当該銀行の親金融機関等（法第十三条の三の二第二項に規定する親金融機関等をいう。以下この条において同じ。）若しくは子金融機関等（同条第三項に規定する子金融機関等をいう。以下この条において同じ。）が行う取引に伴い、当該銀行、当該銀行を所属銀行とする銀行代理業者又は当該銀行の子金融機関等が行う銀行関連業務に係る顧客の利益が不当に害されることのないよう、次に掲げる措置を講じなければならない" en "a bank must take the following measures so that the interests of customers of bank-related business conducted by the bank, its bank agent or its subsidiary financial institution, etc. are not unjustly harmed by transactions conducted by the bank, its bank agent, or its parent or subsidiary financial institution, etc."]
def «第十四条の十一の三の三第一項の措置義務» (w : «第十四条の十一の三の三の事実») («銀行» : Ref «民法».«人») :
    Option (Duty «民法».«人» «国家行政組織法».«行政機関») :=
  if «銀行法».«銀行» w.«to銀行の事実» «銀行» then
    some { obligor := .person «銀行», owedTo := .none, deadline := .continuing }
  else none

/-- 第一項の義務を満たす: 義務が生じていれば、当該銀行について第一号から第四号までの措置を講じている。 -/
@[provision "14_11_3_3/1"]
def «第十四条の十一の三の三第一項の措置義務を満たす» (w : «第十四条の十一の三の三の事実»)
    («銀行» : Ref «民法».«人») : Prop :=
  ∀ _d ∈ («第十四条の十一の三の三第一項の措置義務» w «銀行»).toList,
    «第十四条の十一の三の三第一項の措置を講じている» w «銀行»

instance (w : «第十四条の十一の三の三の事実») (b : Ref «民法».«人») :
    Decidable («第十四条の十一の三の三第一項の措置義務を満たす» w b) := by
  unfold «第十四条の十一の三の三第一項の措置義務を満たす»; infer_instance

/-! ## 第二項 保存義務 -/

/-- 第二項: 前項第四号に規定する記録は、その作成の日から五年間保存しなければならない。銀行が前項第四号の記録を
作成したときに生ずる、当該銀行が負う期限の定めのない保存の義務（特定の者に対して負うものではない。）。 -/
@[provision "14_11_3_3/2", term "前項第四号に規定する記録は、その作成の日から五年間保存しなければならない" en "the records prescribed in item 4 of the preceding paragraph must be retained for five years from the date of their creation"]
def «第十四条の十一の三の三第二項の保存義務» (w : «第十四条の十一の三の三の事実») («銀行» : Ref «民法».«人») :
    Option (Duty «民法».«人» «国家行政組織法».«行政機関») :=
  if «銀行法».«銀行» w.«to銀行の事実» «銀行» ∧
      (∃ t ∈ w.«第十三条の三の二の当該銀行に係る取引» «銀行»,
        («第十四条の十一の三の三第一項第四号イ_特定に係る記録» w t ++
          «第十四条の十一の三の三第一項第四号ロ_保護の措置に係る記録» w t).isEmpty = false)
  then some { obligor := .person «銀行», owedTo := .none, deadline := .continuing }
  else none

/-- 第二項の義務を満たす: 義務が生じていれば、作成したそれぞれの記録を作成の日から五年間保存した。 -/
@[provision "14_11_3_3/2"]
def «第十四条の十一の三の三第二項の保存義務を満たす» (w : «第十四条の十一の三の三の事実»)
    («銀行» : Ref «民法».«人») : Prop :=
  ∀ _d ∈ («第十四条の十一の三の三第二項の保存義務» w «銀行»).toList,
    ∀ t ∈ w.«第十三条の三の二の当該銀行に係る取引» «銀行»,
      ∀ r ∈ «第十四条の十一の三の三第一項第四号イ_特定に係る記録» w t ++
          «第十四条の十一の三の三第一項第四号ロ_保護の措置に係る記録» w t,
        «第十四条の十一の三の三_記録を五年間保存した» w r

instance (w : «第十四条の十一の三の三の事実») (b : Ref «民法».«人») :
    Decidable («第十四条の十一の三の三第二項の保存義務を満たす» w b) := by
  unfold «第十四条の十一の三の三第二項の保存義務を満たす»; infer_instance

end «銀行法施行規則»
