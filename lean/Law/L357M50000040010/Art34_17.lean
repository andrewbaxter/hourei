import Horei
import Law.L356AC0000000059.Art2
import Law.L356AC0000000059.Art16_2
import Law.L356AC0000000059.Art52_23
import Law.L357M50000040010.Art17_4

/-! # 銀行法施行規則 第三十四条の十七（法第五十二条の二十三第一項の規定等が適用されないこととなる事由）

法第五十二条の二十三第二項本文・ただし書、第四項及び第十一項本文・ただし書に規定する「内閣府令で定める
事由」を定める本条の全項を符号化する。銀行について同じ事由を定める第十七条の四
（`Law.L357M50000040010.Art17_4`）と同じ構成である。

読み方（関係による符号化。`Horei.Relation`）:

* 銀行持株会社、会社、取得し又は株式等を所有する者は人（`Ref «民法».«人»`）であり、会社が銀行持株会社の子会社と
  なる原因となつた一の事由は第十七条の四の実体 `«子会社化の事由»` である。事由の類型と取得し又は株式等を所有する
  者は第十七条の四の事由の事実（`«第十七条の四の事由の事実»`）であり、本条はこれを拡張した第十七条の四の状況
  （`«第十七条の四の事実»`。法第十六条の二の `«第十六条の二の事実»` と事由の事実）をそのまま用いる（本条に
  固有の事実はない。）。旧符号化は事由を記録（類型と、取得し又は株式等を所有する者の番号）として問うていた。
* 本条では「銀行」を「銀行持株会社」と読み、第七号の類型 `«第十二号から第十四号までに掲げる会社による株式等の
  取得»`（第十七条の四の列挙。名は法第十六条の二の号による。）は、法第五十二条の二十三第一項の対応する号
  （第十一号から第十三号まで）に掲げる会社による株式等の取得と読んで答える（法第五十二条の二十三の符号化が第十六条
  の二の事実を同じく読み替えて用いるのに合わせる。）。どの号の会社であるかは同条の定義で判断する。
* 「銀行持株会社又はその子会社」は第二条の `«銀行持株会社»` と、第十六条の二の `«当該銀行又はその子会社»`（第二条
  の子会社の一覧）を第十七条の四の `«銀行又はその子会社による»` で求める。
* 法第五十二条の二十三の府令で定める事由は、同条が読み替えて用いる法第十六条の二の委任事項
  （`«銀行法».«第一項を適用しない内閣府令で定める事由»` など）である。本条の各項の定義は `defines part` でそれに
  答える（第十七条の四と同じ。）。同条の各規定への当てはめは本条が述べることではないので置かない。
-/


open Horei

namespace «銀行法施行規則»

instrument "357M50000040010" "357M50000040010_20260930_508M60000002086" "府省令" "銀行法施行規則"

/-! ## 第一項 -/

/-- 第一項各号・第三項: 取得し、又は株式等を所有する者が、銀行持株会社又はその子会社である。 -/
@[provision "34_17/1/1", term "銀行持株会社又はその子会社" en "the bank holding company or its subsidiary"]
def «銀行持株会社又はその子会社による» (w : «第十七条の四の事実») («当該銀行持株会社» : Ref «民法».«人»)
    («事由» : Ref «子会社化の事由») : Prop :=
  «銀行法».«銀行持株会社» w.«to持株会社の事実» «当該銀行持株会社» ∧
  «銀行又はその子会社による» w «当該銀行持株会社» «事由»

instance (w : «第十七条の四の事実») (b : Ref «民法».«人») (e : Ref «子会社化の事由») :
    Decidable («銀行持株会社又はその子会社による» w b e) := by
  unfold «銀行持株会社又はその子会社による»; infer_instance

/-- 第一項第一号: 銀行持株会社又はその子会社の代物弁済の受領による株式等の取得。 -/
@[provision "34_17/1/1", term "銀行持株会社又はその子会社の代物弁済の受領による株式等の取得"
    en "acquisition of shares, etc. by the bank holding company or its subsidiary by acceptance of payment in kind"]
