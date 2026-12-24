import Horei
import Law.L129AC0000000089.Persons
import Law.L323AC0000000120.Organs
import Law.L356AC0000000059.Art2
import Law.L356AC0000000059.Art16_2
import Law.L356AC0000000059.Art52_29

/-! # 銀行法 第五十二条の二十一の三（顧客の利益の保護のための体制整備）

第一項（銀行持株会社が顧客の利益の保護のための体制の整備その他必要な措置を講ずる義務）、第二項
（銀行持株会社の「親金融機関等」）及び第三項（銀行持株会社の「子金融機関等」）を符号化する。

読み方（関係による符号化、`Horei.Relation`）:

* 銀行持株会社、親金融機関等・子金融機関等となる者、取引を行う者、業務を行う者はいずれも人
  （`Ref «民法».«人»`）である。銀行、銀行持株会社、子会社、銀行代理業者、所属銀行、議決権の過半数の保有は
  第二条の定義による。金融商品取引業者・保険会社は第十六条の二の外部の定義（`«金融商品取引業者»`・
  `«保険会社»`）を用いる。旧符号化の `«関係者»`・`«主体»`・`«番号»`、`«第五十二条の二十一の三の金融機関等の事実»`
  （会社の事実の写しを持つ記録）及び `«第五十二条の二十一の三の銀行持株会社の事実»`（関係者の記録と番号）は
  なくなつた。
* 第二項・第三項の事実は `«第五十二条の二十一の三の金融機関等の事実»`（第十六条の二の `«第十六条の二の事実»`
  を拡張する状況）に置く。「その他の当該銀行持株会社と密接な関係を有する者として政令で定める者」は銀行持株会社と
  その者の二人の事実、「その他政令で定める金融業を行う者」はその者の事実であり、いずれも委任事項
  （銀行法施行令第十六条の二の二第一項〜第四項。同条が本条を参照するので PLACEHOLDER とする。）である。
  例示の「総株主（等）の議決権の過半数を保有している」は第二条第八項の `«過半数の議決権を保有する»` で判断し、
  政令で定める者との論理和とする。
* 第一項の取引は実体（`«第五十二条の二十一の三の取引»`）、業務は第二条第二十五項の実体 `«業務»`（`Ref «業務»`）である。
  ある者が行う取引（`«第五十二条の二十一の三_行う取引»`）、取引に伴い顧客の利益が害されるおそれのある業務、
  業務を行う者、業務が銀行業・銀行代理業・内閣府令で定める業務であるかを問う。旧符号化では一の取引につき業務は一つであつたが、一の取引に伴い複数の業務の
  顧客の利益が害されるおそれがあり得るので、業務の一覧とした。
* 「銀行業、銀行代理業その他の内閣府令で定める業務」は業務についての真偽（銀行業、銀行代理業）と、その業務を行う者
  （子会社である銀行等）とその業務についての委任事項の論理和とする。委任事項は銀行法施行規則第三十四条の十四の六が
  銀行関連業務（第十四条の十一の三の二: その者が法第十条から第十二条までにより営むことができる業務）と定め、
  `defines` で答えるので、業務を行う者と業務の二つを受け取る。
* 措置を講ずる義務は銀行持株会社が負い、特定の者に対して負うものではなく、期限の定めがないので `.continuing`
  とする。講じたかどうか（「不当に」「適正に」「適切に」「必要な」、内閣府令で定めるところ（施行規則第三十四条の
  十四の七））は判断を要する入力とし、さらに対象となる取引とそれに係る業務のそれぞれが当該銀行持株会社の措置の
  対象とされていることを求める。
* 「当該銀行持株会社の子会社である銀行」（第一項、第三項括弧書）は第五十二条の二十九の定義
  `«第五十二条の二十九_子会社である銀行»` で判断する。
* 当該銀行持株会社の子会社である銀行を所属銀行とする銀行代理業者は、この状況の人（`«この状況の人»`）のうちに
  その所属銀行を求める。取引を行う者は、この状況の人のうちから求める。
-/


open Horei

namespace «銀行法»

instrument "356AC0000000059" "356AC0000000059_20260812_508AC0000000064" "法律" "銀行法"

/-! ## 事実 -/

/-- 第一項: 子会社である銀行、銀行代理業者、親金融機関等又は子金融機関等が行う一の取引。 -/
@[provision "52_21_3/1", term "取引" en "transaction", entity]
structure «第五十二条の二十一の三の取引» where
  deriving Repr, DecidableEq

/-- 第二項・第三項の判断に必要な、銀行持株会社と親金融機関等又は子金融機関等となり得る者に関する事実。銀行、
子会社、銀行持株会社、議決権、金融商品取引業者・保険会社は第十六条の二の状況による。 -/
@[provision "52_21_3", situation]
structure «第五十二条の二十一の三の金融機関等の事実» extends «第十六条の二の事実» where
  /-- 第二項: その者が、当該銀行持株会社と密接な関係を有する者として政令で定める者（銀行法施行令第十六条の二の二
  第一項）に該当するか。 -/
  «第五十二条の二十一の三第二項の政令で定める者に該当する» :
    («銀行持株会社» : Ref «民法».«人») → («者» : Ref «民法».«人») → Bool
  /-- 第二項: その者が、政令で定める金融業を行う者（銀行法施行令第十六条の二の二第二項）に該当するか。 -/
  «第五十二条の二十一の三第二項の政令で定める金融業を行う者に該当する» : Ref «民法».«人» → Bool
  /-- 第三項: その者が、当該銀行持株会社と密接な関係を有する者として政令で定める者（銀行法施行令第十六条の二の二
  第三項）に該当するか。 -/
  «第五十二条の二十一の三第三項の政令で定める者に該当する» :
    («銀行持株会社» : Ref «民法».«人») → («者» : Ref «民法».«人») → Bool
  /-- 第三項: その者が、政令で定める金融業を行う者（銀行法施行令第十六条の二の二第四項）に該当するか。 -/
  «第五十二条の二十一の三第三項の政令で定める金融業を行う者に該当する» : Ref «民法».«人» → Bool
