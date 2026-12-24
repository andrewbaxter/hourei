import Horei
import Law.L323AC0000000120.Organs
import Law.L356AC0000000059.Art2
import Law.L356AC0000000059.Art26
import Law.L356AC0000000059.Art27
import Law.L356AC0000000059.Art28
import Law.L356AC0000000059.Art30

/-! # 銀行法 第三十七条（廃業及び解散等の認可）

第一項（銀行業の廃止に係る定款の変更の決議、銀行を当事者とする合併（第三十条第一項の合併等を除く。）及び
銀行の解散の決議は、内閣総理大臣の認可を受けなければ効力を生じない。）、第二項（認可の申請があつたときの
内閣総理大臣の審査義務と第一号・第二号の基準）、第三項（業務の停止の命令をした銀行等に対する認可の禁止）を
符号化する。

* 合併は第三十条の実体 `«合併»` とその事実（`«第三十条第一項の合併の事実»`）で受け取り、同条第一項の合併
  （`«第三十条第一項の合併»`）及び金融機関の合併及び転換に関する法律第三条の合併（同条の PLACEHOLDER
  `«第三十条第一項の合併転換法第三条の合併»`）を除く。
* 第二項第一号「やむを得ない」、第二号「支障を及ぼすおそれのない」は内閣総理大臣の判断（`status "open"`）の
  入力とする。審査には期限の定めがないので `.continuing` とする。
* 第三項前段の業務の停止の命令は、第二十六条の命令又は第二十八条の
  `«第二十八条_第二十七条の規定によりした処分»` とし、業務の停止の命令でその銀行を相手方とするかは同条の
  `«前二条の規定により業務の停止を命じた場合»` で判断する。後段の「必要であると認める」は内閣総理大臣の判断
  （`status "open"`）とし、第二十七条による免許の取消しは同条の `«第二十七条の処分をすることができる»` 場合に
  限る。認可の禁止（「してはならない」）は、禁止に当たる場合に認可を受けていないことで守られる。

読み方（関係による符号化。`Horei.Relation`）:

* 第一項各号の事項（決議又は合併）は一の実体 `«第三十七条の事項»` であり、その内容（決議をした会社、又は第三十条の
  合併の実体）をその事項の事実（`«第三十七条_事項の内容»`）とする。第一項の規則は事項を受け取る。
* 当該銀行（認可を申請した銀行）は人（`Ref «民法».«人»`）であり、第二項・第三項の規則は銀行と事項を受け取る。
  銀行がその事項に係る銀行であること（決議をした銀行、合併の当事者である銀行）を `«第三十七条_事項に係る銀行»`
  で判断し、申請はその銀行とその事項の間の事実とする（旧符号化は第二十七条の事実の記録と事項の値を一の記録に持ち、
  当該銀行を番号で同定していた。）。
* 第三項前段の命令は、銀行についての事実（`«第三十七条_銀行に対してした第二十六条第一項又は第二十七条の命令»`、
  すべてを挙げる。）とし、状況 `«第三十七条の事実»` は第二十八条の事実と第三十条第一項の合併の事実を拡張する。
* 第二項の審査は内閣総理大臣の権限（定数 `«第三十七条第一項の認可の権限»`）を行う行政機関（第五十九条の
  `«権限を行う行政機関»`）の義務であり、申請をした銀行に対して負う。
-/

open Horei

namespace «銀行法»

instrument "356AC0000000059" "356AC0000000059_20260812_508AC0000000064" "法律" "銀行法"

/-! ## 事実 -/

/-- 第一項: 内閣総理大臣の認可を要しうる一の事項（株主総会の決議又は合併）。 -/
@[provision "37/1", term "事項" en "matter", entity]
structure «第三十七条の事項» where
  deriving Repr, DecidableEq

