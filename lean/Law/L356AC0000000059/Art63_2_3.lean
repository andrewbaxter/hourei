import Horei
import Law.L356AC0000000059.Art63_2_2

/-! # 銀行法 第六十三条の二の三（準用金融商品取引法第三十九条第二項違反に係る没収・追徴）

第一項（前条の場合に犯人又は情を知つた第三者が受けた財産上の利益の没収と、没収することができない部分の価額の
追徴）と、第二項（金融商品取引法第二百九条の二（混和した財産の没収等）及び第二百九条の三第二項（没収の要件等）の
準用）を符号化する。

読み方（関係による符号化。`Horei.Relation`）:

* 一の財産上の利益は実体（`«第六十三条の二の三の財産上の利益»`）であり、その利益に係る前条の違反行為
  （前条の `«第六十三条の二の二の違反の事実»`）、利益を受けた者（人）、没収することができない部分の価額、混和の
  事実はその利益の事実とする。状況 `«第六十三条の二の三の事実»` は前条の `«第六十三条の二の二の事実»` を拡張する。
* 「前条の場合」は、この状況の人のうちにその違反行為について前条の罪を犯した者（`«第六十三条の二の二の違反があつた»`）が
  あることとする。「犯人」は利益を受けた者がその違反行為について前条の罪を犯した者であること、「情を知つた第三者」は
  犯人でない受けた者が情を知つて受けたこと（利益の事実）とする（参照符号化は受けた者の別を列挙で問うていた。）。
* 追徴額は没収することができない部分の価額（「その価額」）。
* 金融商品取引法第二百九条の二・第二百九条の三第二項は未符号化であり、読替え後の文言で書いて `applies` で引用する。
  第二百九条の二の「没収することができる」部分は額又は数量（自然数）で表し、混和の事実（混和に係る不法財産の額又は
  数量、情を知つた第三者が混和財産を取得したか。人を含まない記録）は利益の事実とする。第二百九条の三第二項の地上権、抵当権
  その他の権利は実体（`«第六十三条の二の三の権利»`）とし、その権利を取得した者（人）、犯罪の前に取得したか、情を
  知つて取得したかを権利の事実とする。「犯人以外の者」は取得した者が前条の罪を犯した者でないことである。
-/

open Horei

namespace «銀行法»

instrument "356AC0000000059" "356AC0000000059_20260812_508AC0000000064" "法律" "銀行法"

/-! ## 事実 -/

/-- 第一項: 前条の場合において受けられた一の財産上の利益。 -/
@[provision "63_2_3/1", term "財産上の利益" en "proprietary benefit", entity]
structure «第六十三条の二の三の財産上の利益» where
  deriving Repr, DecidableEq

/-- 第二項（金融商品取引法第二百九条の三第二項の準用）: 没収する財産の上に存在する地上権、抵当権その他の権利の一。 -/
@[provision "63_2_3/2", applies "323AC0000000025:209_3/2", term "地上権、抵当権その他の権利"
    en "superficies, mortgage or other right", entity]
structure «第六十三条の二の三の権利» where
  deriving Repr, DecidableEq

/-- 第二項（金融商品取引法第二百九条の二の準用）: 没収すべき財産（不法財産）が不法財産以外の財産と混和した場合の
事実（人を含まない。）。 -/
@[provision "63_2_3/2", applies "323AC0000000025:209_2/1", term "不法財産以外の財産と混和した場合"
    en "case where the illicit property has been commingled with other property"]
structure «第六十三条の二の三_混和の事実» where
  /-- 混和に係る不法財産の額又は数量。 -/
  «第六十三条の二の三_混和に係る不法財産の額又は数量» : Nat
  /-- 情を知つた第三者が混和により生じた財産（混和財産）を取得したか。 -/
  «第六十三条の二の三_情を知つた第三者が混和財産を取得した» : Bool
  deriving Repr, DecidableEq
