import Horei
import Law.L129AC0000000089.Persons

/-!
# 民法 第七百二十五条（親族の範囲）・第七百二十六条（親等の計算）

次に掲げる者は、親族とする: 六親等内の血族、配偶者、三親等内の姻族（第七百二十五条）。親等は、親族間の世代数を
数えて、これを定め（第七百二十六条第一項）、傍系親族の親等を定めるには、その一人又はその配偶者から同一の祖先に
さかのぼり、その祖先から他の一人に下るまでの世代数による（同条第二項）。

関係による符号化（`Horei.Relation`）:

* 二人の者の間の直系の世代数（一方が他方の直系尊属であるときの、その間の世代数。実親子及び養親子による。）、
  二人の者に同一の祖先がある場合のその祖先、及びその者の配偶者を事実として問う（`«第七百二十六条の事実»`）。
  血族であるか（自然血族・法定血族）はこれらの事実に含まれ、別に問わない。
* 血族の親等は、直系ではその世代数、傍系では同一の祖先を経る世代数の和（同一の祖先が複数あるときは最も近い
  祖先によるものとして最小をとる。）。姻族の親等は、一方の配偶者と他方との血族の親等（直系は第一項、傍系は
  第二項の「その配偶者から」による。）。
* `«親族の別»` は銀行法施行令第一条が用いる区分（親等のある親族とその親等、又は配偶者）であり、
  `«親族の別を定める»` が第七百二十五条によりこれを定める。
-/

open Horei

namespace «民法»

instrument "129AC0000000089" "129AC0000000089_20260624_508AC0000000045" "法律" "民法"

/-! ## 事実 -/

/-- 第七百二十六条の親等の計算に必要な、人の間の世代と配偶者に関する事実。 -/
@[provision "726", situation]
structure «第七百二十六条の事実» where
  /-- 第一項: 一方の者が他方の者の直系尊属であるときの、その間の世代数（親子は一、祖父母と孫は二。実親子及び
  養親子による。）。直系の関係にないとき（同一人を含む。）は `none`。 -/
  «直系の世代数» : («一人» : Ref «人») → («他の一人» : Ref «人») → Option Nat
  /-- 第二項: 二人の者に共通する祖先（同一の祖先）。ないときは空。 -/
  «同一の祖先» : («一人» : Ref «人») → («他の一人» : Ref «人») → List (Ref «人»)
  /-- 第二項: その者の配偶者。ないときは `none`。 -/
  «配偶者» : Ref «人» → Option (Ref «人»)
attribute [provision "726/1", term "世代数" en "number of generations"] «民法».«第七百二十六条の事実».«直系の世代数»
attribute [provision "726/2", term "同一の祖先" en "common ancestor"] «民法».«第七百二十六条の事実».«同一の祖先»
attribute [provision "726/2", term "その配偶者" en "that person's spouse"] «民法».«第七百二十六条の事実».«配偶者»

/-! ## 第七百二十六条 -/

/-- 第二項: 傍系血族の親等。その一人から同一の祖先にさかのぼり、その祖先から他の一人に下るまでの世代数（同一の祖先が
複数あるときは最小）。同一の祖先がないとき（傍系血族でないとき）は `none`。 -/
@[provision "726/2", term "傍系親族の親等を定めるには、その一人又はその配偶者から同一の祖先にさかのぼり、その祖先から他の一人に下るまでの世代数による" en "the degree of kinship between collateral relatives is the number of generations from one of them or that person's spouse up to the common ancestor and down from that ancestor to the other"]
def «傍系血族の親等» (w : «第七百二十六条の事実») («一人» «他の一人» : Ref «人») : Option Nat :=
  ((w.«同一の祖先» «一人» «他の一人»).filterMap fun «祖先» =>
    (w.«直系の世代数» «祖先» «一人»).bind fun i =>
      (w.«直系の世代数» «祖先» «他の一人»).map fun j => i + j).min?

