import Horei
import Law.L356AC0000000059.Art2
import Law.L356AC0000000059.Art14_2
import Law.L356AC0000000059.Art16_2
import Law.L356AC0000000059.Art52_23
import Law.L356AC0000000059.Art52_25
import Law.L357CO0000000040.Art4_2
import Law.L357M50000040010.Art17_2
import Law.L357M50000040010.Art17_3
import Law.L357M50000040010.Art17_4
import Law.L357M50000040010.Art34_17
import Law.L357M50000040010.Art34_23

/-! # 銀行法施行規則 第三十四条の十六（銀行持株会社の子会社の範囲等）

法第五十二条の二十三第一項各号の「内閣府令で定める」者・業務・会社・要件を定める。銀行について同じことを定める
第十七条の二（第四項から第十五項まで）及び第十七条の三第一項の銀行持株会社版であり、文言が同じ部分はそれらの定義を
呼ぶ。

読み方（関係による符号化、`Horei.Relation`）:

* 規則は状況 `«第三十四条の十六の事実»` と当該銀行持株会社（`«当該銀行持株会社»`）を取る。状況は第十七条の二の状況
  （第十七条の三・法第十六条の二・法第十四条の二・法第五十二条の二十五・第十七条の四の事実を含む。）と第三十四条の
  二十三の状況（令第四条の二の子法人等・関連法人等の事実）を拡張し、本条に固有の業務の記述だけを加える。旧符号化の
  `«第三十四条の十六_銀行持株会社の関係»`・`«第三十四条の十六_会社»`・`«第三十四条の十六_業務»`（関係者・会社の事実・
  業務の一覧を持つ記録、番号による参照）はなくなつた。子会社等（法第五十二条の二十五）は第三十四条の二十三の定義で
  判断する。
* 会社の営む一の業務は法第二条の実体 `«業務»` であり、営む者・相手方・第十七条の三の各号の記述・附帯の対象・その者の
  営む業務のために営む相手・会社の営む業務の一覧は、第十七条の二・第十七条の三の事実をそのまま用いる。本条に固有の記述
  （第二項第一号の不動産の賃貸（銀行持株会社についての限定）、第二十四号、第二十五号）は
  `«第三十四条の十六_業務が該当する本条の記述»` で問う。第二項第二号から第二十三号までは第十七条の三第一項の同じ号と
  同文なので、その定義を呼ぶ。第十七条の三の記述「不動産の賃貸」「親銀行等のための担保財産の購入及び管理」は銀行に
  ついての限定なので本条では用いない。第二十四号の「兄弟銀行等」は、業務の相手方が、業務を営む者を子会社とする銀行
  持株会社（この状況の人から探す。）の子会社である銀行、長期信用銀行又は保険会社であることとする（旧符号化の番号の
  引数はなくなつた。）。
* 第十七条の二の定義のうち「当該銀行」を読むものは、当該銀行を当該銀行持株会社と読んで呼ぶ（第六項第一号イ・ロの
  「当該銀行持株会社又はその子会社」は第十七条の二第八項第一号イ・ロの「当該銀行又はその子会社」と同じ計算である。）。
  「当該銀行」を読まないもの（第五項の会社、第六項第一号から第八号まで・第十号、第七項第一号の要件、銀行等、特定金融
  機関等、処分基準日、第十四項各号の業務、第十五項第一号の各会社）はそのまま呼ぶ。第四項第一号括弧書（第十七条の二
  第六項第九号）は、議決権を取得する当該銀行持株会社の子会社である銀行（この状況の人から探す。）を当該銀行として
  同号を呼ぶ。
* 第四項第二号ト・第五項第二号・第六項第二号の除かれる会社は当該銀行持株会社の子会社等（法第五十二条の二十五）なので、
  第十七条の二第六項第九号ト・第八項第二号（銀行の子会社等を除く。）は呼ばず、本条の定義で判断する。第四項第二号の
  「当該銀行等がない場合」は当該銀行持株会社が関与した者の中にあることとする。
* 投資先の会社の議決権の取得は第十七条の二の実体 `«第十七条の二の議決権の取得»`（取得の日、取得の事由（第十七条の四の
  `«子会社化の事由»`）、処分基準日における議決権の数）を用い、取得は当該銀行持株会社又はその子会社によるものと読む。
  第十七条の二の事実「当該銀行又はその子会社が保有する議決権の数」は、本条では当該銀行持株会社又はその子会社（第十一項
  にあつては特定子会社以外の子会社）が保有する数として答える。第七項第一号の除かれる取得は担保権の実行と第三十四条の
  十七第一項第一号の事由（第十七条の二は第十七条の四の事由）、第七項第二号の特定子会社は法第五十二条の二十三の特定
  子会社による。第七項から第九項までの「取得された時に…に該当していた」は、取得の日について第三項・第四項・第六項の
  定義を当てはめて判断する（旧符号化は取得の時の状況を取得の記録に複写していた。）。第五項の事業計画は第十七条の二の
  事実 `«第十七条の二_第十三号の事業に係る計画»` を法第五十二条の二十三第一項第十二号の事業に係る計画と読んで問う。
* 第十項・第十一項の結果を合わせた `«第三十四条の十六_法第五十二条の二十三第一項第十一号の会社»` 等が、法第五十二条の
  二十三が読む法第十六条の二の `«新たな事業分野を開拓する会社»`・`«経営の向上に寄与する新たな事業活動を行う会社»`・
  `«地域の活性化に資する事業活動を行う会社»` に当該銀行持株会社について答える（defines。第十七条の二が銀行について同じ
  入力に答える。）。第一項は法第五十二条の二十三第一項第十号括弧書に、第二項は同号イに、第五項は `«計画又は措置が
  内閣府令で定める要件に該当する»` に、第十二項は `«第五十二条の二十三_特定子会社»` に、第十三項は
  `«第十六条の二第一項第十六号の持株会社の形態»` に答える。
* 第十四項（法第二条第十一項の準用）: 第十三項第二号ロの「議決権を保有する」は法第二条第十一項により算入される議決権の
  数で判断する。第四項・第五項・第七項から第十一項までの「議決権を取得する」は取得の事実として問い、処分基準日における
  議決権の数は同項により算入した数を入力とする（第十七条の二と同じ。）。
* 未符号化の他の法令の概念は第十七条の二の PLACEHOLDER（中小企業者、再生計画認可の決定等）を呼ぶ。本条で新たな
  PLACEHOLDER は置かない。
-/

-- lint: allow reference 34_16/2/25 前各号に「準ずるもの」は金融庁長官が定める業務であり、前各号の定義では判断しない（委任事項。第十七条の三第一項第二十五号と同じ扱い）。
-- lint: allow party 34_16/2/1 「自らを子会社とする銀行持株会社又はその子会社から取得し、又は賃借した事業用不動産」は業務の対象となる不動産の範囲を述べる語であり、本号は業務の種類の定義であつて特定の者が銀行持株会社又はその子会社であるかを判断しない。«銀行持株会社又はその子会社による» は第三十四条の十七の子会社化の事由についての定義で、本号には当てはまらない。
-- lint: allow party 34_16/3 「内閣府令で定める会社」は本項が定める語（法第五十二条の二十三第一項第十一号の委任事項。defines で答える。）であり、法第十三条・法第五十二条の二十二の「内閣府令で定める会社」（«第十三条の内閣府令で定める会社»・«子会社等から除かれる会社»）とは別の語である。
-- lint: allow party 34_16/4 第三項と同じ理由による（法第五十二条の二十三第一項第十二号の委任事項）。
-- lint: allow party 34_16/6 第三項と同じ理由による（法第五十二条の二十三第一項第十三号の委任事項）。
-- lint: allow party 34_16/4/1 「当該銀行の子会社」は議決権を取得する者（当該銀行持株会社の子会社である銀行又はその子会社）を述べる語であり、その関係は «第三十四条の十六第四項第一号_第十七条の二第六項第九号の会社» が «銀行»・«子会社»・«当該銀行又はその子会社» で判断している。«第一号の要件» は令第四条の二第一項第一号の特定関係者についての定義で、本号には当てはまらない。
-- lint: allow party 34_16/4/2 「銀行持株会社又はその子会社が当該会社の議決権を取得するとき」は金銭債権を有する銀行等がない場合に計画に関与すべき者（当該銀行持株会社）を定める語であり、本号は当該銀行持株会社（引数）が関与したかを問う。«銀行持株会社又はその子会社による» は第三十四条の十七の子会社化の事由についての定義で、本号には当てはまらない。
-- lint: allow party 34_16/5 「銀行持株会社又はその子会社が前項に規定する会社…の議決権を取得する場合」は要件が適用される場合を述べる語であり、本項は当該銀行持株会社（引数）についての要件を定める。«銀行持株会社又はその子会社による» は第三十四条の十七の子会社化の事由についての定義で、本項には当てはまらない。

open Horei «銀行法»

namespace «銀行法施行規則»

instrument "357M50000040010" "357M50000040010_20260930_508M60000002086" "府省令" "銀行法施行規則"


/-! ## 事実 -/

/-- 第二項: 会社の営む業務が当てはまる、本条に固有の記述。 -/
@[provision "34_16/2", term "次に掲げる業務" en "the following businesses"]
inductive «第三十四条の十六_業務の記述» where
  /-- 第一号: 他の事業者等のための不動産の賃貸を行う業務（取得し又は賃借した事業用不動産に限られているかは業務の事実）。 -/
  | «銀行持株会社の子会社の不動産の賃貸»
  /-- 第二十四号: 兄弟銀行等のための担保財産の購入及び管理（担保権を実行する必要がある場合に行うか、適正な価格で購入するかは
  業務の事実。兄弟銀行等は業務の相手方である。）。 -/
  | «兄弟銀行等のための担保財産の購入及び管理»
  /-- 第二十五号: 前各号に掲げる業務に準ずるものとして金融庁長官が定める業務。 -/
  | «第三十四条の十六第二項各号に準ずるものとして金融庁長官が定める業務»
  deriving Repr, DecidableEq
attribute [provision "34_16/2/1", term "不動産（原則として、自らを子会社とする銀行持株会社又はその子会社から取得し、又は賃借した事業用不動産に限る。）の賃貸" en "leasing of real property (in principle limited to business real property acquired or leased from the bank holding company having it as a subsidiary or its subsidiaries)"] «銀行法施行規則».«第三十四条の十六_業務の記述».«銀行持株会社の子会社の不動産の賃貸»
attribute [provision "34_16/2/24", term "当該債権の担保の目的となつている財産を適正な価格で購入し、並びに購入した財産の所有及び管理その他当該財産に関し必要となる事務を行う業務" en "business of purchasing at an appropriate price the property that is the object of security for the claims, and of owning and managing the purchased property and other affairs necessary for it"] «銀行法施行規則».«第三十四条の十六_業務の記述».«兄弟銀行等のための担保財産の購入及び管理»
attribute [provision "34_16/2/25", term "前各号に掲げる業務に準ずるもの" en "what is equivalent to the businesses listed in the preceding items"] «銀行法施行規則».«第三十四条の十六_業務の記述».«第三十四条の十六第二項各号に準ずるものとして金融庁長官が定める業務»

/-- 本条の判断に必要な事実。業務・会社の事実は第十七条の二・第十七条の三、子会社・持株会社・銀行持株会社は法第二条、
子会社等は法第五十二条の二十五・第三十四条の二十三（令第四条の二の子法人等・関連法人等）、子会社化の事由は第十七条の四
による。 -/
@[provision "34_16/2", situation]
structure «第三十四条の十六の事実» extends «第十七条の二の事実», «第三十四条の二十三の事実» where
  /-- 第二項: 当該業務が当てはまる、本条に固有の記述（当てはまるものをすべて挙げる。）。 -/
  «第三十四条の十六_業務が該当する本条の記述» : Ref «業務» → List «第三十四条の十六_業務の記述»
  /-- 第二項第一号括弧書: その不動産の賃貸が、原則として、自らを子会社とする銀行持株会社又はその子会社から取得し、又は
  賃借した事業用不動産に限られているか（「原則として」の判断を含む。）。 -/
  «第三十四条の十六_取得し又は賃借した事業用不動産に限る» : Ref «業務» → Bool
  /-- 第二項第二十四号: その業務を、兄弟銀行等が資金の貸付けその他の信用供与に係る債権の回収のために担保権を実行する
  必要がある場合に行うか。 -/
  «第三十四条の十六_担保権を実行する必要がある場合に行う» : Ref «業務» → Bool
  /-- 第二項第二十四号: その業務で、担保の目的となつている財産を適正な価格で購入するか（判断）。 -/
  «第三十四条の十六_財産を適正な価格で購入する» : Ref «業務» → Bool
attribute [provision "34_16/2", term "次に掲げる業務" en "the following businesses"] «銀行法施行規則».«第三十四条の十六の事実».«第三十四条の十六_業務が該当する本条の記述»
attribute [provision "34_16/2/1", term "原則として、自らを子会社とする銀行持株会社又はその子会社から取得し、又は賃借した事業用不動産に限る" en "in principle limited to business real property acquired or leased from the bank holding company of which it is a subsidiary or that company's subsidiaries"] «銀行法施行規則».«第三十四条の十六の事実».«第三十四条の十六_取得し又は賃借した事業用不動産に限る»
attribute [provision "34_16/2/24", term "資金の貸付けその他の信用供与に係る債権の回収のために担保権を実行する必要がある場合に" en "where it is necessary to enforce a security interest to recover a claim arising from a loan or other credit extension"] «銀行法施行規則».«第三十四条の十六の事実».«第三十四条の十六_担保権を実行する必要がある場合に行う»
attribute [provision "34_16/2/24", term "適正な価格で購入し" en "purchases at an appropriate price"] «銀行法施行規則».«第三十四条の十六の事実».«第三十四条の十六_財産を適正な価格で購入する»


/-! ## 第一項（当該銀行持株会社又はその子会社に類する者） -/

/-- 第一項: 当該銀行持株会社の子会社等（法第五十二条の二十五に規定する子会社等をいい、当該子会社を除く。）。d が
それに当たる。 -/
@[provision "34_16/1", term "当該銀行持株会社又はその子会社に類する者として内閣府令で定めるものは、当該銀行持株会社の子会社等（法第五十二条の二十五に規定する子会社等をいい、当該子会社を除く。）とする" en "what is specified by Cabinet Office Order as persons similar to the bank holding company or its subsidiaries is the subsidiary companies etc. of the bank holding company (excluding those subsidiaries)"]
def «第三十四条の十六第一項の者» (w : «第三十四条の十六の事実») («当該銀行持株会社» d : Ref «民法».«人») : Prop :=
  «第五十二条の二十五の子会社等»
      { w.«to第三十四条の二十三の事実».«to第五十二条の二十五の銀行持株会社の事実» with
        «第五十二条の二十五の内閣府令で定める特殊の関係のある会社» :=
          «第三十四条の二十三_特殊の関係のある会社の一覧» w.«to第三十四条の二十三の事実» }
      «当該銀行持株会社» d ∧
    ¬ «子会社» w.«to子会社の事実» «当該銀行持株会社» d

instance (w : «第三十四条の十六の事実») (h d : Ref «民法».«人») : Decidable («第三十四条の十六第一項の者» w h d) := by
  unfold «第三十四条の十六第一項の者»; infer_instance

/-- 法第五十二条の二十三第一項第十号括弧書・第十三項第二号イ: 当該銀行持株会社の子会社（銀行並びに法第五十二条の二十三
第一項第一号、第一号の二及び第六号に掲げる会社に限る。）。 -/
@[provision "34_16/13/2/1", term "その子会社（銀行並びに法第五十二条の二十三第一項第一号、第一号の二及び第六号に掲げる会社に限る。）" en "its subsidiaries (limited to banks and the companies listed in Article 52-23(1)(i), (i)-2 and (vi) of the Act)"]
def «第三十四条の十六_限られた子会社» (w : «第三十四条の十六の事実») («当該銀行持株会社» d : Ref «民法».«人») : Prop :=
  «子会社» w.«to子会社の事実» «当該銀行持株会社» d ∧
    («銀行» w.«to銀行の事実» d ∨ «第五十二条の二十三第一項第一号に掲げる会社» w.«to第十六条の二の事実» d ∨
      «第五十二条の二十三第一項第一号の二に掲げる会社» w.«to第十六条の二の事実» d ∨
      «第五十二条の二十三第一項第六号に掲げる会社» w.«to第十六条の二の事実» d)

instance (w : «第三十四条の十六の事実») (h d : Ref «民法».«人») : Decidable («第三十四条の十六_限られた子会社» w h d) := by
  unfold «第三十四条の十六_限られた子会社»; infer_instance

/-- 法第五十二条の二十三第一項第十号括弧書・第十三項第二号イ: 当該銀行持株会社、その子会社（銀行並びに同項第一号、
第一号の二及び第六号に掲げる会社に限る。）その他第一項に規定するもの（当該銀行持株会社等）。 -/
@[provision "34_16/13/2/1", term "当該銀行持株会社、その子会社（銀行並びに法第五十二条の二十三第一項第一号、第一号の二及び第六号に掲げる会社に限る。）その他第一項に規定するもの" en "the bank holding company, its subsidiaries (limited to banks and the companies listed in Article 52-23(1)(i), (i)-2 and (vi) of the Act) and the others prescribed in paragraph 1"]
def «第三十四条の十六_当該銀行持株会社等» (w : «第三十四条の十六の事実») («当該銀行持株会社» d : Ref «民法».«人») :
    Prop :=
  («銀行持株会社» w.«to持株会社の事実» «当該銀行持株会社» ∧ d = «当該銀行持株会社») ∨
    «第三十四条の十六_限られた子会社» w «当該銀行持株会社» d ∨ «第三十四条の十六第一項の者» w «当該銀行持株会社» d

