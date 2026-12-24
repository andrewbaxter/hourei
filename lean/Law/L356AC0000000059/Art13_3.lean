import Horei
import Law.L356AC0000000059.Art2
import Law.L356AC0000000059.Art13_2
import Law.L356AC0000000059.Art13_4

/-! # 銀行法 第十三条の三（銀行の業務に係る禁止行為）

銀行がその業務に関してしてはならない行為（第一号〜第四号）と、第十三条の四に規定する特定預金等契約の締結の
業務に関しては第四号を除くことを符号化する。

読み方（関係による符号化。`Horei.Relation`）:

* **人** は `Ref «民法».«人»` である。銀行は第二条第一項の `«銀行»`、特定関係者は第十三条の二の `«特定関係者»`
  （銀行法施行令第四条の二の `«特定関係者の判断の事実»` で判断する。）による。
* **行為** は実体（`«第十三条の三の行為»`）である。行為をした者、業務に関するものであるか、行為が係る契約
  （第十三条の四の `«第十三条の四の契約»`。契約に係らない行為は none）、各号の告知・信用の供与と府令の該当は
  その行為の事実である（状況 `«第十三条の三の行為の事実»`。施行令第四条の二の `«特定関係者の判断の事実»` と
  第十三条の四の `«第十三条の四の特定預金等契約の事実»` を拡張する。）。参照符号化の行為の記録は、関係者の全体
  （`«関係者»`）と行為をした者の記録（`«主体»`）を値として含み、人を番号で指していたが、これらはなくなつた。
* 特定預金等契約であるかは、行為が係る契約について第十三条の四の `«第十三条の四の特定預金等契約»` で判断する。
* 「その業務に関し」は、行為が当該銀行の業務に関するものであるかを行為の事実とする。
* 第一号・第二号の「虚偽」「断定的判断」等は、そのような告知をしたかを行為の事実とする。
* 第三号の取引を行うことを条件とした業務を営む者は行為の事実（人の一覧。条件を付していなければ空）とした
  （参照符号化は番号一つの Option だつた。）。「当該銀行と内閣府令で定める密接な関係を有する者」は当該銀行と
  その者の間の委任事項の事実とした（参照符号化では行為の記録に番号の一覧として持たせていた。）。
* 第三号の除外（「顧客の保護に欠けるおそれがないものとして内閣府令で定めるもの」）、第四号の行為は内閣府令
  （銀行法施行規則第十四条の十一の二・第十四条の十一の三）への委任事項（`status "delegated"`）。
* 各号の行為の内容は銀行であることを問わない定義に置き、禁止は銀行であることとその業務に関することを加えた
  ものとする。禁止（「してはならない」）は、ある行為がこれに違反するかを判定する定義とする。罰則は本条にはない。
-/

open Horei

namespace «銀行法»

instrument "356AC0000000059" "356AC0000000059_20260812_508AC0000000064" "法律" "銀行法"

/-! ## 事実 -/

/-- 銀行がその業務に関してした一の行為（顧客への告知、信用の供与など）。 -/
@[provision "13_3/1", term "行為" context "次に掲げる行為（第十三条の四" en "act", entity]
structure «第十三条の三の行為» where
  deriving Repr, DecidableEq

