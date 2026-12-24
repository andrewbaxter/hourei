import Horei
import Law.L129AC0000000089.Persons
import Law.L356AC0000000059.Art2
import Law.L356AC0000000059.Art16_2
import Law.L356AC0000000059.Art16_4
import Law.L356AC0000000059.Art30

/-! # 銀行法施行規則 第十七条の七の二（基準議決権数を超えて議決権を保有することができる場合）

法第十六条の四第四項第一号・第五号・第六号の「内閣府令で定める場合」を定める（各項の定義は `defines` で
同条の委任された語に答える。）。

* 第一項（第一号の場合）: 法第十六条の二第四項の認可を受けて他の銀行、長期信用銀行、証券専門会社、
  証券仲介専門会社、保険会社又は少額短期保険業者（`«第十七条の七の二の他の銀行等»`）を子会社とした場合。
* 第二項（第五号の場合）: 法第三十条第二項の認可を受けた吸収分割により、他の銀行又は長期信用銀行の
  事業を承継した場合（第一号）、又は承継により他の銀行等を子会社とした場合（第二号）。
* 第三項（第六号の場合）: 法第三十条第三項の認可を受けた事業の譲受けにより、他の銀行、長期信用銀行、
  信用金庫、信用協同組合又は労働金庫（これらの連合会を含む。）の事業を譲り受けた場合（第一号）、
  又は譲受けにより他の銀行等を子会社とした場合（第二号）。

読み方（関係による符号化。`Horei.Relation`）:

* 銀行、会社、事業を承継させた会社・譲り渡した者はいずれも人（`Ref «民法».«人»`）であり、吸収分割・事業の譲受けは
  法第三十条の会社分割等（`Ref «銀行法施行令».«会社分割等»`）である。各定義は法第十六条の四の委任された語と同じ
  引数をとる: 第一項は銀行と子会社とした会社、第二項・第三項は会社分割等（当該銀行は、吸収分割により事業を承継する
  会社（法第十六条の四の `«第十六条の四_分割により事業を承継する会社»`）又は事業を譲り受ける者（法第三十条の
  `«事業を譲り受ける者»`）である。）。参照符号化は法第十六条の四の事由の列挙（`«第四項の事由»`）と、会社の番号を
  持つ本条の記録（吸収分割の事実・事業の譲受けの事実）を受け取つていた。
* 吸収分割により事業を承継させた会社は、法第三十条の会社分割の当事者である会社のうち承継する会社以外の会社、
  事業を譲り渡した者は法第三十条の `«事業を譲り渡す者»` である（本条の事実としては置かない。）。
* 承継又は譲受けにより子会社とした会社は、会社分割等とその会社の間の事実（本条の事実）とし、この状況の人の中から
  探す。子会社であるかは法第二条第八項、法第十六条の二第四項の認可は法第十六条の二の `«第四項の認可を受けた日»`、
  法第三十条第二項・第三項の認可は法第十六条の四の `«第四項の第三十条第二項の認可»`・`«第四項の第三十条第三項の
  認可»` による。
* 銀行は法第二条、長期信用銀行・証券専門会社・証券仲介専門会社・保険会社・少額短期保険業者は法第十六条の二の
  定義による（参照符号化の `«第十七条の七の二の長期信用銀行»`（番号で会社を探す補助）は不要になつた。）。
* 信用金庫・信用協同組合・労働金庫（これらの連合会を含む。）は、法第三十条第四項の `«信用金庫等»`（事業を譲り渡す
  者の `«協同組織金融機関の別»` を読む外部の定義）を用いる。参照符号化の本条のプレースホルダー
  （`«第十七条の七の二の信用金庫又は信用金庫連合会»` ほか二つ）と本条の別の列挙は、同項の同じ語のプレースホルダーに
  置き換えた。 -/

open Horei «銀行法»

namespace «銀行法施行規則»

instrument "357M50000040010" "357M50000040010_20260930_508M60000002086" "府省令" "銀行法施行規則"

/-! ## 事実 -/

