import Horei
import Law.L356AC0000000059.Art52_3
import Law.L356AC0000000059.Art59

/-! # 銀行法 第五十二条の六 — 重要事項の虚偽記載等がある提出書類についての訂正報告書の提出命令

内閣総理大臣は、提出書類に重要な事項の虚偽記載又は重要な事項・事実の記載の欠落を
発見したときは、いつでも、提出者に訂正報告書の提出を命ずることができる（裁量）。
この場合には、行政手続法第十三条第一項の区分にかかわらず聴聞を行わなければならない
（内閣総理大臣の手続的義務）。

関係による符号化（`Horei.Relation`）:

* 提出書類は第五十二条の三の実体 `«第五十二条の三の提出書類»` であり、その種類（銀行議決権保有届出書又は
  変更報告書）、提出した者、提出した日は同条の事実（`«第五十二条の三の事実»`）による。本条の事実
  （`«第五十二条の六の事実»`）はそれを拡張し、提出書類についての事実（重要な事項の虚偽記載、記載の欠落、
  内閣総理大臣の発見、訂正報告書の提出を命じた日、聴聞を行つた日）を置く。旧符号化の「提出書類の種類」
  （提出書類でなければ none）は、実体の種類が提出書類であることと、第五十二条の三の種類・提出した日の事実に
  代わる。「提出書類」は、提出された（提出した日がある）提出書類とする。
* 命令の相手方は「当該提出書類の提出をした者」であり、規定の引数（`«提出書類の提出をした者»`）とその提出書類の
  提出した者が同じ人であることを確かめる（旧符号化は相手方を表していなかつた。）。
* 一の提出書類に対する訂正報告書の提出命令は一とし、命じた日を提出書類の事実とする（第六十五条の罰則が
  「命じられた」ことをこれで判断する。）。
* 命ずる権限は定数 `«第五十二条の六の訂正報告書の提出命令の権限»` であり、聴聞の義務を負うのは第五十九条の
  `«権限を行う行政機関»` である。聴聞は不利益処分の名あて人となるべき者（提出をした者）に対して行うので、
  その者に対して負う。不利益処分である命令に先立って行うものとして、命令の日に対する「あらかじめ」の期限で
  表す。行政手続法第十三条第一項は符号化されていない。 -/

open Horei

namespace «銀行法»

instrument "356AC0000000059" "356AC0000000059_20260812_508AC0000000064" "法律" "銀行法"

/-! ## 第五十二条の六 -/

/-- 第五十二条の六の判断に必要な、提出書類とそれに対する内閣総理大臣の措置に関する事実（第五十二条の三の
事実と権限の委任の事実を拡張する。）。 -/
@[provision "52_6/1", situation]
structure «第五十二条の六の事実» extends «第五十二条の三の事実», «権限の委任の事実» where
  /-- その提出書類に重要な事項について虚偽の記載があるか（「重要な」は不確定概念）。 -/
  «第五十二条の六_重要な事項について虚偽の記載がある» : Ref «第五十二条の三の提出書類» → Bool
  /-- その提出書類に記載すべき事項のうち重要なもの又は誤解を生じさせないために必要な重要な事実の記載が
  欠けているか（「重要な」は不確定概念）。 -/
  «第五十二条の六_重要な事項又は重要な事実の記載が欠けている» : Ref «第五十二条の三の提出書類» → Bool
  /-- 内閣総理大臣がその提出書類の虚偽の記載又は記載の欠落を発見したか。 -/
  «第五十二条の六_内閣総理大臣が発見した» : Ref «第五十二条の三の提出書類» → Bool
  /-- 内閣総理大臣がその提出書類の提出をした者に対し訂正報告書の提出を命じた（命じようとする）日。命じない
  ときは none。 -/
  «第五十二条の六_訂正報告書の提出命令の日» : Ref «第五十二条の三の提出書類» → Option Date
  /-- 当該命令に係る聴聞を行った日。行っていなければ none。 -/
  «第五十二条の六_聴聞を行った日» : Ref «第五十二条の三の提出書類» → Option Date
