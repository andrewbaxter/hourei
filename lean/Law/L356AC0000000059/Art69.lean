import Horei
import Law.L323AC0000000120.Organs
import Law.L356AC0000000059.Art63_2_3

/-! # 銀行法 第六十九条（没収された債権等の処分等）

金融商品取引法第二百九条の五第一項・第二項及び第二百九条の六を、第六十三条の二の二の
罪に関し没収された財産について準用する。金融商品取引法の当該規定はまだ符号化されて
いないので、準用される規定を本条の対象に即した文言で書き、`applies` で引用する
（本条は読替えを明示していない。）。

* 第二百九条の五第一項: 没収された債権等は、検察官が処分しなければならない。
* 第二百九条の五第二項: 没収すべき債権の没収の裁判が確定したときは、検察官は、
  債務者に裁判書の抄本を送付して通知するものとする。
* 第二百九条の六: 登記等を要する財産の没収の裁判に基づき権利の移転の登記等を嘱託する
  場合において、所定の登記等があるときは、併せてその抹消を嘱託するものとする。

読み方（関係による符号化。`Horei.Relation`）:

* 没収の対象となる一の財産は、第六十三条の二の三の実体 `«第六十三条の二の三の財産上の利益»` であり、その財産の別、
  没収の裁判が確定した日、検察官による処分・通知、登記等の嘱託と抹消の嘱託に関する事実はその利益の事実とする。
  状況 `«第六十九条の事実»` は第六十三条の二の三の `«第六十三条の二の三の事実»` を拡張する（参照符号化は利益の記録を
  持つ `«没収財産»` の記録で問うていた。）。
* 没収すべき債権の債務者は人であり、利益の事実 `«第六十九条_債権の債務者»` とする（債権であるときに問う。）。
  通知義務はその債務者に対して負う。
* 処分・通知・抹消の嘱託の義務は検察官（`«検察官»`。検察庁法が未符号化のため本条で `named% "検察官"` として宣言する。）が
  負う。処分と抹消の嘱託は特定の者に対して負うものではない。
* 「債権等」（不動産及び動産以外の財産）は金融商品取引法第二百九条の四第一項の定義による。第六十三条の二の二の罪に
  関し没収されたものであることは、その利益が第六十三条の二の三第一項の `«第六十三条の二の三第一項_没収する»` に
  当たることとする。（「債権等」の定義は第六十八条第一項にもあるが、第六十八条が本条を import するので本条から
  同条の定義を呼ぶことはできない。）いずれの義務も期限の定めがないので `.continuing` とし、第二百九条の六の
  「併せて」は権利の移転の登記等の嘱託と同じ日に行うこととする。 -/

open Horei

namespace «銀行法»

instrument "356AC0000000059" "356AC0000000059_20260812_508AC0000000064" "法律" "銀行法"

/-! ## 第六十九条（没収された債権等の処分等） -/

/-- 検察官（金融商品取引法第二百九条の五・第二百九条の六により、没収された債権等の処分、債務者への通知、登記等の
抹消の嘱託をする。）。検察庁法が未符号化のため本条で宣言する。 -/
@[provision "69/1", applies "323AC0000000025:209_5/1", term "検察官" en "public prosecutor" status "external"]
def «検察官» : Ref «国家行政組織法».«行政機関» := named% "検察官"

/-- 没収の対象となる財産の別（金融商品取引法第二百九条の四第一項の「債権等」の定義に
用いる。）。 -/
@[provision "69/1", term "財産" en "property (its kind)"]
inductive «財産の種別» where
  /-- 不動産。 -/
  | «不動産»
  /-- 動産。 -/
  | «動産»
  /-- 債権。 -/
  | «債権»
  /-- 不動産、動産及び債権以外の財産。 -/
  | «その他の財産»
  deriving Repr, DecidableEq
attribute [provision "68/1", term "不動産" en "real property"] «銀行法».«財産の種別».«不動産»
attribute [provision "68/1", term "動産" context "及び動産以外" en "movables"] «銀行法».«財産の種別».«動産»
attribute [provision "69/1", term "債権" context "没収すべき債権の" en "claim"] «銀行法».«財産の種別».«債権»
attribute [provision "68/1", term "以外の財産" en "other property (other than real property, movables and claims)"] «銀行法».«財産の種別».«その他の財産»

