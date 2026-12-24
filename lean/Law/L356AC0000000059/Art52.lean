import Horei
import Law.L323AC0000000120.Organs
import Law.L132AC0000000048.Offices
import Law.L356AC0000000059.Art2
import Law.L356AC0000000059.Art47
import Law.L356AC0000000059.Art49
import Law.L356AC0000000059.Art59
import Law.L357CO0000000040.Art1_2

/-! # 銀行法 第五十二条（外国銀行の駐在員事務所の設置の届出等）

第一項（駐在員事務所その他の施設の設置の事前届出、第一号・第二号の業務）、第二項（内閣総理大臣の
報告又は資料の提出の求め）、第三項（施設・業務の廃止及び届出事項の変更の届出）を符号化する。

* 「外国銀行」（第十条第二項第八号: 外国の法令に準拠して外国において銀行業を営む者（第四条第五項に
  規定する銀行等を除く。））は、同じ定義を一人の者について判定する銀行法施行令第一条の二の
  `«銀行法施行令».«外国銀行»` を呼ぶ。
* 第一項の「あらかじめ」は施設を設置し（又は既存の施設で業務を開始し）ようとする日に対する
  `Deadline.inAdvanceOf`。「その他内閣府令で定める事項」（銀行法施行規則）は委任事項の入力。
* 第二項の「公益上必要があると認めるとき」は不確定概念（`status "open"`）の入力。
* 第三項の「遅滞なく」は `Deadline.withoutDelay` であり、遅滞なく届け出たかは入力。

読み方（関係による符号化。`Horei.Relation`）:

* 外国銀行は人（`Ref «民法».«人»`）であり、規定はこれを `«外国銀行»` として受け取る。括弧書の「外国銀行が外国銀行支店を
  設けている場合は、当該外国銀行支店」は、第四十九条の `«外国銀行支店»`（その外国銀行の営業所のうちに第四十七条
  第二項の外国銀行支店がある。）で判断し、そのときは第四十七条第二項により一の銀行とみなされる外国銀行支店
  （`«第四十七条第二項_一の銀行とみなされる外国銀行支店»`。一の者）が届出等をする者となる（`«第五十二条の届出等をする者»`。
  旧符号化は名宛人の別の列挙を返していた。）。
* 駐在員事務所その他の施設は `«商法».«営業所»` の実体であり、その外国銀行が日本において設置し、又は設置しようと
  する施設（他の目的により設置している施設で当該業務を行おうとするものを含む。）をすべて挙げ
  （`«第五十二条_日本における施設»`）、その施設で行う第一項各号の業務、設置し又は業務を開始しようとする日をその施設の
  事実とする。所在地は商法の営業所の事実である。各号に掲げる業務を一も行わない施設は第一項の施設に当たらない。
* 第一項の届出、第二項の求め、第三項の事由は実体（`«第五十二条第一項の届出»`、`«第五十二条第二項の求め»`、
  `«第五十二条第三項の事由»`）であり、施設ごとにすべてを挙げる（旧符号化は一の外国銀行とその施設の記録であつた。）。
  第三項の事由は、その施設を廃止したとき、その施設で行う各号の業務を廃止したとき、その他届け出た事項を変更した
  ときのいずれかであり、どれに当たるかで届出義務は変わらない。
* 第一項・第三項の届出は内閣総理大臣に対するものであり、届出の受理の権限（本条が名指す定数）を第五十九条により
  行う行政機関に対して負う。第二項の求めの権限も定数とし、その権限を行う行政機関を第五十九条で定める。
-/

open Horei

namespace «銀行法»

instrument "356AC0000000059" "356AC0000000059_20260812_508AC0000000064" "法律" "銀行法"

/-! ## 権限 -/

/-- 第一項: 駐在員事務所その他の施設の設置の届出を受理する権限。 -/
@[provision "52/1", term "内閣総理大臣に届け出"
    en "notify the Prime Minister (authority to receive the notification of establishment of a facility)"]
