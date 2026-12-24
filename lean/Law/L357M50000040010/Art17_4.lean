import Horei
import Law.L356AC0000000059.Art2
import Law.L356AC0000000059.Art16_2

/-! # 銀行法施行規則 第十七条の四（法第十六条の二第一項の規定等が適用されないこととなる事由）

法第十六条の二第三項本文・ただし書、第五項及び第十二項本文・ただし書に規定する「内閣府令で定める
事由」を定める本条の全項を符号化する。

読み方（関係による符号化。`Horei.Relation`）:

* 会社が銀行の子会社となる原因となつた一の事由（株式等の取得、株式の転換 …）は実体
  `«子会社化の事由»` である。その類型（`«第十七条の四_事由の類型»`、次に掲げる事由のいずれに当たるか）と、取得し又は株式等を所有する者
  （`«第十七条の四_取得し又は株式等を所有する者»`、人）は事由の事実であり、`«第十七条の四の事由の事実»` に置く。
  参照符号化は取得し又は株式等を所有する者を関係者の番号で問うていた。この小さな状況は、銀行持株会社について
  同じ事由を定める第三十四条の十七なども拡張できるよう、法第十六条の二の事実から分けた。
* 「銀行又はその子会社」は法第十六条の二の `«当該銀行又はその子会社»`（第二条の子会社の一覧）で求める。
* 第七号の「法第十六条の二第一項第十二号から第十四号までに掲げる会社」は同条の各号の定義による。
* 法第十六条の二の府令で定める事由（`«銀行法».«第一項を適用しない内閣府令で定める事由»` など）は委任事項である。
  本条の各項の定義は `defines part` でそれに答える。事由が次に掲げる事由のいずれかであるか
  （`«第十七条の四_次に掲げる事由である»`）を問い、その類型はその後ろで読む。
-/


open Horei

namespace «銀行法施行規則»

instrument "357M50000040010" "357M50000040010_20260930_508M60000002086" "府省令" "銀行法施行規則"

/-! ## 事実 -/

/-- 第一項各号・第三項: 次に掲げる事由（株式等の取得その他の、会社が銀行の子会社となる原因となつた事由）の類型。 -/
@[provision "17_4/1"]
inductive «子会社化の事由の類型» where
  /-- 第三項: 担保権の実行による株式等の取得。 -/
  | «担保権の実行による株式等の取得»
  /-- 第一号: 代物弁済の受領による株式等の取得。 -/
  | «代物弁済の受領による株式等の取得»
  /-- 第二号: 所有する議決権を行使することができない株式又は持分に係る議決権の取得。当該銀行又はその子会社の
  意思によらない事象の発生により取得したかは事由の事実 `«第十七条の四_意思によらない事象の発生により取得した»`。 -/
  | «議決権を行使することができない株式等に係る議決権の取得»
  /-- 第三号: 株式を所有する会社の株式の転換（当該株式がその発行会社に取得され、その引換えに他の種類の
  株式が交付されること）。当該銀行又はその子会社の請求によるかは事由の事実 `«第十七条の四_当該銀行又はその子会社の請求による»`。 -/
  | «株式の転換»
  /-- 第四号: 株式等を所有する会社の株式等の併合若しくは分割又は株式無償割当て（会社法第百八十五条）。 -/
  | «株式等の併合若しくは分割又は株式無償割当て»
  /-- 第五号: 株式等を所有する会社の定款の変更による株式等に係る権利の内容又は一単元の株式の数の変更。 -/
  | «定款の変更による権利の内容又は一単元の株式の数の変更»
  /-- 第六号: 株式等を所有する会社の自己の株式等の取得。 -/
  | «会社の自己の株式等の取得»
  /-- 第七号: 法第十六条の二第一項第十二号から第十四号までに掲げる会社による株式等の取得。 -/
  | «第十二号から第十四号までに掲げる会社による株式等の取得»
  deriving Repr, DecidableEq
