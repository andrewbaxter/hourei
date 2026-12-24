import Horei
import Law.L129AC0000000089.Persons
import Law.L356AC0000000059.Art2
import Law.L356AC0000000059.Art52_22
import Law.L357CO0000000040.Art4

/-! # 銀行法施行令 第十六条の二の三（銀行持株会社に係る同一人に対する信用の供与等）

銀行法第五十二条の二十二（銀行持株会社に係る同一人に対する信用の供与等）の政令への委任事項を定める
第一項〜第七項を符号化する。いずれも銀行について同じ事項を定める第四条の定義を呼ぶ。

関係による符号化（`Horei.Relation`）:
* 銀行持株会社、同一人、受信合算対象者、債務者等はいずれも人（`Ref «民法».«人»`）であり、規定はこれらを
  役割の語で受け取る。銀行持株会社であるかは法第二条第十三項の `«銀行法».«銀行持株会社»` による。
* 第一項（受信合算対象者）: 同一人自身が当該銀行持株会社の合算子法人等又は合算関連法人等（第四条第二項・第三項、
  `«合算子法人等又は合算関連法人等»`）でない場合の、第四条第一項第一号・第二号に掲げる者
  （`«第四条第一項第一号に掲げる者»`・`«第四条第一項第二号に掲げる者»`）から、当該銀行持株会社並びにその
  合算子法人等及び合算関連法人等を除いた者とする。判断の事実は第四条の状況 `«受信合算対象者の判断の事実»` を
  そのまま用いる（参照版の番号による参照はなくなつた。）。受信合算対象者は法第五十二条の二十二の
  `«銀行持株会社に係る同一人と特殊の関係のある者»` に答える（defines。移行先の同条は、参照版の
  `«同一人に含まれる»` ではなくこの定義を委任事項とする。）。
* 第二項（信用の供与等）: 第四条第六項の `«第四条第六項の信用の供与等»` を取引（`Ref «第十三条の取引»`）について
  呼ぶ。法第五十二条の二十二の `«信用の供与等に当たる»` に答える（defines）。
* 第三項・第四項（区分と率）: 区分を `«第十六条の二の三第三項の区分»` で表す。第二号の「金融庁長官が指定する
  銀行持株会社」「金融庁長官が指定する者」は金融庁長官の指定（処分）であり、銀行持株会社についての事実と、
  銀行持株会社と指定された者の間の事実とする（参照版の番号の一覧を伴う列挙は、関係に置き換えた。）。指定された
  者は、当該銀行持株会社が指定されている場合に限つて問う。率は百分率（自然数）と
  する。`«第十六条の二の三第四項の率の百分率»` は法第五十二条の二十二の `«政令で定める率の百分率»` に答える
  （defines。同条の区分 `«第五十二条の二十二の区分»` をその番号で受け取る。）。
* 第五項（やむを得ない理由）: 第四条第十二項を準用する。読替えは各号の判断の事実（第四条の
  `«第四条第九項の事実»`）が問う文言を変えるだけであるので、同項各号の定義を変えずに、当該銀行の引数に当該銀行持株
  会社を渡して呼び、事実は読み替えた文言（「当該銀行持株会社又はその子会社等」「銀行持株会社に係る信用供与等
  限度額」）で問われるものとする。法第五十二条の二十二はやむを得ない理由を理由の列挙の構成子として受け取り、
  これを読む定義を置いていないので、`defines` の対象はない。第四条第十二項第四号の「受信合算対象者」は本条第一項の
  受信合算対象者を指す（新たに加わつたかの出来事は事実である。）。
* 第六項: 第四条第十三項各号に掲げるもの（相手方の類型 `«第四条第十三項の相手方»` の事実）に対する信用の供与等
  （政府保証のあるものを除く。）。相手方は法第五十二条の二十二第四項により同条第一項本文を適用する相手方
  （`«第一項本文を適用する相手方»`）とする（参照版は第四条第十三項の定義をそのまま呼んでいたが、同項の相手方は
  法第十三条第五項によるので、本条では法第五十二条の二十二第四項による相手方で判断する。）。法第五十二条の二十二
  第二項第一号のうち政令で定める部分に答える（defines part）。