def «第五十二条第一項の届出の受理の権限» : Ref «権限» := named% "銀行法第五十二条第一項の届出の受理"

/-- 第二項: 報告又は資料の提出を求める権限。 -/
@[provision "52/2", term "報告又は資料の提出を求めることができる"
    en "may request reports or the submission of materials (authority)"]
def «第五十二条第二項の報告又は資料の提出の求めの権限» : Ref «権限» :=
  named% "銀行法第五十二条第二項の報告又は資料の提出の求め"

/-- 第三項: 施設の廃止等の届出を受理する権限。 -/
@[provision "52/3", term "内閣総理大臣に届け出"
    en "notify the Prime Minister (authority to receive the notification of closure or changes)"]
def «第五十二条第三項の届出の受理の権限» : Ref «権限» := named% "銀行法第五十二条第三項の届出の受理"

/-! ## 事実 -/

/-- 第一項各号: 日本において駐在員事務所その他の施設で行う業務の別。 -/
@[provision "52/1", term "次に掲げる業務" en "the following business"]
inductive «第五十二条の施設で行う業務» where
  /-- 第一号: 銀行の業務に関する情報の収集又は提供。 -/
  | «銀行の業務に関する情報の収集又は提供»
  /-- 第二号: その他銀行の業務に関連を有する業務。 -/
  | «その他銀行の業務に関連を有する業務»
  deriving Repr, DecidableEq
attribute [provision "52/1/1", term "銀行の業務に関する情報の収集又は提供" en "collection or provision of information concerning banking business"] «銀行法».«第五十二条の施設で行う業務».«銀行の業務に関する情報の収集又は提供»
attribute [provision "52/1/2", term "その他銀行の業務に関連を有する業務" en "other business related to banking business"] «銀行法».«第五十二条の施設で行う業務».«その他銀行の業務に関連を有する業務»

/-- 第一項: 施設についてした一の届出。 -/
@[provision "52/1", term "届け出" en "notification", entity]
structure «第五十二条第一項の届出» where
  deriving Repr, DecidableEq

/-- 第二項: 内閣総理大臣がする一の報告又は資料の提出の求め。 -/
@[provision "52/2", term "報告又は資料の提出を求め" en "request for reports or the submission of materials", entity]
structure «第五十二条第二項の求め» where
  deriving Repr, DecidableEq

/-- 第三項: 施設について生じた一の事由（廃止又は変更）と、その届出。 -/
@[provision "52/3", term "その設置した第一項の施設を廃止したとき、当該施設において行う同項各号に掲げる業務を廃止したときその他同項の規定により届け出た事項を変更したとき" en "when it has closed the facility, discontinued the business conducted there, or otherwise changed a notified matter (one such event)", entity]
structure «第五十二条第三項の事由» where
  deriving Repr, DecidableEq

