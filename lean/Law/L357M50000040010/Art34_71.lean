import Horei
import Law.L129AC0000000089.Persons
import Law.L129AC0000000089.Officers
import Law.L356AC0000000059.Art2
import Law.L356AC0000000059.Art52_67
import Law.L356AC0000000059.Art64
import Law.L357M50000040010.Art34_72

/-! # 銀行法施行規則 第三十四条の七十一（実質的支配者等）

法第五十二条の六十七第四項第三号の「指定紛争解決機関の株式の所有、指定紛争解決機関に対する融資
その他の事由を通じて指定紛争解決機関の事業を実質的に支配し、又はその事業に重要な影響を与える関係に
あるものとして内閣府令で定める者」（実質的支配者等）を定める。第一項と第一号〜第十号をすべて符号化する。

読み方（関係による符号化。`Horei.Relation`）:

* 指定紛争解決機関も特定の者もその他の者もすべて人（`Ref «民法».«人»`）である。本条の状況
  `«第三十四条の七十一の事実»` は次条（第三十四条の七十二）の状況 `«第三十四条の七十二の事実»`（議決権の保有、
  指定、親族関係、緊密な関係、契約、融資、推測される事実）を拡張し、本条に固有の事実は第一項柱書の「支配すること
  及び重要な影響を与えることができないことが明らか」（特定の者と指定紛争解決機関の間の事実）だけである。参照符号化の
  番号による参照（`«第三十四条の七十一の関係者»`・`«実質的支配者等の判定に関係する者»`、`«特定の者を加えた一覧»`、
  `«指定紛争解決機関の記録»`）はなくなつた。
* 第一号・第五号〜第八号は、次条の各号の関係（支配する側を引数に取る `«第一号に掲げる者»` など）を、特定の者を
  支配する側、指定紛争解決機関を支配される側に置いて呼ぶ。三分の一以上の比較、第一号括弧書、第七号括弧書の扱いは
  次条と同じである。
* 第二号は「役員又は役員であつた者」で、次条第二号（使用人を含む。）と範囲が異なるので本条で定める。役員は次条と
  同じく通常の意味の役員（`«民法».«通常の意味の役員又は役員であつた者»`。役員であつた者は地位を退いた日による。）。
  参照符号化の「役員であつた者の番号」の一覧はなくなつた。
* 第三号は次条の `«第三号に掲げる者»`（令第一条の三親等以内の親族関係。配偶者を含む。参照符号化は親等だけを問うていた
  ので、配偶者を含めたのは読み誤りの修正）を指定紛争解決機関について呼ぶ。第四号の「前二号に掲げる者」は本条の
  第二号・第三号に掲げる者とし、代表者は次条の `«代表者»` による。
* 第九号は、前各号に掲げる者 `y`（この状況の人から探す。）に対して特定の者が第一号・第五号〜第八号の関係（`y` を
  指定紛争解決機関の位置に置いたもの）を有する場合、第十号は、第一号〜第八号に掲げる者 `y` が特定の者に対して次条
  第一号・第五号〜第八号の関係を有する場合とする。いずれも「前各号に掲げる者」「第一号から第八号までに掲げる者」は
  第一項柱書の「明らかでないと認められる」の判断を経る前の各号該当者とする。
* 判断を要する事項は `status "open"` の入力とする（次条の緊密な関係・推測される事実は次条の定義による。）。
* 本条の `«実質的支配者等»` は法第五十二条の六十七の委任事項 `«銀行法».«実質的支配者等»`（者、指定紛争解決機関）に
  答える（`defines`）。参照符号化の `«実質的支配者等の入力が本条に適合する»` は不要になつた。
-/

-- lint: allow party 34_71/1 「内閣府令で定める者」は本項が法第五十二条の六十七第四項第三号（実質的支配者等）について定める者そのもの（defines で同項に答える。）であり、第五十二条の二の外国銀行グループに属する内閣府令で定める者の定義ではない。
-- lint: allow party 34_71/1/5 第五号の「役員若しくは使用人」は特定の者（任意の者）の役員・使用人を述べる普通の語であり、次条第五号（«第五号に掲げる者»、通常の意味の役員）で判断する。令第十六条の八の二の «第十六条の八の二_使用人» は電子決済等取扱業者の使用人の定義で、ここには当たらない。
-- lint: allow party 34_71/1/9 「前各号に掲げる者」は本条第一号〜第八号に掲げる者であり、«第三十四条の七十一第一号から第八号までに掲げる者» を呼んでいる。次条の «第一号から第八号までに掲げる者» は次条の各号に掲げる者で別。