* 第七項: 実質的に同一と認められるかは、信用の供与等を行う者とその相手方の間の、第四条第十四項と同じ事実
  （`«銀行又は子会社等と実質的に同一と認められる者に対するもの»`。行う者が銀行持株会社又はその子会社等である
  ときも同じ問いである。）とし、判断を要する事項（`status "open"`）の語は `«第十六条の二の三_実質的に同一と
  認められる者»` に置く。参照版の事情の記録は置かない。信用の供与等を行う者は、当該銀行持株会社又はその子会社等
  （法第五十二条の二十二の `«銀行持株会社の子会社等の一覧»`）のうちその取引を行つた者とする。法第五十二条の
  二十二第二項第二号の `«第二項第二号_実質的に同一の者に対する信用の供与等»` に答える（defines）。
* 状況 `«第十六条の二の三の事実»` は第四条の `«第四条の信用の供与等の事実»` と法第五十二条の二十二の事実を
  合わせ、第三項の指定の事実を加える。
-/


open Horei «銀行法»

namespace «銀行法施行令»

instrument "357CO0000000040" "357CO0000000040_20260525_507CO0000000244" "政令" "銀行法施行令"

/-! ## 事実 -/

/-- 第十六条の二の三の判断に必要な事実（第四条の信用の供与等の事実と法第五十二条の二十二の事実に、第三項第二号の
金融庁長官の指定を加える。）。 -/
@[provision "16_2_3/3/2", situation]
structure «第十六条の二の三の事実» extends «第四条の信用の供与等の事実», «第五十二条の二十二の事実» where
  /-- 第三項第二号: その銀行持株会社が、金融庁長官が指定する銀行持株会社であるか。 -/
  «金融庁長官が指定する銀行持株会社である» : («銀行持株会社» : Ref «民法».«人») → Bool
  /-- 第三項第二号: その者（第二引数）が、その銀行持株会社（第一引数）について金融庁長官が指定する者であるか
  （当該銀行持株会社が金融庁長官が指定する銀行持株会社である場合に限つて問う。）。 -/
  «金融庁長官が指定する者である» : («銀行持株会社» : Ref «民法».«人») → («指定する者» : Ref «民法».«人») → Bool
attribute [provision "16_2_3/3/2", term "金融庁長官が指定する銀行持株会社" actor "金融庁長官" en "bank holding company designated by the Commissioner of the Financial Services Agency"] «銀行法施行令».«第十六条の二の三の事実».«金融庁長官が指定する銀行持株会社である»
attribute [provision "16_2_3/3/2", term "金融庁長官が指定する者" actor "金融庁長官" en "person designated by the Commissioner of the Financial Services Agency"] «銀行法施行令».«第十六条の二の三の事実».«金融庁長官が指定する者である»

/-! ## 第一項 受信合算対象者 -/

/-- 第一項: 当該銀行持株会社並びにその合算子法人等及び合算関連法人等（受信合算対象者から除かれる者）。 -/
@[provision "16_2_3/1", term "当該銀行持株会社及びその合算子法人等並びに合算関連法人等"
    en "the bank holding company and its aggregated subsidiary corporations, etc. and aggregated affiliated corporations, etc."]
def «第十六条の二の三_当該銀行持株会社の側の者» (w : «受信合算対象者の判断の事実»)
    («当該銀行持株会社» q : Ref «民法».«人») : Prop :=
  q = «当該銀行持株会社» ∨ «合算子法人等又は合算関連法人等» w «当該銀行持株会社» q

instance (w : «受信合算対象者の判断の事実») (h q : Ref «民法».«人») :
    Decidable («第十六条の二の三_当該銀行持株会社の側の者» w h q) := by
  unfold «第十六条の二の三_当該銀行持株会社の側の者»; infer_instance

/-- 第一項: 法第五十二条の二十二第一項本文に規定する政令で定める特殊の関係のある者は、同項本文に規定する
同一人（同一人自身）が当該銀行持株会社の合算子法人等（第四条第二項）又は合算関連法人等（第四条第三項）
でない場合の第四条第一項各号に掲げる者（当該銀行持株会社及びその合算子法人等並びに合算関連法人等を除く。
受信合算対象者）とする。q が受信合算対象者である。 -/
@[provision "16_2_3/1", term "法第五十二条の二十二第一項本文に規定する政令で定める特殊の関係のある者は、同項本文に規定する同一人（当該政令で定める特殊の関係のある者を除く。）が当該銀行持株会社の合算子法人等（第四条第二項に規定する合算子法人等をいう。以下この項において同じ。）又は合算関連法人等（第四条第三項に規定する合算関連法人等をいう。以下この項において同じ。）でない場合の第四条第一項各号に掲げる者（当該銀行持株会社及びその合算子法人等並びに合算関連法人等を除く。第五項において準用する同条第十二項において「受信合算対象者」という。）とする"
    en "the persons having a special relationship specified by Cabinet Order under the main clause of Article 52-22(1) of the Act are, where the same person (excluding such related persons) is not an aggregated subsidiary corporation, etc. or aggregated affiliated corporation, etc. of the bank holding company, the persons listed in the items of Article 4(1) (excluding the bank holding company and its aggregated subsidiary and affiliated corporations, etc.; \"persons aggregated with the credit recipient\")",
  defines «銀行法».«銀行持株会社に係る同一人と特殊の関係のある者»]
