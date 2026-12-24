import Horei
import Law.L323AC0000000120.Organs
import Law.L356AC0000000059.Art2
import Law.L356AC0000000059.Art52_73

/-! # 銀行法 第十二条の三（指定銀行業務紛争解決機関との契約締結義務等）

第一項（指定銀行業務紛争解決機関の有無に応じた手続実施基本契約の締結又は苦情処理措置及び紛争解決
措置）、第二項（契約の相手方である機関の商号又は名称の公表）、第三項（指定銀行業務紛争解決機関の
増減に伴う第一項の適用除外期間）を符号化する。

関係による符号化（`Horei.Relation`）:
* 措置を講ずべき銀行、指定紛争解決機関、助言又は指導を行う者はいずれも人（`Ref «民法».«人»`）である。
  規定は銀行を `«銀行»` として受け取り、銀行であるかを第二条第一項で判断する。指定銀行業務紛争解決機関
  （が存在するか、銀行が手続実施基本契約を締結した相手方か）は、この状況の人（`«この状況の人»`）から探す。
* 指定紛争解決機関、銀行業務、手続実施基本契約は第二条第二十四項・第二十五項・第三十二項の定義に
  よる。指定に係る紛争解決等業務の種別（第五十二条の六十二第四項）はその機関と種別の間の事実
  （`«指定に係る紛争解決等業務の種別である»`）とする（第五十二条の六十二は未移行。第五十二条の六十の十五も
  これを用いるので、同条の移行で共通の事実に移すことがありうる。）。銀行と機関の間の契約は第五十二条の
  六十五の `«機関が締結した契約»` と第二条の契約の事実による（参照版の契約の一覧は機関の事実に置き換えた。）。
* 第一項第二号の「第五十二条の七十三第三項第三号に掲げる者」は同条の `«第三項第三号該当»` をその者（人）
  について判定する。参照版の助言又は指導を行う一人の記録は、銀行が助言又は指導を行わせている者（人の一覧）と
  した。「これに準ずるものとして内閣府令で定める措置」（二箇所）は銀行についての委任事項（`status
  "delegated"`）とする。
* 認証紛争解決手続（裁判外紛争解決手続の利用の促進に関する法律第二条第三号）は未符号化の他の法律の
  定義であり、手続（実体 `«第十二条の三_紛争の解決を図る手続»`）についての一つの入力を読む定義
  （`PLACEHOLDER`）とする。
* 第一項・第二項の措置及び公表は期限の定めがないので `.continuing` の義務とし、銀行が負う（特定の者に対して
  負うものではない。）。判断の日は規則の引数である。
* 第三項の各号は、機関について生じた処分（第五十二条の八十三第一項の規定による紛争解決等業務の廃止の認可、
  第五十二条の八十四第一項の規定による指定の取消し、第五十二条の六十二第一項の規定による指定）の時に内閣総理大臣が
  定める期間を区切る。処分の種類ごとに、その機関についてその処分の時に定められた期間（初日と末日。両端を含む。）
  を挙げる機関の事実とする（処分の要件の判定は求めない。）。処分に係る指定の種別は、その機関の指定に係る種別
  （`«指定に係る紛争解決等業務の種別である»`）による。事由の前の状態は、判断の日の状況から処分に係る機関を除き
  又は加えたものとして判定する（第三号: その機関の指定を除いた状況で第一項第二号に掲げる場合に該当する。）。 -/


open Horei

namespace «銀行法»

instrument "356AC0000000059" "356AC0000000059_20260812_508AC0000000064" "法律" "銀行法"

/-! ## 実体 -/

/-- 第一項第二号: 銀行が顧客との紛争の解決を図るために利用する一の手続（本文が名指す手続は認証紛争解決手続であり、
その手続が裁判外紛争解決手続の利用の促進に関する法律第二条第三号の認証紛争解決手続に当たるかはその手続の事実で問う。）。 -/
@[provision "12_3/1/2", term "認証紛争解決手続" context "を認証紛争解決手続（" en "certified dispute resolution procedure (the procedure the bank uses)", entity]
structure «第十二条の三_紛争の解決を図る手続» where
  deriving Repr, DecidableEq

/-! ## 事実 -/

