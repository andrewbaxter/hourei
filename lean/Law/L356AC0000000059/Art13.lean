import Horei
import Law.L129AC0000000089.Persons
import Law.L356AC0000000059.Art2

/-! # 銀行法 第十三条（同一人に対する信用の供与等）

第一項（信用供与等限度額とただし書の承認）、第二項（子会社等を有する場合の合算信用供与等限度額と
第一項ただし書の準用）、第三項（適用除外、第一号・第二号）、第四項（合算信用供与等限度額を超える
部分を銀行の信用の供与等の額とみなす）、第五項（名義人以外の者が実質的に受ける場合）、第六項
（計算方法等の内閣府令への委任）をすべて符号化する。

関係による符号化（`Horei.Relation`）:
* 一の銀行、一の同一人、一の政令で定める区分について判断する。銀行と同一人は人（`Ref «民法».«人»`）として
  規定が受け取る。区分とその率は政令が定める値であり、だれの事実でもないので規定の引数
  `«第十三条の区分»` とする。
* 銀行又は子会社等が行つた一の取引は実体 `«第十三条の取引»` であり、行つた者ごとに
  `«行つた信用の供与等»` が挙げる。名義人、実質的に受ける者、第三項第一号に掲げる信用の供与のいずれに
  当たるかはその取引の事実である。旧符号化の取引を行つた者の番号は、その者の `«行つた信用の供与等»` に取引があることに代わる。
* 信用の供与等の額は第六項により内閣府令が計算方法を定めるので、銀行と同一人の組の委任事項として受け取る
  （第一項の額 `«第十三条第一項の信用の供与等の額»`: 施行規則第十四条の二の単体信用供与等総額、第二項の合算した額
  `«第十三条第二項の信用の供与等の額»`: 施行規則第十四条の五第一項が定める。）。取引ごとの額は本条では問わない。
  政令で定める区分は相手方による区分なので、銀行の同一人に対する信用の供与等が属する区分の番号も組の事実とする。
  第三項各号に掲げる信用の供与等と第五項の相手方は取引ごとの定義として置き、内閣府令の計算がこれを用いる。
* 同一人と政令で定める特殊の関係のある者は、当該銀行、同一人、その者の三者の間の事実
  `«同一人と政令で定める特殊の関係のある者である» 銀行 同一人 その者` とする（政令第四条第一項は当該銀行の側の者を
  除くので当該銀行を要する。第五十二条の二十二の同じ語が銀行持株会社を受け取るのと同じ形。旧符号化の番号の一覧に
  代わる。）。
* 子会社等は、銀行の子会社（法第二条第八項の `«子会社»`、子会社の一覧から探す。）と、この状況の人
  （`«この状況の人»`）のうち当該銀行と内閣府令で定める特殊の関係のある者である。内閣府令で定める会社に
  該当するか、特殊の関係のある者に該当するかは、銀行とその者の間の事実とする。銀行自身は子会社等でない。
* 自己資本の額と自己資本の純合計額は当該銀行の事実とする（第六項の計算方法による。）。
* 第一項ただし書の事情（第二項後段の準用の事情を含む。）は、銀行と同一人の組についての事実であり、他の人を
  含まない記録 `«第十三条ただし書の事情»` を返す（準用はこの記録の上で前項ただし書の定義を呼ぶ。）。信用の供与等を
  受けている者が合併をし、共同新設分割若しくは吸収分割をし、又は事業を譲り受けたかと、そのことにより限度額を
  超えることとなるかは、その記録の事実とする。第二項後段の準用は合算信用供与等限度額について前項ただし書を適用するので、
  準用自体が含意する読替え（「信用供与等限度額」を「合算信用供与等限度額」と読む。）を置く。ただし書の政令で定める
  やむを得ない理由があるかは、記録の中の値ではなく、銀行と同一人の組についての状況の事実（委任事項）とし、第一項
  ただし書のもの（政令第四条第九項が答える。）と第二項後段において準用するもの（同条第十二項が答える。）とを
  別の事実として問う。準用の定義は、準用の事情とその事実を第一項ただし書のものとして読んだ状況の上で前項ただし書の
  定義を呼ぶ。
* 委任事項（同一人と政令で定める特殊の関係のある者、信用の供与等に当たる取引、区分、率、第三項
  各号の政令で定める信用の供与等、子会社から除かれる内閣府令で定める会社、内閣府令で定める特殊の
  関係のある者、第一項ただし書の政令で定めるやむを得ない理由、第六項の計算方法）は
  `status "delegated"` の入力とする。
* 率は分子と分母の自然数の組で受け取り、限度額との比較は分母を払つて自然数で行う（第四項の
  みなされる額を加える比較も同じ）。限度額そのものは `Rat` の値としても示す。
* 第一項本文・第二項前段は「超えてはならない」という禁止であり、違反の成立を `Prop` として置く
  （罰則は第六十三条以下で別に定められる。）。
* 第五項の「適用を免れる目的」は `status "open"` の入力とする。
* 第六項は第一項・第二項の額の計算方法を内閣府令に委任するもので、委任された計算の結果（信用の供与等の額、
  自己資本の額、自己資本の純合計額）を入力として読む。第二項の判断はその結果を用いる `«合算信用供与等限度額»`
  などが行う。

読み方: `«第十三条第一項に違反する» w k 銀行 同一人` は、銀行の同一人に対する区分 k の信用の供与等の額が
信用供与等限度額を超えている（ただし書の場合を除く。）かを問う。
-/


open Horei

namespace «銀行法»

instrument "356AC0000000059" "356AC0000000059_20260812_508AC0000000064" "法律" "銀行法"

/-! ## 第十三条 -/

/-- 第一項・第二項: 銀行又は子会社等が行つた一の取引（信用の供与又は出資（これらに相当するものを含む。））。 -/
@[provision "13/1", term "信用の供与又は出資（信用の供与又は出資に相当するものを含む。）"
    en "credit extension or investment (including what is equivalent to it)", entity]
structure «第十三条の取引» where
  deriving Repr, DecidableEq

/-- 第一項ただし書: 信用の供与等を受けている者が合併をし、共同新設分割若しくは吸収分割をしたか。同じ者についての
同じ事実を第五十二条の二十二第一項ただし書も読むので、両条のただし書の事情が共に継承する記録とする（共同新設分割の
定義は同項も本項のものによる。）。 -/
@[provision "13/1", term "合併をし、共同新設分割（二以上の株式会社又は合同会社が共同してする新設分割をいう。第十六条の四第四項第四号及び第五十二条の二十二第一項において同じ。）若しくは吸収分割をし"
    en "has merged, or carried out a joint incorporation-type split or an absorption-type split"]
structure «信用の供与等を受けている者の合併、共同新設分割又は吸収分割» where
  /-- 信用の供与等を受けている者が合併をしたか。 -/
  «合併をし» : Bool
  /-- 信用の供与等を受けている者がした新設分割を共同してする株式会社又は合同会社の数（新設分割をしていなければ零）。 -/
  «共同して新設分割をした株式会社又は合同会社の数» : Nat
  /-- 信用の供与等を受けている者が吸収分割をしたか。 -/
  «吸収分割をし» : Bool
  deriving Repr, DecidableEq
