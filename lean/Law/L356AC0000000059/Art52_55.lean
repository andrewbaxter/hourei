import Horei
import Law.L356AC0000000059.Art2
import Law.L356AC0000000059.Art59

/-! # 銀行法 第五十二条の五十五（業務改善命令等）

* 第一項: 内閣総理大臣は、銀行代理業者の業務又は財産の状況に照らして、当該銀行代理業者の銀行代理業の健全
  かつ適切な運営を確保するため必要があると認めるときは、当該銀行代理業者に対し、その必要の限度において、
  業務の内容及び方法の変更その他監督上必要な措置を命ずることができる。

関係による符号化（`Horei.Relation`）:
* 銀行代理業者は人（`Ref «民法».«人»`、規定の引数 `«銀行代理業者»`）であり、第二条第十五項の
  `«銀行代理業者»` でその人について判断する（旧符号化は `«関係者»` の中の `«主体»` で判断していた。）。
* 一の命令は実体（`«第五十二条の五十五の命令»`）であり、その相手方（人）、業務又は財産の状況に照らしたか、内閣総理大臣が
  必要があると認めたか、必要の限度においてするか、命ずる措置とそれが監督上必要であるかは、その命令についての
  事実である（状況 `«第五十二条の五十五の命令の事実»`）。命令の相手方は、運営の確保が問題となる当該銀行代理業者
  でなければならない（旧符号化は二つの `«主体»` の番号を比べていた。）。
* 「必要があると認める」「その必要の限度において」「監督上必要な措置」は判断を要する事項（`status "open"`）
  として入力とする。
* 本条は内閣総理大臣の権限（「できる」）であり、命令をすることができるかを `Prop` で表す。権限は定数
  `«第五十二条の五十五の命令の権限»` であり、命令をする行政機関は第五十九条の `«権限を行う行政機関»` による。
  命令に違反した場合の罰則は罰則の条にあり、本条では符号化しない。
-/

open Horei

namespace «銀行法»

instrument "356AC0000000059" "356AC0000000059_20260812_508AC0000000064" "法律" "銀行法"

/-! ## 事実 -/

/-- 第一項: 命ずる措置。 -/
@[provision "52_55/1", term "業務の内容及び方法の変更その他監督上必要な措置" en "changes to the content and methods of business or other measures necessary for supervision"]
inductive «第五十二条の五十五の命ずる措置» where
  /-- 業務の内容及び方法の変更。 -/
  | «業務の内容及び方法の変更»
  /-- その他の措置（監督上必要なものであるかは別に問う。）。 -/
  | «その他の措置»
  deriving Repr, DecidableEq
attribute [provision "52_55/1", term "業務の内容及び方法の変更" en "changes to the content and methods of business"] «銀行法».«第五十二条の五十五の命ずる措置».«業務の内容及び方法の変更»
attribute [provision "52_55/1", term "その他監督上必要な措置" en "other measures necessary for supervision"] «銀行法».«第五十二条の五十五の命ずる措置».«その他の措置»

/-- 第一項: 内閣総理大臣の一の業務改善命令。 -/
@[provision "52_55/1", term "業務の内容及び方法の変更その他監督上必要な措置を命ずる"
    en "ordering changes to the content and methods of business or other measures necessary for supervision", entity]
structure «第五十二条の五十五の命令» where
  deriving Repr, DecidableEq

/-- 第五十二条の五十五の判断に必要な、業務改善命令に関する事実（命令ごと）。 -/
@[provision "52_55/1", situation]
structure «第五十二条の五十五の命令の事実» extends «銀行代理業の事実», «権限の委任の事実» where
  /-- その命令の相手方。 -/
  «第五十二条の五十五_命令の相手方» : Ref «第五十二条の五十五の命令» → Ref «民法».«人»
  /-- その命令について、銀行代理業者の業務又は財産の状況に照らして必要があると認めたか。 -/
  «第五十二条の五十五_業務又は財産の状況に照らした» : Ref «第五十二条の五十五の命令» → Bool
  /-- 内閣総理大臣が、当該状況に照らして、当該銀行代理業者の銀行代理業の健全かつ適切な運営を確保するため
  必要があると認めたか（判断を要する事項）。 -/
  «第五十二条の五十五_銀行代理業の健全かつ適切な運営を確保するため必要があると認めた» :
    Ref «第五十二条の五十五の命令» → Bool
  /-- その命令が、その必要の限度においてするものであるか（判断を要する事項）。 -/
  «第五十二条の五十五_命令がその必要の限度においてのものである» : Ref «第五十二条の五十五の命令» → Bool
  /-- その命令が命ずる措置。 -/
  «第五十二条の五十五_命ずる措置» : Ref «第五十二条の五十五の命令» → «第五十二条の五十五の命ずる措置»
  /-- 命ずる措置が監督上必要なものであるか（判断を要する事項）。業務の内容及び方法の変更以外の措置に
  限つて問う。 -/
  «第五十二条の五十五_命ずる措置が監督上必要である» : Ref «第五十二条の五十五の命令» → Bool