instance (w : «第三十四条の十六の事実») (h d : Ref «民法».«人») : Decidable («第三十四条の十六_当該銀行持株会社等» w h d) := by
  unfold «第三十四条の十六_当該銀行持株会社等»; infer_instance

/-- 業務 u が、当該銀行持株会社等の営む業務のために営むもの（そのために営む相手があり、そのすべてが当該銀行持株会社等で
ある。）。 -/
@[provision "34_16/13/2/1", term "当該銀行持株会社、その子会社（銀行並びに法第五十二条の二十三第一項第一号、第一号の二及び第六号に掲げる会社に限る。）その他第一項に規定するものの営む業務のために営む" en "carried on for the business of the bank holding company, its subsidiaries (limited to ...) and the others prescribed in paragraph 1"]
def «第三十四条の十六_当該銀行持株会社等の営む業務のために営む» (w : «第三十四条の十六の事実»)
    («当該銀行持株会社» : Ref «民法».«人») (u : Ref «業務») : Prop :=
  w.«第十七条の二_その営む業務のために営む者» u ≠ [] ∧
    ∀ d ∈ w.«第十七条の二_その営む業務のために営む者» u, «第三十四条の十六_当該銀行持株会社等» w «当該銀行持株会社» d

instance (w : «第三十四条の十六の事実») (h : Ref «民法».«人») (u : Ref «業務») :
    Decidable («第三十四条の十六_当該銀行持株会社等の営む業務のために営む» w h u) := by
  unfold «第三十四条の十六_当該銀行持株会社等の営む業務のために営む»; infer_instance


/-! ## 第二項（従属業務） -/

/-- 第二項第一号: 他の事業者等のための不動産（限定付き）の賃貸又は他の事業者等の所有する不動産若しくはそれに付随する
設備の保守、点検その他の管理を行う業務。 -/
@[provision "34_16/2/1", term "他の事業者等のための不動産（原則として、自らを子会社とする銀行持株会社又はその子会社から取得し、又は賃借した事業用不動産に限る。）の賃貸又は他の事業者等の所有する不動産若しくはそれに付随する設備の保守、点検その他の管理を行う業務" en "business of leasing real property for other business operators, etc. (in principle limited to business real property acquired or leased from the bank holding company having it as a subsidiary or its subsidiaries) or of maintenance, inspection and other management of real property owned by other business operators, etc. or equipment attached to it"]
def «第三十四条の十六第二項第一号の業務» (w : «第三十四条の十六の事実») (u : Ref «業務») : Prop :=
  («第十七条の三_他の事業者等のための業務» w.«to第十七条の三の事実» u ∧
      «第三十四条の十六_業務の記述».«銀行持株会社の子会社の不動産の賃貸» ∈ w.«第三十四条の十六_業務が該当する本条の記述» u ∧
      w.«第三十四条の十六_取得し又は賃借した事業用不動産に限る» u = true) ∨
    «第十七条の三第一項第一号の不動産等の管理の業務» w.«to第十七条の三の事実» u

instance (w : «第三十四条の十六の事実») (u : Ref «業務») : Decidable («第三十四条の十六第二項第一号の業務» w u) := by
  unfold «第三十四条の十六第二項第一号の業務»; infer_instance

/-- 第二項第二号: 他の事業者等の役員又は職員のための福利厚生に関する事務を行う業務（第十七条の三第一項第二号と同文）。 -/
@[provision "34_16/2/2", term "他の事業者等の役員又は職員のための福利厚生に関する事務を行う業務" en "business of administering welfare for officers or employees of other business operators, etc."]
def «第三十四条の十六第二項第二号の業務» (w : «第三十四条の十六の事実») (u : Ref «業務») : Prop :=
  «第十七条の三第一項第二号の業務» w.«to第十七条の三の事実» u

instance (w : «第三十四条の十六の事実») (u : Ref «業務») : Decidable («第三十四条の十六第二項第二号の業務» w u) := by
  unfold «第三十四条の十六第二項第二号の業務»; infer_instance

/-- 第二項第三号: 他の事業者等の事務の用に供する物品の購入又は管理を行う業務。 -/
@[provision "34_16/2/3", term "他の事業者等の事務の用に供する物品の購入又は管理を行う業務" en "business of purchasing or managing goods used for the affairs of other business operators, etc."]
def «第三十四条の十六第二項第三号の業務» (w : «第三十四条の十六の事実») (u : Ref «業務») : Prop :=
  «第十七条の三第一項第三号の業務» w.«to第十七条の三の事実» u

instance (w : «第三十四条の十六の事実») (u : Ref «業務») : Decidable («第三十四条の十六第二項第三号の業務» w u) := by
  unfold «第三十四条の十六第二項第三号の業務»; infer_instance

/-- 第二項第四号: 他の事業者等の事務に係る文書、証票その他の書類の印刷又は製本を行う業務。 -/
@[provision "34_16/2/4", term "他の事業者等の事務に係る文書、証票その他の書類の印刷又は製本を行う業務" en "business of printing or binding documents, vouchers and other papers relating to the affairs of other business operators, etc."]
def «第三十四条の十六第二項第四号の業務» (w : «第三十四条の十六の事実») (u : Ref «業務») : Prop :=
  «第十七条の三第一項第四号の業務» w.«to第十七条の三の事実» u

instance (w : «第三十四条の十六の事実») (u : Ref «業務») : Decidable («第三十四条の十六第二項第四号の業務» w u) := by
  unfold «第三十四条の十六第二項第四号の業務»; infer_instance

/-- 第二項第九号: 他の事業者等の行う資金の貸付けその他の信用供与に係る債権の担保の目的となる財産の評価、当該担保の目的と
なつている財産の管理その他当該財産に関し必要となる事務を行う業務。 -/
@[provision "34_16/2/9", term "他の事業者等の行う資金の貸付けその他の信用供与に係る債権の担保の目的となる財産の評価、当該担保の目的となつている財産の管理その他当該財産に関し必要となる事務を行う業務" en "business of appraising property that is the object of security for claims relating to loans of funds and other extensions of credit made by other business operators, etc., managing property that is the object of that security, and other affairs necessary for that property"]
def «第三十四条の十六第二項第九号の業務» (w : «第三十四条の十六の事実») (u : Ref «業務») : Prop :=
  «第十七条の三第一項第九号の業務» w.«to第十七条の三の事実» u

instance (w : «第三十四条の十六の事実») (u : Ref «業務») : Decidable («第三十四条の十六第二項第九号の業務» w u) := by
  unfold «第三十四条の十六第二項第九号の業務»; infer_instance

/-- 第二項第五号: 他の事業者等の業務に関する広告、宣伝、調査、情報の分析又は情報の提供を行う業務（第九号に掲げる業務に
該当するものを除く。第十七条の三第一項第五号は同じ号の番号の業務を除く。）。 -/
@[provision "34_16/2/5", term "他の事業者等の業務に関する広告、宣伝、調査、情報の分析又は情報の提供を行う業務（第九号に掲げる業務に該当するものを除く。）" en "business of advertising, publicity, research, analysis of information or provision of information concerning the business of other business operators, etc. (excluding what falls under the business listed in item 9)"]
def «第三十四条の十六第二項第五号の業務» (w : «第三十四条の十六の事実») (u : Ref «業務») : Prop :=
  «第十七条の三第一項第五号の業務» w.«to第十七条の三の事実» u ∧ ¬ «第三十四条の十六第二項第九号の業務» w u

instance (w : «第三十四条の十六の事実») (u : Ref «業務») : Decidable («第三十四条の十六第二項第五号の業務» w u) := by
  unfold «第三十四条の十六第二項第五号の業務»; infer_instance

/-- 第二項第六号: 他の事業者等のための自動車の運行又は保守、点検その他の管理を行う業務。 -/
@[provision "34_16/2/6", term "他の事業者等のための自動車の運行又は保守、点検その他の管理を行う業務" en "business of operating, or maintaining, inspecting and otherwise managing, automobiles for other business operators, etc."]
def «第三十四条の十六第二項第六号の業務» (w : «第三十四条の十六の事実») (u : Ref «業務») : Prop :=
  «第十七条の三第一項第六号の業務» w.«to第十七条の三の事実» u

instance (w : «第三十四条の十六の事実») (u : Ref «業務») : Decidable («第三十四条の十六第二項第六号の業務» w u) := by
  unfold «第三十四条の十六第二項第六号の業務»; infer_instance

/-- 第二項第七号: 他の事業者等の現金自動支払機等の保守、点検その他の管理を行う業務。 -/
@[provision "34_16/2/7", term "他の事業者等の現金自動支払機等の保守、点検その他の管理を行う業務" en "business of maintaining, inspecting and otherwise managing automated teller machines, etc. of other business operators, etc."]
def «第三十四条の十六第二項第七号の業務» (w : «第三十四条の十六の事実») (u : Ref «業務») : Prop :=
  «第十七条の三第一項第七号の業務» w.«to第十七条の三の事実» u

instance (w : «第三十四条の十六の事実») (u : Ref «業務») : Decidable («第三十四条の十六第二項第七号の業務» w u) := by
  unfold «第三十四条の十六第二項第七号の業務»; infer_instance

/-- 第二項第八号: 他の事業者等の業務に係る契約の締結についての勧誘又は当該契約の内容に係る説明を行う葉書又は封書の作成又は
発送を行う業務。 -/
@[provision "34_16/2/8", term "他の事業者等の業務に係る契約の締結についての勧誘又は当該契約の内容に係る説明を行う葉書又は封書の作成又は発送を行う業務" en "business of preparing or sending postcards or sealed letters soliciting the conclusion of contracts relating to the business of other business operators, etc. or explaining the contents of those contracts"]
def «第三十四条の十六第二項第八号の業務» (w : «第三十四条の十六の事実») (u : Ref «業務») : Prop :=
  «第十七条の三第一項第八号の業務» w.«to第十七条の三の事実» u

instance (w : «第三十四条の十六の事実») (u : Ref «業務») : Decidable («第三十四条の十六第二項第八号の業務» w u) := by
  unfold «第三十四条の十六第二項第八号の業務»; infer_instance

/-- 第二項第十号: 他の事業者等が債権の回収のために担保権を実行する必要がある場合に、当該他の事業者等のために担保財産
（不動産を除く。）の売買の代理又は媒介を行う業務。 -/
@[provision "34_16/2/10", term "他の事業者等が資金の貸付けその他の信用供与に係る債権の回収のために担保権を実行する必要がある場合に、当該他の事業者等のために当該債権の担保の目的となつている財産（不動産を除く。）の売買の代理又は媒介を行う業務" en "business of acting as agent or intermediary for the sale and purchase of property (excluding real property) that is the object of security for claims, for other business operators, etc., where they need to enforce security interests to collect claims relating to loans of funds and other extensions of credit"]
def «第三十四条の十六第二項第十号の業務» (w : «第三十四条の十六の事実») (u : Ref «業務») : Prop :=
  «第十七条の三第一項第十号の業務» w.«to第十七条の三の事実» u

instance (w : «第三十四条の十六の事実») (u : Ref «業務») : Decidable («第三十四条の十六第二項第十号の業務» w u) := by
  unfold «第三十四条の十六第二項第十号の業務»; infer_instance

/-- 第二項第十一号: 他の事業者等の行う消費者に対する資金の貸付けに関し相談に応ずる業務又は事務の取次ぎその他必要となる
事務を行う業務。 -/
@[provision "34_16/2/11", term "他の事業者等の行う資金の貸付け（住宅の購入に必要な資金の貸付けその他の消費者に対する資金の貸付けに限る。）に関し相談に応ずる業務又は当該資金の貸付けに係る事務の取次ぎその他当該資金の貸付けに関し必要となる事務を行う業務" en "business of giving consultation on loans of funds made by other business operators, etc. (limited to loans of funds necessary for purchasing housing and other loans of funds to consumers), or of acting as intermediary for affairs relating to those loans and other affairs necessary for them"]
def «第三十四条の十六第二項第十一号の業務» (w : «第三十四条の十六の事実») (u : Ref «業務») : Prop :=
  «第十七条の三第一項第十一号の業務» w.«to第十七条の三の事実» u

instance (w : «第三十四条の十六の事実») (u : Ref «業務») : Decidable («第三十四条の十六第二項第十一号の業務» w u) := by
  unfold «第三十四条の十六第二項第十一号の業務»; infer_instance

/-- 第二項第十二号: 他の事業者等の行う外国為替取引等に関し必要となる事務を行う業務。 -/
@[provision "34_16/2/12", term "他の事業者等の行う外国為替取引、信用状若しくは旅行小切手に関する業務又は輸出入その他の対外取引のため直接必要な資金に関する貸付け、手形の割引、債務の保証若しくは手形の引受けに関し必要となる事務を行う業務" en "business of affairs necessary for foreign exchange transactions, business concerning letters of credit or traveler's checks, or loans, discounting of bills, guarantee of obligations or acceptance of bills concerning funds directly necessary for exports, imports and other external transactions, of other business operators, etc."]
def «第三十四条の十六第二項第十二号の業務» (w : «第三十四条の十六の事実») (u : Ref «業務») : Prop :=
  «第十七条の三第一項第十二号の業務» w.«to第十七条の三の事実» u

instance (w : «第三十四条の十六の事実») (u : Ref «業務») : Decidable («第三十四条の十六第二項第十二号の業務» w u) := by
  unfold «第三十四条の十六第二項第十二号の業務»; infer_instance

/-- 第二項第十三号: 他の事業者等の事務に係る計算を行う業務。 -/
@[provision "34_16/2/13", term "他の事業者等の事務に係る計算を行う業務" en "business of calculation relating to the affairs of other business operators, etc."]
def «第三十四条の十六第二項第十三号の業務» (w : «第三十四条の十六の事実») (u : Ref «業務») : Prop :=
  «第十七条の三第一項第十三号の業務» w.«to第十七条の三の事実» u

instance (w : «第三十四条の十六の事実») (u : Ref «業務») : Decidable («第三十四条の十六第二項第十三号の業務» w u) := by
  unfold «第三十四条の十六第二項第十三号の業務»; infer_instance

/-- 第二項第十四号: 他の事業者等の事務に係る文書、証票その他の書類の作成、整理、保管、発送又は配送を行う業務。 -/
@[provision "34_16/2/14", term "他の事業者等の事務に係る文書、証票その他の書類の作成、整理、保管、発送又は配送を行う業務" en "business of preparing, organizing, keeping, sending or delivering documents, vouchers and other papers relating to the affairs of other business operators, etc."]
def «第三十四条の十六第二項第十四号の業務» (w : «第三十四条の十六の事実») (u : Ref «業務») : Prop :=
  «第十七条の三第一項第十四号の業務» w.«to第十七条の三の事実» u

instance (w : «第三十四条の十六の事実») (u : Ref «業務») : Decidable («第三十四条の十六第二項第十四号の業務» w u) := by
  unfold «第三十四条の十六第二項第十四号の業務»; infer_instance

/-- 第二項第十五号: 他の事業者等と当該他の事業者等の顧客との間の事務の取次ぎを行う業務。 -/
@[provision "34_16/2/15", term "他の事業者等と当該他の事業者等の顧客との間の事務の取次ぎを行う業務" en "business of acting as intermediary for affairs between other business operators, etc. and their customers"]
def «第三十四条の十六第二項第十五号の業務» (w : «第三十四条の十六の事実») (u : Ref «業務») : Prop :=
  «第十七条の三第一項第十五号の業務» w.«to第十七条の三の事実» u

instance (w : «第三十四条の十六の事実») (u : Ref «業務») : Decidable («第三十四条の十六第二項第十五号の業務» w u) := by
  unfold «第三十四条の十六第二項第十五号の業務»; infer_instance

/-- 第二項第十六号: 労働者派遣事業の適正な運営の確保及び派遣労働者の保護等に関する法律第二条第三号に規定する労働者派遣
事業。 -/
@[provision "34_16/2/16", term "労働者派遣事業の適正な運営の確保及び派遣労働者の保護等に関する法律第二条第三号に規定する労働者派遣事業" en "worker dispatching business prescribed in Article 2(iii) of the Act on Securing the Proper Operation of Worker Dispatching Businesses and Protecting Dispatched Workers"]
def «第三十四条の十六第二項第十六号の業務» (w : «第三十四条の十六の事実») (u : Ref «業務») : Prop :=
  «第十七条の三第一項第十六号の業務» w.«to第十七条の三の事実» u

instance (w : «第三十四条の十六の事実») (u : Ref «業務») : Decidable («第三十四条の十六第二項第十六号の業務» w u) := by
  unfold «第三十四条の十六第二項第十六号の業務»; infer_instance

