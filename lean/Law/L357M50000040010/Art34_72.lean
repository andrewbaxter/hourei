import Horei
import Law.L129AC0000000089.Persons
import Law.L129AC0000000089.Officers
import Law.L356AC0000000059.Art2
import Law.L356AC0000000059.Art52_67
import Law.L356AC0000000059.Art64
import Law.L357CO0000000040.Art1

/-! # 銀行法施行規則 第三十四条の七十二（子会社等）

法第五十二条の六十七第四項第三号の「指定紛争解決機関が株式の所有その他の事由を通じてその事業を
実質的に支配する関係にあるものとして内閣府令で定める者」（子会社等）を定める。第一項と第一号〜
第九号をすべて符号化する。

読み方（関係による符号化。`Horei.Relation`）:

* 指定紛争解決機関もその他の者もすべて人（`Ref «民法».«人»`）である。本条の状況
  `«第三十四条の七十二の事実»` は銀行法第二条の議決権の保有（`«子会社の事実»`）と指定（`«紛争解決等業務の事実»`）、
  令第一条の親族関係（`«第一条_親族関係の事実»`）を拡張し、本条が問う事実を支配する側とその他の者の間の事実
  （緊密な関係、同意、支配する契約、融資の額、推測される事実）、特定の者の事実（資金調達額の総額）、指定紛争解決
  機関と各号に掲げる者の間の事実（支配することができないことが明らか）として置く。参照符号化の番号による参照
  （`«第三十四条の七十二の関係者»`・`«子会社等の判定に関係する者»`）と議決権・融資・親族関係の記録はなくなつた。
  指定紛争解決機関であるかは法第二条第二十四項の `«指定紛争解決機関»` で判定する。
* 「法人等」（他の法人又は法人でない団体で代表者又は管理人の定めのあるもの）は、同じ文言の法第六十四条第一項の
  `«法人等»`（法人又は法人でない社団若しくは財団。後者は代表者又は管理人の定めのあるものに限られる。）を用いる。
* 第一号の議決権は銀行法第二条の議決権の保有による。「自己の計算において所有している」議決権は保有の態様が
  `«通常の保有»` のもの、他の者が所有している議決権は同条の算入の規定による合計（`«保有する議決権の数の合計»`）
  とし、議決権の三分の一以上は法人等の `«総株主等の議決権»` に対して判断する。緊密な関係があることにより同一の
  内容の議決権を行使すると認められる者・同意している者、第七号括弧書の緊密な関係のある者は、この状況の人から探す。
* 第二号の役員は通常の意味の役員（`«民法».«通常の意味の役員»`）、使用人は共通の事実 `«法人の職員である»`、
  「これらであつた者」は地位を退いた日・職員の職を退いた日による。第五号の他の法人等の「役員である者」も通常の
  意味の役員とし、この状況の人から数える。
* 第三号の親族関係は令第一条の `«第一条_三親等以内の親族関係»` による。参照符号化は親等だけを問うていたが、民法上
  配偶者も親族（親等はない。）であるので、配偶者を含めた（参照符号化の読み誤りの修正）。
* 第四号の代表者は、法人でない社団又は財団にあつては共通の地位 `«代表者又は管理人»`、その他の者にあつては本条の
  事実「その者を代表する者である」による（代表者の共通の事実はまだない。）。
* 第九号は、第一号〜第八号に掲げる者 `y`（この状況の人から探す。）が、第一号及び第五号〜第八号に規定する関係
  （指定紛争解決機関の位置に `y` を置いたもの）を特定の者に対して有する場合とする。そのため各号に掲げる者は支配する側を
  引数に取る定義（`«第一号に掲げる者»` など）として置き、指定紛争解決機関であることは第一項の `«子会社等»` で問う。
  第九号の「前各号に掲げる者」は第一項柱書の「明らかでないと認められる」の判断を経る前の各号該当者とする。
* 第一号・第五号・第七号の「三分の一以上」は自然数で `総数 ≤ 3 * 合計` と比較する。議決権（役員、融資）が一つも
  なければ「占めている」（「融資を行つている」）とはいえないので、合計が正であることも求める。第一号は括弧書により
  指定紛争解決機関自身が議決権を所有していなくてもよいが、第七号は指定紛争解決機関自身が融資を行つていることを要する。
* 判断を要する事項（「緊密な関係がある」「議決権を行使すると認められる」「推測される事実が存在する」
  「支配することができないことが明らかである」）は `status "open"` の入力とする。
