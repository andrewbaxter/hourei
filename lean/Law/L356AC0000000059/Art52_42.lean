import Horei
import Law.L356AC0000000059.Art2
import Law.L356AC0000000059.Art52_37

/-! # 銀行法 第五十二条の四十二（業務の範囲）

銀行代理業者が営むことができる業務（第一項）、承認の申請に対する内閣総理大臣の判断（第二項）、他業の禁止
（第三項）及び許可申請書に兼業の記載がある場合の承認のみなし（第四項）を符号化する。

読み方（関係による符号化。`Horei.Relation`）:

* 銀行代理業者は `Ref «民法».«人»` であり、法第二条第十五項の `«銀行代理業者»`（`«銀行代理業の事実»`）で判断する。
* 銀行代理業者が営む一の業務は実体（`«第五十二条の四十二の業務»`）であり、その者が営む業務のすべてを挙げる事実
  （`«第五十二条の四十二_営む業務»`）が導く。銀行代理業であるか、銀行代理業に付随する業務であるか（いずれでもなければその他の業務）、
  承認を受けたかは業務についての事実である（付随する業務に当たるかは入力）。法第二条の `«業務»` は第二十五項の
  区分（銀行の業務）のための実体であり、本条の区分と異なるので用いない。
* 第四項: 第五十二条の三十六第一項の許可を受けたことは法第二条の事実 `«第五十二条の三十六第一項の許可を受けている»`、
  許可の申請書は法第五十二条の三十七の実体 `«銀行代理業の許可申請書»`（申請者が提出したもののすべて）による。
  申請書に「当該業務を営む旨の記載がある」かは申請書と業務の間の事実である（旧符号化は業務の記録に置き、どの
  申請書かを問わなかつた。）。
* 第二項: 承認の申請は実体（`«第五十二条の四十二の承認の申請»`）であり、申請者がした申請のすべてを挙げる事実が
  導く。申請に係る業務、支障を及ぼすおそれ、承認しなかつたことは申請についての事実である。「支障を及ぼすおそれが
  あると認められる」は不確定概念（`status "open"`）。承認の申請に処理の期限はないので、承認しないことができる
  場合を判断し、それ以外に承認しなかつたことを第二項に反するものとする。承認の権限は第一項が名指す定数
  （`named% "銀行法第五十二条の四十二第一項の承認"`）とする。
* 第三項の違反に対する罰則は罰則の条（第六十一条以下）で定められ、この条では違反の成立だけを判断する。
-/

open Horei

namespace «銀行法»

instrument "356AC0000000059" "356AC0000000059_20260812_508AC0000000064" "法律" "銀行法"

/-! ## 事実 -/

/-- 第一項: 銀行代理業者が営む一の業務。 -/
@[provision "52_42/3", term "業務" context "第一項の規定により営む業務のほか" en "business", entity]
structure «第五十二条の四十二の業務» where
  deriving Repr, DecidableEq

/-- 第二項: 第一項の承認の一の申請。 -/
@[provision "52_42/2", term "前項の承認の申請" en "application for the approval under the preceding paragraph", entity]
structure «第五十二条の四十二の承認の申請» where
  deriving Repr, DecidableEq

/-- 第五十二条の四十二の判断に必要な、銀行代理業者が営む業務、その承認及び承認の申請に関する事実。 -/
@[provision "52_42", situation]
structure «第五十二条の四十二の業務の事実» extends «銀行代理業の事実», «銀行代理業の許可申請の事実» where
  /-- 第一項・第三項: その者が営む業務（すべてを挙げる。）。 -/
  «第五十二条の四十二_営む業務» : Ref «民法».«人» → List (Ref «第五十二条の四十二の業務»)
  /-- 第一項: 当該業務が銀行代理業であるか。 -/
  «第五十二条の四十二_銀行代理業» : Ref «第五十二条の四十二の業務» → Bool
  /-- 第一項: 当該業務が銀行代理業に付随する業務であるか（銀行代理業であるものを除く。）。 -/
  «第五十二条の四十二_銀行代理業に付随する業務» : Ref «第五十二条の四十二の業務» → Bool
  /-- 第一項: 当該業務を営むことについて内閣総理大臣の承認を受けたか。その他の業務に限つて問う。 -/
  «第五十二条の四十二_内閣総理大臣の承認を受けた» : Ref «第五十二条の四十二の業務» → Bool
  /-- 第四項: 第五十二条の三十六第一項の許可の申請書に当該業務を営む旨の記載があるか。その他の業務に限つて
  問う。 -/
  «第五十二条の四十二_許可の申請書に当該業務を営む旨の記載がある» :
    («申請書» : Ref «銀行代理業の許可申請書») → («業務» : Ref «第五十二条の四十二の業務») → Bool
  /-- 第二項: その者がした第一項の承認の申請（すべてを挙げる。）。 -/
  «第五十二条の四十二_承認の申請をした» : Ref «民法».«人» → List (Ref «第五十二条の四十二の承認の申請»)
  /-- 第二項: 承認の申請に係る業務。 -/
  «第五十二条の四十二_申請に係る業務» : Ref «第五十二条の四十二の承認の申請» → Ref «第五十二条の四十二の業務»
  /-- 第二項: 当該申請に係る業務を営むことが銀行代理業を適正かつ確実に営むことについて支障を及ぼすおそれが
  あると認められるか（不確定概念）。 -/
  «第五十二条の四十二_支障を及ぼすおそれがあると認められる» : Ref «第五十二条の四十二の承認の申請» → Bool
  /-- 第二項: 内閣総理大臣が承認しなかつたか。 -/
  «第五十二条の四十二_承認しなかつた» : Ref «第五十二条の四十二の承認の申請» → Bool