def «第三十四条の十七第一項第一号の事由» (w : «第十七条の四の事実») («当該銀行持株会社» : Ref «民法».«人»)
    («事由» : Ref «子会社化の事由») : Prop :=
  «銀行持株会社又はその子会社による» w «当該銀行持株会社» «事由» ∧
  (w.«第十七条の四_次に掲げる事由である» «事由» = true ∧ w.«第十七条の四_事由の類型» «事由» = .«代物弁済の受領による株式等の取得»)

instance (w : «第十七条の四の事実») (b : Ref «民法».«人») (e : Ref «子会社化の事由») :
    Decidable («第三十四条の十七第一項第一号の事由» w b e) := by
  unfold «第三十四条の十七第一項第一号の事由»; infer_instance

/-- 第一項第二号: 銀行持株会社又はその子会社が所有する議決権を行使することができない株式又は持分に係る議決権
の取得（当該銀行持株会社又はその子会社の意思によらない事象の発生により取得するものに限る。）。 -/
@[provision "34_17/1/2", term "銀行持株会社又はその子会社が所有する議決権を行使することができない株式又は持分に係る議決権の取得（当該銀行持株会社又はその子会社の意思によらない事象の発生により取得するものに限る。）"
    en "acquisition of voting rights attached to non-voting shares or equity interests owned by the bank holding company or its subsidiary (limited to acquisition through the occurrence of an event not based on the will of the bank holding company or its subsidiary)"]
def «第三十四条の十七第一項第二号の事由» (w : «第十七条の四の事実») («当該銀行持株会社» : Ref «民法».«人»)
    («事由» : Ref «子会社化の事由») : Prop :=
  «銀行持株会社又はその子会社による» w «当該銀行持株会社» «事由» ∧
  (w.«第十七条の四_次に掲げる事由である» «事由» = true ∧ w.«第十七条の四_事由の類型» «事由» = .«議決権を行使することができない株式等に係る議決権の取得») ∧
  w.«第十七条の四_意思によらない事象の発生により取得した» «事由» = true

instance (w : «第十七条の四の事実») (b : Ref «民法».«人») (e : Ref «子会社化の事由») :
    Decidable («第三十四条の十七第一項第二号の事由» w b e) := by
  unfold «第三十四条の十七第一項第二号の事由»; infer_instance

/-- 第一項第三号: 銀行持株会社又はその子会社が株式を所有する会社の株式の転換（当該銀行持株会社又はその子会社
の請求による場合を除く。）。 -/
@[provision "34_17/1/3", term "銀行持株会社又はその子会社が株式を所有する会社の株式の転換（当該銀行持株会社又はその子会社の請求による場合を除く。）"
    en "conversion of shares of a company in which the bank holding company or its subsidiary owns shares, except where made at the request of the bank holding company or its subsidiary"]
def «第三十四条の十七第一項第三号の事由» (w : «第十七条の四の事実») («当該銀行持株会社» : Ref «民法».«人»)
    («事由» : Ref «子会社化の事由») : Prop :=
  «銀行持株会社又はその子会社による» w «当該銀行持株会社» «事由» ∧
  (w.«第十七条の四_次に掲げる事由である» «事由» = true ∧ w.«第十七条の四_事由の類型» «事由» = .«株式の転換») ∧
  w.«第十七条の四_当該銀行又はその子会社の請求による» «事由» = false

instance (w : «第十七条の四の事実») (b : Ref «民法».«人») (e : Ref «子会社化の事由») :
    Decidable («第三十四条の十七第一項第三号の事由» w b e) := by
  unfold «第三十四条の十七第一項第三号の事由»; infer_instance

/-- 第一項第四号: 銀行持株会社又はその子会社が株式等を所有する会社の株式等の併合若しくは分割又は株式無償
割当て。 -/
@[provision "34_17/1/4", term "銀行持株会社又はその子会社が株式等を所有する会社の株式等の併合若しくは分割又は株式無償割当て"
    en "consolidation or split of shares, etc. of a company in which the bank holding company or its subsidiary owns shares, etc., or allotment of its shares without contribution"]
def «第三十四条の十七第一項第四号の事由» (w : «第十七条の四の事実») («当該銀行持株会社» : Ref «民法».«人»)
    («事由» : Ref «子会社化の事由») : Prop :=
  «銀行持株会社又はその子会社による» w «当該銀行持株会社» «事由» ∧
  (w.«第十七条の四_次に掲げる事由である» «事由» = true ∧ w.«第十七条の四_事由の類型» «事由» = .«株式等の併合若しくは分割又は株式無償割当て»)