/-- 第二項第十七号: 他の事業者等のために電子計算機に関する事務を行う業務（システムの設計、開発若しくは保守又はプログラムの
設計、作成、販売若しくは保守を行う業務を含む。）。 -/
@[provision "34_16/2/17", term "他の事業者等のために電子計算機に関する事務を行う業務（電子計算機を使用することにより機能するシステムの設計、開発若しくは保守又はプログラムの設計、作成、販売（プログラムの販売に伴い必要となる附属機器の販売を含む。）若しくは保守を行う業務を含む。）" en "business of affairs concerning computers for other business operators, etc. (including business of designing, developing or maintaining systems that function by using computers, or designing, creating, selling (including sale of ancillary equipment necessary for the sale of programs) or maintaining programs)"]
def «第三十四条の十六第二項第十七号の業務» (w : «第三十四条の十六の事実») (u : Ref «業務») : Prop :=
  «第十七条の三第一項第十七号の業務» w.«to第十七条の三の事実» u

instance (w : «第三十四条の十六の事実») (u : Ref «業務») : Decidable («第三十四条の十六第二項第十七号の業務» w u) := by
  unfold «第三十四条の十六第二項第十七号の業務»; infer_instance

/-- 第二項第十八号: 他の事業者等の役員又は職員に対する教育又は研修を行う業務。 -/
@[provision "34_16/2/18", term "他の事業者等の役員又は職員に対する教育又は研修を行う業務" en "business of educating or training officers or employees of other business operators, etc."]
def «第三十四条の十六第二項第十八号の業務» (w : «第三十四条の十六の事実») (u : Ref «業務») : Prop :=
  «第十七条の三第一項第十八号の業務» w.«to第十七条の三の事実» u

instance (w : «第三十四条の十六の事実») (u : Ref «業務») : Decidable («第三十四条の十六第二項第十八号の業務» w u) := by
  unfold «第三十四条の十六第二項第十八号の業務»; infer_instance

/-- 第二項第二十号: 他の事業者等の主要な取引先に対する現金、小切手、手形又は証書の集配を行う業務。 -/
@[provision "34_16/2/20", term "他の事業者等の主要な取引先に対する現金、小切手、手形又は証書の集配を行う業務" en "business of collecting and delivering cash, checks, bills or certificates to the major business partners of other business operators, etc."]
def «第三十四条の十六第二項第二十号の業務» (w : «第三十四条の十六の事実») (u : Ref «業務») : Prop :=
  «第十七条の三第一項第二十号の業務» w.«to第十七条の三の事実» u

instance (w : «第三十四条の十六の事実») (u : Ref «業務») : Decidable («第三十四条の十六第二項第二十号の業務» w u) := by
  unfold «第三十四条の十六第二項第二十号の業務»; infer_instance

/-- 第二項第二十一号: 他の事業者等の主要な取引先との間で当該他の事業者等の業務に係る有価証券の受渡しを行う業務。 -/
@[provision "34_16/2/21", term "他の事業者等の主要な取引先との間で当該他の事業者等の業務に係る有価証券の受渡しを行う業務" en "business of delivering and receiving securities relating to the business of other business operators, etc. with their major business partners"]
def «第三十四条の十六第二項第二十一号の業務» (w : «第三十四条の十六の事実») (u : Ref «業務») : Prop :=
  «第十七条の三第一項第二十一号の業務» w.«to第十七条の三の事実» u

instance (w : «第三十四条の十六の事実») (u : Ref «業務») : Decidable («第三十四条の十六第二項第二十一号の業務» w u) := by
  unfold «第三十四条の十六第二項第二十一号の業務»; infer_instance

/-- 第二項第十九号: 他の事業者等の現金、小切手、手形又は有価証券の輸送を行う業務（次号及び第二十一号に掲げる業務に該当
するものを除く。）。 -/
@[provision "34_16/2/19", term "他の事業者等の現金、小切手、手形又は有価証券の輸送を行う業務（次号及び第二十一号に掲げる業務に該当するものを除く。）" en "business of transporting cash, checks, bills or securities of other business operators, etc. (excluding what falls under the business listed in the next item and item 21)"]
def «第三十四条の十六第二項第十九号の業務» (w : «第三十四条の十六の事実») (u : Ref «業務») : Prop :=
  «第十七条の三第一項第十九号の業務» w.«to第十七条の三の事実» u ∧
    ¬ «第三十四条の十六第二項第二十号の業務» w u ∧ ¬ «第三十四条の十六第二項第二十一号の業務» w u

instance (w : «第三十四条の十六の事実») (u : Ref «業務») : Decidable («第三十四条の十六第二項第十九号の業務» w u) := by
  unfold «第三十四条の十六第二項第十九号の業務»; infer_instance

/-- 第二項第二十二号: 他の事業者等のために現金、小切手、手形又は有価証券を整理し、その金額若しくは枚数を確認し、又は
一時的にその保管を行う業務。 -/
@[provision "34_16/2/22", term "他の事業者等のために現金、小切手、手形又は有価証券を整理し、その金額若しくは枚数を確認し、又は一時的にその保管を行う業務" en "business of sorting cash, checks, bills or securities, confirming their amounts or numbers, or temporarily keeping them, for other business operators, etc."]
def «第三十四条の十六第二項第二十二号の業務» (w : «第三十四条の十六の事実») (u : Ref «業務») : Prop :=
  «第十七条の三第一項第二十二号の業務» w.«to第十七条の三の事実» u

instance (w : «第三十四条の十六の事実») (u : Ref «業務») : Decidable («第三十四条の十六第二項第二十二号の業務» w u) := by
  unfold «第三十四条の十六第二項第二十二号の業務»; infer_instance

/-- 第二項第二十三号: 自らを子会社とする保険会社のために投資を行う業務。 -/
@[provision "34_16/2/23", term "自らを子会社とする保険会社のために投資を行う業務" en "business of investing for the insurance company having it as a subsidiary"]
def «第三十四条の十六第二項第二十三号の業務» (w : «第三十四条の十六の事実») (u : Ref «業務») : Prop :=
  «第十七条の三第一項第二十三号の業務» w.«to第十七条の三の事実» u

instance (w : «第三十四条の十六の事実») (u : Ref «業務») : Decidable («第三十四条の十六第二項第二十三号の業務» w u) := by
  unfold «第三十四条の十六第二項第二十三号の業務»; infer_instance

/-- 第二項第二十四号: p が、会社 c の兄弟銀行等（自らを子会社とする銀行持株会社の子会社である銀行、長期信用銀行又は保険
会社）である。銀行持株会社はこの状況の人から探す。 -/
@[provision "34_16/2/24", term "自らを子会社とする銀行持株会社の子会社である銀行、長期信用銀行又は保険会社（以下この号において「兄弟銀行等」という" en "a bank, long-term credit bank or insurance company that is a subsidiary of the bank holding company having it as a subsidiary (\"sister bank, etc.\")"]
def «第三十四条の十六第二項第二十四号_兄弟銀行等» (w : «第三十四条の十六の事実») (c p : Ref «民法».«人») : Prop :=
  «第十七条の三第一項第二十四号_銀行長期信用銀行又は保険会社» w.«to第十七条の三の事実» p ∧
    ∃ h ∈ w.«この状況の人», «銀行持株会社» w.«to持株会社の事実» h ∧
      «子会社» w.«to子会社の事実» h c ∧ «子会社» w.«to子会社の事実» h p

instance (w : «第三十四条の十六の事実») (c p : Ref «民法».«人») :
    Decidable («第三十四条の十六第二項第二十四号_兄弟銀行等» w c p) := by
  unfold «第三十四条の十六第二項第二十四号_兄弟銀行等»; infer_instance

/-- 第二項第二十四号に掲げる業務（業務の相手方が、業務を営む者の兄弟銀行等である。）。 -/
@[provision "34_16/2/24", term "自らを子会社とする銀行持株会社の子会社である銀行、長期信用銀行又は保険会社（以下この号において「兄弟銀行等」という。）が資金の貸付けその他の信用供与に係る債権の回収のために担保権を実行する必要がある場合に、当該兄弟銀行等のために当該債権の担保の目的となつている財産を適正な価格で購入し、並びに購入した財産の所有及び管理その他当該財産に関し必要となる事務を行う業務" en "business of purchasing, at an appropriate price, property that is the object of security for claims, for a sister bank etc. (a bank, long-term credit bank or insurance company that is a subsidiary of the bank holding company having it as a subsidiary) where the sister bank etc. needs to enforce security interests to collect claims relating to loans and other credit, and of owning and managing the purchased property and other affairs necessary for it"]
def «第三十四条の十六第二項第二十四号の業務» (w : «第三十四条の十六の事実») (u : Ref «業務») : Prop :=
  «第三十四条の十六_業務の記述».«兄弟銀行等のための担保財産の購入及び管理» ∈ w.«第三十四条の十六_業務が該当する本条の記述» u ∧
    w.«第三十四条の十六_担保権を実行する必要がある場合に行う» u = true ∧
    w.«第三十四条の十六_財産を適正な価格で購入する» u = true ∧
    «第三十四条の十六第二項第二十四号_兄弟銀行等» w (w.«業務を営む者» u) (w.«第十三条の二の五_業務の相手方» u)

instance (w : «第三十四条の十六の事実») (u : Ref «業務») : Decidable («第三十四条の十六第二項第二十四号の業務» w u) := by
  unfold «第三十四条の十六第二項第二十四号の業務»; infer_instance

/-- 第二項第二十五号: その他前各号に掲げる業務に準ずるものとして金融庁長官が定める業務（金融庁長官の定めに委ねられる。）。 -/
@[provision "34_16/2/25", term "その他前各号に掲げる業務に準ずるものとして金融庁長官が定める業務" en "business specified by the Commissioner of the Financial Services Agency as equivalent to the businesses in the preceding items" status "delegated"]
def «第三十四条の十六第二項第二十五号の業務» (w : «第三十四条の十六の事実») (u : Ref «業務») : Prop :=
  .«第三十四条の十六第二項各号に準ずるものとして金融庁長官が定める業務» ∈ w.«第三十四条の十六_業務が該当する本条の記述» u

instance (w : «第三十四条の十六の事実») (u : Ref «業務») : Decidable («第三十四条の十六第二項第二十五号の業務» w u) := by
  unfold «第三十四条の十六第二項第二十五号の業務»; infer_instance

/-- 第二項第一号から第二十五号までに掲げる業務。 -/
@[provision "34_16/2/26", term "前各号に掲げる業務" en "the businesses listed in the preceding items"]
def «第三十四条の十六第二項第一号から第二十五号までの業務» (w : «第三十四条の十六の事実») (u : Ref «業務») : Prop :=
  «第三十四条の十六第二項第一号の業務» w u ∨ «第三十四条の十六第二項第二号の業務» w u ∨
  «第三十四条の十六第二項第三号の業務» w u ∨ «第三十四条の十六第二項第四号の業務» w u ∨
  «第三十四条の十六第二項第五号の業務» w u ∨ «第三十四条の十六第二項第六号の業務» w u ∨
  «第三十四条の十六第二項第七号の業務» w u ∨ «第三十四条の十六第二項第八号の業務» w u ∨
  «第三十四条の十六第二項第九号の業務» w u ∨ «第三十四条の十六第二項第十号の業務» w u ∨
  «第三十四条の十六第二項第十一号の業務» w u ∨ «第三十四条の十六第二項第十二号の業務» w u ∨
  «第三十四条の十六第二項第十三号の業務» w u ∨ «第三十四条の十六第二項第十四号の業務» w u ∨
  «第三十四条の十六第二項第十五号の業務» w u ∨ «第三十四条の十六第二項第十六号の業務» w u ∨
  «第三十四条の十六第二項第十七号の業務» w u ∨ «第三十四条の十六第二項第十八号の業務» w u ∨
  «第三十四条の十六第二項第十九号の業務» w u ∨ «第三十四条の十六第二項第二十号の業務» w u ∨
  «第三十四条の十六第二項第二十一号の業務» w u ∨ «第三十四条の十六第二項第二十二号の業務» w u ∨
  «第三十四条の十六第二項第二十三号の業務» w u ∨ «第三十四条の十六第二項第二十四号の業務» w u ∨
  «第三十四条の十六第二項第二十五号の業務» w u

instance (w : «第三十四条の十六の事実») (u : Ref «業務») :
    Decidable («第三十四条の十六第二項第一号から第二十五号までの業務» w u) := by
  unfold «第三十四条の十六第二項第一号から第二十五号までの業務»; infer_instance

/-- 第二項第二十六号: 前各号に掲げる業務に附帯する業務（当該各号に掲げる業務を営む者が営むものに限る。第十七条の三の
附帯の対象の事実による。）。 -/
@[provision "34_16/2/26", term "前各号に掲げる業務に附帯する業務（当該各号に掲げる業務を営む者が営むものに限る。）" en "business incidental to the businesses listed in the preceding items (limited to what is carried on by the person carrying on the business listed in those items)"]
def «第三十四条の十六第二項第二十六号の業務» (w : «第三十四条の十六の事実») (u : Ref «業務») : Prop :=
  ∃ m ∈ «第十七条の三_附帯の対象となる業務» w.«to第十七条の三の事実» u,
    «第三十四条の十六第二項第一号から第二十五号までの業務» w m

instance (w : «第三十四条の十六の事実») (u : Ref «業務») : Decidable («第三十四条の十六第二項第二十六号の業務» w u) := by
  unfold «第三十四条の十六第二項第二十六号の業務»; infer_instance

/-- 第二項: 法第五十二条の二十三第一項第十号イに規定する内閣府令で定めるもの（銀行持株会社の子会社の従属業務）は、次に
掲げる業務とする。 -/
@[provision "34_16/2", term "法第五十二条の二十三第一項第十号イに規定する内閣府令で定めるものは、次に掲げる業務とする" en "what is specified by Cabinet Office Order under Article 52-23(1)(x)(a) of the Act is the following businesses", defines «銀行法».«第五十二条の二十三第一項第十号イの業務»]
def «第三十四条の十六第二項の業務» (w : «第三十四条の十六の事実») (u : Ref «業務») : Prop :=
  «第三十四条の十六第二項第一号から第二十五号までの業務» w u ∨ «第三十四条の十六第二項第二十六号の業務» w u

instance (w : «第三十四条の十六の事実») (u : Ref «業務») : Decidable («第三十四条の十六第二項の業務» w u) := by
  unfold «第三十四条の十六第二項の業務»; infer_instance

/-- 第一項（法第五十二条の二十三第一項第十号括弧書）: 会社 c が、その営む従属業務（第二項の業務）を、当該銀行持株会社、
その子会社（銀行並びに同項第一号、第一号の二及び第六号に掲げる会社に限る。）その他これらに類する者として内閣府令で
定めるもの（第一項の者）の営む業務のために営んでいる。 -/
@[provision "34_16/1", term "法第五十二条の二十三第一項第十号に規定する当該銀行持株会社又はその子会社に類する者として内閣府令で定めるものは、当該銀行持株会社の子会社等（法第五十二条の二十五に規定する子会社等をいい、当該子会社を除く。）とする" en "what is specified by Cabinet Office Order under Article 52-23(1)(x) of the Act as persons similar to the bank holding company or its subsidiaries is the subsidiary companies etc. of the bank holding company (excluding those subsidiaries)", defines «銀行法».«第五十二条の二十三第一項第十号に掲げる会社»]
def «第三十四条の十六第一項_銀行持株会社その他内閣府令で定めるものの営む業務のために営んでいる»
    (w : «第三十四条の十六の事実») («当該銀行持株会社» c : Ref «民法».«人») : Prop :=
  ∀ u ∈ w.«第十七条の二_会社が営む業務» c,
    «第三十四条の十六第二項の業務» w u →
      «第三十四条の十六_当該銀行持株会社等の営む業務のために営む» w «当該銀行持株会社» u

instance (w : «第三十四条の十六の事実») (h c : Ref «民法».«人») :
    Decidable («第三十四条の十六第一項_銀行持株会社その他内閣府令で定めるものの営む業務のために営んでいる» w h c) := by
  unfold «第三十四条の十六第一項_銀行持株会社その他内閣府令で定めるものの営む業務のために営んでいる»; infer_instance


/-! ## 第三項（新たな事業分野を開拓する会社） -/

/-- 第三項: 法第五十二条の二十三第一項第十一号に規定する内閣府令で定める会社は、第十七条の二第五項に規定する会社（上場
会社等以外の新事業活動を行う中小企業者であつて、設立の日又は新事業活動開始日以後二十年を経過していない会社）とする。 -/
@[provision "34_16/3", term "法第五十二条の二十三第一項第十一号に規定する内閣府令で定める会社は、第十七条の二第五項に規定する会社とする" en "the companies specified by Cabinet Office Order under Article 52-23(1)(xi) of the Act are the companies prescribed in Article 17-2(5)"]
def «第三十四条の十六第三項の会社» (w : «第三十四条の十六の事実») (p : Ref «民法».«人») («判断の日» : Date) : Prop :=
  «第十七条の二第五項の会社» w.«to第十七条の二の事実» p «判断の日»

instance (w : «第三十四条の十六の事実») (p : Ref «民法».«人») (t : Date) : Decidable («第三十四条の十六第三項の会社» w p t) := by
  unfold «第三十四条の十六第三項の会社»; infer_instance


/-! ## 第四項（経営の向上に相当程度寄与すると認められる新たな事業活動を行う会社） -/

