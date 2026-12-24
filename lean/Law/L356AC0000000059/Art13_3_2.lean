import Horei
import Law.L129AC0000000089.Persons
import Law.L356AC0000000059.Art2
import Law.L356AC0000000059.Art16_2

/-! # 銀行法 第十三条の三の二（顧客の利益の保護のための体制整備）

第一項（銀行が顧客の利益の保護のための体制の整備その他必要な措置を講ずる義務）、第二項（「親金融機関等」）
及び第三項（「子金融機関等」）を、関係による符号化（`Horei.Relation`）で符号化する。

読み方:

* 銀行、銀行代理業者、所属銀行、議決権の過半数の保有は第二条の定義による。当該銀行、親金融機関等・子金融機関等
  となり得る者、銀行代理業者はいずれも人（`Ref «民法».«人»`）であり、本条の事実は `«第十三条の三の二の事実»` に
  置く（第十六条の二の `«第十六条の二の事実»` と第二条の `«銀行代理業の事実»` を拡張する。）。
* 金融商品取引業者（金融商品取引法第二条第九項）・保険会社（保険業法第二条第二項）は第十六条の二の外部の定義
  （`«金融商品取引業者»`・`«保険会社»`、その人の事実）を用いる。
* 「その他の当該銀行と密接な関係を有する者として政令で定める者」は当該銀行とその者の間の事実、「その他政令で
  定める金融業を行う者」はその者の事実とし（銀行法施行令第四条の二の二第一項〜第四項。同条が本条を参照する）、
  委任事項（PLACEHOLDER）とする。例示の「総株主（等）の議決権の過半数を保有している」は第二条第八項の
  `«過半数の議決権を保有する»` で判断し、政令で定める者との論理和とする。
* 第一項の取引は実体（`«第十三条の三の二の取引»`）であり、取引を行う者、その取引に伴い顧客の利益が害される
  おそれのある業務を行う者（いずれも人）とその業務（第二条の実体）、措置の対象とされているかを取引の事実として問う。
  当該銀行について問題となる取引は当該銀行の事実 `«第十三条の三の二の当該銀行に係る取引»` が挙げる（旧符号化の
  番号による対応は、人を直接指す事実となつた。）。
* 第一項の括弧書の業務は第二条第二十五項の実体 `«業務»`（`Ref «業務»`）であり、「銀行業、銀行代理業その他の
  内閣府令で定める業務」はその業務についての事実（銀行業である、銀行代理業である）と、当該銀行とその業務に
  ついての委任事項（`«第十三条の三の二第一項の内閣府令で定める業務»`。銀行法施行規則第十四条の十一の三の二が
  `defines` で答える。）の論理和とする。
* 措置を講ずる義務は当該銀行が負い、特定の者に対して負うものではなく、期限の定めがないので `.continuing` と
  する。講じたかどうか（「不当に」「適正に」「適切に」「必要な」、内閣府令で定めるところ）は判断を要する入力とし、
  さらに対象となる取引のそれぞれが措置の対象とされていることを求める。
-/

open Horei

namespace «銀行法»

instrument "356AC0000000059" "356AC0000000059_20260812_508AC0000000064" "法律" "銀行法"

/-! ## 実体と事実 -/

/-- 第一項: 当該銀行、銀行代理業者又は親金融機関等若しくは子金融機関等が行う一の取引。 -/
@[provision "13_3_2/1", term "取引" en "transaction", entity]
structure «第十三条の三の二の取引» where
  deriving Repr, DecidableEq

