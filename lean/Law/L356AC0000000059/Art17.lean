import Horei
import Law.L356AC0000000059.Art2

/-! # 銀行法 第十七条（事業年度）

銀行の事業年度（四月一日から翌年三月三十一日まで）を符号化する。事業年度は、その初日（四月一日）の
属する年で識別する。日がどの事業年度に属するか（その事業年度の初日の属する年）と、銀行についてある日が
当該事業年度に属するかを定める。

* 関係による符号化（`Horei.Relation`）: 銀行は `Ref «民法».«人»` であり、銀行であるかは第二条第一項の事実
  （`«銀行の事実»`）により判断する。
* 第二十条の `«第十七条の事業年度の末日»` は、本条の `«銀行の事業年度の末日»` を呼ぶ。
-/

open Horei

namespace «銀行法»

instrument "356AC0000000059" "356AC0000000059_20260812_508AC0000000064" "法律" "銀行法"

/-- 第十七条: 銀行の事業年度は、四月一日から翌年三月三十一日までとする。y 年四月一日に始まる事業年度の
初日。 -/
@[provision "17/1", term "事業年度の初日" paraphrase "銀行の事業年度は、四月一日から" en "first day of the business year"]
def «銀行の事業年度の初日» (y : Nat) : Date := ⟨y, 4, 1⟩

/-- 第十七条: y 年四月一日に始まる事業年度の末日（翌年三月三十一日）。 -/
@[provision "17/1", term "事業年度の末日" context "銀行" paraphrase "翌年三月三十一日までとする" en "last day of the business year"]
def «銀行の事業年度の末日» (y : Nat) : Date := ⟨y + 1, 3, 31⟩

/-- 第十七条: 日 d の属する事業年度（その初日の属する年）。四月以降の日はその年に始まる事業年度に、
一月から三月までの日は前年に始まる事業年度に属する。 -/
@[provision "17/1", term "日の属する事業年度" paraphrase "銀行の事業年度" en "business year to which a day belongs"]
def «銀行の日の属する事業年度の初日の年» (d : Date) : Nat :=
  if 4 ≤ d.month then d.year else d.year - 1

/-- 第十七条: 銀行 `«銀行»` について、日 d が y 年四月一日に始まる事業年度（四月一日から翌年三月三十一日まで）に
属する（銀行であるかは第二条第一項の事実による。）。 -/
@[provision "17/1", term "銀行の事業年度" en "business year of a bank"]
def «銀行の事業年度に属する» (w : «銀行の事実») («銀行» : Ref «民法».«人») (y : Nat) (d : Date) : Prop :=
  «銀行法».«銀行» w «銀行» ∧ «銀行の事業年度の初日» y ≤ d ∧ d ≤ «銀行の事業年度の末日» y

instance (w : «銀行の事実») (p : Ref «民法».«人») (y : Nat) (d : Date) :
    Decidable («銀行の事業年度に属する» w p y d) := by
  unfold «銀行の事業年度に属する»; infer_instance

end «銀行法»
