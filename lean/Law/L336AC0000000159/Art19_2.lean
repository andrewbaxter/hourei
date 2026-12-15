import Horei
import Law.L336AC0000000159.Art15

/-!
# 割賦販売法 第十九条の二（帳簿の備付け） — 許可割賦販売業者の帳簿の備付け・記載・保存

許可割賦販売業者は、経済産業省令で定めるところにより、帳簿を備え、前払式割賦販売の契約について経済産業省令で
定める事項を記載し、保存しなければならない。期限の定めがないので、許可割賦販売業者である間、継続して負う義務
（`Deadline.continuing`）。帳簿の様式・保存期間等（経済産業省令で定めるところ）と記載すべき事項は委任事項
（割賦販売法施行規則）であり、帳簿がそれに従うかを入力とする。
-/

open Horei

namespace «割賦販売法»

instrument "336AC0000000159" "336AC0000000159_20250601_504AC0000000068" "法律" "割賦販売法"

-- lint: allow field-is-defined 19_2/1 «帳簿» の «経済産業省令で定めるところによる» は帳簿の備付け・記載・保存の方法が省令に従うかの問い（本条の委任事項の定義 «経済産業省令で定めるところによる» がこの欄を読む。）であり、第二十四条の同名の定義は公示の方法についての別の委任事項である。
-- lint: allow duplicate-field 19_2/1 第三十五条の三の四十二の «委託» の同名の欄は指定信用情報機関の業務の委託の方法が省令に従うかの問いであり、本条の許可割賦販売業者の帳簿とは別の行為・別の省令の規定についての問いである。

namespace «第十九条の二»

/-- 許可割賦販売業者の帳簿に関する事実。 -/
@[provision "19_2/1"]
structure «帳簿» where
  /-- 帳簿を備えているか。 -/
  «帳簿を備えている» : Bool
  /-- 前払式割賦販売の契約について経済産業省令で定める事項を記載しているか（委任事項）。 -/
  «経済産業省令で定める事項を記載している» : Bool
  /-- 帳簿を保存しているか。 -/
  «帳簿を保存している» : Bool
  /-- 帳簿の備付け・記載・保存が経済産業省令で定めるところによるか（委任事項）。 -/
  «経済産業省令で定めるところによる» : Bool
  deriving Repr, DecidableEq
attribute [provision "19_2/1", term "帳簿を備えている" paraphrase "帳簿を備え" en "is kept"] «割賦販売法».«第十九条の二».«帳簿».«帳簿を備えている»
attribute [provision "19_2/1", term "帳簿を保存している" paraphrase "これを保存しなければならない" en "is preserved"] «割賦販売法».«第十九条の二».«帳簿».«帳簿を保存している»

/-- 第十九条の二の判断に必要な事実。 -/
@[provision "19_2/1"]
structure «事実» where
  /-- その者。 -/
  «業者» : «前払式割賦販売業者»
  /-- その帳簿。 -/
  «帳簿» : «帳簿»
  deriving Repr, DecidableEq

/-- 前払式割賦販売の契約について経済産業省令で定める事項（割賦販売法施行規則が定める。）を記載している。 -/
@[provision "19_2/1", term "経済産業省令で定める事項を記載している" paraphrase "経済産業省令で定める事項を記載し" en "contains the matters specified by Order of the Ministry of Economy, Trade and Industry" status "delegated"]
def «経済産業省令で定める事項を記載している» (b : «帳簿») : Prop := b.«経済産業省令で定める事項を記載している»

instance (b : «帳簿») : Decidable («経済産業省令で定める事項を記載している» b) := by
  unfold «経済産業省令で定める事項を記載している»; infer_instance

/-- 経済産業省令で定めるところ（帳簿の備付け・保存の方法、期間。割賦販売法施行規則が定める。）による。 -/
@[provision "19_2/1", term "経済産業省令で定めるところによる" paraphrase "経済産業省令で定めるところにより" en "is kept in the manner specified by Order of the Ministry of Economy, Trade and Industry" status "delegated"]
def «経済産業省令で定めるところによる» (b : «帳簿») : Prop := b.«経済産業省令で定めるところによる»

instance (b : «帳簿») : Decidable («経済産業省令で定めるところによる» b) := by
  unfold «経済産業省令で定めるところによる»; infer_instance

/-- 第十九条の二: 許可割賦販売業者は、経済産業省令で定めるところにより、帳簿を備え、前払式割賦販売の契約について
経済産業省令で定める事項を記載し、これを保存しなければならない（期限の定めがない。）。 -/
@[provision "19_2/1", term "帳簿の備付け" paraphrase "帳簿を備え" en "keeping of books"]
def «帳簿の備付けの義務» (x : «事実») : Option Deadline :=
  if «許可割賦販売業者» x.«業者» then some .continuing else none

/-- 第十九条の二: 義務が生じるときは、経済産業省令で定めるところにより、帳簿を備え、省令で定める事項を記載し、
保存している。 -/
@[provision "19_2/1"]
def «帳簿の備付けの義務を履行している» (x : «事実») : Prop :=
  ∀ _d ∈ («帳簿の備付けの義務» x).toList,
    x.«帳簿».«帳簿を備えている» = true ∧ «経済産業省令で定める事項を記載している» x.«帳簿» ∧
    x.«帳簿».«帳簿を保存している» = true ∧ «経済産業省令で定めるところによる» x.«帳簿»

instance (x : «事実») : Decidable («帳簿の備付けの義務を履行している» x) := by
  unfold «帳簿の備付けの義務を履行している»; infer_instance

end «第十九条の二»

end «割賦販売法»