attribute [provision "52_21_3/2", term "当該銀行持株会社と密接な関係を有する者として政令で定める者" en "person specified by Cabinet Order as closely related to the bank holding company"] «銀行法».«第五十二条の二十一の三の金融機関等の事実».«第五十二条の二十一の三第二項の政令で定める者に該当する»
attribute [provision "52_21_3/2", term "政令で定める金融業を行う者" en "person engaged in financial business specified by Cabinet Order"] «銀行法».«第五十二条の二十一の三の金融機関等の事実».«第五十二条の二十一の三第二項の政令で定める金融業を行う者に該当する»
attribute [provision "52_21_3/3", term "当該銀行持株会社と密接な関係を有する者として政令で定める者" en "person specified by Cabinet Order as closely related to the bank holding company"] «銀行法».«第五十二条の二十一の三の金融機関等の事実».«第五十二条の二十一の三第三項の政令で定める者に該当する»
attribute [provision "52_21_3/3", term "政令で定める金融業を行う者" en "person engaged in financial business specified by Cabinet Order"] «銀行法».«第五十二条の二十一の三の金融機関等の事実».«第五十二条の二十一の三第三項の政令で定める金融業を行う者に該当する»

/-- 第一項の判断に必要な事実。親金融機関等・子金融機関等は第二項・第三項の状況、銀行代理業者・所属銀行は第二条の
状況による。 -/
@[provision "52_21_3/1", situation]
structure «第五十二条の二十一の三の事実» extends «第五十二条の二十一の三の金融機関等の事実», «銀行代理業の事実» where
  /-- その者が行う取引（すべてを挙げる。）。 -/
  «第五十二条の二十一の三_行う取引» : Ref «民法».«人» → List (Ref «第五十二条の二十一の三の取引»)
  /-- 当該取引に伴い顧客の利益が害されるおそれのある業務（すべてを挙げる。）。 -/
  «第五十二条の二十一の三_取引に伴い顧客の利益が害されるおそれのある業務» :
    Ref «第五十二条の二十一の三の取引» → List (Ref «業務»)
  /-- その業務を行う者。 -/
  «第五十二条の二十一の三_業務を行う者» : Ref «業務» → Ref «民法».«人»
  /-- その業務が銀行業であるか。 -/
  «第五十二条の二十一の三_銀行業である» : Ref «業務» → Bool
  /-- その業務が銀行代理業であるか。 -/
  «第五十二条の二十一の三_銀行代理業である» : Ref «業務» → Bool
  /-- その業務が、その業務を行う者（子会社である銀行等）について、その他の内閣府令で定める業務（銀行法施行規則
  第三十四条の十四の六: 銀行関連業務）であるか（委任事項）。 -/
  «第五十二条の二十一の三_内閣府令で定める業務である» : («業務を行う者» : Ref «民法».«人») → («業務» : Ref «業務») → Bool
  /-- 当該取引に伴い当該業務に係る顧客の利益が不当に害されることのないよう、当該銀行持株会社が講じた体制の整備
  その他の措置の対象とされているか。 -/
  «第五十二条の二十一の三_措置の対象とされている» :
    («銀行持株会社» : Ref «民法».«人») → («取引» : Ref «第五十二条の二十一の三の取引») →
      («業務» : Ref «業務») → Bool
  /-- 内閣府令で定めるところにより、業務に関する情報を適正に管理し、かつ、業務の実施状況を適切に監視するための
  体制の整備その他必要な措置を講じているか（判断を要する事項）。 -/
  «第五十二条の二十一の三_体制の整備その他必要な措置を講じている» : Ref «民法».«人» → Bool
