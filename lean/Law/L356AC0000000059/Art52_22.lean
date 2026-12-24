import Horei
import Law.L129AC0000000089.Persons
import Law.L356AC0000000059.Art2
import Law.L356AC0000000059.Art13

/-! # 銀行法 第五十二条の二十二（銀行持株会社に係る同一人に対する信用の供与等）

第一項（銀行持株会社に係る信用供与等限度額とその例外の承認）、第二項（適用除外）、第三項（超過部分
のみなし）、第四項（名義を問わない実質の受益者への適用）、第五項（計算方法等の内閣府令への委任）を
符号化する。

関係による符号化（`Horei.Relation`）:
* 一の銀行持株会社、一の同一人、一の政令で定める区分について判断する。銀行持株会社と同一人は人
  （`Ref «民法».«人»`）として規定が受け取り、銀行持株会社であるかは第二条第十三項の `«銀行持株会社»` で
  判断する。区分とその率は政令が定める値であり、だれの事実でもないので規定の引数 `«第五十二条の二十二の区分»`
  とする（旧符号化の状況の「区分ごとの率」の一覧に代わる。率は百分率の自然数で、限度額との比較は百倍した額で
  行う。）。
* 信用の供与等の一口は、第十三条の取引の実体 `«第十三条の取引»` をそのまま用いる。行つた者（第十三条の
  `«行つた信用の供与等»`）、名義人、名義人以外の者が実質的に受けるか、実質的に受ける者は取引そのものの事実で
  あり、第十三条と同じ問いである（子会社である銀行の同じ貸付けが第十三条と本条の両方で数えられる。）。
  信用の供与等に当たるか（政令第十六条の二の三第二項は第四条第六項を呼ぶ。）と第二項第一号の類型（政令第十六条の
  二の三第六項は第四条第十三項を呼ぶ。）も、第十三条の事実（`«信用の供与又は出資として政令で定めるものに該当する»`・
  第三項第一号の各信用の供与に当たるか）を読む委任の定義とする。本条に固有の事実（区分、第五項の計算方法による額、第二項第二号、
  第一項本文の適用を免れる目的）は本条の状況 `«第五十二条の二十二の事実»` に置く。
* 子会社等は、銀行持株会社の子会社（第二条第八項の `«子会社»`、子会社の一覧から探す。）と、この状況の人
  （`«この状況の人»`）のうち当該銀行持株会社と内閣府令で定める特殊の関係のある者である。内閣府令で定める会社に
  該当するか、特殊の関係のある者に該当するかは、銀行持株会社とその者の間の事実とする。銀行持株会社自身は子会社等
  でない。
* 同一人と政令で定める特殊の関係のある者は、銀行持株会社、同一人とその者の三者の間の事実とする（政令第十六条の
  二の三第一項は当該銀行持株会社の側の者を除くので、銀行持株会社を引数に含める。旧符号化の番号の組の一覧に
  代わる。）。
* 自己資本の純合計額は当該銀行持株会社の事実とする（第五項の計算方法による。）。
* 第一項ただし書の承認は、銀行持株会社、同一人と区分の番号についての事実であり、他の人を含まない記録
  `«第五十二条の二十二ただし書の事情»`（第十三条の記録 `«信用の供与等を受けている者の合併、共同新設分割又は吸収分割»` を継承し、営業の譲受けをしたか、そのことにより限度額を
  超えることとなるか、政令で定めるやむを得ない理由があるか、承認を受けたか）を返す。旧符号化の承認の
  一覧の「同一人の番号」「区分」の用語は、事実の引数となつたので置かない。
* 第四項の名義人・行う者の用語は、第十三条の事実を読む本条の定義（`«第五十二条の二十二の名義人»`、
  `«信用の供与等を行う銀行持株会社又はその子会社等»`）に置く。
* 委任事項（子会社等から除かれる会社、特殊の関係のある者、同一人と特殊の関係のある者、信用の供与等、区分と率、
  第二項各号の政令で定める信用の供与等、やむを得ない理由、第五項の計算方法）は `status "delegated"` の
  入力を読む定義とする。

旧符号化からの訂正: 旧符号化は同一人を信用の供与等の相手方（第四項を適用した者）の中からだけ探していたため、
自ら信用の供与等を受けず、特殊の関係のある者だけが受けている同一人を見落としていた。本符号化の
`«第一項の信用供与等限度額を超えない»` は、相手方とこの状況の人（`«この状況の人»`）の全員を同一人として判断する。

旧符号化の `lint: allow party 52_22/1`（「当該銀行持株会社と内閣府令で定める特殊の関係のある者」）は報告されなくなつたので
削除した。

読み方: `«信用供与等限度額を超える» w k 銀行持株会社 同一人` は、銀行持株会社及びその子会社等の
同一人に対する区分 k の信用の供与等の額の合算額が銀行持株会社に係る信用供与等限度額を超えているかを問う。
第一項の規律 `«第一項の信用供与等限度額を超えない» w ks 銀行持株会社` は、区分の一覧 ks のすべてと
すべての同一人について、ただし書の場合を除き、それがないことを問う。
-/




open Horei

namespace «銀行法»

instrument "356AC0000000059" "356AC0000000059_20260812_508AC0000000064" "法律" "銀行法"

/-! ## 事実 -/