/-- 第十七条の七の二の判断に必要な事実（法第十六条の四の事実と法第三十条第四項の事実を拡張する。）。 -/
@[provision "17_7_2", situation]
structure «第十七条の七の二の事実» extends «第十六条の四の事実», «第三十条第四項の事実» where
  /-- 第二項第二号: 当該銀行が、その吸収分割により事業を承継したことにより、その会社を子会社としたか。 -/
  «第十七条の七の二_吸収分割により事業を承継したことにより子会社とした» :
    («会社分割» : Ref «銀行法施行令».«会社分割等») → («会社» : Ref «民法».«人») → Bool
  /-- 第三項第二号: 当該銀行が、その事業の譲受けをしたことにより、その会社を子会社としたか。 -/
  «第十七条の七の二_事業の譲受けをしたことにより子会社とした» :
    («事業の譲受け» : Ref «銀行法施行令».«会社分割等») → («会社» : Ref «民法».«人») → Bool
attribute [provision "17_7_2/2/2", term "吸収分割により事業を承継したことにより他の銀行、長期信用銀行、証券専門会社、証券仲介専門会社、保険会社又は少額短期保険業者を子会社とした" en "made another bank, long-term credit bank, specialized securities company, specialized securities intermediary company, insurance company or small-amount short-term insurer a subsidiary by succeeding to business through absorption-type split"] «銀行法施行規則».«第十七条の七の二の事実».«第十七条の七の二_吸収分割により事業を承継したことにより子会社とした»
attribute [provision "17_7_2/3/2", term "事業の譲受けをしたことにより他の銀行、長期信用銀行、証券専門会社、証券仲介専門会社、保険会社又は少額短期保険業者を子会社とした" en "made another bank, long-term credit bank, specialized securities company, specialized securities intermediary company, insurance company or small-amount short-term insurer a subsidiary by acquiring business"] «銀行法施行規則».«第十七条の七の二の事実».«第十七条の七の二_事業の譲受けをしたことにより子会社とした»

/-! ## 共通: 他の銀行等 -/

/-- 会社 c が当該銀行以外の銀行（他の銀行）である。 -/
@[provision "17_7_2/1", term "他の銀行" en "another bank"]
def «第十七条の七の二の他の銀行» (w : «第十七条の七の二の事実») («当該銀行» c : Ref «民法».«人») : Prop :=
  c ≠ «当該銀行» ∧ «第十六条の二第一項第一号に掲げる会社» w.«to銀行の事実» c

instance (w : «第十七条の七の二の事実») (b c : Ref «民法».«人») : Decidable («第十七条の七の二の他の銀行» w b c) := by
  unfold «第十七条の七の二の他の銀行»; infer_instance

/-- 第一項・第二項第二号・第三項第二号: 会社 c が、当該銀行にとつて他の銀行、長期信用銀行、証券専門会社、
証券仲介専門会社、保険会社又は少額短期保険業者である。 -/
@[provision "17_7_2/1", term "他の銀行、長期信用銀行、証券専門会社、証券仲介専門会社、保険会社又は少額短期保険業者" en "another bank, long-term credit bank, specialized securities company, specialized securities intermediary company, insurance company or small-amount short-term insurer"]
def «第十七条の七の二の他の銀行等» (w : «第十七条の七の二の事実») («当該銀行» c : Ref «民法».«人») : Prop :=
  «第十七条の七の二の他の銀行» w «当該銀行» c ∨
  «長期信用銀行» w.«to第十六条の二の事実» c ∨
  «証券専門会社» w.«to第十六条の二の事実» «当該銀行» c ∨
  «証券仲介専門会社» w.«to第十六条の二の事実» «当該銀行» c ∨
  «保険会社» w.«to第十六条の二の事実» c ∨
  «少額短期保険業者» w.«to第十六条の二の事実» c

instance (w : «第十七条の七の二の事実») (b c : Ref «民法».«人») :
    Decidable («第十七条の七の二の他の銀行等» w b c) := by
  unfold «第十七条の七の二の他の銀行等»; infer_instance

/-! ## 第一項 法第十六条の四第四項第一号の場合 -/