attribute [provision "63_2_3/2", applies "323AC0000000025:209_2/1", term "当該不法財産（当該混和に係る部分に限る。）の額又は数量" en "amount or quantity of the illicit property (limited to the part involved in the commingling)"] «銀行法».«第六十三条の二の三_混和の事実».«第六十三条の二の三_混和に係る不法財産の額又は数量»
attribute [provision "63_2_3/2", applies "323AC0000000025:209_2/2" reading "混和財産（第二百条の二の規定に係る不法財産が混和したものに限る。）" "混和財産", term "情を知つた第三者が混和財産を取得した" en "a third party with knowledge has acquired the commingled property"] «銀行法».«第六十三条の二の三_混和の事実».«第六十三条の二の三_情を知つた第三者が混和財産を取得した»

/-- 第六十三条の二の三の判断に必要な、財産上の利益とその上に存在する権利に関する事実（前条の事実を拡張する。）。 -/
@[provision "63_2_3", situation]
structure «第六十三条の二の三の事実» extends «第六十三条の二の二の事実», «民法».«人の事実» where
  /-- その利益に係る前条の違反行為。 -/
  «第六十三条の二の三_違反行為» : Ref «第六十三条の二の三の財産上の利益» → «第六十三条の二の二の違反の事実»
  /-- その利益を受けた者。 -/
  «第六十三条の二の三_利益を受けた者» : Ref «第六十三条の二の三の財産上の利益» → Ref «民法».«人»
  /-- 受けた者が情を知つて受けたか（受けた者が犯人でないときに問う。）。 -/
  «第六十三条の二の三_情を知つて受けた» : Ref «第六十三条の二の三の財産上の利益» → Bool
  /-- その全部又は一部を没収することができないときの、没収することができない部分の価額（円。全部を没収すること
  ができれば 0）。 -/
  «第六十三条の二の三_没収することができない部分の価額» : Ref «第六十三条の二の三の財産上の利益» → Nat
  /-- 第二項: 不法財産が不法財産以外の財産と混和した場合の事実（混和していなければ none）。 -/
  «第六十三条の二の三_混和» : Ref «第六十三条の二の三の財産上の利益» → Option «第六十三条の二の三_混和の事実»
  /-- 第二項: その財産の上に存在する地上権、抵当権その他の権利（すべて）。 -/
  «第六十三条の二の三_財産の上に存在する権利» :
    Ref «第六十三条の二の三の財産上の利益» → List (Ref «第六十三条の二の三の権利»)
  /-- 第二項: その権利を取得した者。 -/
  «第六十三条の二の三_権利を取得した者» : Ref «第六十三条の二の三の権利» → Ref «民法».«人»
  /-- 第二項: その権利が犯罪の前に取得されたか。 -/
  «第六十三条の二の三_犯罪の前に取得した» : Ref «第六十三条の二の三の権利» → Bool
  /-- 第二項: 犯罪の後に取得した者が情を知つて取得したか。 -/
  «第六十三条の二の三_情を知つて取得した» : Ref «第六十三条の二の三の権利» → Bool
