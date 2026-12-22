import Horei
import Law.L129AC0000000089.Persons
import Law.L356AC0000000059.Art2
import Law.L357M50000040010.Art34_4

/-! # 銀行法 第五十二条の十六（外国銀行主要株主に対する法律の適用関係）

「外国銀行主要株主」（銀行の主要株主基準値以上の数の議決権の保有者であつて外国人又は外国法人であるもの）
の定義と、外国銀行主要株主に対しこの法律を適用する場合の特例・技術的読替えその他必要な事項の政令への委任
を符号化する。

* 主要株主基準値以上の数の議決権の保有者は第二条第十項の
  `«銀行の主要株主基準値以上の数の議決権の保有者»` による。
* 外国人（日本の国籍を有しない個人）はこの法令で定義されない借用概念で、銀行法施行規則第三十四条の四の
  定義 `«銀行法施行規則».«第三十四条の四の外国人»`（同条が国籍法の `«国籍法».«外国人»` を呼ぶ。）を用いる。
  外国法人は `«民法».«外国法人»` による。
* 政令で定める事項（銀行法施行令の該当条）は委任事項（`status "delegated"`）の入力とする。

読み方（関係による符号化。`Horei.Relation`）:

* 議決権の保有者と銀行は人（`Ref «民法».«人»`）であり、規定は第二条の状況 `«銀行主要株主の事実»` と、
  保有者・銀行を受け取る（参照符号化は関係者の記録の中の二つの主体と、本条固有の国籍の記録を問うていた。）。
  議決権の保有は第二条の事実、個人・法人・外国法人の別と日本の国籍を有するかは共有の事実
  `«民法».«人の事実»` による。本条は新たな事実を置かない。
* 政令で定める事項は人についての事実ではなく、この法律の規定の適用に関する一の事項である。その事項が政令で
  定めるものに当たるかは、人を含まない記録 `«第五十二条の十六_政令の定め»` の入力（規則の値の引数）とする。
-/


open Horei

namespace «銀行法»

instrument "356AC0000000059" "356AC0000000059_20260812_508AC0000000064" "法律" "銀行法"

-- lint: allow party 52_16/1 第一項の「外国人又は外国法人」は本条自らの «第五十二条の十六_外国人又は外国法人である»（施行規則第三十四条の四の外国人・民法の外国法人）で «外国銀行主要株主» が判断している。提案された施行令第十七条の二の三の «第十七条の二の三第八項_外国人又は外国法人» は長官権限の行使（«第十七条の二の三の事実»）に係る者について問う定義であり、法の本条の議決権の保有者には当てはまらない。

/-! ## 政令の定め -/

/-- 第一項: 政令で定める事項に関する入力（人を含まない。）。 -/
@[provision "52_16/1", term "政令で定める" en "what the Cabinet Order specifies"]
structure «第五十二条の十六_政令の定め» where
  /-- 外国銀行主要株主に対しこの法律を適用する場合における特例及び技術的読替えその他外国銀行主要株主に
  対するこの法律の規定の適用に関し必要な事項として政令で定めるものに当たるか（委任事項）。 -/
  «第五十二条の十六_政令で定める事項に当たる» : Bool
  deriving Repr, DecidableEq
attribute [provision "52_16/1", term "この法律を適用する場合における特例及び技術的読替えその他外国銀行主要株主に対するこの法律の規定の適用に関し必要な事項" en "special provisions, technical replacement of terms and other matters necessary for applying this Act to foreign major shareholders of a bank (is one of them)"] «銀行法».«第五十二条の十六_政令の定め».«第五十二条の十六_政令で定める事項に当たる»

/-! ## 第一項 -/

/-- 第一項: 議決権の保有者が外国人又は外国法人である。 -/
@[provision "52_16/1", term "外国人又は外国法人である" en "is a foreign national or a foreign juridical person"]
def «第五十二条の十六_外国人又は外国法人である» (w : «銀行主要株主の事実»)
    («議決権の保有者» : Ref «民法».«人») : Prop :=
  «銀行法施行規則».«第三十四条の四の外国人» w.«to子会社の事実».«to人及び法人の事実».«to人の事実»
      «議決権の保有者» ∨
    «民法».«外国法人» (w.«人としての事実» «議決権の保有者»)

