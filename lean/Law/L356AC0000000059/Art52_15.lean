import Horei
import Law.L356AC0000000059.Art2
import Law.L356AC0000000059.Art52_9
import Law.L356AC0000000059.Art59

/-! # 銀行法 第五十二条の十五（銀行主要株主に係る認可の取消し等）

第一項（法令等に違反し又は公益を害する行為をした銀行主要株主に対する監督上必要な措置の命令と
第五十二条の九第一項若しくは第二項ただし書の認可の取消し。後段の設立に係る認可のみなし）と、第二項
（認可を取り消された銀行主要株主の、指定期間内に主要株主基準値以上の数の議決権の保有者でなくなる
措置の義務）を符号化する。

関係による符号化（`Horei.Relation`）:

* 銀行主要株主と当該銀行は人（`Ref «民法».«人»`、規定の引数 `«銀行主要株主»`・`«当該銀行»`）であり、銀行主要株主で
  あるかは第二条第十項の `«銀行主要株主»` でその二人について判定する（旧符号化は `«関係者»` の中の `«主体»` で
  判定していた。）。状況 `«第五十二条の十五の事実»`（第二条の `«銀行主要株主の事実»` と第五十九条の
  `«権限の委任の事実»` を拡張する。）は内閣総理大臣が処分をする時（認可を取り消した場合は、取消しの直前）の
  状況とする。
* 法令違反、処分違反、公益を害する行為は銀行主要株主の事実、命ずる措置が監督上必要であるか、認可を取り消された日、
  指定する期間の末日、措置を講じた日は銀行主要株主と当該銀行の間の事実である。
* 第一項後段のみなしにより、取り消すことができる認可は、第二条第十項の「第五十二条の九第一項の認可を
  受けて設立され、又は同項若しくは同条第二項ただし書の認可を受けている」ことそのもの
  （`«第五十二条の九の認可を受けている»`）となる。
* 「公益を害する行為」「監督上必要な措置」は判断を要する事項（`status "open"`）。
* 命令と取消しは内閣総理大臣の権限（定数 `«第五十二条の十五第一項の命令の権限»`・
  `«第五十二条の十五第一項の認可の取消しの権限»`）であり、処分をする行政機関は第五十九条の
  `«権限を行う行政機関»` による。
* 第二項の「内閣総理大臣が指定する期間」は取消しの日からその末日までとし、末日は入力とする。
  「銀行の主要株主基準値以上の数の議決権の保有者でなくなる」は、措置を講じた後の状況（`«措置を講じた後»`。
  同じ `Ref` は両方の状況で同じ人である。旧符号化の措置の記録の中の `«関係者»` に代わる。）において第二条第十項の
  `«銀行の主要株主基準値以上の数の議決権の保有者»` に当たらないことで判定する。義務は銀行主要株主が負い、
  特定の者に対して負うものではない。
-/

open Horei

namespace «銀行法»

instrument "356AC0000000059" "356AC0000000059_20260812_508AC0000000064" "法律" "銀行法"

/-! ## 事実 -/

/-- 第一項: 内閣総理大臣がする処分又は命令。 -/
@[provision "52_15/1", term "当該銀行主要株主に対し監督上必要な措置を命じ、又は当該銀行主要株主の第五十二条の九第一項若しくは第二項ただし書の認可を取り消すことができる"
    en "may order the bank major shareholder to take measures necessary for supervision, or revoke its authorization under Article 52-9(1) or the proviso to Article 52-9(2)"]
inductive «第五十二条の十五第一項の処分» where
  /-- 当該銀行主要株主に対し監督上必要な措置を命ずること。 -/
  | «監督上必要な措置の命令»
  /-- 当該銀行主要株主の第五十二条の九第一項又は第二項ただし書の認可を取り消すこと。 -/
  | «認可の取消し»
  deriving Repr, DecidableEq
attribute [provision "52_15/1", term "監督上必要な措置を命じ" en "ordering measures necessary for supervision"] «銀行法».«第五十二条の十五第一項の処分».«監督上必要な措置の命令»
attribute [provision "52_15/1", term "第五十二条の九第一項若しくは第二項ただし書の認可を取り消す" en "revoking the authorization under Article 52-9(1) or the proviso to Article 52-9(2)"] «銀行法».«第五十二条の十五第一項の処分».«認可の取消し»