attribute [provision "63_2_3/1", term "前条" en "the preceding article (the violation the benefit relates to)"] «銀行法».«第六十三条の二の三の事実».«第六十三条の二の三_違反行為»
attribute [provision "63_2_3/1", term "犯人又は情を知つた第三者" en "offender or third party with knowledge who received the benefit"] «銀行法».«第六十三条の二の三の事実».«第六十三条の二の三_利益を受けた者»
attribute [provision "63_2_3/1", term "その価額" en "its value (of the part that cannot be forfeited)"] «銀行法».«第六十三条の二の三の事実».«第六十三条の二の三_没収することができない部分の価額»
attribute [provision "63_2_3/1", term "情を知つた" en "with knowledge (received the benefit)"] «銀行法».«第六十三条の二の三の事実».«第六十三条の二の三_情を知つて受けた»
attribute [provision "63_2_3/2", applies "323AC0000000025:209_3/2", term "地上権、抵当権その他の権利がその上に存在する財産" en "property on which a superficies, mortgage or other right exists"] «銀行法».«第六十三条の二の三の事実».«第六十三条の二の三_財産の上に存在する権利»
attribute [provision "63_2_3/2", term "混和" context "混和した財産の没収等" en "commingling (of the illicit property)"] «銀行法».«第六十三条の二の三の事実».«第六十三条の二の三_混和»
attribute [provision "63_2_3/2", applies "323AC0000000025:209_3/2", term "犯人以外の者" context "犯人以外の者が犯罪の前に" en "person other than the offender (who acquired the right)"] «銀行法».«第六十三条の二の三の事実».«第六十三条の二の三_権利を取得した者»
attribute [provision "63_2_3/2", applies "323AC0000000025:209_3/2", term "犯罪の前に当該権利を取得した" en "acquired the right before the crime"] «銀行法».«第六十三条の二の三の事実».«第六十三条の二の三_犯罪の前に取得した»
attribute [provision "63_2_3/2", applies "323AC0000000025:209_3/2", term "犯罪の後情を知" en "after the crime, with knowledge (acquired the right)"] «銀行法».«第六十三条の二の三の事実».«第六十三条の二の三_情を知つて取得した»

/-! ## 第一項 -/

/-- 第一項: 前条の場合（この状況の人のうちに、その違反行為について前条の罪を犯した者がある。）。 -/
@[provision "63_2_3/1", term "前条の場合" en "the case under the preceding article"]
def «第六十三条の二の三_前条の場合» (w : «第六十三条の二の三の事実») (a : «第六十三条の二の二の違反の事実») : Prop :=
  ∃ p ∈ w.«この状況の人», «第六十三条の二の二の違反があつた» w.«to第六十三条の二の二の事実» p a

instance (w : «第六十三条の二の三の事実») (a : «第六十三条の二の二の違反の事実») :
    Decidable («第六十三条の二の三_前条の場合» w a) := by
  unfold «第六十三条の二の三_前条の場合»; infer_instance

/-- 第一項: 前条の場合において、犯人又は情を知つた第三者が受けた財産上の利益は、没収する（必要的没収）。 -/
@[provision "63_2_3/1", term "前条の場合において、犯人又は情を知つた第三者が受けた財産上の利益は、没収する"
    en "in the case under the preceding article, proprietary benefits received by the offender or a third party with knowledge are forfeited"]
def «第六十三条の二の三第一項_没収する» (w : «第六十三条の二の三の事実»)
    («財産上の利益» : Ref «第六十三条の二の三の財産上の利益») : Prop :=
  «第六十三条の二の三_前条の場合» w (w.«第六十三条の二の三_違反行為» «財産上の利益») ∧
    («第六十三条の二の二の違反があつた» w.«to第六十三条の二の二の事実»
        (w.«第六十三条の二の三_利益を受けた者» «財産上の利益») (w.«第六十三条の二の三_違反行為» «財産上の利益») ∨
      w.«第六十三条の二の三_情を知つて受けた» «財産上の利益» = true)

instance (w : «第六十三条の二の三の事実») (x : Ref «第六十三条の二の三の財産上の利益») :
    Decidable («第六十三条の二の三第一項_没収する» w x) := by
  unfold «第六十三条の二の三第一項_没収する»; infer_instance

/-- 第一項後段: その全部又は一部を没収することができないときは、その価額を追徴する。追徴する額（没収することが
できない部分の価額）。没収すべき利益でないとき、又は全部を没収することができるときは none。 -/
@[provision "63_2_3/1", term "その全部又は一部を没収することができないときは、その価額を追徴する"
    en "when all or part of it cannot be forfeited, its value is collected"]
