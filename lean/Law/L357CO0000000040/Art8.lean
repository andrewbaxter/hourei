import Horei
import Law.L356AC0000000059.Art43

/-! # 銀行法施行令 第八条（他業会社への転移等）

第一項（銀行法第四十三条第一項の「政令で定める場合」: 同項に規定する会社が清算手続中である場合又は特別
清算手続、破産手続、再生手続若しくは更生手続が裁判所に係属している場合）及び第二項（同条第二項において
準用する同条第一項の「政令で定める場合」への第一項の準用）を符号化する。

関係による符号化（`Horei.Relation`）:

* 会社は人（`Ref «民法».«人»`）であり、規定はその人を `«会社»` として受け取る。会社の手続の状況（清算手続中か、
  各手続が裁判所に係属しているか）はその会社の事実であり、状況 `«第八条の事実»` は法第四十三条の
  `«第四十三条の事実»`（第一項が読む第四十一条の事実と第二項の準用が読む第十六条の二の事実を既に含む。）を
  拡張して置く（一の規定は一の状況を読む。参照符号化は手続の状況の記録と法第四十三条の場面の記録を組にしていた。）。
  手続の状況は互いに排他的でない（清算中の会社に特別清算手続が係属するなど）ので、手続ごとの真偽とする。
  会社について清算・倒産の手続を問う共有の事実はまだないので本条で宣言する（共有の会社法・倒産法の事実が
  置かれたときはそれに移す。）。
* 「同項に規定する会社」は、法第四十三条第一項について、第四十一条第一号に該当して免許が効力を失つた銀行で
  あつた会社（`«第四十三条第一項_第四十一条第一号により免許が効力を失つた»`、免許が効力を失つた時の状況で判断
  する。）とする。第二項の準用では、法第四十三条第二項の、合併又は会社分割により銀行の預金又は定期積金等の
  債務を承継した銀行等以外の会社（`«第四十三条第二項_銀行等以外の会社が債務を承継した»`、承継の時の状況で
  判断する。）と読む。
* 法第四十三条は「政令で定める場合」を会社についての入力（`«第四十三条_政令で定める場合»`）としている。本条の
  `«第八条第一項_政令で定める場合に当たる»`・`«第八条第二項_政令で定める場合に当たる»` がそれに答える（それぞれ
  `defines part`。法第四十三条は本条に参照されるので本条を import できず、入力のままとなる。）。
-/

open Horei

namespace «銀行法施行令»

instrument "357CO0000000040" "357CO0000000040_20260525_507CO0000000244" "政令" "銀行法施行令"

/-! ## 事実 -/

/-- 第一項: 法第四十三条第一項に規定する会社（第二項の準用では同条第二項の会社）の手続の状況に関する事実
（法第四十三条の事実を拡張する。）。 -/
@[provision "8/1", situation]
structure «第八条の事実» extends «銀行法».«第四十三条の事実» where
  /-- その会社が清算手続中であるか。 -/
  «第八条_清算手続中である» : Ref «民法».«人» → Bool
  /-- その会社について特別清算手続が裁判所に係属しているか。 -/
  «第八条_特別清算手続が裁判所に係属している» : Ref «民法».«人» → Bool
  /-- その会社について破産手続が裁判所に係属しているか。 -/
  «第八条_破産手続が裁判所に係属している» : Ref «民法».«人» → Bool
  /-- その会社について再生手続が裁判所に係属しているか。 -/
  «第八条_再生手続が裁判所に係属している» : Ref «民法».«人» → Bool
  /-- その会社について更生手続が裁判所に係属しているか。 -/
  «第八条_更生手続が裁判所に係属している» : Ref «民法».«人» → Bool
attribute [provision "8/1", term "清算手続中である" en "is in liquidation proceedings"] «銀行法施行令».«第八条の事実».«第八条_清算手続中である»
attribute [provision "8/1", term "特別清算手続" "が裁判所に係属している" en "has special liquidation proceedings pending before a court"] «銀行法施行令».«第八条の事実».«第八条_特別清算手続が裁判所に係属している»
attribute [provision "8/1", term "破産手続" "が裁判所に係属している" en "has bankruptcy proceedings pending before a court"] «銀行法施行令».«第八条の事実».«第八条_破産手続が裁判所に係属している»
attribute [provision "8/1", term "再生手続" "が裁判所に係属している" en "has rehabilitation proceedings pending before a court"] «銀行法施行令».«第八条の事実».«第八条_再生手続が裁判所に係属している»
attribute [provision "8/1", term "更生手続が裁判所に係属している" en "has reorganization proceedings pending before a court"] «銀行法施行令».«第八条の事実».«第八条_更生手続が裁判所に係属している»

/-! ## 第一項 -/