attribute [provision "13/1", term "合併をし" en "has merged"] «銀行法».«信用の供与等を受けている者の合併、共同新設分割又は吸収分割».«合併をし»
attribute [provision "13/1", term "株式会社又は合同会社が共同してする新設分割" en "incorporation-type split jointly conducted by stock or limited liability companies (number of them)"] «銀行法».«信用の供与等を受けている者の合併、共同新設分割又は吸収分割».«共同して新設分割をした株式会社又は合同会社の数»
attribute [provision "13/1", term "吸収分割をし" en "has carried out an absorption-type split"] «銀行法».«信用の供与等を受けている者の合併、共同新設分割又は吸収分割».«吸収分割をし»

/-- 第一項ただし書（第二項後段において準用する場合を含む。）の事情（銀行と同一人の組について）: 信用の供与等を
受けている者が合併をし、共同新設分割若しくは吸収分割をし、又は事業を譲り受けたことにより限度額を超えることと
なる場合その他政令で定めるやむを得ない理由がある場合において、内閣総理大臣の承認を受けたか。 -/
@[provision "13/1", term "信用の供与等を受けている者が合併をし、共同新設分割（二以上の株式会社又は合同会社が共同してする新設分割をいう。第十六条の四第四項第四号及び第五十二条の二十二第一項において同じ。）若しくは吸収分割をし、又は事業を譲り受けたことにより銀行の同一人に対する信用の供与等の額が信用供与等限度額を超えることとなる場合その他政令で定めるやむを得ない理由がある場合において、内閣総理大臣の承認を受けた"
    en "where the credit recipient's merger, joint incorporation-type split, absorption-type split or business acquisition causes the limit to be exceeded, or there is another unavoidable reason specified by Cabinet Order, and the approval of the Prime Minister has been obtained"]
structure «第十三条ただし書の事情» extends «信用の供与等を受けている者の合併、共同新設分割又は吸収分割» where
  /-- 信用の供与等を受けている者が事業を譲り受けたか。 -/
  «事業を譲り受けた» : Bool
  /-- そのことにより銀行の同一人に対する信用の供与等の額が信用供与等限度額を超えることとなるか。 -/
  «合併等をしたことにより信用供与等限度額を超えることとなる» : Bool
  /-- 内閣総理大臣の承認を受けたか。 -/
  «限度額を超えることについて内閣総理大臣の承認を受けた» : Bool
  deriving Repr, DecidableEq
attribute [provision "13/1", term "事業を譲り受けた" en "has acquired a business"] «銀行法».«第十三条ただし書の事情».«事業を譲り受けた»
attribute [provision "13/1", term "ことにより銀行の同一人に対する信用の供与等の額が信用供与等限度額を超えることとなる" en "thereby the amount of the bank's credit extension, etc. to the same person comes to exceed the credit limit"] «銀行法».«第十三条ただし書の事情».«合併等をしたことにより信用供与等限度額を超えることとなる»
attribute [provision "13/1", term "内閣総理大臣の承認を受けた" en "has obtained the approval of the Prime Minister"] «銀行法».«第十三条ただし書の事情».«限度額を超えることについて内閣総理大臣の承認を受けた»

/-- 第一項・第二項: 政令で定める区分と、その区分について政令で定める率。だれの事実でもない
（政令が定める値）ので、規定の引数とする。 -/
@[provision "13/1", term "政令で定める区分" en "category specified by Cabinet Order"]
structure «第十三条の区分» where
  /-- 区分の番号。 -/
  «政令で定める区分の番号» : Nat
  /-- 第一項の政令で定める率。 -/
  «第一項の政令で定める率» : Rat
  /-- 第二項の政令で定める率。 -/
  «第二項の政令で定める率» : Rat
  deriving Repr, DecidableEq
attribute [provision "13/1", term "政令で定める区分" en "category specified by Cabinet Order"] «銀行法».«第十三条の区分».«政令で定める区分の番号»
attribute [provision "13/1", term "政令で定める率" en "rate specified by Cabinet Order"] «銀行法».«第十三条の区分».«第一項の政令で定める率»
attribute [provision "13/2", term "政令で定める率" en "rate specified by Cabinet Order"] «銀行法».«第十三条の区分».«第二項の政令で定める率»

/-- 第一項ただし書（第二項後段において準用する場合を含む。）の判断に必要な事実。本条の状況の一部であるが、本条の状況を
継承する内閣府令の状況（第三十五条第一項の事実など）が Lean の構造体の欄の上限（二百五十六）に達するので、独立の
部分状況として分け、`«第十三条の事実»` が継承する（重ならない親は一の欄として格納される。）。 -/
@[provision "13", situation]
structure «第十三条ただし書の事実» where
  /-- 第一項ただし書: 当該銀行の当該同一人に対する信用の供与等についての、ただし書の事情。 -/
  «第一項ただし書の事情» : («銀行» : Ref «民法».«人») → («同一人» : Ref «民法».«人») → «第十三条ただし書の事情»
  /-- 第二項後段: 当該銀行及び子会社等の当該同一人に対する信用の供与等についての、準用する第一項ただし書の
  事情。 -/
  «第二項後段において準用する第一項ただし書の事情» :
    («銀行» : Ref «民法».«人») → («同一人» : Ref «民法».«人») → «第十三条ただし書の事情»
  /-- 第一項ただし書: 当該銀行の当該同一人に対する信用の供与等について、政令で定めるやむを得ない理由があるか
  （委任事項。政令第四条第九項が答える。第五十二条の二十二第一項ただし書の政令で定める理由とは別の委任。）。 -/
  «第一項ただし書の政令で定めるやむを得ない理由がある» :
    («銀行» : Ref «民法».«人») → («同一人» : Ref «民法».«人») → Bool
  /-- 第二項後段: 当該銀行及び子会社等の当該同一人に対する信用の供与等について、準用する第一項ただし書の政令で
  定めるやむを得ない理由があるか（委任事項。政令第四条第十二項が答える。）。 -/
  «第二項後段において準用する第一項ただし書の政令で定めるやむを得ない理由がある» :
    («銀行» : Ref «民法».«人») → («同一人» : Ref «民法».«人») → Bool

