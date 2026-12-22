import Horei
import Law.L129AC0000000089.Persons
import Law.L323AC0000000120.Organs
import Law.L356AC0000000059.Art2
import Law.L356AC0000000059.Art52_34
import Law.L356AC0000000059.Art52_84
import Law.L356AC0000000059.Art59

/-! # 銀行法 第二十七条（免許の取消し等）

内閣総理大臣は、銀行が法令、定款若しくは法令に基づく内閣総理大臣の処分に違反したとき又は公益を
害する行為をしたときは、当該銀行に対し、その業務の全部若しくは一部の停止若しくは取締役、執行役、
会計参与、監査役若しくは会計監査人の解任を命じ、又は第四条第一項の免許を取り消すことができる。

* 銀行であることと第四条第一項の免許を受けていることは第二条第一項の `«銀行»`
  （`«第四条第一項の免許を受けている»`）による。
* 業務の停止の範囲は第五十二条の八十四の `«停止の範囲»`、解任を命ずる役員等の別は第五十二条の
  三十四の `«第五十二条の三十四の解任の対象»`（同じ五つの役員等を列挙する。）を用いる。
* 「公益を害する行為」は判断を要する事項（`status "open"`）。
* 第二十八条は本条による業務停止命令を参照する。本条の `«第二十七条の処分をすることができる»` がその判断である。

読み方（関係による符号化。`Horei.Relation`）:

* 銀行と、解任を命ずる役員等は人（`Ref «民法».«人»`）であり、規定は処分の相手方を `«銀行»` として受け取る。
  状況 `«第二十七条の事実»` は内閣総理大臣が処分をする時の状況であり、第二条の銀行の事実、人の事実（法人における
  地位）、第五十九条の権限の委任の事実を拡張する。法令違反等は銀行の事実とした（旧符号化は一の銀行の記録の中の
  `«主体»` と Bool を持つていた。）。
* 役員等の解任の命令は解任を命ずる人とその役員等の別を持つ。解任を命ずることができるのは、当該銀行において
  その別の地位（`«民法».«人の事実».«就いている地位»`）に就いている者についてである（旧符号化は役員等の別だけを持ち、
  その者が当該銀行の役員等であるかを判断しなかつた。第五十二条の三十四と同じ判定。）。
* 命令・取消しは内閣総理大臣の権限（定数）であり、処分をする行政機関は第五十九条の `«権限を行う行政機関»`
  による。
-/

-- lint: allow party 27/1 本項の「当該銀行」は法令等に違反し又は公益を害する行為をした同項冒頭の銀行を指し返すだけで、«第三十七条_事項に係る銀行»（第三十七条の認可事項の決議・合併の当事者である銀行）とは無関係。

open Horei

namespace «銀行法»

instrument "356AC0000000059" "356AC0000000059_20260812_508AC0000000064" "法律" "銀行法"

/-! ## 処分と権限 -/

/-- 第二十七条: 内閣総理大臣がする処分又は命令。 -/
@[provision "27/1", term "その業務の全部若しくは一部の停止若しくは取締役、執行役、会計参与、監査役若しくは会計監査人の解任を命じ、又は第四条第一項の免許を取り消すことができる"
    en "may order suspension of all or part of its business or dismissal of directors, executive officers, accounting advisors, company auditors or financial auditors, or revoke the licence under Article 4(1)"]
inductive «第二十七条の処分» where
  /-- 当該銀行に対し、その業務の全部又は一部の停止を命ずること。 -/
  | «業務の停止の命令» («第二十七条の業務の停止の範囲» : «停止の範囲»)
  /-- 当該銀行に対し、その取締役、執行役、会計参与、監査役又は会計監査人である者の解任を命ずること。 -/
  | «役員等の解任の命令» («解任を命ずる者» : Ref «民法».«人»)
      («第二十七条の解任を命ずる役員等の別» : «第五十二条の三十四の解任の対象»)
  /-- 当該銀行の第四条第一項の免許を取り消すこと。 -/
  | «免許の取消し»
  deriving Repr, DecidableEq
attribute [provision "27/1", term "その業務の全部若しくは一部の停止" en "suspension of all or part of its business"] «銀行法».«第二十七条の処分».«業務の停止の命令»
attribute [provision "27/1", term "取締役、執行役、会計参与、監査役若しくは会計監査人の解任を命じ" en "ordering dismissal of a director, executive officer, accounting advisor, company auditor or financial auditor"] «銀行法».«第二十七条の処分».«役員等の解任の命令»
attribute [provision "27/1", term "第四条第一項の免許を取り消す" en "revoking the licence under Article 4(1)"] «銀行法».«第二十七条の処分».«免許の取消し»

