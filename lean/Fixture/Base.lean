import Horei

/-!
# Fixture: a made-up statute with a history

Not law. A small statute, two dated amendments, three bills and tests, so the
amendment machinery (`Horei.History`) is exercised without waiting for a real
amendment to be encoded. Built with the corpus, exported to its own file, and
never part of `corpus.json`.
-/

open Horei

instrument "FIXTURE0001" "20200401_000000000000000" "法律" "試験法"

namespace «試験法»

@[provision "1"]
structure «受験者» where
  «年齢» : Nat
  «欠格» : Bool
  deriving DecidableEq, Repr

@[provision "2/1/1"]
def «年齢要件» (x : «受験者») : Prop := 18 ≤ x.«年齢»

instance (x : «受験者») : Decidable («年齢要件» x) := by unfold «年齢要件»; infer_instance

@[provision "2/1/2"]
def «欠格でない» (x : «受験者») : Prop := x.«欠格» = false

instance (x : «受験者») : Decidable («欠格でない» x) := by unfold «欠格でない»; infer_instance

@[provision "2"]
def «受験資格» (x : «受験者») : Prop := «年齢要件» x ∧ «欠格でない» x

instance (x : «受験者») : Decidable («受験資格» x) := by unfold «受験資格»; infer_instance

@[provision "3"]
def «合格» (x : «受験者») («点» : Nat) : Prop := «受験資格» x ∧ 60 ≤ «点»

instance (x : «受験者») («点» : Nat) : Decidable («合格» x «点») := by unfold «合格»; infer_instance

@[provision "3/2"]
def «受験料» (x : «受験者») : Option Nat :=
  if «年齢要件» x then some (1000 + x.«年齢» * 10) else none

@[provision "3/2/1"]
def «算術例» (a b : Nat) : Nat := (a + b) * (a - b) / 3 % 5

@[provision "3/2/2"]
def «ゼロ除算例» (a : Nat) : Nat := a / 0 + a % 0

@[provision "3/2/3"]
def «料金又はゼロ» (x : «受験者») : Nat := («受験料» x).getD 0

@[provision "3/2/4"]
def «半額の受験料» (x : «受験者») : Option Nat := («受験料» x).map fun fee => fee / 2

@[provision "3/2/5"]
def «合計年齢» (xs : List «受験者») : Nat := (xs.map fun x => x.«年齢»).sum

@[provision "3/2/6"]
def «成年の合計年齢» (xs : List «受験者») : Nat :=
  ((xs.filter fun x => 18 ≤ x.«年齢»).map fun x => x.«年齢»).sum

@[provision "3/2/7"]
def «年齢の畳み込み» (xs : List «受験者») : Nat :=
  xs.foldl (fun total x => total + x.«年齢») 0

@[provision "3/3"]
def «三十日以内» («基準日» «対象日» : Date) : Prop :=
  withinDaysBefore «基準日» 30 «対象日»

instance («基準日» «対象日» : Date) : Decidable («三十日以内» «基準日» «対象日») := by
  unfold «三十日以内»; infer_instance

@[provision "4/1"]
def «大きな額» (x : Nat) : Nat := (x + 18446744073709551616) * 100000000000000000000

@[provision "4/2"]
def «整数商» (a b : Int) : Int := a / b

@[provision "4/3"]
def «整数剰余» (a b : Int) : Int := a % b

@[provision "4/4"]
def «整数の絶対値» (a : Int) : Nat := a.natAbs

@[provision "4/5"]
def «議決権保有割合» («保有数» «総数» : Nat) : Rat :=
  («保有数» : Rat) / («総数» : Rat)

@[provision "4/6"]
def «百分の五を超える» (ratio : Rat) : Prop := 0.05 < ratio

instance (ratio : Rat) : Decidable («百分の五を超える» ratio) := by
  unfold «百分の五を超える»; infer_instance

@[provision "4/7"]
def «小数計算» (x : Rat) : Rat := 0.05 * x + (1 : Rat) / 3

@[provision "4/8"]
def «切り捨て» (x : Rat) : Int := x.floor