attribute [provision "52_6/1", term "重要な事項について虚偽の記載" en "false statement on a material matter (whether contained)"] «銀行法».«第五十二条の六の事実».«第五十二条の六_重要な事項について虚偽の記載がある»
attribute [provision "52_6/1", term "記載すべき事項のうち重要なもの若しくは誤解を生じさせないために必要な重要な事実の記載が欠けている" en "the statement of a material matter that should be stated or of a material fact necessary to avoid misunderstanding is missing"] «銀行法».«第五十二条の六の事実».«第五十二条の六_重要な事項又は重要な事実の記載が欠けている»
attribute [provision "52_6/1", term "発見した" actor "内閣総理大臣" en "has been discovered by the Prime Minister to contain the false statement or omission"] «銀行法».«第五十二条の六の事実».«第五十二条の六_内閣総理大臣が発見した»
attribute [provision "52_6/1", term "訂正報告書の提出を命ず" actor "内閣総理大臣" en "order the submission of an amendment report (date ordered)"] «銀行法».«第五十二条の六の事実».«第五十二条の六_訂正報告書の提出命令の日»
attribute [provision "52_6/1", term "聴聞を行" actor "内閣総理大臣" en "hold a hearing (date held)"] «銀行法».«第五十二条の六の事実».«第五十二条の六_聴聞を行った日»

/-- 第一項: 提出書類の提出をした者に対し訂正報告書の提出を命ずる内閣総理大臣の権限。 -/
@[provision "52_6/1", term "訂正報告書の提出を命ずることができる"
    en "may order the submission of an amendment report (the authority to do so)"]
def «第五十二条の六の訂正報告書の提出命令の権限» : Ref «権限» := named% "銀行法第五十二条の六の命令"

/-- 第一項: 第五十二条の三第三項に規定する提出書類（銀行議決権保有届出書又は変更報告書）で、提出されたもの。 -/
@[provision "52_6/1", term "提出書類" context "提出書類のうちに" en "submitted document"]
def «提出書類» (w : «第五十二条の六の事実») («提出書類» : Ref «第五十二条の三の提出書類») : Prop :=
  (w.«訂正に係る提出書類を提出した日» «提出書類»).isSome

instance (w : «第五十二条の六の事実») (d : Ref «第五十二条の三の提出書類») : Decidable («提出書類» w d) := by
  unfold «提出書類»; infer_instance

/-- 第一項: 重要な事項について虚偽の記載がある。重要性は不確定概念であり入力とする。 -/
@[provision "52_6/1", term "重要な事項について虚偽の記載" en "false statement on a material matter"
    status "open"]
def «重要な事項の虚偽記載» (w : «第五十二条の六の事実») («提出書類» : Ref «第五十二条の三の提出書類») : Prop :=
  w.«第五十二条の六_重要な事項について虚偽の記載がある» «提出書類» = true

instance (w : «第五十二条の六の事実») (d : Ref «第五十二条の三の提出書類») :
    Decidable («重要な事項の虚偽記載» w d) := by
  unfold «重要な事項の虚偽記載»; infer_instance

/-- 第一項: 記載すべき事項のうち重要なもの若しくは誤解を生じさせないために必要な重要な事実の
記載が欠けている。重要性は不確定概念であり入力とする。 -/
@[provision "52_6/1", term "記載すべき事項のうち重要なもの若しくは誤解を生じさせないために必要な重要な事実の記載が欠けている"
    en "the statement of a material matter that should be stated or of a material fact necessary to avoid misunderstanding is missing" status "open"]
def «重要な記載の欠落» (w : «第五十二条の六の事実») («提出書類» : Ref «第五十二条の三の提出書類») : Prop :=
  w.«第五十二条の六_重要な事項又は重要な事実の記載が欠けている» «提出書類» = true

instance (w : «第五十二条の六の事実») (d : Ref «第五十二条の三の提出書類») :
    Decidable («重要な記載の欠落» w d) := by
  unfold «重要な記載の欠落»; infer_instance

