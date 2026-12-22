import Horei
import Law.L356AC0000000059.Art2
import Law.L356AC0000000059.Art13_4

/-! # 銀行法施行規則 第十四条の十一の十（特定投資家以外の顧客である法人が特定投資家とみなされる場合の期限日）

法第十三条の四において準用する金融商品取引法第三十四条の三第二項後段（期限日は承諾日から起算して一年を経過する
日（内閣府令で定める場合にあつては、当該経過する日前で内閣府令で定める日）としなければならない。）の「内閣府令で
定める場合」（第一項）と「内閣府令で定める日」（第二項）を符号化する。

読み方（関係による符号化。`Horei.Relation`）:

* 一定の日を定めて公表するのは銀行であり、規則は銀行を `Ref «民法».«人»` として受け取る（銀行であるかは法第二条
  第一項の `«銀行法».«銀行»`）。銀行が定めた一定の日とその公表は、その銀行についての事実である。銀行は一定の日を
  複数定めることがある（第二項「前項の規定により定めた日であつて…のうち最も遅い日」）ので、定めた日のすべてを
  問う。参照符号化は定めた者（旧第二条の `«主体»`）を公表の記録に持つていた。
* 「営業所の公衆の見やすい場所への掲示その他の適切な方法」は判断を要する語であり、`status "open"` の入力とする。
* 第二項の「承諾日」は法第十三条の四において準用する金融商品取引法第三十四条の三第二項第一号の承諾日（その申出の
  `«第十三条の四_特定投資家として取り扱う申出を承諾した日»`）であり、規則の値の入力 `«承諾日»` とする。「承諾日から
  起算して一年以内の日」は承諾日以後、承諾日から起算して一年を経過する日（`Period.endFrom a (.years 1)`。法第十三条
  の四の `«第十三条の四_第三十四条の三の期限日とすべき日»` と同じ数え方）以前の日とする。
* 本条は法第十三条の四の符号化が申出についての委任事項の事実として読む
  `«第十三条の四_第三十四条の三第二項の内閣府令で定める期限日»`（内閣府令で定める場合に当たるときの内閣府令で
  定める日、当たらなければ none）に答える（`defines`）。その申出の銀行と承諾日について求める。
  「期限日」「承諾日」の定義は法第十三条の四（金融商品取引法第三十四条の三第二項）による。
-/


open Horei

namespace «銀行法施行規則»

instrument "357M50000040010" "357M50000040010_20260930_508M60000002086" "府省令" "銀行法施行規則"

/-! ## 事実 -/

/-- 第一項: 銀行が定めた一定の日と、その公表に関する事実（銀行ごと）。 -/
@[provision "14_11_10/1", situation]
structure «第十四条の十一の十の期限日の公表の事実» extends «銀行法».«銀行の事実» where
  /-- 第一項: その銀行が定めた一定の日（すべてを挙げる。定めていなければ空）。 -/
  «第十四条の十一の十_銀行が定めた一定の日» : Ref «民法».«人» → List Date
  /-- 第一項第一号: 当該日を公表しているか。 -/
  «第十四条の十一の十_当該日を公表している» : Ref «民法».«人» → Bool
  /-- 第一項第二号: 次項に規定する日を期限日とする旨を公表しているか。 -/
  «第十四条の十一の十_次項に規定する日を期限日とする旨を公表している» : Ref «民法».«人» → Bool
  /-- 第一項: その公表が、当該銀行の営業所の公衆の見やすい場所への掲示その他の適切な方法によるものであるか
  （判断を要する。）。 -/
  «第十四条の十一の十_営業所の公衆の見やすい場所への掲示その他の適切な方法による» : Ref «民法».«人» → Bool
attribute [provision "14_11_10/1", term "銀行が一定の日を定め" en "the bank sets a certain date"] «銀行法施行規則».«第十四条の十一の十の期限日の公表の事実».«第十四条の十一の十_銀行が定めた一定の日»
attribute [provision "14_11_10/1/1", term "当該日" en "the said date (published)"] «銀行法施行規則».«第十四条の十一の十の期限日の公表の事実».«第十四条の十一の十_当該日を公表している»
attribute [provision "14_11_10/1/2", term "次項に規定する日を期限日（法第十三条の四において準用する金融商品取引法第三十四条の三第二項第二号に規定する期限日をいう。次条第二項第一号及び第十四条の十一の十二において同じ。）とする旨" en "that the date provided in the following paragraph is the expiry date (published)"] «銀行法施行規則».«第十四条の十一の十の期限日の公表の事実».«第十四条の十一の十_次項に規定する日を期限日とする旨を公表している»
attribute [provision "14_11_10/1", term "当該銀行の営業所の公衆の見やすい場所への掲示その他の適切な方法" en "posting in a place easily visible to the public at the bank's business offices or another appropriate method"] «銀行法施行規則».«第十四条の十一の十の期限日の公表の事実».«第十四条の十一の十_営業所の公衆の見やすい場所への掲示その他の適切な方法による»

/-! ## 第一項 内閣府令で定める場合 -/

/-- 第一項: 当該銀行の営業所の公衆の見やすい場所への掲示その他の適切な方法（判断を要する。）。 -/
@[provision "14_11_10/1", term "当該銀行の営業所の公衆の見やすい場所への掲示その他の適切な方法"
    en "posting in a place easily visible to the public at the bank's business offices or another appropriate method"
    status "open"]
