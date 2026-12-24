import Horei
import Law.L129AC0000000089.Persons
import Law.L356AC0000000059.Art2
import Law.L356AC0000000059.Art52_24
import Law.L357M50000040010.Art17_7_2

/-! # 銀行法施行規則 第三十四条の二十二（基準議決権数を超えて議決権を保有することができる場合）

法第五十二条の二十四第四項第四号・第六号・第七号の「内閣府令で定める場合」を定める（各項の定義は `defines` で
同条の委任事項に答える。）。いずれも、当該銀行持株会社が銀行、長期信用銀行、証券専門会社、証券仲介専門会社、
保険会社又は少額短期保険業者（`«第三十四条の二十二の銀行等»`）を子会社とした場合である。

* 第一項（第四号の場合）: 法第五十二条の二十三第三項の認可を受けて銀行等を子会社とした場合。
* 第二項（第六号の場合）: 法第五十二条の三十五第二項の認可を受けて吸収分割により事業を承継したことにより
  銀行等を子会社とした場合。
* 第三項（第七号の場合）: 法第五十二条の三十五第三項の認可を受けて事業の譲受けをしたことにより銀行等を
  子会社とした場合。

読み方（関係による符号化。`Horei.Relation`）:

* 銀行持株会社と子会社とした会社は人（`Ref «民法».«人»`）、吸収分割・事業の譲受けは銀行法施行令第六条の実体
  （`Ref «銀行法施行令».«会社分割等»`）である。第一項の規定は状況、当該銀行持株会社（`«当該銀行持株会社»`）と
  当該会社を、第二項・第三項の規定は行為の前の世界（`«行為の前»`。法第五十二条の三十五の判断に要する。）、状況、
  当該銀行持株会社と会社分割等を受け取る（法第五十二条の二十四第四項各号の場合の定義と同じ引数。旧符号化は同条の
  事由の列挙 `«第五十二条の二十四第四項の事由»` を受け取つていた。）。
* 状況 `«第三十四条の二十二の事実»` は法第五十二条の二十四の事実と第十七条の七の二の事実を拡張する。吸収分割・事業の
  譲受けにより子会社とした会社は、銀行についての同じ事実である第十七条の七の二の `«第十七条の七の二_会社分割等により
  子会社とした»`（会社分割等と会社の事実）を用いる（旧符号化の `«第三十四条の二十二第二項の吸収分割の事実»`・
  `«第三十四条の二十二第三項の事業の譲受けの事実»` の会社の番号の一覧はなくなつた。）。
* 銀行は法第二条、長期信用銀行・証券専門会社・証券仲介専門会社・保険会社・少額短期保険業者は法第十六条の二、子会社は
  法第二条第八項、銀行持株会社は法第二条第十三項の定義を用いる。法第五十二条の二十三第三項の認可を受けたかは、
  法第五十二条の二十四第四項第四号と同じく、法第十六条の二の「第四項の認可を受けた日」を同項について読む。
  法第五十二条の三十五第二項・第三項の会社分割等と認可は同条と法第五十二条の二十四の定義による。
-/

open Horei «銀行法»

namespace «銀行法施行規則»

instrument "357M50000040010" "357M50000040010_20260930_508M60000002086" "府省令" "銀行法施行規則"

/-! ## 事実 -/

/-- 第三十四条の二十二の判断に必要な事実（法第五十二条の二十四の事実と、会社分割等により子会社とした会社について
の第十七条の七の二の事実を拡張する。）。 -/
@[provision "34_22/1", situation]
structure «第三十四条の二十二の事実» extends «第五十二条の二十四の事実», «第十七条の七の二の事実» where

/-! ## 共通: 銀行等 -/

/-- 第一項から第三項まで: 会社が銀行、長期信用銀行、証券専門会社、証券仲介専門会社、保険会社又は少額短期保険業者で
ある。 -/
@[provision "34_22/1", term "銀行、長期信用銀行、証券専門会社、証券仲介専門会社、保険会社又は少額短期保険業者"
    en "bank, long-term credit bank, specialized securities company, specialized securities intermediary company, insurance company or small-amount short-term insurer"]
def «第三十四条の二十二の銀行等» (w : «第十六条の二の事実») («当該銀行持株会社» «会社» : Ref «民法».«人») : Prop :=
  «銀行法».«銀行» w.«to銀行の事実» «会社» ∨
  «長期信用銀行» w «会社» ∨
  «証券専門会社» w «当該銀行持株会社» «会社» ∨
  «証券仲介専門会社» w «当該銀行持株会社» «会社» ∨
  «保険会社» w «会社» ∨
  «少額短期保険業者» w «会社»

instance (w : «第十六条の二の事実») (b c : Ref «民法».«人») : Decidable («第三十四条の二十二の銀行等» w b c) := by
  unfold «第三十四条の二十二の銀行等»; infer_instance

/-! ## 第一項 法第五十二条の二十四第四項第四号の場合 -/

