import Horei
import Law.L129AC0000000089.Persons
import Law.L323AC0000000120.Organs
import Law.L336AC0000000159.Art30
import Law.L336AC0000000159.Art30_2
import Law.L336AC0000000159.Art35_3_2
import Law.L336AC0000000159.Art35_3_36

/-!
# 割賦販売法 第三十五条の三の三十八（指定信用情報機関の役員の兼職の制限）

第一項（指定信用情報機関の代表者及び常務に従事する役員の、経済産業省令で定める法人の代表者となり若しくは常務に
従事すること、又は経済産業省令で定める事業を営むことの禁止と、経済産業大臣の認可による除外）を符号化する。

関係による符号化（`Horei.Relation`）:
* 指定信用情報機関、その代表者・役員、兼職先の法人はいずれも人（`Ref «民法».«人»`）であり、規定は
  `(w : «第三十五条の三の三十八の事実») («指定信用情報機関» «役員» : Ref 人)` を受け取る。状況 `«第三十五条の三の三十八の事実»` は
  第三十条の二の `«特定信用情報の事実»`（人の事実、指定と指定の取消し）と第三十条・第三十五条の三の二の業者の
  事実を拡張する。指定信用情報機関であるかは第三十条の二第三項の `«指定信用情報機関»`（基準日に判断）による。
* 役員は第三十五条の三の三十六の `«第三十五条の三の三十六の役員»`（第四号括弧書: この款において同じ）、常務に
  従事するかは法人とその者の間の共有の事実 `«民法».«人の事実».«常務に従事する»` であり、指定信用情報機関の常務と
  兼職先の法人の常務のいずれも同じ事実で問う（参照符号化は第三十五条の三の三十六の `«指定信用情報機関の役員等»`
  の記録と本条の `«常務に従事する»`・`«兼職»` の記録の一覧を用いていた。）。
* 法人の代表者: 法人でない社団又は財団の代表者は共有の地位 `«代表者又は管理人»` による。その他の法人を代表する者
  （代表取締役、代表執行役、代表理事等）には共有の事実がないので、本条の状況に法人とその者の間の事実
  （`«第三十五条の三の三十八_法人を代表する者である»`）として置き、法人でない社団又は財団でない場合に限つて問う
  （共有の事実が置かれたときはそれによる。）。
* 兼職先の法人は、この状況の人のうち当該指定信用情報機関以外の者を探す。包括信用購入あつせん業者は第三十条第一項、
  個別信用購入あつせん業者は第三十五条の三の二第一項の定義による（参照符号化は兼職先を、包括信用購入あつせんを
  する者・個別信用購入あつせんを行う者の記録を持つ列挙型として受け取つていた。）。
* 営む事業は実体（`«第三十五条の三の三十八の事業»`）であり、貸金業であるか、経済産業省令で定める事業に該当するかは
  その事業の事実、営むことは人の事実とする。認可を受けた日は、兼職については兼職先の法人とその者の間、事業に
  ついては事業とその者の間の事実とする（参照符号化は兼職・事業の記録に置いていた。）。
* 認可は経済産業大臣の権限（`«第三十五条の三の三十八第一項の認可の権限»`、
  `named% "割賦販売法第三十五条の三の三十八第一項の認可"`）である。本条は認可をする義務を定めない。
* 第一項の禁止は義務者（代表者、常務に従事する役員）ごとに、その者が負う期限の定めのない不作為の義務
  （`Duty`。特定の者に対して負うものではない。）とする（参照符号化は期限のみを返していた。）。

未符号化の規定: 貸金業法（昭和五十八年法律第三十二号）第二条第一項の「貸金業」は符号化されていない。営む事業が
貸金業であるかを `status "external"` の入力（`«貸金業法第二条第一項に規定する貸金業»`）とする。

読み方:
* 「指定信用情報機関の代表者及び常務に従事する役員」: 代表者であり、又は役員であつて常務に従事する者（参照
  符号化は代表者にも役員であることを求めていたが、代表者は役員であるかを問わず制限を受ける。）。