/-- 第四項第一号括弧書: 第十七条の二第六項第九号に掲げる会社（当該銀行持株会社の子会社である銀行又は当該銀行の子会社が
当該会社の議決権を取得する場合に限る。同号の「当該銀行」は議決権を取得する当該銀行とする。）。 -/
@[provision "34_16/4/1", term "同項第九号に掲げる会社にあつては、当該銀行持株会社の子会社である銀行又は当該銀行の子会社が当該会社の議決権を取得する場合に限る" en "for companies listed in item (ix) of that paragraph, limited to where a bank that is a subsidiary of the bank holding company or a subsidiary of that bank acquires the voting rights of the company"]
def «第三十四条の十六第四項第一号_第十七条の二第六項第九号の会社» (w : «第三十四条の十六の事実»)
    («当該銀行持株会社» p : Ref «民法».«人») («日» : Date) : Prop :=
  ∃ b ∈ w.«この状況の人», «銀行» w.«to銀行の事実» b ∧ «子会社» w.«to子会社の事実» «当該銀行持株会社» b ∧
    (∃ a ∈ w.«第十七条の二_議決権の取得» p,
      w.«第十七条の四_取得し又は株式等を所有する者» (w.«第十七条の二_取得の事由» a) ∈
        «当該銀行又はその子会社» w.«to子会社の事実» b) ∧
    «第十七条の二第六項第九号の会社» w.«to第十七条の二の事実» b p «日»

instance (w : «第三十四条の十六の事実») (h p : Ref «民法».«人») (t : Date) :
    Decidable («第三十四条の十六第四項第一号_第十七条の二第六項第九号の会社» w h p t) := by
  unfold «第三十四条の十六第四項第一号_第十七条の二第六項第九号の会社»; infer_instance

/-- 第四項第一号: 第十七条の二第六項第一号から第十号までに掲げる会社（同項第九号に掲げる会社にあつては、当該銀行持株会社の
子会社である銀行又は当該銀行の子会社が当該会社の議決権を取得する場合に限る。）。 -/
@[provision "34_16/4/1", term "第十七条の二第六項第一号から第十号までに掲げる会社（同項第九号に掲げる会社にあつては、当該銀行持株会社の子会社である銀行又は当該銀行の子会社が当該会社の議決権を取得する場合に限る。）" en "companies listed in Article 17-2(6)(i) to (x) (for companies in item (ix), limited to where a bank that is a subsidiary of the bank holding company or a subsidiary of that bank acquires its voting rights)"]
def «第三十四条の十六第四項第一号の会社» (w : «第三十四条の十六の事実») («当該銀行持株会社» p : Ref «民法».«人»)
    («日» : Date) : Prop :=
  «第十七条の二第六項第一号の会社» w.«to第十七条の二の事実» p «日» ∨
    «第十七条の二第六項第二号の会社» w.«to第十七条の二の事実» p «日» ∨
    «第十七条の二第六項第三号の会社» w.«to第十七条の二の事実» p «日» ∨
    «第十七条の二第六項第四号の会社» w.«to第十七条の二の事実» p «日» ∨
    «第十七条の二第六項第五号の会社» w.«to第十七条の二の事実» p «日» ∨
    «第十七条の二第六項第六号の会社» w.«to第十七条の二の事実» p «日» ∨
    «第十七条の二第六項第七号の会社» w.«to第十七条の二の事実» p «日» ∨
    «第十七条の二第六項第八号の会社» w.«to第十七条の二の事実» p «日» ∨
    «第三十四条の十六第四項第一号_第十七条の二第六項第九号の会社» w «当該銀行持株会社» p «日» ∨
    «第十七条の二第六項第十号の会社» w.«to第十七条の二の事実» p «日»

instance (w : «第三十四条の十六の事実») (h p : Ref «民法».«人») (t : Date) :
    Decidable («第三十四条の十六第四項第一号の会社» w h p t) := by
  unfold «第三十四条の十六第四項第一号の会社»; infer_instance

/-- 第四項第二号イ: 官公署。 -/
@[provision "34_16/4/2/1", term "官公署" en "government agencies"]
def «第三十四条の十六第四項第二号イの者» (w : «第三十四条の十六の事実») (k : Ref «民法».«人») : Prop :=
  «第十七条の二第六項第九号イの者» w.«to第十七条の二の事実» k

instance (w : «第三十四条の十六の事実») (k : Ref «民法».«人») : Decidable («第三十四条の十六第四項第二号イの者» w k) := by
  unfold «第三十四条の十六第四項第二号イの者»; infer_instance

/-- 第四項第二号ロ: 商工会又は商工会議所。 -/
@[provision "34_16/4/2/2", term "商工会又は商工会議所" en "societies of commerce and industry or chambers of commerce and industry"]
def «第三十四条の十六第四項第二号ロの者» (w : «第三十四条の十六の事実») (k : Ref «民法».«人») : Prop :=
  «第十七条の二第六項第九号ロの者» w.«to第十七条の二の事実» k

instance (w : «第三十四条の十六の事実») (k : Ref «民法».«人») : Decidable («第三十四条の十六第四項第二号ロの者» w k) := by
  unfold «第三十四条の十六第四項第二号ロの者»; infer_instance

/-- 第四項第二号ハ: イ又はロに準ずるもの。 -/
@[provision "34_16/4/2/3", term "イ又はロに準ずるもの" en "those equivalent to (a) or (b)"]
def «第三十四条の十六第四項第二号ハの者» (w : «第三十四条の十六の事実») (k : Ref «民法».«人») : Prop :=
  «第十七条の二第六項第九号ハの者» w.«to第十七条の二の事実» k

instance (w : «第三十四条の十六の事実») (k : Ref «民法».«人») : Decidable («第三十四条の十六第四項第二号ハの者» w k) := by
  unfold «第三十四条の十六第四項第二号ハの者»; infer_instance

/-- 第四項第二号ニ: 弁護士、弁護士法人又は弁護士・外国法事務弁護士共同法人。 -/
@[provision "34_16/4/2/4", term "弁護士、弁護士法人又は弁護士・外国法事務弁護士共同法人" en "attorneys, legal professional corporations or attorney/foreign lawyer joint corporations"]
def «第三十四条の十六第四項第二号ニの者» (w : «第三十四条の十六の事実») (k : Ref «民法».«人») : Prop :=
  «第十七条の二第六項第九号ニの者» w.«to第十七条の二の事実» k

instance (w : «第三十四条の十六の事実») (k : Ref «民法».«人») : Decidable («第三十四条の十六第四項第二号ニの者» w k) := by
  unfold «第三十四条の十六第四項第二号ニの者»; infer_instance

/-- 第四項第二号ホ: 公認会計士又は監査法人。 -/
@[provision "34_16/4/2/5", term "公認会計士又は監査法人" en "certified public accountants or audit firms"]
def «第三十四条の十六第四項第二号ホの者» (w : «第三十四条の十六の事実») (k : Ref «民法».«人») : Prop :=
  «第十七条の二第六項第九号ホの者» w.«to第十七条の二の事実» k

instance (w : «第三十四条の十六の事実») (k : Ref «民法».«人») : Decidable («第三十四条の十六第四項第二号ホの者» w k) := by
  unfold «第三十四条の十六第四項第二号ホの者»; infer_instance

/-- 第四項第二号ヘ: 税理士又は税理士法人。 -/
@[provision "34_16/4/2/6", term "税理士又は税理士法人" en "certified public tax accountants or tax accountant corporations"]
def «第三十四条の十六第四項第二号ヘの者» (w : «第三十四条の十六の事実») (k : Ref «民法».«人») : Prop :=
  «第十七条の二第六項第九号ヘの者» w.«to第十七条の二の事実» k

instance (w : «第三十四条の十六の事実») (k : Ref «民法».«人») : Decidable («第三十四条の十六第四項第二号ヘの者» w k) := by
  unfold «第三十四条の十六第四項第二号ヘの者»; infer_instance

/-- 第四項第二号ト: 他の事業者等の経営に関する相談に応ずる業務を営む会社（当該銀行持株会社の子会社等（法第五十二条の
二十五に規定する子会社等をいう。）以外の会社に限る。）。 -/
@[provision "34_16/4/2/7", term "他の事業者等の経営に関する相談に応ずる業務を営む会社（当該銀行持株会社の子会社等（法第五十二条の二十五に規定する子会社等をいう。）以外の会社に限る。）" en "companies carrying on the business of consulting on the management of other business operators, etc. (limited to companies other than subsidiary companies etc. of the bank holding company)"]
def «第三十四条の十六第四項第二号トの者» (w : «第三十四条の十六の事実») («当該銀行持株会社» k : Ref «民法».«人») : Prop :=
  «会社» w.«to人及び法人の事実» k ∧
    w.«第十七条の二_他の事業者等の経営に関する相談に応ずる業務を営む» k = true ∧
    ¬ «第五十二条の二十五の子会社等»
      { w.«to第三十四条の二十三の事実».«to第五十二条の二十五の銀行持株会社の事実» with
        «第五十二条の二十五の内閣府令で定める特殊の関係のある会社» :=
          «第三十四条の二十三_特殊の関係のある会社の一覧» w.«to第三十四条の二十三の事実» }
      «当該銀行持株会社» k

instance (w : «第三十四条の十六の事実») (h k : Ref «民法».«人») : Decidable («第三十四条の十六第四項第二号トの者» w h k) := by
  unfold «第三十四条の十六第四項第二号トの者»; infer_instance

/-- 第四項第二号イからトまで: いずれかに該当するもの。 -/
@[provision "34_16/4/2", term "次のいずれかに該当するもの" en "those falling under any of the following"]
def «第三十四条の十六第四項第二号イからトまでのいずれかに該当するもの» (w : «第三十四条の十六の事実»)
    («当該銀行持株会社» k : Ref «民法».«人») : Prop :=
  «第三十四条の十六第四項第二号イの者» w k ∨ «第三十四条の十六第四項第二号ロの者» w k ∨
    «第三十四条の十六第四項第二号ハの者» w k ∨ «第三十四条の十六第四項第二号ニの者» w k ∨
    «第三十四条の十六第四項第二号ホの者» w k ∨ «第三十四条の十六第四項第二号ヘの者» w k ∨
    «第三十四条の十六第四項第二号トの者» w «当該銀行持株会社» k

instance (w : «第三十四条の十六の事実») (h k : Ref «民法».«人») :
    Decidable («第三十四条の十六第四項第二号イからトまでのいずれかに該当するもの» w h k) := by
  unfold «第三十四条の十六第四項第二号イからトまでのいずれかに該当するもの»; infer_instance

/-- 第四項第二号: 会社 p に対する金銭債権を有する銀行等（当該銀行等がない場合にあつては、銀行持株会社又はその子会社が
当該会社の議決権を取得するときにおける当該銀行持株会社）が、関与した者の中にある。 -/
@[provision "34_16/4/2", term "当該会社に対する金銭債権を有する銀行等（当該銀行等がない場合にあつては、銀行持株会社又はその子会社が当該会社の議決権を取得するときにおける当該銀行持株会社）" "が関与して" en "a bank etc. holding monetary claims against the company (or, where there is none, the bank holding company at the time it or its subsidiary acquires the voting rights) has been involved"]
def «第三十四条の十六第四項第二号_金銭債権を有する銀行等が関与した» (w : «第三十四条の十六の事実»)
    («当該銀行持株会社» p : Ref «民法».«人») («関与した者» : List (Ref «民法».«人»)) : Prop :=
  if ∃ q ∈ w.«この状況の人», «第十七条の二第六項第九号_金銭債権を有する銀行等» w.«to第十七条の二の事実» p q then
    ∃ q ∈ w.«この状況の人», «第十七条の二第六項第九号_金銭債権を有する銀行等» w.«to第十七条の二の事実» p q ∧
      q ∈ «関与した者»
  else «当該銀行持株会社» ∈ «関与した者»

instance (w : «第三十四条の十六の事実») (h p : Ref «民法».«人») (ks : List (Ref «民法».«人»)) :
    Decidable («第三十四条の十六第四項第二号_金銭債権を有する銀行等が関与した» w h p ks) := by
  unfold «第三十四条の十六第四項第二号_金銭債権を有する銀行等が関与した»; infer_instance

/-- 第四項第二号: 金銭債権を有する銀行等（ない場合は当該銀行持株会社）及びイからトまでのいずれかに該当するものが関与して
策定した合理的な経営改善のための計画（特定金融機関等が当該会社に対してその事業に必要な資金を出資することを内容とするもの
であつて、当該出資により相当の期間内に当該会社の経営の状況が改善されることが見込まれるものに限る。）を実施している会社。 -/
@[provision "34_16/4/2", term "当該会社に対する金銭債権を有する銀行等（当該銀行等がない場合にあつては、銀行持株会社又はその子会社が当該会社の議決権を取得するときにおける当該銀行持株会社）及び次のいずれかに該当するものが関与して策定した合理的な経営改善のための計画（特定金融機関等が当該会社に対してその事業に必要な資金を出資することを内容とするものであつて、当該出資により相当の期間内に当該会社の経営の状況が改善されることが見込まれるものに限る。）を実施している会社" en "a company implementing a reasonable plan for business improvement formulated with the involvement of a bank etc. holding monetary claims against it (or, where there is none, the bank holding company) and any of the following (limited to a plan whose content is that specified financial institutions etc. invest funds necessary for its business, by which its business condition is expected to improve within a reasonable period)"]
def «第三十四条の十六第四項第二号の会社» (w : «第三十四条の十六の事実») («当該銀行持株会社» p : Ref «民法».«人»)
    («日» : Date) : Prop :=
  ∃ g ∈ w.«第十七条の二_実施している第六項第九号の計画» p «日»,
    «第十七条の二第六項第九号_合理的な経営改善のための計画» w.«to第十七条の二の事実» g ∧
    «第三十四条の十六第四項第二号_金銭債権を有する銀行等が関与した» w «当該銀行持株会社» p
      (w.«第十七条の二第六項第九号_策定に関与した者» g) ∧
    (∃ k ∈ w.«第十七条の二第六項第九号_策定に関与した者» g,
      «第三十四条の十六第四項第二号イからトまでのいずれかに該当するもの» w «当該銀行持株会社» k) ∧
    «第十七条の二_特定金融機関等» w.«to第十七条の二の事実» (w.«第十七条の二第六項第九号_出資する者» g) ∧
    «第十七条の二第六項第九号_改善が見込まれる» w.«to第十七条の二の事実» g

instance (w : «第三十四条の十六の事実») (h p : Ref «民法».«人») (t : Date) :
    Decidable («第三十四条の十六第四項第二号の会社» w h p t) := by
  unfold «第三十四条の十六第四項第二号の会社»; infer_instance

/-- 第四項: 法第五十二条の二十三第一項第十二号に規定する内閣府令で定める会社は、次の各号のいずれかに該当する会社であつて、
上場会社等以外の会社（第一号に該当する会社のうち第十七条の二第六項第十号に該当する会社にあつては、上場会社等を含む。）
とする。 -/
@[provision "34_16/4", term "法第五十二条の二十三第一項第十二号に規定する内閣府令で定める会社は、次の各号のいずれかに該当する会社であつて、上場会社等以外の会社（第一号に該当する会社のうち第十七条の二第六項第十号に該当する会社にあつては、上場会社等を含む。）とする" en "the companies specified by Cabinet Office Order under Article 52-23(1)(xii) of the Act are companies falling under any of the following items, other than listed companies etc. (including listed companies etc. for companies under item 1 that fall under Article 17-2(6)(x))"]
def «第三十四条の十六第四項の会社» (w : «第三十四条の十六の事実») («当該銀行持株会社» p : Ref «民法».«人»)
    («判断の日» : Date) : Prop :=
  «会社» w.«to人及び法人の事実» p ∧
    (((«第三十四条の十六第四項第一号の会社» w «当該銀行持株会社» p «判断の日» ∨
          «第三十四条の十六第四項第二号の会社» w «当該銀行持株会社» p «判断の日») ∧
        ¬ «第十七条の二_上場会社等» w.«to第十七条の二の事実» p «判断の日») ∨
      «第十七条の二第六項第十号の会社» w.«to第十七条の二の事実» p «判断の日»)

instance (w : «第三十四条の十六の事実») (h p : Ref «民法».«人») (t : Date) :
    Decidable («第三十四条の十六第四項の会社» w h p t) := by
  unfold «第三十四条の十六第四項の会社»; infer_instance


/-! ## 第五項（第十二号の事業に係る計画の要件） -/

/-- 第五項第一号: 銀行等による人的な又は財政上の支援その他の当該銀行等が行う事業の再生のための支援をその内容に含む
事業計画（法第五十二条の二十三第一項第十二号の事業に係る計画）が作成されていること。 -/
@[provision "34_16/5/1", term "銀行等による人的な又は財政上の支援その他の当該銀行等が行う事業の再生のための支援をその内容に含む事業計画（法第五十二条の二十三第一項第十二号の事業に係る計画をいう。）が作成されていること" en "a business plan (a plan relating to the business in Article 52-23(1)(xii) of the Act) whose content includes support for business revitalization by a bank etc., such as personnel or financial support, has been prepared"]
def «第三十四条の十六第五項第一号の要件» (w : «第三十四条の十六の事実») (g : Ref «第十七条の二_事業計画») : Prop :=
  «第十七条の二第七項第一号の要件» w.«to第十七条の二の事実» g

