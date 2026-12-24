import Horei
import Law.L356AC0000000059.Art2
import Law.L356AC0000000059.Art52_2_11
import Law.L356AC0000000059.Art52_3

/-! # 銀行法施行令 第十五条の三（短期大量譲渡の基準）

銀行法第五十二条の三第二項の「短期間に大量の議決権を譲渡したものとして政令で定める基準」を定める。
同項の `«短期間に大量の議決権を譲渡したものとして政令で定める基準»`（入力のプレースホルダー。保有者、銀行又は
銀行持株会社と変更を受け取る。）は本条の `«第十五条の三_短期大量譲渡の基準に該当する»` に置き換えられるもので
ある（`defines`。同項は本条に参照されるので本条を import できない。）。

読み方（関係による符号化。`Horei.Relation`）:

* 銀行議決権大量保有者と銀行又は銀行持株会社は人（`Ref «民法».«人»`）、変更報告書に係る変更は法第五十二条の三の
  実体（`«第五十二条の三の変更»`）であり、規定は保有者、銀行又は銀行持株会社と変更を受け取る。本条の状況
  `«第十五条の三の事実»` は法第五十二条の三の状況（変更の直後の状況）を拡張する。
* 変更後の議決権保有割合は、変更の直後の状況 `w` において、保有者がその銀行等について保有する議決権の数
  （法第五十二条の二の十一第二項の `«第五十二条の二の十一の保有する議決権の数»`）と総株主の議決権
  （`«総株主等の議決権»`）の組として計算し、その計算の基礎となつた日は変更があつた日とする。法第五十二条の二の
  十一第一項第一号の `«議決権保有割合»` は銀行議決権大量保有者でない者について none となり、変更後（百分の五以下と
  なりうる。）の割合に使えないので、同号の定義どおり組として計算する。比較は `decide` で行えるよう分母を払つて
  自然数で行う。
* 当該変更報告書に係る銀行議決権保有届出書と、当該届出書に係る他の変更報告書（提出された又は提出されるべきで
  あつたもの）は、法第五十二条の三第三項の提出書類の実体（`«第五十二条の三の提出書類»`）であり、変更ごとに
  そのすべてを挙げる事実とする。各提出書類に記載された又は記載されるべきであつた議決権保有割合は、その計算の
  基礎となつた日と、その日における保有する議決権の数及び総株主の議決権を、その提出書類の事実とする。
  旧符号化はそれぞれの計算の基礎となつた日の関係者の全体（状況）を挙げて割合を計算したが、状況の一覧は
  関係による符号化では置けない（一の状況は一の時点である。）ので、過去の日の割合はその日付のある書類の事実とした。
  旧符号化が届出書の計算の基礎となつた日とした「銀行議決権大量保有者となつた日」も、届出書の事実として問う。
* 「六十日前の日」は計算の基礎となつた日から六十日を遡つた日（`Date.subDays 60`）とする。
-/


open Horei «銀行法»

namespace «銀行法施行令»

instrument "357CO0000000040" "357CO0000000040_20260525_507CO0000000244" "政令" "銀行法施行令"

/-! ## 事実 -/

/-- 第十五条の三: 短期大量譲渡の基準の判断に関する事実（変更の直後の状況。法第五十二条の三の事実を拡張する。）。 -/
@[provision "15_3/1", situation]
structure «第十五条の三の事実» extends «第五十二条の三の事実» where
  /-- その変更報告書に係る銀行議決権保有届出書及び当該届出書に係る他の変更報告書（提出された又は提出される
  べきであつたもの。すべてを挙げる。）。 -/
  «第十五条の三_当該変更報告書に係る届出書及び他の変更報告書» :
    Ref «第五十二条の三の変更» → List (Ref «第五十二条の三の提出書類»)
  /-- その提出書類の議決権保有割合の計算の基礎となつた日。 -/
  «第十五条の三_提出書類の計算の基礎となつた日» : Ref «第五十二条の三の提出書類» → Date
  /-- その提出書類に記載された又は記載されるべきであつた議決権保有割合の、保有者の保有する議決権の数と銀行又は
  銀行持株会社の総株主の議決権の組（計算の基礎となつた日におけるもの）。 -/
  «第十五条の三_提出書類の保有する議決権の数と総株主の議決権» : Ref «第五十二条の三の提出書類» → Nat × Nat
