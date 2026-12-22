import Horei
import Law.L356AC0000000059.Art2
import Law.L357CO0000000040.Art4
import Law.L356AC0000000059.Art21

/-! # 銀行法施行規則 第十三条の十（受信者連結基準法人等）

銀行法施行令第四条第二項第一号括弧書の「連結してその計算書類その他の書類を作成するものとされる法人等として
内閣府令で定めるもの」（受信者連結基準法人等）を定める。同令の `«銀行法施行令».«受信者連結基準法人等»` は
人についての委任事項の事実を読む定義であり、本条の `«第十三条の十の受信者連結基準法人等»` がそれに答える
（`defines`）。その事実が本条に適合することを `«第十三条の十の受信者連結基準法人等の入力が本条に適合する»` が
この状況の人の各人について表す。

読み方（関係による符号化。`Horei.Relation`）:

* 法人等は人（`Ref «民法».«人»`）であり、法人等であることは同令第四条の `«第四条の法人等»`（会社、組合その他
  これらに準ずる事業体）、銀行であることは法第二条の `«銀行»` による。本条の事実は、同令第四条の状況
  `«受信合算対象者の判断の事実»` と法第二十一条の状況 `«第二十一条の事実»` を合わせた状況
  `«第十三条の十の事実»` に、その人の事実として置く（旧符号化は一の法人等の記録に第二条の主体と法第二十一条の
  事実の記録を持たせていた。）。
* 第一号の連結財務諸表提出会社（連結財務諸表の用語、様式及び作成方法に関する規則（連結財務諸表規則）第二条
  第一号。本規則第一条の五第一項が引用する。）は未符号化の外部の定義とし、その人の事実を読む（PLACEHOLDER）。
* 第二号の「法第二十一条第二項前段の規定により書類を作成しなければならない銀行」は、同項前段の作成義務が生じる
  銀行、すなわち子会社等を有する銀行（第二条の `«銀行»` と `«第二十一条第二項_子会社等を
  有する銀行»`）とする（旧符号化は法第二十一条の事実の記録の銀行と当該法人等の番号の一致と、一の事業年度の
  作成義務の有無で判断していた。作成義務は説明書類ごとに定まるが、生じるかはその銀行が子会社等を有するかに
  よる。）。「当該規定に類する他の法令の規定」及び第三号の外国の法令の規定により連結して作成するものと
  されるかは、それぞれその人についての入力とする。 -/

open Horei «銀行法»

namespace «銀行法施行規則»

instrument "357M50000040010" "357M50000040010_20260930_508M60000002086" "府省令" "銀行法施行規則"

/-! ## 事実 -/

/-- 第十三条の十: 法人等が受信者連結基準法人等に当たるかを判断する事実（令第四条の受信合算対象者の判断の事実と
法第二十一条の事実に加えて問うもの）。 -/
@[provision "13_10/1", situation]
structure «第十三条の十の事実» extends «銀行法施行令».«受信合算対象者の判断の事実», «銀行法».«第二十一条の事実» where
  /-- 第一号: その者が連結財務諸表規則第二条第一号に規定する連結財務諸表提出会社であるか（同規則は未符号化）。 -/
  «連結財務諸表規則第二条第一号の連結財務諸表提出会社である» : Ref «民法».«人» → Bool
  /-- 第二号: その者が法第二十一条第二項前段の規定に類する他の法令の規定により連結してその計算書類その他の書類を
  作成するものとされる者であるか。 -/
  «法第二十一条第二項前段に類する他の法令の規定により連結して書類を作成するものとされる» : Ref «民法».«人» → Bool
  /-- 第三号: その者が連結財務諸表規則又は前号の法令の規定に相当する外国の法令の規定により連結してその計算書類
  その他の書類を作成するものとされる者であるか。 -/
  «外国の法令の規定により連結して書類を作成するものとされる» : Ref «民法».«人» → Bool