def «第十六条の二の三_受信合算対象者» (w : «受信合算対象者の判断の事実»)
    («銀行持株会社» «同一人» q : Ref «民法».«人») : Prop :=
  «銀行法».«銀行持株会社» w.«to持株会社の事実» «銀行持株会社» ∧
  ¬ «合算子法人等又は合算関連法人等» w «銀行持株会社» «同一人» ∧ q ≠ «同一人» ∧
  unless' («第四条第一項第一号に掲げる者» w «同一人» q ∨ «第四条第一項第二号に掲げる者» w «同一人» q)
    («第十六条の二の三_当該銀行持株会社の側の者» w «銀行持株会社» q)

instance (w : «受信合算対象者の判断の事実») (h s q : Ref «民法».«人») :
    Decidable («第十六条の二の三_受信合算対象者» w h s q) := by
  unfold «第十六条の二の三_受信合算対象者»; infer_instance

/-! ## 第二項 信用の供与等 -/

/-- 第二項: 法第五十二条の二十二第一項本文に規定する信用の供与又は出資（信用の供与又は出資に相当するものを
含む。）として政令で定めるものは、第四条第六項各号に掲げるものとする。取引 t がそれに当たる。 -/
@[provision "16_2_3/2", term "法第五十二条の二十二第一項本文に規定する信用の供与又は出資（信用の供与又は出資に相当するものを含む。）として政令で定めるものは、第四条第六項各号に掲げるものとする"
    en "the extension of credit or investment (including equivalents) specified by Cabinet Order under the main clause of Article 52-22(1) of the Act is what is listed in the items of Article 4(6)",
  defines «銀行法».«信用の供与等に当たる»]
def «第十六条の二の三第二項の信用の供与等» (w : «第四条第六項の事実») (t : Ref «第十三条の取引») : Prop :=
  «第四条第六項の信用の供与等» w t

instance (w : «第四条第六項の事実») (t : Ref «第十三条の取引») :
    Decidable («第十六条の二の三第二項の信用の供与等» w t) := by
  unfold «第十六条の二の三第二項の信用の供与等»; infer_instance

/-! ## 第三項・第四項 区分と率 -/

/-- 第三項: 信用の供与等の区分。 -/
@[provision "16_2_3/3", term "次に掲げる信用の供与等（同項本文に規定する信用の供与等をいう。以下この条において同じ。）の区分"
    en "categories of the following extensions of credit, etc. (extensions of credit, etc. under the main clause of that paragraph)"]
inductive «第十六条の二の三第三項の区分» where
  /-- 第一号: 同一人に対する信用の供与等（次号に掲げる信用の供与等を除く。）。 -/
  | «同一人に対する信用の供与等»
  /-- 第二号: 金融庁長官が指定する者に対する信用の供与等。 -/
  | «金融庁長官が指定する者に対する信用の供与等»
  deriving Repr, DecidableEq
attribute [provision "16_2_3/3/1", term "同一人に対する信用の供与等" en "extension of credit, etc. to the same person"] «銀行法施行令».«第十六条の二の三第三項の区分».«同一人に対する信用の供与等»
attribute [provision "16_2_3/3/2", term "金融庁長官が指定する者に対する信用の供与等" en "extension of credit, etc. to a person designated by the Commissioner of the Financial Services Agency"] «銀行法施行令».«第十六条の二の三第三項の区分».«金融庁長官が指定する者に対する信用の供与等»

/-- 第三項第二号: 当該銀行持株会社が、金融庁長官が指定する銀行持株会社である場合における金融庁長官が
指定する者（同一人）に対する信用の供与等。 -/
@[provision "16_2_3/3/2", term "当該銀行持株会社が、金融庁長官が指定する銀行持株会社である場合における金融庁長官が指定する者に対する信用の供与等"
    en "extension of credit, etc. to a person designated by the Commissioner where the bank holding company is one designated by the Commissioner of the Financial Services Agency"]