attribute [provision "15_3/1", term "当該変更報告書に係る銀行議決権保有届出書（法第五十二条の二の十一第一項又は第五十二条の四第一項に規定する銀行議決権保有届出書をいう。）又は当該銀行議決権保有届出書に係る他の変更報告書（法第五十二条の三第一項又は第五十二条の四第二項に規定する変更報告書をいう。）" en "the notification of holding of bank voting rights related to the change report (meaning the notification provided for in Article 52-2-11(1) or 52-4(1) of the Act) or other change reports related to that notification (meaning change reports provided for in Article 52-3(1) or 52-4(2) of the Act)"] «銀行法施行令».«第十五条の三の事実».«第十五条の三_当該変更報告書に係る届出書及び他の変更報告書»
attribute [provision "15_3/1", term "計算の基礎とする" context "以後の日を計算の基礎とするもの" en "used as the basis of calculation"] «銀行法施行令».«第十五条の三の事実».«第十五条の三_提出書類の計算の基礎となつた日»
attribute [provision "15_3/1", term "記載された又は記載されるべきであつた議決権保有割合" en "voting rights holding ratio stated or to have been stated (number of voting rights held and total voting rights of all shareholders)"] «銀行法施行令».«第十五条の三の事実».«第十五条の三_提出書類の保有する議決権の数と総株主の議決権»

/-! ## 議決権保有割合 -/

/-- 議決権保有割合を、保有する議決権の数と総株主の議決権の組（分子, 分母）として表す。総株主の議決権が零であれば
none（割合が定まらない。）。 -/
@[provision "15_3/1", term "法第五十二条の二の十一第一項第一号に規定する議決権保有割合" en "voting rights holding ratio provided for in Article 52-2-11(1)(i) of the Act"]
def «第十五条の三_議決権保有割合» («保有する議決権の数» «総株主の議決権» : Nat) : Option (Nat × Nat) :=
  if 0 < «総株主の議決権» then some («保有する議決権の数», «総株主の議決権») else none

/-- 変更後の議決権保有割合の計算の基礎となつた日（変更があつた日）。 -/
@[provision "15_3/1", term "当該変更後の議決権保有割合の計算の基礎となつた日" en "the date used as the basis of calculation of the voting rights holding ratio after the change"]
def «第十五条の三_変更後の議決権保有割合の計算の基礎となつた日» (w : «第十五条の三の事実»)
    («変更» : Ref «第五十二条の三の変更») : Date :=
  w.«前条第一項各号に掲げる事項の変更があつた日» «変更»

/-- 変更後の議決権保有割合の計算の基礎となつた日の六十日前の日。 -/
@[provision "15_3/1", term "当該変更後の議決権保有割合の計算の基礎となつた日の六十日前の日" en "the day sixty days before the date used as the basis of calculation of the ratio after the change"]
def «第十五条の三_六十日前の日» (w : «第十五条の三の事実») («変更» : Ref «第五十二条の三の変更») : Date :=
  («第十五条の三_変更後の議決権保有割合の計算の基礎となつた日» w «変更»).subDays 60

/-- 変更報告書に記載すべき変更後の議決権保有割合（変更の直後の状況において、保有者がその銀行又は銀行持株会社に
ついて保有する議決権の数と総株主の議決権による。）。 -/
@[provision "15_3/1", term "同項の変更報告書に記載すべき変更後の議決権保有割合（法第五十二条の二の十一第一項第一号に規定する議決権保有割合をいう。以下この条において同じ。）" en "the voting rights holding ratio after the change to be stated in the change report under that paragraph (meaning the ratio provided for in Article 52-2-11(1)(i) of the Act; the same applies in this Article)"]
def «第十五条の三_変更後の議決権保有割合» (w : «第十五条の三の事実»)
    («銀行議決権大量保有者» «銀行又は銀行持株会社» : Ref «民法».«人») : Option (Nat × Nat) :=
  «第十五条の三_議決権保有割合»
    («第五十二条の二の十一の保有する議決権の数» w.«to子会社の事実» «銀行議決権大量保有者» «銀行又は銀行持株会社»)
    («総株主等の議決権» w.«to人及び法人の事実» «銀行又は銀行持株会社»)

/-- 提出書類に記載された又は記載されるべきであつた議決権保有割合。 -/
@[provision "15_3/1", term "記載された又は記載されるべきであつた議決権保有割合" en "voting rights holding ratio stated or to have been stated"]
def «第十五条の三_提出書類の議決権保有割合» (w : «第十五条の三の事実»)
    («提出書類» : Ref «第五十二条の三の提出書類») : Option (Nat × Nat) :=
  «第十五条の三_議決権保有割合» (w.«第十五条の三_提出書類の保有する議決権の数と総株主の議決権» «提出書類»).1
    (w.«第十五条の三_提出書類の保有する議決権の数と総株主の議決権» «提出書類»).2

