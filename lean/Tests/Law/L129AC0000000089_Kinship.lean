import Law.L129AC0000000089.Kinship

open Horei «民法»

namespace «Tests_L129AC0000000089_Kinship»

/-! # 民法 第七百二十五条・第七百二十六条 のテスト

祖父 G、その子 F と U、F の子 A、U の子 C、A の配偶者 S、S の父 SF、無関係の X。 -/

def «G» : Ref «人» := ⟨1⟩
def «F» : Ref «人» := ⟨2⟩
def «A» : Ref «人» := ⟨3⟩
def «U» : Ref «人» := ⟨4⟩
def «C» : Ref «人» := ⟨5⟩
def «S» : Ref «人» := ⟨6⟩
def «SF» : Ref «人» := ⟨7⟩
def «X» : Ref «人» := ⟨8⟩

/-- 直系の世代数（親子は一、祖父母と孫は二。両方向。）。 -/
def «世代数» (a b : Nat) : Option Nat :=
  if (a = 1 ∧ b = 2) ∨ (a = 2 ∧ b = 3) ∨ (a = 1 ∧ b = 4) ∨ (a = 4 ∧ b = 5) ∨ (a = 7 ∧ b = 6) then some 1
  else if (a = 1 ∧ b = 3) ∨ (a = 1 ∧ b = 5) then some 2
  else none

/-- 家族の事実。 -/
def «家族» : «第七百二十六条の事実» where
  «直系の世代数» := fun a b =>
    match «世代数» a.id b.id with
    | some n => some n
    | none => «世代数» b.id a.id
  «同一の祖先» := fun a b =>
    if a.id ≠ b.id ∧ a.id ∈ [2, 3, 4, 5] ∧ b.id ∈ [2, 3, 4, 5] ∧
        ¬ ((a.id = 2 ∧ b.id = 3) ∨ (a.id = 3 ∧ b.id = 2) ∨ (a.id = 4 ∧ b.id = 5) ∨ (a.id = 5 ∧ b.id = 4))
    then [«G»] else []
  «配偶者» := fun p => if p.id = 3 then some «S» else if p.id = 6 then some «A» else none

-- 第七百二十六条第一項: 直系の親等は世代数。
example : «血族の親等» «家族» «A» «F» = some 1 := by decide
example : «血族の親等» «家族» «G» «A» = some 2 := by decide
-- 第二項: 傍系は同一の祖先を経る世代数。F と U は二親等、A と U は三親等、A と C は四親等。
example : «傍系血族の親等» «家族» «F» «U» = some 2 := by decide
example : «血族の親等» «家族» «A» «U» = some 3 := by decide
example : «血族の親等» «家族» «A» «C» = some 4 := by decide
-- 血族でない者には親等がない。
example : «血族の親等» «家族» «A» «S» = none := by decide
example : «血族の親等» «家族» «A» «X» = none := by decide
-- 姻族の親等: A と配偶者 S の父 SF は一親等、S と A の父 F は一親等、S と A の叔父 U は三親等、S と従兄弟 C は四親等。
example : «姻族の親等» «家族» «A» «SF» = some 1 := by decide
example : «姻族の親等» «家族» «SF» «A» = some 1 := by decide
example : «姻族の親等» «家族» «S» «F» = some 1 := by decide
example : «姻族の親等» «家族» «S» «U» = some 3 := by decide
example : «姻族の親等» «家族» «S» «C» = some 4 := by decide
example : «姻族の親等» «家族» «A» «X» = none := by decide

-- 第七百二十五条: 六親等内の血族、配偶者、三親等内の姻族が親族。
example : «六親等内の血族» «家族» «A» «C» := by decide
example : ¬ «六親等内の血族» «家族» «A» «S» := by decide
example : «三親等内の姻族» «家族» «S» «U» := by decide
example : ¬ «三親等内の姻族» «家族» «S» «C» := by decide
example : «親族の別を定める» «家族» «A» «S» = some .«配偶者» := by decide
example : «親族の別を定める» «家族» «A» «C» = some (.«親等のある親族» 4) := by decide
example : «親族の別を定める» «家族» «S» «U» = some (.«親等のある親族» 3) := by decide
example : «親族の別を定める» «家族» «S» «C» = none := by decide
example : «親族の別を定める» «家族» «A» «X» = none := by decide

#vector «血族の親等» «家族» «A» «U»
#vector «姻族の親等» «家族» «S» «U»
#vector «六親等内の血族» «家族» «A» «C»
#vector «三親等内の姻族» «家族» «S» «C»
#vector «親族の別を定める» «家族» «A» «S»
#vector «親族の別を定める» «家族» «A» «C»
#vector «親族の別を定める» «家族» «A» «X»

end «Tests_L129AC0000000089_Kinship»