/-- 第五十二条の判断に必要な、外国銀行（第四十七条）とその日本における施設、届出及び求めに関する事実。 -/
@[provision "52", situation]
structure «第五十二条の事実» extends «第四十七条の外国銀行の事実» where
  /-- 第一項: その外国銀行が日本において設置し、又は設置しようとする駐在員事務所その他の施設（他の目的により設置
  している事務所その他の施設で第一項の業務を行おうとするものを含む。すべてを挙げる。）。 -/
  «第五十二条_日本における施設» : Ref «民法».«人» → List (Ref «商法».«営業所»)
  /-- 第一項: その施設で行う各号に掲げる業務（行わなければ空）。 -/
  «第五十二条_施設で行う業務» : Ref «商法».«営業所» → List «第五十二条の施設で行う業務»
  /-- 第一項: その施設を設置し、又は既存の施設において当該業務を開始しようとする日（「あらかじめ」の基準日）。 -/
  «第五十二条_施設を設置し又は業務を開始しようとする日» : Ref «商法».«営業所» → Date
  /-- 第一項: その施設についてした届出（すべてを挙げる。）。 -/
  «第五十二条_施設についての第一項の届出» : Ref «商法».«営業所» → List (Ref «第五十二条第一項の届出»)
  /-- 第一項: その届出をした日。 -/
  «第五十二条第一項の届出をした日» : Ref «第五十二条第一項の届出» → Date
  /-- 第一項: その届出で当該業務の内容を届け出たか。 -/
  «第五十二条第一項の業務の内容を届け出た» : Ref «第五十二条第一項の届出» → Bool
  /-- 第一項: その届出で当該業務を行う施設の所在地を届け出たか。 -/
  «第五十二条第一項の施設の所在地を届け出た» : Ref «第五十二条第一項の届出» → Bool
  /-- 第一項: その届出でその他内閣府令で定める事項（銀行法施行規則）を届け出たか。 -/
  «第五十二条第一項の内閣府令で定める事項を届け出た» : Ref «第五十二条第一項の届出» → Bool
  /-- 第二項: その求めの相手方。 -/
  «第五十二条第二項_求めの相手方» : Ref «第五十二条第二項の求め» → Ref «民法».«人»
  /-- 第二項: その求めの対象とする施設。 -/
  «第五十二条第二項_求めの対象の施設» : Ref «第五十二条第二項の求め» → Ref «商法».«営業所»
  /-- 第二項: その求めの対象とする業務。 -/
  «第五十二条第二項_求めの対象の業務» : Ref «第五十二条第二項の求め» → «第五十二条の施設で行う業務»
  /-- 第二項: その求めについて、内閣総理大臣が公益上必要があると認めるか（不確定概念）。 -/
  «第五十二条第二項の公益上必要があると認める» : Ref «第五十二条第二項の求め» → Bool
  /-- 第三項: その施設について生じた事由（施設の廃止、業務の廃止、届け出た事項の変更。すべてを挙げる。）。 -/
  «第五十二条_施設について生じた第三項の事由» : Ref «商法».«営業所» → List (Ref «第五十二条第三項の事由»)
  /-- 第三項: 事由が生じた日（廃止し、又は変更したとき）。 -/
  «第五十二条第三項の事由が生じた日» : Ref «第五十二条第三項の事由» → Date
  /-- 第三項: その旨を内閣総理大臣に届け出た日。届け出ていなければ none。 -/
  «第五十二条第三項の届出をした日» : Ref «第五十二条第三項の事由» → Option Date
  /-- 第三項: 遅滞なく届け出たか（不確定概念、判断を入力とする）。 -/
  «第五十二条第三項の届出を遅滞なくした» : Ref «第五十二条第三項の事由» → Bool