/-- 第一項: 法第十六条の四第四項第一号に規定する内閣府令で定める場合は、当該銀行が法第十六条の二第四項の
認可を受けて他の銀行、長期信用銀行、証券専門会社、証券仲介専門会社、保険会社又は少額短期保険業者を子会社
とした場合とする。 -/
@[provision "17_7_2/1", term "法第十六条の四第四項第一号に規定する内閣府令で定める場合は、当該銀行が法第十六条の二第四項の認可を受けて他の銀行、長期信用銀行、証券専門会社、証券仲介専門会社、保険会社又は少額短期保険業者を子会社とした場合とする"
    en "the cases specified by Cabinet Office Ordinance under Article 16-4(4)(i) of the Act are where the bank, with the authorization under Article 16-2(4) of the Act, has made another bank, long-term credit bank, specialized securities company, specialized securities intermediary company, insurance company or small-amount short-term insurer its subsidiary",
  defines «銀行法».«第四項第一号の内閣府令で定める場合»]
def «第十七条の七の二第一項の場合» (w : «第十七条の七の二の事実») («当該銀行» «当該会社» : Ref «民法».«人») : Prop :=
  «銀行» w.«to銀行の事実» «当該銀行» ∧
  (w.«第四項の認可を受けた日» «当該銀行» «当該会社»).isSome = true ∧
  «子会社» w.«to子会社の事実» «当該銀行» «当該会社» ∧
  «第十七条の七の二の他の銀行等» w «当該銀行» «当該会社»

instance (w : «第十七条の七の二の事実») (b c : Ref «民法».«人») :
    Decidable («第十七条の七の二第一項の場合» w b c) := by
  unfold «第十七条の七の二第一項の場合»; infer_instance

/-! ## 第二項 法第十六条の四第四項第五号の場合 -/

/-- 第二項: その会社分割が、法第三十条第二項の認可を受けて当該銀行（事業を承継する会社）がした吸収分割である。 -/
@[provision "17_7_2/2/1", term "法第三十条第二項の認可を受けて吸収分割" en "absorption-type split with the authorization under Article 30(2) of the Act"]
def «第十七条の七の二_認可を受けた吸収分割» (w : «第十七条の七の二の事実») («会社分割» : Ref «銀行法施行令».«会社分割等») :
    Prop :=
  w.«会社分割等の別» «会社分割» = .«会社分割» ∧
  w.«第十六条の四_吸収分割» «会社分割» = true ∧
  «第四項の第三十条第二項の認可» w.«to第十六条の四の事実» «会社分割»

instance (w : «第十七条の七の二の事実») (x : Ref «銀行法施行令».«会社分割等») :
    Decidable («第十七条の七の二_認可を受けた吸収分割» w x) := by
  unfold «第十七条の七の二_認可を受けた吸収分割»; infer_instance

/-- 第二項第一号: その吸収分割によりその事業を当該銀行に承継させた会社（会社分割の当事者である会社のうち、事業を
承継する会社以外のもの）である。 -/
@[provision "17_7_2/2/1", term "他の銀行又は長期信用銀行の事業を承継した"
    en "succeeded to the business of another bank or long-term credit bank"]
def «第十七条の七の二_吸収分割により事業を承継させた会社» (w : «第十七条の七の二の事実»)
    («会社分割» : Ref «銀行法施行令».«会社分割等») (c : Ref «民法».«人») : Prop :=
  c ∈ w.«会社分割の当事者である会社» «会社分割» ∧ c ≠ w.«第十六条の四_分割により事業を承継する会社» «会社分割»

instance (w : «第十七条の七の二の事実») (x : Ref «銀行法施行令».«会社分割等») (c : Ref «民法».«人») :
    Decidable («第十七条の七の二_吸収分割により事業を承継させた会社» w x c) := by
  unfold «第十七条の七の二_吸収分割により事業を承継させた会社»; infer_instance

/-- 第二項第一号: 当該銀行が法第三十条第二項の認可を受けて吸収分割により他の銀行又は長期信用銀行の事業を
承継した場合。 -/
@[provision "17_7_2/2/1", term "当該銀行が法第三十条第二項の認可を受けて吸収分割により他の銀行又は長期信用銀行の事業を承継した場合"
    en "where the bank, with the authorization under Article 30(2) of the Act, has succeeded to the business of another bank or long-term credit bank by absorption-type split"]
def «第十七条の七の二第二項第一号の場合» (w : «第十七条の七の二の事実») («会社分割» : Ref «銀行法施行令».«会社分割等») :
    Prop :=
  «第十七条の七の二_認可を受けた吸収分割» w «会社分割» ∧
  ∃ c ∈ w.«会社分割の当事者である会社» «会社分割»,
    «第十七条の七の二_吸収分割により事業を承継させた会社» w «会社分割» c ∧
    («第十七条の七の二の他の銀行» w (w.«第十六条の四_分割により事業を承継する会社» «会社分割») c ∨
     «長期信用銀行» w.«to第十六条の二の事実» c)