/-- 第十三条の三の二の判断に必要な、当該銀行、親金融機関等又は子金融機関等となり得る者、銀行代理業者及び
取引に関する事実。 -/
@[provision "13_3_2", situation]
structure «第十三条の三の二の事実» extends «第十六条の二の事実», «銀行代理業の事実» where
  /-- 第二項: その者が当該銀行と密接な関係を有する者として政令で定める者（銀行法施行令第四条の二の二第一項）に
  該当するか。 -/
  «第十三条の三の二第二項の政令で定める者に該当する» :
    («当該銀行» : Ref «民法».«人») → («者» : Ref «民法».«人») → Bool
  /-- 第二項: その者が政令で定める金融業を行う者（銀行法施行令第四条の二の二第二項）に該当するか。 -/
  «第十三条の三の二第二項の政令で定める金融業を行う者に該当する» : Ref «民法».«人» → Bool
  /-- 第三項: その者が当該銀行と密接な関係を有する者として政令で定める者（銀行法施行令第四条の二の二第三項）に
  該当するか。 -/
  «第十三条の三の二第三項の政令で定める者に該当する» :
    («当該銀行» : Ref «民法».«人») → («者» : Ref «民法».«人») → Bool
  /-- 第三項: その者が政令で定める金融業を行う者（銀行法施行令第四条の二の二第四項）に該当するか。 -/
  «第十三条の三の二第三項の政令で定める金融業を行う者に該当する» : Ref «民法».«人» → Bool
  /-- 第一項: 当該銀行、銀行代理業者、親金融機関等又は子金融機関等が行う取引で、当該銀行について問題となるもの
  （挙げたものがすべてである。）。 -/
  «第十三条の三の二の当該銀行に係る取引» : Ref «民法».«人» → List (Ref «第十三条の三の二の取引»)
  /-- 第一項: その取引を行う者。 -/
  «第十三条の三の二の取引を行う者» : Ref «第十三条の三の二の取引» → Ref «民法».«人»
  /-- 第一項: その取引に伴い顧客の利益が害されるおそれのある業務を行う者。 -/
  «顧客の利益が害されるおそれのある業務を行う者» : Ref «第十三条の三の二の取引» → Ref «民法».«人»
  /-- 第一項: その取引に伴い顧客の利益が害されるおそれのある業務（第二条第二十五項の実体）。 -/
  «顧客の利益が害されるおそれのある業務» : Ref «第十三条の三の二の取引» → Ref «業務»
  /-- 第一項括弧書: その業務が銀行業であるか。 -/
  «第十三条の三の二の業務が銀行業である» : Ref «業務» → Bool
  /-- 第一項括弧書: その業務が銀行代理業であるか。 -/
  «第十三条の三の二の業務が銀行代理業である» : Ref «業務» → Bool
  /-- 第一項括弧書: その業務が、当該銀行について、その他の内閣府令で定める業務（銀行法施行規則第十四条の十一の
  三の二: 当該銀行が営むことができる業務）に該当するか。 -/
  «第十三条の三の二第一項の内閣府令で定める業務に該当する» : («当該銀行» : Ref «民法».«人») → («業務» : Ref «業務») → Bool
  /-- 第一項: その取引が、当該取引に伴い当該業務に係る顧客の利益が不当に害されることのないよう講じた体制の整備
  その他の措置の対象とされているか。 -/
  «当該取引が顧客の利益の保護のための措置の対象とされている» : Ref «第十三条の三の二の取引» → Bool
  /-- 第一項: 内閣府令で定めるところにより、業務に関する情報を適正に管理し、かつ、業務の実施状況を適切に監視する
  ための体制の整備その他必要な措置を講じているか（判断を要する事項）。 -/
  «顧客の利益の保護のための体制の整備その他必要な措置を講じている» : Ref «民法».«人» → Bool
