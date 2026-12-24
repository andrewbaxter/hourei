import Horei
import Law.L323AC0000000120.Organs
import Law.L356AC0000000059.Art2
import Law.L356AC0000000059.Art47_2
import Law.L357CO0000000040.Art12_2

/-! # 銀行法施行令 第十三条（国内に保有すべき資産等）

法第四十七条の二の「政令で定めるところにより」（外国銀行支店の資本金に対応する資産の国内保有の方法）と
「政令で定める額」を定める。

* 第一項: 外国銀行支店の資産の保有は、各号に掲げる資産を国内において保有することにより行う。保有する
  資産の一つ一つについて、その種類（各号）、額、国内において保有するかを問い、各号に掲げる資産で国内に
  おいて保有するものの額の合計を、法第四十七条の二の「政令で定めるところにより算定した資産の額」とする
  （defines）。資産の額の評価の方法は定められていないので、額は入力とする。
* 第二項: 政令で定める額は二十億円（defines）。
* 法第四十七条の二の義務は同条の `«第四十七条の二_資産の国内保有義務»` 等を、本条により算定した額を入れた
  同条の状況と本条の額について呼ぶ。
* 第二号の特殊の関係のある者（第十二条の二第一号から第五号までに掲げる者）は施行令第十二条の二の
  第一号から第五号までの定義（`«第十二条の二第一号の要件»`〜`«第十二条の二第五号に掲げる者»`）の論理和で判断する。第一号から第五号までに掲げる者の
  全体は除外前の各号の要件の論理和に等しい。
* 「金融庁長官が別に定める国内の金融機関」（告示）と第九号の「内閣府令で定めるもの」は委任事項、第十号の
  「金融庁長官が適当と認める」は判断を要する事項とする。
* 未符号化の他の法律の概念（PLACEHOLDER）: 金融機関の信託業務の兼営等に関する法律第六条の元本の補塡の
  契約、金融商品取引法第二条第十六項の金融商品取引所への上場。会社・国内の会社は法第二条の定義による。

読み方（関係による符号化。`Horei.Relation`）:

* 外国銀行、一の銀行とみなされる外国銀行支店（法第四十七条第二項。`«第九条_外国銀行支店»`）、預入先の金融機関、
  担保付社債の発行会社、貸付けの相手方は人（`Ref «民法».«人»`）である。規定は外国銀行をとり、外国銀行支店は
  その外国銀行について定まる。外国銀行支店が保有する資産の一つ一つは実体 `«第十三条_外国銀行支店の資産»` で
  あり、その種類・額・国内において保有するか等はその資産の事実とする。
* 参照符号化は資産の種類の構成子に預入先・発行会社・貸付けの事実の記録（番号を含む。）を持たせ、外国銀行・
  関係者・支配関係の事実を一つの記録に入れていた。預入先・発行会社・貸付けの相手方は資産の事実（人）とし、
  「金融庁長官が別に定める国内の金融機関である」「上場されている株式を発行している」はその人の事実とする。
  「国内に住所又は居所を有する者」は共有の人の事実（`«国内に住所を有する»`・`«国内に居所を有する»`）による。
  状況 `«第十三条の外国銀行支店の資産の事実»` は第十二条の二の状況（法第二条・第四十七条・施行令第四条の二の
  事実を含む。）を拡張する。
* 法第四十七条の二の状況の「政令で定めるところにより算定した資産の額」は本条が算定するので、本条の状況はそれを
  拡張せず（同じ額を二度問わない。）、規定の中で第四十七条の外国銀行の事実と本条の算定額から同条の状況を作る。
-/

open Horei

namespace «銀行法施行令»

instrument "357CO0000000040" "357CO0000000040_20260525_507CO0000000244" "政令" "銀行法施行令"

open «銀行法»

/-! ## 事実 -/