* 本条の `«子会社等»` は法第五十二条の六十七の委任事項 `«銀行法».«子会社等»`（者、指定紛争解決機関）に答える
  （`defines`）。参照符号化の `«子会社等の入力が本条に適合する»` は不要になつた。
-/

-- lint: allow party 34_72/1 「内閣府令で定める者」は本項が法第五十二条の六十七第四項第三号（子会社等）について定める者そのもの（defines で同項に答える。）であり、第五十二条の二の外国銀行グループに属する内閣府令で定める者の定義ではない。

open Horei «銀行法»

namespace «銀行法施行規則»

instrument "357M50000040010" "357M50000040010_20260930_508M60000002086" "府省令" "銀行法施行規則"

/-! ## 事実 -/

/-- 第一項・第一号〜第九号の判断に必要な、支配する側とその他の者についての事実（銀行法第二条の議決権の保有と指定、
令第一条の親族関係に加えて問うもの）。 -/
@[provision "34_72/1", situation]
structure «第三十四条の七十二の事実» extends «子会社の事実», «紛争解決等業務の事実»,
    «銀行法施行令».«第一条_親族関係の事実» where
  /-- 第一号・第七号: その者が支配する側（指定紛争解決機関など）と出資、人事、資金、技術、取引等において緊密な関係が
  あるか（判断を要する）。 -/
  «第三十四条の七十二_緊密な関係がある» : («支配する側» «者» : Ref «民法».«人») → Bool
  /-- 第一号: その者が、その緊密な関係があることにより支配する側の意思と同一の内容の議決権を行使すると認められるか
  （判断を要する）。 -/
  «第三十四条の七十二_意思と同一の内容の議決権を行使すると認められる» : («支配する側» «者» : Ref «民法».«人») → Bool
  /-- 第一号: その者が支配する側の意思と同一の内容の議決権を行使することに同意しているか。 -/
  «第三十四条の七十二_意思と同一の内容の議決権を行使することに同意している» : («支配する側» «者» : Ref «民法».«人») → Bool
  /-- 第四号: その者（第二引数）がその者（第一引数。法人でない社団又は財団を除く。）を代表する者であるか。 -/
  «第三十四条の七十二_代表する者である» : («代表される者» «者» : Ref «民法».«人») → Bool
  /-- 第六号: 支配する側が特定の者との間に当該特定の者の事業の方針の決定を支配する契約を締結しているか。 -/
  «第三十四条の七十二_事業の方針の決定を支配する契約を締結している» :
    («支配する側» «特定の者» : Ref «民法».«人») → Bool
  /-- 第七号: 特定の者の資金調達額の総額（円）。 -/
  «第三十四条の七十二_資金調達額の総額» : («特定の者» : Ref «民法».«人») → Nat
  /-- 第七号: その者が特定の者に対して行つている融資の額（円）。 -/
  «第三十四条の七十二_融資の額» : («融資をする者» «特定の者» : Ref «民法».«人») → Nat
  /-- 第八号: 支配する側が特定の者の事業の方針の決定を支配していることが推測される事実が存在するか（判断を要する）。 -/
  «第三十四条の七十二_支配が推測される事実が存在する» : («支配する側» «特定の者» : Ref «民法».«人») → Bool
  /-- 第一項柱書: 事業上の関係に照らして指定紛争解決機関がその者の事業の方針の決定を支配することができないことが
  明らかであると認められるか（判断を要する）。 -/
  «第三十四条の七十二_支配することができないことが明らか» :
    («指定紛争解決機関» «者» : Ref «民法».«人») → Bool