def «第十六条の二の三第三項第二号の信用の供与等» (w : «第十六条の二の三の事実»)
    («銀行持株会社» «同一人» : Ref «民法».«人») : Prop :=
  «銀行法».«銀行持株会社» w.«to持株会社の事実» «銀行持株会社» ∧
  w.«金融庁長官が指定する銀行持株会社である» «銀行持株会社» = true ∧
  w.«金融庁長官が指定する者である» «銀行持株会社» «同一人» = true

instance (w : «第十六条の二の三の事実») (h s : Ref «民法».«人») :
    Decidable («第十六条の二の三第三項第二号の信用の供与等» w h s) := by
  unfold «第十六条の二の三第三項第二号の信用の供与等»; infer_instance

/-- 第三項第一号: 法第五十二条の二十二第一項本文に規定する同一人に対する信用の供与等（次号に掲げる
信用の供与等を除く。）。 -/
@[provision "16_2_3/3/1", term "法第五十二条の二十二第一項本文に規定する同一人に対する信用の供与等（次号に掲げる信用の供与等を除く。）"
    en "extension of credit, etc. to the same person under the main clause of Article 52-22(1) of the Act (excluding that listed in the next item)"]
def «第十六条の二の三第三項第一号の信用の供与等» (w : «第十六条の二の三の事実»)
    («銀行持株会社» «同一人» : Ref «民法».«人») : Prop :=
  «銀行法».«銀行持株会社» w.«to持株会社の事実» «銀行持株会社» ∧
  ¬ «第十六条の二の三第三項第二号の信用の供与等» w «銀行持株会社» «同一人»

instance (w : «第十六条の二の三の事実») (h s : Ref «民法».«人») :
    Decidable («第十六条の二の三第三項第一号の信用の供与等» w h s) := by
  unfold «第十六条の二の三第三項第一号の信用の供与等»; infer_instance

/-- 第三項: 銀行持株会社の同一人に対する信用の供与等が区分 k に属する。 -/
@[provision "16_2_3/3", term "法第五十二条の二十二第一項本文に規定する政令で定める区分は、次に掲げる信用の供与等（同項本文に規定する信用の供与等をいう。以下この条において同じ。）の区分とする"
    en "the categories specified by Cabinet Order under the main clause of Article 52-22(1) of the Act are the categories of the following extensions of credit, etc."]
def «第十六条の二の三第三項の区分に属する» (w : «第十六条の二の三の事実»)
    («銀行持株会社» «同一人» : Ref «民法».«人») (k : «第十六条の二の三第三項の区分») : Prop :=
  match k with
  | .«同一人に対する信用の供与等» => «第十六条の二の三第三項第一号の信用の供与等» w «銀行持株会社» «同一人»
  | .«金融庁長官が指定する者に対する信用の供与等» =>
    «第十六条の二の三第三項第二号の信用の供与等» w «銀行持株会社» «同一人»

instance (w : «第十六条の二の三の事実») (h s : Ref «民法».«人») (k : «第十六条の二の三第三項の区分») :
    Decidable («第十六条の二の三第三項の区分に属する» w h s k) := by
  unfold «第十六条の二の三第三項の区分に属する»; split <;> infer_instance

/-- 第四項第一号: 前項第一号に掲げる信用の供与等の率は百分の二十五（百分率の分子）。 -/
@[provision "16_2_3/4/1", term "前項第一号に掲げる信用の供与等百分の二十五" en "extension of credit, etc. listed in item (i) of the preceding paragraph: 25%"]
def «第十六条の二の三第四項第一号の率の百分率» : Nat := 25

/-- 第四項第二号: 前項第二号に掲げる信用の供与等の率は百分の十五（百分率の分子）。 -/
@[provision "16_2_3/4/2", term "前項第二号に掲げる信用の供与等百分の十五" en "extension of credit, etc. listed in item (ii) of the preceding paragraph: 15%"]
def «第十六条の二の三第四項第二号の率の百分率» : Nat := 15

/-- 第四項: 法第五十二条の二十二第一項本文に規定する政令で定める率は、信用の供与等の区分に応じ、当該各号に
定める率とする（百分率）。区分は法第五十二条の二十二の区分（その番号で特定する。）として受け取り、第一号の区分
（番号一）は百分の二十五、第二号の区分（番号二）は百分の十五とする。本条に掲げない番号の区分には率の定めがない（零）。 -/
@[provision "16_2_3/4", term "法第五十二条の二十二第一項本文に規定する政令で定める率は、次の各号に掲げる信用の供与等の区分に応じ、当該各号に定める率とする"
    en "the rate specified by Cabinet Order under the main clause of Article 52-22(1) of the Act is, according to the categories of extension of credit, etc. listed in the following items, the rate specified in each item",
  defines «銀行法».«政令で定める率の百分率»]
