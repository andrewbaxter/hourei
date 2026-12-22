import Horei
import Law.L129AC0000000089.Persons
import Law.L323AC0000000120.Organs
import Law.L336AC0000000159.Art31
import Law.L336AC0000000159.Art32

/-!
# 割賦販売法 第三十三条の三（変更の届出）

第一項（登録包括信用購入あつせん業者が第三十二条第一項各号の事項の変更を遅滞なく経済産業大臣に届け出る
義務）、第二項（経済産業大臣が届出のあつた事項を包括信用購入あつせん業者登録簿に登録する義務）、第三項
（第三十二条第二項・第三項の準用）を符号化する。罰則は罰則の条文で符号化する。

関係による符号化（`Horei.Relation`）:

* 届出をする者は人（`Ref «民法».«人»`）であり、登録包括信用購入あつせん業者であるかは第三十一条の
  `«登録包括信用購入あつせん業者»`（`«包括信用購入あつせんの登録に関する事実»`）で判断する。状況
  `«第三十三条の三の事実»` はこれと第三十二条の `«第三十二条の登録の申請の事実»`（添付書類の実体 `«登録申請書の添付書類»` と
  その事実、届出を受ける行政機関を決める第四十八条の権限の事実）を拡張する。
* 第一項の一の変更は実体（`«第三十三条の三_変更»`）であり、その者について第三十二条第一項各号に掲げる事項に
  ついてあつた変更（`«第三十三条の三_あつた変更»`）として挙げる（各号のいずれの事項であるかは義務を左右しない
  ので問わない。）。届出の日、遅滞なく届け出たか、届出に添付した書類、第二項の登録簿への登録は変更の事実とする。参照符号化は一の者について変更が
  あつた事項の一覧と一の届出を記録にしていたので、変更ごとの届出（第三十四条の二第二項第三号が問う。）を
  言えなかつた。義務は変更ごとに生じる。
* 第一項の届出は経済産業大臣に対するものであり、届出を受理する権限（第二項の「受理」。`«第三十三条の三第一項の届出の受理の権限»`、
  `named% "割賦販売法第三十三条の三第一項の届出の受理"`）を第四十八条により行使する行政機関（`«第四十八条_行使者»`）
  に対して負う。第二項の登録の義務は、その届出を受理した行政機関（同じ権限の行使者）が負い、特定の者に対して
  負うものではない（`.none`）。登録には期限の定めがないので `.continuing` とする。
* 「遅滞なく」は判断を要するので、満たしたかは入力とする（`.withoutDelay`）。届出をしなかつた変更は満たさない。
* 第二項の「前項の規定による変更の届出を受理したとき」は、前項の届出義務が生じ、届出があつたこととする。
* 第三項は、第三十二条第二項（添付書類の添付）・第三項（電磁的記録の添付）を変更の届出に準用する。
  第二項の「前項の申請書には」は「第一項の規定による変更の届出には」と読む（本文に読替えの定めはない。）。
  添付書類は第三十二条の実体 `«登録申請書の添付書類»` とその事実で問い、同条の定義をそのまま呼ぶ。添付義務は、
  第一項の届出をする場合に生じる `.continuing` の義務とし、第一項と同じ行政機関に対して負う（参照符号化は
  義務の相手方を持たなかつた。）。
-/

open Horei

namespace «割賦販売法»

instrument "336AC0000000159" "336AC0000000159_20250601_504AC0000000068" "法律" "割賦販売法"

/-! ## 事実 -/

/-- 第一項: 第三十二条第一項各号に掲げる事項についての一の変更。 -/
@[provision "33_3/1", term "変更" en "change", entity]
structure «第三十三条の三_変更» where
  deriving Repr, DecidableEq

