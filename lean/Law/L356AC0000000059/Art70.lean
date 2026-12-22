import Horei
import Law.L356AC0000000059.Art68

/-! # 銀行法 第七十条（刑事補償の特例）

第六十三条の二の二の罪に関し没収すべき債権等の没収の執行に対する刑事補償法による補償の
内容に、同法第四条第六項（補償の内容）を準用する規定を符号化する。

刑事補償法は符号化されていないので、準用される同項の規律（没収物がまだ処分されていない
ときはその物を返付し、既に処分されているときはその物の時価に等しい額の補償金を交付する）
を、「没収物」を「債権等」と読んで、ここに `applies` を付して書き、補償の内容の各構成子と時価の事実は
同項の文言（読替え後）を用語とする。同項後段の
追徴金に関する部分は追徴金の徴収に対する補償であり、債権等の没収の執行に対する補償では
ないので、この条の準用によって決まることはない（追徴金については刑事補償法が直接適用される）。

第六十三条の二の二の罪に関し没収すべき債権等であることは、第六十八条第一項の
`«第六十八条第一項_没収すべき債権等»`（第六十三条の二の三第一項により没収すべき財産である債権等）による。

読み方（関係による符号化。`Horei.Relation`）:

* 没収が執行された財産は第六十三条の二の三の実体 `«第六十三条の二の三の財産上の利益»` であり、刑事補償法による補償を
  すべき場合であるか、その時価はその利益の事実とする。状況 `«第七十条の事実»` は第六十八条の `«第六十八条の事実»` を
  拡張する（参照符号化は第六十八条の記録を持つ記録で問うていた。）。
* 「没収された債権等がまだ処分されていない」は、第六十九条（金融商品取引法第二百九条の五第一項の準用）の
  検察官による処分の事実 `«第六十九条_検察官が処分した»` が成り立たないこととする（同じ事実を二度問わない。）。

未符号化の参照先（プレースホルダー）:
* 刑事補償法による補償をすべき場合であること（刑事補償法第一条等）。 -/

open Horei

namespace «銀行法»

instrument "356AC0000000059" "356AC0000000059_20260812_508AC0000000064" "法律" "銀行法"

/-! ## 第七十条（刑事補償の特例） -/

/-- 第七十条の判断に必要な、没収が執行された財産に対する刑事補償法による補償に関する事実（第六十八条の事実を拡張
する。）。 -/
@[provision "70/1", situation]
structure «第七十条の事実» extends «第六十八条の事実» where
  /-- その没収の執行について、刑事補償法による補償をすべき場合であるか
  （刑事補償法が符号化されるまでは入力）。 -/
  «第七十条_刑事補償法による補償をすべき場合である» : Ref «第六十三条の二の三の財産上の利益» → Bool
  /-- 既に処分されている場合の、没収された債権等の時価（円）。処分されている場合にだけ問う。 -/
  «第七十条_没収された債権等の時価» : Ref «第六十三条の二の三の財産上の利益» → Nat
attribute [provision "70/1", term "刑事補償法（昭和二十五年法律第一号）による補償" en "the case calls for compensation under the Criminal Compensation Act"] «銀行法».«第七十条の事実».«第七十条_刑事補償法による補償をすべき場合である»
attribute [provision "70/1", applies "325AC0000000001:4/6" reading "没収物" "債権等", term "その物の時価" en "market value of the forfeited claims"] «銀行法».«第七十条の事実».«第七十条_没収された債権等の時価»

/-- 第七十条: 刑事補償法第四条第六項の、第六十三条の二の二の罪に関し没収すべき債権等の没収の執行に対する補償への準用。 -/
@[provision "70/1", term "第六十三条の二の二の罪に関し没収すべき債権等の没収の執行に対する刑事補償法（昭和二十五年法律第一号）による補償の内容については、同法第四条第六項（補償の内容）の規定を準用する"
    en "Article 4(6) (Content of Compensation) of the Criminal Compensation Act (Act No. 1 of 1950) applies mutatis mutandis to the content of compensation under that Act for the execution of forfeiture of claims, etc. to be forfeited in relation to the crime under Article 63-2-2", entity]
structure «第七十条の準用» where
  deriving Repr, DecidableEq

