import Horei
import Law.L356AC0000000059.Art2
import Law.L356AC0000000059.Art13_2
import Law.L356AC0000000059.Art57_6
import Law.L357CO0000000040.Art1_2
import Law.L357CO0000000040.Art4_2

/-! # 銀行法施行規則 第十四条の八（特定関係者との間の取引等を行うやむを得ない理由等）

法第十三条の二ただし書の「内閣府令で定めるやむを得ない理由」（第一項第一号〜第四号）と「経営の健全性を損なう
おそれがないことその他の内閣府令で定める要件」（第二項第一号・第二号）を符号化する。

* 「特定関係者」（第一項第一号括弧書）は法第十三条の二本文による（`«第十三条の二の相手方が特定関係者である»`）。
  第二項の「当該銀行を子会社とする銀行持株会社（他の銀行又は銀行持株会社の子会社でないものに限る。）の子会社
  （当該銀行以外の銀行に限る。）」は、同条ただし書の同じ文言の定義
  `«第十三条の二ただし書の銀行持株会社の子会社である銀行»` を呼ぶ。
* 「当該銀行の取引の通常の条件に照らして当該銀行に不利益を与える」は、取引又は行為の条件についての一つの事実
  とし、第一項第一号・第三号・第四号と第二項（特定取引等）で共通に用いる。
* 「破綻金融機関」（預金保険法第二条第四項）は法第五十七条の六の外部の定義
  `«預金保険法第二条第四項の破綻金融機関»`（PLACEHOLDER）を呼ぶ。破綻金融機関の権利義務の全部又は一部を承継する
  金融機関であるかは入力とする。
* 「外国銀行」は施行令第一条の二の `«銀行法施行令».«外国銀行»`（外国の法令に準拠して外国において銀行業を営む者
  （銀行等を除く。））を呼ぶ。「子法人等」「関連法人等」は施行令第四条の二第二項・第三項の定義による。
* 「支障を生ずるおそれがある」「やむを得ない事由」「経営の状況の悪化した」「合理的な経営改善のための計画」
  「必要かつ不可欠であると見込まれる」「経営の健全性を損なうおそれがない」「明確に定めている」は判断を要する
  語であり、`status "open"` の入力とする。第一項第四号の「金融庁長官が必要なものとしてあらかじめ定める場合」は
  長官の定めに委ねられており、`status "delegated"` の入力とする。
* 第一項は法第十三条の二の `«銀行法».«第十三条の二の内閣府令で定めるやむを得ない理由»` に、第二項は
  `«銀行法».«第十三条の二の内閣府令で定める要件»` に答える（`defines`）。法の状況の二つの入力を本条の判断で
  置き換えた状況を法の `«第十三条の二第一項に違反する»` に渡す定義も置く。

読み方（関係による符号化。`Horei.Relation`）:

* 銀行がする一の取引又は行為は法第十三条の二の実体 `«第十三条の二の取引又は行為»` であり、その取引をする銀行と
  相手方は同条の事実である。本条の状況 `«第十四条の八の事実»` は同条の状況、施行令第一条の二の状況（外国銀行）
  及び法第五十七条の六の状況（破綻金融機関）を拡張する。規定は状況、銀行（役割の語で名付けた人）と取引を受け取る。
* 取引の条件（不利益を与えるか）、取引を行わなければ支障を生ずるおそれ、経営改善計画、長官の定め、第二項の
  要件は、その取引の事実である。破綻金融機関の権利義務を承継する金融機関であるか、経営の状況が悪化しているかは
  相手方その人の事実であり、外国銀行の所在国に営業所を設置できないやむを得ない事由は銀行と外国銀行の間の事実
  である。
* 参照符号化は相手方の別（特定関係者自身かその顧客か）と特定関係者の番号、相手方についての判定の記録（破綻
  金融機関、外国銀行）を取引の記録に持つていた。関係による符号化では、相手方その人が当該銀行の特定関係者で
  あるか、破綻金融機関・外国銀行であるか、当該銀行の子法人等・関連法人等であるかを、その人の事実で判断する。
  特定関係者の顧客との取引は本条の理由に当たらない（「特定関係者との間で」）。
-/

open Horei «銀行法»

namespace «銀行法施行規則»

instrument "357M50000040010" "357M50000040010_20260930_508M60000002086" "府省令" "銀行法施行規則"

/-! ## 事実 -/

