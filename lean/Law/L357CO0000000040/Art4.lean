import Horei
import Law.L129AC0000000089.Persons
import Law.L356AC0000000059.Art2
import Law.L356AC0000000059.Art13
import Law.L357CO0000000040.Art4_2

/-! # 銀行法施行令 第四条（同一人に対する信用の供与等）

銀行法第十三条の委任事項を定める第一項〜第十四項をすべて符号化する。

関係による符号化（`Horei.Relation`）:
* 人（銀行、同一人、法人等、個人である株主、債務者等）はすべて `Ref «民法».«人»` である。会社・子会社・
  銀行・銀行持株会社・銀行主要株主・議決権の数は銀行法第二条の定義による。意思決定機関の支配と重要な影響の
  関係（内閣府令）、組合その他これらに準ずる事業体であるかは、同じ文言の第四条の二の状況
  `«特定関係者の判断の事実»` の事実をそのまま用い、`«子法人等»`（第四条の二第二項）で支配の閉包を求める。
  本条に固有の事実（受信者連結基準法人等、国又は外国政府、第一号ロの「準ずる者」）は状況
  `«受信合算対象者の判断の事実»` に置く。旧符号化の番号による参照（`«主体»`・`«関係者»`）はなくなつた。
* 合算子法人等（第二項）は、実質子法人等（実質親法人等は受信者連結基準法人等に限る。）、実質子法人等以外の
  子会社（後段のみなしを、増えなくなるまで千回を上限として繰り返す。）、第三号の法人等の論理和とする。
  合算関連法人等（第三項）は、受信者連結基準法人等又はその合算子法人等が重要な影響を与える関係（内閣府令。
  第四条の二の `«重要な影響の関係»`）による。議決権による子会社等の候補は、保有者が議決権を保有する発行者
  である。
* 第一項各号の除外（「…に該当するものを除く」）は号ごとの定義に書く。第一号ロ・ハ・ヘ・ト・チ・リの
  「…とする法人等」「ロに掲げる者の…」のように他の者を経由して定まる者は、この状況の人
  （`«この状況の人»`。挙げたものがすべてである。）から探す。第一号リの合算会社、第二号ロの同一人支配会社は
  第五項のみなしにより、増えなくなるまで繰り返して求める。第一号リ（４）の「ホ又はヘに掲げる者が…保有する
  会社」は、それらの者の一人が過半数を保有する会社とする（トと同じ）。第一号リの「同一人自身又は合算会社及び
  ホ又はヘに掲げる者が」はそれらの者の保有を合わせて判定する。
* 第四項（法第二条第十一項の準用）は、同項による算入を含む第二条の `«過半数の議決権を保有する»` を
  呼ぶ定義として置く。
* 第六項〜第十四項は、法第十三条の符号化（`Law.L356AC0000000059.Art13`）が入力として受け取る委任事項
  （信用の供与等、区分と率、やむを得ない理由、第三項各号の信用の供与等）を定める。法第十三条の入力が
  本条に適合することを表す定義（`«…の入力が本条に適合する»` など）を状況 `«第四条の信用の供与等の事実»`
  （法第十三条の事実と本条の事実を合わせたもの）の上に置く。区分と率は法第十三条の `«第十三条の区分»` の値
  として与える。
* 第六項の類型は取引（`«第十三条の取引»`）の事実、第九項・第十二項の事情は債務者等（信用の供与等を受けて
  いる者）、当該銀行、同一人についての事実（一人、二人又は三人の間の事実）、第十三項の相手方の類型は人の
  事実、政府保証は取引の事実、第十四項の「実質的に同一と認められる」は信用の供与等を行う者と相手方の間の
  事実とする。債務者等は、当該銀行（第十二項では当該銀行及びその子会社等）が行つた信用の供与等で同一人に
  対するもの（法第十三条第一項括弧書の特殊の関係のある者を含む。）の相手方である。
* 判断を要する事項（「予見し難い」「著しい支障」「困難」「実質的に同一と認められる」）は
  `status "open"`、内閣府令への委任は `status "delegated"` の入力とする。第九項第三号・第十二項第二号・第四号の
  「新たに加わることにより（有することとなることにより）…超えることとなる」は原因の判断を含むので、前後の
  状況の比較ではなく事実として問う。

読み方: `«受信合算対象者» w 当該銀行 同一人 q` は、q が当該銀行にとつて同一人と特殊の関係のある者（受信合算
対象者）であるかを問う。`«第九項のやむを得ない理由» w 当該銀行 同一人 債務者等` は、当該銀行の債務者等に対する
信用の供与等について第九項各号の理由があるかを問う。
-/

-- lint: allow reference 4/5 第五項のみなしは第一号リ・第二号ロの会社を求める閉包（«第一号リの会社の一覧»・«第二号ロの会社の一覧»）として置き、«第四条第二号ロ» はその閉包を呼ぶ。
-- lint: allow reference 4/6/4 第四号の「前三号に掲げるものに類するもの」は内閣府令が定める類型であり、取引の類型（«第四条第六項の類型»）の一つとして入力する。前三号の類型とは互いに排他である。
-- lint: allow reference 4/8/1 率は区分ごとの定数である。信用の供与等がどの区分に属するかは «第七項の区分に属する» が判定し、«第十三条の区分としての区分» が区分と率を結び付ける。
-- lint: allow reference 4/8/2 第八項第一号と同じ理由による。
-- lint: allow reference 4/11/1 第八項第一号と同じ理由による（第十項で準用する区分は «第十項において準用する第七項の区分に属する» が判定する。）。
-- lint: allow reference 4/11/2 第八項第一号と同じ理由による。
-- lint: allow reference 4/13/2 「前号に該当する法人を除く」は相手方の類型（«第四条第十三項の相手方»）の構成子が互いに排他であることで表す。

-- lint: allow reference 4/2 「前項に規定する「合算子法人等」」は語が用いられる項を示すにとどまり、第一項の定義（«受信合算対象者» など）が本項の «合算子法人等» を呼ぶ（本項から前項を呼ぶと循環する。）。
-- lint: allow party 4/3 「役員若しくは使用人である者」は合算関連法人等の内閣府令で定める定義の中で法人等の使用人を述べる語であり、電子決済等取扱業者の使用人（«第十六条の八の二_使用人»）ではない。
-- lint: allow party 4/9/1 「当該銀行」は法第十三条第一項の信用の供与等を行う銀行（同項の主体）を指し、銀行であることは法第十三条の側で «銀行法».«銀行» により判断される。本項の理由はその銀行を引数に受け取る（挙げられた定義は施行規則の別の概念である。）。
-- lint: allow party 4/9/2 第九項第一号と同じ理由による。
-- lint: allow party 4/9/4 第九項第一号と同じ理由による。
-- lint: allow party 4/12/2 第九項第一号と同じ理由による（法第十三条第二項の銀行）。

open Horei

namespace «銀行法施行令»

instrument "357CO0000000040" "357CO0000000040_20260525_507CO0000000244" "政令" "銀行法施行令"

open «銀行法»

/-! ## 第一項〜第五項 受信合算対象者 -/

/-- 第一項〜第三項の判断に必要な事実（第四条の二の事実に加えて問うもの）。 -/
@[provision "4", situation]
structure «受信合算対象者の判断の事実» extends «特定関係者の判断の事実» where
  /-- 第二項第一号: その法人等が、連結してその計算書類その他の書類を作成するものとされる法人等として内閣府令で
  定めるもの（受信者連結基準法人等）に該当するか（委任事項）。 -/
  «受信者連結基準法人等として内閣府令で定める法人等» : Ref «民法».«人» → Bool
  /-- 第一項第一号ホ: その者が国又は外国政府であるか（会社以外の者である場合に限つて問う。）。 -/
  «国又は外国政府である者» : Ref «民法».«人» → Bool
  /-- 第一項第一号ロ: その者（第一引数）が、その同一人自身（第二引数）を合算子法人等とする法人等に準ずる者と
  して内閣府令で定める者に該当するか（委任事項）。 -/
  «合算子法人等とする法人等に準ずる者として内閣府令で定める者» :
    («準ずる者» : Ref «民法».«人») → («同一人自身» : Ref «民法».«人») → Bool
attribute [provision "4/2/1", term "連結してその計算書類その他の書類を作成するものとされる法人等として内閣府令で定めるもの" en "entity specified by Cabinet Office Ordinance as one deemed to prepare consolidated financial statements and other documents"] «銀行法施行令».«受信合算対象者の判断の事実».«受信者連結基準法人等として内閣府令で定める法人等»
attribute [provision "4/1/1/5", term "国及び外国政府" en "the State and foreign governments"] «銀行法施行令».«受信合算対象者の判断の事実».«国又は外国政府である者»
attribute [provision "4/1/1/2", term "法人等に準ずる者として内閣府令で定める者" en "person specified by Cabinet Office Ordinance as equivalent to such an entity"] «銀行法施行令».«受信合算対象者の判断の事実».«合算子法人等とする法人等に準ずる者として内閣府令で定める者»

/-- 第一項第一号ロ: 法人等（会社、組合その他これらに準ずる事業体（外国におけるこれらに相当するものを
含む。））。 -/
@[provision "4/1/1/2", term "法人等（会社、組合その他これらに準ずる事業体（外国におけるこれらに相当するものを含む。）をいう" en "entity (a company, partnership or other comparable business body, including foreign equivalents)"]
def «第四条の法人等» (w : «受信合算対象者の判断の事実») («法人等» : Ref «民法».«人») : Prop :=
  «会社» w.«to人及び法人の事実» «法人等» ∨ w.«組合その他これらに準ずる事業体である» «法人等» = true

instance (w : «受信合算対象者の判断の事実») (c : Ref «民法».«人») : Decidable («第四条の法人等» w c) := by
  unfold «第四条の法人等»; infer_instance

/-- 第四項: 法第二条第十一項の規定の準用。 -/
@[provision "4/4", term "法第二条第十一項の規定は、第一項及び第二項の議決権の割合を算定する場合について準用する" en "Article 2(11) of the Act applies mutatis mutandis to calculating the ratio of voting rights under paragraphs (1) and (2)", entity]
structure «第四条第四項の準用» where
  deriving Repr, DecidableEq

/-- 第四項: 法第二条第十一項の規定は、第一項及び第二項の議決権の割合を算定する場合について準用する。
「保有者たち」が（合わせて）c の総株主等の議決権の百分の五十を超える議決権を保有する。 -/
@[provision "4/4", term "議決権の割合を算定する" en "calculating the ratio of voting rights", applies "356AC0000000059:2/11"]
def «第四条の過半数の議決権を保有する» (w : «受信合算対象者の判断の事実»)
    («保有者たち» : List (Ref «民法».«人»)) (c : Ref «民法».«人») : Prop :=
  «過半数の議決権を保有する» w.«to子会社の事実» «保有者たち» c

instance (w : «受信合算対象者の判断の事実») (hs : List (Ref «民法».«人»)) (c : Ref «民法».«人») :
    Decidable («第四条の過半数の議決権を保有する» w hs c) := by
  unfold «第四条の過半数の議決権を保有する»; infer_instance

/-! ### 第二項 合算子法人等 -/

/-- 第二項第一号: 受信者連結基準法人等（連結してその計算書類その他の書類を作成するものとされる法人等
として内閣府令で定めるもの）。 -/
@[provision "4/2/1", term "連結してその計算書類その他の書類を作成するものとされる法人等として内閣府令で定めるもの（第三号及び次項において「受信者連結基準法人等」という" en "entity specified by Cabinet Office Ordinance as one deemed to prepare consolidated financial statements and other documents (\"credit-recipient consolidation-basis entity\" in item (iii) and the next paragraph)" status "delegated"]
def «受信者連結基準法人等» (w : «受信合算対象者の判断の事実») («法人等» : Ref «民法».«人») : Prop :=
  w.«受信者連結基準法人等として内閣府令で定める法人等» «法人等» = true

instance (w : «受信合算対象者の判断の事実») (p : Ref «民法».«人») : Decidable («受信者連結基準法人等» w p) := by
  unfold «受信者連結基準法人等»; infer_instance

/-- 第二項第一号: 実質親法人等（意思決定機関を支配している法人等として内閣府令で定めるもので、受信者
連結基準法人等に限る。）p がその意思決定機関を支配している他の法人等 c（実質子法人等）。後段により、
実質親法人等及びその実質子法人等又は実質子法人等が支配している他の法人等を含む（第四条の二の
`«子法人等»` の閉包を用いる。）。 -/
@[provision "4/2/1", term "他の法人等の財務及び営業又は事業の方針を決定する機関（以下この号及び次条第二項において「意思決定機関」という。）を支配している法人等として内閣府令で定めるもの（連結してその計算書類その他の書類を作成するものとされる法人等として内閣府令で定めるもの（第三号及び次項において「受信者連結基準法人等」という。）に限る。以下この項において「実質親法人等」という。）がその意思決定機関を支配している他の法人等（以下この項において「実質子法人等」という。）。この場合において、実質親法人等及びその一若しくは二以上の実質子法人等又は当該実質親法人等の一若しくは二以上の実質子法人等がその意思決定機関を支配している他の法人等は、当該実質親法人等の実質子法人等とみなす" en "an other entity whose decision-making body is controlled by a de facto parent entity (\"de facto subsidiary entity\"); in this case, another entity controlled by the de facto parent and its de facto subsidiaries, or by its de facto subsidiaries, is deemed its de facto subsidiary"]
def «実質子法人等» (w : «受信合算対象者の判断の事実») («実質親法人等» «他の法人等» : Ref «民法».«人») : Prop :=
  «受信者連結基準法人等» w «実質親法人等» ∧ «子法人等» w.«to法人等の支配の事実» «実質親法人等» «他の法人等»

instance (w : «受信合算対象者の判断の事実») (p c : Ref «民法».«人») : Decidable («実質子法人等» w p c) := by
  unfold «実質子法人等»; infer_instance

/-- 第二項第一号: p の実質子法人等の一覧（p が受信者連結基準法人等でなければ、ない。）。 -/
@[provision "4/2/1", term "この場合において、実質親法人等及びその一若しくは二以上の実質子法人等又は当該実質親法人等の一若しくは二以上の実質子法人等がその意思決定機関を支配している他の法人等は、当該実質親法人等の実質子法人等とみなす" en "in this case, another entity whose decision-making body is controlled by the de facto parent and its de facto subsidiaries, or by its de facto subsidiaries, is deemed its de facto subsidiary"]
def «実質子法人等の一覧» (w : «受信合算対象者の判断の事実») (p : Ref «民法».«人») : List (Ref «民法».«人») :=
  if «受信者連結基準法人等» w p then «子法人等の一覧» w.«to法人等の支配の事実» p else []

