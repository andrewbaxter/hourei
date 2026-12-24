import Horei
import Law.L323AC0000000120.Organs
import Law.L336AC0000000159.Art20

/-!
# 割賦販売法 第二十四条（処分の公示） — 契約締結禁止命令・その取消し・許可の取消しの公示

関係による符号化（`Horei.Relation`）。

* 処分を受けた者は人（`Ref «民法».«人»`）であり、規定はこれを `«処分を受けた者»` として受け取る（命令の取消し・
  許可の取消しの後は許可割賦販売業者でないことがあるので、役割の語は用いない。）。状況 `«第二十四条の事実»` は
  第二十三条の事実（第二十条第一項の命令とその取消し、許可の取消し、第四十八条の権限の事実を含む。）と、公示に
  ついての事実 `«第二十四条の公示の事実»` を拡張する。参照符号化の `«事実»`（第二十三条の記録と、処分と公示の
  組のリスト）は廃した。
* 公示すべき処分（`«公示すべき処分»`）は処分の実体を持つ: 第二十条第一項の命令とその第二項による取消し（第二十三条の
  実体 `«第二十三条».«第二十条第一項の命令»`。受けた命令と取り消された日は同条の事実）、第二十三条第一項又は第二項に
  よる許可の取消し（第十五条の実体 `«第十五条».«第二十三条の規定による許可の取消し»`。いずれの項によるかは第二十三条の
  事実 `«第二十三条_取消しの根拠»`）。参照符号化の日を値として持つ列挙型は廃した。
* 一の公示は実体（`«第二十四条の公示»`）であり、経済産業省令で定めるところ（公示の方法。割賦販売法施行規則。
  委任事項）によるかはその公示の事実（`«第二十四条の公示の事実»`。第二十六条第二項・第三十五条の三の三十五等の
  準用が再利用する。）。どの処分について公示したか（「その旨を公示し」）は、公示すべき処分ごとの公示のリスト
  （`«第二十四条_その旨の公示»`）とする。条文にない公示した日は持たない。
* 公示の義務には期限の定めがない（`Deadline.continuing`）。経済産業大臣の公示の権限（`«第二十四条の公示の権限»`）を
  第四十八条により行使する行政機関（`«第四十八条_行使者»`）が負い、特定の者に対して負うものではない（`.none`）。
-/

open Horei

namespace «割賦販売法»

instrument "336AC0000000159" "336AC0000000159_20250601_504AC0000000068" "法律" "割賦販売法"

namespace «第二十四条»

/-! ## 実体、権限と事実 -/

/-- 一の公示（経済産業大臣が処分について行う公示）。 -/
@[provision "24/1", term "公示" en "public notice", entity]
structure «第二十四条の公示» where
  deriving Repr, DecidableEq

/-- 公示すべき処分（第二十条第一項の命令、同条第二項によるその取消し、前条第一項又は第二項による許可の取消し。処分の実体を持つ。）。 -/
@[provision "24/1", term "第二十条第一項の規定による命令をし、若しくは同条第二項の規定によりこれを取り消したとき、又は前条第一項若しくは第二項の規定により許可を取り消したとき" en "disposition to be publicly noticed: an order under Article 20(1), its withdrawal under paragraph (2) of that Article, or a revocation of permission under paragraph (1) or (2) of the preceding Article"]
inductive «公示すべき処分» where
  /-- 第二十条第一項の規定による命令。 -/
  | «第二十条第一項の命令» («命令» : Ref «第二十三条».«第二十条第一項の命令»)
  /-- 第二十条第二項の規定による命令の取消し。 -/
  | «第二十条第二項の命令の取消し» («命令» : Ref «第二十三条».«第二十条第一項の命令»)
  /-- 第二十三条第一項の規定による許可の取消し。 -/
  | «第二十三条第一項の許可の取消し» («取消し» : Ref «第十五条».«第二十三条の規定による許可の取消し»)
  /-- 第二十三条第二項の規定による許可の取消し。 -/
  | «第二十三条第二項の許可の取消し» («取消し» : Ref «第十五条».«第二十三条の規定による許可の取消し»)
  deriving Repr, DecidableEq
