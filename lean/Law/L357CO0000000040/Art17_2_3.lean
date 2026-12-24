import Horei
import Law.L323AC0000000120.Organs
import Law.L411AC0000000095.Organs
import Law.L132AC0000000048.Offices
import Law.L356AC0000000059.Art2
import Law.L356AC0000000059.Art52_9
import Law.L356AC0000000059.Art52_11
import Law.L356AC0000000059.Art52_12
import Law.L356AC0000000059.Art53
import Law.L356AC0000000059.Art59
import Law.L357CO0000000040.Art17_2
import Law.L357CO0000000040.Art17_2_2

/-! # 銀行法施行令 第十七条の二の三（銀行主要株主等に関する長官権限の財務局長等への委任）

法第五十九条第二項の「政令で定めるところ」のうち、銀行の主要株主基準値以上の数の議決権の保有者（保有者であつた
者を含む。）及び銀行主要株主に関する長官権限の委任を定める。


* 長官権限は前々条（第十七条の二）の `«第十七条の二_長官権限»` とする。
* 主要株主基準値以上の数の議決権の保有者・銀行主要株主・銀行は法第二条の定義を呼ぶ。
* 財務局長等は財務省設置法の定数、所在地を管轄する財務局長等は第十七条の二の
  `«第十七条の二_所在地を管轄する財務局長等»`、主たる事務所等・外国人又は外国法人・国内に事務所その他の施設を
  有することは前条（第十七条の二の二。「以下この条及び次条において」）の定義と事実を用いる。
* 第五項・第六項の金融庁長官の指定は、長官権限と権限に係る者ごとの事実（第五項の「金融庁長官の指定するもの」、
  第五項の「金融庁長官の指定する財務局長又は福岡財務支局長」、第六項の「金融庁長官の指定するもの」）とする。
  第五項の指定は第六項の指定に優先する（第六項括弧書）。
* 第一項・第二項の長官権限は委任され、第五項の特定長官権限は指定された局長に委任される。第三項・第四項は
  局長「も行うことができる」と定める。いずれの行政機関が行うかの総合は法第五十九条の `«権限を行う行政機関»`
  が答え、本条はその各部分（各項の規則）を定める。
* 第八項に当たらない者の主たる事務所等が国外にある場合、本条は管轄する財務局長を定めない。
* `«第十七条の二の三_財務局長等に委任される»` は法第五十九条第二項の `«銀行法».«政令による再委任»` の一部に
  答える（`defines part`）。

読み方（関係による符号化。`Horei.Relation`）:

* 長官権限は法第五十九条の `«権限»` の定数である。第一項の届出の受理は法第五十二条の九第三項・第五十三条第二項の
  受理の権限の定数、第二項は前条第一項第一号・第二号の定義、第三項第一号は法第五十二条の十一、第二号は法第五十二条
  の十二の権限の定数への所属である。第二項の「前項の届出の受理に係る銀行に関するもの」は、その者に係るその長官権限の
  議決権に係る銀行（その者が保有者であり、又は保有者であつた銀行）に関するものであることで表す。
* 第一項・第二項の委任、第五項・第六項の指定、第八項のみなしは法第五十九条第二項の `«政令による再委任»` と同じく
  長官権限（`Ref «権限»`）と権限に係る者（`Ref «民法».«人»`）について答え、議決権に係る銀行はその者に係るその長官権限の
  事実（`«第十七条の二の三_議決権に係る銀行»`）とする。第三項・第四項の「も行うことができる」は長官権限の一の行使
  （実体 `«第十七条の二の三の長官権限の行使»`）について答え、行使する長官権限、権限に係る者、
  相手方（主たる事務所等又は事務所その他の施設である施設）は、その行使の事実とする。
* 「保有者であつた者」「銀行主要株主であつた者」は、以前の時点の状況（`«以前»`）においてそうであつたかで判断する。
* 銀行の本店は、その銀行の主たる営業所（`«破産法».«破産法第五条第一項の営業所の事実».«主たる営業所»`）とする（前条第二項と同じ。）。
* 事務所その他の施設は `«商法».«営業所»`（その者の `«置く営業所»`）、主たる事務所等は前条第一項の定義（法人の
  主たる営業所、個人の住所又は居所）による。関東財務局は `«財務省組織令».«関東財務局長»` とする。
* 第七項の指定に関する一の行為は実体（`«第十七条の二の三第五項又は第六項の指定»`）であり、指定をしたか、これを
  廃止し、又は変更したかをその事実とする。告示の義務は金融庁長官が負う（特定の者に対して負うものではない。）。
-/

open Horei

namespace «銀行法施行令»

instrument "357CO0000000040" "357CO0000000040_20260525_507CO0000000244" "政令" "銀行法施行令"

open «銀行法»

/-! ## 事実 -/

/-- 第一項〜第六項・第八項: 銀行主要株主等に関する長官権限の一の行使（届出の受理、報告の求め、立入検査など）。 -/
@[provision "17_2_3/2", term "長官権限" en "(an exercise of) Commissioner's authority", entity]
structure «第十七条の二の三の長官権限の行使» where
  deriving Repr, DecidableEq