/-- 第二項第二号: 実質子法人等以外の子会社として、p 及び既にそうされた会社 s を加えて判定される会社。
子会社（法第二条第八項）で前号に掲げる法人等でないもの、及び実質親法人等及びその実質子法人等若しくは
実質子法人等以外の子会社（又はこれらのみ）が過半数の議決権を保有する他の会社（前号に掲げる法人等を除く。）。
候補は p の子会社と、それらの者が議決権を保有する発行者である。 -/
@[provision "4/2/2", term "実質親法人等及びその一若しくは二以上の実質子法人等若しくは実質子法人等以外の子会社又は当該実質親法人等の一若しくは二以上の実質子法人等若しくは実質子法人等以外の子会社がその総株主等の議決権の百分の五十を超える議決権を保有する他の会社（前号に掲げる法人等を除く。）" en "another company more than fifty percent of whose voting rights are held by the de facto parent and its de facto subsidiaries or other subsidiaries, or by those subsidiaries (excluding entities in the preceding item)"]
def «実質子法人等以外の子会社とされる会社» (w : «受信合算対象者の判断の事実») (p : Ref «民法».«人»)
    (s : List (Ref «民法».«人»)) : List (Ref «民法».«人») :=
  let «保有者» := p :: («実質子法人等の一覧» w p ++ s)
  ((«子会社の一覧» w.«to子会社の事実» p ++ ((«保有者»).flatMap (fun h => (w.«保有する議決権» h).map w.«議決権の発行者»)).eraseDups).eraseDups).filter
    (fun c => decide (c ≠ p ∧ «会社» w.«to人及び法人の事実» c ∧ ¬ «実質子法人等» w p c ∧
      («子会社» w.«to子会社の事実» p c ∨ «第四条の過半数の議決権を保有する» w «保有者» c)))

/-- 第二項第二号後段: みなしを繰り返し適用する。増えなくなれば、そこで止まる（`n` は繰返しの上限）。 -/
@[provision "4/2/2", term "当該実質親法人等の実質子法人等以外の子会社とみなす" en "deemed subsidiaries other than de facto subsidiary entities of the de facto parent"]
def «実質子法人等以外の子会社の探索» (w : «受信合算対象者の判断の事実») (p : Ref «民法».«人») :
    Nat → List (Ref «民法».«人») → List (Ref «民法».«人»)
  | 0, s => s
  | n + 1, s =>
    let t := «実質子法人等以外の子会社とされる会社» w p s
    if t.length ≤ s.length then s else «実質子法人等以外の子会社の探索» w p n t

/-- 第二項第二号: p の実質子法人等以外の子会社の一覧（後段のみなしを、増えなくなるまで千回を上限として
繰り返す。）。 -/
@[provision "4/2/2", term "この場合において、実質親法人等及びその一若しくは二以上の実質子法人等若しくは実質子法人等以外の子会社又は当該実質親法人等の一若しくは二以上の実質子法人等若しくは実質子法人等以外の子会社がその総株主等の議決権の百分の五十を超える議決権を保有する他の会社（前号に掲げる法人等を除く。）は、当該実質親法人等の実質子法人等以外の子会社とみなす" en "in this case, another company more than fifty percent of whose voting rights are held by the de facto parent and its de facto subsidiaries or other subsidiaries, or by those subsidiaries, is deemed its subsidiary other than a de facto subsidiary entity"]
def «実質子法人等以外の子会社の一覧» (w : «受信合算対象者の判断の事実») (p : Ref «民法».«人») :
    List (Ref «民法».«人») :=
  «実質子法人等以外の子会社の探索» w p 1000 []

/-- 第二項第二号: 子会社（前号に掲げる法人等を除く。）（実質子法人等以外の子会社）。後段のみなしを含む。 -/
@[provision "4/2/2", term "子会社（前号に掲げる法人等を除く。以下この号において「実質子法人等以外の子会社」という。）。この場合において、実質親法人等及びその一若しくは二以上の実質子法人等若しくは実質子法人等以外の子会社又は当該実質親法人等の一若しくは二以上の実質子法人等若しくは実質子法人等以外の子会社がその総株主等の議決権の百分の五十を超える議決権を保有する他の会社（前号に掲げる法人等を除く。）は、当該実質親法人等の実質子法人等以外の子会社とみなす" en "subsidiary company (excluding entities in the preceding item; \"subsidiary other than de facto subsidiary entities\"), including companies deemed such"]
def «実質子法人等以外の子会社» (w : «受信合算対象者の判断の事実») («実質親法人等» «他の法人等» : Ref «民法».«人») :
    Prop :=
  «他の法人等» ∈ «実質子法人等以外の子会社の一覧» w «実質親法人等»

instance (w : «受信合算対象者の判断の事実») (p c : Ref «民法».«人») :
    Decidable («実質子法人等以外の子会社» w p c) := by
  unfold «実質子法人等以外の子会社»; infer_instance

/-- 第二項第三号: 前号に掲げる会社（受信者連結基準法人等に限る。）の実質子法人等（前二号に掲げる法人等を
除く。）。 -/
@[provision "4/2/3", term "前号に掲げる会社（受信者連結基準法人等に限る。）の実質子法人等（前二号に掲げる法人等を除く。）" en "de facto subsidiary entities of a company in the preceding item (limited to credit-recipient consolidation-basis entities), excluding entities in the preceding two items"]
def «第四条第二項第三号の法人等» (w : «受信合算対象者の判断の事実») (p c : Ref «民法».«人») : Prop :=
  c ≠ p ∧ ¬ «実質子法人等» w p c ∧ ¬ «実質子法人等以外の子会社» w p c ∧
  ∃ m ∈ «実質子法人等以外の子会社の一覧» w p, «実質子法人等» w m c

instance (w : «受信合算対象者の判断の事実») (p c : Ref «民法».«人») :
    Decidable («第四条第二項第三号の法人等» w p c) := by
  unfold «第四条第二項第三号の法人等»; infer_instance

/-- 第二項: 「合算子法人等」とは、第一号〜第三号に掲げる法人等をいう。「他の法人等」は「法人等」の合算子
法人等である。 -/
@[provision "4/2", term "前項に規定する「合算子法人等」とは、次に掲げる法人等をいう" en "\"aggregated subsidiary entity\" in the preceding paragraph means the following entities"]
def «合算子法人等» (w : «受信合算対象者の判断の事実») («法人等» «他の法人等» : Ref «民法».«人») : Prop :=
  «実質子法人等» w «法人等» «他の法人等» ∨ «実質子法人等以外の子会社» w «法人等» «他の法人等» ∨
  «第四条第二項第三号の法人等» w «法人等» «他の法人等»

instance (w : «受信合算対象者の判断の事実») (p c : Ref «民法».«人») : Decidable («合算子法人等» w p c) := by
  unfold «合算子法人等»; infer_instance

/-- 第二項・第三項: p の合算子法人等の一覧（第一号・第二号の一覧と、第二号の会社の実質子法人等のうち第三号に
当たるもの）。 -/
@[provision "4/2", term "次に掲げる法人等" en "the following entities"]
def «合算子法人等の一覧» (w : «受信合算対象者の判断の事実») (p : Ref «民法».«人») : List (Ref «民法».«人») :=
  («実質子法人等の一覧» w p ++ «実質子法人等以外の子会社の一覧» w p ++
    ((«実質子法人等以外の子会社の一覧» w p).flatMap («実質子法人等の一覧» w)).filter
      (fun c => decide («第四条第二項第三号の法人等» w p c))).eraseDups

/-- 第三項: 「合算関連法人等」とは、法人等（受信者連結基準法人等に限る。）又はその合算子法人等が出資、
役員等の就任、融資、債務の保証若しくは担保の提供、技術の提供又は営業上若しくは事業上の取引等を通じて、
財務及び営業又は事業の方針の決定に対して重要な影響を与えることができる他の法人等（合算子法人等を除く。）
として内閣府令で定めるものをいう。「他の法人等」は「法人等」の合算関連法人等である。 -/
@[provision "4/3", term "第一項に規定する「合算関連法人等」とは、法人等（受信者連結基準法人等に限る。）又はその合算子法人等（前項に規定する合算子法人等をいう。以下この項において同じ。）が出資、取締役その他これに準ずる役職への当該法人等の役員若しくは使用人である者若しくはこれらであつた者の就任、融資、債務の保証若しくは担保の提供、技術の提供又は営業上若しくは事業上の取引等を通じて、財務及び営業又は事業の方針の決定に対して重要な影響を与えることができる他の法人等（合算子法人等を除く。）として内閣府令で定めるものをいう" en "\"aggregated affiliated entity\" in paragraph (1) means another entity specified by Cabinet Office Ordinance on whose financial and business policy decisions an entity or its aggregated subsidiaries can exert significant influence"]
def «合算関連法人等» (w : «受信合算対象者の判断の事実») («法人等» «他の法人等» : Ref «民法».«人») : Prop :=
  «受信者連結基準法人等» w «法人等» ∧ «他の法人等» ≠ «法人等» ∧ «第四条の法人等» w «他の法人等» ∧
  ¬ «合算子法人等» w «法人等» «他の法人等» ∧
  ∃ r ∈ («法人等» :: «合算子法人等の一覧» w «法人等»).flatMap w.«重要な影響の関係»,
    w.«相手方の法人等» r = «他の法人等» ∧ w.«支配等をする法人等» r ≠ [] ∧
      ∀ k ∈ w.«支配等をする法人等» r, k ∈ «法人等» :: «合算子法人等の一覧» w «法人等»

instance (w : «受信合算対象者の判断の事実») (p c : Ref «民法».«人») : Decidable («合算関連法人等» w p c) := by
  unfold «合算関連法人等»; infer_instance

/-- 第一項: c は p の合算子法人等又は合算関連法人等である。 -/
@[provision "4/1", term "合算子法人等又は合算関連法人等" en "aggregated subsidiary entity or aggregated affiliated entity"]
def «合算子法人等又は合算関連法人等» (w : «受信合算対象者の判断の事実») (p c : Ref «民法».«人») : Prop :=
  «合算子法人等» w p c ∨ «合算関連法人等» w p c

instance (w : «受信合算対象者の判断の事実») (p c : Ref «民法».«人») :
    Decidable («合算子法人等又は合算関連法人等» w p c) := by
  unfold «合算子法人等又は合算関連法人等»; infer_instance

/-! ### 第一項第一号 同一人自身が会社である場合 -/

/-- 第一号イ: 当該同一人自身 s の合算子法人等。 -/
@[provision "4/1/1/1", term "当該同一人自身の合算子法人等" en "aggregated subsidiary entities of the same person itself"]
def «第四条第一号イ» (w : «受信合算対象者の判断の事実») (s q : Ref «民法».«人») : Prop :=
  «合算子法人等» w s q

instance (w : «受信合算対象者の判断の事実») (s q : Ref «民法».«人») : Decidable («第四条第一号イ» w s q) := by
  unfold «第四条第一号イ»; infer_instance

/-- 第一号ロ: 当該同一人自身を合算子法人等とする法人等の、当該法人等に準ずる者として内閣府令で定める者。 -/
@[provision "4/1/1/2", term "当該法人等に準ずる者として内閣府令で定める者" en "persons specified by Cabinet Office Ordinance as equivalent to such entity" status "delegated"]
def «合算子法人等とする法人等に準ずる者» (w : «受信合算対象者の判断の事実») (s q : Ref «民法».«人») : Prop :=
  w.«合算子法人等とする法人等に準ずる者として内閣府令で定める者» q s = true

instance (w : «受信合算対象者の判断の事実») (s q : Ref «民法».«人») :
    Decidable («合算子法人等とする法人等に準ずる者» w s q) := by
  unfold «合算子法人等とする法人等に準ずる者»; infer_instance

/-- 第一号ロ: 当該同一人自身を合算子法人等とする法人等及び当該法人等に準ずる者として内閣府令で定める者。 -/
@[provision "4/1/1/2", term "当該同一人自身を合算子法人等とする法人等（会社、組合その他これらに準ずる事業体（外国におけるこれらに相当するものを含む。）をいう。以下この条並びに次条第二項及び第三項において同じ。）及び当該法人等に準ずる者として内閣府令で定める者" en "entities having the same person itself as an aggregated subsidiary entity, and persons specified by Cabinet Office Ordinance as equivalent to them"]
def «第四条第一号ロ» (w : «受信合算対象者の判断の事実») (s q : Ref «民法».«人») : Prop :=
  («第四条の法人等» w q ∧ «合算子法人等» w q s) ∨ «合算子法人等とする法人等に準ずる者» w s q

instance (w : «受信合算対象者の判断の事実») (s q : Ref «民法».«人») : Decidable («第四条第一号ロ» w s q) := by
  unfold «第四条第一号ロ»; infer_instance

/-- 第一号ハ: ロに掲げる者の合算子法人等（当該同一人自身及びイ又はロに掲げる者に該当するものを除く。）。
ロに掲げる者は、この状況の人から探す。 -/
@[provision "4/1/1/3", term "ロに掲げる者の合算子法人等（当該同一人自身及びイ又はロに掲げる者に該当するものを除く。）" en "aggregated subsidiary entities of persons in (b), excluding the same person itself and persons in (a) or (b)"]
def «第四条第一号ハ» (w : «受信合算対象者の判断の事実») (s q : Ref «民法».«人») : Prop :=
  q ≠ s ∧ ¬ «第四条第一号イ» w s q ∧ ¬ «第四条第一号ロ» w s q ∧
  ∃ r ∈ w.«この状況の人», «第四条第一号ロ» w s r ∧ «合算子法人等» w r q

instance (w : «受信合算対象者の判断の事実») (s q : Ref «民法».«人») : Decidable («第四条第一号ハ» w s q) := by
  unfold «第四条第一号ハ»; infer_instance

/-- 第一号イからハまでに掲げる者。 -/
@[provision "4/1/1/4", term "イからハまでに掲げる者" en "persons in (a) to (c)"]
def «第四条第一号イからハまで» (w : «受信合算対象者の判断の事実») (s q : Ref «民法».«人») : Prop :=
  «第四条第一号イ» w s q ∨ «第四条第一号ロ» w s q ∨ «第四条第一号ハ» w s q

instance (w : «受信合算対象者の判断の事実») (s q : Ref «民法».«人») :
    Decidable («第四条第一号イからハまで» w s q) := by
  unfold «第四条第一号イからハまで»; infer_instance