/-- 第五十二条の十五の判断に必要な、内閣総理大臣が処分をする時（認可を取り消した場合は、取消しの直前）の状況と、
銀行主要株主に対する処分及び措置に関する事実。 -/
@[provision "52_15", situation]
structure «第五十二条の十五の事実» extends «銀行主要株主の事実», «権限の委任の事実» where
  /-- 第一項: その者が法令に違反したか。 -/
  «第五十二条の十五_法令に違反した» : Ref «民法».«人» → Bool
  /-- 第一項: その者が法令に基づく内閣総理大臣の処分に違反したか。 -/
  «第五十二条の十五_法令に基づく内閣総理大臣の処分に違反した» : Ref «民法».«人» → Bool
  /-- 第一項: その者が公益を害する行為をしたか（判断を要する事項）。 -/
  «第五十二条の十五_公益を害する行為をした» : Ref «民法».«人» → Bool
  /-- 第一項: 当該銀行主要株主に命ずる措置が監督上必要なものであるか（判断を要する事項）。 -/
  «第五十二条の十五_命ずる措置が監督上必要である» :
    («銀行主要株主» : Ref «民法».«人») → («当該銀行» : Ref «民法».«人») → Bool
  /-- 第一項・第二項: 第一項の規定により当該銀行に係る第五十二条の九第一項又は第二項ただし書の認可を取り消された
  日。取り消されていなければ none。 -/
  «第五十二条の十五第一項により認可を取り消された日» :
    («銀行主要株主» : Ref «民法».«人») → («当該銀行» : Ref «民法».«人») → Option Date
  /-- 第二項: 内閣総理大臣が指定する期間の末日（認可を取り消された場合に限つて問う。）。 -/
  «第五十二条の十五第二項の内閣総理大臣が指定する期間の末日» :
    («銀行主要株主» : Ref «民法».«人») → («当該銀行» : Ref «民法».«人») → Date
  /-- 第二項: 所要の措置を講じた日。講じていなければ none。 -/
  «第五十二条の十五第二項の措置を講じた日» :
    («銀行主要株主» : Ref «民法».«人») → («当該銀行» : Ref «民法».«人») → Option Date
attribute [provision "52_15/1", term "法令" context "法令若しくは" en "laws and regulations (has violated them)"] «銀行法».«第五十二条の十五の事実».«第五十二条の十五_法令に違反した»
attribute [provision "52_15/1", term "法令に基づく内閣総理大臣の処分に違反した" en "has violated a disposition of the Prime Minister under laws and regulations"] «銀行法».«第五十二条の十五の事実».«第五十二条の十五_法令に基づく内閣総理大臣の処分に違反した»
attribute [provision "52_15/2", term "第五十二条の九第一項又は第二項ただし書の認可を取り消され" actor "内閣総理大臣" en "has had the authorization under Article 52-9(1) or the proviso to Article 52-9(2) revoked (its date)"] «銀行法».«第五十二条の十五の事実».«第五十二条の十五第一項により認可を取り消された日»
attribute [provision "52_15/1", term "公益を害する行為をした" en "has committed an act harmful to the public interest"] «銀行法».«第五十二条の十五の事実».«第五十二条の十五_公益を害する行為をした»
attribute [provision "52_15/1", term "監督上必要な措置" en "measures necessary for supervision"] «銀行法».«第五十二条の十五の事実».«第五十二条の十五_命ずる措置が監督上必要である»
attribute [provision "52_15/2", term "内閣総理大臣が指定する期間" actor "内閣総理大臣" en "the period designated by the Prime Minister (its last day)"] «銀行法».«第五十二条の十五の事実».«第五十二条の十五第二項の内閣総理大臣が指定する期間の末日»
attribute [provision "52_15/2", term "所要の措置を講じ" en "took the necessary measures (date)"] «銀行法».«第五十二条の十五の事実».«第五十二条の十五第二項の措置を講じた日»

/-! ## 権限 -/

/-- 第一項: 銀行主要株主に対し監督上必要な措置を命ずる内閣総理大臣の権限。 -/
@[provision "52_15/1", term "当該銀行主要株主に対し監督上必要な措置を命じ"
    en "order the bank major shareholder to take measures necessary for supervision"]
def «第五十二条の十五第一項の命令の権限» : Ref «権限» := named% "銀行法第五十二条の十五第一項の命令"

