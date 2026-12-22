import Horei
import Law.L356AC0000000059.Art2
import Law.L356AC0000000059.Art59

/-! # 銀行法 第二十九条（資産の国内保有）

内閣総理大臣は、預金者等の保護その他公益のため必要があると認めるときは、その必要の限度において、
政令で定めるところにより、銀行に対し、その資産のうち政令で定めるものを国内において保有することを
命ずることができる。

関係による符号化（`Horei.Relation`）:
* 命令の相手方は人（`Ref «民法».«人»`、規定の引数 `«銀行»`）であり、銀行であるかは第二条の `«銀行»` で
  その人について判断する。
* 一の命令は実体（`«第二十九条の命令»`）であり、内閣総理大臣の判断（必要があると認めるか、必要の限度に
  おいてするか）、政令で定めるところによりするか、及び国内において保有することを命ずる資産は、その命令に
  ついての事実である。
* 銀行の資産の一は実体（`«第二十九条の保有を命ずる資産»`）であり、政令で定めるものに該当するかはその資産に
  ついての事実である。「その資産」は銀行の資産（すべてを挙げる。`«第二十九条_銀行の資産»`）であり、命ずる
  資産は相手方の銀行の資産でなければならない（旧符号化は資産の帰属を問わなかつた。）。
* 「預金者等の保護その他公益のため必要があると認める」「その必要の限度において」は内閣総理大臣の
  判断を要する事項（`status "open"`）とする。
* 「政令で定めるところにより」「その資産のうち政令で定めるもの」は政令への委任事項（`status
  "delegated"`。銀行法施行令第五条の二が `defines` で答える。）であり、それぞれ一つの入力を読む定義とする。
* 本条は内閣総理大臣の権限（「できる」）であり、義務を課さない。命令をすることができるかを `Prop` で
  表す。権限は定数 `«第二十九条の命令の権限»` であり、第五十九条により権限を行う行政機関が命ずる。
  命令を受けた銀行が資産を国内において保有すべきことは命令の内容によるので、本条では符号化しない。
-/

open Horei

namespace «銀行法»

instrument "356AC0000000059" "356AC0000000059_20260812_508AC0000000064" "法律" "銀行法"

/-! ## 事実 -/

/-- 第二十九条: 銀行に対し、その資産を国内において保有することを命ずる一の命令。 -/
@[provision "29/1", term "その資産のうち政令で定めるものを国内において保有することを命ずる" en "orders it to hold in Japan those of its assets specified by Cabinet Order (an order)", entity]
structure «第二十九条の命令» where
  deriving Repr, DecidableEq

/-- 第二十九条: 銀行の資産の一（国内において保有することを命ずる対象となりうるもの）。 -/
@[provision "29/1", term "資産" en "an asset", entity]
structure «第二十九条の保有を命ずる資産» where
  deriving Repr, DecidableEq

/-- 第二十九条の判断に必要な、資産の国内保有の命令と銀行の資産に関する事実。 -/
@[provision "29/1", situation]
structure «第二十九条の命令の事実» extends «銀行の事実» where
  /-- 内閣総理大臣が、その命令について、預金者等の保護その他公益のため必要があると認めるか（判断を要する
  事項）。 -/
  «第二十九条_預金者等の保護その他公益のため必要があると認める» : Ref «第二十九条の命令» → Bool
  /-- その命令が、その必要の限度においてするものであるか（判断を要する事項）。 -/
  «第二十九条_その必要の限度においてする» : Ref «第二十九条の命令» → Bool
  /-- その命令が、政令で定めるところによりするものであるか（政令への委任事項）。 -/
  «第二十九条_政令で定めるところによりする» : Ref «第二十九条の命令» → Bool
  /-- その命令が国内において保有することを命ずる資産（すべてを挙げる。）。 -/
  «第二十九条の国内において保有することを命ずる資産» :
    Ref «第二十九条の命令» → List (Ref «第二十九条の保有を命ずる資産»)
  /-- その者の資産（すべてを挙げる。）。 -/
  «第二十九条_銀行の資産» : Ref «民法».«人» → List (Ref «第二十九条の保有を命ずる資産»)
  /-- 当該資産が、銀行の資産のうち政令で定めるもの（政令への委任事項）に該当するか。 -/
  «第二十九条の政令で定める資産に該当する» : Ref «第二十九条の保有を命ずる資産» → Bool