/-- 第一号ニ: 当該同一人自身又はイからハまでに掲げる者の合算関連法人等（当該同一人自身及びイからハまでに
掲げる者に該当するものを除く。）。 -/
@[provision "4/1/1/4", term "当該同一人自身又はイからハまでに掲げる者の合算関連法人等（当該同一人自身及びイからハまでに掲げる者に該当するものを除く。）" en "aggregated affiliated entities of the same person itself or of persons in (a) to (c), excluding the same person itself and persons in (a) to (c)"]
def «第四条第一号ニ» (w : «受信合算対象者の判断の事実») (s q : Ref «民法».«人») : Prop :=
  q ≠ s ∧ ¬ «第四条第一号イからハまで» w s q ∧
  («合算関連法人等» w s q ∨
    ∃ r ∈ w.«この状況の人», «第四条第一号イからハまで» w s r ∧ «合算関連法人等» w r q)

instance (w : «受信合算対象者の判断の事実») (s q : Ref «民法».«人») : Decidable («第四条第一号ニ» w s q) := by
  unfold «第四条第一号ニ»; infer_instance

/-- 第一号ホ・ヘ: 会社以外の者（国及び外国政府を除く。）。 -/
@[provision "4/1/1/5", term "会社以外の者（国及び外国政府を除く。ヘ及び次号において同じ。）" en "a person other than a company (excluding the State and foreign governments)"]
def «国及び外国政府を除く会社以外の者» (w : «受信合算対象者の判断の事実») (h : Ref «民法».«人») : Prop :=
  ¬ «会社» w.«to人及び法人の事実» h ∧ w.«国又は外国政府である者» h = false

instance (w : «受信合算対象者の判断の事実») (h : Ref «民法».«人») :
    Decidable («国及び外国政府を除く会社以外の者» w h) := by
  unfold «国及び外国政府を除く会社以外の者»; infer_instance

/-- 第一号ホ: 会社以外の者（国及び外国政府を除く。）であつて、当該同一人自身の総株主等の議決権の百分の
五十を超える議決権を保有するもの（ロに掲げる者に該当するものを除く。）。 -/
@[provision "4/1/1/5", term "会社以外の者（国及び外国政府を除く。ヘ及び次号において同じ。）であつて、当該同一人自身の総株主等の議決権（法第二条第六項に規定する総株主等の議決権をいう。以下同じ。）の百分の五十を超える議決権（同項に規定する議決権をいう。以下同じ。）を保有するもの（ロに掲げる者に該当するものを除く。）" en "persons other than companies holding more than fifty percent of the voting rights of all shareholders, etc. of the same person itself (excluding persons in (b))"]
def «第四条第一号ホ» (w : «受信合算対象者の判断の事実») (s q : Ref «民法».«人») : Prop :=
  «国及び外国政府を除く会社以外の者» w q ∧ ¬ «第四条第一号ロ» w s q ∧
  «第四条の過半数の議決権を保有する» w [q] s

instance (w : «受信合算対象者の判断の事実») (s q : Ref «民法».«人») : Decidable («第四条第一号ホ» w s q) := by
  unfold «第四条第一号ホ»; infer_instance

/-- 第一号ヘ: 会社以外の者であつて、ロに掲げる者の総株主等の議決権の百分の五十を超える議決権を保有する
もの（ロに掲げる者に該当するものを除く。）。 -/
@[provision "4/1/1/6", term "会社以外の者であつて、ロに掲げる者の総株主等の議決権の百分の五十を超える議決権を保有するもの（ロに掲げる者に該当するものを除く。）" en "persons other than companies holding more than fifty percent of the voting rights of all shareholders, etc. of persons in (b) (excluding persons in (b))"]
def «第四条第一号ヘ» (w : «受信合算対象者の判断の事実») (s q : Ref «民法».«人») : Prop :=
  «国及び外国政府を除く会社以外の者» w q ∧ ¬ «第四条第一号ロ» w s q ∧
  ∃ r ∈ w.«この状況の人», «第四条第一号ロ» w s r ∧ «第四条の過半数の議決権を保有する» w [q] r

instance (w : «受信合算対象者の判断の事実») (s q : Ref «民法».«人») : Decidable («第四条第一号ヘ» w s q) := by
  unfold «第四条第一号ヘ»; infer_instance

/-- 第一号イからヘまでに掲げる者。 -/
@[provision "4/1/1/7", term "イからヘまでに掲げる者" en "persons in (a) to (f)"]
def «第四条第一号イからヘまで» (w : «受信合算対象者の判断の事実») (s q : Ref «民法».«人») : Prop :=
  «第四条第一号イからハまで» w s q ∨ «第四条第一号ニ» w s q ∨ «第四条第一号ホ» w s q ∨
  «第四条第一号ヘ» w s q

instance (w : «受信合算対象者の判断の事実») (s q : Ref «民法».«人») :
    Decidable («第四条第一号イからヘまで» w s q) := by
  unfold «第四条第一号イからヘまで»; infer_instance

/-- 第一号ト: ホ又はヘに掲げる者がその総株主等の議決権の百分の五十を超える議決権を保有する法人等（当該
同一人自身及びイからヘまでに掲げる者に該当するものを除く。）。 -/
@[provision "4/1/1/7", term "ホ又はヘに掲げる者がその総株主等の議決権の百分の五十を超える議決権を保有する法人等（当該同一人自身及びイからヘまでに掲げる者に該当するものを除く。）" en "entities more than fifty percent of whose voting rights are held by persons in (e) or (f), excluding the same person itself and persons in (a) to (f)"]
def «第四条第一号ト» (w : «受信合算対象者の判断の事実») (s q : Ref «民法».«人») : Prop :=
  «第四条の法人等» w q ∧ q ≠ s ∧ ¬ «第四条第一号イからヘまで» w s q ∧
  ∃ h ∈ w.«この状況の人», («第四条第一号ホ» w s h ∨ «第四条第一号ヘ» w s h) ∧
    «第四条の過半数の議決権を保有する» w [h] q

instance (w : «受信合算対象者の判断の事実») (s q : Ref «民法».«人») : Decidable («第四条第一号ト» w s q) := by
  unfold «第四条第一号ト»; infer_instance

/-- 第一号チ: トに掲げる者の合算子法人等及び合算関連法人等（当該同一人自身及びイからトまでに掲げる者に
該当するものを除く。）。 -/
@[provision "4/1/1/8", term "トに掲げる者の合算子法人等及び合算関連法人等（当該同一人自身及びイからトまでに掲げる者に該当するものを除く。）" en "aggregated subsidiary and affiliated entities of persons in (g), excluding the same person itself and persons in (a) to (g)"]
def «第四条第一号チ» (w : «受信合算対象者の判断の事実») (s q : Ref «民法».«人») : Prop :=
  q ≠ s ∧ ¬ «第四条第一号イからヘまで» w s q ∧ ¬ «第四条第一号ト» w s q ∧
  ∃ r ∈ w.«この状況の人», «第四条第一号ト» w s r ∧ «合算子法人等又は合算関連法人等» w r q

instance (w : «受信合算対象者の判断の事実») (s q : Ref «民法».«人») : Decidable («第四条第一号チ» w s q) := by
  unfold «第四条第一号チ»; infer_instance

/-- 第一号リ: ヘに掲げる者のうち、当該同一人自身を子会社とする会社の総株主等の議決権の百分の五十を超える
議決権を保有する者、及びホに掲げる者。 -/
@[provision "4/1/1/9", term "ホ又はヘに掲げる者（ヘに掲げる者にあつては、当該同一人自身を子会社（法第二条第八項に規定する子会社をいう。以下同じ。）とする会社の総株主等の議決権の百分の五十を超える議決権を保有する者に限る。（４）において同じ。）" en "persons in (e) or (f) (for (f), limited to those holding more than fifty percent of the voting rights of a company having the same person itself as a subsidiary)"]
def «第四条第一号リのホ又はヘに掲げる者» (w : «受信合算対象者の判断の事実») (s h : Ref «民法».«人») : Prop :=
  «第四条第一号ホ» w s h ∨
  («第四条第一号ヘ» w s h ∧
    ∃ c ∈ w.«この状況の人», «子会社» w.«to子会社の事実» c s ∧ «第四条の過半数の議決権を保有する» w [h] c)

instance (w : «受信合算対象者の判断の事実») (s h : Ref «民法».«人») :
    Decidable («第四条第一号リのホ又はヘに掲げる者» w s h) := by
  unfold «第四条第一号リのホ又はヘに掲げる者»; infer_instance

/-- 第一号リ（１）: 当該同一人自身の子会社。 -/
@[provision "4/1/1/9/1", term "当該同一人自身の子会社" en "subsidiary companies of the same person itself"]
def «合算会社の一» (w : «受信合算対象者の判断の事実») (s c : Ref «民法».«人») : Prop :=
  «子会社» w.«to子会社の事実» s c

instance (w : «受信合算対象者の判断の事実») (s c : Ref «民法».«人») : Decidable («合算会社の一» w s c) := by
  unfold «合算会社の一»; infer_instance

/-- 第一号リ（２）: 当該同一人自身を子会社とする会社。 -/
@[provision "4/1/1/9/2", term "当該同一人自身を子会社とする会社" en "companies having the same person itself as a subsidiary"]
def «合算会社の二» (w : «受信合算対象者の判断の事実») (s c : Ref «民法».«人») : Prop :=
  «会社» w.«to人及び法人の事実» c ∧ «子会社» w.«to子会社の事実» c s

instance (w : «受信合算対象者の判断の事実») (s c : Ref «民法».«人») : Decidable («合算会社の二» w s c) := by
  unfold «合算会社の二»; infer_instance

/-- 第一号リ（３）: （２）に掲げる会社の子会社（当該同一人自身及び（１）又は（２）に掲げる会社に該当する
ものを除く。）。 -/
@[provision "4/1/1/9/3", term "（２）に掲げる会社の子会社（当該同一人自身及び（１）又は（２）に掲げる会社に該当するものを除く。）" en "subsidiaries of companies in (2), excluding the same person itself and companies in (1) or (2)"]
def «合算会社の三» (w : «受信合算対象者の判断の事実») (s c : Ref «民法».«人») : Prop :=
  c ≠ s ∧ ¬ «合算会社の一» w s c ∧ ¬ «合算会社の二» w s c ∧
  ∃ m ∈ w.«この状況の人», «合算会社の二» w s m ∧ «子会社» w.«to子会社の事実» m c

instance (w : «受信合算対象者の判断の事実») (s c : Ref «民法».«人») : Decidable («合算会社の三» w s c) := by
  unfold «合算会社の三»; infer_instance

/-- 第一号リ（４）: ホ又はヘに掲げる者がその総株主等の議決権の百分の五十を超える議決権を保有する会社
（当該同一人自身及び（２）に掲げる会社に該当するものを除く。）及び当該会社の子会社。 -/
@[provision "4/1/1/9/4", term "ホ又はヘに掲げる者がその総株主等の議決権の百分の五十を超える議決権を保有する会社（当該同一人自身及び（２）に掲げる会社に該当するものを除く。）及び当該会社の子会社" en "companies more than fifty percent of whose voting rights are held by persons in (e) or (f) (excluding the same person itself and companies in (2)), and their subsidiaries"]
def «合算会社の四» (w : «受信合算対象者の判断の事実») (s c : Ref «民法».«人») : Prop :=
  let «保有される会社» := fun (m : Ref «民法».«人») =>
    «会社» w.«to人及び法人の事実» m ∧ m ≠ s ∧ ¬ «合算会社の二» w s m ∧
      ∃ h ∈ w.«この状況の人», «第四条第一号リのホ又はヘに掲げる者» w s h ∧
        «第四条の過半数の議決権を保有する» w [h] m
  «保有される会社» c ∨ ∃ m ∈ w.«この状況の人», «保有される会社» m ∧ «子会社» w.«to子会社の事実» m c

instance (w : «受信合算対象者の判断の事実») (s c : Ref «民法».«人») : Decidable («合算会社の四» w s c) := by
  unfold «合算会社の四»; infer_instance

/-- 第一号リ（１）〜（４）に掲げる会社（合算会社）。 -/
@[provision "4/1/1/9", term "次に掲げる会社（第五項において「合算会社」という" en "the following companies (\"aggregated companies\" in paragraph (5))"]
def «合算会社の基本» (w : «受信合算対象者の判断の事実») (s c : Ref «民法».«人») : Prop :=
  «合算会社の一» w s c ∨ «合算会社の二» w s c ∨ «合算会社の三» w s c ∨ «合算会社の四» w s c

instance (w : «受信合算対象者の判断の事実») (s c : Ref «民法».«人») : Decidable («合算会社の基本» w s c) := by
  unfold «合算会社の基本»; infer_instance

/-- 第一号リの除外: 当該同一人自身及びイからニまで、ト又はチに掲げる者。 -/
@[provision "4/1/1/9", term "当該同一人自身及びイからニまで、ト又はチに掲げる者" en "the same person itself and persons in (a) to (d), (g) or (h)"]
def «第四条第一号リから除かれる者» (w : «受信合算対象者の判断の事実») (s q : Ref «民法».«人») : Prop :=
  q = s ∨ «第四条第一号イからハまで» w s q ∨ «第四条第一号ニ» w s q ∨
  «第四条第一号ト» w s q ∨ «第四条第一号チ» w s q

instance (w : «受信合算対象者の判断の事実») (s q : Ref «民法».«人») :
    Decidable («第四条第一号リから除かれる者» w s q) := by
  unfold «第四条第一号リから除かれる者»; infer_instance

/-- 第一号リ・第五項: 当該同一人自身又は合算会社（既にリに掲げる会社とされた会社 `r` を含む。第五項）
及びホ又はヘに掲げる者が合わせてその総株主等の議決権の百分の五十を超える議決権を保有する他の会社。
合算会社とホ又はヘに掲げる者はこの状況の人から、会社の候補はそれらの者が議決権を保有する発行者から探す。 -/
@[provision "4/5", term "第一項第一号リに掲げる会社" en "companies listed in paragraph (1), item (i), (j)"]
def «第一号リの会社とされる会社» (w : «受信合算対象者の判断の事実») (s : Ref «民法».«人»)
    (r : List (Ref «民法».«人»)) : List (Ref «民法».«人») :=
  let «保有者» := s :: (w.«この状況の人».filter (fun c => decide («合算会社の基本» w s c ∨
      «第四条第一号リのホ又はヘに掲げる者» w s c)) ++ r)
  (((«保有者»).flatMap (fun h => (w.«保有する議決権» h).map w.«議決権の発行者»)).eraseDups).filter (fun c =>
    decide («会社» w.«to人及び法人の事実» c ∧ ¬ «第四条第一号リから除かれる者» w s c ∧
      «第四条の過半数の議決権を保有する» w «保有者» c))

