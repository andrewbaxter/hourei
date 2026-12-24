import Horei
import Law.L129AC0000000089.Persons
import Law.L129AC0000000089.Art141
import Law.L323AC0000000120.Organs
import Law.L356AC0000000059.Art2
import Law.L356AC0000000059.Art52_37
import Law.L356AC0000000059.Art59

/-! # 銀行法 第五十二条の三十九（変更の届出）

銀行代理業者が、許可申請書の記載事項（第五十二条の三十七第一項各号）に変更があつたときに三十日以内に
する届出（第一項）と、業務の内容及び方法を記載した書類（同条第二項第二号）に定めた事項を変更しようと
するときにあらかじめする届出（第二項）を、関係による符号化（`Horei.Relation`）で符号化する。

読み方:

* 届出をする者は `Ref «民法».«人»` であり、銀行代理業者であるかは第二条の `«銀行代理業者»` で、法人であるかは
  `«民法».«人の事実»` の `«人としての事実»` により `«民法».«法人»` で、その人について判断する（旧符号化は
  届出をする者を関係者の一覧の中の主体の記録として持つていた。）。
* 変更は実体である（第一項の変更 `«第五十二条の三十九第一項の変更»`、第二項の変更
  `«第五十二条の三十九第二項の変更»`）。その人の変更をすべて挙げる事実（`«第五十二条の三十九第一項の変更の一覧»`
  ・`«第五十二条の三十九第二項の変更の一覧»`）があり、変更した事項、変更の日、届け出た日などは変更の事実である。
* 第一項は変更一件ごとに、変更した事項（第五十二条の三十七第一項第一号〜第六号の別。同条の列挙
  `«第五十二条の三十七第一項各号に掲げる事項»`）と変更があつた日を
  問う。第二号（役員の氏名）は法人である銀行代理業者に限り（`«民法».«法人»`）、第五号（他に営む業務の
  種類）は他に業務を営む場合の事項であるので、その種類の変更（業務の追加・廃止を含む。）として問う。
* 第一項の期間（「三十日」）は変更があつた日から（初日不算入）で、行政機関の休日に当たる末日は繰り下げる
  （末日は民法第百四十一条の `«民法».«期間の末日»`、休日の繰下げは `Date.rollForward`）。行政機関の休日は誰の事実でもないので、規定の引数とする（旧符号化では事実の
  記録の一項目であつた。）。
* 第一項の「内閣府令で定める場合」「内閣府令で定めるところにより」、第二項の「内閣府令で定めるところに
  より」は委任事項（`status "delegated"`。銀行法施行規則）の入力とする。
* 第二項は変更一件ごとに、変更しようとする日を問い、あらかじめ（`.inAdvanceOf`）届け出たかで判断する。
* 届出は内閣総理大臣に対するもので、義務は第五十九条により届出を受ける権限を行う行政機関に対して負う。
  その権限は本条の名で名指す（`named% "銀行法第五十二条の三十九第一項の届出の受理"` など）。
* 第二項の「第五十二条の三十七第二項第二号に掲げる書類」について、同号の定義は申請書にその書類を添付したかを
  問うもので、書類に定めた事項の変更の判断には使えない（旧符号化の reference の allow の理由）。
-/


open Horei

namespace «銀行法»

instrument "356AC0000000059" "356AC0000000059_20260812_508AC0000000064" "法律" "銀行法"

/-! ## 事実 -/

/-- 第一項: 第五十二条の三十七第一項各号に掲げる事項の一の変更。 -/
@[provision "52_39/1", term "変更" en "change", entity]
structure «第五十二条の三十九第一項の変更» where
  deriving Repr, DecidableEq

/-- 第二項: 第五十二条の三十七第二項第二号に掲げる書類（銀行代理業の業務の内容及び方法として内閣府令で定める
ものを記載した書類）に定めた事項の一の変更。 -/
@[provision "52_39/2", term "変更" en "change", entity]
structure «第五十二条の三十九第二項の変更» where
  deriving Repr, DecidableEq