def «第十六条の二の三第四項の率の百分率» (k : «第五十二条の二十二の区分») : Nat :=
  if k.«第五十二条の二十二の区分の番号» = 1 then «第十六条の二の三第四項第一号の率の百分率»
  else if k.«第五十二条の二十二の区分の番号» = 2 then «第十六条の二の三第四項第二号の率の百分率»
  else 0

/-! ## 第五項 やむを得ない理由（第四条第十二項の準用） -/

/-- 第五項: 第四条第十二項の規定の準用（読替えを含む。）。 -/
@[provision "16_2_3/5", term "第四条第十二項の規定は、法第五十二条の二十二第一項ただし書に規定する政令で定めるやむを得ない理由について準用する。この場合において、第四条第十二項第一号中「及びその子会社等（法第十三条第二項前段に規定する子会社等をいう。以下この項及び第十四項において同じ。）又はその子会社等」とあるのは「又はその子会社等（法第五十二条の二十二第一項本文に規定する子会社等をいう。以下この項において同じ。）」と、「法第十三条第二項前段に規定する合算信用供与等限度額（以下この項において「合算信用供与等限度額」という。）」とあるのは「同項本文に規定する銀行持株会社に係る信用供与等限度額（以下この項において「銀行持株会社に係る信用供与等限度額」という。）」と、同項第二号から第五号までの規定中「及びその子会社等又はその子会社等」とあるのは「又はその子会社等」と、「合算信用供与等限度額」とあるのは「銀行持株会社に係る信用供与等限度額」と、同号中「及びその子会社等若しくはその子会社等」とあるのは「若しくはその子会社等」と読み替えるものとする"
    en "Article 4(12) applies mutatis mutandis to the unavoidable reasons specified by Cabinet Order under the proviso to Article 52-22(1) of the Act, with the stated replacements of wording", entity]
structure «第十六条の二の三第五項の準用» where
  deriving Repr, DecidableEq

/-- 第五項（第四条第十二項第一号の準用）: 第四条第九項第一号に規定する場合において、当該銀行持株会社又はその
子会社等（法第五十二条の二十二第一項本文に規定する子会社等）が債務者等に対して合算して銀行持株会社に係る信用
供与等限度額を超えて信用の供与等をしないこととすれば、当該債務者等の事業の継続に著しい支障を生ずるおそれが
あること。事実は読み替えた文言で問われる。 -/
@[provision "16_2_3/5", applies "4/12/1"
    reading "当該銀行" "銀行持株会社"
    reading "及びその子会社等（法第十三条第二項前段に規定する子会社等をいう。以下この項及び第十四項において同じ。）又はその子会社等"
      "又はその子会社等（法第五十二条の二十二第一項本文に規定する子会社等をいう。以下この項において同じ。）"
    reading "法第十三条第二項前段に規定する合算信用供与等限度額（以下この項において「合算信用供与等限度額」という。）"
      "同項本文に規定する銀行持株会社に係る信用供与等限度額（以下この項において「銀行持株会社に係る信用供与等限度額」という。）",
    term "第九項第一号に規定する場合において、銀行持株会社又はその子会社等（法第五十二条の二十二第一項本文に規定する子会社等をいう。以下この項において同じ。）が同号の債務者等に対して合算して同項本文に規定する銀行持株会社に係る信用供与等限度額（以下この項において「銀行持株会社に係る信用供与等限度額」という。）を超えて信用の供与等をしないこととすれば、当該債務者等の事業（第九項第二号に規定する事業を除く。次号において同じ。）の継続に著しい支障を生ずるおそれがあること"
    en "in the case under paragraph (9)(i), if the bank holding company or its subsidiaries, etc. did not extend credit, etc. to the obligor, etc. in aggregate beyond the credit limit for the bank holding company, the continuation of the obligor's business would likely be seriously hindered"]
def «第十六条の二の三第五項_第一号の理由» (w : «第四条第九項の事実») («銀行持株会社» «債務者等» : Ref «民法».«人») :
    Prop :=
  «第十二項第一号の理由» w «銀行持株会社» «債務者等»

instance (w : «第四条第九項の事実») (h d : Ref «民法».«人») :
    Decidable («第十六条の二の三第五項_第一号の理由» w h d) := by
  unfold «第十六条の二の三第五項_第一号の理由»; infer_instance