@[provision "4/9"]
def «切り上げ» (x : Rat) : Int := x.ceil

private def «税込み補助» (amount : Nat) : Rat := (amount : Rat) * 1.1

@[provision "4/10"]
def «税込み» (amount : Nat) : Rat := «税込み補助» amount

@[provision "5"]
inductive «支払い» where
  | «現金» («金額» : Nat)
  | «分割» («金額» : Nat) («回数» : Nat)
  | «非課税»
  deriving DecidableEq, Repr

@[provision "5/1"]
def «支払総額» (x : «支払い») : Option Nat :=
  match x with
  | «支払い».«現金» amount => some amount
  | «支払い».«分割» amount count => some (amount * count)
  | «支払い».«非課税» => none

@[provision "5/2"]
def «料金二倍» (x : Option Nat) : Nat :=
  match x with
  | some fee => fee * 2
  | none => 0

@[provision "5/3"]
def «先頭を付ける» (x : Nat) (xs : List Nat) : List Nat := x :: xs

@[provision "5/4"]
def «先頭» (xs : List Nat) : Option Nat :=
  match xs with
  | [] => none
  | x :: _ => some x

@[provision "5/5"]
def «整数の合計» (xs : List Int) : Int := xs.sum

@[provision "5/6"]
def «有理数の合計» (xs : List Rat) : Rat := xs.sum

@[provision "5/7"]
def «現金でなければゼロ» (x : «支払い») : Nat :=
  match x with
  | «支払い».«現金» amount => amount
  | _ => 0

@[provision "5/8"]
def «支払条件» (x : «支払い») (adult : Bool) : Nat :=
  match x, adult with
  | «支払い».«現金» amount, true => amount
  | «支払い».«分割» amount _, _ => amount
  | _, false => 0
  | _, true => 1

@[provision "5/9"]
def «入れ子の料金» (x : Option (Option Nat)) : Nat :=
  match x with
  | some (some fee) => fee
  | _ => 0

@[provision "5/10"]
def «数値の場合分け» (x : Nat) : Nat :=
  match x with
  | 0 => 10
  | 1 => 11
  | _ => x

@[provision "6/1"]
def «階乗» : Nat → Nat
  | 0 => 1
  | n + 1 => (n + 1) * «階乗» n

mutual
  @[provision "6/2"]
  def «偶数» : Nat → Bool
    | 0 => true
    | n + 1 => «奇数» n

  @[provision "6/3"]
  def «奇数» : Nat → Bool
    | 0 => false
    | n + 1 => «偶数» n
end

@[provision "6/4"]
def «再帰合計» : List Nat → Nat
  | [] => 0
  | x :: xs => x + «再帰合計» xs

@[provision "6/5"]
def «存在する料金の合計» : List (Option Nat) → Nat
  | [] => 0
  | some x :: xs => x + «存在する料金の合計» xs
  | none :: xs => «存在する料金の合計» xs

@[provision "7"]
inductive «区分» where
  | «甲»
  | «乙»
  | «丙»
  deriving DecidableEq, Repr

@[provision "7/1"]
def «甲又は乙» (x : «区分») : Prop := x ∈ [«区分».«甲», «区分».«乙»]

instance (x : «区分») : Decidable («甲又は乙» x) := by unfold «甲又は乙»; infer_instance

@[provision "7/2"]
def «甲を含む» (xs : List «区分») : Prop := «区分».«甲» ∈ xs

instance (xs : List «区分») : Decidable («甲を含む» xs) := by unfold «甲を含む»; infer_instance

@[provision "7/3"]
def «甲である» (x : «区分») : Bool := x == «区分».«甲»

@[provision "7/4"]
def «いずれかが十八以上» (xs : List Nat) : Bool := xs.any fun n => 18 ≤ n

@[provision "7/5"]
def «全てが十八以上» (xs : List Nat) : Bool := xs.all (18 ≤ ·)

@[provision "7/6"]
def «乙を含む» (xs : List «区分») : Bool := xs.contains «区分».«乙»

