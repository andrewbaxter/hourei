import Horei
import Law.L129AC0000000089.Art141
import Law.L129AC0000000089.Persons
import Law.L323AC0000000120.Organs
import Law.L356AC0000000059.Art2
import Law.L356AC0000000059.Art59

/-! # 銀行法 第五十二条の六十一の七（廃業等の届出）

第一項（廃業等の事由ごとの届出義務者と三十日以内の届出）及び第二項（登録の失効）を符号化する。

読み方（関係による符号化。`Horei.Relation`）:

* 電子決済等代行業者は `Ref «民法».«人»` であり、電子決済等代行業者であるかは第二条第二十二項の
  `«電子決済等代行業者»` で、個人・法人の別は `«民法».«人の事実»` でその人について判断する。該当する
  こととなつた事由とその日はその人の事実である。事実は事由が生じた時点（事由の直前）のものとする。
* 当該各号に定める者も人である: 第一号はその代行業者自身、第二号から第五号まではその代行業者の
  相続人、法人を代表する役員であつた者、破産管財人、清算人（それぞれ代行業者の事実がすべて挙げる。）。
  届出義務は当該各号に定める者の各人が負い（規定は届出をする者を引数として受け取る。）、その旨を届け
  出た日は届出をした者と代行業者との事実である。旧符号化は届出をした者を号の別（列挙）で問うていたが、
  人として問うので、同じ人が別の代行業者の相続人や清算人として再び読まれる。
* 該当することとなつた事由は一の列挙 `«代行業者の廃業等の事由»` で、該当することとなつていなければ none
  （旧符号化の「該当なし」の構成子は本文に語がないため除いた。）。各号の下欄の者は
  `«第五十二条の六十一の七第一項第N号に定める者»` が一覧で返し、`«当該各号に定める者»` が該当することとなつた
  号の者を集める（旧符号化の号の別の列挙 `«廃業等の届出をする者»` と `«当該各号に定める者の別»` は本文に語の
  ない分類であり、除いた。）。
* 届出は内閣総理大臣に対するもので、第五十九条により届出を受ける権限を行う行政機関に対して負う
  （権限 `«第五十二条の六十一の七第一項の届出の受理の権限»`、権限に係る者は代行業者）。
* 届出先が行政機関なので、三十日の末日が行政機関の休日に当たるときは翌開庁日に繰り延べる
  （行政機関の休日に関する法律第二条）。行政機関の休日は誰の事実でもないので、規定の引数とする。
* 第一項の義務を履行しているかは、代行業者について、当該各号に定める者のいずれかが期限内に届け出た
  ことで判断する。
-/

open Horei

namespace «銀行法»

instrument "356AC0000000059" "356AC0000000059_20260812_508AC0000000064" "法律" "銀行法"

/-! ## 事実 -/

/-- 第一項各号: 電子決済等代行業者が該当することとなつた事由。 -/
@[provision "52_61_7/1", term "次の各号" en "the following items"]
inductive «代行業者の廃業等の事由» where
  /-- 第一号: 電子決済等代行業を廃止した。 -/
  | «電子決済等代行業の廃止»
  /-- 第一号: 会社分割により電子決済等代行業の全部の承継をさせた。 -/
  | «会社分割による全部の承継»
  /-- 第一号: 電子決済等代行業の全部の譲渡をした。 -/
  | «全部の譲渡»
  /-- 第二号: 個人が死亡した。 -/
  | «死亡»
  /-- 第三号: 法人が合併により消滅した。 -/
  | «合併による消滅»
  /-- 第四号: 法人が破産手続開始の決定により解散した。 -/
  | «破産手続開始の決定による解散»
  /-- 第五号: 法人が合併及び破産手続開始の決定以外の理由により解散した。 -/
  | «その他の理由による解散»
  deriving Repr, DecidableEq
