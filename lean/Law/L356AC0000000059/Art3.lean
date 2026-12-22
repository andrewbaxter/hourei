import Horei
import Law.L356AC0000000059.Art2

/-! # 銀行法 第三条（みなし銀行業）

預金又は定期積金等の受入れ（第二条第二項第一号に掲げる行為に該当するものを除く。）を行う
営業を銀行業とみなしてこの法律を適用する規定を符号化する。

読み方（関係による符号化。`Horei.Relation`）:

* 営業を営む者は `Ref «民法».«人»` であり、その者が営業として受け入れる金銭（第二条の `«受け入れる金銭»`
  の実体）、資金の貸付け又は手形の割引を行うか、為替取引を行うかは、第二条の `«銀行の事実»` がその者に
  ついて問う事実である（旧符号化では `«営業»` の記録に持っていた。）。この条は事実を新たに置かない。
* 受入れは一口ごと（`Ref «受け入れる金銭»`）に判断し、預金又は定期積金の受入れで、同じ者が資金の貸付け
  又は手形の割引と併せ行うことにより第二条第二項第一号に掲げる行為に該当するものを除く。
-/

open Horei

namespace «銀行法»

instrument "356AC0000000059" "356AC0000000059_20260812_508AC0000000064" "法律" "銀行法"

/-! ## 第三条 -/

/-- 第三条括弧書: その者のその受入れが前条第二項第一号に掲げる行為（預金又は定期積金の受入れと
資金の貸付け又は手形の割引とを併せ行うこと）に該当する。 -/
@[provision "3/1", term "前条第二項第一号に掲げる行為に該当するもの"
    en "those falling under the acts listed in item (i) of paragraph (2) of the preceding Article"]
def «前条第二項第一号に掲げる行為に該当する受入れ» (w : «銀行の事実») («営む者» : Ref «民法».«人»)
    (r : Ref «受け入れる金銭») : Prop :=
  («預金» w.«to金銭の受入れの事実» r ∨ «定期積金» w.«to金銭の受入れの事実» r) ∧
  «預金等の受入れと貸付け等の併営» w «営む者»

instance (w : «銀行の事実») (p : Ref «民法».«人») (r : Ref «受け入れる金銭») :
    Decidable («前条第二項第一号に掲げる行為に該当する受入れ» w p r) := by
  unfold «前条第二項第一号に掲げる行為に該当する受入れ»; infer_instance

/-- 第三条: 預金又は定期積金等の受入れ（前条第二項第一号に掲げる行為に該当するものを除く。）
である。 -/
@[provision "3/1", term "預金又は定期積金等の受入れ（前条第二項第一号に掲げる行為に該当するものを除く。）"
    en "acceptance of deposits or installment savings, etc. (excluding acts under Article 2(2)(i))"]
def «みなし銀行業に当たる受入れ» (w : «銀行の事実») («営む者» : Ref «民法».«人»)
    (r : Ref «受け入れる金銭») : Prop :=
  («預金» w.«to金銭の受入れの事実» r ∨ «定期積金等» w.«to金銭の受入れの事実» r) ∧
  ¬ «前条第二項第一号に掲げる行為に該当する受入れ» w «営む者» r

instance (w : «銀行の事実») (p : Ref «民法».«人») (r : Ref «受け入れる金銭») :
    Decidable («みなし銀行業に当たる受入れ» w p r) := by
  unfold «みなし銀行業に当たる受入れ»; infer_instance

/-- 第三条: 預金又は定期積金等の受入れ（前条第二項第一号に掲げる行為に該当するものを除く。）を
行う営業は、銀行業とみなす（その者が営業として受け入れる金銭のいずれかがこれに当たる。）。 -/
@[provision "3/1", term "預金又は定期積金等の受入れ（前条第二項第一号に掲げる行為に該当するものを除く。）を行う営業"
    en "business of accepting deposits or installment savings, etc. (excluding acts under Article 2(2)(i))"]
def «銀行業とみなされる営業» (w : «銀行の事実») («営む者» : Ref «民法».«人») : Prop :=
  ∃ r ∈ w.«営業として受け入れる金銭» «営む者», «みなし銀行業に当たる受入れ» w «営む者» r

instance (w : «銀行の事実») (p : Ref «民法».«人») : Decidable («銀行業とみなされる営業» w p) := by
  unfold «銀行業とみなされる営業»; infer_instance

/-- 第三条: この法律の適用上、その者の営業が銀行業（第二条第二項）であるか、又は銀行業とみなされる営業で
ある。 -/
@[provision "3/1", term "預金又は定期積金等の受入れ（前条第二項第一号に掲げる行為に該当するものを除く。）を行う営業は、銀行業とみなして、この法律を適用する"
    en "a business of accepting deposits or installment savings, etc. (excluding acts under Article 2(2)(i)) is deemed banking business and this Act applies"]
def «この法律の適用上の銀行業» (w : «銀行の事実») («営む者» : Ref «民法».«人») : Prop :=
  «銀行業» w «営む者» ∨ «銀行業とみなされる営業» w «営む者»

instance (w : «銀行の事実») (p : Ref «民法».«人») : Decidable («この法律の適用上の銀行業» w p) := by
  unfold «この法律の適用上の銀行業»; infer_instance

end «銀行法»