/-- 第十二条の三の判断に必要な、銀行と指定紛争解決機関、銀行の措置及び指定に係る処分に関する事実。
第五十二条の六十五の指定紛争解決機関の業務の事実と、第五十二条の七十三の紛争解決委員の資格の事実を拡張する。 -/
@[provision "12_3", situation]
structure «第十二条の三の事実» extends «指定紛争解決機関の業務の事実»,
    «第五十二条の七十三の紛争解決委員の資格の事実» where
  /-- 第一項第一号: その指定紛争解決機関の指定に係る紛争解決等業務の種別がその種別であるか（第五十二条の
  六十二第四項）。 -/
  «指定に係る紛争解決等業務の種別である» :
    («指定紛争解決機関» : Ref «民法».«人») → («種別» : «紛争解決等業務の種別») → Bool
  /-- 第一項第二号: 銀行が、顧客からの苦情の処理の業務に従事する使用人その他の従業者に対する助言又は指導を
  行わせている者（すべてを挙げる。第五十二条の七十三第三項第三号に掲げる者であるかを判定する。）。 -/
  «第十二条の三_助言又は指導を行わせている者» : («銀行» : Ref «民法».«人») → List (Ref «民法».«人»)
  /-- 第一項第二号: 銀行が、苦情処理措置に準ずるものとして内閣府令で定める措置を講じているか（委任事項）。
  基準日（判断の日）に相対する要件（内閣府令の法人の要件）を含むので、基準日を受け取る。 -/
  «第十二条の三_内閣府令で定める苦情処理措置を講じている» : («基準日» : Date) → («銀行» : Ref «民法».«人») → Bool
  /-- 第一項第二号: 銀行が顧客との紛争の解決を図るために利用する手続（すべてを挙げる。）。 -/
  «第十二条の三_顧客との紛争の解決を図る手続» :
    («銀行» : Ref «民法».«人») → List (Ref «第十二条の三_紛争の解決を図る手続»)
  /-- 第一項第二号括弧書: その手続が裁判外紛争解決手続の利用の促進に関する法律第二条第三号に規定する
  認証紛争解決手続であるか（未符号化の他の法律の定義）。 -/
  «裁判外紛争解決手続の利用の促進に関する法律第二条第三号に規定する認証紛争解決手続である» :
    Ref «第十二条の三_紛争の解決を図る手続» → Bool
  /-- 第一項第二号: 銀行が、紛争解決措置に準ずるものとして内閣府令で定める措置を講じているか（委任事項）。
  基準日を受け取る（苦情処理措置と同じ）。 -/
  «第十二条の三_内閣府令で定める紛争解決措置を講じている» : («基準日» : Date) → («銀行» : Ref «民法».«人») → Bool
  /-- 第二項: 銀行がその指定銀行業務紛争解決機関の商号又は名称を公表しているか。 -/
  «第十二条の三_商号又は名称を公表している» :
    («銀行» : Ref «民法».«人») → («指定銀行業務紛争解決機関» : Ref «民法».«人») → Bool
  /-- 第三項第一号・第二号: その機関の紛争解決等業務の廃止の第五十二条の八十三第一項の規定による認可（すべてを
  挙げる。各認可は、その時に内閣総理大臣が定めた期間の初日と末日で表す。）。 -/
  «第十二条の三_紛争解決等業務の廃止の認可» :
    («指定紛争解決機関» : Ref «民法».«人») → List (Date × Date)
  /-- 第三項第一号・第二号: その機関の指定の第五十二条の八十四第一項の規定による取消し（すべてを挙げる。各取消し
  は、その時に内閣総理大臣が定めた期間の初日と末日で表す。）。 -/
  «第十二条の三_指定の取消し» : («指定紛争解決機関» : Ref «民法».«人») → List (Date × Date)
  /-- 第三項第三号: その機関の第五十二条の六十二第一項の規定による指定（すべてを挙げる。各指定は、その時に
  内閣総理大臣が定めた期間の初日と末日で表す。）。 -/
  «第十二条の三_指定» : («指定紛争解決機関» : Ref «民法».«人») → List (Date × Date)
