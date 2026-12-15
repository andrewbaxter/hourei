import Horei
import Law.L336AC0000000159.Art30_2
import Law.L336AC0000000159.Art35_3_36

/-!
# 割賦販売法 第三十五条の三の四十二（特定信用情報提供等業務の一部の委託）

第一項（指定信用情報機関が経済産業大臣の承認を受けて特定信用情報提供等業務の一部を他の者に委託することが
できる場合）、第二項（委託を受けた者が委託をした指定信用情報機関の同意を得て更に委託することができる場合）を
符号化する。

* 指定信用情報機関であるかは第三十条の二第三項の `«指定信用情報機関»`（委託をする日に判断）。
* 委託する業務が特定信用情報提供等業務の一部であるかは、委託する範囲（`«委託の範囲»`: 全部か一部か）で問う。

読み方:
* 「経済産業省令で定めるところにより」は委託（承認の申請を含む。）の方法の委任（`status "delegated"`）。
* 承認・同意は委託をする日以前に受け、又は得ていること。
* 第二項の「当該委託を受けた特定信用情報提供等業務の一部」: 再委託する範囲が受託した業務の一部であること。
  再委託は、元の委託が第一項の規定によるもの（承認を受けた適法な委託）である場合に限る。
-/

-- lint: allow field-is-defined 35_3_42/1 定義 «経済産業省令で定めるところによる» は第十九条の二の帳簿の備付け等の方法（同条の委任）を判断するものであり、本条の委託の方法の委任は決めない。本条の委任事項は «経済産業省令で定めるところによる委託» がこの欄を読む。
-- lint: allow duplicate-field 35_3_42/1 «委託» の «経済産業省令で定めるところによる» は指定信用情報機関の業務の委託が省令に従うかの問いであり、第十九条の二の «帳簿» の同名の欄は許可割賦販売業者の帳簿の備付け等（別の行為・別の省令の規定）についての問いである。

open Horei

namespace «割賦販売法»

instrument "336AC0000000159" "336AC0000000159_20250601_504AC0000000068" "法律" "割賦販売法"

namespace «第三十五条の三の四十二»

/-! ## 事実 -/

/-- 委託する業務の範囲。 -/
@[provision "35_3_42/1"]
inductive «委託の範囲» where
  /-- 委託の対象となる業務の全部。 -/
  | «全部»
  /-- 委託の対象となる業務の一部。 -/
  | «一部»
  deriving Repr, DecidableEq

/-- 第一項: 指定信用情報機関による特定信用情報提供等業務の委託。 -/
@[provision "35_3_42/1"]
structure «委託» where
  /-- 委託をする者（指定を受けた日、受けた指定の取消し）。 -/
  «委託をする者» : «信用情報機関»
  /-- 委託をする日。 -/
  «委託をする日» : Date
  /-- 特定信用情報提供等業務のうち委託する範囲。 -/
  «範囲» : «委託の範囲»
  /-- 委託について経済産業大臣の承認を受けた日（受けていなければ none）。 -/
  «委託の承認を受けた日» : Option Date
  /-- 経済産業省令で定めるところにより委託をするか（委任事項）。 -/
  «経済産業省令で定めるところによる» : Bool
  deriving Repr, DecidableEq
attribute [provision "35_3_42/1", term "委託をする日" paraphrase "他の者に委託することができる" en "date of the entrustment"] «割賦販売法».«第三十五条の三の四十二».«委託».«委託をする日»
attribute [provision "35_3_42/1", term "特定信用情報提供等業務の一部" en "part of the business that is entrusted"] «割賦販売法».«第三十五条の三の四十二».«委託».«範囲»
attribute [provision "35_3_42/1", term "経済産業大臣の承認を受けた日" paraphrase "経済産業大臣の承認を受けて" en "date of the approval of the entrustment"] «割賦販売法».«第三十五条の三の四十二».«委託».«委託の承認を受けた日»