attribute [provision "52_61_7/1/1", term "電子決済等代行業を廃止した" en "discontinued the electronic payment intermediary services"] «銀行法».«代行業者の廃業等の事由».«電子決済等代行業の廃止»
attribute [provision "52_61_7/1/1", term "会社分割により電子決済等代行業の全部の承継をさせた" en "had all of the electronic payment intermediary services succeeded through a company split"] «銀行法».«代行業者の廃業等の事由».«会社分割による全部の承継»
attribute [provision "52_61_7/1/1", term "電子決済等代行業の全部の譲渡をした" en "transferred all of the electronic payment intermediary services"] «銀行法».«代行業者の廃業等の事由».«全部の譲渡»
attribute [provision "52_61_7/1/2", term "死亡した" en "died"] «銀行法».«代行業者の廃業等の事由».«死亡»
attribute [provision "52_61_7/1/3", term "合併により消滅した" en "was extinguished through a merger"] «銀行法».«代行業者の廃業等の事由».«合併による消滅»
attribute [provision "52_61_7/1/4", term "破産手続開始の決定により解散した" en "was dissolved by an order commencing bankruptcy proceedings"] «銀行法».«代行業者の廃業等の事由».«破産手続開始の決定による解散»
attribute [provision "52_61_7/1/5", term "合併及び破産手続開始の決定以外の理由により解散した" en "was dissolved for a reason other than a merger or an order commencing bankruptcy proceedings"] «銀行法».«代行業者の廃業等の事由».«その他の理由による解散»

/-- 第五十二条の六十一の七の判断に必要な、電子決済等代行業者の廃業等に関する事実（人ごと）。 -/
@[provision "52_61_7/1", situation]
structure «第五十二条の六十一の七の事実» extends «電子決済等代行業の事実», «権限の委任の事実» where
  /-- その者が該当することとなつた事由。該当することとなつていなければ none。 -/
  «該当することとなつた廃業等の事由» : Ref «民法».«人» → Option «代行業者の廃業等の事由»
  /-- その者が事由に該当することとなつた日。 -/
  «廃業等の事由に該当することとなつた日» : Ref «民法».«人» → Date
  /-- 第二号: その者（死亡した個人）の相続人（すべて）。 -/
  «相続人» : Ref «民法».«人» → List (Ref «民法».«人»)
  /-- 第三号: その法人（合併により消滅した法人）を代表する役員であつた者（すべて）。 -/
  «法人を代表する役員であつた者» : Ref «民法».«人» → List (Ref «民法».«人»)
  /-- 第四号: その法人（破産手続開始の決定により解散した法人）の破産管財人（すべて）。 -/
  «破産管財人» : Ref «民法».«人» → List (Ref «民法».«人»)
  /-- 第五号: その法人（その他の理由により解散した法人）の清算人（すべて）。 -/
  «清算人» : Ref «民法».«人» → List (Ref «民法».«人»)
  /-- 届出をした者が、その代行業者の廃業等の旨を内閣総理大臣に届け出た日。届け出ていなければ none。 -/
  «廃業等の旨を届け出た日» :
    («届出をした者» : Ref «民法».«人») → («電子決済等代行業者» : Ref «民法».«人») → Option Date
attribute [provision "52_61_7/1", term "次の各号のいずれかに該当することとなつた" en "has come to fall under any of the following items"] «銀行法».«第五十二条の六十一の七の事実».«該当することとなつた廃業等の事由»
attribute [provision "52_61_7/1", term "その日" en "that day"] «銀行法».«第五十二条の六十一の七の事実».«廃業等の事由に該当することとなつた日»
attribute [provision "52_61_7/1/2", term "相続人" en "heir"] «銀行法».«第五十二条の六十一の七の事実».«相続人»
attribute [provision "52_61_7/1/3", term "法人を代表する役員であつた者" en "person who was the officer representing the juridical person"] «銀行法».«第五十二条の六十一の七の事実».«法人を代表する役員であつた者»
attribute [provision "52_61_7/1/4", term "破産管財人" en "bankruptcy trustee"] «銀行法».«第五十二条の六十一の七の事実».«破産管財人»
attribute [provision "52_61_7/1/5", term "清算人" en "liquidator"] «銀行法».«第五十二条の六十一の七の事実».«清算人»
attribute [provision "52_61_7/1", term "その旨を内閣総理大臣に届け出" en "notify the Prime Minister to that effect"] «銀行法».«第五十二条の六十一の七の事実».«廃業等の旨を届け出た日»