/-- 第一項ただし書の事情（銀行持株会社、同一人と区分について）: 信用の供与等を受けている者が合併をし、共同新設分割
若しくは吸収分割をし、又は営業を譲り受けたことにより限度額を超えることとなる場合その他政令で定めるやむを得ない
理由がある場合において、内閣総理大臣の承認を受けたか。 -/
@[provision "52_22/1", term "信用の供与等を受けている者が合併をし、共同新設分割若しくは吸収分割をし、又は営業を譲り受けたことにより銀行持株会社又はその子会社等の同一人に対する信用の供与等の額が合算して銀行持株会社に係る信用供与等限度額を超えることとなる場合その他政令で定めるやむを得ない理由がある場合において、内閣総理大臣の承認を受けた"
    en "where the credit recipient's merger, joint incorporation-type split, absorption-type split or acquisition of business causes the limit to be exceeded, or there is another unavoidable reason specified by Cabinet Order, and the approval of the Prime Minister has been obtained"]
structure «第五十二条の二十二ただし書の事情» extends «信用の供与等を受けている者の合併、共同新設分割又は吸収分割» where
  /-- 信用の供与等を受けている者が営業を譲り受けたか。 -/
  «営業を譲り受けた» : Bool
  /-- そのことにより銀行持株会社又はその子会社等の同一人に対する信用の供与等の額が合算して限度額を超えることと
  なるか。 -/
  «合併等をしたことにより銀行持株会社に係る信用供与等限度額を超えることとなる» : Bool
  /-- 第五十二条の二十二第一項ただし書の政令で定めるやむを得ない理由があるか（委任事項。第十三条第一項ただし書の
  政令で定める理由とは別の委任。）。 -/
  «第五十二条の二十二第一項ただし書の政令で定めるやむを得ない理由がある» : Bool
  /-- 内閣総理大臣の承認を受けたか。 -/
  «内閣総理大臣の承認を受けた» : Bool
  deriving Repr, DecidableEq
attribute [provision "52_22/1", term "営業を譲り受けた" en "has acquired a business"] «銀行法».«第五十二条の二十二ただし書の事情».«営業を譲り受けた»
attribute [provision "52_22/1", term "ことにより銀行持株会社又はその子会社等の同一人に対する信用の供与等の額が合算して銀行持株会社に係る信用供与等限度額を超えることとなる" en "thereby the amount of credit extension, etc. by the bank holding company or its subsidiaries, etc. to the same person, aggregated, comes to exceed the credit limit for the bank holding company"] «銀行法».«第五十二条の二十二ただし書の事情».«合併等をしたことにより銀行持株会社に係る信用供与等限度額を超えることとなる»
attribute [provision "52_22/1", term "政令で定めるやむを得ない理由がある" en "there is an unavoidable reason specified by Cabinet Order"] «銀行法».«第五十二条の二十二ただし書の事情».«第五十二条の二十二第一項ただし書の政令で定めるやむを得ない理由がある»
attribute [provision "52_22/1", term "内閣総理大臣の承認を受けた" en "has obtained the approval of the Prime Minister"] «銀行法».«第五十二条の二十二ただし書の事情».«内閣総理大臣の承認を受けた»

/-- 第一項: 政令で定める区分と、その区分について政令で定める率（百分率）。だれの事実でもない（政令が定める
値）ので、規定の引数とする。 -/
@[provision "52_22/1", term "政令で定める区分" en "category specified by Cabinet Order"]
structure «第五十二条の二十二の区分» where
  /-- 区分の番号。 -/
  «第五十二条の二十二の区分の番号» : Nat
  /-- 当該区分について政令で定める率（百分率）。 -/
  «区分の政令で定める率の百分率» : Nat
  deriving Repr, DecidableEq
attribute [provision "52_22/1", term "区分" en "category (its number)"] «銀行法».«第五十二条の二十二の区分».«第五十二条の二十二の区分の番号»
attribute [provision "52_22/1", term "政令で定める率" en "rate specified by Cabinet Order (percent)"] «銀行法».«第五十二条の二十二の区分».«区分の政令で定める率の百分率»

/-- 第五十二条の二十二の判断に必要な、銀行持株会社、その子会社等、同一人と、行つた信用の供与等に関する事実
（第十三条の取引の事実と、第二条第十三項の銀行持株会社の事実を含む。）。 -/
@[provision "52_22", situation]
structure «第五十二条の二十二の事実» extends «第十三条の事実», «持株会社の事実» where
  /-- 第一項括弧書: その会社が、当該銀行持株会社の子会社から除かれる内閣府令で定める会社に該当するか（委任事項。
  子会社である場合に限つて問う。）。 -/
  «子会社等から除かれる内閣府令で定める会社に該当する» :
    («銀行持株会社» : Ref «民法».«人») → («会社» : Ref «民法».«人») → Bool
  /-- 第一項括弧書: その者が当該銀行持株会社と内閣府令で定める特殊の関係のある者に該当するか（委任事項）。 -/
  «銀行持株会社と内閣府令で定める特殊の関係のある者に該当する» :
    («銀行持株会社» : Ref «民法».«人») → («関係のある者» : Ref «民法».«人») → Bool
  /-- 第一項括弧書: 当該銀行持株会社について、その者（関係のある者）が当該同一人と政令で定める特殊の関係のある者
  に該当するか（委任事項）。 -/
  «銀行持株会社に係る同一人と政令で定める特殊の関係のある者である» :
    («銀行持株会社» : Ref «民法».«人») → («同一人» : Ref «民法».«人») →
      («関係のある者» : Ref «民法».«人») → Bool
  /-- 第一項: 当該取引が属する、本条の政令で定める区分の番号（委任事項）。 -/
  «第五十二条の二十二の政令で定める区分の番号» : Ref «第十三条の取引» → Nat
  /-- 第五項: 内閣府令で定める計算方法により計算した当該取引の信用の供与等の額（円）（委任事項）。 -/
  «第五十二条の二十二第五項の方法により計算した信用の供与等の額» : Ref «第十三条の取引» → Nat
  /-- 第二項第二号: 信用の供与等を行う銀行持株会社又はその子会社等と実質的に同一と認められる者に対する信用の
  供与等その他の政令で定める信用の供与等に当たるか（委任事項）。 -/
  «実質的に同一の者に対する信用の供与等として政令で定めるものに当たる» : Ref «第十三条の取引» → Bool
  /-- 第四項: 第一項本文の規定の適用を免れる目的で行つたものであるか。 -/
  «第五十二条の二十二第一項本文の適用を免れる目的で行つた» : Ref «第十三条の取引» → Bool
  /-- 第一項・第五項: 内閣府令で定める計算方法による当該銀行持株会社及びその子会社等の自己資本の純合計額（円）
  （委任事項）。 -/
  «内閣府令で定める計算方法による自己資本の純合計額» : Ref «民法».«人» → Nat
  /-- 第一項ただし書: 当該銀行持株会社の当該同一人に対する当該区分の信用の供与等についての、ただし書の事情。 -/
  «第五十二条の二十二第一項ただし書の事情» :
    («銀行持株会社» : Ref «民法».«人») → («同一人» : Ref «民法».«人») → («区分の番号» : Nat) →
      «第五十二条の二十二ただし書の事情»
