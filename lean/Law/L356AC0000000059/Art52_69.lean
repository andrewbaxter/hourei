import Horei
import Law.L356AC0000000059.Art2

/-! # 銀行法 第五十二条の六十九（暴力団員等の使用の禁止）

指定紛争解決機関は、暴力団員等を紛争解決等業務に従事させ、又は紛争解決等業務の補助者として使用しては
ならない。禁止であり、違反するかを判定する。

関係による符号化（`Horei.Relation`）:
* 指定紛争解決機関は第二条第二十四項の `«指定紛争解決機関»` による。本条の状況
  （`«第五十二条の六十九の事実»`）は第二条の `«紛争解決等業務の事実»` を拡張する。
* 使用される者は人（`Ref «民法».«人»`）であり、ある者が紛争解決等業務に従事させている者と、紛争解決等業務の
  補助者として使用している者は、その者についての事実（すべてを挙げる一覧）である。旧符号化では使用を
  一の記録にし、使用される者をその中に置き、紛争解決等業務以外の業務にのみ使用することを態様の一つとして
  いた。一覧に挙がらない者は本条の態様で使用されていないので、その態様は問わない。同じ者を両方の態様で
  使用することもできる。
* 「暴力団員」は暴力団員による不当な行為の防止等に関する法律（平成三年法律第七十七号）第二条第六号に規定する
  ものであり、同法は未符号化なので、一の入力を読む外部の定義（`status "external"`、PLACEHOLDER）とする。
  暴力団員であるか、暴力団員でなくなつたか（その日）、そのいずれでもないかは互いに排他的なので、その者に
  ついての一の列挙の事実で問う。
* 「暴力団員でなくなつた日から五年を経過しない」は、でなくなつた日の翌日から起算する（民法第百四十条）
  `notYetElapsedYears` により、判断の日（規定の引数）について判断する。
* 違反に対する処分（第五十二条の八十二、第五十二条の八十四）は各条で符号化される。 -/

open Horei

namespace «銀行法»

instrument "356AC0000000059" "356AC0000000059_20260812_508AC0000000064" "法律" "銀行法"

/-! ## 事実 -/

/-- 暴力団員（暴力団員による不当な行為の防止等に関する法律第二条第六号）との関係。暴力団員であるか、暴力団員で
なくなつたか（その日）。そのいずれでもない者（暴力団員であつたことがない者）は関係を持たない（`none`）。 -/
@[provision "52_69/1", term "暴力団員による不当な行為の防止等に関する法律（平成三年法律第七十七号）第二条第六号に規定する暴力団員（以下この条において「暴力団員」という。）又は暴力団員でなくなつた日" en "status as an organized crime group member or the day of ceasing to be one"]
inductive «暴力団員としての状態» where
  /-- 暴力団員である。 -/
  | «暴力団員である»
  /-- かつて暴力団員であり、その日に暴力団員でなくなつた。 -/
  | «暴力団員でなくなつた» («暴力団員でなくなつた日» : Date)
  deriving Repr, DecidableEq
attribute [provision "52_69/1", term "第二条第六号に規定する暴力団員" en "a member of an organized crime group as provided in Article 2(vi)"] «銀行法».«暴力団員としての状態».«暴力団員である»
attribute [provision "52_69/1", term "暴力団員でなくなつた" en "ceased to be an organized crime group member"] «銀行法».«暴力団員としての状態».«暴力団員でなくなつた»

/-- 第五十二条の六十九の判断に必要な、人の暴力団員との関係と、指定紛争解決機関による人の使用に関する事実。 -/
@[provision "52_69/1", situation]
structure «第五十二条の六十九の事実» extends «紛争解決等業務の事実» where
  /-- その者の暴力団員との関係（暴力団員であつたことがなければ `none`）。 -/
  «暴力団員との関係» : Ref «民法».«人» → Option «暴力団員としての状態»
  /-- その者が紛争解決等業務に従事させている者（すべてを挙げる。）。 -/
  «紛争解決等業務に従事させている者» : Ref «民法».«人» → List (Ref «民法».«人»)
  /-- その者が紛争解決等業務の補助者として使用している者（すべてを挙げる。）。 -/
  «紛争解決等業務の補助者として使用している者» : Ref «民法».«人» → List (Ref «民法».«人»)
attribute [provision "52_69/1", term "暴力団員による不当な行為の防止等に関する法律（平成三年法律第七十七号）第二条第六号に規定する暴力団員（以下この条において「暴力団員」という。）又は暴力団員でなくなつた日" en "status as an organized crime group member or the day of ceasing to be one"] «銀行法».«第五十二条の六十九の事実».«暴力団員との関係»
attribute [provision "52_69/1", term "紛争解決等業務に従事させ" en "persons engaged in dispute resolution services"] «銀行法».«第五十二条の六十九の事実».«紛争解決等業務に従事させている者»
attribute [provision "52_69/1", term "紛争解決等業務の補助者として使用" en "persons used as assistants in dispute resolution services"] «銀行法».«第五十二条の六十九の事実».«紛争解決等業務の補助者として使用している者»