/-- 第一項: 会社が清算手続中である場合又は特別清算手続、破産手続、再生手続若しくは更生手続が裁判所に係属
している場合。 -/
@[provision "8/1", term "清算手続中である場合又は特別清算手続、破産手続、再生手続若しくは更生手続が裁判所に係属している場合"
    en "where the company is in liquidation or special liquidation, bankruptcy, rehabilitation or reorganization proceedings are pending before a court"]
def «第八条_清算手続中又は倒産手続係属中» (w : «第八条の事実») («会社» : Ref «民法».«人») : Prop :=
  w.«第八条_清算手続中である» «会社» = true ∨
  w.«第八条_特別清算手続が裁判所に係属している» «会社» = true ∨
  w.«第八条_破産手続が裁判所に係属している» «会社» = true ∨
  w.«第八条_再生手続が裁判所に係属している» «会社» = true ∨
  w.«第八条_更生手続が裁判所に係属している» «会社» = true

instance (w : «第八条の事実») (p : Ref «民法».«人») : Decidable («第八条_清算手続中又は倒産手続係属中» w p) := by
  unfold «第八条_清算手続中又は倒産手続係属中»; infer_instance

/-- 第一項: 法第四十三条第一項に規定する政令で定める場合は、同項に規定する会社（第四十一条第一号に該当して
免許が効力を失つた銀行であつた会社。免許が効力を失つた時の状況で判断する。）について、清算手続中である場合又は
特別清算手続、破産手続、再生手続若しくは更生手続が裁判所に係属している場合とする。 -/
@[provision "8/1", term "法第四十三条第一項に規定する政令で定める場合は、同項に規定する会社について、清算手続中である場合又は特別清算手続、破産手続、再生手続若しくは更生手続が裁判所に係属している場合とする"
    en "the cases specified by Cabinet Order under Article 43(1) of the Act are, for the company prescribed in that paragraph, where it is in liquidation proceedings or special liquidation, bankruptcy, rehabilitation or reorganization proceedings are pending before a court", defines part «銀行法».«第四十三条_政令で定める場合»]
def «第八条第一項_政令で定める場合に当たる» (w : «第八条の事実») («会社» : Ref «民法».«人») : Prop :=
  «銀行法».«第四十三条第一項_第四十一条第一号により免許が効力を失つた» w.«to第四十三条の事実»
      w.«to第四十三条の事実» «会社» ∧
    «第八条_清算手続中又は倒産手続係属中» w «会社»

instance (w : «第八条の事実») (p : Ref «民法».«人») :
    Decidable («第八条第一項_政令で定める場合に当たる» w p) := by
  unfold «第八条第一項_政令で定める場合に当たる»; infer_instance

/-! ## 第二項 -/

/-- 第二項: 前項の規定の準用。 -/
@[provision "8/2", term "前項の規定は、法第四十三条第二項において準用する同条第一項に規定する政令で定める場合について準用する"
    en "the provisions of the preceding paragraph apply mutatis mutandis to the cases specified by Cabinet Order under Article 43(1) of the Act as applied mutatis mutandis under Article 43(2)", entity]
structure «第八条第二項の準用» where
deriving Repr, DecidableEq

/-- 第二項: 前項の規定は、法第四十三条第二項において準用する同条第一項に規定する政令で定める場合について
準用する。準用後の文言: 同条第二項において準用する同条第一項に規定する政令で定める場合は、同条第二項の会社
（合併又は会社分割により銀行の預金又は定期積金等の債務を承継した銀行等以外の会社。承継の時の状況で判断する。）
について、清算手続中である場合又は特別清算手続、破産手続、再生手続若しくは更生手続が裁判所に係属している場合と
する。 -/
@[provision "8/2", applies "8/1", term "法第四十三条第二項において準用する同条第一項に規定する政令で定める場合"
    en "cases specified by Cabinet Order under Article 43(1) of the Act as applied mutatis mutandis under Article 43(2)", defines part «銀行法».«第四十三条_政令で定める場合»]
def «第八条第二項_政令で定める場合に当たる» (w : «第八条の事実») («会社» : Ref «民法».«人») («承継» : Ref «銀行法».«第四十三条第二項の承継») : Prop :=
  «銀行法».«第四十三条第二項_銀行等以外の会社が債務を承継した» w.«to第四十三条の事実» w.«to第四十三条の事実» «会社» «承継» ∧
    «第八条_清算手続中又は倒産手続係属中» w «会社»

instance (w : «第八条の事実») (p : Ref «民法».«人») (k : Ref «銀行法».«第四十三条第二項の承継») :
    Decidable («第八条第二項_政令で定める場合に当たる» w p k) := by
  unfold «第八条第二項_政令で定める場合に当たる»; infer_instance

end «銀行法施行令»