attribute [provision "13_10/1/1", term "連結財務諸表提出会社" en "company submitting consolidated financial statements"] «銀行法施行規則».«第十三条の十の事実».«連結財務諸表規則第二条第一号の連結財務諸表提出会社である»
attribute [provision "13_10/1/2", term "当該規定に類する他の法令の規定により連結してその計算書類その他の書類を作成するものとされる" en "is required to prepare its financial statements and other documents on a consolidated basis under provisions of other laws similar to the first sentence of Article 21(2) of the Act"] «銀行法施行規則».«第十三条の十の事実».«法第二十一条第二項前段に類する他の法令の規定により連結して書類を作成するものとされる»
attribute [provision "13_10/1/3", term "連結財務諸表規則又は前号の法令の規定に相当する外国の法令の規定により連結してその計算書類その他の書類を作成するものとされる" en "is required to prepare financial statements and other documents on a consolidated basis under provisions of foreign laws equivalent to the Consolidated Financial Statements Regulation or the laws in the preceding item"] «銀行法施行規則».«第十三条の十の事実».«外国の法令の規定により連結して書類を作成するものとされる»

/-! ## 参照される未符号化の規定 -/

-- PLACEHOLDER 351M50000040028:2/1 «第十三条の十の連結財務諸表提出会社»
/-- 第一号: 連結財務諸表提出会社（連結財務諸表規則第二条第一号）。同規則が符号化されるまでは入力とする。 -/
@[provision "13_10/1/1", term "連結財務諸表提出会社" en "company submitting consolidated financial statements"
    status "external"]
def «第十三条の十の連結財務諸表提出会社» (w : «第十三条の十の事実») («法人等» : Ref «民法».«人») : Prop :=
  w.«連結財務諸表規則第二条第一号の連結財務諸表提出会社である» «法人等» = true

instance (w : «第十三条の十の事実») (p : Ref «民法».«人») :
    Decidable («第十三条の十の連結財務諸表提出会社» w p) := by
  unfold «第十三条の十の連結財務諸表提出会社»; infer_instance

/-- 第二号: 法第二十一条第二項前段の規定により書類を作成しなければならない銀行（銀行であつて子会社等を有し、
同項前段の連結して記載した説明書類の作成義務を負うもの）。 -/
@[provision "13_10/1/2", term "法第二十一条第二項前段の規定により書類を作成しなければならない銀行" en "bank required to prepare documents under the first sentence of Article 21(2) of the Act"]
def «第十三条の十の法第二十一条第二項前段の規定により書類を作成しなければならない»
    (w : «第十三条の十の事実») («銀行» : Ref «民法».«人») : Prop :=
  «銀行法».«銀行» w.«to第二十一条の事実».«to銀行の事実» «銀行» ∧
    «第二十一条第二項_子会社等を有する銀行» w.«to第二十一条の事実» «銀行»

instance (w : «第十三条の十の事実») (p : Ref «民法».«人») :
    Decidable («第十三条の十の法第二十一条第二項前段の規定により書類を作成しなければならない» w p) := by
  unfold «第十三条の十の法第二十一条第二項前段の規定により書類を作成しなければならない»; infer_instance

/-! ## 第一項 -/

/-- 第一項第二号: 法第二十一条第二項前段の規定により書類を作成しなければならない銀行その他当該規定に類する他の
法令の規定により連結してその計算書類その他の書類を作成するものとされる者（前号に掲げる者を除く。）。 -/
@[provision "13_10/1/2", term "法第二十一条第二項前段の規定により書類を作成しなければならない銀行その他当該規定に類する他の法令の規定により連結してその計算書類その他の書類を作成するものとされる者（前号に掲げる者を除く。）" en "a bank required to prepare documents under the first sentence of Article 21(2) of the Act, or any other person required to prepare its financial statements and other documents on a consolidated basis under provisions of other laws similar to that provision (excluding persons listed in the preceding item)"]
def «第十三条の十第一項第二号該当» (w : «第十三条の十の事実») («法人等» : Ref «民法».«人») : Prop :=
  («第十三条の十の法第二十一条第二項前段の規定により書類を作成しなければならない» w «法人等» ∨
    w.«法第二十一条第二項前段に類する他の法令の規定により連結して書類を作成するものとされる» «法人等» = true) ∧
  ¬ «第十三条の十の連結財務諸表提出会社» w «法人等»