open Horei «銀行法»

namespace «銀行法施行規則»

instrument "357M50000040010" "357M50000040010_20260930_508M60000002086" "府省令" "銀行法施行規則"

/-! ## 事実 -/

/-- 第一項・第一号〜第十号の判断に必要な事実（次条の事実に、第一項柱書の判断を加えたもの）。 -/
@[provision "34_71/1", situation]
structure «第三十四条の七十一の事実» extends «第三十四条の七十二の事実» where
  /-- 第一項柱書: 事業上の関係に照らしてその者が指定紛争解決機関の事業の方針の決定を支配すること及びその事業に
  重要な影響を与えることができないことが明らかであると認められるか（判断を要する）。 -/
  «第三十四条の七十一_支配すること及び重要な影響を与えることができないことが明らか» :
    («指定紛争解決機関» «者» : Ref «民法».«人») → Bool
attribute [provision "34_71/1", term "事業上の関係に照らして指定紛争解決機関の事業の方針の決定を支配すること及びその事業に重要な影響を与えることができないことが明らか" en "evidently unable, in light of business relationships, to control business policy decisions and to significantly influence the business"] «銀行法施行規則».«第三十四条の七十一の事実».«第三十四条の七十一_支配すること及び重要な影響を与えることができないことが明らか»

/-! ## 判断を要する事項 -/

/-- 第一項柱書: 事業上の関係に照らしてその者が指定紛争解決機関の事業の方針の決定を支配すること及びその事業に
重要な影響を与えることができないことが明らかであると認められる。 -/
@[provision "34_71/1", term "事業上の関係に照らして指定紛争解決機関の事業の方針の決定を支配すること及びその事業に重要な影響を与えることができないことが明らか" en "evidently unable to control business policy decisions or significantly influence the business" status "open"]
def «支配すること及び重要な影響を与えることができないことが明らか» (w : «第三十四条の七十一の事実»)
    («指定紛争解決機関» «者» : Ref «民法».«人») : Prop :=
  w.«第三十四条の七十一_支配すること及び重要な影響を与えることができないことが明らか» «指定紛争解決機関» «者» = true

instance (w : «第三十四条の七十一の事実») (b x : Ref «民法».«人») :
    Decidable («支配すること及び重要な影響を与えることができないことが明らか» w b x) := by
  unfold «支配すること及び重要な影響を与えることができないことが明らか»; infer_instance

/-! ## 各号 -/

/-- 第一号: 特定の者が自己の計算において所有している議決権と、当該特定の者と緊密な関係があることにより当該特定の者の
意思と同一の内容の議決権を行使すると認められる者及び同意している者が所有している議決権とを合わせて、指定紛争解決機関の
議決権の三分の一以上を占めている場合（当該特定の者が自己の計算において議決権を所有していない場合を含む。）における
当該特定の者。 -/
@[provision "34_71/1/1", term "特定の者が自己の計算において所有している議決権と当該特定の者と出資、人事、資金、技術、取引等において緊密な関係があることにより当該特定の者の意思と同一の内容の議決権を行使すると認められる者及び当該特定の者の意思と同一の内容の議決権を行使することに同意している者が所有している議決権とを合わせて、指定紛争解決機関の議決権の三分の一以上を占めている場合（当該特定の者が自己の計算において議決権を所有していない場合を含む。）における当該特定の者"
    en "the specified person, where the voting rights it holds on its own account together with those held by persons closely related to it who are recognized as exercising, or who have agreed to exercise, voting rights in line with its intention account for one third or more of the voting rights of the designated dispute resolution organization (including where it holds no voting rights on its own account)"]
def «第三十四条の七十一第一号に掲げる者» (w : «第三十四条の七十一の事実») («指定紛争解決機関» «特定の者» : Ref «民法».«人») :
    Prop :=
  «銀行法».«指定紛争解決機関» w.«to紛争解決等業務の事実» «指定紛争解決機関» ∧
    «第一号に掲げる者» w.«to第三十四条の七十二の事実» «特定の者» «指定紛争解決機関»