/-- 第一項: 銀行主要株主の第五十二条の九第一項又は第二項ただし書の認可を取り消す内閣総理大臣の権限。 -/
@[provision "52_15/1", term "当該銀行主要株主の第五十二条の九第一項若しくは第二項ただし書の認可を取り消すことができる"
    en "may revoke the authorization of the bank major shareholder under Article 52-9(1) or the proviso to Article 52-9(2)"]
def «第五十二条の十五第一項の認可の取消しの権限» : Ref «権限» :=
  named% "銀行法第五十二条の十五第一項の認可の取消し"

/-! ## 第一項 -/

/-- 第一項: 公益を害する行為をした。 -/
@[provision "52_15/1", term "公益を害する行為"
    en "act harmful to the public interest" status "open"]
def «第五十二条の十五_公益を害する行為» (w : «第五十二条の十五の事実») («銀行主要株主» : Ref «民法».«人») : Prop :=
  w.«第五十二条の十五_公益を害する行為をした» «銀行主要株主» = true

instance (w : «第五十二条の十五の事実») (p : Ref «民法».«人») : Decidable («第五十二条の十五_公益を害する行為» w p) := by
  unfold «第五十二条の十五_公益を害する行為»; infer_instance

/-- 第一項: 監督上必要な措置。 -/
@[provision "52_15/1", term "監督上必要な措置"
    en "measures necessary for supervision" status "open"]
def «第五十二条の十五_監督上必要な措置» (w : «第五十二条の十五の事実»)
    («銀行主要株主» «当該銀行» : Ref «民法».«人») : Prop :=
  w.«第五十二条の十五_命ずる措置が監督上必要である» «銀行主要株主» «当該銀行» = true

instance (w : «第五十二条の十五の事実») (p b : Ref «民法».«人») :
    Decidable («第五十二条の十五_監督上必要な措置» w p b) := by
  unfold «第五十二条の十五_監督上必要な措置»; infer_instance

/-- 第一項: 銀行主要株主が法令若しくは法令に基づく内閣総理大臣の処分に違反したとき又は公益を害する
行為をしたとき。 -/
@[provision "52_15/1", term "銀行主要株主が法令若しくは法令に基づく内閣総理大臣の処分に違反したとき又は公益を害する行為をしたとき" en "when a bank major shareholder has violated laws and regulations or a disposition of the Prime Minister based on laws and regulations, or has committed an act harmful to the public interest"]
def «第五十二条の十五第一項の事由» (w : «第五十二条の十五の事実») («銀行主要株主» «当該銀行» : Ref «民法».«人») :
    Prop :=
  «銀行法».«銀行主要株主» w.«to銀行主要株主の事実» «銀行主要株主» «当該銀行» ∧
  (w.«第五十二条の十五_法令に違反した» «銀行主要株主» = true ∨
    w.«第五十二条の十五_法令に基づく内閣総理大臣の処分に違反した» «銀行主要株主» = true ∨
    «第五十二条の十五_公益を害する行為» w «銀行主要株主»)

instance (w : «第五十二条の十五の事実») (p b : Ref «民法».«人») : Decidable («第五十二条の十五第一項の事由» w p b) := by
  unfold «第五十二条の十五第一項の事由»; infer_instance

/-- 第一項後段: 第五十二条の九第一項の認可のうち設立に係るものは、当該認可を受けて設立された会社その他の
法人である銀行主要株主に対して与えられているものとみなす。したがつて取り消すことができる認可は、当該
銀行主要株主が同項の認可を受けて設立され、又は同項若しくは同条第二項ただし書の認可を受けていることである。 -/
@[provision "52_15/1", term "この場合において、同条第一項の認可のうち設立に係るものは、当該認可を受けて設立された会社その他の法人である銀行主要株主に対して与えられているものとみなす" en "In this case, an authorization under paragraph (1) of that Article relating to incorporation is deemed to have been granted to the bank major shareholder that is a company or other juridical person incorporated with that authorization"]
def «第五十二条の十五_取り消すことができる認可を受けている» (w : «第五十二条の十五の事実»)
    («銀行主要株主» «当該銀行» : Ref «民法».«人») : Prop :=
  «第五十二条の九の認可を受けている» w.«to銀行主要株主の事実» «銀行主要株主» «当該銀行»