/-- 第十七条の二の三の判断に必要な、長官権限の行使と、議決権の保有者、その事務所その他の施設、銀行主要株主及び
金融庁長官の指定に関する事実。 -/
@[provision "17_2_3", situation]
structure «第十七条の二の三の事実» extends «第十七条の二の二の事実», «銀行主要株主の事実» where
  /-- その行使に係る長官権限。 -/
  «第十七条の二の三_行使する長官権限» : Ref «第十七条の二の三の長官権限の行使» → Ref «権限»
  /-- その行使に係る者（銀行の主要株主基準値以上の数の議決権の保有者若しくは保有者であつた者又は銀行主要株主）。 -/
  «第十七条の二の三_権限に係る者» : Ref «第十七条の二の三の長官権限の行使» → Ref «民法».«人»
  /-- 権限に係る者に係るその長官権限について、その者が主要株主基準値以上の数の議決権の保有者であり、又は保有者で
  あつた銀行。 -/
  «第十七条の二の三_議決権に係る銀行» : («長官権限» : Ref «権限») → («権限に係る者» : Ref «民法».«人») → Ref «民法».«人»
  /-- 第四項: その行使が主たる事務所等に関するものか、事務所その他の施設（従たる事務所等であり得る。）に関する
  ものか。 -/
  «第十七条の二の三_相手方の別» : Ref «第十七条の二の三の長官権限の行使» → «第十七条の二の二_相手方の種類»
  /-- 第四項: 相手方である事務所その他の施設（施設である場合に限つて問う。）。 -/
  «第十七条の二の三_相手方である施設» : Ref «第十七条の二の三の長官権限の行使» → Ref «商法».«営業所»
  /-- 第五項: その者に係るその長官権限を、金融庁長官が特定長官権限として指定したか。 -/
  «第十七条の二の三第五項_金融庁長官の指定するもの» :
    («長官権限» : Ref «権限») → («権限に係る者» : Ref «民法».«人») → Bool
  /-- 第五項: 金融庁長官がその委任を受けるものとして指定した財務局長又は福岡財務支局長（指定がなければ none）。 -/
  «第十七条の二の三第五項_金融庁長官の指定する財務局長等» :
    («長官権限» : Ref «権限») → («権限に係る者» : Ref «民法».«人») → Option (Ref «国家行政組織法».«行政機関»)
  /-- 第六項: その者に係るその長官権限を、第一項から第四項までの規定を適用しないものとして金融庁長官が指定したか。 -/
  «第十七条の二の三第六項_金融庁長官の指定するもの» :
    («長官権限» : Ref «権限») → («権限に係る者» : Ref «民法».«人») → Bool
attribute [provision "17_2_3/2", term "長官権限" en "Commissioner's authority exercised"] «銀行法施行令».«第十七条の二の三の事実».«第十七条の二の三_行使する長官権限»
attribute [provision "17_2_3/1", term "銀行の主要株主基準値以上の数の議決権の保有者" context "届出の受理は、銀行の主要株主基準値以上の数の議決権の保有者又は" en "holder of voting rights to whom the authority relates"] «銀行法施行令».«第十七条の二の三の事実».«第十七条の二の三_権限に係る者»
attribute [provision "17_2_3/1", term "銀行" context "又は保有者であつた銀行" en "bank in which the voting rights are or were held"] «銀行法施行令».«第十七条の二の三の事実».«第十七条の二の三_議決権に係る銀行»
attribute [provision "17_2_3/4", term "銀行主要株主の従たる事務所等に関するもの" en "that concerning a secondary office, etc. of the bank major shareholder"] «銀行法施行令».«第十七条の二の三の事実».«第十七条の二の三_相手方の別»
attribute [provision "17_2_3/4", term "当該従たる事務所等" en "the secondary office, etc."] «銀行法施行令».«第十七条の二の三の事実».«第十七条の二の三_相手方である施設»
attribute [provision "17_2_3/5", term "金融庁長官の指定するもの" actor "金融庁長官" en "that designated by the Commissioner of the Financial Services Agency"] «銀行法施行令».«第十七条の二の三の事実».«第十七条の二の三第五項_金融庁長官の指定するもの»
attribute [provision "17_2_3/5", term "金融庁長官の指定する財務局長又は福岡財務支局長" actor "金融庁長官" en "Director-General of the Local Finance Bureau or of the Fukuoka Local Finance Branch Bureau designated by the Commissioner of the Financial Services Agency"] «銀行法施行令».«第十七条の二の三の事実».«第十七条の二の三第五項_金融庁長官の指定する財務局長等»
attribute [provision "17_2_3/6", term "金融庁長官の指定するもの" actor "金融庁長官" en "that designated by the Commissioner of the Financial Services Agency"] «銀行法施行令».«第十七条の二の三の事実».«第十七条の二の三第六項_金融庁長官の指定するもの»

/-! ## 第一項・第二項 -/

/-- 第一項: 権限に係る者が、議決権に係る銀行の主要株主基準値以上の数の議決権の保有者であり、又は保有者であつた者
（以前の時点の状況 `«以前»` において保有者であつた。）である。 -/
@[provision "17_2_3/1", term "銀行の主要株主基準値以上の数の議決権の保有者又は銀行の主要株主基準値以上の数の議決権の保有者であつた者が主要株主基準値以上の数の議決権の保有者であり、又は保有者であつた銀行"
    en "a holder of voting rights in a bank at or above the major shareholder threshold, or a person who was such a holder, and the bank in which that person holds or held voting rights at or above the threshold"]
def «第十七条の二の三第一項_保有者又は保有者であつた者» («以前» : «銀行主要株主の事実») (w : «第十七条の二の三の事実»)
    («長官権限» : Ref «権限») («権限に係る者» : Ref «民法».«人») : Prop :=
  «銀行» w.«to銀行の事実» (w.«第十七条の二の三_議決権に係る銀行» «長官権限» «権限に係る者») ∧
  («銀行の主要株主基準値以上の数の議決権の保有者» w.«to銀行主要株主の事実»
      «権限に係る者» (w.«第十七条の二の三_議決権に係る銀行» «長官権限» «権限に係る者») ∨
    «銀行の主要株主基準値以上の数の議決権の保有者» «以前»
      «権限に係る者» (w.«第十七条の二の三_議決権に係る銀行» «長官権限» «権限に係る者»))

instance («以前» : «銀行主要株主の事実») (w : «第十七条の二の三の事実») (k : Ref «権限») (p : Ref «民法».«人») :
    Decidable («第十七条の二の三第一項_保有者又は保有者であつた者» «以前» w k p) := by
  unfold «第十七条の二の三第一項_保有者又は保有者であつた者»; infer_instance

/-- 第一項: 法第五十二条の九第三項及び第五十三条第二項の規定による届出の受理。 -/
@[provision "17_2_3/1", term "法第五十二条の九第三項及び第五十三条第二項の規定による届出の受理"
    en "acceptance of notifications under Article 52-9, paragraph 3 and Article 53, paragraph 2 of the Act"]
