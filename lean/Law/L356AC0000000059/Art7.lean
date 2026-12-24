import Horei
import Law.L129AC0000000089.Persons
import Law.L323AC0000000120.Organs
import Law.L417AC0000000086.Company
import Law.L356AC0000000059.Art2
import Law.L356AC0000000059.Art59

/-! # 銀行法 第七条（取締役等の兼職の制限）

第一項（銀行の常務に従事する取締役・執行役の他の会社の常務への従事の制限）と第二項（その認可の
申請についての内閣総理大臣の審査）を符号化する。

関係による符号化（`Horei.Relation`）:
* 銀行、その取締役又は執行役、他の会社はいずれも人（`Ref «民法».«人»`）であり、規定は
  `(w : «第七条の事実») («銀行» «取締役等» : Ref 人)` を受け取る。銀行であるかは第二条第一項の `«銀行»`、
  会社であるかは第二条の `«会社»` で判定する（引数名が定義を覆うので `«銀行法».«銀行»` と書く。）。
* 取締役・執行役であることは民法の共有の地位 `«就いている地位»` による。常務に従事するかは法人とその者の間の
  共有の事実 `«民法».«人の事実».«常務に従事する»` であり、銀行の常務と他の会社の常務のいずれも同じ事実で問う
  （参照版は第七条の二の `«銀行の取締役等»` の役職に常務に従事するかを伴わせ、他の会社の常務への従事を記録の
  一覧としていた。移行先の第七条の二は `«第七条の二_銀行の常務に従事する»` を、第五十二条の十九は
  `«第五十二条の十九_会社の常務に従事する»` をそれぞれ置いており、いずれもこの共有の事実と同じ関係である。）。
  他の会社は、この状況の人のうち当該銀行以外の会社を探す。
* 指名委員会等設置会社であるかは会社法の置き場（`Law/L417AC0000000086/Company.lean`、`«会社としての事実»`）の
  定義による（参照版は第四条の二の機関設計の記録を用いていた。第七条の二・第五十二条の十九と同じ。）。
* 第一項の認可を受けたかは、その者と他の会社の間の事実とする（認可は会社ごとに受ける。）。第一項の禁止は
  「してはならない」であり、違反している状態を判定する定義とする。
* 第二項の認可の申請は実体（`«第七条第一項の認可の申請»`）であり、申請に係る他の会社、内閣総理大臣が
  業務の健全かつ適切な運営を妨げるおそれがないと認めるか（`status "open"`）はその申請の事実である。申請をした者は
  本条の文言が名指さないので、第二項の規定の引数（`«申請をした者»`）とする。第二項は
  内閣総理大臣が認可をしてはならない場合を定め（義務ではなく禁止）、認可をしてはならない場合に認可をしたことを
  第二項に違反する認可として判定する。認可の権限は `«第七条第一項の認可の権限»` であり、これを行う行政機関は
  第五十九条による（権限に係る者は銀行とする。）。
-/

open Horei

namespace «銀行法»

instrument "356AC0000000059" "356AC0000000059_20260812_508AC0000000064" "法律" "銀行法"

/-! ## 事実 -/

/-- 第二項: 第一項の認可の一の申請。 -/
@[provision "7/2", term "前項の認可の申請" en "application for the authorization under the preceding paragraph", entity]
structure «第七条第一項の認可の申請» where
  deriving Repr, DecidableEq

/-- 第七条の判断に必要な、銀行とその取締役等、他の会社及び認可の申請に関する事実（人ごと）。 -/
@[provision "7", situation]
structure «第七条の事実» extends «銀行の事実», «人及び法人の事実», «会社法».«会社の事実»,
    «権限の委任の事実» where
  /-- 第一項: その者（第二引数）がその他の会社（第一引数）の常務に従事することについて、内閣総理大臣の認可を
  受けているか。 -/
  «第七条第一項の認可を受けた» : («他の会社» : Ref «民法».«人») → («者» : Ref «民法».«人») → Bool
  /-- 第二項: その申請に係る他の会社（その常務に従事することについての認可の申請である。）。 -/
  «第七条_申請に係る他の会社» : Ref «第七条第一項の認可の申請» → Ref «民法».«人»
  /-- 第二項: 内閣総理大臣が、当該申請に係る事項が当該銀行の業務の健全かつ適切な運営を妨げるおそれがないと
  認めるか（判断を要する事項）。 -/
  «当該銀行の業務の健全かつ適切な運営を妨げるおそれがないと認める» : Ref «第七条第一項の認可の申請» → Bool