/-- 第二十七条: 銀行に対し業務の全部若しくは一部の停止又は役員等の解任を命ずる内閣総理大臣の権限。 -/
@[provision "27/1", term "その業務の全部若しくは一部の停止若しくは取締役、執行役、会計参与、監査役若しくは会計監査人の解任を命じ"
    en "order suspension of all or part of its business or dismissal of directors, executive officers, accounting advisors, company auditors or financial auditors"]
def «第二十七条の命令の権限» : Ref «権限» := named% "銀行法第二十七条の命令"

/-- 第二十七条: 銀行の第四条第一項の免許を取り消す内閣総理大臣の権限。 -/
@[provision "27/1", term "第四条第一項の免許を取り消すことができる"
    en "may revoke the licence under Article 4(1)"]
def «第二十七条の免許の取消しの権限» : Ref «権限» := named% "銀行法第二十七条の免許の取消し"

/-! ## 事実 -/

/-- 第二十七条の判断に必要な、内閣総理大臣が処分をする時の状況（銀行であるか、法人における地位、権限の委任）と、
銀行の法令違反等に関する事実。 -/
@[provision "27/1", situation]
structure «第二十七条の事実» extends «銀行の事実», «民法».«人の事実», «権限の委任の事実» where
  /-- その者が法令に違反したか。 -/
  «第二十七条_法令に違反した» : Ref «民法».«人» → Bool
  /-- その者が定款に違反したか。 -/
  «第二十七条_定款に違反した» : Ref «民法».«人» → Bool
  /-- その者が法令に基づく内閣総理大臣の処分に違反したか。 -/
  «第二十七条_法令に基づく内閣総理大臣の処分に違反した» : Ref «民法».«人» → Bool
  /-- その者が公益を害する行為をしたか（判断を要する事項）。 -/
  «第二十七条_公益を害する行為をした» : Ref «民法».«人» → Bool
attribute [provision "27/1", term "法令" en "laws and regulations (has violated them)"] «銀行法».«第二十七条の事実».«第二十七条_法令に違反した»
attribute [provision "27/1", term "定款" en "the articles of incorporation (has violated them)"] «銀行法».«第二十七条の事実».«第二十七条_定款に違反した»
attribute [provision "27/1", term "法令に基づく内閣総理大臣の処分" en "a disposition of the Prime Minister based on laws and regulations (has violated it)"] «銀行法».«第二十七条の事実».«第二十七条_法令に基づく内閣総理大臣の処分に違反した»
attribute [provision "27/1", term "公益を害する行為をした" en "has committed an act harmful to the public interest"] «銀行法».«第二十七条の事実».«第二十七条_公益を害する行為をした»

/-! ## 第二十七条 -/

/-- 第二十七条: 公益を害する行為をした（判断を要する事項）。 -/
@[provision "27/1", term "公益を害する行為" en "act harmful to the public interest"
    status "open"]
def «第二十七条_公益を害する行為» (w : «第二十七条の事実») («銀行» : Ref «民法».«人») : Prop :=
  w.«第二十七条_公益を害する行為をした» «銀行» = true

instance (w : «第二十七条の事実») (p : Ref «民法».«人») : Decidable («第二十七条_公益を害する行為» w p) := by
  unfold «第二十七条_公益を害する行為»; infer_instance

/-- 第二十七条: 銀行が法令、定款若しくは法令に基づく内閣総理大臣の処分に違反したとき又は公益を
害する行為をしたとき。 -/
@[provision "27/1", term "銀行が法令、定款若しくは法令に基づく内閣総理大臣の処分に違反したとき又は公益を害する行為をしたとき" en "has violated laws and regulations, the articles of incorporation or a disposition of the Prime Minister based on laws and regulations, or has committed an act harmful to the public interest"]
def «第二十七条の事由» (w : «第二十七条の事実») («銀行» : Ref «民法».«人») : Prop :=
  «銀行法».«銀行» w.«to銀行の事実» «銀行» ∧
  (w.«第二十七条_法令に違反した» «銀行» = true ∨ w.«第二十七条_定款に違反した» «銀行» = true ∨
    w.«第二十七条_法令に基づく内閣総理大臣の処分に違反した» «銀行» = true ∨
    «第二十七条_公益を害する行為» w «銀行»)

