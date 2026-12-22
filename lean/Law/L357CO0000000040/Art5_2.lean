import Horei
import Law.L129AC0000000089.Persons
import Law.L356AC0000000059.Art2
import Law.L356AC0000000059.Art29

/-! # 銀行法施行令 第五条の二（資産の国内保有）

法第二十九条の「政令で定めるところにより」（命令の方式。第一項）と「その資産のうち政令で定めるもの」
（第二項）を定める。

* 第一項: 法第二十九条の命令は、その期限と、第二項に掲げる資産のうち命令の対象とするものの範囲又は対象と
  する資産の総額の上限を示して行う。命令がこれを示しているかを `«第五条の二第一項_政令で定めるところによる命令»`
  で判定する（defines `«銀行法».«第二十九条_政令で定めるところにより»`）。「行うものとする」は命令の方式の
  定めであり、命令をする内閣総理大臣の期限のある行為の義務ではないので、適合するかを `Prop` で表す。
* 第二項: 政令で定める資産は第一号から第七号までに掲げるもの（defines `«銀行法».«第二十九条_政令で定める資産»`）。
  資産の一つ一つについて、その種類（第一号から第六号までの別）と、金融庁長官が適当と認めるか（第七号）を問う。
  第四号・第五号は債務者が国内に住所又は居所を有するかで分かれ、第五号の契約の事実は国内に住所及び居所を
  有しない場合に限つて問う。
* 法第二十九条の命令をすることができるかは、同条の要件（相手方が銀行であること、内閣総理大臣の判断）に、本条に
  より判定した「政令で定めるところにより」と政令で定める資産を合わせて判定する。範囲を示さず総額の上限のみを
  示す命令は、第二項に掲げる資産一般を対象とする。
* 「金融庁長官が別に定める国内の金融機関」（告示）は委任事項、第七号の「金融庁長官が適当と認める」は判断を
  要する事項とする。施行令第十三条第一項第二号の同じ文言の告示は外国銀行支店の資産についての別の定めであり、
  その入力は用いない。
* 未符号化の他の法律の概念（PLACEHOLDER）: 金融商品取引法第二条第一項各号に掲げる有価証券。

関係による符号化（`Horei.Relation`）:

* 銀行の資産の一は法第二十九条の実体 `«第二十九条の保有を命ずる資産»`、命令は `«第二十九条の命令»` であり、
  本条の状況は同条の状況 `«第二十九条の命令の事実»` を拡張する。資産の種類、有価証券への該当、契約の定め、
  国内に所在するか、金融庁長官が適当と認めるかは資産の事実である（旧符号化は資産の種類の列挙に事実の記録を
  持たせていた。）。
* 預金等の預入先（第二号）と債権の債務者（第四号・第五号）は人（`Ref «民法».«人»`）であり、預入先が金融庁長官が
  別に定める国内の金融機関であるか、債務者が国内に住所又は居所を有するかはその人の事実である。
* 命令が範囲を示すとき、その範囲の資産は法第二十九条の命令が国内において保有することを命ずる資産
  （`«第二十九条の国内において保有することを命ずる資産»`）である（旧符号化は範囲を資産の記録の一覧として
  持たせていた。）。期限を示したか、範囲を示したか、示した総額の上限は命令の事実である。旧符号化の
  「法第二十九条の事実」を組み立てる定義（`«第五条の二_法第二十九条の資産»`・`«第五条の二_法第二十九条の命ずる
  資産»`・`«第五条の二_法第二十九条の事実»`）は、同条の事実が実体の事実となつたので置かない。
* 「国内に住所又は居所を有する」は人の事実として共有されるべきもの（民法の住所・居所）であり、共有の事実が
  置かれるまで本条の状況に置く。
-/

open Horei

namespace «銀行法施行令»

instrument "357CO0000000040" "357CO0000000040_20260525_507CO0000000244" "政令" "銀行法施行令"