/-- 第一項: 外国銀行支店が保有する資産の一（預け金、預金、債券、受益権、貸付金等の一つ一つ）。 -/
@[provision "13/1", term "外国銀行支店の資産" en "asset of the foreign bank branch", entity]
structure «第十三条_外国銀行支店の資産» where
  deriving Repr, DecidableEq

/-- 第一項各号: 外国銀行支店が保有する資産の種類。 -/
@[provision "13/1", term "次に掲げる資産" en "the following assets"]
inductive «第十三条_資産の種類» where
  /-- 第一号: 日本銀行に対する預け金。 -/
  | «日本銀行に対する預け金»
  /-- 第二号: 現金。 -/
  | «現金»
  /-- 第二号: 金融機関に対する預金又は貯金。 -/
  | «金融機関に対する預金又は貯金»
  /-- 第三号: 国債。 -/
  | «国債»
  /-- 第四号: 地方債。 -/
  | «地方債»
  /-- 第五号: 特別の法律により法人の発行する債券。 -/
  | «特別の法律により法人の発行する債券»
  /-- 第六号: 特別の法律により設立された法人の発行する出資証券。 -/
  | «特別の法律により設立された法人の発行する出資証券»
  /-- 第七号: 金銭信託の受益権。 -/
  | «金銭信託の受益権»
  /-- 第八号: 担保付社債。 -/
  | «担保付社債»
  /-- 第九号: 貸付金。 -/
  | «貸付金»
  /-- 第一号から第九号までに掲げる種類以外の資産。 -/
  | «その他の資産»
  deriving Repr, DecidableEq
attribute [provision "13/1/1", term "日本銀行に対する預け金" en "deposits with the Bank of Japan"] «銀行法施行令».«第十三条_資産の種類».«日本銀行に対する預け金»
attribute [provision "13/1/2", term "現金" en "cash"] «銀行法施行令».«第十三条_資産の種類».«現金»
attribute [provision "13/1/2", term "預金及び貯金" en "deposits and savings"] «銀行法施行令».«第十三条_資産の種類».«金融機関に対する預金又は貯金»
attribute [provision "13/1/3", term "国債" en "national government bonds"] «銀行法施行令».«第十三条_資産の種類».«国債»
attribute [provision "13/1/4", term "地方債" en "local government bonds"] «銀行法施行令».«第十三条_資産の種類».«地方債»
attribute [provision "13/1/5", term "特別の法律により法人の発行する債券" en "bonds issued by a corporation under a special Act"] «銀行法施行令».«第十三条_資産の種類».«特別の法律により法人の発行する債券»
attribute [provision "13/1/6", term "特別の法律により設立された法人の発行する出資証券" en "investment securities issued by a corporation established under a special Act"] «銀行法施行令».«第十三条_資産の種類».«特別の法律により設立された法人の発行する出資証券»
attribute [provision "13/1/7", term "金銭信託の受益権" en "beneficial interests in money trusts"] «銀行法施行令».«第十三条_資産の種類».«金銭信託の受益権»
attribute [provision "13/1/8", term "担保付社債" en "secured corporate bonds"] «銀行法施行令».«第十三条_資産の種類».«担保付社債»
attribute [provision "13/1/9", term "貸付金" en "loans"] «銀行法施行令».«第十三条_資産の種類».«貸付金»
attribute [provision "13/1/10", term "その他金融庁長官が適当と認める資産" en "other assets the Commissioner of the Financial Services Agency finds appropriate"] «銀行法施行令».«第十三条_資産の種類».«その他の資産»