/-- 第一項〜第六項の判断に必要な、銀行、その子会社等、同一人と、行つた信用の供与等に関する事実。 -/
@[provision "13", situation]
structure «第十三条の事実» extends «第十三条ただし書の事実», «銀行の事実», «子会社の事実» where
  /-- 第一項: 当該銀行について、その者（同一人）とその者（他の者）とが政令で定める特殊の関係にあるか（委任事項。
  政令第四条第一項は当該銀行の側の者を除くので、当該銀行を受け取る。）。 -/
  «同一人と政令で定める特殊の関係のある者である» :
    («銀行» : Ref «民法».«人») → («同一人» : Ref «民法».«人») → («関係のある者» : Ref «民法».«人») → Bool
  /-- 第一項・第二項: その者（銀行又は子会社等）が行つた取引（すべてを挙げる。）。 -/
  «行つた信用の供与等» : Ref «民法».«人» → List (Ref «第十三条の取引»)
  /-- 第五項: 取引の名義人（信用の供与等を受ける名義上の者）。 -/
  «取引の名義人» : Ref «第十三条の取引» → Ref «民法».«人»
  /-- 第五項: 名義人以外の者が実質的に当該取引を受けるか。 -/
  «名義人以外の者が実質的に受ける» : Ref «第十三条の取引» → Bool
  /-- 第五項: 名義人以外の者が実質的に受けるときの、実質的に当該取引を受ける者（その場合に限つて問う。）。 -/
  «実質的に当該信用の供与等を受ける者» : Ref «第十三条の取引» → Ref «民法».«人»
  /-- 第五項: 第一項本文又は第二項前段の規定の適用を免れる目的で行つたか（判断を要する事項）。 -/
  «第一項本文又は第二項前段の規定の適用を免れる目的で行つた» : Ref «第十三条の取引» → Bool
  /-- 第一項: 信用の供与又は出資（これらに相当するものを含む。）として政令で定めるものに該当するか
  （委任事項）。 -/
  «信用の供与又は出資として政令で定めるものに該当する» : Ref «第十三条の取引» → Bool
  /-- 第一項・第六項: 内閣府令で定める計算方法により計算した、当該銀行の当該同一人に対する信用の供与等の額（円。
  第三項各号に掲げる信用の供与等を除き、第五項により実質的に受ける者に対するものとされる信用の供与等を含む。
  委任事項: 施行規則第十四条の二の単体信用供与等総額）。 -/
  «内閣府令で定める方法により計算した銀行の同一人に対する信用の供与等の額» :
    («銀行» : Ref «民法».«人») → («同一人» : Ref «民法».«人») → Nat
  /-- 第二項・第六項: 内閣府令で定める計算方法により計算した、当該銀行及び当該子会社等又は当該子会社等の当該同一人に
  対する信用の供与等の額（円。合算した額。子会社等を有する場合に限つて問う。委任事項: 施行規則第十四条の五第一項）。 -/
  «内閣府令で定める方法により計算した銀行及び子会社等の同一人に対する信用の供与等の額» :
    («銀行» : Ref «民法».«人») → («同一人» : Ref «民法».«人») → Nat
  /-- 第一項・第二項: 当該銀行の当該同一人に対する信用の供与等が属する政令で定める区分の番号（すべてを挙げる。
  政令の区分は相手方による区分（同一人に対するもの、銀行主要株主に対するもの）なので、銀行と同一人の組の事実とする。
  委任事項）。 -/
  «銀行の同一人に対する信用の供与等が属する政令で定める区分の番号» :
    («銀行» : Ref «民法».«人») → («同一人» : Ref «民法».«人») → List Nat
  /-- 第三項第一号: 当該取引が国及び地方公共団体に対する信用の供与であるか。 -/
  «国及び地方公共団体に対する信用の供与である» : Ref «第十三条の取引» → Bool
  /-- 第三項第一号: 当該取引が政府が元本の返済及び利息の支払について保証している信用の供与であるか。 -/
  «政府が元本の返済及び利息の支払について保証している信用の供与である» : Ref «第十三条の取引» → Bool
  /-- 第三項第一号: 当該取引がこれらに準ずるものとして政令で定める信用の供与等に該当するか（委任事項）。 -/
  «これらに準ずるものとして政令で定める信用の供与等に該当する» : Ref «第十三条の取引» → Bool
  /-- 第三項第二号: 信用の供与等を行う銀行又はその子会社等と実質的に同一と認められる者に対する信用の
  供与等その他の政令で定める信用の供与等に該当するか（委任事項）。 -/
  «第三項第二号の政令で定める信用の供与等に該当する» : Ref «第十三条の取引» → Bool
  /-- 第二項: その会社が、当該銀行の子会社から除かれる内閣府令で定める会社に該当するか（委任事項。子会社で
  ある場合に限つて問う。）。 -/
  «子会社から除かれる内閣府令で定める会社に該当する» :
    («銀行» : Ref «民法».«人») → («会社» : Ref «民法».«人») → Bool
  /-- 第二項: その者が当該銀行と内閣府令で定める特殊の関係のある者に該当するか（委任事項）。 -/
  «銀行と内閣府令で定める特殊の関係のある者に該当する» :
    («銀行» : Ref «民法».«人») → («関係のある者» : Ref «民法».«人») → Bool
  /-- 第六項: 内閣府令で定める計算方法により計算した当該銀行の自己資本の額（円）。 -/
  «内閣府令で定める方法により計算した銀行の自己資本の額» : Ref «民法».«人» → Nat
  /-- 第六項: 内閣府令で定める計算方法により計算した当該銀行及び当該子会社等の自己資本の純合計額
  （円）。子会社等を有する場合に限つて問う。 -/
  «内閣府令で定める方法により計算した銀行及び子会社等の自己資本の純合計額» : Ref «民法».«人» → Nat