/-- 第一項: 廃業等の届出を受ける権限（内閣総理大臣の権限。第五十九条により委任される。）。 -/
@[provision "52_61_7/1", term "内閣総理大臣に届け出"
    en "notify the Prime Minister"]
def «第五十二条の六十一の七第一項の届出の受理の権限» : Ref «権限» :=
  named% "銀行法第五十二条の六十一の七第一項の届出の受理"

/-! ## 第一項 -/

/-- 第一項第一号: 電子決済等代行業を廃止したとき、又は会社分割により電子決済等代行業の全部の承継をさせた
とき、若しくは電子決済等代行業の全部の譲渡をしたとき。 -/
@[provision "52_61_7/1/1", term "電子決済等代行業を廃止したとき、又は会社分割により電子決済等代行業の全部の承継をさせたとき、若しくは電子決済等代行業の全部の譲渡をしたとき"
    en "when it has discontinued the electronic payment intermediary services, had all of them succeeded through a company split, or transferred all of them"]
def «第一項第一号_廃止又は全部の承継若しくは譲渡» (w : «第五十二条の六十一の七の事実»)
    («電子決済等代行業者» : Ref «民法».«人») : Prop :=
  w.«該当することとなつた廃業等の事由» «電子決済等代行業者» ∈
    [some .«電子決済等代行業の廃止», some .«会社分割による全部の承継», some .«全部の譲渡»]

instance (w : «第五十二条の六十一の七の事実») (p : Ref «民法».«人») :
    Decidable («第一項第一号_廃止又は全部の承継若しくは譲渡» w p) := by
  unfold «第一項第一号_廃止又は全部の承継若しくは譲渡»; infer_instance

/-- 第一項第一号の下欄: その電子決済等代行業を廃止し、又は承継をさせ、若しくは譲渡をした個人又は法人
（電子決済等代行業者自身）。 -/
@[provision "52_61_7/1/1", term "その電子決済等代行業を廃止し、又は承継をさせ、若しくは譲渡をした個人又は法人"
    en "the individual or juridical person that discontinued the electronic payment intermediary services, or had them succeeded or transferred them"]
def «第五十二条の六十一の七第一項第一号に定める者» («電子決済等代行業者» : Ref «民法».«人») :
    List (Ref «民法».«人») :=
  [«電子決済等代行業者»]

/-- 第一項第二号: 電子決済等代行業者である個人が死亡したとき。 -/
@[provision "52_61_7/1/2", term "電子決済等代行業者である個人が死亡したとき" en "when an electronic payment intermediary service provider that is an individual has died"]
def «第一項第二号_個人の死亡» (w : «第五十二条の六十一の七の事実») («電子決済等代行業者» : Ref «民法».«人») : Prop :=
  «銀行法».«電子決済等代行業者» w.«to電子決済等代行業の事実» «電子決済等代行業者» ∧
  «民法».«個人» (w.«人としての事実» «電子決済等代行業者») ∧
  w.«該当することとなつた廃業等の事由» «電子決済等代行業者» = some .«死亡»

instance (w : «第五十二条の六十一の七の事実») (p : Ref «民法».«人») : Decidable («第一項第二号_個人の死亡» w p) := by
  unfold «第一項第二号_個人の死亡»; infer_instance

/-- 第一項第二号の下欄: その相続人。 -/
@[provision "52_61_7/1/2", term "その相続人" en "the heir"]
def «第五十二条の六十一の七第一項第二号に定める者» (w : «第五十二条の六十一の七の事実»)
    («電子決済等代行業者» : Ref «民法».«人») : List (Ref «民法».«人») :=
  w.«相続人» «電子決済等代行業者»