attribute [provision "52/1", term "駐在員事務所その他の施設" en "representative offices and other facilities"] «銀行法».«第五十二条の事実».«第五十二条_日本における施設»
attribute [provision "52/1", term "次に掲げる業務を行うため" en "in order to conduct the following business (business conducted at the facility)"] «銀行法».«第五十二条の事実».«第五十二条_施設で行う業務»
attribute [provision "52/1", term "日本において駐在員事務所その他の施設を設置しようとする場合（他の目的により設置している事務所その他の施設において当該業務を行おうとする場合を含む。）" en "intends to establish a representative office or other facility in Japan (including conducting the business at a facility established for another purpose) (the date of establishing it or beginning the business)"] «銀行法».«第五十二条の事実».«第五十二条_施設を設置し又は業務を開始しようとする日»
attribute [provision "52/1", term "当該業務を行う施設" en "the facility where the business is conducted (notifications concerning it)"] «銀行法».«第五十二条の事実».«第五十二条_施設についての第一項の届出»
attribute [provision "52/1", term "当該業務の内容、当該業務を行う施設の所在地その他内閣府令で定める事項を内閣総理大臣に届け出" en "notified the Prime Minister of the content of the business, the location of the facility and other matters specified by Cabinet Office Order (date)"] «銀行法».«第五十二条の事実».«第五十二条第一項の届出をした日»
attribute [provision "52/1", term "当該業務の内容" en "the content of the business (notified)"] «銀行法».«第五十二条の事実».«第五十二条第一項の業務の内容を届け出た»
attribute [provision "52/1", term "当該業務を行う施設の所在地" en "the location of the facility where the business is conducted (notified)"] «銀行法».«第五十二条の事実».«第五十二条第一項の施設の所在地を届け出た»
attribute [provision "52/1", term "内閣府令で定める事項" en "matters specified by Cabinet Office Order (notified)" status "delegated"] «銀行法».«第五十二条の事実».«第五十二条第一項の内閣府令で定める事項を届け出た»
attribute [provision "52/2", term "外国銀行に対し" en "to the foreign bank (addressee of the request)"] «銀行法».«第五十二条の事実».«第五十二条第二項_求めの相手方»
attribute [provision "52/2", term "前項の施設" en "the facility under the preceding paragraph (subject of the request)"] «銀行法».«第五十二条の事実».«第五十二条第二項_求めの対象の施設»
attribute [provision "52/2", term "前項の施設において行う同項各号に掲げる業務" en "business set forth in the items of the preceding paragraph conducted at that facility (subject of the request)"] «銀行法».«第五十二条の事実».«第五十二条第二項_求めの対象の業務»
attribute [provision "52/2", term "公益上必要があると認める" actor "内閣総理大臣" en "deems it necessary in the public interest" status "open"] «銀行法».«第五十二条の事実».«第五十二条第二項の公益上必要があると認める»
attribute [provision "52/3", term "その設置した第一項の施設を廃止したとき、当該施設において行う同項各号に掲げる業務を廃止したときその他同項の規定により届け出た事項を変更した" en "closed the facility, discontinued the business conducted there, or otherwise changed the notified matters (events concerning the facility)"] «銀行法».«第五十二条の事実».«第五十二条_施設について生じた第三項の事由»
attribute [provision "52/3", term "その設置した第一項の施設を廃止したとき、当該施設において行う同項各号に掲げる業務を廃止したときその他同項の規定により届け出た事項を変更したとき" en "when it has closed the facility, discontinued the business or changed a notified matter (date on which the event occurred)"] «銀行法».«第五十二条の事実».«第五十二条第三項の事由が生じた日»
attribute [provision "52/3", term "その旨を内閣総理大臣に届け出" en "notified the Prime Minister thereof (date)"] «銀行法».«第五十二条の事実».«第五十二条第三項の届出をした日»
attribute [provision "52/3", term "遅滞なく" en "without delay (whether the notification was made without delay)" status "open"] «銀行法».«第五十二条の事実».«第五十二条第三項の届出を遅滞なくした»

/-! ## 外国銀行・外国銀行支店 -/

/-- 第一項: 外国銀行（第十条第二項第八号）である。 -/
@[provision "52/1", term "外国銀行" context "外国銀行（" en "foreign bank"]
def «第五十二条の外国銀行» (w : «第五十二条の事実») («外国銀行» : Ref «民法».«人») : Prop :=
  «銀行法施行令».«外国銀行» w.«to特殊関係者の判定の事実» «外国銀行»

instance (w : «第五十二条の事実») (f : Ref «民法».«人») : Decidable («第五十二条の外国銀行» w f) := by
  unfold «第五十二条の外国銀行»; infer_instance

/-- 第一項括弧書: 外国銀行が外国銀行支店を設けている。 -/
@[provision "52/1", term "外国銀行が外国銀行支店を設けている" en "the foreign bank has established a foreign bank branch"]
def «第五十二条の外国銀行が外国銀行支店を設けている» (w : «第五十二条の事実»)
    («外国銀行» : Ref «民法».«人») : Prop :=
  «第五十二条の外国銀行» w «外国銀行» ∧ «外国銀行支店» w.«to第四十七条の外国銀行の事実» «外国銀行»

instance (w : «第五十二条の事実») (f : Ref «民法».«人») :
    Decidable («第五十二条の外国銀行が外国銀行支店を設けている» w f) := by
  unfold «第五十二条の外国銀行が外国銀行支店を設けている»; infer_instance