open «銀行法»

/-! ## 事実 -/

/-- 第二項各号: 銀行の資産の種類。 -/
@[provision "5_2/2", term "次に掲げるもの" en "the kinds of assets listed below"]
inductive «第五条の二_資産の種類» where
  /-- 第一号: 日本銀行に対する預け金。 -/
  | «日本銀行に対する預け金»
  /-- 第二号: 現金。 -/
  | «現金»
  /-- 第二号: 金融機関に対する預金、貯金又は定期積金。 -/
  | «金融機関に対する預金貯金又は定期積金»
  /-- 第三号: 有価証券。 -/
  | «有価証券»
  /-- 第四号・第五号: 貸付金その他の債権。 -/
  | «貸付金その他の債権»
  /-- 第六号: 有形固定資産。 -/
  | «有形固定資産»
  /-- 第一号から第六号までに掲げる種類以外の資産。 -/
  | «その他の資産»
  deriving Repr, DecidableEq
attribute [provision "5_2/2/1", term "日本銀行に対する預け金" en "deposits with the Bank of Japan"] «銀行法施行令».«第五条の二_資産の種類».«日本銀行に対する預け金»
attribute [provision "5_2/2/2", term "現金" en "cash"] «銀行法施行令».«第五条の二_資産の種類».«現金»
attribute [provision "5_2/2/2", term "預金" "貯金及び定期積金" en "deposits, savings and installment savings"] «銀行法施行令».«第五条の二_資産の種類».«金融機関に対する預金貯金又は定期積金»
attribute [provision "5_2/2/3", term "有価証券" en "securities"] «銀行法施行令».«第五条の二_資産の種類».«有価証券»
attribute [provision "5_2/2/4", term "貸付金その他の債権" en "loans and other claims"] «銀行法施行令».«第五条の二_資産の種類».«貸付金その他の債権»
attribute [provision "5_2/2/6", term "有形固定資産" en "tangible fixed assets"] «銀行法施行令».«第五条の二_資産の種類».«有形固定資産»
attribute [provision "5_2/2/7", term "その他金融庁長官が適当と認める資産" en "other assets the Commissioner of the Financial Services Agency finds appropriate"] «銀行法施行令».«第五条の二_資産の種類».«その他の資産»

