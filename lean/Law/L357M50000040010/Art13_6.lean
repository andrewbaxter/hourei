import Horei
import Law.L129AC0000000089.Persons
import Law.L132AC0000000048.Offices
import Law.L323AC0000000120.Organs
import Law.L356AC0000000059.Art2
import Law.L416AC0000000075.Bankruptcy
import Law.L356AC0000000059.Art21

/-! # 銀行法施行規則 第十三条の六（投資信託委託会社等への店舗貸しによる受益証券等の取扱い）

銀行は、投資信託委託会社又は資産運用会社が当該銀行の営業所の一部を使用して受益証券等を取り扱う場合には、
預金等を取り扱う場所と受益証券等を取り扱う場所とを明確に区分するとともに、顧客の誤解を招くおそれのある掲示を
行わない等の適切な措置を講じなければならない。

* 銀行であるかは法第二条の `«銀行»` で判断する。
* 投資信託委託会社（投資信託及び投資法人に関する法律第二条第十一項）と資産運用会社（同条第二十一項。本条で
  「以下同じ」と定義する。）は同法が未符号化であり、一つの入力を読む PLACEHOLDER とする（第一条の三の
  投資信託委託会社は同条の指図の事実を受け取るので用いない。）。
* 受益証券等（同法に規定する投資信託若しくは外国投資信託の受益証券、投資証券、新投資口予約権証券、投資法人
  債券又は外国投資証券）は、その種類の列挙とし、使用する者が取り扱う受益証券等を挙げて問う（種類の区別は
  同法の定義による入力）。
* 期限の定めがないので継続的な義務（`.continuing`）とする。「明確に区分する」「顧客の誤解を招くおそれ」
  「適切な措置」は判断を要する事項（`status "open"`）とする。

関係による符号化（`Horei.Relation`）:

* 銀行と、その営業所の一部を使用する者（投資信託委託会社又は資産運用会社）はともに人（`Ref «民法».«人»`）
  であり、営業所は `«商法».«営業所»` の実体である。「当該銀行の営業所」は銀行が置く営業所
  （`«商法».«営業所の事実».«置く営業所»`）のうちにあることで判断する。旧符号化の店舗貸しの記録（営業所を
  使用させる者の `«主体»` と使用する者の地位を含む。）は、これらの人と営業所についての事実に代わる。
* 投資信託委託会社・資産運用会社であるかは使用する者についての事実（同法上の地位の記録を置かず、
  人についての真偽の事実とする。）、取り扱う受益証券等はその者がその営業所の一部を使用して取り扱うもの
  （営業所と使用する者の関係）、講じている措置は銀行がその営業所とその使用する者について講じるもの
  （`actor "銀行"`）とする。
* 義務は銀行が負い、特定の者に対して負うものではない（`owedTo := .none`）。旧符号化は期限のみ
  （`Option Deadline`）を返していたが、義務者を示す `Option (Duty …)` とする。
-/

open Horei «銀行法»

namespace «銀行法施行規則»

instrument "357M50000040010" "357M50000040010_20260930_508M60000002086" "府省令" "銀行法施行規則"

/-! ## 事実 -/

/-- 「受益証券等」とは、投資信託及び投資法人に関する法律に規定する投資信託若しくは外国投資信託の受益証券、
投資証券、新投資口予約権証券、投資法人債券又は外国投資証券をいう（この条において。種類の区別は同法の定義による
入力）。 -/
@[provision "13_6/1", term "同法に規定する投資信託若しくは外国投資信託の受益証券、投資証券、新投資口予約権証券、投資法人債券又は外国投資証券（以下この条において「受益証券等」という" en "beneficiary certificates of investment trusts or foreign investment trusts, investment securities, investment unit subscription rights certificates, investment corporation bonds or foreign investment securities as provided in that Act (\"beneficiary certificates, etc.\")"]
inductive «第十三条の六_受益証券等» where
  /-- 投資信託の受益証券。 -/
  | «投資信託の受益証券»
  /-- 外国投資信託の受益証券。 -/
  | «外国投資信託の受益証券»
  /-- 投資証券。 -/
  | «投資証券»
  /-- 新投資口予約権証券。 -/
  | «新投資口予約権証券»
  /-- 投資法人債券。 -/
  | «投資法人債券»
  /-- 外国投資証券。 -/
  | «外国投資証券»
  deriving Repr, DecidableEq