/-- 第十四条の八の判断に必要な、銀行が特定関係者等との間で行う取引又は行為と、その相手方に関する事実（法第十三条
の二の状況、施行令第一条の二の外国銀行の判定の状況、法第五十七条の六の破綻金融機関の状況を拡張する。）。 -/
@[provision "14_8", situation]
structure «第十四条の八の事実» extends «第十三条の二の取引又は行為の事実», «銀行法施行令».«特殊関係者の判定の事実»,
    «第五十七条の六の事実» where
  /-- 第一項第一号・第三号・第四号、第二項: 取引又は行為（の条件）が、当該銀行の取引の通常の条件に照らして当該
  銀行に不利益を与えるものであるか。 -/
  «第十四条の八_当該銀行の取引の通常の条件に照らして当該銀行に不利益を与える» :
    Ref «第十三条の二の取引又は行為» → Bool
  /-- 第一項第一号: その者が、破綻金融機関の権利義務の全部又は一部を承継する金融機関であるか。 -/
  «第十四条の八_相手方が破綻金融機関の権利義務の全部又は一部を承継する金融機関である» : Ref «民法».«人» → Bool
  /-- 第一項第一号: 当該取引又は行為を行わなければ当該特定金融機関の営業又は事業の継続に支障を生ずるおそれが
  あるか（判断を要する。）。 -/
  «第十四条の八_行わなければ特定金融機関の営業又は事業の継続に支障を生ずるおそれがある» :
    Ref «第十三条の二の取引又は行為» → Bool
  /-- 第一項第二号括弧書: 当該外国銀行が所在する国において当該銀行が支店その他の営業所を設置することができない
  ことについてやむを得ない事由があるか（判断を要する。）。 -/
  «第十四条の八_外国銀行の所在国に支店その他の営業所を設置することができないやむを得ない事由がある» :
    («銀行» : Ref «民法».«人») → («外国銀行» : Ref «民法».«人») → Bool
  /-- 第一項第二号: 当該銀行が当該外国銀行との間で当該銀行の本店と支店その他の営業所との間で行う取引又は行為と
  同様の条件の取引又は行為を行わなければ、当該外国銀行の営業又は事業の継続に支障を生ずるおそれがあるか
  （判断を要する。）。 -/
  «第十四条の八_本支店間と同様の条件で行わなければ外国銀行の営業又は事業の継続に支障を生ずるおそれがある» :
    Ref «第十三条の二の取引又は行為» → Bool
  /-- 第一項第三号: その者（特定関係者）の経営の状況が悪化しているか（判断を要する。）。 -/
  «第十四条の八_特定関係者の経営の状況が悪化している» : Ref «民法».«人» → Bool
  /-- 第一項第三号: 取引又は行為を合理的な経営改善のための計画に基づき行うか（判断を要する。）。 -/
  «第十四条の八_合理的な経営改善のための計画に基づき行う» : Ref «第十三条の二の取引又は行為» → Bool
  /-- 第一項第三号: 取引又は行為を行うことが当該特定関係者の経営の状況を改善する上で必要かつ不可欠であると
  見込まれるか（判断を要する。）。 -/
  «第十四条の八_特定関係者の経営の状況を改善する上で必要かつ不可欠であると見込まれる» :
    Ref «第十三条の二の取引又は行為» → Bool
  /-- 第一項第四号: 金融庁長官が必要なものとしてあらかじめ定める場合に該当するか（長官の定めによる。）。 -/
  «第十四条の八_金融庁長官が必要なものとしてあらかじめ定める場合に該当する» :
    Ref «第十三条の二の取引又は行為» → Bool
  /-- 第二項第一号: 当該銀行が特定取引等を行うことが当該銀行の経営の健全性を損なうおそれがないか（判断を要する。）。 -/
  «第十四条の八_特定取引等を行うことが経営の健全性を損なうおそれがない» : Ref «第十三条の二の取引又は行為» → Bool
  /-- 第二項第二号: 当該銀行が特定取引等の条件を明確に定めているか（判断を要する。）。 -/
  «第十四条の八_特定取引等の条件を明確に定めている» : Ref «第十三条の二の取引又は行為» → Bool