/-- 第一項・第二項の判断に必要な、法第二十九条の命令と銀行の資産に関する事実（法第二十九条の事実を拡張する。）。 -/
@[provision "5_2", situation]
structure «第五条の二の事実» extends «第二十九条の命令の事実» where
  /-- 第二項: その資産の種類。 -/
  «第五条の二_資産の種類の別» : Ref «第二十九条の保有を命ずる資産» → «第五条の二_資産の種類»
  /-- 第二項第二号: 預金、貯金又は定期積金の預入先。 -/
  «第五条の二_預入先» : Ref «第二十九条の保有を命ずる資産» → Ref «民法».«人»
  /-- 第二項第二号: その者が、金融庁長官が別に定める国内の金融機関であるか（金融庁長官の告示による。）。 -/
  «第五条の二_金融庁長官が別に定める国内の金融機関である» : Ref «民法».«人» → Bool
  /-- 第二項第三号: その資産が、金融商品取引法第二条第一項各号に掲げる有価証券に該当するか（同法は未符号化）。 -/
  «第五条の二_金融商品取引法第二条第一項各号に掲げる有価証券に該当する» : Ref «第二十九条の保有を命ずる資産» → Bool
  /-- 第二項第四号・第五号: 貸付金その他の債権の債務者。 -/
  «第五条の二_債務者» : Ref «第二十九条の保有を命ずる資産» → Ref «民法».«人»
  /-- 第二項第四号・第五号: その者が国内に住所又は居所を有するか。 -/
  «第五条の二_国内に住所又は居所を有する» : Ref «民法».«人» → Bool
  /-- 第二項第五号: 当該債権が金銭消費貸借契約に係るものであるか。 -/
  «第五条の二_金銭消費貸借契約に係る» : Ref «第二十九条の保有を命ずる資産» → Bool
  /-- 第二項第五号: 当該契約が、元本の償還及び利息の支払を行う場所を国内とすることを定めているか。 -/
  «第五条の二_元本の償還及び利息の支払を行う場所を国内とすることを定めている» :
    Ref «第二十九条の保有を命ずる資産» → Bool
  /-- 第二項第五号: 当該契約が、国内の裁判所を管轄裁判所とすることを定めているか。 -/
  «第五条の二_国内の裁判所を管轄裁判所とすることを定めている» : Ref «第二十九条の保有を命ずる資産» → Bool
  /-- 第二項第六号: その有形固定資産が国内に所在するか。 -/
  «第五条の二_国内に所在する» : Ref «第二十九条の保有を命ずる資産» → Bool
  /-- 第二項第七号: 金融庁長官が当該資産を適当と認めるか（判断を要する事項）。 -/
  «第五条の二_金融庁長官が適当と認める» : Ref «第二十九条の保有を命ずる資産» → Bool
  /-- 第一項: 命令が、その期限を示しているか。 -/
  «第五条の二_期限を示した» : Ref «第二十九条の命令» → Bool
  /-- 第一項: 命令が、第二項に掲げる資産のうち当該命令が対象とするものの範囲を示しているか（示した範囲の資産は
  法第二十九条の国内において保有することを命ずる資産である。）。 -/
  «第五条の二_範囲を示した» : Ref «第二十九条の命令» → Bool
  /-- 第一項: 命令が示した、当該命令が対象とする資産の総額の上限（円）。示していなければ none。 -/
  «第五条の二_示した総額の上限» : Ref «第二十九条の命令» → Option Nat
attribute [provision "5_2/2", term "次に掲げるもの" en "which of the listed kinds the asset is"] «銀行法施行令».«第五条の二の事実».«第五条の二_資産の種類の別»
attribute [provision "5_2/2/5", term "金銭消費貸借契約に係る" en "relates to a monetary loan agreement"] «銀行法施行令».«第五条の二の事実».«第五条の二_金銭消費貸借契約に係る»
attribute [provision "5_2/2/5", term "元本の償還及び利息の支払を行う場所を国内とし" en "makes Japan the place of repayment of principal and payment of interest"] «銀行法施行令».«第五条の二の事実».«第五条の二_元本の償還及び利息の支払を行う場所を国内とすることを定めている»
attribute [provision "5_2/2/5", term "国内の裁判所を管轄裁判所とすることを定めている" en "provides that a court in Japan is the court of jurisdiction"] «銀行法施行令».«第五条の二の事実».«第五条の二_国内の裁判所を管轄裁判所とすることを定めている»
attribute [provision "5_2/2/4", term "国内に住所又は居所を有する" en "has a domicile or residence in Japan"] «銀行法施行令».«第五条の二の事実».«第五条の二_国内に住所又は居所を有する»
attribute [provision "5_2/2/6", term "国内に所在する" en "located in Japan"] «銀行法施行令».«第五条の二の事実».«第五条の二_国内に所在する»
attribute [provision "5_2/1", term "その期限" en "its time limit (whether stated)"] «銀行法施行令».«第五条の二の事実».«第五条の二_期限を示した»
attribute [provision "5_2/1", term "当該命令が対象とするものの範囲" en "the range of assets covered by the order (whether stated)"] «銀行法施行令».«第五条の二の事実».«第五条の二_範囲を示した»
attribute [provision "5_2/1", term "当該命令が対象とする資産の総額の上限" en "upper limit of the total amount of assets covered by the order"] «銀行法施行令».«第五条の二の事実».«第五条の二_示した総額の上限»
attribute [provision "5_2/2/2", term "金融庁長官が別に定める国内の金融機関に対する預金、貯金及び定期積金" en "deposits, savings and installment savings with domestic financial institutions separately specified by the Commissioner of the Financial Services Agency"] «銀行法施行令».«第五条の二の事実».«第五条の二_預入先»
attribute [provision "5_2/2/2", term "金融庁長官が別に定める国内の金融機関" en "is a domestic financial institution separately specified by the Commissioner of the Financial Services Agency"] «銀行法施行令».«第五条の二の事実».«第五条の二_金融庁長官が別に定める国内の金融機関である»
attribute [provision "5_2/2/3", term "金融商品取引法第二条第一項各号に掲げる有価証券" en "falls under the securities listed in the items of Art. 2(1) of the Financial Instruments and Exchange Act"] «銀行法施行令».«第五条の二の事実».«第五条の二_金融商品取引法第二条第一項各号に掲げる有価証券に該当する»
attribute [provision "5_2/2/4", term "国内に住所又は居所を有する者に対する貸付金その他の債権" en "the debtor of loans and other claims"] «銀行法施行令».«第五条の二の事実».«第五条の二_債務者»
attribute [provision "5_2/2/7", term "金融庁長官が適当と認める" en "the Commissioner of the Financial Services Agency finds appropriate"] «銀行法施行令».«第五条の二の事実».«第五条の二_金融庁長官が適当と認める»