attribute [provision "29/1", term "その資産のうち政令で定めるものを国内において保有すること" en "holding in Japan those of its assets specified by Cabinet Order (the assets the order covers)"] «銀行法».«第二十九条の命令の事実».«第二十九条の国内において保有することを命ずる資産»
attribute [provision "29/1", term "その資産" en "assets of the bank"] «銀行法».«第二十九条の命令の事実».«第二十九条_銀行の資産»
attribute [provision "29/1", term "預金者等の保護その他公益のため必要があると認める" actor "内閣総理大臣" en "deems it necessary for the protection of depositors, etc. or other public interest"] «銀行法».«第二十九条の命令の事実».«第二十九条_預金者等の保護その他公益のため必要があると認める»
attribute [provision "29/1", term "その必要の限度において" en "to the extent necessary"] «銀行法».«第二十九条の命令の事実».«第二十九条_その必要の限度においてする»
attribute [provision "29/1", term "政令で定めるところにより" en "as prescribed by Cabinet Order"] «銀行法».«第二十九条の命令の事実».«第二十九条_政令で定めるところによりする»
attribute [provision "29/1", term "政令で定めるもの" en "those specified by Cabinet Order"] «銀行法».«第二十九条の命令の事実».«第二十九条の政令で定める資産に該当する»

/-! ## 権限 -/

/-- 第二十九条: 銀行に対し、資産の国内保有を命ずる内閣総理大臣の権限。 -/
@[provision "29/1", term "その資産のうち政令で定めるものを国内において保有することを命ずることができる"
    en "may order it to hold in Japan those of its assets specified by Cabinet Order"]
def «第二十九条の命令の権限» : Ref «権限» := named% "銀行法第二十九条の命令"

/-! ## 判断を要する事項・委任事項 -/

/-- 第二十九条: 預金者等の保護その他公益のため必要があると認めるとき（内閣総理大臣の判断）。 -/
@[provision "29/1", term "預金者等の保護その他公益のため必要があると認めるとき" actor "内閣総理大臣"
    en "when deemed necessary for the protection of depositors, etc. or other public interest"
    status "open"]
def «第二十九条_公益のため必要があると認めるとき» (w : «第二十九条の命令の事実»)
    («命令» : Ref «第二十九条の命令») : Prop :=
  w.«第二十九条_預金者等の保護その他公益のため必要があると認める» «命令» = true

instance (w : «第二十九条の命令の事実») (o : Ref «第二十九条の命令») :
    Decidable («第二十九条_公益のため必要があると認めるとき» w o) := by
  unfold «第二十九条_公益のため必要があると認めるとき»; infer_instance

/-- 第二十九条: その必要の限度において（判断を要する事項）。 -/
@[provision "29/1", term "その必要の限度において"
    en "to the extent necessary" status "open"]
def «第二十九条_その必要の限度において» (w : «第二十九条の命令の事実») («命令» : Ref «第二十九条の命令») :
    Prop :=
  w.«第二十九条_その必要の限度においてする» «命令» = true

instance (w : «第二十九条の命令の事実») (o : Ref «第二十九条の命令») :
    Decidable («第二十九条_その必要の限度において» w o) := by
  unfold «第二十九条_その必要の限度において»; infer_instance

/-- 第二十九条: 政令で定めるところにより（政令への委任事項であり入力とする。）。 -/
@[provision "29/1", term "政令で定めるところにより"
    en "as prescribed by Cabinet Order" status "delegated"]