/-! ## 比べる議決権保有割合の範囲 -/

/-- 六十日前の日の前日以前の日を計算の基礎とするもののうち、六十日前の日に最も近い日（最も遅い日）。
なければ none。 -/
@[provision "15_3/1", term "当該六十日前の日の前日以前の日を計算の基礎とするもので当該六十日前の日に最も近い日" en "the date, among dates on or before the day preceding that sixtieth day used as the basis of calculation, closest to that sixtieth day"]
def «第十五条の三_六十日前の日に最も近い前の日» (w : «第十五条の三の事実») («変更» : Ref «第五十二条の三の変更») :
    Option Date :=
  ((w.«第十五条の三_当該変更報告書に係る届出書及び他の変更報告書» «変更»).filter
      (fun f => decide (w.«第十五条の三_提出書類の計算の基礎となつた日» f < «第十五条の三_六十日前の日» w «変更»))).foldl
    (fun acc f => match acc with
      | none => some (w.«第十五条の三_提出書類の計算の基礎となつた日» f)
      | some d =>
        if d < w.«第十五条の三_提出書類の計算の基礎となつた日» f then
          some (w.«第十五条の三_提出書類の計算の基礎となつた日» f)
        else some d)
    none

/-- 括弧書: 比べる議決権保有割合は、変更後の議決権保有割合の計算の基礎となつた日の六十日前の日以後の日を計算の
基礎とするもの及び当該六十日前の日の前日以前の日を計算の基礎とするもので当該六十日前の日に最も近い日を計算の
基礎とするものに限る。 -/
@[provision "15_3/1", term "当該変更後の議決権保有割合の計算の基礎となつた日の六十日前の日以後の日を計算の基礎とするもの及び当該六十日前の日の前日以前の日を計算の基礎とするもので当該六十日前の日に最も近い日を計算の基礎とするもの" en "those using as the basis of calculation a date on or after the sixtieth day before the date used for the ratio after the change, and those using the date closest to that sixtieth day among dates on or before its preceding day"]
def «第十五条の三_比べる計算の基礎であるか» (w : «第十五条の三の事実») («変更» : Ref «第五十二条の三の変更»)
    (d : Date) : Bool :=
  decide («第十五条の三_六十日前の日» w «変更» ≤ d) || «第十五条の三_六十日前の日に最も近い前の日» w «変更» == some d

/-- 銀行議決権保有届出書又は当該届出書に係る他の変更報告書に記載された又は記載されるべきであつた議決権保有割合の
うち、括弧書の範囲に入るもの。 -/
@[provision "15_3/1", term "記載された又は記載されるべきであつた議決権保有割合（当該変更後の議決権保有割合の計算の基礎となつた日の六十日前の日以後の日を計算の基礎とするもの及び当該六十日前の日の前日以前の日を計算の基礎とするもので当該六十日前の日に最も近い日を計算の基礎とするものに限る。）" en "voting rights holding ratios stated or to have been stated (limited to those within the parenthetical range)"]
def «第十五条の三_比べる議決権保有割合の一覧» (w : «第十五条の三の事実») («変更» : Ref «第五十二条の三の変更») :
    List (Nat × Nat) :=
  ((w.«第十五条の三_当該変更報告書に係る届出書及び他の変更報告書» «変更»).filter
      (fun f => «第十五条の三_比べる計算の基礎であるか» w «変更» (w.«第十五条の三_提出書類の計算の基礎となつた日» f))).filterMap
    (fun f => «第十五条の三_提出書類の議決権保有割合» w f)

/-- そのうち最も高いもの（分数 a/b と c/d は a·d と c·b で比べる。）。なければ none。 -/
@[provision "15_3/1", term "記載された又は記載されるべきであつた議決権保有割合（当該変更後の議決権保有割合の計算の基礎となつた日の六十日前の日以後の日を計算の基礎とするもの及び当該六十日前の日の前日以前の日を計算の基礎とするもので当該六十日前の日に最も近い日を計算の基礎とするものに限る。）のうち最も高いもの" en "the highest of the voting rights holding ratios stated or to have been stated (within the parenthetical range)"]
def «第十五条の三_最も高い議決権保有割合» (w : «第十五条の三の事実») («変更» : Ref «第五十二条の三の変更») :
    Option (Nat × Nat) :=
  («第十五条の三_比べる議決権保有割合の一覧» w «変更»).foldl
    (fun acc r => match acc with
      | none => some r
      | some m => if m.1 * r.2 < r.1 * m.2 then some r else some m)
    none