def «第十七条の二の三第一項の届出の受理» («長官権限» : Ref «権限») : Prop :=
  «長官権限» ∈ [«第五十二条の九第三項の届出の受理の権限», «第五十三条第二項の届出の受理の権限»]

instance (k : Ref «権限») : Decidable («第十七条の二の三第一項の届出の受理» k) := by
  unfold «第十七条の二の三第一項の届出の受理»; infer_instance

/-- 第二項: 前条第一項第一号及び第二号に掲げる長官権限。 -/
@[provision "17_2_3/2", term "前条第一項第一号及び第二号に掲げる長官権限"
    en "Commissioner's authority listed in paragraph 1, items 1 and 2 of the preceding Article"]
def «第十七条の二の三第二項_前条第一項第一号及び第二号に掲げる長官権限» («長官権限» : Ref «権限») : Prop :=
  «第十七条の二の二第一項第一号の長官権限» «長官権限» ∨ «第十七条の二の二第一項第二号の長官権限» «長官権限»

instance (k : Ref «権限») : Decidable («第十七条の二の三第二項_前条第一項第一号及び第二号に掲げる長官権限» k) := by
  unfold «第十七条の二の三第二項_前条第一項第一号及び第二号に掲げる長官権限»; infer_instance

/-- 第二項: 前条第一項第一号及び第二号に掲げる長官権限で、前項の保有者又は保有者であつた者に係り、その者が保有者で
あり、又は保有者であつた銀行（前項の届出の受理に係る銀行）に関するものには、前条第一項にかかわらず前項を適用する。 -/
@[provision "17_2_3/2", term "前条第一項第一号及び第二号に掲げる長官権限であつて前項の保有者及び保有者であつた者に係るもの（前項の届出の受理に係る銀行に関するものに限る。）については、同条第一項の規定にかかわらず、前項の規定を適用する"
    en "notwithstanding paragraph 1 of the preceding Article, the preceding paragraph applies to the Commissioner's authority listed in items 1 and 2 of that paragraph that concerns the holders and former holders under the preceding paragraph (limited to that concerning the bank to which the acceptance of notification under the preceding paragraph relates)"]
def «第十七条の二の三第二項_前項の規定を適用する» («以前» : «銀行主要株主の事実») (w : «第十七条の二の三の事実»)
    («長官権限» : Ref «権限») («権限に係る者» : Ref «民法».«人») : Prop :=
  «第十七条の二の三第一項_保有者又は保有者であつた者» «以前» w «長官権限» «権限に係る者» ∧
  «第十七条の二の三第二項_前条第一項第一号及び第二号に掲げる長官権限» «長官権限»

instance («以前» : «銀行主要株主の事実») (w : «第十七条の二の三の事実») (k : Ref «権限») (p : Ref «民法».«人») :
    Decidable («第十七条の二の三第二項_前項の規定を適用する» «以前» w k p) := by
  unfold «第十七条の二の三第二項_前項の規定を適用する»; infer_instance

/-! ## 第三項各号 -/

/-- 第三項第一号: 法第五十二条の十一の規定による報告及び資料の提出の求め。 -/
@[provision "17_2_3/3/1", term "法第五十二条の十一の規定による報告及び資料の提出の求め"
    en "requests for reports and submission of materials under Article 52-11 of the Act"]
def «第十七条の二の三第三項第一号の長官権限» («長官権限» : Ref «権限») : Prop :=
  «長官権限» = «第五十二条の十一の報告又は資料の提出の求めの権限»

instance (k : Ref «権限») : Decidable («第十七条の二の三第三項第一号の長官権限» k) := by
  unfold «第十七条の二の三第三項第一号の長官権限»; infer_instance

/-- 第三項第二号: 法第五十二条の十二第一項の規定による質問及び立入検査。 -/
@[provision "17_2_3/3/2", term "法第五十二条の十二第一項の規定による質問及び立入検査"
    en "questioning and on-site inspection under Article 52-12, paragraph 1 of the Act"]
def «第十七条の二の三第三項第二号の長官権限» («長官権限» : Ref «権限») : Prop :=
  «長官権限» = «第五十二条の十二の立入検査の権限»

instance (k : Ref «権限») : Decidable («第十七条の二の三第三項第二号の長官権限» k) := by
  unfold «第十七条の二の三第三項第二号の長官権限»; infer_instance

/-- 第三項: 次に掲げる長官権限（第一号・第二号）。 -/
@[provision "17_2_3/3", term "次に掲げる長官権限" en "the following Commissioner's authority"]
def «第十七条の二の三第三項各号に掲げる長官権限» («長官権限» : Ref «権限») : Prop :=
  «第十七条の二の三第三項第一号の長官権限» «長官権限» ∨ «第十七条の二の三第三項第二号の長官権限» «長官権限»

instance (k : Ref «権限») : Decidable («第十七条の二の三第三項各号に掲げる長官権限» k) := by
  unfold «第十七条の二の三第三項各号に掲げる長官権限»; infer_instance

/-- 第三項: 権限に係る者が、議決権に係る銀行の銀行主要株主（その銀行の主要株主基準値以上の数の議決権の保有者で
ある。）である。 -/
@[provision "17_2_3/3", term "銀行主要株主が主要株主基準値以上の数の議決権の保有者である銀行"
    en "the bank in which the bank major shareholder holds voting rights at or above the major shareholder threshold"]
def «第十七条の二の三第三項_銀行主要株主» (w : «第十七条の二の三の事実»)
    («長官権限» : Ref «権限») («権限に係る者» : Ref «民法».«人») : Prop :=
  «銀行主要株主» w.«to銀行主要株主の事実» «権限に係る者»
    (w.«第十七条の二の三_議決権に係る銀行» «長官権限» «権限に係る者»)

instance (w : «第十七条の二の三の事実») (k : Ref «権限») (p : Ref «民法».«人») :
    Decidable («第十七条の二の三第三項_銀行主要株主» w k p) := by
  unfold «第十七条の二の三第三項_銀行主要株主»; infer_instance

/-! ## 第五項・第六項 指定 -/