/-- 第一項括弧書: 外国銀行（外国銀行が外国銀行支店を設けている場合は、当該外国銀行支店。以下この条に
おいて同じ。）。この条の届出をし、報告等を求められる者（外国銀行支店は第四十七条第二項により一の銀行と
みなされる者）。 -/
@[provision "52/1", term "外国銀行（外国銀行が外国銀行支店を設けている場合は、当該外国銀行支店。以下この条において同じ。）"
    en "foreign bank (where the foreign bank has established a foreign bank branch, that branch; the same applies in this Article)"]
def «第五十二条の届出等をする者» (w : «第五十二条の事実») («外国銀行» : Ref «民法».«人») :
    Ref «民法».«人» :=
  if «第五十二条の外国銀行が外国銀行支店を設けている» w «外国銀行» then
    «第四十七条第二項_一の銀行とみなされる外国銀行支店» w.«to第四十七条の外国銀行の事実» «外国銀行»
  else «外国銀行»

/-! ## 第一項 -/

/-- 第一項: 外国銀行が、各号に掲げる業務を行うため、日本において駐在員事務所その他の施設を設置
しようとする場合（他の目的により設置している事務所その他の施設において当該業務を行おうとする場合を
含む。）の、その施設（各号に掲げる業務を一以上行う日本における施設）。 -/
@[provision "52/1", term "次に掲げる業務を行うため、日本において駐在員事務所その他の施設を設置しようとする場合（他の目的により設置している事務所その他の施設において当該業務を行おうとする場合を含む。）"
    en "where it intends to establish a representative office or other facility in Japan in order to conduct the following business (including where it intends to conduct that business at an office or other facility established for another purpose)"]
def «第五十二条第一項の施設» (w : «第五十二条の事実») («外国銀行» : Ref «民法».«人»)
    («施設» : Ref «商法».«営業所») : Prop :=
  «第五十二条の外国銀行» w «外国銀行» ∧
  «施設» ∈ w.«第五十二条_日本における施設» «外国銀行» ∧
  w.«第五十二条_施設で行う業務» «施設» ≠ []

instance (w : «第五十二条の事実») (f : Ref «民法».«人») (o : Ref «商法».«営業所») :
    Decidable («第五十二条第一項の施設» w f o) := by
  unfold «第五十二条第一項の施設»; infer_instance

/-- 第一項: その他内閣府令で定める事項（委任事項）を届け出た。 -/
@[provision "52/1", term "内閣府令で定める事項" en "matters specified by Cabinet Office Order" status "delegated"]
def «第五十二条第一項の内閣府令で定める事項» (w : «第五十二条の事実»)
    («届出» : Ref «第五十二条第一項の届出») : Prop :=
  w.«第五十二条第一項の内閣府令で定める事項を届け出た» «届出» = true

instance (w : «第五十二条の事実») (n : Ref «第五十二条第一項の届出») :
    Decidable («第五十二条第一項の内閣府令で定める事項» w n) := by
  unfold «第五十二条第一項の内閣府令で定める事項»; infer_instance

/-- 第一項: 届出が、当該業務の内容、当該業務を行う施設の所在地その他内閣府令で定める事項を備えている。 -/
@[provision "52/1", term "当該業務の内容、当該業務を行う施設の所在地その他内閣府令で定める事項"
    en "the content of the business, the location of the facility where it is conducted and other matters specified by Cabinet Office Order"]
def «第五十二条第一項の届出事項を備える» (w : «第五十二条の事実»)
    («届出» : Ref «第五十二条第一項の届出») : Prop :=
  w.«第五十二条第一項の業務の内容を届け出た» «届出» = true ∧
  w.«第五十二条第一項の施設の所在地を届け出た» «届出» = true ∧
  «第五十二条第一項の内閣府令で定める事項» w «届出»

instance (w : «第五十二条の事実») (n : Ref «第五十二条第一項の届出») :
    Decidable («第五十二条第一項の届出事項を備える» w n) := by
  unfold «第五十二条第一項の届出事項を備える»; infer_instance

