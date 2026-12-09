import Horei
import Law.L356AC0000000059.Art2
import Law.L356AC0000000059.Art52_61

/-! # 銀行法 第五十二条の六十一の六（変更の届出）

第一項（登録事項の変更の届出）と第三項（業務の内容又は方法の変更の届出）の
義務を符号化する。第二項は内閣総理大臣の登録簿への登録義務（行政庁の手続的義務）
であり符号化しない。 -/

open Horei

namespace «銀行法»

instrument "356AC0000000059" "356AC0000000059_20260812_508AC0000000064" "法律" "銀行法"

/-- 第五十二条の六十一の六の判断に必要な、ある電子決済等代行業者の変更に関する事実。 -/
@[provision "52_61_6"]
structure «変更の事実» where
  /-- 第一項: 第五十二条の六十一の三第一項各号に掲げる事項について変更があつた日。変更がなければ none。 -/
  «登録事項の変更の日» : Option Date
  /-- 第一項: 内閣府令で定める届出を要しない場合に該当するか（委任事項）。 -/
  «内閣府令で定める届出不要の場合に該当する» : Bool
  /-- 第一項: 第一項の届出を内閣総理大臣に行った日。未届なら none。 -/
  «登録事項の変更の届出日» : Option Date
  /-- 第三項: 第五十二条の六十一の三第二項第三号の書類に記載した業務の内容又は方法について変更があつたか。 -/
  «業務の内容又は方法に変更があった» : Bool
  /-- 第三項: 業務の内容又は方法の変更を遅滞なく届け出たか（「遅滞なく」は不確定概念）。 -/
  «業務の内容又は方法の変更を遅滞なく届け出た» : Bool
  deriving Repr, DecidableEq

/-- 第一項: 第五十二条の六十一の三第一項各号に掲げる事項について変更があつた。
変更の日があることと同じなので、別の事実としては問わない。 -/
@[provision "52_61_6/1", term "変更があつたとき" en "when a registered matter has changed"]
def «登録事項に変更があった» (x : «変更の事実») : Prop := ¬ (x.«登録事項の変更の日» = none)

instance (x : «変更の事実») : Decidable («登録事項に変更があった» x) := by
  unfold «登録事項に変更があった»; infer_instance

/-- 第一項: 届出が変更の日から三十日以内に行われている。 -/
@[provision "52_61_6/1", term "三十日以内" en "within thirty days"]
def «三十日以内に届け出た» (x : «変更の事実») : Prop :=
  ∃ d ∈ x.«登録事項の変更の日».toList, ∃ f ∈ x.«登録事項の変更の届出日».toList, withinDaysBefore f 30 d

instance (x : «変更の事実») : Decidable («三十日以内に届け出た» x) := by
  unfold «三十日以内に届け出た»; infer_instance

/-- 第一項: 内閣府令で定める場合（委任事項）。 -/
@[provision "52_61_6/1", term "内閣府令で定める場合" en "cases specified by Cabinet Office Ordinance" status "delegated"]
def «届出不要の場合» (x : «変更の事実») : Prop := x.«内閣府令で定める届出不要の場合に該当する»

instance (x : «変更の事実») : Decidable («届出不要の場合» x) := by
  unfold «届出不要の場合»; infer_instance

/-- 第一項: 登録事項に変更があったときは、内閣府令で定める場合を除き、三十日以内に届け出なければならない。 -/
@[provision "52_61_6/1", term "変更の届出" en "notification of changes"]
def «第一項の届出義務を満たす» (x : «変更の事実») : Prop :=
  unless' («登録事項に変更があった» x) («届出不要の場合» x) → «三十日以内に届け出た» x

instance (x : «変更の事実») : Decidable («第一項の届出義務を満たす» x) := by
  unfold «第一項の届出義務を満たす»; infer_instance

/-- 第三項: 「遅滞なく」届け出た。不確定概念であり、いずれかの当局の解釈が符号化
されるまでは入力とする。 -/
@[provision "52_61_6/3", term "遅滞なく" en "without delay" status "open"]
def «遅滞なく届け出た» (x : «変更の事実») : Prop := x.«業務の内容又は方法の変更を遅滞なく届け出た»

instance (x : «変更の事実») : Decidable («遅滞なく届け出た» x) := by
  unfold «遅滞なく届け出た»; infer_instance

/-- 第三項: 業務の内容又は方法に変更があったときは、遅滞なく届け出なければならない。 -/
@[provision "52_61_6/3", term "業務の内容又は方法の変更の届出" en "notification of a change in the content or method of business"]
def «第三項の届出義務を満たす» (x : «変更の事実») : Prop :=
  x.«業務の内容又は方法に変更があった» → «遅滞なく届け出た» x

instance (x : «変更の事実») : Decidable («第三項の届出義務を満たす» x) := by
  unfold «第三項の届出義務を満たす»; infer_instance

/-- 第五十二条の六十一の六の届出義務（第一項及び第三項）をすべて満たす。 -/
@[provision "52_61_6"]
def «変更の届出義務を満たす» (x : «変更の事実») : Prop :=
  «第一項の届出義務を満たす» x ∧ «第三項の届出義務を満たす» x

instance (x : «変更の事実») : Decidable («変更の届出義務を満たす» x) := by
  unfold «変更の届出義務を満たす»; infer_instance

end «銀行法»