attribute [provision "52_55/1", term "当該銀行代理業者に対し" en "against that bank agent"] «銀行法».«第五十二条の五十五の命令の事実».«第五十二条の五十五_命令の相手方»
attribute [provision "52_55/1", term "銀行代理業者の業務又は財産の状況に照らして" en "in light of the status of the bank agent's business or assets"] «銀行法».«第五十二条の五十五の命令の事実».«第五十二条の五十五_業務又は財産の状況に照らした»
attribute [provision "52_55/1", term "当該銀行代理業者の銀行代理業の健全かつ適切な運営を確保するため必要があると認める" actor "内閣総理大臣" en "deems it necessary to ensure the sound and appropriate operation of that bank agent's bank agency services" status "open"] «銀行法».«第五十二条の五十五の命令の事実».«第五十二条の五十五_銀行代理業の健全かつ適切な運営を確保するため必要があると認めた»
attribute [provision "52_55/1", term "その必要の限度において" en "to the extent necessary" status "open"] «銀行法».«第五十二条の五十五の命令の事実».«第五十二条の五十五_命令がその必要の限度においてのものである»
attribute [provision "52_55/1", term "業務の内容及び方法の変更その他監督上必要な措置" en "the measure ordered"] «銀行法».«第五十二条の五十五の命令の事実».«第五十二条の五十五_命ずる措置»
attribute [provision "52_55/1", term "監督上必要な措置" en "measures necessary for supervision" status "open"] «銀行法».«第五十二条の五十五の命令の事実».«第五十二条の五十五_命ずる措置が監督上必要である»

/-! ## 権限 -/

/-- 第一項: 銀行代理業者に対し、業務の内容及び方法の変更その他監督上必要な措置を命ずる内閣総理大臣の権限。 -/
@[provision "52_55/1", term "当該銀行代理業者に対し、その必要の限度において、業務の内容及び方法の変更その他監督上必要な措置を命ずることができる"
    en "may order that bank agent, to the extent necessary, to change the content and methods of its business or take other measures necessary for supervision"]
def «第五十二条の五十五の命令の権限» : Ref «権限» := named% "銀行法第五十二条の五十五の命令"

/-! ## 第一項 -/

/-- 第一項: 銀行代理業者の業務又は財産の状況に照らして、当該銀行代理業者の銀行代理業の健全かつ適切な運営を
確保するため必要があると認めるとき（判断を要する事項）。 -/
@[provision "52_55/1",
    term "銀行代理業者の業務又は財産の状況に照らして、当該銀行代理業者の銀行代理業の健全かつ適切な運営を確保するため必要があると認めるとき" actor "内閣総理大臣" en "deems it necessary, in light of the bank agent's business or financial condition, to ensure the sound and appropriate operation of its bank agency services" status "open"]
def «第五十二条の五十五の必要があると認める» (w : «第五十二条の五十五の命令の事実»)
    («命令» : Ref «第五十二条の五十五の命令») : Prop :=
  w.«第五十二条の五十五_業務又は財産の状況に照らした» «命令» = true ∧
  w.«第五十二条の五十五_銀行代理業の健全かつ適切な運営を確保するため必要があると認めた» «命令» = true

instance (w : «第五十二条の五十五の命令の事実») (o : Ref «第五十二条の五十五の命令») :
    Decidable («第五十二条の五十五の必要があると認める» w o) := by
  unfold «第五十二条の五十五の必要があると認める»; infer_instance