instance (w : «第十七条の七の二の事実») (x : Ref «銀行法施行令».«会社分割等») :
    Decidable («第十七条の七の二第二項第一号の場合» w x) := by
  unfold «第十七条の七の二第二項第一号の場合»; infer_instance

/-- 第二項第二号: 当該銀行が、その吸収分割により事業を承継したことにより、その会社を子会社とした。 -/
@[provision "17_7_2/2/2", term "吸収分割により事業を承継したことにより他の銀行、長期信用銀行、証券専門会社、証券仲介専門会社、保険会社又は少額短期保険業者を子会社とした"
    en "made another bank, long-term credit bank, specialized securities company, specialized securities intermediary company, insurance company or small-amount short-term insurer a subsidiary by succeeding to business through absorption-type split"]
def «第十七条の七の二_吸収分割により子会社とした» (w : «第十七条の七の二の事実»)
    («会社分割» : Ref «銀行法施行令».«会社分割等») (c : Ref «民法».«人») : Prop :=
  w.«第十七条の七の二_吸収分割により事業を承継したことにより子会社とした» «会社分割» c = true

instance (w : «第十七条の七の二の事実») (x : Ref «銀行法施行令».«会社分割等») (c : Ref «民法».«人») :
    Decidable («第十七条の七の二_吸収分割により子会社とした» w x c) := by
  unfold «第十七条の七の二_吸収分割により子会社とした»; infer_instance

/-- 第二項第二号: 当該銀行が法第三十条第二項の認可を受けて吸収分割により事業を承継したことにより他の銀行、
長期信用銀行、証券専門会社、証券仲介専門会社、保険会社又は少額短期保険業者を子会社とした場合（前号に掲げる
場合を除く。）。 -/
@[provision "17_7_2/2/2", term "当該銀行が法第三十条第二項の認可を受けて吸収分割により事業を承継したことにより他の銀行、長期信用銀行、証券専門会社、証券仲介専門会社、保険会社又は少額短期保険業者を子会社とした場合（前号に掲げる場合を除く。）"
    en "where the bank, with the authorization under Article 30(2) of the Act, has made another bank, long-term credit bank, specialized securities company, specialized securities intermediary company, insurance company or small-amount short-term insurer its subsidiary by succeeding to business through absorption-type split (excluding the case in the preceding item)"]
def «第十七条の七の二第二項第二号の場合» (w : «第十七条の七の二の事実») («会社分割» : Ref «銀行法施行令».«会社分割等») :
    Prop :=
  unless'
    («第十七条の七の二_認可を受けた吸収分割» w «会社分割» ∧
      ∃ c ∈ w.«この状況の人»,
        «第十七条の七の二_吸収分割により子会社とした» w «会社分割» c ∧
        «子会社» w.«to子会社の事実» (w.«第十六条の四_分割により事業を承継する会社» «会社分割») c ∧
        «第十七条の七の二の他の銀行等» w (w.«第十六条の四_分割により事業を承継する会社» «会社分割») c)
    («第十七条の七の二第二項第一号の場合» w «会社分割»)

instance (w : «第十七条の七の二の事実») (x : Ref «銀行法施行令».«会社分割等») :
    Decidable («第十七条の七の二第二項第二号の場合» w x) := by
  unfold «第十七条の七の二第二項第二号の場合»; infer_instance

/-- 第二項: 法第十六条の四第四項第五号に規定する内閣府令で定める場合は、次に掲げる場合とする（当該銀行は、
吸収分割により事業を承継する会社である。）。 -/
@[provision "17_7_2/2", term "法第十六条の四第四項第五号に規定する内閣府令で定める場合は、次に掲げる場合とする"
    en "the cases specified by Cabinet Office Ordinance under Article 16-4(4)(v) of the Act are the following",
  defines «銀行法».«第四項第五号の内閣府令で定める場合»]
