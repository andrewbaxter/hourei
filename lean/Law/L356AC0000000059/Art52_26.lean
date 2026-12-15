import Horei
import Law.L356AC0000000059.Art2

/-! # 銀行法 第五十二条の二十六（銀行持株会社の事業年度）

銀行持株会社の事業年度（四月一日から翌年三月三十一日まで）を符号化する。第十七条（銀行の事業年度）と
同じく、事業年度はその初日（四月一日）の属する年で識別する。銀行持株会社であるかは第二条第十三項の
`«銀行持株会社»` による。
-/


open Horei

namespace «銀行法»

instrument "356AC0000000059" "356AC0000000059_20260812_508AC0000000064" "法律" "銀行法"

/-- 第五十二条の二十六: 銀行持株会社の事業年度は、四月一日から翌年三月三十一日までとする。y 年四月一日に
始まる事業年度の初日。 -/
@[provision "52_26/1", term "事業年度の初日" context "銀行持株会社" paraphrase "四月一日から" en "first day of the business year"]
def «銀行持株会社の事業年度の初日» (y : Nat) : Date := ⟨y, 4, 1⟩

/-- 第五十二条の二十六: y 年四月一日に始まる銀行持株会社の事業年度の末日（翌年三月三十一日）。 -/
@[provision "52_26/1", term "事業年度の末日" context "銀行持株会社" paraphrase "翌年三月三十一日まで" en "last day of the business year"]
def «銀行持株会社の事業年度の末日» (y : Nat) : Date := ⟨y + 1, 3, 31⟩

/-- 第五十二条の二十六: 関係者 w において銀行持株会社である p について、日 d が y 年四月一日に始まる
事業年度（四月一日から翌年三月三十一日まで）に属する。 -/
@[provision "52_26/1", term "銀行持株会社の事業年度" en "business year of a bank holding company"]
def «銀行持株会社の事業年度に属する» (w : «関係者») (p : «主体») (y : Nat) (d : Date) : Prop :=
  «銀行持株会社» w p ∧ «銀行持株会社の事業年度の初日» y ≤ d ∧ d ≤ «銀行持株会社の事業年度の末日» y

instance (w : «関係者») (p : «主体») (y : Nat) (d : Date) :
    Decidable («銀行持株会社の事業年度に属する» w p y d) := by
  unfold «銀行持株会社の事業年度に属する»; infer_instance

end «銀行法»
