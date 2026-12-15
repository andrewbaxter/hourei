import Horei

/-! # 銀行法 第五十九条 — 権限の委任

第一項: 内閣総理大臣の権限（政令で定めるものを除く。）の金融庁長官への委任。
第二項: 金融庁長官による財務局長又は財務支局長への再委任（政令で定めるところによる）。
どの権限が留保され、どの権限が再委任されるかは銀行法施行令に委任されており、同令の
該当条文はまだ符号化されていないので、それぞれ `status "delegated"` の入力とする。 -/

open Horei

namespace «銀行法»

instrument "356AC0000000059" "356AC0000000059_20260812_508AC0000000064" "法律" "銀行法"

/-! ## 第五十九条（権限の委任） -/

/-- 第五十九条: この法律による権限を行使する行政機関の別。 -/
@[provision "59"]
inductive «権限を行使する者» where
  /-- 内閣総理大臣。 -/
  | «内閣総理大臣»
  /-- 金融庁長官（第一項の委任による。）。 -/
  | «金融庁長官»
  /-- 財務局長又は財務支局長（第二項の委任による。）。 -/
  | «財務局長又は財務支局長»
  deriving Repr, DecidableEq

/-- この法律による内閣総理大臣の一の権限に関する事実。 -/
@[provision "59"]
structure «権限» where
  /-- 第一項括弧書: 金融庁長官に委任されない権限として政令で定めるものに該当するか（委任事項）。 -/
  «政令で定める委任除外の権限に該当する» : Bool
  /-- 第二項: 政令で定めるところにより金融庁長官が財務局長又は財務支局長に委任した権限
  の一部に該当するか（委任事項）。金融庁長官に委任された権限についてのみ問う。 -/
  «政令で定めるところにより財務局長等に委任された» : Bool
  deriving Repr, DecidableEq

/-- 第一項括弧書: 金融庁長官に委任されない権限として政令で定めるもの。政令への委任
事項であり、政令が符号化されるまでは入力とする。 -/
@[provision "59/1", term "政令で定めるもの" en "authority specified by Cabinet Order as not delegated"
    status "delegated"]
def «委任除外の権限» (x : «権限») : Prop := x.«政令で定める委任除外の権限に該当する»

instance (x : «権限») : Decidable («委任除外の権限» x) := by
  unfold «委任除外の権限»; infer_instance

/-- 第一項: 内閣総理大臣は、この法律による権限（政令で定めるものを除く。）を金融庁長官に委任する。 -/
@[provision "59/1", term "金融庁長官への権限の委任" paraphrase "金融庁長官に委任する" en "delegation of authority to the Commissioner of the FSA"]
def «金融庁長官に委任された権限» (x : «権限») : Prop := ¬ «委任除外の権限» x

instance (x : «権限») : Decidable («金融庁長官に委任された権限» x) := by
  unfold «金融庁長官に委任された権限»; infer_instance

/-- 第二項: 金融庁長官が政令で定めるところにより財務局長又は財務支局長に委任した権限。
どの権限をいずれの局長に委任するかは政令への委任事項であり、入力とする。 -/
@[provision "59/2", term "政令で定めるところにより" en "as prescribed by Cabinet Order"
    status "delegated"]
def «政令による再委任» (x : «権限») : Prop := x.«政令で定めるところにより財務局長等に委任された»

instance (x : «権限») : Decidable («政令による再委任» x) := by
  unfold «政令による再委任»; infer_instance

/-- 第二項: 金融庁長官は、前項の規定により委任された権限の一部を財務局長又は財務支局長に
委任することができる。前項の委任がある権限であることが前提となる。 -/
@[provision "59/2", term "財務局長又は財務支局長への委任" paraphrase "財務局長又は財務支局長に委任することができる" en "delegation to the Director-General of a Local Finance Bureau or Branch Bureau"]
def «財務局長等に委任された権限» (x : «権限») : Prop :=
  «金融庁長官に委任された権限» x ∧ «政令による再委任» x

instance (x : «権限») : Decidable («財務局長等に委任された権限» x) := by
  unfold «財務局長等に委任された権限»; infer_instance

/-- 第五十九条: 権限を行使する者。政令で定める権限は内閣総理大臣に留保され（第一項括弧書）、
その他は金融庁長官に委任され（第一項）、そのうち政令で定めるところにより再委任された
ものは財務局長又は財務支局長が行使する（第二項）。 -/
@[provision "59"]
def «行使者» (x : «権限») : «権限を行使する者» :=
  if «財務局長等に委任された権限» x then .«財務局長又は財務支局長»
  else if «金融庁長官に委任された権限» x then .«金融庁長官»
  else .«内閣総理大臣»

end «銀行法»
