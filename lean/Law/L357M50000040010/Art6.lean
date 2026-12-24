import Horei
import Law.L323AC0000000120.Organs
import Law.L356AC0000000059.Art2
import Law.L356AC0000000059.Art6
import Law.L357M50000040010.Art5

/-! # 銀行法施行規則 第六条（商号変更の認可の申請等）

銀行が法第六条第三項の商号変更の認可を受けようとするときに、認可申請書に理由書及び株主総会の議事録を
添付して金融庁長官等に提出する義務（第一項）と、金融庁長官等が申請に係る商号が他の銀行の商号と同一又は
類似の商号でないかどうかを審査する義務（第二項）を符号化する。

関係による符号化（`Horei.Relation`）:
* 銀行は人（`Ref «民法».«人»`）であり、認可を受けようとする商号の変更は法第六条の実体
  （`«第六条第三項の商号の変更»`）である。認可を受けようとすることは法第六条第三項の
  `«第六条第三項の認可を受ける義務»` がその銀行とその変更について生じることで判断する（銀行であることを含む。）。
* 認可申請書は実体（`«施行規則第六条の認可申請書»`）であり、その変更について提出した認可申請書をすべて挙げる。
  提出先（行政機関）、添付した書面、審査したかはその申請書についての事実である。提出先が金融庁長官等であるかは
  第五条の `«金融庁長官等»` で判断する（状況は第五条の `«金融庁長官等の事実»` を拡張する。）。
* 添付書面は書面の種類の一覧として問う。
* 第二項の「他の銀行」は、この状況の人（`«この状況の人»`）のうち申請する銀行以外の銀行（第二条の `«銀行»`）と
  する。商号は文字列として扱えないので、申請に係る商号（その変更後の商号）とある者の商号が同一又は類似であるかを
  変更と人の間の事実とし、「同一又は類似」は判断を要する概念（`status "open"`）とする（参照符号化は、同一又は
  類似の商号を使用する者の番号の一覧を申請の記録に持つていた。）。
* 認可申請書の提出及び審査には期限の定めがないので `Deadline.continuing` とする（法第六条第三項の
  「あらかじめ」は認可を受ける時期の制限であり、同項で判断される。）。第一項の義務は銀行が、法第六条第三項の
  認可の権限を行う行政機関（法第五十九条）に対して負う。第二項の義務は、本項が名指す金融庁長官等のうち申請書の
  提出を受けたものが負い、特定の者に対して負うものではない。 -/

open Horei «銀行法»

namespace «銀行法施行規則»

instrument "357M50000040010" "357M50000040010_20260930_508M60000002086" "府省令" "銀行法施行規則"

/-! ## 事実 -/

/-- 第六条第一項各号: 商号変更の認可申請書に添付する書面の種類。 -/
@[provision "6/1", term "次に掲げる書面" en "the following documents"]
inductive «商号変更の認可申請の添付書面» where
  /-- 第一号: 理由書。 -/
  | «理由書»
  /-- 第二号: 株主総会の議事録。 -/
  | «株主総会の議事録»
  deriving Repr, DecidableEq
attribute [provision "6/1/1", term "理由書" en "statement of reasons"] «銀行法施行規則».«商号変更の認可申請の添付書面».«理由書»
attribute [provision "6/1/2", term "株主総会の議事録" en "minutes of the shareholders' meeting"] «銀行法施行規則».«商号変更の認可申請の添付書面».«株主総会の議事録»

/-- 第六条第一項: 商号変更の認可を受けるために提出した一の認可申請書。 -/
@[provision "6/1", term "認可申請書" en "application for authorization", entity]
structure «施行規則第六条の認可申請書» where
  deriving Repr, DecidableEq

/-- 第六条: 銀行の商号変更の認可の申請に関する事実。法第六条の事実、金融庁長官等の事実と人の事実（この状況の人）を拡張する。 -/
@[provision "6", situation]
structure «第六条の認可申請の事実» extends «第六条の事実», «金融庁長官等の事実», «民法».«人の事実» where
  /-- 第一項: その商号の変更の認可を受けるために提出した認可申請書（すべてを挙げる。）。 -/
  «商号変更の認可申請書» : Ref «第六条第三項の商号の変更» → List (Ref «施行規則第六条の認可申請書»)
  /-- 第一項: その認可申請書を提出した先の行政機関。 -/
  «商号変更の認可申請書を提出した先» : Ref «施行規則第六条の認可申請書» → Ref «国家行政組織法».«行政機関»
  /-- 第一項: その認可申請書に添付した書面。 -/
  «商号変更の認可申請書に添付した書面» : Ref «施行規則第六条の認可申請書» → List «商号変更の認可申請の添付書面»
  /-- 第二項: その者が、その変更の申請に係る商号と同一又は類似の商号を使用しているか（判断を要する事項）。 -/
  «申請に係る商号と同一又は類似の商号を使用する» :
    («商号の変更» : Ref «第六条第三項の商号の変更») → («商号を使用する者» : Ref «民法».«人») → Bool
  /-- 第二項: 金融庁長官等が、その認可申請書に係る商号が他の銀行の商号と同一又は類似の商号でないかどうかを
  審査したか。 -/
  «申請に係る商号が他の銀行の商号と同一又は類似でないかどうかを審査した» : Ref «施行規則第六条の認可申請書» → Bool