instance (w : «第十三条の十の事実») (p : Ref «民法».«人») : Decidable («第十三条の十第一項第二号該当» w p) := by
  unfold «第十三条の十第一項第二号該当»; infer_instance

/-- 第一項第三号: 連結財務諸表規則又は前号の法令の規定に相当する外国の法令の規定により連結してその計算書類その他
の書類を作成するものとされる者（前二号に掲げる者を除く。）。 -/
@[provision "13_10/1/3", term "連結財務諸表規則又は前号の法令の規定に相当する外国の法令の規定により連結してその計算書類その他の書類を作成するものとされる者（前二号に掲げる者を除く。）" en "a person required to prepare its financial statements and other documents on a consolidated basis under provisions of foreign laws equivalent to the Consolidated Financial Statements Regulation or the laws in the preceding item (excluding persons listed in the preceding two items)"]
def «第十三条の十第一項第三号該当» (w : «第十三条の十の事実») («法人等» : Ref «民法».«人») : Prop :=
  w.«外国の法令の規定により連結して書類を作成するものとされる» «法人等» = true ∧
  ¬ «第十三条の十の連結財務諸表提出会社» w «法人等» ∧ ¬ «第十三条の十第一項第二号該当» w «法人等»

instance (w : «第十三条の十の事実») (p : Ref «民法».«人») : Decidable («第十三条の十第一項第三号該当» w p) := by
  unfold «第十三条の十第一項第三号該当»; infer_instance

/-- 第一項: 令第四条第二項第一号括弧書に規定する連結してその計算書類その他の書類を作成するものとされる法人等として
内閣府令で定めるもの（受信者連結基準法人等）は、次の各号のいずれかに該当する法人等とする。 -/
@[provision "13_10/1", term "連結してその計算書類その他の書類を作成するものとされる法人等として内閣府令で定めるもの" en "credit-recipient consolidation-basis entity specified by Cabinet Office Ordinance", defines «銀行法施行令».«受信者連結基準法人等»]
def «第十三条の十の受信者連結基準法人等» (w : «第十三条の十の事実») («法人等» : Ref «民法».«人») : Prop :=
  «銀行法施行令».«第四条の法人等» w.«to受信合算対象者の判断の事実» «法人等» ∧
  («第十三条の十の連結財務諸表提出会社» w «法人等» ∨ «第十三条の十第一項第二号該当» w «法人等» ∨
    «第十三条の十第一項第三号該当» w «法人等»)

instance (w : «第十三条の十の事実») (p : Ref «民法».«人») :
    Decidable («第十三条の十の受信者連結基準法人等» w p) := by
  unfold «第十三条の十の受信者連結基準法人等»; infer_instance

/-- 第一項: 令第四条の「受信者連結基準法人等として内閣府令で定める法人等」の事実が、この状況の人の各人について
本条に適合する（本条に該当する法人等はその事実が真であり、該当しない者は偽である。）。 -/
@[provision "13_10/1", term "令第四条第二項第一号括弧書に規定する連結してその計算書類その他の書類を作成するものとされる法人等として内閣府令で定めるものは、次の各号のいずれかに該当する法人等とする" en "the entities specified by Cabinet Office Ordinance as entities required to prepare their financial statements and other documents on a consolidated basis, as prescribed in the parenthetical of Article 4(2)(i) of the Order, are entities falling under any of the following items"]
def «第十三条の十の受信者連結基準法人等の入力が本条に適合する» (w : «第十三条の十の事実») : Prop :=
  ∀ p ∈ w.«この状況の人»,
    («銀行法施行令».«受信者連結基準法人等» w.«to受信合算対象者の判断の事実» p ↔
      «第十三条の十の受信者連結基準法人等» w p)

instance (w : «第十三条の十の事実») :
    Decidable («第十三条の十の受信者連結基準法人等の入力が本条に適合する» w) := by
  unfold «第十三条の十の受信者連結基準法人等の入力が本条に適合する»; infer_instance

end «銀行法施行規則»