/-- 第一項及び第二項に規定する長官権限: 保有者又は保有者であつた者に係る第一項の届出の受理、又は第二項により第一項を
適用する長官権限。 -/
@[provision "17_2_3/5", term "第一項及び第二項に規定する長官権限"
    en "Commissioner's authority prescribed in paragraphs 1 and 2"]
def «第十七条の二の三_第一項及び第二項に規定する長官権限» («以前» : «銀行主要株主の事実»)
    (w : «第十七条の二の三の事実») («長官権限» : Ref «権限») («権限に係る者» : Ref «民法».«人») : Prop :=
  («第十七条の二の三第一項_保有者又は保有者であつた者» «以前» w «長官権限» «権限に係る者» ∧
    «第十七条の二の三第一項の届出の受理» «長官権限») ∨
  «第十七条の二の三第二項_前項の規定を適用する» «以前» w «長官権限» «権限に係る者»

instance («以前» : «銀行主要株主の事実») (w : «第十七条の二の三の事実») (k : Ref «権限») (p : Ref «民法».«人») :
    Decidable («第十七条の二の三_第一項及び第二項に規定する長官権限» «以前» w k p) := by
  unfold «第十七条の二の三_第一項及び第二項に規定する長官権限»; infer_instance

/-- 第五項・第六項: 第一項及び第二項に規定する長官権限並びに第三項各号に掲げる長官権限。 -/
@[provision "17_2_3/5", term "第一項及び第二項に規定する長官権限並びに第三項各号に掲げる長官権限"
    en "Commissioner's authority prescribed in paragraphs 1 and 2 and Commissioner's authority listed in the items of paragraph 3"]
def «第十七条の二の三_指定の対象となる長官権限» («以前» : «銀行主要株主の事実») (w : «第十七条の二の三の事実»)
    («長官権限» : Ref «権限») («権限に係る者» : Ref «民法».«人») : Prop :=
  «第十七条の二の三_第一項及び第二項に規定する長官権限» «以前» w «長官権限» «権限に係る者» ∨
  «第十七条の二の三第三項各号に掲げる長官権限» «長官権限»

instance («以前» : «銀行主要株主の事実») (w : «第十七条の二の三の事実») (k : Ref «権限») (p : Ref «民法».«人») :
    Decidable («第十七条の二の三_指定の対象となる長官権限» «以前» w k p) := by
  unfold «第十七条の二の三_指定の対象となる長官権限»; infer_instance

/-- 第五項: 第一項及び第二項に規定する長官権限並びに第三項各号に掲げる長官権限のうち金融庁長官の指定するもの
（特定長官権限）。 -/
@[provision "17_2_3/5", term "第一項及び第二項に規定する長官権限並びに第三項各号に掲げる長官権限のうち金融庁長官の指定するもの（次項において「特定長官権限」という。）"
    en "Commissioner's authority prescribed in paragraphs 1 and 2 and listed in the items of paragraph 3 that is designated by the Commissioner (referred to in the following paragraph as \"specified Commissioner's authority\")"]
def «第十七条の二の三第五項_特定長官権限» («以前» : «銀行主要株主の事実») (w : «第十七条の二の三の事実»)
    («長官権限» : Ref «権限») («権限に係る者» : Ref «民法».«人») : Prop :=
  «第十七条の二の三_指定の対象となる長官権限» «以前» w «長官権限» «権限に係る者» ∧
  w.«第十七条の二の三第五項_金融庁長官の指定するもの» «長官権限» «権限に係る者» = true

instance («以前» : «銀行主要株主の事実») (w : «第十七条の二の三の事実») (k : Ref «権限») (p : Ref «民法».«人») :
    Decidable («第十七条の二の三第五項_特定長官権限» «以前» w k p) := by
  unfold «第十七条の二の三第五項_特定長官権限»; infer_instance

/-- 第五項: 特定長官権限については、前各項の規定にかかわらず、金融庁長官の指定する財務局長又は福岡財務支局長に
委任する。 -/
@[provision "17_2_3/5", term "第一項及び第二項に規定する長官権限並びに第三項各号に掲げる長官権限のうち金融庁長官の指定するもの（次項において「特定長官権限」という。）については、前各項の規定にかかわらず、金融庁長官の指定する財務局長又は福岡財務支局長に委任する"
    en "notwithstanding the preceding paragraphs, specified Commissioner's authority is delegated to the Director-General of the Local Finance Bureau or of the Fukuoka Local Finance Branch Bureau designated by the Commissioner"]
def «第十七条の二の三第五項_指定する局長に委任される» («以前» : «銀行主要株主の事実»)
    (w : «第十七条の二の三の事実») («長官権限» : Ref «権限») («権限に係る者» : Ref «民法».«人»)
    («財務局長等» : Ref «国家行政組織法».«行政機関») : Prop :=
  «第十七条の二の三第五項_特定長官権限» «以前» w «長官権限» «権限に係る者» ∧
  w.«第十七条の二の三第五項_金融庁長官の指定する財務局長等» «長官権限» «権限に係る者» = some «財務局長等»

instance («以前» : «銀行主要株主の事実») (w : «第十七条の二の三の事実») (k : Ref «権限») (p : Ref «民法».«人»)
    (o : Ref «国家行政組織法».«行政機関») :
    Decidable («第十七条の二の三第五項_指定する局長に委任される» «以前» w k p o) := by
  unfold «第十七条の二の三第五項_指定する局長に委任される»; infer_instance

/-- 第六項: 第一項から第四項までの規定は、第一項及び第二項に規定する長官権限並びに第三項各号に掲げる長官権限
（特定長官権限を除く。）のうち金融庁長官の指定するものについては、適用しない。 -/
@[provision "17_2_3/6", term "第一項から第四項までの規定は、第一項及び第二項に規定する長官権限並びに第三項各号に掲げる長官権限（特定長官権限を除く。）のうち金融庁長官の指定するものについては、適用しない"
    en "paragraphs 1 to 4 do not apply to Commissioner's authority prescribed in paragraphs 1 and 2 and listed in the items of paragraph 3 (excluding specified Commissioner's authority) that is designated by the Commissioner"]