/-- 第十三条の三の判断に必要な、銀行がした行為と、銀行と他の者の関係に関する事実。 -/
@[provision "13_3/1", situation]
structure «第十三条の三の行為の事実» extends «銀行法施行令».«特定関係者の判断の事実»,
    «第十三条の四の特定預金等契約の事実» where
  /-- 行為をした者（銀行であるかは第二条第一項で判断する。）。 -/
  «第十三条の三_行為をした者» : Ref «第十三条の三の行為» → Ref «民法».«人»
  /-- 柱書: 行為が当該者の業務に関するものであるか。 -/
  «第十三条の三_業務に関する行為である» : Ref «第十三条の三の行為» → Bool
  /-- 柱書括弧書: 行為が係る契約（特定預金等契約であるかは第十三条の四で判断する。契約に係らない行為は
  none）。 -/
  «第十三条の三_行為が係る契約» : Ref «第十三条の三の行為» → Option (Ref «第十三条の四の契約»)
  /-- 第一号: 顧客に対し、虚偽のことを告げたか。 -/
  «第十三条の三_顧客に対し虚偽のことを告げた» : Ref «第十三条の三の行為» → Bool
  /-- 第二号: 顧客に対し、不確実な事項について断定的判断を提供し、又は確実であると誤認させるおそれのある
  ことを告げたか。 -/
  «第十三条の三_顧客に対し断定的判断を提供し又は確実であると誤認させるおそれのあることを告げた» :
    Ref «第十三条の三の行為» → Bool
  /-- 第三号: 顧客に対し、信用を供与し、又は信用の供与を約したか。 -/
  «第十三条の三_顧客に対し信用を供与し又は信用の供与を約した» : Ref «第十三条の三の行為» → Bool
  /-- 第三号: 信用の供与の条件とした取引に係る業務を営む者（すべてを挙げる。取引を行うことを条件として
  いなければ空）。 -/
  «第十三条の三_信用の供与の条件とした取引に係る業務を営む者» : Ref «第十三条の三の行為» → List (Ref «民法».«人»)
  /-- 第三号: その者が当該銀行と内閣府令で定める密接な関係を有するか（委任事項）。 -/
  «第十三条の三_内閣府令で定める密接な関係を有する» :
    («当該銀行» : Ref «民法».«人») → («関係を有する者» : Ref «民法».«人») → Bool
  /-- 第三号括弧書: 顧客の保護に欠けるおそれがないものとして内閣府令で定めるものに該当するか（委任事項）。 -/
  «第十三条の三_顧客の保護に欠けるおそれがないものとして内閣府令で定めるものに該当する» :
    Ref «第十三条の三の行為» → Bool
  /-- 第四号: 顧客の保護に欠けるおそれがあるものとして内閣府令で定める行為に該当するか（委任事項）。 -/
  «第十三条の三_顧客の保護に欠けるおそれがあるものとして内閣府令で定める行為に該当する» :
    Ref «第十三条の三の行為» → Bool
attribute [provision "13_3/1", term "銀行は" en "the bank (the person doing the act)"] «銀行法».«第十三条の三の行為の事実».«第十三条の三_行為をした者»
attribute [provision "13_3/1", term "その業務に関し" en "in connection with its business"] «銀行法».«第十三条の三の行為の事実».«第十三条の三_業務に関する行為である»
attribute [provision "13_3/1", term "特定預金等契約の締結" en "conclusion of a specified deposit contract"] «銀行法».«第十三条の三の行為の事実».«第十三条の三_行為が係る契約»
attribute [provision "13_3/1/1", term "顧客に対し、虚偽のことを告げる" en "tell a customer something false"] «銀行法».«第十三条の三の行為の事実».«第十三条の三_顧客に対し虚偽のことを告げた»
attribute [provision "13_3/1/2", term "顧客に対し、不確実な事項について断定的判断を提供し、又は確実であると誤認させるおそれのあることを告げる" en "give a customer a conclusive judgment on uncertain matters or tell it something likely to make it believe they are certain"] «銀行法».«第十三条の三の行為の事実».«第十三条の三_顧客に対し断定的判断を提供し又は確実であると誤認させるおそれのあることを告げた»
attribute [provision "13_3/1/3", term "信用を供与し、又は信用の供与を約する" en "extend credit or promise to extend credit"] «銀行法».«第十三条の三の行為の事実».«第十三条の三_顧客に対し信用を供与し又は信用の供与を約した»
attribute [provision "13_3/1/3", term "営む業務に係る取引を行うことを条件として" en "on condition that the customer enters into transactions relating to the business conducted by"] «銀行法».«第十三条の三の行為の事実».«第十三条の三_信用の供与の条件とした取引に係る業務を営む者»
attribute [provision "13_3/1/3", term "当該銀行と内閣府令で定める密接な関係を有する者" en "person having a close relationship with the bank as specified by Cabinet Office Ordinance"] «銀行法».«第十三条の三の行為の事実».«第十三条の三_内閣府令で定める密接な関係を有する»
attribute [provision "13_3/1/3", term "顧客の保護に欠けるおそれがないものとして内閣府令で定めるもの" en "cases specified by Cabinet Office Ordinance as posing no risk to customer protection"] «銀行法».«第十三条の三の行為の事実».«第十三条の三_顧客の保護に欠けるおそれがないものとして内閣府令で定めるものに該当する»
attribute [provision "13_3/1/4", term "顧客の保護に欠けるおそれがあるものとして内閣府令で定める行為" en "acts specified by Cabinet Office Ordinance as posing a risk to customer protection"] «銀行法».«第十三条の三の行為の事実».«第十三条の三_顧客の保護に欠けるおそれがあるものとして内閣府令で定める行為に該当する»