/-- 第一項: 外国銀行は、第一項の施設を設置しようとする場合には、あらかじめ、当該業務の内容、当該
業務を行う施設の所在地その他内閣府令で定める事項を内閣総理大臣に届け出なければならない。届出等をする者
（外国銀行支店を設けているときは当該外国銀行支店）が、届出の受理の権限を行う行政機関に対して負う。 -/
@[provision "52/1", term "外国銀行（外国銀行が外国銀行支店を設けている場合は、当該外国銀行支店。以下この条において同じ。）は、次に掲げる業務を行うため、日本において駐在員事務所その他の施設を設置しようとする場合（他の目的により設置している事務所その他の施設において当該業務を行おうとする場合を含む。）には、あらかじめ、当該業務の内容、当該業務を行う施設の所在地その他内閣府令で定める事項を内閣総理大臣に届け出なければならない"
    en "a foreign bank intending to establish a representative office or other facility in Japan to conduct the following business shall notify the Prime Minister in advance of the content of the business, the location of the facility and other matters specified by Cabinet Office Order"]
def «第五十二条第一項の届出義務» (w : «第五十二条の事実») («外国銀行» : Ref «民法».«人»)
    («施設» : Ref «商法».«営業所») : Option (Duty «民法».«人» «国家行政組織法».«行政機関») :=
  if «第五十二条第一項の施設» w «外国銀行» «施設» then
    some { obligor := .person («第五十二条の届出等をする者» w «外国銀行»)
           owedTo := .organ («権限を行う行政機関» w.«to権限の委任の事実» «第五十二条第一項の届出の受理の権限»
             («第五十二条の届出等をする者» w «外国銀行»))
           deadline := .inAdvanceOf (w.«第五十二条_施設を設置し又は業務を開始しようとする日» «施設») }
  else none

/-- 第一項の届出義務を果たした（あらかじめ、所定の事項を届け出た）。 -/
@[provision "52/1"]
def «第五十二条第一項の届出義務を満たす» (w : «第五十二条の事実») («外国銀行» : Ref «民法».«人»)
    («施設» : Ref «商法».«営業所») : Prop :=
  ∀ d ∈ («第五十二条第一項の届出義務» w «外国銀行» «施設»).toList,
    ∃ n ∈ w.«第五十二条_施設についての第一項の届出» «施設»,
      d.deadline.metBy (w.«第五十二条第一項の届出をした日» n) false = true ∧
      «第五十二条第一項の届出事項を備える» w n

instance (w : «第五十二条の事実») (f : Ref «民法».«人») (o : Ref «商法».«営業所») :
    Decidable («第五十二条第一項の届出義務を満たす» w f o) := by
  unfold «第五十二条第一項の届出義務を満たす»; infer_instance

/-! ## 第二項 -/

/-- 第二項: 内閣総理大臣が公益上必要があると認めるとき（不確定概念）。 -/
@[provision "52/2", term "公益上必要があると認める" actor "内閣総理大臣" en "deems it necessary in the public interest" status "open"]
def «第五十二条第二項の公益上必要があると認める» (w : «第五十二条の事実»)
    («求め» : Ref «第五十二条第二項の求め») : Prop :=
  w.«第五十二条第二項の公益上必要があると認める» «求め» = true

instance (w : «第五十二条の事実») (r : Ref «第五十二条第二項の求め») :
    Decidable («第五十二条第二項の公益上必要があると認める» w r) := by
  unfold «第五十二条第二項の公益上必要があると認める»; infer_instance

/-- 第二項: 内閣総理大臣は、公益上必要があると認めるときは、外国銀行（外国銀行支店を設けているときは当該外国銀行
支店）に対し、前項の施設において行う同項各号に掲げる業務に関し報告又は資料の提出を求めることができる。 -/
@[provision "52/2", term "内閣総理大臣は、公益上必要があると認めるときは、外国銀行に対し、前項の施設において行う同項各号に掲げる業務に関し報告又は資料の提出を求めることができる"
    en "the Prime Minister may, when deeming it necessary in the public interest, request the foreign bank to report or submit materials concerning the business set forth in the items of the preceding paragraph conducted at the facility"]