* 「包括信用購入あつせん業者又は個別信用購入あつせん業者その他の経済産業省令で定める法人」: 「その他の」は例示で
  あり、法人である包括信用購入あつせん業者・個別信用購入あつせん業者はこれに含まれ、それ以外の者は経済産業省令
  で定める法人に当たるかを委任事項の入力とする。「貸金業…その他の経済産業省令で定める事業」も同じ。
* 「経済産業大臣の認可を受けた場合を除く」: その兼職又は事業について、基準日以前に認可を受けていること。
* 違反の判断は基準日（兼職をし、又は事業を営んでいる日）にする。
-/

open Horei

namespace «割賦販売法»

instrument "336AC0000000159" "336AC0000000159_20250601_504AC0000000068" "法律" "割賦販売法"

namespace «第三十五条の三の三十八»

/-! ## 実体・事実 -/

/-- 第一項: 役員が営む一の事業。 -/
@[provision "35_3_38/1", term "事業" en "business", entity]
structure «第三十五条の三の三十八の事業» where
  deriving Repr, DecidableEq

/-- 第三十五条の三の三十八の判断に必要な、指定信用情報機関とその代表者・役員、兼職先の法人、営む事業及び認可に
関する事実（人ごと）。 -/
@[provision "35_3_38/1", situation]
structure «第三十五条の三の三十八の事実» extends «特定信用情報の事実», «包括信用購入あつせん業者の事実»,
    «個別信用購入あつせん業者の事実» where
  /-- その者（第二引数）がその法人（第一引数。法人でない社団又は財団を除く。）を代表する者（代表取締役、代表
  執行役、代表理事等）であるか。 -/
  «第三十五条の三の三十八_法人を代表する者である» : («法人» : Ref «民法».«人») → («者» : Ref «民法».«人») → Bool
  /-- その者（法人）が経済産業省令で定める法人に該当するか（委任事項。包括信用購入あつせん業者又は個別信用購入
  あつせん業者でない場合に限つて問う。）。 -/
  «第三十五条の三の三十八_経済産業省令で定める法人に該当する» : Ref «民法».«人» → Bool
  /-- その者が営む事業（すべて）。 -/
  «第三十五条の三の三十八_営む事業» : Ref «民法».«人» → List (Ref «第三十五条の三の三十八の事業»)
  /-- その事業が貸金業法第二条第一項に規定する貸金業であるか（同法は未符号化）。 -/
  «第三十五条の三の三十八_貸金業法第二条第一項に規定する貸金業である» : Ref «第三十五条の三の三十八の事業» → Bool
  /-- その事業が経済産業省令で定める事業に該当するか（委任事項。貸金業でない場合に限つて問う。）。 -/
  «第三十五条の三の三十八_経済産業省令で定める事業に該当する» : Ref «第三十五条の三の三十八の事業» → Bool
  /-- その者（第二引数）が、その法人（第一引数が `.inl`）の代表者となり、若しくは常務に従事し、又はその事業
  （第一引数が `.inr`）を営むことについて経済産業大臣の認可を受けた日（受けていなければ none）。 -/
  «第三十五条の三の三十八_認可を受けた日» :
    («対象» : Ref «民法».«人» ⊕ Ref «第三十五条の三の三十八の事業») → («者» : Ref «民法».«人») → Option Date