/-! ## 第二項各号 -/

/-- 第二項第二号: 金融庁長官が別に定める国内の金融機関（告示。委任事項）。 -/
@[provision "5_2/2/2", term "金融庁長官が別に定める国内の金融機関"
    en "domestic financial institutions separately specified by the Commissioner of the Financial Services Agency (Art. 5-2)"
    status "delegated"]
def «第五条の二_金融庁長官が別に定める国内の金融機関» (w : «第五条の二の事実») («金融機関» : Ref «民法».«人») :
    Prop :=
  w.«第五条の二_金融庁長官が別に定める国内の金融機関である» «金融機関» = true

instance (w : «第五条の二の事実») (p : Ref «民法».«人») :
    Decidable («第五条の二_金融庁長官が別に定める国内の金融機関» w p) := by
  unfold «第五条の二_金融庁長官が別に定める国内の金融機関»; infer_instance

/-- 第二項第二号: 現金並びに金融庁長官が別に定める国内の金融機関に対する預金、貯金及び定期積金。 -/
@[provision "5_2/2/2", term "現金並びに金融庁長官が別に定める国内の金融機関に対する預金、貯金及び定期積金"
    en "cash, and deposits, savings and installment savings with domestic financial institutions separately specified by the Commissioner of the Financial Services Agency"]
def «第五条の二第二項第二号» (w : «第五条の二の事実») (a : Ref «第二十九条の保有を命ずる資産») : Prop :=
  match w.«第五条の二_資産の種類の別» a with
  | .«現金» => True
  | .«金融機関に対する預金貯金又は定期積金» =>
    «第五条の二_金融庁長官が別に定める国内の金融機関» w (w.«第五条の二_預入先» a)
  | _ => False

instance (w : «第五条の二の事実») (a : Ref «第二十九条の保有を命ずる資産») :
    Decidable («第五条の二第二項第二号» w a) := by
  unfold «第五条の二第二項第二号»; split <;> infer_instance

-- PLACEHOLDER 323AC0000000025:2/1 «第五条の二_金融商品取引法第二条第一項各号に掲げる有価証券»
/-- 金融商品取引法第二条第一項各号に掲げる有価証券（同法は未符号化。それまでは入力による。）。 -/
@[provision "5_2/2/3", term "金融商品取引法第二条第一項各号に掲げる有価証券"
    en "securities listed in the items of Art. 2(1) of the Financial Instruments and Exchange Act"
    status "external"]
