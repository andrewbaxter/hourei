import Horei
import Law.L356AC0000000059.Art2
import Law.L356AC0000000059.Art57

/-! # 銀行法 第三十六条（会社分割又は事業の譲渡の公告等）

第一項（会社分割により事業の全部若しくは一部を承継させ、又は事業の全部若しくは一部を譲渡した銀行の
遅滞なき公告の義務）と第二項（公告方法が第五十七条第一号の方法である銀行の公告による、民法第四百六十七条
の確定日付のある証書による通知のみなしと、公告の日付を確定日付とすること）を符号化する。

関係による符号化（`Horei.Relation`）:
* 銀行は人（`Ref «民法».«人»`）として規定が受け取り、銀行であるかは第二条の `«銀行»` で判断する。状況
  `«第三十六条の事実»` は第五十七条の `«第五十七条の事実»`（定款で定めた公告方法を含む。）を拡張する。公告方法が
  第五十七条第一号の方法（時事に関する事項を掲載する日刊新聞紙に掲載する方法）であるかは同条の
  構成子 `.«時事に関する事項を掲載する日刊新聞紙に掲載する方法»` で判定する。
* 会社分割による承継又は事業の譲渡の一回は実体 `«第三十六条の会社分割又は事業の譲渡»` であり、した銀行ごとに
  `«した会社分割又は事業の譲渡»` が挙げる。その旨を公告した日、その公告が遅滞なくされたかはその実体の事実で
  ある（会社分割による承継か事業の譲渡かの別は、いずれも同じ義務を生ずるので問わない。）。
* 公告の義務は銀行が負い、特定の者に対して負うものではない（`.none`）`Option (Duty …)` で、期限は「遅滞なく」
  （`.withoutDelay`）とし、遅滞なく公告したかは判断を要する入力とする。
* 第二項の効果（民法第四百六十七条の規定による確定日付のある証書による通知があつたものとみなす）は、当該銀行の
  債務者ごとに、みなしが生ずるかの判定と、その確定日付（公告の日付）の計算として符号化する。だれが銀行の
  債務者であるかは銀行と債務者の間の事実 `«銀行の債務者である»` とする（民法の債権・債務の符号化がないので本条の
  状況に置く。）。民法第四百六十七条（債権の譲渡の対抗要件）は未符号化であり、本条はそのみなしの成否と確定日付
  だけを定める。

読み方: `«第三十六条第一項_公告義務» w 銀行 e` は、銀行が会社分割又は事業の譲渡 e をしたときに負う公告の義務を
返す。`«第三十六条第二項_確定日付» w 銀行 e 債務者` は、e の公告により債務者に対して通知があつたものとみなされる
ときの確定日付を返す。
-/

open Horei

namespace «銀行法»

instrument "356AC0000000059" "356AC0000000059_20260812_508AC0000000064" "法律" "銀行法"

/-! ## 事実 -/

/-- 第一項: 銀行がした一回の会社分割による承継又は事業の譲渡。 -/
@[provision "36/1", term "会社分割により事業の全部若しくは一部を承継させ、又は事業の全部若しくは一部を譲渡した"
    en "having all or part of the business succeeded through a company split, or transferring all or part of the business", entity]
structure «第三十六条の会社分割又は事業の譲渡» where
  deriving Repr, DecidableEq

/-- 第三十六条: 銀行の会社分割又は事業の譲渡と、その公告に関する事実（定款で定めた公告方法を含む。）。 -/
@[provision "36", situation]
structure «第三十六条の事実» extends «第五十七条の事実» where
  /-- 第一項: その者がした会社分割による承継又は事業の譲渡（すべてを挙げる。）。 -/
  «した会社分割又は事業の譲渡» : Ref «民法».«人» → List (Ref «第三十六条の会社分割又は事業の譲渡»)
  /-- 第一項: その旨を公告した日（公告していなければ none）。 -/
  «第三十六条_その旨を公告した日» : Ref «第三十六条の会社分割又は事業の譲渡» → Option Date
  /-- 第一項: その旨の公告が遅滞なくされたか（判断を要する。）。 -/
  «第三十六条_遅滞なくその旨を公告した» : Ref «第三十六条の会社分割又は事業の譲渡» → Bool
  /-- 第二項: その者（債務者）が当該銀行の債務者であるか。 -/
  «銀行の債務者である» : («銀行» : Ref «民法».«人») → («債務者» : Ref «民法».«人») → Bool
attribute [provision "36/1", term "その旨を公告し" en "gave public notice to that effect (date)"] «銀行法».«第三十六条の事実».«第三十六条_その旨を公告した日»
attribute [provision "36/1", term "遅滞なく" en "without delay (whether the public notice was given without delay)"] «銀行法».«第三十六条の事実».«第三十六条_遅滞なくその旨を公告した»
attribute [provision "36/2", term "銀行の債務者" en "obligor of the bank"] «銀行法».«第三十六条の事実».«銀行の債務者である»
attribute [provision "36/1", term "銀行は、会社分割により事業の全部若しくは一部を承継させ、又は事業の全部若しくは一部を譲渡した" en "the bank has had all or part of its business succeeded through a company split, or has transferred all or part of its business (which it did)"] «銀行法».«第三十六条の事実».«した会社分割又は事業の譲渡»

/-! ## 第一項 -/