attribute [provision "52_22/1", term "内閣府令で定める会社" en "company specified by Cabinet Office Ordinance (excluded from subsidiaries)"] «銀行法».«第五十二条の二十二の事実».«子会社等から除かれる内閣府令で定める会社に該当する»
attribute [provision "52_22/1", term "当該銀行持株会社と内閣府令で定める特殊の関係のある者" en "person having a special relationship with the bank holding company specified by Cabinet Office Ordinance"] «銀行法».«第五十二条の二十二の事実».«銀行持株会社と内閣府令で定める特殊の関係のある者に該当する»
attribute [provision "52_22/1", term "当該同一人と政令で定める特殊の関係のある者" en "person having a special relationship with the same person as specified by Cabinet Order"] «銀行法».«第五十二条の二十二の事実».«銀行持株会社に係る同一人と政令で定める特殊の関係のある者である»
attribute [provision "52_22/1", term "政令で定める区分ごとに" en "per category specified by Cabinet Order (the category to which the transaction belongs)" status "delegated"] «銀行法».«第五十二条の二十二の事実».«第五十二条の二十二の政令で定める区分の番号»
attribute [provision "52_22/5", term "信用の供与等の額" en "amount of credit extension, etc."] «銀行法».«第五十二条の二十二の事実».«第五十二条の二十二第五項の方法により計算した信用の供与等の額»
attribute [provision "52_22/2/2", term "信用の供与等を行う銀行持株会社又はその子会社等と実質的に同一と認められる者に対する信用の供与等その他の政令で定める信用の供与等" en "credit to a person substantially identical with the bank holding company or its subsidiary, etc. extending it, and other credit specified by Cabinet Order"] «銀行法».«第五十二条の二十二の事実».«実質的に同一の者に対する信用の供与等として政令で定めるものに当たる»
attribute [provision "52_22/4", term "第一項本文の規定の適用を免れる目的で信用の供与等を行つた" en "was extended for the purpose of evading the main clause of paragraph 1"] «銀行法».«第五十二条の二十二の事実».«第五十二条の二十二第一項本文の適用を免れる目的で行つた»
attribute [provision "52_22/5", term "第一項に規定する自己資本の純合計額" en "net total amount of equity capital under paragraph 1"] «銀行法».«第五十二条の二十二の事実».«内閣府令で定める計算方法による自己資本の純合計額»
attribute [provision "52_22/1", term "信用の供与等を受けている者が合併をし、共同新設分割若しくは吸収分割をし、又は営業を譲り受けたことにより銀行持株会社又はその子会社等の同一人に対する信用の供与等の額が合算して銀行持株会社に係る信用供与等限度額を超えることとなる場合その他政令で定めるやむを得ない理由がある場合において、内閣総理大臣の承認を受けた" en "circumstances of the proviso to paragraph 1"] «銀行法».«第五十二条の二十二の事実».«第五十二条の二十二第一項ただし書の事情»

/-! ## 第一項 定義 -/

/-- 第一項括弧書: 子会社から除かれる内閣府令で定める会社（委任事項）。 -/
@[provision "52_22/1", term "内閣府令で定める会社" en "company specified by Cabinet Office Ordinance (excluded from subsidiaries)" status "delegated"]
def «子会社等から除かれる会社» (w : «第五十二条の二十二の事実») («銀行持株会社» c : Ref «民法».«人») : Prop :=
  w.«子会社等から除かれる内閣府令で定める会社に該当する» «銀行持株会社» c = true

instance (w : «第五十二条の二十二の事実») (h c : Ref «民法».«人») :
    Decidable («子会社等から除かれる会社» w h c) := by
  unfold «子会社等から除かれる会社»; infer_instance

/-- 第一項括弧書: 当該銀行持株会社と内閣府令で定める特殊の関係のある者（委任事項）。 -/
@[provision "52_22/1", term "当該銀行持株会社と内閣府令で定める特殊の関係のある者"
    en "persons with a special relationship with the bank holding company specified by Cabinet Office Ordinance" status "delegated"]
def «銀行持株会社と特殊の関係のある者» (w : «第五十二条の二十二の事実») («銀行持株会社» c : Ref «民法».«人») :
    Prop :=
  w.«銀行持株会社と内閣府令で定める特殊の関係のある者に該当する» «銀行持株会社» c = true

instance (w : «第五十二条の二十二の事実») (h c : Ref «民法».«人») :
    Decidable («銀行持株会社と特殊の関係のある者» w h c) := by
  unfold «銀行持株会社と特殊の関係のある者»; infer_instance