attribute [provision "35_3_38/1", term "代表者" context "法人の代表者" en "representative (of a corporation)"] «割賦販売法».«第三十五条の三の三十八».«第三十五条の三の三十八の事実».«第三十五条の三の三十八_法人を代表する者である»
attribute [provision "35_3_38/1", term "経済産業省令で定める" context "経済産業省令で定める法人" en "specified by Order of the Ministry of Economy, Trade and Industry (corporation)" status "delegated"] «割賦販売法».«第三十五条の三の三十八».«第三十五条の三の三十八の事実».«第三十五条の三の三十八_経済産業省令で定める法人に該当する»
attribute [provision "35_3_38/1", term "営ん" en "carry on"] «割賦販売法».«第三十五条の三の三十八».«第三十五条の三の三十八の事実».«第三十五条の三の三十八_営む事業»
attribute [provision "35_3_38/1", term "貸金業法第二条第一項に規定する貸金業" en "money lending business under Article 2(1) of the Money Lending Business Act" status "external"] «割賦販売法».«第三十五条の三の三十八».«第三十五条の三の三十八の事実».«第三十五条の三の三十八_貸金業法第二条第一項に規定する貸金業である»
attribute [provision "35_3_38/1", term "経済産業省令で定める" context "経済産業省令で定める事業" en "specified by Order of the Ministry of Economy, Trade and Industry (business)" status "delegated"] «割賦販売法».«第三十五条の三の三十八».«第三十五条の三の三十八の事実».«第三十五条の三の三十八_経済産業省令で定める事業に該当する»
attribute [provision "35_3_38/1", term "認可を受けた" actor "経済産業大臣" en "received the authorization"] «割賦販売法».«第三十五条の三の三十八».«第三十五条の三の三十八の事実».«第三十五条の三の三十八_認可を受けた日»

/-- 第一項: 兼職又は事業を営むことを認可する権限（経済産業大臣の権限）。 -/
@[provision "35_3_38/1", term "認可" actor "経済産業大臣"
    en "authorization (concurrent posts of officers of a designated credit information agency)"]
def «第三十五条の三の三十八第一項の認可の権限» : Ref «第四十八条の権限» :=
  named% "割賦販売法第三十五条の三の三十八第一項の認可"

/-! ## 代表者・常務に従事する役員 -/

/-- 第一項: その者がその法人の代表者である。法人でない社団又は財団にあつては代表者又は管理人の地位、その他の
法人にあつてはその法人を代表する者であることによる。 -/
@[provision "35_3_38/1", term "代表者となり" en "becoming a representative (of a corporation)"]
def «法人の代表者» (w : «第三十五条の三の三十八の事実») («法人» «者» : Ref «民法».«人») : Prop :=
  if «民法».«法人でない社団又は財団» (w.«人としての事実» «法人») then
    «民法».«法人における地位».«代表者又は管理人» ∈ w.«就いている地位» «法人» «者»
  else
    w.«第三十五条の三の三十八_法人を代表する者である» «法人» «者» = true

instance (w : «第三十五条の三の三十八の事実») (c p : Ref «民法».«人») :
    Decidable («法人の代表者» w c p) := by
  unfold «法人の代表者»; infer_instance

/-- 第一項の義務者（指定信用情報機関の代表者、常務に従事する役員）。 -/
@[provision "35_3_38/1", term "代表者及び常務に従事する役員" en "representatives and officers engaged in ordinary business"]
inductive «兼職の制限の義務者» where
  /-- 指定信用情報機関の代表者。 -/
  | «代表者»
  /-- 指定信用情報機関の常務に従事する役員。 -/
  | «常務に従事する役員»
  deriving Repr, DecidableEq
attribute [provision "35_3_38/1", term "代表者" context "指定信用情報機関の代表者" en "representative"] «割賦販売法».«第三十五条の三の三十八».«兼職の制限の義務者».«代表者»
attribute [provision "35_3_38/1", term "常務に従事する役員" en "officer engaged in ordinary business"] «割賦販売法».«第三十五条の三の三十八».«兼職の制限の義務者».«常務に従事する役員»

/-- 第一項: その者が当該指定信用情報機関の代表者であり、又は常務に従事する役員（第三十五条の三の三十六第一項
第四号括弧書の役員）である（義務者の別による）。 -/
@[provision "35_3_38/1", term "指定信用情報機関の代表者及び常務に従事する役員"
    en "representatives and officers engaged in ordinary business of a designated credit information agency"]