/-- 第一項第三号: 電子決済等代行業者である法人が合併により消滅したとき。 -/
@[provision "52_61_7/1/3", term "電子決済等代行業者である法人が合併により消滅したとき" en "when an electronic payment intermediary service provider that is a juridical person has been extinguished through a merger"]
def «第一項第三号_合併による消滅» (w : «第五十二条の六十一の七の事実») («電子決済等代行業者» : Ref «民法».«人») :
    Prop :=
  «銀行法».«電子決済等代行業者» w.«to電子決済等代行業の事実» «電子決済等代行業者» ∧
  «民法».«法人» (w.«人としての事実» «電子決済等代行業者») ∧
  w.«該当することとなつた廃業等の事由» «電子決済等代行業者» = some .«合併による消滅»

instance (w : «第五十二条の六十一の七の事実») (p : Ref «民法».«人») :
    Decidable («第一項第三号_合併による消滅» w p) := by
  unfold «第一項第三号_合併による消滅»; infer_instance

/-- 第一項第三号の下欄: その法人を代表する役員であつた者。 -/
@[provision "52_61_7/1/3", term "その法人を代表する役員であつた者" en "the person who was the officer representing the juridical person"]
def «第五十二条の六十一の七第一項第三号に定める者» (w : «第五十二条の六十一の七の事実»)
    («電子決済等代行業者» : Ref «民法».«人») : List (Ref «民法».«人») :=
  w.«法人を代表する役員であつた者» «電子決済等代行業者»

/-- 第一項第四号: 電子決済等代行業者である法人が破産手続開始の決定により解散したとき。 -/
@[provision "52_61_7/1/4", term "電子決済等代行業者である法人が破産手続開始の決定により解散したとき" en "when an electronic payment intermediary service provider that is a juridical person has been dissolved by an order commencing bankruptcy proceedings"]
def «第一項第四号_破産手続開始の決定による解散» (w : «第五十二条の六十一の七の事実»)
    («電子決済等代行業者» : Ref «民法».«人») : Prop :=
  «銀行法».«電子決済等代行業者» w.«to電子決済等代行業の事実» «電子決済等代行業者» ∧
  «民法».«法人» (w.«人としての事実» «電子決済等代行業者») ∧
  w.«該当することとなつた廃業等の事由» «電子決済等代行業者» = some .«破産手続開始の決定による解散»

instance (w : «第五十二条の六十一の七の事実») (p : Ref «民法».«人») :
    Decidable («第一項第四号_破産手続開始の決定による解散» w p) := by
  unfold «第一項第四号_破産手続開始の決定による解散»; infer_instance

/-- 第一項第四号の下欄: その破産管財人。 -/
@[provision "52_61_7/1/4", term "その破産管財人" en "the bankruptcy trustee"]
def «第五十二条の六十一の七第一項第四号に定める者» (w : «第五十二条の六十一の七の事実»)
    («電子決済等代行業者» : Ref «民法».«人») : List (Ref «民法».«人») :=
  w.«破産管財人» «電子決済等代行業者»

/-- 第一項第五号: 電子決済等代行業者である法人が合併及び破産手続開始の決定以外の理由により解散したとき。 -/
@[provision "52_61_7/1/5", term "電子決済等代行業者である法人が合併及び破産手続開始の決定以外の理由により解散したとき" en "when an electronic payment intermediary service provider that is a juridical person has been dissolved for a reason other than a merger or an order commencing bankruptcy proceedings"]
def «第一項第五号_その他の理由による解散» (w : «第五十二条の六十一の七の事実»)
    («電子決済等代行業者» : Ref «民法».«人») : Prop :=
  «銀行法».«電子決済等代行業者» w.«to電子決済等代行業の事実» «電子決済等代行業者» ∧
  «民法».«法人» (w.«人としての事実» «電子決済等代行業者») ∧
  w.«該当することとなつた廃業等の事由» «電子決済等代行業者» = some .«その他の理由による解散»

