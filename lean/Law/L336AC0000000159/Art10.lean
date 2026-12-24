import Horei
import Law.L129AC0000000089.Art141
import Law.L336AC0000000159.Art2
import Law.L336AC0000000159.Art3
import Law.L336AC0000000159.Art4
import Law.L336AC0000000159.Art9

/-!
# 割賦販売法 第十条（勧告） — 標準より著しく不利な条件による割賦販売に対する勧告

* 割賦販売業者が行つている割賦販売（第九条の `«標準条件の対象となる割賦販売»`）の一の契約から、第一回の
  賦払金の額（第四条の `«賦払金»` の最初のもの）の割賦販売価格（第三条の `«割賦販売価格»`）に対する割合と、
  代金の支払の期間（契約締結日から最後の支払の時期まで）を求め、当該指定商品について第九条の規定により
  告示したものと比べる。割合が告示した割合より低いか、最後の支払の時期が契約締結日から告示した月数の期間
  （初日不算入）の末日より後であることを前提に、「著しく」低い・長いか、健全な発達に著しい支障が生じ又は
  生ずるおそれがあると認めるかは主務大臣の判断（入力、`status "open"`）。
* 勧告は主務大臣の裁量（「できる」）であり、勧告をすることができる場合の述語とする。第二項（告示に
  よる勧告）も同じ場合に告示の方法によることができることの述語とする。
* 第八条（適用除外）: 勧告は業者が行つている割賦販売の契約の条件についてするので、その契約が
  第八条の適用除外に当たるときはできない。これは前条の `«標準条件の対象となる割賦販売»` が
  `¬ «第八条の適用除外»` で限定する（本条では重ねて問わない。）。

関係による符号化（`Horei.Relation`）:

* 割賦販売の契約は第二条の取引（`Ref «取引»`）であり、規定は割賦販売業者（人）と取引を受け取る。割賦販売業者で
  あるかは第三条の `«割賦販売業者»`、取引の販売業者等がその者であるかは第二条の `«販売業者等»` で判断する。
  取引の目的である指定商品は第十一条の `«取引の指定商品»`（実体 `«第十一条».«指定商品の種類»`）、告示した割合と
  期間はその指定商品についての第九条の事実による。参照符号化の `«勧告の事実»`（業、契約の内容、告示の記録と
  判断の真偽値）は、状況 `«第十条の事実»`（第九条・第十一条・第三条・第四条の状況を拡張する。）になつた。
* 割合・期間が著しいと認めるかは取引についての事実、健全な発達に著しい支障が生じ又は生ずるおそれがあると認める
  かは割賦販売業者と指定商品の間の事実（その業者がその商品の割賦販売を行つているため）とする（いずれも主務大臣の
  判断で `actor`）。
* 割合の比較は有理数の `<` による（告示した割合は第九条の有理数の事実）。判定は簡約に時間を要するので、テストは
  `decide +kernel` による（参照符号化と同じ。）。
-/

open Horei

namespace «割賦販売法»

instrument "336AC0000000159" "336AC0000000159_20250601_504AC0000000068" "法律" "割賦販売法"

namespace «第十条»

/-- 第十条の判断に必要な、割賦販売業者、その割賦販売の契約（取引）と指定商品に関する事実。 -/
@[provision "10/1", situation]
structure «第十条の事実» extends «第九条».«第九条の事実», «第十一条».«第十一条の事実», «割賦販売業者の事実»,
    «割賦販売の価格の事実», «割賦販売の契約の内容の事実» where
  /-- その取引の第一回の賦払金の割合が告示した割合より著しく低いと認めるか（判断を要する。）。 -/
  «第十条_割合が著しく低い» : Ref «取引» → Bool
  /-- その取引の代金の支払の期間が告示した期間より著しく長いと認めるか（判断を要する。）。 -/
  «第十条_期間が著しく長い» : Ref «取引» → Bool
  /-- その割賦販売業者がそのような割賦販売を行つているため、その指定商品の割賦販売の健全な発達に著しい支障が
  生じ、又は生ずるおそれがあると認めるか（判断を要する。）。 -/
  «第十条_健全な発達に著しい支障が生じ又は生ずるおそれがあると認める» :
    («割賦販売業者» : Ref «民法».«人») → («指定商品» : Ref «第十一条».«指定商品の種類») → Bool