/-- 第一項: 事項の内容。 -/
@[provision "37/1", term "次に掲げる" en "listed below (which of the listed matters)"]
inductive «第三十七条_事項の別» where
  /-- 第一号: 銀行業の廃止に係る定款の変更についての株主総会の決議（決議をした会社）。 -/
  | «銀行業の廃止に係る定款の変更についての株主総会の決議» («決議をした会社» : Ref «民法».«人»)
  /-- 第二号: 合併（第三十条の合併の実体）。 -/
  | «合併» («第三十七条の合併» : Ref «合併»)
  /-- 第三号: 解散についての株主総会の決議（決議をした会社）。 -/
  | «解散についての株主総会の決議» («決議をした会社» : Ref «民法».«人»)
  deriving Repr, DecidableEq
attribute [provision "37/1/1", term "廃止に係る定款の変更についての株主総会の決議" en "resolution of a shareholders meeting on an amendment to the articles of incorporation concerning discontinuance"] «銀行法».«第三十七条_事項の別».«銀行業の廃止に係る定款の変更についての株主総会の決議»
attribute [provision "37/1/2", term "合併" en "merger" context "銀行を全部又は一部の当事者とする合併"] «銀行法».«第三十七条_事項の別».«合併»
attribute [provision "37/1/3", term "解散についての株主総会の決議" en "resolution of a shareholders meeting on dissolution"] «銀行法».«第三十七条_事項の別».«解散についての株主総会の決議»

/-- 第三十七条の判断に必要な、事項とその認可、当該銀行に対する命令に関する事実（第二十八条の事実と第三十条第一項の
合併の事実を拡張する。）。 -/
@[provision "37", situation]
structure «第三十七条の事実» extends «第二十八条の事実», «第三十条第一項の合併の事実» where
  /-- 第一項: その事項の内容。 -/
  «第三十七条_事項の内容» : Ref «第三十七条の事項» → «第三十七条_事項の別»
  /-- 第一項: その事項について内閣総理大臣の認可を受けたか。 -/
  «第三十七条_内閣総理大臣の認可を受けた» : Ref «第三十七条の事項» → Bool
  /-- 第二項・第三項: その銀行からその事項について第一項の認可の申請があつたか。 -/
  «第三十七条_認可の申請をした» : («銀行» : Ref «民法».«人») → («事項» : Ref «第三十七条の事項») → Bool
  /-- 第二項第一号: その事項（銀行業の廃止、合併又は解散）がその銀行の業務及び財産の状況に照らしてやむを得ない
  ものであるか（判断を要する事項）。 -/
  «第三十七条_業務及び財産の状況に照らしてやむを得ない» :
    («銀行» : Ref «民法».«人») → («事項» : Ref «第三十七条の事項») → Bool
  /-- 第二項第二号: その事項が、その銀行が業務を営んでいる地域における資金の円滑な需給及び利用者の利便に支障を
  及ぼすおそれのないものであるか（判断を要する事項）。 -/
  «第三十七条_資金の円滑な需給及び利用者の利便に支障を及ぼすおそれのない» :
    («銀行» : Ref «民法».«人») → («事項» : Ref «第三十七条の事項») → Bool
  /-- 第二項: 内閣総理大臣が、その銀行のその事項の認可の申請について、基準のいずれかに適合するかどうかを審査したか。 -/
  «第三十七条_基準に適合するかどうかを審査した» :
    («銀行» : Ref «民法».«人») → («事項» : Ref «第三十七条の事項») → Bool
  /-- 第三項前段: 内閣総理大臣が第二十六条第一項又は第二十七条の規定によりその銀行に対してした命令（すべてを
  挙げる。）。 -/
  «第三十七条_銀行に対してした第二十六条第一項又は第二十七条の命令» :
    Ref «民法».«人» → List (Ref «第二十六条の命令» ⊕ Ref «第二十八条_第二十七条の規定によりした処分»)
  /-- 第三項後段: 内閣総理大臣が、その銀行に対し第二十六条第一項又は第二十七条の規定による業務の全部又は一部の
  停止の命令をすることが必要であると認めるか（判断を要する事項）。 -/
  «第三十七条_業務の停止の命令をすることが必要であると認める» : Ref «民法».«人» → Bool
  /-- 第三項後段: 内閣総理大臣が、第二十七条の規定によりその銀行の第四条第一項の免許を取り消すことが必要であると
  認めるか（判断を要する事項）。 -/
  «第三十七条_免許を取り消すことが必要であると認める» : Ref «民法».«人» → Bool