attribute [provision "52_21_3/1", term "その子会社である銀行、当該銀行持株会社の子会社である銀行を所属銀行とする銀行代理業者又は当該銀行持株会社の親金融機関等若しくは子金融機関等が行う取引" en "transactions conducted by its subsidiary bank, a bank agent whose principal bank is such a subsidiary bank, or its parent or subsidiary financial institution, etc."] «銀行法».«第五十二条の二十一の三の事実».«第五十二条の二十一の三_行う取引»
attribute [provision "52_21_3/1", term "顧客の利益が不当に害される" en "customers' interests are unjustly harmed"] «銀行法».«第五十二条の二十一の三の事実».«第五十二条の二十一の三_取引に伴い顧客の利益が害されるおそれのある業務»
attribute [provision "52_21_3/1", term "当該銀行持株会社の子会社である銀行、当該銀行持株会社の子会社である銀行を所属銀行とする銀行代理業者又は当該銀行持株会社の子金融機関等が行う業務（銀行業、銀行代理業その他の内閣府令で定める業務に限る。）" en "business conducted by its subsidiary bank, a bank agent whose principal bank is such a subsidiary bank, or its subsidiary financial institution, etc. (limited to banking business, bank agency service and other business specified by Cabinet Office Ordinance)"] «銀行法».«第五十二条の二十一の三の事実».«第五十二条の二十一の三_業務を行う者»
attribute [provision "52_21_3/1", term "銀行業" en "banking business"] «銀行法».«第五十二条の二十一の三の事実».«第五十二条の二十一の三_銀行業である»
attribute [provision "52_21_3/1", term "銀行代理業" context "銀行代理業その他の内閣府令で定める業務に限る" en "bank agency service"] «銀行法».«第五十二条の二十一の三の事実».«第五十二条の二十一の三_銀行代理業である»
attribute [provision "52_21_3/1", term "内閣府令で定める業務" en "business specified by Cabinet Office Ordinance" status "delegated"] «銀行法».«第五十二条の二十一の三の事実».«第五十二条の二十一の三_内閣府令で定める業務である»
attribute [provision "52_21_3/1", term "顧客の利益が不当に害されることのないよう" actor "銀行持株会社" en "so that customers' interests are not unjustly harmed (the measures cover the transaction and business)"] «銀行法».«第五十二条の二十一の三の事実».«第五十二条の二十一の三_措置の対象とされている»
attribute [provision "52_21_3/1", term "内閣府令で定めるところにより、当該業務に関する情報を適正に管理し、かつ、当該業務の実施状況を適切に監視するための体制の整備その他必要な措置を講じ" en "takes measures, as specified by Cabinet Office Ordinance, including establishing systems for properly managing information on the business and appropriately monitoring its conduct"] «銀行法».«第五十二条の二十一の三の事実».«第五十二条の二十一の三_体制の整備その他必要な措置を講じている»

/-! ## 第二項 親金融機関等 -/

-- Kept as a placeholder: import cycle (銀行法施行令 Art16_2_2 imports this module); the answer is the definition there, linked to this one by a `-- defines` line in that module.
-- PLACEHOLDER 357CO0000000040:16_2_2/1 «第五十二条の二十一の三第二項の政令で定める者»
/-- 第二項: 当該銀行持株会社と密接な関係を有する者として政令で定める者（銀行法施行令第十六条の二の二
第一項）。同令が本条を参照するので入力とする。 -/
@[provision "52_21_3/2", term "当該銀行持株会社と密接な関係を有する者として政令で定める者"
    en "person specified by Cabinet Order as closely related to the bank holding company"
    status "delegated"]
def «第五十二条の二十一の三第二項の政令で定める者» (w : «第五十二条の二十一の三の金融機関等の事実»)
    («銀行持株会社» «者» : Ref «民法».«人») : Prop :=
  w.«第五十二条の二十一の三第二項の政令で定める者に該当する» «銀行持株会社» «者» = true

instance (w : «第五十二条の二十一の三の金融機関等の事実») (h p : Ref «民法».«人») :
    Decidable («第五十二条の二十一の三第二項の政令で定める者» w h p) := by
  unfold «第五十二条の二十一の三第二項の政令で定める者»; infer_instance

-- Kept as a placeholder: import cycle (銀行法施行令 Art16_2_2 imports this module); the answer is the definition there, linked to this one by a `-- defines` line in that module.
-- PLACEHOLDER 357CO0000000040:16_2_2/2 «第五十二条の二十一の三第二項の政令で定める金融業を行う者»
/-- 第二項: その他政令で定める金融業を行う者（銀行法施行令第十六条の二の二第二項。同令が本条を参照するので
入力）。 -/
@[provision "52_21_3/2", term "政令で定める金融業を行う者"
    en "person engaged in financial business specified by Cabinet Order"
    status "delegated"]
def «第五十二条の二十一の三第二項の政令で定める金融業を行う者» (w : «第五十二条の二十一の三の金融機関等の事実»)
    («者» : Ref «民法».«人») : Prop :=
  w.«第五十二条の二十一の三第二項の政令で定める金融業を行う者に該当する» «者» = true

instance (w : «第五十二条の二十一の三の金融機関等の事実») (p : Ref «民法».«人») :
    Decidable («第五十二条の二十一の三第二項の政令で定める金融業を行う者» w p) := by
  unfold «第五十二条の二十一の三第二項の政令で定める金融業を行う者»; infer_instance

/-- 第二項: 銀行持株会社の総株主の議決権の過半数を保有している者その他の当該銀行持株会社と密接な関係を
有する者として政令で定める者。 -/
@[provision "52_21_3/2", term "銀行持株会社の総株主の議決権の過半数を保有している者その他の当該銀行持株会社と密接な関係を有する者として政令で定める者"
    en "a person holding a majority of the voting rights of all shareholders of the bank holding company or other person specified by Cabinet Order as closely related to the bank holding company"]
def «第五十二条の二十一の三第二項の密接な関係を有する者» (w : «第五十二条の二十一の三の金融機関等の事実»)
    («銀行持株会社» «者» : Ref «民法».«人») : Prop :=
  «過半数の議決権を保有する» w.«to子会社の事実» [«者»] «銀行持株会社» ∨
  «第五十二条の二十一の三第二項の政令で定める者» w «銀行持株会社» «者»