attribute [provision "12_3/1/1", term "紛争解決等業務の種別" en "type of dispute resolution business"] «銀行法».«第十二条の三の事実».«指定に係る紛争解決等業務の種別である»
attribute [provision "12_3/1/2", term "顧客からの苦情の処理の業務に従事する使用人その他の従業者に対する助言若しくは指導を第五十二条の七十三第三項第三号に掲げる者に行わせる" en "has persons listed in Article 52-73(3)(iii) give advice or guidance to employees and other workers engaged in handling complaints from customers"] «銀行法».«第十二条の三の事実».«第十二条の三_助言又は指導を行わせている者»
attribute [provision "12_3/1/2", term "これに準ずるものとして内閣府令で定める措置" context "第五十二条の七十三第三項第三号に掲げる者に行わせること又はこれに準ずるものとして内閣府令で定める措置" en "measure equivalent thereto specified by Cabinet Office Order (complaint handling)"] «銀行法».«第十二条の三の事実».«第十二条の三_内閣府令で定める苦情処理措置を講じている»
attribute [provision "12_3/1/2", term "顧客との紛争の解決を認証紛争解決手続（裁判外紛争解決手続の利用の促進に関する法律（平成十六年法律第百五十一号）第二条第三号（定義）に規定する認証紛争解決手続をいう。）により図る" en "seeks resolution of disputes with customers through a procedure (a certified dispute resolution procedure)"] «銀行法».«第十二条の三の事実».«第十二条の三_顧客との紛争の解決を図る手続»
attribute [provision "12_3/1/2", term "認証紛争解決手続（裁判外紛争解決手続の利用の促進に関する法律（平成十六年法律第百五十一号）第二条第三号（定義）に規定する認証紛争解決手続をいう。）" en "certified dispute resolution procedure (as defined in Article 2(iii) of the Act on Promotion of Use of Alternative Dispute Resolution)"] «銀行法».«第十二条の三の事実».«裁判外紛争解決手続の利用の促進に関する法律第二条第三号に規定する認証紛争解決手続である»
attribute [provision "12_3/1/2", term "これに準ずるものとして内閣府令で定める措置" context "により図ること又はこれに準ずるものとして内閣府令で定める措置" en "measure equivalent thereto specified by Cabinet Office Order (dispute resolution)"] «銀行法».«第十二条の三の事実».«第十二条の三_内閣府令で定める紛争解決措置を講じている»
attribute [provision "12_3/2", term "指定銀行業務紛争解決機関の商号又は名称を公表" en "publish the trade name or name of the designated dispute resolution organization for banking services"] «銀行法».«第十二条の三の事実».«第十二条の三_商号又は名称を公表している»
attribute [provision "12_3/3/1", term "第五十二条の八十三第一項の規定による紛争解決等業務の廃止の認可" en "approval of the abolition of dispute resolution business under Article 52-83(1)"] «銀行法».«第十二条の三の事実».«第十二条の三_紛争解決等業務の廃止の認可»
attribute [provision "12_3/3/1", term "第五十二条の八十四第一項の規定による指定の取消し" en "revocation of the designation under Article 52-84(1)"] «銀行法».«第十二条の三の事実».«第十二条の三_指定の取消し»
attribute [provision "12_3/3/3", term "第五十二条の六十二第一項の規定による指定" en "designation under Article 52-62(1)"] «銀行法».«第十二条の三の事実».«第十二条の三_指定»

/-! ## 指定銀行業務紛争解決機関 -/

/-- 第一項第一号: 「指定銀行業務紛争解決機関」とは、指定紛争解決機関であつてその紛争解決等業務の種別が
銀行業務であるものをいう（以下この条において同じ。）。 -/
@[provision "12_3/1/1", term "指定銀行業務紛争解決機関（指定紛争解決機関であつてその紛争解決等業務の種別が銀行業務であるものをいう。以下この条において同じ。）"
    en "designated dispute resolution organization for banking services (a designated dispute resolution organization whose type of dispute resolution business is banking services; the same applies hereinafter in this Article)"]
def «指定銀行業務紛争解決機関» (w : «第十二条の三の事実») (p : Ref «民法».«人») : Prop :=
  «指定紛争解決機関» w.«to紛争解決等業務の事実» p ∧
  w.«指定に係る紛争解決等業務の種別である» p .«銀行業務» = true

instance (w : «第十二条の三の事実») (p : Ref «民法».«人») :
    Decidable («指定銀行業務紛争解決機関» w p) := by
  unfold «指定銀行業務紛争解決機関»; infer_instance

/-! ## 第一項第二号の措置 -/

-- PLACEHOLDER 416AC0000000151:2/3 «認証紛争解決手続»
/-- 第一項第二号括弧書: 認証紛争解決手続（裁判外紛争解決手続の利用の促進に関する法律（平成十六年法律
第百五十一号）第二条第三号（定義）に規定する認証紛争解決手続をいう。未符号化であり入力とする。）。 -/
@[provision "12_3/1/2", term "認証紛争解決手続（裁判外紛争解決手続の利用の促進に関する法律（平成十六年法律第百五十一号）第二条第三号（定義）に規定する認証紛争解決手続をいう。）" en "certified dispute resolution procedure (as defined in Article 2(iii) of the Act on Promotion of Use of Alternative Dispute Resolution)"
    status "external"]
def «認証紛争解決手続» (w : «第十二条の三の事実») (t : Ref «第十二条の三_紛争の解決を図る手続») : Prop :=
  w.«裁判外紛争解決手続の利用の促進に関する法律第二条第三号に規定する認証紛争解決手続である» t = true

instance (w : «第十二条の三の事実») (t : Ref «第十二条の三_紛争の解決を図る手続») :
    Decidable («認証紛争解決手続» w t) := by
  unfold «認証紛争解決手続»; infer_instance

