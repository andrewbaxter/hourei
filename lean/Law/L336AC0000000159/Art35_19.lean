import Horei
import Law.L129AC0000000089.Persons
import Law.L323AC0000000120.Organs
import Law.L336AC0000000159.Art35_18

/-!
# 割賦販売法 第三十五条の十九（社員名簿の縦覧等） — 社員名簿の縦覧義務、認定割賦販売協会・会員の名称の使用制限

* 第一項: 認定割賦販売協会（第三十五条の十八第二項の `«認定割賦販売協会»`）の、社員名簿を公衆の縦覧に
  供する義務。期限の定めのない継続的な義務（`.continuing`）で、特定の者に対して負うものではない。
* 第二項: 認定割賦販売協会でない者が、名称又は商号中に認定割賦販売協会と誤認されるおそれのある文字を
  用いることの禁止。認定割賦販売協会であるかは同条の定義で判断する。
* 第三項: 認定割賦販売協会に加入していない者が、名称又は商号中に認定割賦販売協会会員と誤認されるおそれの
  ある文字を用いることの禁止。加入しているかは、状況の人（`«この状況の人»`）のうちに、その者を会員（第三十五条の
  十八の `«会員»`: 認定割賦販売協会の社員である割賦販売業者等）とする認定割賦販売協会があるかで判断する（会員は
  割賦販売業者等に限られるので、割賦販売業者等でない者は加入していない者に当たる。）。

読み方（関係による符号化。`Horei.Relation`）:

* 協会、名称を用いる者は人（`Ref «民法».«人»`）であり、規定は状況 `«第三十五条の十九の事実»`（第三十五条の十八の
  `«認定割賦販売協会の事実»` を拡張する。）とその人を受け取る。社員名簿を縦覧に供しているか、名称又は商号中に
  誤認されるおそれのある文字を用いているかは、その人についての事実とする（参照符号化は協会・名称を用いる者の
  記録と、その者が社員である法人の記録の一覧を持つ記録だつた。社員である法人の一覧は、状況の人のうち、
  第三十五条の十八の `«一般社団法人の社員»` にその者を挙げる者として求める。）。

「誤認されるおそれのある文字」は評価を要する概念（`status "open"`）とする。罰則は第五十三条の三・第五十五条の
三で定められ、この条では義務の発生とその履行、禁止違反の成立だけを判断する。
-/

open Horei

namespace «割賦販売法»

instrument "336AC0000000159" "336AC0000000159_20250601_504AC0000000068" "法律" "割賦販売法"

/-! ## 事実 -/

/-- 第三十五条の十九: 社員名簿の縦覧と、名称又は商号中の文字の使用に関する、人についての事実。 -/
@[provision "35_19", situation]
structure «第三十五条の十九の事実» extends «認定割賦販売協会の事実» where
  /-- 第一項: その者（協会）が社員名簿を公衆の縦覧に供しているか。 -/
  «第三十五条の十九_社員名簿を公衆の縦覧に供している» : Ref «民法».«人» → Bool
  /-- 第二項: その者がその名称又は商号中に、認定割賦販売協会と誤認されるおそれのある文字を用いているか
  （評価を要する）。 -/
  «第三十五条の十九_名称又は商号中に認定割賦販売協会と誤認されるおそれのある文字を用いている» :
    Ref «民法».«人» → Bool
  /-- 第三項: その者がその名称又は商号中に、認定割賦販売協会会員と誤認されるおそれのある文字を用いているか
  （評価を要する）。 -/
  «第三十五条の十九_名称又は商号中に認定割賦販売協会会員と誤認されるおそれのある文字を用いている» :
    Ref «民法».«人» → Bool
attribute [provision "35_19/1", term "公衆の縦覧に供" en "makes (its member list) available for public inspection"] «割賦販売法».«第三十五条の十九の事実».«第三十五条の十九_社員名簿を公衆の縦覧に供している»
attribute [provision "35_19/2", term "その名称又は商号中に、認定割賦販売協会と誤認されるおそれのある文字を用い" en "uses in its name or trade name characters likely to be mistaken for a certified installment sales association"] «割賦販売法».«第三十五条の十九の事実».«第三十五条の十九_名称又は商号中に認定割賦販売協会と誤認されるおそれのある文字を用いている»
attribute [provision "35_19/3", term "その名称又は商号中に、認定割賦販売協会会員と誤認されるおそれのある文字を用い" en "uses in its name or trade name characters likely to be mistaken for a member of a certified installment sales association"] «割賦販売法».«第三十五条の十九の事実».«第三十五条の十九_名称又は商号中に認定割賦販売協会会員と誤認されるおそれのある文字を用いている»

namespace «第三十五条の十九»

/-! ## 第一項 社員名簿の縦覧 -/

/-- 第一項: 認定割賦販売協会は、社員名簿を公衆の縦覧に供しなければならない（期限の定めのない継続的な義務。特定の
者に対して負うものではない。）。 -/
@[provision "35_19/1", term "認定割賦販売協会は、社員名簿を公衆の縦覧に供しなければならない"
    en "a certified installment sales association shall make its member list available for public inspection"]
def «第一項の義務» (w : «第三十五条の十九の事実») («認定割賦販売協会» : Ref «民法».«人») :
    Option (Duty «民法».«人» «国家行政組織法».«行政機関») :=
  if «割賦販売法».«認定割賦販売協会» w.«to認定割賦販売協会の事実» «認定割賦販売協会» then
    some { obligor := .person «認定割賦販売協会», owedTo := .none, deadline := .continuing }
  else none