attribute [provision "10/1", term "告示した割合より著しく低い" actor "主務大臣" en "has a ratio of the first installment payment significantly lower than the publicly notified ratio"] «割賦販売法».«第十条».«第十条の事実».«第十条_割合が著しく低い»
attribute [provision "10/1", term "告示した期間より著しく長い" actor "主務大臣" en "has a payment period significantly longer than the publicly notified period"] «割賦販売法».«第十条».«第十条の事実».«第十条_期間が著しく長い»
attribute [provision "10/1", term "当該商品の同号に規定する割賦販売の健全な発達に著しい支障が生じ、又は生ずるおそれがあると認める" actor "主務大臣" en "finds that the sound development of such instalment sales of the goods is seriously hindered or is likely to be"] «割賦販売法».«第十条».«第十条の事実».«第十条_健全な発達に著しい支障が生じ又は生ずるおそれがあると認める»

/-- 第一回の賦払金の額の割賦販売価格に対する割合（割賦販売価格がないときは none）。 -/
@[provision "10/1", term "第一回の賦払金の額の割賦販売価格に対する割合" en "ratio of the amount of the first instalment payment to the instalment sale price"]
def «第一回の賦払金の割合» (w : «第十条の事実») («取引» : Ref «取引») : Option Rat :=
  match («賦払金» w.«to割賦販売の契約の内容の事実» «取引»).head?,
      «割賦販売価格» w.«to割賦販売の価格の事実» «取引» with
  | some (_, a), some p => some ((Nat.cast a : Rat) / (Nat.cast p : Rat))
  | _, _ => none

/-- 告示した割合より著しく低い第一回の賦払金の額の割賦販売価格に対する割合。 -/
@[provision "10/1", term "告示した割合より著しく低い第一回の賦払金の額の割賦販売価格に対する割合" en "ratio significantly lower than the notified standard" status "open"]
def «著しく低い割合» (w : «第十条の事実») («取引» : Ref «取引») : Prop :=
  (∃ r ∈ («第一回の賦払金の割合» w «取引»).toList,
    ∃ s ∈ (w.«告示した第一回の賦払金の割合» (w.«取引の指定商品» «取引»)).toList, r < s) ∧
  w.«第十条_割合が著しく低い» «取引» = true

instance (w : «第十条の事実») (t : Ref «取引») : Decidable («著しく低い割合» w t) := by
  unfold «著しく低い割合»; infer_instance

/-- 告示した期間より著しく長い代金の支払の期間。 -/
@[provision "10/1", term "告示した期間より著しく長い代金の支払の期間" en "period significantly longer than the notified standard" status "open"]
def «著しく長い期間» (w : «第十条の事実») («取引» : Ref «取引») : Prop :=
  (∃ l ∈ («賦払金» w.«to割賦販売の契約の内容の事実» «取引»).getLast?.toList,
    ∃ n ∈ (w.«告示した支払の期間の月数» (w.«取引の指定商品» «取引»)).toList,
      «民法».«期間の末日» { «期間» := .months n, «期間の初日» := w.«契約を締結した日» «取引», «午前零時から始まる» := false } < l.1) ∧
  w.«第十条_期間が著しく長い» «取引» = true

instance (w : «第十条の事実») (t : Ref «取引») : Decidable («著しく長い期間» w t) := by
  unfold «著しく長い期間»; infer_instance

