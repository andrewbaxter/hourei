import Horei
import Law.L356AC0000000059.Art2
import Law.L356AC0000000059.Art59
import Law.L129AC0000000089.Art141

/-! # 銀行法 第四十一条（免許の失効）

銀行が第一号から第四号までのいずれかに該当するときに第四条第一項の免許が効力を失うことを符号化する。

読み方（関係による符号化。`Horei.Relation`）:

* 免許が失効するか判断される銀行は人（`Ref «民法».«人»`）であり、規定はその人を受け取る。第一号から第三号
  までの事由、免許を受けた日、業務を開始した日、承認を受けた日は、いずれもその人の事実（`«第四十一条の事実»`。
  第二条の `«銀行の事実»` を拡張する。）として問う（旧符号化では一つの記録に第二条の `«主体»` と並べていた。）。
* 第一号から第三号までは `«銀行»`（免許を受けて銀行業を営む者）について判断する。第四号の銀行は未だ業務を
  開始していないので、銀行業を営んでいることは問わず、第四条第一項の免許を受けていること（第二条の事実
  `«第四条第一項の免許を受けている»`）で判断する。
* 判断の日（旧符号化の事実 `«第四十一条の判断の日»`、語「判断の日」）は誰の事実でもないので、規定の引数
  `«判断の日»` とする。第一号から第三号までの事由は判断の日までに生じたかを問う。
* 「解散」（会社法第四百七十一条ほか）は会社法が符号化されるまで、一つの入力を読むプレースホルダーとする。
  第三号括弧書の無効の判決の確定は、判決の種類の列挙で問う。
* 第四号の「六月以内」は免許を受けた日の翌日から起算する（民法第百四十条）。「やむを得ない理由」は
  不確定概念（`status "open"`）とし、「あらかじめ」は六月の期間の末日までに承認を受けたことと解する。
  承認は内閣総理大臣の権限（`«第四十一条第四号の承認の権限»`。第五十九条により権限を行う行政機関が定まる。
  施行規則第二十七条の承認の申請が用いる。）である。
* 失効は判断の日における状態として判断する（事由が生じた日の記録は求めない。）。 -/


open Horei

namespace «銀行法»

instrument "356AC0000000059" "356AC0000000059_20260812_508AC0000000064" "法律" "銀行法"

/-! ## 事実 -/

/-- 第三号括弧書: 確定した無効の判決の種類。 -/
@[provision "41/1/3", term "設立、株式移転、合併（当該合併により銀行を設立するものに限る。）又は新設分割を無効とする判決"
    en "judgment invalidating the incorporation, share transfer, merger (limited to one incorporating a bank) or incorporation-type company split"]
inductive «第四十一条第三号の無効の判決の別» where
  /-- 設立を無効とする判決が確定した。 -/
  | «設立を無効とする判決»
  /-- 株式移転を無効とする判決が確定した。 -/
  | «株式移転を無効とする判決»
  /-- 合併を無効とする判決が確定した（当該合併が銀行を設立するものであるかは
  `«第四十一条第三号_当該合併により銀行を設立する»` による。）。 -/
  | «合併を無効とする判決»
  /-- 新設分割を無効とする判決が確定した。 -/
  | «新設分割を無効とする判決»
  deriving Repr, DecidableEq
attribute [provision "41/1/3", term "設立" en "incorporation" context "設立、株式移転"] «銀行法».«第四十一条第三号の無効の判決の別».«設立を無効とする判決»
attribute [provision "41/1/3", term "株式移転" en "share transfer"] «銀行法».«第四十一条第三号の無効の判決の別».«株式移転を無効とする判決»
attribute [provision "41/1/3", term "合併（当該合併により銀行を設立するものに限る。）" en "merger (limited to one by which a bank is incorporated)"] «銀行法».«第四十一条第三号の無効の判決の別».«合併を無効とする判決»
attribute [provision "41/1/3", term "新設分割" en "incorporation-type company split"] «銀行法».«第四十一条第三号の無効の判決の別».«新設分割を無効とする判決»