def «第十七条の二の三第六項_第一項から第四項までの規定を適用しない» («以前» : «銀行主要株主の事実»)
    (w : «第十七条の二の三の事実») («長官権限» : Ref «権限») («権限に係る者» : Ref «民法».«人») : Prop :=
  «第十七条の二の三_指定の対象となる長官権限» «以前» w «長官権限» «権限に係る者» ∧
  ¬ «第十七条の二の三第五項_特定長官権限» «以前» w «長官権限» «権限に係る者» ∧
  w.«第十七条の二の三第六項_金融庁長官の指定するもの» «長官権限» «権限に係る者» = true

instance («以前» : «銀行主要株主の事実») (w : «第十七条の二の三の事実») (k : Ref «権限») (p : Ref «民法».«人») :
    Decidable («第十七条の二の三第六項_第一項から第四項までの規定を適用しない» «以前» w k p) := by
  unfold «第十七条の二の三第六項_第一項から第四項までの規定を適用しない»; infer_instance

/-! ## 第一項・第二項の委任 -/

/-- 第一項（第二項により適用する場合を含む。）: 保有者又は保有者であつた者に係る第一項の届出の受理及び第二項の
長官権限は、当該銀行の本店の所在地を管轄する財務局長等に委任する（第五項の特定長官権限及び第六項の指定するものを
除く。）。 -/
@[provision "17_2_3/1", term "法第五十二条の九第三項及び第五十三条第二項の規定による届出の受理は、銀行の主要株主基準値以上の数の議決権の保有者又は銀行の主要株主基準値以上の数の議決権の保有者であつた者が主要株主基準値以上の数の議決権の保有者であり、又は保有者であつた銀行の本店の所在地を管轄する財務局長（当該所在地が福岡財務支局の管轄区域内にある場合にあつては、福岡財務支局長）に委任する"
    en "acceptance of notifications under Article 52-9(3) and Article 53(2) of the Act is delegated to the Director-General of the Local Finance Bureau with jurisdiction over the location of the head office of the bank in which a holder (or former holder) of voting rights at or above the major shareholder threshold holds or held them (the Director-General of the Fukuoka Local Finance Branch Bureau if that location is within its jurisdiction)",
    defines part «銀行法».«政令による再委任»]
def «第十七条の二の三_財務局長等に委任される» («以前» : «銀行主要株主の事実») (w : «第十七条の二の三の事実»)
    («長官権限» : Ref «権限») («権限に係る者» : Ref «民法».«人») : Prop :=
  «第十七条の二_長官権限» w.«to権限の委任の事実» «長官権限» ∧
  «第十七条の二の三_第一項及び第二項に規定する長官権限» «以前» w «長官権限» «権限に係る者» ∧
  ¬ «第十七条の二の三第五項_特定長官権限» «以前» w «長官権限» «権限に係る者» ∧
  ¬ «第十七条の二の三第六項_第一項から第四項までの規定を適用しない» «以前» w «長官権限» «権限に係る者»

instance («以前» : «銀行主要株主の事実») (w : «第十七条の二の三の事実») (k : Ref «権限») (p : Ref «民法».«人») :
    Decidable («第十七条の二の三_財務局長等に委任される» «以前» w k p) := by
  unfold «第十七条の二の三_財務局長等に委任される»; infer_instance

/-- 第一項: 議決権に係る銀行の本店（主たる営業所）の所在地を管轄する財務局長（当該所在地が福岡財務支局の管轄区域
内にある場合にあつては、福岡財務支局長。本店がないとき、又は国外にあるときは none）。 -/
@[provision "17_2_3/1", term "本店の所在地を管轄する財務局長（当該所在地が福岡財務支局の管轄区域内にある場合にあつては、福岡財務支局長）"
    en "Director-General of the Local Finance Bureau with jurisdiction over the location of the head office (the Director-General of the Fukuoka Local Finance Branch Bureau if that location is within its jurisdiction)"]
def «第十七条の二の三第一項_本店の所在地を管轄する財務局長等» (w : «第十七条の二の三の事実»)
    («長官権限» : Ref «権限») («権限に係る者» : Ref «民法».«人») : Option (Ref «国家行政組織法».«行政機関») :=
  (w.«主たる営業所» (w.«第十七条の二の三_議決権に係る銀行» «長官権限» «権限に係る者»)).bind
    (fun o => «第十七条の二_所在地を管轄する財務局長等» (w.«営業所の所在地» o))

/-- 第一項・第二項: 委任を受けた銀行の本店の所在地を管轄する財務局長又は福岡財務支局長が行う。 -/
@[provision "17_2_3/1", term "本店の所在地を管轄する財務局長（当該所在地が福岡財務支局の管轄区域内にある場合にあつては、福岡財務支局長）に委任する"
    en "is delegated to the Director-General of the Local Finance Bureau with jurisdiction over the location of the head office (the Director-General of the Fukuoka Local Finance Branch Bureau if that location is within its jurisdiction)"]
def «第十七条の二の三第一項_本店の所在地を管轄する局長が行う» («以前» : «銀行主要株主の事実»)
    (w : «第十七条の二の三の事実») («長官権限» : Ref «権限») («権限に係る者» : Ref «民法».«人»)
    («財務局長等» : Ref «国家行政組織法».«行政機関») : Prop :=
  «第十七条の二の三_財務局長等に委任される» «以前» w «長官権限» «権限に係る者» ∧
  «第十七条の二の三第一項_本店の所在地を管轄する財務局長等» w «長官権限» «権限に係る者» = some «財務局長等»

instance («以前» : «銀行主要株主の事実») (w : «第十七条の二の三の事実») (k : Ref «権限») (p : Ref «民法».«人»)
    (o : Ref «国家行政組織法».«行政機関») :
    Decidable («第十七条の二の三第一項_本店の所在地を管轄する局長が行う» «以前» w k p o) := by
  unfold «第十七条の二の三第一項_本店の所在地を管轄する局長が行う»; infer_instance

/-! ## 第八項 主たる事務所等 -/