attribute [provision "17_4/3", term "担保権の実行による株式等の取得" en "acquisition of shares, etc. through enforcement of a security interest"] «銀行法施行規則».«子会社化の事由の類型».«担保権の実行による株式等の取得»
attribute [provision "17_4/1/1", term "代物弁済の受領による株式等の取得" en "acquisition of shares, etc. by acceptance of payment in kind"] «銀行法施行規則».«子会社化の事由の類型».«代物弁済の受領による株式等の取得»
attribute [provision "17_4/1/2", term "議決権を行使することができない株式又は持分に係る議決権の取得" en "acquisition of voting rights attached to non-voting shares or equity interests"] «銀行法施行規則».«子会社化の事由の類型».«議決権を行使することができない株式等に係る議決権の取得»
attribute [provision "17_4/1/3", term "株式の転換" en "conversion of shares"] «銀行法施行規則».«子会社化の事由の類型».«株式の転換»
attribute [provision "17_4/1/4", term "株式等の併合若しくは分割又は株式無償割当て" en "consolidation or split of shares, etc. or allotment of shares without contribution"] «銀行法施行規則».«子会社化の事由の類型».«株式等の併合若しくは分割又は株式無償割当て»
attribute [provision "17_4/1/5", term "定款の変更による株式等に係る権利の内容又は一単元の株式の数の変更" en "change, by amendment of the articles of incorporation, in the content of rights attached to shares, etc. or in the number of shares constituting one unit"] «銀行法施行規則».«子会社化の事由の類型».«定款の変更による権利の内容又は一単元の株式の数の変更»
attribute [provision "17_4/1/6", term "会社の自己の株式等の取得" en "acquisition by a company of its own shares, etc."] «銀行法施行規則».«子会社化の事由の類型».«会社の自己の株式等の取得»
attribute [provision "17_4/1/7", term "第十二号から第十四号までに掲げる会社による株式等の取得" en "acquisition of shares, etc. by a company listed in items (xii) to (xiv)"] «銀行法施行規則».«子会社化の事由の類型».«第十二号から第十四号までに掲げる会社による株式等の取得»

/-- 第一項・第三項: 会社が銀行の子会社となる原因となつた一の事由（株式等の取得その他）。 -/
@[provision "17_4/1", term "事由" context "内閣府令で定める事由" en "ground", entity]
structure «子会社化の事由» where
  deriving Repr, DecidableEq

/-- 第一項・第三項: 子会社化の事由に関する事実。 -/
@[provision "17_4/1", situation]
structure «第十七条の四の事由の事実» where
  /-- 事由が次に掲げる事由（第一項各号・第三項の類型）のいずれかであるか。 -/
  «第十七条の四_次に掲げる事由である» : Ref «子会社化の事由» → Bool
  /-- 事由の類型（次に掲げる事由のいずれかであるときに限り読む。）。 -/
  «第十七条の四_事由の類型» : Ref «子会社化の事由» → «子会社化の事由の類型»
  /-- 株式等を取得し、又は株式等を所有する者（銀行又はその子会社であるかを判定する。第七号にあつては
  株式等を取得した会社）。 -/
  «第十七条の四_取得し又は株式等を所有する者» : Ref «子会社化の事由» → Ref «民法».«人»
  /-- 第二号括弧書: その事由（議決権の取得）が、当該銀行又はその子会社の意思によらない事象の発生により取得するもので
  あるか。 -/
  «第十七条の四_意思によらない事象の発生により取得した» : Ref «子会社化の事由» → Bool
  /-- 第三号括弧書: その事由（株式の転換）が、当該銀行又はその子会社の請求によるものであるか。 -/
  «第十七条の四_当該銀行又はその子会社の請求による» : Ref «子会社化の事由» → Bool
attribute [provision "17_4/1", term "次に掲げる事由" en "is one of the grounds listed below"] «銀行法施行規則».«第十七条の四の事由の事実».«第十七条の四_次に掲げる事由である»
attribute [provision "17_4/1"] «銀行法施行規則».«第十七条の四の事由の事実».«第十七条の四_事由の類型»
attribute [provision "17_4/1/4", term "銀行又はその子会社が株式等を所有する" en "the bank or its subsidiary that owns the shares, etc."] «銀行法施行規則».«第十七条の四の事由の事実».«第十七条の四_取得し又は株式等を所有する者»
attribute [provision "17_4/1/2", term "当該銀行又はその子会社の意思によらない事象の発生により取得する" en "acquired through the occurrence of an event not based on the will of the bank or its subsidiary"] «銀行法施行規則».«第十七条の四の事由の事実».«第十七条の四_意思によらない事象の発生により取得した»
attribute [provision "17_4/1/3", term "当該銀行又はその子会社の請求による場合" en "where made at the request of the bank or its subsidiary"] «銀行法施行規則».«第十七条の四の事由の事実».«第十七条の四_当該銀行又はその子会社の請求による»