instance (w : «第十七条の四の事実») (b : Ref «民法».«人») (e : Ref «子会社化の事由») :
    Decidable («第三十四条の十七第一項第四号の事由» w b e) := by
  unfold «第三十四条の十七第一項第四号の事由»; infer_instance

/-- 第一項第五号: 銀行持株会社又はその子会社が株式等を所有する会社の定款の変更による株式等に係る権利の内容
又は一単元の株式の数の変更。 -/
@[provision "34_17/1/5", term "銀行持株会社又はその子会社が株式等を所有する会社の定款の変更による株式等に係る権利の内容又は一単元の株式の数の変更"
    en "change, by amendment of the articles of a company in which the bank holding company or its subsidiary owns shares, etc., in the content of rights attached to shares, etc. or in the number of shares constituting one unit"]
def «第三十四条の十七第一項第五号の事由» (w : «第十七条の四の事実») («当該銀行持株会社» : Ref «民法».«人»)
    («事由» : Ref «子会社化の事由») : Prop :=
  «銀行持株会社又はその子会社による» w «当該銀行持株会社» «事由» ∧
  (w.«第十七条の四_次に掲げる事由である» «事由» = true ∧ w.«第十七条の四_事由の類型» «事由» = .«定款の変更による権利の内容又は一単元の株式の数の変更»)

instance (w : «第十七条の四の事実») (b : Ref «民法».«人») (e : Ref «子会社化の事由») :
    Decidable («第三十四条の十七第一項第五号の事由» w b e) := by
  unfold «第三十四条の十七第一項第五号の事由»; infer_instance

/-- 第一項第六号: 銀行持株会社又はその子会社が株式等を所有する会社の自己の株式等の取得。 -/
@[provision "34_17/1/6", term "銀行持株会社又はその子会社が株式等を所有する会社の自己の株式等の取得"
    en "acquisition of its own shares, etc. by a company in which the bank holding company or its subsidiary owns shares, etc."]
def «第三十四条の十七第一項第六号の事由» (w : «第十七条の四の事実») («当該銀行持株会社» : Ref «民法».«人»)
    («事由» : Ref «子会社化の事由») : Prop :=
  «銀行持株会社又はその子会社による» w «当該銀行持株会社» «事由» ∧
  (w.«第十七条の四_次に掲げる事由である» «事由» = true ∧ w.«第十七条の四_事由の類型» «事由» = .«会社の自己の株式等の取得»)

instance (w : «第十七条の四の事実») (b : Ref «民法».«人») (e : Ref «子会社化の事由») :
    Decidable («第三十四条の十七第一項第六号の事由» w b e) := by
  unfold «第三十四条の十七第一項第六号の事由»; infer_instance

/-- 第一項第七号: 銀行持株会社の子会社である法第五十二条の二十三第一項第十一号から第十三号までに掲げる会社に
よる株式等の取得（類型 `«第十二号から第十四号までに掲げる会社による株式等の取得»` を本条について読む。）。 -/
@[provision "34_17/1/7", term "銀行持株会社の子会社である法第五十二条の二十三第一項第十一号から第十三号までに掲げる会社による株式等の取得"
    en "acquisition of shares, etc. by a company listed in Article 52-23(1)(xi) to (xiii) of the Act that is a subsidiary of the bank holding company"]
def «第三十四条の十七第一項第七号の事由» (w : «第十七条の四の事実») («当該銀行持株会社» : Ref «民法».«人»)
    («事由» : Ref «子会社化の事由») («判断の日» : Date) : Prop :=
  «銀行法».«銀行持株会社» w.«to持株会社の事実» «当該銀行持株会社» ∧
  (w.«第十七条の四_次に掲げる事由である» «事由» = true ∧ w.«第十七条の四_事由の類型» «事由» = .«第十二号から第十四号までに掲げる会社による株式等の取得») ∧
  «銀行法».«子会社» w.«to子会社の事実» «当該銀行持株会社» (w.«第十七条の四_取得し又は株式等を所有する者» «事由») ∧
  («銀行法».«第五十二条の二十三第一項第十一号に掲げる会社» «判断の日» w.«to第十六条の二の事実» «当該銀行持株会社»
      (w.«第十七条の四_取得し又は株式等を所有する者» «事由») ∨
    «銀行法».«第五十二条の二十三第一項第十二号に掲げる会社» «判断の日» w.«to第十六条の二の事実» «当該銀行持株会社»
      (w.«第十七条の四_取得し又は株式等を所有する者» «事由») ∨
    «銀行法».«第五十二条の二十三第一項第十三号に掲げる会社» «判断の日» w.«to第十六条の二の事実» «当該銀行持株会社»
      (w.«第十七条の四_取得し又は株式等を所有する者» «事由»))