/-- 第十三条の判断に必要な、外国銀行支店とその保有する資産に関する事実（第十二条の二の状況を拡張する。）。 -/
@[provision "13/1", situation]
structure «第十三条の外国銀行支店の資産の事実» extends «第十二条の二の事実» where
  /-- 第一項: その外国銀行支店（一の銀行とみなされる者）が保有する資産（すべてを挙げる。）。 -/
  «第十三条_保有する資産» : («外国銀行支店» : Ref «民法».«人») → List (Ref «第十三条_外国銀行支店の資産»)
  /-- 第一項各号: その資産の種類。 -/
  «第十三条_資産の種類の別» : Ref «第十三条_外国銀行支店の資産» → «第十三条_資産の種類»
  /-- 第一項: その資産の額（円）。 -/
  «第十三条_資産の額» : Ref «第十三条_外国銀行支店の資産» → Nat
  /-- 第一項: その資産を国内において保有しているか。 -/
  «第十三条_国内において保有している» : Ref «第十三条_外国銀行支店の資産» → Bool
  /-- 第二号: 預金又は貯金の預入先の金融機関（預金又は貯金である場合に限つて問う。）。 -/
  «第十三条_預入先の金融機関» : Ref «第十三条_外国銀行支店の資産» → Ref «民法».«人»
  /-- 第二号: その者が、金融庁長官が別に定める国内の金融機関であるか（金融庁長官の告示による。委任事項）。 -/
  «第十三条_金融庁長官が別に定める国内の金融機関である» : Ref «民法».«人» → Bool
  /-- 第七号: その金銭信託の受益権が、金融機関の信託業務の兼営等に関する法律第六条の規定により元本の補塡の
  契約をしている金銭信託の受益権であるか（金銭信託の受益権である場合に限つて問う。）。 -/
  «第十三条_兼営法第六条の規定により元本の補塡の契約をしている» : Ref «第十三条_外国銀行支店の資産» → Bool
  /-- 第八号: 担保付社債を発行する会社（担保付社債である場合に限つて問う。）。 -/
  «第十三条_担保付社債の発行会社» : Ref «第十三条_外国銀行支店の資産» → Ref «民法».«人»
  /-- 第八号: その会社が、金融商品取引法第二条第十六項に規定する金融商品取引所に上場されている株式を発行して
  いるか。 -/
  «第十三条_金融商品取引所に上場されている株式を発行している» : Ref «民法».«人» → Bool
  /-- 第九号: 貸付けの相手方（貸付金である場合に限つて問う。）。 -/
  «第十三条_貸付けの相手方» : Ref «第十三条_外国銀行支店の資産» → Ref «民法».«人»
  /-- 第九号: その貸付金が内閣府令で定めるものに該当するか（委任事項）。 -/
  «第十三条_内閣府令で定める貸付金に該当する» : Ref «第十三条_外国銀行支店の資産» → Bool
  /-- 第十号: 金融庁長官がその資産を適当と認めるか（判断を要する事項）。 -/
  «第十三条_金融庁長官が適当と認める» : Ref «第十三条_外国銀行支店の資産» → Bool
