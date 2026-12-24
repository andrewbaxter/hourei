import Horei
import Law.L129AC0000000089.Persons
import Law.L322AC0000000005.Organs
import Law.L410AC1000000130.Organs

/-! # 銀行法 第五十九条 — 権限の委任

第一項: 内閣総理大臣の権限（政令で定めるものを除く。）の金融庁長官への委任。
第二項: 金融庁長官による財務局長又は財務支局長への再委任（政令で定めるところによる）。

関係による符号化（`Horei.Relation`）:
* この法律による内閣総理大臣の一の権限は実体（`«権限»`）であり、権限を定める条が定数（`named%`）として
  名指す（第五十二条の六十一の五第一項の登録を拒否する権限 …）。行政機関（内閣総理大臣、金融庁長官、
  財務局長又は財務支局長）も実体（`«国家行政組織法».«行政機関»`）である。
* どの権限が留保され、どの権限がいずれの財務局長又は財務支局長に再委任されるかは銀行法施行令に委任されて
  いる（第十七条、第十七条の二以下）。政令はこの法律の条から呼べないので、それぞれ権限（と権限に係る者）に
  ついての委任事項（`status "delegated"`）の事実とし、政令の条が `defines` で答える。
* `«権限を行う行政機関»` は、ある権限をある者について行う行政機関を定める（委任により権限は受任者に移り、
  受任者が自己の名で行う。）。義務を課す条は、その義務を負う行政機関をこれで定める。
* 財務局長又は財務支局長は特定の機関を名指すものではなく（いずれの局長かは政令が権限に係る者ごとに定める。）、
  定数とせず権限と者についての事実とする。各局長の定数は施行令第十七条の二の移行で置く。 -/

open Horei

namespace «銀行法»

instrument "356AC0000000059" "356AC0000000059_20260812_508AC0000000064" "法律" "銀行法"

/-! ## 第五十九条（権限の委任） -/

/-- この法律による内閣総理大臣の一の権限（権限を定める条が名指す。）。 -/
@[provision "59/1", term "この法律による権限" en "authority under this Act", entity]
structure «権限» where
  deriving Repr, DecidableEq

/-- 第五十九条の判断に必要な、権限とその委任に関する事実。 -/
@[provision "59", situation]
structure «権限の委任の事実» where
  /-- 第一項括弧書: その権限が金融庁長官に委任されない権限として政令で定めるものに該当するか（委任事項）。 -/
  «政令で定める委任除外の権限に該当する» : Ref «権限» → Bool
  /-- 第二項: その者に係るその権限が、政令で定めるところにより金融庁長官が財務局長又は財務支局長に委任した
  権限に該当するか（委任事項）。 -/
  «政令で定めるところにより財務局長等に委任された» : («権限» : Ref «権限») → («権限に係る者» : Ref «民法».«人») → Bool
  /-- 第二項: その者に係るその権限の委任を受けた財務局長又は財務支局長（政令が定める。）。 -/
  «権限の委任を受けた財務局長等» : («権限» : Ref «権限») → («権限に係る者» : Ref «民法».«人») →
    Ref «国家行政組織法».«行政機関»
attribute [provision "59/1", term "政令で定めるもの" en "authority specified by Cabinet Order as not delegated"] «銀行法».«権限の委任の事実».«政令で定める委任除外の権限に該当する»
attribute [provision "59/2", term "財務局長又は財務支局長に委任" en "re-delegated to a Director-General of a Local Finance Bureau or Branch Bureau as prescribed by Cabinet Order"] «銀行法».«権限の委任の事実».«政令で定めるところにより財務局長等に委任された»
attribute [provision "59/2", term "財務局長又は財務支局長" en "Director-General of the Local Finance Bureau or Branch Bureau receiving the delegation"] «銀行法».«権限の委任の事実».«権限の委任を受けた財務局長等»

/-- 第一項括弧書: 金融庁長官に委任されない権限として政令で定めるもの。政令への委任事項であり、政令が符号化される
までは入力とする。 -/
@[provision "59/1", term "政令で定めるもの" en "authority specified by Cabinet Order as not delegated"
    status "delegated"]