@[provision "7/7"]
def «十八以上の数» (xs : List Nat) : Nat := xs.countP (18 ≤ ·)

@[provision "7/8"]
def «乙の数» (xs : List «区分») : Nat := xs.count «区分».«乙»

@[provision "7/9"]
def «最初の十八以上» (xs : List Nat) : Option Nat := xs.find? (18 ≤ ·)

@[provision "7/10"]
def «最大» (xs : List Nat) : Option Nat := xs.max?

@[provision "7/11"]
def «最小» (xs : List Int) : Option Int := xs.min?

@[provision "7/12"]
def «連結» (xs ys : List Nat) : List Nat := xs ++ ys

@[provision "7/13"]
def «二番目» (xs : List Nat) : Option Nat := xs[1]?

@[provision "7/14"]
def «値がある» (x : Option Nat) : Bool := x.isSome

@[provision "7/21"]
def «値がない» (x : Option Nat) : Bool := x.isNone

@[provision "7/15"]
def «値が十八以上» (x : Option Nat) : Bool := x.any (18 ≤ ·)

@[provision "7/16"]
def «値が無いか十八以上» (x : Option Nat) : Bool := x.all (18 ≤ ·)

@[provision "7/17"]
def «年齢がある» (xs : List «受験者») : Prop := ∃ x ∈ xs, x.«年齢» ∈ [18, 19]

instance (xs : List «受験者») : Decidable («年齢がある» xs) := by unfold «年齢がある»; infer_instance

@[provision "7/18"]
def «一を引く» (n : Nat) : Nat := if _h : 0 < n then n - 1 else 0

@[provision "7/19"]
def «成年の受験者» (xs : List «受験者») : List «受験者» := xs.filter («年齢要件» ·)

@[provision "7/20"]
def «空でない» (xs : List Nat) : Bool := !xs.isEmpty && xs != []

@[provision "8/1"]
def «日後» (d : Date) (n : Nat) : Date := d.addDays n

@[provision "8/2"]
def «日前» (d : Date) (n : Nat) : Date := d.subDays n

@[provision "8/3"]
def «月後» (d : Date) (n : Nat) : Date := d.addMonths n

@[provision "8/4"]
def «年後» (d : Date) (n : Nat) : Date := d.addYears n

@[provision "8/5"]
def «有効な日» (d : Date) : Bool := d.valid

@[provision "8/6"]
def «曜日» (d : Date) : Nat := d.weekday

@[provision "8/7"]
def «期間の末日» («事実の日» : Date) («期間» : Period) : Date := Period.lastDay «事実の日» «期間»

@[provision "8/8"]
def «午前零時からの期間の末日» («起算日» : Date) («期間» : Period) : Date := Period.endFrom «起算日» «期間»

@[provision "8/9"]
def «期間内» («事実の日» : Date) («期間» : Period) («基準日» : Date) : Prop :=
  withinPeriod «事実の日» «期間» «基準日»

instance («事実の日» : Date) («期間» : Period) («基準日» : Date) :
    Decidable («期間内» «事実の日» «期間» «基準日») := by unfold «期間内»; infer_instance

@[provision "8/10"]
def «五年を経過しない» («事実の日» «基準日» : Date) : Prop := notYetElapsedYears «事実の日» 5 «基準日»

instance («事実の日» «基準日» : Date) : Decidable («五年を経過しない» «事実の日» «基準日») := by
  unfold «五年を経過しない»; infer_instance

@[provision "8/11"]
def «休日明け» (d : Date) («休日» : List Date) : Date := d.rollForward «休日» true

@[provision "8/12"]
def «通日から» (n : Nat) : Date := Date.ofOrdinal n

@[provision "8/13"]
def «通日» (d : Date) : Nat := d.ordinal

@[provision "8/14"]
def «月の日数» (y m : Nat) : Nat := Date.daysInMonth y m