/-- 第一項: 銀行の免許の失効の判断に必要な事実（人ごと）。免許を受けているかは第二条の事実による。 -/
@[provision "41/1", situation]
structure «第四十一条の事実» extends «銀行の事実» where
  /-- 第一号: 判断の日までにその者が銀行業の全部を廃止したか。 -/
  «銀行業の全部を廃止した» : Ref «民法».«人» → Bool
  /-- 第二号: 判断の日までにその者が会社分割により事業の全部を承継させたか。 -/
  «第四十一条_会社分割により事業の全部を承継させた» : Ref «民法».«人» → Bool
  /-- 第二号: 判断の日までにその者が事業の全部を譲渡したか。 -/
  «第四十一条_事業の全部を譲渡した» : Ref «民法».«人» → Bool
  /-- 第三号: 判断の日までにその者が解散したか（会社法の解散。下記の無効の判決の確定を除く。）。 -/
  «第四十一条の銀行が解散した» : Ref «民法».«人» → Bool
  /-- 第三号括弧書: 判断の日までにその者について確定した無効の判決。確定していなければ none。 -/
  «第四十一条第三号の確定した無効の判決» : Ref «民法».«人» → Option «第四十一条第三号の無効の判決の別»
  /-- 第三号括弧書: 無効とされた合併が、当該合併により銀行を設立するもの（新設合併）であるか（合併を無効とする
  判決である場合に限つて問う。）。 -/
  «第四十一条第三号_当該合併により銀行を設立する» : Ref «民法».«人» → Bool
  /-- 第四号: その者が当該免許を受けた日。 -/
  «第四条第一項の免許を受けた日» : Ref «民法».«人» → Date
  /-- 第四号: その者が業務を開始した日。開始していなければ none。 -/
  «免許を受けた銀行が業務を開始した日» : Ref «民法».«人» → Option Date
  /-- 第四号括弧書: その者が業務を開始しないことにやむを得ない理由があるか（不確定概念）。 -/
  «業務を開始しないことにやむを得ない理由がある» : Ref «民法».«人» → Bool
  /-- 第四号括弧書: その者が業務を開始しないことについて内閣総理大臣の承認を受けた日。受けていなければ none。 -/
  «業務を開始しないことについて内閣総理大臣の承認を受けた日» : Ref «民法».«人» → Option Date
attribute [provision "41/1/1", term "銀行業の全部を廃止した" en "has discontinued all of its banking business"] «銀行法».«第四十一条の事実».«銀行業の全部を廃止した»
attribute [provision "41/1/2", term "会社分割により事業の全部を承継させ" en "has had all of its business succeeded through a company split"] «銀行法».«第四十一条の事実».«第四十一条_会社分割により事業の全部を承継させた»
attribute [provision "41/1/2", term "事業の全部を譲渡した" en "has transferred all of its business"] «銀行法».«第四十一条の事実».«第四十一条_事業の全部を譲渡した»
attribute [provision "41/1/3", term "解散" en "has dissolved"] «銀行法».«第四十一条の事実».«第四十一条の銀行が解散した»
attribute [provision "41/1/3", term "設立、株式移転、合併（当該合併により銀行を設立するものに限る。）又は新設分割を無効とする判決が確定した" en "a judgment invalidating the incorporation, share transfer, merger or incorporation-type company split has become final"] «銀行法».«第四十一条の事実».«第四十一条第三号の確定した無効の判決»
attribute [provision "41/1/3", term "当該合併により銀行を設立する" en "the merger is one by which a bank is incorporated"] «銀行法».«第四十一条の事実».«第四十一条第三号_当該合併により銀行を設立する»
attribute [provision "41/1/4", term "当該免許を受けた日" en "date of receiving the licence"] «銀行法».«第四十一条の事実».«第四条第一項の免許を受けた日»
attribute [provision "41/1/4", term "業務を開始" en "commence business (date)"] «銀行法».«第四十一条の事実».«免許を受けた銀行が業務を開始した日»
attribute [provision "41/1/4", term "内閣総理大臣の承認を受け" actor "内閣総理大臣" en "obtain the approval of the Prime Minister (date)"] «銀行法».«第四十一条の事実».«業務を開始しないことについて内閣総理大臣の承認を受けた日»
attribute [provision "41/1/4", term "やむを得ない理由" en "unavoidable reason"] «銀行法».«第四十一条の事実».«業務を開始しないことにやむを得ない理由がある»

/-- 第四号括弧書: 業務を開始しないことについて承認をする権限。 -/
@[provision "41/1/4", term "承認"
    en "approval (authority to approve not commencing business within six months of the licence)"]
def «第四十一条第四号の承認の権限» : Ref «権限» := named% "銀行法第四十一条第四号の承認"

/-! ## 第一項各号 -/

/-- 第一号: 銀行業の全部を廃止したとき。 -/
@[provision "41/1/1", term "銀行業の全部を廃止したとき" en "when it has discontinued all of its banking business"]
def «第四十一条第一号_銀行業の全部の廃止» (w : «第四十一条の事実») («銀行» : Ref «民法».«人») : Prop :=
  w.«銀行業の全部を廃止した» «銀行» = true

