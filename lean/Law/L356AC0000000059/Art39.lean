import Horei
import Law.L129AC0000000089.Persons
import Law.L356AC0000000059.Art2

/-! # 銀行法 第三十九条（定款の解散事由の規定の効力）

銀行は、会社法第四百七十一条第一号及び第二号（解散の事由）の規定にかかわらず、同条第一号又は
第二号に掲げる事由によつては、解散しない。

* 会社法は未だ符号化されていない。同法第四百七十一条の各号の事由は列挙 `«会社法第四百七十一条の事由»` で問い、
  各号の語は会社法の本文（`tx/extorder/snapshots`）から写す（`status "external"`）。その者に同条各号の事由が
  生じたか（解散の事由）は、生じた事由の入力（生じていなければ none）を読むプレースホルダー
  `«会社法第四百七十一条の解散の事由»`（`-- PLACEHOLDER 417AC0000000086:471`）とする（旧符号化は本文にない
  「いずれの事由も生じていない」を列挙の値としていた。）。
* 株式会社であること、銀行であることは第二条の `«株式会社»`・`«銀行»` で判断する。
* 本条の効果は、会社法第四百七十一条による解散から、銀行について第一号・第二号の事由による解散を
  除くこととして表す（`«第三十九条_会社法第四百七十一条の事由によつては解散しない»`。本文の語のとおり否定形で
  名付け、解散するかはその否定で判断する。）。
* 同条各号の構成子は会社法の本文を引く（`applies "417AC0000000086:471/1/N"`）。

関係による符号化（`Horei.Relation`）:

* 解散するかが問われる者は人（`Ref «民法».«人»`）であり、規定はその人を役割の語（`«銀行»`、`«株式会社»`）で
  名付けた引数として受け取る（旧符号化では記録 `«第三十九条の事実»` の欄に第二条の `«主体»` を置いていた。）。
* その者に生じた会社法第四百七十一条各号の事由は、その人の事実（`«第三十九条の生じた事由»`）として
  `«第三十九条の事実»` に置く（第二条の `«銀行の事実»` と `«人及び法人の事実»` を拡張する。）。
-/

open Horei

namespace «銀行法»

instrument "356AC0000000059" "356AC0000000059_20260812_508AC0000000064" "法律" "銀行法"

/-- 会社法第四百七十一条: 株式会社に生じた事由が同条のどの号に掲げる事由か（各号の語は会社法の本文による。）。 -/
@[provision "39/1", term "会社法第四百七十一条" en "Article 471 of the Companies Act (its items)"]
inductive «会社法第四百七十一条の事由» where
  /-- 第一号: 定款で定めた存続期間の満了。 -/
  | «第一号_定款で定めた存続期間の満了»
  /-- 第二号: 定款で定めた解散の事由の発生。 -/
  | «第二号_定款で定めた解散の事由の発生»
  /-- 第三号: 株主総会の決議。 -/
  | «第三号_株主総会の決議»
  /-- 第四号: 合併（合併により当該株式会社が消滅する場合に限る。）。 -/
  | «第四号_合併»
  /-- 第五号: 破産手続開始の決定。 -/
  | «第五号_破産手続開始の決定»
  /-- 第六号: 第八百二十四条第一項又は第八百三十三条第一項の規定による解散を命ずる裁判。 -/
  | «第六号_解散を命ずる裁判»
  deriving Repr, DecidableEq
attribute [provision "39/1", applies "417AC0000000086:471/1/1", term "定款で定めた存続期間の満了" en "expiry of the duration specified in the articles of incorporation (Companies Act Art. 471(i))" status "external"] «銀行法».«会社法第四百七十一条の事由».«第一号_定款で定めた存続期間の満了»
attribute [provision "39/1", applies "417AC0000000086:471/1/2", term "定款で定めた解散の事由の発生" en "occurrence of a ground for dissolution specified in the articles of incorporation (Companies Act Art. 471(ii))" status "external"] «銀行法».«会社法第四百七十一条の事由».«第二号_定款で定めた解散の事由の発生»
attribute [provision "39/1", applies "417AC0000000086:471/1/3", term "株主総会の決議" en "resolution of a shareholders meeting (Companies Act Art. 471(iii))" status "external"] «銀行法».«会社法第四百七十一条の事由».«第三号_株主総会の決議»
attribute [provision "39/1", applies "417AC0000000086:471/1/4", term "合併（合併により当該株式会社が消滅する場合に限る。）" en "merger, limited to where the company disappears by it (Companies Act Art. 471(iv))" status "external"] «銀行法».«会社法第四百七十一条の事由».«第四号_合併»
attribute [provision "39/1", applies "417AC0000000086:471/1/5", term "破産手続開始の決定" en "order commencing bankruptcy proceedings (Companies Act Art. 471(v))" status "external"] «銀行法».«会社法第四百七十一条の事由».«第五号_破産手続開始の決定»
attribute [provision "39/1", applies "417AC0000000086:471/1/6", term "第八百二十四条第一項又は第八百三十三条第一項の規定による解散を命ずる裁判" en "judicial decision ordering dissolution under Art. 824(1) or 833(1) (Companies Act Art. 471(vi))" status "external"] «銀行法».«会社法第四百七十一条の事由».«第六号_解散を命ずる裁判»