/-- 本条の判断に必要な、銀行代理業者の変更と届出に関する事実。 -/
@[provision "52_39", situation]
structure «第五十二条の三十九の事実» extends «銀行代理業の事実», «民法».«人の事実», «権限の委任の事実» where
  /-- 第一項: その者の第五十二条の三十七第一項各号に掲げる事項の変更（すべてを挙げる。）。 -/
  «第五十二条の三十九第一項の変更の一覧» : Ref «民法».«人» → List (Ref «第五十二条の三十九第一項の変更»)
  /-- 第一項: 変更した事項。 -/
  «第五十二条の三十九_変更した事項の別» : Ref «第五十二条の三十九第一項の変更» → «第五十二条の三十七第一項各号に掲げる事項»
  /-- 第一項: 変更があつた日。 -/
  «第五十二条の三十九_変更があつた日» : Ref «第五十二条の三十九第一項の変更» → Date
  /-- 第一項: 内閣府令で定める場合（届出を要しない場合）に当たるか（委任事項）。 -/
  «第五十二条の三十九第一項_内閣府令で定める場合に当たる» : Ref «第五十二条の三十九第一項の変更» → Bool
  /-- 第一項: その旨を内閣総理大臣に届け出た日（届け出ていなければ none）。 -/
  «第五十二条の三十九第一項_届け出た日» : Ref «第五十二条の三十九第一項の変更» → Option Date
  /-- 第一項: 届出が内閣府令で定めるところによるものか（委任事項）。 -/
  «第五十二条の三十九第一項_届出が内閣府令で定めるところによる» : Ref «第五十二条の三十九第一項の変更» → Bool
  /-- 第二項: その者の第五十二条の三十七第二項第二号に掲げる書類に定めた事項の変更（すべてを挙げる。）。 -/
  «第五十二条の三十九第二項の変更の一覧» : Ref «民法».«人» → List (Ref «第五十二条の三十九第二項の変更»)
  /-- 第二項: 当該事項を変更しようとする日（変更する日）。 -/
  «第五十二条の三十九_変更しようとする日» : Ref «第五十二条の三十九第二項の変更» → Date
  /-- 第二項: その旨を内閣総理大臣に届け出た日（届け出ていなければ none）。 -/
  «第五十二条の三十九第二項_届け出た日» : Ref «第五十二条の三十九第二項の変更» → Option Date
  /-- 第二項: 届出が内閣府令で定めるところによるものか（委任事項）。 -/
  «第五十二条の三十九第二項_届出が内閣府令で定めるところによる» : Ref «第五十二条の三十九第二項の変更» → Bool
attribute [provision "52_39/1", term "変更" en "changes (that occurred in the matters listed in the items of Article 52-37, paragraph 1)"] «銀行法».«第五十二条の三十九の事実».«第五十二条の三十九第一項の変更の一覧»
attribute [provision "52_39/1", term "第五十二条の三十七第一項各号に掲げる事項" en "which of the matters listed in the items of Article 52-37, paragraph 1 was changed"] «銀行法».«第五十二条の三十九の事実».«第五十二条の三十九_変更した事項の別»
attribute [provision "52_39/1", term "変更があつた" en "date on which the change occurred"] «銀行法».«第五十二条の三十九の事実».«第五十二条の三十九_変更があつた日»
attribute [provision "52_39/1", term "内閣府令で定める場合" en "falls under the cases specified by Cabinet Office Order" status "delegated"] «銀行法».«第五十二条の三十九の事実».«第五十二条の三十九第一項_内閣府令で定める場合に当たる»
attribute [provision "52_39/1", term "その旨を内閣総理大臣に届け出" en "date of notifying the Prime Minister thereof"] «銀行法».«第五十二条の三十九の事実».«第五十二条の三十九第一項_届け出た日»
attribute [provision "52_39/1", term "内閣府令で定めるところにより" en "the notification was made as specified by Cabinet Office Order" status "delegated"] «銀行法».«第五十二条の三十九の事実».«第五十二条の三十九第一項_届出が内閣府令で定めるところによる»
attribute [provision "52_39/2", term "第五十二条の三十七第二項第二号に掲げる書類に定めた事項を変更しようとする" en "changes it intends to make to the matters set out in the document listed in Article 52-37, paragraph 2, item 2"] «銀行法».«第五十二条の三十九の事実».«第五十二条の三十九第二項の変更の一覧»
attribute [provision "52_39/2", term "変更しようとする" en "date on which the change is intended to be made"] «銀行法».«第五十二条の三十九の事実».«第五十二条の三十九_変更しようとする日»
attribute [provision "52_39/2", term "その旨を内閣総理大臣に届け出" en "date of notifying the Prime Minister thereof"] «銀行法».«第五十二条の三十九の事実».«第五十二条の三十九第二項_届け出た日»
attribute [provision "52_39/2", term "内閣府令で定めるところにより" en "the notification was made as specified by Cabinet Office Order" status "delegated"] «銀行法».«第五十二条の三十九の事実».«第五十二条の三十九第二項_届出が内閣府令で定めるところによる»

