import Law

open Horei «割賦販売法» «割賦販売法».«第五十四条»

namespace «割賦販売法第五十四条のテスト»

/-- 内国法人の代表者が、その業務に関し第四十九条の違反行為をした。 -/
def «法人代表者» : «第五十四条の違反行為» :=
  ⟨.«人» ⟨.«内国法人»⟩, .«代表者等» .«代表者», true, .«第四十九条»⟩

example : «業務主処罰の要件» «法人代表者» := by decide
example : «法人又は人に科する罰金刑» «法人代表者» = some (.criminal none (some 3000000) false) := by decide
#vector «業務主処罰の要件» «法人代表者»
#vector «法人又は人に科する罰金刑» «法人代表者»

/-- 業務に関しない違反行為。 -/
example : «法人又は人に科する罰金刑» { «法人代表者» with «その法人又は人の業務に関し» := false } = none := by
  decide
#vector «法人又は人に科する罰金刑» { «法人代表者» with «その法人又は人の業務に関し» := false }

/-- 第四十九条の二は列挙されていない。 -/
example : «法人又は人に科する罰金刑» { «法人代表者» with «違反行為の規定» := .«その他の規定» } = none := by decide
#vector «法人又は人に科する罰金刑» { «法人代表者» with «違反行為の規定» := .«その他の規定» }

/-- 法人の管理人。 -/
example : «業務主処罰の要件» { «法人代表者» with «行為者の地位» := .«管理人» } := by decide
/-- 従業者等でない者。 -/
example : ¬ «業務主処罰の要件» { «法人代表者» with «行為者の地位» := .«代表者等» .«その他の者» } := by decide

/-- 個人事業主の使用人が第五十三条の違反行為をした: その人に五十万円以下の罰金刑。 -/
def «個人使用人» : «第五十四条の違反行為» :=
  ⟨.«人» ⟨.«個人»⟩, .«代表者等» .«使用人», true, .«第五十三条»⟩

example : «法人又は人に科する罰金刑» «個人使用人» = some (.criminal none (some 500000) false) := by decide
#vector «法人又は人に科する罰金刑» «個人使用人»
/-- 個人には代表者・管理人はない。 -/
example : «法人又は人に科する罰金刑» { «個人使用人» with «行為者の地位» := .«代表者等» .«代表者» } = none := by
  decide
example : «法人又は人に科する罰金刑» { «個人使用人» with «行為者の地位» := .«管理人» } = none := by decide
#vector «法人又は人に科する罰金刑» { «個人使用人» with «行為者の地位» := .«管理人» }

/-! ## 各本条の罰金刑（拘禁刑・併科を除く。） -/

example : «第四十九条の違反行為についての罰金刑» = .criminal none (some 3000000) false := by decide
example : «第五十条の違反行為についての罰金刑» = .criminal none (some 3000000) false := by decide
example : «第五十一条の違反行為についての罰金刑» = .criminal none (some 3000000) false := by decide
example : «第五十一条の二の違反行為についての罰金刑» = .criminal none (some 1000000) false := by decide
example : «第五十一条の三の違反行為についての罰金刑» = .criminal none (some 1000000) false := by decide
example : «第五十一条の四の違反行為についての罰金刑» = .criminal none (some 500000) false := by decide
example : «第五十一条の五の違反行為についての罰金刑» = .criminal none (some 1000000) false := by decide
example : «第五十一条の六の違反行為についての罰金刑» = .criminal none (some 1000000) false := by decide
example : «第五十二条の違反行為についての罰金刑» = .criminal none (some 500000) false := by decide
example : «第五十三条の違反行為についての罰金刑» = .criminal none (some 500000) false := by decide
example : «第五十三条の二の違反行為についての罰金刑» = .criminal none (some 300000) false := by decide
example : «第五十三条の三の違反行為についての罰金刑» = .criminal none (some 300000) false := by decide
#vector «第四十九条の違反行為についての罰金刑»
#vector «第五十条の違反行為についての罰金刑»
#vector «第五十一条の違反行為についての罰金刑»
#vector «第五十一条の二の違反行為についての罰金刑»
#vector «第五十一条の三の違反行為についての罰金刑»
#vector «第五十一条の四の違反行為についての罰金刑»
#vector «第五十一条の五の違反行為についての罰金刑»
#vector «第五十一条の六の違反行為についての罰金刑»
#vector «第五十二条の違反行為についての罰金刑»
#vector «第五十三条の違反行為についての罰金刑»
#vector «第五十三条の二の違反行為についての罰金刑»
#vector «第五十三条の三の違反行為についての罰金刑»

/-! ## 人格のない社団又は財団（第一項括弧書・第二項） -/

/-- 代表者の定めのある人格のない社団の代表者が、その業務に関し第五十二条の違反行為をした。 -/
def «社団» : «第五十四条の違反行為» :=
  ⟨.«人格のない社団又は財団» true, .«代表者等» .«代表者», true, .«第五十二条»⟩

example : «法人又は人に科する罰金刑» «社団» = some (.criminal none (some 500000) false) := by decide
example : «代表者又は管理人が訴訟行為につき代表する» «社団» := by decide
example : «刑事訴訟に関する法律の規定を準用する» «社団» := by decide
#vector «代表者又は管理人が訴訟行為につき代表する» «社団»
#vector «刑事訴訟に関する法律の規定を準用する» «社団»
/-- 代表者又は管理人の定めのない社団は法人に含まれない。 -/
example : «法人又は人に科する罰金刑» { «社団» with «業務主» := .«人格のない社団又は財団» false } = none := by decide
example : ¬ «代表者又は管理人が訴訟行為につき代表する» { «社団» with «業務主» := .«人格のない社団又は財団» false } := by
  decide
/-- 法人（社団でない）には第二項の適用はない。 -/
example : ¬ «刑事訴訟に関する法律の規定を準用する» «法人代表者» := by decide
#vector «刑事訴訟に関する法律の規定を準用する» «法人代表者»
#vector «代表者又は管理人が訴訟行為につき代表する» { «社団» with «業務主» := .«人格のない社団又は財団» false }

end «割賦販売法第五十四条のテスト»