/-- 本条の判断に必要な事実: 法第十六条の二の事実と子会社化の事由の事実。 -/
@[provision "17_4", situation]
structure «第十七条の四の事実» extends «銀行法».«第十六条の二の事実», «第十七条の四の事由の事実» where

/-! ## 第一項 -/

/-- 第一項各号: 取得し、又は株式等を所有する者が、当該銀行又はその子会社である。 -/
@[provision "17_4/1/1", term "銀行又はその子会社" en "the bank or its subsidiary"]
def «銀行又はその子会社による» (w : «第十七条の四の事実») («当該銀行» : Ref «民法».«人»)
    («事由» : Ref «子会社化の事由») : Prop :=
  w.«第十七条の四_取得し又は株式等を所有する者» «事由» ∈
    «銀行法».«当該銀行又はその子会社» w.«to子会社の事実» «当該銀行»

instance (w : «第十七条の四の事実») (b : Ref «民法».«人») (e : Ref «子会社化の事由») :
    Decidable («銀行又はその子会社による» w b e) := by
  unfold «銀行又はその子会社による»; infer_instance

/-- 第一項第一号: 銀行又はその子会社の代物弁済の受領による株式等の取得。 -/
@[provision "17_4/1/1", term "銀行又はその子会社の代物弁済の受領による株式等の取得"
    en "acquisition of shares, etc. by the bank or its subsidiary by acceptance of payment in kind"]
def «第十七条の四第一項第一号の事由» (w : «第十七条の四の事実») («当該銀行» : Ref «民法».«人»)
    («事由» : Ref «子会社化の事由») : Prop :=
  «銀行又はその子会社による» w «当該銀行» «事由» ∧
  (w.«第十七条の四_次に掲げる事由である» «事由» = true ∧ w.«第十七条の四_事由の類型» «事由» = .«代物弁済の受領による株式等の取得»)

instance (w : «第十七条の四の事実») (b : Ref «民法».«人») (e : Ref «子会社化の事由») :
    Decidable («第十七条の四第一項第一号の事由» w b e) := by
  unfold «第十七条の四第一項第一号の事由»; infer_instance

/-- 第一項第二号: 銀行又はその子会社が所有する議決権を行使することができない株式又は持分に係る議決権の
取得（当該銀行又はその子会社の意思によらない事象の発生により取得するものに限る。）。 -/
@[provision "17_4/1/2", term "銀行又はその子会社が所有する議決権を行使することができない株式又は持分に係る議決権の取得（当該銀行又はその子会社の意思によらない事象の発生により取得するものに限る。）"
    en "acquisition of voting rights attached to non-voting shares or equity interests owned by the bank or its subsidiary (limited to acquisition through the occurrence of an event not based on the will of the bank or its subsidiary)"]
def «第十七条の四第一項第二号の事由» (w : «第十七条の四の事実») («当該銀行» : Ref «民法».«人»)
    («事由» : Ref «子会社化の事由») : Prop :=
  «銀行又はその子会社による» w «当該銀行» «事由» ∧
  (w.«第十七条の四_次に掲げる事由である» «事由» = true ∧ w.«第十七条の四_事由の類型» «事由» = .«議決権を行使することができない株式等に係る議決権の取得») ∧
  w.«第十七条の四_意思によらない事象の発生により取得した» «事由» = true

instance (w : «第十七条の四の事実») (b : Ref «民法».«人») (e : Ref «子会社化の事由») :
    Decidable («第十七条の四第一項第二号の事由» w b e) := by
  unfold «第十七条の四第一項第二号の事由»; infer_instance

/-- 第一項第三号: 銀行又はその子会社が株式を所有する会社の株式の転換（当該銀行又はその子会社の請求による
場合を除く。）。 -/
@[provision "17_4/1/3", term "銀行又はその子会社が株式を所有する会社の株式の転換（当該株式がその発行会社に取得され、その引換えに他の種類の株式が交付されることをいう。以下同じ。）（当該銀行又はその子会社の請求による場合を除く。）"
    en "conversion of shares of a company in which the bank or its subsidiary owns shares (meaning the acquisition of those shares by their issuer in exchange for shares of another class; the same applies below), except where made at the request of the bank or its subsidiary"]