/-! ## 権限 -/

/-- 第一項: 変更の届出を受ける権限。 -/
@[provision "52_39/1", term "内閣総理大臣に届け出"
    en "notify the Prime Minister (authority to receive the notification of change by a bank agent)"]
def «第五十二条の三十九第一項の届出の受理の権限» : Ref «権限» :=
  named% "銀行法第五十二条の三十九第一項の届出の受理"

/-- 第二項: 業務の内容及び方法の変更の届出を受ける権限。 -/
@[provision "52_39/2", term "内閣総理大臣に届け出"
    en "notify the Prime Minister (authority to receive the notification of change in business content and methods by a bank agent)"]
def «第五十二条の三十九第二項の届出の受理の権限» : Ref «権限» :=
  named% "銀行法第五十二条の三十九第二項の届出の受理"

/-! ## 第一項 -/

/-- 第一項: 第五十二条の三十七第一項各号に掲げる事項に変更があつた（第二号の役員の氏名は、銀行代理業者が法人
であるときに限る。）。 -/
@[provision "52_39/1", term "第五十二条の三十七第一項各号に掲げる事項に変更があつた"
    en "a change has occurred in a matter listed in the items of Article 52-37, paragraph 1"]
def «第五十二条の三十九第一項_各号に掲げる事項の変更» (w : «第五十二条の三十九の事実»)
    («銀行代理業者» : Ref «民法».«人») (c : Ref «第五十二条の三十九第一項の変更») : Prop :=
  match w.«第五十二条の三十九_変更した事項の別» c with
  | .«第二号_役員の氏名» => «民法».«法人» (w.«人としての事実» «銀行代理業者»)
  | _ => True

instance (w : «第五十二条の三十九の事実») (p : Ref «民法».«人») (c : Ref «第五十二条の三十九第一項の変更») :
    Decidable («第五十二条の三十九第一項_各号に掲げる事項の変更» w p c) := by
  unfold «第五十二条の三十九第一項_各号に掲げる事項の変更»; split <;> infer_instance

/-- 第一項: 内閣府令で定める場合（届出を要しない場合。委任事項）。 -/
@[provision "52_39/1", term "内閣府令で定める場合" en "cases specified by Cabinet Office Order exempt from notification of change" status "delegated"]
def «第五十二条の三十九第一項の内閣府令で定める場合» (w : «第五十二条の三十九の事実»)
    (c : Ref «第五十二条の三十九第一項の変更») : Prop :=
  w.«第五十二条の三十九第一項_内閣府令で定める場合に当たる» c = true

instance (w : «第五十二条の三十九の事実») (c : Ref «第五十二条の三十九第一項の変更») :
    Decidable («第五十二条の三十九第一項の内閣府令で定める場合» w c) := by
  unfold «第五十二条の三十九第一項の内閣府令で定める場合»; infer_instance

