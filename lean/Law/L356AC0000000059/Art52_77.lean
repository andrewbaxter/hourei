import Horei
import Law.L356AC0000000059.Art2

/-! # 銀行法 第五十二条の七十七（名称の使用制限）

指定紛争解決機関（第二条第二十四項）でない者による、名称又は商号中に指定紛争解決機関と誤認される
おそれのある文字を使用することの禁止を符号化する。「誤認されるおそれのある文字」は評価を要する概念
（`status "open"`）とする。

関係による符号化（`Horei.Relation`）: 名称又は商号を使用する者は `Ref «民法».«人»` であり、規定はその者を
`«指定紛争解決機関でない者»` として受け取る。その者が指定紛争解決機関であるかは第二条第二十四項の事実
（`«紛争解決等業務の事実»`）により、括弧書の指定の有無と文字の使用は、その者の事実として
`«第五十二条の七十七の事実»` に置く。

未符号化の規定（PLACEHOLDER、いずれも当該者についての事実とする。）:
* 金融商品取引法第百五十六条の三十九第一項の規定による指定を受けた者（括弧書）。
* 「その他これに類する者として政令で定めるもの」（銀行法施行令第十六条の十六: 無尽業法、兼営法、
  農業協同組合法、保険業法その他の法律の規定による指定を受けた者）。

罰則は罰則の条で定められ、この条では禁止違反の成立だけを判断する。 -/

open Horei

namespace «銀行法»

instrument "356AC0000000059" "356AC0000000059_20260812_508AC0000000064" "法律" "銀行法"

/-! ## 事実 -/

/-- 第五十二条の七十七第一項の判断に必要な、名称又は商号を使用する者に関する事実（人ごと）。
その者が指定紛争解決機関であるかは第二条第二十四項の事実による。 -/
@[provision "52_77/1", situation]
structure «第五十二条の七十七の事実» extends «紛争解決等業務の事実» where
  /-- 括弧書: その者が金融商品取引法第百五十六条の三十九第一項（紛争解決等業務を行う者の指定）の規定による
  指定を受けているか（同法は未符号化）。 -/
  «金融商品取引法第百五十六条の三十九第一項の規定による指定を受けている» : Ref «民法».«人» → Bool
  /-- 括弧書: その者が指定紛争解決機関に類する者として政令で定めるもの（無尽業法第三十五条の二第一項等の
  規定による指定を受けた者）に当たるか（委任事項）。 -/
  «指定紛争解決機関に類する者として政令で定めるものに当たる» : Ref «民法».«人» → Bool
  /-- その者がその名称又は商号中に指定紛争解決機関と誤認されるおそれのある文字を使用しているか（評価を要する）。 -/
  «名称又は商号中に指定紛争解決機関と誤認されるおそれのある文字を使用している» : Ref «民法».«人» → Bool
attribute [provision "52_77/1", term "金融商品取引法第百五十六条の三十九第一項の規定による指定を受けた者" en "person designated under Article 156-39, paragraph 1 of the Financial Instruments and Exchange Act"] «銀行法».«第五十二条の七十七の事実».«金融商品取引法第百五十六条の三十九第一項の規定による指定を受けている»
attribute [provision "52_77/1", term "これに類する者として政令で定めるもの" en "person similar to it as specified by Cabinet Order"] «銀行法».«第五十二条の七十七の事実».«指定紛争解決機関に類する者として政令で定めるものに当たる»
attribute [provision "52_77/1", term "その名称又は商号中に、指定紛争解決機関と誤認されるおそれのある文字を使用し" en "uses, in its name or trade name, characters likely to be mistaken for a designated dispute resolution organization"] «銀行法».«第五十二条の七十七の事実».«名称又は商号中に指定紛争解決機関と誤認されるおそれのある文字を使用している»

/-! ## 第一項 -/

-- PLACEHOLDER 323AC0000000025:156_39/1 «金融商品取引法第百五十六条の三十九第一項の規定による指定を受けた者»
/-- 括弧書: 金融商品取引法第百五十六条の三十九第一項の規定による指定を受けた者（同法は未符号化であり
入力とする。）。 -/
@[provision "52_77/1", term "金融商品取引法第百五十六条の三十九第一項の規定による指定を受けた者"
    en "person designated under Article 156-39, paragraph 1 of the Financial Instruments and Exchange Act"
    status "external"]