attribute [provision "13_6/1", term "同法に規定する投資信託" "の受益証券" en "beneficiary certificates of investment trusts prescribed in that Act"] «銀行法施行規則».«第十三条の六_受益証券等».«投資信託の受益証券»
attribute [provision "13_6/1", term "外国投資信託の受益証券" en "beneficiary certificates of foreign investment trusts"] «銀行法施行規則».«第十三条の六_受益証券等».«外国投資信託の受益証券»
attribute [provision "13_6/1", term "投資証券" context "の受益証券、投資証券、新投資口" en "investment securities"] «銀行法施行規則».«第十三条の六_受益証券等».«投資証券»
attribute [provision "13_6/1", term "新投資口予約権証券" en "investment unit subscription rights certificates"] «銀行法施行規則».«第十三条の六_受益証券等».«新投資口予約権証券»
attribute [provision "13_6/1", term "投資法人債券" en "investment corporation bonds"] «銀行法施行規則».«第十三条の六_受益証券等».«投資法人債券»
attribute [provision "13_6/1", term "外国投資証券" en "foreign investment securities"] «銀行法施行規則».«第十三条の六_受益証券等».«外国投資証券»

/-- 第十三条の六の判断に必要な、銀行の営業所の一部を他の者が使用して有価証券を取り扱う場合（店舗貸し）の事実。
銀行であるかは法第二条の事実で、銀行の営業所であるかは銀行が置く営業所で判断する。 -/
@[provision "13_6/1", situation]
structure «第十三条の六の事実» extends «銀行の事実», «破産法».«破産法第五条第一項の営業所の事実», «銀行法».«第二十一条第一項の営業所の事実» where
  /-- その者が投資信託及び投資法人に関する法律第二条第十一項に規定する投資信託委託会社であるか（同法が
  符号化されるまでの入力）。 -/
  «同法第二条第十一項に規定する投資信託委託会社である» : Ref «民法».«人» → Bool
  /-- その者が投資信託及び投資法人に関する法律第二条第二十一項に規定する資産運用会社であるか（同法が
  符号化されるまでの入力）。 -/
  «同法第二条第二十一項に規定する資産運用会社である» : Ref «民法».«人» → Bool
  /-- その者がその営業所の一部を使用して取り扱う受益証券等の種類（すべてを挙げる。取り扱わなければ空。）。 -/
  «第十三条の六_営業所の一部を使用して取り扱う受益証券等» :
    («営業所» : Ref «商法».«営業所») → («使用する者» : Ref «民法».«人») → List «第十三条の六_受益証券等»
  /-- その営業所について、銀行が預金等を取り扱う場所と、使用する者が受益証券等を取り扱う場所とを明確に区分
  しているか（判断を要する。）。 -/
  «第十三条の六_取り扱う場所を明確に区分している» :
    («営業所» : Ref «商法».«営業所») → («使用する者» : Ref «民法».«人») → Bool
  /-- その営業所について、顧客の誤解を招くおそれのある掲示を行つていないか（判断を要する。）。 -/
  «第十三条の六_顧客の誤解を招くおそれのある掲示を行つていない» :
    («営業所» : Ref «商法».«営業所») → («使用する者» : Ref «民法».«人») → Bool
  /-- その営業所について、顧客の誤解を招くおそれのある掲示を行わないことを一例とする適切な措置を講じているか
  （判断を要する。）。 -/
  «第十三条の六_掲示を行わない等の適切な措置を講じている» :
    («営業所» : Ref «商法».«営業所») → («使用する者» : Ref «民法».«人») → Bool
attribute [provision "13_6/1", term "投資信託委託会社" context "銀行は、投資信託委託会社" en "investment trust management company"] «銀行法施行規則».«第十三条の六の事実».«同法第二条第十一項に規定する投資信託委託会社である»
attribute [provision "13_6/1", term "資産運用会社（投資信託及び投資法人に関する法律第二条第二十一項に規定する資産運用会社をいう。以下同じ" en "asset management company (as provided in Article 2(21) of the Investment Trust Act)"] «銀行法施行規則».«第十三条の六の事実».«同法第二条第二十一項に規定する資産運用会社である»
attribute [provision "13_6/1", term "当該銀行の営業所の一部を使用して同法に規定する投資信託若しくは外国投資信託の受益証券、投資証券、新投資口予約権証券、投資法人債券又は外国投資証券（以下この条において「受益証券等」という。）を取り扱う" en "handles beneficiary certificates, etc. using part of the bank's business office"] «銀行法施行規則».«第十三条の六の事実».«第十三条の六_営業所の一部を使用して取り扱う受益証券等»
attribute [provision "13_6/1", term "銀行が預金等を取り扱う場所と投資信託委託会社又は資産運用会社が受益証券等を取り扱う場所とを明確に区分" actor "銀行" en "clearly separates the place where the bank handles deposits, etc. from the place where the investment trust management company or asset management company handles beneficiary certificates, etc."] «銀行法施行規則».«第十三条の六の事実».«第十三条の六_取り扱う場所を明確に区分している»
attribute [provision "13_6/1", term "顧客の誤解を招くおそれのある掲示を行わない" actor "銀行" en "does not post notices likely to mislead customers"] «銀行法施行規則».«第十三条の六の事実».«第十三条の六_顧客の誤解を招くおそれのある掲示を行つていない»
attribute [provision "13_6/1", term "顧客の誤解を招くおそれのある掲示を行わない等の適切な措置" actor "銀行" en "appropriate measures such as not posting notices likely to mislead customers"] «銀行法施行規則».«第十三条の六の事実».«第十三条の六_掲示を行わない等の適切な措置を講じている»