/-! ## 柱書 -/

/-- 柱書: 行為をした者が銀行である（第二条第一項）。 -/
@[provision "13_3/1", term "銀行は" en "the bank"]
def «第十三条の三_行為をした者が銀行である» (w : «第十三条の三の行為の事実») (x : Ref «第十三条の三の行為») : Prop :=
  «銀行» w.«to銀行の事実» (w.«第十三条の三_行為をした者» x)

instance (w : «第十三条の三の行為の事実») (x : Ref «第十三条の三の行為») :
    Decidable («第十三条の三_行為をした者が銀行である» w x) := by
  unfold «第十三条の三_行為をした者が銀行である»; infer_instance

/-- 柱書: その業務に関する行為である。 -/
@[provision "13_3/1", term "その業務に関し" en "in connection with its business"]
def «第十三条の三_業務に関する行為» (w : «第十三条の三の行為の事実») (x : Ref «第十三条の三の行為») : Prop :=
  w.«第十三条の三_業務に関する行為である» x = true

instance (w : «第十三条の三の行為の事実») (x : Ref «第十三条の三の行為») :
    Decidable («第十三条の三_業務に関する行為» w x) := by
  unfold «第十三条の三_業務に関する行為»; infer_instance

/-- 柱書括弧書: 第十三条の四に規定する特定預金等契約の締結の業務に関する行為である（行為が係る契約について
同条の定義で判断する。）。 -/
@[provision "13_3/1", term "第十三条の四に規定する特定預金等契約の締結の業務に関しては"
    en "as regards the business of concluding specified deposit contracts prescribed in Article 13-4"]
def «第十三条の三_特定預金等契約の締結の業務に関する» (w : «第十三条の三の行為の事実») (x : Ref «第十三条の三の行為») :
    Prop :=
  ∃ c, w.«第十三条の三_行為が係る契約» x = some c ∧
    «第十三条の四の特定預金等契約» w.«to第十三条の四の特定預金等契約の事実» c

instance (w : «第十三条の三の行為の事実») (x : Ref «第十三条の三の行為») :
    Decidable («第十三条の三_特定預金等契約の締結の業務に関する» w x) := by
  unfold «第十三条の三_特定預金等契約の締結の業務に関する»; infer_instance

/-! ## 各号 -/

/-- 第一号: 顧客に対し、虚偽のことを告げる行為。 -/
@[provision "13_3/1/1", term "顧客に対し、虚偽のことを告げる行為" en "act of telling a customer something false"]
def «第十三条の三第一号_虚偽のことを告げる行為» (w : «第十三条の三の行為の事実») (x : Ref «第十三条の三の行為») :
    Prop :=
  w.«第十三条の三_顧客に対し虚偽のことを告げた» x = true

instance (w : «第十三条の三の行為の事実») (x : Ref «第十三条の三の行為») :
    Decidable («第十三条の三第一号_虚偽のことを告げる行為» w x) := by
  unfold «第十三条の三第一号_虚偽のことを告げる行為»; infer_instance

/-- 第二号: 顧客に対し、不確実な事項について断定的判断を提供し、又は確実であると誤認させるおそれのあること
を告げる行為。 -/
@[provision "13_3/1/2", term "顧客に対し、不確実な事項について断定的判断を提供し、又は確実であると誤認させるおそれのあることを告げる行為"
    en "act of giving a customer a conclusive judgment on uncertain matters or telling it something likely to make it believe they are certain"]
def «第十三条の三第二号_断定的判断の提供等» (w : «第十三条の三の行為の事実») (x : Ref «第十三条の三の行為») : Prop :=
  w.«第十三条の三_顧客に対し断定的判断を提供し又は確実であると誤認させるおそれのあることを告げた» x = true

instance (w : «第十三条の三の行為の事実») (x : Ref «第十三条の三の行為») :
    Decidable («第十三条の三第二号_断定的判断の提供等» w x) := by
  unfold «第十三条の三第二号_断定的判断の提供等»; infer_instance