instance (w : «第五十二条の六十一の七の事実») (p : Ref «民法».«人») :
    Decidable («第一項第五号_その他の理由による解散» w p) := by
  unfold «第一項第五号_その他の理由による解散»; infer_instance

/-- 第一項第五号の下欄: その清算人。 -/
@[provision "52_61_7/1/5", term "その清算人" en "the liquidator"]
def «第五十二条の六十一の七第一項第五号に定める者» (w : «第五十二条の六十一の七の事実»)
    («電子決済等代行業者» : Ref «民法».«人») : List (Ref «民法».«人») :=
  w.«清算人» «電子決済等代行業者»

/-- 第一項: 電子決済等代行業者が次の各号のいずれかに該当することとなつたとき。 -/
@[provision "52_61_7/1", term "電子決済等代行業者が次の各号のいずれかに該当することとなつたときは"
    en "when an electronic payment intermediary service provider has come to fall under any of the following items"]
def «廃業等の事由のいずれかに該当する» (w : «第五十二条の六十一の七の事実») («電子決済等代行業者» : Ref «民法».«人») :
    Prop :=
  «銀行法».«電子決済等代行業者» w.«to電子決済等代行業の事実» «電子決済等代行業者» ∧
  («第一項第一号_廃止又は全部の承継若しくは譲渡» w «電子決済等代行業者» ∨
    «第一項第二号_個人の死亡» w «電子決済等代行業者» ∨
    «第一項第三号_合併による消滅» w «電子決済等代行業者» ∨
    «第一項第四号_破産手続開始の決定による解散» w «電子決済等代行業者» ∨
    «第一項第五号_その他の理由による解散» w «電子決済等代行業者»)

instance (w : «第五十二条の六十一の七の事実») (p : Ref «民法».«人») :
    Decidable («廃業等の事由のいずれかに該当する» w p) := by
  unfold «廃業等の事由のいずれかに該当する»; infer_instance

/-- 第一項各号: 当該各号に定める者（該当することとなつた号の下欄の者）。いずれにも該当しなければ空。 -/
@[provision "52_61_7/1", term "当該各号に定める者" en "person specified in the respective item"]
def «当該各号に定める者» (w : «第五十二条の六十一の七の事実») («電子決済等代行業者» : Ref «民法».«人») :
    List (Ref «民法».«人») :=
  if «第一項第一号_廃止又は全部の承継若しくは譲渡» w «電子決済等代行業者» then
    «第五十二条の六十一の七第一項第一号に定める者» «電子決済等代行業者»
  else if «第一項第二号_個人の死亡» w «電子決済等代行業者» then
    «第五十二条の六十一の七第一項第二号に定める者» w «電子決済等代行業者»
  else if «第一項第三号_合併による消滅» w «電子決済等代行業者» then
    «第五十二条の六十一の七第一項第三号に定める者» w «電子決済等代行業者»
  else if «第一項第四号_破産手続開始の決定による解散» w «電子決済等代行業者» then
    «第五十二条の六十一の七第一項第四号に定める者» w «電子決済等代行業者»
  else if «第一項第五号_その他の理由による解散» w «電子決済等代行業者» then
    «第五十二条の六十一の七第一項第五号に定める者» w «電子決済等代行業者»
  else []

/-- 第一項: 三十日以内（その日から）。 -/
@[provision "52_61_7/1", term "三十日以内" en "within thirty days"]
def «廃業等の届出期間» : Period := .days 30