/-- 刑事補償法第四条第六項（第七十条により準用）による補償の内容（各構成子が準用先の文言を用語とする。）。 -/
@[provision "70/1"]
inductive «補償の内容» where
  /-- 没収された債権等を返付する。 -/
  | «返付»
  /-- 額（円）の補償金を交付する。 -/
  | «補償金の交付» («額» : Nat)
  deriving Repr, DecidableEq
attribute [provision "70/1", applies "325AC0000000001:4/6" reading "没収物" "債権等", term "債権等がまだ処分されていないときは、その物を返付し" en "where the forfeited claims, etc. have not yet been disposed of, they are returned"] «銀行法».«補償の内容».«返付»
attribute [provision "70/1", applies "325AC0000000001:4/6" reading "没収物" "債権等", term "既に処分されているときは、その物の時価に等しい額の補償金を交付し" en "where they have already been disposed of, compensation equal to their market value is paid"] «銀行法».«補償の内容».«補償金の交付»

/-- 第七十条: 第六十三条の二の二の罪に関し没収すべき債権等の没収の執行である
（第六十三条の二の二及び第六十三条の二の三第一項の没収）。 -/
@[provision "70/1", term "第六十三条の二の二の罪に関し没収すべき債権等の没収の執行"
    en "execution of confiscation of claims etc. to be confiscated in relation to the crime of Article 63-2-2"]
def «第六十三条の二の二の罪に関し没収すべき債権等の没収の執行» (w : «第七十条の事実»)
    («財産上の利益» : Ref «第六十三条の二の三の財産上の利益») : Prop :=
  «第六十八条第一項_没収すべき債権等» w.«to第六十八条の事実» «財産上の利益»

instance (w : «第七十条の事実») (x : Ref «第六十三条の二の三の財産上の利益») :
    Decidable («第六十三条の二の二の罪に関し没収すべき債権等の没収の執行» w x) := by
  unfold «第六十三条の二の二の罪に関し没収すべき債権等の没収の執行»; infer_instance

-- PLACEHOLDER 325AC0000000001:1 «刑事補償法による補償»
/-- 第七十条: 刑事補償法（昭和二十五年法律第一号）による補償をすべき場合である
（同法第一条等の要件。同法が符号化されるまでは入力）。 -/
@[provision "70/1", term "刑事補償法（昭和二十五年法律第一号）による補償" en "compensation under the Criminal Compensation Act"
    status "external"]
def «刑事補償法による補償» (w : «第七十条の事実») («財産上の利益» : Ref «第六十三条の二の三の財産上の利益») : Prop :=
  w.«第七十条_刑事補償法による補償をすべき場合である» «財産上の利益» = true

instance (w : «第七十条の事実») (x : Ref «第六十三条の二の三の財産上の利益») :
    Decidable («刑事補償法による補償» w x) := by
  unfold «刑事補償法による補償»; infer_instance

/-- 第七十条（刑事補償法第四条第六項の準用）: 第六十三条の二の二の罪に関し没収すべき
債権等の没収の執行に対する刑事補償法による補償においては、没収された債権等がまだ処分
されていないときはそれを返付し、既に処分されているときはその時価に等しい額の補償金を
交付する。この条の補償に当たらないときは `none`。 -/
@[provision "70/1", applies "325AC0000000001:4/6" reading "没収物" "債権等",
    term "第六十三条の二の二の罪に関し没収すべき債権等の没収の執行に対する刑事補償法（昭和二十五年法律第一号）による補償の内容"
    en "content of compensation under the Criminal Compensation Act for the execution of forfeiture of claims, etc. to be forfeited in relation to the crime under Article 63-2-2"]
def «債権等の没収の執行に対する補償の内容» (w : «第七十条の事実»)
    («財産上の利益» : Ref «第六十三条の二の三の財産上の利益») : Option «補償の内容» :=
  if «第六十三条の二の二の罪に関し没収すべき債権等の没収の執行» w «財産上の利益» ∧
      «刑事補償法による補償» w «財産上の利益» then
    -- 没収された債権等がまだ処分されていない（第六十九条の、検察官が処分したという事実が成り立たない。）。
    if w.«第六十九条_検察官が処分した» «財産上の利益» = false then some .«返付»
    else some (.«補償金の交付» (w.«第七十条_没収された債権等の時価» «財産上の利益»))
  else none

end «銀行法»