/-- 第三十三条の三の判断に必要な、登録包括信用購入あつせん業者とその登録事項の変更・届出に関する事実（人ごと、
変更ごと）。登録は第三十一条、添付書類と届出を受ける行政機関は第三十二条（第四十八条）の事実による。 -/
@[provision "33_3", situation]
structure «第三十三条の三の事実» extends «包括信用購入あつせんの登録に関する事実», «第三十二条の登録の申請の事実» where
  /-- 第一項: その者について第三十二条第一項各号に掲げる事項についてあつた変更（すべて）。 -/
  «第三十三条の三_あつた変更» : Ref «民法».«人» → List (Ref «第三十三条の三_変更»)
  /-- 第一項: その旨を経済産業大臣に届け出た日（届け出ていなければ none）。 -/
  «第三十三条の三_変更の届出の日» : Ref «第三十三条の三_変更» → Option Date
  /-- 第一項: 遅滞なく届け出たか（判断を要する事項。届け出た場合に限つて問う。）。 -/
  «第三十三条の三_変更を遅滞なく届け出た» : Ref «第三十三条の三_変更» → Bool
  /-- 第三項: 変更の届出に添付した書類（第三十二条第二項・第三項の準用。届け出た場合に限つて問う。）。 -/
  «第三十三条の三_変更の届出の添付書類» : Ref «第三十三条の三_変更» → Ref «登録申請書の添付書類»
  /-- 第二項: 経済産業大臣が、届出があつた事項を包括信用購入あつせん業者登録簿に登録したか。 -/
  «第三十三条の三_届出があつた事項を登録した» : Ref «第三十三条の三_変更» → Bool
attribute [provision "33_3/1", term "第三十二条第一項各号に掲げる事項について変更があつた" en "a change has occurred in the matters listed in the items of Article 32(1)"] «割賦販売法».«第三十三条の三の事実».«第三十三条の三_あつた変更»
attribute [provision "33_3/1", term "その旨を経済産業大臣に届け出" en "notify the Minister of Economy, Trade and Industry to that effect (recorded by the date of notification)"] «割賦販売法».«第三十三条の三の事実».«第三十三条の三_変更の届出の日»
attribute [provision "33_3/1", term "遅滞なく" en "without delay (whether the notification was made without delay)" status "open"] «割賦販売法».«第三十三条の三の事実».«第三十三条の三_変更を遅滞なく届け出た»
attribute [provision "33_3/3", term "第一項の規定による変更の届出" en "(documents attached to) the notification of changes under paragraph (1)"] «割賦販売法».«第三十三条の三の事実».«第三十三条の三_変更の届出の添付書類»
attribute [provision "33_3/2", term "包括信用購入あつせん業者登録簿に登録し" actor "経済産業大臣" en "enter in the register of comprehensive credit purchase intermediaries"] «割賦販売法».«第三十三条の三の事実».«第三十三条の三_届出があつた事項を登録した»

namespace «第三十三条の三»

/-! ## 権限 -/

/-- 第一項・第二項: 変更の届出を受理する経済産業大臣の権限（第二項の登録簿への登録も、届出を受理した行政機関が
する。）。 -/
@[provision "33_3/2", term "受理" en "receive (the notification of changes)"]
def «第三十三条の三第一項の届出の受理の権限» : Ref «第四十八条の権限» :=
  named% "割賦販売法第三十三条の三第一項の届出の受理"

/-- 届出を受ける行政機関: その者について第一項の届出を受理する権限を第四十八条により行使する行政機関。 -/
@[provision "33_3/1", term "経済産業大臣" en "Minister of Economy, Trade and Industry (the organ exercising the power under Article 48)"]
def «届出を受ける行政機関» (w : «第三十三条の三の事実») («登録包括信用購入あつせん業者» : Ref «民法».«人») :
    Ref «国家行政組織法».«行政機関» :=
  «第四十八条_行使者» w.«to第四十八条の権限の事実» «第三十三条の三第一項の届出の受理の権限»
    «登録包括信用購入あつせん業者»

/-! ## 第一項 -/

/-- 第一項: 登録包括信用購入あつせん業者は、第三十二条第一項各号に掲げる事項について変更があつたときは、
遅滞なく、その旨を経済産業大臣に届け出なければならない（変更ごと。届出を受ける権限を第四十八条により行使する
行政機関に対して負う。）。 -/
@[provision "33_3/1", term "登録包括信用購入あつせん業者は、第三十二条第一項各号に掲げる事項について変更があつたときは、遅滞なく、その旨を経済産業大臣に届け出なければならない"
    en "a registered comprehensive credit purchase intermediary shall, when a change has occurred in the matters listed in the items of Article 32(1), notify the Minister of Economy, Trade and Industry to that effect without delay"]
def «第一項の義務» (w : «第三十三条の三の事実») («登録包括信用購入あつせん業者» : Ref «民法».«人»)
    («変更» : Ref «第三十三条の三_変更») : Option (Duty «民法».«人» «国家行政組織法».«行政機関») :=
  if «割賦販売法».«登録包括信用購入あつせん業者» w.«to包括信用購入あつせんの登録に関する事実»
        «登録包括信用購入あつせん業者» ∧
      «変更» ∈ w.«第三十三条の三_あつた変更» «登録包括信用購入あつせん業者» then
    some { obligor := .person «登録包括信用購入あつせん業者»
           owedTo := .organ («届出を受ける行政機関» w «登録包括信用購入あつせん業者»)
           deadline := .withoutDelay }
  else none

