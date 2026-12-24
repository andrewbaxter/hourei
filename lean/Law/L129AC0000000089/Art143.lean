import Horei
import Law.L129AC0000000089.Art140

/-! # 民法 第百四十三条（暦による期間の計算）

週、月又は年によって期間を定めたときは、その期間は、暦に従って計算する（第一項）。週、月又は年の初めから期間を
起算しないときは、その期間は、最後の週、月又は年においてその起算日に応当する日の前日に満了する。ただし、月又は
年によって期間を定めた場合において、最後の月に応当する日がないときは、その月の末日に満了する（第二項）。

* 起算日は第百四十条の `«期間の起算日»`。応当日は、週では起算日の七日×週数後の日、月・年では起算日の月数（年数×十二）
  後の月の同じ日であり、その月にその日がなければ応当日はない。
* 週、月又は年の初めから起算するときも、暦に従つた計算の結果（最後の週、月又は年の末日）は応当日の前日に一致する
  ので、`«暦による期間の末日»` は起算日を問わず同じ式で定める。
* 日による期間には本条の適用がなく、`«暦による期間の末日»` は `none`（第百四十一条が日数により末日を定める。）。
* `Horei.Date.addDays`・`addMonths`・`daysInMonth` は暦（改暦ノ布告による太陽暦）の計算だけをし、応当日・月の末日の
  規則は本条に置く。
-/

open Horei

namespace «民法»

instrument "129AC0000000089" "129AC0000000089_20260624_508AC0000000045" "法律" "民法"

/-- 第一項: 週、月又は年によって期間を定めた（日によって定めた期間でない。）。 -/
@[provision "143/1", term "週、月又は年によって期間を定めた" en "a period has been fixed in weeks, months or years"]
def «週、月又は年によって定めた期間» (x : «日、週、月又は年によって定めた期間») : Prop :=
  match x.«期間» with
  | .days _ => False
  | .weeks _ => True
  | .months _ => True
  | .years _ => True

instance (x : «日、週、月又は年によって定めた期間») : Decidable («週、月又は年によって定めた期間» x) := by
  unfold «週、月又は年によって定めた期間»; split <;> infer_instance

/-- 第二項本文: 最後の週、月又は年においてその起算日に応当する日。週では起算日の七日×週数後の日、月では起算日の
月数後の月の同じ日、年では起算日の年数後の年の同じ月日。その月にその日がない（三十一日、閏年の二月二十九日）とき
は応当する日がなく `none`。日による期間には応当する日がない。 -/
@[provision "143/2", term "最後の週、月又は年においてその起算日に応当する日" en "the day in the last week, month or year corresponding to the first counted day"]
def «起算日に応当する日» (x : «日、週、月又は年によって定めた期間») : Option Date :=
  let s := «期間の起算日» x
  match x.«期間» with
  | .days _ => none
  | .weeks n => some (s.addDays (7 * n))
  | .months n =>
    let t := s.addMonths n
    if s.day ≤ Date.daysInMonth t.year t.month then some t else none
  | .years n =>
    let t := s.addMonths (12 * n)
    if s.day ≤ Date.daysInMonth t.year t.month then some t else none

/-- 第二項ただし書: 月又は年によって期間を定めた場合において、最後の月に応当する日がない。 -/
@[provision "143/2", term "月又は年によって期間を定めた場合において、最後の月に応当する日がない" en "the period is fixed in months or years and the last month has no corresponding day"]
def «最後の月に応当する日がない» (x : «日、週、月又は年によって定めた期間») : Prop :=
  match x.«期間» with
  | .months _ => «起算日に応当する日» x = none
  | .years _ => «起算日に応当する日» x = none
  | .days _ => False
  | .weeks _ => False

instance (x : «日、週、月又は年によって定めた期間») : Decidable («最後の月に応当する日がない» x) := by
  unfold «最後の月に応当する日がない»; split <;> infer_instance

/-- 第二項ただし書: その月（最後の月）の末日。起算日の月数（年では年数×十二）後の月の末日。 -/
@[provision "143/2", term "その月の末日" en "the last day of that month"]
def «最後の月の末日» (x : «日、週、月又は年によって定めた期間») : Date :=
  let «月数» := match x.«期間» with
    | .months n => n
    | .years n => 12 * n
    | .days _ => 0
    | .weeks _ => 0
  let t := («期間の起算日» x).addMonths «月数»
  { year := t.year, month := t.month, day := Date.daysInMonth t.year t.month }

/-- 第二項ただし書: 月又は年によって期間を定めた場合において、最後の月に応当する日がないときは、その月の末日に
満了する。応当する日があるとき（及び週・日による期間）は `none`。 -/
@[provision "143/2", term "ただし、月又は年によって期間を定めた場合において、最後の月に応当する日がないときは、その月の末日に満了する" en "provided that when the period is fixed in months or years and the last month has no corresponding day, it expires on the last day of that month"]
def «応当する日がないときの満了日» (x : «日、週、月又は年によって定めた期間») : Option Date :=
  if «最後の月に応当する日がない» x then some («最後の月の末日» x) else none

/-- 第二項本文: 週、月又は年の初めから期間を起算しないときは、その期間は、最後の週、月又は年においてその起算日に
応当する日の前日に満了する。応当する日がないときは `none`（ただし書による。）。 -/
@[provision "143/2", term "週、月又は年の初めから期間を起算しないときは、その期間は、最後の週、月又は年においてその起算日に応当する日の前日に満了する" en "when a period is not counted from the beginning of a week, month or year, it expires on the day before the day in the last week, month or year corresponding to the first counted day"]
def «応当する日の前日» (x : «日、週、月又は年によって定めた期間») : Option Date :=
  («起算日に応当する日» x).map (fun d => d.subDays 1)

/-- 第一項: 週、月又は年によって期間を定めたときは、その期間は、暦に従って計算する。その末日は、第二項により
起算日に応当する日の前日、応当する日がないときはその月の末日。日によって定めた期間には適用がなく `none`。 -/
@[provision "143/1", term "週、月又は年によって期間を定めたときは、その期間は、暦に従って計算する" en "when a period is fixed in weeks, months or years, it is computed by the calendar"]
def «暦による期間の末日» (x : «日、週、月又は年によって定めた期間») : Option Date :=
  if «週、月又は年によって定めた期間» x then
    match «応当する日の前日» x with
    | some d => some d
    | none => «応当する日がないときの満了日» x
  else none

end «民法»