instance (w : «第三十四条の七十一の事実») (b x : Ref «民法».«人») :
    Decidable («第三十四条の七十一第一号に掲げる者» w b x) := by
  unfold «第三十四条の七十一第一号に掲げる者»; infer_instance

/-- 第二号の関係: その者が指定紛争解決機関の役員又は役員であつた者である（通常の意味の役員）。 -/
@[provision "34_71/1/2", term "役員又は役員であつた者" en "officer or former officer"]
def «第三十四条の七十一第二号の関係» (w : «第三十四条の七十一の事実») («指定紛争解決機関» «者» : Ref «民法».«人») :
    Prop :=
  «民法».«通常の意味の役員又は役員であつた者» w.«to人の事実» «指定紛争解決機関» «者»

instance (w : «第三十四条の七十一の事実») (b x : Ref «民法».«人») :
    Decidable («第三十四条の七十一第二号の関係» w b x) := by
  unfold «第三十四条の七十一第二号の関係»; infer_instance

/-- 第二号: 指定紛争解決機関の役員又は役員であつた者。 -/
@[provision "34_71/1/2", term "指定紛争解決機関の役員又は役員であつた者"
    en "an officer or former officer of the designated dispute resolution organization"]
def «第三十四条の七十一第二号に掲げる者» (w : «第三十四条の七十一の事実») («指定紛争解決機関» «者» : Ref «民法».«人») :
    Prop :=
  «銀行法».«指定紛争解決機関» w.«to紛争解決等業務の事実» «指定紛争解決機関» ∧
    «第三十四条の七十一第二号の関係» w «指定紛争解決機関» «者»

instance (w : «第三十四条の七十一の事実») (b x : Ref «民法».«人») :
    Decidable («第三十四条の七十一第二号に掲げる者» w b x) := by
  unfold «第三十四条の七十一第二号に掲げる者»; infer_instance

/-- 第三号: 指定紛争解決機関の役員の三親等以内の親族（次条の第三号の関係を指定紛争解決機関について呼ぶ。）。 -/
@[provision "34_71/1/3", term "指定紛争解決機関の役員の三親等以内の親族"
    en "a relative within the third degree of kinship of an officer of the designated dispute resolution organization"]
def «第三十四条の七十一第三号に掲げる者» (w : «第三十四条の七十一の事実») («指定紛争解決機関» «者» : Ref «民法».«人») :
    Prop :=
  «銀行法».«指定紛争解決機関» w.«to紛争解決等業務の事実» «指定紛争解決機関» ∧
    «第三号に掲げる者» w.«to第三十四条の七十二の事実» «指定紛争解決機関» «者»

instance (w : «第三十四条の七十一の事実») (b x : Ref «民法».«人») :
    Decidable («第三十四条の七十一第三号に掲げる者» w b x) := by
  unfold «第三十四条の七十一第三号に掲げる者»; infer_instance

/-- 第四号: 前二号に掲げる者（この状況の人から探す。）を代表者（法人でない団体で代表者又は管理人の定めのあるものの
代表者又は管理人を含む。）とする者。 -/
@[provision "34_71/1/4", term "前二号に掲げる者を代表者（法人でない団体で代表者又は管理人の定めのあるものの代表者又は管理人を含む。次条第四号において同じ。）とする者"
    en "a person whose representative (including the representative or administrator of an unincorporated association with a designated representative or administrator; the same applies in item 4 of the following Article) is a person listed in the preceding two items"]
def «第三十四条の七十一第四号に掲げる者» (w : «第三十四条の七十一の事実») («指定紛争解決機関» «者» : Ref «民法».«人») :
    Prop :=
  «銀行法».«指定紛争解決機関» w.«to紛争解決等業務の事実» «指定紛争解決機関» ∧
  ∃ r ∈ w.«この状況の人», «代表者» w.«to第三十四条の七十二の事実» «者» r ∧
    («第三十四条の七十一第二号の関係» w «指定紛争解決機関» r ∨
      «第三号に掲げる者» w.«to第三十四条の七十二の事実» «指定紛争解決機関» r)

instance (w : «第三十四条の七十一の事実») (b x : Ref «民法».«人») :
    Decidable («第三十四条の七十一第四号に掲げる者» w b x) := by
  unfold «第三十四条の七十一第四号に掲げる者»; infer_instance

