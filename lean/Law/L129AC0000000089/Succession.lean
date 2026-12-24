import Horei
import Law.L129AC0000000089.Persons

/-!
# 民法 第八百九十六条（相続の一般的効力）

相続人は、相続開始の時から、被相続人の財産に属した一切の権利義務を承継する。ただし、被相続人の一身に専属した
ものは、この限りでない。

関係による符号化（`Horei.Relation`）:

* 相続人であるか（二人の者の間）、相続開始の時（被相続人ごと）、権利義務が被相続人の財産に属したか、
  権利義務が被相続人の一身に専属したものかを事実として問う（`«第八百九十六条の事実»`）。
* `«被相続人の財産に属した一切の権利義務を承継する»` は、判断する日が相続開始の時以後であり、その権利義務が
  被相続人の財産に属し、ただし書（一身に専属したもの）に当たらないときに成り立つ。
* 本条は相続による承継だけを定める。他の法律が「一般承継人」（相続人、合併後存続し又は合併により設立された法人等）
  を問うときは、その法律の文言を自らの事実として問う（割賦販売法第二十八条・第三十五条の二の二等）。
-/

open Horei

namespace «民法»

instrument "129AC0000000089" "129AC0000000089_20260624_508AC0000000045" "法律" "民法"

/-! ## 事実 -/

/-- 被相続人の財産に属した権利又は義務の一つ。 -/
@[provision "896/1", term "権利義務" en "right or duty", entity]
structure «権利義務» where
  deriving Repr, DecidableEq

/-- 第八百九十六条の判断に必要な、相続人、相続の開始と被相続人の財産に属した権利義務に関する事実。 -/
@[provision "896/1", situation]
structure «第八百九十六条の事実» where
  /-- その者（第一引数）がその者（第二引数）の相続人であるか。 -/
  «相続人である» : («相続人» : Ref «人») → («被相続人» : Ref «人») → Bool
  /-- その者を被相続人とする相続が開始した時（第八百八十二条: 死亡の日）。開始していないときは `none`。 -/
  «相続開始の時» : («被相続人» : Ref «人») → Option Date
  /-- その権利義務がその者（被相続人）の財産に属したか。 -/
  «被相続人の財産に属した» : Ref «権利義務» → («被相続人» : Ref «人») → Bool
  /-- その権利義務が被相続人の一身に専属したものか（判断を要する事項）。 -/
  «被相続人の一身に専属した» : Ref «権利義務» → Bool
attribute [provision "896/1", term "相続人" en "heir" context "相続人は、相続開始の時から"] «民法».«第八百九十六条の事実».«相続人である»
attribute [provision "896/1", term "相続開始の時" en "the time of commencement of succession"] «民法».«第八百九十六条の事実».«相続開始の時»
attribute [provision "896/1", term "被相続人の財産に属した" en "belonged to the property of the decedent"] «民法».«第八百九十六条の事実».«被相続人の財産に属した»
attribute [provision "896/1", term "被相続人の一身に専属したもの" en "one exclusively personal to the decedent" status "open"] «民法».«第八百九十六条の事実».«被相続人の一身に専属した»

/-! ## 第八百九十六条 -/

/-- ただし書: 被相続人の一身に専属したものは、この限りでない（承継しない）。 -/
@[provision "896/1", term "ただし、被相続人の一身に専属したものは、この限りでない" en "provided that this does not apply to one exclusively personal to the decedent"]
def «被相続人の一身に専属したものはこの限りでない» (w : «第八百九十六条の事実») («権利義務» : Ref «権利義務») : Prop :=
  w.«被相続人の一身に専属した» «権利義務» = true

instance (w : «第八百九十六条の事実») (x : Ref «権利義務») : Decidable («被相続人の一身に専属したものはこの限りでない» w x) := by
  unfold «被相続人の一身に専属したものはこの限りでない»; infer_instance

/-- 本文: 相続人は、相続開始の時から、被相続人の財産に属した一切の権利義務を承継する。判断する日において、その者が
被相続人の相続人であり、相続が開始していてその時が判断する日以前であり、その権利義務が被相続人の財産に属し、
ただし書に当たらない。 -/
@[provision "896/1", term "相続人は、相続開始の時から、被相続人の財産に属した一切の権利義務を承継する" en "an heir succeeds, from the time of commencement of succession, to all rights and duties that belonged to the property of the decedent"]
def «被相続人の財産に属した一切の権利義務を承継する» (w : «第八百九十六条の事実») («相続人» «被相続人» : Ref «人»)
    («権利義務» : Ref «権利義務») («判断する日» : Date) : Prop :=
  w.«相続人である» «相続人» «被相続人» = true ∧
  (w.«相続開始の時» «被相続人»).any (fun t => decide (t ≤ «判断する日»)) = true ∧
  w.«被相続人の財産に属した» «権利義務» «被相続人» = true ∧
  ¬ «被相続人の一身に専属したものはこの限りでない» w «権利義務»

instance (w : «第八百九十六条の事実») (a b : Ref «人») (x : Ref «権利義務») (d : Date) :
    Decidable («被相続人の財産に属した一切の権利義務を承継する» w a b x d) := by
  unfold «被相続人の財産に属した一切の権利義務を承継する»; infer_instance

end «民法»