attribute [provision "6/1", term "認可申請書" en "application for authorization submitted"] «銀行法施行規則».«第六条の認可申請の事実».«商号変更の認可申請書»
attribute [provision "6/1", term "金融庁長官等に提出" en "submit to the Commissioner of the Financial Services Agency, etc. (the authority submitted to)"] «銀行法施行規則».«第六条の認可申請の事実».«商号変更の認可申請書を提出した先»
attribute [provision "6/1", term "次に掲げる書面を添付" en "attach the following documents (documents attached)"] «銀行法施行規則».«第六条の認可申請の事実».«商号変更の認可申請書に添付した書面»
attribute [provision "6/2", term "同一又は類似の商号" en "identical or similar trade name (the person's trade name is identical or similar to the one applied for)"] «銀行法施行規則».«第六条の認可申請の事実».«申請に係る商号と同一又は類似の商号を使用する»
attribute [provision "6/2", term "当該申請に係る商号が他の銀行の商号と同一又は類似の商号でないかどうかを審査する" actor "金融庁長官等" en "examine as to whether the trade name applied for is identical or similar to another bank's trade name"] «銀行法施行規則».«第六条の認可申請の事実».«申請に係る商号が他の銀行の商号と同一又は類似でないかどうかを審査した»

/-! ## 第一項 -/

/-- 第一項: 銀行が、法第六条第三項の規定による商号変更の認可を受けようとする（その銀行とその変更について同項の
認可を受ける義務が生じる。）。 -/
@[provision "6/1", term "法第六条第三項の規定による商号変更の認可を受けようとする"
    en "intends to obtain authorization of a change of trade name under Article 6(3) of the Act"]
def «施行規則第六条第一項の申請者» (w : «第六条の認可申請の事実») («銀行» : Ref «民法».«人»)
    («変更» : Ref «第六条第三項の商号の変更») : Prop :=
  «銀行法».«銀行» w.«to銀行の事実» «銀行» ∧
  («第六条第三項の認可を受ける義務» w.«to第六条の事実» «銀行» «変更»).isSome = true

instance (w : «第六条の認可申請の事実») (b : Ref «民法».«人») (r : Ref «第六条第三項の商号の変更») :
    Decidable («施行規則第六条第一項の申請者» w b r) := by
  unfold «施行規則第六条第一項の申請者»; infer_instance

/-- 第一項各号: 認可申請書に次に掲げる書面（第一号・第二号）をすべて添付した。 -/
@[provision "6/1", term "認可申請書に次に掲げる書面を添付" en "attach the following documents to the application for authorization"]
def «施行規則第六条第一項の書面をすべて添付した» (w : «第六条の認可申請の事実»)
    («認可申請書» : Ref «施行規則第六条の認可申請書») : Prop :=
  .«理由書» ∈ w.«商号変更の認可申請書に添付した書面» «認可申請書» ∧
  .«株主総会の議事録» ∈ w.«商号変更の認可申請書に添付した書面» «認可申請書»

instance (w : «第六条の認可申請の事実») (a : Ref «施行規則第六条の認可申請書») :
    Decidable («施行規則第六条第一項の書面をすべて添付した» w a) := by
  unfold «施行規則第六条第一項の書面をすべて添付した»; infer_instance

/-- 第一項: 銀行は、法第六条第三項の規定による商号変更の認可を受けようとするときは、認可申請書に次に
掲げる書面を添付して金融庁長官等に提出しなければならない。期限の定めはない。銀行が、その認可の権限を
行う行政機関（法第五十九条）に対して負う。 -/
@[provision "6/1", term "銀行は、法第六条第三項の規定による商号変更の認可を受けようとするときは、認可申請書に次に掲げる書面を添付して金融庁長官等に提出しなければならない"
    en "a bank intending to obtain authorization of a change of trade name under Article 6(3) of the Act must submit an application for authorization with the following documents attached to the Commissioner of the Financial Services Agency, etc."]