/-- 第五号: 指定紛争解決機関の役員の三分の一以上が特定の者の役員若しくは使用人である者又は役員若しくは使用人で
あつた者である場合における当該特定の者。 -/
@[provision "34_71/1/5", term "指定紛争解決機関の役員の三分の一以上が役員若しくは使用人である者又は役員若しくは使用人であつた者"
    en "a person of whom one third or more of the officers of the designated dispute resolution organization are, or were, officers or employees"]
def «第三十四条の七十一第五号に掲げる者» (w : «第三十四条の七十一の事実») («指定紛争解決機関» «特定の者» : Ref «民法».«人») :
    Prop :=
  «銀行法».«指定紛争解決機関» w.«to紛争解決等業務の事実» «指定紛争解決機関» ∧
    «第五号に掲げる者» w.«to第三十四条の七十二の事実» «特定の者» «指定紛争解決機関»

instance (w : «第三十四条の七十一の事実») (b x : Ref «民法».«人») :
    Decidable («第三十四条の七十一第五号に掲げる者» w b x) := by
  unfold «第三十四条の七十一第五号に掲げる者»; infer_instance

/-- 第六号: 指定紛争解決機関との間で指定紛争解決機関の事業の方針の決定を支配する契約を締結している者。 -/
@[provision "34_71/1/6", term "指定紛争解決機関との間で指定紛争解決機関の事業の方針の決定を支配する契約を締結している者"
    en "a person who has concluded with the designated dispute resolution organization a contract controlling decisions on its business policy"]
def «第三十四条の七十一第六号に掲げる者» (w : «第三十四条の七十一の事実») («指定紛争解決機関» «者» : Ref «民法».«人») :
    Prop :=
  «銀行法».«指定紛争解決機関» w.«to紛争解決等業務の事実» «指定紛争解決機関» ∧
    «第六号に掲げる者» w.«to第三十四条の七十二の事実» «者» «指定紛争解決機関»

instance (w : «第三十四条の七十一の事実») (b x : Ref «民法».«人») :
    Decidable («第三十四条の七十一第六号に掲げる者» w b x) := by
  unfold «第三十四条の七十一第六号に掲げる者»; infer_instance

/-- 第七号: 指定紛争解決機関の資金調達額（貸借対照表の負債の部に計上されているものに限る。）の総額の三分の一以上に
ついて特定の者が融資（債務の保証及び担保の提供を含む。）を行つている場合（当該特定の者と緊密な関係のある者が行う
融資の額を合わせて資金調達額の総額の三分の一以上となる場合を含む。）における当該特定の者。 -/
@[provision "34_71/1/7", term "指定紛争解決機関の資金調達額（貸借対照表の負債の部に計上されているものに限る。以下この号及び次条第七号において同じ。）の総額の三分の一以上について特定の者が融資（債務の保証及び担保の提供を含む。以下この号及び同条第七号において同じ。）を行つている場合（当該特定の者と出資、人事、資金、技術、取引等において緊密な関係のある者が行う融資の額を合わせて資金調達額の総額の三分の一以上となる場合を含む。）における当該特定の者"
    en "the specified person, where it provides loans (including guarantees and collateral) for one third or more of the total funds raised by the designated dispute resolution organization (limited to those recorded as liabilities on the balance sheet), including where loans by persons closely related to it bring the total to one third or more"]
def «第三十四条の七十一第七号に掲げる者» (w : «第三十四条の七十一の事実») («指定紛争解決機関» «特定の者» : Ref «民法».«人») :
    Prop :=
  «銀行法».«指定紛争解決機関» w.«to紛争解決等業務の事実» «指定紛争解決機関» ∧
    «第七号に掲げる者» w.«to第三十四条の七十二の事実» «特定の者» «指定紛争解決機関»

instance (w : «第三十四条の七十一の事実») (b x : Ref «民法».«人») :
    Decidable («第三十四条の七十一第七号に掲げる者» w b x) := by
  unfold «第三十四条の七十一第七号に掲げる者»; infer_instance

/-- 第八号: 前各号に掲げる者のほか、指定紛争解決機関の事業の方針の決定を支配していることが推測される事実が存在する者。 -/
@[provision "34_71/1/8", term "前各号に掲げる者のほか、指定紛争解決機関の事業の方針の決定を支配していることが推測される事実が存在する者"
    en "beyond the persons listed in the preceding items, a person for whom facts exist from which control over decisions on the business policy of the designated dispute resolution organization is presumed"]