attribute [provision "34_72/1/1", term "指定紛争解決機関と出資、人事、資金、技術、取引等において緊密な関係がある" en "is closely related to the designated dispute resolution organization in capital, personnel, funds, technology, transactions, etc."] «銀行法施行規則».«第三十四条の七十二の事実».«第三十四条の七十二_緊密な関係がある»
attribute [provision "34_72/1/1", term "指定紛争解決機関の意思と同一の内容の議決権を行使すると認められる" en "is found to exercise voting rights in line with the intention of the designated dispute resolution organization"] «銀行法施行規則».«第三十四条の七十二の事実».«第三十四条の七十二_意思と同一の内容の議決権を行使すると認められる»
attribute [provision "34_72/1/1", term "指定紛争解決機関の意思と同一の内容の議決権を行使することに同意している" en "has agreed to exercise voting rights in line with the intention of the designated dispute resolution organization"] «銀行法施行規則».«第三十四条の七十二の事実».«第三十四条の七十二_意思と同一の内容の議決権を行使することに同意している»
attribute [provision "34_72/1/4", term "代表者" en "representative"] «銀行法施行規則».«第三十四条の七十二の事実».«第三十四条の七十二_代表する者である»
attribute [provision "34_72/1/6", term "指定紛争解決機関が特定の者との間に当該特定の者の事業の方針の決定を支配する契約を締結している" en "the designated dispute resolution organization has concluded with a specific person a contract controlling that person's decisions on business policy"] «銀行法施行規則».«第三十四条の七十二の事実».«第三十四条の七十二_事業の方針の決定を支配する契約を締結している»
attribute [provision "34_72/1/7", term "特定の者の資金調達額の総額" en "total amount of funds raised by a specific person"] «銀行法施行規則».«第三十四条の七十二の事実».«第三十四条の七十二_資金調達額の総額»
attribute [provision "34_72/1/7", term "融資の額" en "amount of the loans"] «銀行法施行規則».«第三十四条の七十二の事実».«第三十四条の七十二_融資の額»
attribute [provision "34_72/1/8", term "指定紛争解決機関が特定の者の事業の方針の決定を支配していることが推測される事実が存在する" en "facts exist from which it is presumed that the designated dispute resolution organization controls a specific person's decisions on business policy"] «銀行法施行規則».«第三十四条の七十二の事実».«第三十四条の七十二_支配が推測される事実が存在する»
attribute [provision "34_72/1", term "事業上の関係に照らして指定紛争解決機関が当該各号に掲げる者の事業の方針の決定を支配することができないことが明らか" en "it is evident in light of business relationships that the designated dispute resolution organization cannot control the business policy decisions of the person listed in the item"] «銀行法施行規則».«第三十四条の七十二の事実».«第三十四条の七十二_支配することができないことが明らか»

/-! ## 判断を要する事項 -/

/-- 第一号・第七号: その者が支配する側と出資、人事、資金、技術、取引等において緊密な関係のある者である。 -/
@[provision "34_72/1/7", term "指定紛争解決機関と出資、人事、資金、技術、取引等において緊密な関係のある者"
    en "person closely related to the designated dispute resolution organization in capital, personnel, funds, technology, transactions, etc."
    status "open"]
def «緊密な関係のある者» (w : «第三十四条の七十二の事実») («支配する側» «者» : Ref «民法».«人») : Prop :=
  «者» ≠ «支配する側» ∧ w.«第三十四条の七十二_緊密な関係がある» «支配する側» «者» = true

instance (w : «第三十四条の七十二の事実») (c p : Ref «民法».«人») : Decidable («緊密な関係のある者» w c p) := by
  unfold «緊密な関係のある者»; infer_instance

/-- 第一号: 緊密な関係があることにより支配する側の意思と同一の内容の議決権を行使すると認められる者。 -/
@[provision "34_72/1/1", term "指定紛争解決機関と出資、人事、資金、技術、取引等において緊密な関係があることにより指定紛争解決機関の意思と同一の内容の議決権を行使すると認められる者"
    en "person found, by reason of a close relationship in capital, personnel, funds, technology, transactions, etc., to exercise voting rights in line with the intention of the designated dispute resolution organization"
    status "open"]
def «同一の内容の議決権を行使すると認められる者» (w : «第三十四条の七十二の事実») («支配する側» «者» : Ref «民法».«人») :
    Prop :=
  «緊密な関係のある者» w «支配する側» «者» ∧
    w.«第三十四条の七十二_意思と同一の内容の議決権を行使すると認められる» «支配する側» «者» = true

instance (w : «第三十四条の七十二の事実») (c p : Ref «民法».«人») :
    Decidable («同一の内容の議決権を行使すると認められる者» w c p) := by
  unfold «同一の内容の議決権を行使すると認められる者»; infer_instance

/-- 第八号: 支配する側が特定の者の事業の方針の決定を支配していることが推測される事実が存在する。 -/
@[provision "34_72/1/8", term "指定紛争解決機関が特定の者の事業の方針の決定を支配していることが推測される事実が存在する"
    en "facts exist from which it is presumed that the designated dispute resolution organization controls a specific person's decisions on business policy"
    status "open"]
def «支配していることが推測される事実が存在する» (w : «第三十四条の七十二の事実»)
    («支配する側» «特定の者» : Ref «民法».«人») : Prop :=
  w.«第三十四条の七十二_支配が推測される事実が存在する» «支配する側» «特定の者» = true