/-- 第一項第二号: 苦情処理措置に準ずるものとして内閣府令で定める措置（委任事項）。 -/
@[provision "12_3/1/2", term "これに準ずるものとして内閣府令で定める措置" context "第五十二条の七十三第三項第三号に掲げる者に行わせること又はこれに準ずるものとして内閣府令で定める措置" en "measure equivalent thereto specified by Cabinet Office Order (complaint handling)" status "delegated"]
def «第十二条の三_内閣府令で定める苦情処理措置» («基準日» : Date) (w : «第十二条の三の事実»)
    («銀行» : Ref «民法».«人») : Prop :=
  w.«第十二条の三_内閣府令で定める苦情処理措置を講じている» «基準日» «銀行» = true

instance (d : Date) (w : «第十二条の三の事実») (b : Ref «民法».«人») :
    Decidable («第十二条の三_内閣府令で定める苦情処理措置» d w b) := by
  unfold «第十二条の三_内閣府令で定める苦情処理措置»; infer_instance

/-- 第一項第二号: 紛争解決措置に準ずるものとして内閣府令で定める措置（委任事項）。 -/
@[provision "12_3/1/2", term "これに準ずるものとして内閣府令で定める措置" context "により図ること又はこれに準ずるものとして内閣府令で定める措置" en "measure equivalent thereto specified by Cabinet Office Order (dispute resolution)" status "delegated"]
def «第十二条の三_内閣府令で定める紛争解決措置» («基準日» : Date) (w : «第十二条の三の事実»)
    («銀行» : Ref «民法».«人») : Prop :=
  w.«第十二条の三_内閣府令で定める紛争解決措置を講じている» «基準日» «銀行» = true

instance (d : Date) (w : «第十二条の三の事実») (b : Ref «民法».«人») :
    Decidable («第十二条の三_内閣府令で定める紛争解決措置» d w b) := by
  unfold «第十二条の三_内閣府令で定める紛争解決措置»; infer_instance

/-- 第一項第二号: 「苦情処理措置」とは、顧客からの苦情の処理の業務に従事する使用人その他の従業者に
対する助言若しくは指導を第五十二条の七十三第三項第三号に掲げる者に行わせること又はこれに準ずる
ものとして内閣府令で定める措置をいう。 -/
@[provision "12_3/1/2", term "苦情処理措置（顧客からの苦情の処理の業務に従事する使用人その他の従業者に対する助言若しくは指導を第五十二条の七十三第三項第三号に掲げる者に行わせること又はこれに準ずるものとして内閣府令で定める措置をいう。）" en "complaint handling measures (having persons listed in Article 52-73(3)(iii) give advice or guidance to employees and other workers engaged in handling complaints from customers, or measures equivalent thereto specified by Cabinet Office Order)"]
def «第十二条の三_苦情処理措置» («基準日» : Date) (w : «第十二条の三の事実») («銀行» : Ref «民法».«人») : Prop :=
  (∃ r ∈ w.«第十二条の三_助言又は指導を行わせている者» «銀行»,
    «第三項第三号該当» w.«to第五十二条の七十三の紛争解決委員の資格の事実» r) ∨
  «第十二条の三_内閣府令で定める苦情処理措置» «基準日» w «銀行»

instance (d : Date) (w : «第十二条の三の事実») (b : Ref «民法».«人») : Decidable («第十二条の三_苦情処理措置» d w b) := by
  unfold «第十二条の三_苦情処理措置»; infer_instance

/-- 第一項第二号: 「紛争解決措置」とは、顧客との紛争の解決を認証紛争解決手続により図ること又はこれに
準ずるものとして内閣府令で定める措置をいう。 -/
@[provision "12_3/1/2", term "紛争解決措置（顧客との紛争の解決を認証紛争解決手続（裁判外紛争解決手続の利用の促進に関する法律（平成十六年法律第百五十一号）第二条第三号（定義）に規定する認証紛争解決手続をいう。）により図ること又はこれに準ずるものとして内閣府令で定める措置をいう。）" en "dispute resolution measures (seeking resolution of disputes with customers through certified dispute resolution procedures, or measures equivalent thereto specified by Cabinet Office Order)"]
def «第十二条の三_紛争解決措置» («基準日» : Date) (w : «第十二条の三の事実») («銀行» : Ref «民法».«人») : Prop :=
  (∃ t ∈ w.«第十二条の三_顧客との紛争の解決を図る手続» «銀行», «認証紛争解決手続» w t) ∨
  «第十二条の三_内閣府令で定める紛争解決措置» «基準日» w «銀行»

instance (d : Date) (w : «第十二条の三の事実») (b : Ref «民法».«人») : Decidable («第十二条の三_紛争解決措置» d w b) := by
  unfold «第十二条の三_紛争解決措置»; infer_instance

/-! ## 第一項 -/