attribute [provision "37/1", term "内閣総理大臣の認可を受け" en "has received the authorization of the Prime Minister"] «銀行法».«第三十七条の事実».«第三十七条_内閣総理大臣の認可を受けた»
attribute [provision "37/2", term "前項の認可の申請があつた" en "has applied for the authorization under paragraph 1"] «銀行法».«第三十七条の事実».«第三十七条_認可の申請をした»
attribute [provision "37/2/1", term "当該銀行の業務及び財産の状況に照らしてやむを得ない" en "is unavoidable in light of the bank's business and financial condition"] «銀行法».«第三十七条の事実».«第三十七条_業務及び財産の状況に照らしてやむを得ない»
attribute [provision "37/2/2", term "当該銀行が業務を営んでいる地域における資金の円滑な需給及び利用者の利便に支障を及ぼすおそれのない" en "is not likely to hinder the smooth supply and demand of funds or the convenience of users in the area where the bank operates"] «銀行法».«第三十七条の事実».«第三十七条_資金の円滑な需給及び利用者の利便に支障を及ぼすおそれのない»
attribute [provision "37/2", term "審査し" actor "内閣総理大臣" en "examined"] «銀行法».«第三十七条の事実».«第三十七条_基準に適合するかどうかを審査した»
attribute [provision "37/3", term "第二十六条第一項又は第二十七条の規定による業務の全部又は一部の停止の命令をし" actor "内閣総理大臣" en "issued an order of suspension of all or part of business under Article 26(1) or Article 27 (the orders issued to the bank)"] «銀行法».«第三十七条の事実».«第三十七条_銀行に対してした第二十六条第一項又は第二十七条の命令»
attribute [provision "37/3", term "これらの命令をすること" actor "内閣総理大臣" en "issuing these orders (deemed necessary)"] «銀行法».«第三十七条の事実».«第三十七条_業務の停止の命令をすることが必要であると認める»
attribute [provision "37/3", term "第四条第一項の免許を取り消すこと" actor "内閣総理大臣" en "revoking the licence under Article 4(1) (deemed necessary)"] «銀行法».«第三十七条の事実».«第三十七条_免許を取り消すことが必要であると認める»

/-- 第一項: 廃業及び解散等の認可をする内閣総理大臣の権限。 -/
@[provision "37/1", term "認可"
    en "authority to authorize discontinuance of business, mergers and dissolution"]
def «第三十七条第一項の認可の権限» : Ref «権限» := named% "銀行法第三十七条第一項の認可"

/-! ## 第一項 -/

/-- 第一項第一号: 銀行業の廃止に係る定款の変更についての株主総会の決議（銀行の決議）。 -/
@[provision "37/1/1", term "銀行業の廃止に係る定款の変更についての株主総会の決議"
    en "resolution of a shareholders meeting of a bank on an amendment to the articles of incorporation concerning the discontinuance of banking business"]
def «第三十七条第一項第一号_銀行業の廃止の決議» (w : «第三十七条の事実») («事項» : Ref «第三十七条の事項») :
    Prop :=
  match w.«第三十七条_事項の内容» «事項» with
  | .«銀行業の廃止に係る定款の変更についての株主総会の決議» c => «銀行» w.«to銀行の事実» c
  | _ => False

instance (w : «第三十七条の事実») (x : Ref «第三十七条の事項») :
    Decidable («第三十七条第一項第一号_銀行業の廃止の決議» w x) := by
  unfold «第三十七条第一項第一号_銀行業の廃止の決議»; split <;> infer_instance

/-- 第一項第二号: 銀行を全部又は一部の当事者とする合併（第三十条第一項に規定する合併及び金融機関の合併及び
転換に関する法律第三条（合併）の規定による合併に該当するものを除く。）。 -/
@[provision "37/1/2", term "銀行を全部又は一部の当事者とする合併（第三十条第一項に規定する合併及び金融機関の合併及び転換に関する法律第三条（合併）の規定による合併に該当するものを除く。）"
    en "merger in which a bank is all or some of the parties (excluding mergers under Article 30(1) and mergers under Article 3 of the Act on Merger and Conversion of Financial Institutions)"]
