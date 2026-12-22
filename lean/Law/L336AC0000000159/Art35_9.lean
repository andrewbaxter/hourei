import Horei
import Law.L129AC0000000089.Persons
import Law.L336AC0000000159.Art35_4
import Law.L336AC0000000159.Art35_5

/-!
# 割賦販売法 第三十五条の九（兼業の制限） — 指定受託機関は受託事業以外の事業を営んではならない（承認を受けた場合を除く。）

* 指定受託機関は第三十五条の五の `«指定受託機関»`、受託事業は第三十五条の四の `«受託事業»` による。
* ただし書: 受託事業以外の事業を営むことが受託事業の適正な運営に支障を及ぼすおそれがないと認め
  られる場合（判断を要する事項、`status "open"`）で、経済産業大臣の承認を受けたときは、その事業を
  営むことができる。両方を事業ごとに問う。

関係による符号化（`Horei.Relation`）:
* 指定受託機関は人（`Ref «民法».«人»`）であり、規定はこれを `«指定受託機関»` として受け取る。事業は第三十五条の四の
  実体 `«第三十五条の四の事業»` であり、その者が営む事業（すべて）はその者の事実、支障を及ぼすおそれがないと
  認められるか・経済産業大臣の承認を受けたかはその者とその事業についての事実とする（`«第三十五条の九の事実»`。
  第三十五条の四の `«第三十五条の四の受託事業の事実»` を拡張する。）。参照符号化の `«受託機関が営む事業»`・
  `«受託機関の兼業の事実»`（`«受託機関»` の記録を持つ）の記録は廃した。
* 第三十五条の四の「営もうとする事業」（指定の申請の時の事実）と本条の「営む事業」（指定受託機関として現に営む
  事業）は別の問いである。
* 承認は経済産業大臣の処分であり、受けたかを事業ごとの事実として問う（第十八条の五の承認と同じ扱い。承認をした
  行政機関は問わない。）。
-/

open Horei

namespace «割賦販売法»

instrument "336AC0000000159" "336AC0000000159_20250601_504AC0000000068" "法律" "割賦販売法"

/-! ## 第三十五条の九 -/

/-- 第三十五条の九の判断に必要な、指定受託機関が営む事業と、受託事業以外の事業についての承認に関する事実（人ごと、
人と事業ごと）。受託事業であるかは第三十五条の四、指定受託機関であるかは第十八条の三の事実で判断する。 -/
@[provision "35_9/1", situation]
structure «第三十五条の九の事実» extends «第三十五条の四の受託事業の事実» where
  /-- その者が営む事業（すべて）。 -/
  «第三十五条の九_営む事業» : Ref «民法».«人» → List (Ref «第三十五条の四の事業»)
  /-- ただし書: その者がその事業を営むことが受託事業の適正な運営に支障を及ぼすおそれがないと認められるか
  （判断を要する事項）。受託事業以外の事業に限つて問う。 -/
  «第三十五条の九_受託事業の適正な運営に支障を及ぼすおそれがない» :
    («指定受託機関» : Ref «民法».«人») → («事業» : Ref «第三十五条の四の事業») → Bool
  /-- ただし書: その者がその事業を営むことについて経済産業大臣の承認を受けたか。受託事業以外の事業に限つて
  問う。 -/
  «第三十五条の九_兼業の承認を受けた» :
    («指定受託機関» : Ref «民法».«人») → («事業» : Ref «第三十五条の四の事業») → Bool
attribute [provision "35_9/1", term "事業を営ん" en "conduct a business"] «割賦販売法».«第三十五条の九の事実».«第三十五条の九_営む事業»
attribute [provision "35_9/1", term "受託事業の適正な運営に支障を及ぼすおそれがない" en "there is no risk of hindering the proper operation of the trust business" status "open"] «割賦販売法».«第三十五条の九の事実».«第三十五条の九_受託事業の適正な運営に支障を及ぼすおそれがない»
attribute [provision "35_9/1", term "経済産業大臣の承認を受けた" actor "経済産業大臣" en "has received the approval of the Minister of Economy, Trade and Industry"] «割賦販売法».«第三十五条の九の事実».«第三十五条の九_兼業の承認を受けた»