attribute [provision "7/1", term "内閣総理大臣の認可を受けた" en "has obtained the authorization of the Prime Minister"] «銀行法».«第七条の事実».«第七条第一項の認可を受けた»
attribute [provision "7/2", term "当該申請に係る事項" en "the matter to which the application relates (the other company)"] «銀行法».«第七条の事実».«第七条_申請に係る他の会社»
attribute [provision "7/2", term "当該申請に係る事項が当該銀行の業務の健全かつ適切な運営を妨げるおそれがないと認める" en "recognizes that the matter of the application poses no risk of hindering the sound and appropriate operation of the bank's business"] «銀行法».«第七条の事実».«当該銀行の業務の健全かつ適切な運営を妨げるおそれがないと認める»

/-! ## 第一項 兼職の制限 -/

/-- 第一項: 銀行の常務に従事する取締役（指名委員会等設置会社にあつては、執行役）。 -/
@[provision "7/1", term "銀行の常務に従事する取締役（指名委員会等設置会社にあつては、執行役）"
    en "director engaged in the ordinary business of a bank (in a company with nominating committee, etc., executive officer)"]
def «第七条の銀行の常務に従事する取締役等» (w : «第七条の事実») («銀行» «取締役等» : Ref «民法».«人») :
    Prop :=
  «銀行法».«銀行» w.«to銀行の事実» «銀行» ∧
  (if «会社法».«指名委員会等設置会社» (w.«会社としての事実» «銀行») then
    «民法».«法人における地位».«執行役» ∈ w.«就いている地位» «銀行» «取締役等»
  else
    «民法».«法人における地位».«取締役» ∈ w.«就いている地位» «銀行» «取締役等») ∧
  w.«常務に従事する» «銀行» «取締役等» = true

instance (w : «第七条の事実») (b r : Ref «民法».«人») :
    Decidable («第七条の銀行の常務に従事する取締役等» w b r) := by
  unfold «第七条の銀行の常務に従事する取締役等»; infer_instance

/-- 第一項: 他の会社（当該銀行以外の会社）である。 -/
@[provision "7/1", term "他の会社" en "another company (of a bank director)"]
def «第七条の他の会社» (w : «第七条の事実») («銀行» «他の会社» : Ref «民法».«人») : Prop :=
  «会社» w.«to人及び法人の事実» «他の会社» ∧ «他の会社» ≠ «銀行»

instance (w : «第七条の事実») (b c : Ref «民法».«人») : Decidable («第七条の他の会社» w b c) := by
  unfold «第七条の他の会社»; infer_instance

/-- 第一項: 内閣総理大臣の認可を受けた場合（その他の会社の常務に従事することについて）。 -/
@[provision "7/1", term "内閣総理大臣の認可を受けた" en "has obtained the authorization of the Prime Minister"]
def «第七条第一項の認可を受けている» (w : «第七条の事実») («他の会社» «取締役等» : Ref «民法».«人») : Prop :=
  w.«第七条第一項の認可を受けた» «他の会社» «取締役等» = true

instance (w : «第七条の事実») (c r : Ref «民法».«人») :
    Decidable («第七条第一項の認可を受けている» w c r) := by
  unfold «第七条第一項の認可を受けている»; infer_instance

/-- 第一項: 銀行の常務に従事する取締役（指名委員会等設置会社にあつては、執行役）は、内閣総理大臣の
認可を受けた場合を除くほか、他の会社の常務に従事してはならない。これに違反している状態を判定する
（他の会社はこの状況の人から探す。）。 -/
@[provision "7/1", term "銀行の常務に従事する取締役（指名委員会等設置会社にあつては、執行役）は、内閣総理大臣の認可を受けた場合を除くほか、他の会社の常務に従事してはならない"
    en "a director engaged in the ordinary business of a bank (in a company with nominating committee, etc., an executive officer) must not, except with the authorization of the Prime Minister, engage in the ordinary business of another company"]
def «第七条第一項に違反して他の会社の常務に従事している» (w : «第七条の事実»)
    («銀行» «取締役等» : Ref «民法».«人») : Prop :=
  «第七条の銀行の常務に従事する取締役等» w «銀行» «取締役等» ∧
  ∃ c ∈ w.«この状況の人»,
    «第七条の他の会社» w «銀行» c ∧
    w.«常務に従事する» c «取締役等» = true ∧
    ¬ «第七条第一項の認可を受けている» w c «取締役等»

instance (w : «第七条の事実») (b r : Ref «民法».«人») :
    Decidable («第七条第一項に違反して他の会社の常務に従事している» w b r) := by
  unfold «第七条第一項に違反して他の会社の常務に従事している»; infer_instance

/-! ## 第二項 認可の審査 -/

