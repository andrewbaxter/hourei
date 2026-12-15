import Law.L357M50000040010.Art8
import Tests.Law.L356AC0000000059_Art2

open Horei «銀行法» «銀行法施行規則»

namespace «Tests_L357M50000040010_Art8»

open «第二条のテスト»

/-! # 銀行法施行規則 第八条 のテスト -/

/-- 銀行A の支店（施設。預金の受入れと貸付けを営み、本店に従属し、その名と計算において営む。）。 -/
def «支店X» : «第八条_施設又は設備» := {
  «第八条_施設又は設備の種別» := .«施設»
  «第八条_施設又は設備で営む業務» := [.«預金又は定期積金等の受入れ» «預金口», .«資金の貸付け又は手形の割引»]
  «第八条_銀行の業務を統括する» := false
  «第八条_本店として登記がなされている» := false
  «第八条_本店に従属する» := true
  «第八条_当該営業所の名において業務を営む» := true
  «第八条_当該営業所の計算において業務を営む» := true }

/-- 同じ施設が自らの計算において営まない（出張所）。 -/
def «出張所Y» : «第八条_施設又は設備» := { «支店X» with «第八条_当該営業所の計算において業務を営む» := false }

/-- 本店（統括し、本店として登記されている。）。 -/
def «本店Z» : «第八条_施設又は設備» := {
  «支店X» with
  «第八条_銀行の業務を統括する» := true
  «第八条_本店として登記がなされている» := true
  «第八条_本店に従属する» := false }

/-- 為替取引のみを営む ATM（設備）。 -/
def «ATM» (a b : Bool) : «第八条_施設又は設備» :=
  { «出張所Y» with
    «第八条_施設又は設備の種別» := .«設備» a b
    «第八条_施設又は設備で営む業務» := [.«為替取引»] }

/-! ## 第一項 -/

example : «第八条の営業所» «銀行A» «支店X» := by decide
example : «第八条の営業所» «銀行A» («ATM» false false) := by decide
/-- 携帯型の設備、銀行以外の者が占有し又は管理する設備は除かれる。 -/
example : ¬ «第八条の営業所» «銀行A» («ATM» true false) := by decide
example : ¬ «第八条の営業所» «銀行A» («ATM» false true) := by decide
/-- 法第十条第一項各号の業務を営まなければ営業所でない。 -/
example : ¬ «第八条の営業所» «銀行A» { «支店X» with «第八条_施設又は設備で営む業務» := [.«両替»] } := by decide
/-- 銀行でない者の施設は営業所でない。 -/
example : ¬ «第八条の営業所» («雛形» 9) «支店X» := by decide

/-! ## 第二項 -/

example : «第八条の本店» «銀行A» «本店Z» := by decide
example : ¬ «第八条の本店» «銀行A» { «本店Z» with «第八条_本店として登記がなされている» := false } := by decide
example : ¬ «第八条の本店» «銀行A» { «本店Z» with «第八条_銀行の業務を統括する» := false } := by decide
example : ¬ «第八条の本店» «銀行A» { «本店Z» with «第八条_施設又は設備の種別» := .«設備» false false } := by decide

/-! ## 第三項 -/

example : «第八条の支店» «銀行A» «支店X» := by decide
example : ¬ «第八条の支店» «銀行A» «出張所Y» := by decide
example : ¬ «第八条の支店» «銀行A» { «支店X» with «第八条_本店に従属する» := false } := by decide
example : ¬ «第八条の支店» «銀行A» { «支店X» with «第八条_当該営業所の名において業務を営む» := false } := by decide
/-- 設備は支店でない。 -/
example : ¬ «第八条の支店» «銀行A» { «支店X» with «第八条_施設又は設備の種別» := .«設備» false false } := by decide

/-! ## 第四項 -/

example : «第八条の出張所» «銀行A» «出張所Y» := by decide
example : «第八条の出張所» «銀行A» («ATM» false false) := by decide
example : ¬ «第八条の出張所» «銀行A» «支店X» := by decide
example : ¬ «第八条の出張所» «銀行A» «本店Z» := by decide
example : ¬ «第八条の出張所» «銀行A» («ATM» true false) := by decide

example : «第八条の種類の変更» «銀行A» «出張所Y» «支店X» := by decide
example : «第八条の種類の変更» «銀行A» «支店X» «出張所Y» := by decide
/-- 本店と支店の間の変更、支店から支店は種類の変更でない。 -/
example : ¬ «第八条の種類の変更» «銀行A» «本店Z» «支店X» := by decide
example : ¬ «第八条の種類の変更» «銀行A» «支店X» «本店Z» := by decide
example : ¬ «第八条の種類の変更» «銀行A» «支店X» «支店X» := by decide

#vector «第八条の営業所» «銀行A» «支店X»
#vector «第八条の営業所» «銀行A» («ATM» true false)
#vector «第八条の種類の変更» «銀行A» «出張所Y» «支店X»
#vector «第八条の種類の変更» «銀行A» «本店Z» «支店X»

end «Tests_L357M50000040010_Art8»