def «第三十七条第一項第二号_合併» (w : «第三十七条の事実») («事項» : Ref «第三十七条の事項») : Prop :=
  match w.«第三十七条_事項の内容» «事項» with
  | .«合併» m =>
    (∃ p ∈ w.«合併の当事者である会社» m, «銀行» w.«to銀行の事実» p) ∧
      ¬ «第三十条第一項の合併» w.«to第三十条第一項の合併の事実» m ∧
      ¬ «第三十条第一項の合併転換法第三条の合併» w.«to第三十条第一項の合併の事実» m
  | _ => False

instance (w : «第三十七条の事実») (x : Ref «第三十七条の事項») :
    Decidable («第三十七条第一項第二号_合併» w x) := by
  unfold «第三十七条第一項第二号_合併»; split <;> infer_instance

/-- 第一項第三号: 銀行の解散についての株主総会の決議。 -/
@[provision "37/1/3", term "銀行の解散についての株主総会の決議" en "resolution of a shareholders meeting of a bank on dissolution"]
def «第三十七条第一項第三号_解散の決議» (w : «第三十七条の事実») («事項» : Ref «第三十七条の事項») : Prop :=
  match w.«第三十七条_事項の内容» «事項» with
  | .«解散についての株主総会の決議» c => «銀行» w.«to銀行の事実» c
  | _ => False

instance (w : «第三十七条の事実») (x : Ref «第三十七条の事項») :
    Decidable («第三十七条第一項第三号_解散の決議» w x) := by
  unfold «第三十七条第一項第三号_解散の決議»; split <;> infer_instance

/-- 第一項: 次に掲げる事項（第一号から第三号まで）は、内閣総理大臣の認可を受けなければ効力を生じない。
当該事項がこれに当たる。 -/
@[provision "37/1", term "次に掲げる事項" en "the matters listed below"]
def «第三十七条第一項_認可を要する事項» (w : «第三十七条の事実») («事項» : Ref «第三十七条の事項») : Prop :=
  «第三十七条第一項第一号_銀行業の廃止の決議» w «事項» ∨ «第三十七条第一項第二号_合併» w «事項» ∨
    «第三十七条第一項第三号_解散の決議» w «事項»

instance (w : «第三十七条の事実») (x : Ref «第三十七条の事項») :
    Decidable («第三十七条第一項_認可を要する事項» w x) := by
  unfold «第三十七条第一項_認可を要する事項»; infer_instance

/-- 第一項: 当該事項は、内閣総理大臣の認可を受けなければ、その効力を生じない。認可を要する事項であつて
認可を受けていないので効力を生じない。 -/
@[provision "37/1", term "次に掲げる事項は、内閣総理大臣の認可を受けなければ、その効力を生じない"
    en "the matters listed below do not take effect without the authorization of the Prime Minister"]
def «第三十七条第一項_効力を生じない» (w : «第三十七条の事実») («事項» : Ref «第三十七条の事項») : Prop :=
  «第三十七条第一項_認可を要する事項» w «事項» ∧ w.«第三十七条_内閣総理大臣の認可を受けた» «事項» = false

instance (w : «第三十七条の事実») (x : Ref «第三十七条の事項») :
    Decidable («第三十七条第一項_効力を生じない» w x) := by
  unfold «第三十七条第一項_効力を生じない»; infer_instance

/-! ## 当該銀行 -/

/-- 第二項・第三項: その銀行が事項に係る銀行（第一号・第三号の決議をした銀行、第二号の合併の当事者である銀行）
である。 -/
@[provision "37/2/1", term "当該銀行" en "the bank concerned (the bank to which the matter relates)" context "当該銀行の業務及び財産の状況"]
def «第三十七条_事項に係る銀行» (w : «第三十七条の事実») («銀行» : Ref «民法».«人»)
    («事項» : Ref «第三十七条の事項») : Prop :=
  «銀行法».«銀行» w.«to銀行の事実» «銀行» ∧
  match w.«第三十七条_事項の内容» «事項» with
  | .«銀行業の廃止に係る定款の変更についての株主総会の決議» c => c = «銀行»
  | .«合併» m => «銀行» ∈ w.«合併の当事者である会社» m
  | .«解散についての株主総会の決議» c => c = «銀行»

