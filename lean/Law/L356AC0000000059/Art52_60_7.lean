import Horei
import Law.L129AC0000000089.Art141
import Law.L129AC0000000089.Persons
import Law.L323AC0000000120.Organs
import Law.L356AC0000000059.Art2
import Law.L356AC0000000059.Art59
import Law.L356AC0000000059.Art52_60_4

/-! # 銀行法 第五十二条の六十の七（変更の届出）

電子決済等取扱業者が、登録申請書の記載事項（第五十二条の六十の四第一項各号）を変更しようとするときに
あらかじめする届出（第一項。第五号・第六号の事項に限る。）、変更があつたときに三十日以内にする届出
（第二項）と、届出を受理した内閣総理大臣の電子決済等取扱業者登録簿への登録（第三項）を符号化する。

読み方（関係による符号化。`Horei.Relation`）:

* 届出をする者は人（`Ref «民法».«人»`）であり、電子決済等取扱業者であるかは第二条第十八項の
  `«電子決済等取扱業者»` でその人について判断する。
* 一の変更は実体（`«第五十二条の六十の七の変更»`）であり、その者のする第五十二条の六十の四第一項各号に掲げる事項の
  変更（変更しようとするもの及び変更があつたもの。それ以外の事項の変更は本条に関係しないので挙げない。）は `«第五十二条の六十の七_変更の一覧»` がすべて挙げる。変更する事項（第五十二条の六十の四第一項
  第一号〜第七号の別）、変更の日、届け出た日、内閣府令で定める場合に当たるか、登録簿に登録したかは、その変更の
  事実である。変更する事項（`«第五十二条の六十の七_変更する事項»`）は、第五十二条の六十の四が各号の文言で
  符号化する列挙 `«第五十二条の六十の四第一項各号に掲げる事項»` の値である。
* 第一項の除外（顧客の保護に欠け、又は適正かつ確実な遂行に支障を及ぼすおそれが少ない場合として内閣府令で
  定める場合）、第二項の「内閣府令で定める場合」「内閣府令で定めるところにより」は委任事項
  （`status "delegated"`）の入力とする。
* 第一項は「変更しようとするとき…あらかじめ」なので、変更の日に先立つ届出（`.inAdvanceOf`）とする。
* 第二項括弧書（前項の規定による届出をした場合を除く。）は、同じ変更について第一項の届出義務が生じ、
  その届出をしたこととする。第二項の期間は変更があつた日から三十日（初日不算入）で、行政機関の休日に当たる
  末日は繰り下げる（期間の末日は民法第百四十一条 `«民法».«期間の末日»`、繰下げは `Date.rollForward`）。行政機関の休日は誰の事実でもないので、規定の引数とする。
* 第一項・第二項の届出は内閣総理大臣に対するもので、第五十九条により届出を受ける権限を行う行政機関に対して
  負う（権限 `«第五十二条の六十の七第一項の届出の受理の権限»`・`«第五十二条の六十の七第二項の届出の受理の権限»`、
  権限に係る者は電子決済等取扱業者）。
* 第三項は内閣総理大臣の義務で、第五十九条により登録の権限（`«第五十二条の六十の七第三項の登録の権限»`）を
  行う行政機関が負う。特定の者に対して負うものではなく、期限の定めがないので `.continuing` とする。
  電子決済等取扱業者登録簿（第五十二条の六十の五）は未符号化であり、登録したかは変更の事実とする。 -/

open Horei

namespace «銀行法»

instrument "356AC0000000059" "356AC0000000059_20260812_508AC0000000064" "法律" "銀行法"

/-! ## 事実 -/

/-- 第一項・第二項: 電子決済等取扱業者がする、第五十二条の六十の四第一項各号に掲げる事項の一の変更
（変更しようとするもの又は変更があつたもの）。 -/
@[provision "52_60_7/2", term "変更" en "change", entity]
structure «第五十二条の六十の七の変更» where
  deriving Repr, DecidableEq