/-- 第六十九条: 金融商品取引法第二百九条の五第一項・第二項及び第二百九条の六の、第六十三条の二の二の罪に関する
没収への準用。 -/
@[provision "69/1", term "金融商品取引法第二百九条の五第一項（没収された債権等の処分等）の規定は第六十三条の二の二の罪に関し没収された債権等について、同法第二百九条の五第二項の規定は第六十三条の二の二の罪に関し没収すべき債権の没収の裁判が確定したときについて、同法第二百九条の六（没収の裁判に基づく登記等）の規定は権利の移転について登記又は登録を要する財産を第六十三条の二の二の罪に関し没収する裁判に基づき権利の移転の登記又は登録を関係機関に嘱託する場合について、それぞれ準用する"
    en "Article 209-5(1) of the Financial Instruments and Exchange Act applies mutatis mutandis to claims, etc. forfeited in relation to the crime under Article 63-2-2, Article 209-5(2) of that Act to the case where a judgment of forfeiture of a claim to be forfeited in relation to that crime has become final, and Article 209-6 of that Act to the case where registration of the transfer of rights is requested of the relevant authorities based on a judgment forfeiting, in relation to that crime, property whose transfer of rights requires registration", entity]
structure «第六十九条の準用» where
  deriving Repr, DecidableEq

/-- 第六十九条の判断に必要な、没収の対象となった財産（第六十三条の二の三の財産上の利益）に関する事実（第六十三条の
二の三の事実を拡張する。）。 -/
@[provision "69/1", situation]
structure «第六十九条の事実» extends «第六十三条の二の三の事実» where
  /-- 財産の別（不動産、動産、債権、その他の財産）。 -/
  «第六十九条_財産の種別» : Ref «第六十三条の二の三の財産上の利益» → «財産の種別»
  /-- 没収の裁判が確定した日。確定していなければ none。 -/
  «第六十九条_没収の裁判が確定した日» : Ref «第六十三条の二の三の財産上の利益» → Option Date
  /-- 金融商品取引法第二百九条の五第一項: 検察官が没収された債権等を処分したか。 -/
  «第六十九条_検察官が処分した» : Ref «第六十三条の二の三の財産上の利益» → Bool
  /-- 金融商品取引法第二百九条の五第二項: 当該債権の債務者（債権であるときに問う。）。 -/
  «第六十九条_債権の債務者» : Ref «第六十三条の二の三の財産上の利益» → Ref «民法».«人»
  /-- 金融商品取引法第二百九条の五第二項: 検察官が債務者に対し没収の裁判の裁判書の抄本を
  送付して没収の旨を通知したか。 -/
  «第六十九条_検察官が債務者に抄本を送付して通知した» : Ref «第六十三条の二の三の財産上の利益» → Bool
  /-- 金融商品取引法第二百九条の六: 権利の移転について登記又は登録を要する財産であるか。 -/
  «第六十九条_権利の移転について登記又は登録を要する» : Ref «第六十三条の二の三の財産上の利益» → Bool
  /-- 金融商品取引法第二百九条の六: 没収の裁判に基づき権利の移転の登記等を関係機関に
  嘱託した日。嘱託していなければ none。 -/
  «第六十九条_権利の移転の登記等を嘱託した日» : Ref «第六十三条の二の三の財産上の利益» → Option Date
  /-- 金融商品取引法第二百九条の六: 没収により効力を失つた処分の制限に係る登記等があるか（嘱託をした場合に問う。）。 -/
  «第六十九条_没収により効力を失った処分の制限に係る登記等がある» : Ref «第六十三条の二の三の財産上の利益» → Bool
  /-- 金融商品取引法第二百九条の六: 没収により消滅した権利の取得に係る登記等があるか（嘱託をした場合に問う。）。 -/
  «第六十九条_没収により消滅した権利の取得に係る登記等がある» : Ref «第六十三条の二の三の財産上の利益» → Bool
  /-- 金融商品取引法第二百九条の六: 当該没収に関して組織的な犯罪の処罰及び犯罪収益の規制等に関する法律第四章第一節の
  規定による没収保全命令又は附帯保全命令に係る登記等があるか（嘱託をした場合に問う。）。 -/
  «第六十九条_没収保全命令又は附帯保全命令に係る登記等がある» : Ref «第六十三条の二の三の財産上の利益» → Bool
  /-- 金融商品取引法第二百九条の六: これらの登記等の抹消を関係機関に嘱託した日。嘱託していなければ none。 -/
  «第六十九条_抹消を嘱託した日» : Ref «第六十三条の二の三の財産上の利益» → Option Date