@[provision "9"]
structure «届出の事実» where
  /-- 変更があった日。変更がなければ none。 -/
  «変更の日» : Option Date
  /-- 届け出た日。未届なら none。 -/
  «届出日» : Option Date
  /-- 遅滞なく届け出たか（不確定概念）。 -/
  «遅滞なく届け出た» : Bool
  deriving DecidableEq, Repr

@[provision "9/1"]
def «三十日以内の届出義務» (x : «届出の事実») : Option Deadline :=
  x.«変更の日».map fun d => Deadline.within d (.days 30)

@[provision "9/2"]
def «届出義務を履行した» (x : «届出の事実») : Prop :=
  ∀ dl ∈ («三十日以内の届出義務» x).toList,
    ∃ f ∈ x.«届出日».toList, dl.metBy f x.«遅滞なく届け出た» = true

instance (x : «届出の事実») : Decidable («届出義務を履行した» x) := by
  unfold «届出義務を履行した»; infer_instance

@[provision "9/3"]
def «遅滞なく届け出る義務» (x : «届出の事実») : Option Deadline :=
  if x.«変更の日».isSome then some .withoutDelay else none

@[provision "9/4"]
def «遅滞なき届出を履行した» (x : «届出の事実») : Prop :=
  ∀ dl ∈ («遅滞なく届け出る義務» x).toList,
    ∃ f ∈ x.«届出日».toList, dl.metBy f x.«遅滞なく届け出た» = true

instance (x : «届出の事実») : Decidable («遅滞なき届出を履行した» x) := by
  unfold «遅滞なき届出を履行した»; infer_instance

@[provision "9/5"]
def «罰則» («違反» : Bool) : Option Sanction :=
  if «違反» then some (.criminal (some 36) (some 3000000) true) else none

@[provision "9/6"]
def «過料» : Sanction := .administrativeFine 100000

@[provision "9/7"]
def «業務停止の上限» : Period := .months 6

/-- 第十条: 第二条第一項第一号の規定は、再受験者について準用する。この場合において、
同号中「十八歳」とあるのは「二十歳」と読み替えるものとする。 -/
@[provision "10", applies "2/1/1" reading "十八歳" "二十歳"]
def «再受験者の年齢要件» (x : «受験者») : Prop := 20 ≤ x.«年齢»

instance (x : «受験者») : Decidable («再受験者の年齢要件» x) := by
  unfold «再受験者の年齢要件»; infer_instance

/-- The parameter shares its name with `Deadline.metBy`'s match field: the
inlined match must not capture it. -/
@[provision "9/8"]
def «期限内» (last : Date) (d : Deadline) : Bool := d.metBy last false

/-! Provision 11: parameterized types, more patterns, bounded quantifiers,
recursive library helpers, closures. -/

@[provision "11"]
structure «組» (α β : Type) where
  «左» : α
  «右» : β
  deriving DecidableEq, Repr

@[provision "11"]
inductive «木» (α : Type) where
  | «葉»
  | «節» («左» : «木» α) («値» : α) («右» : «木» α)
  deriving Repr

/-- A structure with an invariant: the proof field is erased from the IR. -/
@[provision "11"]
structure «正の数» where
  «値» : Nat
  «正» : 0 < «値»

/-- An indexed family: the index is erased from the IR. -/
@[provision "11"]
inductive «長さ付き» : Nat → Type where
  | «空» : «長さ付き» 0
  | «追加» {n : Nat} («値» : Nat) («残り» : «長さ付き» n) : «長さ付き» (n + 1)

@[provision "11/1"]
structure «申請» where
  «件数» : Nat
  «期限» : Option Nat
  «種別» : «区分»
  «点数» : List Nat
  «対» : Nat × Date
  «組» : «組» Nat Bool
  «木» : «木» Nat

@[provision "11/2"]
def «組の左» (x : «申請») : Nat := x.«組».«左»

@[provision "11/2"]
def «木の根» (t : «木» Nat) : Option Nat :=
  match t with
  | .«葉» => none
  | .«節» _ v _ => some v

@[provision "11/2"]
def «木の合計» : «木» Nat → Nat
  | .«葉» => 0
  | .«節» l v r => «木の合計» l + v + «木の合計» r