/-- 本条の判断に必要な、電子決済等取扱業者の変更とその届出に関する事実。 -/
@[provision "52_60_7", situation]
structure «第五十二条の六十の七の事実» extends «電子決済等取扱業の事実», «権限の委任の事実» where
  /-- その者のする第五十二条の六十の四第一項各号に掲げる事項の変更（変更しようとするもの及び変更があつたもの。
  すべて）。 -/
  «第五十二条の六十の七_変更の一覧» : Ref «民法».«人» → List (Ref «第五十二条の六十の七の変更»)
  /-- 変更の日（変更しようとする日、変更があつた日）。 -/
  «第五十二条の六十の七_変更の日» : Ref «第五十二条の六十の七の変更» → Date
  /-- 第一項括弧書: 電子決済等取扱業の顧客の保護に欠け、又は電子決済等取扱業の適正かつ確実な遂行に支障を
  及ぼすおそれが少ない場合として内閣府令で定める場合に当たるか（委任事項。第五号・第六号の事項の変更に限つて
  問う。）。 -/
  «第五十二条の六十の七第一項_内閣府令で定める場合に当たる» : Ref «第五十二条の六十の七の変更» → Bool
  /-- 第一項: その変更について、その旨を内閣総理大臣に届け出た日（届け出ていなければ none）。 -/
  «第五十二条の六十の七第一項_届け出た日» : Ref «第五十二条の六十の七の変更» → Option Date
  /-- 第二項: 内閣府令で定める場合（届出を要しない場合）に当たるか（委任事項）。 -/
  «第五十二条の六十の七第二項_内閣府令で定める場合に当たる» : Ref «第五十二条の六十の七の変更» → Bool
  /-- 第二項: その変更について、その旨を内閣総理大臣に届け出た日（届け出ていなければ none）。 -/
  «第五十二条の六十の七第二項_届け出た日» : Ref «第五十二条の六十の七の変更» → Option Date
  /-- 第二項: 届出が内閣府令で定めるところによるものか（委任事項）。 -/
  «第五十二条の六十の七第二項_届出が内閣府令で定めるところによる» : Ref «第五十二条の六十の七の変更» → Bool
  /-- 第三項: 内閣総理大臣が、届出があつた事項を電子決済等取扱業者登録簿に登録したか。 -/
  «第五十二条の六十の七第三項_届出があつた事項を登録簿に登録した» : Ref «第五十二条の六十の七の変更» → Bool
  /-- 変更する（変更があつた）事項が第五十二条の六十の四第一項各号に掲げる事項のいずれか。 -/
  «第五十二条の六十の七_変更する事項» : Ref «第五十二条の六十の七の変更» → «第五十二条の六十の四第一項各号に掲げる事項»
attribute [provision "52_60_7/2", term "第五十二条の六十の四第一項各号に掲げる事項について変更があつた" en "changes in the matters listed in the items of Article 52-60-4, paragraph 1"] «銀行法».«第五十二条の六十の七の事実».«第五十二条の六十の七_変更の一覧»
attribute [provision "52_60_7/2", term "第五十二条の六十の四第一項各号に掲げる事項" en "which of the matters listed in the items of Article 52-60-4, paragraph 1 is changed"] «銀行法».«第五十二条の六十の七の事実».«第五十二条の六十の七_変更する事項»
attribute [provision "52_60_7/2", term "変更があつた" en "date on which the change occurs"] «銀行法».«第五十二条の六十の七の事実».«第五十二条の六十の七_変更の日»
attribute [provision "52_60_7/1", term "電子決済等取扱業の顧客の保護に欠け、又は電子決済等取扱業の適正かつ確実な遂行に支障を及ぼすおそれが少ない場合として内閣府令で定める場合" en "falls under the cases specified by Cabinet Office Order as unlikely to harm customer protection or the proper and secure conduct of the business" status "delegated"] «銀行法».«第五十二条の六十の七の事実».«第五十二条の六十の七第一項_内閣府令で定める場合に当たる»
attribute [provision "52_60_7/1", term "その旨を内閣総理大臣に届け出" en "date of notifying the Prime Minister thereof (in advance)"] «銀行法».«第五十二条の六十の七の事実».«第五十二条の六十の七第一項_届け出た日»
attribute [provision "52_60_7/2", term "内閣府令で定める場合" en "falls under the cases specified by Cabinet Office Order" status "delegated"] «銀行法».«第五十二条の六十の七の事実».«第五十二条の六十の七第二項_内閣府令で定める場合に当たる»
attribute [provision "52_60_7/2", term "その旨を内閣総理大臣に届け出" en "date of notifying the Prime Minister thereof"] «銀行法».«第五十二条の六十の七の事実».«第五十二条の六十の七第二項_届け出た日»
attribute [provision "52_60_7/2", term "内閣府令で定めるところにより" en "the notification was made as specified by Cabinet Office Order" status "delegated"] «銀行法».«第五十二条の六十の七の事実».«第五十二条の六十の七第二項_届出が内閣府令で定めるところによる»
attribute [provision "52_60_7/3", term "届出があつた事項を電子決済等取扱業者登録簿に登録" actor "内閣総理大臣" en "entered the notified matters in the register of electronic payment handling service providers"] «銀行法».«第五十二条の六十の七の事実».«第五十二条の六十の七第三項_届出があつた事項を登録簿に登録した»