def «第六十三条の二の三第一項_追徴する価額» (w : «第六十三条の二の三の事実»)
    («財産上の利益» : Ref «第六十三条の二の三の財産上の利益») : Option Nat :=
  if «第六十三条の二の三第一項_没収する» w «財産上の利益» ∧
      0 < w.«第六十三条の二の三_没収することができない部分の価額» «財産上の利益» then
    some (w.«第六十三条の二の三_没収することができない部分の価額» «財産上の利益»)
  else none

/-! ## 第二項（金融商品取引法第二百九条の二・第二百九条の三第二項の準用） -/

/-- 第二項: 金融商品取引法第二百九条の二及び第二百九条の三第二項の、前項の規定による没収への準用（読替えを含む。）。 -/
@[provision "63_2_3/2", term "金融商品取引法第二百九条の二（混和した財産の没収等）及び第二百九条の三第二項（没収の要件等）の規定は、前項の規定による没収について準用する。この場合において、同法第二百九条の二第一項中「第百九十八条の二第一項又は第二百条の二」とあるのは「銀行法第六十三条の二の三第一項」と、「この条、次条第一項及び第二百九条の四第一項」とあるのは「この項」と、「次項及び次条第一項」とあるのは「次項」と、同条第二項中「混和財産（第二百条の二の規定に係る不法財産が混和したものに限る。）」とあるのは「混和財産」と、同法第二百九条の三第二項中「第百九十八条の二第一項又は第二百条の二」とあるのは「銀行法第六十三条の二の三第一項」と読み替えるものとする"
    en "Articles 209-2 (forfeiture of commingled property, etc.) and 209-3(2) (requirements for forfeiture, etc.) of the Financial Instruments and Exchange Act apply mutatis mutandis to forfeiture under the preceding paragraph, with the stated replacements of wording", entity]
structure «第六十三条の二の三第二項の準用» where
  deriving Repr, DecidableEq

/-- 金融商品取引法第二百九条の二第一項（読替え後）: 銀行法第六十三条の二の三第一項の規定により没収すべき財産
（以下この項において「不法財産」という。）が不法財産以外の財産と混和した場合において、当該不法財産を没収すべき
ときは、当該混和により生じた財産（次項において「混和財産」という。）のうち当該不法財産（当該混和に係る部分に
限る。）の額又は数量に相当する部分を没収することができる。没収することができる部分の額又は数量（混和していない
とき又は不法財産を没収すべきでないときは none）。 -/
@[provision "63_2_3/2", applies "323AC0000000025:209_2/1"
    reading "第百九十八条の二第一項又は第二百条の二" "銀行法第六十三条の二の三第一項"
    reading "この条、次条第一項及び第二百九条の四第一項" "この項"
    reading "次項及び次条第一項" "次項",
  term "銀行法第六十三条の二の三第一項の規定により没収すべき財産（以下この項において「不法財産」という。）が不法財産以外の財産と混和した場合において、当該不法財産を没収すべきときは、当該混和により生じた財産（次項において「混和財産」という。）のうち当該不法財産（当該混和に係る部分に限る。）の額又は数量に相当する部分を没収することができる"
    en "where property to be forfeited under Article 63-2-3(1) of the Banking Act (illicit property) has been commingled with other property and the illicit property is to be forfeited, the part of the property produced by the commingling (commingled property) corresponding to the amount or quantity of the illicit property (limited to the part involved in the commingling) may be forfeited"]
def «第六十三条の二の三第二項_混和財産のうち没収することができる部分» (w : «第六十三条の二の三の事実»)
    («財産上の利益» : Ref «第六十三条の二の三の財産上の利益») : Option Nat :=
  if «第六十三条の二の三第一項_没収する» w «財産上の利益» then
    (w.«第六十三条の二の三_混和» «財産上の利益»).map
      (fun m => m.«第六十三条の二の三_混和に係る不法財産の額又は数量»)
  else none

