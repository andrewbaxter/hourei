import Horei

/-! What the IR compiler must reject, and how it says so. The diagnostics are
what `horei-agents` classifies into capability blocks, so their wording is part
of the contract. -/

open Lean Meta Horei

namespace Tests.IR

/-- Fails unless compiling `n` raises an error mentioning `fragment`. -/
def expectIrError (n : Name) (fragment : String) : MetaM Unit := do
  let r ← try
      let _ ← IR.compileDecl n
      pure none
    catch ex => pure (some (← ex.toMessageData.toString))
  match r with
  | none => throwError "{n} compiled; expected an IR error mentioning `{fragment}`"
  | some msg =>
    unless (msg.splitOn fragment).length > 1 do
      throwError "{n}: expected an IR error mentioning `{fragment}`, got: {msg}"

/-- Fails unless `n` compiles. -/
def expectIr (n : Name) : MetaM Unit := do
  discard <| IR.compileDecl n

inductive Derived where
  | a | b
  deriving BEq

/-- A derived `BEq` is not known to agree with `=`. -/
def derivedBEq (x : Derived) : Bool := x == .a

/-- The proof of the condition goes into a subtype, whose proof field is
erased: the value is the data. -/
def proofInSubtype (n : Nat) : Nat :=
  if h : n ≠ 0 then (⟨n, h⟩ : { m : Nat // m ≠ 0 }).val else 0

/-- An uncited recursive helper becomes an auxiliary IR function. -/
def countDown : Nat → Nat
  | 0 => 0
  | n + 1 => countDown n

def usesCountDown (n : Nat) : Nat := countDown n

/-- A recursive helper used at a type variable stays generic in it. -/
def polyLength {α : Type} : List α → Nat
  | [] => 0
  | _ :: xs => polyLength xs + 1

def usesPolyLength {α : Type} (xs : List α) : Nat := polyLength xs

/-- …but not in an instance: `==` at an unknown type has no known meaning. -/
def polyCount {α : Type} [BEq α] (a : α) : List α → Nat
  | [] => 0
  | x :: xs => (if x == a then 1 else 0) + polyCount a xs

def usesPolyCount {α : Type} [BEq α] (a : α) (xs : List α) : Nat := polyCount a xs

/-- A quantifier over all naturals has no finite evaluation. -/
def unboundedNat (n : Nat) : Prop := ∀ m : Nat, n < m → 0 < m

/-- Call sites drop implicit arguments, so a rule cannot read one. -/
def implicitData {n : Nat} (b : Bool) : Bool := b && n == 0

/-- A helper that only matches is not recursion (it is inlined). -/
def firstOrZero (xs : List Nat) : Nat :=
  match xs with
  | [] => 0
  | x :: _ => x

def usesFirstOrZero (xs : List Nat) : Nat := firstOrZero xs

/-- Membership in something other than a list. -/
def inArray (x : Nat) (xs : List Nat) : Prop := x ∈ xs.toArray

run_meta expectIrError ``derivedBEq "lawful BEq"
run_meta expectIr ``proofInSubtype
run_meta expectIr ``usesCountDown
run_meta expectIr ``usesPolyLength
run_meta expectIrError ``usesPolyCount "recursive helper"
run_meta expectIrError ``unboundedNat "unbounded quantifier"
run_meta expectIrError ``implicitData "implicit parameter"
run_meta expectIr ``usesFirstOrZero
run_meta expectIrError ``inArray "membership"

end Tests.IR