attribute [provision "52_42/1", term "銀行代理業及び銀行代理業に付随する業務のほか、内閣総理大臣の承認を受けた業務を営む" en "conducts the business"] «銀行法».«第五十二条の四十二の業務の事実».«第五十二条の四十二_営む業務»
attribute [provision "52_42/1", term "銀行代理業" context "銀行代理業及び" en "bank agency service"] «銀行法».«第五十二条の四十二の業務の事実».«第五十二条の四十二_銀行代理業»
attribute [provision "52_42/1", term "銀行代理業に付随する業務" en "business incidental to bank agency service"] «銀行法».«第五十二条の四十二の業務の事実».«第五十二条の四十二_銀行代理業に付随する業務»
attribute [provision "52_42/1", term "内閣総理大臣の承認を受けた" en "has obtained the approval of the Prime Minister"] «銀行法».«第五十二条の四十二の業務の事実».«第五十二条の四十二_内閣総理大臣の承認を受けた»
attribute [provision "52_42/4", term "業務を営む旨の記載がある" en "the application for permission states that the business will be conducted"] «銀行法».«第五十二条の四十二の業務の事実».«第五十二条の四十二_許可の申請書に当該業務を営む旨の記載がある»
attribute [provision "52_42/2", term "前項の承認の申請があつた" en "an application for approval has been filed"] «銀行法».«第五十二条の四十二の業務の事実».«第五十二条の四十二_承認の申請をした»
attribute [provision "52_42/2", term "当該申請に係る業務" en "business pertaining to the application"] «銀行法».«第五十二条の四十二の業務の事実».«第五十二条の四十二_申請に係る業務»
attribute [provision "52_42/2", term "当該申請に係る業務を営むことが銀行代理業を適正かつ確実に営むことについて支障を及ぼすおそれがあると認められる" en "conducting the business pertaining to the application is found likely to impair the proper and secure conduct of bank agency service"] «銀行法».«第五十二条の四十二の業務の事実».«第五十二条の四十二_支障を及ぼすおそれがあると認められる»
attribute [provision "52_42/2", term "承認しない" actor "内閣総理大臣" en "does not approve"] «銀行法».«第五十二条の四十二の業務の事実».«第五十二条の四十二_承認しなかつた»

/-- 第一項: 銀行代理業者が他の業務を営むことを承認する内閣総理大臣の権限（第二項により承認しないことができる。）。 -/
@[provision "52_42/1", term "内閣総理大臣の承認"
    en "authority to approve other business of a bank agent"]
def «第五十二条の四十二第一項の承認の権限» : Ref «権限» := named% "銀行法第五十二条の四十二第一項の承認"

/-! ## 第四項 承認のみなし -/

/-- 第四項: 第五十二条の三十六第一項の許可の申請書に申請者が銀行代理業及び銀行代理業に付随する業務以外の
業務を営む旨の記載がある場合において、当該申請者が当該許可を受けたときには、当該業務を営むことについて
第一項の承認を受けたものとみなす。 -/
@[provision "52_42/4", term "第五十二条の三十六第一項の許可の申請書に申請者が銀行代理業及び銀行代理業に付随する業務以外の業務を営む旨の記載がある場合において、当該申請者が当該許可を受けたときには、当該業務を営むことについて第一項の承認を受けたものとみなす"
    en "where the application for the permission under Article 52-36, paragraph 1 states that the applicant will conduct business other than bank agency service and business incidental thereto, and the applicant obtains that permission, the applicant is deemed to have obtained the approval under paragraph 1 for conducting that business"]