/-- 第一項: 内閣府令で定めるところによる届出（委任事項）。 -/
@[provision "52_39/1", term "内閣府令で定めるところにより" en "manner specified by Cabinet Office Order for notification of change" status "delegated"]
def «第五十二条の三十九第一項の内閣府令で定めるところによる» (w : «第五十二条の三十九の事実»)
    (c : Ref «第五十二条の三十九第一項の変更») : Prop :=
  w.«第五十二条の三十九第一項_届出が内閣府令で定めるところによる» c = true

instance (w : «第五十二条の三十九の事実») (c : Ref «第五十二条の三十九第一項の変更») :
    Decidable («第五十二条の三十九第一項の内閣府令で定めるところによる» w c) := by
  unfold «第五十二条の三十九第一項の内閣府令で定めるところによる»; infer_instance

/-- 第一項: 届出の期間（変更があつた日から三十日）。 -/
@[provision "52_39/1", term "三十日" en "thirty days"]
def «第五十二条の三十九第一項の期間» : Period := .days 30

/-- 第一項: 銀行代理業者は、第五十二条の三十七第一項各号に掲げる事項に変更があつたときは、内閣府令で定める
場合を除き、内閣府令で定めるところにより、その日から三十日以内に、その旨を内閣総理大臣に届け出なければ
ならない（末日が行政機関の休日に当たるときは翌開庁日まで。届出を受ける権限を行う行政機関に対して負う。）。 -/
@[provision "52_39/1",
  term "銀行代理業者は、第五十二条の三十七第一項各号に掲げる事項に変更があつたときは、内閣府令で定める場合を除き、内閣府令で定めるところにより、その日から三十日以内に、その旨を内閣総理大臣に届け出なければならない"
  en "when a change occurs in a matter listed in the items of Article 52-37, paragraph 1, a bank agent must, except in cases specified by Cabinet Office Order, notify the Prime Minister thereof within thirty days from the day of the change, as specified by Cabinet Office Order"]
def «第五十二条の三十九第一項の届出義務» («行政機関の休日» : List Date) (w : «第五十二条の三十九の事実»)
    («銀行代理業者» : Ref «民法».«人») (c : Ref «第五十二条の三十九第一項の変更») :
    Option (Duty «民法».«人» «国家行政組織法».«行政機関») :=
  if «銀行法».«銀行代理業者» w.«to銀行代理業の事実» «銀行代理業者» ∧
      c ∈ w.«第五十二条の三十九第一項の変更の一覧» «銀行代理業者» ∧
      unless' («第五十二条の三十九第一項_各号に掲げる事項の変更» w «銀行代理業者» c)
        («第五十二条の三十九第一項の内閣府令で定める場合» w c) then
    some { obligor := .person «銀行代理業者»
           owedTo := .organ («権限を行う行政機関» w.«to権限の委任の事実»
             «第五十二条の三十九第一項の届出の受理の権限» «銀行代理業者»)
           deadline := .between (w.«第五十二条の三十九_変更があつた日» c)
             (Date.rollForward
               («民法».«期間の末日» { «期間» := «第五十二条の三十九第一項の期間», «期間の初日» := w.«第五十二条の三十九_変更があつた日» c, «午前零時から始まる» := false })
               «行政機関の休日» true) }
  else none

/-- 第一項: 届出義務を満たす（その者の各変更について、内閣府令で定めるところにより、期間内に届け出た。）。 -/
@[provision "52_39/1"]
def «第五十二条の三十九第一項の届出義務を満たす» («行政機関の休日» : List Date) (w : «第五十二条の三十九の事実»)
    («銀行代理業者» : Ref «民法».«人») : Prop :=
  ∀ c ∈ w.«第五十二条の三十九第一項の変更の一覧» «銀行代理業者»,
    ∀ d ∈ («第五十二条の三十九第一項の届出義務» «行政機関の休日» w «銀行代理業者» c).toList,
      (∃ f ∈ (w.«第五十二条の三十九第一項_届け出た日» c).toList, d.deadline.metBy f false = true) ∧
      «第五十二条の三十九第一項の内閣府令で定めるところによる» w c