/-- 第一項第一号: 指定銀行業務紛争解決機関が存在する場合。 -/
@[provision "12_3/1/1", term "指定銀行業務紛争解決機関（指定紛争解決機関であつてその紛争解決等業務の種別が銀行業務であるものをいう。以下この条において同じ。）が存在する場合" en "where a designated dispute resolution organization for banking services exists"]
def «第十二条の三第一項第一号に掲げる場合» (w : «第十二条の三の事実») : Prop :=
  ∃ m ∈ w.«この状況の人», «指定銀行業務紛争解決機関» w m

instance (w : «第十二条の三の事実») : Decidable («第十二条の三第一項第一号に掲げる場合» w) := by
  unfold «第十二条の三第一項第一号に掲げる場合»; infer_instance

/-- 第一項第二号: 指定銀行業務紛争解決機関が存在しない場合。 -/
@[provision "12_3/1/2", term "指定銀行業務紛争解決機関が存在しない場合" en "where no designated dispute resolution organization for banking services exists"]
def «第十二条の三第一項第二号に掲げる場合» (w : «第十二条の三の事実») : Prop :=
  ¬ ∃ m ∈ w.«この状況の人», «指定銀行業務紛争解決機関» w m

instance (w : «第十二条の三の事実») : Decidable («第十二条の三第一項第二号に掲げる場合» w) := by
  unfold «第十二条の三第一項第二号に掲げる場合»; infer_instance

/-- 第一項第一号: 当該銀行と指定銀行業務紛争解決機関との間の手続実施基本契約がある（機関が締結した契約の
うち、当該機関と当該銀行の間の手続実施基本契約）。 -/
@[provision "12_3/1/1", term "指定銀行業務紛争解決機関との間で手続実施基本契約" en "basic contract for implementation of procedures with a designated dispute resolution organization for banking services"]
def «第十二条の三_指定銀行業務紛争解決機関との手続実施基本契約» (w : «第十二条の三の事実»)
    («銀行» «指定銀行業務紛争解決機関» : Ref «民法».«人») : Prop :=
  «銀行法».«指定銀行業務紛争解決機関» w «指定銀行業務紛争解決機関» ∧
  ∃ c ∈ w.«機関が締結した契約» «指定銀行業務紛争解決機関»,
    «手続実施基本契約» w.«to紛争解決等業務の事実» c ∧
    w.«契約の一方の当事者» c = «指定銀行業務紛争解決機関» ∧ w.«契約の他方の当事者» c = «銀行»

instance (w : «第十二条の三の事実») (b m : Ref «民法».«人») :
    Decidable («第十二条の三_指定銀行業務紛争解決機関との手続実施基本契約» w b m) := by
  unfold «第十二条の三_指定銀行業務紛争解決機関との手続実施基本契約»; infer_instance

/-- 第一項第一号: 一の指定銀行業務紛争解決機関との間で手続実施基本契約を締結する措置を講じている。 -/
@[provision "12_3/1/1", term "一の指定銀行業務紛争解決機関との間で手続実施基本契約を締結する措置" en "measure of concluding a basic contract for implementation of procedures with one designated dispute resolution organization for banking services"]
def «第十二条の三第一項第一号に定める措置を講じている» (w : «第十二条の三の事実»)
    («銀行» : Ref «民法».«人») : Prop :=
  ∃ m ∈ w.«この状況の人», «第十二条の三_指定銀行業務紛争解決機関との手続実施基本契約» w «銀行» m

instance (w : «第十二条の三の事実») (b : Ref «民法».«人») :
    Decidable («第十二条の三第一項第一号に定める措置を講じている» w b) := by
  unfold «第十二条の三第一項第一号に定める措置を講じている»; infer_instance

/-- 第一項第二号: 銀行業務に関する苦情処理措置及び紛争解決措置を講じている。 -/
@[provision "12_3/1/2", term "銀行業務に関する苦情処理措置（顧客からの苦情の処理の業務に従事する使用人その他の従業者に対する助言若しくは指導を第五十二条の七十三第三項第三号に掲げる者に行わせること又はこれに準ずるものとして内閣府令で定める措置をいう。）及び紛争解決措置（顧客との紛争の解決を認証紛争解決手続（裁判外紛争解決手続の利用の促進に関する法律（平成十六年法律第百五十一号）第二条第三号（定義）に規定する認証紛争解決手続をいう。）により図ること又はこれに準ずるものとして内閣府令で定める措置をいう。）" en "complaint handling measures and dispute resolution measures relating to banking services"]
def «第十二条の三第一項第二号に定める措置を講じている» («基準日» : Date) (w : «第十二条の三の事実»)
    («銀行» : Ref «民法».«人») : Prop :=
  «第十二条の三_苦情処理措置» «基準日» w «銀行» ∧ «第十二条の三_紛争解決措置» «基準日» w «銀行»