attribute [provision "14_8/1/1", term "当該銀行の取引の通常の条件に照らして当該銀行に不利益を与える" en "is disadvantageous to the bank in light of its ordinary terms of transactions"] «銀行法施行規則».«第十四条の八の事実».«第十四条の八_当該銀行の取引の通常の条件に照らして当該銀行に不利益を与える»
attribute [provision "14_8/1/1", term "破綻金融機関の権利義務の全部又は一部を承継する金融機関" en "a financial institution that succeeds to all or part of the rights and obligations of a failed financial institution"] «銀行法施行規則».«第十四条の八の事実».«第十四条の八_相手方が破綻金融機関の権利義務の全部又は一部を承継する金融機関である»
attribute [provision "14_8/1/1", term "当該取引又は行為を行わなければ当該特定金融機関の営業又は事業の継続に支障を生ずるおそれがある" en "unless the transaction or act is carried out, the continuation of the business of the specified financial institution is likely to be hindered"] «銀行法施行規則».«第十四条の八の事実».«第十四条の八_行わなければ特定金融機関の営業又は事業の継続に支障を生ずるおそれがある»
attribute [provision "14_8/1/2", term "当該外国銀行が所在する国において当該銀行が支店その他の営業所を設置することができないことについてやむを得ない事由がある" en "there is an unavoidable reason why the bank cannot establish a branch or other business office in the country where the foreign bank is located"] «銀行法施行規則».«第十四条の八の事実».«第十四条の八_外国銀行の所在国に支店その他の営業所を設置することができないやむを得ない事由がある»
attribute [provision "14_8/1/2", term "当該銀行が当該外国銀行との間で当該銀行の本店と支店その他の営業所との間で行う取引又は行為と同様の条件の取引又は行為を行わなければ当該外国銀行の営業又は事業の継続に支障を生ずるおそれがある" en "unless the bank carries out transactions or acts with the foreign bank on the same terms as those between its head office and branches or other business offices, the continuation of the foreign bank's business is likely to be hindered"] «銀行法施行規則».«第十四条の八の事実».«第十四条の八_本支店間と同様の条件で行わなければ外国銀行の営業又は事業の継続に支障を生ずるおそれがある»
attribute [provision "14_8/1/3", term "経営の状況の悪化した" en "whose financial condition has deteriorated"] «銀行法施行規則».«第十四条の八の事実».«第十四条の八_特定関係者の経営の状況が悪化している»
attribute [provision "14_8/1/3", term "合理的な経営改善のための計画に基づき行う" en "carries out based on a reasonable plan for management improvement"] «銀行法施行規則».«第十四条の八の事実».«第十四条の八_合理的な経営改善のための計画に基づき行う»
attribute [provision "14_8/1/3", term "当該取引又は行為を行うことが当該特定関係者の経営の状況を改善する上で必要かつ不可欠であると見込まれる" en "carrying out the transaction or act is expected to be necessary and indispensable for improving the financial condition of the specified related party"] «銀行法施行規則».«第十四条の八の事実».«第十四条の八_特定関係者の経営の状況を改善する上で必要かつ不可欠であると見込まれる»
attribute [provision "14_8/1/4", term "金融庁長官が必要なものとしてあらかじめ定める場合に該当する" en "falls under a case specified in advance as necessary by the Commissioner of the Financial Services Agency"] «銀行法施行規則».«第十四条の八の事実».«第十四条の八_金融庁長官が必要なものとしてあらかじめ定める場合に該当する»
attribute [provision "14_8/2/1", term "当該銀行が特定取引等を行うことが当該銀行の経営の健全性を損なうおそれがない" en "the bank carrying out the specified transactions is not likely to impair the soundness of its management"] «銀行法施行規則».«第十四条の八の事実».«第十四条の八_特定取引等を行うことが経営の健全性を損なうおそれがない»
attribute [provision "14_8/2/2", term "当該銀行が特定取引等の条件を明確に定めている" en "the bank has clearly specified the terms of the specified transactions"] «銀行法施行規則».«第十四条の八の事実».«第十四条の八_特定取引等の条件を明確に定めている»

/-- 第一項第一号・第三号・第四号: 当該銀行の特定関係者（法第十三条の二本文に規定する特定関係者）との間で行う
取引又は行為である（相手方その人が当該銀行の特定関係者である。）。 -/
@[provision "14_8/1/1", term "当該銀行の特定関係者（法第十三条の二本文に規定する特定関係者をいう。以下この条から第十四条の十一までにおいて同じ。）" en "a specified related party of the bank (as defined in the main clause of Article 13-2 of the Act)"]
def «第十四条の八_特定関係者との間で行う» (w : «第十四条の八の事実») («銀行» : Ref «民法».«人»)
    (t : Ref «第十三条の二の取引又は行為») : Prop :=
  «第十三条の二の相手方が特定関係者である» w.«to第十三条の二の取引又は行為の事実» «銀行» t

instance (w : «第十四条の八の事実») (b : Ref «民法».«人») (t : Ref «第十三条の二の取引又は行為») :
    Decidable («第十四条の八_特定関係者との間で行う» w b t) := by
  unfold «第十四条の八_特定関係者との間で行う»; infer_instance

/-- 第一項第一号・第三号・第四号、第二項: 当該銀行の取引の通常の条件に照らして当該銀行に不利益を与える取引又は
行為である。 -/
@[provision "14_8/1/1", term "当該銀行の取引の通常の条件に照らして当該銀行に不利益を与える取引又は行為" en "a transaction or act disadvantageous to the bank in light of its ordinary terms of transactions"]
def «第十四条の八_当該銀行に不利益を与える取引又は行為» (w : «第十四条の八の事実»)
    (t : Ref «第十三条の二の取引又は行為») : Prop :=
  w.«第十四条の八_当該銀行の取引の通常の条件に照らして当該銀行に不利益を与える» t = true

instance (w : «第十四条の八の事実») (t : Ref «第十三条の二の取引又は行為») :
    Decidable («第十四条の八_当該銀行に不利益を与える取引又は行為» w t) := by
  unfold «第十四条の八_当該銀行に不利益を与える取引又は行為»; infer_instance

/-! ## 第一項第一号 特定金融機関 -/

/-- 第一項第一号括弧書: 「特定金融機関」とは、破綻金融機関（預金保険法第二条第四項に規定する破綻金融機関）及び
破綻金融機関の権利義務の全部又は一部を承継する金融機関をいう。取引又は行為の相手方がこれに当たる。 -/
@[provision "14_8/1/1", term "特定金融機関（破綻金融機関（預金保険法第二条第四項に規定する破綻金融機関をいう。以下この号において同じ。）及び破綻金融機関の権利義務の全部又は一部を承継する金融機関をいう。）" en "specified financial institution (a failed financial institution or a financial institution succeeding to all or part of its rights and obligations)"]
def «第十四条の八_相手方が特定金融機関である» (w : «第十四条の八の事実») (t : Ref «第十三条の二の取引又は行為») :
    Prop :=
  «預金保険法第二条第四項の破綻金融機関» w.«to第五十七条の六の事実» (w.«第十三条の二_取引又は行為の相手方» t) ∨
    w.«第十四条の八_相手方が破綻金融機関の権利義務の全部又は一部を承継する金融機関である»
      (w.«第十三条の二_取引又は行為の相手方» t) = true