/-- 第一項: 法第五十二条の二十四第四項第四号に規定する内閣府令で定める場合は、当該銀行持株会社が法第五十二条
の二十三第三項の認可を受けて銀行、長期信用銀行、証券専門会社、証券仲介専門会社、保険会社又は少額短期保険業者
を子会社とした場合とする。 -/
@[provision "34_22/1", term "法第五十二条の二十四第四項第四号に規定する内閣府令で定める場合は、当該銀行持株会社が法第五十二条の二十三第三項の認可を受けて銀行、長期信用銀行、証券専門会社、証券仲介専門会社、保険会社又は少額短期保険業者を子会社とした場合とする"
    en "the cases specified by Cabinet Office Ordinance under Article 52-24(4)(iv) of the Act are where the bank holding company, with the authorization under Article 52-23(3) of the Act, has made a bank, long-term credit bank, specialized securities company, specialized securities intermediary company, insurance company or small-amount short-term insurer its subsidiary",
  defines «銀行法».«第五十二条の二十四第四項第四号の内閣府令で定める場合»]
def «第三十四条の二十二第一項の場合» (w : «第三十四条の二十二の事実») («当該銀行持株会社» «当該会社» : Ref «民法».«人») :
    Prop :=
  «銀行持株会社» w.«to持株会社の事実» «当該銀行持株会社» ∧
  (w.«第四項の認可を受けた日» «当該銀行持株会社» «当該会社»).isSome = true ∧
  «子会社» w.«to子会社の事実» «当該銀行持株会社» «当該会社» ∧
  «第三十四条の二十二の銀行等» w.«to第十六条の二の事実» «当該銀行持株会社» «当該会社»

instance (w : «第三十四条の二十二の事実») (b c : Ref «民法».«人») :
    Decidable («第三十四条の二十二第一項の場合» w b c) := by
  unfold «第三十四条の二十二第一項の場合»; infer_instance

/-! ## 第二項 法第五十二条の二十四第四項第六号の場合 -/

/-- 第二項: 当該銀行持株会社が、その吸収分割により事業を承継したことにより、その会社を子会社とした。 -/
@[provision "34_22/2", term "吸収分割により事業を承継したことにより銀行、長期信用銀行、証券専門会社、証券仲介専門会社、保険会社又は少額短期保険業者を子会社とした"
    en "made a bank, long-term credit bank, specialized securities company, specialized securities intermediary company, insurance company or small-amount short-term insurer a subsidiary by succeeding to business through absorption-type split"]
def «第三十四条の二十二_吸収分割により子会社とした» (w : «第三十四条の二十二の事実»)
    («会社分割» : Ref «銀行法施行令».«会社分割等») («会社» : Ref «民法».«人») : Prop :=
  w.«第十七条の七の二_吸収分割により事業を承継したことにより子会社とした» «会社分割» «会社» = true

instance (w : «第三十四条の二十二の事実») (x : Ref «銀行法施行令».«会社分割等») (c : Ref «民法».«人») :
    Decidable («第三十四条の二十二_吸収分割により子会社とした» w x c) := by
  unfold «第三十四条の二十二_吸収分割により子会社とした»; infer_instance

/-- 第二項: 法第五十二条の二十四第四項第六号に規定する内閣府令で定める場合は、当該銀行持株会社が法第五十二条
の三十五第二項の認可を受けて吸収分割により事業を承継したことにより銀行、長期信用銀行、証券専門会社、証券仲介
専門会社、保険会社又は少額短期保険業者を子会社とした場合とする（当該銀行持株会社は承継した会社・譲り受けた者であり、子会社とした会社は状況の人のうちに求める。）。 -/
@[provision "34_22/2", term "法第五十二条の二十四第四項第六号に規定する内閣府令で定める場合は、当該銀行持株会社が法第五十二条の三十五第二項の認可を受けて吸収分割により事業を承継したことにより銀行、長期信用銀行、証券専門会社、証券仲介専門会社、保険会社又は少額短期保険業者を子会社とした場合とする"
    en "the cases specified by Cabinet Office Ordinance under Article 52-24(4)(vi) of the Act are where the bank holding company, with the authorization under Article 52-35(2) of the Act, has made a bank, long-term credit bank, specialized securities company, specialized securities intermediary company, insurance company or small-amount short-term insurer its subsidiary by succeeding to business through absorption-type split",
  defines «銀行法».«第五十二条の二十四第四項第六号の内閣府令で定める場合»]
