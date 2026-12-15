import Horei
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

「債権等」（不動産及び動産以外の財産）は金融商品取引法第二百九条の四第一項の定義に
よる。第六十三条の二の二の罪に関し没収されたものであることは、没収された財産上の利益が
第六十三条の二の三第一項の `«第六十三条の二の三第一項_没収する»` に当たることとする。
（「債権等」の定義は第六十八条第一項にもあるが、第六十八条が本条を import するので本条から
同条の定義を呼ぶことはできない。）いずれの義務も期限の定めがないので `.continuing` とし、
第二百九条の六の「併せて」は権利の移転の登記等の嘱託と同じ日に行うこととする。 -/

open Horei

namespace «銀行法»

instrument "356AC0000000059" "356AC0000000059_20260812_508AC0000000064" "法律" "銀行法"

/-! ## 第六十九条（没収された債権等の処分等） -/

/-- 没収の対象となる財産の別（金融商品取引法第二百九条の四第一項の「債権等」の定義に
用いる。）。 -/
@[provision "69/1"]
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

/-- 金融商品取引法第二百九条の六: 権利の移転の登記等を嘱託する場合における、抹消の
対象となる登記等の状況と、その抹消の嘱託に関する事実。嘱託をした場合にのみ問う。 -/
@[provision "69/1"]
structure «登記等の嘱託に関する事実» where
  /-- 没収により効力を失った処分の制限に係る登記等があるか。 -/
  «没収により効力を失った処分の制限に係る登記等がある» : Bool
  /-- 没収により消滅した権利の取得に係る登記等があるか。 -/
  «没収により消滅した権利の取得に係る登記等がある» : Bool
  /-- 当該没収に関して組織的な犯罪の処罰及び犯罪収益の規制等に関する法律第四章第一節の
  規定による没収保全命令又は附帯保全命令に係る登記等があるか。 -/
  «没収保全命令又は附帯保全命令に係る登記等がある» : Bool
  /-- これらの登記等の抹消を関係機関に嘱託した日。嘱託していなければ none。 -/
  «抹消を嘱託した日» : Option Date
  deriving Repr, DecidableEq
attribute [provision "69/1", term "没収により効力を失つた処分の制限に係る登記等がある" paraphrase "同法第二百九条の六（没収の裁判に基づく登記等）" en "there is a registration of a restriction on disposition that lost effect by the forfeiture"] «銀行法».«登記等の嘱託に関する事実».«没収により効力を失った処分の制限に係る登記等がある»
attribute [provision "69/1", term "没収により消滅した権利の取得に係る登記等がある" paraphrase "同法第二百九条の六（没収の裁判に基づく登記等）" en "there is a registration of acquisition of a right extinguished by the forfeiture"] «銀行法».«登記等の嘱託に関する事実».«没収により消滅した権利の取得に係る登記等がある»
attribute [provision "69/1", term "没収保全命令又は附帯保全命令に係る登記等がある" paraphrase "同法第二百九条の六（没収の裁判に基づく登記等）" en "there is a registration relating to a preservation order for forfeiture or an incidental preservation order"] «銀行法».«登記等の嘱託に関する事実».«没収保全命令又は附帯保全命令に係る登記等がある»
attribute [provision "69/1", term "登記等の抹消を嘱託した日" paraphrase "同法第二百九条の六（没収の裁判に基づく登記等）" en "date on which cancellation of the registrations was requested"] «銀行法».«登記等の嘱託に関する事実».«抹消を嘱託した日»

/-- 第六十九条の判断に必要な、没収の対象となった一つの財産に関する事実。 -/
@[provision "69/1"]
structure «没収財産» where
  /-- 没収された財産上の利益（第六十三条の二の三の事実。第六十三条の二の二の罪に関し没収すべきものかの
  判断に用いる。）。 -/
  «第六十九条_没収された財産上の利益» : «第六十三条の二の三の財産上の利益»
  /-- 財産の別（不動産、動産、債権、その他の財産）。 -/
  «種別» : «財産の種別»
  /-- 没収の裁判が確定した日。確定していなければ none。 -/
  «没収の裁判が確定した日» : Option Date
  /-- 金融商品取引法第二百九条の五第一項: 検察官が没収された債権等を処分したか。 -/
  «検察官が処分した» : Bool
  /-- 金融商品取引法第二百九条の五第二項: 検察官が債務者に対し没収の裁判の裁判書の抄本を
  送付して没収の旨を通知したか。 -/
  «検察官が債務者に抄本を送付して通知した» : Bool
  /-- 金融商品取引法第二百九条の六: 権利の移転について登記又は登録を要する財産であるか。 -/
  «権利の移転について登記又は登録を要する» : Bool
  /-- 金融商品取引法第二百九条の六: 没収の裁判に基づき権利の移転の登記等を関係機関に
  嘱託した日。嘱託していなければ none。 -/
  «権利の移転の登記等を嘱託した日» : Option Date
  /-- 金融商品取引法第二百九条の六: 嘱託をした場合の登記等の状況と抹消の嘱託。 -/
  «嘱託に関する事実» : «登記等の嘱託に関する事実»
  deriving Repr, DecidableEq