instance (w : «第三十七条の事実») (b : Ref «民法».«人») (x : Ref «第三十七条の事項») :
    Decidable («第三十七条_事項に係る銀行» w b x) := by
  unfold «第三十七条_事項に係る銀行»; split <;> infer_instance

/-! ## 第二項 -/

/-- 第二項: 前項の認可の申請があつたとき（認可を要する事項について、その事項に係る銀行から申請があつた。）。 -/
@[provision "37/2", term "前項の認可の申請があつたときは" en "when an application for the authorization under the preceding paragraph has been filed"]
def «第三十七条第二項_前項の認可の申請があつた» (w : «第三十七条の事実») («銀行» : Ref «民法».«人»)
    («事項» : Ref «第三十七条の事項») : Prop :=
  «第三十七条第一項_認可を要する事項» w «事項» ∧ «第三十七条_事項に係る銀行» w «銀行» «事項» ∧
    w.«第三十七条_認可の申請をした» «銀行» «事項» = true

instance (w : «第三十七条の事実») (b : Ref «民法».«人») (x : Ref «第三十七条の事項») :
    Decidable («第三十七条第二項_前項の認可の申請があつた» w b x) := by
  unfold «第三十七条第二項_前項の認可の申請があつた»; infer_instance

/-- 第二項第一号: 当該銀行業の廃止、合併又は解散が当該銀行の業務及び財産の状況に照らしてやむを得ないもので
あること（判断を要する事項）。 -/
@[provision "37/2/1", term "当該銀行業の廃止、合併又は解散が当該銀行の業務及び財産の状況に照らしてやむを得ないものであること"
    en "the discontinuance of banking business, merger or dissolution is unavoidable in light of the status of the business and property of the bank" status "open"]
def «第三十七条第二項第一号の基準» (w : «第三十七条の事実») («銀行» : Ref «民法».«人»)
    («事項» : Ref «第三十七条の事項») : Prop :=
  «第三十七条_事項に係る銀行» w «銀行» «事項» ∧
    w.«第三十七条_業務及び財産の状況に照らしてやむを得ない» «銀行» «事項» = true

instance (w : «第三十七条の事実») (b : Ref «民法».«人») (x : Ref «第三十七条の事項») :
    Decidable («第三十七条第二項第一号の基準» w b x) := by
  unfold «第三十七条第二項第一号の基準»; infer_instance

/-- 第二項第二号: 当該銀行業の廃止、合併又は解散が、当該銀行が業務を営んでいる地域における資金の円滑な需給
及び利用者の利便に支障を及ぼすおそれのないものであること（判断を要する事項）。 -/
@[provision "37/2/2", term "当該銀行業の廃止、合併又は解散が、当該銀行が業務を営んでいる地域における資金の円滑な需給及び利用者の利便に支障を及ぼすおそれのないものであること"
    en "the discontinuance of banking business, merger or dissolution is not likely to hinder the smooth supply and demand of funds and users' convenience in the area where the bank operates" status "open"]
def «第三十七条第二項第二号の基準» (w : «第三十七条の事実») («銀行» : Ref «民法».«人»)
    («事項» : Ref «第三十七条の事項») : Prop :=
  «第三十七条_事項に係る銀行» w «銀行» «事項» ∧
    w.«第三十七条_資金の円滑な需給及び利用者の利便に支障を及ぼすおそれのない» «銀行» «事項» = true

instance (w : «第三十七条の事実») (b : Ref «民法».«人») (x : Ref «第三十七条の事項») :
    Decidable («第三十七条第二項第二号の基準» w b x) := by
  unfold «第三十七条第二項第二号の基準»; infer_instance

