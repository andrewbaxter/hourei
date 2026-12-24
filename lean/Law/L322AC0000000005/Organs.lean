import Horei
import Law.L129AC0000000089.Persons
import Law.L323AC0000000120.Organs

/-!
# 内閣法 — 内閣の組織（第二条）: 内閣総理大臣

The organ 内閣総理大臣, which many instruments name as the one who acts (銀行法の
登録、処分 …), is declared here as a constant of `«国家行政組織法».«行政機関»`, so
every instrument refers to the same entity; 内閣 itself is another constant. 第二条
(内閣の組織) is encoded whole from the pinned snapshot: 第一項 states the
composition of the Cabinet (the Prime Minister as its head and the Ministers of
State he appoints), 第二項 limits the number of Ministers of State (fourteen,
or seventeen where specially necessary).
-/

open Horei

namespace «内閣法»

instrument "322AC0000000005" "322AC0000000005_20261001_507AC0000000043" "法律" "内閣法"

/-- 内閣。 -/
@[provision "2/1", term "内閣" context "内閣は、" en "Cabinet"]
def «内閣» : Ref «国家行政組織法».«行政機関» := named% "内閣"

/-- 内閣総理大臣（内閣の首長）。 -/
@[provision "2/1", term "内閣総理大臣" context "首長たる内閣総理大臣及び" en "Prime Minister"]
def «内閣総理大臣» : Ref «国家行政組織法».«行政機関» := named% "内閣総理大臣"

/-- 第二条の事実: 内閣を組織する国務大臣と、その数を増加する特別の必要。 -/
@[provision "2", situation]
structure «第二条の事実» where
  /-- 第一項: その内閣の、内閣総理大臣により任命された国務大臣（人）の一覧。 -/
  «内閣総理大臣により任命された国務大臣» : («内閣» : Ref «国家行政組織法».«行政機関») → List (Ref «民法».«人»)
  /-- 第二項ただし書: その内閣について、国務大臣の数を増加する特別の必要があるか。 -/
  «特別に必要がある» : («内閣» : Ref «国家行政組織法».«行政機関») → Bool
attribute [provision "2/1", term "内閣総理大臣により任命された国務大臣" en "the Ministers of State appointed by the Prime Minister"] «内閣法».«第二条の事実».«内閣総理大臣により任命された国務大臣»
attribute [provision "2/2", term "特別に必要がある場合" en "where specially necessary" status "open"] «内閣法».«第二条の事実».«特別に必要がある»

/-- 第二条第一項: 内閣は、国会の指名に基づいて任命された首長たる内閣総理大臣及び内閣総理大臣により任命された国務大臣をもつて、
これを組織する。 -/
@[provision "2/1", term "内閣は、国会の指名に基づいて任命された首長たる内閣総理大臣及び内閣総理大臣により任命された国務大臣をもつて、これを組織する" en "the Cabinet is composed of the Prime Minister, its head appointed on designation by the Diet, and the Ministers of State appointed by the Prime Minister", entity]
structure «内閣の組織» where
  deriving Repr, DecidableEq

/-- 第二条第二項: 前項の国務大臣の数は、十四人以内とする。ただし、特別に必要がある場合においては、三人を限度にその数を増加し、
十七人以内とすることができる。 -/
@[provision "2/2", term "前項の国務大臣の数は、十四人以内とする。ただし、特別に必要がある場合においては、三人を限度にその数を増加し、十七人以内とすることができる" en "the number of Ministers of State is fourteen or fewer; where specially necessary it may be increased by up to three, to seventeen or fewer"]
def «第二条第二項_国務大臣の数» (w : «第二条の事実») («内閣» : Ref «国家行政組織法».«行政機関») : Prop :=
  if w.«特別に必要がある» «内閣» then (w.«内閣総理大臣により任命された国務大臣» «内閣»).length ≤ 17
  else (w.«内閣総理大臣により任命された国務大臣» «内閣»).length ≤ 14

instance (w : «第二条の事実») (c : Ref «国家行政組織法».«行政機関») : Decidable («第二条第二項_国務大臣の数» w c) := by
  unfold «第二条第二項_国務大臣の数»; infer_instance

end «内閣法»