/-! ## 基準 -/

/-- 変更後の議決権保有割合 r = a/T が最も高いもの m = A/M の二分の一未満となる（2·a·M < A·T）。 -/
@[provision "15_3/1", term "二分の一未満となり" en "becomes less than one half"]
def «第十五条の三_最も高いものの二分の一未満となる» (r m : Nat × Nat) : Prop :=
  2 * r.1 * m.2 < m.1 * r.2

instance (r m : Nat × Nat) : Decidable («第十五条の三_最も高いものの二分の一未満となる» r m) := by
  unfold «第十五条の三_最も高いものの二分の一未満となる»; infer_instance

/-- 変更後の議決権保有割合 r = a/T が最も高いもの m = A/M より百分の五を超えて減少した
（A/M − a/T > 5/100 ⇔ 100·a·M + 5·M·T < 100·A·T）。 -/
@[provision "15_3/1", term "当該最も高いものより百分の五を超えて減少した" en "has decreased by more than five percent from that highest ratio"]
def «第十五条の三_最も高いものより百分の五を超えて減少した» (r m : Nat × Nat) : Prop :=
  100 * r.1 * m.2 + 5 * m.2 * r.2 < 100 * m.1 * r.2

instance (r m : Nat × Nat) :
    Decidable («第十五条の三_最も高いものより百分の五を超えて減少した» r m) := by
  unfold «第十五条の三_最も高いものより百分の五を超えて減少した»; infer_instance

/-- 第十五条の三: 法第五十二条の三第二項に規定する短期的に大量の議決権を譲渡したものとして政令で定める基準は、
同項の変更報告書に記載すべき変更後の議決権保有割合が、当該変更報告書に係る銀行議決権保有届出書又は当該届出書に
係る他の変更報告書に記載された又は記載されるべきであつた議決権保有割合（括弧書の範囲に限る。）のうち最も高い
ものの二分の一未満となり、かつ、当該最も高いものより百分の五を超えて減少したこととする。 -/
@[provision "15_3/1", term "法第五十二条の三第二項に規定する短期的に大量の議決権を譲渡したものとして政令で定める基準は、同項の変更報告書に記載すべき変更後の議決権保有割合（法第五十二条の二の十一第一項第一号に規定する議決権保有割合をいう。以下この条において同じ。）が当該変更報告書に係る銀行議決権保有届出書（法第五十二条の二の十一第一項又は第五十二条の四第一項に規定する銀行議決権保有届出書をいう。）又は当該銀行議決権保有届出書に係る他の変更報告書（法第五十二条の三第一項又は第五十二条の四第二項に規定する変更報告書をいう。）に記載された又は記載されるべきであつた議決権保有割合（当該変更後の議決権保有割合の計算の基礎となつた日の六十日前の日以後の日を計算の基礎とするもの及び当該六十日前の日の前日以前の日を計算の基礎とするもので当該六十日前の日に最も近い日を計算の基礎とするものに限る。）のうち最も高いものの二分の一未満となり、かつ、当該最も高いものより百分の五を超えて減少したこととする"
    en "The standard specified by Cabinet Order as having transferred a large volume of voting rights in a short period provided for in Article 52-3(2) of the Act is that the voting rights holding ratio after the change to be stated in the change report has become less than one half of the highest ratio stated or to have been stated in the related notification or other change reports (within the stated range), and has decreased by more than five percent from that highest ratio",
   defines «銀行法».«短期間に大量の議決権を譲渡したものとして政令で定める基準»]
def «第十五条の三_短期大量譲渡の基準に該当する» (w : «第十五条の三の事実»)
    («銀行議決権大量保有者» «銀行又は銀行持株会社» : Ref «民法».«人») («変更» : Ref «第五十二条の三の変更») : Prop :=
  match «第十五条の三_変更後の議決権保有割合» w «銀行議決権大量保有者» «銀行又は銀行持株会社»,
      «第十五条の三_最も高い議決権保有割合» w «変更» with
  | some r, some m =>
    «第十五条の三_最も高いものの二分の一未満となる» r m ∧
    «第十五条の三_最も高いものより百分の五を超えて減少した» r m
  | _, _ => False

instance (w : «第十五条の三の事実») (h c : Ref «民法».«人») (e : Ref «第五十二条の三の変更») :
    Decidable («第十五条の三_短期大量譲渡の基準に該当する» w h c e) := by
  unfold «第十五条の三_短期大量譲渡の基準に該当する»; split <;> infer_instance

end «銀行法施行令»