def «第十四条の十一の十_適切な方法による公表» (w : «第十四条の十一の十の期限日の公表の事実»)
    («銀行» : Ref «民法».«人») : Prop :=
  w.«第十四条の十一の十_営業所の公衆の見やすい場所への掲示その他の適切な方法による» «銀行» = true

instance (w : «第十四条の十一の十の期限日の公表の事実») (p : Ref «民法».«人») :
    Decidable («第十四条の十一の十_適切な方法による公表» w p) := by
  unfold «第十四条の十一の十_適切な方法による公表»; infer_instance

/-- 第一項: 法第十三条の四において準用する金融商品取引法第三十四条の三第二項に規定する内閣府令で定める場合は、
銀行が一定の日を定め、次に掲げる事項を当該銀行の営業所の公衆の見やすい場所への掲示その他の適切な方法により
公表している場合とする。 -/
@[provision "14_11_10/1", term "法第十三条の四において準用する金融商品取引法第三十四条の三第二項に規定する内閣府令で定める場合は、銀行が一定の日を定め、次に掲げる事項を当該銀行の営業所の公衆の見やすい場所への掲示その他の適切な方法により公表している場合とする" en "the case specified by Cabinet Office Order under Article 34-3, paragraph 2 of the Financial Instruments and Exchange Act as applied mutatis mutandis under Article 13-4 of the Act is the case where the bank sets a certain date and publishes the following matters by posting in a place easily visible to the public at its business offices or another appropriate method"]
def «第十四条の十一の十第一項の場合» (w : «第十四条の十一の十の期限日の公表の事実») («銀行» : Ref «民法».«人») :
    Prop :=
  «銀行法».«銀行» w.«to銀行の事実» «銀行» ∧
  w.«第十四条の十一の十_銀行が定めた一定の日» «銀行» ≠ [] ∧
  w.«第十四条の十一の十_当該日を公表している» «銀行» = true ∧
  w.«第十四条の十一の十_次項に規定する日を期限日とする旨を公表している» «銀行» = true ∧
  «第十四条の十一の十_適切な方法による公表» w «銀行»

instance (w : «第十四条の十一の十の期限日の公表の事実») (p : Ref «民法».«人») :
    Decidable («第十四条の十一の十第一項の場合» w p) := by
  unfold «第十四条の十一の十第一項の場合»; infer_instance

/-! ## 第二項 内閣府令で定める日 -/

/-- 第二項: 法第十三条の四において準用する金融商品取引法第三十四条の三第二項に規定する内閣府令で定める日は、
銀行が前項の規定により定めた日であつて承諾日（同条第二項第一号に規定する承諾日）から起算して一年以内の日の
うち最も遅い日とする。該当する日がなければ none。 -/
@[provision "14_11_10/2", term "銀行が前項の規定により定めた日であつて承諾日（同条第二項第一号に規定する承諾日をいう。次条第二項第三号及び第十四条の十一の十二において同じ。）から起算して一年以内の日のうち最も遅い日" en "the latest of the dates the bank set under the preceding paragraph that fall within one year counting from the consent date"]
def «第十四条の十一の十第二項の日» (w : «第十四条の十一の十の期限日の公表の事実») («銀行» : Ref «民法».«人»)
    («承諾日» : Date) : Option Date :=
  -- 承諾日から起算して一年以内の日: 承諾日以後、承諾日から起算して一年を経過する日以前。
  ((w.«第十四条の十一の十_銀行が定めた一定の日» «銀行»).filter
    (fun d => decide («承諾日» ≤ d ∧ d ≤ Period.endFrom «承諾日» (.years 1)))).foldl
    (fun o d => match o with
      | some m => if m < d then some d else some m
      | none => some d) none

/-! ## 法第十三条の四（金融商品取引法第三十四条の三第二項後段）の期限日 -/

/-- 第一項・第二項: 申出を承諾した銀行が内閣府令で定める場合（第一項）に当たるときは第二項の日、当たらなければ
none。 -/
@[provision "14_11_10/2", term "法第十三条の四において準用する金融商品取引法第三十四条の三第二項に規定する内閣府令で定める日は、銀行が前項の規定により定めた日であつて承諾日（同条第二項第一号に規定する承諾日をいう。次条第二項第三号及び第十四条の十一の十二において同じ。）から起算して一年以内の日のうち最も遅い日とする" en "the date specified by Cabinet Office Order under Article 34-3, paragraph 2 of the Financial Instruments and Exchange Act as applied mutatis mutandis under Article 13-4 of the Act is the latest of the dates the bank set under the preceding paragraph that fall within one year counting from the consent date",
  defines «銀行法».«第十三条の四_第三十四条の三の申出の事実».«第十三条の四_第三十四条の三第二項の内閣府令で定める期限日»]
def «第十四条の十一の十_内閣府令で定める期限日» (w : «第十四条の十一の十の期限日の公表の事実»)
    («銀行» : Ref «民法».«人») («承諾日» : Date) : Option Date :=
  if «第十四条の十一の十第一項の場合» w «銀行» then «第十四条の十一の十第二項の日» w «銀行» «承諾日» else none

end «銀行法施行規則»