def «第三十四条の二十二第二項の場合» («行為の前» : «持株会社の事実») (w : «第三十四条の二十二の事実»)
    («会社分割» : Ref «銀行法施行令».«会社分割等») : Prop :=
  let «当該銀行持株会社» := w.«第十六条の四_分割により事業を承継する会社» «会社分割»
  «銀行持株会社» w.«to持株会社の事実» «当該銀行持株会社» ∧
  «第五十二条の三十五第二項の会社分割» «行為の前» w.«to第五十二条の三十五の事実» «会社分割» ∧
  w.«第十六条の四_吸収分割» «会社分割» = true ∧
  (w.«to第五十二条の二十四の事実».«to第五十二条の三十五の事実».«第五十二条の三十五第二項又は第三項の認可を受けた日»
    «会社分割»).isSome = true ∧
  ∃ c ∈ w.«この状況の人»,
    «第三十四条の二十二_吸収分割により子会社とした» w «会社分割» c ∧
    «子会社» w.«to子会社の事実» «当該銀行持株会社» c ∧
    «第三十四条の二十二の銀行等» w.«to第十六条の二の事実» «当該銀行持株会社» c

instance («行為の前» : «持株会社の事実») (w : «第三十四条の二十二の事実»)
    (x : Ref «銀行法施行令».«会社分割等») : Decidable («第三十四条の二十二第二項の場合» «行為の前» w x) := by
  unfold «第三十四条の二十二第二項の場合»; infer_instance

/-! ## 第三項 法第五十二条の二十四第四項第七号の場合 -/

/-- 第三項: 当該銀行持株会社が、その事業の譲受けをしたことにより、その会社を子会社とした。 -/
@[provision "34_22/3", term "事業の譲受けをしたことにより銀行、長期信用銀行、証券専門会社、証券仲介専門会社、保険会社又は少額短期保険業者を子会社とした"
    en "made a bank, long-term credit bank, specialized securities company, specialized securities intermediary company, insurance company or small-amount short-term insurer a subsidiary by acquiring business"]
def «第三十四条の二十二_事業の譲受けにより子会社とした» (w : «第三十四条の二十二の事実»)
    («事業の譲受け» : Ref «銀行法施行令».«会社分割等») («会社» : Ref «民法».«人») : Prop :=
  w.«第十七条の七の二_事業の譲受けをしたことにより子会社とした» «事業の譲受け» «会社» = true

instance (w : «第三十四条の二十二の事実») (x : Ref «銀行法施行令».«会社分割等») (c : Ref «民法».«人») :
    Decidable («第三十四条の二十二_事業の譲受けにより子会社とした» w x c) := by
  unfold «第三十四条の二十二_事業の譲受けにより子会社とした»; infer_instance

/-- 第三項: 法第五十二条の二十四第四項第七号に規定する内閣府令で定める場合は、当該銀行持株会社が法第五十二条
の三十五第三項の認可を受けて事業の譲受けをしたことにより銀行、長期信用銀行、証券専門会社、証券仲介専門会社、
保険会社又は少額短期保険業者を子会社とした場合とする（当該銀行持株会社は承継した会社・譲り受けた者であり、子会社とした会社は状況の人のうちに求める。）。 -/
@[provision "34_22/3", term "法第五十二条の二十四第四項第七号に規定する内閣府令で定める場合は、当該銀行持株会社が法第五十二条の三十五第三項の認可を受けて事業の譲受けをしたことにより銀行、長期信用銀行、証券専門会社、証券仲介専門会社、保険会社又は少額短期保険業者を子会社とした場合とする"
    en "the cases specified by Cabinet Office Ordinance under Article 52-24(4)(vii) of the Act are where the bank holding company, with the authorization under Article 52-35(3) of the Act, has made a bank, long-term credit bank, specialized securities company, specialized securities intermediary company, insurance company or small-amount short-term insurer its subsidiary by acquiring business",
  defines «銀行法».«第五十二条の二十四第四項第七号の内閣府令で定める場合»]
def «第三十四条の二十二第三項の場合» («行為の前» : «持株会社の事実») (w : «第三十四条の二十二の事実»)
    («事業の譲受け» : Ref «銀行法施行令».«会社分割等») : Prop :=
  let «当該銀行持株会社» := w.«事業を譲り受ける者» «事業の譲受け»
  «銀行持株会社» w.«to持株会社の事実» «当該銀行持株会社» ∧
  «第五十二条の三十五第三項の事業の譲渡又は譲受け» «行為の前» w.«to第五十二条の三十五の事実» «事業の譲受け» ∧
  (w.«to第五十二条の二十四の事実».«to第五十二条の三十五の事実».«第五十二条の三十五第二項又は第三項の認可を受けた日»
    «事業の譲受け»).isSome = true ∧
  ∃ c ∈ w.«この状況の人»,
    «第三十四条の二十二_事業の譲受けにより子会社とした» w «事業の譲受け» c ∧
    «子会社» w.«to子会社の事実» «当該銀行持株会社» c ∧
    «第三十四条の二十二の銀行等» w.«to第十六条の二の事実» «当該銀行持株会社» c

instance («行為の前» : «持株会社の事実») (w : «第三十四条の二十二の事実»)
    (x : Ref «銀行法施行令».«会社分割等») : Decidable («第三十四条の二十二第三項の場合» «行為の前» w x) := by
  unfold «第三十四条の二十二第三項の場合»; infer_instance

end «銀行法施行規則»