/-- 第五項（第四条第十二項第二号の準用）: 当該銀行持株会社が新たに子会社等を有することとなることにより、当該
銀行持株会社又はその子会社等の同一人に対する信用の供与等の合計額が銀行持株会社に係る信用供与等限度額を超える
こととなる場合において、減額することとすれば当該同一人の事業の継続に著しい支障を生ずるおそれがあること。 -/
@[provision "16_2_3/5", applies "4/12/2"
    reading "当該銀行" "銀行持株会社"
    reading "及びその子会社等又はその子会社等" "又はその子会社等"
    reading "合算信用供与等限度額" "銀行持株会社に係る信用供与等限度額",
    term "銀行持株会社が新たに子会社等を有することとなることにより、銀行持株会社又はその子会社等の同一人に対する信用の供与等の合計額が銀行持株会社に係る信用供与等限度額を超えることとなる場合において、当該合計額を銀行持株会社に係る信用供与等限度額以下に減額することとすれば、当該同一人の事業の継続に著しい支障を生ずるおそれがあること"
    en "where the total extension of credit, etc. to the same person by the bank holding company or its subsidiaries, etc. comes to exceed the credit limit for the bank holding company because the bank holding company newly has subsidiaries, etc., reducing the total to within the limit would likely seriously hinder the continuation of that person's business"]
def «第十六条の二の三第五項_第二号の理由» (w : «第四条第九項の事実») («銀行持株会社» «同一人» : Ref «民法».«人») :
    Prop :=
  «第十二項第二号の理由» w «銀行持株会社» «同一人»

instance (w : «第四条第九項の事実») (h s : Ref «民法».«人») :
    Decidable («第十六条の二の三第五項_第二号の理由» w h s) := by
  unfold «第十六条の二の三第五項_第二号の理由»; infer_instance

/-- 第五項（第四条第十二項第三号の準用）: 第四条第九項第二号に規定する債務者等に対して、当該銀行持株会社又はその
子会社等が合算して銀行持株会社に係る信用供与等限度額を超えて信用の供与等をしないこととすれば、事業の安定的な
遂行に困難を生ずるおそれがあること。 -/
@[provision "16_2_3/5", applies "4/12/3"
    reading "当該銀行" "銀行持株会社"
    reading "及びその子会社等又はその子会社等" "又はその子会社等"
    reading "合算信用供与等限度額" "銀行持株会社に係る信用供与等限度額",
    term "第九項第二号に規定する債務者等に対して、銀行持株会社又はその子会社等が合算して銀行持株会社に係る信用供与等限度額を超えて信用の供与等をしないこととすれば、当該債務者等の事業の安定的な遂行に困難を生ずるおそれがあること"
    en "if the bank holding company or its subsidiaries, etc. did not extend credit, etc. in aggregate beyond the credit limit for the bank holding company to the obligor, etc. under paragraph (9)(ii), the stable conduct of the obligor's business would likely be impeded"]
def «第十六条の二の三第五項_第三号の理由» (w : «第四条第九項の事実») («銀行持株会社» «債務者等» : Ref «民法».«人») :
    Prop :=
  «第十二項第三号の理由» w «銀行持株会社» «債務者等»

instance (w : «第四条第九項の事実») (h d : Ref «民法».«人») :
    Decidable («第十六条の二の三第五項_第三号の理由» w h d) := by
  unfold «第十六条の二の三第五項_第三号の理由»; infer_instance

/-- 第五項（第四条第十二項第四号の準用）: 債務者等に係る受信合算対象者（本条第一項）が新たに加わることにより、
当該銀行持株会社又はその子会社等の同一人に対する信用の供与等の額が銀行持株会社に係る信用供与等限度額を超える
こととなること。 -/
@[provision "16_2_3/5", applies "4/12/4"
    reading "当該銀行" "銀行持株会社"
    reading "及びその子会社等又はその子会社等" "又はその子会社等"
    reading "合算信用供与等限度額" "銀行持株会社に係る信用供与等限度額",
    term "債務者等に係る受信合算対象者が新たに加わることにより、銀行持株会社又はその子会社等の同一人に対する信用の供与等の額が銀行持株会社に係る信用供与等限度額を超えることとなること"
    en "the extension of credit, etc. to the same person by the bank holding company or its subsidiaries, etc. comes to exceed the credit limit for the bank holding company because a person aggregated with the credit recipient relating to the obligor, etc. is newly added"]
def «第十六条の二の三第五項_第四号の理由» (w : «第四条第九項の事実»)
    («銀行持株会社» «同一人» «債務者等» : Ref «民法».«人») : Prop :=
  «第十二項第四号の理由» w «銀行持株会社» «同一人» «債務者等»

