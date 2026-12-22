import Horei
import Law.L323AC0000000120.Organs
import Law.L336AC0000000159.Art35_18
import Law.L336AC0000000159.Art48

/-!
# 割賦販売法 第三十五条の二十四（改善命令等） — 認定割賦販売協会に対する改善命令と認定の取消し

* 認定割賦販売協会であるかを第三十五条の十八第二項の `«認定割賦販売協会»` で判断する。
* 第一項: 「認定業務の運営に関し改善が必要であると認めるとき」は経済産業大臣の評価であり、判断を要する事項
  （`status "open"`）の入力とする。命令は裁量（「できる」）なので、命ずることができる場合を
  `«第一項の命令をすることができる»` で、命令が本項の要件を満たすか（命ずることができる場合に、この法律の規定の
  施行に必要の限度において改善に必要な措置を命じたか）を `«第一項の命令が要件を満たす»` で判定する。「必要の
  限度において」「改善に必要な措置」は判断を要する事項の入力とする。
* 第二項: 「業務の運営がこの法律の規定若しくはこの法律に基づく命令又はこれらに基づく処分に違反している」は
  この法律の全体（及び命令・処分）への違反であり、一つの条の定義では決まらないので、違反していると認められるかを
  入力とする。取消しも裁量（「できる」）であり、取り消すことができる場合を定める。
* 聴聞の特例（第四十三条）、罰則（第五十一条の五）は他の条で定められる。

読み方（関係による符号化。`Horei.Relation`）:

* 協会は人（`Ref «民法».«人»`）であり、規定は状況と協会（その役割の語 `«認定割賦販売協会»` で名指す。）を受け取る
  （旧符号化は第三十五条の十八の協会の記録 `«協会の事実»` を受け取つていた。）。改善が必要であると認められるか、
  違反していると認められるかはその協会の事実であり、状況 `«第三十五条の二十四の事実»`（第三十五条の十八の
  `«認定割賦販売協会の事実»` と第四十八条の `«第四十八条の権限の事実»` を拡張する。）に置く。
* 一の改善命令は実体（`«改善命令»`）であり、必要の限度において改善に必要な措置を命じたかはその命令の事実とする。
* 命令と取消しは経済産業大臣の権限であり、権限は定数（`«改善命令の権限»`・`«認定の取消しの権限»`）とし、権限を行う
  行政機関は第四十八条の `«第四十八条_行使者»` で定める（`«命令をする行政機関»`・`«取消しをする行政機関»`）。
-/

open Horei

namespace «割賦販売法»

instrument "336AC0000000159" "336AC0000000159_20250601_504AC0000000068" "法律" "割賦販売法"

namespace «第三十五条の二十四»

/-! ## 事実 -/

/-- 第一項: 経済産業大臣が認定割賦販売協会に対してする一の改善命令。 -/
@[provision "35_24/1", term "その改善に必要な措置をとるべきことを命ずる" en "order to take the measures necessary for the improvement", entity]
structure «改善命令» where
  deriving Repr, DecidableEq

/-- 第一項・第二項の判断に必要な、協会とその業務の運営、改善命令に関する事実。認定割賦販売協会であるかは
第三十五条の十八の事実で、命令・取消しをする行政機関は第四十八条の事実で判断する。 -/
@[provision "35_24", situation]
structure «第三十五条の二十四の事実» extends «認定割賦販売協会の事実», «第四十八条の権限の事実» where
  /-- 第一項: その協会の認定業務の運営に関し改善が必要であると経済産業大臣が認めるか（判断を要する）。 -/
  «認定業務の運営に関し改善が必要であると認められる» : Ref «民法».«人» → Bool
  /-- 第二項: その協会の業務の運営がこの法律の規定若しくはこの法律に基づく命令又はこれらに基づく処分に違反して
  いると経済産業大臣が認めるか。 -/
  «業務の運営が法律の規定等に違反していると認められる» : Ref «民法».«人» → Bool
  /-- 第一項: 命令が命じた措置が、この法律の規定の施行に必要の限度において、認定業務の運営の改善に必要な措置で
  あるか（判断を要する）。 -/
  «必要の限度において改善に必要な措置を命じた» : Ref «改善命令» → Bool