instance (w : «第三十四条の七十二の事実») (c x : Ref «民法».«人») :
    Decidable («支配していることが推測される事実が存在する» w c x) := by
  unfold «支配していることが推測される事実が存在する»; infer_instance

/-- 第一項柱書: 事業上の関係に照らして指定紛争解決機関がその者の事業の方針の決定を支配することができないことが
明らかであると認められる。 -/
@[provision "34_72/1", term "事業上の関係に照らして指定紛争解決機関が当該各号に掲げる者の事業の方針の決定を支配することができないことが明らか" en "it is evident in light of business relationships that the designated dispute resolution organization cannot control the business policy decisions of the person listed in the item" status "open"]
def «支配することができないことが明らか» (w : «第三十四条の七十二の事実») («指定紛争解決機関» «者» : Ref «民法».«人») :
    Prop :=
  w.«第三十四条の七十二_支配することができないことが明らか» «指定紛争解決機関» «者» = true

instance (w : «第三十四条の七十二の事実») (b x : Ref «民法».«人») :
    Decidable («支配することができないことが明らか» w b x) := by
  unfold «支配することができないことが明らか»; infer_instance

/-! ## 各号（支配する側を引数に取る。各号に掲げる者は指定紛争解決機関で呼び、第九号は前各号に掲げる者で呼ぶ。） -/

/-- 第一号・第五号: 他の法人等（支配する側以外の、法人又は法人でない団体で代表者又は管理人の定めのあるもの。
法第六十四条第一項の法人等）。 -/
@[provision "34_72/1/1", term "他の法人又は法人でない団体で代表者又は管理人の定めのあるもの（以下この号及び第五号において「法人等」という" en "another juridical person or unincorporated organization with a designated representative or administrator (\"juridical person, etc.\")"]
def «他の法人等» (w : «第三十四条の七十二の事実») («支配する側» «者» : Ref «民法».«人») : Prop :=
  «者» ≠ «支配する側» ∧ «銀行法».«法人等» w.«to人の事実» «者»

instance (w : «第三十四条の七十二の事実») (c x : Ref «民法».«人») : Decidable («他の法人等» w c x) := by
  unfold «他の法人等»; infer_instance

/-- 第一号: 支配する側が自己の計算において所有している法人等の議決権の数（保有の態様が自己の財産としての保有
（他人名義のものを含む。）であるもの）。 -/
@[provision "34_72/1/1", term "指定紛争解決機関が自己の計算において所有している議決権" en "voting rights held by the designated dispute resolution organization for its own account"]
def «自己の計算において所有している議決権の数» (w : «第三十四条の七十二の事実») («支配する側» «法人等» : Ref «民法».«人») :
    Nat :=
  ((w.«保有する議決権» «支配する側»).filter (fun h =>
      decide (w.«議決権の発行者» h = «法人等» ∧ w.«議決権の保有の態様» h = .«通常の保有»))).map
    w.«議決権の数» |>.sum

/-- 第一号: その者が支配する側の意思と同一の内容の議決権を行使すると認められる者、又はこれに同意している者である。 -/
@[provision "34_72/1/1", term "指定紛争解決機関と出資、人事、資金、技術、取引等において緊密な関係があることにより指定紛争解決機関の意思と同一の内容の議決権を行使すると認められる者及び指定紛争解決機関の意思と同一の内容の議決権を行使することに同意している者" en "persons found to exercise voting rights in line with the intention of the designated dispute resolution organization by reason of a close relationship, and persons who have agreed to do so"]
def «意思と同一の内容の議決権を行使する者» (w : «第三十四条の七十二の事実») («支配する側» «者» : Ref «民法».«人») : Prop :=
  «者» ≠ «支配する側» ∧
  («同一の内容の議決権を行使すると認められる者» w «支配する側» «者» ∨
    w.«第三十四条の七十二_意思と同一の内容の議決権を行使することに同意している» «支配する側» «者» = true)

instance (w : «第三十四条の七十二の事実») (c p : Ref «民法».«人») :
    Decidable («意思と同一の内容の議決権を行使する者» w c p) := by
  unfold «意思と同一の内容の議決権を行使する者»; infer_instance