def «第五条の二_金融商品取引法第二条第一項各号に掲げる有価証券» (w : «第五条の二の事実»)
    (a : Ref «第二十九条の保有を命ずる資産») : Prop :=
  w.«第五条の二_金融商品取引法第二条第一項各号に掲げる有価証券に該当する» a = true

instance (w : «第五条の二の事実») (a : Ref «第二十九条の保有を命ずる資産») :
    Decidable («第五条の二_金融商品取引法第二条第一項各号に掲げる有価証券» w a) := by
  unfold «第五条の二_金融商品取引法第二条第一項各号に掲げる有価証券»; infer_instance

/-- 第二項第四号: 国内に住所又は居所を有する者に対する貸付金その他の債権。 -/
@[provision "5_2/2/4", term "国内に住所又は居所を有する者に対する貸付金その他の債権"
    en "loans and other claims against persons having a domicile or residence in Japan"]
def «第五条の二第二項第四号» (w : «第五条の二の事実») (a : Ref «第二十九条の保有を命ずる資産») : Prop :=
  w.«第五条の二_資産の種類の別» a = .«貸付金その他の債権» ∧
  w.«第五条の二_国内に住所又は居所を有する» (w.«第五条の二_債務者» a) = true

instance (w : «第五条の二の事実») (a : Ref «第二十九条の保有を命ずる資産») :
    Decidable («第五条の二第二項第四号» w a) := by
  unfold «第五条の二第二項第四号»; infer_instance

/-- 第二項第五号: 元本の償還及び利息の支払を行う場所を国内とし、かつ、国内の裁判所を管轄裁判所とすることを
定めている金銭消費貸借契約に係るもの。 -/
@[provision "5_2/2/5", term "元本の償還及び利息の支払を行う場所を国内とし、かつ、国内の裁判所を管轄裁判所とすることを定めている金銭消費貸借契約に係る"
    en "relating to a monetary loan agreement that makes Japan the place of repayment of principal and payment of interest and provides that a court in Japan is the court of jurisdiction"]
def «第五条の二第二項第五号の契約» (w : «第五条の二の事実») (a : Ref «第二十九条の保有を命ずる資産») : Prop :=
  w.«第五条の二_金銭消費貸借契約に係る» a = true ∧
  w.«第五条の二_元本の償還及び利息の支払を行う場所を国内とすることを定めている» a = true ∧
  w.«第五条の二_国内の裁判所を管轄裁判所とすることを定めている» a = true

instance (w : «第五条の二の事実») (a : Ref «第二十九条の保有を命ずる資産») :
    Decidable («第五条の二第二項第五号の契約» w a) := by
  unfold «第五条の二第二項第五号の契約»; infer_instance

/-- 第二項第五号: 国内に住所及び居所を有しない者に対する貸付金その他の債権であつて、元本の償還及び利息の
支払を行う場所を国内とし、かつ、国内の裁判所を管轄裁判所とすることを定めている金銭消費貸借契約に係るもの。 -/
@[provision "5_2/2/5", term "国内に住所及び居所を有しない者に対する貸付金その他の債権であつて、元本の償還及び利息の支払を行う場所を国内とし、かつ、国内の裁判所を管轄裁判所とすることを定めている金銭消費貸借契約に係るもの"
    en "loans and other claims against persons having neither a domicile nor a residence in Japan that relate to a monetary loan agreement making Japan the place of payment and a court in Japan the court of jurisdiction"]
def «第五条の二第二項第五号» (w : «第五条の二の事実») (a : Ref «第二十九条の保有を命ずる資産») : Prop :=
  w.«第五条の二_資産の種類の別» a = .«貸付金その他の債権» ∧
  w.«第五条の二_国内に住所又は居所を有する» (w.«第五条の二_債務者» a) = false ∧
  «第五条の二第二項第五号の契約» w a