/-- 第一項: 電子決済等代行業者が各号のいずれかに該当することとなつたときは、当該各号に定める者は、その日
から三十日以内に、その旨を内閣総理大臣に届け出なければならない（届出を受ける権限を行う行政機関に対して
負う。末日が行政機関の休日に当たるときは翌開庁日まで）。届出をする者が当該各号に定める者であるときに
その者について生じる。 -/
@[provision "52_61_7/1", term "電子決済等代行業者が次の各号のいずれかに該当することとなつたときは、当該各号に定める者は、その日から三十日以内に、その旨を内閣総理大臣に届け出なければならない"
    en "when an electronic payment intermediary service provider has come to fall under any of the following items, the person specified in the respective item shall notify the Prime Minister to that effect within thirty days from that day"]
def «廃業等の届出義務» («行政機関の休日» : List Date) (w : «第五十二条の六十一の七の事実»)
    («電子決済等代行業者» «届出をする者» : Ref «民法».«人») :
    Option (Duty «民法».«人» «国家行政組織法».«行政機関») :=
  if «廃業等の事由のいずれかに該当する» w «電子決済等代行業者» ∧
      «届出をする者» ∈ «当該各号に定める者» w «電子決済等代行業者» then
    some { obligor := .person «届出をする者»
           owedTo := .organ («権限を行う行政機関» w.«to権限の委任の事実»
             «第五十二条の六十一の七第一項の届出の受理の権限» «電子決済等代行業者»)
           deadline := .between (w.«廃業等の事由に該当することとなつた日» «電子決済等代行業者»)
             (Date.rollForward
               («民法».«期間の末日» { «期間» := «廃業等の届出期間», «期間の初日» := w.«廃業等の事由に該当することとなつた日» «電子決済等代行業者», «午前零時から始まる» := false })
               «行政機関の休日» true) }
  else none

/-- 第一項: 電子決済等代行業者が各号のいずれかに該当することとなつたときは、当該各号に定める者のいずれかが
期限内にその旨を届け出た（義務が生じない場合を含む。）。 -/
@[provision "52_61_7/1", term "当該各号に定める者は、その日から三十日以内に、その旨を内閣総理大臣に届け出"
    en "the person specified in the respective item notifies the Prime Minister to that effect within thirty days from that day"]
def «廃業等の届出義務を履行している» («行政機関の休日» : List Date) (w : «第五十二条の六十一の七の事実»)
    («電子決済等代行業者» : Ref «民法».«人») : Prop :=
  «廃業等の事由のいずれかに該当する» w «電子決済等代行業者» →
    ∃ q ∈ «当該各号に定める者» w «電子決済等代行業者»,
      ∃ d ∈ («廃業等の届出義務» «行政機関の休日» w «電子決済等代行業者» q).toList,
        ∃ f ∈ (w.«廃業等の旨を届け出た日» q «電子決済等代行業者»).toList, d.deadline.metBy f false = true

instance («行政機関の休日» : List Date) (w : «第五十二条の六十一の七の事実») (p : Ref «民法».«人») :
    Decidable («廃業等の届出義務を履行している» «行政機関の休日» w p) := by
  unfold «廃業等の届出義務を履行している»; infer_instance

/-! ## 第二項 -/

/-- 第二項: 電子決済等代行業者が前項各号のいずれかに該当することとなつたときは、当該電子決済等代行業者の
登録は、その効力を失う。 -/
@[provision "52_61_7/2", term "電子決済等代行業者が前項各号のいずれかに該当することとなつたときは、当該電子決済等代行業者の登録は、その効力を失う"
    en "when an electronic payment intermediary service provider has come to fall under any of the items of the preceding paragraph, its registration ceases to be effective"]
def «代行業者の登録が効力を失う» (w : «第五十二条の六十一の七の事実») («電子決済等代行業者» : Ref «民法».«人») :
    Prop :=
  «廃業等の事由のいずれかに該当する» w «電子決済等代行業者»

instance (w : «第五十二条の六十一の七の事実») (p : Ref «民法».«人») :
    Decidable («代行業者の登録が効力を失う» w p) := by
  unfold «代行業者の登録が効力を失う»; infer_instance

end «銀行法»