/-- 第三十九条の判断に必要な、人に生じた解散の事由に関する事実（人ごと）。 -/
@[provision "39/1", situation]
structure «第三十九条の事実» extends «銀行の事実», «人及び法人の事実» where
  /-- その者に生じた会社法第四百七十一条各号の事由。生じていなければ none。 -/
  «第三十九条の生じた事由» : Ref «民法».«人» → Option «会社法第四百七十一条の事由»
attribute [provision "39/1", term "解散の事由" en "ground for dissolution (under Article 471 of the Companies Act) that has arisen"] «銀行法».«第三十九条の事実».«第三十九条の生じた事由»

-- PLACEHOLDER 417AC0000000086:471 «会社法第四百七十一条の解散の事由»
/-- 会社法第四百七十一条: 株式会社は、次に掲げる事由によつて解散する（同条各号の事由）。会社法が
符号化されるまでは、その者に同条各号のいずれかの事由が生じたことを入力から読む。 -/
@[provision "39/1", term "解散の事由" en "grounds for dissolution under Companies Act Article 471" status "external"]
def «会社法第四百七十一条の解散の事由» (w : «第三十九条の事実») («株式会社» : Ref «民法».«人») : Prop :=
  (w.«第三十九条の生じた事由» «株式会社»).isSome = true

instance (w : «第三十九条の事実») (p : Ref «民法».«人») : Decidable («会社法第四百七十一条の解散の事由» w p) := by
  unfold «会社法第四百七十一条の解散の事由»; infer_instance

/-- 第三十九条: 同条（会社法第四百七十一条）第一号又は第二号に掲げる事由。 -/
@[provision "39/1", term "同条第一号又は第二号に掲げる事由" en "the grounds listed in item 1 or 2 of that Article"]
def «第三十九条_同条第一号又は第二号に掲げる事由» (e : «会社法第四百七十一条の事由») : Prop :=
  e = .«第一号_定款で定めた存続期間の満了» ∨ e = .«第二号_定款で定めた解散の事由の発生»

instance (e : «会社法第四百七十一条の事由») :
    Decidable («第三十九条_同条第一号又は第二号に掲げる事由» e) := by
  unfold «第三十九条_同条第一号又は第二号に掲げる事由»; infer_instance

/-- 第三十九条: 銀行は、会社法第四百七十一条第一号及び第二号の規定にかかわらず、同条第一号又は
第二号に掲げる事由によつては、解散しない。 -/
@[provision "39/1", term "同条第一号又は第二号に掲げる事由によつては、解散しない" en "does not dissolve on the grounds in item 1 or 2 of Article 471 of the Companies Act"]
def «第三十九条_銀行は解散しない» (w : «第三十九条の事実») («銀行» : Ref «民法».«人») : Prop :=
  «銀行法».«銀行» w.«to銀行の事実» «銀行» ∧
  ∃ e ∈ (w.«第三十九条の生じた事由» «銀行»).toList, «第三十九条_同条第一号又は第二号に掲げる事由» e

instance (w : «第三十九条の事実») (p : Ref «民法».«人») : Decidable («第三十九条_銀行は解散しない» w p) := by
  unfold «第三十九条_銀行は解散しない»; infer_instance

/-- 第三十九条を適用した結果: その者は会社法第四百七十一条の事由によつては解散しない（株式会社でないか、同条の
事由が生じていないか、又は銀行であつて同条第一号若しくは第二号に掲げる事由によるとき。）。株式会社に同条の事由が
生じたときは、銀行について本条が除く場合を除き、解散する（この定義の否定）。 -/
@[provision "39/1", term "銀行は、会社法第四百七十一条第一号及び第二号（解散の事由）の規定にかかわらず、同条第一号又は第二号に掲げる事由によつては、解散しない"
    en "a bank does not dissolve on the grounds in item 1 or 2 of Article 471 of the Companies Act, notwithstanding those items"]
def «第三十九条_会社法第四百七十一条の事由によつては解散しない» (w : «第三十九条の事実»)
    («株式会社» : Ref «民法».«人») : Prop :=
  ¬ («銀行法».«株式会社» w.«to人及び法人の事実» «株式会社» ∧
      «会社法第四百七十一条の解散の事由» w «株式会社») ∨
    «第三十九条_銀行は解散しない» w «株式会社»

instance (w : «第三十九条の事実») (p : Ref «民法».«人») :
    Decidable («第三十九条_会社法第四百七十一条の事由によつては解散しない» w p) := by
  unfold «第三十九条_会社法第四百七十一条の事由によつては解散しない»; infer_instance

end «銀行法»
