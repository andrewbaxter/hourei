import Horei
import Law.L356AC0000000059.Art2
import Law.L356AC0000000059.Art59

/-! # 銀行法 第五十二条の七十九（手続実施基本契約の締結等の届出）

指定紛争解決機関（第二条第二十四項）は、次の各号のいずれかに該当するときは、内閣府令で定めるところに
より、その旨を内閣総理大臣に届け出なければならない。

読み方（関係による符号化。`Horei.Relation`）:

* 指定紛争解決機関は人（`Ref «民法».«人»`）であり、指定紛争解決機関であるかは第二条第二十四項
  （`«指定紛争解決機関»`）でその人について判断する。
* 届出は一の事由ごとに問う。一の事由は実体（`«第五十二条の七十九の届出事由»`）であり、その事由が生じた
  機関、事由の別、事由に係る契約、事由の日、届出の日、内閣府令で定めるところにより届け出たかは事由の事実
  である（旧符号化は事由ごとの記録に関係者の一覧と機関の記録を持たせていた。）。
* 第一号: 銀行業関係業者と手続実施基本契約（第二条第三十二項）を締結し、又は当該手続実施基本契約を
  終了したとき。契約は第二条の実体 `«締結される契約»` であり、当該機関が一方の当事者であり、手続実施基本
  契約（相手方が銀行業関係業者であることを含む。）であるかを第二条の `«手続実施基本契約»` で判断する。
  契約は事由が締結又は終了である場合に限つて問う。
* 第二号: その他内閣府令で定めるとき（銀行法施行規則第三十四条の七十七第二項。未符号化）は事由の別の構成子
  `.«その他»` がその号の文言を持ち、内閣府令で定めるときに当たるかは事由の事実を読む `status "delegated"` の
  定義とする（その他の事由である場合に限つて問う。）。
* 法律に期限の定めがない（内閣府令で定めるところによる）ので `.continuing` とし、内閣府令で定めるところ
  により届け出たか（期限・方法。委任事項）を入力とする（第五十三条と同じ扱い）。義務は内閣総理大臣に対する
  届出であり、第五十九条により届出を受ける権限を行う行政機関に対して負う。罰則（第六十三条の三）は
  この条にはない。 -/

open Horei

namespace «銀行法»

instrument "356AC0000000059" "356AC0000000059_20260812_508AC0000000064" "法律" "銀行法"

/-! ## 事実 -/

/-- 第一項各号: 届出の事由の別。 -/
@[provision "52_79/1", term "次の各号" en "the following items (which event applies)"]
inductive «第五十二条の七十九の事由の別» where
  /-- 第一号: 手続実施基本契約を締結した。 -/
  | «手続実施基本契約の締結»
  /-- 第一号: 当該手続実施基本契約を終了した。 -/
  | «手続実施基本契約の終了»
  /-- 第二号: その他の事由。 -/
  | «その他»
  deriving Repr, DecidableEq
attribute [provision "52_79/1/1", term "締結した" en "concluded"] «銀行法».«第五十二条の七十九の事由の別».«手続実施基本契約の締結»
attribute [provision "52_79/1/1", term "当該手続実施基本契約を終了した" en "terminated the basic contract for implementation of procedures"] «銀行法».«第五十二条の七十九の事由の別».«手続実施基本契約の終了»
attribute [provision "52_79/1/2", term "その他内閣府令で定めるとき" en "other cases specified by Cabinet Office Order"] «銀行法».«第五十二条の七十九の事由の別».«その他»

/-- 第一項: 指定紛争解決機関についての一の届出の事由。 -/
@[provision "52_79/1", term "次の各号のいずれかに該当する" en "(one event of) falling under any of the following items", entity]
structure «第五十二条の七十九の届出事由» where
  deriving Repr, DecidableEq

/-- 第五十二条の七十九の判断に必要な、届出の事由とその届出に関する事実。 -/
@[provision "52_79/1", situation]
structure «第五十二条の七十九の届出の事実» extends «紛争解決等業務の事実», «権限の委任の事実» where
  /-- その事由が生じた者（届出をすべき者）。 -/
  «第五十二条の七十九_事由が生じた機関» : Ref «第五十二条の七十九の届出事由» → Ref «民法».«人»
  /-- 事由の別。 -/
  «第五十二条の七十九_事由の別» : Ref «第五十二条の七十九の届出事由» → «第五十二条の七十九の事由の別»
  /-- 第一号: 締結し、又は終了した契約（事由が締結又は終了である場合に限つて問う。）。 -/
  «第五十二条の七十九_事由に係る契約» : Ref «第五十二条の七十九の届出事由» → Ref «締結される契約»
  /-- 第二号: その事由が内閣府令で定めるときに当たるか（委任事項。その他の事由である場合に限つて問う。）。 -/
  «第五十二条の七十九_内閣府令で定めるときに当たる» : Ref «第五十二条の七十九の届出事由» → Bool
  /-- 事由が生じた日（契約を締結し、又は終了した日など）。 -/
  «第五十二条の七十九_事由の日» : Ref «第五十二条の七十九の届出事由» → Date
  /-- 内閣総理大臣に届け出た日。届け出ていなければ none。 -/
  «第五十二条の七十九_届出の日» : Ref «第五十二条の七十九の届出事由» → Option Date
  /-- 内閣府令で定めるところにより（その定める期限・方法に従つて）届け出たか（委任事項）。 -/
  «第五十二条の七十九_内閣府令で定めるところにより届け出た» : Ref «第五十二条の七十九の届出事由» → Bool