attribute [provision "13/1", term "外国銀行支店の資産" en "assets of the foreign bank branch"] «銀行法施行令».«第十三条の外国銀行支店の資産の事実».«第十三条_保有する資産»
attribute [provision "13/1", term "次に掲げる資産" en "which of the following assets it is"] «銀行法施行令».«第十三条の外国銀行支店の資産の事実».«第十三条_資産の種類の別»
attribute [provision "13/1", term "外国銀行支店の資産の保有" en "amount of the asset held by the foreign bank branch"] «銀行法施行令».«第十三条の外国銀行支店の資産の事実».«第十三条_資産の額»
attribute [provision "13/1", term "国内において保有する" en "is held in Japan"] «銀行法施行令».«第十三条の外国銀行支店の資産の事実».«第十三条_国内において保有している»
attribute [provision "13/1/2", term "金融庁長官が別に定める国内の金融機関（当該外国銀行支店に係る第十二条の二に規定する特殊の関係のある者（同条第一号から第五号までに掲げる者に限る。）を除く。）に対する預金及び貯金" en "the financial institution with which the deposit or savings is made"] «銀行法施行令».«第十三条の外国銀行支店の資産の事実».«第十三条_預入先の金融機関»
attribute [provision "13/1/2", term "金融庁長官が別に定める国内の金融機関" en "is a domestic financial institution separately specified by the Commissioner of the Financial Services Agency"] «銀行法施行令».«第十三条の外国銀行支店の資産の事実».«第十三条_金融庁長官が別に定める国内の金融機関である»
attribute [provision "13/1/7", term "金融機関の信託業務の兼営等に関する法律（昭和十八年法律第四十三号）第六条の規定により元本の補塡の契約をしている" en "with a contract for compensation of principal under Article 6 of the Act on Concurrent Operation of Trust Business by Financial Institutions"] «銀行法施行令».«第十三条の外国銀行支店の資産の事実».«第十三条_兼営法第六条の規定により元本の補塡の契約をしている»
attribute [provision "13/1/8", term "金融商品取引法第二条第十六項に規定する金融商品取引所に上場されている株式を発行する" en "issues shares listed on a financial instruments exchange prescribed in Article 2(16) of the Financial Instruments and Exchange Act"] «銀行法施行令».«第十三条の外国銀行支店の資産の事実».«第十三条_金融商品取引所に上場されている株式を発行している»
attribute [provision "13/1/9", term "内閣府令で定めるもの" en "is specified by Cabinet Office Order"] «銀行法施行令».«第十三条の外国銀行支店の資産の事実».«第十三条_内閣府令で定める貸付金に該当する»
attribute [provision "13/1/8", term "国内の会社の担保付社債" en "the company whose secured corporate bonds they are"] «銀行法施行令».«第十三条の外国銀行支店の資産の事実».«第十三条_担保付社債の発行会社»
attribute [provision "13/1/9", term "国内に住所又は居所を有する者に対する貸付金" en "the borrower of the loan"] «銀行法施行令».«第十三条の外国銀行支店の資産の事実».«第十三条_貸付けの相手方»
attribute [provision "13/1/10", term "金融庁長官が適当と認める" actor "金融庁長官" en "found appropriate by the Commissioner of the Financial Services Agency"] «銀行法施行令».«第十三条の外国銀行支店の資産の事実».«第十三条_金融庁長官が適当と認める»

/-! ## 第一項各号 -/

/-- 第一項第二号: 金融庁長官が別に定める国内の金融機関（告示。委任事項）。 -/
@[provision "13/1/2", term "金融庁長官が別に定める国内の金融機関"
    en "domestic financial institutions separately specified by the Commissioner of the Financial Services Agency"
    status "delegated"]
def «第十三条_金融庁長官が別に定める国内の金融機関» (w : «第十三条の外国銀行支店の資産の事実»)
    («金融機関» : Ref «民法».«人») : Prop :=
  w.«第十三条_金融庁長官が別に定める国内の金融機関である» «金融機関» = true

instance (w : «第十三条の外国銀行支店の資産の事実») (p : Ref «民法».«人») :
    Decidable («第十三条_金融庁長官が別に定める国内の金融機関» w p) := by
  unfold «第十三条_金融庁長官が別に定める国内の金融機関»; infer_instance

/-- 第一項第二号括弧書: 預入先が、当該外国銀行支店に係る第十二条の二に規定する特殊の関係のある者
（同条第一号から第五号までに掲げる者に限る。）である。 -/
@[provision "13/1/2", term "当該外国銀行支店に係る第十二条の二に規定する特殊の関係のある者（同条第一号から第五号までに掲げる者に限る。）"
    en "a person having a special relationship with the foreign bank branch prescribed in Article 12-2 (limited to persons listed in items 1 through 5 of that Article)"]