instance (w : «第五十二条の二十一の三の金融機関等の事実») (h p : Ref «民法».«人») :
    Decidable («第五十二条の二十一の三第二項の密接な関係を有する者» w h p) := by
  unfold «第五十二条の二十一の三第二項の密接な関係を有する者»; infer_instance

/-- 第二項: 銀行、金融商品取引業者、保険会社その他政令で定める金融業を行う者。 -/
@[provision "52_21_3/2", term "銀行、金融商品取引業者、保険会社その他政令で定める金融業を行う者"
    en "a bank, financial instruments business operator, insurance company or other person engaged in financial business specified by Cabinet Order"]
def «第五十二条の二十一の三第二項の金融業を行う者» (w : «第五十二条の二十一の三の金融機関等の事実»)
    («者» : Ref «民法».«人») : Prop :=
  «銀行» w.«to銀行の事実» «者» ∨ «金融商品取引業者» w.«to第十六条の二の事実» «者» ∨
  «保険会社» w.«to第十六条の二の事実» «者» ∨
  «第五十二条の二十一の三第二項の政令で定める金融業を行う者» w «者»

instance (w : «第五十二条の二十一の三の金融機関等の事実») (p : Ref «民法».«人») :
    Decidable («第五十二条の二十一の三第二項の金融業を行う者» w p) := by
  unfold «第五十二条の二十一の三第二項の金融業を行う者»; infer_instance

/-- 第二項: 前項の「親金融機関等」とは、銀行持株会社の総株主の議決権の過半数を保有している者その他の
当該銀行持株会社と密接な関係を有する者として政令で定める者のうち、銀行、金融商品取引業者、保険会社その他
政令で定める金融業を行う者をいう。「親金融機関等」は「銀行持株会社」の親金融機関等である（当該銀行持株会社
自身を除く。）。 -/
@[provision "52_21_3/2", term "前項の「親金融機関等」とは、銀行持株会社の総株主の議決権の過半数を保有している者その他の当該銀行持株会社と密接な関係を有する者として政令で定める者のうち、銀行、金融商品取引業者、保険会社その他政令で定める金融業を行う者をいう"
    en "\"parent financial institution, etc.\" in the preceding paragraph means a bank, financial instruments business operator, insurance company or other person engaged in financial business specified by Cabinet Order, among persons holding a majority of the voting rights of all shareholders of the bank holding company and other persons specified by Cabinet Order as closely related to it"]
def «銀行持株会社の親金融機関等» (w : «第五十二条の二十一の三の金融機関等の事実»)
    («銀行持株会社» «親金融機関等» : Ref «民法».«人») : Prop :=
  «銀行法».«銀行持株会社» w.«to持株会社の事実» «銀行持株会社» ∧
  «親金融機関等» ≠ «銀行持株会社» ∧
  «第五十二条の二十一の三第二項の密接な関係を有する者» w «銀行持株会社» «親金融機関等» ∧
  «第五十二条の二十一の三第二項の金融業を行う者» w «親金融機関等»

instance (w : «第五十二条の二十一の三の金融機関等の事実») (h p : Ref «民法».«人») :
    Decidable («銀行持株会社の親金融機関等» w h p) := by
  unfold «銀行持株会社の親金融機関等»; infer_instance

/-! ## 第三項 子金融機関等 -/

-- Kept as a placeholder: import cycle (銀行法施行令 Art16_2_2 imports this module); the answer is the definition there, linked to this one by a `-- defines` line in that module.
-- PLACEHOLDER 357CO0000000040:16_2_2/3 «第五十二条の二十一の三第三項の政令で定める者»
/-- 第三項: 当該銀行持株会社と密接な関係を有する者として政令で定める者（銀行法施行令第十六条の二の二
第三項。同令が本条を参照するので入力）。 -/
@[provision "52_21_3/3", term "当該銀行持株会社と密接な関係を有する者として政令で定める者"
    en "person specified by Cabinet Order as closely related to the bank holding company"
    status "delegated"]
def «第五十二条の二十一の三第三項の政令で定める者» (w : «第五十二条の二十一の三の金融機関等の事実»)
    («銀行持株会社» «者» : Ref «民法».«人») : Prop :=
  w.«第五十二条の二十一の三第三項の政令で定める者に該当する» «銀行持株会社» «者» = true

instance (w : «第五十二条の二十一の三の金融機関等の事実») (h p : Ref «民法».«人») :
    Decidable («第五十二条の二十一の三第三項の政令で定める者» w h p) := by
  unfold «第五十二条の二十一の三第三項の政令で定める者»; infer_instance

-- Kept as a placeholder: import cycle (銀行法施行令 Art16_2_2 imports this module); the answer is the definition there, linked to this one by a `-- defines` line in that module.
-- PLACEHOLDER 357CO0000000040:16_2_2/4 «第五十二条の二十一の三第三項の政令で定める金融業を行う者»
/-- 第三項: その他政令で定める金融業を行う者（銀行法施行令第十六条の二の二第四項。同令が本条を参照するので
入力）。 -/
@[provision "52_21_3/3", term "政令で定める金融業を行う者"
    en "person engaged in financial business specified by Cabinet Order"
    status "delegated"]
def «第五十二条の二十一の三第三項の政令で定める金融業を行う者» (w : «第五十二条の二十一の三の金融機関等の事実»)
    («者» : Ref «民法».«人») : Prop :=
  w.«第五十二条の二十一の三第三項の政令で定める金融業を行う者に該当する» «者» = true