instance (w : «第十七条の四の事実») (b : Ref «民法».«人») (e : Ref «子会社化の事由») (d : Date) :
    Decidable («第三十四条の十七第一項第七号の事由» w b e d) := by
  unfold «第三十四条の十七第一項第七号の事由»; infer_instance

/-- 第一項: 法第五十二条の二十三第二項本文に規定する内閣府令で定める事由は、次に掲げる事由とする。 -/
@[provision "34_17/1", term "法第五十二条の二十三第二項本文に規定する内閣府令で定める事由は、次に掲げる事由とする"
    en "the grounds specified by Cabinet Office Order under the main clause of Article 52-23(2) of the Act are the grounds listed below",
  defines part «銀行法».«第一項を適用しない内閣府令で定める事由»]
def «第三十四条の十七第一項各号の事由» (w : «第十七条の四の事実») («当該銀行持株会社» : Ref «民法».«人»)
    («事由» : Ref «子会社化の事由») («判断の日» : Date) : Prop :=
  «第三十四条の十七第一項第一号の事由» w «当該銀行持株会社» «事由» ∨
  «第三十四条の十七第一項第二号の事由» w «当該銀行持株会社» «事由» ∨
  «第三十四条の十七第一項第三号の事由» w «当該銀行持株会社» «事由» ∨
  «第三十四条の十七第一項第四号の事由» w «当該銀行持株会社» «事由» ∨
  «第三十四条の十七第一項第五号の事由» w «当該銀行持株会社» «事由» ∨
  «第三十四条の十七第一項第六号の事由» w «当該銀行持株会社» «事由» ∨
  «第三十四条の十七第一項第七号の事由» w «当該銀行持株会社» «事由» «判断の日»

instance (w : «第十七条の四の事実») (b : Ref «民法».«人») (e : Ref «子会社化の事由») (d : Date) :
    Decidable («第三十四条の十七第一項各号の事由» w b e d) := by
  unfold «第三十四条の十七第一項各号の事由»; infer_instance

/-! ## 第二項 -/

/-- 第二項: 法第五十二条の二十三第二項ただし書に規定する内閣府令で定める事由は、前項第七号に掲げる事由とする。 -/
@[provision "34_17/2", term "法第五十二条の二十三第二項ただし書に規定する内閣府令で定める事由は、前項第七号に掲げる事由とする"
    en "the grounds specified by Cabinet Office Order under the proviso to Article 52-23(2) of the Act are the grounds listed in item (vii) of the preceding paragraph",
  defines part «銀行法».«ただし書から除かれる内閣府令で定める事由»]
def «第三十四条の十七第二項の事由» (w : «第十七条の四の事実») («当該銀行持株会社» : Ref «民法».«人»)
    («事由» : Ref «子会社化の事由») («判断の日» : Date) : Prop :=
  «第三十四条の十七第一項第七号の事由» w «当該銀行持株会社» «事由» «判断の日»

instance (w : «第十七条の四の事実») (b : Ref «民法».«人») (e : Ref «子会社化の事由») (d : Date) :
    Decidable («第三十四条の十七第二項の事由» w b e d) := by
  unfold «第三十四条の十七第二項の事由»; infer_instance

/-! ## 第三項 -/