/-- 第八項: 権限に係る者が外国人（個人で日本の国籍を有しない者）又は外国法人である（前条第六項と同じ。）。 -/
@[provision "17_2_3/8", term "外国人又は外国法人" en "foreign national or foreign juridical person"]
def «第十七条の二の三第八項_外国人又は外国法人» (w : «第十七条の二の三の事実»)
    («権限に係る者» : Ref «民法».«人») : Prop :=
  «第十七条の二の二第六項_外国人又は外国法人» w.«to第十七条の二の二の事実» «権限に係る者»

instance (w : «第十七条の二の三の事実») (p : Ref «民法».«人») :
    Decidable («第十七条の二の三第八項_外国人又は外国法人» w p) := by
  unfold «第十七条の二の三第八項_外国人又は外国法人»; infer_instance

/-- 第八項: 外国人又は外国法人である銀行主要株主（銀行主要株主が銀行主要株主でなくなつた場合における当該銀行主要
株主であつた者を含む。以前の時点の状況 `«以前»` において銀行主要株主であつた。）である。 -/
@[provision "17_2_3/8", term "銀行主要株主（外国人又は外国法人であるものに限り、銀行主要株主が銀行主要株主でなくなつた場合における当該銀行主要株主であつた者を含む。以下この項において同じ。）"
    en "bank major shareholder (limited to a foreign national or foreign juridical person, and including a former bank major shareholder after it ceased to be one; the same applies hereinafter in this paragraph)"]
def «第十七条の二の三第八項_外国人又は外国法人である銀行主要株主» («以前» : «銀行主要株主の事実»)
    (w : «第十七条の二の三の事実») («長官権限» : Ref «権限») («権限に係る者» : Ref «民法».«人») : Prop :=
  «第十七条の二の三第八項_外国人又は外国法人» w «権限に係る者» ∧
  («銀行主要株主» w.«to銀行主要株主の事実» «権限に係る者»
      (w.«第十七条の二の三_議決権に係る銀行» «長官権限» «権限に係る者») ∨
    «銀行主要株主» «以前» «権限に係る者» (w.«第十七条の二の三_議決権に係る銀行» «長官権限» «権限に係る者»))

instance («以前» : «銀行主要株主の事実») (w : «第十七条の二の三の事実») (k : Ref «権限») (p : Ref «民法».«人») :
    Decidable («第十七条の二の三第八項_外国人又は外国法人である銀行主要株主» «以前» w k p) := by
  unfold «第十七条の二の三第八項_外国人又は外国法人である銀行主要株主»; infer_instance

/-- 第八項: 権限に係る者が国内に事務所その他の施設を有する（前条第六項と同じ。）。 -/
@[provision "17_2_3/8", term "国内に事務所その他の施設を有する" en "has an office or other facility in Japan"]
def «第十七条の二の三第八項_国内に事務所その他の施設を有する» (w : «第十七条の二の三の事実»)
    («権限に係る者» : Ref «民法».«人») : Prop :=
  «第十七条の二の二第六項_国内に事務所その他の施設を有する» w.«to第十七条の二の二の事実» «権限に係る者»

instance (w : «第十七条の二の三の事実») (p : Ref «民法».«人») :
    Decidable («第十七条の二の三第八項_国内に事務所その他の施設を有する» w p) := by
  unfold «第十七条の二の三第八項_国内に事務所その他の施設を有する»; infer_instance

/-- 第八項により前各項を適用する場合の、銀行主要株主の主たる事務所等の所在地を管轄する財務局長又は福岡財務支局長。
外国人又は外国法人である銀行主要株主で国内に事務所その他の施設を有するものは国内における主たる事務所等の所在地を
管轄するもの、有しないものは主たる事務所等が関東財務局の管轄区域内に所在するものとみなして関東財務局長。 -/
@[provision "17_2_3/8", term "銀行主要株主（外国人又は外国法人であるものに限り、銀行主要株主が銀行主要株主でなくなつた場合における当該銀行主要株主であつた者を含む。以下この項において同じ。）で国内に事務所その他の施設を有するものについては国内における主たる事務所等を主たる事務所等と、銀行主要株主で国内に事務所その他の施設を有しないものについては主たる事務所等が関東財務局の管轄区域内に所在するものとみなして、前各項の規定を適用する"
    en "the preceding paragraphs apply by deeming, for a bank major shareholder (limited to foreign nationals or foreign juridical persons, including former ones) that has an office or other facility in Japan, its principal office, etc. in Japan to be its principal office, etc., and for one that has none, its principal office, etc. to be located within the jurisdiction of the Kanto Local Finance Bureau"]
def «第十七条の二の三第八項_主たる事務所等の所在地を管轄する財務局等» («以前» : «銀行主要株主の事実»)
    (w : «第十七条の二の三の事実») («長官権限» : Ref «権限») («権限に係る者» : Ref «民法».«人») :
    Option (Ref «国家行政組織法».«行政機関») :=
  if «第十七条の二の三第八項_外国人又は外国法人である銀行主要株主» «以前» w «長官権限» «権限に係る者» then
    if «第十七条の二の三第八項_国内に事務所その他の施設を有する» w «権限に係る者» then
      (w.«第十七条の二の二_国内における主たる事務所等» «権限に係る者»).bind
        (fun o => «第十七条の二_所在地を管轄する財務局長等» (w.«営業所の所在地» o))
    else some «財務省組織令».«関東財務局長»
  else «第十七条の二の二第一項_主たる事務所等の所在地を管轄する財務局長等» w.«to第十七条の二の二の事実» «権限に係る者»

/-! ## 第三項・第四項 -/

/-- 第三項: 次に掲げる長官権限は、銀行主要株主の主たる事務所等（第八項により適用する場合を含む。）又は銀行主要株主が
主要株主基準値以上の数の議決権の保有者である銀行の本店の所在地を管轄する財務局長（福岡財務支局の管轄区域内にあつては
福岡財務支局長）も行うことができる（第五項の特定長官権限及び第六項の指定するものを除く。）。 -/
@[provision "17_2_3/3", term "次に掲げる長官権限は、銀行主要株主の主たる事務所等又は銀行主要株主が主要株主基準値以上の数の議決権の保有者である銀行の本店の所在地を管轄する財務局長（当該所在地が福岡財務支局の管轄区域内にある場合にあつては、福岡財務支局長）も行うことができる"
    en "the following Commissioner's authority may also be exercised by the Director-General of the Local Finance Bureau with jurisdiction over the location of the principal office, etc. of the bank major shareholder or of the head office of the bank in which the bank major shareholder holds voting rights at or above the major shareholder threshold (the Director-General of the Fukuoka Local Finance Branch Bureau if that location is within its jurisdiction)"]