/-- 第一項: その必要の限度において（判断を要する事項）。 -/
@[provision "52_55/1", term "その必要の限度において"
    en "to the extent necessary" status "open"]
def «第五十二条の五十五の必要の限度において» (w : «第五十二条の五十五の命令の事実»)
    («命令» : Ref «第五十二条の五十五の命令») : Prop :=
  w.«第五十二条の五十五_命令がその必要の限度においてのものである» «命令» = true

instance (w : «第五十二条の五十五の命令の事実») (o : Ref «第五十二条の五十五の命令») :
    Decidable («第五十二条の五十五の必要の限度において» w o) := by
  unfold «第五十二条の五十五の必要の限度において»; infer_instance

/-- 第一項: 監督上必要な措置（判断を要する事項）。業務の内容及び方法の変更は、その例示として常に含まれる。 -/
@[provision "52_55/1", term "監督上必要な措置"
    en "measures necessary for supervision" status "open"]
def «第五十二条の五十五の監督上必要な措置» (w : «第五十二条の五十五の命令の事実»)
    («命令» : Ref «第五十二条の五十五の命令») : Prop :=
  w.«第五十二条の五十五_命ずる措置» «命令» = .«業務の内容及び方法の変更» ∨
  w.«第五十二条の五十五_命ずる措置が監督上必要である» «命令» = true

instance (w : «第五十二条の五十五の命令の事実») (o : Ref «第五十二条の五十五の命令») :
    Decidable («第五十二条の五十五の監督上必要な措置» w o) := by
  unfold «第五十二条の五十五の監督上必要な措置»; infer_instance

/-- 第一項: 内閣総理大臣は、銀行代理業者の業務又は財産の状況に照らして、当該銀行代理業者の銀行代理業の健全
かつ適切な運営を確保するため必要があると認めるときは、当該銀行代理業者に対し、その必要の限度において、業務の
内容及び方法の変更その他監督上必要な措置を命ずることができる。 -/
@[provision "52_55/1", term "内閣総理大臣は、銀行代理業者の業務又は財産の状況に照らして、当該銀行代理業者の銀行代理業の健全かつ適切な運営を確保するため必要があると認めるときは、当該銀行代理業者に対し、その必要の限度において、業務の内容及び方法の変更その他監督上必要な措置を命ずることができる"
    en "the Prime Minister may, when deeming it necessary, in light of the status of a bank agent's business or assets, to ensure the sound and appropriate operation of that bank agent's bank agency services, order that bank agent, to the extent necessary, to change the content and methods of its business or take other measures necessary for supervision"]
def «第五十二条の五十五_監督上必要な措置を命ずることができる» (w : «第五十二条の五十五の命令の事実»)
    («銀行代理業者» : Ref «民法».«人») («命令» : Ref «第五十二条の五十五の命令») : Prop :=
  «銀行法».«銀行代理業者» w.«to銀行代理業の事実» «銀行代理業者» ∧
  w.«第五十二条の五十五_命令の相手方» «命令» = «銀行代理業者» ∧
  «第五十二条の五十五の必要があると認める» w «命令» ∧
  «第五十二条の五十五の必要の限度において» w «命令» ∧
  «第五十二条の五十五の監督上必要な措置» w «命令»

instance (w : «第五十二条の五十五の命令の事実») (p : Ref «民法».«人») (o : Ref «第五十二条の五十五の命令») :
    Decidable («第五十二条の五十五_監督上必要な措置を命ずることができる» w p o) := by
  unfold «第五十二条の五十五_監督上必要な措置を命ずることができる»; infer_instance

/-- 第一項: 措置を命ずる行政機関（第五十九条により、命令の権限を行う行政機関）。 -/
@[provision "52_55/1", term "内閣総理大臣" en "the Prime Minister (the organ exercising the power under Article 59)"]
def «第五十二条の五十五_措置を命ずる行政機関» (w : «第五十二条の五十五の命令の事実»)
    («銀行代理業者» : Ref «民法».«人») : Ref «国家行政組織法».«行政機関» :=
  «権限を行う行政機関» w.«to権限の委任の事実» «第五十二条の五十五の命令の権限» «銀行代理業者»

end «銀行法»