attribute [provision "13_3_2/2", term "銀行と密接な関係を有する者として政令で定める者" en "person specified by Cabinet Order as closely related to the bank"] «銀行法».«第十三条の三の二の事実».«第十三条の三の二第二項の政令で定める者に該当する»
attribute [provision "13_3_2/2", term "政令で定める金融業を行う者" en "person engaged in financial business specified by Cabinet Order"] «銀行法».«第十三条の三の二の事実».«第十三条の三の二第二項の政令で定める金融業を行う者に該当する»
attribute [provision "13_3_2/3", term "銀行と密接な関係を有する者として政令で定める者" en "person specified by Cabinet Order as closely related to the bank"] «銀行法».«第十三条の三の二の事実».«第十三条の三の二第三項の政令で定める者に該当する»
attribute [provision "13_3_2/3", term "政令で定める金融業を行う者" en "person engaged in financial business specified by Cabinet Order"] «銀行法».«第十三条の三の二の事実».«第十三条の三の二第三項の政令で定める金融業を行う者に該当する»
attribute [provision "13_3_2/1", term "当該銀行、当該銀行を所属銀行とする銀行代理業者又は当該銀行の親金融機関等若しくは子金融機関等が行う取引" en "transactions conducted by the bank, a bank agent whose principal bank is the bank, or the bank's parent or subsidiary financial institution, etc."] «銀行法».«第十三条の三の二の事実».«第十三条の三の二の当該銀行に係る取引»
attribute [provision "13_3_2/1", term "当該銀行、当該銀行を所属銀行とする銀行代理業者又は当該銀行の親金融機関等若しくは子金融機関等が行う" en "conducted by the bank, a bank agent whose principal bank is the bank, or the bank's parent or subsidiary financial institution, etc."] «銀行法».«第十三条の三の二の事実».«第十三条の三の二の取引を行う者»
attribute [provision "13_3_2/1", term "当該銀行、当該銀行を所属銀行とする銀行代理業者又は当該銀行の子金融機関等が行う" en "conducted by the bank, a bank agent whose principal bank is the bank, or the bank's subsidiary financial institution, etc."] «銀行法».«第十三条の三の二の事実».«顧客の利益が害されるおそれのある業務を行う者»
attribute [provision "13_3_2/1", term "業務" context "が行う業務（銀行業" en "business"] «銀行法».«第十三条の三の二の事実».«顧客の利益が害されるおそれのある業務»
attribute [provision "13_3_2/1", term "銀行業" en "banking business"] «銀行法».«第十三条の三の二の事実».«第十三条の三の二の業務が銀行業である»
attribute [provision "13_3_2/1", term "銀行代理業" context "銀行業、銀行代理業その他の" en "bank agency service"] «銀行法».«第十三条の三の二の事実».«第十三条の三の二の業務が銀行代理業である»
attribute [provision "13_3_2/1", term "その他の内閣府令で定める業務" en "other business specified by Cabinet Office Ordinance"] «銀行法».«第十三条の三の二の事実».«第十三条の三の二第一項の内閣府令で定める業務に該当する»
attribute [provision "13_3_2/1", term "顧客の利益が不当に害されることのないよう" en "so that the interests of customers are not unjustly harmed"] «銀行法».«第十三条の三の二の事実».«当該取引が顧客の利益の保護のための措置の対象とされている»
attribute [provision "13_3_2/1", term "内閣府令で定めるところにより、当該業務に関する情報を適正に管理し、かつ、当該業務の実施状況を適切に監視するための体制の整備その他必要な措置を講じ" en "in accordance with Cabinet Office Ordinance, establish systems to properly manage information on the business and appropriately monitor its conduct, and take other necessary measures"] «銀行法».«第十三条の三の二の事実».«顧客の利益の保護のための体制の整備その他必要な措置を講じている»

/-! ## 第二項 親金融機関等 -/

-- Kept as a placeholder: import cycle (銀行法施行令 Art4_2_2 imports this module); the answer is the definition there, linked to this one by a `-- defines` line in that module.
-- PLACEHOLDER 357CO0000000040:4_2_2/1 «第十三条の三の二第二項の政令で定める者»
/-- 第二項: 当該銀行と密接な関係を有する者として政令で定める者（銀行法施行令第四条の二の二第一項）。
同令が本条を参照するので入力とする。 -/
@[provision "13_3_2/2", term "銀行と密接な関係を有する者として政令で定める者"
    en "person specified by Cabinet Order as closely related to the bank (parent financial institution)"
    status "delegated"]
def «第十三条の三の二第二項の政令で定める者» (w : «第十三条の三の二の事実») («当該銀行» p : Ref «民法».«人») :
    Prop :=
  w.«第十三条の三の二第二項の政令で定める者に該当する» «当該銀行» p = true

instance (w : «第十三条の三の二の事実») (b p : Ref «民法».«人») :
    Decidable («第十三条の三の二第二項の政令で定める者» w b p) := by
  unfold «第十三条の三の二第二項の政令で定める者»; infer_instance

-- Kept as a placeholder: import cycle (銀行法施行令 Art4_2_2 imports this module); the answer is the definition there, linked to this one by a `-- defines` line in that module.
-- PLACEHOLDER 357CO0000000040:4_2_2/2 «第十三条の三の二第二項の政令で定める金融業を行う者»
/-- 第二項: その他政令で定める金融業を行う者（銀行法施行令第四条の二の二第二項。同令が本条を参照するので入力）。 -/
@[provision "13_3_2/2", term "政令で定める金融業を行う者"
    en "person engaged in financial business specified by Cabinet Order (parent financial institution)"
    status "delegated"]