instance (w : «第五十二条の十五の事実») (p b : Ref «民法».«人») :
    Decidable («第五十二条の十五_取り消すことができる認可を受けている» w p b) := by
  unfold «第五十二条の十五_取り消すことができる認可を受けている»; infer_instance

/-- 第一項: 内閣総理大臣は、銀行主要株主が法令若しくは法令に基づく内閣総理大臣の処分に違反したとき又は
公益を害する行為をしたときは、当該銀行主要株主に対し監督上必要な措置を命じ、又は当該銀行主要株主の
第五十二条の九第一項若しくは第二項ただし書の認可を取り消すことができる。 -/
@[provision "52_15/1", term "内閣総理大臣は、銀行主要株主が法令若しくは法令に基づく内閣総理大臣の処分に違反したとき又は公益を害する行為をしたときは、当該銀行主要株主に対し監督上必要な措置を命じ、又は当該銀行主要株主の第五十二条の九第一項若しくは第二項ただし書の認可を取り消すことができる"
    en "When a bank major shareholder has violated laws and regulations or a disposition of the Prime Minister based on laws and regulations, or has committed an act harmful to the public interest, the Prime Minister may order it to take measures necessary for supervision, or revoke its authorization under Article 52-9(1) or the proviso to Article 52-9(2)"]
def «第五十二条の十五第一項の処分をすることができる» (w : «第五十二条の十五の事実»)
    («銀行主要株主» «当該銀行» : Ref «民法».«人») (d : «第五十二条の十五第一項の処分») : Prop :=
  «第五十二条の十五第一項の事由» w «銀行主要株主» «当該銀行» ∧
  match d with
  | .«監督上必要な措置の命令» => «第五十二条の十五_監督上必要な措置» w «銀行主要株主» «当該銀行»
  | .«認可の取消し» => «第五十二条の十五_取り消すことができる認可を受けている» w «銀行主要株主» «当該銀行»

instance (w : «第五十二条の十五の事実») (p b : Ref «民法».«人») (d : «第五十二条の十五第一項の処分») :
    Decidable («第五十二条の十五第一項の処分をすることができる» w p b d) := by
  unfold «第五十二条の十五第一項の処分をすることができる»; split <;> infer_instance

/-- 第一項: 処分をする行政機関（第五十九条により、その権限を行う行政機関）。処分の相手方は当該銀行主要株主で
ある。 -/
@[provision "52_15/1", term "内閣総理大臣" context "内閣総理大臣は" en "the Prime Minister (the organ exercising the power under Article 59)"]
def «第五十二条の十五第一項の処分をする行政機関» (w : «第五十二条の十五の事実») («銀行主要株主» : Ref «民法».«人»)
    (d : «第五十二条の十五第一項の処分») : Ref «国家行政組織法».«行政機関» :=
  «権限を行う行政機関» w.«to権限の委任の事実»
    (match d with
      | .«監督上必要な措置の命令» => «第五十二条の十五第一項の命令の権限»
      | .«認可の取消し» => «第五十二条の十五第一項の認可の取消しの権限») «銀行主要株主»

/-! ## 第二項 -/

/-- 第二項: 前項の規定により第五十二条の九第一項又は第二項ただし書の認可を取り消された（第一項の
取消しの要件を満たして取り消された。）。 -/
@[provision "52_15/2", term "前項の規定により第五十二条の九第一項又は第二項ただし書の認可を取り消された"
    en "has had the authorization under Article 52-9(1) or the proviso to Article 52-9(2) revoked under the preceding paragraph"]
def «第五十二条の十五第一項の規定により認可を取り消された» (w : «第五十二条の十五の事実»)
    («銀行主要株主» «当該銀行» : Ref «民法».«人») : Prop :=
  (w.«第五十二条の十五第一項により認可を取り消された日» «銀行主要株主» «当該銀行»).isSome ∧
  «第五十二条の十五第一項の処分をすることができる» w «銀行主要株主» «当該銀行» .«認可の取消し»

instance (w : «第五十二条の十五の事実») (p b : Ref «民法».«人») :
    Decidable («第五十二条の十五第一項の規定により認可を取り消された» w p b) := by
  unfold «第五十二条の十五第一項の規定により認可を取り消された»; infer_instance