instance (w : «第五条の二の事実») (a : Ref «第二十九条の保有を命ずる資産») :
    Decidable («第五条の二第二項第五号» w a) := by
  unfold «第五条の二第二項第五号»; infer_instance

/-- 第二項第六号: 国内に所在する有形固定資産。 -/
@[provision "5_2/2/6", term "国内に所在する有形固定資産" en "tangible fixed assets located in Japan"]
def «第五条の二第二項第六号» (w : «第五条の二の事実») (a : Ref «第二十九条の保有を命ずる資産») : Prop :=
  w.«第五条の二_資産の種類の別» a = .«有形固定資産» ∧ w.«第五条の二_国内に所在する» a = true

instance (w : «第五条の二の事実») (a : Ref «第二十九条の保有を命ずる資産») :
    Decidable («第五条の二第二項第六号» w a) := by
  unfold «第五条の二第二項第六号»; infer_instance

/-! ## 第二項 -/

/-- 第二項: 法第二十九条に規定する銀行の資産のうち政令で定めるものは、次に掲げるもの（第一号から第七号
まで）とする。 -/
@[provision "5_2/2", term "法第二十九条に規定する銀行の資産のうち政令で定めるものは、次に掲げるものとする"
    en "the bank assets specified by Cabinet Order under Art. 29 of the Act are those listed below", defines «銀行法».«第二十九条_政令で定める資産»]
def «第五条の二第二項_政令で定める資産» (w : «第五条の二の事実») (a : Ref «第二十九条の保有を命ずる資産») : Prop :=
  w.«第五条の二_資産の種類の別» a = .«日本銀行に対する預け金» ∨
  «第五条の二第二項第二号» w a ∨
  (w.«第五条の二_資産の種類の別» a = .«有価証券» ∧
    «第五条の二_金融商品取引法第二条第一項各号に掲げる有価証券» w a) ∨
  «第五条の二第二項第四号» w a ∨
  «第五条の二第二項第五号» w a ∨
  «第五条の二第二項第六号» w a ∨
  (w.«第五条の二_資産の種類の別» a = .«その他の資産» ∧ w.«第五条の二_金融庁長官が適当と認める» a = true)

instance (w : «第五条の二の事実») (a : Ref «第二十九条の保有を命ずる資産») :
    Decidable («第五条の二第二項_政令で定める資産» w a) := by
  unfold «第五条の二第二項_政令で定める資産»; infer_instance

/-! ## 第一項 -/

/-- 第一項: 示した範囲が、次項に掲げる資産のうち当該命令が対象とするものの範囲である（範囲の資産があり、
そのいずれも次項に掲げる資産である。）。 -/
@[provision "5_2/1", term "次項に掲げる資産のうち当該命令が対象とするものの範囲"
    en "the range, among the assets listed in the next paragraph, of those covered by the order"]
def «第五条の二第一項_次項に掲げる資産のうちの範囲» (w : «第五条の二の事実») («命令» : Ref «第二十九条の命令») :
    Prop :=
  w.«第二十九条の国内において保有することを命ずる資産» «命令» ≠ [] ∧
  ∀ a ∈ w.«第二十九条の国内において保有することを命ずる資産» «命令», «第五条の二第二項_政令で定める資産» w a

instance (w : «第五条の二の事実») (o : Ref «第二十九条の命令») :
    Decidable («第五条の二第一項_次項に掲げる資産のうちの範囲» w o) := by
  unfold «第五条の二第一項_次項に掲げる資産のうちの範囲»; infer_instance

/-- 第一項: 命令が、次項に掲げる資産のうち当該命令が対象とするものの範囲又は当該命令が対象とする資産の総額の
上限を示している。 -/
@[provision "5_2/1", term "次項に掲げる資産のうち当該命令が対象とするものの範囲又は当該命令が対象とする資産の総額の上限"
    en "the range of assets covered by the order among those listed in the next paragraph, or the upper limit of the total amount of assets covered by the order"]