attribute [provision "13/1", term "当該同一人と政令で定める特殊の関係のある者" en "person having a special relationship with the same person as specified by Cabinet Order"] «銀行法».«第十三条の事実».«同一人と政令で定める特殊の関係のある者である»
attribute [provision "13/3/2", term "信用の供与等を行う銀行又はその子会社等" en "bank or subsidiary etc. that extends the credit"] «銀行法».«第十三条の事実».«行つた信用の供与等»
attribute [provision "13/5", term "名義人" en "nominal party"] «銀行法».«第十三条の事実».«取引の名義人»
attribute [provision "13/5", term "名義人以外の者が実質的に当該信用の供与等を受ける" en "a person other than the nominal party substantively receives the credit extension, etc."] «銀行法».«第十三条の事実».«名義人以外の者が実質的に受ける»
attribute [provision "13/5", term "実質的に当該信用の供与等を受ける者" en "person who substantively receives the credit"] «銀行法».«第十三条の事実».«実質的に当該信用の供与等を受ける者»
attribute [provision "13/5", term "第一項本文又は第二項前段の規定の適用を免れる目的で信用の供与等を行つた" en "extended credit for the purpose of evading the main clause of paragraph 1 or the first sentence of paragraph 2"] «銀行法».«第十三条の事実».«第一項本文又は第二項前段の規定の適用を免れる目的で行つた»
attribute [provision "13/1", term "信用の供与又は出資（信用の供与又は出資に相当するものを含む。）として政令で定めるもの" en "what is specified by Cabinet Order as credit extension or investment (including what is equivalent to it)"] «銀行法».«第十三条の事実».«信用の供与又は出資として政令で定めるものに該当する»
attribute [provision "13/1", term "銀行の同一人（当該同一人と政令で定める特殊の関係のある者を含む。以下この条において同じ。）に対する信用の供与等（信用の供与又は出資（信用の供与又は出資に相当するものを含む。）として政令で定めるものをいう。以下この条において同じ。）の額" en "amount of the bank's credit extension, etc. to the same person (as calculated by the method specified by Cabinet Office Ordinance)"] «銀行法».«第十三条の事実».«内閣府令で定める方法により計算した銀行の同一人に対する信用の供与等の額»
attribute [provision "13/2", term "当該銀行及び当該子会社等又は当該子会社等の同一人に対する信用の供与等の額" en "amount of credit extension, etc. by the bank and its subsidiaries, etc. or by its subsidiaries, etc. to the same person (as calculated by the method specified by Cabinet Office Ordinance)"] «銀行法».«第十三条の事実».«内閣府令で定める方法により計算した銀行及び子会社等の同一人に対する信用の供与等の額»
attribute [provision "13/1", term "政令で定める区分ごとに" en "per category specified by Cabinet Order (the categories to which the bank's credit extension, etc. to the same person belongs)"] «銀行法».«第十三条の事実».«銀行の同一人に対する信用の供与等が属する政令で定める区分の番号»
attribute [provision "13/3/1", term "国及び地方公共団体に対する信用の供与" en "credit extended to the State or a local public entity"] «銀行法».«第十三条の事実».«国及び地方公共団体に対する信用の供与である»
attribute [provision "13/3/1", term "政府が元本の返済及び利息の支払について保証している信用の供与" en "credit whose repayment of principal and payment of interest are guaranteed by the government"] «銀行法».«第十三条の事実».«政府が元本の返済及び利息の支払について保証している信用の供与である»
attribute [provision "13/3/1", term "これらに準ずるものとして政令で定める信用の供与等" en "credit extension, etc. specified by Cabinet Order as equivalent to these"] «銀行法».«第十三条の事実».«これらに準ずるものとして政令で定める信用の供与等に該当する»
attribute [provision "13/3/2", term "信用の供与等を行う銀行又はその子会社等と実質的に同一と認められる者に対する信用の供与等その他の政令で定める信用の供与等" en "credit to a person substantially identical with the bank or its subsidiary, etc., and other credit specified by Cabinet Order"] «銀行法».«第十三条の事実».«第三項第二号の政令で定める信用の供与等に該当する»
attribute [provision "13/2", term "内閣府令で定める会社" en "company specified by Cabinet Office Ordinance"] «銀行法».«第十三条の事実».«子会社から除かれる内閣府令で定める会社に該当する»
attribute [provision "13/2", term "当該銀行と内閣府令で定める特殊の関係のある者" en "person having a special relationship with the bank as specified by Cabinet Office Ordinance"] «銀行法».«第十三条の事実».«銀行と内閣府令で定める特殊の関係のある者に該当する»
attribute [provision "13/6", term "第一項に規定する自己資本の額" en "amount of equity capital under paragraph 1"] «銀行法».«第十三条の事実».«内閣府令で定める方法により計算した銀行の自己資本の額»
attribute [provision "13/6", term "第二項に規定する自己資本の純合計額" en "net total amount of equity capital under paragraph 2"] «銀行法».«第十三条の事実».«内閣府令で定める方法により計算した銀行及び子会社等の自己資本の純合計額»
attribute [provision "13/1", term "信用の供与等を受けている者が合併をし、共同新設分割（二以上の株式会社又は合同会社が共同してする新設分割をいう。第十六条の四第四項第四号及び第五十二条の二十二第一項において同じ。）若しくは吸収分割をし、又は事業を譲り受けたことにより銀行の同一人に対する信用の供与等の額が信用供与等限度額を超えることとなる場合その他政令で定めるやむを得ない理由がある場合において、内閣総理大臣の承認を受けた" en "circumstances of the proviso to paragraph 1"] «銀行法».«第十三条ただし書の事実».«第一項ただし書の事情»
attribute [provision "13/2", term "前項ただし書の規定を準用する" en "circumstances of the proviso to paragraph 1 as applied mutatis mutandis"] «銀行法».«第十三条ただし書の事実».«第二項後段において準用する第一項ただし書の事情»
attribute [provision "13/1", term "政令で定めるやむを得ない理由がある" en "there is an unavoidable reason specified by Cabinet Order"] «銀行法».«第十三条ただし書の事実».«第一項ただし書の政令で定めるやむを得ない理由がある»
attribute [provision "13/2", applies "13/1" reading "信用供与等限度額" "合算信用供与等限度額", term "政令で定めるやむを得ない理由がある" en "there is an unavoidable reason specified by Cabinet Order (under the proviso as applied mutatis mutandis)"] «銀行法».«第十三条ただし書の事実».«第二項後段において準用する第一項ただし書の政令で定めるやむを得ない理由がある»

/-! ### 委任事項 -/

/-- 第一項: 当該同一人と政令で定める特殊の関係のある者。 -/
@[provision "13/1", term "当該同一人と政令で定める特殊の関係のある者"
    en "person with a special relationship with the same person as specified by Cabinet Order" status "delegated"]
def «同一人と政令で定める特殊の関係のある者» (w : «第十三条の事実») («銀行» «同一人» p : Ref «民法».«人») : Prop :=
  w.«同一人と政令で定める特殊の関係のある者である» «銀行» «同一人» p = true

instance (w : «第十三条の事実») (b s p : Ref «民法».«人») :
    Decidable («同一人と政令で定める特殊の関係のある者» w b s p) := by
  unfold «同一人と政令で定める特殊の関係のある者»; infer_instance

/-- 第一項: 同一人（当該同一人と政令で定める特殊の関係のある者を含む。）。 -/
@[provision "13/1", term "同一人（当該同一人と政令で定める特殊の関係のある者を含む。以下この条において同じ。）"
    en "same person (including persons having a special relationship with them as specified by Cabinet Order; the same applies hereinafter in this Article)"]
def «第十三条の同一人に含まれる» (w : «第十三条の事実») («銀行» «同一人» p : Ref «民法».«人») : Prop :=
  p = «同一人» ∨ «同一人と政令で定める特殊の関係のある者» w «銀行» «同一人» p

instance (w : «第十三条の事実») (b s p : Ref «民法».«人») : Decidable («第十三条の同一人に含まれる» w b s p) := by
  unfold «第十三条の同一人に含まれる»; infer_instance

/-- 第一項: 信用の供与等（信用の供与又は出資（これらに相当するものを含む。）として政令で定めるもの）。 -/
@[provision "13/1", term "信用の供与等（信用の供与又は出資（信用の供与又は出資に相当するものを含む。）として政令で定めるものをいう。以下この条において同じ。）"
    en "credit extension, etc. (what is specified by Cabinet Order as credit extension or investment, including what is equivalent to it; the same applies hereinafter in this Article)"
    status "delegated"]
def «信用の供与等» (w : «第十三条の事実») (t : Ref «第十三条の取引») : Prop :=
  w.«信用の供与又は出資として政令で定めるものに該当する» t = true

instance (w : «第十三条の事実») (t : Ref «第十三条の取引») : Decidable («信用の供与等» w t) := by
  unfold «信用の供与等»; infer_instance

/-- 第一項（第六項）: 銀行の同一人に対する信用の供与等の額。その計算方法は第六項により内閣府令で定める
（施行規則第十四条の二の単体信用供与等総額が定める。）。 -/
@[provision "13/1", term "銀行の同一人（当該同一人と政令で定める特殊の関係のある者を含む。以下この条において同じ。）に対する信用の供与等（信用の供与又は出資（信用の供与又は出資に相当するものを含む。）として政令で定めるものをいう。以下この条において同じ。）の額"
    en "amount of the bank's credit extension, etc. to the same person" status "delegated"]
def «第十三条第一項の信用の供与等の額» (w : «第十三条の事実») («銀行» «同一人» : Ref «民法».«人») : Nat :=
  w.«内閣府令で定める方法により計算した銀行の同一人に対する信用の供与等の額» «銀行» «同一人»

/-- 第二項（第六項）: 当該銀行及び当該子会社等又は当該子会社等の同一人に対する信用の供与等の額（合算した額）。その
計算方法は第六項により内閣府令で定める（施行規則第十四条の五第一項が定める。）。 -/
@[provision "13/2", term "当該銀行及び当該子会社等又は当該子会社等の同一人に対する信用の供与等の額"
    en "amount of credit extension, etc. by the bank and its subsidiaries, etc. or by its subsidiaries, etc. to the same person"
    status "delegated"]
def «第十三条第二項の信用の供与等の額» (w : «第十三条の事実») («銀行» «同一人» : Ref «民法».«人») : Nat :=
  w.«内閣府令で定める方法により計算した銀行及び子会社等の同一人に対する信用の供与等の額» «銀行» «同一人»