instance (w : «第十四条の八の事実») (t : Ref «第十三条の二の取引又は行為») :
    Decidable («第十四条の八_相手方が特定金融機関である» w t) := by
  unfold «第十四条の八_相手方が特定金融機関である»; infer_instance

/-- 第一項第一号: 当該取引又は行為を行わなければ当該特定金融機関の営業又は事業の継続に支障を生ずるおそれがある
（判断を要する。）。 -/
@[provision "14_8/1/1", term "当該取引又は行為を行わなければ当該特定金融機関の営業又は事業の継続に支障を生ずるおそれがある"
    en "unless the transaction or act is carried out, the continuation of the business of the specified financial institution is likely to be hindered" status "open"]
def «第十四条の八第一項第一号_支障を生ずるおそれがある» (w : «第十四条の八の事実»)
    (t : Ref «第十三条の二の取引又は行為») : Prop :=
  w.«第十四条の八_行わなければ特定金融機関の営業又は事業の継続に支障を生ずるおそれがある» t = true

instance (w : «第十四条の八の事実») (t : Ref «第十三条の二の取引又は行為») :
    Decidable («第十四条の八第一項第一号_支障を生ずるおそれがある» w t) := by
  unfold «第十四条の八第一項第一号_支障を生ずるおそれがある»; infer_instance

/-- 第一項第一号: 当該銀行が当該銀行の取引の通常の条件に照らして当該銀行に不利益を与える取引又は行為を、
当該銀行の特定関係者に該当する特定金融機関との間で行う場合において、当該取引又は行為を行わなければ当該特定
金融機関の営業又は事業の継続に支障を生ずるおそれがあること。 -/
@[provision "14_8/1/1", term "当該銀行が当該銀行の取引の通常の条件に照らして当該銀行に不利益を与える取引又は行為を、当該銀行の特定関係者（法第十三条の二本文に規定する特定関係者をいう。以下この条から第十四条の十一までにおいて同じ。）に該当する特定金融機関（破綻金融機関（預金保険法第二条第四項に規定する破綻金融機関をいう。以下この号において同じ。）及び破綻金融機関の権利義務の全部又は一部を承継する金融機関をいう。）との間で行う場合において、当該取引又は行為を行わなければ当該特定金融機関の営業又は事業の継続に支障を生ずるおそれがあること"
    en "where the bank carries out a disadvantageous transaction or act with a specified financial institution that is its specified related party, and the continuation of that institution's business is likely to be hindered unless it is carried out"]
def «第十四条の八第一項第一号の理由» (w : «第十四条の八の事実») («銀行» : Ref «民法».«人»)
    (t : Ref «第十三条の二の取引又は行為») : Prop :=
  «第十四条の八_当該銀行に不利益を与える取引又は行為» w t ∧
  «第十四条の八_特定関係者との間で行う» w «銀行» t ∧
  «第十四条の八_相手方が特定金融機関である» w t ∧
  «第十四条の八第一項第一号_支障を生ずるおそれがある» w t

instance (w : «第十四条の八の事実») (b : Ref «民法».«人») (t : Ref «第十三条の二の取引又は行為») :
    Decidable («第十四条の八第一項第一号の理由» w b t) := by
  unfold «第十四条の八第一項第一号の理由»; infer_instance

/-! ## 第一項第二号 子法人等又は関連法人等である外国銀行 -/

/-- 第一項第二号: 取引又は行為の相手方が外国銀行（施行令第一条の二）であつて、当該銀行の子法人等又は関連法人等
である（当該銀行が外国銀行を当該銀行の子法人等又は関連法人等として有する。）。 -/
@[provision "14_8/1/2", term "当該銀行が外国銀行を当該銀行の子法人等又は関連法人等として有する" en "the bank holds a foreign bank as its subsidiary corporation, etc. or affiliated corporation, etc."]
def «第十四条の八_相手方が子法人等又は関連法人等である外国銀行である» (w : «第十四条の八の事実»)
    («銀行» : Ref «民法».«人») (t : Ref «第十三条の二の取引又は行為») : Prop :=
  «銀行法».«銀行» w.«to銀行の事実» «銀行» ∧
  «銀行法施行令».«外国銀行» w.«to特殊関係者の判定の事実» (w.«第十三条の二_取引又は行為の相手方» t) ∧
  («銀行法施行令».«子法人等» w.«to法人等の支配の事実» «銀行» (w.«第十三条の二_取引又は行為の相手方» t) ∨
    «銀行法施行令».«関連法人等» w.«to法人等の支配の事実» «銀行» (w.«第十三条の二_取引又は行為の相手方» t))