/-! ## 投資信託及び投資法人に関する法律の定義（PLACEHOLDER） -/

-- PLACEHOLDER 326AC0100000198:2/11 «投資信託及び投資法人に関する法律第二条第十一項の投資信託委託会社»
/-- 投資信託委託会社（投資信託及び投資法人に関する法律第二条第十一項）。同法が符号化されるまでは入力とする。 -/
@[provision "13_6/1", term "投資信託委託会社" context "銀行は、投資信託委託会社"
    en "investment trust management company" status "external"]
def «投資信託及び投資法人に関する法律第二条第十一項の投資信託委託会社»
    (w : «第十三条の六の事実») (p : Ref «民法».«人») : Prop :=
  w.«同法第二条第十一項に規定する投資信託委託会社である» p = true

instance (w : «第十三条の六の事実») (p : Ref «民法».«人») :
    Decidable («投資信託及び投資法人に関する法律第二条第十一項の投資信託委託会社» w p) := by
  unfold «投資信託及び投資法人に関する法律第二条第十一項の投資信託委託会社»; infer_instance

-- PLACEHOLDER 326AC0100000198:2/21 «資産運用会社»
/-- 「資産運用会社」とは、投資信託及び投資法人に関する法律第二条第二十一項に規定する資産運用会社をいう（以下
同じ。）。同法が符号化されるまでは入力とする。 -/
@[provision "13_6/1", term "資産運用会社（投資信託及び投資法人に関する法律第二条第二十一項に規定する資産運用会社をいう。以下同じ"
    en "asset management company (as provided in Article 2(21) of the Investment Trust Act)" status "external"]
def «資産運用会社» (w : «第十三条の六の事実») (p : Ref «民法».«人») : Prop :=
  w.«同法第二条第二十一項に規定する資産運用会社である» p = true

instance (w : «第十三条の六の事実») (p : Ref «民法».«人») : Decidable («資産運用会社» w p) := by
  unfold «資産運用会社»; infer_instance

/-! ## 第一項 -/

/-- 第一項: 投資信託委託会社又は資産運用会社。 -/
@[provision "13_6/1", term "投資信託委託会社又は資産運用会社（投資信託及び投資法人に関する法律第二条第二十一項に規定する資産運用会社をいう。以下同じ。）"
    en "investment trust management company or asset management company"]
def «第十三条の六_投資信託委託会社又は資産運用会社» (w : «第十三条の六の事実») (p : Ref «民法».«人») : Prop :=
  «投資信託及び投資法人に関する法律第二条第十一項の投資信託委託会社» w p ∨ «資産運用会社» w p

instance (w : «第十三条の六の事実») (p : Ref «民法».«人») :
    Decidable («第十三条の六_投資信託委託会社又は資産運用会社» w p) := by
  unfold «第十三条の六_投資信託委託会社又は資産運用会社»; infer_instance

/-- 第一項: 投資信託委託会社又は資産運用会社が当該銀行の営業所の一部を使用して受益証券等を取り扱う場合
（その営業所が当該銀行の置く営業所であり、使用する者が投資信託委託会社又は資産運用会社であり、その営業所の
一部を使用して受益証券等を取り扱う。）。 -/
@[provision "13_6/1", term "投資信託委託会社又は資産運用会社（投資信託及び投資法人に関する法律第二条第二十一項に規定する資産運用会社をいう。以下同じ。）が当該銀行の営業所の一部を使用して同法に規定する投資信託若しくは外国投資信託の受益証券、投資証券、新投資口予約権証券、投資法人債券又は外国投資証券（以下この条において「受益証券等」という。）を取り扱う場合"
    en "where an investment trust management company or asset management company handles beneficiary certificates, etc. using part of the bank's business office"]
def «第十三条の六_営業所の一部を使用して受益証券等を取り扱う場合» (w : «第十三条の六の事実»)
    («銀行» : Ref «民法».«人») («営業所» : Ref «商法».«営業所»)
    («投資信託委託会社又は資産運用会社» : Ref «民法».«人») : Prop :=
  «営業所» ∈ w.«置く営業所» «銀行» ∧
    «第十三条の六_投資信託委託会社又は資産運用会社» w «投資信託委託会社又は資産運用会社» ∧
    w.«第十三条の六_営業所の一部を使用して取り扱う受益証券等» «営業所» «投資信託委託会社又は資産運用会社» ≠ []