@[provision "11/2"]
def «申請の木の合計» (x : «申請») : Nat := «木の合計» x.«木»

@[provision "11/2"]
def «正の数の値» (p : «正の数») : Nat := p.«値» + 1

@[provision "11/2"]
def «長さ付きの先頭» (n : Nat) (xs : «長さ付き» n) : Nat :=
  match xs with
  | .«空» => 0
  | .«追加» v _ => v

@[provision "11/3"]
def «対の和» (x : «申請») : Nat :=
  match x.«対» with
  | (a, d) => a + d.day

@[provision "11/3"]
def «日付の年» (d : Date) : Nat :=
  match d with
  | ⟨y, _, _⟩ => y

@[provision "11/3"]
def «構造の件数» (x : «申請») : Nat :=
  match x with
  | ⟨n, _, _, _, _, _, _⟩ => n

@[provision "11/3"]
def «期限の別名» (x : «申請») : Nat :=
  match x.«期限» with
  | s@(some v) => v + s.getD 0
  | none => 0

@[provision "11/3"]
def «期限の等式» (x : «申請») : Nat :=
  match h : x.«期限» with
  | some v => have _ := h; v
  | none => x.«件数»

@[provision "11/3"]
def «一つ前» (n : Nat) : Nat :=
  match n with
  | 0 => 0
  | k + 1 => k

/-- A proof discriminant: the motive depends on `n`, the proof is erased. -/
@[provision "11/3"]
def «正の数の前» (n : Nat) (h : 0 < n) : Nat :=
  match n, h with
  | k + 1, _ => k

/-- A match whose arms are functions, applied to a further argument. -/
@[provision "11/3"]
def «場合分けの適用» (n m : Nat) : Nat :=
  (match n with
   | 0 => fun k => k
   | _ => fun k => k + 1) m

/-- Overlapping patterns: the first matching arm wins. -/
@[provision "11/3"]
def «重なる場合» (a b : Nat) : Nat :=
  match a, b with
  | 0, _ => 1
  | _, 0 => 2
  | _, _ => 3

@[provision "11/4"]
def «期限は三十日以内» (x : «申請») : Prop := ∀ v, x.«期限» = some v → v ≤ 30

instance (x : «申請») : Decidable («期限は三十日以内» x) := by
  unfold «期限は三十日以内»; infer_instance

@[provision "11/4"]
def «期限が長い» (x : «申請») : Prop := ∃ v, x.«期限» = some v ∧ 30 < v

instance (x : «申請») : Decidable («期限が長い» x) := by
  unfold «期限が長い»; infer_instance

@[provision "11/4"]
def «番号が揃う» (x : «申請») : Prop := ∀ i < x.«件数», i ∈ x.«点数»

instance (x : «申請») : Decidable («番号が揃う» x) := by
  unfold «番号が揃う»; infer_instance

@[provision "11/4"]
def «番号がある» (x : «申請») : Prop := ∃ i, i ≤ x.«件数» ∧ i ∈ x.«点数»

instance (x : «申請») : Decidable («番号がある» x) := by
  unfold «番号がある»; infer_instance

@[provision "11/4"]
def «他の区分は甲» (x : «申請») : Prop := ∀ k : «区分», k ≠ x.«種別» → k = .«甲»

/-- Core Lean has no `Fintype`: decide over the listed constructors. -/
instance (x : «申請») : Decidable («他の区分は甲» x) :=
  decidable_of_iff (∀ k ∈ [«区分».«甲», .«乙», .«丙»], k ≠ x.«種別» → k = .«甲») (by
    unfold «他の区分は甲»
    exact ⟨fun h k => h k (by cases k <;> simp), fun h k _ => h k⟩)

@[provision "11/4"]
def «丙以外の区分» (x : «申請») : Prop := ∃ k : «区分», k = x.«種別» ∧ k ≠ .«丙»

