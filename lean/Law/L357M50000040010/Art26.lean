import Horei
import Law.L323AC0000000120.Organs
import Law.L356AC0000000059.Art38

/-! # 銀行法施行規則 第二十六条（廃業等の公告等）

法第三十八条第一項（廃業等の公告及び掲示）・第二項（自動公衆送信による閲覧）の「内閣府令で定めるところにより」を
定める。

* 銀行、前条第一項の認可、公告・掲示・閲覧の事実は法第三十八条の `«第三十八条の事実»` による。第一項の銀行は
  同条第一項の場合（`«第三十八条第一項の場合»`。銀行であるかは法第二条の `«銀行»`）、第二項の「法第三十八条第二項の
  銀行」は同条第一項の場合において第五十七条第一号の公告方法を定めている銀行である。
* 第一項: 公告及び掲示をするときに、預金等その他金融庁長官が定める業務に係る取引の処理の方針を示す義務。期限の
  定めがない（公告・掲示の際の）ので `.continuing` とし、公告又は掲示をしたときに限つて生ずる。「金融庁長官が定める
  業務」は告示への委任（`status "delegated"`）とし、その業務に係る取引の処理の方針を示したかを一つの入力で問う。
  本項は法第三十八条第一項の委任の一部（公告・掲示の内容）に答える（`defines part`。通知の方法は定めない。）。
* 第二項: 閲覧に供する措置をするときは、当該銀行のウェブサイトに掲載する方法によらなければならない（`.continuing`、
  閲覧に供したときに限つて生ずる。）。法第三十八条第二項の委任に答える（`defines`）。
* 公告・掲示・閲覧は公衆に対するもので、特定の者に対して負うものではない（`.none`）。

読み方（関係による符号化。`Horei.Relation`）:

* 銀行は人（`Ref «民法».«人»`）であり、規則は状況 `«第二十六条の事実»`（法第三十八条の状況を拡張する。）、銀行及び
  法第三十七条の事項（`Ref «銀行法».«第三十七条の事項»`）を受け取る。方針を示したか、ウェブサイトに掲載したかは
  その事項についての事実とする（旧符号化は法第三十八条の事実の記録を写して持つていた。）。
* 掲示をしたかは、法第三十八条と同じく、銀行の営業所（共有の事実 `«商法».«置く営業所»`）のいずれかに掲示を始めた
  かで判断する（旧符号化は銀行単位の掲示の日を一つ持つていた。）。
* 義務は旧符号化の `Option Deadline` から、義務者（銀行）と相手方を持つ `Option (Duty …)` になつた。 -/

open Horei «銀行法»

namespace «銀行法施行規則»

instrument "357M50000040010" "357M50000040010_20260930_508M60000002086" "府省令" "銀行法施行規則"

/-! ## 事実 -/

/-- 第二十六条: 廃業等の公告、掲示及び閲覧に供する措置の方法に関する事実（法第三十八条の事実を拡張する。）。 -/
@[provision "26", situation]
structure «第二十六条の事実» extends «第三十八条の事実» where
  /-- 第一項: その事項についての公告及び掲示において、預金等に係る取引の処理の方針を示したか。 -/
  «第二十六条_預金等に係る取引の処理の方針を示した» : («事項» : Ref «第三十七条の事項») → Bool
  /-- 第一項: その事項についての公告及び掲示において、金融庁長官が定める業務に係る取引の処理の方針を示したか
  （その業務は告示への委任事項）。 -/
  «第二十六条_金融庁長官が定める業務に係る取引の処理の方針を示した» : («事項» : Ref «第三十七条の事項») → Bool
  /-- 第二項: その事項についての閲覧に供する措置を当該銀行のウェブサイトに掲載する方法によりしたか。 -/
  «第二十六条_当該銀行のウェブサイトに掲載する方法により閲覧に供した» : («事項» : Ref «第三十七条の事項») → Bool
attribute [provision "26/1", term "預金等" en "(has indicated the policy for handling transactions relating to) deposits, etc."] «銀行法施行規則».«第二十六条の事実».«第二十六条_預金等に係る取引の処理の方針を示した»
attribute [provision "26/1", term "金融庁長官が定める業務" en "(has indicated the policy for handling transactions relating to) business specified by the Commissioner of the Financial Services Agency"] «銀行法施行規則».«第二十六条の事実».«第二十六条_金融庁長官が定める業務に係る取引の処理の方針を示した»
attribute [provision "26/2", term "当該銀行のウェブサイトに掲載する方法" en "(has made it available for inspection by) the method of posting it on the bank's website"] «銀行法施行規則».«第二十六条の事実».«第二十六条_当該銀行のウェブサイトに掲載する方法により閲覧に供した»

