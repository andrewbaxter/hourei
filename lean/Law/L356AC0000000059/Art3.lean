import Horei
import Law.L356AC0000000059.Art2

/-! # 銀行法 第三条（みなし銀行業）

預金又は定期積金等の受入れ（第二条第二項第一号に掲げる行為に該当するものを除く。）を行う
営業を銀行業とみなしてこの法律を適用する規定を符号化する。受入れは一口ごと
（`«受け入れる金銭»`）に判断し、預金又は定期積金の受入れで、資金の貸付け又は手形の割引と
併せ行うことにより第二条第二項第一号に掲げる行為に該当するものを除く。 -/

open Horei

namespace «銀行法»

instrument "356AC0000000059" "356AC0000000059_20260812_508AC0000000064" "法律" "銀行法"

/-! ## 第三条 -/

/-- 第三条括弧書: その受入れが前条第二項第一号に掲げる行為（預金又は定期積金の受入れと
資金の貸付け又は手形の割引とを併せ行うこと）に該当する。 -/
@[provision "3/1"]
def «前条第二項第一号に掲げる行為に該当する受入れ» (x : «営業») (r : «受け入れる金銭») : Prop :=
  («預金» r ∨ «定期積金» r) ∧ «預金等の受入れと貸付け等の併営» x

instance (x : «営業») (r : «受け入れる金銭») :
    Decidable («前条第二項第一号に掲げる行為に該当する受入れ» x r) := by
  unfold «前条第二項第一号に掲げる行為に該当する受入れ»; infer_instance

/-- 第三条: 預金又は定期積金等の受入れ（前条第二項第一号に掲げる行為に該当するものを除く。）
である。 -/
@[provision "3/1", term "預金又は定期積金等の受入れ（前条第二項第一号に掲げる行為に該当するものを除く。）"
    en "acceptance of deposits or installment savings, etc. (excluding acts under Article 2(2)(i))"]
def «みなし銀行業に当たる受入れ» (x : «営業») (r : «受け入れる金銭») : Prop :=
  («預金» r ∨ «定期積金等» r) ∧ ¬ «前条第二項第一号に掲げる行為に該当する受入れ» x r

instance (x : «営業») (r : «受け入れる金銭») : Decidable («みなし銀行業に当たる受入れ» x r) := by
  unfold «みなし銀行業に当たる受入れ»; infer_instance

/-- 第三条: 預金又は定期積金等の受入れ（前条第二項第一号に掲げる行為に該当するものを除く。）を
行う営業は、銀行業とみなす。 -/
@[provision "3/1", term "銀行業とみなす営業" paraphrase "銀行業とみなして" en "business deemed to be banking business"]
def «銀行業とみなされる営業» (x : «営業») : Prop :=
  ∃ r ∈ x.«受け入れる金銭», «みなし銀行業に当たる受入れ» x r

instance (x : «営業») : Decidable («銀行業とみなされる営業» x) := by
  unfold «銀行業とみなされる営業»; infer_instance

/-- 第三条: この法律の適用上、銀行業（第二条第二項）であるか、又は銀行業とみなされる営業である。 -/
@[provision "3/1", term "この法律の適用上の銀行業" paraphrase "銀行業とみなして、この法律を適用する" en "banking business for the purposes of this Act"]
def «この法律の適用上の銀行業» (x : «営業») : Prop :=
  «銀行業» x ∨ «銀行業とみなされる営業» x

instance (x : «営業») : Decidable («この法律の適用上の銀行業» x) := by
  unfold «この法律の適用上の銀行業»; infer_instance

end «銀行法»