/-! ## 権限 -/

/-- 第一項: 変更の届出を受ける権限（内閣総理大臣の権限。第五十九条により委任される。）。 -/
@[provision "52_60_7/1", term "内閣総理大臣に届け出"
    en "notify the Prime Minister (authority to receive the advance notification of change by an electronic payment handling service provider)"]
def «第五十二条の六十の七第一項の届出の受理の権限» : Ref «権限» :=
  named% "銀行法第五十二条の六十の七第一項の届出の受理"

/-- 第二項: 変更の届出を受ける権限（内閣総理大臣の権限。第五十九条により委任される。）。 -/
@[provision "52_60_7/2", term "内閣総理大臣に届け出"
    en "notify the Prime Minister (authority to receive the notification of change by an electronic payment handling service provider)"]
def «第五十二条の六十の七第二項の届出の受理の権限» : Ref «権限» :=
  named% "銀行法第五十二条の六十の七第二項の届出の受理"

/-- 第三項: 届出があつた事項を電子決済等取扱業者登録簿に登録する権限（内閣総理大臣の権限。第五十九条により
委任される。）。 -/
@[provision "52_60_7/3", term "電子決済等取扱業者登録簿に登録"
    en "enter in the register of electronic payment handling service providers (authority to enter notified changes)"]
def «第五十二条の六十の七第三項の登録の権限» : Ref «権限» :=
  named% "銀行法第五十二条の六十の七第三項の登録"

/-! ## 第一項 -/

/-- 第一項: 第五十二条の六十の四第一項第五号（委託銀行の商号）又は第六号（業務の内容及び方法）に掲げる事項の
変更である。 -/
@[provision "52_60_7/1", term "第五十二条の六十の四第一項第五号又は第六号に掲げる事項のいずれかを変更しようとする"
    en "intends to change either of the matters listed in Article 52-60-4, paragraph 1, item 5 or 6"]
def «第五十二条の六十の七第一項_第五号又は第六号に掲げる事項の変更» (w : «第五十二条の六十の七の事実»)
    (c : Ref «第五十二条の六十の七の変更») : Prop :=
  (match w.«第五十二条の六十の七_変更する事項» c with
    | .«委託銀行の商号» _ => true
    | .«業務の内容及び方法» => true
    | _ => false) = true

instance (w : «第五十二条の六十の七の事実») (c : Ref «第五十二条の六十の七の変更») :
    Decidable («第五十二条の六十の七第一項_第五号又は第六号に掲げる事項の変更» w c) := by
  unfold «第五十二条の六十の七第一項_第五号又は第六号に掲げる事項の変更»; infer_instance

/-- 第一項括弧書: 電子決済等取扱業の顧客の保護に欠け、又は電子決済等取扱業の適正かつ確実な遂行に支障を及ぼす
おそれが少ない場合として内閣府令で定める場合（委任事項）。 -/
@[provision "52_60_7/1", term "電子決済等取扱業の顧客の保護に欠け、又は電子決済等取扱業の適正かつ確実な遂行に支障を及ぼすおそれが少ない場合として内閣府令で定める場合" en "cases specified by Cabinet Office Order as unlikely to harm customer protection or the proper and secure conduct of the business" status "delegated"]
def «第五十二条の六十の七第一項の内閣府令で定める場合» (w : «第五十二条の六十の七の事実»)
    (c : Ref «第五十二条の六十の七の変更») : Prop :=
  w.«第五十二条の六十の七第一項_内閣府令で定める場合に当たる» c = true

instance (w : «第五十二条の六十の七の事実») (c : Ref «第五十二条の六十の七の変更») :
    Decidable («第五十二条の六十の七第一項の内閣府令で定める場合» w c) := by
  unfold «第五十二条の六十の七第一項の内閣府令で定める場合»; infer_instance