/-- 第一号: 支配する側の意思と同一の内容の議決権を行使すると認められる者及び同意している者（この状況の人から探す。）が
所有している法人等の議決権の数。 -/
@[provision "34_72/1/1", term "指定紛争解決機関と出資、人事、資金、技術、取引等において緊密な関係があることにより指定紛争解決機関の意思と同一の内容の議決権を行使すると認められる者及び指定紛争解決機関の意思と同一の内容の議決権を行使することに同意している者が所有している議決権" en "voting rights held by those persons"]
def «同一の内容の議決権を行使する者が所有している議決権の数» (w : «第三十四条の七十二の事実»)
    («支配する側» «法人等» : Ref «民法».«人») : Nat :=
  «保有する議決権の数の合計» w.«to子会社の事実»
    (w.«この状況の人».filter (fun q => decide («意思と同一の内容の議決権を行使する者» w «支配する側» q)))
    «法人等»

/-- 第一号: 支配する側が自己の計算において所有している議決権と、その意思と同一の内容の議決権を行使すると認められる者
及び同意している者が所有している議決権とを合わせて、他の法人等の議決権（銀行法第二条の総株主等の議決権）の三分の一
以上を占めている場合（支配する側が自己の計算において議決権を所有していない場合を含む。）における当該他の法人等。 -/
@[provision "34_72/1/1", term "指定紛争解決機関が自己の計算において所有している議決権と指定紛争解決機関と出資、人事、資金、技術、取引等において緊密な関係があることにより指定紛争解決機関の意思と同一の内容の議決権を行使すると認められる者及び指定紛争解決機関の意思と同一の内容の議決権を行使することに同意している者が所有している議決権とを合わせて、他の法人又は法人でない団体で代表者又は管理人の定めのあるもの（以下この号及び第五号において「法人等」という。）の議決権の三分の一以上を占めている場合（指定紛争解決機関が自己の計算において議決権を所有していない場合を含む。）における当該他の法人等" en "the other juridical person, etc. where the voting rights held together reach one third or more of its voting rights"]
def «第一号に掲げる者» (w : «第三十四条の七十二の事実») («支配する側» «者» : Ref «民法».«人») : Prop :=
  «他の法人等» w «支配する側» «者» ∧
  0 < «自己の計算において所有している議決権の数» w «支配する側» «者» +
    «同一の内容の議決権を行使する者が所有している議決権の数» w «支配する側» «者» ∧
  «総株主等の議決権» w.«to人及び法人の事実» «者» ≤
    3 * («自己の計算において所有している議決権の数» w «支配する側» «者» +
      «同一の内容の議決権を行使する者が所有している議決権の数» w «支配する側» «者»)

instance (w : «第三十四条の七十二の事実») (c x : Ref «民法».«人») : Decidable («第一号に掲げる者» w c x) := by
  unfold «第一号に掲げる者»; infer_instance

/-- 第二号・第三号: その者が支配する側の役員である（通常の意味の役員）。 -/
@[provision "34_72/1/3", term "指定紛争解決機関の役員" en "officer of the designated dispute resolution organization"]
def «役員である» (w : «第三十四条の七十二の事実») («支配する側» «者» : Ref «民法».«人») : Prop :=
  «民法».«通常の意味の役員» w.«to人の事実» «支配する側» «者»

instance (w : «第三十四条の七十二の事実») (c p : Ref «民法».«人») : Decidable («役員である» w c p) := by
  unfold «役員である»; infer_instance

/-- 第二号: その者が支配する側の使用人である。 -/
@[provision "34_72/1/2", term "指定紛争解決機関の使用人" en "employee of the designated dispute resolution organization"]
def «使用人である» (w : «第三十四条の七十二の事実») («支配する側» «者» : Ref «民法».«人») : Prop :=
  w.«法人の職員である» «支配する側» «者» = true

instance (w : «第三十四条の七十二の事実») (c p : Ref «民法».«人») : Decidable («使用人である» w c p) := by
  unfold «使用人である»; infer_instance

/-- 第二号: その者が支配する側の役員又は使用人であつた者である。 -/
@[provision "34_72/1/2", term "これらであつた者" en "person who formerly was one of these"]
def «役員又は使用人であつた者» (w : «第三十四条の七十二の事実») («支配する側» «者» : Ref «民法».«人») : Prop :=
  «民法».«通常の意味の役員であつた» w.«to人の事実» «支配する側» «者» ∨
    (w.«職員の職を退いた日» «支配する側» «者»).isSome = true

instance (w : «第三十四条の七十二の事実») (c p : Ref «民法».«人») : Decidable («役員又は使用人であつた者» w c p) := by
  unfold «役員又は使用人であつた者»; infer_instance