attribute [provision "35_24/1", term "認定業務の運営に関し改善が必要であると認める" actor "経済産業大臣" en "finds that improvement is necessary in the operation of the certified services"] «割賦販売法».«第三十五条の二十四».«第三十五条の二十四の事実».«認定業務の運営に関し改善が必要であると認められる»
attribute [provision "35_24/2", term "業務の運営がこの法律の規定若しくはこの法律に基づく命令又はこれらに基づく処分に違反していると認める" actor "経済産業大臣" en "finds that its business operation violates the provisions of this Act, orders under this Act, or dispositions under them"] «割賦販売法».«第三十五条の二十四».«第三十五条の二十四の事実».«業務の運営が法律の規定等に違反していると認められる»
attribute [provision "35_24/1", term "この法律の規定の施行に必要の限度において" actor "経済産業大臣" en "to the extent necessary for the enforcement of the provisions of this Act"] «割賦販売法».«第三十五条の二十四».«第三十五条の二十四の事実».«必要の限度において改善に必要な措置を命じた»

/-! ## 第一項 改善命令 -/

/-- 第一項: 認定割賦販売協会に対しその改善に必要な措置をとるべきことを命ずる経済産業大臣の権限。 -/
@[provision "35_24/1", term "命ずる" en "order"]
def «改善命令の権限» : Ref «第四十八条の権限» := named% "割賦販売法第三十五条の二十四第一項の命令"

/-- 第一項: 認定業務の運営に関し改善が必要であると認めるとき（評価を要する概念）。 -/
@[provision "35_24/1", term "認定業務の運営に関し改善が必要である" actor "経済産業大臣"
    en "improvement is necessary in the operation of the certified services" status "open"]
def «認定業務の運営に関し改善が必要» (w : «第三十五条の二十四の事実») («認定割賦販売協会» : Ref «民法».«人») :
    Prop :=
  w.«認定業務の運営に関し改善が必要であると認められる» «認定割賦販売協会» = true

instance (w : «第三十五条の二十四の事実») (p : Ref «民法».«人») :
    Decidable («認定業務の運営に関し改善が必要» w p) := by
  unfold «認定業務の運営に関し改善が必要»; infer_instance

/-- 第一項: 経済産業大臣は、認定業務の運営に関し改善が必要であると認めるときは、認定割賦販売協会に対し、その
改善に必要な措置をとるべきことを命ずることができる（命ずるかどうかは裁量）。 -/
@[provision "35_24/1", term "認定業務の運営に関し改善が必要であると認めるとき" en "when finding that improvement is necessary in the operation of the certified services"]
def «第一項の命令をすることができる» (w : «第三十五条の二十四の事実») («認定割賦販売協会» : Ref «民法».«人») :
    Prop :=
  «割賦販売法».«認定割賦販売協会» w.«to認定割賦販売協会の事実» «認定割賦販売協会» ∧
    «認定業務の運営に関し改善が必要» w «認定割賦販売協会»

instance (w : «第三十五条の二十四の事実») (p : Ref «民法».«人») :
    Decidable («第一項の命令をすることができる» w p) := by
  unfold «第一項の命令をすることができる»; infer_instance

/-- 第一項: この法律の規定の施行に必要の限度において、その改善に必要な措置（評価を要する概念）。 -/
@[provision "35_24/1", term "この法律の規定の施行に必要の限度において、認定割賦販売協会に対し、その改善に必要な措置をとるべきことを命ずる"
    en "orders the certified installment sales association, to the extent necessary for the enforcement of the provisions of this Act, to take the measures necessary for the improvement" status "open"]
def «必要の限度において改善に必要な措置を命ずる» (w : «第三十五条の二十四の事実») («命令» : Ref «改善命令») : Prop :=
  w.«必要の限度において改善に必要な措置を命じた» «命令» = true

instance (w : «第三十五条の二十四の事実») (o : Ref «改善命令») :
    Decidable («必要の限度において改善に必要な措置を命ずる» w o) := by
  unfold «必要の限度において改善に必要な措置を命ずる»; infer_instance

/-- 第一項: 協会に対する命令が本項の要件を満たす（命ずることができる場合に、この法律の規定の施行に必要の限度に
おいて改善に必要な措置を命じた。）。 -/
@[provision "35_24/1", term "経済産業大臣は、認定業務の運営に関し改善が必要であると認めるときは、この法律の規定の施行に必要の限度において、認定割賦販売協会に対し、その改善に必要な措置をとるべきことを命ずることができる"
    en "The Minister of Economy, Trade and Industry may, when finding that improvement is necessary in the operation of the certified services, order the certified installment sales association, to the extent necessary for the enforcement of the provisions of this Act, to take the measures necessary for the improvement"]