/-- 当該商品の割賦販売の健全な発達に著しい支障が生じ、又は生ずるおそれがあると認める。 -/
@[provision "10/1", term "当該商品の同号に規定する割賦販売の健全な発達に著しい支障が生じ、又は生ずるおそれがあると認める" actor "主務大臣" en "finds that the sound development of such instalment sales of the goods is seriously hindered or is likely to be"
  status "open"]
def «著しい支障» (w : «第十条の事実») («割賦販売業者» : Ref «民法».«人»)
    («指定商品» : Ref «第十一条».«指定商品の種類») : Prop :=
  w.«第十条_健全な発達に著しい支障が生じ又は生ずるおそれがあると認める» «割賦販売業者» «指定商品» = true

instance (w : «第十条の事実») (p : Ref «民法».«人») (g : Ref «第十一条».«指定商品の種類») :
    Decidable («著しい支障» w p g) := by
  unfold «著しい支障»; infer_instance

/-- 第一項: 主務大臣は、割賦販売業者が前条の規定により告示した割合より著しく低い第一回の賦払金の
額の割賦販売価格に対する割合又は同条の規定により告示した期間より著しく長い代金の支払の期間によつて
指定商品の第二条第一項第一号に規定する割賦販売を行つているため、当該商品の同号に規定する割賦販売の
健全な発達に著しい支障が生じ、又は生ずるおそれがあると認めるときは、当該割賦販売業者に対し、
その割合を引き上げ、又はその期間を短縮すべきことを勧告することができる。 -/
@[provision "10/1", term "主務大臣は、割賦販売業者が前条の規定により告示した割合より著しく低い第一回の賦払金の額の割賦販売価格に対する割合又は同条の規定により告示した期間より著しく長い代金の支払の期間によつて指定商品の第二条第一項第一号に規定する割賦販売を行つているため、当該商品の同号に規定する割賦販売の健全な発達に著しい支障が生じ、又は生ずるおそれがあると認めるときは、当該割賦販売業者に対し、その割合を引き上げ、又はその期間を短縮すべきことを勧告することができる" en "where the competent minister finds that an instalment seller, by a first-instalment ratio significantly lower than the notified ratio or a payment period significantly longer than the notified period, is seriously hindering or likely to hinder the sound development of instalment sales of the goods, the minister may recommend that the seller raise the ratio or shorten the period"]
def «勧告をすることができる» (w : «第十条の事実») («割賦販売業者» : Ref «民法».«人») («取引» : Ref «取引») :
    Prop :=
  «割賦販売法».«割賦販売業者» w.«to割賦販売業者の事実» «割賦販売業者» ∧
  w.«販売業者等» «取引» = «割賦販売業者» ∧
  «第九条».«標準条件の対象となる割賦販売» w.«to前払式割賦販売の事実» «取引» ∧
  «第十一条».«指定商品を販売する» (w.«取引の目的物» «取引») ∧
  («著しく低い割合» w «取引» ∨ «著しく長い期間» w «取引») ∧
  «著しい支障» w «割賦販売業者» (w.«取引の指定商品» «取引»)

instance (w : «第十条の事実») (p : Ref «民法».«人») (t : Ref «取引») :
    Decidable («勧告をすることができる» w p t) := by
  unfold «勧告をすることができる»; infer_instance

/-- 第二項: 前項の規定による勧告は、告示により行なうことができる。 -/
@[provision "10/2", term "前項の規定による勧告は、告示により行なうことができる" en "the recommendation under the preceding paragraph may be made by public notice"]
def «告示により勧告を行うことができる» (w : «第十条の事実») («割賦販売業者» : Ref «民法».«人»)
    («取引» : Ref «取引») : Prop :=
  «勧告をすることができる» w «割賦販売業者» «取引»

instance (w : «第十条の事実») (p : Ref «民法».«人») (t : Ref «取引») :
    Decidable («告示により勧告を行うことができる» w p t) := by
  unfold «告示により勧告を行うことができる»; infer_instance

end «第十条»

end «割賦販売法»