/-- 第一項括弧書: 「子会社等」とは、当該銀行持株会社の子会社（内閣府令で定める会社を除く。）その他の
当該銀行持株会社と内閣府令で定める特殊の関係のある者をいう。当該銀行持株会社自身は含まない。 -/
@[provision "52_22/1", term "子会社等（当該銀行持株会社の子会社（内閣府令で定める会社を除く。）その他の当該銀行持株会社と内閣府令で定める特殊の関係のある者をいう。以下この条において同じ。）" en "subsidiaries, etc. (subsidiaries of the bank holding company, excluding companies specified by Cabinet Office Ordinance, and other persons having a special relationship with it specified by Cabinet Office Ordinance)"]
def «銀行持株会社の子会社等» (w : «第五十二条の二十二の事実») («銀行持株会社» c : Ref «民法».«人») : Prop :=
  c ≠ «銀行持株会社» ∧
  ((«子会社» w.«to子会社の事実» «銀行持株会社» c ∧ ¬ «子会社等から除かれる会社» w «銀行持株会社» c) ∨
    «銀行持株会社と特殊の関係のある者» w «銀行持株会社» c)

instance (w : «第五十二条の二十二の事実») (h c : Ref «民法».«人») :
    Decidable («銀行持株会社の子会社等» w h c) := by
  unfold «銀行持株会社の子会社等»; infer_instance

/-- 第一項: 当該銀行持株会社の子会社等の一覧（子会社の一覧とこの状況の人から探す。）。「当該銀行持株会社及び
その子会社等」の子会社等の全体。 -/
@[provision "52_22/1", term "その子会社等" context "当該銀行持株会社及びその子会社等の自己資本" en "its subsidiaries, etc."]
def «銀行持株会社の子会社等の一覧» (w : «第五十二条の二十二の事実») («銀行持株会社» : Ref «民法».«人») :
    List (Ref «民法».«人») :=
  ((«子会社の一覧» w.«to子会社の事実» «銀行持株会社») ++ w.«この状況の人»).eraseDups.filter
    (fun c => decide («銀行持株会社の子会社等» w «銀行持株会社» c))

/-- 第一項括弧書: 当該同一人と政令で定める特殊の関係のある者（委任事項）。 -/
@[provision "52_22/1", term "当該同一人と政令で定める特殊の関係のある者"
    en "person with a special relationship with the same person specified by Cabinet Order" status "delegated"]
def «銀行持株会社に係る同一人と特殊の関係のある者» (w : «第五十二条の二十二の事実»)
    («銀行持株会社» «同一人» p : Ref «民法».«人») : Prop :=
  w.«銀行持株会社に係る同一人と政令で定める特殊の関係のある者である» «銀行持株会社» «同一人» p = true

instance (w : «第五十二条の二十二の事実») (h s p : Ref «民法».«人») :
    Decidable («銀行持株会社に係る同一人と特殊の関係のある者» w h s p) := by
  unfold «銀行持株会社に係る同一人と特殊の関係のある者»; infer_instance

/-- 第一項括弧書: 「同一人」には、当該同一人と政令で定める特殊の関係のある者を含む。その者 p が同一人に
含まれる。 -/
@[provision "52_22/1", term "同一人（当該同一人と政令で定める特殊の関係のある者を含む。以下この条において同じ。）" en "the same person (including persons having a special relationship with them specified by Cabinet Order)"]
def «同一人に含まれる» (w : «第五十二条の二十二の事実») («銀行持株会社» «同一人» p : Ref «民法».«人») : Prop :=
  p = «同一人» ∨ «銀行持株会社に係る同一人と特殊の関係のある者» w «銀行持株会社» «同一人» p

instance (w : «第五十二条の二十二の事実») (h s p : Ref «民法».«人») :
    Decidable («同一人に含まれる» w h s p) := by
  unfold «同一人に含まれる»; infer_instance

/-- 第一項括弧書: 「信用の供与等」とは、信用の供与又は出資（これに相当するものを含む。）として政令で
定めるものをいう（委任事項。政令第十六条の二の三第二項は第十三条と同じ第四条第六項を呼ぶので、第十三条の取引の
事実を読む。）。 -/
@[provision "52_22/1", term "信用の供与等（信用の供与又は出資（信用の供与又は出資に相当するものを含む。）として政令で定めるものをいう。以下この条において同じ。）" en "credit extension, etc. (what is specified by Cabinet Order as credit extension or investment, including what is equivalent to it)" status "delegated"]
def «信用の供与等に当たる» (w : «第五十二条の二十二の事実») (t : Ref «第十三条の取引») : Prop :=
  w.«信用の供与又は出資として政令で定めるものに該当する» t = true

instance (w : «第五十二条の二十二の事実») (t : Ref «第十三条の取引») : Decidable («信用の供与等に当たる» w t) := by
  unfold «信用の供与等に当たる»; infer_instance

/-- 第一項: 政令で定める率（区分ごと。百分率）（委任事項）。 -/
@[provision "52_22/1", term "政令で定める率" en "rate specified by Cabinet Order" status "delegated"]
def «政令で定める率の百分率» (k : «第五十二条の二十二の区分») : Nat :=
  k.«区分の政令で定める率の百分率»

/-- 第一項・第二項第二号: 当該銀行持株会社又はその子会社等である者 g が、取引 t を行つた。 -/
@[provision "52_22/2/2", term "信用の供与等を行う銀行持株会社又はその子会社等"
    en "bank holding company or subsidiary, etc. extending the credit"]
def «信用の供与等を行う銀行持株会社又はその子会社等» (w : «第五十二条の二十二の事実»)
    («銀行持株会社» g : Ref «民法».«人») (t : Ref «第十三条の取引») : Prop :=
  (g = «銀行持株会社» ∨ «銀行持株会社の子会社等» w «銀行持株会社» g) ∧ t ∈ w.«行つた信用の供与等» g