instance (w : «第四十一条の事実») (p : Ref «民法».«人») : Decidable («第四十一条第一号_銀行業の全部の廃止» w p) := by
  unfold «第四十一条第一号_銀行業の全部の廃止»; infer_instance

/-- 第二号: 会社分割により事業の全部を承継させ、又は事業の全部を譲渡したとき。 -/
@[provision "41/1/2", term "会社分割により事業の全部を承継させ、又は事業の全部を譲渡したとき"
    en "when it has had all of its business succeeded through a company split, or has transferred all of its business"]
def «第四十一条第二号_事業の全部の承継又は譲渡» (w : «第四十一条の事実») («銀行» : Ref «民法».«人») : Prop :=
  w.«第四十一条_会社分割により事業の全部を承継させた» «銀行» = true ∨
  w.«第四十一条_事業の全部を譲渡した» «銀行» = true

instance (w : «第四十一条の事実») (p : Ref «民法».«人») :
    Decidable («第四十一条第二号_事業の全部の承継又は譲渡» w p) := by
  unfold «第四十一条第二号_事業の全部の承継又は譲渡»; infer_instance

-- PLACEHOLDER 417AC0000000086:471 «第四十一条の解散»
/-- 第三号: 解散した（会社法第四百七十一条ほかの解散。会社法が符号化されるまでは入力とする。）。 -/
@[provision "41/1/3", term "解散" en "dissolution" status "external"]
def «第四十一条の解散» (w : «第四十一条の事実») («銀行» : Ref «民法».«人») : Prop :=
  w.«第四十一条の銀行が解散した» «銀行» = true

instance (w : «第四十一条の事実») (p : Ref «民法».«人») : Decidable («第四十一条の解散» w p) := by
  unfold «第四十一条の解散»; infer_instance

/-- 第三号: 解散したとき（設立、株式移転、合併（当該合併により銀行を設立するものに限る。）又は新設分割を
無効とする判決が確定したときを含む。）。 -/
@[provision "41/1/3", term "解散したとき（設立、株式移転、合併（当該合併により銀行を設立するものに限る。）又は新設分割を無効とする判決が確定したときを含む。）"
    en "when it has dissolved (including when a judgment invalidating its incorporation, share transfer, merger (limited to one incorporating a bank) or incorporation-type company split has become final)"]
def «第四十一条第三号_解散» (w : «第四十一条の事実») («銀行» : Ref «民法».«人») : Prop :=
  «第四十一条の解散» w «銀行» ∨
  (w.«第四十一条第三号の確定した無効の判決» «銀行»).any (fun j =>
    match j with
    | .«合併を無効とする判決» => w.«第四十一条第三号_当該合併により銀行を設立する» «銀行»
    | _ => true) = true

instance (w : «第四十一条の事実») (p : Ref «民法».«人») : Decidable («第四十一条第三号_解散» w p) := by
  unfold «第四十一条第三号_解散»; infer_instance

/-- 第四号: 業務を開始すべき期間（当該免許を受けた日から六月）。 -/
@[provision "41/1/4", term "当該免許を受けた日から六月" en "period of six months from the day of receiving the licence"]
def «第四十一条第四号の業務開始期間» : Period := .months 6

/-- 第四号: 当該免許を受けた日から六月以内に業務を開始しなかつた（判断の日に六月の期間の末日が経過して
おり、その期間内に業務を開始した日がない。）。 -/
@[provision "41/1/4", term "当該免許を受けた日から六月以内に業務を開始しなかつた"
    en "did not commence business within six months from the day of receiving the licence"]
def «第四十一条第四号_六月以内に業務を開始しなかつた» («判断の日» : Date) (w : «第四十一条の事実»)
    («銀行» : Ref «民法».«人») : Prop :=
  «民法».«期間が満了した»
    { «期間» := «第四十一条第四号の業務開始期間», «期間の初日» := w.«第四条第一項の免許を受けた日» «銀行»,
      «午前零時から始まる» := false } «判断の日» ∧
  ¬ ∃ s ∈ (w.«免許を受けた銀行が業務を開始した日» «銀行»).toList,
    w.«第四条第一項の免許を受けた日» «銀行» ≤ s ∧
    ¬ «民法».«期間が満了した»
      { «期間» := «第四十一条第四号の業務開始期間», «期間の初日» := w.«第四条第一項の免許を受けた日» «銀行»,
        «午前零時から始まる» := false } s

instance («判断の日» : Date) (w : «第四十一条の事実») (p : Ref «民法».«人») :
    Decidable («第四十一条第四号_六月以内に業務を開始しなかつた» «判断の日» w p) := by
  unfold «第四十一条第四号_六月以内に業務を開始しなかつた»; infer_instance