def «施行規則第六条第一項の提出義務» (w : «第六条の認可申請の事実») («銀行» : Ref «民法».«人»)
    («変更» : Ref «第六条第三項の商号の変更») : Option (Duty «民法».«人» «国家行政組織法».«行政機関») :=
  if «施行規則第六条第一項の申請者» w «銀行» «変更» then
    some { obligor := .person «銀行»
           owedTo := .organ («権限を行う行政機関» w.«to権限の委任の事実» «第六条第三項の認可の権限» «銀行»)
           deadline := .continuing }
  else none

/-- 第一項: その認可申請書が、金融庁長官等に提出されたものである。 -/
@[provision "6/1", term "金融庁長官等に提出" en "submit to the Commissioner of the Financial Services Agency, etc."]
def «施行規則第六条第一項の認可申請書を提出した» (w : «第六条の認可申請の事実»)
    («変更» : Ref «第六条第三項の商号の変更») («認可申請書» : Ref «施行規則第六条の認可申請書») : Prop :=
  «認可申請書» ∈ w.«商号変更の認可申請書» «変更» ∧
  «金融庁長官等» w.«to金融庁長官等の事実» (w.«商号変更の認可申請書を提出した先» «認可申請書»)

instance (w : «第六条の認可申請の事実») (r : Ref «第六条第三項の商号の変更»)
    (a : Ref «施行規則第六条の認可申請書») :
    Decidable («施行規則第六条第一項の認可申請書を提出した» w r a) := by
  unfold «施行規則第六条第一項の認可申請書を提出した»; infer_instance

/-- 第一項の義務を満たす: 各号の書面を添付した認可申請書を金融庁長官等に提出した（義務が生じない場合を
含む。）。 -/
@[provision "6/1"]
def «施行規則第六条第一項の提出義務を満たす» (w : «第六条の認可申請の事実») («銀行» : Ref «民法».«人»)
    («変更» : Ref «第六条第三項の商号の変更») : Prop :=
  ∀ _d ∈ («施行規則第六条第一項の提出義務» w «銀行» «変更»).toList,
    ∃ a ∈ w.«商号変更の認可申請書» «変更»,
      «施行規則第六条第一項の認可申請書を提出した» w «変更» a ∧
      «施行規則第六条第一項の書面をすべて添付した» w a

instance (w : «第六条の認可申請の事実») (b : Ref «民法».«人») (r : Ref «第六条第三項の商号の変更») :
    Decidable («施行規則第六条第一項の提出義務を満たす» w b r) := by
  unfold «施行規則第六条第一項の提出義務を満たす»; infer_instance

/-! ## 第二項 -/

/-- 第二項: 前項の規定による認可の申請があつた（銀行が認可を受けようとしてその認可申請書を金融庁長官等に
提出した。）。 -/
@[provision "6/2", term "前項の規定による認可の申請があつた" en "an application for authorization under the preceding paragraph has been filed"]
def «施行規則第六条第一項の規定による認可の申請があつた» (w : «第六条の認可申請の事実») («銀行» : Ref «民法».«人»)
    («変更» : Ref «第六条第三項の商号の変更») («認可申請書» : Ref «施行規則第六条の認可申請書») : Prop :=
  «施行規則第六条第一項の申請者» w «銀行» «変更» ∧
  «施行規則第六条第一項の認可申請書を提出した» w «変更» «認可申請書»

instance (w : «第六条の認可申請の事実») (b : Ref «民法».«人») (r : Ref «第六条第三項の商号の変更»)
    (a : Ref «施行規則第六条の認可申請書») :
    Decidable («施行規則第六条第一項の規定による認可の申請があつた» w b r a) := by
  unfold «施行規則第六条第一項の規定による認可の申請があつた»; infer_instance

/-- 第二項: 者 b の商号が申請に係る商号と同一又は類似の商号である（判断を要する概念）。 -/
@[provision "6/2", term "同一又は類似の商号" en "identical or similar trade name" status "open"]
def «施行規則第六条第二項_同一又は類似の商号» (w : «第六条の認可申請の事実»)
    («変更» : Ref «第六条第三項の商号の変更») (b : Ref «民法».«人») : Prop :=
  w.«申請に係る商号と同一又は類似の商号を使用する» «変更» b = true

instance (w : «第六条の認可申請の事実») (r : Ref «第六条第三項の商号の変更») (b : Ref «民法».«人») :
    Decidable («施行規則第六条第二項_同一又は類似の商号» w r b) := by
  unfold «施行規則第六条第二項_同一又は類似の商号»; infer_instance

/-- 第二項: 当該申請に係る商号が他の銀行（申請する銀行以外の銀行。この状況の人から探す。）の商号と同一又は
類似の商号である。 -/
@[provision "6/2", term "当該申請に係る商号が他の銀行の商号と同一又は類似の商号"
    en "the trade name applied for is identical or similar to the trade name of another bank"]