instance (d : Date) (w : «第十二条の三の事実») (b : Ref «民法».«人») :
    Decidable («第十二条の三第一項第二号に定める措置を講じている» d w b) := by
  unfold «第十二条の三第一項第二号に定める措置を講じている»; infer_instance

/-! ## 第三項 -/

/-- 第三項第一号: 第一項第一号に掲げる場合に該当していた場合において、（機関 m の銀行業務に係る指定に
ついての紛争解決等業務の廃止の認可又は指定の取消しにより）同項第二号に掲げる場合に該当することとなつたとき。 -/
@[provision "12_3/3/1", term "第一項第一号に掲げる場合に該当していた場合において、同項第二号に掲げる場合に該当することとなつたとき" en "where, having fallen under item (i) of paragraph (1), the case comes to fall under item (ii) of that paragraph"]
def «第十二条の三第三項第一号に掲げる場合» (w : «第十二条の三の事実») (m : Ref «民法».«人») : Prop :=
  (w.«第十二条の三_紛争解決等業務の廃止の認可» m ≠ [] ∨ w.«第十二条の三_指定の取消し» m ≠ []) ∧
  w.«指定に係る紛争解決等業務の種別である» m .«銀行業務» = true ∧
  «第十二条の三第一項第二号に掲げる場合» w

instance (w : «第十二条の三の事実») (m : Ref «民法».«人») :
    Decidable («第十二条の三第三項第一号に掲げる場合» w m) := by
  unfold «第十二条の三第三項第一号に掲げる場合»; infer_instance

/-- 第三項第一号: 第五十二条の八十三第一項の規定による紛争解決等業務の廃止の認可又は第五十二条の八十四
第一項の規定による指定の取消しの時に、第一項第二号に定める措置を講ずるために必要な期間として内閣総理
大臣が定める期間（基準日がその期間内にある。）。 -/
@[provision "12_3/3/1", term "第五十二条の八十三第一項の規定による紛争解決等業務の廃止の認可又は第五十二条の八十四第一項の規定による指定の取消しの時に、同号に定める措置を講ずるために必要な期間として内閣総理大臣が定める期間" actor "内閣総理大臣" en "the period specified by the Prime Minister, at the time of the approval of abolition of dispute resolution business under Article 52-83(1) or the revocation of designation under Article 52-84(1), as necessary for taking the measures specified in that item"]
def «第十二条の三第三項第一号に定める期間» («基準日» : Date) (w : «第十二条の三の事実») : Prop :=
  ∃ m ∈ w.«この状況の人», «第十二条の三第三項第一号に掲げる場合» w m ∧
    ∃ p ∈ w.«第十二条の三_紛争解決等業務の廃止の認可» m ++ w.«第十二条の三_指定の取消し» m,
      p.1 ≤ «基準日» ∧ «基準日» ≤ p.2

instance (d : Date) (w : «第十二条の三の事実») : Decidable («第十二条の三第三項第一号に定める期間» d w) := by
  unfold «第十二条の三第三項第一号に定める期間»; infer_instance

/-- 第三項第二号: 第一項第一号に掲げる場合に該当していた場合において、同号の一の指定銀行業務紛争解決
機関（当該銀行と紛争解決等業務の実施に関する契約を締結していた機関 m）の紛争解決等業務の廃止が第五十二条の
八十三第一項の規定により認可されたとき、又はその第五十二条の六十二第一項の規定による指定が第五十二条の
八十四第一項の規定により取り消されたとき（前号に掲げる場合を除く。）。処分の後は m は指定紛争解決機関で
ないので、契約は第二条第三十二項の事実で判定する。 -/
@[provision "12_3/3/2", term "第一項第一号に掲げる場合に該当していた場合において、同号の一の指定銀行業務紛争解決機関の紛争解決等業務の廃止が第五十二条の八十三第一項の規定により認可されたとき、又は同号の一の指定銀行業務紛争解決機関の第五十二条の六十二第一項の規定による指定が第五十二条の八十四第一項の規定により取り消されたとき（前号に掲げる場合を除く。）" en "where, having fallen under item (i) of paragraph (1), the abolition of the dispute resolution business of the one designated organization is approved, or its designation is revoked (excluding the case in the preceding item)"]
def «第十二条の三第三項第二号に掲げる場合» (w : «第十二条の三の事実») («銀行» : Ref «民法».«人»)
    (m : Ref «民法».«人») : Prop :=
  (w.«第十二条の三_紛争解決等業務の廃止の認可» m ≠ [] ∨ w.«第十二条の三_指定の取消し» m ≠ []) ∧
  w.«指定に係る紛争解決等業務の種別である» m .«銀行業務» = true ∧
  (∃ c ∈ w.«機関が締結した契約» m, w.«紛争解決等業務の実施に関する» c = true ∧
    w.«契約の一方の当事者» c = m ∧ w.«契約の他方の当事者» c = «銀行») ∧
  ¬ «第十二条の三第三項第一号に掲げる場合» w m

