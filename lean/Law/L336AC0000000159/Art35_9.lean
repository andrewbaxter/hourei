import Horei
import Law.L336AC0000000159.Art35_4
import Law.L336AC0000000159.Art35_5

/-!
# 割賦販売法 第三十五条の九（兼業の制限） — 指定受託機関は受託事業以外の事業を営んではならない（承認を受けた場合を除く。）

* 指定受託機関は第三十五条の五の `«指定受託機関»`、受託事業は第三十五条の四の `«受託事業»` による。
* ただし書: 受託事業以外の事業を営むことが受託事業の適正な運営に支障を及ぼすおそれがないと認め
  られる場合（判断を要する事項、`status "open"`）で、経済産業大臣の承認を受けたときは、その事業を
  営むことができる。両方を事業ごとに問う。
-/

open Horei

namespace «割賦販売法»

instrument "336AC0000000159" "336AC0000000159_20250601_504AC0000000068" "法律" "割賦販売法"

/-! ## 第三十五条の九 -/

/-- 第三十五条の九: 指定受託機関が営む一の事業。 -/
@[provision "35_9/1"]
structure «受託機関が営む事業» where
  /-- その事業。 -/
  «事業» : «受託事業の内容»
  /-- ただし書: その事業を営むことが受託事業の適正な運営に支障を及ぼすおそれがないと認められるか
  （判断を要する事項）。受託事業以外の事業に限つて問う。 -/
  «受託事業の適正な運営に支障を及ぼすおそれがない» : Bool
  /-- ただし書: その事業を営むことについて経済産業大臣の承認を受けたか。受託事業以外の事業に限つて
  問う。 -/
  «兼業の承認を受けた» : Bool
  deriving Repr, DecidableEq
attribute [provision "35_9/1", term "経済産業大臣の承認を受けた" en "has received the approval of the Minister of Economy, Trade and Industry"] «割賦販売法».«受託機関が営む事業».«兼業の承認を受けた»

/-- 第三十五条の九: 指定受託機関とその営む事業に関する事実。 -/
@[provision "35_9/1"]
structure «受託機関の兼業の事実» where
  /-- 指定受託機関。 -/
  «受託機関» : «受託機関»
  /-- 営む事業。 -/
  «営む事業» : List «受託機関が営む事業»
  deriving Repr, DecidableEq

/-- ただし書: 受託事業以外の事業を営むことが受託事業の適正な運営に支障を及ぼすおそれがないと認め
られる（判断を要する事項）。 -/
@[provision "35_9/1", term "受託事業の適正な運営に支障を及ぼすおそれがない"
    en "no risk of hindering proper operation of the trust business" status "open"]
def «受託事業の適正な運営に支障を及ぼすおそれがない» (e : «受託機関が営む事業») : Prop :=
  e.«受託事業の適正な運営に支障を及ぼすおそれがない» = true

instance (e : «受託機関が営む事業») : Decidable («受託事業の適正な運営に支障を及ぼすおそれがない» e) := by
  unfold «受託事業の適正な運営に支障を及ぼすおそれがない»; infer_instance

/-- ただし書: 支障を及ぼすおそれがないと認められる場合で、経済産業大臣の承認を受けたとき。 -/
@[provision "35_9/1", term "兼業の承認" context "指定受託機関" paraphrase "経済産業大臣の承認を受けたとき" en "approval of other business (designated trust institution)"]
def «承認を受けた兼業» (e : «受託機関が営む事業») : Prop :=
  «受託事業の適正な運営に支障を及ぼすおそれがない» e ∧ e.«兼業の承認を受けた» = true

instance (e : «受託機関が営む事業») : Decidable («承認を受けた兼業» e) := by
  unfold «承認を受けた兼業»; infer_instance

/-- 第三十五条の九: 指定受託機関は、受託事業以外の事業を営んではならない。ただし、受託事業以外の事業を
営むことが受託事業の適正な運営に支障を及ぼすおそれがないと認められる場合で、経済産業大臣の承認を
受けたときは、この限りでない。この禁止に違反している（承認を受けずに受託事業以外の事業を営んでいる。）。 -/
@[provision "35_9/1", term "兼業の制限" context "指定受託機関" paraphrase "受託事業以外の事業を営んではならない" en "restriction on other business (designated trust institution)"]
def «受託機関の兼業の制限に違反する» (x : «受託機関の兼業の事実») : Prop :=
  «指定受託機関» x.«受託機関» ∧
  ∃ e ∈ x.«営む事業», ¬ «受託事業» e.«事業» ∧ ¬ «承認を受けた兼業» e

instance (x : «受託機関の兼業の事実») : Decidable («受託機関の兼業の制限に違反する» x) := by
  unfold «受託機関の兼業の制限に違反する»; infer_instance

end «割賦販売法»