instance (w : «第四条第九項の事実») (h s d : Ref «民法».«人») :
    Decidable («第十六条の二の三第五項_第四号の理由» w h s d) := by
  unfold «第十六条の二の三第五項_第四号の理由»; infer_instance

/-- 第五項（第四条第十二項第五号の準用）: 前各号に掲げるもののほか、当該銀行持株会社又はその子会社等が銀行
持株会社に係る信用供与等限度額を超えて信用の供与等をしないこととすれば当該銀行持株会社若しくはその子会社等又は
債務者等の業務の遂行に困難を生ずるおそれがあるものとして内閣府令で定める理由（委任事項。事実は読み替えた
文言で問われる。）。 -/
@[provision "16_2_3/5", applies "4/12/5"
    reading "当該銀行" "銀行持株会社"
    reading "及びその子会社等又はその子会社等" "又はその子会社等"
    reading "合算信用供与等限度額" "銀行持株会社に係る信用供与等限度額"
    reading "及びその子会社等若しくはその子会社等" "若しくはその子会社等",
    term "前各号に掲げるもののほか、銀行持株会社又はその子会社等が銀行持株会社に係る信用供与等限度額を超えて信用の供与等をしないこととすれば銀行持株会社若しくはその子会社等又は債務者等の業務の遂行に困難を生ずるおそれがあるものとして内閣府令で定める理由"
    en "beyond the preceding items, reasons specified by Cabinet Office Ordinance as ones where, if the bank holding company or its subsidiaries, etc. did not extend credit, etc. beyond the credit limit for the bank holding company, the conduct of business of the bank holding company or its subsidiaries, etc. or of the obligor, etc. would likely be impeded"]
def «第十六条の二の三第五項_第五号の理由» (w : «第四条第九項の事実») («銀行持株会社» «債務者等» : Ref «民法».«人») :
    Prop :=
  «第十二項第五号の理由» w «銀行持株会社» «債務者等»

instance (w : «第四条第九項の事実») (h d : Ref «民法».«人») :
    Decidable («第十六条の二の三第五項_第五号の理由» w h d) := by
  unfold «第十六条の二の三第五項_第五号の理由»; infer_instance

/-- 第五項: 第四条第十二項の規定は、法第五十二条の二十二第一項ただし書に規定する政令で定めるやむを得ない
理由について準用する（同項各号に掲げる理由のいずれか。当該銀行持株会社の同一人に係る債務者等について。）。 -/
@[provision "16_2_3/5", applies "4/12",
  term "法第五十二条の二十二第一項ただし書に規定する政令で定めるやむを得ない理由"
    en "unavoidable reasons specified by Cabinet Order under the proviso to Article 52-22(1) of the Act"]
def «第十六条の二の三第五項のやむを得ない理由» (w : «第十六条の二の三の事実»)
    («銀行持株会社» «同一人» «債務者等» : Ref «民法».«人») : Prop :=
  «銀行法».«銀行持株会社» w.«to持株会社の事実» «銀行持株会社» ∧
  («第十六条の二の三第五項_第一号の理由» w.«to第四条第九項の事実» «銀行持株会社» «債務者等» ∨
  «第十六条の二の三第五項_第二号の理由» w.«to第四条第九項の事実» «銀行持株会社» «同一人» ∨
  «第十六条の二の三第五項_第三号の理由» w.«to第四条第九項の事実» «銀行持株会社» «債務者等» ∨
  «第十六条の二の三第五項_第四号の理由» w.«to第四条第九項の事実» «銀行持株会社» «同一人» «債務者等» ∨
  «第十六条の二の三第五項_第五号の理由» w.«to第四条第九項の事実» «銀行持株会社» «債務者等»)

instance (w : «第十六条の二の三の事実») (h s d : Ref «民法».«人») :
    Decidable («第十六条の二の三第五項のやむを得ない理由» w h s d) := by
  unfold «第十六条の二の三第五項のやむを得ない理由»; infer_instance

/-! ## 第六項・第七項 適用除外の信用の供与等 -/

/-- 第六項: 法第五十二条の二十二第二項第一号に規定する政令で定める信用の供与等は、第四条第十三項各号に掲げる
ものに対する信用の供与等（政府が元本の返済及び利息の支払について保証しているものを除く。）とする。相手方は
法第五十二条の二十二第四項により同条第一項本文を適用する相手方である。 -/
@[provision "16_2_3/6", term "法第五十二条の二十二第二項第一号に規定する政令で定める信用の供与等は、第四条第十三項各号に掲げるものに対する信用の供与等（政府が元本の返済及び利息の支払について保証しているものを除く。）とする"
    en "the extension of credit, etc. specified by Cabinet Order under Article 52-22(2)(i) of the Act is extension of credit, etc. to those listed in the items of Article 4(13) (excluding that whose repayment of principal and payment of interest is guaranteed by the government)",
  defines part «銀行法».«第二項第一号_これらに準ずるものとして政令で定める信用の供与等»]
