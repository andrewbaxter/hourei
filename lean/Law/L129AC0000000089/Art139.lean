import Horei

/-! # 民法 第百三十九条（期間の起算）

時間によって期間を定めたときは、その期間は、即時から起算する。時刻は日と、その日の午前零時から数えた時
（昼夜平分二十四時、改暦ノ布告（明治五年太政官布告第三百三十七号）別紙第三号）で表す。時間による期間は
即時から時間数だけ続くものとして、ある時点がその期間に属するかを定める。
-/

open Horei

namespace «民法»

instrument "129AC0000000089" "129AC0000000089_20260624_508AC0000000045" "法律" "民法"

/-- 第百三十九条: 時間によって定めた期間に関する事実。時刻は（日、その日の午前零時から数えた時）の組である。 -/
@[provision "139/1", term "時間によって期間を定めた" en "a period has been fixed in hours"]
structure «時間によって定めた期間» where
  /-- 定めた期間の時間数。 -/
  «時間数» : Nat
  /-- 期間を定めた即時（起算する時点）。その日と、その日の午前零時から数えた時（二十四時制）。 -/
  «即時» : Date × Nat
  deriving Repr, DecidableEq
attribute [provision "139/1", term "時間" en "hours"] «民法».«時間によって定めた期間».«時間数»
attribute [provision "139/1", term "即時" en "the instant"] «民法».«時間によって定めた期間».«即時»

/-- 第百三十九条: 時間によって期間を定めたときは、その期間は、即時から起算する。時点 `«時点»`（日と時）が、
即時から時間数の間の期間に属する（即時以後、即時から時間数を経過する時より前）。 -/
@[provision "139/1", term "時間によって期間を定めたときは、その期間は、即時から起算する" en "when a period is fixed in hours, it runs from the instant"]
def «時間による期間に属する» (x : «時間によって定めた期間») («時点» : Date × Nat) : Prop :=
  x.«即時».1.ordinal * 24 + x.«即時».2 ≤ «時点».1.ordinal * 24 + «時点».2 ∧
    «時点».1.ordinal * 24 + «時点».2 < x.«即時».1.ordinal * 24 + x.«即時».2 + x.«時間数»

instance (x : «時間によって定めた期間») (t : Date × Nat) : Decidable («時間による期間に属する» x t) := by
  unfold «時間による期間に属する»; infer_instance

end «民法»