instance (w : «第十四条の八の事実») (b : Ref «民法».«人») (t : Ref «第十三条の二の取引又は行為») :
    Decidable («第十四条の八_相手方が子法人等又は関連法人等である外国銀行である» w b t) := by
  unfold «第十四条の八_相手方が子法人等又は関連法人等である外国銀行である»; infer_instance

/-- 第一項第二号括弧書: 当該外国銀行が所在する国において当該銀行が支店その他の営業所を設置することができない
ことについてやむを得ない事由がある（判断を要する。）。 -/
@[provision "14_8/1/2", term "当該外国銀行が所在する国において当該銀行が支店その他の営業所を設置することができないことについてやむを得ない事由がある" en "there is an unavoidable reason why the bank cannot establish a branch or other business office in the country where the foreign bank is located" status "open"]
def «第十四条の八第一項第二号_営業所を設置することができないやむを得ない事由» (w : «第十四条の八の事実»)
    («銀行» : Ref «民法».«人») (t : Ref «第十三条の二の取引又は行為») : Prop :=
  w.«第十四条の八_外国銀行の所在国に支店その他の営業所を設置することができないやむを得ない事由がある» «銀行»
    (w.«第十三条の二_取引又は行為の相手方» t) = true

instance (w : «第十四条の八の事実») (b : Ref «民法».«人») (t : Ref «第十三条の二の取引又は行為») :
    Decidable («第十四条の八第一項第二号_営業所を設置することができないやむを得ない事由» w b t) := by
  unfold «第十四条の八第一項第二号_営業所を設置することができないやむを得ない事由»; infer_instance

/-- 第一項第二号: 当該銀行が当該外国銀行との間で当該銀行の本店と支店その他の営業所との間で行う取引又は行為と
同様の条件の取引又は行為を行わなければ当該外国銀行の営業又は事業の継続に支障を生ずるおそれがある（判断を
要する。）。 -/
@[provision "14_8/1/2", term "当該銀行が当該外国銀行との間で当該銀行の本店と支店その他の営業所との間で行う取引又は行為と同様の条件の取引又は行為を行わなければ当該外国銀行の営業又は事業の継続に支障を生ずるおそれがある"
    en "unless the bank carries out transactions or acts with the foreign bank on the same terms as those between its head office and branches or other business offices, the continuation of the foreign bank's business is likely to be hindered" status "open"]
def «第十四条の八第一項第二号_支障を生ずるおそれがある» (w : «第十四条の八の事実»)
    (t : Ref «第十三条の二の取引又は行為») : Prop :=
  w.«第十四条の八_本支店間と同様の条件で行わなければ外国銀行の営業又は事業の継続に支障を生ずるおそれがある» t = true

instance (w : «第十四条の八の事実») (t : Ref «第十三条の二の取引又は行為») :
    Decidable («第十四条の八第一項第二号_支障を生ずるおそれがある» w t) := by
  unfold «第十四条の八第一項第二号_支障を生ずるおそれがある»; infer_instance

/-- 第一項第二号: 当該銀行が外国銀行を当該銀行の子法人等又は関連法人等として有する場合（当該外国銀行が所在
する国において当該銀行が支店その他の営業所を設置することができないことについてやむを得ない事由があるときに
限る。）において、当該銀行が当該外国銀行との間で本店と支店その他の営業所との間で行う取引又は行為と同様の条件の
取引又は行為を行わなければ当該外国銀行の営業又は事業の継続に支障を生ずるおそれがあること。 -/
@[provision "14_8/1/2", term "当該銀行が外国銀行を当該銀行の子法人等又は関連法人等として有する場合（当該外国銀行が所在する国において当該銀行が支店その他の営業所を設置することができないことについてやむを得ない事由があるときに限る。）において、当該銀行が当該外国銀行との間で当該銀行の本店と支店その他の営業所との間で行う取引又は行為と同様の条件の取引又は行為を行わなければ当該外国銀行の営業又は事業の継続に支障を生ずるおそれがあること"
    en "where the bank holds a foreign bank as its subsidiary or affiliated corporation, etc. (only where it unavoidably cannot open a branch in that country), and the foreign bank's business is likely to be hindered unless transactions are carried out on the same terms as between head office and branches"]
def «第十四条の八第一項第二号の理由» (w : «第十四条の八の事実») («銀行» : Ref «民法».«人»)
    (t : Ref «第十三条の二の取引又は行為») : Prop :=
  «第十四条の八_相手方が子法人等又は関連法人等である外国銀行である» w «銀行» t ∧
  «第十四条の八第一項第二号_営業所を設置することができないやむを得ない事由» w «銀行» t ∧
  «第十四条の八第一項第二号_支障を生ずるおそれがある» w t

instance (w : «第十四条の八の事実») (b : Ref «民法».«人») (t : Ref «第十三条の二の取引又は行為») :
    Decidable («第十四条の八第一項第二号の理由» w b t) := by
  unfold «第十四条の八第一項第二号の理由»; infer_instance

/-! ## 第一項第三号 経営の状況の悪化した特定関係者 -/