instance (w : «第十二条の三の事実») (b m : Ref «民法».«人») :
    Decidable («第十二条の三第三項第二号に掲げる場合» w b m) := by
  unfold «第十二条の三第三項第二号に掲げる場合»; infer_instance

/-- 第三項第二号: その認可又は取消しの時に、第一項第一号に定める措置を講ずるために必要な期間として内閣
総理大臣が定める期間（基準日がその期間内にある。）。 -/
@[provision "12_3/3/2", term "その認可又は取消しの時に、第一項第一号に定める措置を講ずるために必要な期間として内閣総理大臣が定める期間" actor "内閣総理大臣" en "the period specified by the Prime Minister, at the time of the approval or revocation, as necessary for taking the measures specified in item (i) of paragraph (1)"]
def «第十二条の三第三項第二号に定める期間» («基準日» : Date) (w : «第十二条の三の事実»)
    («銀行» : Ref «民法».«人») : Prop :=
  ∃ m ∈ w.«この状況の人», «第十二条の三第三項第二号に掲げる場合» w «銀行» m ∧
    ∃ p ∈ w.«第十二条の三_紛争解決等業務の廃止の認可» m ++ w.«第十二条の三_指定の取消し» m,
      p.1 ≤ «基準日» ∧ «基準日» ≤ p.2

instance (d : Date) (w : «第十二条の三の事実») (b : Ref «民法».«人») :
    Decidable («第十二条の三第三項第二号に定める期間» d w b) := by
  unfold «第十二条の三第三項第二号に定める期間»; infer_instance

/-- 第三項第三号: 第一項第二号に掲げる場合に該当していた場合において、（機関 m の銀行業務に係る指定により）
同項第一号に掲げる場合に該当することとなつたとき。指定の前の状態（m の指定を除いた状況）において
同項第二号に掲げる場合に該当していた。 -/
@[provision "12_3/3/3", term "第一項第二号に掲げる場合に該当していた場合において、同項第一号に掲げる場合に該当することとなつたとき" en "where, having fallen under item (ii) of paragraph (1), the case comes to fall under item (i) of that paragraph"]
def «第十二条の三第三項第三号に掲げる場合» (w : «第十二条の三の事実») (m : Ref «民法».«人») : Prop :=
  w.«第十二条の三_指定» m ≠ [] ∧
  w.«指定に係る紛争解決等業務の種別である» m .«銀行業務» = true ∧
  «第十二条の三第一項第一号に掲げる場合» w ∧
  «第十二条の三第一項第二号に掲げる場合»
    { w with «第五十二条の六十二第一項の指定を受けている» := fun n =>
        n != m && w.«第五十二条の六十二第一項の指定を受けている» n }

instance (w : «第十二条の三の事実») (m : Ref «民法».«人») :
    Decidable («第十二条の三第三項第三号に掲げる場合» w m) := by
  unfold «第十二条の三第三項第三号に掲げる場合»; infer_instance

/-- 第三項第三号: 第五十二条の六十二第一項の規定による指定の時に、第一項第一号に定める措置を講ずるために
必要な期間として内閣総理大臣が定める期間（基準日がその期間内にある。）。 -/
@[provision "12_3/3/3", term "第五十二条の六十二第一項の規定による指定の時に、同号に定める措置を講ずるために必要な期間として内閣総理大臣が定める期間" actor "内閣総理大臣" en "the period specified by the Prime Minister, at the time of the designation under Article 52-62(1), as necessary for taking the measures specified in that item"]
def «第十二条の三第三項第三号に定める期間» («基準日» : Date) (w : «第十二条の三の事実») : Prop :=
  ∃ m ∈ w.«この状況の人», «第十二条の三第三項第三号に掲げる場合» w m ∧
    ∃ p ∈ w.«第十二条の三_指定» m, p.1 ≤ «基準日» ∧ «基準日» ≤ p.2

instance (d : Date) (w : «第十二条の三の事実») : Decidable («第十二条の三第三項第三号に定める期間» d w) := by
  unfold «第十二条の三第三項第三号に定める期間»; infer_instance

/-- 第三項: 第一項の規定は、次の各号に掲げる場合の区分に応じ、当該各号に定める期間においては、適用
しない。 -/
@[provision "12_3/3", term "第一項の規定は、次の各号に掲げる場合の区分に応じ、当該各号に定める期間においては、適用しない" en "paragraph (1) does not apply during the period specified in each of the following items according to the category of case listed therein"]
def «第十二条の三第一項を適用しない期間» («基準日» : Date) (w : «第十二条の三の事実»)
    («銀行» : Ref «民法».«人») : Prop :=
  «第十二条の三第三項第一号に定める期間» «基準日» w ∨
  «第十二条の三第三項第二号に定める期間» «基準日» w «銀行» ∨
  «第十二条の三第三項第三号に定める期間» «基準日» w