/-- 第五項: リに掲げる会社を合算会社とみなして繰り返す。増えなくなれば、そこで止まる（`n` は繰返しの
上限）。 -/
@[provision "4/5", term "第一項第一号リに掲げる会社" "合算会社" "とみなす" en "companies in paragraph (1)(i)(j) are deemed aggregated companies"]
def «第一号リの会社の探索» (w : «受信合算対象者の判断の事実») (s : Ref «民法».«人») :
    Nat → List (Ref «民法».«人») → List (Ref «民法».«人»)
  | 0, r => r
  | n + 1, r =>
    let t := «第一号リの会社とされる会社» w s r
    if t.length ≤ r.length then r else «第一号リの会社の探索» w s n t

/-- 第一号リ・第五項: リに掲げる会社の一覧（第五項のみなしを、増えなくなるまで千回を上限として繰り返す。）。 -/
@[provision "4/5", term "第一項第一号リに掲げる会社" "同項各号の規定の適用については、それぞれ合算会社" "とみなす" en "companies in paragraph (1)(i)(j) are, for the application of the items of that paragraph, deemed aggregated companies"]
def «第一号リの会社の一覧» (w : «受信合算対象者の判断の事実») (s : Ref «民法».«人») : List (Ref «民法».«人») :=
  «第一号リの会社の探索» w s 1000 []

/-- 第一号リ: 当該同一人自身又は合算会社及びホ又はヘに掲げる者がその総株主等の議決権の百分の五十を超える
議決権を保有する他の会社（当該同一人自身及びイからニまで、ト又はチに掲げる者に該当するものを除く。）。 -/
@[provision "4/1/1/9", term "当該同一人自身又は次に掲げる会社（第五項において「合算会社」という。）及びホ又はヘに掲げる者（ヘに掲げる者にあつては、当該同一人自身を子会社（法第二条第八項に規定する子会社をいう。以下同じ。）とする会社の総株主等の議決権の百分の五十を超える議決権を保有する者に限る。（４）において同じ。）がその総株主等の議決権の百分の五十を超える議決権を保有する他の会社（当該同一人自身及びイからニまで、ト又はチに掲げる者に該当するものを除く。）" en "other companies more than fifty percent of whose voting rights are held by the same person itself, or by aggregated companies and persons in (e) or (f), excluding the same person itself and persons in (a) to (d), (g) or (h)"]
def «第四条第一号リ» (w : «受信合算対象者の判断の事実») (s q : Ref «民法».«人») : Prop :=
  q ∈ «第一号リの会社の一覧» w s

instance (w : «受信合算対象者の判断の事実») (s q : Ref «民法».«人») : Decidable («第四条第一号リ» w s q) := by
  unfold «第四条第一号リ»; infer_instance

/-- 第一項第一号: 同一人自身が会社である場合における次に掲げる者（イ〜リ）。 -/
@[provision "4/1/1", term "同一人自身が会社である場合における次に掲げる者" en "where the same person itself is a company, the following persons"]
def «第四条第一項第一号に掲げる者» (w : «受信合算対象者の判断の事実») (s q : Ref «民法».«人») : Prop :=
  «会社» w.«to人及び法人の事実» s ∧
  («第四条第一号イからヘまで» w s q ∨ «第四条第一号ト» w s q ∨ «第四条第一号チ» w s q ∨
    «第四条第一号リ» w s q)

instance (w : «受信合算対象者の判断の事実») (s q : Ref «民法».«人») :
    Decidable («第四条第一項第一号に掲げる者» w s q) := by
  unfold «第四条第一項第一号に掲げる者»; infer_instance

/-! ### 第一項第二号 同一人自身が会社以外の者である場合 -/

/-- 第二号イ: 当該同一人自身がその総株主等の議決権の百分の五十を超える議決権を保有する会社。 -/
@[provision "4/1/2/1", term "当該同一人自身がその総株主等の議決権の百分の五十を超える議決権を保有する会社（ロ及び第五項において「同一人支配会社」という。）" en "companies more than fifty percent of whose voting rights are held by the same person itself (\"companies controlled by the same person\")"]
def «第四条第二号イ» (w : «受信合算対象者の判断の事実») (s q : Ref «民法».«人») : Prop :=
  «会社» w.«to人及び法人の事実» q ∧ q ≠ s ∧ «第四条の過半数の議決権を保有する» w [s] q

instance (w : «受信合算対象者の判断の事実») (s q : Ref «民法».«人») : Decidable («第四条第二号イ» w s q) := by
  unfold «第四条第二号イ»; infer_instance

/-- 第二号ロ・第五項: 当該同一人自身及び同一人支配会社（既にロに掲げる会社とされた会社 `r` を含む。
第五項）が合わせて過半数の議決権を保有する他の会社（イに掲げる者を除く。）。候補はそれらの者が議決権を
保有する発行者である。 -/
@[provision "4/5", term "同項第二号ロに掲げる会社" en "companies listed in item (ii)(b) of that paragraph"]
def «第二号ロの会社とされる会社» (w : «受信合算対象者の判断の事実») (s : Ref «民法».«人»)
    (r : List (Ref «民法».«人»)) : List (Ref «民法».«人») :=
  let «同一人支配会社» :=
    ((([s]).flatMap (fun h => (w.«保有する議決権» h).map w.«議決権の発行者»)).eraseDups).filter (fun c => decide («第四条第二号イ» w s c)) ++ r
  (((s :: «同一人支配会社»).flatMap (fun h => (w.«保有する議決権» h).map w.«議決権の発行者»)).eraseDups).filter (fun c =>
    decide («会社» w.«to人及び法人の事実» c ∧ c ≠ s ∧ ¬ «第四条第二号イ» w s c ∧
      «第四条の過半数の議決権を保有する» w (s :: «同一人支配会社») c))

/-- 第五項: ロに掲げる会社を同一人支配会社とみなして繰り返す。増えなくなれば、そこで止まる。 -/
@[provision "4/5", term "同項第二号ロに掲げる会社" "同一人支配会社とみなす" en "companies in item (ii)(b) are deemed companies controlled by the same person"]
def «第二号ロの会社の探索» (w : «受信合算対象者の判断の事実») (s : Ref «民法».«人») :
    Nat → List (Ref «民法».«人») → List (Ref «民法».«人»)
  | 0, r => r
  | n + 1, r =>
    let t := «第二号ロの会社とされる会社» w s r
    if t.length ≤ r.length then r else «第二号ロの会社の探索» w s n t

/-- 第二号ロ・第五項: ロに掲げる会社の一覧（第五項のみなしを、増えなくなるまで千回を上限として繰り返す。）。 -/
@[provision "4/5", term "同項第二号ロに掲げる会社は、" "同項各号の規定の適用については、それぞれ" "同一人支配会社とみなす" en "companies in item (ii)(b) are, for the application of the items of that paragraph, deemed companies controlled by the same person"]
def «第二号ロの会社の一覧» (w : «受信合算対象者の判断の事実») (s : Ref «民法».«人») : List (Ref «民法».«人») :=
  «第二号ロの会社の探索» w s 1000 []

/-- 第二号ロ: 当該同一人自身及びその一若しくは二以上の同一人支配会社又は当該同一人自身の一若しくは二以上の
同一人支配会社がその総株主等の議決権の百分の五十を超える議決権を保有する他の会社（イに掲げる者を除く。）。
同一人自身と同一人支配会社の保有を合わせて判定する（保有者を加えて数が減ることはないため。）。 -/
@[provision "4/1/2/2", term "当該同一人自身及びその一若しくは二以上の同一人支配会社又は当該同一人自身の一若しくは二以上の同一人支配会社がその総株主等の議決権の百分の五十を超える議決権を保有する他の会社（イに掲げる者に該当するものを除く。）" en "other companies more than fifty percent of whose voting rights are held by the same person itself and one or more companies it controls, or by one or more companies it controls (excluding persons in (a))"]
def «第四条第二号ロ» (w : «受信合算対象者の判断の事実») (s q : Ref «民法».«人») : Prop :=
  q ∈ «第二号ロの会社の一覧» w s

instance (w : «受信合算対象者の判断の事実») (s q : Ref «民法».«人») : Decidable («第四条第二号ロ» w s q) := by
  unfold «第四条第二号ロ»; infer_instance

/-- 第一項第二号: 同一人自身が会社以外の者（国及び外国政府を除く。第一号ホ）である場合における次に掲げる者（イ・ロ）。 -/
@[provision "4/1/2", term "同一人自身が会社以外の者である場合における次に掲げる者" en "where the same person itself is a person other than a company, the following persons"]
def «第四条第一項第二号に掲げる者» (w : «受信合算対象者の判断の事実») (s q : Ref «民法».«人») : Prop :=
  «国及び外国政府を除く会社以外の者» w s ∧ («第四条第二号イ» w s q ∨ «第四条第二号ロ» w s q)

instance (w : «受信合算対象者の判断の事実») (s q : Ref «民法».«人») :
    Decidable («第四条第一項第二号に掲げる者» w s q) := by
  unfold «第四条第一項第二号に掲げる者»; infer_instance

/-! ### 第一項 柱書 -/

/-- 第一項: 当該銀行 b を合算子法人等若しくは合算関連法人等とする銀行持株会社 h。 -/
@[provision "4/1", term "当該銀行を合算子法人等又は合算関連法人等とする銀行持株会社" en "bank holding company having the bank as its aggregated subsidiary or affiliated entity"]
def «銀行を合算子法人等又は合算関連法人等とする銀行持株会社» (w : «受信合算対象者の判断の事実»)
    («当該銀行» «銀行持株会社» : Ref «民法».«人») : Prop :=
  «銀行法».«銀行持株会社» w.«to持株会社の事実» «銀行持株会社» ∧
  «合算子法人等又は合算関連法人等» w «銀行持株会社» «当該銀行»

instance (w : «受信合算対象者の判断の事実») (b h : Ref «民法».«人») :
    Decidable («銀行を合算子法人等又は合算関連法人等とする銀行持株会社» w b h) := by
  unfold «銀行を合算子法人等又は合算関連法人等とする銀行持株会社»; infer_instance

/-- 第一項: 当該銀行、当該銀行の合算子法人等及び合算関連法人等、当該銀行を合算子法人等又は合算関連法人等と
する銀行持株会社並びに当該銀行持株会社の合算子法人等及び合算関連法人等（銀行の側の者）。銀行持株会社は
この状況の人から探す。 -/
@[provision "4/1", term "当該銀行、当該銀行の合算子法人等及び合算関連法人等、当該銀行を合算子法人等又は合算関連法人等とする銀行持株会社並びに当該銀行持株会社の合算子法人等及び合算関連法人等" en "the bank, its aggregated subsidiary and affiliated entities, bank holding companies having it as such, and their aggregated subsidiary and affiliated entities"]
def «当該銀行の側の者» (w : «受信合算対象者の判断の事実») («当該銀行» q : Ref «民法».«人») : Prop :=
  q = «当該銀行» ∨ «合算子法人等又は合算関連法人等» w «当該銀行» q ∨
  «銀行を合算子法人等又は合算関連法人等とする銀行持株会社» w «当該銀行» q ∨
  ∃ h ∈ w.«この状況の人», «銀行を合算子法人等又は合算関連法人等とする銀行持株会社» w «当該銀行» h ∧
    «合算子法人等又は合算関連法人等» w h q

instance (w : «受信合算対象者の判断の事実») (b q : Ref «民法».«人») : Decidable («当該銀行の側の者» w b q) := by
  unfold «当該銀行の側の者»; infer_instance

/-- 第一項: 法第十三条第一項本文に規定する政令で定める特殊の関係のある者は、同一人自身が当該銀行の側の者
でない場合の、第一号又は第二号に掲げる者（当該銀行の側の者を除く。）（受信合算対象者）とする。 -/
@[provision "4/1", term "同一人（当該政令で定める特殊の関係のある者を除く。以下この項において「同一人自身」という。）が当該銀行の合算子法人等若しくは合算関連法人等、当該銀行を合算子法人等若しくは合算関連法人等とする銀行持株会社（法第二条第十三項に規定する銀行持株会社をいう。以下同じ。）又は当該銀行持株会社の合算子法人等若しくは合算関連法人等でない場合の次に掲げる者（当該銀行、当該銀行の合算子法人等及び合算関連法人等、当該銀行を合算子法人等又は合算関連法人等とする銀行持株会社並びに当該銀行持株会社の合算子法人等及び合算関連法人等を除く。第九項及び第十二項において「受信合算対象者」という" en "where the same person itself is not an aggregated subsidiary or affiliated entity of the bank or of its bank holding company, the persons listed below excluding the bank side (\"persons aggregated with the credit recipient\")"]
def «受信合算対象者» (w : «受信合算対象者の判断の事実») («当該銀行» «同一人» q : Ref «民法».«人») : Prop :=
  «銀行» w.«to銀行の事実» «当該銀行» ∧ ¬ «当該銀行の側の者» w «当該銀行» «同一人» ∧ q ≠ «同一人» ∧
  unless' («第四条第一項第一号に掲げる者» w «同一人» q ∨ «第四条第一項第二号に掲げる者» w «同一人» q)
    («当該銀行の側の者» w «当該銀行» q)

instance (w : «受信合算対象者の判断の事実») (b s q : Ref «民法».«人») : Decidable («受信合算対象者» w b s q) := by
  unfold «受信合算対象者»; infer_instance

/-! ## 第六項 信用の供与等 -/

/-- 第六項: 取引の類型（各号の内閣府令で定めるもののいずれに当たるか）。 -/
@[provision "4/6"]
inductive «第四条第六項の類型» where
  /-- 第一号: 貸出金として内閣府令で定めるもの。 -/
  | «貸出金»
  /-- 第二号: 債務の保証として内閣府令で定めるもの。 -/
  | «債務の保証»
  /-- 第三号: 出資として内閣府令で定めるもの。 -/
  | «出資»
  /-- 第四号: 前三号に掲げるものに類するものとして内閣府令で定めるもの。 -/
  | «前三号に類するもの»
  deriving Repr, DecidableEq