def «義務者に該当する» (k : «兼職の制限の義務者») (w : «第三十五条の三の三十八の事実»)
    («指定信用情報機関» «役員» : Ref «民法».«人») : Prop :=
  match k with
  | .«代表者» => «法人の代表者» w «指定信用情報機関» «役員»
  | .«常務に従事する役員» =>
    «第三十五条の三の三十六の役員» w.«to人の事実» «指定信用情報機関» «役員» ∧
    w.«常務に従事する» «指定信用情報機関» «役員» = true

instance (k : «兼職の制限の義務者») (w : «第三十五条の三の三十八の事実») (m p : Ref «民法».«人») :
    Decidable («義務者に該当する» k w m p) := by
  unfold «義務者に該当する»; split <;> infer_instance

/-! ## 経済産業省令で定める法人・事業 -/

/-- 第一項: その者が包括信用購入あつせん業者（第三十条第一項）又は個別信用購入あつせん業者（第三十五条の三の二
第一項）である。 -/
@[provision "35_3_38/1", term "包括信用購入あつせん業者又は個別信用購入あつせん業者"
    en "comprehensive credit purchase intermediary or individual credit purchase intermediary"]
def «包括信用購入あつせん業者又は個別信用購入あつせん業者» (w : «第三十五条の三の三十八の事実»)
    («者» : Ref «民法».«人») : Prop :=
  «包括信用購入あつせん業者» w.«to包括信用購入あつせん業者の事実» «者» ∨
  «個別信用購入あつせん業者» w.«to個別信用購入あつせん業者の事実» «者»

instance (w : «第三十五条の三の三十八の事実») (p : Ref «民法».«人») :
    Decidable («包括信用購入あつせん業者又は個別信用購入あつせん業者» w p) := by
  unfold «包括信用購入あつせん業者又は個別信用購入あつせん業者»; infer_instance

/-- 兼職先が経済産業省令で定める法人に該当する（委任事項。包括信用購入あつせん業者又は個別信用購入あつせん業者
以外の者について問う。）。 -/
@[provision "35_3_38/1", term "経済産業省令で定める法人"
    en "corporation specified by Order of the Ministry of Economy, Trade and Industry" status "delegated"]
def «経済産業省令で定める法人に該当する» (w : «第三十五条の三の三十八の事実») («法人» : Ref «民法».«人») : Prop :=
  w.«第三十五条の三の三十八_経済産業省令で定める法人に該当する» «法人» = true

instance (w : «第三十五条の三の三十八の事実») (p : Ref «民法».«人») :
    Decidable («経済産業省令で定める法人に該当する» w p) := by
  unfold «経済産業省令で定める法人に該当する»; infer_instance

/-- 包括信用購入あつせん業者又は個別信用購入あつせん業者その他の経済産業省令で定める法人。包括信用購入あつせん
業者又は個別信用購入あつせん業者であるときは法人であること、その他の者は経済産業省令で定める法人に該当すること。 -/
@[provision "35_3_38/1", term "包括信用購入あつせん業者又は個別信用購入あつせん業者その他の経済産業省令で定める法人"
    en "comprehensive credit purchase intermediary, individual credit purchase intermediary or other corporation specified by Order of the Ministry of Economy, Trade and Industry"]
def «経済産業省令で定める法人» (w : «第三十五条の三の三十八の事実») («法人» : Ref «民法».«人») : Prop :=
  if «包括信用購入あつせん業者又は個別信用購入あつせん業者» w «法人» then
    «民法».«法人» (w.«人としての事実» «法人»)
  else «経済産業省令で定める法人に該当する» w «法人»

instance (w : «第三十五条の三の三十八の事実») (p : Ref «民法».«人») :
    Decidable («経済産業省令で定める法人» w p) := by
  unfold «経済産業省令で定める法人»; infer_instance

-- PLACEHOLDER 358AC1000000032:2/1 «貸金業法第二条第一項に規定する貸金業»
/-- 貸金業法第二条第一項に規定する貸金業（同法は未符号化であり入力とする。）。 -/
@[provision "35_3_38/1", term "貸金業法第二条第一項に規定する貸金業"
    en "money lending business under Article 2(1) of the Money Lending Business Act" status "external"]