instance (w : «第五十二条の二十二の事実») (h g : Ref «民法».«人») (t : Ref «第十三条の取引») :
    Decidable («信用の供与等を行う銀行持株会社又はその子会社等» w h g t) := by
  unfold «信用の供与等を行う銀行持株会社又はその子会社等»; infer_instance

/-! ## 第五項 計算方法の委任 -/

/-- 第五項: 信用の供与等の額の計算方法は内閣府令で定める（委任事項）。 -/
@[provision "52_22/5", term "信用の供与等の額" en "amount of credit extension, etc." status "delegated"]
def «信用の供与等の額» (w : «第五十二条の二十二の事実») (t : Ref «第十三条の取引») : Nat :=
  w.«第五十二条の二十二第五項の方法により計算した信用の供与等の額» t

/-- 第五項: 第一項に規定する自己資本の純合計額の計算方法は内閣府令で定める（委任事項）。 -/
@[provision "52_22/5", term "第一項に規定する自己資本の純合計額" en "net total amount of equity capital under paragraph 1"
    status "delegated"]
def «自己資本の純合計額» (w : «第五十二条の二十二の事実») («銀行持株会社» : Ref «民法».«人») : Nat :=
  w.«内閣府令で定める計算方法による自己資本の純合計額» «銀行持株会社»

/-- 第五項: 前各項に定めるもののほか、信用の供与等の額、第一項に規定する自己資本の純合計額及び銀行持株会社に係る
信用供与等限度額の計算方法その他これらの規定の適用に関し必要な事項は、内閣府令で定める。この委任による額は、上の
委任事項の入力として読む。 -/
@[provision "52_22/5", term "前各項に定めるもののほか、信用の供与等の額、第一項に規定する自己資本の純合計額及び銀行持株会社に係る信用供与等限度額の計算方法その他これらの規定の適用に関し必要な事項は、内閣府令で定める"
    en "beyond what the preceding paragraphs provide, the method of calculating the amount of credit extension, etc., the net total amount of equity capital and the credit limit, and other matters necessary for applying these provisions, are specified by Cabinet Office Ordinance", entity]
structure «第五十二条の二十二第五項の委任» where
  deriving Repr, DecidableEq

/-! ## 第二項 適用除外 -/

/-- 第二項第一号: その他これらに準ずるものとして政令で定める信用の供与等（委任事項。政令第十六条の二の三第六項は
第十三条と同じ第四条第十三項を呼ぶので、第十三条の取引の類型を読む。）。 -/
@[provision "52_22/2/1", term "その他これらに準ずるものとして政令で定める信用の供与等" en "other credit extension, etc. specified by Cabinet Order as equivalent to these" status "delegated"]
def «第二項第一号_これらに準ずるものとして政令で定める信用の供与等» (w : «第五十二条の二十二の事実») (t : Ref «第十三条の取引») : Prop :=
  w.«これらに準ずるものとして政令で定める信用の供与等に該当する» t = true

instance (w : «第五十二条の二十二の事実») (t : Ref «第十三条の取引») :
    Decidable («第二項第一号_これらに準ずるものとして政令で定める信用の供与等» w t) := by
  unfold «第二項第一号_これらに準ずるものとして政令で定める信用の供与等»; infer_instance

/-- 第二項第一号: 国及び地方公共団体に対する信用の供与、政府が元本の返済及び利息の支払について保証して
いる信用の供与その他これらに準ずるものとして政令で定める信用の供与等（政令第十六条の二の三第六項は第十三条と
同じ第四条第十三項を呼ぶので、第十三条の取引の類型を読む。）。 -/
@[provision "52_22/2/1", term "国及び地方公共団体に対する信用の供与、政府が元本の返済及び利息の支払について保証している信用の供与その他これらに準ずるものとして政令で定める信用の供与等" en "credit to the State and local public entities, credit whose repayment of principal and payment of interest are guaranteed by the government, and other credit extension, etc. specified by Cabinet Order as equivalent to these"]
def «第二項第一号_国等に対する信用の供与等» (w : «第五十二条の二十二の事実») (t : Ref «第十三条の取引») : Prop :=
  w.«国及び地方公共団体に対する信用の供与である» t = true ∨
  w.«政府が元本の返済及び利息の支払について保証している信用の供与である» t = true ∨
  «第二項第一号_これらに準ずるものとして政令で定める信用の供与等» w t

instance (w : «第五十二条の二十二の事実») (t : Ref «第十三条の取引») :
    Decidable («第二項第一号_国等に対する信用の供与等» w t) := by
  unfold «第二項第一号_国等に対する信用の供与等»; infer_instance

/-- 第二項第二号: 信用の供与等を行う銀行持株会社又はその子会社等と実質的に同一と認められる者に対する
信用の供与等その他の政令で定める信用の供与等。 -/
@[provision "52_22/2/2", term "信用の供与等を行う銀行持株会社又はその子会社等と実質的に同一と認められる者に対する信用の供与等その他の政令で定める信用の供与等"
    en "credit to a person substantially identical with the bank holding company or its subsidiary, etc. extending it, and other credit specified by Cabinet Order" status "delegated"]
def «第二項第二号_実質的に同一の者に対する信用の供与等» (w : «第五十二条の二十二の事実»)
    (t : Ref «第十三条の取引») : Prop :=
  w.«実質的に同一の者に対する信用の供与等として政令で定めるものに当たる» t = true

instance (w : «第五十二条の二十二の事実») (t : Ref «第十三条の取引») :
    Decidable («第二項第二号_実質的に同一の者に対する信用の供与等» w t) := by
  unfold «第二項第二号_実質的に同一の者に対する信用の供与等»; infer_instance