/-- 第六項: 第一項に規定する自己資本の額の計算方法は内閣府令で定める。 -/
@[provision "13/6", term "第一項に規定する自己資本の額" en "amount of equity capital under paragraph 1"
    status "delegated"]
def «第十三条の自己資本の額» (w : «第十三条の事実») («銀行» : Ref «民法».«人») : Nat :=
  w.«内閣府令で定める方法により計算した銀行の自己資本の額» «銀行»

/-- 第六項: 第二項に規定する自己資本の純合計額の計算方法は内閣府令で定める。 -/
@[provision "13/6", term "第二項に規定する自己資本の純合計額" en "net total amount of equity capital under paragraph 2"
    status "delegated"]
def «第十三条の自己資本の純合計額» (w : «第十三条の事実») («銀行» : Ref «民法».«人») : Nat :=
  w.«内閣府令で定める方法により計算した銀行及び子会社等の自己資本の純合計額» «銀行»

/-- 第六項: 前各項に定めるもののほか、信用の供与等の額、第一項に規定する自己資本の額、信用供与等限度額、
第二項に規定する自己資本の純合計額及び合算信用供与等限度額の計算方法その他第一項及び第二項の規定の適用に
関し必要な事項は、内閣府令で定める。この委任による額は、上の委任事項の入力として読む。 -/
@[provision "13/6", term "前各項に定めるもののほか、信用の供与等の額、第一項に規定する自己資本の額、信用供与等限度額、第二項に規定する自己資本の純合計額及び合算信用供与等限度額の計算方法その他第一項及び第二項の規定の適用に関し必要な事項は、内閣府令で定める"
    en "beyond what the preceding paragraphs provide, the method of calculating the amounts and other matters necessary for applying paragraphs 1 and 2 are specified by Cabinet Office Ordinance", entity]
structure «第十三条第六項の委任» where
  deriving Repr, DecidableEq

/-- 第一項ただし書: 当該銀行の当該同一人に対する信用の供与等について、政令で定めるやむを得ない理由がある（委任事項。
政令第四条第九項が答える。第二項後段において準用する場合は同条第十二項が答え、準用の定義が読み替えた状況の上で
この定義を呼ぶ。）。 -/
@[provision "13/1", term "政令で定めるやむを得ない理由がある" en "there is an unavoidable reason specified by Cabinet Order"
    status "delegated"]
def «第十三条の政令で定めるやむを得ない理由がある» (w : «第十三条の事実») («銀行» «同一人» : Ref «民法».«人») : Prop :=
  w.«第一項ただし書の政令で定めるやむを得ない理由がある» «銀行» «同一人» = true

instance (w : «第十三条の事実») (b s : Ref «民法».«人») :
    Decidable («第十三条の政令で定めるやむを得ない理由がある» w b s) := by
  unfold «第十三条の政令で定めるやむを得ない理由がある»; infer_instance

/-! ### 第三項 適用除外 -/

/-- 第三項第一号: これらに準ずるものとして政令で定める信用の供与等（委任事項）。 -/
@[provision "13/3/1", term "これらに準ずるものとして政令で定める信用の供与等"
    en "credit extension, etc. specified by Cabinet Order as equivalent to these" status "delegated"]
def «これらに準ずるものとして政令で定める信用の供与等» (w : «第十三条の事実») (t : Ref «第十三条の取引») : Prop :=
  w.«これらに準ずるものとして政令で定める信用の供与等に該当する» t = true

instance (w : «第十三条の事実») (t : Ref «第十三条の取引») :
    Decidable («これらに準ずるものとして政令で定める信用の供与等» w t) := by
  unfold «これらに準ずるものとして政令で定める信用の供与等»; infer_instance

/-- 第三項第一号: 国及び地方公共団体に対する信用の供与、政府が元本の返済及び利息の支払について保証
している信用の供与その他これらに準ずるものとして政令で定める信用の供与等。 -/
@[provision "13/3/1", term "国及び地方公共団体に対する信用の供与、政府が元本の返済及び利息の支払について保証している信用の供与その他これらに準ずるものとして政令で定める信用の供与等"
    en "credit to the State and local public entities, credit whose principal and interest are guaranteed by the government, and other credit extension, etc. specified by Cabinet Order as equivalent to these"]
def «第十三条第三項第一号の信用の供与等» (w : «第十三条の事実») (t : Ref «第十三条の取引») : Prop :=
  w.«国及び地方公共団体に対する信用の供与である» t = true ∨
  w.«政府が元本の返済及び利息の支払について保証している信用の供与である» t = true ∨
  «これらに準ずるものとして政令で定める信用の供与等» w t

instance (w : «第十三条の事実») (t : Ref «第十三条の取引») : Decidable («第十三条第三項第一号の信用の供与等» w t) := by
  unfold «第十三条第三項第一号の信用の供与等»; infer_instance

/-- 第三項第二号: 信用の供与等を行う銀行又はその子会社等と実質的に同一と認められる者に対する信用の
供与等その他の政令で定める信用の供与等。 -/
@[provision "13/3/2", term "信用の供与等を行う銀行又はその子会社等と実質的に同一と認められる者に対する信用の供与等その他の政令で定める信用の供与等"
    en "credit to a person substantially identical with the bank or its subsidiary, etc. extending it, and other credit specified by Cabinet Order"
    status "delegated"]
def «第十三条第三項第二号の信用の供与等» (w : «第十三条の事実») (t : Ref «第十三条の取引») : Prop :=
  w.«第三項第二号の政令で定める信用の供与等に該当する» t = true

instance (w : «第十三条の事実») (t : Ref «第十三条の取引») : Decidable («第十三条第三項第二号の信用の供与等» w t) := by
  unfold «第十三条第三項第二号の信用の供与等»; infer_instance

/-- 第三項: 前二項の規定は、次に掲げる信用の供与等については、適用しない。 -/
@[provision "13/3", term "前二項の規定は、次に掲げる信用の供与等については、適用しない"
    en "the preceding two paragraphs do not apply to the following credit extension, etc."]
def «第十三条第三項により適用しない信用の供与等» (w : «第十三条の事実») (t : Ref «第十三条の取引») : Prop :=
  «第十三条第三項第一号の信用の供与等» w t ∨ «第十三条第三項第二号の信用の供与等» w t

instance (w : «第十三条の事実») (t : Ref «第十三条の取引») :
    Decidable («第十三条第三項により適用しない信用の供与等» w t) := by
  unfold «第十三条第三項により適用しない信用の供与等»; infer_instance

/-! ### 第二項 子会社等 -/

/-- 第二項: 子会社から除かれる内閣府令で定める会社（委任事項）。 -/
@[provision "13/2", term "内閣府令で定める会社" en "company specified by Cabinet Office Ordinance" status "delegated"]
def «第十三条の内閣府令で定める会社» (w : «第十三条の事実») («銀行» c : Ref «民法».«人») : Prop :=
  w.«子会社から除かれる内閣府令で定める会社に該当する» «銀行» c = true

instance (w : «第十三条の事実») (b c : Ref «民法».«人») : Decidable («第十三条の内閣府令で定める会社» w b c) := by
  unfold «第十三条の内閣府令で定める会社»; infer_instance

