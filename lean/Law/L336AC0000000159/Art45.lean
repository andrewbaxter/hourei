import Horei

/-!
# 割賦販売法 第四十五条（経過措置） — この法律に基づく命令で経過措置を定めることができる範囲

この法律の規定に基づく命令の制定又は改廃に伴い、その命令で、合理的に必要と判断される範囲内において、
所要の経過措置（罰則に関する経過措置を含む。）を定めることができる権限を符号化する（銀行法 第六十条と
同じ扱い）。「合理的に必要と判断される範囲内」は評価を要する概念（`status "open"`）として入力とする。
罰則に関する経過措置も同じ範囲で定めることができるので、経過措置の種類による区別は設けない。

関係による符号化（`Horei.Relation`）:
* 命令で定める一の経過措置は、同じ命令の中にも複数ありうるので実体（`«経過措置»`）とし、
  本条の判断に必要な事実はその経過措置についての事実（`«第四十五条の経過措置の事実»`）として問う。
-/

open Horei

namespace «割賦販売法»

instrument "336AC0000000159" "336AC0000000159_20250601_504AC0000000068" "法律" "割賦販売法"

/-! ## 第四十五条（経過措置） -/

/-- 第四十五条: 命令で定める一の経過措置（罰則に関する経過措置を含む。）。 -/
@[provision "45/1", term "所要の経過措置（罰則に関する経過措置を含む。）"
    en "necessary transitional measure (including transitional measures concerning penal provisions)", entity]
structure «経過措置» where
  deriving Repr, DecidableEq

/-- 第四十五条の判断に必要な、命令で定める経過措置に関する事実（経過措置ごと）。 -/
@[provision "45/1", situation]
structure «第四十五条の経過措置の事実» where
  /-- その経過措置を定める命令が、この法律の規定に基づき命令を制定し、又は改廃するものであるか。 -/
  «割賦販売法の規定に基づく命令の制定又は改廃に係る» : Ref «経過措置» → Bool
  /-- 経過措置がその命令（制定され、又は改廃される命令）自体で定められているか。 -/
  «制定され又は改廃される命令自体で定められている» : Ref «経過措置» → Bool
  /-- 経過措置がその制定又は改廃に伴い合理的に必要と判断される範囲内のものであるか（評価を要する。）。 -/
  «合理的に必要と判断される範囲内のものである» : Ref «経過措置» → Bool
attribute [provision "45/1", term "この法律の規定に基づき命令を制定し、又は改廃する" en "is for enacting, amending or abolishing an order under the provisions of this Act"] «割賦販売法».«第四十五条の経過措置の事実».«割賦販売法の規定に基づく命令の制定又は改廃に係る»
attribute [provision "45/1", term "その命令で" en "is prescribed in that order itself"] «割賦販売法».«第四十五条の経過措置の事実».«制定され又は改廃される命令自体で定められている»
attribute [provision "45/1", term "合理的に必要と判断される範囲内" en "is within the extent judged reasonably necessary"] «割賦販売法».«第四十五条の経過措置の事実».«合理的に必要と判断される範囲内のものである»

/-- 第四十五条: この法律の規定に基づき命令を制定し、又は改廃する場合に該当する。 -/
@[provision "45/1", term "この法律の規定に基づき命令を制定し、又は改廃する場合においては"
    en "in enacting, amending or abolishing an order under the provisions of this Act"]
def «第四十五条_この法律の規定に基づき命令を制定し又は改廃する場合» (w : «第四十五条の経過措置の事実»)
    («経過措置» : Ref «経過措置») : Prop :=
  w.«割賦販売法の規定に基づく命令の制定又は改廃に係る» «経過措置» = true

instance (w : «第四十五条の経過措置の事実») (x : Ref «経過措置») :
    Decidable («第四十五条_この法律の規定に基づき命令を制定し又は改廃する場合» w x) := by
  unfold «第四十五条_この法律の規定に基づき命令を制定し又は改廃する場合»; infer_instance

/-- 第四十五条: その制定又は改廃に伴い合理的に必要と判断される範囲内である（評価を要する概念）。 -/
@[provision "45/1", term "その制定又は改廃に伴い合理的に必要と判断される範囲内において"
    en "to the extent judged reasonably necessary in connection with that enactment, amendment or abolition" status "open"]
def «第四十五条_合理的に必要と判断される範囲内» (w : «第四十五条の経過措置の事実»)
    («経過措置» : Ref «経過措置») : Prop :=
  w.«合理的に必要と判断される範囲内のものである» «経過措置» = true

instance (w : «第四十五条の経過措置の事実») (x : Ref «経過措置») :
    Decidable («第四十五条_合理的に必要と判断される範囲内» w x) := by
  unfold «第四十五条_合理的に必要と判断される範囲内»; infer_instance

/-- 第四十五条: この法律の規定に基づき命令を制定し、又は改廃する場合においては、その命令で、その制定
又は改廃に伴い合理的に必要と判断される範囲内において、所要の経過措置（罰則に関する経過措置を含む。）を
定めることができる。 -/
@[provision "45/1", term "この法律の規定に基づき命令を制定し、又は改廃する場合においては、その命令で、その制定又は改廃に伴い合理的に必要と判断される範囲内において、所要の経過措置（罰則に関する経過措置を含む。）を定めることができる"
    en "when an order is enacted, amended or abolished under the provisions of this Act, that order may prescribe the necessary transitional measures (including transitional measures concerning penal provisions) to the extent judged reasonably necessary in connection with that enactment, amendment or abolition"]
def «第四十五条_経過措置を定めることができる» (w : «第四十五条の経過措置の事実»)
    («経過措置» : Ref «経過措置») : Prop :=
  «第四十五条_この法律の規定に基づき命令を制定し又は改廃する場合» w «経過措置» ∧
  w.«制定され又は改廃される命令自体で定められている» «経過措置» = true ∧
  «第四十五条_合理的に必要と判断される範囲内» w «経過措置»

instance (w : «第四十五条の経過措置の事実») (x : Ref «経過措置») :
    Decidable («第四十五条_経過措置を定めることができる» w x) := by
  unfold «第四十五条_経過措置を定めることができる»; infer_instance

end «割賦販売法»