/-- 第二項: 前項の規定は、次に掲げる信用の供与等については、適用しない。 -/
@[provision "52_22/2", term "前項の規定は、次に掲げる信用の供与等については、適用しない" en "the preceding paragraph does not apply to the following credit extension, etc."]
def «第二項の適用除外» (w : «第五十二条の二十二の事実») (t : Ref «第十三条の取引») : Prop :=
  «第二項第一号_国等に対する信用の供与等» w t ∨ «第二項第二号_実質的に同一の者に対する信用の供与等» w t

instance (w : «第五十二条の二十二の事実») (t : Ref «第十三条の取引») : Decidable («第二項の適用除外» w t) := by
  unfold «第二項の適用除外»; infer_instance

/-! ## 第四項 実質的に受ける者 -/

/-- 第四項: 当該信用の供与等の名義人（第十三条の取引の名義人）。 -/
@[provision "52_22/4", term "名義人" en "nominal party"]
def «第五十二条の二十二の名義人» (w : «第五十二条の二十二の事実») (t : Ref «第十三条の取引») :
    Ref «民法».«人» :=
  w.«取引の名義人» t

/-- 第四項: いかなる名義・方法をもつてするかを問わず、第一項本文の適用を免れる目的で信用の供与等を
行つた場合であつて、名義人以外の者が実質的に受けるときは、実質的に受ける者に対する信用の供与等として
同項本文を適用する。第一項本文を適用する相手方。 -/
@[provision "52_22/4", term "いかなる名義をもつてするかを問わず、又はいかなる方法をもつてするかを問わず、銀行持株会社又はその子会社等が第一項本文の規定の適用を免れる目的で信用の供与等を行つた場合であつて、名義人以外の者が実質的に当該信用の供与等を受けるときは、当該信用の供与等は、銀行持株会社又はその子会社等の実質的に当該信用の供与等を受ける者に対する信用の供与等として、同項本文の規定を適用する"
    en "whatever the name or method, where credit is extended to evade the main clause of paragraph 1 and a person other than the nominal party substantively receives it, the main clause applies to it as credit to the person who substantively receives it"]
def «第一項本文を適用する相手方» (w : «第五十二条の二十二の事実») (t : Ref «第十三条の取引») : Ref «民法».«人» :=
  if w.«第五十二条の二十二第一項本文の適用を免れる目的で行つた» t = true ∧
      w.«名義人以外の者が実質的に受ける» t = true then
    w.«実質的に当該信用の供与等を受ける者» t
  else «第五十二条の二十二の名義人» w t

/-! ## 第一項 限度額 -/

/-- 第一項: 取引 t が、銀行持株会社又はその子会社等の、同一人に対する、区分 k の信用の供与等であつて、
第二項の適用除外に当たらないもの。 -/
@[provision "52_22/1", term "銀行持株会社又はその子会社等（当該銀行持株会社の子会社（内閣府令で定める会社を除く。）その他の当該銀行持株会社と内閣府令で定める特殊の関係のある者をいう。以下この条において同じ。）の同一人（当該同一人と政令で定める特殊の関係のある者を含む。以下この条において同じ。）に対する信用の供与等（信用の供与又は出資（信用の供与又は出資に相当するものを含む。）として政令で定めるものをいう。以下この条において同じ。）" en "credit extension, etc. by the bank holding company or its subsidiaries, etc. to the same person"]
def «銀行持株会社又はその子会社等の同一人に対する信用の供与等» (w : «第五十二条の二十二の事実»)
    (k : «第五十二条の二十二の区分») («銀行持株会社» «同一人» : Ref «民法».«人») (t : Ref «第十三条の取引») : Prop :=
  «信用の供与等に当たる» w t ∧
    (∃ g ∈ «銀行持株会社» :: «銀行持株会社の子会社等の一覧» w «銀行持株会社»,
      «信用の供与等を行う銀行持株会社又はその子会社等» w «銀行持株会社» g t) ∧
    «同一人に含まれる» w «銀行持株会社» «同一人» («第一項本文を適用する相手方» w t) ∧
    w.«第五十二条の二十二の政令で定める区分の番号» t = k.«第五十二条の二十二の区分の番号» ∧
    ¬ «第二項の適用除外» w t

instance (w : «第五十二条の二十二の事実») (k : «第五十二条の二十二の区分») (h s : Ref «民法».«人»)
    (t : Ref «第十三条の取引») : Decidable («銀行持株会社又はその子会社等の同一人に対する信用の供与等» w k h s t) := by
  unfold «銀行持株会社又はその子会社等の同一人に対する信用の供与等»; infer_instance

/-- 第一項: 銀行持株会社又はその子会社等の同一人に対する区分 k の信用の供与等の額の、区分ごとの合算額
（銀行持株会社及びその子会社等が行つた取引から探し、同じ取引は一度だけ数える。）。 -/
@[provision "52_22/1", term "銀行持株会社又はその子会社等（当該銀行持株会社の子会社（内閣府令で定める会社を除く。）その他の当該銀行持株会社と内閣府令で定める特殊の関係のある者をいう。以下この条において同じ。）の同一人（当該同一人と政令で定める特殊の関係のある者を含む。以下この条において同じ。）に対する信用の供与等（信用の供与又は出資（信用の供与又は出資に相当するものを含む。）として政令で定めるものをいう。以下この条において同じ。）の額は、政令で定める区分ごとに、合算し" en "the amounts of credit extension, etc. to the same person, aggregated per category specified by Cabinet Order"]
def «同一人に対する信用の供与等の合算額» (w : «第五十二条の二十二の事実») (k : «第五十二条の二十二の区分»)
    («銀行持株会社» «同一人» : Ref «民法».«人») : Nat :=
  ((((«銀行持株会社» :: «銀行持株会社の子会社等の一覧» w «銀行持株会社»).flatMap
        w.«行つた信用の供与等»).eraseDups.filter
      (fun t => decide («銀行持株会社又はその子会社等の同一人に対する信用の供与等» w k «銀行持株会社» «同一人» t))).map
    («信用の供与等の額» w)).sum