def «第十三条_預入先が特殊の関係のある者である» (w : «第十三条の外国銀行支店の資産の事実»)
    («外国銀行» «金融機関» : Ref «民法».«人») : Prop :=
  let v := w.«to第十二条の二の事実»
  «第十二条の二第一号の要件» v «外国銀行» «金融機関» ∨ «第十二条の二第二号の要件» v «外国銀行» «金融機関» ∨
    «第十二条の二第三号に掲げる者» v «外国銀行» «金融機関» ∨ «第十二条の二第四号の要件» v «外国銀行» «金融機関» ∨
    «第十二条の二第五号に掲げる者» v «外国銀行» «金融機関»

instance (w : «第十三条の外国銀行支店の資産の事実») (f p : Ref «民法».«人») :
    Decidable («第十三条_預入先が特殊の関係のある者である» w f p) := by
  unfold «第十三条_預入先が特殊の関係のある者である»; infer_instance

/-- 第一項第二号: 現金並びに金融庁長官が別に定める国内の金融機関（当該外国銀行支店に係る第十二条の二に
規定する特殊の関係のある者（同条第一号から第五号までに掲げる者に限る。）を除く。）に対する預金及び貯金。 -/
@[provision "13/1/2", term "現金並びに金融庁長官が別に定める国内の金融機関（当該外国銀行支店に係る第十二条の二に規定する特殊の関係のある者（同条第一号から第五号までに掲げる者に限る。）を除く。）に対する預金及び貯金"
    en "cash, and deposits and savings with domestic financial institutions separately specified by the Commissioner of the Financial Services Agency (excluding persons having a special relationship with the foreign bank branch prescribed in Article 12-2 (limited to persons listed in items 1 through 5 of that Article))"]
def «第十三条第一項第二号» (w : «第十三条の外国銀行支店の資産の事実») («外国銀行» : Ref «民法».«人»)
    («資産» : Ref «第十三条_外国銀行支店の資産») : Prop :=
  w.«第十三条_資産の種類の別» «資産» = .«現金» ∨
  (w.«第十三条_資産の種類の別» «資産» = .«金融機関に対する預金又は貯金» ∧
    «第十三条_金融庁長官が別に定める国内の金融機関» w (w.«第十三条_預入先の金融機関» «資産») ∧
    ¬ «第十三条_預入先が特殊の関係のある者である» w «外国銀行» (w.«第十三条_預入先の金融機関» «資産»))

instance (w : «第十三条の外国銀行支店の資産の事実») (f : Ref «民法».«人»)
    (a : Ref «第十三条_外国銀行支店の資産») : Decidable («第十三条第一項第二号» w f a) := by
  unfold «第十三条第一項第二号»; infer_instance

-- PLACEHOLDER 318AC0000000043:6 «第十三条_兼営法第六条の元本の補塡の契約をしている金銭信託»
/-- 金融機関の信託業務の兼営等に関する法律第六条の規定により元本の補塡の契約をしている金銭信託（同法は
未符号化。それまでは入力による。）。 -/
@[provision "13/1/7", term "金融機関の信託業務の兼営等に関する法律（昭和十八年法律第四十三号）第六条の規定により元本の補塡の契約をしている"
    en "with a contract for compensation of principal under Article 6 of the Act on Concurrent Operation of Trust Business by Financial Institutions (Act No. 43 of 1943)"
    status "external"]
def «第十三条_兼営法第六条の元本の補塡の契約をしている金銭信託» (w : «第十三条の外国銀行支店の資産の事実»)
    («資産» : Ref «第十三条_外国銀行支店の資産») : Prop :=
  w.«第十三条_兼営法第六条の規定により元本の補塡の契約をしている» «資産» = true

instance (w : «第十三条の外国銀行支店の資産の事実») (a : Ref «第十三条_外国銀行支店の資産») :
    Decidable («第十三条_兼営法第六条の元本の補塡の契約をしている金銭信託» w a) := by
  unfold «第十三条_兼営法第六条の元本の補塡の契約をしている金銭信託»; infer_instance