def «第十六条の二の三第六項の信用の供与等» (w : «第十六条の二の三の事実») (t : Ref «第十三条の取引») : Prop :=
  unless'
    (w.«第十三項の次に掲げるものに当たる» («第一項本文を適用する相手方» w.«to第五十二条の二十二の事実» t) = true ∧
     (w.«第十三項の相手方» («第一項本文を適用する相手方» w.«to第五十二条の二十二の事実» t) =
        .«予算について国会の議決を経又は承認を受けなければならない法人» ∨
      «第十三項第二号の法人» w.«to第四条の信用の供与等の事実» («第一項本文を適用する相手方» w.«to第五十二条の二十二の事実» t) ∨
      w.«第十三項の相手方» («第一項本文を適用する相手方» w.«to第五十二条の二十二の事実» t) = .«日本銀行» ∨
      «第十三項第四号の外国政府等» w.«to第四条の信用の供与等の事実» («第一項本文を適用する相手方» w.«to第五十二条の二十二の事実» t)))
    (w.«政府が元本の返済及び利息の支払について保証している» t = true)

instance (w : «第十六条の二の三の事実») (t : Ref «第十三条の取引») :
    Decidable («第十六条の二の三第六項の信用の供与等» w t) := by
  unfold «第十六条の二の三第六項の信用の供与等»; infer_instance

/-- 第七項: 信用の供与等を行う銀行持株会社又はその子会社等と実質的に同一と認められる者（判断を要する事項。
第四条第十四項と同じ事実を読む。）。 -/
@[provision "16_2_3/7", term "実質的に同一と認められる者"
    en "person found substantially identical (bank holding company)" status "open"]
def «第十六条の二の三_実質的に同一と認められる者» (w : «第十六条の二の三の事実»)
    («銀行持株会社又は子会社等» «者» : Ref «民法».«人») : Prop :=
  w.«銀行又は子会社等と実質的に同一と認められる者に対するもの» «銀行持株会社又は子会社等» «者» = true

instance (w : «第十六条の二の三の事実») (g p : Ref «民法».«人») :
    Decidable («第十六条の二の三_実質的に同一と認められる者» w g p) := by
  unfold «第十六条の二の三_実質的に同一と認められる者»; infer_instance

/-- 第七項: 法第五十二条の二十二第二項第二号に規定する政令で定める信用の供与等は、信用の供与等を行う銀行持株
会社又はその子会社等と実質的に同一と認められる者に対する信用の供与等とする。その取引を行つた者（この状況の人の
うち銀行持株会社であるもの又はその子会社等）と、その相手方について判断する（法の委任事項と同じく取引だけを受け取る。）。 -/
@[provision "16_2_3/7", term "法第五十二条の二十二第二項第二号に規定する政令で定める信用の供与等は、信用の供与等を行う銀行持株会社又はその子会社等（同条第一項本文に規定する子会社等をいう。）と実質的に同一と認められる者に対する信用の供与等とする"
    en "the extension of credit, etc. specified by Cabinet Order under Article 52-22(2)(ii) of the Act is extension of credit, etc. to a person found substantially identical to the bank holding company or its subsidiaries, etc. extending the credit",
  defines «銀行法».«第二項第二号_実質的に同一の者に対する信用の供与等»]
def «第十六条の二の三第七項の信用の供与等» (w : «第十六条の二の三の事実») (t : Ref «第十三条の取引») : Prop :=
  ∃ h ∈ w.«この状況の人», «銀行法».«銀行持株会社» w.«to持株会社の事実» h ∧
    ∃ g ∈ h :: «銀行持株会社の子会社等の一覧» w.«to第五十二条の二十二の事実» h,
      t ∈ w.«行つた信用の供与等» g ∧
      «第十六条の二の三_実質的に同一と認められる者» w g
        («第一項本文を適用する相手方» w.«to第五十二条の二十二の事実» t)

instance (w : «第十六条の二の三の事実») (t : Ref «第十三条の取引») :
    Decidable («第十六条の二の三第七項の信用の供与等» w t) := by
  unfold «第十六条の二の三第七項の信用の供与等»; infer_instance

end «銀行法施行令»