/-- 第一項: 電子決済等取扱業者は、第五十二条の六十の四第一項第五号又は第六号に掲げる事項のいずれかを変更しよう
とするとき（内閣府令で定める場合を除く。）は、あらかじめ、その旨を内閣総理大臣に届け出なければならない
（届出を受ける権限を行う行政機関に対して負う。）。 -/
@[provision "52_60_7/1",
  term "電子決済等取扱業者は、第五十二条の六十の四第一項第五号又は第六号に掲げる事項のいずれかを変更しようとするとき（電子決済等取扱業の顧客の保護に欠け、又は電子決済等取扱業の適正かつ確実な遂行に支障を及ぼすおそれが少ない場合として内閣府令で定める場合を除く。）は、あらかじめ、その旨を内閣総理大臣に届け出なければならない"
  en "when an electronic payment handling service provider intends to change either of the matters listed in Article 52-60-4, paragraph 1, item 5 or 6 (except in cases specified by Cabinet Office Order as unlikely to harm customer protection or the proper and secure conduct of the business), it must notify the Prime Minister thereof in advance"]
def «第五十二条の六十の七第一項の届出義務» (w : «第五十二条の六十の七の事実»)
    («電子決済等取扱業者» : Ref «民法».«人») («変更» : Ref «第五十二条の六十の七の変更») :
    Option (Duty «民法».«人» «国家行政組織法».«行政機関») :=
  if «銀行法».«電子決済等取扱業者» w.«to電子決済等取扱業の事実» «電子決済等取扱業者» ∧
      «変更» ∈ w.«第五十二条の六十の七_変更の一覧» «電子決済等取扱業者» ∧
      unless' («第五十二条の六十の七第一項_第五号又は第六号に掲げる事項の変更» w «変更»)
        («第五十二条の六十の七第一項の内閣府令で定める場合» w «変更») then
    some { obligor := .person «電子決済等取扱業者»
           owedTo := .organ («権限を行う行政機関» w.«to権限の委任の事実»
             «第五十二条の六十の七第一項の届出の受理の権限» «電子決済等取扱業者»)
           deadline := .inAdvanceOf (w.«第五十二条の六十の七_変更の日» «変更») }
  else none

/-- 第一項: 一の変更について届出義務を満たす（義務が生じていれば、あらかじめ届け出た。）。 -/
@[provision "52_60_7/1"]
def «第五十二条の六十の七第一項_変更について届出義務を満たす» (w : «第五十二条の六十の七の事実»)
    («電子決済等取扱業者» : Ref «民法».«人») («変更» : Ref «第五十二条の六十の七の変更») : Prop :=
  ∀ d ∈ («第五十二条の六十の七第一項の届出義務» w «電子決済等取扱業者» «変更»).toList,
    ∃ f ∈ (w.«第五十二条の六十の七第一項_届け出た日» «変更»).toList, d.deadline.metBy f false = true

instance (w : «第五十二条の六十の七の事実») (p : Ref «民法».«人») (c : Ref «第五十二条の六十の七の変更») :
    Decidable («第五十二条の六十の七第一項_変更について届出義務を満たす» w p c) := by
  unfold «第五十二条の六十の七第一項_変更について届出義務を満たす»; infer_instance

/-! ## 第二項 -/

/-- 第二項括弧書: 前項の規定による届出をした場合（同じ変更について前項の届出義務が生じ、その届出をした。）。 -/
@[provision "52_60_7/2", term "前項の規定による届出をした"
    en "has made the notification under the preceding paragraph"]
def «第五十二条の六十の七第二項_前項の規定による届出をした» (w : «第五十二条の六十の七の事実»)
    («電子決済等取扱業者» : Ref «民法».«人») («変更» : Ref «第五十二条の六十の七の変更») : Prop :=
  («第五十二条の六十の七第一項の届出義務» w «電子決済等取扱業者» «変更»).isSome ∧
    (w.«第五十二条の六十の七第一項_届け出た日» «変更»).isSome

instance (w : «第五十二条の六十の七の事実») (p : Ref «民法».«人») (c : Ref «第五十二条の六十の七の変更») :
    Decidable («第五十二条の六十の七第二項_前項の規定による届出をした» w p c) := by
  unfold «第五十二条の六十の七第二項_前項の規定による届出をした»; infer_instance

/-- 第二項: 内閣府令で定める場合（届出を要しない場合。委任事項）。 -/
@[provision "52_60_7/2", term "内閣府令で定める場合" en "cases specified by Cabinet Office Order exempt from notification of change" status "delegated"]
def «第五十二条の六十の七第二項の内閣府令で定める場合» (w : «第五十二条の六十の七の事実»)
    (c : Ref «第五十二条の六十の七の変更») : Prop :=
  w.«第五十二条の六十の七第二項_内閣府令で定める場合に当たる» c = true