instance (w : «銀行主要株主の事実») (h : Ref «民法».«人») :
    Decidable («第五十二条の十六_外国人又は外国法人である» w h) := by
  unfold «第五十二条の十六_外国人又は外国法人である»; infer_instance

/-- 第一項: 「外国銀行主要株主」とは、銀行の主要株主基準値以上の数の議決権の保有者であつて外国人又は外国
法人であるものをいう（この条において）。議決権の保有者は当該銀行の外国銀行主要株主である。 -/
@[provision "52_16/1", term "銀行の主要株主基準値以上の数の議決権の保有者であつて外国人又は外国法人であるもの（以下この条において「外国銀行主要株主」という"
    en "a holder of voting rights at or above the major shareholder threshold of a bank who is a foreign national or a foreign juridical person (\"foreign major shareholder of a bank\" in this Article)"]
def «外国銀行主要株主» (w : «銀行主要株主の事実») («議決権の保有者» «当該銀行» : Ref «民法».«人») : Prop :=
  «銀行の主要株主基準値以上の数の議決権の保有者» w «議決権の保有者» «当該銀行» ∧
    «第五十二条の十六_外国人又は外国法人である» w «議決権の保有者»

instance (w : «銀行主要株主の事実») (h b : Ref «民法».«人») : Decidable («外国銀行主要株主» w h b) := by
  unfold «外国銀行主要株主»; infer_instance

/-- 第一項: 外国銀行主要株主に対しこの法律を適用する場合における特例及び技術的読替えその他外国銀行主要
株主に対するこの法律の規定の適用に関し必要な事項は、政令で定める。 -/
@[provision "52_16/1", term "この法律を適用する場合における特例及び技術的読替えその他外国銀行主要株主に対するこの法律の規定の適用に関し必要な事項" en "special provisions, technical replacement of terms and other matters necessary for applying this Act to foreign major shareholders of a bank" status "delegated"]
def «第五十二条の十六_政令で定める事項» (g : «第五十二条の十六_政令の定め») : Prop :=
  g.«第五十二条の十六_政令で定める事項に当たる» = true

instance (g : «第五十二条の十六_政令の定め») : Decidable («第五十二条の十六_政令で定める事項» g) := by
  unfold «第五十二条の十六_政令で定める事項»; infer_instance

/-- 第一項: 外国銀行主要株主に対しこの法律を適用する場合において、政令で定める特例・技術的読替えその他の
事項が適用される（保有者が当該銀行の外国銀行主要株主であり、当該事項が政令で定めるものに当たる。）。 -/
@[provision "52_16/1", term "銀行の主要株主基準値以上の数の議決権の保有者であつて外国人又は外国法人であるもの（以下この条において「外国銀行主要株主」という。）に対しこの法律を適用する場合における特例及び技術的読替えその他外国銀行主要株主に対するこの法律の規定の適用に関し必要な事項は、政令で定める"
    en "Special provisions, technical replacement of terms and other matters necessary for applying this Act to holders of voting rights at or above the major shareholder threshold of a bank who are foreign nationals or foreign juridical persons are specified by Cabinet Order"]
def «第五十二条の十六_政令で定める事項が外国銀行主要株主に適用される» (w : «銀行主要株主の事実»)
    («外国銀行主要株主» «当該銀行» : Ref «民法».«人») (g : «第五十二条の十六_政令の定め») : Prop :=
  «銀行法».«外国銀行主要株主» w «外国銀行主要株主» «当該銀行» ∧ «第五十二条の十六_政令で定める事項» g

instance (w : «銀行主要株主の事実») (h b : Ref «民法».«人») (g : «第五十二条の十六_政令の定め») :
    Decidable («第五十二条の十六_政令で定める事項が外国銀行主要株主に適用される» w h b g) := by
  unfold «第五十二条の十六_政令で定める事項が外国銀行主要株主に適用される»; infer_instance

end «銀行法»
