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

end «試験法»