instance («行政機関の休日» : List Date) (w : «第五十二条の三十九の事実») (p : Ref «民法».«人») :
    Decidable («第五十二条の三十九第一項の届出義務を満たす» «行政機関の休日» w p) := by
  unfold «第五十二条の三十九第一項の届出義務を満たす»; infer_instance

/-! ## 第二項 -/

/-- 第二項: 内閣府令で定めるところによる届出（委任事項）。 -/
@[provision "52_39/2", term "内閣府令で定めるところにより" en "manner specified by Cabinet Office Order for notification of change in business content and methods" status "delegated"]
def «第五十二条の三十九第二項の内閣府令で定めるところによる» (w : «第五十二条の三十九の事実»)
    (c : Ref «第五十二条の三十九第二項の変更») : Prop :=
  w.«第五十二条の三十九第二項_届出が内閣府令で定めるところによる» c = true

instance (w : «第五十二条の三十九の事実») (c : Ref «第五十二条の三十九第二項の変更») :
    Decidable («第五十二条の三十九第二項の内閣府令で定めるところによる» w c) := by
  unfold «第五十二条の三十九第二項の内閣府令で定めるところによる»; infer_instance

/-- 第二項: 銀行代理業者は、第五十二条の三十七第二項第二号に掲げる書類に定めた事項を変更しようとするときは、
内閣府令で定めるところにより、あらかじめ、その旨を内閣総理大臣に届け出なければならない（届出を受ける権限を
行う行政機関に対して負う。）。 -/
@[provision "52_39/2",
  term "銀行代理業者は、第五十二条の三十七第二項第二号に掲げる書類に定めた事項を変更しようとするときは、内閣府令で定めるところにより、あらかじめ、その旨を内閣総理大臣に届け出なければならない"
  en "when a bank agent intends to change a matter set out in the document listed in Article 52-37, paragraph 2, item 2, it must notify the Prime Minister thereof in advance, as specified by Cabinet Office Order"]
def «第五十二条の三十九第二項の届出義務» (w : «第五十二条の三十九の事実») («銀行代理業者» : Ref «民法».«人»)
    (c : Ref «第五十二条の三十九第二項の変更») : Option (Duty «民法».«人» «国家行政組織法».«行政機関») :=
  if «銀行法».«銀行代理業者» w.«to銀行代理業の事実» «銀行代理業者» ∧
      c ∈ w.«第五十二条の三十九第二項の変更の一覧» «銀行代理業者» then
    some { obligor := .person «銀行代理業者»
           owedTo := .organ («権限を行う行政機関» w.«to権限の委任の事実»
             «第五十二条の三十九第二項の届出の受理の権限» «銀行代理業者»)
           deadline := .inAdvanceOf (w.«第五十二条の三十九_変更しようとする日» c) }
  else none

/-- 第二項: 届出義務を満たす（その者の各変更について、内閣府令で定めるところにより、あらかじめ届け出た。）。 -/
@[provision "52_39/2"]
def «第五十二条の三十九第二項の届出義務を満たす» (w : «第五十二条の三十九の事実»)
    («銀行代理業者» : Ref «民法».«人») : Prop :=
  ∀ c ∈ w.«第五十二条の三十九第二項の変更の一覧» «銀行代理業者»,
    ∀ d ∈ («第五十二条の三十九第二項の届出義務» w «銀行代理業者» c).toList,
      (∃ f ∈ (w.«第五十二条の三十九第二項_届け出た日» c).toList, d.deadline.metBy f false = true) ∧
      «第五十二条の三十九第二項の内閣府令で定めるところによる» w c

instance (w : «第五十二条の三十九の事実») (p : Ref «民法».«人») :
    Decidable («第五十二条の三十九第二項の届出義務を満たす» w p) := by
  unfold «第五十二条の三十九第二項の届出義務を満たす»; infer_instance

end «銀行法»