/-- 第一項第七号: 金融機関の信託業務の兼営等に関する法律第六条の規定により元本の補塡の契約をしている
金銭信託の受益権。 -/
@[provision "13/1/7", term "金融機関の信託業務の兼営等に関する法律（昭和十八年法律第四十三号）第六条の規定により元本の補塡の契約をしている金銭信託の受益権"
    en "beneficial interests in money trusts with a contract for compensation of principal under Article 6 of the Act on Concurrent Operation of Trust Business by Financial Institutions (Act No. 43 of 1943)"]
def «第十三条第一項第七号» (w : «第十三条の外国銀行支店の資産の事実») («資産» : Ref «第十三条_外国銀行支店の資産») :
    Prop :=
  w.«第十三条_資産の種類の別» «資産» = .«金銭信託の受益権» ∧
    «第十三条_兼営法第六条の元本の補塡の契約をしている金銭信託» w «資産»

instance (w : «第十三条の外国銀行支店の資産の事実») (a : Ref «第十三条_外国銀行支店の資産») :
    Decidable («第十三条第一項第七号» w a) := by
  unfold «第十三条第一項第七号»; infer_instance

-- PLACEHOLDER 323AC0000000025:2/16 «第十三条_金融商品取引所に上場されている株式を発行する»
/-- 金融商品取引法第二条第十六項に規定する金融商品取引所に上場されている株式を発行する（同法は未符号化。
それまでは入力による。）。 -/
@[provision "13/1/8", term "金融商品取引法第二条第十六項に規定する金融商品取引所に上場されている株式を発行する"
    en "issuing shares listed on a financial instruments exchange prescribed in Article 2(16) of the Financial Instruments and Exchange Act" status "external"]
def «第十三条_金融商品取引所に上場されている株式を発行する» (w : «第十三条の外国銀行支店の資産の事実»)
    («会社» : Ref «民法».«人») : Prop :=
  w.«第十三条_金融商品取引所に上場されている株式を発行している» «会社» = true

instance (w : «第十三条の外国銀行支店の資産の事実») (p : Ref «民法».«人») :
    Decidable («第十三条_金融商品取引所に上場されている株式を発行する» w p) := by
  unfold «第十三条_金融商品取引所に上場されている株式を発行する»; infer_instance

/-- 第一項第八号: 金融商品取引法第二条第十六項に規定する金融商品取引所に上場されている株式を発行する
国内の会社の担保付社債。 -/
@[provision "13/1/8", term "金融商品取引法第二条第十六項に規定する金融商品取引所に上場されている株式を発行する国内の会社の担保付社債"
    en "secured corporate bonds of domestic companies issuing shares listed on a financial instruments exchange prescribed in Article 2(16) of the Financial Instruments and Exchange Act"]
def «第十三条第一項第八号» (w : «第十三条の外国銀行支店の資産の事実») («資産» : Ref «第十三条_外国銀行支店の資産») :
    Prop :=
  w.«第十三条_資産の種類の別» «資産» = .«担保付社債» ∧
    «国内の会社» w.«to人及び法人の事実» (w.«第十三条_担保付社債の発行会社» «資産») ∧
    «第十三条_金融商品取引所に上場されている株式を発行する» w (w.«第十三条_担保付社債の発行会社» «資産»)

instance (w : «第十三条の外国銀行支店の資産の事実») (a : Ref «第十三条_外国銀行支店の資産») :
    Decidable («第十三条第一項第八号» w a) := by
  unfold «第十三条第一項第八号»; infer_instance

/-- 第一項第九号: 内閣府令で定める貸付金（委任事項）。 -/
@[provision "13/1/9", term "内閣府令で定めるもの" en "those specified by Cabinet Office Order"
    status "delegated"]
def «第十三条_内閣府令で定める貸付金» (w : «第十三条の外国銀行支店の資産の事実»)
    («資産» : Ref «第十三条_外国銀行支店の資産») : Prop :=
  w.«第十三条_内閣府令で定める貸付金に該当する» «資産» = true