def «第十三条の三の二第二項の政令で定める金融業を行う者» (w : «第十三条の三の二の事実») (p : Ref «民法».«人») :
    Prop :=
  w.«第十三条の三の二第二項の政令で定める金融業を行う者に該当する» p = true

instance (w : «第十三条の三の二の事実») (p : Ref «民法».«人») :
    Decidable («第十三条の三の二第二項の政令で定める金融業を行う者» w p) := by
  unfold «第十三条の三の二第二項の政令で定める金融業を行う者»; infer_instance

/-- 第二項: 銀行の総株主の議決権の過半数を保有している者その他の当該銀行と密接な関係を有する者として
政令で定める者。 -/
@[provision "13_3_2/2", term "銀行の総株主の議決権の過半数を保有している者その他の当該銀行と密接な関係を有する者として政令で定める者"
    en "persons holding a majority of the voting rights of all shareholders of the bank and other persons specified by Cabinet Order as closely related to the bank"]
def «第十三条の三の二第二項の密接な関係を有する者» (w : «第十三条の三の二の事実») («当該銀行» p : Ref «民法».«人») :
    Prop :=
  «過半数の議決権を保有する» w.«to子会社の事実» [p] «当該銀行» ∨
  «第十三条の三の二第二項の政令で定める者» w «当該銀行» p

instance (w : «第十三条の三の二の事実») (b p : Ref «民法».«人») :
    Decidable («第十三条の三の二第二項の密接な関係を有する者» w b p) := by
  unfold «第十三条の三の二第二項の密接な関係を有する者»; infer_instance

/-- 第二項: 銀行、金融商品取引業者、保険会社その他政令で定める金融業を行う者。 -/
@[provision "13_3_2/2", term "銀行、金融商品取引業者（金融商品取引法第二条第九項（定義）に規定する金融商品取引業者をいう。以下同じ。）、保険会社（保険業法第二条第二項（定義）に規定する保険会社をいう。以下同じ。）その他政令で定める金融業を行う者"
    en "banks, financial instruments business operators, insurance companies and other persons engaged in financial business specified by Cabinet Order"]
def «第十三条の三の二第二項の金融業を行う者» (w : «第十三条の三の二の事実») (p : Ref «民法».«人») : Prop :=
  «銀行» w.«to銀行の事実» p ∨ «金融商品取引業者» w.«to第十六条の二の事実» p ∨
  «保険会社» w.«to第十六条の二の事実» p ∨
  «第十三条の三の二第二項の政令で定める金融業を行う者» w p

instance (w : «第十三条の三の二の事実») (p : Ref «民法».«人») :
    Decidable («第十三条の三の二第二項の金融業を行う者» w p) := by
  unfold «第十三条の三の二第二項の金融業を行う者»; infer_instance

/-- 第二項: 「親金融機関等」とは、銀行（当該銀行）の総株主の議決権の過半数を保有している者その他の当該銀行と
密接な関係を有する者として政令で定める者のうち、銀行、金融商品取引業者、保険会社その他政令で定める金融業を
行う者をいう。 -/
@[provision "13_3_2/2", term "前項の「親金融機関等」とは、銀行の総株主の議決権の過半数を保有している者その他の当該銀行と密接な関係を有する者として政令で定める者のうち、銀行、金融商品取引業者（金融商品取引法第二条第九項（定義）に規定する金融商品取引業者をいう。以下同じ。）、保険会社（保険業法第二条第二項（定義）に規定する保険会社をいう。以下同じ。）その他政令で定める金融業を行う者をいう"
    en "\"parent financial institution, etc.\" means, among the persons holding a majority of the voting rights of the bank and other persons specified by Cabinet Order as closely related to the bank, banks, financial instruments business operators, insurance companies and other persons engaged in financial business specified by Cabinet Order"]
def «親金融機関等» (w : «第十三条の三の二の事実») («当該銀行» «者» : Ref «民法».«人») : Prop :=
  «者» ≠ «当該銀行» ∧
  «第十三条の三の二第二項の密接な関係を有する者» w «当該銀行» «者» ∧ «第十三条の三の二第二項の金融業を行う者» w «者»