/-- 第二項: 当該銀行と内閣府令で定める特殊の関係のある者（委任事項）。 -/
@[provision "13/2", term "当該銀行と内閣府令で定める特殊の関係のある者"
    en "person having a special relationship with the bank as specified by Cabinet Office Ordinance" status "delegated"]
def «第十三条の内閣府令で定める特殊の関係のある者» (w : «第十三条の事実») («銀行» c : Ref «民法».«人») : Prop :=
  w.«銀行と内閣府令で定める特殊の関係のある者に該当する» «銀行» c = true

instance (w : «第十三条の事実») (b c : Ref «民法».«人») :
    Decidable («第十三条の内閣府令で定める特殊の関係のある者» w b c) := by
  unfold «第十三条の内閣府令で定める特殊の関係のある者»; infer_instance

/-- 第二項: 子会社（内閣府令で定める会社を除く。）その他の当該銀行と内閣府令で定める特殊の関係のある者
（子会社等）。当該銀行自身は含まない。 -/
@[provision "13/2", term "子会社（内閣府令で定める会社を除く。）その他の当該銀行と内閣府令で定める特殊の関係のある者（以下この条において「子会社等」という。）"
    en "subsidiaries (excluding companies specified by Cabinet Office Ordinance) and other persons having a special relationship with the bank as specified by Cabinet Office Ordinance (\"subsidiaries, etc.\")"]
def «第十三条の子会社等» (w : «第十三条の事実») («銀行» c : Ref «民法».«人») : Prop :=
  c ≠ «銀行» ∧
  ((«子会社» w.«to子会社の事実» «銀行» c ∧ ¬ «第十三条の内閣府令で定める会社» w «銀行» c) ∨
    «第十三条の内閣府令で定める特殊の関係のある者» w «銀行» c)

instance (w : «第十三条の事実») (b c : Ref «民法».«人») : Decidable («第十三条の子会社等» w b c) := by
  unfold «第十三条の子会社等»; infer_instance

/-- 第二項: 当該子会社等（子会社の一覧とこの状況の人から探す。）。 -/
@[provision "13/2", term "当該子会社等" context "当該銀行及び当該子会社等又は" en "the subsidiaries, etc. in question"]
def «第十三条の子会社等の一覧» (w : «第十三条の事実») («銀行» : Ref «民法».«人») : List (Ref «民法».«人») :=
  ((«子会社の一覧» w.«to子会社の事実» «銀行») ++ w.«この状況の人»).eraseDups.filter
    (fun c => decide («第十三条の子会社等» w «銀行» c))

/-- 第二項: 銀行が子会社等を有する場合。 -/
@[provision "13/2", term "銀行が子会社（内閣府令で定める会社を除く。）その他の当該銀行と内閣府令で定める特殊の関係のある者（以下この条において「子会社等」という。）を有する"
    en "the bank has subsidiaries, etc."]
def «第十三条の子会社等を有する» (w : «第十三条の事実») («銀行» : Ref «民法».«人») : Prop :=
  ∃ c ∈ «第十三条の子会社等の一覧» w «銀行», «第十三条の子会社等» w «銀行» c

instance (w : «第十三条の事実») (b : Ref «民法».«人») : Decidable («第十三条の子会社等を有する» w b) := by
  unfold «第十三条の子会社等を有する»; infer_instance

/-! ### 第五項 実質的に受ける者 -/

/-- 第五項: 第一項本文又は第二項前段の規定の適用を免れる目的（判断を要する事項）。 -/
@[provision "13/5", term "第一項本文又は第二項前段の規定の適用を免れる目的"
    en "purpose of evading the main clause of paragraph 1 or the first sentence of paragraph 2" status "open"]
def «第十三条の規定の適用を免れる目的» (w : «第十三条の事実») (t : Ref «第十三条の取引») : Prop :=
  w.«第一項本文又は第二項前段の規定の適用を免れる目的で行つた» t = true

instance (w : «第十三条の事実») (t : Ref «第十三条の取引») : Decidable («第十三条の規定の適用を免れる目的» w t) := by
  unfold «第十三条の規定の適用を免れる目的»; infer_instance

/-- 第五項: いかなる名義・方法をもつてするかを問わず、銀行又はその子会社等が第一項本文又は第二項前段の
規定の適用を免れる目的で信用の供与等を行つた場合であつて、名義人以外の者が実質的に当該信用の供与等を
受けるときは、実質的に受ける者に対する信用の供与等としてこれらの規定を適用する。その相手方。 -/
@[provision "13/5", term "いかなる名義をもつてするかを問わず、又はいかなる方法をもつてするかを問わず、銀行又はその子会社等が第一項本文又は第二項前段の規定の適用を免れる目的で信用の供与等を行つた場合であつて、名義人以外の者が実質的に当該信用の供与等を受けるときは、当該信用の供与等は、銀行又はその子会社等の実質的に当該信用の供与等を受ける者に対する信用の供与等として、これらの規定を適用する"
    en "whatever the name or method, where the bank or its subsidiary, etc. extends credit to evade paragraph 1 or 2 and a person other than the nominal party substantively receives it, those provisions apply to it as credit to the person who substantively receives it"]
def «第十三条の規定を適用する相手方» (w : «第十三条の事実») (t : Ref «第十三条の取引») : Ref «民法».«人» :=
  if w.«名義人以外の者が実質的に受ける» t = true ∧ «第十三条の規定の適用を免れる目的» w t then
    w.«実質的に当該信用の供与等を受ける者» t
  else w.«取引の名義人» t

/-! ### 同一人に対する信用の供与等の額 -/


/-- 第一項: 銀行自身の同一人に対する区分 `k` の信用の供与等の額（第四項によりみなされる額を除く。その信用の供与等が
区分 `k` に属しないときは零。）。 -/
@[provision "13/1", term "銀行の同一人（当該同一人と政令で定める特殊の関係のある者を含む。以下この条において同じ。）に対する信用の供与等（信用の供与又は出資（信用の供与又は出資に相当するものを含む。）として政令で定めるものをいう。以下この条において同じ。）の額は、政令で定める区分ごとに"
    en "amount of the bank's credit extension, etc. to the same person, per category"]
def «銀行の同一人に対する信用の供与等の額» (w : «第十三条の事実») (k : «第十三条の区分»)
    («銀行» «同一人» : Ref «民法».«人») : Nat :=
  if k.«政令で定める区分の番号» ∈ w.«銀行の同一人に対する信用の供与等が属する政令で定める区分の番号» «銀行» «同一人» then
    «第十三条第一項の信用の供与等の額» w «銀行» «同一人»
  else 0

/-- 第二項: 当該銀行及び当該子会社等の同一人に対する区分 `k` の信用の供与等の額の合算額（その信用の供与等が区分 `k` に
属しないときは零。）。 -/
@[provision "13/2", term "当該銀行及び当該子会社等又は当該子会社等の同一人に対する信用の供与等の額は、政令で定める区分ごとに、合算し"
    en "aggregate amount of credit extension, etc. by the bank and its subsidiaries, etc. to the same person, per category"]
def «銀行及び子会社等の同一人に対する信用の供与等の合算額» (w : «第十三条の事実») (k : «第十三条の区分»)
    («銀行» «同一人» : Ref «民法».«人») : Nat :=
  if k.«政令で定める区分の番号» ∈ w.«銀行の同一人に対する信用の供与等が属する政令で定める区分の番号» «銀行» «同一人» then
    «第十三条第二項の信用の供与等の額» w «銀行» «同一人»
  else 0

