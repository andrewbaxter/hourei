import Horei
import Law.L356AC0000000059.Art33

/-! # 銀行法施行令 第七条（合併等の場合に各別に異議の催告をすることを要しない債権者）

* 第一項: 法第三十三条、第三十三条の二第一項、第三十四条第一項及び第三十五条第一項ただし書に規定する政令で
  定める債権者は、保護預り契約に係る債権者その他の銀行の業務に係る多数人を相手方とする定型的契約の債権者で
  内閣府令で定めるものとする。

法第三十三条の `«銀行法».«政令で定める債権者»`（法第三十三条の二・第三十四条・第三十五条も同じ定義を用いる。）の
入力に答える（`defines` 属性）。債権者の債権の発生原因である契約の別を列挙型で問い、保護預り契約は銀行の業務に
係る多数人を相手方とする定型的契約の例示として常にこれに含める。そのうち内閣府令で定めるもの（銀行法施行規則
第二十四条）に当たるかは委任事項（`status "delegated"`）の入力とする。

読み方（関係による符号化。`Horei.Relation`）: 債権者は人（`Ref «民法».«人»`）であり、債権に係る契約の別と
内閣府令で定めるものに該当するかはその人の事実として、法第三十三条の `«第三十三条の債権者の事実»` を
拡張する `«第七条の債権者の事実»` に置く（旧符号化は一の債権者の記録 `«第七条の債権者»` で問うていた。）。
-/

open Horei «銀行法»

namespace «銀行法施行令»

instrument "357CO0000000040" "357CO0000000040_20260525_507CO0000000244" "政令" "銀行法施行令"

/-! ## 事実 -/

/-- 第一項: 合併等の場合に異議の催告の相手方となりうる債権者に関する事実（人ごと）。 -/
@[provision "7/1", situation]
structure «第七条の債権者の事実» extends «第三十三条の債権者の事実» where
  /-- その債権者が、銀行の業務に係る多数人を相手方とする定型的契約の債権者であるか（保護預り契約に係る
  債権者はその一例である。）。 -/
  «第七条_定型的契約の債権者である» : Ref «民法».«人» → Bool
  /-- その債権者が、定型的契約の債権者のうち内閣府令で定めるものに該当するか（委任事項。府令が符号化
  されるまでは入力とする。定型的契約の債権者である場合に限つて問う。）。 -/
  «第七条_内閣府令で定める債権者に該当する» : Ref «民法».«人» → Bool
attribute [provision "7/1", term "銀行の業務に係る多数人を相手方とする定型的契約の債権者" en "is a creditor under a standard-form contract with many counterparties in the bank's business"] «銀行法施行令».«第七条の債権者の事実».«第七条_定型的契約の債権者である»
attribute [provision "7/1", term "内閣府令で定めるもの" en "falls under those specified by Cabinet Office Order"] «銀行法施行令».«第七条の債権者の事実».«第七条_内閣府令で定める債権者に該当する»

/-! ## 第一項 -/

/-- 第一項: 保護預り契約に係る債権者その他の銀行の業務に係る多数人を相手方とする定型的契約の債権者である
（「Aその他のB」: 保護預り契約に係る債権者は定型的契約の債権者の一例。）。 -/
@[provision "7/1", term "保護預り契約に係る債権者その他の銀行の業務に係る多数人を相手方とする定型的契約の債権者"
    en "creditor under a safe custody contract or other a standard-form contract with many counterparties in the bank's business"]
def «第七条_銀行の業務に係る多数人を相手方とする定型的契約の債権者» (w : «第七条の債権者の事実»)
    («債権者» : Ref «民法».«人») : Prop :=
  w.«第七条_定型的契約の債権者である» «債権者» = true

instance (w : «第七条の債権者の事実») (p : Ref «民法».«人») :
    Decidable («第七条_銀行の業務に係る多数人を相手方とする定型的契約の債権者» w p) := by
  unfold «第七条_銀行の業務に係る多数人を相手方とする定型的契約の債権者»; infer_instance

/-- 第一項: 定型的契約の債権者で内閣府令で定めるもの（委任事項。府令が符号化されるまでは入力とする。）。 -/
@[provision "7/1", term "内閣府令で定めるもの"
    en "those specified by Cabinet Office Ordinance" status "delegated"]
def «第七条_内閣府令で定める債権者» (w : «第七条の債権者の事実») («債権者» : Ref «民法».«人») : Prop :=
  w.«第七条_内閣府令で定める債権者に該当する» «債権者» = true

instance (w : «第七条の債権者の事実») (p : Ref «民法».«人») : Decidable («第七条_内閣府令で定める債権者» w p) := by
  unfold «第七条_内閣府令で定める債権者»; infer_instance

/-- 第一項: 法第三十三条、第三十三条の二第一項、第三十四条第一項及び第三十五条第一項ただし書に規定する政令で
定める債権者は、保護預り契約に係る債権者その他の銀行の業務に係る多数人を相手方とする定型的契約の債権者で
内閣府令で定めるものとする。 -/
@[provision "7/1", term "法第三十三条、第三十三条の二第一項、第三十四条第一項及び第三十五条第一項ただし書に規定する政令で定める債権者は、保護預り契約に係る債権者その他の銀行の業務に係る多数人を相手方とする定型的契約の債権者で内閣府令で定めるものとする" en "the creditors specified by Cabinet Order under Articles 33, 33-2(1), 34(1) and the proviso to 35(1) of the Act are creditors under a safe custody contract or other standard-form contract with many counterparties in the bank's business that are specified by Cabinet Office Order", defines «銀行法».«政令で定める債権者»]
def «第七条_政令で定める債権者» (w : «第七条の債権者の事実») («債権者» : Ref «民法».«人») : Prop :=
  «第七条_銀行の業務に係る多数人を相手方とする定型的契約の債権者» w «債権者» ∧
  «第七条_内閣府令で定める債権者» w «債権者»

instance (w : «第七条の債権者の事実») (p : Ref «民法».«人») : Decidable («第七条_政令で定める債権者» w p) := by
  unfold «第七条_政令で定める債権者»; infer_instance

end «銀行法施行令»