instance (w : «第五十二条の六十の七の事実») (c : Ref «第五十二条の六十の七の変更») :
    Decidable («第五十二条の六十の七第二項の内閣府令で定める場合» w c) := by
  unfold «第五十二条の六十の七第二項の内閣府令で定める場合»; infer_instance

/-- 第二項: 内閣府令で定めるところによる届出（委任事項）。 -/
@[provision "52_60_7/2", term "内閣府令で定めるところにより" en "manner specified by Cabinet Office Order for notification of change" status "delegated"]
def «第五十二条の六十の七第二項の内閣府令で定めるところによる» (w : «第五十二条の六十の七の事実»)
    (c : Ref «第五十二条の六十の七の変更») : Prop :=
  w.«第五十二条の六十の七第二項_届出が内閣府令で定めるところによる» c = true

instance (w : «第五十二条の六十の七の事実») (c : Ref «第五十二条の六十の七の変更») :
    Decidable («第五十二条の六十の七第二項の内閣府令で定めるところによる» w c) := by
  unfold «第五十二条の六十の七第二項の内閣府令で定めるところによる»; infer_instance

/-- 第二項: 届出の期間（変更があつた日から三十日）。 -/
@[provision "52_60_7/2", term "三十日" en "thirty days"]
def «第五十二条の六十の七第二項の期間» : Period := .days 30

/-- 第二項: 電子決済等取扱業者は、第五十二条の六十の四第一項各号に掲げる事項について変更があつたとき（前項の
規定による届出をした場合を除く。）は、内閣府令で定める場合を除き、内閣府令で定めるところにより、その日から
三十日以内に、その旨を内閣総理大臣に届け出なければならない（届出を受ける権限を行う行政機関に対して負う。
末日が行政機関の休日に当たるときは翌開庁日まで）。 -/
@[provision "52_60_7/2",
  term "電子決済等取扱業者は、第五十二条の六十の四第一項各号に掲げる事項について変更があつたとき（前項の規定による届出をした場合を除く。）は、内閣府令で定める場合を除き、内閣府令で定めるところにより、その日から三十日以内に、その旨を内閣総理大臣に届け出なければならない"
  en "when a change occurs in a matter listed in the items of Article 52-60-4, paragraph 1 (except where the notification under the preceding paragraph has been made), an electronic payment handling service provider must, except in cases specified by Cabinet Office Order, notify the Prime Minister thereof within thirty days from that day, as specified by Cabinet Office Order"]
def «第五十二条の六十の七第二項の届出義務» («行政機関の休日» : List Date) (w : «第五十二条の六十の七の事実»)
    («電子決済等取扱業者» : Ref «民法».«人») («変更» : Ref «第五十二条の六十の七の変更») :
    Option (Duty «民法».«人» «国家行政組織法».«行政機関») :=
  if «銀行法».«電子決済等取扱業者» w.«to電子決済等取扱業の事実» «電子決済等取扱業者» ∧
      «変更» ∈ w.«第五十二条の六十の七_変更の一覧» «電子決済等取扱業者» ∧
      ¬ («第五十二条の六十の七第二項_前項の規定による届出をした» w «電子決済等取扱業者» «変更» ∨
          «第五十二条の六十の七第二項の内閣府令で定める場合» w «変更») then
    some { obligor := .person «電子決済等取扱業者»
           owedTo := .organ («権限を行う行政機関» w.«to権限の委任の事実»
             «第五十二条の六十の七第二項の届出の受理の権限» «電子決済等取扱業者»)
           deadline := .between (w.«第五十二条の六十の七_変更の日» «変更»)
             (Date.rollForward
               («民法».«期間の末日» { «期間» := «第五十二条の六十の七第二項の期間», «期間の初日» := w.«第五十二条の六十の七_変更の日» «変更», «午前零時から始まる» := false })
               «行政機関の休日» true) }
  else none

/-- 第二項: 一の変更について届出義務を満たす（義務が生じていれば、内閣府令で定めるところにより、期間内に
届け出た。）。 -/
@[provision "52_60_7/2"]
def «第五十二条の六十の七第二項_変更について届出義務を満たす» («行政機関の休日» : List Date)
    (w : «第五十二条の六十の七の事実») («電子決済等取扱業者» : Ref «民法».«人»)
    («変更» : Ref «第五十二条の六十の七の変更») : Prop :=
  ∀ d ∈ («第五十二条の六十の七第二項の届出義務» «行政機関の休日» w «電子決済等取扱業者» «変更»).toList,
    (∃ f ∈ (w.«第五十二条の六十の七第二項_届け出た日» «変更»).toList, d.deadline.metBy f false = true) ∧
    «第五十二条の六十の七第二項の内閣府令で定めるところによる» w «変更»