def «委任除外の権限» (w : «権限の委任の事実») (k : Ref «権限») : Prop :=
  w.«政令で定める委任除外の権限に該当する» k = true

instance (w : «権限の委任の事実») (k : Ref «権限») : Decidable («委任除外の権限» w k) := by
  unfold «委任除外の権限»; infer_instance

/-- 第一項: 内閣総理大臣は、この法律による権限（政令で定めるものを除く。）を金融庁長官に委任する。 -/
@[provision "59/1", term "内閣総理大臣は、この法律による権限（政令で定めるものを除く。）を金融庁長官に委任する" actor "内閣総理大臣" en "the Prime Minister delegates authority under this Act (except that specified by Cabinet Order) to the Commissioner of the Financial Services Agency"]
def «金融庁長官に委任された権限» (w : «権限の委任の事実») (k : Ref «権限») : Prop := ¬ «委任除外の権限» w k

instance (w : «権限の委任の事実») (k : Ref «権限») : Decidable («金融庁長官に委任された権限» w k) := by
  unfold «金融庁長官に委任された権限»; infer_instance

/-- 第二項: 金融庁長官が政令で定めるところにより財務局長又は財務支局長に委任した、その者に係るその権限。
どの権限をいずれの局長に委任するかは政令への委任事項であり、入力とする。 -/
@[provision "59/2", term "財務局長又は財務支局長に委任" actor "金融庁長官"
    en "delegated to the Director-General of a Local Finance Bureau as prescribed by Cabinet Order" status "delegated"]
def «政令による再委任» (w : «権限の委任の事実») (k : Ref «権限») (p : Ref «民法».«人») : Prop :=
  w.«政令で定めるところにより財務局長等に委任された» k p = true

instance (w : «権限の委任の事実») (k : Ref «権限») (p : Ref «民法».«人») : Decidable («政令による再委任» w k p) := by
  unfold «政令による再委任»; infer_instance

/-- 第二項: 金融庁長官は、前項の規定により委任された権限の一部を財務局長又は財務支局長に委任することができる。
前項の委任がある権限であることが前提となる。 -/
@[provision "59/2", term "金融庁長官は、政令で定めるところにより、前項の規定により委任された権限の一部を財務局長又は財務支局長に委任することができる" actor "金融庁長官" en "the Commissioner of the FSA may, as prescribed by Cabinet Order, delegate part of the authority delegated under the preceding paragraph to a Director-General of a Local Finance Bureau or Branch Bureau"]
def «財務局長等に委任された権限» (w : «権限の委任の事実») (k : Ref «権限») (p : Ref «民法».«人») : Prop :=
  «金融庁長官に委任された権限» w k ∧ «政令による再委任» w k p

instance (w : «権限の委任の事実») (k : Ref «権限») (p : Ref «民法».«人») :
    Decidable («財務局長等に委任された権限» w k p) := by
  unfold «財務局長等に委任された権限»; infer_instance

/-- 第五十九条: その者に係るその権限を行う行政機関。政令で定める権限は内閣総理大臣に留保され（第一項括弧書）、
その他は金融庁長官に委任され（第一項）、そのうち政令で定めるところにより再委任されたものは委任を受けた財務局長
又は財務支局長が行う（第二項）。第一項・第二項の宣言を組み合わせる配線であり、それ自体は条文の語を持たない。 -/
@[plumbing "配線: 第一項・第二項の宣言を組み合わせるだけで、条文の語を持たない"]
def «権限を行う行政機関» (w : «権限の委任の事実») (k : Ref «権限») (p : Ref «民法».«人») :
    Ref «国家行政組織法».«行政機関» :=
  if «財務局長等に委任された権限» w k p then w.«権限の委任を受けた財務局長等» k p
  else if «金融庁長官に委任された権限» w k then «金融庁設置法».«金融庁長官»
  else «内閣法».«内閣総理大臣»

end «銀行法»