instance (w : «第十三条の外国銀行支店の資産の事実») (a : Ref «第十三条_外国銀行支店の資産») :
    Decidable («第十三条_内閣府令で定める貸付金» w a) := by
  unfold «第十三条_内閣府令で定める貸付金»; infer_instance

/-- 第一項第九号: 国内に住所又は居所を有する者に対する貸付金であつて内閣府令で定めるもの。 -/
@[provision "13/1/9", term "国内に住所又は居所を有する者に対する貸付金であつて内閣府令で定めるもの"
    en "loans to persons domiciled or resident in Japan that are specified by Cabinet Office Order"]
def «第十三条第一項第九号» (w : «第十三条の外国銀行支店の資産の事実») («資産» : Ref «第十三条_外国銀行支店の資産») :
    Prop :=
  w.«第十三条_資産の種類の別» «資産» = .«貸付金» ∧
    (w.«国内に住所を有する» (w.«第十三条_貸付けの相手方» «資産») = true ∨
      w.«国内に居所を有する» (w.«第十三条_貸付けの相手方» «資産») = true) ∧
    «第十三条_内閣府令で定める貸付金» w «資産»

instance (w : «第十三条の外国銀行支店の資産の事実») (a : Ref «第十三条_外国銀行支店の資産») :
    Decidable («第十三条第一項第九号» w a) := by
  unfold «第十三条第一項第九号»; infer_instance

/-! ## 第一項 -/

/-- 第一項: 資産が、各号に掲げる資産であつて国内において保有しているものである。 -/
@[provision "13/1", term "次に掲げる資産を国内において保有する"
    en "hold the following assets in Japan"]
def «第十三条第一項_国内において保有する各号に掲げる資産» (w : «第十三条の外国銀行支店の資産の事実»)
    («外国銀行» : Ref «民法».«人») («資産» : Ref «第十三条_外国銀行支店の資産») : Prop :=
  w.«第十三条_国内において保有している» «資産» = true ∧
  (w.«第十三条_資産の種類の別» «資産» = .«日本銀行に対する預け金» ∨
    «第十三条第一項第二号» w «外国銀行» «資産» ∨
    w.«第十三条_資産の種類の別» «資産» = .«国債» ∨
    w.«第十三条_資産の種類の別» «資産» = .«地方債» ∨
    w.«第十三条_資産の種類の別» «資産» = .«特別の法律により法人の発行する債券» ∨
    w.«第十三条_資産の種類の別» «資産» = .«特別の法律により設立された法人の発行する出資証券» ∨
    «第十三条第一項第七号» w «資産» ∨
    «第十三条第一項第八号» w «資産» ∨
    «第十三条第一項第九号» w «資産» ∨
    (w.«第十三条_資産の種類の別» «資産» = .«その他の資産» ∧ w.«第十三条_金融庁長官が適当と認める» «資産» = true))

instance (w : «第十三条の外国銀行支店の資産の事実») (f : Ref «民法».«人»)
    (a : Ref «第十三条_外国銀行支店の資産») :
    Decidable («第十三条第一項_国内において保有する各号に掲げる資産» w f a) := by
  unfold «第十三条第一項_国内において保有する各号に掲げる資産»; infer_instance

/-- 第一項: 法第四十七条の二の規定による外国銀行支店の資産の保有は、次に掲げる資産を国内において保有する
ことにより行わなければならない。同条の資産の額は、外国銀行支店（一の銀行とみなされる者）が保有する資産の
うち各号に掲げる資産で国内において保有しているものの額の合計とする（円）。 -/
@[provision "13/1", term "外国銀行支店の資産の保有"
    en "the holding of assets by the foreign bank branch (its amount)",
    defines «銀行法».«第四十七条の二_国内において保有する資本金に対応する資産の額»]