attribute [provision "52_79/1", term "指定紛争解決機関は、次の各号のいずれかに該当するとき" en "when the designated dispute resolution organization falls under any of the following items (the organization to which the event occurred)"] «銀行法».«第五十二条の七十九の届出の事実».«第五十二条の七十九_事由が生じた機関»
attribute [provision "52_79/1", term "次の各号" en "the following items (which one applies)"] «銀行法».«第五十二条の七十九の届出の事実».«第五十二条の七十九_事由の別»
attribute [provision "52_79/1/1", term "手続実施基本契約" en "basic contract for implementation of procedures concerned" context "銀行業関係業者と手続実施基本契約を締結した"] «銀行法».«第五十二条の七十九の届出の事実».«第五十二条の七十九_事由に係る契約»
attribute [provision "52_79/1/2", term "内閣府令で定めるとき" en "cases specified by Cabinet Office Order" status "delegated"] «銀行法».«第五十二条の七十九の届出の事実».«第五十二条の七十九_内閣府令で定めるときに当たる»
attribute [provision "52_79/1", term "該当するとき" en "(the date on which it) falls under (an item)"] «銀行法».«第五十二条の七十九の届出の事実».«第五十二条の七十九_事由の日»
attribute [provision "52_79/1", term "その旨を内閣総理大臣に届け出" en "notify the Prime Minister to that effect (date notified)"] «銀行法».«第五十二条の七十九の届出の事実».«第五十二条の七十九_届出の日»
attribute [provision "52_79/1", term "内閣府令で定めるところにより" en "as specified by Cabinet Office Order (whether the notification followed it)" status "delegated"] «銀行法».«第五十二条の七十九の届出の事実».«第五十二条の七十九_内閣府令で定めるところにより届け出た»

/-! ## 権限 -/

/-- 第一項: 手続実施基本契約の締結等の届出を受ける権限。 -/
@[provision "52_79/1", term "内閣総理大臣に届け出"
    en "(the authority to receive what is) notified to the Prime Minister"]
def «第五十二条の七十九の届出の受理の権限» : Ref «権限» :=
  named% "銀行法第五十二条の七十九の届出の受理"

/-! ## 第一号 -/

/-- 第一号: 契約 c が、当該機関を一方の当事者とし銀行業関係業者を他方の当事者とする手続実施基本契約である。 -/
@[provision "52_79/1/1", term "銀行業関係業者と手続実施基本契約" en "a basic contract for implementation of procedures with a banking-related business operator"]
def «第五十二条の七十九_当該機関と銀行業関係業者との手続実施基本契約» (w : «第五十二条の七十九の届出の事実»)
    («指定紛争解決機関» : Ref «民法».«人») (c : Ref «締結される契約») : Prop :=
  w.«契約の一方の当事者» c = «指定紛争解決機関» ∧
  «銀行業関係業者» w.«to電子決済等取扱業の事実» (w.«契約の他方の当事者» c) ∧
  «手続実施基本契約» w.«to紛争解決等業務の事実» c

instance (w : «第五十二条の七十九の届出の事実») (p : Ref «民法».«人») (c : Ref «締結される契約») :
    Decidable («第五十二条の七十九_当該機関と銀行業関係業者との手続実施基本契約» w p c) := by
  unfold «第五十二条の七十九_当該機関と銀行業関係業者との手続実施基本契約»; infer_instance

/-- 第一号: 銀行業関係業者と手続実施基本契約を締結したとき、又は当該手続実施基本契約を終了したとき。 -/
@[provision "52_79/1/1", term "銀行業関係業者と手続実施基本契約を締結したとき、又は当該手続実施基本契約を終了したとき" en "when it has concluded a basic contract for implementation of procedures with a banking-related business operator, or has terminated that contract"]
def «第五十二条の七十九第一号該当» (w : «第五十二条の七十九の届出の事実») («指定紛争解決機関» : Ref «民法».«人»)
    («事由» : Ref «第五十二条の七十九の届出事由») : Prop :=
  (w.«第五十二条の七十九_事由の別» «事由» = .«手続実施基本契約の締結» ∨
    w.«第五十二条の七十九_事由の別» «事由» = .«手続実施基本契約の終了») ∧
  «第五十二条の七十九_当該機関と銀行業関係業者との手続実施基本契約» w «指定紛争解決機関»
    (w.«第五十二条の七十九_事由に係る契約» «事由»)