def «金融商品取引法第百五十六条の三十九第一項の規定による指定を受けた者»
    (w : «第五十二条の七十七の事実») (p : Ref «民法».«人») : Prop :=
  w.«金融商品取引法第百五十六条の三十九第一項の規定による指定を受けている» p = true

instance (w : «第五十二条の七十七の事実») (p : Ref «民法».«人») :
    Decidable («金融商品取引法第百五十六条の三十九第一項の規定による指定を受けた者» w p) := by
  unfold «金融商品取引法第百五十六条の三十九第一項の規定による指定を受けた者»; infer_instance

-- PLACEHOLDER 357CO0000000040:16_16 «第五十二条の七十七の政令で定めるもの»
-- 再配線しない: 銀行法施行令第十六条の十六（Law.L357CO0000000040.Art16_16）が本モジュールを import する（循環）。
-- 同条は `-- defines` 行でこの定義に答える。
/-- 括弧書: その他これに類する者として政令で定めるもの（銀行法施行令第十六条の十六。未符号化であり
入力とする。）。 -/
@[provision "52_77/1", term "これに類する者として政令で定めるもの" en "person similar to a designated dispute resolution organization as specified by Cabinet Order" status "delegated"]
def «第五十二条の七十七の政令で定めるもの» (w : «第五十二条の七十七の事実») (p : Ref «民法».«人») : Prop :=
  w.«指定紛争解決機関に類する者として政令で定めるものに当たる» p = true

instance (w : «第五十二条の七十七の事実») (p : Ref «民法».«人») :
    Decidable («第五十二条の七十七の政令で定めるもの» w p) := by
  unfold «第五十二条の七十七の政令で定めるもの»; infer_instance

/-- 第一項: 指定紛争解決機関と誤認されるおそれのある文字（評価を要する概念）。 -/
@[provision "52_77/1", term "その名称又は商号中に、指定紛争解決機関と誤認されるおそれのある文字を使用し"
    en "uses, in its name or trade name, characters likely to be mistaken for a designated dispute resolution organization"
    status "open"]
def «第五十二条の七十七_指定紛争解決機関と誤認されるおそれのある文字を使用する»
    (w : «第五十二条の七十七の事実») (p : Ref «民法».«人») : Prop :=
  w.«名称又は商号中に指定紛争解決機関と誤認されるおそれのある文字を使用している» p = true

instance (w : «第五十二条の七十七の事実») (p : Ref «民法».«人») :
    Decidable («第五十二条の七十七_指定紛争解決機関と誤認されるおそれのある文字を使用する» w p) := by
  unfold «第五十二条の七十七_指定紛争解決機関と誤認されるおそれのある文字を使用する»; infer_instance

/-- 第一項: 指定紛争解決機関でない者（金融商品取引法第百五十六条の三十九第一項の規定による指定を受けた者
その他これに類する者として政令で定めるものを除く。）は、その名称又は商号中に、指定紛争解決機関と誤認
されるおそれのある文字を使用してはならない。これに当たる者がそのような文字を使用していれば、本項に
違反する。 -/
@[provision "52_77/1", term "指定紛争解決機関でない者（金融商品取引法第百五十六条の三十九第一項の規定による指定を受けた者その他これに類する者として政令で定めるものを除く。）は、その名称又は商号中に、指定紛争解決機関と誤認されるおそれのある文字を使用してはならない" en "a person that is not a designated dispute resolution organization (excluding a person designated under Article 156-39, paragraph 1 of the Financial Instruments and Exchange Act and other similar persons specified by Cabinet Order) must not use, in its name or trade name, characters likely to be mistaken for a designated dispute resolution organization"]
def «第五十二条の七十七違反» (w : «第五十二条の七十七の事実») («指定紛争解決機関でない者» : Ref «民法».«人») :
    Prop :=
  ¬ «指定紛争解決機関» w.«to紛争解決等業務の事実» «指定紛争解決機関でない者» ∧
  ¬ «金融商品取引法第百五十六条の三十九第一項の規定による指定を受けた者» w «指定紛争解決機関でない者» ∧
  ¬ «第五十二条の七十七の政令で定めるもの» w «指定紛争解決機関でない者» ∧
  «第五十二条の七十七_指定紛争解決機関と誤認されるおそれのある文字を使用する» w «指定紛争解決機関でない者»

instance (w : «第五十二条の七十七の事実») (p : Ref «民法».«人») : Decidable («第五十二条の七十七違反» w p) := by
  unfold «第五十二条の七十七違反»; infer_instance

end «銀行法»
