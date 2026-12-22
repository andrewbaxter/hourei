import Horei

/-!
# 民法 — 親族の別: placeholder

民法第七百二十五条（親族の範囲）・第七百二十六条（親等の計算）による二人の者の間の親族の別。民法が符号化される
までは、親族関係を問う規定はこの別を入力として受け取る。親族でない二人の間には別がない（`Option` の `none`）。

この module は民法の placeholder であり、本来は `Law/L129AC0000000089/` に置くべきものであるが、lint が民法の
snapshot を持たない（`lint 129AC0000000089` が失敗する）ため、当面は銀行法施行令第一条（これを最初に用いる規定）の
隣に置く。民法の snapshot が lint に入つたときに移す。
-/

open Horei

namespace «民法»

instrument "129AC0000000089" "" "法律" "民法"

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

end «民法»
