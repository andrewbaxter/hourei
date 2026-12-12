import Horei

/-!
# 国籍法 — 日本国民・外国人: placeholder

国籍法 is not encoded yet. Other instruments use 日本国民 and 外国人 (国籍法第四条第一項:
「日本国民でない者（以下「外国人」という。）」) without defining them. They are declared
here as `status "external"` definitions over one `«国籍に関する事実»`; a rule elsewhere takes
that structure (as a field of an individual's facts) and calls them. When 国籍法 is encoded
(出生・届出・帰化による取得、喪失), the body of `«日本国民»` becomes the real definition.
-/

open Horei

namespace «国籍法»

instrument "325AC0000000147" "" "法律" "国籍法"

/-- 一の個人の国籍に関する事実。 -/
@[provision "1"]
structure «国籍に関する事実» where
  /-- 日本の国籍を有するか（国籍法第二条から第四条までの規定による取得、第十一条以下の喪失を経た結果）。 -/
  «日本の国籍を有する» : Bool
  deriving Repr, DecidableEq

/-- 第一条: 日本国民である（日本国民たる要件はこの法律の定めるところによる）。 -/
@[provision "1", term "日本国民" en "Japanese national" status "external"]
def «日本国民» (x : «国籍に関する事実») : Prop := x.«日本の国籍を有する» = true

instance (x : «国籍に関する事実») : Decidable («日本国民» x) := by unfold «日本国民»; infer_instance

/-- 第四条第一項: 外国人（日本国民でない者）である。 -/
@[provision "4/1", term "外国人" en "foreign national" status "external"]
def «外国人» (x : «国籍に関する事実») : Prop := ¬ «日本国民» x

instance (x : «国籍に関する事実») : Decidable («外国人» x) := by unfold «外国人»; infer_instance

end «国籍法»