attribute [provision "69/1", term "財産" en "the property (its kind)"] «銀行法».«第六十九条の事実».«第六十九条_財産の種別»
attribute [provision "69/1", term "没収の裁判が確定した" en "date on which the forfeiture judgment became final"] «銀行法».«第六十九条の事実».«第六十九条_没収の裁判が確定した日»
attribute [provision "69/1", applies "323AC0000000025:209_5/1", term "検察官がこれを処分し" en "the public prosecutor has disposed of them"] «銀行法».«第六十九条の事実».«第六十九条_検察官が処分した»
attribute [provision "69/1", applies "323AC0000000025:209_5/2", term "当該債権の債務者" en "obligor of the claim"] «銀行法».«第六十九条の事実».«第六十九条_債権の債務者»
attribute [provision "69/1", applies "323AC0000000025:209_5/2", term "没収の裁判の裁判書の抄本を送付してその旨を通知する" en "notify that effect by sending an extract of the written judgment of forfeiture"] «銀行法».«第六十九条の事実».«第六十九条_検察官が債務者に抄本を送付して通知した»
attribute [provision "69/1", term "権利の移転について登記又は登録を要する" en "requires registration for the transfer of rights"] «銀行法».«第六十九条の事実».«第六十九条_権利の移転について登記又は登録を要する»
attribute [provision "69/1", term "権利の移転の登記又は登録を関係機関に嘱託" en "request registration of the transfer of rights of the relevant authorities (the date)"] «銀行法».«第六十九条の事実».«第六十九条_権利の移転の登記等を嘱託した日»
attribute [provision "69/1", applies "323AC0000000025:209_6/1", term "没収により効力を失つた処分の制限に係る登記等" en "registration of a restriction on disposition that lost effect by the forfeiture"] «銀行法».«第六十九条の事実».«第六十九条_没収により効力を失った処分の制限に係る登記等がある»
attribute [provision "69/1", applies "323AC0000000025:209_6/1", term "没収により消滅した権利の取得に係る登記等" en "registration of acquisition of a right extinguished by the forfeiture"] «銀行法».«第六十九条の事実».«第六十九条_没収により消滅した権利の取得に係る登記等がある»
attribute [provision "69/1", applies "323AC0000000025:209_6/1", term "当該没収に関して組織的な犯罪の処罰及び犯罪収益の規制等に関する法律（平成十一年法律第百三十六号）第四章第一節の規定による没収保全命令若しくは附帯保全命令に係る登記等" en "registration relating to a preservation order for forfeiture or an incidental preservation order under Chapter IV, Section 1 of the Act on Punishment of Organized Crimes and Control of Crime Proceeds, in relation to the forfeiture"] «銀行法».«第六十九条の事実».«第六十九条_没収保全命令又は附帯保全命令に係る登記等がある»
attribute [provision "69/1", applies "323AC0000000025:209_6/1", term "その抹消を嘱託" en "request their cancellation (the date)"] «銀行法».«第六十九条の事実».«第六十九条_抹消を嘱託した日»

/-- 第六十三条の二の二の罪に関し没収された（没収すべき）財産である（第六十三条の二の三第一項により
没収する財産上の利益である。）。 -/
@[provision "69/1", term "第六十三条の二の二の罪に関し没収" context "第六十三条の二の二の罪に関し没収された" en
    "forfeited in relation to the crime under Article 63-2-2"]
def «第六十三条の二の二の罪に関する没収» (w : «第六十九条の事実»)
    («財産上の利益» : Ref «第六十三条の二の三の財産上の利益») : Prop :=
  «第六十三条の二の三第一項_没収する» w.«to第六十三条の二の三の事実» «財産上の利益»

instance (w : «第六十九条の事実») (x : Ref «第六十三条の二の三の財産上の利益») :
    Decidable («第六十三条の二の二の罪に関する没収» w x) := by
  unfold «第六十三条の二の二の罪に関する没収»; infer_instance

/-- 金融商品取引法第二百九条の四第一項: 債権等（不動産及び動産以外の財産をいう。）。 -/
@[provision "69/1", term "債権等" context "没収された債権等について" en "claims, etc. (property other than real and movable property)"]
def «債権等» (w : «第六十九条の事実») («財産上の利益» : Ref «第六十三条の二の三の財産上の利益») : Prop :=
  w.«第六十九条_財産の種別» «財産上の利益» ≠ .«不動産» ∧ w.«第六十九条_財産の種別» «財産上の利益» ≠ .«動産»

instance (w : «第六十九条の事実») (x : Ref «第六十三条の二の三の財産上の利益») : Decidable («債権等» w x) := by
  unfold «債権等»; infer_instance