def «第十七条の四第一項第三号の事由» (w : «第十七条の四の事実») («当該銀行» : Ref «民法».«人»)
    («事由» : Ref «子会社化の事由») : Prop :=
  «銀行又はその子会社による» w «当該銀行» «事由» ∧ (w.«第十七条の四_次に掲げる事由である» «事由» = true ∧ w.«第十七条の四_事由の類型» «事由» = .«株式の転換») ∧
  w.«第十七条の四_当該銀行又はその子会社の請求による» «事由» = false

instance (w : «第十七条の四の事実») (b : Ref «民法».«人») (e : Ref «子会社化の事由») :
    Decidable («第十七条の四第一項第三号の事由» w b e) := by
  unfold «第十七条の四第一項第三号の事由»; infer_instance

/-- 第一項第四号: 銀行又はその子会社が株式等を所有する会社の株式等の併合若しくは分割又は株式無償割当て
（会社法第百八十五条に規定する株式無償割当て）。 -/
@[provision "17_4/1/4", term "銀行又はその子会社が株式等を所有する会社の株式等の併合若しくは分割又は株式無償割当て（会社法第百八十五条に規定する株式無償割当てをいう。以下同じ。）"
    en "consolidation or split of shares, etc. of a company in which the bank or its subsidiary owns shares, etc., or allotment of its shares without contribution (as provided in Article 185 of the Companies Act; the same applies below)"]
def «第十七条の四第一項第四号の事由» (w : «第十七条の四の事実») («当該銀行» : Ref «民法».«人»)
    («事由» : Ref «子会社化の事由») : Prop :=
  «銀行又はその子会社による» w «当該銀行» «事由» ∧
  (w.«第十七条の四_次に掲げる事由である» «事由» = true ∧ w.«第十七条の四_事由の類型» «事由» = .«株式等の併合若しくは分割又は株式無償割当て»)

instance (w : «第十七条の四の事実») (b : Ref «民法».«人») (e : Ref «子会社化の事由») :
    Decidable («第十七条の四第一項第四号の事由» w b e) := by
  unfold «第十七条の四第一項第四号の事由»; infer_instance

/-- 第一項第五号: 銀行又はその子会社が株式等を所有する会社の定款の変更による株式等に係る権利の内容又は
一単元の株式の数の変更。 -/
@[provision "17_4/1/5", term "銀行又はその子会社が株式等を所有する会社の定款の変更による株式等に係る権利の内容又は一単元の株式の数の変更"
    en "change, by amendment of the articles of a company in which the bank or its subsidiary owns shares, etc., in the content of rights attached to shares, etc. or in the number of shares constituting one unit"]
def «第十七条の四第一項第五号の事由» (w : «第十七条の四の事実») («当該銀行» : Ref «民法».«人»)
    («事由» : Ref «子会社化の事由») : Prop :=
  «銀行又はその子会社による» w «当該銀行» «事由» ∧
  (w.«第十七条の四_次に掲げる事由である» «事由» = true ∧ w.«第十七条の四_事由の類型» «事由» = .«定款の変更による権利の内容又は一単元の株式の数の変更»)

instance (w : «第十七条の四の事実») (b : Ref «民法».«人») (e : Ref «子会社化の事由») :
    Decidable («第十七条の四第一項第五号の事由» w b e) := by
  unfold «第十七条の四第一項第五号の事由»; infer_instance

/-- 第一項第六号: 銀行又はその子会社が株式等を所有する会社の自己の株式等の取得。 -/
@[provision "17_4/1/6", term "銀行又はその子会社が株式等を所有する会社の自己の株式等の取得"
    en "acquisition of its own shares, etc. by a company in which the bank or its subsidiary owns shares, etc."]
def «第十七条の四第一項第六号の事由» (w : «第十七条の四の事実») («当該銀行» : Ref «民法».«人»)
    («事由» : Ref «子会社化の事由») : Prop :=
  «銀行又はその子会社による» w «当該銀行» «事由» ∧
  (w.«第十七条の四_次に掲げる事由である» «事由» = true ∧ w.«第十七条の四_事由の類型» «事由» = .«会社の自己の株式等の取得»)

instance (w : «第十七条の四の事実») (b : Ref «民法».«人») (e : Ref «子会社化の事由») :
    Decidable («第十七条の四第一項第六号の事由» w b e) := by
  unfold «第十七条の四第一項第六号の事由»; infer_instance