instance (x : «申請») : Decidable («丙以外の区分» x) :=
  decidable_of_iff (∃ k ∈ [«区分».«甲», .«乙», .«丙»], k = x.«種別» ∧ k ≠ .«丙») (by
    unfold «丙以外の区分»
    exact ⟨fun ⟨k, _, h⟩ => ⟨k, h⟩, fun ⟨k, h⟩ => ⟨k, by cases k <;> simp, h⟩⟩)

@[provision "11/4"]
def «先頭が五十以上» (x : «申請») : Prop := ∀ h : 0 < x.«点数».length, 50 ≤ x.«点数»[0]'h

instance (x : «申請») : Decidable («先頭が五十以上» x) := by
  unfold «先頭が五十以上»; infer_instance

@[provision "11/4"]
def «全ての番号の点» (x : «申請») : Prop := ∀ i, (h : i < x.«点数».length) → x.«点数»[i]'h ≤ 100

instance (x : «申請») : Decidable («全ての番号の点» x) := by
  unfold «全ての番号の点»; infer_instance

@[provision "11/4"]
def «件数が正で三がある» (x : «申請») : Prop := ∃ _ : 0 < x.«件数», 3 ∈ x.«点数»

instance (x : «申請») : Decidable («件数が正で三がある» x) := by
  unfold «件数が正で三がある»; infer_instance

@[provision "11/5"]
def «逆順» (x : «申請») : List Nat := x.«点数».reverse

@[provision "11/5"]
def «上位二つ» (x : «申請») : List Nat := (x.«点数».mergeSort fun a b => b ≤ a).take 2

@[provision "11/5"]
def «三つ目以降» (x : «申請») : List Nat := x.«点数».drop 2

@[provision "11/5"]
def «重複除去» (x : «申請») : List Nat := x.«点数».eraseDups

@[provision "11/5"]
def «番号付け» (x : «申請») : List (Nat × Nat) := (List.range x.«点数».length).zip x.«点数»

@[provision "11/5"]
def «右畳み込み» (x : «申請») : Nat := x.«点数».foldr (fun a b => a + 2 * b + x.«件数») 0

@[provision "11/5"]
def «対応表» (x : «申請») : Option Nat := [(1, 100), (2, 200)].lookup x.«件数»

@[provision "11/5"]
def «繰り返し» (x : «申請») : List Nat := List.replicate x.«件数» 7

@[provision "11/5"]
def «合格点の超過分» (x : «申請») : List Nat :=
  x.«点数».filterMap fun v => if 60 ≤ v then some (v - 60) else none

@[provision "11/5"]
def «二重化» (x : «申請») : List Nat := x.«点数».flatMap fun v => [v, v + 1]

@[provision "11/5"]
def «先頭の不合格» (x : «申請») : List Nat := x.«点数».takeWhile (· < 60)

@[provision "11/5"]
def «最後の点» (x : «申請») : Option Nat := x.«点数».getLast?