/-- 第一項: 「銀行持株会社に係る信用供与等限度額」とは、当該銀行持株会社及びその子会社等の自己資本の純合計額に
政令で定める率を乗じて得た額をいう（区分 k について。円）。 -/
@[provision "52_22/1", term "当該銀行持株会社及びその子会社等の自己資本の純合計額に政令で定める率を乗じて得た額（以下この条において「銀行持株会社に係る信用供与等限度額」という。）"
    en "the amount obtained by multiplying the net total equity capital of the bank holding company and its subsidiaries, etc. by the rate specified by Cabinet Order (credit limit for a bank holding company)"]
def «銀行持株会社に係る信用供与等限度額» (w : «第五十二条の二十二の事実») (k : «第五十二条の二十二の区分»)
    («銀行持株会社» : Ref «民法».«人») : Rat :=
  («自己資本の純合計額» w «銀行持株会社» : Rat) * («政令で定める率の百分率» k : Rat) / 100

/-- 第一項本文: 同一人に対する区分 k の合算額が限度額を超える（百倍した額で比較する。）。 -/
@[provision "52_22/1", term "銀行持株会社又はその子会社等（当該銀行持株会社の子会社（内閣府令で定める会社を除く。）その他の当該銀行持株会社と内閣府令で定める特殊の関係のある者をいう。以下この条において同じ。）の同一人（当該同一人と政令で定める特殊の関係のある者を含む。以下この条において同じ。）に対する信用の供与等（信用の供与又は出資（信用の供与又は出資に相当するものを含む。）として政令で定めるものをいう。以下この条において同じ。）の額は、政令で定める区分ごとに、合算して、当該銀行持株会社及びその子会社等の自己資本の純合計額に政令で定める率を乗じて得た額（以下この条において「銀行持株会社に係る信用供与等限度額」という。）を超え" en "the aggregated amount of credit extension, etc. to the same person exceeds the credit limit for the bank holding company"]
def «信用供与等限度額を超える» (w : «第五十二条の二十二の事実») (k : «第五十二条の二十二の区分»)
    («銀行持株会社» «同一人» : Ref «民法».«人») : Prop :=
  «同一人に対する信用の供与等の合算額» w k «銀行持株会社» «同一人» * 100 >
    «自己資本の純合計額» w «銀行持株会社» * «政令で定める率の百分率» k

instance (w : «第五十二条の二十二の事実») (k : «第五十二条の二十二の区分») (h s : Ref «民法».«人») :
    Decidable («信用供与等限度額を超える» w k h s) := by
  unfold «信用供与等限度額を超える»; infer_instance

/-! ### ただし書 -/

/-- 第一項ただし書: 政令で定めるやむを得ない理由がある（委任事項）。 -/
@[provision "52_22/1", term "政令で定めるやむを得ない理由がある" en "there is an unavoidable reason specified by Cabinet Order"
    status "delegated"]
def «第五十二条の二十二の政令で定めるやむを得ない理由がある» (s : «第五十二条の二十二ただし書の事情») : Prop :=
  s.«第五十二条の二十二第一項ただし書の政令で定めるやむを得ない理由がある» = true

instance (s : «第五十二条の二十二ただし書の事情») :
    Decidable («第五十二条の二十二の政令で定めるやむを得ない理由がある» s) := by
  unfold «第五十二条の二十二の政令で定めるやむを得ない理由がある»; infer_instance

/-- 第一項ただし書: 信用の供与等を受けている者が合併をし、共同新設分割若しくは吸収分割をし、又は営業を
譲り受けた。 -/
@[provision "52_22/1", term "合併をし、共同新設分割若しくは吸収分割をし、又は営業を譲り受けた"
    en "has merged, carried out a joint incorporation-type split or an absorption-type split, or acquired a business"]
def «第五十二条の二十二の合併等をした» (s : «第五十二条の二十二ただし書の事情») : Prop :=
  s.«合併をし» = true ∨ «共同新設分割» s.«to信用の供与等を受けている者の合併、共同新設分割又は吸収分割» ∨
  s.«吸収分割をし» = true ∨ s.«営業を譲り受けた» = true

instance (s : «第五十二条の二十二ただし書の事情») : Decidable («第五十二条の二十二の合併等をした» s) := by
  unfold «第五十二条の二十二の合併等をした»; infer_instance

/-- 第一項ただし書: 信用の供与等を受けている者が合併等をしたことにより銀行持株会社又はその子会社等の同一人に
対する信用の供与等の額が合算して限度額を超えることとなる場合。 -/
@[provision "52_22/1", term "信用の供与等を受けている者が合併をし、共同新設分割若しくは吸収分割をし、又は営業を譲り受けたことにより銀行持株会社又はその子会社等の同一人に対する信用の供与等の額が合算して銀行持株会社に係る信用供与等限度額を超えることとなる場合"
    en "where the credit recipient's merger, split or acquisition of business causes the aggregated credit to the same person to exceed the credit limit"]
def «第五十二条の二十二の合併等により限度額を超えることとなる場合» (s : «第五十二条の二十二ただし書の事情») : Prop :=
  «第五十二条の二十二の合併等をした» s ∧ s.«合併等をしたことにより銀行持株会社に係る信用供与等限度額を超えることとなる» = true

instance (s : «第五十二条の二十二ただし書の事情») :
    Decidable («第五十二条の二十二の合併等により限度額を超えることとなる場合» s) := by
  unfold «第五十二条の二十二の合併等により限度額を超えることとなる場合»; infer_instance