def «第十七条の二の三第三項_主たる事務所等又は本店の所在地を管轄する局長も行うことができる»
    («以前» : «銀行主要株主の事実») (w : «第十七条の二の三の事実»)
    («行使» : Ref «第十七条の二の三の長官権限の行使») («財務局長等» : Ref «国家行政組織法».«行政機関») : Prop :=
  «第十七条の二_長官権限» w.«to権限の委任の事実» (w.«第十七条の二の三_行使する長官権限» «行使») ∧
  «第十七条の二の三第三項各号に掲げる長官権限» (w.«第十七条の二の三_行使する長官権限» «行使») ∧
  «第十七条の二の三第三項_銀行主要株主» w (w.«第十七条の二の三_行使する長官権限» «行使») (w.«第十七条の二の三_権限に係る者» «行使») ∧
  ¬ «第十七条の二の三第五項_特定長官権限» «以前» w (w.«第十七条の二の三_行使する長官権限» «行使»)
    (w.«第十七条の二の三_権限に係る者» «行使») ∧
  ¬ «第十七条の二の三第六項_第一項から第四項までの規定を適用しない» «以前» w (w.«第十七条の二の三_行使する長官権限» «行使»)
    (w.«第十七条の二の三_権限に係る者» «行使») ∧
  («第十七条の二の三第八項_主たる事務所等の所在地を管轄する財務局等» «以前» w (w.«第十七条の二の三_行使する長官権限» «行使»)
      (w.«第十七条の二の三_権限に係る者» «行使») = some «財務局長等» ∨
    «第十七条の二の三第一項_本店の所在地を管轄する財務局長等» w (w.«第十七条の二の三_行使する長官権限» «行使»)
      (w.«第十七条の二の三_権限に係る者» «行使») = some «財務局長等»)

instance («以前» : «銀行主要株主の事実») (w : «第十七条の二の三の事実») (e : Ref «第十七条の二の三の長官権限の行使»)
    (o : Ref «国家行政組織法».«行政機関») :
    Decidable («第十七条の二の三第三項_主たる事務所等又は本店の所在地を管轄する局長も行うことができる» «以前» w e o) := by
  unfold «第十七条の二の三第三項_主たる事務所等又は本店の所在地を管轄する局長も行うことができる»; infer_instance

/-- 第四項: その施設が銀行主要株主の従たる事務所等（主たる事務所等（第八項により適用する場合を含む。）以外の事務所
その他の施設）である。第八項の外国人又は外国法人である銀行主要株主で国内に事務所その他の施設を有するものは国内に
おける主たる事務所等、有しないものはいずれの施設も主たる事務所等でない。個人の住所又は居所もいずれの施設でもない。 -/
@[provision "17_2_3/4", term "銀行主要株主の従たる事務所等" en "secondary office, etc. of the bank major shareholder"]
def «第十七条の二の三第四項_従たる事務所等» («以前» : «銀行主要株主の事実») (w : «第十七条の二の三の事実»)
    («長官権限» : Ref «権限») («権限に係る者» : Ref «民法».«人») («施設» : Ref «商法».«営業所») : Prop :=
  «施設» ∈ w.«置く営業所» «権限に係る者» ∧
  (if «第十七条の二の三第八項_外国人又は外国法人である銀行主要株主» «以前» w «長官権限» «権限に係る者» then
      if «第十七条の二の三第八項_国内に事務所その他の施設を有する» w «権限に係る者» then
        w.«第十七条の二の二_国内における主たる事務所等» «権限に係る者»
      else none
    else if «民法».«個人» (w.«人としての事実» «権限に係る者») then none
    else w.«主たる営業所» «権限に係る者») ≠ some «施設»

instance («以前» : «銀行主要株主の事実») (w : «第十七条の二の三の事実») (k : Ref «権限») (p : Ref «民法».«人»)
    (o : Ref «商法».«営業所») : Decidable («第十七条の二の三第四項_従たる事務所等» «以前» w k p o) := by
  unfold «第十七条の二の三第四項_従たる事務所等»; infer_instance

/-- 第四項: 当該従たる事務所等（相手方である施設）の所在地を管轄する財務局長（福岡財務支局の管轄区域内にあつては
福岡財務支局長）である。 -/
@[provision "17_2_3/4", term "当該従たる事務所等の所在地を管轄する財務局長（当該所在地が福岡財務支局の管轄区域内にある場合にあつては、福岡財務支局長）"
    en "Director-General of the Local Finance Bureau with jurisdiction over the location of the secondary office, etc. (the Director-General of the Fukuoka Local Finance Branch Bureau if that location is within its jurisdiction)"]
def «第十七条の二の三第四項_従たる事務所等の所在地を管轄する局長» (w : «第十七条の二の三の事実»)
    («行使» : Ref «第十七条の二の三の長官権限の行使») («財務局長等» : Ref «国家行政組織法».«行政機関») : Prop :=
  «第十七条の二_所在地を管轄する財務局長等» (w.«営業所の所在地» (w.«第十七条の二の三_相手方である施設» «行使»)) =
    some «財務局長等»

instance (w : «第十七条の二の三の事実») (e : Ref «第十七条の二の三の長官権限の行使»)
    (o : Ref «国家行政組織法».«行政機関») :
    Decidable («第十七条の二の三第四項_従たる事務所等の所在地を管轄する局長» w e o) := by
  unfold «第十七条の二の三第四項_従たる事務所等の所在地を管轄する局長»; infer_instance