def «第三十四条の七十一第八号に掲げる者» (w : «第三十四条の七十一の事実») («指定紛争解決機関» «者» : Ref «民法».«人») :
    Prop :=
  «銀行法».«指定紛争解決機関» w.«to紛争解決等業務の事実» «指定紛争解決機関» ∧
    «第八号に掲げる者» w.«to第三十四条の七十二の事実» «者» «指定紛争解決機関»

instance (w : «第三十四条の七十一の事実») (b x : Ref «民法».«人») :
    Decidable («第三十四条の七十一第八号に掲げる者» w b x) := by
  unfold «第三十四条の七十一第八号に掲げる者»; infer_instance

/-- 第一号から第八号までに掲げる者のいずれかである。 -/
@[provision "34_71/1/10", term "第一号から第八号までに掲げる者" en "a person listed in items 1 to 8"]
def «第三十四条の七十一第一号から第八号までに掲げる者» (w : «第三十四条の七十一の事実»)
    («指定紛争解決機関» «者» : Ref «民法».«人») : Prop :=
  «第三十四条の七十一第一号に掲げる者» w «指定紛争解決機関» «者» ∨
  «第三十四条の七十一第二号に掲げる者» w «指定紛争解決機関» «者» ∨
  «第三十四条の七十一第三号に掲げる者» w «指定紛争解決機関» «者» ∨
  «第三十四条の七十一第四号に掲げる者» w «指定紛争解決機関» «者» ∨
  «第三十四条の七十一第五号に掲げる者» w «指定紛争解決機関» «者» ∨
  «第三十四条の七十一第六号に掲げる者» w «指定紛争解決機関» «者» ∨
  «第三十四条の七十一第七号に掲げる者» w «指定紛争解決機関» «者» ∨
  «第三十四条の七十一第八号に掲げる者» w «指定紛争解決機関» «者»

instance (w : «第三十四条の七十一の事実») (b x : Ref «民法».«人») :
    Decidable («第三十四条の七十一第一号から第八号までに掲げる者» w b x) := by
  unfold «第三十四条の七十一第一号から第八号までに掲げる者»; infer_instance

/-- 第九号: 特定の者が前各号に掲げる者（この状況の人から探す。）に対して、前各号（第二号から第四号までを除く。）に
規定する前各号に掲げる者の指定紛争解決機関に対する関係と同様の関係（第一号・第五号〜第八号の関係で、前各号に掲げる者を
指定紛争解決機関の位置に置いたもの）を有する場合における当該特定の者。 -/
@[provision "34_71/1/9", term "特定の者が前各号に掲げる者に対して、前各号（第二号から第四号までを除く。以下この号において同じ。）に規定する前各号に掲げる者の指定紛争解決機関に対する関係と同様の関係を有する場合における当該特定の者"
    en "the specified person, where it has toward a person listed in the preceding items a relationship similar to that of a person listed in the preceding items (excluding items 2 to 4) toward the designated dispute resolution organization"]
def «第三十四条の七十一第九号に掲げる者» (w : «第三十四条の七十一の事実») («指定紛争解決機関» «特定の者» : Ref «民法».«人») :
    Prop :=
  «銀行法».«指定紛争解決機関» w.«to紛争解決等業務の事実» «指定紛争解決機関» ∧
  ∃ y ∈ w.«この状況の人», «第三十四条の七十一第一号から第八号までに掲げる者» w «指定紛争解決機関» y ∧
    («第一号に掲げる者» w.«to第三十四条の七十二の事実» «特定の者» y ∨
      «第五号に掲げる者» w.«to第三十四条の七十二の事実» «特定の者» y ∨
      «第六号に掲げる者» w.«to第三十四条の七十二の事実» «特定の者» y ∨
      «第七号に掲げる者» w.«to第三十四条の七十二の事実» «特定の者» y ∨
      «第八号に掲げる者» w.«to第三十四条の七十二の事実» «特定の者» y)

instance (w : «第三十四条の七十一の事実») (b x : Ref «民法».«人») :
    Decidable («第三十四条の七十一第九号に掲げる者» w b x) := by
  unfold «第三十四条の七十一第九号に掲げる者»; infer_instance