instance (w : «第三十四条の十六の事実») (g : Ref «第十七条の二_事業計画») :
    Decidable («第三十四条の十六第五項第一号の要件» w g) := by
  unfold «第三十四条の十六第五項第一号の要件»; infer_instance

/-- 第五項第二号: 前号の事業計画について、前項第二号イからトまでのいずれかに該当するものが関与して策定していること。 -/
@[provision "34_16/5/2", term "前号の事業計画について、前項第二号イからトまでのいずれかに該当するものが関与して策定していること" en "the business plan in the preceding item has been formulated with the involvement of any of those in paragraph 4, item 2 (a) to (g)"]
def «第三十四条の十六第五項第二号の要件» (w : «第三十四条の十六の事実») («当該銀行持株会社» : Ref «民法».«人»)
    (g : Ref «第十七条の二_事業計画») : Prop :=
  ∃ k ∈ w.«第十七条の二_事業計画の策定に関与した者» g,
    «第三十四条の十六第四項第二号イからトまでのいずれかに該当するもの» w «当該銀行持株会社» k

instance (w : «第三十四条の十六の事実») (h : Ref «民法».«人») (g : Ref «第十七条の二_事業計画») :
    Decidable («第三十四条の十六第五項第二号の要件» w h g) := by
  unfold «第三十四条の十六第五項第二号の要件»; infer_instance

/-- 第五項: 法第五十二条の二十三第一項第十二号に規定する内閣府令で定める要件は、銀行持株会社又はその子会社が前項に規定
する会社（第十七条の二第六項第十号に掲げる会社に該当するものを除く。）の議決権を取得する場合において、次に掲げる要件の
いずれにも該当することとする。 -/
@[provision "34_16/5", term "法第五十二条の二十三第一項第十二号に規定する内閣府令で定める要件は、銀行持株会社又はその子会社が前項に規定する会社（第十七条の二第六項第十号に掲げる会社に該当するものを除く。）の議決権を取得する場合において、次に掲げる要件のいずれにも該当することとする" en "the requirements specified by Cabinet Office Order under Article 52-23(1)(xii) of the Act are that, where the bank holding company or its subsidiary acquires voting rights of a company in the preceding paragraph (excluding those in Article 17-2(6)(x)), all the following requirements are met", defines «銀行法».«計画又は措置が内閣府令で定める要件に該当する»]
def «第三十四条の十六第五項の要件» (w : «第三十四条の十六の事実») («当該銀行持株会社» p : Ref «民法».«人»)
    («判断の日» : Date) : Prop :=
  «第三十四条の十六第四項の会社» w «当該銀行持株会社» p «判断の日» ∧
    ¬ «第十七条の二第六項第十号の会社» w.«to第十七条の二の事実» p «判断の日» ∧
    ∃ g ∈ w.«第十七条の二_第十三号の事業に係る計画» p «判断の日»,
      «第三十四条の十六第五項第一号の要件» w g ∧ «第三十四条の十六第五項第二号の要件» w «当該銀行持株会社» g

instance (w : «第三十四条の十六の事実») (h p : Ref «民法».«人») (t : Date) :
    Decidable («第三十四条の十六第五項の要件» w h p t) := by
  unfold «第三十四条の十六第五項の要件»; infer_instance


/-! ## 第六項（地域の活性化に資すると認められる事業活動を行う会社） -/

/-- 第六項第一号イ: 当該銀行持株会社又はその子会社が当該投資事業有限責任組合の組合員となつているもの（第十七条の二第八項
第一号イの「当該銀行又はその子会社」を当該銀行持株会社について求める。）。 -/
@[provision "34_16/6/1/1", term "当該銀行持株会社又はその子会社が当該投資事業有限責任組合の組合員となつているもの" en "one in which the bank holding company or its subsidiary is a partner of the investment limited partnership"]
def «第三十四条の十六第六項第一号イの組合» (w : «第三十四条の十六の事実») («当該銀行持株会社» : Ref «民法».«人»)
    (g : Ref «第一条の三の投資事業有限責任組合等») : Prop :=
  «第十七条の二第八項第一号イの組合» w.«to第十七条の二の事実» «当該銀行持株会社» g

instance (w : «第三十四条の十六の事実») (h : Ref «民法».«人») (g : Ref «第一条の三の投資事業有限責任組合等») :
    Decidable («第三十四条の十六第六項第一号イの組合» w h g) := by
  unfold «第三十四条の十六第六項第一号イの組合»; infer_instance

/-- 第六項第一号ロ: 当該株式会社に当該銀行持株会社又はその子会社が出資しているもの。 -/
@[provision "34_16/6/1/2", term "当該株式会社に当該銀行持株会社又はその子会社が出資しているもの" en "one where the bank holding company or its subsidiary invests in that stock company"]
def «第三十四条の十六第六項第一号ロの組合» (w : «第三十四条の十六の事実») («当該銀行持株会社» : Ref «民法».«人»)
    (g : Ref «第一条の三の投資事業有限責任組合等») : Prop :=
  «第十七条の二第八項第一号ロの組合» w.«to第十七条の二の事実» «当該銀行持株会社» g

instance (w : «第三十四条の十六の事実») (h : Ref «民法».«人») (g : Ref «第一条の三の投資事業有限責任組合等») :
    Decidable («第三十四条の十六第六項第一号ロの組合» w h g) := by
  unfold «第三十四条の十六第六項第一号ロの組合»; infer_instance

/-- 第六項第一号: 株式会社地域経済活性化支援機構法第二十二条第一項第六号に掲げる業務の実施により設立される株式会社が
無限責任組合員となる投資事業有限責任組合であつて、イ又はロに該当するものから出資を受けている会社。 -/
@[provision "34_16/6/1", term "株式会社地域経済活性化支援機構法第二十二条第一項第六号に掲げる業務の実施により設立される株式会社が無限責任組合員となる投資事業有限責任組合であつて、次のいずれかに該当するものから出資を受けている会社" en "a company receiving investment from an investment limited partnership whose general partner is a stock company established by the business in Article 22(1)(vi) of the REVIC Act and that falls under either of the following"]
def «第三十四条の十六第六項第一号の会社» (w : «第三十四条の十六の事実») («当該銀行持株会社» p : Ref «民法».«人»)
    («日» : Date) : Prop :=
  ∃ g ∈ w.«第十七条の二_出資を受けている組合» p «日»,
    «第一条の三_投資事業有限責任組合» w.«to第一条の三_投資事業有限責任組合等の事実» g ∧
    «第十七条の二第八項第一号_機構の株式会社が無限責任組合員である» w.«to第十七条の二の事実» g ∧
    («第三十四条の十六第六項第一号イの組合» w «当該銀行持株会社» g ∨
      «第三十四条の十六第六項第一号ロの組合» w «当該銀行持株会社» g)

instance (w : «第三十四条の十六の事実») (h p : Ref «民法».«人») (t : Date) :
    Decidable («第三十四条の十六第六項第一号の会社» w h p t) := by
  unfold «第三十四条の十六第六項第一号の会社»; infer_instance

/-- 第六項第二号: 事業の再生又は地域の特性を生かした新たな事業の創出その他の地域経済の活性化に資する事業活動を行うことを
目的とした会社であつて、第四項第二号イからトまでのいずれかに該当するものが関与して策定した事業計画を実施している会社。 -/
@[provision "34_16/6/2", term "事業の再生又は地域の特性を生かした新たな事業の創出その他の地域経済の活性化に資する事業活動を行うことを目的とした会社であつて、第四項第二号イからトまでのいずれかに該当するものが関与して策定した事業計画を実施している会社" en "a company aiming at business activities contributing to revitalization of the regional economy, such as business revitalization or creation of new business making use of regional characteristics, and implementing a business plan formulated with the involvement of any of those in paragraph 4, item 2 (a) to (g)"]
def «第三十四条の十六第六項第二号の会社» (w : «第三十四条の十六の事実») («当該銀行持株会社» p : Ref «民法».«人»)
    («日» : Date) : Prop :=
  «第十七条の二第八項第二号_地域経済の活性化を目的とする» w.«to第十七条の二の事実» p «日» ∧
    ∃ g ∈ w.«第十七条の二_実施している第八項第二号の事業計画» p «日»,
      ∃ k ∈ w.«第十七条の二_事業計画の策定に関与した者» g,
        «第三十四条の十六第四項第二号イからトまでのいずれかに該当するもの» w «当該銀行持株会社» k

instance (w : «第三十四条の十六の事実») (h p : Ref «民法».«人») (t : Date) :
    Decidable («第三十四条の十六第六項第二号の会社» w h p t) := by
  unfold «第三十四条の十六第六項第二号の会社»; infer_instance

/-- 第六項: 法第五十二条の二十三第一項第十三号に規定する内閣府令で定める会社は、上場会社等以外の会社であつて、次の各号の
いずれかに該当する会社又は事業の再生の計画の作成に株式会社地域経済活性化支援機構が関与している会社とする。 -/
@[provision "34_16/6", term "法第五十二条の二十三第一項第十三号に規定する内閣府令で定める会社は、上場会社等以外の会社であつて、次の各号のいずれかに該当する会社又は事業の再生の計画の作成に株式会社地域経済活性化支援機構が関与している会社とする" en "the companies specified by Cabinet Office Order under Article 52-23(1)(xiii) of the Act are companies other than listed companies etc. that fall under any of the following items, or in whose preparation of a business revitalization plan the Regional Economy Vitalization Corporation of Japan is involved"]
def «第三十四条の十六第六項の会社» (w : «第三十四条の十六の事実») («当該銀行持株会社» p : Ref «民法».«人»)
    («判断の日» : Date) : Prop :=
  «会社» w.«to人及び法人の事実» p ∧ ¬ «第十七条の二_上場会社等» w.«to第十七条の二の事実» p «判断の日» ∧
    («第三十四条の十六第六項第一号の会社» w «当該銀行持株会社» p «判断の日» ∨
      «第三十四条の十六第六項第二号の会社» w «当該銀行持株会社» p «判断の日» ∨
      «第十七条の二第八項_機構が関与している» w.«to第十七条の二の事実» p «判断の日»)

instance (w : «第三十四条の十六の事実») (h p : Ref «民法».«人») (t : Date) :
    Decidable («第三十四条の十六第六項の会社» w h p t) := by
  unfold «第三十四条の十六第六項の会社»; infer_instance


/-! ## 第七項から第九項まで（過去に該当していた会社） -/

/-- 第七項第一号: 銀行持株会社若しくはその子会社の担保権の実行による株式等の取得又は次条第一項第一号に掲げる事由による
取得。 -/
@[provision "34_16/7/1", term "銀行持株会社若しくはその子会社（子会社となる会社を含む。以下この号において同じ。）の担保権の実行による株式等の取得又は次条第一項第一号に掲げる事由" en "acquisition of shares etc. by enforcement of a security interest of the bank holding company or its subsidiary (including a company becoming a subsidiary), or the grounds listed in paragraph 1, item 1 of the following article"]
def «第三十四条の十六第七項第一号_除かれる取得» (w : «第三十四条の十六の事実») («当該銀行持株会社» : Ref «民法».«人»)
    (e : Ref «子会社化の事由») : Prop :=
  (w.«第十七条の四_次に掲げる事由である» e = true ∧ w.«第十七条の四_事由の類型» e = .«担保権の実行による株式等の取得») ∨
    «第三十四条の十七第一項第一号の事由» w.«to第十七条の四の事実» «当該銀行持株会社» e

instance (w : «第三十四条の十六の事実») (h : Ref «民法».«人») (e : Ref «子会社化の事由») :
    Decidable («第三十四条の十六第七項第一号_除かれる取得» w h e) := by
  unfold «第三十四条の十六第七項第一号_除かれる取得»; infer_instance

/-- 第七項第一号: 会社 p の議決権の取得のうち、担保権の実行による株式等の取得又は次条第一項第一号に掲げる事由によらずに
取得されたもの。 -/
@[provision "34_16/7/1", term "議決権を銀行持株会社若しくはその子会社（子会社となる会社を含む。以下この号において同じ。）の担保権の実行による株式等の取得又は次条第一項第一号に掲げる事由によらずに取得され" en "voting rights were acquired other than by enforcement of a security interest of the bank holding company or its subsidiary or the grounds listed in paragraph 1, item 1 of the following article"]
def «第三十四条の十六第七項第一号_算入する取得» (w : «第三十四条の十六の事実») («当該銀行持株会社» p : Ref «民法».«人») :
    List (Ref «第十七条の二の議決権の取得») :=
  (w.«第十七条の二_議決権の取得» p).filter
    (fun a => !decide («第三十四条の十六第七項第一号_除かれる取得» w «当該銀行持株会社» (w.«第十七条の二_取得の事由» a)))

/-- 第七項第一号: 議決権が担保権の実行による株式等の取得又は次条第一項第一号に掲げる事由によらずに取得された時（二回以上
にわたり取得された場合にあつては、最後に取得された時）。それらによらない取得の日のうち最も遅い日であり、その後に議決権が
それらによらずに新たに取得されていないことはこの日が最後であることによる。 -/
@[provision "34_16/7/1", term "議決権を銀行持株会社若しくはその子会社（子会社となる会社を含む。以下この号において同じ。）の担保権の実行による株式等の取得又は次条第一項第一号に掲げる事由によらずに取得された時（当該会社の議決権が当該銀行持株会社又はその子会社により二回以上にわたり取得された場合にあつては、当該銀行持株会社若しくはその子会社の担保権の実行による株式等の取得又は同号に掲げる事由によらずに最後に取得された時）" en "the time when the voting rights were acquired other than by those means (where acquired two or more times, the time when last so acquired)"]
def «第三十四条の十六第七項第一号_最後に取得された時» (w : «第三十四条の十六の事実») («当該銀行持株会社» p : Ref «民法».«人») :
    Option Date :=
  ((«第三十四条の十六第七項第一号_算入する取得» w «当該銀行持株会社» p).map (fun a => w.«第十七条の二_取得の日» a)).foldl
    (fun m d => match m with
      | none => some d
      | some e => some (if e ≤ d then d else e)) none

/-- 第七項第一号: 議決権を銀行持株会社若しくはその子会社（子会社となる会社を含む。）の担保権の実行による株式等の取得又は
次条第一項第一号に掲げる事由によらずに取得された時（二回以上にわたり取得された場合にあつては最後に取得された時）に第三項に
規定する会社に該当していた会社であつて、その議決権がそれらによらずに新たに取得されていない会社。 -/
@[provision "34_16/7/1", term "議決権を銀行持株会社若しくはその子会社（子会社となる会社を含む。以下この号において同じ。）の担保権の実行による株式等の取得又は次条第一項第一号に掲げる事由によらずに取得された時（当該会社の議決権が当該銀行持株会社又はその子会社により二回以上にわたり取得された場合にあつては、当該銀行持株会社若しくはその子会社の担保権の実行による株式等の取得又は同号に掲げる事由によらずに最後に取得された時）に第三項に規定する会社に該当していた会社であつて、その議決権が当該銀行持株会社若しくはその子会社の担保権の実行による株式等の取得又は同号に掲げる事由によらずに新たに取得されていない会社" en "a company that, when its voting rights were acquired other than by enforcement of security interests or the grounds in paragraph 1, item 1 of the following article (when last so acquired, if acquired two or more times), fell under the companies in paragraph 3, and whose voting rights have not been newly so acquired"]
def «第三十四条の十六第七項第一号の会社» (w : «第三十四条の十六の事実») («当該銀行持株会社» p : Ref «民法».«人») : Prop :=
  ∃ d ∈ («第三十四条の十六第七項第一号_最後に取得された時» w «当該銀行持株会社» p).toList, «第三十四条の十六第三項の会社» w p d

instance (w : «第三十四条の十六の事実») (h p : Ref «民法».«人») : Decidable («第三十四条の十六第七項第一号の会社» w h p) := by
  unfold «第三十四条の十六第七項第一号の会社»; infer_instance

/-- 第七項第二号: 取得が特定子会社（法第五十二条の二十三第一項第十一号に規定する特定子会社をいう。以下この条及び第三十四条
の二十三の二第三項において同じ。）によるものである。 -/
@[provision "34_16/7/2", term "議決権を特定子会社（法第五十二条の二十三第一項第十一号に規定する特定子会社をいう。以下この条及び第三十四条の二十三の二第三項において同じ。）に取得され" en "the voting rights were acquired by a specified subsidiary company (meaning a specified subsidiary company prescribed in Article 52-23(1)(xi) of the Act)"]
def «第三十四条の十六_特定子会社による取得» (w : «第三十四条の十六の事実») («当該銀行持株会社» : Ref «民法».«人»)
    (e : Ref «子会社化の事由») : Prop :=
  «第五十二条の二十三_特定子会社» w.«to第十六条の二の事実» «当該銀行持株会社»
    (w.«第十七条の四_取得し又は株式等を所有する者» e)

instance (w : «第三十四条の十六の事実») (h : Ref «民法».«人») (e : Ref «子会社化の事由») :
    Decidable («第三十四条の十六_特定子会社による取得» w h e) := by
  unfold «第三十四条の十六_特定子会社による取得»; infer_instance