instance (w : «第十三条の六の事実») (b : Ref «民法».«人») (o : Ref «商法».«営業所»)
    (u : Ref «民法».«人») :
    Decidable («第十三条の六_営業所の一部を使用して受益証券等を取り扱う場合» w b o u) := by
  unfold «第十三条の六_営業所の一部を使用して受益証券等を取り扱う場合»; infer_instance

/-- 第一項: 銀行が預金等を取り扱う場所と投資信託委託会社又は資産運用会社が受益証券等を取り扱う場所とを明確に区分
するとともに、顧客の誤解を招くおそれのある掲示を行わない等の適切な措置（判断を要する。）を講じている（その営業所と
その使用する者について）。 -/
@[provision "13_6/1", term "銀行が預金等を取り扱う場所と投資信託委託会社又は資産運用会社が受益証券等を取り扱う場所とを明確に区分するとともに、顧客の誤解を招くおそれのある掲示を行わない等の適切な措置を講じ"
    en "takes appropriate measures such as clearly separating the place where the bank handles deposits from the place where beneficiary certificates, etc. are handled and not posting notices likely to mislead customers" status "open"]
def «第十三条の六_適切な措置を講じている» (w : «第十三条の六の事実») («営業所» : Ref «商法».«営業所»)
    («投資信託委託会社又は資産運用会社» : Ref «民法».«人») : Prop :=
  w.«第十三条の六_取り扱う場所を明確に区分している» «営業所» «投資信託委託会社又は資産運用会社» = true ∧
    w.«第十三条の六_顧客の誤解を招くおそれのある掲示を行つていない» «営業所» «投資信託委託会社又は資産運用会社» = true ∧
    w.«第十三条の六_掲示を行わない等の適切な措置を講じている» «営業所» «投資信託委託会社又は資産運用会社» = true

instance (w : «第十三条の六の事実») (o : Ref «商法».«営業所») (u : Ref «民法».«人») :
    Decidable («第十三条の六_適切な措置を講じている» w o u) := by
  unfold «第十三条の六_適切な措置を講じている»; infer_instance

/-- 第一項: 銀行は、投資信託委託会社又は資産運用会社が当該銀行の営業所の一部を使用して受益証券等を取り扱う場合
には、適切な措置を講じなければならない（期限の定めがないので継続的な義務。銀行が負い、特定の者に対して負うもの
ではない。）。 -/
@[provision "13_6/1", term "銀行は、投資信託委託会社又は資産運用会社（投資信託及び投資法人に関する法律第二条第二十一項に規定する資産運用会社をいう。以下同じ。）が当該銀行の営業所の一部を使用して同法に規定する投資信託若しくは外国投資信託の受益証券、投資証券、新投資口予約権証券、投資法人債券又は外国投資証券（以下この条において「受益証券等」という。）を取り扱う場合には、銀行が預金等を取り扱う場所と投資信託委託会社又は資産運用会社が受益証券等を取り扱う場所とを明確に区分するとともに、顧客の誤解を招くおそれのある掲示を行わない等の適切な措置を講じなければならない"
    en "where an investment trust management company or asset management company handles beneficiary certificates, etc. using part of a bank's business office, the bank must take appropriate measures such as clearly separating the places and not posting misleading notices"]
def «第十三条の六の措置義務» (w : «第十三条の六の事実») («銀行» : Ref «民法».«人»)
    («営業所» : Ref «商法».«営業所») («投資信託委託会社又は資産運用会社» : Ref «民法».«人») :
    Option (Duty «民法».«人» «国家行政組織法».«行政機関») :=
  if «銀行法».«銀行» w.«to銀行の事実» «銀行» ∧
      «第十三条の六_営業所の一部を使用して受益証券等を取り扱う場合» w «銀行» «営業所»
        «投資信託委託会社又は資産運用会社» then
    some { obligor := .person «銀行», owedTo := .none, deadline := .continuing }
  else none

/-- 第一項の措置義務を満たす。 -/
@[provision "13_6/1"]
def «第十三条の六の措置義務を満たす» (w : «第十三条の六の事実») («銀行» : Ref «民法».«人»)
    («営業所» : Ref «商法».«営業所») («投資信託委託会社又は資産運用会社» : Ref «民法».«人») : Prop :=
  ∀ _d ∈ («第十三条の六の措置義務» w «銀行» «営業所» «投資信託委託会社又は資産運用会社»).toList,
    «第十三条の六_適切な措置を講じている» w «営業所» «投資信託委託会社又は資産運用会社»

instance (w : «第十三条の六の事実») (b : Ref «民法».«人») (o : Ref «商法».«営業所»)
    (u : Ref «民法».«人») : Decidable («第十三条の六の措置義務を満たす» w b o u) := by
  unfold «第十三条の六の措置義務を満たす»; infer_instance

end «銀行法施行規則»