instance (w : «第五十二条の二十一の三の金融機関等の事実») (p : Ref «民法».«人») :
    Decidable («第五十二条の二十一の三第三項の政令で定める金融業を行う者» w p) := by
  unfold «第五十二条の二十一の三第三項の政令で定める金融業を行う者»; infer_instance

/-- 第三項: 銀行持株会社が総株主等の議決権の過半数を保有している者その他の当該銀行持株会社と密接な
関係を有する者として政令で定める者。 -/
@[provision "52_21_3/3", term "銀行持株会社が総株主等の議決権の過半数を保有している者その他の当該銀行持株会社と密接な関係を有する者として政令で定める者"
    en "a person in which the bank holding company holds a majority of the voting rights of all shareholders, etc. or other person specified by Cabinet Order as closely related to the bank holding company"]
def «第五十二条の二十一の三第三項の密接な関係を有する者» (w : «第五十二条の二十一の三の金融機関等の事実»)
    («銀行持株会社» «者» : Ref «民法».«人») : Prop :=
  «過半数の議決権を保有する» w.«to子会社の事実» [«銀行持株会社»] «者» ∨
  «第五十二条の二十一の三第三項の政令で定める者» w «銀行持株会社» «者»

instance (w : «第五十二条の二十一の三の金融機関等の事実») (h p : Ref «民法».«人») :
    Decidable («第五十二条の二十一の三第三項の密接な関係を有する者» w h p) := by
  unfold «第五十二条の二十一の三第三項の密接な関係を有する者»; infer_instance

/-- 第三項: 銀行（当該銀行持株会社の子会社である銀行を除く。）、金融商品取引業者、保険会社その他政令で
定める金融業を行う者。 -/
@[provision "52_21_3/3", term "銀行（当該銀行持株会社の子会社である銀行を除く。）、金融商品取引業者、保険会社その他政令で定める金融業を行う者"
    en "a bank (excluding a subsidiary bank of the bank holding company), financial instruments business operator, insurance company or other person engaged in financial business specified by Cabinet Order"]
def «第五十二条の二十一の三第三項の金融業を行う者» (w : «第五十二条の二十一の三の金融機関等の事実»)
    («銀行持株会社» «者» : Ref «民法».«人») : Prop :=
  («銀行» w.«to銀行の事実» «者» ∧ ¬ «第五十二条の二十九_子会社である銀行» w.«to持株会社の事実» «銀行持株会社» «者») ∨
  «金融商品取引業者» w.«to第十六条の二の事実» «者» ∨
  «保険会社» w.«to第十六条の二の事実» «者» ∨
  «第五十二条の二十一の三第三項の政令で定める金融業を行う者» w «者»

instance (w : «第五十二条の二十一の三の金融機関等の事実») (h p : Ref «民法».«人») :
    Decidable («第五十二条の二十一の三第三項の金融業を行う者» w h p) := by
  unfold «第五十二条の二十一の三第三項の金融業を行う者»; infer_instance

/-- 第三項: 第一項の「子金融機関等」とは、銀行持株会社が総株主等の議決権の過半数を保有している者その他
の当該銀行持株会社と密接な関係を有する者として政令で定める者のうち、銀行（当該銀行持株会社の子会社である
銀行を除く。）、金融商品取引業者、保険会社その他政令で定める金融業を行う者をいう。「子金融機関等」は
「銀行持株会社」の子金融機関等である（当該銀行持株会社自身を除く。）。 -/
@[provision "52_21_3/3", term "第一項の「子金融機関等」とは、銀行持株会社が総株主等の議決権の過半数を保有している者その他の当該銀行持株会社と密接な関係を有する者として政令で定める者のうち、銀行（当該銀行持株会社の子会社である銀行を除く。）、金融商品取引業者、保険会社その他政令で定める金融業を行う者をいう"
    en "\"subsidiary financial institution, etc.\" in paragraph (1) means a bank (excluding a subsidiary bank of the bank holding company), financial instruments business operator, insurance company or other person engaged in financial business specified by Cabinet Order, among persons in which the bank holding company holds a majority of the voting rights of all shareholders, etc. and other persons specified by Cabinet Order as closely related to it"]
def «銀行持株会社の子金融機関等» (w : «第五十二条の二十一の三の金融機関等の事実»)
    («銀行持株会社» «子金融機関等» : Ref «民法».«人») : Prop :=
  «銀行法».«銀行持株会社» w.«to持株会社の事実» «銀行持株会社» ∧
  «子金融機関等» ≠ «銀行持株会社» ∧
  «第五十二条の二十一の三第三項の密接な関係を有する者» w «銀行持株会社» «子金融機関等» ∧
  «第五十二条の二十一の三第三項の金融業を行う者» w «銀行持株会社» «子金融機関等»

instance (w : «第五十二条の二十一の三の金融機関等の事実») (h p : Ref «民法».«人») :
    Decidable («銀行持株会社の子金融機関等» w h p) := by
  unfold «銀行持株会社の子金融機関等»; infer_instance

/-! ## 第一項 体制整備 -/

/-- 第一項: 者 p が、銀行持株会社 h の親金融機関等である。 -/
@[provision "52_21_3/1", term "当該銀行持株会社の親金融機関等"
    en "parent financial institution, etc. of the bank holding company"]