def «第十七条の七の二第二項の場合» (w : «第十七条の七の二の事実») («会社分割» : Ref «銀行法施行令».«会社分割等») :
    Prop :=
  «銀行» w.«to銀行の事実» (w.«第十六条の四_分割により事業を承継する会社» «会社分割») ∧
  («第十七条の七の二第二項第一号の場合» w «会社分割» ∨ «第十七条の七の二第二項第二号の場合» w «会社分割»)

instance (w : «第十七条の七の二の事実») (x : Ref «銀行法施行令».«会社分割等») :
    Decidable («第十七条の七の二第二項の場合» w x) := by
  unfold «第十七条の七の二第二項の場合»; infer_instance

/-! ## 第三項 法第十六条の四第四項第六号の場合 -/

/-- 第三項: その会社分割等が、法第三十条第三項の認可を受けて当該銀行（事業を譲り受ける者）がした事業の譲受け
である。 -/
@[provision "17_7_2/3/1", term "法第三十条第三項の認可を受けて" en "with the authorization under Article 30(3) of the Act"]
def «第十七条の七の二_認可を受けた事業の譲受け» (w : «第十七条の七の二の事実»)
    («事業の譲受け» : Ref «銀行法施行令».«会社分割等») : Prop :=
  w.«会社分割等の別» «事業の譲受け» = .«事業の譲渡又は譲受け» ∧
  «第四項の第三十条第三項の認可» w.«to第十六条の四の事実» «事業の譲受け»

instance (w : «第十七条の七の二の事実») (x : Ref «銀行法施行令».«会社分割等») :
    Decidable («第十七条の七の二_認可を受けた事業の譲受け» w x) := by
  unfold «第十七条の七の二_認可を受けた事業の譲受け»; infer_instance

/-- 第三項第一号: 事業を譲り渡した者が信用金庫、信用協同組合若しくは労働金庫（これらの法人をもつて組織する
連合会を含む。）である（法第三十条第四項の「信用金庫等」による。）。 -/
@[provision "17_7_2/3/1",
    term "信用金庫、信用協同組合若しくは労働金庫（これらの法人をもつて組織する連合会を含む。）"
    en "credit union, credit cooperative or labor bank (including federations organized by these corporations)"]
def «第十七条の七の二の信用金庫等» (w : «第十七条の七の二の事実») (p : Ref «民法».«人») : Prop :=
  «信用金庫等» w.«to第三十条第四項の事実» p

instance (w : «第十七条の七の二の事実») (p : Ref «民法».«人») : Decidable («第十七条の七の二の信用金庫等» w p) := by
  unfold «第十七条の七の二の信用金庫等»; infer_instance

/-- 第三項第一号: 当該銀行が法第三十条第三項の認可を受けて他の銀行若しくは長期信用銀行又は信用金庫、
信用協同組合若しくは労働金庫（これらの法人をもつて組織する連合会を含む。）の事業の譲受けをした場合。 -/
@[provision "17_7_2/3/1", term "当該銀行が法第三十条第三項の認可を受けて他の銀行若しくは長期信用銀行又は信用金庫、信用協同組合若しくは労働金庫（これらの法人をもつて組織する連合会を含む。）の事業の譲受けをした場合"
    en "where the bank, with the authorization under Article 30(3) of the Act, has acquired the business of another bank or long-term credit bank, or of a credit union, credit cooperative or labor bank (including federations organized by these corporations)"]
def «第十七条の七の二第三項第一号の場合» (w : «第十七条の七の二の事実»)
    («事業の譲受け» : Ref «銀行法施行令».«会社分割等») : Prop :=
  «第十七条の七の二_認可を受けた事業の譲受け» w «事業の譲受け» ∧
  («第十七条の七の二の他の銀行» w (w.«事業を譲り受ける者» «事業の譲受け»)
      (w.«事業を譲り渡す者» «事業の譲受け») ∨
   «長期信用銀行» w.«to第十六条の二の事実» (w.«事業を譲り渡す者» «事業の譲受け») ∨
   «第十七条の七の二の信用金庫等» w (w.«事業を譲り渡す者» «事業の譲受け»))

instance (w : «第十七条の七の二の事実») (x : Ref «銀行法施行令».«会社分割等») :
    Decidable («第十七条の七の二第三項第一号の場合» w x) := by
  unfold «第十七条の七の二第三項第一号の場合»; infer_instance

