import Law.L357CO0000000040.Art16_12
import Tests.Law.L356AC0000000059_Art2

open Horei «銀行法» «銀行法施行令» «第二条のテスト»

namespace «Tests_L357CO0000000040_Art16_12»

/-- いずれの認定も受けていない。 -/
def «第十六条の十二の認定なし» : «第十六条の十一第一項_認定の状況» := ⟨false, false, false, false, false, false⟩

/-- 下欄のいずれの業務とも関係がない（各行: 業務である、従事する役員等である の順）。 -/
def «第十六条の十二の下欄なし» : «第十六条の十二_表の下欄の業務の状況» :=
  ⟨false, false, false, false, false, false, false, false, false, false, false, false⟩

/-- 表第四行（労働金庫法）: 協会F が労働金庫法第八十九条の十の認定を受け、その職員が同法第八十九条の十一各号の業務に
従事し、情報をその業務の用に供した。 -/
def «第十六条の十二の労働金庫例» : «第十六条の十二の業務の事実» := {
  «第十六条の十二_役員等» := ⟨«協会F», .«職員»⟩
  «第十六条の十二_協会の認定の状況» := ⟨false, false, false, true, false, false⟩
  «第十六条の十二_下欄の業務の状況» :=
    ⟨false, false, false, false, false, false, true, true, false, false, false, false⟩ }

example : «第十六条の十二の政令で定める業務» «第十六条の十二の労働金庫例» := by decide
example : «第十六条の十二_表第四行の業務» «第十六条の十二の労働金庫例» := by decide
-- 認定がなければ当たらない。
example : ¬ «第十六条の十二の政令で定める業務»
    { «第十六条の十二の労働金庫例» with «第十六条の十二_協会の認定の状況» := «第十六条の十二の認定なし» } := by
  decide
-- 別の行の認定（農業協同組合法）では第四行の業務は含まれない。
example : ¬ «第十六条の十二の政令で定める業務»
    { «第十六条の十二の労働金庫例» with
      «第十六条の十二_協会の認定の状況» := ⟨true, false, false, false, false, false⟩ } := by decide
-- 業務に従事する役員等でなければ当たらない。
example : ¬ «第十六条の十二の政令で定める業務»
    { «第十六条の十二の労働金庫例» with
      «第十六条の十二_下欄の業務の状況» :=
        ⟨false, false, false, false, false, false, true, false, false, false, false, false⟩ } := by decide
-- 下欄の業務でなければ当たらない。
example : ¬ «第十六条の十二の政令で定める業務»
    { «第十六条の十二の労働金庫例» with «第十六条の十二_下欄の業務の状況» := «第十六条の十二の下欄なし» } := by
  decide
-- 役員等でない者（協会の役員等でない、又は認定電子決済等代行事業者協会でない協会）には当たらない。
example : ¬ «第十六条の十二の政令で定める業務»
    { «第十六条の十二の労働金庫例» with «第十六条の十二_役員等» := ⟨«協会F», .«いずれでもない»⟩ } := by decide
example : ¬ «第十六条の十二の政令で定める業務»
    { «第十六条の十二の労働金庫例» with
      «第十六条の十二_役員等» :=
        ⟨{ «協会F» with «処分» := { «処分なし» with «第五十二条の六十の二十五の認定» := true } }, .«役員»⟩ } := by
  decide
-- 職にあつた者も役員等に含まれる。
example : «第十六条の十二の政令で定める業務»
    { «第十六条の十二の労働金庫例» with «第十六条の十二_役員等» := ⟨«協会F», .«これらの職にあつた者»⟩ } := by
  decide

-- 各行が単独で当たる。
example : «第十六条の十二の政令で定める業務»
    { «第十六条の十二の労働金庫例» with
      «第十六条の十二_協会の認定の状況» := ⟨true, false, false, false, false, false⟩
      «第十六条の十二_下欄の業務の状況» :=
        ⟨true, true, false, false, false, false, false, false, false, false, false, false⟩ } := by decide
example : «第十六条の十二の政令で定める業務»
    { «第十六条の十二の労働金庫例» with
      «第十六条の十二_協会の認定の状況» := ⟨false, true, false, false, false, false⟩
      «第十六条の十二_下欄の業務の状況» :=
        ⟨false, false, true, true, false, false, false, false, false, false, false, false⟩ } := by decide
example : «第十六条の十二の政令で定める業務»
    { «第十六条の十二の労働金庫例» with
      «第十六条の十二_協会の認定の状況» := ⟨false, false, true, false, false, false⟩
      «第十六条の十二_下欄の業務の状況» :=
        ⟨false, false, false, false, true, true, false, false, false, false, false, false⟩ } := by decide
example : «第十六条の十二の政令で定める業務»
    { «第十六条の十二の労働金庫例» with
      «第十六条の十二_協会の認定の状況» := ⟨false, false, false, false, true, false⟩
      «第十六条の十二_下欄の業務の状況» :=
        ⟨false, false, false, false, false, false, false, false, true, true, false, false⟩ } := by decide
example : «第十六条の十二の政令で定める業務»
    { «第十六条の十二の労働金庫例» with
      «第十六条の十二_協会の認定の状況» := ⟨false, false, false, false, false, true⟩
      «第十六条の十二_下欄の業務の状況» :=
        ⟨false, false, false, false, false, false, false, false, false, false, true, true⟩ } := by decide

#vector «第十六条の十二の政令で定める業務» «第十六条の十二の労働金庫例»
#vector «第十六条の十二の政令で定める業務»
    { «第十六条の十二の労働金庫例» with «第十六条の十二_下欄の業務の状況» := «第十六条の十二の下欄なし» }

end «Tests_L357CO0000000040_Art16_12»
