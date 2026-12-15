import Horei
import Law.L336AC0000000159.Art31

/-!
# 割賦販売法 第三十三条の四（登録簿の閲覧）

経済産業大臣が包括信用購入あつせん業者登録簿（第三十一条）を一般の閲覧に供する義務を符号化する。
期限の定めのない継続的な義務（`.continuing`）であり、閲覧に供しているかを入力とする。
-/

open Horei

namespace «割賦販売法»

instrument "336AC0000000159" "336AC0000000159_20250601_504AC0000000068" "法律" "割賦販売法"

/-- 第三十三条の四の判断に必要な、包括信用購入あつせん業者登録簿の閲覧に関する事実。 -/
@[provision "33_4/1"]
structure «包括信用購入あつせん業者登録簿の閲覧» where
  /-- 経済産業大臣が包括信用購入あつせん業者登録簿を一般の閲覧に供しているか。 -/
  «包括信用購入あつせん業者登録簿を一般の閲覧に供している» : Bool
  deriving Repr, DecidableEq
attribute [provision "33_4/1", term "包括信用購入あつせん業者登録簿を一般の閲覧に供している" paraphrase "包括信用購入あつせん業者登録簿を一般の閲覧に供しなければならない" en "makes the register of comprehensive credit purchase intermediaries available for public inspection"] «割賦販売法».«包括信用購入あつせん業者登録簿の閲覧».«包括信用購入あつせん業者登録簿を一般の閲覧に供している»

namespace «第三十三条の四»

/-- 第一項: 経済産業大臣は、包括信用購入あつせん業者登録簿を一般の閲覧に供しなければならない（期限の
定めのない継続的な義務）。 -/
@[provision "33_4/1", term "包括信用購入あつせん業者登録簿の閲覧" paraphrase "包括信用購入あつせん業者登録簿を一般の閲覧に供しなければならない" en "public inspection of the register of comprehensive credit purchase intermediaries"]
def «義務» (_v : «包括信用購入あつせん業者登録簿の閲覧») : Option Deadline :=
  some .continuing

/-- 義務を満たす: 包括信用購入あつせん業者登録簿を一般の閲覧に供している。 -/
@[provision "33_4/1"]
def «義務を満たす» (v : «包括信用購入あつせん業者登録簿の閲覧») : Prop :=
  ∀ _d ∈ («義務» v).toList, v.«包括信用購入あつせん業者登録簿を一般の閲覧に供している» = true

instance (v : «包括信用購入あつせん業者登録簿の閲覧») : Decidable («義務を満たす» v) := by
  unfold «義務を満たす»; infer_instance

end «第三十三条の四»

end «割賦販売法»