/-- 第七項第二号（第九項において準用する場合を含む。）: 議決権の取得 a から七年を経過した日以後に、判断の日までに、会社 p の
発行する株式が金融商品取引所に上場され、又は店頭売買有価証券登録原簿に登録された。 -/
@[provision "34_16/7/2", term "当該議決権を特定子会社に取得されてから七年を経過した日以後にその発行する株式が金融商品取引所に上場され、又は店頭売買有価証券登録原簿に登録された" en "on or after the day seven years have passed since the voting rights were acquired by the specified subsidiary company, its shares were listed on a financial instruments exchange or registered in the over-the-counter securities registry"]
def «第三十四条の十六第七項第二号_七年を経過した日以後に上場され又は登録された» (w : «第三十四条の十六の事実»)
    (p : Ref «民法».«人») (a : Ref «第十七条の二の議決権の取得») («判断の日» : Date) : Prop :=
  ∃ l ∈ (w.«第十七条の二_株式が上場され又は登録された日» p).toList,
    Period.lastDay (w.«第十七条の二_取得の日» a) (.years 7) < l ∧ l ≤ «判断の日»

instance (w : «第三十四条の十六の事実») (p : Ref «民法».«人») (a : Ref «第十七条の二の議決権の取得») (t : Date) :
    Decidable («第三十四条の十六第七項第二号_七年を経過した日以後に上場され又は登録された» w p a t) := by
  unfold «第三十四条の十六第七項第二号_七年を経過した日以後に上場され又は登録された»; infer_instance

/-- 第七項第二号: 議決権を特定子会社に取得された時に第三項に規定する会社に該当していた会社であつて、当該議決権を特定子会社に
取得されてから七年を経過した日以後にその発行する株式が上場され、又は登録された場合における当該会社（中小企業者に該当しなく
なつた会社を含む。判断の日に中小企業者であるかは問わない。）。 -/
@[provision "34_16/7/2", term "議決権を特定子会社（法第五十二条の二十三第一項第十一号に規定する特定子会社をいう。以下この条及び第三十四条の二十三の二第三項において同じ。）に取得された時に第三項に規定する会社に該当していた会社であつて、当該議決権を特定子会社に取得されてから七年を経過した日以後にその発行する株式が金融商品取引所に上場され、又は店頭売買有価証券登録原簿に登録された場合における当該会社（中小企業者に該当しなくなつた会社を含む。）" en "a company that fell under the companies in paragraph 3 when its voting rights were acquired by a specified subsidiary company, where its shares were listed or registered on or after the day seven years passed since that acquisition (including a company that has ceased to be a small and medium-sized enterprise)"]
def «第三十四条の十六第七項第二号の会社» (w : «第三十四条の十六の事実») («当該銀行持株会社» p : Ref «民法».«人»)
    («判断の日» : Date) : Prop :=
  ∃ a ∈ w.«第十七条の二_議決権の取得» p,
    «第三十四条の十六_特定子会社による取得» w «当該銀行持株会社» (w.«第十七条の二_取得の事由» a) ∧
    «第三十四条の十六第三項の会社» w p (w.«第十七条の二_取得の日» a) ∧
    «第三十四条の十六第七項第二号_七年を経過した日以後に上場され又は登録された» w p a «判断の日»

instance (w : «第三十四条の十六の事実») (h p : Ref «民法».«人») (t : Date) :
    Decidable («第三十四条の十六第七項第二号の会社» w h p t) := by
  unfold «第三十四条の十六第七項第二号の会社»; infer_instance

/-- 第七項: 第三項に規定する会社のほか、次に掲げる会社については、法第五十二条の二十三第一項第十一号に規定する内閣府令で
定める会社に該当するものとする。 -/
@[provision "34_16/7", term "第三項に規定する会社のほか、次に掲げる会社については、法第五十二条の二十三第一項第十一号に規定する内閣府令で定める会社に該当するものとする" en "besides the companies prescribed in paragraph 3, the following companies fall under the companies specified by Cabinet Office Order under Article 52-23(1)(xi) of the Act"]
def «第三十四条の十六第七項の会社» (w : «第三十四条の十六の事実») («当該銀行持株会社» p : Ref «民法».«人»)
    («判断の日» : Date) : Prop :=
  «第三十四条の十六第七項第一号の会社» w «当該銀行持株会社» p ∨
    «第三十四条の十六第七項第二号の会社» w «当該銀行持株会社» p «判断の日»

instance (w : «第三十四条の十六の事実») (h p : Ref «民法».«人») (t : Date) :
    Decidable («第三十四条の十六第七項の会社» w h p t) := by
  unfold «第三十四条の十六第七項の会社»; infer_instance

/-- 第八項: 前項（第二号を除く。）の規定は、第四項に規定する会社に該当していたものについて準用する。この場合において、
前項中「第五十二条の二十三第一項第十一号」とあるのは、「第五十二条の二十三第一項第十二号」と読み替えるものとする。 -/
@[provision "34_16/8", term "前項（第二号を除く。）の規定は、第四項に規定する会社に該当していたものについて準用する。この場合において、前項中「第五十二条の二十三第一項第十一号」とあるのは、「第五十二条の二十三第一項第十二号」と読み替えるものとする"
    en "Paragraph 7 (excluding item 2) applies mutatis mutandis to what fell under the companies prescribed in paragraph 4; in this case, \"Article 52-23(1)(xi)\" in paragraph 7 is read as \"Article 52-23(1)(xii)\"", entity]
structure «第三十四条の十六第八項の準用» where
  deriving Repr, DecidableEq

/-- 第八項において準用する第七項第一号: 最後に取得された時に第四項に規定する会社に該当していた会社であつて、その議決権が
新たに取得されていない会社は、法第五十二条の二十三第一項第十二号に規定する内閣府令で定める会社に該当する。 -/
@[provision "34_16/8", term "第四項に規定する会社に該当していたもの" en "what fell under the companies prescribed in paragraph 4", applies "34_16/7/1" reading "第五十二条の二十三第一項第十一号" "第五十二条の二十三第一項第十二号"]
def «第三十四条の十六第八項の会社» (w : «第三十四条の十六の事実») («当該銀行持株会社» p : Ref «民法».«人») : Prop :=
  ∃ d ∈ («第三十四条の十六第七項第一号_最後に取得された時» w «当該銀行持株会社» p).toList,
    «第三十四条の十六第四項の会社» w «当該銀行持株会社» p d

instance (w : «第三十四条の十六の事実») (h p : Ref «民法».«人») : Decidable («第三十四条の十六第八項の会社» w h p) := by
  unfold «第三十四条の十六第八項の会社»; infer_instance

/-- 第九項: 第七項の規定は、第六項に規定する会社に該当していたものについて準用する。この場合において、第七項中「第五十二条の
二十三第一項第十一号に規定する内閣府令」とあるのは「第五十二条の二十三第一項第十三号に規定する内閣府令」と、同項第二号中
「会社（中小企業者に該当しなくなつた会社を含む。）」とあるのは「会社」と読み替えるものとする。 -/
@[provision "34_16/9", term "第七項の規定は、第六項に規定する会社に該当していたものについて準用する。この場合において、第七項中「第五十二条の二十三第一項第十一号に規定する内閣府令」とあるのは「第五十二条の二十三第一項第十三号に規定する内閣府令」と、同項第二号中「会社（中小企業者に該当しなくなつた会社を含む。）」とあるのは「会社」と読み替えるものとする"
    en "Paragraph 7 applies mutatis mutandis to what fell under the companies prescribed in paragraph 6; in this case, \"Cabinet Office Order prescribed in Article 52-23(1)(xi)\" in paragraph 7 is read as \"Cabinet Office Order prescribed in Article 52-23(1)(xiii)\", and \"company (including a company that has ceased to be a small and medium-sized enterprise)\" in item 2 of that paragraph is read as \"company\"", entity]
structure «第三十四条の十六第九項の準用» where
  deriving Repr, DecidableEq

/-- 第九項において準用する第七項: 第七項第一号・第二号の「第三項に規定する会社」を第六項に規定する会社として、法第五十二条の
二十三第一項第十三号に規定する内閣府令で定める会社に該当する会社。 -/
@[provision "34_16/9", term "第六項に規定する会社に該当していたもの" en "what fell under the companies prescribed in paragraph 6", applies "34_16/7" reading "第五十二条の二十三第一項第十一号に規定する内閣府令" "第五十二条の二十三第一項第十三号に規定する内閣府令" reading "会社（中小企業者に該当しなくなつた会社を含む。）" "会社"]
def «第三十四条の十六第九項の会社» (w : «第三十四条の十六の事実») («当該銀行持株会社» p : Ref «民法».«人»)
    («判断の日» : Date) : Prop :=
  (∃ d ∈ («第三十四条の十六第七項第一号_最後に取得された時» w «当該銀行持株会社» p).toList,
      «第三十四条の十六第六項の会社» w «当該銀行持株会社» p d) ∨
    ∃ a ∈ w.«第十七条の二_議決権の取得» p,
      «第三十四条の十六_特定子会社による取得» w «当該銀行持株会社» (w.«第十七条の二_取得の事由» a) ∧
      «第三十四条の十六第六項の会社» w «当該銀行持株会社» p (w.«第十七条の二_取得の日» a) ∧
      «第三十四条の十六第七項第二号_七年を経過した日以後に上場され又は登録された» w p a «判断の日»

instance (w : «第三十四条の十六の事実») (h p : Ref «民法».«人») (t : Date) :
    Decidable («第三十四条の十六第九項の会社» w h p t) := by
  unfold «第三十四条の十六第九項の会社»; infer_instance


/-! ## 第十項・第十一項（処分基準日） -/

/-- 第十項: 新規事業分野開拓会社（第三項若しくは第七項に規定する会社）。 -/
@[provision "34_16/10", term "第三項若しくは第七項に規定する会社（以下この項において「新規事業分野開拓会社」という" en "companies prescribed in paragraph 3 or 7 (\"companies developing new business fields\")"]
def «第三十四条の十六_新規事業分野開拓会社» (w : «第三十四条の十六の事実») («当該銀行持株会社» p : Ref «民法».«人»)
    («判断の日» : Date) : Prop :=
  «第三十四条の十六第三項の会社» w p «判断の日» ∨ «第三十四条の十六第七項の会社» w «当該銀行持株会社» p «判断の日»

instance (w : «第三十四条の十六の事実») (h p : Ref «民法».«人») (t : Date) :
    Decidable («第三十四条の十六_新規事業分野開拓会社» w h p t) := by
  unfold «第三十四条の十六_新規事業分野開拓会社»; infer_instance

/-- 第十項: 事業再生会社（第四項に規定する会社若しくは第八項において読み替えて準用する第七項の内閣府令で定める会社に
該当するもの）。 -/
@[provision "34_16/10", term "第四項に規定する会社若しくは第八項において読み替えて準用する第七項の内閣府令で定める会社に該当するもの（以下この款並びに第三十五条第三項第九号、第十二号及び第十四号において「事業再生会社」という" en "what falls under the companies prescribed in paragraph 4 or the companies specified by Cabinet Office Order under paragraph 7 as applied with the reading under paragraph 8 (\"business revitalization companies\")"]
def «第三十四条の十六_事業再生会社» (w : «第三十四条の十六の事実») («当該銀行持株会社» p : Ref «民法».«人»)
    («判断の日» : Date) : Prop :=
  «第三十四条の十六第四項の会社» w «当該銀行持株会社» p «判断の日» ∨ «第三十四条の十六第八項の会社» w «当該銀行持株会社» p

instance (w : «第三十四条の十六の事実») (h p : Ref «民法».«人») (t : Date) :
    Decidable («第三十四条の十六_事業再生会社» w h p t) := by
  unfold «第三十四条の十六_事業再生会社»; infer_instance

/-- 第十項ただし書: 事業再生会社（第五項に定める要件に該当するものに限る。以下この款並びに第三十五条第三項第九号、第十二号
及び第十四号において同じ。）。 -/
@[provision "34_16/10", term "事業再生会社（第五項に定める要件に該当するものに限る。以下この款並びに第三十五条第三項第九号、第十二号及び第十四号において同じ。）" en "business revitalization companies (limited to those meeting the requirements in paragraph 5)"]
def «第三十四条の十六_第五項の要件に該当する事業再生会社» (w : «第三十四条の十六の事実»)
    («当該銀行持株会社» p : Ref «民法».«人») («判断の日» : Date) : Prop :=
  «第三十四条の十六_事業再生会社» w «当該銀行持株会社» p «判断の日» ∧
    «第三十四条の十六第五項の要件» w «当該銀行持株会社» p «判断の日»

instance (w : «第三十四条の十六の事実») (h p : Ref «民法».«人») (t : Date) :
    Decidable («第三十四条の十六_第五項の要件に該当する事業再生会社» w h p t) := by
  unfold «第三十四条の十六_第五項の要件に該当する事業再生会社»; infer_instance

/-- 第十項: 地域活性化事業会社（第六項に規定する会社若しくは前項において読み替えて準用する第七項の内閣府令で定める会社に
該当するもの）。 -/
@[provision "34_16/10", term "第六項に規定する会社若しくは前項において読み替えて準用する第七項の内閣府令で定める会社に該当するもの（以下この項において「地域活性化事業会社」という" en "what falls under the companies prescribed in paragraph 6 or the companies specified by Cabinet Office Order under paragraph 7 as applied with the reading under the preceding paragraph (\"regional revitalization business companies\")"]
def «第三十四条の十六_地域活性化事業会社» (w : «第三十四条の十六の事実») («当該銀行持株会社» p : Ref «民法».«人»)
    («判断の日» : Date) : Prop :=
  «第三十四条の十六第六項の会社» w «当該銀行持株会社» p «判断の日» ∨
    «第三十四条の十六第九項の会社» w «当該銀行持株会社» p «判断の日»

instance (w : «第三十四条の十六の事実») (h p : Ref «民法».«人») (t : Date) :
    Decidable («第三十四条の十六_地域活性化事業会社» w h p t) := by
  unfold «第三十四条の十六_地域活性化事業会社»; infer_instance

/-- 第十項ただし書: 基礎議決権数の総株主等の議決権に対する百分率（国内の会社及び事業再生会社（第五項に定める要件に該当する
もの）の議決権については百分の十五、外国の会社の議決権については百分の五十）。 -/
@[provision "34_16/10", term "基礎議決権数（国内の会社及び事業再生会社（第五項に定める要件に該当するものに限る。以下この款並びに第三十五条第三項第九号、第十二号及び第十四号において同じ。）の議決権についてはその総株主等の議決権に百分の十五を乗じて得た議決権の数、外国の会社の議決権についてはその総株主等の議決権に百分の五十を乗じて得た議決権の数をいう。以下この項及び次項において同じ。）" en "base number of voting rights (for domestic companies and business revitalization companies, 15/100 of all shareholders' voting rights; for foreign companies, 50/100)"]
def «第三十四条の十六第十項_基礎議決権数の百分率» (w : «第三十四条の十六の事実») («当該銀行持株会社» p : Ref «民法».«人»)
    («判断の日» : Date) : Nat :=
  if «国内の会社» w.«to人及び法人の事実» p ∨
      «第三十四条の十六_第五項の要件に該当する事業再生会社» w «当該銀行持株会社» p «判断の日» then 15
  else 50

/-- 第十項: 特定子会社がその取得した新規事業分野開拓会社の議決権を処分基準日（その取得の日から十五年を経過する日）までに
処分しないとき（ただし書の場合を除く。）は、当該新規事業分野開拓会社は、処分基準日の翌日からは当該銀行持株会社に係る
法第五十二条の二十三第一項第十一号に規定する内閣府令で定める会社に該当しない。 -/
@[provision "34_16/10", term "第三項から前項まで（第五項を除く。）の規定にかかわらず、特定子会社がその取得した第三項若しくは第七項に規定する会社（以下この項において「新規事業分野開拓会社」という。）" "の議決権を処分基準日（新規事業分野開拓会社の議決権にあつてはその取得の日から十五年を経過する日をいい、" "までに処分しないときは、当該新規事業分野開拓会社、当該事業再生会社及び当該地域活性化事業会社（以下この項、第三十四条の二十第一項第九号、第三十四条の二十三の二第四項並びに第三十五条第三項第九号、第十二号及び第十四号において「新規事業分野開拓会社等」という。）は、処分基準日の翌日からは新規事業分野開拓会社にあつては当該銀行持株会社に係る法第五十二条の二十三第一項第十一号に規定する内閣府令で定める会社に、事業再生会社にあつては当該銀行持株会社に係る同項第十二号に規定する内閣府令で定める会社に、地域活性化事業会社にあつては当該銀行持株会社に係る同項第十三号に規定する内閣府令で定める会社に、それぞれ該当しないものとする。ただし、当該処分を行えば当該銀行持株会社又はその子会社が保有する当該新規事業分野開拓会社等の議決権の数が当該処分基準日における基礎議決権数（国内の会社及び事業再生会社（第五項に定める要件に該当するものに限る。以下この款並びに第三十五条第三項第九号、第十二号及び第十四号において同じ。）の議決権についてはその総株主等の議決権に百分の十五を乗じて得た議決権の数、外国の会社の議決権についてはその総株主等の議決権に百分の五十を乗じて得た議決権の数をいう。以下この項及び次項において同じ。）を下回ることとなる場合において、当該特定子会社が当該取得の日から処分基準日までの間に当該銀行持株会社又はその子会社の保有する当該新規事業分野開拓会社等の議決権のうち当該処分基準日における基礎議決権数を超える部分の議決権を処分したときは、この限りでない" en "notwithstanding paragraphs 3 to 9 (excluding 5), where a specified subsidiary company does not dispose of voting rights of a company developing new business fields it acquired by the disposal base date (15 years from acquisition), that company ceases, from the day after, to fall under the companies under Article 52-23(1)(xi) of the Act for the bank holding company, unless the proviso applies"]
def «第三十四条の十六第十項_新規事業分野開拓会社に該当しない» (w : «第三十四条の十六の事実»)
    («当該銀行持株会社» p : Ref «民法».«人») («判断の日» : Date) : Prop :=
  «第三十四条の十六_新規事業分野開拓会社» w «当該銀行持株会社» p «判断の日» ∧
    ∃ a ∈ w.«第十七条の二_議決権の取得» p,
      «第三十四条の十六_特定子会社による取得» w «当該銀行持株会社» (w.«第十七条の二_取得の事由» a) ∧
      «第十七条の二第十二項_処分基準日までに処分しない» w.«to第十七条の二の事実» a
        («第十七条の二第十二項_新規事業分野開拓会社の処分基準日» w.«to第十七条の二の事実» a)
        («第三十四条の十六第十項_基礎議決権数の百分率» w «当該銀行持株会社» p «判断の日») «判断の日»