/-- 第一項第七号: 銀行の子会社である法第十六条の二第一項第十二号から第十四号までに掲げる会社による株式等の
取得。 -/
@[provision "17_4/1/7", term "銀行の子会社である法第十六条の二第一項第十二号から第十四号までに掲げる会社による株式等の取得"
    en "acquisition of shares, etc. by a company listed in Article 16-2(1)(xii) to (xiv) of the Act that is a subsidiary of the bank"]
def «第十七条の四第一項第七号の事由» (w : «第十七条の四の事実») («当該銀行» : Ref «民法».«人»)
    («事由» : Ref «子会社化の事由») («判断の日» : Date) : Prop :=
  (w.«第十七条の四_次に掲げる事由である» «事由» = true ∧ w.«第十七条の四_事由の類型» «事由» = .«第十二号から第十四号までに掲げる会社による株式等の取得») ∧
  «銀行法».«子会社» w.«to子会社の事実» «当該銀行» (w.«第十七条の四_取得し又は株式等を所有する者» «事由») ∧
  («銀行法».«第十六条の二第一項第十二号に掲げる会社» «判断の日» w.«to第十六条の二の事実» «当該銀行»
      (w.«第十七条の四_取得し又は株式等を所有する者» «事由») ∨
    «銀行法».«第十六条の二第一項第十三号に掲げる会社» «判断の日» w.«to第十六条の二の事実» «当該銀行»
      (w.«第十七条の四_取得し又は株式等を所有する者» «事由») ∨
    «銀行法».«第十六条の二第一項第十四号に掲げる会社» «判断の日» w.«to第十六条の二の事実» «当該銀行»
      (w.«第十七条の四_取得し又は株式等を所有する者» «事由»))

instance (w : «第十七条の四の事実») (b : Ref «民法».«人») (e : Ref «子会社化の事由») (d : Date) :
    Decidable («第十七条の四第一項第七号の事由» w b e d) := by
  unfold «第十七条の四第一項第七号の事由»; infer_instance

/-- 第一項: 法第十六条の二第三項本文に規定する内閣府令で定める事由は、次に掲げる事由とする。 -/
@[provision "17_4/1", term "法第十六条の二第三項本文に規定する内閣府令で定める事由は、次に掲げる事由とする"
    en "the grounds specified by Cabinet Office Order under the main clause of Article 16-2(3) of the Act are the grounds listed below",
  defines part «銀行法».«第一項を適用しない内閣府令で定める事由»]
def «第十七条の四第一項各号の事由» (w : «第十七条の四の事実») («当該銀行» : Ref «民法».«人»)
    («事由» : Ref «子会社化の事由») («判断の日» : Date) : Prop :=
  «第十七条の四第一項第一号の事由» w «当該銀行» «事由» ∨ «第十七条の四第一項第二号の事由» w «当該銀行» «事由» ∨
  «第十七条の四第一項第三号の事由» w «当該銀行» «事由» ∨ «第十七条の四第一項第四号の事由» w «当該銀行» «事由» ∨
  «第十七条の四第一項第五号の事由» w «当該銀行» «事由» ∨ «第十七条の四第一項第六号の事由» w «当該銀行» «事由» ∨
  «第十七条の四第一項第七号の事由» w «当該銀行» «事由» «判断の日»

instance (w : «第十七条の四の事実») (b : Ref «民法».«人») (e : Ref «子会社化の事由») (d : Date) :
    Decidable («第十七条の四第一項各号の事由» w b e d) := by
  unfold «第十七条の四第一項各号の事由»; infer_instance

/-! ## 第二項 -/

/-- 第二項: 法第十六条の二第三項ただし書に規定する内閣府令で定める事由は、前項第七号に掲げる事由とする。 -/
@[provision "17_4/2", term "法第十六条の二第三項ただし書に規定する内閣府令で定める事由は、前項第七号に掲げる事由とする"
    en "the grounds specified by Cabinet Office Order under the proviso to Article 16-2(3) of the Act are the grounds listed in item (vii) of the preceding paragraph",
  defines part «銀行法».«ただし書から除かれる内閣府令で定める事由»]
def «第十七条の四第二項の事由» (w : «第十七条の四の事実») («当該銀行» : Ref «民法».«人»)
    («事由» : Ref «子会社化の事由») («判断の日» : Date) : Prop :=
  «第十七条の四第一項第七号の事由» w «当該銀行» «事由» «判断の日»