instance (w : «第五十二条の七十九の届出の事実») (p : Ref «民法».«人») (x : Ref «第五十二条の七十九の届出事由») :
    Decidable («第五十二条の七十九第一号該当» w p x) := by
  unfold «第五十二条の七十九第一号該当»; infer_instance

/-! ## 第二号 -/

/-- 第二号: その他内閣府令で定めるとき（委任事項。銀行法施行規則第三十四条の七十七第二項は未符号化であり
入力とする。）。 -/
@[provision "52_79/1/2", term "内閣府令で定めるとき" en "cases specified by Cabinet Office Order" status "delegated"]
def «第五十二条の七十九_内閣府令で定めるとき» (w : «第五十二条の七十九の届出の事実»)
    («事由» : Ref «第五十二条の七十九の届出事由») : Prop :=
  w.«第五十二条の七十九_内閣府令で定めるときに当たる» «事由» = true

instance (w : «第五十二条の七十九の届出の事実») (x : Ref «第五十二条の七十九の届出事由») :
    Decidable («第五十二条の七十九_内閣府令で定めるとき» w x) := by
  unfold «第五十二条の七十九_内閣府令で定めるとき»; infer_instance

/-! ## 柱書 届出義務 -/

/-- 第一項: 指定紛争解決機関が次の各号のいずれかに該当するとき（その事由がその機関に生じ、第一号又は第二号に
当たる。）。 -/
@[provision "52_79/1", term "指定紛争解決機関は、次の各号のいずれかに該当するとき" en "when the designated dispute resolution organization falls under any of the following items"]
def «第五十二条の七十九各号のいずれかに該当する» (w : «第五十二条の七十九の届出の事実»)
    («指定紛争解決機関» : Ref «民法».«人») («事由» : Ref «第五十二条の七十九の届出事由») : Prop :=
  w.«第五十二条の七十九_事由が生じた機関» «事由» = «指定紛争解決機関» ∧
  («第五十二条の七十九第一号該当» w «指定紛争解決機関» «事由» ∨
    (w.«第五十二条の七十九_事由の別» «事由» = .«その他» ∧ «第五十二条の七十九_内閣府令で定めるとき» w «事由»))

instance (w : «第五十二条の七十九の届出の事実») (p : Ref «民法».«人») (x : Ref «第五十二条の七十九の届出事由») :
    Decidable («第五十二条の七十九各号のいずれかに該当する» w p x) := by
  unfold «第五十二条の七十九各号のいずれかに該当する»; infer_instance

/-- 第一項: 指定紛争解決機関は、次の各号のいずれかに該当するときは、内閣府令で定めるところにより、その旨を
内閣総理大臣に届け出なければならない（法律に期限の定めがなく、内閣府令で定めるところによる。届出を受ける
権限を行う行政機関に対して負う。）。 -/
@[provision "52_79/1", term "指定紛争解決機関は、次の各号のいずれかに該当するときは、内閣府令で定めるところにより、その旨を内閣総理大臣に届け出なければならない" en "a designated dispute resolution organization must, when it falls under any of the following items, notify the Prime Minister to that effect as specified by Cabinet Office Order"]
def «第五十二条の七十九の届出義務» (w : «第五十二条の七十九の届出の事実»)
    («指定紛争解決機関» : Ref «民法».«人») («事由» : Ref «第五十二条の七十九の届出事由») :
    Option (Duty «民法».«人» «国家行政組織法».«行政機関») :=
  if «銀行法».«指定紛争解決機関» w.«to紛争解決等業務の事実» «指定紛争解決機関» ∧
      «第五十二条の七十九各号のいずれかに該当する» w «指定紛争解決機関» «事由» then
    some { obligor := .person «指定紛争解決機関»
           owedTo := .organ («権限を行う行政機関» w.«to権限の委任の事実»
             «第五十二条の七十九の届出の受理の権限» «指定紛争解決機関»)
           deadline := .continuing }
  else none

/-- 第一項の届出義務を満たす: 義務が生じていれば、内閣府令で定めるところにより内閣総理大臣に届け出た。 -/
@[provision "52_79/1"]
def «第五十二条の七十九の届出義務を満たす» (w : «第五十二条の七十九の届出の事実»)
    («指定紛争解決機関» : Ref «民法».«人») («事由» : Ref «第五十二条の七十九の届出事由») : Prop :=
  ∀ d ∈ («第五十二条の七十九の届出義務» w «指定紛争解決機関» «事由»).toList,
    ∃ f ∈ (w.«第五十二条の七十九_届出の日» «事由»).toList,
      d.deadline.metBy f (w.«第五十二条の七十九_内閣府令で定めるところにより届け出た» «事由») = true ∧
      w.«第五十二条の七十九_内閣府令で定めるところにより届け出た» «事由» = true

instance (w : «第五十二条の七十九の届出の事実») (p : Ref «民法».«人») (x : Ref «第五十二条の七十九の届出事由») :
    Decidable («第五十二条の七十九の届出義務を満たす» w p x) := by
  unfold «第五十二条の七十九の届出義務を満たす»; infer_instance

end «銀行法»