instance (d : Date) (w : «第十二条の三の事実») (b : Ref «民法».«人») :
    Decidable («第十二条の三第一項を適用しない期間» d w b) := by
  unfold «第十二条の三第一項を適用しない期間»; infer_instance

/-! ## 第一項の義務 -/

/-- 第一項: 銀行は、次の各号に掲げる場合の区分に応じ、当該各号に定める措置を講じなければならない
（第三項の期間においては適用しない。）。期限の定めのない継続的な義務であり、銀行が負う（特定の者に対して
負うものではない。）。 -/
@[provision "12_3/1", term "銀行は、次の各号に掲げる場合の区分に応じ、当該各号に定める措置を講じなければならない" en "a bank shall take the measures specified in each of the following items according to the category of case listed therein"]
def «第十二条の三第一項の措置を講ずる義務» («基準日» : Date) (w : «第十二条の三の事実»)
    («銀行» : Ref «民法».«人») : Option (Duty «民法».«人» «国家行政組織法».«行政機関») :=
  if «銀行法».«銀行» w.«to銀行の事実» «銀行» ∧ ¬ «第十二条の三第一項を適用しない期間» «基準日» w «銀行» then
    some { obligor := .person «銀行», owedTo := .none, deadline := .continuing }
  else none

/-- 第一項: 措置を講ずる義務が果たされている（場合の区分に応じ、当該各号に定める措置を講じている。）。 -/
@[provision "12_3/1"]
def «第十二条の三第一項の措置を講ずる義務を満たす» («基準日» : Date) (w : «第十二条の三の事実»)
    («銀行» : Ref «民法».«人») : Prop :=
  ∀ _d ∈ («第十二条の三第一項の措置を講ずる義務» «基準日» w «銀行»).toList,
    («第十二条の三第一項第一号に掲げる場合» w → «第十二条の三第一項第一号に定める措置を講じている» w «銀行») ∧
    («第十二条の三第一項第二号に掲げる場合» w → «第十二条の三第一項第二号に定める措置を講じている» «基準日» w «銀行»)

instance (d : Date) (w : «第十二条の三の事実») (b : Ref «民法».«人») :
    Decidable («第十二条の三第一項の措置を講ずる義務を満たす» d w b) := by
  unfold «第十二条の三第一項の措置を講ずる義務を満たす»; infer_instance

/-! ## 第二項 -/

/-- 第二項: 銀行は、前項の規定により手続実施基本契約を締結する措置を講じた場合には、当該手続実施基本
契約の相手方である指定銀行業務紛争解決機関の商号又は名称を公表しなければならない。期限の定めのない
継続的な義務であり、銀行が負う。 -/
@[provision "12_3/2", term "銀行は、前項の規定により手続実施基本契約を締結する措置を講じた場合には、当該手続実施基本契約の相手方である指定銀行業務紛争解決機関の商号又は名称を公表しなければならない" en "a bank that has taken the measure of concluding a basic contract for implementation of procedures under the preceding paragraph shall publish the trade name or name of the designated dispute resolution organization for banking services that is the counterparty to the contract"]
def «第十二条の三第二項の公表義務» (w : «第十二条の三の事実») («銀行» : Ref «民法».«人») :
    Option (Duty «民法».«人» «国家行政組織法».«行政機関») :=
  if «銀行法».«銀行» w.«to銀行の事実» «銀行» ∧ «第十二条の三第一項第一号に定める措置を講じている» w «銀行» then
    some { obligor := .person «銀行», owedTo := .none, deadline := .continuing }
  else none

/-- 第二項: 公表義務が果たされている（手続実施基本契約の相手方である指定銀行業務紛争解決機関のすべてに
ついて商号又は名称を公表している。）。 -/
@[provision "12_3/2"]
def «第十二条の三第二項の公表義務を満たす» (w : «第十二条の三の事実») («銀行» : Ref «民法».«人») : Prop :=
  ∀ _d ∈ («第十二条の三第二項の公表義務» w «銀行»).toList,
    ∀ m ∈ w.«この状況の人»,
      «第十二条の三_指定銀行業務紛争解決機関との手続実施基本契約» w «銀行» m →
        w.«第十二条の三_商号又は名称を公表している» «銀行» m = true

instance (w : «第十二条の三の事実») (b : Ref «民法».«人») :
    Decidable («第十二条の三第二項の公表義務を満たす» w b) := by
  unfold «第十二条の三第二項の公表義務を満たす»; infer_instance

end «銀行法»