@[provision "11/5"]
def «範囲和» (x : «申請») : Nat := (List.range' 1 x.«件数»).sum

/-- An uncited recursive helper. -/
def «合格を数える» : List Nat → Nat
  | [] => 0
  | v :: vs => (if 60 ≤ v then 1 else 0) + «合格を数える» vs

@[provision "11/5"]
def «合格数» (x : «申請») : Nat := «合格を数える» x.«点数»

/-- Recursion far deeper than any rule's nesting. -/
def «深い和» : Nat → Nat
  | 0 => 0
  | n + 1 => n + 1 + «深い和» n

@[provision "11/5"]
def «深い再帰» (n : Nat) : Nat := «深い和» n

@[provision "11/6"]
def «二度適用» (f : Nat → Nat) (n : Nat) : Nat := f (f n)

@[provision "11/6"]
def «件数を足す» (x : «申請») (v : Nat) : Nat := v + x.«件数»

@[provision "11/6"]
def «閉包の適用» (x : «申請») : Nat := «二度適用» (fun v => 2 * v + x.«件数») 3

@[provision "11/6"]
def «部分適用» (x : «申請») : Nat := «二度適用» («件数を足す» x) 1

/-- An uncited recursive helper used at the caller's type variable. -/
def «後ろから» {α : Type} : List α → List α → List α
  | [], acc => acc
  | x :: xs, acc => «後ろから» xs (x :: acc)

@[provision "11/6"]
def «逆順の汎用» {α : Type} (xs : List α) : List α := «後ろから» xs []

@[provision "11/6"]
def «点数を逆順に» (x : «申請») : List Nat := «逆順の汎用» x.«点数»

@[provision "11/6"]
def «先頭又は既定» {α : Type} (xs : List α) (d : α) : α := xs.headD d


/-! ## Relational encoding: entities, facts about them, rules over parties -/

/-- A person (the party kind of this statute). -/
@[provision "11", party]
structure «者» where
  deriving DecidableEq, Repr

/-- An organ that supervises lenders. -/
@[provision "11", entity]
structure «機関» where
  deriving DecidableEq, Repr

/-- One examination of a borrower by a lender. -/
@[provision "11", entity]
structure «審査» where
  deriving DecidableEq, Repr

/-- The facts of lending: about persons, between them, and about each 審査. -/
@[provision "11", situation]
structure «与信の事実» where
  /-- 年収 (円). -/
  «年収» : Ref «者» → Nat
  /-- Whether the person is registered as a lender. -/
  «貸付業者である» : Ref «者» → Bool
  /-- The examinations the first person made of the second. -/
  «した審査» : Ref «者» → Ref «者» → List (Ref «審査»)
  /-- The amount the examination found the borrower could repay. -/
  «審査で得た額» : Ref «審査» → Nat
  /-- Whether the person held a lender's registration on the day. -/
  «登録を受けていた» : Ref «者» → Date → Bool
  deriving Inhabited
attribute [provision "11", term "年収" en "annual income"] «試験法».«与信の事実».«年収»
attribute [provision "11", term "貸付業者" en "registered lender"] «試験法».«与信の事実».«貸付業者である»
attribute [provision "11", term "審査をした" en "examined"] «試験法».«与信の事実».«した審査»
attribute [provision "11", term "審査で得た額" en "amount found by the examination"] «試験法».«与信の事実».«審査で得た額»

@[provision "11", term "貸付可能額" en "lendable amount"]
def «貸付可能額» (w : «与信の事実») (p : Ref «者») : Nat := w.«年収» p / 3

/-- The lender must examine the borrower; the duty is owed to the borrower. -/
@[provision "11", term "審査義務" en "duty to examine"]
def «審査義務» (w : «与信の事実») («業者» «借主» : Ref «者») : Option (Duty «者» «機関») :=
  if w.«貸付業者である» «業者» = true then
    some { obligor := .person «業者», owedTo := .person «借主», deadline := .continuing }
  else none

@[provision "11"]
def «審査済み» (w : «与信の事実») («業者» «借主» : Ref «者») : Prop :=
  ∃ c ∈ w.«した審査» «業者» «借主», w.«審査で得た額» c ≤ «貸付可能額» w «借主»

instance (w : «与信の事実») («業者» «借主» : Ref «者») : Decidable («審査済み» w «業者» «借主») := by
  unfold «審査済み»; infer_instance

/-- A fact of a person on a date: the question names both. -/
@[provision "11", term "貸付の日に登録を受けていた" en "was registered on the day of the loan"]
def «貸付の日に登録を受けていた» (w : «与信の事実») («業者» : Ref «者») («貸付の日» : Date) : Prop :=
  w.«登録を受けていた» «業者» «貸付の日» = true

instance (w : «与信の事実») (p : Ref «者») (d : Date) : Decidable («貸付の日に登録を受けていた» w p d) := by
  unfold «貸付の日に登録を受けていた»; infer_instance

/-- Well-formedness of a 与信の事実: nobody examines themselves. -/
@[provision "11", invariant]
def «自らを審査しない» (w : «与信の事実») (p : Ref «者») : Prop := w.«した審査» p p = []

instance (w : «与信の事実») (p : Ref «者») : Decidable («自らを審査しない» w p) := by
  unfold «自らを審査しない»; infer_instance

end «試験法»