attribute [provision "24/1", term "第二十条第一項の規定による命令をし" en "issue an order under Article 20(1)"]
  «割賦販売法».«第二十四条».«公示すべき処分».«第二十条第一項の命令»
attribute [provision "24/1", term "同条第二項の規定によりこれを取り消した"
    en "withdrew it under paragraph (2) of that Article"]
  «割賦販売法».«第二十四条».«公示すべき処分».«第二十条第二項の命令の取消し»
attribute [provision "24/1", term "前条第一項" "の規定により許可を取り消した"
    en "revoked the permission under paragraph (1) of the preceding Article"]
  «割賦販売法».«第二十四条».«公示すべき処分».«第二十三条第一項の許可の取消し»
attribute [provision "24/1", term "第二項の規定により許可を取り消した"
    en "revoked the permission under paragraph (2) of the preceding Article"]
  «割賦販売法».«第二十四条».«公示すべき処分».«第二十三条第二項の許可の取消し»

/-- 第二十四条: 処分をしたときにその旨を公示する経済産業大臣の権限。 -/
@[provision "24/1", term "その旨を公示しなければならない"
    en "must give public notice thereof (the authority to give public notice of dispositions)"]
def «第二十四条の公示の権限» : Ref «第四十八条の権限» := named% "割賦販売法第二十四条の公示"

/-- 第二十四条: 一の公示についての事実（準用する条も用いる。）。 -/
@[provision "24/1", situation]
structure «第二十四条の公示の事実» where
  /-- その公示が経済産業省令で定めるところ（公示の方法）によるか（委任事項）。 -/
  «第二十四条_公示の方法が経済産業省令で定めるところによる» : Ref «第二十四条の公示» → Bool
attribute [provision "24/1", term "経済産業省令で定めるところ" en "as specified by Order of the Ministry of Economy, Trade and Industry (the manner of the notice)" status "delegated"] «割賦販売法».«第二十四条».«第二十四条の公示の事実».«第二十四条_公示の方法が経済産業省令で定めるところによる»

/-- 第二十四条の判断に必要な、処分とその公示に関する事実（第二十三条の事実と公示の事実を拡張する。）。 -/
@[provision "24/1", situation]
structure «第二十四条の事実» extends «第二十三条».«第二十三条の事実», «第二十四条の公示の事実» where
  /-- その処分の旨の公示（すべて）。 -/
  «第二十四条_その旨の公示» : «公示すべき処分» → List (Ref «第二十四条の公示»)
attribute [provision "24/1", term "その旨を公示し" actor "経済産業大臣" en "public notices of the fact"]
  «割賦販売法».«第二十四条».«第二十四条の事実».«第二十四条_その旨の公示»

/-! ## 公示すべき処分 -/

/-- 経済産業省令で定めるところにより公示する（割賦販売法施行規則が定める。）。 -/
@[provision "24/1", term "経済産業省令で定めるところ" en "manner of public notice of dispositions" status "delegated"]
def «経済産業省令で定めるところによる» (w : «第二十四条の公示の事実») («公示» : Ref «第二十四条の公示») : Prop :=
  w.«第二十四条_公示の方法が経済産業省令で定めるところによる» «公示» = true

instance (w : «第二十四条の公示の事実») (k : Ref «第二十四条の公示») :
    Decidable («経済産業省令で定めるところによる» w k) := by
  unfold «経済産業省令で定めるところによる»; infer_instance

