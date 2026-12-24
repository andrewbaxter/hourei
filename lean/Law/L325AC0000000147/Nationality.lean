import Horei
import Law.L129AC0000000089.Persons
import Law.L323AC0000000120.Organs
import Law.L411AC0000000093.Organs

/-!
# 国籍法 — 日本国民（第一条）・外国人と帰化（第四条）

Other instruments use 日本国民 and 外国人 (国籍法第四条第一項: 「日本国民でない者（以下
「外国人」という。）」) without defining them. `«日本国民»` is a `status "external"`
definition over one `«国籍に関する事実»`, which asks the one fact 第一条 states of a
person: whether they meet the requirements for being a Japanese national as
provided by this Act (出生・届出・帰化による取得、喪失 — not encoded yet). A rule
elsewhere builds that structure from the person's shared facts
(`⟨w.«日本の国籍を有する»⟩`) and calls `«日本国民»` or `«外国人»` on the person.
第四条 (帰化) is encoded from the pinned snapshot: a foreign national may acquire
Japanese nationality by naturalization (第一項), which requires the permission of
the Minister of Justice (第二項, a duty owed to `«法務省設置法».«法務大臣»`).
-/

open Horei

namespace «国籍法»

instrument "325AC0000000147" "325AC0000000147_20250601_504AC0000000068" "法律" "国籍法"

/-- 人の国籍に関する事実（第一条）。 -/
@[provision "1", situation]
structure «国籍に関する事実» where
  /-- 第一条: その者が、この法律の定めるところによる日本国民たる要件を備えるか（第二条から第四条までの規定による取得、
  第十一条以下の喪失を経た結果）。 -/
  «日本国民たる要件を備える» : («者» : Ref «民法».«人») → Bool
attribute [provision "1/1", term "日本国民たる要件は、この法律の定めるところによる" en "the requirements for being a Japanese national are as provided for by this Act" status "external"] «国籍法».«国籍に関する事実».«日本国民たる要件を備える»

/-- 第一条: 日本国民である（日本国民たる要件はこの法律の定めるところによる）。 -/
@[provision "1/1", term "日本国民" en "Japanese national" status "external"]
def «日本国民» (x : «国籍に関する事実») («者» : Ref «民法».«人») : Prop := x.«日本国民たる要件を備える» «者» = true

instance (x : «国籍に関する事実») (p : Ref «民法».«人») : Decidable («日本国民» x p) := by unfold «日本国民»; infer_instance

/-- 第四条第一項: 外国人（日本国民でない者）である。 -/
@[provision "4/1", term "日本国民でない者（以下「外国人」という" en "a person who is not a Japanese national (a foreign national)" status "external"]
def «外国人» (x : «国籍に関する事実») («者» : Ref «民法».«人») : Prop := ¬ «日本国民» x «者»

instance (x : «国籍に関する事実») (p : Ref «民法».«人») : Decidable («外国人» x p) := by unfold «外国人»; infer_instance

/-- 第四条の事実: 人の国籍に関する事実と、その帰化及び法務大臣の許可。 -/
@[provision "4", situation]
structure «第四条の事実» extends «国籍に関する事実» where
  /-- 第二項: その者が帰化をしたか。 -/
  «帰化をした» : («者» : Ref «民法».«人») → Bool
  /-- 第二項: その者が帰化について法務大臣の許可を得たか。 -/
  «法務大臣の許可を得た» : («者» : Ref «民法».«人») → Bool
attribute [provision "4/2", term "帰化をする" en "naturalizes"] «国籍法».«第四条の事実».«帰化をした»
attribute [provision "4/2", term "法務大臣の許可を得" en "obtains the permission of the Minister of Justice"] «国籍法».«第四条の事実».«法務大臣の許可を得た»

/-- 第四条第二項: 帰化をするには、法務大臣の許可を得なければならない。帰化をする者が法務大臣に対して負う義務。期限の定めは
ない。 -/
@[provision "4/2", term "帰化をするには、法務大臣の許可を得なければならない" en "naturalization requires the permission of the Minister of Justice"]
def «第四条第二項_法務大臣の許可を得る義務» (w : «第四条の事実») («者» : Ref «民法».«人») :
    Option (Duty «民法».«人» «国家行政組織法».«行政機関») :=
  if w.«帰化をした» «者» = true then
    some { obligor := .person «者»
           owedTo := .organ «法務省設置法».«法務大臣»
           deadline := .continuing }
  else none

/-- 第二項の義務を満たす: 帰化をしたならば、法務大臣の許可を得ている。 -/
@[provision "4/2"]
def «第四条第二項の義務を満たす» (w : «第四条の事実») («者» : Ref «民法».«人») : Prop :=
  («第四条第二項_法務大臣の許可を得る義務» w «者»).isSome → w.«法務大臣の許可を得た» «者» = true

instance (w : «第四条の事実») (p : Ref «民法».«人») : Decidable («第四条第二項の義務を満たす» w p) := by
  unfold «第四条第二項の義務を満たす»; infer_instance

/-- 第四条第一項: 日本国民でない者（外国人）は、帰化によつて、日本の国籍を取得することができる。外国人が、第二項の許可を得て
帰化をしたときに、日本の国籍を取得する。 -/
@[provision "4/1", term "日本国民でない者（以下「外国人」という。）は、帰化によつて、日本の国籍を取得することができる" en "a person who is not a Japanese national (a foreign national) may acquire Japanese nationality by naturalization"]
def «第四条第一項_帰化による日本の国籍の取得» (w : «第四条の事実») («者» : Ref «民法».«人») : Prop :=
  «外国人» ⟨w.«日本国民たる要件を備える»⟩ «者» ∧ w.«帰化をした» «者» = true ∧ «第四条第二項の義務を満たす» w «者»

instance (w : «第四条の事実») (p : Ref «民法».«人») : Decidable («第四条第一項_帰化による日本の国籍の取得» w p) := by
  unfold «第四条第一項_帰化による日本の国籍の取得»; infer_instance

end «国籍法»