/-- 第四項: 前項各号に掲げる権限で銀行主要株主の従たる事務所等に関するものについては、前項に規定する財務局長又は
福岡財務支局長のほか、当該従たる事務所等の所在地を管轄する財務局長（福岡財務支局の管轄区域内にあつては福岡財務
支局長）も行うことができる（第五項の特定長官権限及び第六項の指定するものを除く。）。 -/
@[provision "17_2_3/4", term "前項各号に掲げる権限で銀行主要株主の従たる事務所等に関するものについては、前項に規定する財務局長又は福岡財務支局長のほか、当該従たる事務所等の所在地を管轄する財務局長（当該所在地が福岡財務支局の管轄区域内にある場合にあつては、福岡財務支局長）も行うことができる"
    en "authority listed in the items of the preceding paragraph that concerns a secondary office, etc. of the bank major shareholder may also be exercised, in addition to the Director-General prescribed in the preceding paragraph, by the Director-General of the Local Finance Bureau with jurisdiction over the location of that secondary office, etc. (the Director-General of the Fukuoka Local Finance Branch Bureau if that location is within its jurisdiction)"]
def «第十七条の二の三第四項_従たる事務所等の所在地を管轄する局長も行うことができる»
    («以前» : «銀行主要株主の事実») (w : «第十七条の二の三の事実»)
    («行使» : Ref «第十七条の二の三の長官権限の行使») («財務局長等» : Ref «国家行政組織法».«行政機関») : Prop :=
  «第十七条の二_長官権限» w.«to権限の委任の事実» (w.«第十七条の二の三_行使する長官権限» «行使») ∧
  «第十七条の二の三第三項各号に掲げる長官権限» (w.«第十七条の二の三_行使する長官権限» «行使») ∧
  «第十七条の二の三第三項_銀行主要株主» w (w.«第十七条の二の三_行使する長官権限» «行使») (w.«第十七条の二の三_権限に係る者» «行使») ∧
  ¬ «第十七条の二の三第五項_特定長官権限» «以前» w (w.«第十七条の二の三_行使する長官権限» «行使»)
    (w.«第十七条の二の三_権限に係る者» «行使») ∧
  ¬ «第十七条の二の三第六項_第一項から第四項までの規定を適用しない» «以前» w (w.«第十七条の二の三_行使する長官権限» «行使»)
    (w.«第十七条の二の三_権限に係る者» «行使») ∧
  w.«第十七条の二の三_相手方の別» «行使» = .«事務所その他の施設» ∧
  «第十七条の二の三第四項_従たる事務所等» «以前» w (w.«第十七条の二の三_行使する長官権限» «行使»)
    (w.«第十七条の二の三_権限に係る者» «行使») (w.«第十七条の二の三_相手方である施設» «行使») ∧
  «第十七条の二の三第四項_従たる事務所等の所在地を管轄する局長» w «行使» «財務局長等»

instance («以前» : «銀行主要株主の事実») (w : «第十七条の二の三の事実») (e : Ref «第十七条の二の三の長官権限の行使»)
    (o : Ref «国家行政組織法».«行政機関») :
    Decidable («第十七条の二の三第四項_従たる事務所等の所在地を管轄する局長も行うことができる» «以前» w e o) := by
  unfold «第十七条の二の三第四項_従たる事務所等の所在地を管轄する局長も行うことができる»; infer_instance

/-! ## 第七項 -/

/-- 第七項: 金融庁長官がした第五項又は第六項の指定に関する一の行為（指定、その廃止又は変更）。 -/
@[provision "17_2_3/7", term "前二項の規定による指定" en "designation under the preceding two paragraphs", entity]
structure «第十七条の二の三第五項又は第六項の指定» where
  deriving Repr, DecidableEq

/-- 第七項の判断に必要な、指定に関する行為とその告示に関する事実。 -/
@[provision "17_2_3/7", situation]
structure «第十七条の二の三第七項の事実» where
  /-- 金融庁長官が前二項の規定による指定をしたか。 -/
  «第十七条の二の三第七項_指定をした» : Ref «第十七条の二の三第五項又は第六項の指定» → Bool
  /-- 金融庁長官がその指定を廃止し、又は変更したか。 -/
  «第十七条の二の三第七項_これを廃止し又は変更した» : Ref «第十七条の二の三第五項又は第六項の指定» → Bool
  /-- 金融庁長官がその旨を告示したか。 -/
  «第十七条の二の三第七項_その旨を告示した» : Ref «第十七条の二の三第五項又は第六項の指定» → Bool
attribute [provision "17_2_3/7", term "前二項の規定による指定をした" actor "金融庁長官" en "has made a designation under the preceding two paragraphs"] «銀行法施行令».«第十七条の二の三第七項の事実».«第十七条の二の三第七項_指定をした»
attribute [provision "17_2_3/7", term "これを廃止し、又は変更した" actor "金融庁長官" en "has abolished or changed it"] «銀行法施行令».«第十七条の二の三第七項の事実».«第十七条の二の三第七項_これを廃止し又は変更した»
attribute [provision "17_2_3/7", term "その旨を告示する" actor "金融庁長官" en "gives public notice to that effect"] «銀行法施行令».«第十七条の二の三第七項の事実».«第十七条の二の三第七項_その旨を告示した»

/-- 第七項: 金融庁長官は、前二項の規定による指定をした場合には、その旨を告示するものとする。これを廃止し、又は変更
したときも、同様とする。期限の定めはなく、特定の者に対して負うものではない。 -/
@[provision "17_2_3/7", term "金融庁長官は、前二項の規定による指定をした場合には、その旨を告示するものとする。これを廃止し、又は変更したときも、同様とする"
    actor "金融庁長官"
    en "when the Commissioner of the Financial Services Agency has made a designation under the preceding two paragraphs, the Commissioner is to give public notice to that effect; the same applies when it is abolished or changed"]
def «第十七条の二の三第七項_告示義務» (w : «第十七条の二の三第七項の事実»)
    («指定» : Ref «第十七条の二の三第五項又は第六項の指定») : Option (Duty «民法».«人» «国家行政組織法».«行政機関») :=
  if w.«第十七条の二の三第七項_指定をした» «指定» || w.«第十七条の二の三第七項_これを廃止し又は変更した» «指定» then
    some { obligor := .organ «金融庁設置法».«金融庁長官», owedTo := .none, deadline := .continuing }
  else none

end «銀行法施行令»