/-- 第二十四条: 経済産業大臣が、その者に対し、第二十条第一項の規定による命令をし、若しくは同条第二項の規定により
これを取り消したとき、又は前条第一項若しくは第二項の規定により許可を取り消したとき（公示すべき処分の一覧。命令と、
同条第二項による取消しがあればその取消し、許可の取消しはいずれの項によるかで分ける。）。 -/
@[provision "24/1", term "経済産業大臣は、第二十条第一項の規定による命令をし、若しくは同条第二項の規定によりこれを取り消したとき、又は前条第一項若しくは第二項の規定により許可を取り消したときは"
    en "when the Minister of Economy, Trade and Industry has issued an order under Article 20(1) or withdrawn it under paragraph (2) of that Article, or has revoked the permission under paragraph (1) or (2) of the preceding Article"]
def «公示すべき処分の一覧» (w : «第二十四条の事実») («処分を受けた者» : Ref «民法».«人») :
    List «公示すべき処分» :=
  (w.«第二十三条_受けた第二十条第一項の命令» «処分を受けた者»).flatMap (fun «命令» =>
    .«第二十条第一項の命令» «命令» ::
      (if (w.«第二十三条_第二十条第二項の規定により取り消された日» «命令»).isSome then
        [.«第二十条第二項の命令の取消し» «命令»] else [])) ++
    (w.«受けた許可の取消し» «処分を受けた者»).map (fun «取消し» =>
      match w.«第二十三条_取消しの根拠» «取消し» with
      | .«第一項» => .«第二十三条第一項の許可の取消し» «取消し»
      | .«第二項» => .«第二十三条第二項の許可の取消し» «取消し»)

/-! ## 公示の義務 -/

/-- 第二十四条: 経済産業大臣は、…ときは、経済産業省令で定めるところにより、その旨を公示しなければならない
（公示の権限を第四十八条により行使する行政機関が負う。期限の定めはなく、特定の者に対して負うものではない。）。
その者に対する処分についての公示の義務。 -/
@[provision "24/1", term "経済産業大臣は、第二十条第一項の規定による命令をし、若しくは同条第二項の規定によりこれを取り消したとき、又は前条第一項若しくは第二項の規定により許可を取り消したときは、経済産業省令で定めるところにより、その旨を公示しなければならない"
    en "when the Minister of Economy, Trade and Industry has issued an order under Article 20(1) or withdrawn it under paragraph (2) of that Article, or has revoked the permission under paragraph (1) or (2) of the preceding Article, the Minister must give public notice thereof as prescribed by Order of the Ministry of Economy, Trade and Industry"]
def «公示の義務» (w : «第二十四条の事実») («処分を受けた者» : Ref «民法».«人») («処分» : «公示すべき処分») :
    Option (Duty «民法».«人» «国家行政組織法».«行政機関») :=
  if «処分» ∈ «公示すべき処分の一覧» w «処分を受けた者» then
    some { obligor := .organ («第四十八条_行使者» w.«to第四十八条の権限の事実» «第二十四条の公示の権限»
             «処分を受けた者»)
           owedTo := .none
           deadline := .continuing }
  else none

/-- その者に対する公示すべきそれぞれの処分について、経済産業省令で定めるところにより、その旨を公示した。 -/
@[provision "24/1", term "経済産業省令で定めるところにより、その旨を公示しなければならない"
    en "gave public notice thereof as prescribed by Order of the Ministry of Economy, Trade and Industry, as required"]
def «公示の義務を履行した» (w : «第二十四条の事実») («処分を受けた者» : Ref «民法».«人») : Prop :=
  ∀ p ∈ «公示すべき処分の一覧» w «処分を受けた者», ∀ _d ∈ («公示の義務» w «処分を受けた者» p).toList,
    ∃ k ∈ w.«第二十四条_その旨の公示» p, «経済産業省令で定めるところによる» w.«to第二十四条の公示の事実» k

instance (w : «第二十四条の事実») (p : Ref «民法».«人») : Decidable («公示の義務を履行した» w p) := by
  unfold «公示の義務を履行した»; infer_instance

end «第二十四条»

end «割賦販売法»