attribute [provision "4/6/1", term "貸出金" en "loans"] «銀行法施行令».«第四条第六項の類型».«貸出金»
attribute [provision "4/6/2", term "債務の保証" en "guarantees of obligations"] «銀行法施行令».«第四条第六項の類型».«債務の保証»
attribute [provision "4/6/3", term "出資" en "investments"] «銀行法施行令».«第四条第六項の類型».«出資»
attribute [provision "4/6/4", term "前三号に掲げるものに類するもの" en "items similar to those in the preceding three items"] «銀行法施行令».«第四条第六項の類型».«前三号に類するもの»

/-- 第六項の判断に必要な、取引の事実。 -/
@[provision "4/6", situation]
structure «第四条第六項の事実» where
  /-- 第六項: その取引が各号の内閣府令で定めるもののいずれかに当たるか（委任事項）。 -/
  «第六項の次に掲げるものに当たる» : Ref «第十三条の取引» → Bool
  /-- 第六項: その取引が各号のいずれに当たるか（`«第六項の次に掲げるものに当たる»` が成り立つときに限つて読む。）。 -/
  «第六項の取引の類型» : Ref «第十三条の取引» → «第四条第六項の類型»
attribute [provision "4/6", term "次に掲げるもの" en "is one of the following"] «銀行法施行令».«第四条第六項の事実».«第六項の次に掲げるものに当たる»

/-- 第六項第一号: 貸出金として内閣府令で定めるもの。 -/
@[provision "4/6/1", term "貸出金として内閣府令で定めるもの" en "loans specified by Cabinet Office Ordinance" status "delegated"]
def «貸出金として内閣府令で定めるもの» (w : «第四条第六項の事実») (t : Ref «第十三条の取引») : Prop :=
  w.«第六項の次に掲げるものに当たる» t = true ∧ w.«第六項の取引の類型» t = .«貸出金»

instance (w : «第四条第六項の事実») (t : Ref «第十三条の取引») :
    Decidable («貸出金として内閣府令で定めるもの» w t) := by
  unfold «貸出金として内閣府令で定めるもの»; infer_instance

/-- 第六項第二号: 債務の保証として内閣府令で定めるもの。 -/
@[provision "4/6/2", term "債務の保証として内閣府令で定めるもの" en "guarantees of obligations specified by Cabinet Office Ordinance" status "delegated"]
def «債務の保証として内閣府令で定めるもの» (w : «第四条第六項の事実») (t : Ref «第十三条の取引») : Prop :=
  w.«第六項の次に掲げるものに当たる» t = true ∧ w.«第六項の取引の類型» t = .«債務の保証»

instance (w : «第四条第六項の事実») (t : Ref «第十三条の取引») :
    Decidable («債務の保証として内閣府令で定めるもの» w t) := by
  unfold «債務の保証として内閣府令で定めるもの»; infer_instance

/-- 第六項第三号: 出資として内閣府令で定めるもの。 -/
@[provision "4/6/3", term "出資として内閣府令で定めるもの" en "investments specified by Cabinet Office Ordinance" status "delegated"]
def «出資として内閣府令で定めるもの» (w : «第四条第六項の事実») (t : Ref «第十三条の取引») : Prop :=
  w.«第六項の次に掲げるものに当たる» t = true ∧ w.«第六項の取引の類型» t = .«出資»

instance (w : «第四条第六項の事実») (t : Ref «第十三条の取引») :
    Decidable («出資として内閣府令で定めるもの» w t) := by
  unfold «出資として内閣府令で定めるもの»; infer_instance

/-- 第六項第四号: 前三号に掲げるものに類するものとして内閣府令で定めるもの。 -/
@[provision "4/6/4", term "前三号に掲げるものに類するものとして内閣府令で定めるもの" en "items specified by Cabinet Office Ordinance as similar to those in the preceding three items" status "delegated"]
def «前三号に類するものとして内閣府令で定めるもの» (w : «第四条第六項の事実») (t : Ref «第十三条の取引») :
    Prop :=
  w.«第六項の次に掲げるものに当たる» t = true ∧ w.«第六項の取引の類型» t = .«前三号に類するもの»

instance (w : «第四条第六項の事実») (t : Ref «第十三条の取引») :
    Decidable («前三号に類するものとして内閣府令で定めるもの» w t) := by
  unfold «前三号に類するものとして内閣府令で定めるもの»; infer_instance

/-- 第六項: 法第十三条第一項本文に規定する信用の供与又は出資として政令で定めるものは、次に掲げるものと
する。 -/
@[provision "4/6", term "信用の供与又は出資（信用の供与又は出資に相当するものを含む。）として政令で定めるもの" en "extension of credit or investment (including equivalents) specified by Cabinet Order"]
def «第四条第六項の信用の供与等» (w : «第四条第六項の事実») (t : Ref «第十三条の取引») : Prop :=
  «貸出金として内閣府令で定めるもの» w t ∨ «債務の保証として内閣府令で定めるもの» w t ∨
  «出資として内閣府令で定めるもの» w t ∨ «前三号に類するものとして内閣府令で定めるもの» w t

instance (w : «第四条第六項の事実») (t : Ref «第十三条の取引») : Decidable («第四条第六項の信用の供与等» w t) := by
  unfold «第四条第六項の信用の供与等»; infer_instance

/-! ## 第七項・第八項・第十項・第十一項 区分と率 -/

/-- 第七項: 信用の供与等の区分。 -/
@[provision "4/7", term "次に掲げる信用の供与等（同項本文に規定する信用の供与等をいう。以下この条において同じ。）の区分" en "categories of the following extensions of credit, etc."]
inductive «第四条第七項の区分» where
  /-- 第一号: 同一人に対する信用の供与等。 -/
  | «同一人に対する信用の供与等»
  /-- 第二号: 主要株主基準値以上の数の議決権を保有する銀行主要株主に対する信用の供与等。 -/
  | «銀行主要株主に対する信用の供与等»
  deriving Repr, DecidableEq
attribute [provision "4/7/1", term "法第十三条第一項本文に規定する同一人（第九項及び第十二項において「同一人」という。）に対する信用の供与等" en "extension of credit, etc. to the same person under the main clause of Article 13(1) of the Act"] «銀行法施行令».«第四条第七項の区分».«同一人に対する信用の供与等»
attribute [provision "4/7/2", term "当該銀行の主要株主基準値（法第二条第九項に規定する主要株主基準値をいう。以下同じ。）以上の数の議決権を保有する銀行主要株主（同条第十項に規定する銀行主要株主をいう。以下同じ。）に対する信用の供与等" en "extension of credit, etc. to a bank major shareholder holding voting rights at or above the bank's major shareholder threshold"] «銀行法施行令».«第四条第七項の区分».«銀行主要株主に対する信用の供与等»

/-- 第七項: 当該銀行の相手方 h に対する信用の供与等が区分 k（第一号: 同一人に対する信用の供与等、第二号: 当該銀行の
主要株主基準値以上の数の議決権を保有する銀行主要株主に対する信用の供与等）に属する。 -/
@[provision "4/7", term "次に掲げる信用の供与等" en "the following extensions of credit, etc."]
def «第七項の区分に属する» (w : «銀行法».«第二条の事実») («当該銀行» h : Ref «民法».«人»)
    (k : «第四条第七項の区分») : Prop :=
  match k with
  | .«同一人に対する信用の供与等» => «銀行» w.«to銀行の事実» «当該銀行»
  | .«銀行主要株主に対する信用の供与等» =>
    «銀行» w.«to銀行の事実» «当該銀行» ∧ «銀行法».«銀行主要株主» w.«to銀行主要株主の事実» h «当該銀行»

instance (w : «銀行法».«第二条の事実») (b h : Ref «民法».«人») (k : «第四条第七項の区分») :
    Decidable («第七項の区分に属する» w b h k) := by
  unfold «第七項の区分に属する»; split <;> infer_instance

/-- 第十項: 第七項の規定の準用。 -/
@[provision "4/10", term "第七項の規定は、法第十三条第二項前段に規定する政令で定める区分について準用する" en "paragraph (7) applies mutatis mutandis to the categories specified by Cabinet Order under the first sentence of Article 13(2) of the Act", entity]
structure «第四条第十項の準用» where
  deriving Repr, DecidableEq

/-- 第十項: 第七項の規定は、法第十三条第二項前段に規定する政令で定める区分について準用する。 -/
@[provision "4/10", term "法第十三条第二項前段に規定する政令で定める区分" en "categories specified by Cabinet Order under the first sentence of Article 13(2) of the Act", applies "4/7"]
def «第十項において準用する第七項の区分に属する» (w : «銀行法».«第二条の事実») («当該銀行» h : Ref «民法».«人»)
    (k : «第四条第七項の区分») : Prop :=
  «第七項の区分に属する» w «当該銀行» h k

instance (w : «銀行法».«第二条の事実») (b h : Ref «民法».«人») (k : «第四条第七項の区分») :
    Decidable («第十項において準用する第七項の区分に属する» w b h k) := by
  unfold «第十項において準用する第七項の区分に属する»; infer_instance

/-- 第八項第一号: 前項第一号に掲げる信用の供与等の率は百分の二十五（百分率の分子）。 -/
@[provision "4/8/1", term "前項第一号に掲げる信用の供与等百分の二十五" en "extension of credit, etc. in item (i) of the preceding paragraph: twenty-five percent"]
def «第八項第一号の率の百分率» : Nat := 25

/-- 第八項第二号: 前項第二号に掲げる信用の供与等の率は百分の十五（百分率の分子）。 -/
@[provision "4/8/2", term "前項第二号に掲げる信用の供与等百分の十五" en "extension of credit, etc. in item (ii) of the preceding paragraph: fifteen percent"]
def «第八項第二号の率の百分率» : Nat := 15

/-- 第八項: 法第十三条第一項本文に規定する政令で定める率（百分率）。 -/
@[provision "4/8", term "法第十三条第一項本文に規定する政令で定める率は、次の各号に掲げる信用の供与等の区分に応じ、当該各号に定める率とする" en "the rate specified by Cabinet Order under the main clause of Article 13(1) of the Act is, for each category in the following items, the rate given there"]
def «第八項の率の百分率» (k : «第四条第七項の区分») : Nat :=
  match k with
  | .«同一人に対する信用の供与等» => «第八項第一号の率の百分率»
  | .«銀行主要株主に対する信用の供与等» => «第八項第二号の率の百分率»

/-- 第十一項第一号: 前項において準用する第七項第一号に掲げる信用の供与等の率は百分の二十五。 -/
@[provision "4/11/1", term "前項において準用する第七項第一号に掲げる信用の供与等百分の二十五" en "extension of credit, etc. in paragraph (7)(i) as applied by the preceding paragraph: twenty-five percent"]
def «第十一項第一号の率の百分率» : Nat := 25

/-- 第十一項第二号: 前項において準用する第七項第二号に掲げる信用の供与等の率は百分の十五。 -/
@[provision "4/11/2", term "前項において準用する第七項第二号に掲げる信用の供与等百分の十五" en "extension of credit, etc. in paragraph (7)(ii) as applied by the preceding paragraph: fifteen percent"]
def «第十一項第二号の率の百分率» : Nat := 15

/-- 第十一項: 法第十三条第二項前段に規定する政令で定める率（百分率）。 -/
@[provision "4/11", term "法第十三条第二項前段に規定する政令で定める率は、次の各号に掲げる信用の供与等の区分に応じ、当該各号に定める率とする" en "the rate specified by Cabinet Order under the first sentence of Article 13(2) of the Act is, for each category in the following items, the rate given there"]
def «第十一項の率の百分率» (k : «第四条第七項の区分») : Nat :=
  match k with
  | .«同一人に対する信用の供与等» => «第十一項第一号の率の百分率»
  | .«銀行主要株主に対する信用の供与等» => «第十一項第二号の率の百分率»

/-- 第七項・第八項・第十一項: 区分 k を法第十三条の区分（番号、第一項の率、第二項の率）として表したもの。
区分の番号は第七項の号の番号とする。 -/
@[provision "4/7", term "法第十三条第一項本文に規定する政令で定める区分は、次に掲げる信用の供与等（同項本文に規定する信用の供与等をいう。以下この条において同じ。）の区分とする" en "the categories specified by Cabinet Order under the main clause of Article 13(1) of the Act are the categories of the following extensions of credit, etc."]
def «第十三条の区分としての区分» (k : «第四条第七項の区分») : «第十三条の区分» :=
  ⟨match k with
    | .«同一人に対する信用の供与等» => 1
    | .«銀行主要株主に対する信用の供与等» => 2,
   («第八項の率の百分率» k : Rat) / 100, («第十一項の率の百分率» k : Rat) / 100⟩

/-! ## 第九項 やむを得ない理由（法第十三条第一項ただし書） -/