/-- 第二項: 次に掲げる基準（第一号又は第二号）のいずれかに適合する。 -/
@[provision "37/2", term "次に掲げる基準のいずれかに適合する" en "meets either of the following standards"]
def «第三十七条第二項の基準に適合する» (w : «第三十七条の事実») («銀行» : Ref «民法».«人»)
    («事項» : Ref «第三十七条の事項») : Prop :=
  «第三十七条第二項第一号の基準» w «銀行» «事項» ∨ «第三十七条第二項第二号の基準» w «銀行» «事項»

instance (w : «第三十七条の事実») (b : Ref «民法».«人») (x : Ref «第三十七条の事項») :
    Decidable («第三十七条第二項の基準に適合する» w b x) := by
  unfold «第三十七条第二項の基準に適合する»; infer_instance

/-- 第二項: 内閣総理大臣は、前項の認可の申請があつたときは、次に掲げる基準のいずれかに適合するかどうかを
審査しなければならない（期限の定めはない。第五十九条により認可の権限を行う行政機関が、申請をした銀行に対して
負う。）。 -/
@[provision "37/2", term "内閣総理大臣は、前項の認可の申請があつたときは、次に掲げる基準のいずれかに適合するかどうかを審査しなければならない"
    en "when an application for the authorization under the preceding paragraph has been filed, the Prime Minister shall examine whether it meets either of the following standards"]
def «第三十七条第二項の審査義務» (w : «第三十七条の事実») («銀行» : Ref «民法».«人»)
    («事項» : Ref «第三十七条の事項») : Option (Duty «民法».«人» «国家行政組織法».«行政機関») :=
  if «第三十七条第二項_前項の認可の申請があつた» w «銀行» «事項» then
    some { obligor := .organ («権限を行う行政機関» w.«to権限の委任の事実» «第三十七条第一項の認可の権限» «銀行»)
           owedTo := .person «銀行», deadline := .continuing }
  else none

/-- 第二項: 審査義務が果たされた。 -/
@[provision "37/2"]
def «第三十七条第二項の審査義務を満たす» (w : «第三十七条の事実») («銀行» : Ref «民法».«人»)
    («事項» : Ref «第三十七条の事項») : Prop :=
  ∀ _d ∈ («第三十七条第二項の審査義務» w «銀行» «事項»).toList,
    w.«第三十七条_基準に適合するかどうかを審査した» «銀行» «事項» = true

instance (w : «第三十七条の事実») (b : Ref «民法».«人») (x : Ref «第三十七条の事項») :
    Decidable («第三十七条第二項の審査義務を満たす» w b x) := by
  unfold «第三十七条第二項の審査義務を満たす»; infer_instance

/-! ## 第三項 -/

/-- 第三項前段: 第二十六条第一項又は第二十七条の規定による業務の全部又は一部の停止の命令をした銀行。 -/
@[provision "37/3", term "第二十六条第一項又は第二十七条の規定による業務の全部又は一部の停止の命令をした銀行"
    en "a bank to which an order of suspension of all or part of business under Article 26(1) or Article 27 has been issued"]
def «第三十七条第三項前段_業務の停止の命令をした銀行» (w : «第三十七条の事実») («銀行» : Ref «民法».«人») : Prop :=
  ∃ m ∈ w.«第三十七条_銀行に対してした第二十六条第一項又は第二十七条の命令» «銀行»,
    «前二条の規定により業務の停止を命じた場合» w.«to第二十八条の事実» «銀行» m

instance (w : «第三十七条の事実») (b : Ref «民法».«人») :
    Decidable («第三十七条第三項前段_業務の停止の命令をした銀行» w b) := by
  unfold «第三十七条第三項前段_業務の停止の命令をした銀行»; infer_instance

/-- 第三項後段: 第二十七条の規定により第四条第一項の免許を取り消すことが必要であると認める（判断を要する
事項。同条により免許を取り消すことができる場合に限る。）。 -/
@[provision "37/3", term "同条の規定により第四条第一項の免許を取り消すこと" actor "内閣総理大臣"
    en "revoking the licence under Article 4(1) pursuant to that Article (deemed necessary)" status "open"]
def «第三十七条第三項後段_免許を取り消すことが必要» (w : «第三十七条の事実») («銀行» : Ref «民法».«人») : Prop :=
  «第二十七条の処分をすることができる» w.«to第二十七条の事実» «銀行» .«免許の取消し» ∧
    w.«第三十七条_免許を取り消すことが必要であると認める» «銀行» = true