instance (w : «第三十四条の十六の事実») (h p : Ref «民法».«人») (t : Date) :
    Decidable («第三十四条の十六第十項_新規事業分野開拓会社に該当しない» w h p t) := by
  unfold «第三十四条の十六第十項_新規事業分野開拓会社に該当しない»; infer_instance

/-- 第十項: 特定子会社がその取得した事業再生会社の議決権を処分基準日（その取得の日から十年を経過する日。第十七条の二第六項
第五号又は第六号の会社の支援の期間が十年を超えるときは当該支援が終了する日）までに処分しないときは、当該事業再生会社は、
処分基準日の翌日からは当該銀行持株会社に係る法第五十二条の二十三第一項第十二号に規定する内閣府令で定める会社に該当
しない。 -/
@[provision "34_16/10", term "第三項から前項まで（第五項を除く。）の規定にかかわらず、特定子会社がその取得した" "第四項に規定する会社若しくは第八項において読み替えて準用する第七項の内閣府令で定める会社に該当するもの（以下この款並びに第三十五条第三項第九号、第十二号及び第十四号において「事業再生会社」という。）" "の議決権を処分基準日（新規事業分野開拓会社の議決権にあつてはその取得の日から十五年を経過する日をいい、事業再生会社及び地域活性化事業会社の議決権にあつてはその取得の日から十年を経過する日（当該議決権が第十七条の二第六項に規定する会社（同項第五号又は第六号に該当するものに限る。）の議決権である場合であつて、当該会社が当該支援を受けている期間が当該議決権の取得の日から十年を超えるときは、当該支援が終了する日）をいう。以下この項において同じ。）までに処分しないときは、当該新規事業分野開拓会社、当該事業再生会社及び当該地域活性化事業会社（以下この項、第三十四条の二十第一項第九号、第三十四条の二十三の二第四項並びに第三十五条第三項第九号、第十二号及び第十四号において「新規事業分野開拓会社等」という。）は、処分基準日の翌日からは新規事業分野開拓会社にあつては当該銀行持株会社に係る法第五十二条の二十三第一項第十一号に規定する内閣府令で定める会社に、事業再生会社にあつては当該銀行持株会社に係る同項第十二号に規定する内閣府令で定める会社に、地域活性化事業会社にあつては当該銀行持株会社に係る同項第十三号に規定する内閣府令で定める会社に、それぞれ該当しないものとする。ただし、当該処分を行えば当該銀行持株会社又はその子会社が保有する当該新規事業分野開拓会社等の議決権の数が当該処分基準日における基礎議決権数（国内の会社及び事業再生会社（第五項に定める要件に該当するものに限る。以下この款並びに第三十五条第三項第九号、第十二号及び第十四号において同じ。）の議決権についてはその総株主等の議決権に百分の十五を乗じて得た議決権の数、外国の会社の議決権についてはその総株主等の議決権に百分の五十を乗じて得た議決権の数をいう。以下この項及び次項において同じ。）を下回ることとなる場合において、当該特定子会社が当該取得の日から処分基準日までの間に当該銀行持株会社又はその子会社の保有する当該新規事業分野開拓会社等の議決権のうち当該処分基準日における基礎議決権数を超える部分の議決権を処分したときは、この限りでない" en "notwithstanding paragraphs 3 to 9 (excluding 5), where a specified subsidiary company does not dispose of voting rights of a business revitalization company it acquired by the disposal base date, that company ceases, from the day after, to fall under the companies under Article 52-23(1)(xii) of the Act for the bank holding company, unless the proviso applies"]
def «第三十四条の十六第十項_事業再生会社に該当しない» (w : «第三十四条の十六の事実»)
    («当該銀行持株会社» p : Ref «民法».«人») («判断の日» : Date) : Prop :=
  «第三十四条の十六_事業再生会社» w «当該銀行持株会社» p «判断の日» ∧
    ∃ a ∈ w.«第十七条の二_議決権の取得» p,
      «第三十四条の十六_特定子会社による取得» w «当該銀行持株会社» (w.«第十七条の二_取得の事由» a) ∧
      «第十七条の二第十二項_処分基準日までに処分しない» w.«to第十七条の二の事実» a
        («第十七条の二第十二項_事業再生会社等の処分基準日» w.«to第十七条の二の事実» p a)
        («第三十四条の十六第十項_基礎議決権数の百分率» w «当該銀行持株会社» p «判断の日») «判断の日»

instance (w : «第三十四条の十六の事実») (h p : Ref «民法».«人») (t : Date) :
    Decidable («第三十四条の十六第十項_事業再生会社に該当しない» w h p t) := by
  unfold «第三十四条の十六第十項_事業再生会社に該当しない»; infer_instance

/-- 第十項: 特定子会社がその取得した地域活性化事業会社の議決権を処分基準日までに処分しないときは、当該地域活性化事業会社は、
処分基準日の翌日からは当該銀行持株会社に係る法第五十二条の二十三第一項第十三号に規定する内閣府令で定める会社に該当
しない。 -/
@[provision "34_16/10", term "第三項から前項まで（第五項を除く。）の規定にかかわらず、特定子会社がその取得した" "第六項に規定する会社若しくは前項において読み替えて準用する第七項の内閣府令で定める会社に該当するもの（以下この項において「地域活性化事業会社」という。）" "の議決権を処分基準日（新規事業分野開拓会社の議決権にあつてはその取得の日から十五年を経過する日をいい、事業再生会社及び地域活性化事業会社の議決権にあつてはその取得の日から十年を経過する日（当該議決権が第十七条の二第六項に規定する会社（同項第五号又は第六号に該当するものに限る。）の議決権である場合であつて、当該会社が当該支援を受けている期間が当該議決権の取得の日から十年を超えるときは、当該支援が終了する日）をいう。以下この項において同じ。）までに処分しないときは、当該新規事業分野開拓会社、当該事業再生会社及び当該地域活性化事業会社（以下この項、第三十四条の二十第一項第九号、第三十四条の二十三の二第四項並びに第三十五条第三項第九号、第十二号及び第十四号において「新規事業分野開拓会社等」という。）は、処分基準日の翌日からは新規事業分野開拓会社にあつては当該銀行持株会社に係る法第五十二条の二十三第一項第十一号に規定する内閣府令で定める会社に、事業再生会社にあつては当該銀行持株会社に係る同項第十二号に規定する内閣府令で定める会社に、地域活性化事業会社にあつては当該銀行持株会社に係る同項第十三号に規定する内閣府令で定める会社に、それぞれ該当しないものとする。ただし、当該処分を行えば当該銀行持株会社又はその子会社が保有する当該新規事業分野開拓会社等の議決権の数が当該処分基準日における基礎議決権数（国内の会社及び事業再生会社（第五項に定める要件に該当するものに限る。以下この款並びに第三十五条第三項第九号、第十二号及び第十四号において同じ。）の議決権についてはその総株主等の議決権に百分の十五を乗じて得た議決権の数、外国の会社の議決権についてはその総株主等の議決権に百分の五十を乗じて得た議決権の数をいう。以下この項及び次項において同じ。）を下回ることとなる場合において、当該特定子会社が当該取得の日から処分基準日までの間に当該銀行持株会社又はその子会社の保有する当該新規事業分野開拓会社等の議決権のうち当該処分基準日における基礎議決権数を超える部分の議決権を処分したときは、この限りでない" en "notwithstanding paragraphs 3 to 9 (excluding 5), where a specified subsidiary company does not dispose of voting rights of a regional revitalization business company it acquired by the disposal base date, that company ceases, from the day after, to fall under the companies under Article 52-23(1)(xiii) of the Act for the bank holding company, unless the proviso applies"]
def «第三十四条の十六第十項_地域活性化事業会社に該当しない» (w : «第三十四条の十六の事実»)
    («当該銀行持株会社» p : Ref «民法».«人») («判断の日» : Date) : Prop :=
  «第三十四条の十六_地域活性化事業会社» w «当該銀行持株会社» p «判断の日» ∧
    ∃ a ∈ w.«第十七条の二_議決権の取得» p,
      «第三十四条の十六_特定子会社による取得» w «当該銀行持株会社» (w.«第十七条の二_取得の事由» a) ∧
      «第十七条の二第十二項_処分基準日までに処分しない» w.«to第十七条の二の事実» a
        («第十七条の二第十二項_事業再生会社等の処分基準日» w.«to第十七条の二の事実» p a)
        («第三十四条の十六第十項_基礎議決権数の百分率» w «当該銀行持株会社» p «判断の日») «判断の日»

instance (w : «第三十四条の十六の事実») (h p : Ref «民法».«人») (t : Date) :
    Decidable («第三十四条の十六第十項_地域活性化事業会社に該当しない» w h p t) := by
  unfold «第三十四条の十六第十項_地域活性化事業会社に該当しない»; infer_instance

/-- 第十一項: 取得が当該銀行持株会社又はその特定子会社以外の子会社によるものである。 -/
@[provision "34_16/11", term "銀行持株会社又はその特定子会社以外の子会社がその取得した" en "acquired by the bank holding company or its subsidiary other than a specified subsidiary company"]
def «第三十四条の十六第十一項_銀行持株会社又は特定子会社以外の子会社による取得» (w : «第三十四条の十六の事実»)
    («当該銀行持株会社» : Ref «民法».«人») (e : Ref «子会社化の事由») : Prop :=
  w.«第十七条の四_取得し又は株式等を所有する者» e ∈
    «第五十二条の二十三_当該銀行持株会社又はその特定子会社以外の子会社» w.«to第十六条の二の事実»
      «当該銀行持株会社»

instance (w : «第三十四条の十六の事実») (h : Ref «民法».«人») (e : Ref «子会社化の事由») :
    Decidable («第三十四条の十六第十一項_銀行持株会社又は特定子会社以外の子会社による取得» w h e) := by
  unfold «第三十四条の十六第十一項_銀行持株会社又は特定子会社以外の子会社による取得»; infer_instance

/-- 第十一項: 銀行持株会社又はその特定子会社以外の子会社がその取得した事業再生会社（第五項に定める要件に該当するもの）の
議決権を処分基準日（その取得の日から第十七条の二第十三項各号に掲げる議決権の区分に応じ当該各号に定める期間を経過する日）
までに処分しないとき（ただし書の場合を除く。）は、当該事業再生会社は、処分基準日の翌日からは当該銀行持株会社に係る法第
五十二条の二十三第一項第十二号に規定する内閣府令で定める会社に該当しない。 -/
@[provision "34_16/11", term "第四項及び第八項の規定にかかわらず、銀行持株会社又はその特定子会社以外の子会社がその取得した事業再生会社の議決権を処分基準日（その取得の日から第十七条の二第十三項各号に掲げる議決権の区分に応じ、当該各号に定める期間を経過する日をいう。以下この項において同じ。）までに処分しないときは、当該事業再生会社は、処分基準日の翌日からは当該銀行持株会社に係る法第五十二条の二十三第一項第十二号に規定する内閣府令で定める会社に該当しないものとする。ただし、当該処分を行えば当該銀行持株会社又はその特定子会社以外の子会社が保有する当該事業再生会社の議決権の数が当該処分基準日における基礎議決権数を下回ることとなる場合において、当該銀行持株会社又はその特定子会社以外の子会社が当該取得の日から処分基準日までの間に当該銀行持株会社又はその特定子会社以外の子会社の保有する当該事業再生会社の議決権のうち当該処分基準日における基礎議決権数を超える部分の議決権を処分したときは、この限りでない" en "notwithstanding paragraphs 4 and 8, where the bank holding company or its subsidiary other than a specified subsidiary company does not dispose of voting rights of a business revitalization company it acquired by the disposal base date, that company ceases, from the day after, to fall under the companies under Article 52-23(1)(xii) of the Act for the bank holding company, unless the proviso applies"]
def «第三十四条の十六第十一項_事業再生会社に該当しない» (w : «第三十四条の十六の事実»)
    («当該銀行持株会社» p : Ref «民法».«人») («判断の日» : Date) : Prop :=
  «第三十四条の十六_第五項の要件に該当する事業再生会社» w «当該銀行持株会社» p «判断の日» ∧
    ∃ a ∈ w.«第十七条の二_議決権の取得» p,
      «第三十四条の十六第十一項_銀行持株会社又は特定子会社以外の子会社による取得» w «当該銀行持株会社»
        (w.«第十七条の二_取得の事由» a) ∧
      «第十七条の二第十二項_処分基準日までに処分しない» w.«to第十七条の二の事実» a
        («第十七条の二第十三項_処分基準日» w.«to第十七条の二の事実» p a)
        («第三十四条の十六第十項_基礎議決権数の百分率» w «当該銀行持株会社» p «判断の日») «判断の日»

instance (w : «第三十四条の十六の事実») (h p : Ref «民法».«人») (t : Date) :
    Decidable («第三十四条の十六第十一項_事業再生会社に該当しない» w h p t) := by
  unfold «第三十四条の十六第十一項_事業再生会社に該当しない»; infer_instance

/-- 第三項・第七項・第十項: 当該銀行持株会社に係る法第五十二条の二十三第一項第十一号に規定する内閣府令で定める会社（新規
事業分野開拓会社であつて、第十項により該当しないものとされないもの）。 -/
@[provision "34_16/10", term "当該銀行持株会社に係る法第五十二条の二十三第一項第十一号に規定する内閣府令で定める会社" en "the companies specified by Cabinet Office Order under Article 52-23(1)(xi) of the Act for the bank holding company", defines «銀行法».«新たな事業分野を開拓する会社»]
def «第三十四条の十六_法第五十二条の二十三第一項第十一号の会社» (w : «第三十四条の十六の事実»)
    («当該銀行持株会社» p : Ref «民法».«人») («判断の日» : Date) : Prop :=
  «第三十四条の十六_新規事業分野開拓会社» w «当該銀行持株会社» p «判断の日» ∧
    ¬ «第三十四条の十六第十項_新規事業分野開拓会社に該当しない» w «当該銀行持株会社» p «判断の日»

instance (w : «第三十四条の十六の事実») (h p : Ref «民法».«人») (t : Date) :
    Decidable («第三十四条の十六_法第五十二条の二十三第一項第十一号の会社» w h p t) := by
  unfold «第三十四条の十六_法第五十二条の二十三第一項第十一号の会社»; infer_instance

/-- 第四項・第八項・第十項・第十一項: 当該銀行持株会社に係る法第五十二条の二十三第一項第十二号に規定する内閣府令で定める
会社（事業再生会社であつて、第十項又は第十一項により該当しないものとされないもの）。 -/
@[provision "34_16/11", term "当該銀行持株会社に係る法第五十二条の二十三第一項第十二号に規定する内閣府令で定める会社" en "the companies specified by Cabinet Office Order under Article 52-23(1)(xii) of the Act for the bank holding company", defines «銀行法».«経営の向上に寄与する新たな事業活動を行う会社»]
def «第三十四条の十六_法第五十二条の二十三第一項第十二号の会社» (w : «第三十四条の十六の事実»)
    («当該銀行持株会社» p : Ref «民法».«人») («判断の日» : Date) : Prop :=
  «第三十四条の十六_事業再生会社» w «当該銀行持株会社» p «判断の日» ∧
    ¬ «第三十四条の十六第十項_事業再生会社に該当しない» w «当該銀行持株会社» p «判断の日» ∧
    ¬ «第三十四条の十六第十一項_事業再生会社に該当しない» w «当該銀行持株会社» p «判断の日»

instance (w : «第三十四条の十六の事実») (h p : Ref «民法».«人») (t : Date) :
    Decidable («第三十四条の十六_法第五十二条の二十三第一項第十二号の会社» w h p t) := by
  unfold «第三十四条の十六_法第五十二条の二十三第一項第十二号の会社»; infer_instance

/-- 第六項・第九項・第十項: 当該銀行持株会社に係る法第五十二条の二十三第一項第十三号に規定する内閣府令で定める会社
（地域活性化事業会社であつて、第十項により該当しないものとされないもの）。 -/
@[provision "34_16/10", term "当該銀行持株会社に係る同項第十三号に規定する内閣府令で定める会社" en "the companies specified by Cabinet Office Order under item (xiii) of that paragraph for the bank holding company", defines «銀行法».«地域の活性化に資する事業活動を行う会社»]
def «第三十四条の十六_法第五十二条の二十三第一項第十三号の会社» (w : «第三十四条の十六の事実»)
    («当該銀行持株会社» p : Ref «民法».«人») («判断の日» : Date) : Prop :=
  «第三十四条の十六_地域活性化事業会社» w «当該銀行持株会社» p «判断の日» ∧
    ¬ «第三十四条の十六第十項_地域活性化事業会社に該当しない» w «当該銀行持株会社» p «判断の日»