/-- 第九項・第十二項の判断に必要な事実（債務者等、当該銀行、同一人についてのもの）。 -/
@[provision "4", situation]
structure «第四条第九項の事実» where
  /-- 第九項第一号: 債務者等の事業の遂行上予見し難い緊急の資金の必要が生じたか（判断を要する事項）。 -/
  «予見し難い緊急の資金の必要が生じた» : («債務者等» : Ref «民法».«人») → Bool
  /-- 第九項第一号: 当該銀行が信用供与等限度額を超えて信用の供与等をしないこととすれば、当該債務者等の事業の
  継続に著しい支障を生ずるおそれがあるか（判断を要する事項）。 -/
  «限度額を超えて信用の供与等をしないこととすれば事業の継続に著しい支障を生ずるおそれ» :
    («銀行» : Ref «民法».«人») → («債務者等» : Ref «民法».«人») → Bool
  /-- 第九項第二号: 債務者等が電気事業法第二条第一項第八号に規定する一般送配電事業その他の内閣府令で定める国民
  経済上特に緊要な事業を行つているか（委任事項）。 -/
  «内閣府令で定める国民経済上特に緊要な事業を行つている» : («債務者等» : Ref «民法».«人») → Bool
  /-- 第九項第二号: 当該銀行が信用供与等限度額を超えて信用の供与等をしないこととすれば、当該債務者等の事業の
  安定的な遂行に困難を生ずるおそれがあるか（判断を要する事項）。 -/
  «限度額を超えて信用の供与等をしないこととすれば事業の安定的な遂行に困難を生ずるおそれ» :
    («銀行» : Ref «民法».«人») → («債務者等» : Ref «民法».«人») → Bool
  /-- 第九項第三号: 債務者等に係る受信合算対象者が新たに加わることにより、当該銀行の同一人に対する信用の供与等の
  額が信用供与等限度額を超えることとなるか。 -/
  «受信合算対象者が新たに加わることにより信用供与等限度額を超えることとなる» :
    («銀行» : Ref «民法».«人») → («同一人» : Ref «民法».«人») → («債務者等» : Ref «民法».«人») → Bool
  /-- 第九項第四号: 当該銀行又は債務者等の業務の遂行に困難を生ずるおそれがあるものとして内閣府令で定める理由が
  あるか（委任事項）。 -/
  «第九項第四号の内閣府令で定める理由がある» :
    («銀行» : Ref «民法».«人») → («債務者等» : Ref «民法».«人») → Bool
  /-- 第十二項第一号: 当該銀行及びその子会社等又はその子会社等が合算して合算信用供与等限度額を超えて信用の供与等を
  しないこととすれば、当該債務者等の事業の継続に著しい支障を生ずるおそれがあるか（判断を要する事項）。 -/
  «合算して限度額を超えて信用の供与等をしないこととすれば事業の継続に著しい支障を生ずるおそれ» :
    («銀行» : Ref «民法».«人») → («債務者等» : Ref «民法».«人») → Bool
  /-- 第十二項第二号: 当該銀行が新たに子会社等を有することとなることにより、同一人に対する信用の供与等の合計額が
  合算信用供与等限度額を超えることとなるか。 -/
  «新たに子会社等を有することとなることにより合算信用供与等限度額を超えることとなる» :
    («銀行» : Ref «民法».«人») → («同一人» : Ref «民法».«人») → Bool
  /-- 第十二項第二号: 当該合計額を合算信用供与等限度額以下に減額することとすれば、当該同一人の事業の継続に著しい
  支障を生ずるおそれがあるか（判断を要する事項）。 -/
  «減額することとすれば同一人の事業の継続に著しい支障を生ずるおそれ» :
    («銀行» : Ref «民法».«人») → («同一人» : Ref «民法».«人») → Bool
  /-- 第十二項第三号: 合算して合算信用供与等限度額を超えて信用の供与等をしないこととすれば、当該債務者等の事業の
  安定的な遂行に困難を生ずるおそれがあるか（判断を要する事項）。 -/
  «合算して限度額を超えて信用の供与等をしないこととすれば事業の安定的な遂行に困難を生ずるおそれ» :
    («銀行» : Ref «民法».«人») → («債務者等» : Ref «民法».«人») → Bool
  /-- 第十二項第四号: 債務者等に係る受信合算対象者が新たに加わることにより、当該銀行及びその子会社等又はその
  子会社等の同一人に対する信用の供与等の額が合算信用供与等限度額を超えることとなるか。 -/
  «受信合算対象者が新たに加わることにより合算信用供与等限度額を超えることとなる» :
    («銀行» : Ref «民法».«人») → («同一人» : Ref «民法».«人») → («債務者等» : Ref «民法».«人») → Bool
  /-- 第十二項第五号: 当該銀行及びその子会社等若しくはその子会社等又は債務者等の業務の遂行に困難を生ずるおそれが
  あるものとして内閣府令で定める理由があるか（委任事項）。 -/
  «第十二項第五号の内閣府令で定める理由がある» :
    («銀行» : Ref «民法».«人») → («債務者等» : Ref «民法».«人») → Bool
attribute [provision "4/9/1", term "予見し難い緊急の資金の必要が生じた" en "an unforeseeable urgent need for funds has arisen"] «銀行法施行令».«第四条第九項の事実».«予見し難い緊急の資金の必要が生じた»
attribute [provision "4/9/1", term "当該銀行が当該債務者等に対して法第十三条第一項本文に規定する信用供与等限度額（以下この項において「信用供与等限度額」という。）を超えて信用の供与等をしないこととすれば、当該債務者等の事業の継続に著しい支障を生ずるおそれがある" en "if the bank did not extend credit, etc. to the obligor beyond the credit limit, the continuation of the obligor's business would likely be seriously hindered"] «銀行法施行令».«第四条第九項の事実».«限度額を超えて信用の供与等をしないこととすれば事業の継続に著しい支障を生ずるおそれ»
attribute [provision "4/9/2", term "電気事業法（昭和三十九年法律第百七十号）第二条第一項第八号に規定する一般送配電事業その他の内閣府令で定める国民経済上特に緊要な事業を行つている" en "conducts general electricity transmission and distribution business or other business of particular urgency to the national economy specified by Cabinet Office Ordinance"] «銀行法施行令».«第四条第九項の事実».«内閣府令で定める国民経済上特に緊要な事業を行つている»
attribute [provision "4/9/2", term "当該銀行が信用供与等限度額を超えて信用の供与等をしないこととすれば、当該債務者等の事業の安定的な遂行に困難を生ずるおそれがある" en "if the bank did not extend credit, etc. beyond the credit limit, the stable conduct of the obligor's business would likely become difficult"] «銀行法施行令».«第四条第九項の事実».«限度額を超えて信用の供与等をしないこととすれば事業の安定的な遂行に困難を生ずるおそれ»
attribute [provision "4/9/3", term "受信合算対象者が新たに加わることにより、当該銀行の同一人に対する信用の供与等の額が信用供与等限度額を超えることとなる" en "a person aggregated with the credit recipient being newly added causes the bank's credit, etc. to the same person to exceed the credit limit"] «銀行法施行令».«第四条第九項の事実».«受信合算対象者が新たに加わることにより信用供与等限度額を超えることとなる»
attribute [provision "4/9/4", term "当該銀行が信用供与等限度額を超えて信用の供与等をしないこととすれば当該銀行又は債務者等の業務の遂行に困難を生ずるおそれがあるものとして内閣府令で定める理由" en "reason specified by Cabinet Office Ordinance as one where not extending credit beyond the limit would likely make the conduct of the bank's or obligor's business difficult"] «銀行法施行令».«第四条第九項の事実».«第九項第四号の内閣府令で定める理由がある»
attribute [provision "4/12/1", term "当該銀行及びその子会社等（法第十三条第二項前段に規定する子会社等をいう。以下この項及び第十四項において同じ。）又はその子会社等が同号の債務者等に対して合算して法第十三条第二項前段に規定する合算信用供与等限度額（以下この項において「合算信用供与等限度額」という。）を超えて信用の供与等をしないこととすれば、当該債務者等の事業（第九項第二号に規定する事業を除く。次号において同じ。）の継続に著しい支障を生ずるおそれがある" en "if the bank and its subsidiaries, etc., or its subsidiaries, etc., did not together extend credit beyond the aggregate credit limit, the continuation of the obligor's business would likely be seriously hindered"] «銀行法施行令».«第四条第九項の事実».«合算して限度額を超えて信用の供与等をしないこととすれば事業の継続に著しい支障を生ずるおそれ»
attribute [provision "4/12/2", term "新たに子会社等を有することとなることにより、当該銀行及びその子会社等又はその子会社等の同一人に対する信用の供与等の合計額が合算信用供与等限度額を超えることとなる" en "the bank newly coming to have subsidiaries, etc. causes the total credit, etc. to the same person to exceed the aggregate credit limit"] «銀行法施行令».«第四条第九項の事実».«新たに子会社等を有することとなることにより合算信用供与等限度額を超えることとなる»
attribute [provision "4/12/2", term "当該合計額を合算信用供与等限度額以下に減額することとすれば、当該同一人の事業の継続に著しい支障を生ずるおそれがある" en "reducing the total to the aggregate credit limit or less would likely seriously hinder the continuation of the same person's business"] «銀行法施行令».«第四条第九項の事実».«減額することとすれば同一人の事業の継続に著しい支障を生ずるおそれ»
attribute [provision "4/12/3", term "当該銀行及びその子会社等又はその子会社等が合算して合算信用供与等限度額を超えて信用の供与等をしないこととすれば、当該債務者等の事業の安定的な遂行に困難を生ずるおそれがある" en "if the bank and its subsidiaries, etc. did not together extend credit beyond the aggregate credit limit, the stable conduct of the obligor's business would likely become difficult"] «銀行法施行令».«第四条第九項の事実».«合算して限度額を超えて信用の供与等をしないこととすれば事業の安定的な遂行に困難を生ずるおそれ»
attribute [provision "4/12/4", term "受信合算対象者が新たに加わることにより、当該銀行及びその子会社等又はその子会社等の同一人に対する信用の供与等の額が合算信用供与等限度額を超えることとなる" en "a person aggregated with the credit recipient being newly added causes the credit, etc. of the bank and its subsidiaries, etc. to the same person to exceed the aggregate credit limit"] «銀行法施行令».«第四条第九項の事実».«受信合算対象者が新たに加わることにより合算信用供与等限度額を超えることとなる»
attribute [provision "4/12/5", term "当該銀行及びその子会社等又はその子会社等が合算信用供与等限度額を超えて信用の供与等をしないこととすれば当該銀行及びその子会社等若しくはその子会社等又は債務者等の業務の遂行に困難を生ずるおそれがあるものとして内閣府令で定める理由" en "reason specified by Cabinet Office Ordinance as one where not extending credit beyond the aggregate limit would likely make the conduct of the business of the bank and its subsidiaries, etc. or of the obligor difficult"] «銀行法施行令».«第四条第九項の事実».«第十二項第五号の内閣府令で定める理由がある»

/-- 第九項第一号: 債務者等の事業の遂行上予見し難い緊急の資金の必要が生じた場合。 -/
@[provision "4/9/1", term "予見し難い緊急の資金の必要が生じた場合" en "where an unforeseeable urgent need for funds has arisen" status "open"]
def «予見し難い緊急の資金の必要が生じた場合» (w : «第四条第九項の事実») («債務者等» : Ref «民法».«人») : Prop :=
  w.«予見し難い緊急の資金の必要が生じた» «債務者等» = true

instance (w : «第四条第九項の事実») (d : Ref «民法».«人») :
    Decidable («予見し難い緊急の資金の必要が生じた場合» w d) := by
  unfold «予見し難い緊急の資金の必要が生じた場合»; infer_instance

/-- 第九項第二号: 一般送配電事業その他の内閣府令で定める国民経済上特に緊要な事業を行つている債務者等。 -/
@[provision "4/9/2", term "電気事業法（昭和三十九年法律第百七十号）第二条第一項第八号に規定する一般送配電事業その他の内閣府令で定める国民経済上特に緊要な事業を行つている債務者等" en "obligor conducting general electricity transmission and distribution business or other business of particular urgency to the national economy specified by Cabinet Office Ordinance" status "delegated"]
def «国民経済上特に緊要な事業を行つている債務者等» (w : «第四条第九項の事実») («債務者等» : Ref «民法».«人») :
    Prop :=
  w.«内閣府令で定める国民経済上特に緊要な事業を行つている» «債務者等» = true

instance (w : «第四条第九項の事実») (d : Ref «民法».«人») :
    Decidable («国民経済上特に緊要な事業を行つている債務者等» w d) := by
  unfold «国民経済上特に緊要な事業を行つている債務者等»; infer_instance

/-- 第九項第一号: 予見し難い緊急の資金の必要が生じた場合において、当該銀行が限度額を超えて信用の供与等を
しないこととすれば債務者等の事業（次号に規定する事業を除く。）の継続に著しい支障を生ずるおそれがあること。 -/
@[provision "4/9/1", term "信用の供与等を受けている者（以下この項及び第十二項において「債務者等」という。）の事業（次号に規定する事業を除く。以下この号において同じ。）の遂行上予見し難い緊急の資金の必要が生じた場合において、当該銀行が当該債務者等に対して法第十三条第一項本文に規定する信用供与等限度額（以下この項において「信用供与等限度額」という。）を超えて信用の供与等をしないこととすれば、当該債務者等の事業の継続に著しい支障を生ずるおそれがあること" en "where an unforeseeable urgent need for funds arises in the business of the obligor, not extending credit beyond the credit limit would likely seriously hinder the continuation of the obligor's business" status "open"]
def «第九項第一号の理由» (w : «第四条第九項の事実») («当該銀行» «債務者等» : Ref «民法».«人») : Prop :=
  «予見し難い緊急の資金の必要が生じた場合» w «債務者等» ∧
  ¬ «国民経済上特に緊要な事業を行つている債務者等» w «債務者等» ∧
  w.«限度額を超えて信用の供与等をしないこととすれば事業の継続に著しい支障を生ずるおそれ» «当該銀行» «債務者等» =
    true

instance (w : «第四条第九項の事実») (b d : Ref «民法».«人») : Decidable («第九項第一号の理由» w b d) := by
  unfold «第九項第一号の理由»; infer_instance

/-- 第九項第二号: 国民経済上特に緊要な事業を行つている債務者等に対して、当該銀行が限度額を超えて信用の供与等を
しないこととすれば、当該債務者等の事業の安定的な遂行に困難を生ずるおそれがあること。 -/
@[provision "4/9/2", term "電気事業法（昭和三十九年法律第百七十号）第二条第一項第八号に規定する一般送配電事業その他の内閣府令で定める国民経済上特に緊要な事業を行つている債務者等に対して、当該銀行が信用供与等限度額を超えて信用の供与等をしないこととすれば、当該債務者等の事業の安定的な遂行に困難を生ずるおそれがあること" en "not extending credit beyond the credit limit to an obligor conducting business of particular urgency to the national economy would likely make the stable conduct of its business difficult" status "open"]
def «第九項第二号の理由» (w : «第四条第九項の事実») («当該銀行» «債務者等» : Ref «民法».«人») : Prop :=
  «国民経済上特に緊要な事業を行つている債務者等» w «債務者等» ∧
  w.«限度額を超えて信用の供与等をしないこととすれば事業の安定的な遂行に困難を生ずるおそれ» «当該銀行»
    «債務者等» = true

instance (w : «第四条第九項の事実») (b d : Ref «民法».«人») : Decidable («第九項第二号の理由» w b d) := by
  unfold «第九項第二号の理由»; infer_instance

/-- 第九項第三号: 債務者等に係る受信合算対象者が新たに加わることにより、当該銀行の同一人に対する信用の
供与等の額が信用供与等限度額を超えることとなること。 -/
@[provision "4/9/3", term "債務者等に係る受信合算対象者が新たに加わることにより、当該銀行の同一人に対する信用の供与等の額が信用供与等限度額を超えることとなること" en "a person aggregated with the obligor being newly added causes the bank's credit to the same person to exceed the credit limit"]
def «第九項第三号の理由» (w : «第四条第九項の事実») («当該銀行» «同一人» «債務者等» : Ref «民法».«人») : Prop :=
  w.«受信合算対象者が新たに加わることにより信用供与等限度額を超えることとなる» «当該銀行» «同一人» «債務者等» =
    true