instance (w : «第十三条の三の二の事実») (b p : Ref «民法».«人») : Decidable («親金融機関等» w b p) := by
  unfold «親金融機関等»; infer_instance

/-! ## 第三項 子金融機関等 -/

-- Kept as a placeholder: import cycle (銀行法施行令 Art4_2_2 imports this module); the answer is the definition there, linked to this one by a `-- defines` line in that module.
-- PLACEHOLDER 357CO0000000040:4_2_2/3 «第十三条の三の二第三項の政令で定める者»
/-- 第三項: 当該銀行と密接な関係を有する者として政令で定める者（銀行法施行令第四条の二の二第三項。
同令が本条を参照するので入力）。 -/
@[provision "13_3_2/3", term "銀行と密接な関係を有する者として政令で定める者"
    en "person specified by Cabinet Order as closely related to the bank (subsidiary financial institution)"
    status "delegated"]
def «第十三条の三の二第三項の政令で定める者» (w : «第十三条の三の二の事実») («当該銀行» p : Ref «民法».«人») :
    Prop :=
  w.«第十三条の三の二第三項の政令で定める者に該当する» «当該銀行» p = true

instance (w : «第十三条の三の二の事実») (b p : Ref «民法».«人») :
    Decidable («第十三条の三の二第三項の政令で定める者» w b p) := by
  unfold «第十三条の三の二第三項の政令で定める者»; infer_instance

-- Kept as a placeholder: import cycle (銀行法施行令 Art4_2_2 imports this module); the answer is the definition there, linked to this one by a `-- defines` line in that module.
-- PLACEHOLDER 357CO0000000040:4_2_2/4 «第十三条の三の二第三項の政令で定める金融業を行う者»
/-- 第三項: その他政令で定める金融業を行う者（銀行法施行令第四条の二の二第四項。同令が本条を参照するので入力）。 -/
@[provision "13_3_2/3", term "政令で定める金融業を行う者"
    en "person engaged in financial business specified by Cabinet Order (subsidiary financial institution)"
    status "delegated"]
def «第十三条の三の二第三項の政令で定める金融業を行う者» (w : «第十三条の三の二の事実») (p : Ref «民法».«人») :
    Prop :=
  w.«第十三条の三の二第三項の政令で定める金融業を行う者に該当する» p = true

instance (w : «第十三条の三の二の事実») (p : Ref «民法».«人») :
    Decidable («第十三条の三の二第三項の政令で定める金融業を行う者» w p) := by
  unfold «第十三条の三の二第三項の政令で定める金融業を行う者»; infer_instance

/-- 第三項: 銀行（当該銀行）が総株主等の議決権の過半数を保有している者その他の当該銀行と密接な関係を有する者
として政令で定める者。 -/
@[provision "13_3_2/3", term "銀行が総株主等の議決権の過半数を保有している者その他の当該銀行と密接な関係を有する者として政令で定める者"
    en "persons in which the bank holds a majority of the voting rights of all shareholders, etc. and other persons specified by Cabinet Order as closely related to the bank"]
def «第十三条の三の二第三項の密接な関係を有する者» (w : «第十三条の三の二の事実») («当該銀行» p : Ref «民法».«人») :
    Prop :=
  «過半数の議決権を保有する» w.«to子会社の事実» [«当該銀行»] p ∨
  «第十三条の三の二第三項の政令で定める者» w «当該銀行» p

instance (w : «第十三条の三の二の事実») (b p : Ref «民法».«人») :
    Decidable («第十三条の三の二第三項の密接な関係を有する者» w b p) := by
  unfold «第十三条の三の二第三項の密接な関係を有する者»; infer_instance

/-- 第三項: 銀行、金融商品取引業者、保険会社その他政令で定める金融業を行う者。 -/
@[provision "13_3_2/3", term "銀行、金融商品取引業者、保険会社その他政令で定める金融業を行う者"
    en "banks, financial instruments business operators, insurance companies and other persons engaged in financial business specified by Cabinet Order"]
def «第十三条の三の二第三項の金融業を行う者» (w : «第十三条の三の二の事実») (p : Ref «民法».«人») : Prop :=
  «銀行» w.«to銀行の事実» p ∨ «金融商品取引業者» w.«to第十六条の二の事実» p ∨
  «保険会社» w.«to第十六条の二の事実» p ∨
  «第十三条の三の二第三項の政令で定める金融業を行う者» w p