/-! ### 限度額 -/

/-- 第一項: 信用供与等限度額（当該銀行の自己資本の額に政令で定める率を乗じて得た額）。 -/
@[provision "13/1", term "当該銀行の自己資本の額に政令で定める率を乗じて得た額（以下この条において「信用供与等限度額」という。）"
    en "credit limit (the bank's equity capital multiplied by the rate specified by Cabinet Order)"]
def «信用供与等限度額» (w : «第十三条の事実») (k : «第十三条の区分») («銀行» : Ref «民法».«人») : Rat :=
  («第十三条の自己資本の額» w «銀行» : Rat) * k.«第一項の政令で定める率»

/-- 第二項: 合算信用供与等限度額（当該銀行及び当該子会社等の自己資本の純合計額に政令で定める率を
乗じて得た額）。 -/
@[provision "13/2", term "当該銀行及び当該子会社等の自己資本の純合計額に政令で定める率を乗じて得た額（以下この条において「合算信用供与等限度額」という。）"
    en "aggregate credit limit (net total equity capital multiplied by the rate specified by Cabinet Order)"]
def «合算信用供与等限度額» (w : «第十三条の事実») (k : «第十三条の区分») («銀行» : Ref «民法».«人») : Rat :=
  («第十三条の自己資本の純合計額» w «銀行» : Rat) * k.«第二項の政令で定める率»

/-- 第二項: 合算額が合算信用供与等限度額を超える。 -/
@[provision "13/2", term "当該銀行及び当該子会社等又は当該子会社等の同一人に対する信用の供与等の額は、政令で定める区分ごとに、合算して、当該銀行及び当該子会社等の自己資本の純合計額に政令で定める率を乗じて得た額（以下この条において「合算信用供与等限度額」という。）を超え"
    en "the aggregate amount exceeds the aggregate credit limit"]
def «合算信用供与等限度額を超える» (w : «第十三条の事実») (k : «第十三条の区分»)
    («銀行» «同一人» : Ref «民法».«人») : Prop :=
  («銀行及び子会社等の同一人に対する信用の供与等の合算額» w k «銀行» «同一人» : Rat) >
    «合算信用供与等限度額» w k «銀行»

instance (w : «第十三条の事実») (k : «第十三条の区分») (b s : Ref «民法».«人») :
    Decidable («合算信用供与等限度額を超える» w k b s) := by
  unfold «合算信用供与等限度額を超える»; infer_instance

/-- 第四項: 第二項の場合において、合計額が合算信用供与等限度額を超えることとなつたときは、その超える部分の
信用の供与等の額は、当該銀行の信用の供与等の額とみなす。そのみなされる額（円）。超えないときは零。 -/
@[provision "13/4", term "第二項の場合において、銀行及びその子会社等又はその子会社等の同一人に対する信用の供与等の合計額が合算信用供与等限度額を超えることとなつたときは、その超える部分の信用の供与等の額は、当該銀行の信用の供与等の額とみなす"
    en "in the case of paragraph 2, where the total exceeds the aggregate credit limit, the excess is deemed the bank's credit extension, etc."]
def «第四項により銀行の信用の供与等の額とみなされる額» (w : «第十三条の事実») (k : «第十三条の区分»)
    («銀行» «同一人» : Ref «民法».«人») : Rat :=
  if «第十三条の子会社等を有する» w «銀行» ∧ «合算信用供与等限度額を超える» w k «銀行» «同一人» then
    («銀行及び子会社等の同一人に対する信用の供与等の合算額» w k «銀行» «同一人» : Rat) -
      «合算信用供与等限度額» w k «銀行»
  else 0

/-- 第一項（第四項によりみなされる額を含む。）: 銀行の同一人に対する信用の供与等の額が、区分ごとに、信用供与等
限度額を超える（第四項によりみなされる額は、子会社等を有し合算信用供与等限度額を超える場合に限り、その超える部分）。 -/
@[provision "13/1", term "銀行の同一人（当該同一人と政令で定める特殊の関係のある者を含む。以下この条において同じ。）に対する信用の供与等（信用の供与又は出資（信用の供与又は出資に相当するものを含む。）として政令で定めるものをいう。以下この条において同じ。）の額は、政令で定める区分ごとに、当該銀行の自己資本の額に政令で定める率を乗じて得た額（以下この条において「信用供与等限度額」という。）を超え"
    en "the amount of the bank's credit extension, etc. to the same person exceeds the credit limit for the category"]
def «第十三条の信用供与等限度額を超える» (w : «第十三条の事実») (k : «第十三条の区分»)
    («銀行» «同一人» : Ref «民法».«人») : Prop :=
  («銀行の同一人に対する信用の供与等の額» w k «銀行» «同一人» : Rat) +
      «第四項により銀行の信用の供与等の額とみなされる額» w k «銀行» «同一人» >
    «信用供与等限度額» w k «銀行»

instance (w : «第十三条の事実») (k : «第十三条の区分») (b s : Ref «民法».«人») :
    Decidable («第十三条の信用供与等限度額を超える» w k b s) := by
  unfold «第十三条の信用供与等限度額を超える»; infer_instance

/-! ### ただし書 -/

/-- 第一項ただし書: 共同新設分割（二以上の株式会社又は合同会社が共同してする新設分割）。 -/
@[provision "13/1", term "共同新設分割（二以上の株式会社又は合同会社が共同してする新設分割をいう。第十六条の四第四項第四号及び第五十二条の二十二第一項において同じ。）"
    en "joint incorporation-type company split (an incorporation-type split jointly conducted by two or more stock or limited liability companies)"]
def «共同新設分割» (s : «信用の供与等を受けている者の合併、共同新設分割又は吸収分割») : Prop :=
  2 ≤ s.«共同して新設分割をした株式会社又は合同会社の数»

instance (s : «信用の供与等を受けている者の合併、共同新設分割又は吸収分割») : Decidable («共同新設分割» s) := by
  unfold «共同新設分割»; infer_instance

/-- 第一項ただし書: 信用の供与等を受けている者が合併をし、共同新設分割若しくは吸収分割をし、又は事業を
譲り受けた。 -/
@[provision "13/1", term "合併をし、共同新設分割（二以上の株式会社又は合同会社が共同してする新設分割をいう。第十六条の四第四項第四号及び第五十二条の二十二第一項において同じ。）若しくは吸収分割をし、又は事業を譲り受けた"
    en "has merged, carried out a joint incorporation-type split or an absorption-type split, or acquired a business"]
def «合併等をした» (s : «第十三条ただし書の事情») : Prop :=
  s.«合併をし» = true ∨ «共同新設分割» s.«to信用の供与等を受けている者の合併、共同新設分割又は吸収分割» ∨
  s.«吸収分割をし» = true ∨ s.«事業を譲り受けた» = true

instance (s : «第十三条ただし書の事情») : Decidable («合併等をした» s) := by
  unfold «合併等をした»; infer_instance

/-- 第一項ただし書: 信用の供与等を受けている者が合併等をしたことにより銀行の同一人に対する信用の供与等の額が
信用供与等限度額を超えることとなる場合。 -/
@[provision "13/1", term "信用の供与等を受けている者が合併をし、共同新設分割（二以上の株式会社又は合同会社が共同してする新設分割をいう。第十六条の四第四項第四号及び第五十二条の二十二第一項において同じ。）若しくは吸収分割をし、又は事業を譲り受けたことにより銀行の同一人に対する信用の供与等の額が信用供与等限度額を超えることとなる場合"
    en "where the credit recipient's merger, split or business acquisition causes the bank's credit to the same person to exceed the credit limit"]