/-- 第二号: 支配する側の役員若しくは使用人又はこれらであつた者。 -/
@[provision "34_72/1/2", term "指定紛争解決機関の役員若しくは指定紛争解決機関の使用人又はこれらであつた者" en "officer or employee of the designated dispute resolution organization, or a person who formerly was one of these"]
def «第二号に掲げる者» (w : «第三十四条の七十二の事実») («支配する側» «者» : Ref «民法».«人») : Prop :=
  «役員である» w «支配する側» «者» ∨ «使用人である» w «支配する側» «者» ∨
    «役員又は使用人であつた者» w «支配する側» «者»

instance (w : «第三十四条の七十二の事実») (c p : Ref «民法».«人») : Decidable («第二号に掲げる者» w c p) := by
  unfold «第二号に掲げる者»; infer_instance

/-- 第三号: 支配する側の役員（この状況の人から探す。）の三親等以内の親族（令第一条の三親等以内の親族関係。配偶者を
含む。）。 -/
@[provision "34_72/1/3", term "指定紛争解決機関の役員の三親等以内の親族" en "relative within the third degree of kinship of an officer of the designated dispute resolution organization"]
def «第三号に掲げる者» (w : «第三十四条の七十二の事実») («支配する側» «者» : Ref «民法».«人») : Prop :=
  ∃ r ∈ w.«この状況の人», r ≠ «者» ∧ «役員である» w «支配する側» r ∧
    «銀行法施行令».«第一条_三親等以内の親族関係» w.«to第一条_親族関係の事実» «者» r

instance (w : «第三十四条の七十二の事実») (c p : Ref «民法».«人») : Decidable («第三号に掲げる者» w c p) := by
  unfold «第三号に掲げる者»; infer_instance

/-- 第四号: その者（第二引数）がその者（第一引数）の代表者である。法人でない社団又は財団にあつては代表者又は管理人の
地位、その他の者にあつてはその者を代表する者であることによる。 -/
@[provision "34_72/1/4", term "代表者" en "representative"]
def «代表者» (w : «第三十四条の七十二の事実») («代表される者» «者» : Ref «民法».«人») : Prop :=
  if «民法».«法人でない社団又は財団» (w.«人としての事実» «代表される者») then
    «民法».«法人における地位».«代表者又は管理人» ∈ w.«就いている地位» «代表される者» «者»
  else
    w.«第三十四条の七十二_代表する者である» «代表される者» «者» = true

instance (w : «第三十四条の七十二の事実») (x p : Ref «民法».«人») : Decidable («代表者» w x p) := by
  unfold «代表者»; infer_instance

/-- 第四号: 前二号に掲げる者（この状況の人から探す。）を代表者とする者。 -/
@[provision "34_72/1/4", term "前二号に掲げる者を代表者とする者" en "person whose representative is a person listed in the preceding two items"]
def «第四号に掲げる者» (w : «第三十四条の七十二の事実») («支配する側» «者» : Ref «民法».«人») : Prop :=
  ∃ r ∈ w.«この状況の人», «代表者» w «者» r ∧
    («第二号に掲げる者» w «支配する側» r ∨ «第三号に掲げる者» w «支配する側» r)

instance (w : «第三十四条の七十二の事実») (c x : Ref «民法».«人») : Decidable («第四号に掲げる者» w c x) := by
  unfold «第四号に掲げる者»; infer_instance

/-- 第五号: 他の法人等の役員である者の数（この状況の人から数える。）。 -/
@[provision "34_72/1/5", term "他の法人等の役員である者" en "officers of the other juridical person, etc."]
def «役員である者の数» (w : «第三十四条の七十二の事実») («法人等» : Ref «民法».«人») : Nat :=
  (w.«この状況の人».filter (fun q => decide («民法».«通常の意味の役員» w.«to人の事実» «法人等» q))).length

/-- 第五号: 第二号に掲げる者が他の法人等の役員である者（そのうち第二号に掲げる者の数を数える。）の三分の一以上を
占めている場合における当該他の法人等。 -/
@[provision "34_72/1/5", term "第二号に掲げる者が他の法人等の役員である者の三分の一以上を占めている場合における当該他の法人等" en "the other juridical person, etc. where persons listed in item 2 account for one third or more of its officers"]
def «第五号に掲げる者» (w : «第三十四条の七十二の事実») («支配する側» «者» : Ref «民法».«人») : Prop :=
  «他の法人等» w «支配する側» «者» ∧ 0 < «役員である者の数» w «者» ∧
  «役員である者の数» w «者» ≤ 3 * (w.«この状況の人».filter (fun q =>
    decide («民法».«通常の意味の役員» w.«to人の事実» «者» q ∧ «第二号に掲げる者» w «支配する側» q))).length