/-- 第一項・第二項: 前項の認可をする権限（第五十九条により、権限を行う行政機関が認可する。）。 -/
@[provision "7/2", term "前項の認可"
    en "the authorization under the preceding paragraph (the power to grant it)"]
def «第七条第一項の認可の権限» : Ref «権限» := named% "銀行法第七条第一項の認可"

/-- 第二項: 前項の認可をする行政機関（第五十九条によりこの権限を行う行政機関。権限に係る者は当該銀行）。 -/
@[provision "7/2", term "内閣総理大臣"
    en "the Prime Minister (the administrative organ exercising the power under Article 59)"]
def «第七条第一項の認可をする行政機関» (w : «第七条の事実») («銀行» : Ref «民法».«人») :
    Ref «国家行政組織法».«行政機関» :=
  «権限を行う行政機関» w.«to権限の委任の事実» «第七条第一項の認可の権限» «銀行»

/-- 第二項: 当該申請に係る事項が当該銀行の業務の健全かつ適切な運営を妨げるおそれがないと認める
場合。おそれの有無は内閣総理大臣の判断とする。 -/
@[provision "7/2",
  term "当該申請に係る事項が当該銀行の業務の健全かつ適切な運営を妨げるおそれがないと認める" actor "内閣総理大臣"
    en "recognizes that the matter of the application poses no risk of hindering the sound and appropriate operation of the bank's business"
    status "open"]
def «第七条第二項の業務の運営を妨げるおそれがない» (w : «第七条の事実»)
    («申請» : Ref «第七条第一項の認可の申請») : Prop :=
  w.«当該銀行の業務の健全かつ適切な運営を妨げるおそれがないと認める» «申請» = true

instance (w : «第七条の事実») (a : Ref «第七条第一項の認可の申請») :
    Decidable («第七条第二項の業務の運営を妨げるおそれがない» w a) := by
  unfold «第七条第二項の業務の運営を妨げるおそれがない»; infer_instance

/-- 第二項: 内閣総理大臣は、前項の認可の申請があつたときは、当該申請に係る事項が当該銀行の業務の
健全かつ適切な運営を妨げるおそれがないと認める場合でなければ、これを認可してはならない。
認可をしてはならない場合（前項の認可の申請であつて、おそれがないと認めないもの）を判定する。 -/
@[provision "7/2", term "前項の認可の申請があつたときは、当該申請に係る事項が当該銀行の業務の健全かつ適切な運営を妨げるおそれがないと認める場合でなければ"
    en "when an application for the authorization under the preceding paragraph has been filed, unless it is recognized that the matter of the application poses no risk of hindering the sound and appropriate operation of the bank's business"]
def «第七条第二項により認可をしてはならない» (w : «第七条の事実») («銀行» «申請をした者» : Ref «民法».«人»)
    («申請» : Ref «第七条第一項の認可の申請») : Prop :=
  «第七条の銀行の常務に従事する取締役等» w «銀行» «申請をした者» ∧
  «第七条の他の会社» w «銀行» (w.«第七条_申請に係る他の会社» «申請») ∧
  ¬ «第七条第二項の業務の運営を妨げるおそれがない» w «申請»

instance (w : «第七条の事実») (b r : Ref «民法».«人») (a : Ref «第七条第一項の認可の申請») :
    Decidable («第七条第二項により認可をしてはならない» w b r a) := by
  unfold «第七条第二項により認可をしてはならない»; infer_instance

/-- 第二項: 認可をしてはならない場合に認可をした（第二項に違反する認可）。 -/
@[provision "7/2", term "内閣総理大臣は、前項の認可の申請があつたときは、当該申請に係る事項が当該銀行の業務の健全かつ適切な運営を妨げるおそれがないと認める場合でなければ、これを認可してはならない"
    en "the Prime Minister must not grant the authorization under the preceding paragraph unless recognizing that the matter of the application poses no risk of hindering the sound and appropriate operation of the bank's business"]
def «第七条第二項に違反する認可がされている» (w : «第七条の事実») («銀行» «申請をした者» : Ref «民法».«人»)
    («申請» : Ref «第七条第一項の認可の申請») : Prop :=
  «第七条第二項により認可をしてはならない» w «銀行» «申請をした者» «申請» ∧
  «第七条第一項の認可を受けている» w (w.«第七条_申請に係る他の会社» «申請») «申請をした者»

instance (w : «第七条の事実») (b r : Ref «民法».«人») (a : Ref «第七条第一項の認可の申請») :
    Decidable («第七条第二項に違反する認可がされている» w b r a) := by
  unfold «第七条第二項に違反する認可がされている»; infer_instance

end «銀行法»