/-- 第一項の義務を満たす: 義務が生じているときは、遅滞なく届け出た（「遅滞なく」は判断を要するので入力）。
届出をしていなければ満たさない。 -/
@[provision "33_3/1"]
def «第一項の義務を満たす» (w : «第三十三条の三の事実») («登録包括信用購入あつせん業者» : Ref «民法».«人»)
    («変更» : Ref «第三十三条の三_変更») : Prop :=
  ∀ d ∈ («第一項の義務» w «登録包括信用購入あつせん業者» «変更»).toList,
    ∃ f ∈ (w.«第三十三条の三_変更の届出の日» «変更»).toList,
      d.deadline.metBy f (w.«第三十三条の三_変更を遅滞なく届け出た» «変更») = true

instance (w : «第三十三条の三の事実») (p : Ref «民法».«人») (c : Ref «第三十三条の三_変更») :
    Decidable («第一項の義務を満たす» w p c) := by
  unfold «第一項の義務を満たす»; infer_instance

/-! ## 第二項 -/

/-- 第二項: その変更について変更の届出があつた（届出の内容を問わない。）。 -/
@[provision "33_3/2", term "変更の届出" en "notification of the change"]
def «届出があつた» (w : «第三十三条の三の事実») («変更» : Ref «第三十三条の三_変更») : Prop :=
  (w.«第三十三条の三_変更の届出の日» «変更»).isSome = true

instance (w : «第三十三条の三の事実») (c : Ref «第三十三条の三_変更») : Decidable («届出があつた» w c) := by
  unfold «届出があつた»; infer_instance

/-- 第二項: 前項の規定による変更の届出を受理した（同項の届出義務が生じ、その届出があつた。）。 -/
@[provision "33_3/2", term "前項の規定による変更の届出を受理した" en "has received a notification of changes under the preceding paragraph"]
def «前項の規定による変更の届出を受理した» (w : «第三十三条の三の事実»)
    («登録包括信用購入あつせん業者» : Ref «民法».«人») («変更» : Ref «第三十三条の三_変更») : Prop :=
  («第一項の義務» w «登録包括信用購入あつせん業者» «変更»).isSome = true ∧ «届出があつた» w «変更»

instance (w : «第三十三条の三の事実») (p : Ref «民法».«人») (c : Ref «第三十三条の三_変更») :
    Decidable («前項の規定による変更の届出を受理した» w p c) := by
  unfold «前項の規定による変更の届出を受理した»; infer_instance

/-- 第二項: 経済産業大臣は、前項の規定による変更の届出を受理したときは、その届出があつた事項を包括信用
購入あつせん業者登録簿に登録しなければならない（届出を受理した行政機関が負う。期限の定めはない。）。 -/
@[provision "33_3/2", term "経済産業大臣は、前項の規定による変更の届出を受理したときは、その届出があつた事項を包括信用購入あつせん業者登録簿に登録しなければならない"
    en "when the Minister of Economy, Trade and Industry has received a notification of changes under the preceding paragraph, the Minister shall enter the notified matters in the register of comprehensive credit purchase intermediaries"]
def «第二項の義務» (w : «第三十三条の三の事実») («登録包括信用購入あつせん業者» : Ref «民法».«人»)
    («変更» : Ref «第三十三条の三_変更») : Option (Duty «民法».«人» «国家行政組織法».«行政機関») :=
  if «前項の規定による変更の届出を受理した» w «登録包括信用購入あつせん業者» «変更» then
    some { obligor := .organ («届出を受ける行政機関» w «登録包括信用購入あつせん業者»)
           owedTo := .none
           deadline := .continuing }
  else none

/-- 第二項の義務を満たす: 義務が生じているときは、届出があつた事項を登録簿に登録した。 -/
@[provision "33_3/2"]
def «第二項の義務を満たす» (w : «第三十三条の三の事実») («登録包括信用購入あつせん業者» : Ref «民法».«人»)
    («変更» : Ref «第三十三条の三_変更») : Prop :=
  ∀ _d ∈ («第二項の義務» w «登録包括信用購入あつせん業者» «変更»).toList,
    w.«第三十三条の三_届出があつた事項を登録した» «変更» = true