instance (w : «第三十四条の七十二の事実») (c x : Ref «民法».«人») : Decidable («第五号に掲げる者» w c x) := by
  unfold «第五号に掲げる者»; infer_instance

/-- 第六号: 支配する側が特定の者との間に当該特定の者の事業の方針の決定を支配する契約を締結している場合における当該
特定の者。 -/
@[provision "34_72/1/6", term "指定紛争解決機関が特定の者との間に当該特定の者の事業の方針の決定を支配する契約を締結している場合における当該特定の者" en "a specific person with whom the designated dispute resolution organization has concluded a contract controlling that person's decisions on business policy"]
def «第六号に掲げる者» (w : «第三十四条の七十二の事実») («支配する側» «特定の者» : Ref «民法».«人») : Prop :=
  «特定の者» ≠ «支配する側» ∧
    w.«第三十四条の七十二_事業の方針の決定を支配する契約を締結している» «支配する側» «特定の者» = true

instance (w : «第三十四条の七十二の事実») (c x : Ref «民法».«人») : Decidable («第六号に掲げる者» w c x) := by
  unfold «第六号に掲げる者»; infer_instance

/-- 第七号括弧書: 支配する側と緊密な関係のある者（この状況の人から探す。）が特定の者に対して行う融資の額。 -/
@[provision "34_72/1/7", term "指定紛争解決機関と出資、人事、資金、技術、取引等において緊密な関係のある者が行う融資の額" en "amount of loans made by persons closely related to the designated dispute resolution organization"]
def «緊密な関係のある者が行う融資の額» (w : «第三十四条の七十二の事実») («支配する側» «特定の者» : Ref «民法».«人») :
    Nat :=
  ((w.«この状況の人».filter (fun q => decide («緊密な関係のある者» w «支配する側» q))).map
    (fun q => w.«第三十四条の七十二_融資の額» q «特定の者»)).sum

/-- 第七号: 特定の者の資金調達額の総額の三分の一以上について支配する側が融資を行つている場合（支配する側と緊密な
関係のある者が行う融資の額を合わせて三分の一以上となる場合を含む。）における当該特定の者。 -/
@[provision "34_72/1/7", term "特定の者の資金調達額の総額の三分の一以上について指定紛争解決機関が融資を行つている場合（指定紛争解決機関と出資、人事、資金、技術、取引等において緊密な関係のある者が行う融資の額を合わせて資金調達額の総額の三分の一以上となる場合を含む。）における当該特定の者" en "a specific person one third or more of whose total funds raised are lent by the designated dispute resolution organization (including together with loans by closely related persons)"]
def «第七号に掲げる者» (w : «第三十四条の七十二の事実») («支配する側» «特定の者» : Ref «民法».«人») : Prop :=
  «特定の者» ≠ «支配する側» ∧ 0 < w.«第三十四条の七十二_融資の額» «支配する側» «特定の者» ∧
  w.«第三十四条の七十二_資金調達額の総額» «特定の者» ≤
    3 * (w.«第三十四条の七十二_融資の額» «支配する側» «特定の者» +
      «緊密な関係のある者が行う融資の額» w «支配する側» «特定の者»)

instance (w : «第三十四条の七十二の事実») (c x : Ref «民法».«人») : Decidable («第七号に掲げる者» w c x) := by
  unfold «第七号に掲げる者»; infer_instance

/-- 第八号: 前各号に掲げる者のほか、支配する側が特定の者の事業の方針の決定を支配していることが推測される事実が存在する
場合における当該特定の者。 -/
@[provision "34_72/1/8", term "前各号に掲げる者のほか、指定紛争解決機関が特定の者の事業の方針の決定を支配していることが推測される事実が存在する場合における当該特定の者" en "besides the persons listed in the preceding items, a specific person where facts exist from which control of its business policy decisions by the designated dispute resolution organization is presumed"]
def «第八号に掲げる者» (w : «第三十四条の七十二の事実») («支配する側» «特定の者» : Ref «民法».«人») : Prop :=
  «特定の者» ≠ «支配する側» ∧ «支配していることが推測される事実が存在する» w «支配する側» «特定の者»

instance (w : «第三十四条の七十二の事実») (c x : Ref «民法».«人») : Decidable («第八号に掲げる者» w c x) := by
  unfold «第八号に掲げる者»; infer_instance