def «貸金業法第二条第一項に規定する貸金業» (w : «第三十五条の三の三十八の事実») (e : Ref «第三十五条の三の三十八の事業») :
    Prop :=
  w.«第三十五条の三の三十八_貸金業法第二条第一項に規定する貸金業である» e = true

instance (w : «第三十五条の三の三十八の事実») (e : Ref «第三十五条の三の三十八の事業») :
    Decidable («貸金業法第二条第一項に規定する貸金業» w e) := by
  unfold «貸金業法第二条第一項に規定する貸金業»; infer_instance

/-- 経済産業省令で定める事業に該当する（委任事項）。 -/
@[provision "35_3_38/1", term "経済産業省令で定める事業"
    en "business specified by Order of the Ministry of Economy, Trade and Industry" status "delegated"]
def «経済産業省令で定める事業に該当する» (w : «第三十五条の三の三十八の事実») (e : Ref «第三十五条の三の三十八の事業») :
    Prop :=
  w.«第三十五条の三の三十八_経済産業省令で定める事業に該当する» e = true

instance (w : «第三十五条の三の三十八の事実») (e : Ref «第三十五条の三の三十八の事業») :
    Decidable («経済産業省令で定める事業に該当する» w e) := by
  unfold «経済産業省令で定める事業に該当する»; infer_instance

/-- 貸金業法第二条第一項に規定する貸金業その他の経済産業省令で定める事業。 -/
@[provision "35_3_38/1", term "貸金業法第二条第一項に規定する貸金業その他の経済産業省令で定める事業"
    en "money lending business under Article 2(1) of the Money Lending Business Act or other business specified by Order of the Ministry of Economy, Trade and Industry"]
def «経済産業省令で定める事業» (w : «第三十五条の三の三十八の事実») (e : Ref «第三十五条の三の三十八の事業») : Prop :=
  «貸金業法第二条第一項に規定する貸金業» w e ∨ «経済産業省令で定める事業に該当する» w e

instance (w : «第三十五条の三の三十八の事実») (e : Ref «第三十五条の三の三十八の事業») :
    Decidable («経済産業省令で定める事業» w e) := by
  unfold «経済産業省令で定める事業»; infer_instance

/-! ## 第一項 -/

/-- 第一項: 基準日以前に経済産業大臣の認可を受けている。 -/
@[provision "35_3_38/1", term "経済産業大臣の認可を受けた場合"
    en "where the authorization of the Minister of Economy, Trade and Industry has been obtained"]
def «認可を受けた» («基準日» : Date) («認可を受けた日» : Option Date) : Prop :=
  ∃ d ∈ «認可を受けた日».toList, d ≤ «基準日»

instance («基準日» : Date) (o : Option Date) : Decidable («認可を受けた» «基準日» o) := by
  unfold «認可を受けた»; infer_instance

/-- 第一項: その者が、その法人（経済産業省令で定める法人）の代表者となり、又は常務に従事している。 -/
@[provision "35_3_38/1", term "包括信用購入あつせん業者又は個別信用購入あつせん業者その他の経済産業省令で定める法人の代表者となり、若しくは常務に従事し"
    en "becoming a representative of, or engaging in the ordinary business of, a comprehensive credit purchase intermediary, an individual credit purchase intermediary or other corporation specified by METI Order"]
def «禁止される兼職» (w : «第三十五条の三の三十八の事実») («兼職先の法人» «者» : Ref «民法».«人») :
    Prop :=
  «経済産業省令で定める法人» w «兼職先の法人» ∧
  («法人の代表者» w «兼職先の法人» «者» ∨ w.«常務に従事する» «兼職先の法人» «者» = true)

instance (w : «第三十五条の三の三十八の事実») (c p : Ref «民法».«人») :
    Decidable («禁止される兼職» w c p) := by
  unfold «禁止される兼職»; infer_instance

