import Horei

/-! # 銀行法 第六十条（経過措置）

この法律の規定に基づく命令の制定又は改廃に伴い、その命令で所要の経過措置（罰則に関する
経過措置を含む。）を定めることができる権限を符号化する。「合理的に必要と判断される範囲内」
は不確定概念であり、入力とする。罰則に関する経過措置も同じ範囲で定めることができるので、
経過措置の種類による区別は設けない。

関係による符号化（`Horei.Relation`）:
* 命令（法令としての政令・内閣府令等）は実体（`«第六十条の命令»`）であり、それがこの法律の規定に基づき制定され、
  又は改廃されるものであるかはその命令についての事実とする。
* 一の経過措置は実体（`«経過措置»`）であり、それが伴う制定又は改廃に係る命令（`«制定又は改廃に係る命令»`）と、
  それを定めた命令（`«経過措置を定めた命令»`）を持つ。「その命令で」定められている（参照版の入力）は、両者が
  同じ命令であることとして判断する。
-/

open Horei

namespace «銀行法»

instrument "356AC0000000059" "356AC0000000059_20260812_508AC0000000064" "法律" "銀行法"

/-! ## 第六十条（経過措置） -/

/-- 第六十条: 一の命令（制定され、又は改廃される法令としての命令）。 -/
@[provision "60/1", term "命令" context "命令を制定し" en "order", entity]
structure «第六十条の命令» where
  deriving Repr, DecidableEq

/-- 第六十条: 命令で定める一の経過措置（罰則に関する経過措置を含む。）。 -/
@[provision "60/1", term "所要の経過措置（罰則に関する経過措置を含む。）" en "necessary transitional measures (including transitional measures concerning penal provisions)", entity]
structure «経過措置» where
  deriving Repr, DecidableEq

/-- 第六十条の判断に必要な、命令とその命令で定める経過措置に関する事実。 -/
@[provision "60/1", situation]
structure «第六十条の経過措置の事実» where
  /-- その命令が、この法律の規定に基づき制定し、又は改廃する命令であるか。 -/
  «この法律の規定に基づく命令の制定又は改廃に係る» : Ref «第六十条の命令» → Bool
  /-- その経過措置が伴う制定又は改廃に係る命令（その制定又は改廃に伴つて定められる。）。 -/
  «制定又は改廃に係る命令» : Ref «経過措置» → Ref «第六十条の命令»
  /-- その経過措置を定めた命令。 -/
  «経過措置を定めた命令» : Ref «経過措置» → Ref «第六十条の命令»
  /-- 経過措置がその制定又は改廃に伴い合理的に必要と判断される範囲内のものであるか（不確定概念）。 -/
  «合理的に必要と判断される範囲内» : Ref «経過措置» → Bool
attribute [provision "60/1", term "合理的に必要と判断される範囲内" en "to the extent judged reasonably necessary"] «銀行法».«第六十条の経過措置の事実».«合理的に必要と判断される範囲内»
attribute [provision "60/1", term "この法律の規定に基づき命令を制定し、又は改廃する" en "is enacted, amended or repealed under this Act"] «銀行法».«第六十条の経過措置の事実».«この法律の規定に基づく命令の制定又は改廃に係る»
attribute [provision "60/1", term "その制定又は改廃に伴い" en "order whose enactment, amendment or repeal the measure accompanies"] «銀行法».«第六十条の経過措置の事実».«制定又は改廃に係る命令»
attribute [provision "60/1", term "その命令で" en "order in which the transitional measure is provided"] «銀行法».«第六十条の経過措置の事実».«経過措置を定めた命令»

/-- 第六十条: この法律の規定に基づき命令を制定し、又は改廃する場合に該当する（経過措置が伴う制定又は改廃が、
この法律の規定に基づく命令の制定又は改廃である。）。 -/
@[provision "60/1", term "この法律の規定に基づき命令を制定し、又は改廃する場合においては"
    en "where an order is enacted, amended or repealed under this Act"]
def «この法律に基づく命令の制定改廃» (w : «第六十条の経過措置の事実») («経過措置» : Ref «経過措置») : Prop :=
  w.«この法律の規定に基づく命令の制定又は改廃に係る» (w.«制定又は改廃に係る命令» «経過措置») = true

instance (w : «第六十条の経過措置の事実») (x : Ref «経過措置») :
    Decidable («この法律に基づく命令の制定改廃» w x) := by
  unfold «この法律に基づく命令の制定改廃»; infer_instance

/-- 第六十条: 経過措置が、制定され、又は改廃される命令自体（その命令）で定められている。 -/
@[provision "60/1", term "その命令で" en "in that order (the measure is provided for in the order itself)"]
def «その命令で定められている» (w : «第六十条の経過措置の事実») («経過措置» : Ref «経過措置») : Prop :=
  w.«経過措置を定めた命令» «経過措置» = w.«制定又は改廃に係る命令» «経過措置»

instance (w : «第六十条の経過措置の事実») (x : Ref «経過措置») :
    Decidable («その命令で定められている» w x) := by
  unfold «その命令で定められている»; infer_instance

/-- 第六十条: その制定又は改廃に伴い合理的に必要と判断される範囲内である（不確定概念）。 -/
@[provision "60/1", term "合理的に必要と判断される範囲内"
    en "to the extent judged reasonably necessary" status "open"]
def «合理的に必要な範囲内» (w : «第六十条の経過措置の事実») («経過措置» : Ref «経過措置») : Prop :=
  w.«合理的に必要と判断される範囲内» «経過措置» = true

instance (w : «第六十条の経過措置の事実») (x : Ref «経過措置») : Decidable («合理的に必要な範囲内» w x) := by
  unfold «合理的に必要な範囲内»; infer_instance

/-- 第六十条: この法律の規定に基づき命令を制定し、又は改廃する場合においては、その命令で、
その制定又は改廃に伴い合理的に必要と判断される範囲内において、所要の経過措置（罰則に
関する経過措置を含む。）を定めることができる。 -/
@[provision "60/1", term "この法律の規定に基づき命令を制定し、又は改廃する場合においては、その命令で、その制定又は改廃に伴い合理的に必要と判断される範囲内において、所要の経過措置（罰則に関する経過措置を含む。）を定めることができる" en "where an order is enacted, amended or repealed under this Act, that order may, to the extent judged reasonably necessary in connection with the enactment, amendment or repeal, provide for necessary transitional measures (including transitional measures concerning penal provisions)"]
def «経過措置を定めることができる» (w : «第六十条の経過措置の事実») («経過措置» : Ref «経過措置») : Prop :=
  «この法律に基づく命令の制定改廃» w «経過措置» ∧ «その命令で定められている» w «経過措置» ∧
    «合理的に必要な範囲内» w «経過措置»

instance (w : «第六十条の経過措置の事実») (x : Ref «経過措置») :
    Decidable («経過措置を定めることができる» w x) := by
  unfold «経過措置を定めることができる»; infer_instance

end «銀行法»