instance (w : «第十三条の三の二の事実») (p : Ref «民法».«人») :
    Decidable («第十三条の三の二第三項の金融業を行う者» w p) := by
  unfold «第十三条の三の二第三項の金融業を行う者»; infer_instance

/-- 第三項: 「子金融機関等」とは、銀行（当該銀行）が総株主等の議決権の過半数を保有している者その他の当該銀行と
密接な関係を有する者として政令で定める者のうち、銀行、金融商品取引業者、保険会社その他政令で定める金融業を
行う者をいう。 -/
@[provision "13_3_2/3", term "第一項の「子金融機関等」とは、銀行が総株主等の議決権の過半数を保有している者その他の当該銀行と密接な関係を有する者として政令で定める者のうち、銀行、金融商品取引業者、保険会社その他政令で定める金融業を行う者をいう"
    en "\"subsidiary financial institution, etc.\" means, among the persons in which the bank holds a majority of the voting rights and other persons specified by Cabinet Order as closely related to the bank, banks, financial instruments business operators, insurance companies and other persons engaged in financial business specified by Cabinet Order"]
def «子金融機関等» (w : «第十三条の三の二の事実») («当該銀行» «者» : Ref «民法».«人») : Prop :=
  «者» ≠ «当該銀行» ∧
  «第十三条の三の二第三項の密接な関係を有する者» w «当該銀行» «者» ∧ «第十三条の三の二第三項の金融業を行う者» w «者»

instance (w : «第十三条の三の二の事実») (b p : Ref «民法».«人») : Decidable («子金融機関等» w b p) := by
  unfold «子金融機関等»; infer_instance

/-! ## 第一項 体制整備 -/

/-- 第一項: その者が当該銀行を所属銀行とする銀行代理業者である。 -/
@[provision "13_3_2/1", term "当該銀行を所属銀行とする銀行代理業者" context "銀行は、当該銀行、当該銀行を所属銀行とする銀行代理業者" en "bank agent whose principal bank is the bank"]
def «第十三条の三の二の当該銀行を所属銀行とする銀行代理業者» (w : «第十三条の三の二の事実»)
    («当該銀行» «者» : Ref «民法».«人») : Prop :=
  «銀行代理業者» w.«to銀行代理業の事実» «者» ∧ «所属銀行» w.«to銀行代理業の事実» «者» «当該銀行»

instance (w : «第十三条の三の二の事実») (b p : Ref «民法».«人») :
    Decidable («第十三条の三の二の当該銀行を所属銀行とする銀行代理業者» w b p) := by
  unfold «第十三条の三の二の当該銀行を所属銀行とする銀行代理業者»; infer_instance

/-- 第一項: 取引を行う者: 当該銀行、当該銀行を所属銀行とする銀行代理業者又は当該銀行の親金融機関等若しくは
子金融機関等。 -/
@[provision "13_3_2/1", term "当該銀行、当該銀行を所属銀行とする銀行代理業者又は当該銀行の親金融機関等若しくは子金融機関等"
    en "the bank, a bank agent whose principal bank is the bank, or the bank's parent or subsidiary financial institution, etc."]
def «第十三条の三の二の取引を行う者に当たる» (w : «第十三条の三の二の事実») («当該銀行» «者» : Ref «民法».«人») :
    Prop :=
  «者» = «当該銀行» ∨ «第十三条の三の二の当該銀行を所属銀行とする銀行代理業者» w «当該銀行» «者» ∨
  «親金融機関等» w «当該銀行» «者» ∨ «子金融機関等» w «当該銀行» «者»

instance (w : «第十三条の三の二の事実») (b p : Ref «民法».«人») :
    Decidable («第十三条の三の二の取引を行う者に当たる» w b p) := by
  unfold «第十三条の三の二の取引を行う者に当たる»; infer_instance

/-- 第一項: 顧客の利益が保護される業務を行う者: 当該銀行、当該銀行を所属銀行とする銀行代理業者又は当該銀行
の子金融機関等。 -/
@[provision "13_3_2/1", term "当該銀行、当該銀行を所属銀行とする銀行代理業者又は当該銀行の子金融機関等"
    en "the bank, a bank agent whose principal bank is the bank, or the bank's subsidiary financial institution, etc."]