/-- 第一項第三号: 相手方である当該銀行の特定関係者の経営の状況が悪化している（判断を要する。）。 -/
@[provision "14_8/1/3", term "経営の状況の悪化した" en "whose financial condition has deteriorated" status "open"]
def «第十四条の八第一項第三号_経営の状況の悪化した» (w : «第十四条の八の事実»)
    (t : Ref «第十三条の二の取引又は行為») : Prop :=
  w.«第十四条の八_特定関係者の経営の状況が悪化している» (w.«第十三条の二_取引又は行為の相手方» t) = true

instance (w : «第十四条の八の事実») (t : Ref «第十三条の二の取引又は行為») :
    Decidable («第十四条の八第一項第三号_経営の状況の悪化した» w t) := by
  unfold «第十四条の八第一項第三号_経営の状況の悪化した»; infer_instance

/-- 第一項第三号: 合理的な経営改善のための計画に基づき行う（判断を要する。）。 -/
@[provision "14_8/1/3", term "合理的な経営改善のための計画に基づき行う" en "carries out based on a reasonable plan for management improvement"
    status "open"]
def «第十四条の八第一項第三号_合理的な経営改善のための計画に基づく» (w : «第十四条の八の事実»)
    (t : Ref «第十三条の二の取引又は行為») : Prop :=
  w.«第十四条の八_合理的な経営改善のための計画に基づき行う» t = true

instance (w : «第十四条の八の事実») (t : Ref «第十三条の二の取引又は行為») :
    Decidable («第十四条の八第一項第三号_合理的な経営改善のための計画に基づく» w t) := by
  unfold «第十四条の八第一項第三号_合理的な経営改善のための計画に基づく»; infer_instance

/-- 第一項第三号: 当該取引又は行為を行うことが当該特定関係者の経営の状況を改善する上で必要かつ不可欠であると
見込まれる（判断を要する。）。 -/
@[provision "14_8/1/3", term "当該取引又は行為を行うことが当該特定関係者の経営の状況を改善する上で必要かつ不可欠であると見込まれる"
    en "carrying out the transaction or act is expected to be necessary and indispensable for improving the financial condition of the specified related party" status "open"]
def «第十四条の八第一項第三号_必要かつ不可欠であると見込まれる» (w : «第十四条の八の事実»)
    (t : Ref «第十三条の二の取引又は行為») : Prop :=
  w.«第十四条の八_特定関係者の経営の状況を改善する上で必要かつ不可欠であると見込まれる» t = true

instance (w : «第十四条の八の事実») (t : Ref «第十三条の二の取引又は行為») :
    Decidable («第十四条の八第一項第三号_必要かつ不可欠であると見込まれる» w t) := by
  unfold «第十四条の八第一項第三号_必要かつ不可欠であると見込まれる»; infer_instance

/-- 第一項第三号: 当該銀行が、当該銀行の取引の通常の条件に照らして当該銀行に不利益を与える取引又は行為を経営
の状況の悪化した当該銀行の特定関係者との間で合理的な経営改善のための計画に基づき行う場合において、当該取引又は
行為を行うことが当該特定関係者の経営の状況を改善する上で必要かつ不可欠であると見込まれること。 -/
@[provision "14_8/1/3", term "当該銀行が、当該銀行の取引の通常の条件に照らして当該銀行に不利益を与える取引又は行為を経営の状況の悪化した当該銀行の特定関係者との間で合理的な経営改善のための計画に基づき行う場合において、当該取引又は行為を行うことが当該特定関係者の経営の状況を改善する上で必要かつ不可欠であると見込まれること"
    en "where the bank carries out a disadvantageous transaction or act with its financially deteriorated specified related party based on a reasonable improvement plan, and it is expected to be necessary and indispensable for that party's improvement"]
def «第十四条の八第一項第三号の理由» (w : «第十四条の八の事実») («銀行» : Ref «民法».«人»)
    (t : Ref «第十三条の二の取引又は行為») : Prop :=
  «第十四条の八_当該銀行に不利益を与える取引又は行為» w t ∧
  «第十四条の八_特定関係者との間で行う» w «銀行» t ∧
  «第十四条の八第一項第三号_経営の状況の悪化した» w t ∧
  «第十四条の八第一項第三号_合理的な経営改善のための計画に基づく» w t ∧
  «第十四条の八第一項第三号_必要かつ不可欠であると見込まれる» w t

instance (w : «第十四条の八の事実») (b : Ref «民法».«人») (t : Ref «第十三条の二の取引又は行為») :
    Decidable («第十四条の八第一項第三号の理由» w b t) := by
  unfold «第十四条の八第一項第三号の理由»; infer_instance

/-! ## 第一項第四号 金融庁長官があらかじめ定める場合 -/

/-- 第一項第四号: 金融庁長官が必要なものとしてあらかじめ定める場合（長官の定めに委ねられている。）。 -/
@[provision "14_8/1/4", term "金融庁長官が必要なものとしてあらかじめ定める場合に該当する"
    en "falls under a case specified in advance as necessary by the Commissioner of the Financial Services Agency" status "delegated"]