attribute [provision "69/1", term "財産の種別" paraphrase "没収された債権等" en "type of property"] «銀行法».«没収財産».«種別»
attribute [provision "69/1", term "没収の裁判が確定した日" paraphrase "没収の裁判が確定したとき" en "date on which the forfeiture judgment became final"] «銀行法».«没収財産».«没収の裁判が確定した日»
attribute [provision "69/1", term "検察官が没収された債権等を処分した" paraphrase "金融商品取引法第二百九条の五第一項（没収された債権等の処分等）" en "the public prosecutor has disposed of the forfeited claims"] «銀行法».«没収財産».«検察官が処分した»
attribute [provision "69/1", term "検察官が債務者に没収の裁判の裁判書の抄本を送付して没収の旨を通知した" paraphrase "同法第二百九条の五第二項" en "the public prosecutor has notified the debtor of the forfeiture by sending an extract of the judgment"] «銀行法».«没収財産».«検察官が債務者に抄本を送付して通知した»
attribute [provision "69/1", term "権利の移転について登記又は登録を要する" en "requires registration for the transfer of rights"] «銀行法».«没収財産».«権利の移転について登記又は登録を要する»
attribute [provision "69/1", term "権利の移転の登記又は登録を関係機関に嘱託した日" paraphrase "権利の移転の登記又は登録を関係機関に嘱託する" en "date on which registration of the transfer of rights was requested of the relevant authorities"] «銀行法».«没収財産».«権利の移転の登記等を嘱託した日»

/-- 第六十三条の二の二の罪に関し没収された（没収すべき）財産である（第六十三条の二の三第一項により
没収する財産上の利益である。）。 -/
@[provision "69/1", term "第六十三条の二の二の罪に関し没収" en
    "forfeited in relation to the crime under Article 63-2-2"]
def «第六十三条の二の二の罪に関する没収» (x : «没収財産») : Prop :=
  «第六十三条の二の三第一項_没収する» x.«第六十九条_没収された財産上の利益»

instance (x : «没収財産») : Decidable («第六十三条の二の二の罪に関する没収» x) := by
  unfold «第六十三条の二の二の罪に関する没収»; infer_instance

/-- 金融商品取引法第二百九条の四第一項: 債権等（不動産及び動産以外の財産をいう。）。 -/
@[provision "69/1", term "債権等" en "claims, etc. (property other than real and movable property)"]
def «債権等» (x : «没収財産») : Prop :=
  x.«種別» ≠ .«不動産» ∧ x.«種別» ≠ .«動産»

instance (x : «没収財産») : Decidable («債権等» x) := by
  unfold «債権等»; infer_instance

/-- 没収の裁判が確定している（没収された）。 -/
@[provision "69/1"]
def «没収の裁判が確定した» (x : «没収財産») : Prop :=
  x.«没収の裁判が確定した日».isSome

instance (x : «没収財産») : Decidable («没収の裁判が確定した» x) := by
  unfold «没収の裁判が確定した»; infer_instance

/-- 第六十九条（金融商品取引法第二百九条の五第一項の準用）: 第六十三条の二の二の罪に関し
没収された債権等は、検察官がこれを処分しなければならない。期限の定めはない。 -/
@[provision "69/1", applies "323AC0000000025:209_5/1",
  term "没収された債権等の処分" en "disposal of forfeited claims, etc. by the public prosecutor"]
def «検察官の債権等処分義務» (x : «没収財産») : Option Deadline :=
  if «第六十三条の二の二の罪に関する没収» x ∧ «債権等» x ∧ «没収の裁判が確定した» x then
    some .continuing
  else none

/-- 第六十九条（金融商品取引法第二百九条の五第一項の準用）: 処分義務が生じていれば、
検察官が処分している。 -/
@[provision "69/1", applies "323AC0000000025:209_5/1"]
def «債権等処分義務を満たす» (x : «没収財産») : Prop :=
  («検察官の債権等処分義務» x).isSome → x.«検察官が処分した»