def «第五十二条の四十二第四項_承認を受けたものとみなす» (w : «第五十二条の四十二の業務の事実»)
    («申請者» : Ref «民法».«人») («業務» : Ref «第五十二条の四十二の業務») : Prop :=
  w.«第五十二条の四十二_銀行代理業» «業務» = false ∧ w.«第五十二条の四十二_銀行代理業に付随する業務» «業務» = false ∧
  «第五十二条の三十六第一項の許可を受けようとする者» w.«to銀行代理業の許可申請の事実» «申請者» ∧
  w.«銀行代理業のほかに業務を営む» «申請者» = true ∧
  (∃ a ∈ w.«内閣総理大臣に提出した許可申請書» «申請者»,
    w.«第五十二条の四十二_許可の申請書に当該業務を営む旨の記載がある» a «業務» = true) ∧
  w.«第五十二条の三十六第一項の許可を受けている» «申請者» = true

instance (w : «第五十二条の四十二の業務の事実») (p : Ref «民法».«人») (b : Ref «第五十二条の四十二の業務») :
    Decidable («第五十二条の四十二第四項_承認を受けたものとみなす» w p b) := by
  unfold «第五十二条の四十二第四項_承認を受けたものとみなす»; infer_instance

/-! ## 第一項 営むことができる業務 -/

/-- 第一項: 内閣総理大臣の承認を受けた業務（第四項により承認を受けたものとみなされるものを含む。）。 -/
@[provision "52_42/1", term "内閣総理大臣の承認を受けた業務"
    en "business approved by the Prime Minister (bank agent)"]
def «第五十二条の四十二_承認を受けた業務» (w : «第五十二条の四十二の業務の事実»)
    («銀行代理業者» : Ref «民法».«人») («業務» : Ref «第五十二条の四十二の業務») : Prop :=
  w.«第五十二条の四十二_内閣総理大臣の承認を受けた» «業務» = true ∨
  «第五十二条の四十二第四項_承認を受けたものとみなす» w «銀行代理業者» «業務»

instance (w : «第五十二条の四十二の業務の事実») (p : Ref «民法».«人») (b : Ref «第五十二条の四十二の業務») :
    Decidable («第五十二条の四十二_承認を受けた業務» w p b) := by
  unfold «第五十二条の四十二_承認を受けた業務»; infer_instance

/-- 第一項: 銀行代理業者は、銀行代理業及び銀行代理業に付随する業務のほか、内閣総理大臣の承認を受けた業務を
営むことができる。 -/
@[provision "52_42/1", term "銀行代理業者は、銀行代理業及び銀行代理業に付随する業務のほか、内閣総理大臣の承認を受けた業務を営むことができる"
    en "a bank agent may conduct, in addition to bank agency service and business incidental thereto, business approved by the Prime Minister"]
def «第五十二条の四十二第一項_営むことができる業務» (w : «第五十二条の四十二の業務の事実»)
    («銀行代理業者» : Ref «民法».«人») («業務» : Ref «第五十二条の四十二の業務») : Prop :=
  «銀行法».«銀行代理業者» w.«to銀行代理業の事実» «銀行代理業者» ∧
  (w.«第五十二条の四十二_銀行代理業» «業務» = true ∨
    w.«第五十二条の四十二_銀行代理業に付随する業務» «業務» = true ∨
    «第五十二条の四十二_承認を受けた業務» w «銀行代理業者» «業務»)

instance (w : «第五十二条の四十二の業務の事実») (p : Ref «民法».«人») (b : Ref «第五十二条の四十二の業務») :
    Decidable («第五十二条の四十二第一項_営むことができる業務» w p b) := by
  unfold «第五十二条の四十二第一項_営むことができる業務»; infer_instance

/-! ## 第二項 承認 -/

/-- 第二項: 前項の承認の申請があつた（申請者は銀行代理業者）。 -/
@[provision "52_42/2", term "前項の承認の申請があつた" en "an application for the approval under the preceding paragraph has been made"]
def «第五十二条の四十二第二項_承認の申請があつた» (w : «第五十二条の四十二の業務の事実»)
    («銀行代理業者» : Ref «民法».«人») («申請» : Ref «第五十二条の四十二の承認の申請») : Prop :=
  «銀行法».«銀行代理業者» w.«to銀行代理業の事実» «銀行代理業者» ∧
  «申請» ∈ w.«第五十二条の四十二_承認の申請をした» «銀行代理業者»

instance (w : «第五十二条の四十二の業務の事実») (p : Ref «民法».«人») (a : Ref «第五十二条の四十二の承認の申請») :
    Decidable («第五十二条の四十二第二項_承認の申請があつた» w p a) := by
  unfold «第五十二条の四十二第二項_承認の申請があつた»; infer_instance

/-- 第二項: 当該申請に係る業務を営むことが銀行代理業を適正かつ確実に営むことについて支障を及ぼすおそれが
あると認められる（不確定概念）。 -/
@[provision "52_42/2", term "当該申請に係る業務を営むことが銀行代理業を適正かつ確実に営むことについて支障を及ぼすおそれがあると認められる"
    en "conducting the business pertaining to the application is found likely to impair the proper and secure conduct of bank agency service" status "open"]