def «第五条の二第一項_範囲又は総額の上限を示している» (w : «第五条の二の事実») («命令» : Ref «第二十九条の命令») :
    Prop :=
  (w.«第五条の二_範囲を示した» «命令» = true ∧ «第五条の二第一項_次項に掲げる資産のうちの範囲» w «命令») ∨
  (w.«第五条の二_示した総額の上限» «命令»).isSome = true

instance (w : «第五条の二の事実») (o : Ref «第二十九条の命令») :
    Decidable («第五条の二第一項_範囲又は総額の上限を示している» w o) := by
  unfold «第五条の二第一項_範囲又は総額の上限を示している»; infer_instance

/-- 第一項: 法第二十九条に規定する銀行に対する命令は、その期限及び次項に掲げる資産のうち当該命令が対象と
するものの範囲又は当該命令が対象とする資産の総額の上限を示して行うものとする。命令がこれに適合するかを
判定する。 -/
@[provision "5_2/1", term "その期限及び次項に掲げる資産のうち当該命令が対象とするものの範囲又は当該命令が対象とする資産の総額の上限を示して行う" en "made stating its time limit and the range of assets covered among those listed in the next paragraph or the upper limit of their total amount", defines «銀行法».«第二十九条_政令で定めるところにより»]
def «第五条の二第一項_政令で定めるところによる命令» (w : «第五条の二の事実») («命令» : Ref «第二十九条の命令») :
    Prop :=
  w.«第五条の二_期限を示した» «命令» = true ∧
  «第五条の二第一項_範囲又は総額の上限を示している» w «命令»

instance (w : «第五条の二の事実») (o : Ref «第二十九条の命令») :
    Decidable («第五条の二第一項_政令で定めるところによる命令» w o) := by
  unfold «第五条の二第一項_政令で定めるところによる命令»; infer_instance

/-! ## 法第二十九条の適用 -/

/-- 第一項・第二項: 内閣総理大臣が、本条に定めるところにより、法第二十九条の命令をすることができる。相手方が
銀行であり、内閣総理大臣の判断（公益のため必要があると認める、その必要の限度において）があり、命令が第一項に
適合し、範囲を示すときはその資産がいずれも相手方の銀行の資産である（政令で定める資産であることは第一項の範囲
の判定による。総額の上限のみを示す命令は、第二項に掲げる資産一般を対象とする。）。 -/
@[provision "5_2/1", term "法第二十九条に規定する銀行に対する命令は、その期限及び次項に掲げる資産のうち当該命令が対象とするものの範囲又は当該命令が対象とする資産の総額の上限を示して行うものとする"
    en "an order to a bank under Art. 29 of the Act is to be made stating its time limit and the range of assets covered among those listed in the next paragraph or the upper limit of their total amount"]
def «第五条の二_法第二十九条の命令をすることができる» (w : «第五条の二の事実») («銀行» : Ref «民法».«人»)
    («命令» : Ref «第二十九条の命令») : Prop :=
  «銀行法».«銀行» w.«to銀行の事実» «銀行» ∧
  «第二十九条_公益のため必要があると認めるとき» w.«to第二十九条の命令の事実» «命令» ∧
  «第二十九条_その必要の限度において» w.«to第二十九条の命令の事実» «命令» ∧
  «第五条の二第一項_政令で定めるところによる命令» w «命令» ∧
  (w.«第五条の二_範囲を示した» «命令» = true →
    ∀ a ∈ w.«第二十九条の国内において保有することを命ずる資産» «命令», a ∈ w.«第二十九条_銀行の資産» «銀行»)

instance (w : «第五条の二の事実») (p : Ref «民法».«人») (o : Ref «第二十九条の命令») :
    Decidable («第五条の二_法第二十九条の命令をすることができる» w p o) := by
  unfold «第五条の二_法第二十九条の命令をすることができる»; infer_instance

end «銀行法施行令»