def «第十三条第一項_国内において保有する資産の額» (w : «第十三条の外国銀行支店の資産の事実»)
    («外国銀行» : Ref «民法».«人») : Nat :=
  (((w.«第十三条_保有する資産» («第九条_外国銀行支店» w.«to第四十七条の外国銀行の事実» «外国銀行»)).filter
    (fun a => decide («第十三条第一項_国内において保有する各号に掲げる資産» w «外国銀行» a))).map
    (fun a => w.«第十三条_資産の額» a)).sum

/-! ## 第二項 -/

/-- 第二項: 二十億円（円）。 -/
@[provision "13/2", term "二十億円" en "two billion yen"]
def «第十三条第二項_二十億円» : Nat := 2000000000

/-- 第二項: 法第四十七条の二に規定する政令で定める額は、二十億円とする。法第四十七条の二の委任事項
（`«銀行法».«第四十七条の二_政令で定める額»`）と同じ型で答える: 法が問う「政令で定める額」の入力は本項が額を定める
ので読まない。 -/
@[provision "13/2", term "法第四十七条の二に規定する政令で定める額は、二十億円とする"
    en "the amount specified by Cabinet Order under Article 47-2 of the Act is two billion yen", defines «銀行法».«第四十七条の二_政令で定める額»]
def «第十三条第二項_政令で定める額» (_ : Nat) : Nat := «第十三条第二項_二十億円»

/-! ## 法第四十七条の二の適用 -/

/-- 本条により算定した額を入れた法第四十七条の二の状況（外国銀行支店の算定額を本条で算定する。）。 -/
@[provision "13/1", term "法第四十七条の二の規定による外国銀行支店の資産の保有"
    en "the holding of assets by the foreign bank branch under Article 47-2 of the Act"]
def «第十三条_法第四十七条の二の事実» (w : «第十三条の外国銀行支店の資産の事実») («外国銀行» : Ref «民法».«人») :
    «第四十七条の二の事実» :=
  { «to第四十七条の外国銀行の事実» := w.«to第四十七条の外国銀行の事実»
    «第四十七条の二_政令で定めるところにより算定した国内において保有する資本金に対応する資産の額» :=
      fun _ => «第十三条第一項_国内において保有する資産の額» w «外国銀行» }

/-- 第一項: 外国銀行支店は、法第四十七条の二の資産の保有を、各号に掲げる資産を国内において保有することに
より行わなければならない（法第四十七条の二と同じく常時の義務）。 -/
@[provision "13/1", term "法第四十七条の二の規定による外国銀行支店の資産の保有は、次に掲げる資産を国内において保有することにより行わなければならない"
    en "the holding of assets by a foreign bank branch under Article 47-2 of the Act must be done by holding the following assets in Japan"]
def «第十三条第一項_資産の保有の義務» (w : «第十三条の外国銀行支店の資産の事実») («外国銀行» : Ref «民法».«人») :
    Option (Duty «民法».«人» «国家行政組織法».«行政機関») :=
  «第四十七条の二_資産の国内保有義務» («第十三条_法第四十七条の二の事実» w «外国銀行») «外国銀行»

/-- 第一項・第二項: 外国銀行支店が、各号に掲げる資産を国内において、二十億円以上保有している
（法第四十七条の二の義務を満たす。）。 -/
@[provision "13/1"]
def «第十三条_資産の保有の義務を満たす» (w : «第十三条の外国銀行支店の資産の事実») («外国銀行» : Ref «民法».«人») :
    Prop :=
  «第四十七条の二_資産の国内保有義務を満たす» «第十三条第二項_二十億円»
    («第十三条_法第四十七条の二の事実» w «外国銀行») «外国銀行»

instance (w : «第十三条の外国銀行支店の資産の事実») (f : Ref «民法».«人») :
    Decidable («第十三条_資産の保有の義務を満たす» w f) := by
  unfold «第十三条_資産の保有の義務を満たす»; infer_instance

end «銀行法施行令»