def «第五十二条の二十一の三の親金融機関等である» (w : «第五十二条の二十一の三の事実»)
    («銀行持株会社» p : Ref «民法».«人») : Prop :=
  «銀行持株会社の親金融機関等» w.«to第五十二条の二十一の三の金融機関等の事実» «銀行持株会社» p

instance (w : «第五十二条の二十一の三の事実») (h p : Ref «民法».«人») :
    Decidable («第五十二条の二十一の三の親金融機関等である» w h p) := by
  unfold «第五十二条の二十一の三の親金融機関等である»; infer_instance

/-- 第一項: 者 p が、銀行持株会社 h の子金融機関等である。 -/
@[provision "52_21_3/1", term "子金融機関等" context "若しくは子金融機関等が行う取引"
    en "subsidiary financial institution, etc."]
def «第五十二条の二十一の三の子金融機関等である» (w : «第五十二条の二十一の三の事実»)
    («銀行持株会社» p : Ref «民法».«人») : Prop :=
  «銀行持株会社の子金融機関等» w.«to第五十二条の二十一の三の金融機関等の事実» «銀行持株会社» p

instance (w : «第五十二条の二十一の三の事実») (h p : Ref «民法».«人») :
    Decidable («第五十二条の二十一の三の子金融機関等である» w h p) := by
  unfold «第五十二条の二十一の三の子金融機関等である»; infer_instance

/-- 第一項: 者 p が、銀行持株会社 h の子会社である銀行である。 -/
@[provision "52_21_3/1", term "その子会社である銀行"
    en "its subsidiary bank"]
def «第五十二条の二十一の三の子会社である銀行» (w : «第五十二条の二十一の三の事実»)
    («銀行持株会社» p : Ref «民法».«人») : Prop :=
  «第五十二条の二十九_子会社である銀行» w.«to持株会社の事実» «銀行持株会社» p

instance (w : «第五十二条の二十一の三の事実») (h p : Ref «民法».«人») :
    Decidable («第五十二条の二十一の三の子会社である銀行» w h p) := by
  unfold «第五十二条の二十一の三の子会社である銀行»; infer_instance

/-- 第一項: 者 p が、銀行持株会社 h の子会社である銀行を所属銀行とする銀行代理業者である（所属銀行は
この状況の人のうちに求める。）。 -/
@[provision "52_21_3/1", term "当該銀行持株会社の子会社である銀行を所属銀行とする銀行代理業者" context "当該銀行持株会社の子会社である銀行を所属銀行とする銀行代理業者又は当該銀行持株会社の親金融機関等"
    en "bank agent whose principal bank is a subsidiary bank of the bank holding company"]
def «第五十二条の二十一の三の子会社銀行を所属銀行とする銀行代理業者» (w : «第五十二条の二十一の三の事実»)
    («銀行持株会社» p : Ref «民法».«人») : Prop :=
  «銀行代理業者» w.«to銀行代理業の事実» p ∧
  ∃ b ∈ w.«この状況の人»,
    «第五十二条の二十一の三の子会社である銀行» w «銀行持株会社» b ∧ «所属銀行» w.«to銀行代理業の事実» p b

instance (w : «第五十二条の二十一の三の事実») (h p : Ref «民法».«人») :
    Decidable («第五十二条の二十一の三の子会社銀行を所属銀行とする銀行代理業者» w h p) := by
  unfold «第五十二条の二十一の三の子会社銀行を所属銀行とする銀行代理業者»; infer_instance

/-- 第一項: 取引を行う者: 当該銀行持株会社の子会社である銀行、当該子会社である銀行を所属銀行とする銀行代理
業者又は当該銀行持株会社の親金融機関等若しくは子金融機関等。 -/
@[provision "52_21_3/1", term "その子会社である銀行、当該銀行持株会社の子会社である銀行を所属銀行とする銀行代理業者又は当該銀行持株会社の親金融機関等若しくは子金融機関等"
    en "its subsidiary bank, a bank agent whose principal bank is such a subsidiary bank, or its parent or subsidiary financial institution, etc."]
def «第五十二条の二十一の三の取引を行う者に当たる» (w : «第五十二条の二十一の三の事実»)
    («銀行持株会社» p : Ref «民法».«人») : Prop :=
  «第五十二条の二十一の三の子会社である銀行» w «銀行持株会社» p ∨
  «第五十二条の二十一の三の子会社銀行を所属銀行とする銀行代理業者» w «銀行持株会社» p ∨
  «第五十二条の二十一の三の親金融機関等である» w «銀行持株会社» p ∨
  «第五十二条の二十一の三の子金融機関等である» w «銀行持株会社» p

instance (w : «第五十二条の二十一の三の事実») (h p : Ref «民法».«人») :
    Decidable («第五十二条の二十一の三の取引を行う者に当たる» w h p) := by
  unfold «第五十二条の二十一の三の取引を行う者に当たる»; infer_instance

/-- 第一項: 顧客の利益が保護される業務を行う者: 当該銀行持株会社の子会社である銀行、当該子会社である銀行を
所属銀行とする銀行代理業者又は当該銀行持株会社の子金融機関等。 -/
@[provision "52_21_3/1", term "当該銀行持株会社の子会社である銀行、当該銀行持株会社の子会社である銀行を所属銀行とする銀行代理業者又は当該銀行持株会社の子金融機関等"
    en "its subsidiary bank, a bank agent whose principal bank is such a subsidiary bank, or its subsidiary financial institution, etc."]