def «施行規則第六条第二項_他の銀行の商号と同一又は類似» (w : «第六条の認可申請の事実») («銀行» : Ref «民法».«人»)
    («変更» : Ref «第六条第三項の商号の変更») : Prop :=
  ∃ b ∈ w.«この状況の人»,
    «銀行法».«銀行» w.«to銀行の事実» b ∧ b ≠ «銀行» ∧ «施行規則第六条第二項_同一又は類似の商号» w «変更» b

instance (w : «第六条の認可申請の事実») (p : Ref «民法».«人») (r : Ref «第六条第三項の商号の変更») :
    Decidable («施行規則第六条第二項_他の銀行の商号と同一又は類似» w p r) := by
  unfold «施行規則第六条第二項_他の銀行の商号と同一又は類似»; infer_instance

/-- 第二項: 金融庁長官等は、前項の規定による認可の申請があつたときは、当該申請に係る商号が他の銀行の商号
と同一又は類似の商号でないかどうかを審査するものとする。期限の定めはない。申請書の提出を受けた金融庁長官等が
負い、特定の者に対して負うものではない。 -/
@[provision "6/2", term "金融庁長官等は、前項の規定による認可の申請があつたときは、当該申請に係る商号が他の銀行の商号と同一又は類似の商号でないかどうかを審査するものとする"
    en "when an application for authorization under the preceding paragraph has been filed, the Commissioner of the Financial Services Agency, etc. shall examine whether the trade name applied for is identical or similar to the trade name of another bank"]
def «施行規則第六条第二項の審査義務» (w : «第六条の認可申請の事実») («銀行» : Ref «民法».«人»)
    («変更» : Ref «第六条第三項の商号の変更») («認可申請書» : Ref «施行規則第六条の認可申請書») :
    Option (Duty «民法».«人» «国家行政組織法».«行政機関») :=
  if «施行規則第六条第一項の規定による認可の申請があつた» w «銀行» «変更» «認可申請書» then
    some { obligor := .organ (w.«商号変更の認可申請書を提出した先» «認可申請書»)
           owedTo := .none, deadline := .continuing }
  else none

/-- 第二項の義務を満たす: 金融庁長官等が審査した（義務が生じない場合を含む。）。 -/
@[provision "6/2"]
def «施行規則第六条第二項の審査義務を満たす» (w : «第六条の認可申請の事実») («銀行» : Ref «民法».«人»)
    («変更» : Ref «第六条第三項の商号の変更») («認可申請書» : Ref «施行規則第六条の認可申請書») : Prop :=
  ∀ _d ∈ («施行規則第六条第二項の審査義務» w «銀行» «変更» «認可申請書»).toList,
    w.«申請に係る商号が他の銀行の商号と同一又は類似でないかどうかを審査した» «認可申請書» = true

instance (w : «第六条の認可申請の事実») (b : Ref «民法».«人») (r : Ref «第六条第三項の商号の変更»)
    (a : Ref «施行規則第六条の認可申請書») :
    Decidable («施行規則第六条第二項の審査義務を満たす» w b r a) := by
  unfold «施行規則第六条第二項の審査義務を満たす»; infer_instance

/-- 第二項: 認可の申請があり、審査の結果、当該申請に係る商号が他の銀行の商号と同一又は類似の商号で
ない。 -/
@[provision "6/2", term "当該申請に係る商号が他の銀行の商号と同一又は類似の商号でない"
    en "the trade name applied for is not identical or similar to the trade name of another bank"]
def «施行規則第六条第二項_申請に係る商号が他の銀行の商号と同一又は類似の商号でない» (w : «第六条の認可申請の事実») («銀行» : Ref «民法».«人»)
    («変更» : Ref «第六条第三項の商号の変更») («認可申請書» : Ref «施行規則第六条の認可申請書») : Prop :=
  «施行規則第六条第一項の規定による認可の申請があつた» w «銀行» «変更» «認可申請書» ∧
    ¬ «施行規則第六条第二項_他の銀行の商号と同一又は類似» w «銀行» «変更»

instance (w : «第六条の認可申請の事実») (b : Ref «民法».«人») (r : Ref «第六条第三項の商号の変更»)
    (a : Ref «施行規則第六条の認可申請書») :
    Decidable («施行規則第六条第二項_申請に係る商号が他の銀行の商号と同一又は類似の商号でない» w b r a) := by
  unfold «施行規則第六条第二項_申請に係る商号が他の銀行の商号と同一又は類似の商号でない»; infer_instance

end «銀行法施行規則»