def «第十三条の三の二の業務を行う者に当たる» (w : «第十三条の三の二の事実») («当該銀行» «者» : Ref «民法».«人») :
    Prop :=
  «者» = «当該銀行» ∨ «第十三条の三の二の当該銀行を所属銀行とする銀行代理業者» w «当該銀行» «者» ∨
  «子金融機関等» w «当該銀行» «者»

instance (w : «第十三条の三の二の事実») (b p : Ref «民法».«人») :
    Decidable («第十三条の三の二の業務を行う者に当たる» w b p) := by
  unfold «第十三条の三の二の業務を行う者に当たる»; infer_instance

/-- 第一項括弧書: 業務が、当該銀行について、その他の内閣府令で定める業務である（銀行法施行規則第十四条の十一の
三の二への委任事項。同条が当該銀行の営むことができる業務と定める。）。 -/
@[provision "13_3_2/1", term "その他の内閣府令で定める業務"
    en "other business specified by Cabinet Office Ordinance"
    status "delegated"]
def «第十三条の三の二第一項の内閣府令で定める業務» (w : «第十三条の三の二の事実») («当該銀行» : Ref «民法».«人»)
    («業務» : Ref «業務») : Prop :=
  w.«第十三条の三の二第一項の内閣府令で定める業務に該当する» «当該銀行» «業務» = true

instance (w : «第十三条の三の二の事実») (b : Ref «民法».«人») (u : Ref «業務») :
    Decidable («第十三条の三の二第一項の内閣府令で定める業務» w b u) := by
  unfold «第十三条の三の二第一項の内閣府令で定める業務»; infer_instance

/-- 第一項括弧書: 業務が、銀行業、銀行代理業その他の内閣府令で定める業務（当該銀行について）のいずれかに当たる。 -/
@[provision "13_3_2/1", term "銀行業、銀行代理業その他の内閣府令で定める業務"
    en "banking business, bank agency service or other business specified by Cabinet Office Ordinance"]
def «第十三条の三の二第一項の業務に当たる» (w : «第十三条の三の二の事実») («当該銀行» : Ref «民法».«人»)
    («業務» : Ref «業務») : Prop :=
  w.«第十三条の三の二の業務が銀行業である» «業務» = true ∨ w.«第十三条の三の二の業務が銀行代理業である» «業務» = true ∨
  «第十三条の三の二第一項の内閣府令で定める業務» w «当該銀行» «業務»

instance (w : «第十三条の三の二の事実») (b : Ref «民法».«人») (u : Ref «業務») :
    Decidable («第十三条の三の二第一項の業務に当たる» w b u) := by
  unfold «第十三条の三の二第一項の業務に当たる»; infer_instance

/-- 第一項: 取引 t が措置の対象となる取引である（当該銀行等が行う取引に伴い、当該銀行、銀行代理業者又は
子金融機関等が行う内閣府令で定める業務に係る顧客の利益が害されるおそれがある。）。 -/
@[provision "13_3_2/1", term "当該銀行、当該銀行を所属銀行とする銀行代理業者又は当該銀行の親金融機関等若しくは子金融機関等が行う取引に伴い、当該銀行、当該銀行を所属銀行とする銀行代理業者又は当該銀行の子金融機関等が行う業務（銀行業、銀行代理業その他の内閣府令で定める業務に限る。）"
    en "business (limited to banking, bank agency service and other business specified by Cabinet Office Ordinance) conducted by the bank, its bank agent or its subsidiary financial institution, etc. in connection with transactions conducted by the bank, its bank agent or its parent or subsidiary financial institution, etc."]
def «第十三条の三の二第一項の対象となる取引» (w : «第十三条の三の二の事実») («当該銀行» : Ref «民法».«人»)
    (t : Ref «第十三条の三の二の取引») : Prop :=
  «第十三条の三の二第一項の業務に当たる» w «当該銀行» (w.«顧客の利益が害されるおそれのある業務» t) ∧
  «第十三条の三の二の取引を行う者に当たる» w «当該銀行» (w.«第十三条の三の二の取引を行う者» t) ∧
  «第十三条の三の二の業務を行う者に当たる» w «当該銀行» (w.«顧客の利益が害されるおそれのある業務を行う者» t)