/-- 金融商品取引法第二百九条の二第二項（読替え後）: 情を知つた第三者が混和財産を取得した場合も、前項と同様とする。
その第三者の取得した混和財産のうち没収することができる部分の額又は数量（情を知つた第三者が取得していないときは
none）。 -/
@[provision "63_2_3/2", applies "323AC0000000025:209_2/2"
    reading "混和財産（第二百条の二の規定に係る不法財産が混和したものに限る。）" "混和財産",
  term "情を知つた第三者が混和財産を取得した場合も、前項と同様とする"
    en "the same applies where a third party with knowledge has acquired commingled property"]
def «第六十三条の二の三第二項_第三者が取得した混和財産のうち没収することができる部分» (w : «第六十三条の二の三の事実»)
    («財産上の利益» : Ref «第六十三条の二の三の財産上の利益») : Option Nat :=
  match w.«第六十三条の二の三_混和» «財産上の利益» with
  | some m =>
    if m.«第六十三条の二の三_情を知つた第三者が混和財産を取得した» then
      «第六十三条の二の三第二項_混和財産のうち没収することができる部分» w «財産上の利益»
    else none
  | none => none

/-- 金融商品取引法第二百九条の三第二項（読替え後）: 地上権、抵当権その他の権利がその上に存在する財産を銀行法第六十三条
の二の三第一項の規定により没収する場合において、犯人以外の者が犯罪の前に当該権利を取得したとき、又は犯人以外の者が
犯罪の後情を知らないで当該権利を取得したときは、これを存続させるものとする。権利を存続させる。 -/
@[provision "63_2_3/2", applies "323AC0000000025:209_3/2"
    reading "第百九十八条の二第一項又は第二百条の二" "銀行法第六十三条の二の三第一項",
  term "地上権、抵当権その他の権利がその上に存在する財産を銀行法第六十三条の二の三第一項の規定により没収する場合において、犯人以外の者が犯罪の前に当該権利を取得したとき、又は犯人以外の者が犯罪の後情を知らないで当該権利を取得したときは、これを存続させるものとする"
    en "where property on which a superficies, mortgage or other right exists is forfeited under Article 63-2-3(1) of the Banking Act, the right is preserved if a person other than the offender acquired it before the crime, or acquired it after the crime without knowledge"]
def «第六十三条の二の三第二項_権利を存続させる» (w : «第六十三条の二の三の事実»)
    («財産上の利益» : Ref «第六十三条の二の三の財産上の利益») («権利» : Ref «第六十三条の二の三の権利») : Prop :=
  «第六十三条の二の三第一項_没収する» w «財産上の利益» ∧
    ¬ «第六十三条の二の二の違反があつた» w.«to第六十三条の二の二の事実»
      (w.«第六十三条の二の三_権利を取得した者» «権利») (w.«第六十三条の二の三_違反行為» «財産上の利益») ∧
    (w.«第六十三条の二の三_犯罪の前に取得した» «権利» = true ∨
      w.«第六十三条の二の三_情を知つて取得した» «権利» = false)

instance (w : «第六十三条の二の三の事実») (x : Ref «第六十三条の二の三の財産上の利益»)
    (r : Ref «第六十三条の二の三の権利») : Decidable («第六十三条の二の三第二項_権利を存続させる» w x r) := by
  unfold «第六十三条の二の三第二項_権利を存続させる»; infer_instance

/-- 第二項（金融商品取引法第二百九条の三第二項の準用）: 没収する財産の上に存在する権利のうち、存続させるもの。 -/
@[provision "63_2_3/2", applies "323AC0000000025:209_3/2", term "これを存続させる"
    en "the right is preserved (the rights preserved)"]
def «第六十三条の二の三第二項_存続させる権利» (w : «第六十三条の二の三の事実»)
    («財産上の利益» : Ref «第六十三条の二の三の財産上の利益») : List (Ref «第六十三条の二の三の権利») :=
  (w.«第六十三条の二の三_財産の上に存在する権利» «財産上の利益»).filter
    (fun r => decide («第六十三条の二の三第二項_権利を存続させる» w «財産上の利益» r))

end «銀行法»