instance (w : «第四条第九項の事実») (b s d : Ref «民法».«人») : Decidable («第九項第三号の理由» w b s d) := by
  unfold «第九項第三号の理由»; infer_instance

/-- 第九項第四号: 前三号に掲げるもののほか、内閣府令で定める理由。 -/
@[provision "4/9/4", term "前三号に掲げるもののほか、当該銀行が信用供与等限度額を超えて信用の供与等をしないこととすれば当該銀行又は債務者等の業務の遂行に困難を生ずるおそれがあるものとして内閣府令で定める理由" en "besides the preceding three items, a reason specified by Cabinet Office Ordinance" status "delegated"]
def «第九項第四号の理由» (w : «第四条第九項の事実») («当該銀行» «債務者等» : Ref «民法».«人») : Prop :=
  w.«第九項第四号の内閣府令で定める理由がある» «当該銀行» «債務者等» = true

instance (w : «第四条第九項の事実») (b d : Ref «民法».«人») : Decidable («第九項第四号の理由» w b d) := by
  unfold «第九項第四号の理由»; infer_instance

/-- 第九項: 法第十三条第一項ただし書に規定する政令で定めるやむを得ない理由は、次に掲げる理由とする
（当該銀行の、同一人に係る債務者等に対する信用の供与等について）。 -/
@[provision "4/9", term "次に掲げる理由" en "the following reasons"]
def «第九項のやむを得ない理由» (w : «第四条第九項の事実») («当該銀行» «同一人» «債務者等» : Ref «民法».«人») :
    Prop :=
  «第九項第一号の理由» w «当該銀行» «債務者等» ∨ «第九項第二号の理由» w «当該銀行» «債務者等» ∨
  «第九項第三号の理由» w «当該銀行» «同一人» «債務者等» ∨ «第九項第四号の理由» w «当該銀行» «債務者等»

instance (w : «第四条第九項の事実») (b s d : Ref «民法».«人») :
    Decidable («第九項のやむを得ない理由» w b s d) := by
  unfold «第九項のやむを得ない理由»; infer_instance

/-! ## 第十二項 やむを得ない理由（法第十三条第二項後段において準用する第一項ただし書） -/

/-- 第十二項第一号: 第九項第一号に規定する場合において、当該銀行及びその子会社等又はその子会社等が合算して
合算信用供与等限度額を超えて信用の供与等をしないこととすれば、当該債務者等の事業（第九項第二号に規定する
事業を除く。）の継続に著しい支障を生ずるおそれがあること。 -/
@[provision "4/12/1", term "第九項第一号に規定する場合において、当該銀行及びその子会社等（法第十三条第二項前段に規定する子会社等をいう。以下この項及び第十四項において同じ。）又はその子会社等が同号の債務者等に対して合算して法第十三条第二項前段に規定する合算信用供与等限度額（以下この項において「合算信用供与等限度額」という。）を超えて信用の供与等をしないこととすれば、当該債務者等の事業（第九項第二号に規定する事業を除く。次号において同じ。）の継続に著しい支障を生ずるおそれがあること" en "in the case of paragraph (9)(i), not extending credit together beyond the aggregate credit limit would likely seriously hinder the continuation of the obligor's business"]
def «第十二項第一号の理由» (w : «第四条第九項の事実») («当該銀行» «債務者等» : Ref «民法».«人») : Prop :=
  «予見し難い緊急の資金の必要が生じた場合» w «債務者等» ∧
  ¬ «国民経済上特に緊要な事業を行つている債務者等» w «債務者等» ∧
  w.«合算して限度額を超えて信用の供与等をしないこととすれば事業の継続に著しい支障を生ずるおそれ» «当該銀行»
    «債務者等» = true

instance (w : «第四条第九項の事実») (b d : Ref «民法».«人») : Decidable («第十二項第一号の理由» w b d) := by
  unfold «第十二項第一号の理由»; infer_instance

/-- 第十二項第二号: 当該銀行が新たに子会社等を有することとなることにより合計額が合算信用供与等限度額を
超えることとなる場合において、減額することとすれば当該同一人の事業の継続に著しい支障を生ずるおそれが
あること。 -/
@[provision "4/12/2", term "当該銀行が新たに子会社等を有することとなることにより、当該銀行及びその子会社等又はその子会社等の同一人に対する信用の供与等の合計額が合算信用供与等限度額を超えることとなる場合において、当該合計額を合算信用供与等限度額以下に減額することとすれば、当該同一人の事業の継続に著しい支障を生ずるおそれがあること" en "where the bank newly coming to have subsidiaries, etc. makes the total exceed the aggregate credit limit, reducing it would likely seriously hinder the same person's business"]
def «第十二項第二号の理由» (w : «第四条第九項の事実») («当該銀行» «同一人» : Ref «民法».«人») : Prop :=
  w.«新たに子会社等を有することとなることにより合算信用供与等限度額を超えることとなる» «当該銀行» «同一人» =
    true ∧
  w.«減額することとすれば同一人の事業の継続に著しい支障を生ずるおそれ» «当該銀行» «同一人» = true

instance (w : «第四条第九項の事実») (b s : Ref «民法».«人») : Decidable («第十二項第二号の理由» w b s) := by
  unfold «第十二項第二号の理由»; infer_instance

/-- 第十二項第三号: 第九項第二号に規定する債務者等に対して、合算して合算信用供与等限度額を超えて信用の
供与等をしないこととすれば、事業の安定的な遂行に困難を生ずるおそれがあること。 -/
@[provision "4/12/3", term "第九項第二号に規定する債務者等に対して、当該銀行及びその子会社等又はその子会社等が合算して合算信用供与等限度額を超えて信用の供与等をしないこととすれば、当該債務者等の事業の安定的な遂行に困難を生ずるおそれがあること" en "not extending credit together beyond the aggregate credit limit to an obligor of paragraph (9)(ii) would likely make the stable conduct of its business difficult"]
def «第十二項第三号の理由» (w : «第四条第九項の事実») («当該銀行» «債務者等» : Ref «民法».«人») : Prop :=
  «国民経済上特に緊要な事業を行つている債務者等» w «債務者等» ∧
  w.«合算して限度額を超えて信用の供与等をしないこととすれば事業の安定的な遂行に困難を生ずるおそれ» «当該銀行»
    «債務者等» = true

instance (w : «第四条第九項の事実») (b d : Ref «民法».«人») : Decidable («第十二項第三号の理由» w b d) := by
  unfold «第十二項第三号の理由»; infer_instance

/-- 第十二項第四号: 債務者等に係る受信合算対象者が新たに加わることにより合算信用供与等限度額を超えることと
なること。 -/
@[provision "4/12/4", term "債務者等に係る受信合算対象者が新たに加わることにより、当該銀行及びその子会社等又はその子会社等の同一人に対する信用の供与等の額が合算信用供与等限度額を超えることとなること" en "a person aggregated with the obligor being newly added causes the credit to the same person to exceed the aggregate credit limit"]
def «第十二項第四号の理由» (w : «第四条第九項の事実») («当該銀行» «同一人» «債務者等» : Ref «民法».«人») :
    Prop :=
  w.«受信合算対象者が新たに加わることにより合算信用供与等限度額を超えることとなる» «当該銀行» «同一人»
    «債務者等» = true

instance (w : «第四条第九項の事実») (b s d : Ref «民法».«人») : Decidable («第十二項第四号の理由» w b s d) := by
  unfold «第十二項第四号の理由»; infer_instance

/-- 第十二項第五号: 前各号に掲げるもののほか、内閣府令で定める理由。 -/
@[provision "4/12/5", term "前各号に掲げるもののほか、当該銀行及びその子会社等又はその子会社等が合算信用供与等限度額を超えて信用の供与等をしないこととすれば当該銀行及びその子会社等若しくはその子会社等又は債務者等の業務の遂行に困難を生ずるおそれがあるものとして内閣府令で定める理由" en "besides the preceding items, a reason specified by Cabinet Office Ordinance" status "delegated"]
def «第十二項第五号の理由» (w : «第四条第九項の事実») («当該銀行» «債務者等» : Ref «民法».«人») : Prop :=
  w.«第十二項第五号の内閣府令で定める理由がある» «当該銀行» «債務者等» = true

instance (w : «第四条第九項の事実») (b d : Ref «民法».«人») : Decidable («第十二項第五号の理由» w b d) := by
  unfold «第十二項第五号の理由»; infer_instance

/-- 第十二項: 法第十三条第二項後段において準用する同条第一項ただし書に規定する政令で定めるやむを得ない理由は、
次に掲げる理由とする。 -/
@[provision "4/12", term "次に掲げる理由" en "the following reasons"]
def «第十二項のやむを得ない理由» (w : «第四条第九項の事実») («当該銀行» «同一人» «債務者等» : Ref «民法».«人») :
    Prop :=
  «第十二項第一号の理由» w «当該銀行» «債務者等» ∨ «第十二項第二号の理由» w «当該銀行» «同一人» ∨
  «第十二項第三号の理由» w «当該銀行» «債務者等» ∨ «第十二項第四号の理由» w «当該銀行» «同一人» «債務者等» ∨
  «第十二項第五号の理由» w «当該銀行» «債務者等»

instance (w : «第四条第九項の事実») (b s d : Ref «民法».«人») :
    Decidable («第十二項のやむを得ない理由» w b s d) := by
  unfold «第十二項のやむを得ない理由»; infer_instance

/-! ## 第十三項・第十四項 適用除外の信用の供与等 -/

/-- 第十三項: 信用の供与等の相手方の類型。 -/
@[provision "4/13"]
inductive «第四条第十三項の相手方» where
  /-- 第一号: 法律の定めるところにより、予算について国会の議決を経、又は承認を受けなければならない法人。 -/
  | «予算について国会の議決を経又は承認を受けなければならない法人»
  /-- 第二号: 特別の法律により設立された法人（前号に該当する法人を除く。）。国、前号の法人及び地方公共
  団体以外の者の出資がないか、当該特別の法律により債券を発行することができるかは状況の事実で問う。 -/
  | «特別の法律により設立された法人»
  /-- 第三号: 日本銀行。 -/
  | «日本銀行»
  /-- 第四号: 外国政府等（外国政府、外国の中央銀行及び国際機関）。金融庁長官が定めるものかは状況の事実で問う。 -/
  | «外国政府等»
  deriving Repr, DecidableEq
attribute [provision "4/13/1", term "法律の定めるところにより、予算について国会の議決を経、又は承認を受けなければならない法人" en "corporations that by law must obtain a Diet resolution or approval of their budget"] «銀行法施行令».«第四条第十三項の相手方».«予算について国会の議決を経又は承認を受けなければならない法人»
attribute [provision "4/13/2", term "特別の法律により設立された法人" en "corporation established by special law"] «銀行法施行令».«第四条第十三項の相手方».«特別の法律により設立された法人»
attribute [provision "4/13/3", term "日本銀行" en "the Bank of Japan"] «銀行法施行令».«第四条第十三項の相手方».«日本銀行»
attribute [provision "4/13/4", term "外国政府等（外国政府、外国の中央銀行及び国際機関をいう。）" en "foreign governments, etc. (foreign governments, foreign central banks and international organizations)"] «銀行法施行令».«第四条第十三項の相手方».«外国政府等»


/-- 第一項・第六項・第九項・第十二項〜第十四項: 法第十三条の事実と、本条の事実を合わせた状況（法第十三条の
入力が本条に適合するかの判断に用いる。）。 -/
@[provision "4", situation]
structure «第四条の信用の供与等の事実» extends «受信合算対象者の判断の事実», «第十三条の事実»,
    «第四条第六項の事実», «第四条第九項の事実» where
  /-- 第十三項: その者（信用の供与等の相手方）が各号に掲げるもののいずれかの類型に当たるか。 -/
  «第十三項の次に掲げるものに当たる» : Ref «民法».«人» → Bool
  /-- 第十三項: その者の類型（`«第十三項の次に掲げるものに当たる»` が成り立つときに限つて読む。）。 -/
  «第十三項の相手方» : Ref «民法».«人» → «第四条第十三項の相手方»
  /-- 第十三項第二号: その法人に、国、同号に掲げる法人及び地方公共団体以外の者の出資がないか。 -/
  «第十三項_国等以外の者の出資がない» : Ref «民法».«人» → Bool
  /-- 第十三項第二号: その法人が当該特別の法律により債券を発行することができるか。 -/
  «第十三項_当該特別の法律により債券を発行することができる» : Ref «民法».«人» → Bool
  /-- 第十三項第四号: その外国政府等が金融庁長官が定めるものであるか。 -/
  «第十三項_金融庁長官が定める外国政府等» : Ref «民法».«人» → Bool
  /-- 第十三項: その取引（信用の供与等）について、政府が元本の返済及び利息の支払について保証しているか。 -/
  «政府が元本の返済及び利息の支払について保証している» : Ref «第十三条の取引» → Bool
  /-- 第十四項: その者（第二引数）が、信用の供与等を行うその銀行又はその子会社等（第一引数）と実質的に同一と
  認められるか（判断を要する事項）。 -/
  «銀行又は子会社等と実質的に同一と認められる者に対するもの» :
    («銀行又は子会社等» : Ref «民法».«人») → («者» : Ref «民法».«人») → Bool
attribute [provision "4/13", term "政府が元本の返済及び利息の支払について保証している" en "is guaranteed by the government as to repayment of principal and payment of interest"] «銀行法施行令».«第四条の信用の供与等の事実».«政府が元本の返済及び利息の支払について保証している»
attribute [provision "4/13", term "次に掲げるもの" en "the counterparty is one of the following"] «銀行法施行令».«第四条の信用の供与等の事実».«第十三項の次に掲げるものに当たる»
attribute [provision "4/14", term "銀行又はその子会社等と実質的に同一と認められる者" en "a person found substantially identical to the bank or its subsidiaries, etc."] «銀行法施行令».«第四条の信用の供与等の事実».«銀行又は子会社等と実質的に同一と認められる者に対するもの»
attribute [provision "4/13/2", term "国、同号に掲げる法人及び地方公共団体以外の者の出資のない" en "without investment from anyone other than the State, item (i) corporations and local governments"] «銀行法施行令».«第四条の信用の供与等の事実».«第十三項_国等以外の者の出資がない»
attribute [provision "4/13/2", term "当該特別の法律により債券を発行することができる" en "may issue bonds under that special law"] «銀行法施行令».«第四条の信用の供与等の事実».«第十三項_当該特別の法律により債券を発行することができる»
attribute [provision "4/13/4", term "金融庁長官が定めるもの" en "designated by the Commissioner of the Financial Services Agency"] «銀行法施行令».«第四条の信用の供与等の事実».«第十三項_金融庁長官が定める外国政府等»