/-- 第二項: 措置により銀行の主要株主基準値以上の数の議決権の保有者でなくなつた（前項の規定により認可を
取り消された者が講じた措置であつて、措置を講じた後の状況において当該銀行の主要株主基準値以上の数の議決権の
保有者でないもの）。 -/
@[provision "52_15/2", term "銀行の主要株主基準値以上の数の議決権の保有者でなくなる" en "ceases to hold voting rights at or above the major shareholder threshold of the bank"]
def «第五十二条の十五第二項の措置が講じられた» (w : «第五十二条の十五の事実»)
    («措置を講じた後» : «銀行主要株主の事実») («銀行主要株主» «当該銀行» : Ref «民法».«人») : Prop :=
  «第五十二条の十五第一項の規定により認可を取り消された» w «銀行主要株主» «当該銀行» ∧
  ¬ «銀行の主要株主基準値以上の数の議決権の保有者» «措置を講じた後» «銀行主要株主» «当該銀行»

instance (w : «第五十二条の十五の事実») (v : «銀行主要株主の事実») (p b : Ref «民法».«人») :
    Decidable («第五十二条の十五第二項の措置が講じられた» w v p b) := by
  unfold «第五十二条の十五第二項の措置が講じられた»; infer_instance

/-- 第二項: 銀行主要株主は、前項の規定により第五十二条の九第一項又は第二項ただし書の認可を取り消された
ときは、内閣総理大臣が指定する期間内に銀行の主要株主基準値以上の数の議決権の保有者でなくなるよう、
所要の措置を講じなければならない。期間は取消しの日から指定された末日までとする。銀行主要株主が負い、特定の
者に対して負うものではない。 -/
@[provision "52_15/2", term "銀行主要株主は、前項の規定により第五十二条の九第一項又は第二項ただし書の認可を取り消されたときは、内閣総理大臣が指定する期間内に銀行の主要株主基準値以上の数の議決権の保有者でなくなるよう、所要の措置を講じなければならない"
    en "When its authorization under Article 52-9(1) or the proviso to Article 52-9(2) has been revoked under the preceding paragraph, a bank major shareholder must take the necessary measures to cease, within the period designated by the Prime Minister, to hold voting rights at or above the major shareholder threshold of the bank"]
def «第五十二条の十五第二項の措置を講ずる義務» (w : «第五十二条の十五の事実»)
    («銀行主要株主» «当該銀行» : Ref «民法».«人») : Option (Duty «民法».«人» «国家行政組織法».«行政機関») :=
  if «第五十二条の十五第一項の規定により認可を取り消された» w «銀行主要株主» «当該銀行» then
    (w.«第五十二条の十五第一項により認可を取り消された日» «銀行主要株主» «当該銀行»).map fun t =>
      { obligor := .person «銀行主要株主», owedTo := .none,
        deadline := .between t
          (w.«第五十二条の十五第二項の内閣総理大臣が指定する期間の末日» «銀行主要株主» «当該銀行») }
  else none

/-- 第二項: 内閣総理大臣が指定する期間内に銀行の主要株主基準値以上の数の議決権の保有者でなくなるよう、所要の措置を
講じた（措置を講ずる義務が果たされた。義務が生じない場合を含む。）。 -/
@[provision "52_15/2", term "内閣総理大臣が指定する期間内に銀行の主要株主基準値以上の数の議決権の保有者でなくなるよう、所要の措置を講じ"
    en "took the necessary measures to cease, within the period designated by the Prime Minister, to hold voting rights at or above the major shareholder threshold of the bank"]
def «第五十二条の十五第二項の措置を講ずる義務を果たした» (w : «第五十二条の十五の事実»)
    («措置を講じた後» : «銀行主要株主の事実») («銀行主要株主» «当該銀行» : Ref «民法».«人») : Prop :=
  ∀ d ∈ («第五十二条の十五第二項の措置を講ずる義務» w «銀行主要株主» «当該銀行»).toList,
    ∃ m ∈ (w.«第五十二条の十五第二項の措置を講じた日» «銀行主要株主» «当該銀行»).toList,
      «第五十二条の十五第二項の措置が講じられた» w «措置を講じた後» «銀行主要株主» «当該銀行» ∧
      d.deadline.metBy m false = true

instance (w : «第五十二条の十五の事実») (v : «銀行主要株主の事実») (p b : Ref «民法».«人») :
    Decidable («第五十二条の十五第二項の措置を講ずる義務を果たした» w v p b) := by
  unfold «第五十二条の十五第二項の措置を講ずる義務を果たした»; infer_instance

end «銀行法»