/-- 第二項: 委託を受けた者による更なる委託。 -/
@[provision "35_3_42/2"]
structure «再委託» where
  /-- 元の委託（第一項の規定による委託）。 -/
  «元の委託» : «委託»
  /-- 再委託をする日。 -/
  «再委託をする日» : Date
  /-- 委託を受けた特定信用情報提供等業務のうち更に委託する範囲。 -/
  «範囲» : «委託の範囲»
  /-- 委託をした指定信用情報機関の同意を得た日（得ていなければ none）。 -/
  «同意を得た日» : Option Date
  deriving Repr, DecidableEq
attribute [provision "35_3_42/2", term "再委託をする日" paraphrase "更に他の者に委託する" en "date of the re-entrustment"] «割賦販売法».«第三十五条の三の四十二».«再委託».«再委託をする日»
attribute [provision "35_3_42/2", term "委託を受けた特定信用情報提供等業務の一部" en "part of the entrusted business that is re-entrusted"] «割賦販売法».«第三十五条の三の四十二».«再委託».«範囲»
attribute [provision "35_3_42/2", term "同意を得た日" paraphrase "当該委託をした指定信用情報機関の同意を得て" en "date the consent of the entrusting agency was obtained"] «割賦販売法».«第三十五条の三の四十二».«再委託».«同意を得た日»

/-! ## 第一項 -/

/-- 第一項: 経済産業省令で定めるところにより（委託）。 -/
@[provision "35_3_42/1", term "経済産業省令で定めるところにより" context "特定信用情報提供等業務の一部の委託"
    en "as provided by ordinance (entrustment of part of the business)" status "delegated"]
def «経済産業省令で定めるところによる委託» (c : «委託») : Prop :=
  c.«経済産業省令で定めるところによる» = true

instance (c : «委託») : Decidable («経済産業省令で定めるところによる委託» c) := by
  unfold «経済産業省令で定めるところによる委託»; infer_instance

/-- 第一項: 委託をする日以前に経済産業大臣の承認を受けている。 -/
@[provision "35_3_42/1"]
def «経済産業大臣の承認を受けた» (c : «委託») : Prop :=
  ∃ d ∈ c.«委託の承認を受けた日».toList, d ≤ c.«委託をする日»

instance (c : «委託») : Decidable («経済産業大臣の承認を受けた» c) := by
  unfold «経済産業大臣の承認を受けた»; infer_instance

/-- 第一項: 指定信用情報機関は、経済産業省令で定めるところにより、特定信用情報提供等業務の一部を、経済産業
大臣の承認を受けて、他の者に委託することができる。 -/
@[provision "35_3_42/1", term "経済産業大臣の承認を受けて、他の者に委託することができる" en "may entrust part of the business to another person with the approval of the Minister of Economy, Trade and Industry"]
def «第一項の委託をすることができる» (c : «委託») : Prop :=
  «指定信用情報機関» c.«委託をする日» c.«委託をする者» ∧
  c.«範囲» = .«一部» ∧
  «経済産業大臣の承認を受けた» c ∧
  «経済産業省令で定めるところによる委託» c

instance (c : «委託») : Decidable («第一項の委託をすることができる» c) := by
  unfold «第一項の委託をすることができる»; infer_instance

/-! ## 第二項 -/

/-- 第二項: 前項の規定による委託を受けた者は、当該委託を受けた特定信用情報提供等業務の一部を、当該委託をした
指定信用情報機関の同意を得て、更に他の者に委託することができる。 -/
@[provision "35_3_42/2", term "更に他の者に委託することができる" en "may further entrust part of the entrusted business to another person"]
def «第二項の再委託をすることができる» (r : «再委託») : Prop :=
  «第一項の委託をすることができる» r.«元の委託» ∧
  r.«範囲» = .«一部» ∧
  ∃ d ∈ r.«同意を得た日».toList, d ≤ r.«再委託をする日»

instance (r : «再委託») : Decidable («第二項の再委託をすることができる» r) := by
  unfold «第二項の再委託をすることができる»; infer_instance

end «第三十五条の三の四十二»

end «割賦販売法»
