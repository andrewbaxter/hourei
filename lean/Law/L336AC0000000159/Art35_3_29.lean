import Horei
import Law.L336AC0000000159.Art35_3_23

/-!
# 割賦販売法 第三十五条の三の二十九（登録簿の閲覧）

経済産業大臣が個別信用購入あつせん業者登録簿（第三十五条の三の二十三）を一般の閲覧に供する義務を
符号化する。期限の定めのない継続的な義務（`.continuing`）であり、閲覧に供しているかを入力とする。
* 第三十五条の三の六十第二項（適用除外）: 本条は業者・登録・監督についての規定で、一の個別信用購入あつせん
  （販売等）を要件としないので、本条の定義は限定しない。同項の適用除外は、第三十五条の三の二の
  `«個別信用購入あつせん業者»`（業として行う取引のうち適用除外に当たらないものだけを数える。）と第三十五条の三の
  二十三（登録を要する者）を通じて及ぶ。
-/

open Horei

namespace «割賦販売法»

instrument "336AC0000000159" "336AC0000000159_20250601_504AC0000000068" "法律" "割賦販売法"

/-- 第三十五条の三の二十九の判断に必要な、個別信用購入あつせん業者登録簿の閲覧に関する事実。 -/
@[provision "35_3_29/1"]
structure «個別信用購入あつせん業者登録簿の閲覧» where
  /-- 経済産業大臣が個別信用購入あつせん業者登録簿を一般の閲覧に供しているか。 -/
  «一般の閲覧に供している» : Bool
  deriving Repr, DecidableEq
attribute [provision "35_3_29/1", term "個別信用購入あつせん業者登録簿を一般の閲覧に供している" paraphrase "個別信用購入あつせん業者登録簿を一般の閲覧に供し" en "the Minister makes the register of individual credit purchase intermediaries available for public inspection"] «割賦販売法».«個別信用購入あつせん業者登録簿の閲覧».«一般の閲覧に供している»

/-- 第一項: 経済産業大臣は、個別信用購入あつせん業者登録簿を一般の閲覧に供しなければならない（期限の
定めのない継続的な義務）。 -/
@[provision "35_3_29/1", term "個別信用購入あつせん業者登録簿の閲覧" paraphrase "個別信用購入あつせん業者登録簿を一般の閲覧に供しなければならない" en "public inspection of the register of individual credit purchase intermediaries"]
def «第三十五条の三の二十九の義務» (_v : «個別信用購入あつせん業者登録簿の閲覧») : Option Deadline :=
  some .continuing

/-- 義務を満たす: 個別信用購入あつせん業者登録簿を一般の閲覧に供している。 -/
@[provision "35_3_29/1"]
def «第三十五条の三の二十九の義務を満たす» (v : «個別信用購入あつせん業者登録簿の閲覧») : Prop :=
  ∀ _d ∈ («第三十五条の三の二十九の義務» v).toList, v.«一般の閲覧に供している» = true

instance (v : «個別信用購入あつせん業者登録簿の閲覧») :
    Decidable («第三十五条の三の二十九の義務を満たす» v) := by
  unfold «第三十五条の三の二十九の義務を満たす»; infer_instance

end «割賦販売法»