instance (w : «第十三条の三の二の事実») (b : Ref «民法».«人») (t : Ref «第十三条の三の二の取引») :
    Decidable («第十三条の三の二第一項の対象となる取引» w b t) := by
  unfold «第十三条の三の二第一項の対象となる取引»; infer_instance

/-- 第一項: 銀行は、…顧客の利益が不当に害されることのないよう、内閣府令で定めるところにより、当該業務に
関する情報を適正に管理し、かつ、当該業務の実施状況を適切に監視するための体制の整備その他必要な措置を講じ
なければならない。当該銀行が負い、特定の者に対して負うものではない、期限の定めのない継続的な義務。 -/
@[provision "13_3_2/1", term "銀行は、当該銀行、当該銀行を所属銀行とする銀行代理業者又は当該銀行の親金融機関等若しくは子金融機関等が行う取引に伴い、当該銀行、当該銀行を所属銀行とする銀行代理業者又は当該銀行の子金融機関等が行う業務（銀行業、銀行代理業その他の内閣府令で定める業務に限る。）に係る顧客の利益が不当に害されることのないよう、内閣府令で定めるところにより、当該業務に関する情報を適正に管理し、かつ、当該業務の実施状況を適切に監視するための体制の整備その他必要な措置を講じなければならない"
    en "a bank must, in accordance with Cabinet Office Ordinance, establish systems and take other necessary measures so that the interests of customers of the business are not unjustly harmed by such transactions"]
def «第十三条の三の二第一項の措置義務» (w : «第十三条の三の二の事実») («当該銀行» : Ref «民法».«人») :
    Option (Duty «民法».«人» «国家行政組織法».«行政機関») :=
  if «銀行» w.«to銀行の事実» «当該銀行» then
    some { obligor := .person «当該銀行», owedTo := .none, deadline := .continuing }
  else none

/-- 第一項: 内閣府令で定めるところにより、情報を適正に管理し、実施状況を適切に監視するための体制の整備その他
必要な措置を講じている（「不当に」「適正に」「適切に」「必要な」を含む判断を要する事項）。 -/
@[provision "13_3_2/1", term "内閣府令で定めるところにより、当該業務に関する情報を適正に管理し、かつ、当該業務の実施状況を適切に監視するための体制の整備その他必要な措置を講じ"
    en "in accordance with Cabinet Office Ordinance, establish systems to properly manage information on the business and appropriately monitor its conduct, and take other necessary measures"
    status "open"]
def «第十三条の三の二の体制の整備その他必要な措置を講じている» (w : «第十三条の三の二の事実»)
    («当該銀行» : Ref «民法».«人») : Prop :=
  w.«顧客の利益の保護のための体制の整備その他必要な措置を講じている» «当該銀行» = true

instance (w : «第十三条の三の二の事実») (b : Ref «民法».«人») :
    Decidable («第十三条の三の二の体制の整備その他必要な措置を講じている» w b) := by
  unfold «第十三条の三の二の体制の整備その他必要な措置を講じている»; infer_instance

/-- 第一項の義務を満たす: 義務が生じていれば、措置を講じており、対象となる取引のそれぞれがその措置の対象と
されている。 -/
@[provision "13_3_2/1"]
def «第十三条の三の二第一項の措置義務を満たす» (w : «第十三条の三の二の事実») («当該銀行» : Ref «民法».«人») :
    Prop :=
  ∀ _d ∈ («第十三条の三の二第一項の措置義務» w «当該銀行»).toList,
    «第十三条の三の二の体制の整備その他必要な措置を講じている» w «当該銀行» ∧
    ∀ t ∈ w.«第十三条の三の二の当該銀行に係る取引» «当該銀行»,
      «第十三条の三の二第一項の対象となる取引» w «当該銀行» t →
        w.«当該取引が顧客の利益の保護のための措置の対象とされている» t = true

instance (w : «第十三条の三の二の事実») (b : Ref «民法».«人») :
    Decidable («第十三条の三の二第一項の措置義務を満たす» w b) := by
  unfold «第十三条の三の二第一項の措置義務を満たす»; infer_instance

end «銀行法»