/-- 第三項: 法第五十二条の二十三第四項に規定する内閣府令で定める事由は、銀行持株会社若しくはその子会社の
担保権の実行による株式等の取得又は第一項第一号から第六号までに掲げる事由とする。 -/
@[provision "34_17/3", term "法第五十二条の二十三第四項に規定する内閣府令で定める事由は、銀行持株会社若しくはその子会社の担保権の実行による株式等の取得又は第一項第一号から第六号までに掲げる事由とする"
    en "the grounds specified by Cabinet Office Order under Article 52-23(4) of the Act are the acquisition of shares, etc. through enforcement of a security interest by the bank holding company or its subsidiary, or the grounds listed in items (i) to (vi) of paragraph (1)",
  defines part «銀行法».«第五項の内閣府令で定める事由»]
def «第三十四条の十七第三項の事由» (w : «第十七条の四の事実») («当該銀行持株会社» : Ref «民法».«人»)
    («事由» : Ref «子会社化の事由») : Prop :=
  («銀行持株会社又はその子会社による» w «当該銀行持株会社» «事由» ∧
    (w.«第十七条の四_次に掲げる事由である» «事由» = true ∧ w.«第十七条の四_事由の類型» «事由» = .«担保権の実行による株式等の取得»)) ∨
  «第三十四条の十七第一項第一号の事由» w «当該銀行持株会社» «事由» ∨
  «第三十四条の十七第一項第二号の事由» w «当該銀行持株会社» «事由» ∨
  «第三十四条の十七第一項第三号の事由» w «当該銀行持株会社» «事由» ∨
  «第三十四条の十七第一項第四号の事由» w «当該銀行持株会社» «事由» ∨
  «第三十四条の十七第一項第五号の事由» w «当該銀行持株会社» «事由» ∨
  «第三十四条の十七第一項第六号の事由» w «当該銀行持株会社» «事由»

instance (w : «第十七条の四の事実») (b : Ref «民法».«人») (e : Ref «子会社化の事由») :
    Decidable («第三十四条の十七第三項の事由» w b e) := by
  unfold «第三十四条の十七第三項の事由»; infer_instance

/-! ## 第四項・第五項 -/

/-- 第四項: 法第五十二条の二十三第十一項本文に規定する内閣府令で定める事由は、第一項各号に掲げる事由とする。 -/
@[provision "34_17/4", term "法第五十二条の二十三第十一項本文に規定する内閣府令で定める事由は、第一項各号に掲げる事由とする"
    en "the grounds specified by Cabinet Office Order under the main clause of Article 52-23(11) of the Act are the grounds listed in the items of paragraph (1)",
  defines part «銀行法».«第一項を適用しない内閣府令で定める事由»]
def «第三十四条の十七第四項の事由» (w : «第十七条の四の事実») («当該銀行持株会社» : Ref «民法».«人»)
    («事由» : Ref «子会社化の事由») («判断の日» : Date) : Prop :=
  «第三十四条の十七第一項各号の事由» w «当該銀行持株会社» «事由» «判断の日»

instance (w : «第十七条の四の事実») (b : Ref «民法».«人») (e : Ref «子会社化の事由») (d : Date) :
    Decidable («第三十四条の十七第四項の事由» w b e d) := by
  unfold «第三十四条の十七第四項の事由»; infer_instance

/-- 第五項: 法第五十二条の二十三第十一項ただし書に規定する内閣府令で定める事由は、第一項第七号に掲げる事由とする。 -/
@[provision "34_17/5", term "法第五十二条の二十三第十一項ただし書に規定する内閣府令で定める事由は、第一項第七号に掲げる事由とする"
    en "the grounds specified by Cabinet Office Order under the proviso to Article 52-23(11) of the Act are the grounds listed in item (vii) of paragraph (1)",
  defines part «銀行法».«ただし書から除かれる内閣府令で定める事由»]
def «第三十四条の十七第五項の事由» (w : «第十七条の四の事実») («当該銀行持株会社» : Ref «民法».«人»)
    («事由» : Ref «子会社化の事由») («判断の日» : Date) : Prop :=
  «第三十四条の十七第一項第七号の事由» w «当該銀行持株会社» «事由» «判断の日»

instance (w : «第十七条の四の事実») (b : Ref «民法».«人») (e : Ref «子会社化の事由») (d : Date) :
    Decidable («第三十四条の十七第五項の事由» w b e d) := by
  unfold «第三十四条の十七第五項の事由»; infer_instance

end «銀行法施行規則»