/-- 第一項ただし書: 合併等により限度額を超えることとなる場合その他政令で定めるやむを得ない理由がある場合に
おいて、内閣総理大臣の承認を受けたときは、この限りでない。 -/
@[provision "52_22/1", term "ただし、信用の供与等を受けている者が合併をし、共同新設分割若しくは吸収分割をし、又は営業を譲り受けたことにより銀行持株会社又はその子会社等の同一人に対する信用の供与等の額が合算して銀行持株会社に係る信用供与等限度額を超えることとなる場合その他政令で定めるやむを得ない理由がある場合において、内閣総理大臣の承認を受けたときは、この限りでない"
    en "provided that this does not apply where, in such a case or where there is another unavoidable reason specified by Cabinet Order, the approval of the Prime Minister has been obtained"]
def «第五十二条の二十二第一項ただし書» (s : «第五十二条の二十二ただし書の事情») : Prop :=
  («第五十二条の二十二の合併等により限度額を超えることとなる場合» s ∨
      «第五十二条の二十二の政令で定めるやむを得ない理由がある» s) ∧
    s.«内閣総理大臣の承認を受けた» = true

instance (s : «第五十二条の二十二ただし書の事情») : Decidable («第五十二条の二十二第一項ただし書» s) := by
  unfold «第五十二条の二十二第一項ただし書»; infer_instance

/-! ### 第一項の規律 -/

/-- 第一項: 銀行持株会社又はその子会社等の同一人に対する信用の供与等の額は、政令で定める区分ごとに、合算して、
銀行持株会社に係る信用供与等限度額を超えてはならない。ただし、承認を受けたときは、この限りでない。銀行持株会社
であるときは、区分の一覧 ks のすべてと、同一人として判断するすべての者（銀行持株会社及びその子会社等の信用の
供与等の相手方（第四項を適用した者）とこの状況の人）について、超えない（ただし書の場合を除く。）。 -/
@[provision "52_22/1", term "銀行持株会社又はその子会社等（当該銀行持株会社の子会社（内閣府令で定める会社を除く。）その他の当該銀行持株会社と内閣府令で定める特殊の関係のある者をいう。以下この条において同じ。）の同一人（当該同一人と政令で定める特殊の関係のある者を含む。以下この条において同じ。）に対する信用の供与等（信用の供与又は出資（信用の供与又は出資に相当するものを含む。）として政令で定めるものをいう。以下この条において同じ。）の額は、政令で定める区分ごとに、合算して、当該銀行持株会社及びその子会社等の自己資本の純合計額に政令で定める率を乗じて得た額（以下この条において「銀行持株会社に係る信用供与等限度額」という。）を超えてはならない。ただし、信用の供与等を受けている者が合併をし、共同新設分割若しくは吸収分割をし、又は営業を譲り受けたことにより銀行持株会社又はその子会社等の同一人に対する信用の供与等の額が合算して銀行持株会社に係る信用供与等限度額を超えることとなる場合その他政令で定めるやむを得ない理由がある場合において、内閣総理大臣の承認を受けたときは、この限りでない"
    en "the amount of credit extension, etc. by a bank holding company or its subsidiaries, etc. to the same person must not, aggregated per category, exceed the credit limit for the bank holding company, unless the proviso applies"]
def «第一項の信用供与等限度額を超えない» (w : «第五十二条の二十二の事実»)
    (ks : List «第五十二条の二十二の区分») («銀行持株会社» : Ref «民法».«人») : Prop :=
  «銀行法».«銀行持株会社» w.«to持株会社の事実» «銀行持株会社» →
    ∀ k ∈ ks,
      ∀ s ∈ ((((«銀行持株会社» :: «銀行持株会社の子会社等の一覧» w «銀行持株会社»).flatMap
              w.«行つた信用の供与等»).map («第一項本文を適用する相手方» w)) ++ w.«この状況の人»).eraseDups,
        ¬ unless' («信用供与等限度額を超える» w k «銀行持株会社» s)
          («第五十二条の二十二第一項ただし書» (w.«第五十二条の二十二第一項ただし書の事情» «銀行持株会社» s
            k.«第五十二条の二十二の区分の番号»))

instance (w : «第五十二条の二十二の事実») (ks : List «第五十二条の二十二の区分») (h : Ref «民法».«人») :
    Decidable («第一項の信用供与等限度額を超えない» w ks h) := by
  unfold «第一項の信用供与等限度額を超えない»; infer_instance

/-! ## 第三項 超過部分のみなし -/

/-- 第三項: 第一項の場合において、同一人に対する信用の供与等の合計額が限度額を超えることとなつたときは、
その超える部分の信用の供与等の額は、当該銀行持株会社の信用の供与等の額とみなす。超えないときは零。 -/
@[provision "52_22/3", term "第一項の場合において、銀行持株会社又はその子会社等の同一人に対する信用の供与等の合計額が銀行持株会社に係る信用供与等限度額を超えることとなつたときは、その超える部分の信用の供与等の額は、当該銀行持株会社の信用の供与等の額とみなす"
    en "in the case of paragraph 1, where the total exceeds the credit limit, the excess is deemed the bank holding company's credit extension, etc."]
def «銀行持株会社の信用の供与等の額とみなす額» (w : «第五十二条の二十二の事実») (k : «第五十二条の二十二の区分»)
    («銀行持株会社» «同一人» : Ref «民法».«人») : Rat :=
  if «銀行法».«銀行持株会社» w.«to持株会社の事実» «銀行持株会社» ∧
      «信用供与等限度額を超える» w k «銀行持株会社» «同一人»
  then («同一人に対する信用の供与等の合算額» w k «銀行持株会社» «同一人» : Rat) -
    «銀行持株会社に係る信用供与等限度額» w k «銀行持株会社»
  else 0

end «銀行法»