instance (w : «第三十三条の三の事実») (p : Ref «民法».«人») (c : Ref «第三十三条の三_変更») :
    Decidable («第二項の義務を満たす» w p c) := by
  unfold «第二項の義務を満たす»; infer_instance

/-! ## 第三項 -/

/-- 第三項: 第三十二条第三項の準用。変更の届出に添付する定款が電磁的記録で作られているときは、書面に
代えて電磁的記録（経済産業省令で定めるものに限る。）を添付することができる。 -/
@[provision "33_3/3", applies "32/3", term "定款が電磁的記録で作られているときは"
    en "where the articles of incorporation are made in an electronic or magnetic record (applied to the notification of changes)"]
def «第三項_第三十二条第三項の準用» (w : «第三十三条の三の事実») («変更» : Ref «第三十三条の三_変更») : Prop :=
  «第三十二条第三項_書面に代えて電磁的記録を添付することができる» w.«to第三十二条の登録の申請の事実»
    (w.«第三十三条の三_変更の届出の添付書類» «変更»)

instance (w : «第三十三条の三の事実») (c : Ref «第三十三条の三_変更») :
    Decidable («第三項_第三十二条第三項の準用» w c) := by
  unfold «第三項_第三十二条第三項の準用»; infer_instance

/-- 第三項: 第三十二条第二項の準用。第一項の規定による変更の届出には、定款（第三十二条第三項の準用に
より電磁的記録を含む。）、登記事項証明書（経済産業省令で定める場合は省略することができる。）その他
経済産業省令で定める書類が添付されている。 -/
@[provision "33_3/3", applies "32/2", term "定款、登記事項証明書その他経済産業省令で定める書類を添付"
    en "attaching the articles of incorporation, a certificate of registered matters and other documents specified by METI Order (applied to the notification of changes)"]
def «第三項_第三十二条第二項の準用» (w : «第三十三条の三の事実») («変更» : Ref «第三十三条の三_変更») : Prop :=
  «第三十二条第二項_添付書類を満たす» w.«to第三十二条の登録の申請の事実» (w.«第三十三条の三_変更の届出の添付書類» «変更»)

instance (w : «第三十三条の三の事実») (c : Ref «第三十三条の三_変更») :
    Decidable («第三項_第三十二条第二項の準用» w c) := by
  unfold «第三項_第三十二条第二項の準用»; infer_instance

/-- 第三項: 第三十二条第二項及び第三項の規定は、第一項の規定による変更の届出をする場合に準用する。第一項の
規定による変更の届出をする場合に、書類を添付しなければならない（第一項の届出を受ける行政機関に対して負う。
期限の定めはない。）。 -/
@[provision "33_3/3", applies "32/2", term "第三十二条第二項及び第三項の規定は、第一項の規定による変更の届出をする場合に準用する"
    en "the provisions of Article 32(2) and (3) apply mutatis mutandis where a notification of changes under paragraph (1) is made"]
def «第三項の義務» (w : «第三十三条の三の事実») («登録包括信用購入あつせん業者» : Ref «民法».«人»)
    («変更» : Ref «第三十三条の三_変更») : Option (Duty «民法».«人» «国家行政組織法».«行政機関») :=
  if («第一項の義務» w «登録包括信用購入あつせん業者» «変更»).isSome = true ∧ «届出があつた» w «変更» then
    some { obligor := .person «登録包括信用購入あつせん業者»
           owedTo := .organ («届出を受ける行政機関» w «登録包括信用購入あつせん業者»)
           deadline := .continuing }
  else none

/-- 第三項の義務を満たす: 義務が生じているときは、変更の届出に、第三十二条第二項の準用により必要な書類を
添付した（届出をしていなければ満たさない。）。 -/
@[provision "33_3/3", applies "32/2"]
def «第三項の義務を満たす» (w : «第三十三条の三の事実») («登録包括信用購入あつせん業者» : Ref «民法».«人»)
    («変更» : Ref «第三十三条の三_変更») : Prop :=
  ∀ _d ∈ («第三項の義務» w «登録包括信用購入あつせん業者» «変更»).toList,
    «届出があつた» w «変更» ∧ «第三項_第三十二条第二項の準用» w «変更»

instance (w : «第三十三条の三の事実») (p : Ref «民法».«人») (c : Ref «第三十三条の三_変更») :
    Decidable («第三項の義務を満たす» w p c) := by
  unfold «第三項の義務を満たす»; infer_instance

end «第三十三条の三»

end «割賦販売法»