/-! ## 第一項 -/

/-- 第一項: 銀行が法第三十八条第一項の規定による公告及び掲示をするとき（同項の場合において、その事項について
公告をし、又はいずれかの営業所に掲示をした。）。 -/
@[provision "26/1", term "銀行は、法第三十八条第一項の規定による公告及び掲示をするとき" en "a bank makes the public notice and posting under Article 38(1) of the Act"]
def «第二十六条第一項_公告及び掲示をするとき» (w : «第二十六条の事実») («銀行» : Ref «民法».«人»)
    («事項» : Ref «第三十七条の事項») : Prop :=
  «第三十八条第一項の場合» w.«to第三十八条の事実» «銀行» «事項» ∧
  ((w.«第三十八条_公告した日» «事項»).isSome = true ∨
    ∃ o ∈ w.«置く営業所» «銀行», (w.«第三十八条_掲示を始めた日» «事項» o).isSome = true)

instance (w : «第二十六条の事実») (b : Ref «民法».«人») (x : Ref «第三十七条の事項») :
    Decidable («第二十六条第一項_公告及び掲示をするとき» w b x) := by
  unfold «第二十六条第一項_公告及び掲示をするとき»; infer_instance

/-- 第一項: 金融庁長官が定める業務に係る取引の処理の方針を示した（その業務は金融庁長官の告示への委任事項）。 -/
@[provision "26/1", term "金融庁長官が定める業務"
    en "business specified by the Commissioner of the Financial Services Agency (public notice of discontinuance)"
    status "delegated"]
def «第二十六条第一項_金融庁長官が定める業務に係る取引の処理の方針を示した» (w : «第二十六条の事実»)
    («事項» : Ref «第三十七条の事項») : Prop :=
  w.«第二十六条_金融庁長官が定める業務に係る取引の処理の方針を示した» «事項» = true

instance (w : «第二十六条の事実») (x : Ref «第三十七条の事項») :
    Decidable («第二十六条第一項_金融庁長官が定める業務に係る取引の処理の方針を示した» w x) := by
  unfold «第二十六条第一項_金融庁長官が定める業務に係る取引の処理の方針を示した»; infer_instance

/-- 第一項: 預金等その他金融庁長官が定める業務に係る取引の処理の方針を示した。 -/
@[provision "26/1", term "預金等その他金融庁長官が定める業務に係る取引の処理の方針を示す" en "indicate the policy for handling transactions relating to deposits, etc. and other business specified by the Commissioner of the Financial Services Agency"]
def «第二十六条第一項_取引の処理の方針を示した» (w : «第二十六条の事実») («事項» : Ref «第三十七条の事項») :
    Prop :=
  w.«第二十六条_預金等に係る取引の処理の方針を示した» «事項» = true ∧
  «第二十六条第一項_金融庁長官が定める業務に係る取引の処理の方針を示した» w «事項»

instance (w : «第二十六条の事実») (x : Ref «第三十七条の事項») :
    Decidable («第二十六条第一項_取引の処理の方針を示した» w x) := by
  unfold «第二十六条第一項_取引の処理の方針を示した»; infer_instance

/-- 第一項: 銀行は、法第三十八条第一項の規定による公告及び掲示をするときは、預金等その他金融庁長官が定める業務に
係る取引の処理の方針を示すものとする（期限の定めなし。公衆に対するもので、特定の者に対して負うものではない。）。 -/
@[provision "26/1", term "銀行は、法第三十八条第一項の規定による公告及び掲示をするときは、預金等その他金融庁長官が定める業務に係る取引の処理の方針を示すものとする" en "when making the public notice and posting under Article 38(1) of the Act, a bank shall indicate the policy for handling transactions relating to deposits, etc. and other business specified by the Commissioner of the Financial Services Agency"]
def «第二十六条第一項_方針を示す義務» (w : «第二十六条の事実») («銀行» : Ref «民法».«人»)
    («事項» : Ref «第三十七条の事項») : Option (Duty «民法».«人» «国家行政組織法».«行政機関») :=
  if «第二十六条第一項_公告及び掲示をするとき» w «銀行» «事項» then
    some { obligor := .person «銀行», owedTo := .none, deadline := .continuing }
  else none