instance (w : «第三十四条の十六の事実») (h p : Ref «民法».«人») (t : Date) :
    Decidable («第三十四条の十六_法第五十二条の二十三第一項第十三号の会社» w h p t) := by
  unfold «第三十四条の十六_法第五十二条の二十三第一項第十三号の会社»; infer_instance


/-! ## 第十二項（特定子会社） -/

/-- 第十二項: 法第五十二条の二十三第一項第十一号に規定する内閣府令で定めるもの（特定子会社）は、第十七条の二第十四項各号に
掲げる業務及びこれらに附帯する業務を専ら営む会社とする。会社 c がそれに当たる。 -/
@[provision "34_16/12", term "法第五十二条の二十三第一項第十一号に規定する内閣府令で定めるものは、第十七条の二第十四項各号に掲げる業務及びこれらに附帯する業務を専ら営む会社とする" en "what is specified by Cabinet Office Order under Article 52-23(1)(xi) of the Act is companies exclusively carrying on the businesses listed in the items of Article 17-2(14) and businesses incidental to them", defines «銀行法».«第五十二条の二十三_特定子会社»]
def «第三十四条の十六第十二項の会社» (w : «第三十四条の十六の事実») (c : Ref «民法».«人») : Prop :=
  w.«第十七条の二_会社が営む業務» c ≠ [] ∧
    ∀ u ∈ w.«第十七条の二_会社が営む業務» c,
      «第十七条の二第十四項各号の業務» w.«to第十七条の二の事実» u ∨
        ∃ m ∈ «第十七条の三_附帯の対象となる業務» w.«to第十七条の三の事実» u,
          «第十七条の二第十四項各号の業務» w.«to第十七条の二の事実» m

instance (w : «第三十四条の十六の事実») (c : Ref «民法».«人») : Decidable («第三十四条の十六第十二項の会社» w c) := by
  unfold «第三十四条の十六第十二項の会社»; infer_instance


/-! ## 第十三項（法第五十二条の二十三第一項第十五号の持株会社）・第十四項 -/

/-- 第十三項第一号イ: 銀行。 -/
@[provision "34_16/13/1/1", term "銀行" en "banks"]
def «第三十四条の十六第十三項第一号イの会社» (w : «第三十四条の十六の事実») (d : Ref «民法».«人») : Prop :=
  «第十七条の二第十五項第一号イの会社» w.«to第十七条の二の事実» d

instance (w : «第三十四条の十六の事実») (d : Ref «民法».«人») : Decidable («第三十四条の十六第十三項第一号イの会社» w d) := by
  unfold «第三十四条の十六第十三項第一号イの会社»; infer_instance

/-- 第十三項第一号ロ: 長期信用銀行。 -/
@[provision "34_16/13/1/2", term "長期信用銀行" en "long-term credit banks"]
def «第三十四条の十六第十三項第一号ロの会社» (w : «第三十四条の十六の事実») (d : Ref «民法».«人») : Prop :=
  «第十七条の二第十五項第一号ロの会社» w.«to第十七条の二の事実» d

instance (w : «第三十四条の十六の事実») (d : Ref «民法».«人») : Decidable («第三十四条の十六第十三項第一号ロの会社» w d) := by
  unfold «第三十四条の十六第十三項第一号ロの会社»; infer_instance

/-- 第十三項第一号ハ: 保険会社。 -/
@[provision "34_16/13/1/3", term "保険会社" en "insurance companies"]
def «第三十四条の十六第十三項第一号ハの会社» (w : «第三十四条の十六の事実») (d : Ref «民法».«人») : Prop :=
  «第十七条の二第十五項第一号ハの会社» w.«to第十七条の二の事実» d

instance (w : «第三十四条の十六の事実») (d : Ref «民法».«人») : Decidable («第三十四条の十六第十三項第一号ハの会社» w d) := by
  unfold «第三十四条の十六第十三項第一号ハの会社»; infer_instance

/-- 第十三項第一号ニ: 少額短期保険業者。 -/
@[provision "34_16/13/1/4", term "少額短期保険業者" en "small-amount and short-term insurers"]
def «第三十四条の十六第十三項第一号ニの会社» (w : «第三十四条の十六の事実») (d : Ref «民法».«人») : Prop :=
  «第十七条の二第十五項第一号ニの会社» w.«to第十七条の二の事実» d

instance (w : «第三十四条の十六の事実») (d : Ref «民法».«人») : Decidable («第三十四条の十六第十三項第一号ニの会社» w d) := by
  unfold «第三十四条の十六第十三項第一号ニの会社»; infer_instance

/-- 第十三項第一号: 次に掲げる会社のいずれかを子会社とする持株会社 c。 -/
@[provision "34_16/13/1", term "次に掲げる会社のいずれかを子会社とする持株会社" en "holding companies having any of the following companies as a subsidiary"]
def «第三十四条の十六第十三項第一号の持株会社» (w : «第三十四条の十六の事実») (c : Ref «民法».«人») : Prop :=
  «持株会社» w.«to持株会社の事実» c ∧
    ∃ d ∈ «子会社の一覧» w.«to子会社の事実» c,
      «第三十四条の十六第十三項第一号イの会社» w d ∨ «第三十四条の十六第十三項第一号ロの会社» w d ∨
        «第三十四条の十六第十三項第一号ハの会社» w d ∨ «第三十四条の十六第十三項第一号ニの会社» w d

instance (w : «第三十四条の十六の事実») (c : Ref «民法».«人») : Decidable («第三十四条の十六第十三項第一号の持株会社» w c) := by
  unfold «第三十四条の十六第十三項第一号の持株会社»; infer_instance

/-- 第十四項: 法第二条第十一項の規定は、第四項、第五項、第七項（第八項及び第九項において読み替えて準用する場合を含む。）、
第十項、第十一項及び前項第二号ロに規定する議決権について準用する。 -/
@[provision "34_16/14", term "法第二条第十一項の規定は、第四項、第五項、第七項（第八項及び第九項において読み替えて準用する場合を含む。）、第十項、第十一項及び前項第二号ロに規定する議決権について準用する"
    en "Article 2(11) of the Act applies mutatis mutandis to the voting rights prescribed in paragraphs 4, 5 and 7 (including as applied with the readings under paragraphs 8 and 9), paragraphs 10 and 11, and item 2(b) of the preceding paragraph", entity]
structure «第三十四条の十六第十四項の準用» where
  deriving Repr, DecidableEq

/-- 第十四項: 法第二条第十一項の規定は、第四項、第五項、第七項（第八項及び第九項において読み替えて準用する場合を含む。）、
第十項、第十一項及び前項第二号ロに規定する議決権について準用する。「保有者たち」が、会社 p の議決権（法第二条第十一項に
より保有する議決権に算入されるもの）を保有する。 -/
@[provision "34_16/14", term "前項第二号ロに規定する議決権" en "the voting rights prescribed in item 2(b) of the preceding paragraph", applies "356AC0000000059:2/11"]
def «第三十四条の十六第十四項_議決権を保有する» (w : «子会社の事実») («保有者たち» : List (Ref «民法».«人»))
    (p : Ref «民法».«人») : Prop :=
  «保有する議決権の数の合計» w «保有者たち» p > 0

instance (w : «子会社の事実») (hs : List (Ref «民法».«人»)) (p : Ref «民法».«人») :
    Decidable («第三十四条の十六第十四項_議決権を保有する» w hs p) := by
  unfold «第三十四条の十六第十四項_議決権を保有する»; infer_instance

/-- 第十三項第二号イ: 第二項各号に掲げる業務であつて、当該銀行持株会社、その子会社（銀行並びに法第五十二条の二十三第一項
第一号、第一号の二及び第六号に掲げる会社に限る。）その他第一項に規定するものの営む業務のために営むもの。 -/
@[provision "34_16/13/2/1", term "第二項各号に掲げる業務であつて、当該銀行持株会社、その子会社（銀行並びに法第五十二条の二十三第一項第一号、第一号の二及び第六号に掲げる会社に限る。）その他第一項に規定するものの営む業務のために営むもの" en "businesses listed in the items of paragraph 2 that are carried on for the business of the bank holding company, its subsidiaries (limited to banks and the companies listed in Article 52-23(1)(i), (i)-2 and (vi) of the Act) and the others prescribed in paragraph 1"]
def «第三十四条の十六第十三項第二号イの業務» (w : «第三十四条の十六の事実») («当該銀行持株会社» : Ref «民法».«人»)
    (u : Ref «業務») : Prop :=
  «第三十四条の十六第二項の業務» w u ∧ «第三十四条の十六_当該銀行持株会社等の営む業務のために営む» w «当該銀行持株会社» u

instance (w : «第三十四条の十六の事実») (h : Ref «民法».«人») (u : Ref «業務») :
    Decidable («第三十四条の十六第十三項第二号イの業務» w h u) := by
  unfold «第三十四条の十六第十三項第二号イの業務»; infer_instance

/-- 第十三項第二号ロ: 当該銀行持株会社の子会社である信託兼営銀行が持株会社 c の議決権を保有する（当該信託兼営銀行の子会社
が当該議決権を保有する場合を含む。第十四項により法第二条第十一項を準用して数える。）。 -/
@[provision "34_16/13/2/2", term "当該銀行持株会社の子会社である信託兼営銀行が当該持株会社の議決権を保有する場合（当該信託兼営銀行の子会社が当該議決権を保有する場合を含む。）" en "a trust bank that is a subsidiary of the bank holding company holds voting rights of the holding company (including where a subsidiary of that trust bank holds them)"]
def «第三十四条の十六第十三項第二号ロ_子会社である信託兼営銀行が議決権を保有する» (w : «第三十四条の十六の事実»)
    («当該銀行持株会社» c : Ref «民法».«人») : Prop :=
  ∃ q ∈ w.«この状況の人», «子会社» w.«to子会社の事実» «当該銀行持株会社» q ∧
    «当該銀行が信託兼営銀行である» w.«to第十六条の二の事実» q ∧
    «第三十四条の十六第十四項_議決権を保有する» w.«to子会社の事実» («当該銀行又はその子会社» w.«to子会社の事実» q) c

instance (w : «第三十四条の十六の事実») (h c : Ref «民法».«人») :
    Decidable («第三十四条の十六第十三項第二号ロ_子会社である信託兼営銀行が議決権を保有する» w h c) := by
  unfold «第三十四条の十六第十三項第二号ロ_子会社である信託兼営銀行が議決権を保有する»; infer_instance

/-- 第十三項第二号ロ: 第十七条の三第二項各号に掲げる業務（当該持株会社が証券専門会社等を子会社としていない場合にあつては
同項第十九号から第二十三号までに掲げる業務を、保険会社等を子会社としていない場合にあつては同項第二十四号から第三十四号まで
に掲げる業務を、信託専門会社等を子会社としていない場合（当該銀行持株会社の子会社である信託兼営銀行（その子会社を含む。）が
当該持株会社の議決権を保有する場合を除く。）にあつては同項第三十五号から第三十七号までに掲げる業務を、それぞれ除く。）。 -/
@[provision "34_16/13/2/2", term "第十七条の三第二項各号に掲げる業務（当該持株会社が証券専門会社等を子会社としていない場合にあつては同項第十九号から第二十三号までに掲げる業務を、当該持株会社が保険会社等を子会社としていない場合にあつては同項第二十四号から第三十四号までに掲げる業務を、当該持株会社が信託専門会社等を子会社としていない場合（当該銀行持株会社の子会社である信託兼営銀行が当該持株会社の議決権を保有する場合（当該信託兼営銀行の子会社が当該議決権を保有する場合を含む。）を除く。）にあつては同項第三十五号から第三十七号までに掲げる業務を、それぞれ除く。）" en "businesses listed in the items of Article 17-3(2) (excluding the businesses in items (xix) to (xxiii), (xxiv) to (xxxiv), or (xxxv) to (xxxvii) respectively where the holding company does not have a securities company etc., an insurance company etc., or a trust company etc. as a subsidiary (in the last case, except where a trust bank that is a subsidiary of the bank holding company, or its subsidiary, holds voting rights of the holding company))"]
def «第三十四条の十六第十三項第二号ロの業務» (w : «第三十四条の十六の事実») («当該銀行持株会社» c : Ref «民法».«人»)
    (u : Ref «業務») : Prop :=
  «第十七条の三第二項の業務» w.«to第十七条の三の事実» u ∧
    ¬ «第十七条の二_証券専門会社等を子会社としていない場合に除かれる業務» w.«to第十七条の二の事実» c u ∧
    ¬ «第十七条の二_保険会社等を子会社としていない場合に除かれる業務» w.«to第十七条の二の事実» c u ∧
    ¬ («第十七条の三第五項第一号の業務» w.«to第十七条の三の事実» u ∧
      unless' («第十七条の二_信託専門会社等を子会社としていない» w.«to第十六条の二の事実» c)
        («第三十四条の十六第十三項第二号ロ_子会社である信託兼営銀行が議決権を保有する» w «当該銀行持株会社» c))

instance (w : «第三十四条の十六の事実») (h c : Ref «民法».«人») (u : Ref «業務») :
    Decidable («第三十四条の十六第十三項第二号ロの業務» w h c u) := by
  unfold «第三十四条の十六第十三項第二号ロの業務»; infer_instance

/-- 第十三項第二号: 当該持株会社の子会社の経営管理を行う業務及びこれに附帯する業務並びにイ・ロに掲げる業務。 -/
@[provision "34_16/13/2", term "当該持株会社の子会社の経営管理を行う業務及びこれに附帯する業務並びに次に掲げる業務" en "the business of managing the subsidiaries of the holding company, businesses incidental to it, and the following businesses"]
def «第三十四条の十六第十三項第二号の業務» (w : «第三十四条の十六の事実») («当該銀行持株会社» c : Ref «民法».«人»)
    (u : Ref «業務») : Prop :=
  «第十七条の二第十五項第二号_経営管理の業務» w.«to第十七条の二の事実» u ∨
    (∃ m ∈ «第十七条の三_附帯の対象となる業務» w.«to第十七条の三の事実» u,
      «第十七条の二第十五項第二号_経営管理の業務» w.«to第十七条の二の事実» m) ∨
    «第三十四条の十六第十三項第二号イの業務» w «当該銀行持株会社» u ∨
    «第三十四条の十六第十三項第二号ロの業務» w «当該銀行持株会社» c u

instance (w : «第三十四条の十六の事実») (h c : Ref «民法».«人») (u : Ref «業務») :
    Decidable («第三十四条の十六第十三項第二号の業務» w h c u) := by
  unfold «第三十四条の十六第十三項第二号の業務»; infer_instance

/-- 第十三項第二号: 前号に掲げるもののほか、当該持株会社の子会社の経営管理を行う業務及びこれに附帯する業務並びにイ・ロに
掲げる業務を専ら営む持株会社 c。 -/
@[provision "34_16/13/2", term "前号に掲げるもののほか、当該持株会社の子会社の経営管理を行う業務及びこれに附帯する業務並びに次に掲げる業務を専ら営む持株会社" en "besides those in the preceding item, holding companies exclusively carrying on the business of managing their subsidiaries, businesses incidental to it, and the following businesses"]
def «第三十四条の十六第十三項第二号の持株会社» (w : «第三十四条の十六の事実») («当該銀行持株会社» c : Ref «民法».«人») :
    Prop :=
  «持株会社» w.«to持株会社の事実» c ∧
    w.«第十七条の二_会社が営む業務» c ≠ [] ∧
    ∀ u ∈ w.«第十七条の二_会社が営む業務» c, «第三十四条の十六第十三項第二号の業務» w «当該銀行持株会社» c u

instance (w : «第三十四条の十六の事実») (h c : Ref «民法».«人») :
    Decidable («第三十四条の十六第十三項第二号の持株会社» w h c) := by
  unfold «第三十四条の十六第十三項第二号の持株会社»; infer_instance

/-- 第十三項: 法第五十二条の二十三第一項第十五号に規定する内閣府令で定めるものは、次に掲げるものとする。 -/
@[provision "34_16/13", term "法第五十二条の二十三第一項第十五号に規定する内閣府令で定めるものは、次に掲げるものとする" en "what is specified by Cabinet Office Order under Article 52-23(1)(xv) of the Act is the following", defines «銀行法».«第十六条の二第一項第十六号の持株会社の形態»]
def «第三十四条の十六第十三項の持株会社» (w : «第三十四条の十六の事実») («当該銀行持株会社» c : Ref «民法».«人») : Prop :=
  «第三十四条の十六第十三項第一号の持株会社» w c ∨ «第三十四条の十六第十三項第二号の持株会社» w «当該銀行持株会社» c

instance (w : «第三十四条の十六の事実») (h c : Ref «民法».«人») :
    Decidable («第三十四条の十六第十三項の持株会社» w h c) := by
  unfold «第三十四条の十六第十三項の持株会社»; infer_instance

end «銀行法施行規則»