instance (w : «第三十七条の事実») (b : Ref «民法».«人») :
    Decidable («第三十七条第三項後段_免許を取り消すことが必要» w b) := by
  unfold «第三十七条第三項後段_免許を取り消すことが必要»; infer_instance

/-- 第三項後段: これらの命令をすること又は第二十七条の規定により第四条第一項の免許を取り消すことが必要で
あると認める銀行。 -/
@[provision "37/3", term "これらの命令をすること又は同条の規定により第四条第一項の免許を取り消すことが必要であると認める銀行" actor "内閣総理大臣"
    en "a bank as to which the Prime Minister deems it necessary to issue these orders or to revoke the licence under Article 4(1) pursuant to that Article"]
def «第三十七条第三項後段_命令又は免許の取消しが必要と認める銀行» (w : «第三十七条の事実»)
    («銀行» : Ref «民法».«人») : Prop :=
  «銀行法».«銀行» w.«to銀行の事実» «銀行» ∧
    (w.«第三十七条_業務の停止の命令をすることが必要であると認める» «銀行» = true ∨ «第三十七条第三項後段_免許を取り消すことが必要» w «銀行»)

instance (w : «第三十七条の事実») (b : Ref «民法».«人») :
    Decidable («第三十七条第三項後段_命令又は免許の取消しが必要と認める銀行» w b) := by
  unfold «第三十七条第三項後段_命令又は免許の取消しが必要と認める銀行»; infer_instance

/-- 第三項: 内閣総理大臣は、前段又は後段の銀行から第一項の認可の申請があつた場合においては、当該銀行に対し、
同項の認可をしてはならない。 -/
@[provision "37/3", term "内閣総理大臣は、第二十六条第一項又は第二十七条の規定による業務の全部又は一部の停止の命令をした銀行から第一項の認可の申請があつた場合においては、当該銀行に対し、同項の認可をしてはならない。これらの命令をすること又は同条の規定により第四条第一項の免許を取り消すことが必要であると認める銀行から第一項の認可の申請があつた場合も、同様とする"
    en "the Prime Minister shall not grant the authorization under paragraph 1 to a bank to which an order of suspension of business under Article 26(1) or 27 has been issued when it applies for it; the same applies when a bank as to which the Prime Minister deems it necessary to issue these orders or to revoke its licence applies"]
def «第三十七条第三項_認可をしてはならない» (w : «第三十七条の事実») («銀行» : Ref «民法».«人»)
    («事項» : Ref «第三十七条の事項») : Prop :=
  «第三十七条第二項_前項の認可の申請があつた» w «銀行» «事項» ∧
    («第三十七条第三項前段_業務の停止の命令をした銀行» w «銀行» ∨
      «第三十七条第三項後段_命令又は免許の取消しが必要と認める銀行» w «銀行»)

instance (w : «第三十七条の事実») (b : Ref «民法».«人») (x : Ref «第三十七条の事項») :
    Decidable («第三十七条第三項_認可をしてはならない» w b x) := by
  unfold «第三十七条第三項_認可をしてはならない»; infer_instance

/-- 第三項: 認可の禁止が守られている（禁止に当たる場合に認可をしていない。）。 -/
@[provision "37/3", term "当該銀行に対し、同項の認可をしてはならない"
    en "shall not grant the authorization under that paragraph to the bank (complied with)"]
def «第三十七条第三項を守つている» (w : «第三十七条の事実») («銀行» : Ref «民法».«人»)
    («事項» : Ref «第三十七条の事項») : Prop :=
  «第三十七条第三項_認可をしてはならない» w «銀行» «事項» →
    w.«第三十七条_内閣総理大臣の認可を受けた» «事項» = false

instance (w : «第三十七条の事実») (b : Ref «民法».«人») (x : Ref «第三十七条の事項») :
    Decidable («第三十七条第三項を守つている» w b x) := by
  unfold «第三十七条第三項を守つている»; infer_instance

end «銀行法»
