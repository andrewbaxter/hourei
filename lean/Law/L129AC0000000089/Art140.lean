import Horei

/-! # 民法 第百四十条（期間の起算）

日、週、月又は年によって期間を定めたときは、期間の初日は、算入しない（初日不算入）。ただし、その期間が午前零時
から始まるときは、この限りでない（初日を算入する）。

* 期間は法令が定めるとおりの `Period`（「n日」「n週間」「nか月」「n年」）、初日は期間が始まる日（事由が生じた日、
  又は午前零時から始まる期間ではその始まる日）、午前零時から始まるかは事実として問う。
* `«期間の起算日»` は算入する最初の日（起算日）であり、第百四十一条・第百四十三条の末日の計算はこれから数える。
* `Horei.Date` は暦の計算（改暦ノ布告による太陽暦）だけを持ち、初日不算入の規則は本条に置く。
-/

open Horei

namespace «民法»

instrument "129AC0000000089" "129AC0000000089_20260624_508AC0000000045" "法律" "民法"

/-- 第百四十条: 日、週、月又は年によって定めた期間と、その初日に関する事実。 -/
@[provision "140/1", term "日、週、月又は年によって期間を定めた" en "a period has been fixed in days, weeks, months or years"]
structure «日、週、月又は年によって定めた期間» where
  /-- 定めた期間（日、週、月又は年による。法令の文言のとおり。）。 -/
  «期間» : Period
  /-- 期間の初日（期間が始まる日。事由が生じた日、又は午前零時から始まる期間ではその始まる日。）。 -/
  «期間の初日» : Date
  /-- その期間が午前零時から始まるか（「施行の日から」のように、日の初めから始まる期間）。 -/
  «午前零時から始まる» : Bool
  deriving Repr, DecidableEq
attribute [provision "140/1", term "期間" en "period" context "日、週、月又は年によって期間を定めた"] «民法».«日、週、月又は年によって定めた期間».«期間»
attribute [provision "140/1", term "期間の初日" en "the first day of the period"] «民法».«日、週、月又は年によって定めた期間».«期間の初日»
attribute [provision "140/1", term "その期間が午前零時から始まる" en "the period begins at midnight"] «民法».«日、週、月又は年によって定めた期間».«午前零時から始まる»

/-- 第百四十条ただし書: その期間が午前零時から始まるときは、初日不算入の限りでない（初日を算入する）。 -/
@[provision "140/1", term "ただし、その期間が午前零時から始まるときは、この限りでない" en "provided that this does not apply when the period begins at midnight"]
def «午前零時から始まる期間» (x : «日、週、月又は年によって定めた期間») : Prop :=
  x.«午前零時から始まる» = true

instance (x : «日、週、月又は年によって定めた期間») : Decidable («午前零時から始まる期間» x) := by
  unfold «午前零時から始まる期間»; infer_instance

/-- 第百四十条本文: 日、週、月又は年によって期間を定めたときは、期間の初日は、算入しない。算入する最初の日
（起算日）は初日の翌日である。ただし書により午前零時から始まる期間では初日を算入し、起算日は初日である。 -/
@[provision "140/1", term "日、週、月又は年によって期間を定めたときは、期間の初日は、算入しない" en "when a period is fixed in days, weeks, months or years, the first day of the period is not counted"]
def «期間の起算日» (x : «日、週、月又は年によって定めた期間») : Date :=
  if «午前零時から始まる期間» x then x.«期間の初日» else x.«期間の初日».addDays 1

end «民法»