def «第五十二条第二項の報告又は資料の提出を求めることができる» (w : «第五十二条の事実»)
    («外国銀行» : Ref «民法».«人») («求め» : Ref «第五十二条第二項の求め») : Prop :=
  «第五十二条第二項の公益上必要があると認める» w «求め» ∧
  «第五十二条第一項の施設» w «外国銀行» (w.«第五十二条第二項_求めの対象の施設» «求め») ∧
  w.«第五十二条第二項_求めの相手方» «求め» = «第五十二条の届出等をする者» w «外国銀行» ∧
  w.«第五十二条第二項_求めの対象の業務» «求め» ∈
    w.«第五十二条_施設で行う業務» (w.«第五十二条第二項_求めの対象の施設» «求め»)

instance (w : «第五十二条の事実») (f : Ref «民法».«人») (r : Ref «第五十二条第二項の求め») :
    Decidable («第五十二条第二項の報告又は資料の提出を求めることができる» w f r) := by
  unfold «第五十二条第二項の報告又は資料の提出を求めることができる»; infer_instance

/-! ## 第三項 -/

/-- 第三項: 外国銀行は、その設置した第一項の施設を廃止したとき、当該施設において行う同項各号に
掲げる業務を廃止したときその他同項の規定により届け出た事項を変更したときは、遅滞なくその旨を
内閣総理大臣に届け出なければならない。その施設について生じた事由について、届出等をする者が、届出の受理の
権限を行う行政機関に対して負う。 -/
@[provision "52/3", term "外国銀行は、その設置した第一項の施設を廃止したとき、当該施設において行う同項各号に掲げる業務を廃止したときその他同項の規定により届け出た事項を変更したときは、遅滞なくその旨を内閣総理大臣に届け出なければならない"
    en "a foreign bank shall, when it has closed the facility, discontinued the business conducted there or otherwise changed the notified matters, notify the Prime Minister thereof without delay"]
def «第五十二条第三項の届出義務» (w : «第五十二条の事実») («外国銀行» : Ref «民法».«人»)
    («施設» : Ref «商法».«営業所») («事由» : Ref «第五十二条第三項の事由») :
    Option (Duty «民法».«人» «国家行政組織法».«行政機関») :=
  if «第五十二条第一項の施設» w «外国銀行» «施設» ∧
      «事由» ∈ w.«第五十二条_施設について生じた第三項の事由» «施設» then
    some { obligor := .person («第五十二条の届出等をする者» w «外国銀行»)
           owedTo := .organ («権限を行う行政機関» w.«to権限の委任の事実» «第五十二条第三項の届出の受理の権限»
             («第五十二条の届出等をする者» w «外国銀行»))
           deadline := .withoutDelay }
  else none

/-- 第三項の届出義務を果たした（その施設について生じた各事由について遅滞なく届け出た）。 -/
@[provision "52/3"]
def «第五十二条第三項の届出義務を満たす» (w : «第五十二条の事実») («外国銀行» : Ref «民法».«人»)
    («施設» : Ref «商法».«営業所») : Prop :=
  ∀ e ∈ w.«第五十二条_施設について生じた第三項の事由» «施設»,
    ∀ d ∈ («第五十二条第三項の届出義務» w «外国銀行» «施設» e).toList,
      ∃ f ∈ (w.«第五十二条第三項の届出をした日» e).toList,
        w.«第五十二条第三項の事由が生じた日» e ≤ f ∧
        d.deadline.metBy f (w.«第五十二条第三項の届出を遅滞なくした» e) = true

instance (w : «第五十二条の事実») (f : Ref «民法».«人») (o : Ref «商法».«営業所») :
    Decidable («第五十二条第三項の届出義務を満たす» w f o) := by
  unfold «第五十二条第三項の届出義務を満たす»; infer_instance

end «銀行法»