def «第五十二条の四十二第二項_支障を及ぼすおそれ» (w : «第五十二条の四十二の業務の事実»)
    («申請» : Ref «第五十二条の四十二の承認の申請») : Prop :=
  w.«第五十二条の四十二_支障を及ぼすおそれがあると認められる» «申請» = true

instance (w : «第五十二条の四十二の業務の事実») (a : Ref «第五十二条の四十二の承認の申請») :
    Decidable («第五十二条の四十二第二項_支障を及ぼすおそれ» w a) := by
  unfold «第五十二条の四十二第二項_支障を及ぼすおそれ»; infer_instance

/-- 第二項: 内閣総理大臣は、前項の承認の申請があつた場合には、当該申請に係る業務を営むことが銀行代理業を
適正かつ確実に営むことについて支障を及ぼすおそれがあると認められるときに限り、承認しないことができる。 -/
@[provision "52_42/2", term "内閣総理大臣は、前項の承認の申請があつた場合には、当該申請に係る業務を営むことが銀行代理業を適正かつ確実に営むことについて支障を及ぼすおそれがあると認められるときに限り、承認しないことができる"
    en "where an application for the approval under the preceding paragraph has been made, the Prime Minister may refuse approval only when conducting the business pertaining to the application is found likely to impair the proper and secure conduct of bank agency service"]
def «第五十二条の四十二第二項_承認しないことができる» (w : «第五十二条の四十二の業務の事実»)
    («銀行代理業者» : Ref «民法».«人») («申請» : Ref «第五十二条の四十二の承認の申請») : Prop :=
  «第五十二条の四十二第二項_承認の申請があつた» w «銀行代理業者» «申請» ∧
  «第五十二条の四十二第二項_支障を及ぼすおそれ» w «申請»

instance (w : «第五十二条の四十二の業務の事実») (p : Ref «民法».«人») (a : Ref «第五十二条の四十二の承認の申請») :
    Decidable («第五十二条の四十二第二項_承認しないことができる» w p a) := by
  unfold «第五十二条の四十二第二項_承認しないことができる»; infer_instance

/-- 第二項: 承認の申請があつたのに、支障を及ぼすおそれがあると認められるときでないのに承認しなかつた
（「ときに限り」に反する不承認）。 -/
@[provision "52_42/2", term "当該申請に係る業務を営むことが銀行代理業を適正かつ確実に営むことについて支障を及ぼすおそれがあると認められるときに限り、承認しない"
    en "refusal of approval other than only when conducting the business pertaining to the application is found likely to impair the proper and secure conduct of bank agency service"]
def «第五十二条の四十二第二項に反する不承認» (w : «第五十二条の四十二の業務の事実»)
    («銀行代理業者» : Ref «民法».«人») («申請» : Ref «第五十二条の四十二の承認の申請») : Prop :=
  «第五十二条の四十二第二項_承認の申請があつた» w «銀行代理業者» «申請» ∧
  w.«第五十二条の四十二_承認しなかつた» «申請» = true ∧
  ¬ «第五十二条の四十二第二項_支障を及ぼすおそれ» w «申請»

instance (w : «第五十二条の四十二の業務の事実») (p : Ref «民法».«人») (a : Ref «第五十二条の四十二の承認の申請») :
    Decidable («第五十二条の四十二第二項に反する不承認» w p a) := by
  unfold «第五十二条の四十二第二項に反する不承認»; infer_instance

/-! ## 第三項 他業の禁止 -/

/-- 第三項: 銀行代理業者は、第一項の規定により営む業務のほか、他の業務を営むことができない。営む業務の
いずれかが第一項により営むことができる業務でなければ、本項に違反する。 -/
@[provision "52_42/3", term "銀行代理業者は、第一項の規定により営む業務のほか、他の業務を営むことができない"
    en "a bank agent may not conduct any business other than that conducted under paragraph 1"]
def «第五十二条の四十二第三項違反» (w : «第五十二条の四十二の業務の事実») («銀行代理業者» : Ref «民法».«人») :
    Prop :=
  «銀行法».«銀行代理業者» w.«to銀行代理業の事実» «銀行代理業者» ∧
  ∃ b ∈ w.«第五十二条の四十二_営む業務» «銀行代理業者»,
    ¬ «第五十二条の四十二第一項_営むことができる業務» w «銀行代理業者» b

instance (w : «第五十二条の四十二の業務の事実») (p : Ref «民法».«人») :
    Decidable («第五十二条の四十二第三項違反» w p) := by
  unfold «第五十二条の四十二第三項違反»; infer_instance

end «銀行法»