/-- ただし書: 受託事業以外の事業を営むことが受託事業の適正な運営に支障を及ぼすおそれがないと認め
られる（判断を要する事項）。 -/
@[provision "35_9/1", term "受託事業以外の事業を営むことが受託事業の適正な運営に支障を及ぼすおそれがないと認められる"
    en "conducting a business other than the trust business is found to pose no risk of hindering the proper operation of the trust business" status "open"]
def «受託事業の適正な運営に支障を及ぼすおそれがない» (w : «第三十五条の九の事実»)
    («指定受託機関» : Ref «民法».«人») («事業» : Ref «第三十五条の四の事業») : Prop :=
  w.«第三十五条の九_受託事業の適正な運営に支障を及ぼすおそれがない» «指定受託機関» «事業» = true

instance (w : «第三十五条の九の事実») (p : Ref «民法».«人») (e : Ref «第三十五条の四の事業») :
    Decidable («受託事業の適正な運営に支障を及ぼすおそれがない» w p e) := by
  unfold «受託事業の適正な運営に支障を及ぼすおそれがない»; infer_instance

/-- ただし書: 支障を及ぼすおそれがないと認められる場合で、経済産業大臣の承認を受けたとき。 -/
@[provision "35_9/1", term "受託事業以外の事業を営むことが受託事業の適正な運営に支障を及ぼすおそれがないと認められる場合で、経済産業大臣の承認を受けたとき"
    en "where conducting a business other than the trust business is found to pose no risk of hindering the proper operation of the trust business and the approval of the Minister of Economy, Trade and Industry has been received"]
def «承認を受けた兼業» (w : «第三十五条の九の事実»)
    («指定受託機関» : Ref «民法».«人») («事業» : Ref «第三十五条の四の事業») : Prop :=
  «受託事業の適正な運営に支障を及ぼすおそれがない» w «指定受託機関» «事業» ∧
    w.«第三十五条の九_兼業の承認を受けた» «指定受託機関» «事業» = true

instance (w : «第三十五条の九の事実») (p : Ref «民法».«人») (e : Ref «第三十五条の四の事業») :
    Decidable («承認を受けた兼業» w p e) := by
  unfold «承認を受けた兼業»; infer_instance

/-- 第三十五条の九: 指定受託機関は、受託事業以外の事業を営んではならない。ただし、受託事業以外の事業を
営むことが受託事業の適正な運営に支障を及ぼすおそれがないと認められる場合で、経済産業大臣の承認を
受けたときは、この限りでない。この禁止に違反している（承認を受けずに受託事業以外の事業を営んでいる。）。 -/
@[provision "35_9/1", term "指定受託機関は、受託事業以外の事業を営んではならない。ただし、受託事業以外の事業を営むことが受託事業の適正な運営に支障を及ぼすおそれがないと認められる場合で、経済産業大臣の承認を受けたときは、この限りでない"
    en "a designated trust institution must not conduct any business other than the trust business; provided, however, that this does not apply where conducting it is found to pose no risk of hindering the proper operation of the trust business and the approval of the Minister of Economy, Trade and Industry has been received"]
def «受託機関の兼業の制限に違反する» (w : «第三十五条の九の事実») («指定受託機関» : Ref «民法».«人») : Prop :=
  «割賦販売法».«指定受託機関» w.«to第十八条の三の事実» «指定受託機関» ∧
  ∃ e ∈ w.«第三十五条の九_営む事業» «指定受託機関»,
    ¬ «受託事業» w.«to第三十五条の四の受託事業の事実» e ∧ ¬ «承認を受けた兼業» w «指定受託機関» e

instance (w : «第三十五条の九の事実») (p : Ref «民法».«人») : Decidable («受託機関の兼業の制限に違反する» w p) := by
  unfold «受託機関の兼業の制限に違反する»; infer_instance

end «割賦販売法»