instance (w : «第二十七条の事実») (p : Ref «民法».«人») : Decidable («第二十七条の事由» w p) := by
  unfold «第二十七条の事由»; infer_instance

/-- 第二十七条: その者が当該銀行の取締役、執行役、会計参与、監査役又は会計監査人（その別の地位に就いている者）
である。 -/
@[provision "27/1", term "取締役、執行役、会計参与、監査役若しくは会計監査人"
    en "director, executive officer, accounting advisor, company auditor or financial auditor (of that bank)"]
def «第二十七条_解任を命ずることができる役員等» (w : «第二十七条の事実»)
    («銀行» «解任を命ずる者» : Ref «民法».«人») (k : «第五十二条の三十四の解任の対象») : Prop :=
  (match k with
    | .«取締役» => («民法».«法人における地位».«取締役»)
    | .«執行役» => .«執行役»
    | .«会計参与» => .«会計参与»
    | .«監査役» => .«監査役»
    | .«会計監査人» => .«会計監査人» : «民法».«法人における地位») ∈ w.«就いている地位» «銀行» «解任を命ずる者»

instance (w : «第二十七条の事実») (p r : Ref «民法».«人») (k : «第五十二条の三十四の解任の対象») :
    Decidable («第二十七条_解任を命ずることができる役員等» w p r k) := by
  unfold «第二十七条_解任を命ずることができる役員等»; infer_instance

/-- 第二十七条: 内閣総理大臣は、銀行が法令、定款若しくは法令に基づく内閣総理大臣の処分に違反した
とき又は公益を害する行為をしたときは、当該銀行に対し、その業務の全部若しくは一部の停止若しくは
取締役、執行役、会計参与、監査役若しくは会計監査人の解任を命じ、又は第四条第一項の免許を取り消す
ことができる。免許の取消しは当該銀行が同項の免許を受けていることを前提とし、これは銀行である
こと（第二条第一項）に含まれる。解任は当該銀行のその役員等である者について命ずる。 -/
@[provision "27/1", term "内閣総理大臣は、銀行が法令、定款若しくは法令に基づく内閣総理大臣の処分に違反したとき又は公益を害する行為をしたときは、当該銀行に対し、その業務の全部若しくは一部の停止若しくは取締役、執行役、会計参与、監査役若しくは会計監査人の解任を命じ、又は第四条第一項の免許を取り消すことができる"
    en "When a bank has violated laws and regulations, its articles of incorporation or a disposition of the Prime Minister based on laws and regulations, or has committed an act harmful to the public interest, the Prime Minister may order it to suspend all or part of its business or to dismiss directors etc., or revoke its licence under Article 4(1)"]
def «第二十七条の処分をすることができる» (w : «第二十七条の事実») («銀行» : Ref «民法».«人»)
    (d : «第二十七条の処分») : Prop :=
  «第二十七条の事由» w «銀行» ∧
  match d with
  | .«業務の停止の命令» _ => True
  | .«役員等の解任の命令» r k => «第二十七条_解任を命ずることができる役員等» w «銀行» r k
  | .«免許の取消し» => w.«第四条第一項の免許を受けている» «銀行» = true

instance (w : «第二十七条の事実») (p : Ref «民法».«人») (d : «第二十七条の処分») :
    Decidable («第二十七条の処分をすることができる» w p d) := by
  unfold «第二十七条の処分をすることができる»; split <;> infer_instance

/-- 第二十七条: 処分をする行政機関（第五十九条により、その権限を当該銀行について行う行政機関）。 -/
@[provision "27/1", term "内閣総理大臣" en "the Prime Minister (the organ exercising the power under Article 59)"]
def «第二十七条の処分をする行政機関» (w : «第二十七条の事実») («銀行» : Ref «民法».«人»)
    (d : «第二十七条の処分») : Ref «国家行政組織法».«行政機関» :=
  «権限を行う行政機関» w.«to権限の委任の事実»
    (match d with
      | .«業務の停止の命令» _ => «第二十七条の命令の権限»
      | .«役員等の解任の命令» _ _ => «第二十七条の命令の権限»
      | .«免許の取消し» => «第二十七条の免許の取消しの権限») «銀行»

end «銀行法»