def «第二十九条_政令で定めるところにより» (w : «第二十九条の命令の事実») («命令» : Ref «第二十九条の命令») :
    Prop :=
  w.«第二十九条_政令で定めるところによりする» «命令» = true

instance (w : «第二十九条の命令の事実») (o : Ref «第二十九条の命令») :
    Decidable («第二十九条_政令で定めるところにより» w o) := by
  unfold «第二十九条_政令で定めるところにより»; infer_instance

/-- 第二十九条: その資産のうち政令で定めるもの（政令への委任事項であり入力とする。）。 -/
@[provision "29/1", term "政令で定めるもの" en "those specified by Cabinet Order" status "delegated"]
def «第二十九条_政令で定める資産» (w : «第二十九条の命令の事実») (a : Ref «第二十九条の保有を命ずる資産») :
    Prop :=
  w.«第二十九条の政令で定める資産に該当する» a = true

instance (w : «第二十九条の命令の事実») (a : Ref «第二十九条の保有を命ずる資産») :
    Decidable («第二十九条_政令で定める資産» w a) := by
  unfold «第二十九条_政令で定める資産»; infer_instance

/-! ## 第二十九条 -/

/-- 第二十九条: 命令の内容が、その資産のうち政令で定めるものを国内において保有することである
（命ずる資産があり、そのいずれも銀行の資産であつて政令で定めるものである。）。 -/
@[provision "29/1", term "その資産のうち政令で定めるもの" en "those of its assets specified by Cabinet Order (every asset the order covers is one)"]
def «第二十九条_命ずる資産が政令で定めるものである» (w : «第二十九条の命令の事実»)
    («銀行» : Ref «民法».«人») («命令» : Ref «第二十九条の命令») : Prop :=
  w.«第二十九条の国内において保有することを命ずる資産» «命令» ≠ [] ∧
  ∀ a ∈ w.«第二十九条の国内において保有することを命ずる資産» «命令»,
    a ∈ w.«第二十九条_銀行の資産» «銀行» ∧ «第二十九条_政令で定める資産» w a

instance (w : «第二十九条の命令の事実») (p : Ref «民法».«人») (o : Ref «第二十九条の命令») :
    Decidable («第二十九条_命ずる資産が政令で定めるものである» w p o) := by
  unfold «第二十九条_命ずる資産が政令で定めるものである»; infer_instance

/-- 第二十九条: 内閣総理大臣は、預金者等の保護その他公益のため必要があると認めるときは、その必要の
限度において、政令で定めるところにより、銀行に対し、その資産のうち政令で定めるものを国内において
保有することを命ずることができる。 -/
@[provision "29/1", term "内閣総理大臣は、預金者等の保護その他公益のため必要があると認めるときは、その必要の限度において、政令で定めるところにより、銀行に対し、その資産のうち政令で定めるものを国内において保有することを命ずることができる"
    en "The Prime Minister may, when deeming it necessary for the protection of depositors, etc. or other public interest, to the extent necessary and as prescribed by Cabinet Order, order a bank to hold in Japan those of its assets specified by Cabinet Order"]
def «第二十九条_資産の国内保有を命ずることができる» (w : «第二十九条の命令の事実»)
    («銀行» : Ref «民法».«人») («命令» : Ref «第二十九条の命令») : Prop :=
  «銀行法».«銀行» w.«to銀行の事実» «銀行» ∧
  «第二十九条_公益のため必要があると認めるとき» w «命令» ∧
  «第二十九条_その必要の限度において» w «命令» ∧
  «第二十九条_政令で定めるところにより» w «命令» ∧
  «第二十九条_命ずる資産が政令で定めるものである» w «銀行» «命令»

instance (w : «第二十九条の命令の事実») (p : Ref «民法».«人») (o : Ref «第二十九条の命令») :
    Decidable («第二十九条_資産の国内保有を命ずることができる» w p o) := by
  unfold «第二十九条_資産の国内保有を命ずることができる»; infer_instance

end «銀行法»