/-- 第十三項第二号: 特別の法律により設立された法人で国、前号に掲げる法人及び地方公共団体以外の者の出資の
ないもののうち、当該特別の法律により債券を発行することができる法人（相手方 p について問う。）。 -/
@[provision "4/13/2", term "特別の法律により設立された法人（前号に該当する法人を除く。）で国、同号に掲げる法人及び地方公共団体以外の者の出資のないもののうち、当該特別の法律により債券を発行することができる法人" en "corporations established by special law without investment from anyone other than the State, item (i) corporations and local governments, that may issue bonds under that law"]
def «第十三項第二号の法人» (w : «第四条の信用の供与等の事実») (p : Ref «民法».«人») : Prop :=
  w.«第十三項の相手方» p = .«特別の法律により設立された法人» ∧
  w.«第十三項_国等以外の者の出資がない» p = true ∧
  w.«第十三項_当該特別の法律により債券を発行することができる» p = true

instance (w : «第四条の信用の供与等の事実») (p : Ref «民法».«人») : Decidable («第十三項第二号の法人» w p) := by
  unfold «第十三項第二号の法人»; infer_instance

/-- 第十三項第四号: 外国政府等で金融庁長官が定めるもの（相手方 p について問う。）。 -/
@[provision "4/13/4", term "外国政府等（外国政府、外国の中央銀行及び国際機関をいう。）で金融庁長官が定めるもの" en "foreign governments, etc. designated by the Commissioner of the Financial Services Agency"]
def «第十三項第四号の外国政府等» (w : «第四条の信用の供与等の事実») (p : Ref «民法».«人») : Prop :=
  w.«第十三項の相手方» p = .«外国政府等» ∧ w.«第十三項_金融庁長官が定める外国政府等» p = true

instance (w : «第四条の信用の供与等の事実») (p : Ref «民法».«人») : Decidable («第十三項第四号の外国政府等» w p) := by
  unfold «第十三項第四号の外国政府等»; infer_instance

/-- 第十三項: 法第十三条第三項第一号に規定する政令で定める信用の供与等は、次に掲げるものに対する信用の
供与等（政府が元本の返済及び利息の支払について保証しているものを除く。）とする。相手方は、法第十三条
第五項により規定を適用する相手方である。 -/
@[provision "4/13", term "次に掲げるものに対する信用の供与等（政府が元本の返済及び利息の支払について保証しているものを除く。）" en "extension of credit, etc. to the following (excluding that guaranteed by the government as to principal and interest)"]
def «第十三項の信用の供与等» (w : «第四条の信用の供与等の事実») (t : Ref «第十三条の取引») : Prop :=
  unless'
    (w.«第十三項の次に掲げるものに当たる» («第十三条の規定を適用する相手方» w.«to第十三条の事実» t) = true ∧
     (w.«第十三項の相手方» («第十三条の規定を適用する相手方» w.«to第十三条の事実» t) =
        .«予算について国会の議決を経又は承認を受けなければならない法人» ∨
      «第十三項第二号の法人» w («第十三条の規定を適用する相手方» w.«to第十三条の事実» t) ∨
      w.«第十三項の相手方» («第十三条の規定を適用する相手方» w.«to第十三条の事実» t) = .«日本銀行» ∨
      «第十三項第四号の外国政府等» w («第十三条の規定を適用する相手方» w.«to第十三条の事実» t)))
    (w.«政府が元本の返済及び利息の支払について保証している» t = true)

instance (w : «第四条の信用の供与等の事実») (t : Ref «第十三条の取引») : Decidable («第十三項の信用の供与等» w t) := by
  unfold «第十三項の信用の供与等»; infer_instance

/-- 第十四項: 信用の供与等を行う銀行又はその子会社等と実質的に同一と認められる者。 -/
@[provision "4/14", term "銀行又はその子会社等と実質的に同一と認められる者" en "person found substantially identical to the bank or its subsidiaries, etc." status "open"]
def «実質的に同一と認められる者» (w : «第四条の信用の供与等の事実») («銀行又は子会社等» «者» : Ref «民法».«人») :
    Prop :=
  w.«銀行又は子会社等と実質的に同一と認められる者に対するもの» «銀行又は子会社等» «者» = true

instance (w : «第四条の信用の供与等の事実») (l q : Ref «民法».«人») : Decidable («実質的に同一と認められる者» w l q) := by
  unfold «実質的に同一と認められる者»; infer_instance

/-- 第十四項: 法第十三条第三項第二号に規定する政令で定める信用の供与等は、信用の供与等を行う銀行又はその
子会社等と実質的に同一と認められる者に対する信用の供与等とする。当該銀行又はその子会社等のうちその取引を
行つた者と、その相手方について判断する。 -/
@[provision "4/14", term "信用の供与等を行う銀行又はその子会社等と実質的に同一と認められる者に対する信用の供与等" en "extension of credit, etc. to a person found substantially identical to the bank or its subsidiaries, etc. extending it"]
def «第十四項の信用の供与等» (w : «第四条の信用の供与等の事実») («当該銀行» : Ref «民法».«人»)
    (t : Ref «第十三条の取引») : Prop :=
  ∃ l ∈ «当該銀行» :: «第十三条の子会社等の一覧» w.«to第十三条の事実» «当該銀行»,
    t ∈ w.«行つた信用の供与等» l ∧
    «実質的に同一と認められる者» w l («第十三条の規定を適用する相手方» w.«to第十三条の事実» t)

instance (w : «第四条の信用の供与等の事実») (b : Ref «民法».«人») (t : Ref «第十三条の取引») :
    Decidable («第十四項の信用の供与等» w b t) := by
  unfold «第十四項の信用の供与等»; infer_instance

/-! ## 法第十三条の入力との対応 -/

/-- 法第十三条第一項本文の委任事項（特殊の関係のある者の事実）が第一項に適合している: この状況の人の各人に
ついて、法第十三条の入力がその者を同一人と特殊の関係のある者とするのは、受信合算対象者である場合に限る。 -/
@[provision "4/1", term "法第十三条第一項本文に規定する政令で定める特殊の関係のある者は、同項本文に規定する同一人（当該政令で定める特殊の関係のある者を除く。以下この項において「同一人自身」という。）が当該銀行の合算子法人等若しくは合算関連法人等、当該銀行を合算子法人等若しくは合算関連法人等とする銀行持株会社（法第二条第十三項に規定する銀行持株会社をいう。以下同じ。）又は当該銀行持株会社の合算子法人等若しくは合算関連法人等でない場合の次に掲げる者（当該銀行、当該銀行の合算子法人等及び合算関連法人等、当該銀行を合算子法人等又は合算関連法人等とする銀行持株会社並びに当該銀行持株会社の合算子法人等及び合算関連法人等を除く。第九項及び第十二項において「受信合算対象者」という。）とする" en "the persons in a special relationship specified by Cabinet Order under the main clause of Article 13(1) of the Act are the persons aggregated with the credit recipient"]
def «特殊の関係のある者の入力が本条に適合する» (w : «第四条の信用の供与等の事実»)
    («当該銀行» «同一人» : Ref «民法».«人») : Prop :=
  ∀ q ∈ w.«この状況の人»,
    («同一人と政令で定める特殊の関係のある者» w.«to第十三条の事実» «同一人» q ↔
      «受信合算対象者» w.«to受信合算対象者の判断の事実» «当該銀行» «同一人» q)

instance (w : «第四条の信用の供与等の事実») (b s : Ref «民法».«人») :
    Decidable («特殊の関係のある者の入力が本条に適合する» w b s) := by
  unfold «特殊の関係のある者の入力が本条に適合する»; infer_instance

/-- 法第十三条の取引についての「信用の供与等」の入力が第六項に適合している。 -/
@[provision "4/6", term "法第十三条第一項本文に規定する信用の供与又は出資（信用の供与又は出資に相当するものを含む。）として政令で定めるものは、次に掲げるものとする" en "the extension of credit or investment specified by Cabinet Order under the main clause of Article 13(1) of the Act is the following"]
def «信用の供与等の入力が本条に適合する» (w : «第四条の信用の供与等の事実») (t : Ref «第十三条の取引») : Prop :=
  «信用の供与等» w.«to第十三条の事実» t ↔ «第四条第六項の信用の供与等» w.«to第四条第六項の事実» t

instance (w : «第四条の信用の供与等の事実») (t : Ref «第十三条の取引») :
    Decidable («信用の供与等の入力が本条に適合する» w t) := by
  unfold «信用の供与等の入力が本条に適合する»; infer_instance

/-- 第九項・第十二項: 債務者等（信用の供与等を受けている者）。「行う者たち」（当該銀行、又は当該銀行及びその
子会社等）が行つた信用の供与等のうち、同一人（特殊の関係のある者を含む。）に対するものの相手方。 -/
@[provision "4/9/1", term "信用の供与等を受けている者（以下この項及び第十二項において「債務者等」という" en "person receiving the extension of credit, etc. (\"obligor\")"]
def «第四条の債務者等の一覧» (w : «第四条の信用の供与等の事実») («行う者たち» : List (Ref «民法».«人»))
    («同一人» : Ref «民法».«人») : List (Ref «民法».«人») :=
  ((«行う者たち».flatMap w.«行つた信用の供与等»).filter (fun t =>
      decide («信用の供与等» w.«to第十三条の事実» t ∧
        «第十三条の同一人に含まれる» w.«to第十三条の事実» «同一人»
          («第十三条の規定を適用する相手方» w.«to第十三条の事実» t)))).map
    («第十三条の規定を適用する相手方» w.«to第十三条の事実»)

/-- 法第十三条第一項ただし書の「政令で定めるやむを得ない理由」の入力が第九項に適合している: 当該銀行の同一人に
係る債務者等のいずれかについて第九項の理由がある場合に限る。 -/
@[provision "4/9", term "法第十三条第一項ただし書に規定する政令で定めるやむを得ない理由は、次に掲げる理由とする" en "the unavoidable reasons specified by Cabinet Order under the proviso to Article 13(1) of the Act are the following"]
def «やむを得ない理由の入力が第九項に適合する» (w : «第四条の信用の供与等の事実»)
    («当該銀行» «同一人» : Ref «民法».«人») : Prop :=
  «第十三条の政令で定めるやむを得ない理由がある» (w.«第一項ただし書の事情» «当該銀行» «同一人») ↔
    ∃ d ∈ «第四条の債務者等の一覧» w [«当該銀行»] «同一人»,
      «第九項のやむを得ない理由» w.«to第四条第九項の事実» «当該銀行» «同一人» d

instance (w : «第四条の信用の供与等の事実») (b s : Ref «民法».«人») :
    Decidable («やむを得ない理由の入力が第九項に適合する» w b s) := by
  unfold «やむを得ない理由の入力が第九項に適合する»; infer_instance

/-- 法第十三条第二項後段で準用する第一項ただし書の「政令で定めるやむを得ない理由」の入力が第十二項に適合
している（債務者等は当該銀行及びその子会社等の債務者等。第二号は債務者等によらない。）。 -/
@[provision "4/12", term "法第十三条第二項後段において準用する同条第一項ただし書に規定する政令で定めるやむを得ない理由は、次に掲げる理由とする" en "the unavoidable reasons specified by Cabinet Order under the proviso to Article 13(1) as applied by Article 13(2) are the following"]
def «やむを得ない理由の入力が第十二項に適合する» (w : «第四条の信用の供与等の事実»)
    («当該銀行» «同一人» : Ref «民法».«人») : Prop :=
  «第十三条の政令で定めるやむを得ない理由がある»
      (w.«第二項後段において準用する第一項ただし書の事情» «当該銀行» «同一人») ↔
    («第十二項第二号の理由» w.«to第四条第九項の事実» «当該銀行» «同一人» ∨
      ∃ d ∈ «第四条の債務者等の一覧» w
          («当該銀行» :: «第十三条の子会社等の一覧» w.«to第十三条の事実» «当該銀行») «同一人»,
        «第十二項のやむを得ない理由» w.«to第四条第九項の事実» «当該銀行» «同一人» d)

instance (w : «第四条の信用の供与等の事実») (b s : Ref «民法».«人») :
    Decidable («やむを得ない理由の入力が第十二項に適合する» w b s) := by
  unfold «やむを得ない理由の入力が第十二項に適合する»; infer_instance

/-- 法第十三条第三項第一号の「これらに準ずるものとして政令で定める信用の供与等」の入力が第十三項に適合
している。 -/
@[provision "4/13", term "法第十三条第三項第一号に規定する政令で定める信用の供与等は、次に掲げるものに対する信用の供与等（政府が元本の返済及び利息の支払について保証しているものを除く。）とする" en "the extension of credit, etc. specified by Cabinet Order under Article 13(3)(i) of the Act is that to the following, excluding that guaranteed by the government"]
def «第三項第一号の入力が本条に適合する» (w : «第四条の信用の供与等の事実») (t : Ref «第十三条の取引») : Prop :=
  (w.«これらに準ずるものとして政令で定める信用の供与等に該当する» t = true) ↔ «第十三項の信用の供与等» w t

instance (w : «第四条の信用の供与等の事実») (t : Ref «第十三条の取引») :
    Decidable («第三項第一号の入力が本条に適合する» w t) := by
  unfold «第三項第一号の入力が本条に適合する»; infer_instance

/-- 法第十三条第三項第二号の入力が第十四項に適合している。 -/
@[provision "4/14", term "法第十三条第三項第二号に規定する政令で定める信用の供与等は、信用の供与等を行う銀行又はその子会社等と実質的に同一と認められる者に対する信用の供与等とする" en "the extension of credit, etc. specified by Cabinet Order under Article 13(3)(ii) of the Act is that to a person found substantially identical to the bank or its subsidiaries, etc."]
def «第三項第二号の入力が本条に適合する» (w : «第四条の信用の供与等の事実») («当該銀行» : Ref «民法».«人»)
    (t : Ref «第十三条の取引») : Prop :=
  «第十三条第三項第二号の信用の供与等» w.«to第十三条の事実» t ↔ «第十四項の信用の供与等» w «当該銀行» t

instance (w : «第四条の信用の供与等の事実») (b : Ref «民法».«人») (t : Ref «第十三条の取引») :
    Decidable («第三項第二号の入力が本条に適合する» w b t) := by
  unfold «第三項第二号の入力が本条に適合する»; infer_instance

end «銀行法施行令»