/-- 没収の裁判が確定している（没収された）。 -/
@[provision "69/1", term "没収の裁判が確定した" en "the forfeiture judgment has become final"]
def «没収の裁判が確定した» (w : «第六十九条の事実») («財産上の利益» : Ref «第六十三条の二の三の財産上の利益») :
    Prop :=
  (w.«第六十九条_没収の裁判が確定した日» «財産上の利益»).isSome

instance (w : «第六十九条の事実») (x : Ref «第六十三条の二の三の財産上の利益») :
    Decidable («没収の裁判が確定した» w x) := by
  unfold «没収の裁判が確定した»; infer_instance

/-- 第六十九条（金融商品取引法第二百九条の五第一項の準用）: 第六十三条の二の二の罪に関し
没収された債権等は、検察官がこれを処分しなければならない。検察官が負い、特定の者に対して負うものではない。
期限の定めはない。 -/
@[provision "69/1", applies "323AC0000000025:209_5/1",
  term "没収された債権等は、検察官がこれを処分しなければならない"
    en "forfeited claims, etc. must be disposed of by the public prosecutor"]
def «検察官の債権等処分義務» (w : «第六十九条の事実») («財産上の利益» : Ref «第六十三条の二の三の財産上の利益») :
    Option (Duty «民法».«人» «国家行政組織法».«行政機関») :=
  if «第六十三条の二の二の罪に関する没収» w «財産上の利益» ∧ «債権等» w «財産上の利益» ∧
      «没収の裁判が確定した» w «財産上の利益» then
    some { obligor := .organ «検察官», owedTo := .none, deadline := .continuing }
  else none

/-- 第六十九条（金融商品取引法第二百九条の五第一項の準用）: 処分義務が生じていれば、
検察官が処分している。 -/
@[provision "69/1", applies "323AC0000000025:209_5/1"]
def «債権等処分義務を満たす» (w : «第六十九条の事実») («財産上の利益» : Ref «第六十三条の二の三の財産上の利益») :
    Prop :=
  («検察官の債権等処分義務» w «財産上の利益»).isSome → w.«第六十九条_検察官が処分した» «財産上の利益» = true

instance (w : «第六十九条の事実») (x : Ref «第六十三条の二の三の財産上の利益») :
    Decidable («債権等処分義務を満たす» w x) := by
  unfold «債権等処分義務を満たす»; infer_instance

/-- 第六十九条（金融商品取引法第二百九条の五第二項の準用）: 第六十三条の二の二の罪に関し
没収すべき債権の没収の裁判が確定したときは、検察官は、当該債権の債務者に対し没収の裁判の
裁判書の抄本を送付してその旨を通知するものとする。検察官がその債務者に対して負う。期限の定めはない。 -/
@[provision "69/1", applies "323AC0000000025:209_5/2",
  term "没収すべき債権の没収の裁判が確定したときは、検察官は、当該債権の債務者に対し没収の裁判の裁判書の抄本を送付してその旨を通知するものとする"
    en "when a judgment of forfeiture of a claim to be forfeited has become final, the public prosecutor is to notify the obligor of the claim to that effect by sending an extract of the written judgment"]
def «検察官の債務者通知義務» (w : «第六十九条の事実») («財産上の利益» : Ref «第六十三条の二の三の財産上の利益») :
    Option (Duty «民法».«人» «国家行政組織法».«行政機関») :=
  if «第六十三条の二の二の罪に関する没収» w «財産上の利益» ∧
      w.«第六十九条_財産の種別» «財産上の利益» = .«債権» ∧ «没収の裁判が確定した» w «財産上の利益» then
    some { obligor := .organ «検察官», owedTo := .person (w.«第六十九条_債権の債務者» «財産上の利益»),
           deadline := .continuing }
  else none

/-- 第六十九条（金融商品取引法第二百九条の五第二項の準用）: 通知義務が生じていれば、
検察官が債務者に抄本を送付して通知している。 -/
@[provision "69/1", applies "323AC0000000025:209_5/2"]
def «債務者通知義務を満たす» (w : «第六十九条の事実») («財産上の利益» : Ref «第六十三条の二の三の財産上の利益») :
    Prop :=
  («検察官の債務者通知義務» w «財産上の利益»).isSome →
    w.«第六十九条_検察官が債務者に抄本を送付して通知した» «財産上の利益» = true

instance (w : «第六十九条の事実») (x : Ref «第六十三条の二の三の財産上の利益») :
    Decidable («債務者通知義務を満たす» w x) := by
  unfold «債務者通知義務を満たす»; infer_instance