def «第十四条の八第一項第四号_金融庁長官があらかじめ定める場合» (w : «第十四条の八の事実»)
    (t : Ref «第十三条の二の取引又は行為») : Prop :=
  w.«第十四条の八_金融庁長官が必要なものとしてあらかじめ定める場合に該当する» t = true

instance (w : «第十四条の八の事実») (t : Ref «第十三条の二の取引又は行為») :
    Decidable («第十四条の八第一項第四号_金融庁長官があらかじめ定める場合» w t) := by
  unfold «第十四条の八第一項第四号_金融庁長官があらかじめ定める場合»; infer_instance

/-- 第一項第四号: 前三号に掲げるもののほか、当該銀行がその特定関係者との間で当該銀行の取引の通常の条件に照らして
当該銀行に不利益を与える取引又は行為を行うことについて、金融庁長官が必要なものとしてあらかじめ定める場合に該当
すること。 -/
@[provision "14_8/1/4", term "前三号に掲げるもののほか、当該銀行がその特定関係者との間で当該銀行の取引の通常の条件に照らして当該銀行に不利益を与える取引又は行為を行うことについて、金融庁長官が必要なものとしてあらかじめ定める場合に該当すること"
    en "besides the preceding three items, where the bank's carrying out a disadvantageous transaction or act with its specified related party falls under a case specified in advance as necessary by the Commissioner"]
def «第十四条の八第一項第四号の理由» (w : «第十四条の八の事実») («銀行» : Ref «民法».«人»)
    (t : Ref «第十三条の二の取引又は行為») : Prop :=
  «第十四条の八_当該銀行に不利益を与える取引又は行為» w t ∧
  «第十四条の八_特定関係者との間で行う» w «銀行» t ∧
  «第十四条の八第一項第四号_金融庁長官があらかじめ定める場合» w t

instance (w : «第十四条の八の事実») (b : Ref «民法».«人») (t : Ref «第十三条の二の取引又は行為») :
    Decidable («第十四条の八第一項第四号の理由» w b t) := by
  unfold «第十四条の八第一項第四号の理由»; infer_instance

/-! ## 第一項 -/

/-- 第一項: 法第十三条の二ただし書に規定する内閣府令で定めるやむを得ない理由は、第一号から第四号までに掲げる
理由とする。銀行が取引又は行為 t をすることにつき、そのいずれかがある。 -/
@[provision "14_8/1", term "法第十三条の二ただし書に規定する内閣府令で定めるやむを得ない理由" en "the unavoidable reasons specified by Cabinet Office Order under the proviso of Article 13-2 of the Act", defines «銀行法».«第十三条の二の内閣府令で定めるやむを得ない理由»]
def «第十四条の八_内閣府令で定めるやむを得ない理由» (w : «第十四条の八の事実») («銀行» : Ref «民法».«人»)
    (t : Ref «第十三条の二の取引又は行為») : Prop :=
  «第十四条の八第一項第一号の理由» w «銀行» t ∨ «第十四条の八第一項第二号の理由» w «銀行» t ∨
  «第十四条の八第一項第三号の理由» w «銀行» t ∨ «第十四条の八第一項第四号の理由» w «銀行» t

instance (w : «第十四条の八の事実») (b : Ref «民法».«人») (t : Ref «第十三条の二の取引又は行為») :
    Decidable («第十四条の八_内閣府令で定めるやむを得ない理由» w b t) := by
  unfold «第十四条の八_内閣府令で定めるやむを得ない理由»; infer_instance

/-! ## 第二項 -/

/-- 第二項柱書: 「特定取引等」とは、当該銀行が当該銀行を子会社とする銀行持株会社（他の銀行又は銀行持株会社の
子会社でないものに限る。）の子会社（当該銀行以外の銀行に限る。）との間で行う取引又は行為で、その条件が当該銀行
の取引の通常の条件に照らして当該銀行に不利益を与えるものをいう。 -/
@[provision "14_8/2", term "当該銀行が当該銀行を子会社とする銀行持株会社（他の銀行又は銀行持株会社の子会社でないものに限る。）の子会社（当該銀行以外の銀行に限る。）との間で行う取引又は行為で、その条件が当該銀行の取引の通常の条件に照らして当該銀行に不利益を与えるもの（以下この項において「特定取引等」という" en "transactions or acts the bank carries out with a subsidiary bank of the bank holding company of which it is a subsidiary, on terms disadvantageous to the bank (\"specified transactions\")"]
def «第十四条の八_特定取引等» (w : «第十四条の八の事実») («銀行» : Ref «民法».«人»)
    (t : Ref «第十三条の二の取引又は行為») : Prop :=
  «銀行法».«銀行» w.«to銀行の事実» «銀行» ∧
  «第十三条の二ただし書の銀行持株会社の子会社である銀行» w.«to持株会社の事実» «銀行»
    (w.«第十三条の二_取引又は行為の相手方» t) ∧
  «第十四条の八_当該銀行に不利益を与える取引又は行為» w t

instance (w : «第十四条の八の事実») (b : Ref «民法».«人») (t : Ref «第十三条の二の取引又は行為») :
    Decidable («第十四条の八_特定取引等» w b t) := by
  unfold «第十四条の八_特定取引等»; infer_instance