/-- 第三号: 当該銀行と内閣府令で定める密接な関係を有する者（委任事項）。「関係を有する者」が「当該銀行」と
その関係を有する。 -/
@[provision "13_3/1/3", term "当該銀行と内閣府令で定める密接な関係を有する者"
    en "person in a close relationship with the bank specified by Cabinet Office Ordinance (Article 13-3)"
    status "delegated"]
def «第十三条の三第三号_内閣府令で定める密接な関係を有する者» (w : «第十三条の三の行為の事実»)
    («当該銀行» «関係を有する者» : Ref «民法».«人») : Prop :=
  w.«第十三条の三_内閣府令で定める密接な関係を有する» «当該銀行» «関係を有する者» = true

instance (w : «第十三条の三の行為の事実») (b q : Ref «民法».«人») :
    Decidable («第十三条の三第三号_内閣府令で定める密接な関係を有する者» w b q) := by
  unfold «第十三条の三第三号_内閣府令で定める密接な関係を有する者»; infer_instance

/-- 第三号: q が、当該銀行の特定関係者（第十三条の二）である。 -/
@[provision "13_3/1/3", term "当該銀行の特定関係者" en "specified related party of the bank"]
def «第十三条の三第三号_特定関係者である» (w : «第十三条の三の行為の事実») («当該銀行» q : Ref «民法».«人») : Prop :=
  «特定関係者» w.«to特定関係者の判断の事実» «当該銀行» q

instance (w : «第十三条の三の行為の事実») (b q : Ref «民法».«人») :
    Decidable («第十三条の三第三号_特定関係者である» w b q) := by
  unfold «第十三条の三第三号_特定関係者である»; infer_instance

/-- 第三号: q が、当該銀行又は当該銀行の特定関係者その他当該銀行と内閣府令で定める密接な関係を有する者で
ある。 -/
@[provision "13_3/1/3", term "当該銀行又は当該銀行の特定関係者その他当該銀行と内閣府令で定める密接な関係を有する者"
    en "the bank, a specified related party of the bank or another person having a close relationship with the bank as specified by Cabinet Office Ordinance"]
def «第十三条の三第三号_当該銀行又は密接な関係を有する者» (w : «第十三条の三の行為の事実»)
    («当該銀行» q : Ref «民法».«人») : Prop :=
  q = «当該銀行» ∨ «第十三条の三第三号_特定関係者である» w «当該銀行» q ∨
    «第十三条の三第三号_内閣府令で定める密接な関係を有する者» w «当該銀行» q

instance (w : «第十三条の三の行為の事実») (b q : Ref «民法».«人») :
    Decidable («第十三条の三第三号_当該銀行又は密接な関係を有する者» w b q) := by
  unfold «第十三条の三第三号_当該銀行又は密接な関係を有する者»; infer_instance

/-- 第三号括弧書: 顧客の保護に欠けるおそれがないものとして内閣府令で定めるもの（委任事項）。 -/
@[provision "13_3/1/3", term "顧客の保護に欠けるおそれがないものとして内閣府令で定めるもの"
    en "cases specified by Cabinet Office Ordinance as posing no risk to customer protection (tying by bank)"
    status "delegated"]
def «第十三条の三第三号の除外» (w : «第十三条の三の行為の事実») (x : Ref «第十三条の三の行為») : Prop :=
  w.«第十三条の三_顧客の保護に欠けるおそれがないものとして内閣府令で定めるものに該当する» x = true

instance (w : «第十三条の三の行為の事実») (x : Ref «第十三条の三の行為») :
    Decidable («第十三条の三第三号の除外» w x) := by
  unfold «第十三条の三第三号の除外»; infer_instance

/-- 第三号: 顧客に対し、当該銀行又は当該銀行の特定関係者その他当該銀行と内閣府令で定める密接な関係を有する者
の営む業務に係る取引を行うことを条件として、信用を供与し、又は信用の供与を約する行為（顧客の保護に欠ける
おそれがないものとして内閣府令で定めるものを除く。）。当該銀行は行為をした者である。 -/
@[provision "13_3/1/3", term "顧客に対し、当該銀行又は当該銀行の特定関係者その他当該銀行と内閣府令で定める密接な関係を有する者の営む業務に係る取引を行うことを条件として、信用を供与し、又は信用の供与を約する行為（顧客の保護に欠けるおそれがないものとして内閣府令で定めるものを除く。）"
    en "act of extending or promising credit to a customer on condition that it enters into transactions relating to the business of the bank, its specified related party or another closely related person (excluding cases specified by Cabinet Office Ordinance as posing no risk to customer protection)"]