/-- 第一項前段: 内閣総理大臣は、提出書類のうちに重要な事項の虚偽記載又は重要な記載の欠落が
あることを発見したときは、いつでも、当該提出書類の提出をした者に対し、訂正報告書の提出を命ずることが
できる。 -/
@[provision "52_6/1", term "内閣総理大臣は、提出書類のうちに重要な事項について虚偽の記載があり、又は記載すべき事項のうち重要なもの若しくは誤解を生じさせないために必要な重要な事実の記載が欠けていることを発見したときは、いつでも、当該提出書類の提出をした者に対し、訂正報告書の提出を命ずることができる"
    en "where the Prime Minister discovers that a submitted document contains a false statement on a material matter or lacks the statement of a material matter that should be stated or of a material fact necessary to avoid misunderstanding, the Prime Minister may at any time order the person who submitted it to submit an amendment report"]
def «訂正報告書の提出を命ずることができる» (w : «第五十二条の六の事実»)
    («提出書類の提出をした者» : Ref «民法».«人») («提出書類» : Ref «第五十二条の三の提出書類») : Prop :=
  «銀行法».«提出書類» w «提出書類» ∧
  w.«提出書類を提出した者» «提出書類» = «提出書類の提出をした者» ∧
  w.«第五十二条の六_内閣総理大臣が発見した» «提出書類» = true ∧
  («重要な事項の虚偽記載» w «提出書類» ∨ «重要な記載の欠落» w «提出書類»)

instance (w : «第五十二条の六の事実») (p : Ref «民法».«人») (d : Ref «第五十二条の三の提出書類») :
    Decidable («訂正報告書の提出を命ずることができる» w p d) := by
  unfold «訂正報告書の提出を命ずることができる»; infer_instance

/-- 第一項後段: この場合（訂正報告書の提出を命ずる場合）においては、内閣総理大臣は、
行政手続法第十三条第一項の意見陳述のための手続の区分にかかわらず、聴聞を行わなければ
ならない。不利益処分である命令に先立って、その名あて人となる提出をした者に対して行う。義務を負うのは、
第五十九条により命ずる権限を行う行政機関である。 -/
@[provision "52_6/1", term "この場合においては、行政手続法第十三条第一項（不利益処分をしようとする場合の手続）の規定による意見陳述のための手続の区分にかかわらず、聴聞を行わなければならない"
    en "in this case, a hearing must be held regardless of the classification of procedures for hearing statements of opinion under Article 13(1) of the Administrative Procedure Act"]
def «聴聞義務» (w : «第五十二条の六の事実»)
    («提出書類の提出をした者» : Ref «民法».«人») («提出書類» : Ref «第五十二条の三の提出書類») :
    Option (Duty «民法».«人» «国家行政組織法».«行政機関») :=
  match w.«第五十二条の六_訂正報告書の提出命令の日» «提出書類» with
  | some d =>
    if w.«提出書類を提出した者» «提出書類» = «提出書類の提出をした者» then
      some { obligor := .organ («権限を行う行政機関» w.«to権限の委任の事実»
               «第五十二条の六の訂正報告書の提出命令の権限» «提出書類の提出をした者»)
             owedTo := .person «提出書類の提出をした者», deadline := .inAdvanceOf d }
    else none
  | none => none

/-- 第一項後段: 聴聞を行う義務が果たされている。 -/
@[provision "52_6/1"]
def «聴聞義務を満たす» (w : «第五十二条の六の事実»)
    («提出書類の提出をした者» : Ref «民法».«人») («提出書類» : Ref «第五十二条の三の提出書類») : Prop :=
  ∀ d ∈ («聴聞義務» w «提出書類の提出をした者» «提出書類»).toList,
    ∃ f ∈ (w.«第五十二条の六_聴聞を行った日» «提出書類»).toList, d.deadline.metBy f false = true

instance (w : «第五十二条の六の事実») (p : Ref «民法».«人») (d : Ref «第五十二条の三の提出書類») :
    Decidable («聴聞義務を満たす» w p d) := by
  unfold «聴聞義務を満たす»; infer_instance

end «銀行法»