/-- 第一項: 指定信用情報機関の代表者及び常務に従事する役員は、経済産業大臣の認可を受けた場合を除くほか、包括信用
購入あつせん業者又は個別信用購入あつせん業者その他の経済産業省令で定める法人の代表者となり、若しくは常務に従事し、
又は貸金業法第二条第一項に規定する貸金業その他の経済産業省令で定める事業を営んではならない。義務者ごとの禁止で
あり、基準日に指定信用情報機関の当該義務者である者が、期限の定めなく負う（特定の者に対して負うものではない。）。 -/
@[provision "35_3_38/1", term "指定信用情報機関の代表者及び常務に従事する役員は、経済産業大臣の認可を受けた場合を除くほか、包括信用購入あつせん業者又は個別信用購入あつせん業者その他の経済産業省令で定める法人の代表者となり、若しくは常務に従事し、又は貸金業法第二条第一項に規定する貸金業その他の経済産業省令で定める事業を営んではならない"
    en "the representatives and officers engaged in ordinary business of a designated credit information agency shall not, except with the authorization of the Minister of Economy, Trade and Industry, become a representative of or engage in the ordinary business of a comprehensive credit purchase intermediary, an individual credit purchase intermediary or other corporation specified by METI Order, nor carry on money lending business under Article 2(1) of the Money Lending Business Act or other business specified by METI Order"]
def «兼職の制限» («基準日» : Date) (k : «兼職の制限の義務者») (w : «第三十五条の三の三十八の事実»)
    («指定信用情報機関» «役員» : Ref «民法».«人») : Option (Duty «民法».«人» «国家行政組織法».«行政機関») :=
  if «割賦販売法».«指定信用情報機関» «基準日» w.«to指定信用情報機関の事実» «指定信用情報機関» ∧
      «義務者に該当する» k w «指定信用情報機関» «役員» then
    some { obligor := .person «役員», owedTo := .none, deadline := .continuing }
  else none

/-- 第一項の禁止に違反する: 当該義務者として制限を受ける者が、基準日に、経済産業大臣の認可を受けずに経済産業省令で
定める法人（当該指定信用情報機関以外の者。この状況の人から探す。）の代表者となり若しくは常務に従事し、又は経済産業省令で
定める事業を営んでいる。 -/
@[provision "35_3_38/1", term "経済産業大臣の認可を受けた場合を除くほか、包括信用購入あつせん業者又は個別信用購入あつせん業者その他の経済産業省令で定める法人の代表者となり、若しくは常務に従事し、又は貸金業法第二条第一項に規定する貸金業その他の経済産業省令で定める事業を営ん"
    en "becoming, without the authorization of the Minister of Economy, Trade and Industry, a representative of or engaging in the ordinary business of such a corporation, or carrying on such a business"]
def «兼職の制限に違反する» («基準日» : Date) (k : «兼職の制限の義務者») (w : «第三十五条の三の三十八の事実»)
    («指定信用情報機関» «役員» : Ref «民法».«人») : Prop :=
  («兼職の制限» «基準日» k w «指定信用情報機関» «役員»).isSome ∧
  ((∃ c ∈ w.«この状況の人», c ≠ «指定信用情報機関» ∧ «禁止される兼職» w c «役員» ∧
      ¬ «認可を受けた» «基準日» (w.«第三十五条の三の三十八_認可を受けた日» (.inl c) «役員»)) ∨
    ∃ e ∈ w.«第三十五条の三の三十八_営む事業» «役員», «経済産業省令で定める事業» w e ∧
      ¬ «認可を受けた» «基準日» (w.«第三十五条の三の三十八_認可を受けた日» (.inr e) «役員»))

instance («基準日» : Date) (k : «兼職の制限の義務者») (w : «第三十五条の三の三十八の事実») (m p : Ref «民法».«人») :
    Decidable («兼職の制限に違反する» «基準日» k w m p) := by
  unfold «兼職の制限に違反する»; infer_instance

end «第三十五条の三の三十八»

end «割賦販売法»