/-- 第九号: 前各号（第一号から第八号まで）に掲げる者のいずれかである。 -/
@[provision "34_72/1/9", term "前各号に掲げる者" en "persons listed in the preceding items"]
def «第一号から第八号までに掲げる者» (w : «第三十四条の七十二の事実») («指定紛争解決機関» «者» : Ref «民法».«人») :
    Prop :=
  «第一号に掲げる者» w «指定紛争解決機関» «者» ∨ «第二号に掲げる者» w «指定紛争解決機関» «者» ∨
  «第三号に掲げる者» w «指定紛争解決機関» «者» ∨ «第四号に掲げる者» w «指定紛争解決機関» «者» ∨
  «第五号に掲げる者» w «指定紛争解決機関» «者» ∨ «第六号に掲げる者» w «指定紛争解決機関» «者» ∨
  «第七号に掲げる者» w «指定紛争解決機関» «者» ∨ «第八号に掲げる者» w «指定紛争解決機関» «者»

instance (w : «第三十四条の七十二の事実») (b x : Ref «民法».«人») :
    Decidable («第一号から第八号までに掲げる者» w b x) := by
  unfold «第一号から第八号までに掲げる者»; infer_instance

/-- 第九号: 前各号に掲げる者 `y`（この状況の人から探す。）が特定の者に対して、前各号（第二号から第四号までを除く。）に
規定する指定紛争解決機関の前各号に掲げる者に対する関係と同様の関係（支配する側の位置に `y` を置いた第一号及び
第五号〜第八号）を有する場合における当該特定の者。 -/
@[provision "34_72/1/9", term "前各号に掲げる者が特定の者に対して、前各号（第二号から第四号までを除く。以下この号において同じ。）に規定する指定紛争解決機関の前各号に掲げる者に対する関係と同様の関係を有する場合における当該特定の者" en "a specific person to whom a person listed in the preceding items has a relationship like that of the designated dispute resolution organization to the persons listed in those items (excluding items 2 to 4)"]
def «第九号に掲げる者» (w : «第三十四条の七十二の事実») («指定紛争解決機関» «者» : Ref «民法».«人») : Prop :=
  ∃ y ∈ w.«この状況の人», «第一号から第八号までに掲げる者» w «指定紛争解決機関» y ∧
    («第一号に掲げる者» w y «者» ∨ «第五号に掲げる者» w y «者» ∨ «第六号に掲げる者» w y «者» ∨
      «第七号に掲げる者» w y «者» ∨ «第八号に掲げる者» w y «者»)

instance (w : «第三十四条の七十二の事実») (b x : Ref «民法».«人») : Decidable («第九号に掲げる者» w b x) := by
  unfold «第九号に掲げる者»; infer_instance

/-- 第一項: 指定紛争解決機関の子会社等（法第五十二条の六十七第四項第三号）は、第一号から第九号までに掲げる者であつて、
事業上の関係に照らして指定紛争解決機関が当該者の事業の方針の決定を支配することができないことが明らかでないと
認められる者とする（引数の順は法第五十二条の六十七の `«子会社等»` と同じく、者、指定紛争解決機関）。 -/
@[provision "34_72/1", term "法第五十二条の六十七第四項第三号に規定する指定紛争解決機関が株式の所有その他の事由を通じてその事業を実質的に支配する関係にあるものとして内閣府令で定める者は、次の各号に掲げる者であつて、事業上の関係に照らして指定紛争解決機関が当該各号に掲げる者の事業の方針の決定を支配することができないことが明らかでないと認められる者とする" en "the persons specified by Cabinet Office Order as those whose business a designated dispute resolution organization substantially controls are the persons listed in the items, unless it is evident that the organization cannot control their business policy decisions", defines «銀行法».«子会社等»]
def «子会社等» (w : «第三十四条の七十二の事実») («者» «指定紛争解決機関» : Ref «民法».«人») : Prop :=
  «銀行法».«指定紛争解決機関» w.«to紛争解決等業務の事実» «指定紛争解決機関» ∧
  «者» ≠ «指定紛争解決機関» ∧
  unless' («第一号から第八号までに掲げる者» w «指定紛争解決機関» «者» ∨ «第九号に掲げる者» w «指定紛争解決機関» «者»)
    («支配することができないことが明らか» w «指定紛争解決機関» «者»)

instance (w : «第三十四条の七十二の事実») (x b : Ref «民法».«人») : Decidable («子会社等» w x b) := by
  unfold «子会社等»; infer_instance

end «銀行法施行規則»