def «第五十二条の二十一の三の業務を行う者に当たる» (w : «第五十二条の二十一の三の事実»)
    («銀行持株会社» p : Ref «民法».«人») : Prop :=
  «第五十二条の二十一の三の子会社である銀行» w «銀行持株会社» p ∨
  «第五十二条の二十一の三の子会社銀行を所属銀行とする銀行代理業者» w «銀行持株会社» p ∨
  «第五十二条の二十一の三の子金融機関等である» w «銀行持株会社» p

instance (w : «第五十二条の二十一の三の事実») (h p : Ref «民法».«人») :
    Decidable («第五十二条の二十一の三の業務を行う者に当たる» w h p) := by
  unfold «第五十二条の二十一の三の業務を行う者に当たる»; infer_instance

-- Kept as a placeholder: import cycle (銀行法施行規則 Art34_14_6 imports this module); the answer is the definition there, linked to this one by a `-- defines` line in that module.
-- PLACEHOLDER 357M50000040010:34_14_6 «第五十二条の二十一の三第一項_その他の内閣府令で定める業務»
/-- 第一項括弧書: 業務が、その業務を行う者について、その他の内閣府令で定める業務である（委任事項。銀行法施行規則
第三十四条の十四の六が、その者が営むことができる銀行関連業務と定める。同条が本条を参照するので入力）。 -/
@[provision "52_21_3/1", term "その他の内閣府令で定める業務"
    en "other business specified by Cabinet Office Ordinance" status "delegated"]
def «第五十二条の二十一の三第一項_その他の内閣府令で定める業務» (w : «第五十二条の二十一の三の事実»)
    («業務を行う者» : Ref «民法».«人») (u : Ref «業務») : Prop :=
  w.«第五十二条の二十一の三_内閣府令で定める業務である» «業務を行う者» u = true

instance (w : «第五十二条の二十一の三の事実») (p : Ref «民法».«人») (u : Ref «業務») :
    Decidable («第五十二条の二十一の三第一項_その他の内閣府令で定める業務» w p u) := by
  unfold «第五十二条の二十一の三第一項_その他の内閣府令で定める業務»; infer_instance

/-- 第一項括弧書: 銀行業、銀行代理業その他の内閣府令で定める業務（銀行業、銀行代理業と、その業務を行う者についての
委任事項の組合せ）。 -/
@[provision "52_21_3/1", term "銀行業、銀行代理業その他の内閣府令で定める業務"
    en "banking business, bank agency service and other business specified by Cabinet Office Ordinance"]
def «第五十二条の二十一の三第一項の内閣府令で定める業務» (w : «第五十二条の二十一の三の事実»)
    (u : Ref «業務») : Prop :=
  w.«第五十二条の二十一の三_銀行業である» u = true ∨ w.«第五十二条の二十一の三_銀行代理業である» u = true ∨
    «第五十二条の二十一の三第一項_その他の内閣府令で定める業務» w (w.«第五十二条の二十一の三_業務を行う者» u) u

instance (w : «第五十二条の二十一の三の事実») (u : Ref «業務») :
    Decidable («第五十二条の二十一の三第一項の内閣府令で定める業務» w u) := by
  unfold «第五十二条の二十一の三第一項の内閣府令で定める業務»; infer_instance

/-- 第一項: 「取引を行う者」が行う取引 t が、それに伴い顧客の利益が害されるおそれのある業務 u について措置の
対象となる取引である（子会社である銀行等が行う取引に伴い、子会社である銀行、銀行代理業者又は子金融機関等が
行う内閣府令で定める業務に係る顧客の利益が害されるおそれがある。）。 -/
@[provision "52_21_3/1", term "その子会社である銀行、当該銀行持株会社の子会社である銀行を所属銀行とする銀行代理業者又は当該銀行持株会社の親金融機関等若しくは子金融機関等が行う取引に伴い、当該銀行持株会社の子会社である銀行、当該銀行持株会社の子会社である銀行を所属銀行とする銀行代理業者又は当該銀行持株会社の子金融機関等が行う業務（銀行業、銀行代理業その他の内閣府令で定める業務に限る。）に係る顧客の利益が不当に害されることのないよう"
    en "transactions by those persons accompanied by business of those persons whose customers' interests are to be protected from unjust harm"]
def «第五十二条の二十一の三第一項の対象となる取引» (w : «第五十二条の二十一の三の事実»)
    («銀行持株会社» «取引を行う者» : Ref «民法».«人») (t : Ref «第五十二条の二十一の三の取引»)
    (u : Ref «業務») : Prop :=
  t ∈ w.«第五十二条の二十一の三_行う取引» «取引を行う者» ∧
  u ∈ w.«第五十二条の二十一の三_取引に伴い顧客の利益が害されるおそれのある業務» t ∧
  «第五十二条の二十一の三第一項の内閣府令で定める業務» w u ∧
  «第五十二条の二十一の三の取引を行う者に当たる» w «銀行持株会社» «取引を行う者» ∧
  «第五十二条の二十一の三の業務を行う者に当たる» w «銀行持株会社» (w.«第五十二条の二十一の三_業務を行う者» u)

instance (w : «第五十二条の二十一の三の事実») (h p : Ref «民法».«人») (t : Ref «第五十二条の二十一の三の取引»)
    (u : Ref «業務») :
    Decidable («第五十二条の二十一の三第一項の対象となる取引» w h p t u) := by
  unfold «第五十二条の二十一の三第一項の対象となる取引»; infer_instance