/-- 第一項: 親等は、親族間の世代数を数えて、これを定める。血族の親等: 直系ではその間の世代数、傍系では第二項による。
血族でないときは `none`。 -/
@[provision "726/1", term "親等は、親族間の世代数を数えて、これを定める" en "the degree of kinship is determined by counting the number of generations between the relatives"]
def «血族の親等» (w : «第七百二十六条の事実») («一人» «他の一人» : Ref «人») : Option Nat :=
  match w.«直系の世代数» «一人» «他の一人», w.«直系の世代数» «他の一人» «一人» with
  | some n, _ => some n
  | none, some n => some n
  | none, none => «傍系血族の親等» w «一人» «他の一人»

/-- 第二項: 姻族の親等。その一人の配偶者から他の一人までの血族の親等（直系は第一項、傍系は第二項の「その配偶者から」
による。）。いずれの側の配偶者からも定まらないとき（姻族でないとき）は `none`。 -/
@[provision "726/2", term "その配偶者から同一の祖先にさかのぼり、その祖先から他の一人に下るまでの世代数" en "the number of generations from that person's spouse up to the common ancestor and down from that ancestor to the other"]
def «姻族の親等» (w : «第七百二十六条の事実») («一人» «他の一人» : Ref «人») : Option Nat :=
  match (w.«配偶者» «一人»).bind fun s => «血族の親等» w s «他の一人» with
  | some n => some n
  | none => (w.«配偶者» «他の一人»).bind fun s => «血族の親等» w «一人» s

/-! ## 第七百二十五条 -/

/-- 第一号: 六親等内の血族である。 -/
@[provision "725/1/1", term "六親等内の血族" en "relative by blood within the sixth degree"]
def «六親等内の血族» (w : «第七百二十六条の事実») («一人» «他の一人» : Ref «人») : Prop :=
  match «血族の親等» w «一人» «他の一人» with
  | some n => n ≤ 6
  | none => False

instance (w : «第七百二十六条の事実») (a b : Ref «人») : Decidable («六親等内の血族» w a b) := by
  unfold «六親等内の血族»; split <;> infer_instance

/-- 第三号: 三親等内の姻族である。 -/
@[provision "725/1/3", term "三親等内の姻族" en "relative by affinity within the third degree"]
def «三親等内の姻族» (w : «第七百二十六条の事実») («一人» «他の一人» : Ref «人») : Prop :=
  match «姻族の親等» w «一人» «他の一人» with
  | some n => n ≤ 3
  | none => False

instance (w : «第七百二十六条の事実») (a b : Ref «人») : Decidable («三親等内の姻族» w a b) := by
  unfold «三親等内の姻族»; split <;> infer_instance

/-- 第七百二十五条の親族の別（親等のある親族とその親等、又は配偶者）。 -/
@[provision "725/1", term "親族" en "relative"]
inductive «親族の別» where
  /-- 親等のある親族（血族又は姻族）であり、その親等（第七百二十六条）が引数である。 -/
  | «親等のある親族» («親等» : Nat)
  /-- 配偶者（第七百二十五条第二号）。親等を持たない。 -/
  | «配偶者»
  deriving Repr, DecidableEq
attribute [provision "726/1", term "親等" en "degree of kinship"] «民法».«親族の別».«親等のある親族»
attribute [provision "725/1/2", term "配偶者" en "spouse"] «民法».«親族の別».«配偶者»

/-- 第七百二十五条: 次に掲げる者は、親族とする。二人の者の間の親族の別: 配偶者であれば配偶者、六親等内の血族で
あればその親等、三親等内の姻族であればその親等の親等のある親族、いずれでもなければ親族でない（`none`）。 -/
@[provision "725/1", term "次に掲げる者は、親族とする" en "the following persons are relatives"]
def «親族の別を定める» (w : «第七百二十六条の事実») («一人» «他の一人» : Ref «人») : Option «親族の別» :=
  if w.«配偶者» «一人» = some «他の一人» then some .«配偶者»
  else if «六親等内の血族» w «一人» «他の一人» then
    («血族の親等» w «一人» «他の一人»).map fun n => .«親等のある親族» n
  else if «三親等内の姻族» w «一人» «他の一人» then
    («姻族の親等» w «一人» «他の一人»).map fun n => .«親等のある親族» n
  else none

end «民法»