def «第一項の命令が要件を満たす» (w : «第三十五条の二十四の事実») («認定割賦販売協会» : Ref «民法».«人»)
    («命令» : Ref «改善命令») : Prop :=
  «第一項の命令をすることができる» w «認定割賦販売協会» ∧ «必要の限度において改善に必要な措置を命ずる» w «命令»

instance (w : «第三十五条の二十四の事実») (p : Ref «民法».«人») (o : Ref «改善命令») :
    Decidable («第一項の命令が要件を満たす» w p o) := by
  unfold «第一項の命令が要件を満たす»; infer_instance

/-- 第一項: 命令をする行政機関（第四十八条により、この権限を当該協会について行う行政機関。経済産業大臣、又は
政令で行わせることとされた地方支分部局の長）。 -/
@[provision "35_24/1", term "経済産業大臣" en "the Minister of Economy, Trade and Industry"]
def «命令をする行政機関» (w : «第三十五条の二十四の事実») («認定割賦販売協会» : Ref «民法».«人») :
    Ref «国家行政組織法».«行政機関» :=
  «第四十八条_行使者» w.«to第四十八条の権限の事実» «改善命令の権限» «認定割賦販売協会»

/-! ## 第二項 認定の取消し -/

/-- 第二項: 認定割賦販売協会の認定を取り消す経済産業大臣の権限。 -/
@[provision "35_24/2", term "その認定を取り消す" en "revoke the certification"]
def «認定の取消しの権限» : Ref «第四十八条の権限» := named% "割賦販売法第三十五条の二十四第二項の認定の取消し"

/-- 第二項: 認定割賦販売協会の業務の運営が、この法律の規定若しくはこの法律に基づく命令又はこれらに基づく処分に
違反していると認める（この法律の全体への違反であり、入力による。）。 -/
@[provision "35_24/2", term "業務の運営がこの法律の規定若しくはこの法律に基づく命令又はこれらに基づく処分に違反している" actor "経済産業大臣"
    en "its business operation violates the provisions of this Act, orders under this Act, or dispositions under them"]
def «業務の運営が法律の規定等に違反している» (w : «第三十五条の二十四の事実») («認定割賦販売協会» : Ref «民法».«人») :
    Prop :=
  w.«業務の運営が法律の規定等に違反していると認められる» «認定割賦販売協会» = true

instance (w : «第三十五条の二十四の事実») (p : Ref «民法».«人») :
    Decidable («業務の運営が法律の規定等に違反している» w p) := by
  unfold «業務の運営が法律の規定等に違反している»; infer_instance

/-- 第二項: 経済産業大臣は、認定割賦販売協会の業務の運営がこの法律の規定若しくはこの法律に基づく命令又はこれらに
基づく処分に違反していると認めるときは、その認定を取り消すことができる（取り消すかどうかは裁量）。 -/
@[provision "35_24/2", term "経済産業大臣は、認定割賦販売協会の業務の運営がこの法律の規定若しくはこの法律に基づく命令又はこれらに基づく処分に違反していると認めるときは、その認定を取り消すことができる"
    en "The Minister of Economy, Trade and Industry may revoke the certification when finding that the business operation of a certified installment sales association violates the provisions of this Act, orders under this Act, or dispositions under them"]
def «第二項の取消しをすることができる» (w : «第三十五条の二十四の事実») («認定割賦販売協会» : Ref «民法».«人») :
    Prop :=
  «割賦販売法».«認定割賦販売協会» w.«to認定割賦販売協会の事実» «認定割賦販売協会» ∧
    «業務の運営が法律の規定等に違反している» w «認定割賦販売協会»

instance (w : «第三十五条の二十四の事実») (p : Ref «民法».«人») :
    Decidable («第二項の取消しをすることができる» w p) := by
  unfold «第二項の取消しをすることができる»; infer_instance

/-- 第二項: 認定を取り消す行政機関（第四十八条により、この権限を当該協会について行う行政機関）。 -/
@[provision "35_24/2", term "経済産業大臣" en "the Minister of Economy, Trade and Industry"]
def «取消しをする行政機関» (w : «第三十五条の二十四の事実») («認定割賦販売協会» : Ref «民法».«人») :
    Ref «国家行政組織法».«行政機関» :=
  «第四十八条_行使者» w.«to第四十八条の権限の事実» «認定の取消しの権限» «認定割賦販売協会»

end «第三十五条の二十四»

end «割賦販売法»