instance (h : List Date) (w : «第五十二条の六十の七の事実») (p : Ref «民法».«人»)
    (c : Ref «第五十二条の六十の七の変更») :
    Decidable («第五十二条の六十の七第二項_変更について届出義務を満たす» h w p c) := by
  unfold «第五十二条の六十の七第二項_変更について届出義務を満たす»; infer_instance

/-! ## 第三項 -/

/-- 第三項: 前二項の規定による届出を受理した（いずれかの項の届出義務が生じ、その届出があつた。）。 -/
@[provision "52_60_7/3", term "前二項の規定による届出を受理した"
    en "has received a notification under the preceding two paragraphs"]
def «第五十二条の六十の七第三項_前二項の規定による届出を受理した» («行政機関の休日» : List Date)
    (w : «第五十二条の六十の七の事実») («電子決済等取扱業者» : Ref «民法».«人»)
    («変更» : Ref «第五十二条の六十の七の変更») : Prop :=
  ((«第五十二条の六十の七第一項の届出義務» w «電子決済等取扱業者» «変更»).isSome ∧
    (w.«第五十二条の六十の七第一項_届け出た日» «変更»).isSome) ∨
  ((«第五十二条の六十の七第二項の届出義務» «行政機関の休日» w «電子決済等取扱業者» «変更»).isSome ∧
    (w.«第五十二条の六十の七第二項_届け出た日» «変更»).isSome)

instance (h : List Date) (w : «第五十二条の六十の七の事実») (p : Ref «民法».«人»)
    (c : Ref «第五十二条の六十の七の変更») :
    Decidable («第五十二条の六十の七第三項_前二項の規定による届出を受理した» h w p c) := by
  unfold «第五十二条の六十の七第三項_前二項の規定による届出を受理した»; infer_instance

/-- 第三項: 内閣総理大臣は、前二項の規定による届出を受理したときは、届出があつた事項を電子決済等取扱業者登録簿
に登録しなければならない（登録の権限を行う行政機関が負う。特定の者に対して負うものではなく、期限の定めは
ない。）。 -/
@[provision "52_60_7/3",
  term "内閣総理大臣は、前二項の規定による届出を受理したときは、届出があつた事項を電子決済等取扱業者登録簿に登録しなければならない"
  actor "内閣総理大臣"
  en "when the Prime Minister has received a notification under the preceding two paragraphs, the Prime Minister must enter the notified matters in the register of electronic payment handling service providers"]
def «第五十二条の六十の七第三項の登録義務» («行政機関の休日» : List Date) (w : «第五十二条の六十の七の事実»)
    («電子決済等取扱業者» : Ref «民法».«人») («変更» : Ref «第五十二条の六十の七の変更») :
    Option (Duty «民法».«人» «国家行政組織法».«行政機関») :=
  if «第五十二条の六十の七第三項_前二項の規定による届出を受理した» «行政機関の休日» w «電子決済等取扱業者» «変更» then
    some { obligor := .organ («権限を行う行政機関» w.«to権限の委任の事実»
             «第五十二条の六十の七第三項の登録の権限» «電子決済等取扱業者»)
           owedTo := .none, deadline := .continuing }
  else none

/-- 第三項: 登録義務を満たす（届出を受理したその者の各変更について、届出があつた事項を登録簿に登録した。）。 -/
@[provision "52_60_7/3"]
def «第五十二条の六十の七第三項の登録義務を満たす» («行政機関の休日» : List Date)
    (w : «第五十二条の六十の七の事実») («電子決済等取扱業者» : Ref «民法».«人») : Prop :=
  ∀ c ∈ w.«第五十二条の六十の七_変更の一覧» «電子決済等取扱業者»,
    ∀ _d ∈ («第五十二条の六十の七第三項の登録義務» «行政機関の休日» w «電子決済等取扱業者» c).toList,
      w.«第五十二条の六十の七第三項_届出があつた事項を登録簿に登録した» c = true

instance (h : List Date) (w : «第五十二条の六十の七の事実») (p : Ref «民法».«人») :
    Decidable («第五十二条の六十の七第三項の登録義務を満たす» h w p) := by
  unfold «第五十二条の六十の七第三項の登録義務を満たす»; infer_instance

end «銀行法»