/-- 第二項第一号: 当該銀行が特定取引等を行うことが当該銀行の経営の健全性を損なうおそれがない（判断を要する。）。 -/
@[provision "14_8/2/1", term "当該銀行が特定取引等を行うことが当該銀行の経営の健全性を損なうおそれがないこと"
    en "the bank carrying out the specified transactions is not likely to impair the soundness of its management" status "open"]
def «第十四条の八第二項第一号の要件» (w : «第十四条の八の事実») (t : Ref «第十三条の二の取引又は行為») : Prop :=
  w.«第十四条の八_特定取引等を行うことが経営の健全性を損なうおそれがない» t = true

instance (w : «第十四条の八の事実») (t : Ref «第十三条の二の取引又は行為») :
    Decidable («第十四条の八第二項第一号の要件» w t) := by
  unfold «第十四条の八第二項第一号の要件»; infer_instance

/-- 第二項第二号: 当該銀行が特定取引等の条件を明確に定めている（判断を要する。）。 -/
@[provision "14_8/2/2", term "当該銀行が特定取引等の条件を明確に定めていること"
    en "the bank has clearly specified the terms of the specified transactions" status "open"]
def «第十四条の八第二項第二号の要件» (w : «第十四条の八の事実») (t : Ref «第十三条の二の取引又は行為») : Prop :=
  w.«第十四条の八_特定取引等の条件を明確に定めている» t = true

instance (w : «第十四条の八の事実») (t : Ref «第十三条の二の取引又は行為») :
    Decidable («第十四条の八第二項第二号の要件» w t) := by
  unfold «第十四条の八第二項第二号の要件»; infer_instance

/-- 第二項: 法第十三条の二ただし書に規定する内閣府令で定める要件は、当該銀行が行う特定取引等に関し、第一号及び
第二号に掲げる要件の全てに該当することとする。 -/
@[provision "14_8/2", term "法第十三条の二ただし書に規定する内閣府令で定める要件は、当該銀行が当該銀行を子会社とする銀行持株会社（他の銀行又は銀行持株会社の子会社でないものに限る。）の子会社（当該銀行以外の銀行に限る。）との間で行う取引又は行為で、その条件が当該銀行の取引の通常の条件に照らして当該銀行に不利益を与えるもの（以下この項において「特定取引等」という。）に関し、次に掲げる要件の全てに該当することとする" en "the requirements specified by Cabinet Office Order under the proviso of Article 13-2 of the Act are that all the following requirements are met with respect to the specified transactions", defines «銀行法».«第十三条の二の内閣府令で定める要件»]
def «第十四条の八_内閣府令で定める要件» (w : «第十四条の八の事実») («銀行» : Ref «民法».«人»)
    (t : Ref «第十三条の二の取引又は行為») : Prop :=
  «第十四条の八_特定取引等» w «銀行» t ∧
  «第十四条の八第二項第一号の要件» w t ∧
  «第十四条の八第二項第二号の要件» w t

instance (w : «第十四条の八の事実») (b : Ref «民法».«人») (t : Ref «第十三条の二の取引又は行為») :
    Decidable («第十四条の八_内閣府令で定める要件» w b t) := by
  unfold «第十四条の八_内閣府令で定める要件»; infer_instance

/-! ## 法第十三条の二への適用 -/

/-- 第一項・第二項: 法第十三条の二ただし書に規定する内閣府令で定めるやむを得ない理由は本条第一項各号に掲げる理由と
し、内閣府令で定める要件は第二項の要件とする（同条の事実のうち、ただし書の二つの入力（委任事項）を、その取引をする
銀行についての本条の判断で置き換える。）。その状況で法第十三条の二第一項の禁止に違反する。 -/
@[provision "14_8/1", term "法第十三条の二ただし書に規定する内閣府令で定めるやむを得ない理由は、次に掲げる理由とする"
    en "the unavoidable reasons specified by Cabinet Office Order under the proviso of Article 13-2 of the Act are the following"]
def «第十四条の八を適用した法第十三条の二第一項に違反する» (w : «第十四条の八の事実») («銀行» : Ref «民法».«人»)
    (t : Ref «第十三条の二の取引又は行為») : Prop :=
  «第十三条の二第一項に違反する»
    { w.«to第十三条の二の取引又は行為の事実» with
      «第十三条の二の内閣府令で定めるやむを得ない理由がある» := fun t =>
        decide («第十四条の八_内閣府令で定めるやむを得ない理由» w (w.«第十三条の二_取引又は行為をする者» t) t)
      «第十三条の二の経営の健全性を損なうおそれがないことその他の要件を満たす» := fun t =>
        decide («第十四条の八_内閣府令で定める要件» w (w.«第十三条の二_取引又は行為をする者» t) t) } «銀行» t

instance (w : «第十四条の八の事実») (b : Ref «民法».«人») (t : Ref «第十三条の二の取引又は行為») :
    Decidable («第十四条の八を適用した法第十三条の二第一項に違反する» w b t) := by
  unfold «第十四条の八を適用した法第十三条の二第一項に違反する»; infer_instance

end «銀行法施行規則»