/-- 金融商品取引法第二百九条の六: 没収により効力を失つた処分の制限に係る登記等、没収により
消滅した権利の取得に係る登記等、又は没収保全命令若しくは附帯保全命令に係る登記等がある。 -/
@[provision "69/1", applies "323AC0000000025:209_6/1",
  term "没収により効力を失つた処分の制限に係る登記等若しくは没収により消滅した権利の取得に係る登記等があり、又は当該没収に関して組織的な犯罪の処罰及び犯罪収益の規制等に関する法律（平成十一年法律第百三十六号）第四章第一節の規定による没収保全命令若しくは附帯保全命令に係る登記等がある"
    en "there is a registration of a restriction on disposition that lost effect, or of acquisition of a right extinguished, by the forfeiture, or a registration relating to a preservation order for forfeiture or an incidental preservation order in relation to the forfeiture"]
def «抹消すべき登記等がある» (w : «第六十九条の事実») («財産上の利益» : Ref «第六十三条の二の三の財産上の利益») :
    Prop :=
  w.«第六十九条_没収により効力を失った処分の制限に係る登記等がある» «財産上の利益» = true ∨
  w.«第六十九条_没収により消滅した権利の取得に係る登記等がある» «財産上の利益» = true ∨
  w.«第六十九条_没収保全命令又は附帯保全命令に係る登記等がある» «財産上の利益» = true

instance (w : «第六十九条の事実») (x : Ref «第六十三条の二の三の財産上の利益») :
    Decidable («抹消すべき登記等がある» w x) := by
  unfold «抹消すべき登記等がある»; infer_instance

/-- 第六十九条（金融商品取引法第二百九条の六の準用）: 権利の移転について登記等を要する財産を
第六十三条の二の二の罪に関し没収する裁判に基づき権利の移転の登記等を関係機関に嘱託する
場合において、抹消すべき登記等があるときは、併せてその抹消を嘱託するものとする。検察官が負い、特定の者に対して
負うものではない。「併せて」は権利の移転の登記等の嘱託と同じ日とする。 -/
@[provision "69/1", applies "323AC0000000025:209_6/1",
  term "権利の移転について登記又は登録（以下この条において「登記等」という。）を要する財産を第百九十七条第一項第五号若しくは第六号若しくは第二項、第百九十七条の二第一項第十三号又は第二百条第十四号の罪に関し没収する裁判に基づき権利の移転の登記等を関係機関に嘱託する場合において、没収により効力を失つた処分の制限に係る登記等若しくは没収により消滅した権利の取得に係る登記等があり、又は当該没収に関して組織的な犯罪の処罰及び犯罪収益の規制等に関する法律（平成十一年法律第百三十六号）第四章第一節の規定による没収保全命令若しくは附帯保全命令に係る登記等があるときは、併せてその抹消を嘱託するものとする"
    en "where registration of the transfer of rights is requested of the relevant authorities based on a judgment forfeiting property whose transfer of rights requires registration, and there are such registrations, their cancellation is to be requested together"]
def «抹消の嘱託義務» (w : «第六十九条の事実») («財産上の利益» : Ref «第六十三条の二の三の財産上の利益») :
    Option (Duty «民法».«人» «国家行政組織法».«行政機関») :=
  if «第六十三条の二の二の罪に関する没収» w «財産上の利益» ∧
      w.«第六十九条_権利の移転について登記又は登録を要する» «財産上の利益» = true then
    match w.«第六十九条_権利の移転の登記等を嘱託した日» «財産上の利益» with
    | some d =>
      if «抹消すべき登記等がある» w «財産上の利益» then
        some { obligor := .organ «検察官», owedTo := .none, deadline := .between d d }
      else none
    | none => none
  else none

/-- 第六十九条（金融商品取引法第二百九条の六の準用）: 抹消の嘱託義務が生じていれば、
権利の移転の登記等の嘱託と併せて抹消を嘱託している。 -/
@[provision "69/1", applies "323AC0000000025:209_6/1"]
def «抹消の嘱託義務を満たす» (w : «第六十九条の事実») («財産上の利益» : Ref «第六十三条の二の三の財産上の利益») :
    Prop :=
  ∀ d ∈ («抹消の嘱託義務» w «財産上の利益»).toList,
    ∃ f ∈ (w.«第六十九条_抹消を嘱託した日» «財産上の利益»).toList, d.deadline.metBy f false = true

instance (w : «第六十九条の事実») (x : Ref «第六十三条の二の三の財産上の利益») :
    Decidable («抹消の嘱託義務を満たす» w x) := by
  unfold «抹消の嘱託義務を満たす»; infer_instance

end «銀行法»