/-- 第十号: 第一号から第八号までに掲げる者（この状況の人から探す。）が特定の者に対して、次条第一号又は第五号から第八号
までに規定する指定紛争解決機関の同条第一号又は第五号から第八号までに掲げる者に対する関係と同様の関係（第一号から
第八号までに掲げる者を指定紛争解決機関の位置に置いたもの）を有する場合における当該特定の者。 -/
@[provision "34_71/1/10", term "第一号から第八号までに掲げる者が特定の者に対して、次条第一号又は第五号から第八号までに規定する指定紛争解決機関の同条第一号又は第五号から第八号までに掲げる者に対する関係と同様の関係を有する場合における当該特定の者"
    en "the specified person, where a person listed in items 1 to 8 has toward it a relationship similar to that of the designated dispute resolution organization toward a person listed in item 1 or items 5 to 8 of the following Article"]
def «第三十四条の七十一第十号に掲げる者» (w : «第三十四条の七十一の事実») («指定紛争解決機関» «特定の者» : Ref «民法».«人») :
    Prop :=
  «銀行法».«指定紛争解決機関» w.«to紛争解決等業務の事実» «指定紛争解決機関» ∧
  ∃ y ∈ w.«この状況の人», «第三十四条の七十一第一号から第八号までに掲げる者» w «指定紛争解決機関» y ∧
    («第一号に掲げる者» w.«to第三十四条の七十二の事実» y «特定の者» ∨
      «第五号に掲げる者» w.«to第三十四条の七十二の事実» y «特定の者» ∨
      «第六号に掲げる者» w.«to第三十四条の七十二の事実» y «特定の者» ∨
      «第七号に掲げる者» w.«to第三十四条の七十二の事実» y «特定の者» ∨
      «第八号に掲げる者» w.«to第三十四条の七十二の事実» y «特定の者»)

instance (w : «第三十四条の七十一の事実») (b x : Ref «民法».«人») :
    Decidable («第三十四条の七十一第十号に掲げる者» w b x) := by
  unfold «第三十四条の七十一第十号に掲げる者»; infer_instance

/-! ## 第一項 -/

/-- 第一項: 指定紛争解決機関の実質的支配者等（法第五十二条の六十七第四項第三号）は、第一号から第十号までに掲げる者で
あつて、事業上の関係に照らして指定紛争解決機関の事業の方針の決定を支配すること及びその事業に重要な影響を与えることが
できないことが明らかでないと認められる者とする（引数の順は法第五十二条の六十七の `«実質的支配者等»` と同じく、者、
指定紛争解決機関）。 -/
@[provision "34_71/1", term "法第五十二条の六十七第四項第三号に規定する指定紛争解決機関の株式の所有、指定紛争解決機関に対する融資その他の事由を通じて指定紛争解決機関の事業を実質的に支配し、又はその事業に重要な影響を与える関係にあるものとして内閣府令で定める者は、次に掲げる者であつて、事業上の関係に照らして指定紛争解決機関の事業の方針の決定を支配すること及びその事業に重要な影響を与えることができないことが明らかでないと認められる者とする" en "the persons specified by Cabinet Office Order under Article 52-67, paragraph 4, item 3 of the Act as having a relationship of substantially controlling, or significantly influencing, the business of the designated dispute resolution organization through ownership of its shares, loans to it or other causes are the following persons who are not recognized as evidently unable, in light of their business relationships, to control decisions on its business policy and to significantly influence its business", defines «銀行法».«実質的支配者等»]
def «実質的支配者等» (w : «第三十四条の七十一の事実») («者» «指定紛争解決機関» : Ref «民法».«人») : Prop :=
  «者» ≠ «指定紛争解決機関» ∧
  unless' («第三十四条の七十一第一号から第八号までに掲げる者» w «指定紛争解決機関» «者» ∨
      «第三十四条の七十一第九号に掲げる者» w «指定紛争解決機関» «者» ∨
      «第三十四条の七十一第十号に掲げる者» w «指定紛争解決機関» «者»)
    («支配すること及び重要な影響を与えることができないことが明らか» w «指定紛争解決機関» «者»)

instance (w : «第三十四条の七十一の事実») (x b : Ref «民法».«人») : Decidable («実質的支配者等» w x b) := by
  unfold «実質的支配者等»; infer_instance

end «銀行法施行規則»