/-! ## 暴力団員・暴力団員等 -/

-- PLACEHOLDER 403AC0000000077:2/6 «第五十二条の六十九_暴力団員»
/-- 暴力団員（暴力団員による不当な行為の防止等に関する法律第二条第六号に規定する暴力団員）。同法が符号化
されるまでは入力とする。 -/
@[provision "52_69/1", term "暴力団員による不当な行為の防止等に関する法律（平成三年法律第七十七号）第二条第六号に規定する暴力団員（以下この条において「暴力団員」という" en "member of an organized crime group" status "external"]
def «第五十二条の六十九_暴力団員» (w : «第五十二条の六十九の事実») (p : Ref «民法».«人») : Prop :=
  w.«暴力団員との関係» p = some .«暴力団員である»

instance (w : «第五十二条の六十九の事実») (p : Ref «民法».«人») :
    Decidable («第五十二条の六十九_暴力団員» w p) := by
  unfold «第五十二条の六十九_暴力団員»; infer_instance

/-- 暴力団員でなくなつた日（暴力団員でなくなつた者に限る。）。 -/
@[provision "52_69/1", term "暴力団員でなくなつた日" en "the day of ceasing to be an organized crime group member"]
def «第五十二条の六十九_暴力団員でなくなつた日» (w : «第五十二条の六十九の事実») (p : Ref «民法».«人») :
    Option Date :=
  match w.«暴力団員との関係» p with
  | some (.«暴力団員でなくなつた» d) => some d
  | _ => none

/-- 第一項括弧書: 「暴力団員等」とは、暴力団員又は暴力団員でなくなつた日から五年を経過しない者をいう
（判断の日について）。 -/
@[provision "52_69/1", term "暴力団員等（暴力団員による不当な行為の防止等に関する法律（平成三年法律第七十七号）第二条第六号に規定する暴力団員（以下この条において「暴力団員」という。）又は暴力団員でなくなつた日から五年を経過しない者をいう" en "organized crime group member, etc. (a member as defined in Article 2(vi) of the Act on Prevention of Unjust Acts by Organized Crime Group Members, or a person for whom five years have not passed since ceasing to be one)"]
def «暴力団員等» («判断の日» : Date) (w : «第五十二条の六十九の事実») (p : Ref «民法».«人») : Prop :=
  «第五十二条の六十九_暴力団員» w p ∨
  ∃ e ∈ («第五十二条の六十九_暴力団員でなくなつた日» w p).toList, notYetElapsedYears e 5 «判断の日»

instance (d : Date) (w : «第五十二条の六十九の事実») (p : Ref «民法».«人») :
    Decidable («暴力団員等» d w p) := by
  unfold «暴力団員等»; infer_instance

/-! ## 第一項 -/

/-- 第一項: 指定紛争解決機関は、暴力団員等を紛争解決等業務に従事させ、又は紛争解決等業務の補助者として
使用してはならない。指定紛争解決機関が暴力団員等をそのように使用している（禁止に違反する）。 -/
@[provision "52_69/1", term "指定紛争解決機関は、暴力団員等（暴力団員による不当な行為の防止等に関する法律（平成三年法律第七十七号）第二条第六号に規定する暴力団員（以下この条において「暴力団員」という。）又は暴力団員でなくなつた日から五年を経過しない者をいう。）を紛争解決等業務に従事させ、又は紛争解決等業務の補助者として使用してはならない" en "a designated dispute resolution organization must not engage organized crime group members, etc. in dispute resolution services or use them as assistants in those services"]
def «第五十二条の六十九に違反する» («判断の日» : Date) (w : «第五十二条の六十九の事実»)
    («指定紛争解決機関» : Ref «民法».«人») : Prop :=
  «銀行法».«指定紛争解決機関» w.«to紛争解決等業務の事実» «指定紛争解決機関» ∧
  ((∃ p ∈ w.«紛争解決等業務に従事させている者» «指定紛争解決機関», «暴力団員等» «判断の日» w p) ∨
    ∃ p ∈ w.«紛争解決等業務の補助者として使用している者» «指定紛争解決機関», «暴力団員等» «判断の日» w p)

instance (d : Date) (w : «第五十二条の六十九の事実») (a : Ref «民法».«人») :
    Decidable («第五十二条の六十九に違反する» d w a) := by
  unfold «第五十二条の六十九に違反する»; infer_instance

end «銀行法»