/-- 第一項: 義務が生じているときは、社員名簿を公衆の縦覧に供している。 -/
@[provision "35_19/1"]
def «第一項の義務を満たす» (w : «第三十五条の十九の事実») («認定割賦販売協会» : Ref «民法».«人») : Prop :=
  ∀ _d ∈ («第一項の義務» w «認定割賦販売協会»).toList,
    w.«第三十五条の十九_社員名簿を公衆の縦覧に供している» «認定割賦販売協会» = true

instance (w : «第三十五条の十九の事実») (p : Ref «民法».«人») : Decidable («第一項の義務を満たす» w p) := by
  unfold «第一項の義務を満たす»; infer_instance

/-! ## 第二項 認定割賦販売協会の名称の使用制限 -/

/-- 第二項: 名称又は商号中に、認定割賦販売協会と誤認されるおそれのある文字を用いる（評価を要する概念）。 -/
@[provision "35_19/2", term "認定割賦販売協会と誤認されるおそれのある文字"
    en "characters likely to be mistaken for a certified installment sales association" status "open"]
def «認定割賦販売協会と誤認されるおそれのある文字を用いる» (w : «第三十五条の十九の事実») («者» : Ref «民法».«人») :
    Prop :=
  w.«第三十五条の十九_名称又は商号中に認定割賦販売協会と誤認されるおそれのある文字を用いている» «者» = true

instance (w : «第三十五条の十九の事実») (p : Ref «民法».«人») :
    Decidable («認定割賦販売協会と誤認されるおそれのある文字を用いる» w p) := by
  unfold «認定割賦販売協会と誤認されるおそれのある文字を用いる»; infer_instance

/-- 第二項: 認定割賦販売協会でない者は、その名称又は商号中に、認定割賦販売協会と誤認されるおそれのある文字を
用いてはならない。これに当たる者がそのような文字を用いていれば、本項に違反する。 -/
@[provision "35_19/2", term "認定割賦販売協会でない者は、その名称又は商号中に、認定割賦販売協会と誤認されるおそれのある文字を用いてはならない"
    en "a person that is not a certified installment sales association shall not use in its name or trade name characters likely to be mistaken for one"]
def «第二項違反» (w : «第三十五条の十九の事実») («認定割賦販売協会でない者» : Ref «民法».«人») : Prop :=
  ¬ «割賦販売法».«認定割賦販売協会» w.«to認定割賦販売協会の事実» «認定割賦販売協会でない者» ∧
    «認定割賦販売協会と誤認されるおそれのある文字を用いる» w «認定割賦販売協会でない者»

instance (w : «第三十五条の十九の事実») (p : Ref «民法».«人») : Decidable («第二項違反» w p) := by
  unfold «第二項違反»; infer_instance

/-! ## 第三項 認定割賦販売協会会員の名称の使用制限 -/

/-- 第三項: 認定割賦販売協会に加入していない（状況の人のうちに、その者を会員とする認定割賦販売協会がない。）。 -/
@[provision "35_19/3", term "認定割賦販売協会に加入していない"
    en "not having joined a certified installment sales association"]
def «認定割賦販売協会に加入していない» (w : «第三十五条の十九の事実») («者» : Ref «民法».«人») : Prop :=
  ¬ ∃ a ∈ w.«この状況の人», «会員» w.«to認定割賦販売協会の事実» a «者»

instance (w : «第三十五条の十九の事実») (p : Ref «民法».«人») :
    Decidable («認定割賦販売協会に加入していない» w p) := by
  unfold «認定割賦販売協会に加入していない»; infer_instance

/-- 第三項: 名称又は商号中に、認定割賦販売協会会員と誤認されるおそれのある文字を用いる（評価を要する概念）。 -/
@[provision "35_19/3", term "認定割賦販売協会会員と誤認されるおそれのある文字"
    en "characters likely to be mistaken for a member of a certified installment sales association"
    status "open"]
def «認定割賦販売協会会員と誤認されるおそれのある文字を用いる» (w : «第三十五条の十九の事実») («者» : Ref «民法».«人») :
    Prop :=
  w.«第三十五条の十九_名称又は商号中に認定割賦販売協会会員と誤認されるおそれのある文字を用いている» «者» = true

instance (w : «第三十五条の十九の事実») (p : Ref «民法».«人») :
    Decidable («認定割賦販売協会会員と誤認されるおそれのある文字を用いる» w p) := by
  unfold «認定割賦販売協会会員と誤認されるおそれのある文字を用いる»; infer_instance

/-- 第三項: 認定割賦販売協会に加入していない者は、その名称又は商号中に、認定割賦販売協会会員と誤認される
おそれのある文字を用いてはならない。これに当たる者がそのような文字を用いていれば、本項に違反する。 -/
@[provision "35_19/3", term "認定割賦販売協会に加入していない者は、その名称又は商号中に、認定割賦販売協会会員と誤認されるおそれのある文字を用いてはならない"
    en "a person that has not joined a certified installment sales association shall not use in its name or trade name characters likely to be mistaken for a member of one"]
def «第三項違反» (w : «第三十五条の十九の事実») («者» : Ref «民法».«人») : Prop :=
  «認定割賦販売協会に加入していない» w «者» ∧
    «認定割賦販売協会会員と誤認されるおそれのある文字を用いる» w «者»

instance (w : «第三十五条の十九の事実») (p : Ref «民法».«人») : Decidable («第三項違反» w p) := by
  unfold «第三項違反»; infer_instance

end «第三十五条の十九»

end «割賦販売法»