/-- 第一項の義務を満たす: 公告及び掲示をするときは、取引の処理の方針を示している。 -/
@[provision "26/1", defines part «銀行法».«第三十八条第一項の内閣府令で定めるところによる»]
def «第二十六条第一項_方針を示す義務を満たす» (w : «第二十六条の事実») («銀行» : Ref «民法».«人»)
    («事項» : Ref «第三十七条の事項») : Prop :=
  ∀ _d ∈ («第二十六条第一項_方針を示す義務» w «銀行» «事項»).toList,
    «第二十六条第一項_取引の処理の方針を示した» w «事項»

instance (w : «第二十六条の事実») (b : Ref «民法».«人») (x : Ref «第三十七条の事項») :
    Decidable («第二十六条第一項_方針を示す義務を満たす» w b x) := by
  unfold «第二十六条第一項_方針を示す義務を満たす»; infer_instance

/-! ## 第二項 -/

/-- 第二項: 法第三十八条第二項の銀行（同条第一項の場合において、第五十七条第一号の公告方法を定めている銀行）が、
同項の規定による閲覧に供する措置をするとき（その事項について自動公衆送信により閲覧に供した。）。 -/
@[provision "26/2", term "法第三十八条第二項の銀行は、同項の規定による閲覧に供する措置をするとき" en "the bank referred to in Article 38(2) of the Act takes the measure for public inspection under that paragraph"]
def «第二十六条第二項_閲覧に供する措置をするとき» (w : «第二十六条の事実») («銀行» : Ref «民法».«人»)
    («事項» : Ref «第三十七条の事項») : Prop :=
  «第三十八条第一項の場合» w.«to第三十八条の事実» «銀行» «事項» ∧
  «第三十八条第二項_第五十七条第一号の公告方法を定めている» w.«to第三十八条の事実» «銀行» ∧
  w.«第三十八条_自動公衆送信により閲覧に供した» «事項» = true

instance (w : «第二十六条の事実») (b : Ref «民法».«人») (x : Ref «第三十七条の事項») :
    Decidable («第二十六条第二項_閲覧に供する措置をするとき» w b x) := by
  unfold «第二十六条第二項_閲覧に供する措置をするとき»; infer_instance

/-- 第二項: 法第三十八条第二項の銀行は、同項の規定による閲覧に供する措置をするときは、当該銀行のウェブサイトに
掲載する方法によりしなければならない（期限の定めなし。公衆に対するもので、特定の者に対して負うものではない。）。 -/
@[provision "26/2", term "法第三十八条第二項の銀行は、同項の規定による閲覧に供する措置をするときは、当該銀行のウェブサイトに掲載する方法によりしなければならない" en "when taking the measure for public inspection under Article 38(2) of the Act, the bank referred to in that paragraph must do so by posting on its website"]
def «第二十六条第二項_ウェブサイト掲載義務» (w : «第二十六条の事実») («銀行» : Ref «民法».«人»)
    («事項» : Ref «第三十七条の事項») : Option (Duty «民法».«人» «国家行政組織法».«行政機関») :=
  if «第二十六条第二項_閲覧に供する措置をするとき» w «銀行» «事項» then
    some { obligor := .person «銀行», owedTo := .none, deadline := .continuing }
  else none

/-- 第二項の義務を満たす: 閲覧に供する措置を当該銀行のウェブサイトに掲載する方法によりした。 -/
@[provision "26/2", defines «銀行法».«第三十八条第二項の内閣府令で定めるところによる閲覧»]
def «第二十六条第二項_ウェブサイト掲載義務を満たす» (w : «第二十六条の事実») («銀行» : Ref «民法».«人»)
    («事項» : Ref «第三十七条の事項») : Prop :=
  ∀ _d ∈ («第二十六条第二項_ウェブサイト掲載義務» w «銀行» «事項»).toList,
    w.«第二十六条_当該銀行のウェブサイトに掲載する方法により閲覧に供した» «事項» = true

instance (w : «第二十六条の事実») (b : Ref «民法».«人») (x : Ref «第三十七条の事項») :
    Decidable («第二十六条第二項_ウェブサイト掲載義務を満たす» w b x) := by
  unfold «第二十六条第二項_ウェブサイト掲載義務を満たす»; infer_instance

end «銀行法施行規則»