/-- 第一項: 体制の整備を行う者が銀行持株会社である。 -/
@[provision "52_21_3/1", term "銀行持株会社" context "銀行持株会社は、その子会社である銀行"
    en "bank holding company"]
def «第五十二条の二十一の三の銀行持株会社である» (w : «第五十二条の二十一の三の事実»)
    («銀行持株会社» : Ref «民法».«人») : Prop :=
  «銀行法».«銀行持株会社» w.«to持株会社の事実» «銀行持株会社»

instance (w : «第五十二条の二十一の三の事実») (h : Ref «民法».«人») :
    Decidable («第五十二条の二十一の三の銀行持株会社である» w h) := by
  unfold «第五十二条の二十一の三の銀行持株会社である»; infer_instance

/-- 第一項: 銀行持株会社は、…顧客の利益が不当に害されることのないよう、内閣府令で定めるところにより、当該
業務に関する情報を適正に管理し、かつ、当該業務の実施状況を適切に監視するための体制の整備その他必要な措置
を講じなければならない。銀行持株会社が負い、特定の者に対して負うものではない。期限の定めのない継続的な義務。 -/
@[provision "52_21_3/1", term "銀行持株会社は、その子会社である銀行、当該銀行持株会社の子会社である銀行を所属銀行とする銀行代理業者又は当該銀行持株会社の親金融機関等若しくは子金融機関等が行う取引に伴い、当該銀行持株会社の子会社である銀行、当該銀行持株会社の子会社である銀行を所属銀行とする銀行代理業者又は当該銀行持株会社の子金融機関等が行う業務（銀行業、銀行代理業その他の内閣府令で定める業務に限る。）に係る顧客の利益が不当に害されることのないよう、内閣府令で定めるところにより、当該業務に関する情報を適正に管理し、かつ、当該業務の実施状況を適切に監視するための体制の整備その他必要な措置を講じなければならない"
    en "a bank holding company must, as specified by Cabinet Office Ordinance, establish systems for properly managing information on the business and appropriately monitoring its conduct and take other necessary measures, so that the interests of customers of the business of its subsidiary banks, their bank agents or its subsidiary financial institutions, etc. are not unjustly harmed by transactions of those persons or its parent financial institutions, etc."]
def «第五十二条の二十一の三第一項の措置義務» (w : «第五十二条の二十一の三の事実»)
    («銀行持株会社» : Ref «民法».«人») : Option (Duty «民法».«人» «国家行政組織法».«行政機関») :=
  if «第五十二条の二十一の三の銀行持株会社である» w «銀行持株会社» then
    some { obligor := .person «銀行持株会社», owedTo := .none, deadline := .continuing }
  else none

/-- 第一項: 内閣府令で定めるところにより、情報を適正に管理し、実施状況を適切に監視するための体制の整備その他
必要な措置を講じている（「不当に」「適正に」「適切に」「必要な」を含む判断を要する事項）。 -/
@[provision "52_21_3/1",
    term "内閣府令で定めるところにより、当該業務に関する情報を適正に管理し、かつ、当該業務の実施状況を適切に監視するための体制の整備その他必要な措置を講じ"
    en "takes measures, as specified by Cabinet Office Ordinance, including establishing systems for properly managing information on the business and appropriately monitoring its conduct" status "open"]
def «第五十二条の二十一の三の体制の整備その他必要な措置を講じている» (w : «第五十二条の二十一の三の事実»)
    («銀行持株会社» : Ref «民法».«人») : Prop :=
  w.«第五十二条の二十一の三_体制の整備その他必要な措置を講じている» «銀行持株会社» = true

instance (w : «第五十二条の二十一の三の事実») (h : Ref «民法».«人») :
    Decidable («第五十二条の二十一の三の体制の整備その他必要な措置を講じている» w h) := by
  unfold «第五十二条の二十一の三の体制の整備その他必要な措置を講じている»; infer_instance

/-- 第一項の義務を満たす: 義務が生じていれば、措置を講じており、この状況の人が行う対象となる取引とそれに係る
業務のそれぞれがその措置の対象とされている。 -/
@[provision "52_21_3/1"]
def «第五十二条の二十一の三第一項の措置義務を満たす» (w : «第五十二条の二十一の三の事実»)
    («銀行持株会社» : Ref «民法».«人») : Prop :=
  ∀ _d ∈ («第五十二条の二十一の三第一項の措置義務» w «銀行持株会社»).toList,
    «第五十二条の二十一の三の体制の整備その他必要な措置を講じている» w «銀行持株会社» ∧
    ∀ p ∈ w.«この状況の人», ∀ t ∈ w.«第五十二条の二十一の三_行う取引» p,
      ∀ u ∈ w.«第五十二条の二十一の三_取引に伴い顧客の利益が害されるおそれのある業務» t,
        «第五十二条の二十一の三第一項の対象となる取引» w «銀行持株会社» p t u →
          w.«第五十二条の二十一の三_措置の対象とされている» «銀行持株会社» t u = true

instance (w : «第五十二条の二十一の三の事実») (h : Ref «民法».«人») :
    Decidable («第五十二条の二十一の三第一項の措置義務を満たす» w h) := by
  unfold «第五十二条の二十一の三第一項の措置義務を満たす»; infer_instance

end «銀行法»