instance (x : «没収財産») : Decidable («債権等処分義務を満たす» x) := by
  unfold «債権等処分義務を満たす»; infer_instance

/-- 第六十九条（金融商品取引法第二百九条の五第二項の準用）: 第六十三条の二の二の罪に関し
没収すべき債権の没収の裁判が確定したときは、検察官は、当該債権の債務者に対し没収の裁判の
裁判書の抄本を送付してその旨を通知するものとする。期限の定めはない。 -/
@[provision "69/1", applies "323AC0000000025:209_5/2",
  term "債務者への没収の通知" en "notice of forfeiture to the obligor of a forfeited claim"]
def «検察官の債務者通知義務» (x : «没収財産») : Option Deadline :=
  if «第六十三条の二の二の罪に関する没収» x ∧ x.«種別» = .«債権» ∧ «没収の裁判が確定した» x then
    some .continuing
  else none

/-- 第六十九条（金融商品取引法第二百九条の五第二項の準用）: 通知義務が生じていれば、
検察官が債務者に抄本を送付して通知している。 -/
@[provision "69/1", applies "323AC0000000025:209_5/2"]
def «債務者通知義務を満たす» (x : «没収財産») : Prop :=
  («検察官の債務者通知義務» x).isSome →
    x.«検察官が債務者に抄本を送付して通知した»

instance (x : «没収財産») : Decidable («債務者通知義務を満たす» x) := by
  unfold «債務者通知義務を満たす»; infer_instance

/-- 金融商品取引法第二百九条の六: 没収により効力を失った処分の制限に係る登記等、没収により
消滅した権利の取得に係る登記等、又は没収保全命令若しくは附帯保全命令に係る登記等がある。 -/
@[provision "69/1", applies "323AC0000000025:209_6"]
def «抹消すべき登記等がある» (e : «登記等の嘱託に関する事実») : Prop :=
  e.«没収により効力を失った処分の制限に係る登記等がある» ∨
  e.«没収により消滅した権利の取得に係る登記等がある» ∨
  e.«没収保全命令又は附帯保全命令に係る登記等がある»

instance (e : «登記等の嘱託に関する事実») : Decidable («抹消すべき登記等がある» e) := by
  unfold «抹消すべき登記等がある»; infer_instance

/-- 第六十九条（金融商品取引法第二百九条の六の準用）: 権利の移転について登記等を要する財産を
第六十三条の二の二の罪に関し没収する裁判に基づき権利の移転の登記等を関係機関に嘱託する
場合において、抹消すべき登記等があるときは、併せてその抹消を嘱託するものとする。
「併せて」は権利の移転の登記等の嘱託と同じ日とする。 -/
@[provision "69/1", applies "323AC0000000025:209_6",
  term "没収の裁判に基づく登記等の抹消の嘱託" en
    "request for cancellation of registrations upon forfeiture"]
def «抹消の嘱託義務» (x : «没収財産») : Option Deadline :=
  if «第六十三条の二の二の罪に関する没収» x ∧ x.«権利の移転について登記又は登録を要する» then
    match x.«権利の移転の登記等を嘱託した日» with
    | some d => if «抹消すべき登記等がある» x.«嘱託に関する事実» then some (.between d d) else none
    | none => none
  else none

/-- 第六十九条（金融商品取引法第二百九条の六の準用）: 抹消の嘱託義務が生じていれば、
権利の移転の登記等の嘱託と併せて抹消を嘱託している。 -/
@[provision "69/1", applies "323AC0000000025:209_6"]
def «抹消の嘱託義務を満たす» (x : «没収財産») : Prop :=
  ∀ d ∈ («抹消の嘱託義務» x).toList,
    ∃ f ∈ x.«嘱託に関する事実».«抹消を嘱託した日».toList, d.metBy f false = true

instance (x : «没収財産») : Decidable («抹消の嘱託義務を満たす» x) := by
  unfold «抹消の嘱託義務を満たす»; infer_instance

/-- 第六十九条: 準用される三つの規定による義務をすべて満たす。 -/
@[provision "69/1"]
def «第六十九条の義務を満たす» (x : «没収財産») : Prop :=
  «債権等処分義務を満たす» x ∧ «債務者通知義務を満たす» x ∧ «抹消の嘱託義務を満たす» x

instance (x : «没収財産») : Decidable («第六十九条の義務を満たす» x) := by
  unfold «第六十九条の義務を満たす»; infer_instance

end «銀行法»
