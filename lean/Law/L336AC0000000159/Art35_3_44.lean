import Horei
import Law.L336AC0000000159.Art30_2
import Law.L336AC0000000159.Art35_3_36
import Law.L336AC0000000159.Art35_3_43

/-!
# 割賦販売法 第三十五条の三の四十四（差別的取扱いの禁止）

第一項（特定信用情報提供契約の締結の希望を正当な理由なく拒否することの禁止）、第二項（特定の加入業者に対する
不当な差別的取扱いの禁止）を符号化する。

* 指定信用情報機関であるかは第三十条の二第三項の `«指定信用情報機関»`（希望・取扱いの日に判断）。
* 締結を希望する契約は第三十五条の三の四十三の `«特定信用情報提供契約の事実»`（その `«機関»` が当該指定信用
  情報機関、`«相手方»` が希望する者）。包括信用購入あつせん業者又は個別信用購入あつせん業者が特定信用情報
  提供契約の締結を希望することは同条の `«特定信用情報提供契約»`（相手方が包括信用購入あつせん業者又は個別
  信用購入あつせん業者であることを含む。）による。加入業者であるかは同条の
  `«加入包括信用購入あつせん業者又は加入個別信用購入あつせん業者»`。

読み方:
* 「正当な理由」「不当な差別的取扱い」は判断を要する事項（`status "open"`）。
* 禁止は違反が成立するかの `Prop` として書く（第三十五条の三の三十九と同じ扱い）。
-/

open Horei

namespace «割賦販売法»

instrument "336AC0000000159" "336AC0000000159_20250601_504AC0000000068" "法律" "割賦販売法"

namespace «第三十五条の三の四十四»

/-! ## 第一項 -/

/-- 第一項: 特定信用情報提供契約の締結の希望とその拒否。 -/
@[provision "35_3_44/1"]
structure «締結の希望» where
  /-- 締結を希望する契約（機関と希望する者）。 -/
  «契約» : «特定信用情報提供契約の事実»
  /-- 希望を受けた日。 -/
  «希望を受けた日» : Date
  /-- 機関が締結を拒否したか。 -/
  «締結を拒否した» : Bool
  /-- 拒否に正当な理由があるか（判断を要する事項）。 -/
  «拒否に正当な理由がある» : Bool
  deriving Repr, DecidableEq
attribute [provision "35_3_44/1", term "締結の希望を受けた日" paraphrase "特定信用情報提供契約の締結を希望する場合" en "date the request was received"] «割賦販売法».«第三十五条の三の四十四».«締結の希望».«希望を受けた日»
attribute [provision "35_3_44/1", term "締結を拒否した" paraphrase "これを拒否してはならない" en "has refused to conclude the contract"] «割賦販売法».«第三十五条の三の四十四».«締結の希望».«締結を拒否した»

/-- 第一項: 正当な理由（判断を要する事項）。 -/
@[provision "35_3_44/1", term "正当な理由" context "特定信用情報提供契約の締結の拒否"
    en "justifiable reason (refusal to conclude a specified credit information provision contract)"
    status "open"]
def «正当な理由がある» (x : «締結の希望») : Prop := x.«拒否に正当な理由がある» = true

instance (x : «締結の希望») : Decidable («正当な理由がある» x) := by
  unfold «正当な理由がある»; infer_instance

/-- 第一項: 指定信用情報機関は、包括信用購入あつせん業者又は個別信用購入あつせん業者が特定信用情報提供契約の
締結を希望する場合には、正当な理由なくこれを拒否してはならない。違反が成立する。 -/
@[provision "35_3_44/1", term "正当な理由なく特定信用情報提供契約の締結を拒否した" paraphrase "正当な理由なくこれを拒否してはならない" en "has refused without justifiable grounds to conclude a specified credit information provision contract"]
def «第一項に違反する» (x : «締結の希望») : Prop :=
  «指定信用情報機関» x.«希望を受けた日» x.«契約».«機関» ∧
  «包括信用購入あつせん業者又は個別信用購入あつせん業者» x.«契約».«相手方» ∧
  «特定信用情報提供契約» x.«契約» ∧
  x.«締結を拒否した» = true ∧ ¬ «正当な理由がある» x

instance (x : «締結の希望») : Decidable («第一項に違反する» x) := by
  unfold «第一項に違反する»; infer_instance

/-! ## 第二項 -/

/-- 第二項: 加入業者に対する一の取扱い。 -/
@[provision "35_3_44/2"]
structure «加入業者に対する取扱い» where
  /-- 取扱いの相手方の特定信用情報提供契約（機関と加入業者）。 -/
  «相手方の契約» : «特定信用情報提供契約の事実»
  /-- 取扱いの日。 -/
  «取扱いの日» : Date
  /-- 特定の者に対する不当な差別的取扱いであるか（判断を要する事項）。 -/
  «不当な差別的取扱いである» : Bool
  deriving Repr, DecidableEq
attribute [provision "35_3_44/2", term "取扱いの日" paraphrase "不当な差別的取扱い" en "date of the treatment"] «割賦販売法».«第三十五条の三の四十四».«加入業者に対する取扱い».«取扱いの日»

/-- 第二項: 不当な差別的取扱い（判断を要する事項）。 -/
@[provision "35_3_44/2", term "不当な差別的取扱い" context "指定信用情報機関"
    en "unjust discriminatory treatment (designated credit information agency)" status "open"]
def «不当な差別的取扱い» (x : «加入業者に対する取扱い») : Prop := x.«不当な差別的取扱いである» = true

instance (x : «加入業者に対する取扱い») : Decidable («不当な差別的取扱い» x) := by
  unfold «不当な差別的取扱い»; infer_instance

/-- 第二項: 指定信用情報機関は、特定の加入包括信用購入あつせん業者又は加入個別信用購入あつせん業者に対し不当な
差別的取扱いをしてはならない。違反が成立する。 -/
@[provision "35_3_44/2", term "不当な差別的取扱いをした" paraphrase "不当な差別的取扱いをしてはならない" en "has given unjust discriminatory treatment to a particular member intermediary"]
def «第二項に違反する» (x : «加入業者に対する取扱い») : Prop :=
  «加入包括信用購入あつせん業者又は加入個別信用購入あつせん業者» x.«取扱いの日» x.«相手方の契約» ∧
  «不当な差別的取扱い» x

instance (x : «加入業者に対する取扱い») : Decidable («第二項に違反する» x) := by
  unfold «第二項に違反する»; infer_instance

end «第三十五条の三の四十四»

end «割賦販売法»