/-- 第三項第二号: 当該銀行が、その事業の譲受けをしたことにより、その会社を子会社とした。 -/
@[provision "17_7_2/3/2", term "事業の譲受けをしたことにより他の銀行、長期信用銀行、証券専門会社、証券仲介専門会社、保険会社又は少額短期保険業者を子会社とした"
    en "made another bank, long-term credit bank, specialized securities company, specialized securities intermediary company, insurance company or small-amount short-term insurer a subsidiary by acquiring business"]
def «第十七条の七の二_事業の譲受けにより子会社とした» (w : «第十七条の七の二の事実»)
    («事業の譲受け» : Ref «銀行法施行令».«会社分割等») (c : Ref «民法».«人») : Prop :=
  w.«第十七条の七の二_事業の譲受けをしたことにより子会社とした» «事業の譲受け» c = true

instance (w : «第十七条の七の二の事実») (x : Ref «銀行法施行令».«会社分割等») (c : Ref «民法».«人») :
    Decidable («第十七条の七の二_事業の譲受けにより子会社とした» w x c) := by
  unfold «第十七条の七の二_事業の譲受けにより子会社とした»; infer_instance

/-- 第三項第二号: 当該銀行が法第三十条第三項の認可を受けて事業の譲受けをしたことにより他の銀行、長期信用
銀行、証券専門会社、証券仲介専門会社、保険会社又は少額短期保険業者を子会社とした場合（前号に掲げる場合を
除く。）。 -/
@[provision "17_7_2/3/2", term "当該銀行が法第三十条第三項の認可を受けて事業の譲受けをしたことにより他の銀行、長期信用銀行、証券専門会社、証券仲介専門会社、保険会社又は少額短期保険業者を子会社とした場合（前号に掲げる場合を除く。）"
    en "where the bank, with the authorization under Article 30(3) of the Act, has made another bank, long-term credit bank, specialized securities company, specialized securities intermediary company, insurance company or small-amount short-term insurer its subsidiary by acquiring business (excluding the case in the preceding item)"]
def «第十七条の七の二第三項第二号の場合» (w : «第十七条の七の二の事実»)
    («事業の譲受け» : Ref «銀行法施行令».«会社分割等») : Prop :=
  unless'
    («第十七条の七の二_認可を受けた事業の譲受け» w «事業の譲受け» ∧
      ∃ c ∈ w.«この状況の人»,
        «第十七条の七の二_事業の譲受けにより子会社とした» w «事業の譲受け» c ∧
        «子会社» w.«to子会社の事実» (w.«事業を譲り受ける者» «事業の譲受け») c ∧
        «第十七条の七の二の他の銀行等» w (w.«事業を譲り受ける者» «事業の譲受け») c)
    («第十七条の七の二第三項第一号の場合» w «事業の譲受け»)

instance (w : «第十七条の七の二の事実») (x : Ref «銀行法施行令».«会社分割等») :
    Decidable («第十七条の七の二第三項第二号の場合» w x) := by
  unfold «第十七条の七の二第三項第二号の場合»; infer_instance

/-- 第三項: 法第十六条の四第四項第六号に規定する内閣府令で定める場合は、次に掲げる場合とする（当該銀行は、
事業を譲り受ける者である。）。 -/
@[provision "17_7_2/3", term "法第十六条の四第四項第六号に規定する内閣府令で定める場合は、次に掲げる場合とする"
    en "the cases specified by Cabinet Office Ordinance under Article 16-4(4)(vi) of the Act are the following",
  defines «銀行法».«第四項第六号の内閣府令で定める場合»]
def «第十七条の七の二第三項の場合» (w : «第十七条の七の二の事実») («事業の譲受け» : Ref «銀行法施行令».«会社分割等») :
    Prop :=
  «銀行» w.«to銀行の事実» (w.«事業を譲り受ける者» «事業の譲受け») ∧
  («第十七条の七の二第三項第一号の場合» w «事業の譲受け» ∨ «第十七条の七の二第三項第二号の場合» w «事業の譲受け»)

instance (w : «第十七条の七の二の事実») (x : Ref «銀行法施行令».«会社分割等») :
    Decidable («第十七条の七の二第三項の場合» w x) := by
  unfold «第十七条の七の二第三項の場合»; infer_instance

end «銀行法施行規則»