/-- 第一項: 銀行は、会社分割により事業の全部若しくは一部を承継させ、又は事業の全部若しくは一部を譲渡した
ときは、遅滞なくその旨を公告しなければならない（銀行が負い、特定の者に対して負うものではない。）。 -/
@[provision "36/1", term "銀行は、会社分割により事業の全部若しくは一部を承継させ、又は事業の全部若しくは一部を譲渡したときは、遅滞なくその旨を公告しなければならない"
    en "a bank, when it has had all or part of its business succeeded through a company split or has transferred all or part of its business, shall give public notice to that effect without delay"]
def «第三十六条第一項_公告義務» (w : «第三十六条の事実») («銀行» : Ref «民法».«人»)
    (e : Ref «第三十六条の会社分割又は事業の譲渡») : Option (Duty «民法».«人» «国家行政組織法».«行政機関») :=
  if «銀行法».«銀行» w.«to銀行の事実» «銀行» ∧ e ∈ w.«した会社分割又は事業の譲渡» «銀行» then
    some { obligor := .person «銀行», owedTo := .none, deadline := .withoutDelay }
  else none

/-- 第一項: 公告の義務が果たされている（義務が生ずるときは、遅滞なくその旨を公告した。）。 -/
@[provision "36/1"]
def «第三十六条第一項の義務を満たす» (w : «第三十六条の事実») («銀行» : Ref «民法».«人»)
    (e : Ref «第三十六条の会社分割又は事業の譲渡») : Prop :=
  ∀ d ∈ («第三十六条第一項_公告義務» w «銀行» e).toList,
    ∃ f ∈ (w.«第三十六条_その旨を公告した日» e).toList,
      d.deadline.metBy f (w.«第三十六条_遅滞なくその旨を公告した» e) = true

instance (w : «第三十六条の事実») (b : Ref «民法».«人») (e : Ref «第三十六条の会社分割又は事業の譲渡») :
    Decidable («第三十六条第一項の義務を満たす» w b e) := by
  unfold «第三十六条第一項の義務を満たす»; infer_instance

/-! ## 第二項 -/

/-- 第二項: その公告方法が第五十七条第一号に掲げる方法（時事に関する事項を掲載する日刊新聞紙に掲載する方法）
である銀行。 -/
@[provision "36/2", term "その公告方法が第五十七条第一号に掲げる方法である銀行" en "a bank whose method of public notice is the method listed in Article 57, item 1"]
def «第三十六条第二項に規定する銀行» (w : «第三十六条の事実») («銀行» : Ref «民法».«人») : Prop :=
  «銀行法».«銀行» w.«to銀行の事実» «銀行» ∧
    ∃ m ∈ w.«定款で定めた公告方法» «銀行», m = .«時事に関する事項を掲載する日刊新聞紙に掲載する方法»

instance (w : «第三十六条の事実») (b : Ref «民法».«人») : Decidable («第三十六条第二項に規定する銀行» w b) := by
  unfold «第三十六条第二項に規定する銀行»; infer_instance

/-- 第二項: その公告方法が第五十七条第一号に掲げる方法である銀行が前項の規定による公告をしたときは、当該公告を
した銀行の債務者に対して民法第四百六十七条の規定による確定日付のある証書による通知があつたものとみなす。 -/
@[provision "36/2", term "その公告方法が第五十七条第一号に掲げる方法である銀行が前項の規定による公告をしたときは、当該公告をした銀行の債務者に対して民法第四百六十七条（債権の譲渡の対抗要件）の規定による確定日付のある証書による通知があつたものとみなす"
    en "when a bank whose method of public notice is the method listed in Article 57, item 1 has given the public notice under the preceding paragraph, notice by an instrument bearing a certified date under Article 467 of the Civil Code is deemed to have been given to the obligors of the bank"]
def «第三十六条第二項_確定日付のある証書による通知があつたものとみなす» (w : «第三十六条の事実»)
    («銀行» : Ref «民法».«人») (e : Ref «第三十六条の会社分割又は事業の譲渡») («債務者» : Ref «民法».«人») : Prop :=
  «第三十六条第二項に規定する銀行» w «銀行» ∧
    («第三十六条第一項_公告義務» w «銀行» e).isSome ∧ (w.«第三十六条_その旨を公告した日» e).isSome ∧
    w.«銀行の債務者である» «銀行» «債務者» = true

instance (w : «第三十六条の事実») (b : Ref «民法».«人») (e : Ref «第三十六条の会社分割又は事業の譲渡»)
    (d : Ref «民法».«人») :
    Decidable («第三十六条第二項_確定日付のある証書による通知があつたものとみなす» w b e d) := by
  unfold «第三十六条第二項_確定日付のある証書による通知があつたものとみなす»; infer_instance

/-- 第二項後段: この場合においては、当該公告の日付をもつて確定日付とする（みなしが生じないときは none）。 -/
@[provision "36/2", term "この場合においては、当該公告の日付をもつて確定日付とする" en "in this case, the date of the public notice is the certified date"]
def «第三十六条第二項_確定日付» (w : «第三十六条の事実») («銀行» : Ref «民法».«人»)
    (e : Ref «第三十六条の会社分割又は事業の譲渡») («債務者» : Ref «民法».«人») : Option Date :=
  if «第三十六条第二項_確定日付のある証書による通知があつたものとみなす» w «銀行» e «債務者» then
    w.«第三十六条_その旨を公告した日» e
  else none

end «銀行法»