def «第十三条の三第三号_取引を条件とする信用供与» (w : «第十三条の三の行為の事実») (x : Ref «第十三条の三の行為») :
    Prop :=
  unless'
    (w.«第十三条の三_顧客に対し信用を供与し又は信用の供与を約した» x = true ∧
      ∃ q ∈ w.«第十三条の三_信用の供与の条件とした取引に係る業務を営む者» x,
        «第十三条の三第三号_当該銀行又は密接な関係を有する者» w (w.«第十三条の三_行為をした者» x) q)
    («第十三条の三第三号の除外» w x)

instance (w : «第十三条の三の行為の事実») (x : Ref «第十三条の三の行為») :
    Decidable («第十三条の三第三号_取引を条件とする信用供与» w x) := by
  unfold «第十三条の三第三号_取引を条件とする信用供与»; infer_instance

/-- 第四号: 前三号に掲げるもののほか、顧客の保護に欠けるおそれがあるものとして内閣府令で定める行為
（委任事項）。 -/
@[provision "13_3/1/4", term "前三号に掲げるもののほか、顧客の保護に欠けるおそれがあるものとして内閣府令で定める行為"
    en "besides the acts in the preceding three items, acts specified by Cabinet Office Ordinance as posing a risk to customer protection (bank)"
    status "delegated"]
def «第十三条の三第四号_内閣府令で定める行為» (w : «第十三条の三の行為の事実») (x : Ref «第十三条の三の行為») : Prop :=
  w.«第十三条の三_顧客の保護に欠けるおそれがあるものとして内閣府令で定める行為に該当する» x = true

instance (w : «第十三条の三の行為の事実») (x : Ref «第十三条の三の行為») :
    Decidable («第十三条の三第四号_内閣府令で定める行為» w x) := by
  unfold «第十三条の三第四号_内閣府令で定める行為»; infer_instance

/-- 第一項各号: 次に掲げる行為（特定預金等契約の締結の業務に関しては、第四号に掲げる行為を除く。）のいずれか
に当たる（銀行であることを問わない内容）。 -/
@[provision "13_3/1", term "次に掲げる行為（第十三条の四に規定する特定預金等契約の締結の業務に関しては、第四号に掲げる行為を除く。）"
    en "the acts listed below (excluding the act in item 4 as regards the business of concluding specified deposit contracts prescribed in Article 13-4)"]
def «第十三条の三_各号に掲げる行為» (w : «第十三条の三の行為の事実») (x : Ref «第十三条の三の行為») : Prop :=
  «第十三条の三第一号_虚偽のことを告げる行為» w x ∨
  «第十三条の三第二号_断定的判断の提供等» w x ∨
  «第十三条の三第三号_取引を条件とする信用供与» w x ∨
  unless' («第十三条の三第四号_内閣府令で定める行為» w x) («第十三条の三_特定預金等契約の締結の業務に関する» w x)

instance (w : «第十三条の三の行為の事実») (x : Ref «第十三条の三の行為») :
    Decidable («第十三条の三_各号に掲げる行為» w x) := by
  unfold «第十三条の三_各号に掲げる行為»; infer_instance

/-- 第一項: 銀行は、その業務に関し、次に掲げる行為（第十三条の四に規定する特定預金等契約の締結の業務に関して
は、第四号に掲げる行為を除く。）をしてはならない。当該行為がこれに違反する。 -/
@[provision "13_3/1", term "銀行は、その業務に関し、次に掲げる行為（第十三条の四に規定する特定預金等契約の締結の業務に関しては、第四号に掲げる行為を除く。）をしてはならない"
    en "a bank must not, in connection with its business, commit the acts listed below (excluding the act in item 4 as regards the business of concluding specified deposit contracts prescribed in Article 13-4)"]
def «第十三条の三第一項に違反する» (w : «第十三条の三の行為の事実») (x : Ref «第十三条の三の行為») : Prop :=
  «第十三条の三_行為をした者が銀行である» w x ∧ «第十三条の三_業務に関する行為» w x ∧
    «第十三条の三_各号に掲げる行為» w x

instance (w : «第十三条の三の行為の事実») (x : Ref «第十三条の三の行為») :
    Decidable («第十三条の三第一項に違反する» w x) := by
  unfold «第十三条の三第一項に違反する»; infer_instance

end «銀行法»