instance (w : «第十七条の四の事実») (b : Ref «民法».«人») (e : Ref «子会社化の事由») (d : Date) :
    Decidable («第十七条の四第二項の事由» w b e d) := by
  unfold «第十七条の四第二項の事由»; infer_instance

/-! ## 第三項 -/

/-- 第三項: 法第十六条の二第五項に規定する内閣府令で定める事由は、銀行若しくはその子会社の担保権の実行に
よる株式等の取得又は第一項第一号から第六号までに掲げる事由とする。 -/
@[provision "17_4/3", term "法第十六条の二第五項に規定する内閣府令で定める事由は、銀行若しくはその子会社の担保権の実行による株式等の取得又は第一項第一号から第六号までに掲げる事由とする"
    en "the grounds specified by Cabinet Office Order under Article 16-2(5) of the Act are the acquisition of shares, etc. through enforcement of a security interest by the bank or its subsidiary, or the grounds listed in items (i) to (vi) of paragraph (1)",
  defines part «銀行法».«第五項の内閣府令で定める事由»]
def «第十七条の四第三項の事由» (w : «第十七条の四の事実») («当該銀行» : Ref «民法».«人»)
    («事由» : Ref «子会社化の事由») : Prop :=
  («銀行又はその子会社による» w «当該銀行» «事由» ∧
    (w.«第十七条の四_次に掲げる事由である» «事由» = true ∧ w.«第十七条の四_事由の類型» «事由» = .«担保権の実行による株式等の取得»)) ∨
  «第十七条の四第一項第一号の事由» w «当該銀行» «事由» ∨ «第十七条の四第一項第二号の事由» w «当該銀行» «事由» ∨
  «第十七条の四第一項第三号の事由» w «当該銀行» «事由» ∨ «第十七条の四第一項第四号の事由» w «当該銀行» «事由» ∨
  «第十七条の四第一項第五号の事由» w «当該銀行» «事由» ∨ «第十七条の四第一項第六号の事由» w «当該銀行» «事由»

instance (w : «第十七条の四の事実») (b : Ref «民法».«人») (e : Ref «子会社化の事由») :
    Decidable («第十七条の四第三項の事由» w b e) := by
  unfold «第十七条の四第三項の事由»; infer_instance

/-! ## 第四項・第五項 -/

/-- 第四項: 法第十六条の二第十二項本文に規定する内閣府令で定める事由は、第一項各号に掲げる事由とする。 -/
@[provision "17_4/4", term "法第十六条の二第十二項本文に規定する内閣府令で定める事由は、第一項各号に掲げる事由とする"
    en "the grounds specified by Cabinet Office Order under the main clause of Article 16-2(12) of the Act are the grounds listed in the items of paragraph (1)",
  defines part «銀行法».«第一項を適用しない内閣府令で定める事由»]
def «第十七条の四第四項の事由» (w : «第十七条の四の事実») («当該銀行» : Ref «民法».«人»)
    («事由» : Ref «子会社化の事由») («判断の日» : Date) : Prop :=
  «第十七条の四第一項各号の事由» w «当該銀行» «事由» «判断の日»

instance (w : «第十七条の四の事実») (b : Ref «民法».«人») (e : Ref «子会社化の事由») (d : Date) :
    Decidable («第十七条の四第四項の事由» w b e d) := by
  unfold «第十七条の四第四項の事由»; infer_instance

/-- 第五項: 法第十六条の二第十二項ただし書に規定する内閣府令で定める事由は、第一項第七号に掲げる事由とする。 -/
@[provision "17_4/5", term "法第十六条の二第十二項ただし書に規定する内閣府令で定める事由は、第一項第七号に掲げる事由とする"
    en "the grounds specified by Cabinet Office Order under the proviso to Article 16-2(12) of the Act are the grounds listed in item (vii) of paragraph (1)",
  defines part «銀行法».«ただし書から除かれる内閣府令で定める事由»]
def «第十七条の四第五項の事由» (w : «第十七条の四の事実») («当該銀行» : Ref «民法».«人»)
    («事由» : Ref «子会社化の事由») («判断の日» : Date) : Prop :=
  «第十七条の四第一項第七号の事由» w «当該銀行» «事由» «判断の日»

instance (w : «第十七条の四の事実») (b : Ref «民法».«人») (e : Ref «子会社化の事由») (d : Date) :
    Decidable («第十七条の四第五項の事由» w b e d) := by
  unfold «第十七条の四第五項の事由»; infer_instance

end «銀行法施行規則»