/-- 第四号括弧書: やむを得ない理由がある（不確定概念）。 -/
@[provision "41/1/4", term "やむを得ない理由" en "unavoidable reason"
    status "open"]
def «第四十一条第四号のやむを得ない理由» (w : «第四十一条の事実») («銀行» : Ref «民法».«人») : Prop :=
  w.«業務を開始しないことにやむを得ない理由がある» «銀行» = true

instance (w : «第四十一条の事実») (p : Ref «民法».«人») : Decidable («第四十一条第四号のやむを得ない理由» w p) := by
  unfold «第四十一条第四号のやむを得ない理由»; infer_instance

/-- 第四号括弧書: やむを得ない理由がある場合において、あらかじめ（六月の期間の末日までに）内閣総理大臣の
承認を受けたとき。 -/
@[provision "41/1/4", term "やむを得ない理由がある場合において、あらかじめ内閣総理大臣の承認を受けた"
    en "where there is an unavoidable reason, has obtained the approval of the Prime Minister in advance"]
def «第四十一条第四号_あらかじめ承認を受けた» (w : «第四十一条の事実») («銀行» : Ref «民法».«人») : Prop :=
  «第四十一条第四号のやむを得ない理由» w «銀行» ∧
  ∃ a ∈ (w.«業務を開始しないことについて内閣総理大臣の承認を受けた日» «銀行»).toList,
    a ≤ «民法».«期間の末日»
      { «期間» := «第四十一条第四号の業務開始期間», «期間の初日» := w.«第四条第一項の免許を受けた日» «銀行»,
        «午前零時から始まる» := false }

instance (w : «第四十一条の事実») (p : Ref «民法».«人») :
    Decidable («第四十一条第四号_あらかじめ承認を受けた» w p) := by
  unfold «第四十一条第四号_あらかじめ承認を受けた»; infer_instance

/-- 第四号: 当該免許を受けた日から六月以内に業務を開始しなかつたとき（やむを得ない理由がある場合に
おいて、あらかじめ内閣総理大臣の承認を受けたときを除く。）。 -/
@[provision "41/1/4", term "当該免許を受けた日から六月以内に業務を開始しなかつたとき（やむを得ない理由がある場合において、あらかじめ内閣総理大臣の承認を受けたときを除く。）"
    en "when it has not commenced business within six months from the day of receiving the licence (excluding where, there being an unavoidable reason, it has obtained the Prime Minister's approval in advance)"]
def «第四十一条第四号_業務の不開始» («判断の日» : Date) (w : «第四十一条の事実») («銀行» : Ref «民法».«人») :
    Prop :=
  unless' («第四十一条第四号_六月以内に業務を開始しなかつた» «判断の日» w «銀行»)
    («第四十一条第四号_あらかじめ承認を受けた» w «銀行»)

instance («判断の日» : Date) (w : «第四十一条の事実») (p : Ref «民法».«人») :
    Decidable («第四十一条第四号_業務の不開始» «判断の日» w p) := by
  unfold «第四十一条第四号_業務の不開始»; infer_instance

/-! ## 第一項 免許の失効 -/

/-- 第一項: 銀行が次の各号のいずれかに該当するときは、第四条第一項の内閣総理大臣の免許は、効力を失う。
第一号から第三号までは銀行（免許を受けて銀行業を営む者）について、第四号は免許を受けて未だ業務を開始して
いない者について判断する。 -/
@[provision "41/1", term "銀行が次の各号のいずれかに該当するときは、第四条第一項の内閣総理大臣の免許は、効力を失う"
    en "where a bank falls under any of the following items, the Prime Minister's licence under Article 4(1) ceases to be effective"]
def «第四十一条_免許が効力を失う» («判断の日» : Date) (w : «第四十一条の事実») («銀行» : Ref «民法».«人») : Prop :=
  w.«第四条第一項の免許を受けている» «銀行» = true ∧
  ((«銀行法».«銀行» w.«to銀行の事実» «銀行» ∧
      («第四十一条第一号_銀行業の全部の廃止» w «銀行» ∨ «第四十一条第二号_事業の全部の承継又は譲渡» w «銀行» ∨
       «第四十一条第三号_解散» w «銀行»)) ∨
    «第四十一条第四号_業務の不開始» «判断の日» w «銀行»)

instance («判断の日» : Date) (w : «第四十一条の事実») (p : Ref «民法».«人») :
    Decidable («第四十一条_免許が効力を失う» «判断の日» w p) := by
  unfold «第四十一条_免許が効力を失う»; infer_instance

end «銀行法»