def «合併等により信用供与等限度額を超えることとなる場合» (s : «第十三条ただし書の事情») : Prop :=
  «合併等をした» s ∧ s.«合併等をしたことにより信用供与等限度額を超えることとなる» = true

instance (s : «第十三条ただし書の事情») : Decidable («合併等により信用供与等限度額を超えることとなる場合» s) := by
  unfold «合併等により信用供与等限度額を超えることとなる場合»; infer_instance

/-- 第一項ただし書: 信用の供与等を受けている者の合併等により限度額を超えることとなる場合その他政令で
定めるやむを得ない理由がある場合において、内閣総理大臣の承認を受けたときは、この限りでない。 -/
@[provision "13/1", term "ただし、信用の供与等を受けている者が合併をし、共同新設分割（二以上の株式会社又は合同会社が共同してする新設分割をいう。第十六条の四第四項第四号及び第五十二条の二十二第一項において同じ。）若しくは吸収分割をし、又は事業を譲り受けたことにより銀行の同一人に対する信用の供与等の額が信用供与等限度額を超えることとなる場合その他政令で定めるやむを得ない理由がある場合において、内閣総理大臣の承認を受けたときは、この限りでない"
    en "provided that this does not apply where, in such a case or for another unavoidable reason specified by Cabinet Order, the approval of the Prime Minister has been obtained"]
def «第十三条第一項ただし書» (w : «第十三条の事実») («銀行» «同一人» : Ref «民法».«人») : Prop :=
  («合併等により信用供与等限度額を超えることとなる場合» (w.«第一項ただし書の事情» «銀行» «同一人») ∨
    «第十三条の政令で定めるやむを得ない理由がある» w «銀行» «同一人») ∧
  (w.«第一項ただし書の事情» «銀行» «同一人»).«限度額を超えることについて内閣総理大臣の承認を受けた» = true

instance (w : «第十三条の事実») (b s : Ref «民法».«人») : Decidable («第十三条第一項ただし書» w b s) := by
  unfold «第十三条第一項ただし書»; infer_instance

/-- 第二項後段: この場合においては、前項ただし書の規定を準用する。 -/
@[provision "13/2", term "この場合においては、前項ただし書の規定を準用する"
    en "in this case, the proviso to the preceding paragraph applies mutatis mutandis", entity]
structure «第十三条第二項後段の準用» where
  deriving Repr, DecidableEq

/-- 第二項後段: 前項ただし書の規定を準用する（同項の信用供与等限度額は合算信用供与等限度額と読む。準用の事情と
準用する場合の政令で定めるやむを得ない理由を第一項ただし書のものとして読んだ状況の上で、前項ただし書の定義を呼ぶ。）。 -/
@[provision "13/2", applies "13/1" reading "信用供与等限度額" "合算信用供与等限度額", term "前項ただし書の規定を準用する"
    en "the proviso to the preceding paragraph applies mutatis mutandis"]
def «第十三条第二項において準用する第一項ただし書» (w : «第十三条の事実») («銀行» «同一人» : Ref «民法».«人») :
    Prop :=
  «第十三条第一項ただし書»
    { w with
      «第一項ただし書の事情» := w.«第二項後段において準用する第一項ただし書の事情»
      «第一項ただし書の政令で定めるやむを得ない理由がある» :=
        w.«第二項後段において準用する第一項ただし書の政令で定めるやむを得ない理由がある» }
    «銀行» «同一人»

instance (w : «第十三条の事実») (b s : Ref «民法».«人») :
    Decidable («第十三条第二項において準用する第一項ただし書» w b s) := by
  unfold «第十三条第二項において準用する第一項ただし書»; infer_instance

/-! ### 違反 -/

/-- 第一項: 銀行の同一人に対する信用の供与等の額は、区分ごとに、信用供与等限度額を超えてはならない
（第四項によりみなされる額を含む。ただし書の場合を除く。）。その違反。 -/
@[provision "13/1", term "銀行の同一人（当該同一人と政令で定める特殊の関係のある者を含む。以下この条において同じ。）に対する信用の供与等（信用の供与又は出資（信用の供与又は出資に相当するものを含む。）として政令で定めるものをいう。以下この条において同じ。）の額は、政令で定める区分ごとに、当該銀行の自己資本の額に政令で定める率を乗じて得た額（以下この条において「信用供与等限度額」という。）を超えてはならない。ただし、信用の供与等を受けている者が合併をし、共同新設分割（二以上の株式会社又は合同会社が共同してする新設分割をいう。第十六条の四第四項第四号及び第五十二条の二十二第一項において同じ。）若しくは吸収分割をし、又は事業を譲り受けたことにより銀行の同一人に対する信用の供与等の額が信用供与等限度額を超えることとなる場合その他政令で定めるやむを得ない理由がある場合において、内閣総理大臣の承認を受けたときは、この限りでない"
    en "the amount of a bank's credit extension, etc. to the same person must not exceed the credit limit per category, unless the proviso applies"]
def «第十三条第一項に違反する» (w : «第十三条の事実») (k : «第十三条の区分»)
    («銀行» «同一人» : Ref «民法».«人») : Prop :=
  «銀行法».«銀行» w.«to銀行の事実» «銀行» ∧
  unless' («第十三条の信用供与等限度額を超える» w k «銀行» «同一人»)
    («第十三条第一項ただし書» w «銀行» «同一人»)

instance (w : «第十三条の事実») (k : «第十三条の区分») (b s : Ref «民法».«人») :
    Decidable («第十三条第一項に違反する» w k b s) := by
  unfold «第十三条第一項に違反する»; infer_instance

/-- 第二項: 銀行が子会社等を有する場合には、当該銀行及び当該子会社等の同一人に対する信用の供与等の額は、
区分ごとに、合算して合算信用供与等限度額を超えてはならない（準用する前項ただし書の場合を除く。）。
その違反。 -/
@[provision "13/2", term "銀行が子会社（内閣府令で定める会社を除く。）その他の当該銀行と内閣府令で定める特殊の関係のある者（以下この条において「子会社等」という。）を有する場合には、当該銀行及び当該子会社等又は当該子会社等の同一人に対する信用の供与等の額は、政令で定める区分ごとに、合算して、当該銀行及び当該子会社等の自己資本の純合計額に政令で定める率を乗じて得た額（以下この条において「合算信用供与等限度額」という。）を超えてはならない"
    en "where a bank has subsidiaries, etc., the aggregate credit extension, etc. to the same person must not exceed the aggregate credit limit per category"]
def «第十三条第二項に違反する» (w : «第十三条の事実») (k : «第十三条の区分»)
    («銀行» «同一人» : Ref «民法».«人») : Prop :=
  «銀行法».«銀行» w.«to銀行の事実» «銀行» ∧ «第十三条の子会社等を有する» w «銀行» ∧
  unless' («合算信用供与等限度額を超える» w k «銀行» «同一人»)
    («第十三条第二項において準用する第一項ただし書» w «銀行» «同一人»)

instance (w : «第十三条の事実») (k : «第十三条の区分») (b s : Ref «民法».«人») :
    Decidable («第十三条第二項に違反する» w k b s) := by
  unfold «第十三条第二項に違反する»; infer_instance

end «銀行法»
