import Horei
import Law.L129AC0000000089.Persons
import Law.L323AC0000000120.Organs
import Law.L356AC0000000059.Art52_84
import Law.L336AC0000000159.Art30
import Law.L336AC0000000159.Art30_2
import Law.L336AC0000000159.Art30_5_5
import Law.L336AC0000000159.Art35_2_4
import Law.L336AC0000000159.Art35_3_2
import Law.L336AC0000000159.Art35_3_3
import Law.L336AC0000000159.Art35_3_43
import Law.L336AC0000000159.Art48

/-!
# 割賦販売法 第三十五条の三の五十三（特定信用情報提供等業務の休廃止）

第一項（休止・廃止の認可を受ける義務）、第二項（天災その他のやむを得ない理由による休止・再開の届出及び通知の
義務）、第三項（休止中に特定信用情報を使用できない場合の第三十条の二第三項等の適用除外）を符号化する。

* 指定信用情報機関であるかは第三十条の二第三項の `«指定信用情報機関»`。業務の全部又は一部は銀行法の
  `«銀行法».«停止の範囲»`。加入包括信用購入あつせん業者・加入個別信用購入あつせん業者は第三十五条の三の
  四十三の定義（機関と業者の二人についての定義）による。

関係による符号化（`Horei.Relation`）:
* 一の休止又は廃止は実体（`«第三十五条の三の五十三の休廃止»`）であり、指定信用情報機関（人）がした休廃止は
  その機関の事実（`«第三十五条の三の五十三_した休廃止»`）、休止又は廃止の別・範囲・日・やむを得ない理由による
  か・認可を受けた日・再開した日はその休廃止の事実とする（状況 `«第三十五条の三の五十三の休廃止の事実»`）。
  参照符号化の `«業務の休廃止»`・`«届出及び通知»`・`«加入業者への通知»`・`«他の機関への通知»`・
  `«休止中の使用不能»` の記録はなくなつた。
* 第二項の届出・通知は、休廃止と「休止」「再開」の別（`«第三十五条の三の五十三_休止又は再開»`）についての事実
  （届け出た日、理由を付したか、直ちにしたか）とし、通知した日は休廃止・その別・通知の相手方（人）の三つに
  ついての事実とする。参照符号化は加入業者への通知と他の機関への通知を別の記録とし、それぞれに「通知した日」の
  語を置いていたが、相手方がいずれも人となつたので一の事実と一の語（`«第三十五条の三の五十三_通知した日»`）にまとめた。
* 通知の相手方は、事由の日にその機関の加入包括信用購入あつせん業者又は加入個別信用購入あつせん業者である者と、
  事由の日に指定信用情報機関である当該機関以外の者（状況の人 `«この状況の人»` から探す）。参照符号化は他の
  機関が当該機関と別の者であるかを判断できなかつたが、人の同一性で判断する。通知の義務は相手方ごとに、その相手方に
  対して負う義務とする（`«休止の通知義務»` は相手方を引数にとる。再開の届出・通知の義務は一の「同様とする」により生ずるので、`«再開の義務»` がその全部を返す。）。
* 第一項の認可は経済産業大臣の権限（`«第三十五条の三の五十三第一項の認可の権限»`、
  `named% "割賦販売法第三十五条の三の五十三第一項の認可"`）、第二項の届出の受理は
  `«第三十五条の三の五十三第二項の届出の受理の権限»`（`named% "割賦販売法第三十五条の三の五十三第二項の届出の受理"`）で
  あり、認可を受ける義務・届出の義務は、第四十八条によりその権限を行使する行政機関（`«第四十八条_行使者»`）に対して
  負う。第一項・第二項の状況 `«第三十五条の三の五十三の事実»` は第三十五条の三の四十三の状況と休廃止の状況を拡張する。
* 第三項: 業者が休止中の機関の保有する特定信用情報の全部又は一部を使用することができないかは業者と休廃止の二つに
  ついての事実（`«第三十五条の三の五十三_保有する特定信用情報を使用することができない»`）。適用除外は、状況の人
  のうち基準日に前二項の規定により業務を休止している指定信用情報機関があり、その休止について業者が使用することが
  できないときとする（参照符号化は一の休止の記録を引数にとつていた。）。適用を除外する各条の義務は、その条の状況と
  休廃止の状況を拡張する状況（`«第三十五条の三の五十三_第三十条の二の事実»` 等）の上に、適用除外を加えた義務として
  書く。第三十五条の二の四第二項の義務は同条と同じく政令で定める金額を最初の引数にとる。

読み方:
* 第一項の休止は第二項の理由（天災その他のやむを得ない理由）によるものを除く。認可は休止又は廃止をしようと
  する日に先立つて受ける（`.inAdvanceOf`）。
* 第二項の届出（理由を付す）・通知は「直ちに」（`.immediately`、直ちにしたかは入力）。届出と通知は別の行為なので
  別の義務とする。
* 第三項の「前二項の規定により…休止している場合」: 第一項の認可を休止の日までに受けて、又は第二項の理由により
  休止し、基準日が休止の日以後再開の日の前日まで。基準日は、第三十条の二第三項・第三十条の五の五第二項・第三十五条の
  二の四第二項では交付等又は増額の日、第三十五条の三の三第三項では受領契約の締結の日。
-/

open Horei

namespace «割賦販売法»

instrument "336AC0000000159" "336AC0000000159_20250601_504AC0000000068" "法律" "割賦販売法"

/-! ## 事実 -/

/-- 休止又は廃止の別。 -/
@[provision "35_3_53/1", term "休止" "廃止" en "suspension or discontinuance"]
inductive «第三十五条の三の五十三_休止又は廃止» where
  /-- 休止。 -/
  | «休止»
  /-- 廃止。 -/
  | «廃止»
  deriving Repr, DecidableEq
attribute [provision "35_3_53/1", term "休止" en "suspension"] «割賦販売法».«第三十五条の三の五十三_休止又は廃止».«休止»
attribute [provision "35_3_53/1", term "廃止" en "discontinuance"] «割賦販売法».«第三十五条の三の五十三_休止又は廃止».«廃止»

/-- 第二項: 届出・通知の事由（前段の休止又は後段の再開）。 -/
@[provision "35_3_53/2"]
inductive «第三十五条の三の五十三_休止又は再開» where
  /-- 前段: 休止した場合。 -/
  | «休止»
  /-- 後段: 再開するとき。 -/
  | «再開»
  deriving Repr, DecidableEq
attribute [provision "35_3_53/2", term "休止した場合" en "case of having suspended"] «割賦販売法».«第三十五条の三の五十三_休止又は再開».«休止»
attribute [provision "35_3_53/2", term "再開する" en "resuming"] «割賦販売法».«第三十五条の三の五十三_休止又は再開».«再開»

/-- 第一項: 指定信用情報機関がする（しようとする）一の特定信用情報提供等業務の休止又は廃止。 -/
@[provision "35_3_53/1", term "特定信用情報提供等業務の全部又は一部の休止" "廃止" en "suspension of all or part of the specified credit information provision business, or its discontinuance", entity]
structure «第三十五条の三の五十三の休廃止» where
  deriving Repr, DecidableEq

/-- 指定信用情報機関の特定信用情報提供等業務の休止又は廃止に関する事実（第一項の認可、第二項の理由、再開、
第三項の使用不能）。 -/
@[provision "35_3_53", situation]
structure «第三十五条の三の五十三の休廃止の事実» extends «民法».«人の事実», «指定信用情報機関の事実» where
  /-- その者がした（しようとする）特定信用情報提供等業務の休止又は廃止（すべて）。 -/
  «第三十五条の三の五十三_した休廃止» : Ref «民法».«人» → List (Ref «第三十五条の三の五十三の休廃止»)
  /-- 休止又は廃止の別。 -/
  «第三十五条の三の五十三_休止又は廃止の別» : Ref «第三十五条の三の五十三の休廃止» → «第三十五条の三の五十三_休止又は廃止»
  /-- 業務の全部又は一部。 -/
  «第三十五条の三の五十三_範囲» : Ref «第三十五条の三の五十三の休廃止» → «銀行法».«停止の範囲»
  /-- 休止又は廃止をし、又はしようとする日。 -/
  «第三十五条の三の五十三_休止又は廃止の日» : Ref «第三十五条の三の五十三の休廃止» → Date
  /-- 第二項: 天災その他のやむを得ない理由による休止であるか（休止の場合に限つて問う。）。 -/
  «第三十五条の三の五十三_天災その他のやむを得ない理由による» : Ref «第三十五条の三の五十三の休廃止» → Bool
  /-- 第一項: 経済産業大臣の認可を受けた日（受けていなければ none）。 -/
  «第三十五条の三の五十三_休廃止の認可を受けた日» : Ref «第三十五条の三の五十三の休廃止» → Option Date
  /-- 第二項後段: 休止した業務を再開した日（再開していなければ none）。 -/
  «第三十五条の三の五十三_休止した業務を再開した日» : Ref «第三十五条の三の五十三の休廃止» → Option Date
  /-- 第三項: 業者（第一引数）がその休止に係る機関の保有する特定信用情報の全部又は一部を使用することができないか。 -/
  «第三十五条の三の五十三_保有する特定信用情報を使用することができない» :
    Ref «民法».«人» → Ref «第三十五条の三の五十三の休廃止» → Bool
attribute [provision "35_3_53/1", term "指定信用情報機関は、特定信用情報提供等業務の全部又は一部の休止（次項に規定する理由によるものを除く。）をし、又は廃止をしよう" en "the designated credit information agency suspending or intending to discontinue the business (the suspensions and discontinuances it makes)"] «割賦販売法».«第三十五条の三の五十三の休廃止の事実».«第三十五条の三の五十三_した休廃止»
attribute [provision "35_3_53/1", term "休止（次項に規定する理由によるものを除く。）をし、又は廃止" en "suspension or discontinuance (which one)"] «割賦販売法».«第三十五条の三の五十三の休廃止の事実».«第三十五条の三の五十三_休止又は廃止の別»
attribute [provision "35_3_53/1", term "特定信用情報提供等業務の全部又は一部" en "whole or part of the specified credit information provision business"] «割賦販売法».«第三十五条の三の五十三の休廃止の事実».«第三十五条の三の五十三_範囲»
attribute [provision "35_3_53/1", term "休止（次項に規定する理由によるものを除く。）をし、又は廃止をしよう" en "suspend or intend to discontinue (the date)"] «割賦販売法».«第三十五条の三の五十三の休廃止の事実».«第三十五条の三の五十三_休止又は廃止の日»
attribute [provision "35_3_53/2", term "天災その他のやむを得ない理由により" en "due to a natural disaster or other unavoidable reason"] «割賦販売法».«第三十五条の三の五十三の休廃止の事実».«第三十五条の三の五十三_天災その他のやむを得ない理由による»
attribute [provision "35_3_53/1", term "経済産業大臣の認可を受け" en "obtained the approval of the Minister of Economy, Trade and Industry (date)"] «割賦販売法».«第三十五条の三の五十三の休廃止の事実».«第三十五条の三の五十三_休廃止の認可を受けた日»
attribute [provision "35_3_53/2", term "その休止した当該特定信用情報提供等業務の全部又は一部を再開する" en "resume all or part of the specified credit information provision business it suspended (date)"] «割賦販売法».«第三十五条の三の五十三の休廃止の事実».«第三十五条の三の五十三_休止した業務を再開した日»
attribute [provision "35_3_53/3", term "包括信用購入あつせん業者又は個別信用購入あつせん業者が指定信用情報機関の保有する特定信用情報の全部又は一部を使用することができない" en "a comprehensive or individual credit purchase intermediary cannot use all or part of the specified credit information held by the designated credit information agency"] «割賦販売法».«第三十五条の三の五十三の休廃止の事実».«第三十五条の三の五十三_保有する特定信用情報を使用することができない»

/-- 第一項・第二項の判断に必要な、休廃止と届出・通知に関する事実（第三十五条の三の四十三の状況（加入業者、指定、
第四十八条の権限）と休廃止の状況を拡張する。）。 -/
@[provision "35_3_53/2", situation]
structure «第三十五条の三の五十三の事実» extends «第三十五条の三の四十三の事実»,
    «第三十五条の三の五十三の休廃止の事実» where
  /-- 経済産業大臣に届け出た日（届け出ていなければ none）。 -/
  «第三十五条の三の五十三_大臣に届け出た日» :
    Ref «第三十五条の三の五十三の休廃止» → «第三十五条の三の五十三_休止又は再開» → Option Date
  /-- 届出に理由を付したか。 -/
  «第三十五条の三の五十三_届出に理由を付した» :
    Ref «第三十五条の三の五十三の休廃止» → «第三十五条の三の五十三_休止又は再開» → Bool
  /-- 直ちにしたか（判断を入力する）。第三引数が none なら経済産業大臣への届出、some p なら p への通知について
  問う（「直ちに」は届出と通知の両方にかかる。）。 -/
  «第三十五条の三の五十三_直ちにした» :
    Ref «第三十五条の三の五十三の休廃止» → «第三十五条の三の五十三_休止又は再開» → Option (Ref «民法».«人») → Bool
  /-- 通知の相手方（第三引数）に通知した日（していなければ none）。 -/
  «第三十五条の三の五十三_通知した日» :
    Ref «第三十五条の三の五十三の休廃止» → «第三十五条の三の五十三_休止又は再開» → Ref «民法».«人» → Option Date
attribute [provision "35_3_53/2", term "経済産業大臣に届け出る" en "notify the Minister of Economy, Trade and Industry (date)"] «割賦販売法».«第三十五条の三の五十三の事実».«第三十五条の三の五十三_大臣に届け出た日»
attribute [provision "35_3_53/2", term "理由を付して" en "stating the reasons"] «割賦販売法».«第三十五条の三の五十三の事実».«第三十五条の三の五十三_届出に理由を付した»
attribute [provision "35_3_53/2", term "直ちに" en "immediately (the notification to the Minister or the notice)"] «割賦販売法».«第三十五条の三の五十三の事実».«第三十五条の三の五十三_直ちにした»
attribute [provision "35_3_53/2", term "加入包括信用購入あつせん業者及び加入個別信用購入あつせん業者並びに他の指定信用情報機関に通知し" en "notify the member comprehensive and individual credit purchase intermediaries and the other designated credit information agencies (date, per recipient)"] «割賦販売法».«第三十五条の三の五十三の事実».«第三十五条の三の五十三_通知した日»

namespace «第三十五条の三の五十三»

/-! ## 権限 -/

/-- 第一項: 休止又は廃止を認可する経済産業大臣の権限。 -/
@[provision "35_3_53/1", term "認可" actor "経済産業大臣"
    en "approval (authority to approve suspension or discontinuance of the specified credit information provision business)"]
def «第三十五条の三の五十三第一項の認可の権限» : Ref «第四十八条の権限» :=
  named% "割賦販売法第三十五条の三の五十三第一項の認可"

/-- 第二項: 休止・再開の届出を受ける経済産業大臣の権限。 -/
@[provision "35_3_53/2", term "届け出る" actor "経済産業大臣"
    en "notify (authority to receive the notification of suspension or resumption)"]
def «第三十五条の三の五十三第二項の届出の受理の権限» : Ref «第四十八条の権限» :=
  named% "割賦販売法第三十五条の三の五十三第二項の届出の受理"

/-! ## 休廃止 -/

/-- 第二項: 指定信用情報機関が、天災その他のやむを得ない理由により特定信用情報提供等業務の全部又は一部を
休止した（その機関がした休止であり、休止の日に指定信用情報機関である。）。 -/
@[provision "35_3_53/2", term "指定信用情報機関が、天災その他のやむを得ない理由により特定信用情報提供等業務の全部又は一部を休止した場合"
    en "where the designated credit information agency has suspended all or part of the business due to a natural disaster or other unavoidable reason"]
def «やむを得ない理由により休止した» (w : «第三十五条の三の五十三の休廃止の事実»)
    («指定信用情報機関» : Ref «民法».«人») (x : Ref «第三十五条の三の五十三の休廃止») : Prop :=
  x ∈ w.«第三十五条の三の五十三_した休廃止» «指定信用情報機関» ∧
  «割賦販売法».«指定信用情報機関» (w.«第三十五条の三の五十三_休止又は廃止の日» x) w.«to指定信用情報機関の事実»
    «指定信用情報機関» ∧
  w.«第三十五条の三の五十三_休止又は廃止の別» x = .«休止» ∧
  w.«第三十五条の三の五十三_天災その他のやむを得ない理由による» x = true

instance (w : «第三十五条の三の五十三の休廃止の事実») (m : Ref «民法».«人») (x : Ref «第三十五条の三の五十三の休廃止») :
    Decidable («やむを得ない理由により休止した» w m x) := by
  unfold «やむを得ない理由により休止した»; infer_instance

/-! ## 第一項 -/

/-- 第一項: 指定信用情報機関は、特定信用情報提供等業務の全部又は一部の休止（次項に規定する理由によるものを
除く。）をし、又は廃止をしようとするとき（その機関がした休廃止であり、休止又は廃止の日に指定信用情報機関で
ある。）。 -/
@[provision "35_3_53/1", term "指定信用情報機関は、特定信用情報提供等業務の全部又は一部の休止（次項に規定する理由によるものを除く。）をし、又は廃止をしようとするとき"
    en "when the designated credit information agency intends to suspend (other than for the reason in the next paragraph) or discontinue all or part of the business"]
def «認可を要する休止又は廃止» (w : «第三十五条の三の五十三の休廃止の事実»)
    («指定信用情報機関» : Ref «民法».«人») (x : Ref «第三十五条の三の五十三の休廃止») : Prop :=
  x ∈ w.«第三十五条の三の五十三_した休廃止» «指定信用情報機関» ∧
  «割賦販売法».«指定信用情報機関» (w.«第三十五条の三の五十三_休止又は廃止の日» x) w.«to指定信用情報機関の事実»
    «指定信用情報機関» ∧
  (w.«第三十五条の三の五十三_休止又は廃止の別» x = .«廃止» ∨
    (w.«第三十五条の三の五十三_休止又は廃止の別» x = .«休止» ∧
      ¬ «やむを得ない理由により休止した» w «指定信用情報機関» x))

instance (w : «第三十五条の三の五十三の休廃止の事実») (m : Ref «民法».«人») (x : Ref «第三十五条の三の五十三の休廃止») :
    Decidable («認可を要する休止又は廃止» w m x) := by
  unfold «認可を要する休止又は廃止»; infer_instance

/-- 第一項: 指定信用情報機関は、特定信用情報提供等業務の全部又は一部の休止（次項に規定する理由によるものを
除く。）をし、又は廃止をしようとするときは、経済産業大臣の認可を受けなければならない。休止又は廃止の日に先立ち、
認可の権限を第四十八条により行使する行政機関に対して負う。 -/
@[provision "35_3_53/1", term "指定信用情報機関は、特定信用情報提供等業務の全部又は一部の休止（次項に規定する理由によるものを除く。）をし、又は廃止をしようとするときは、経済産業大臣の認可を受けなければならない"
    en "The designated credit information agency must, when intending to suspend or discontinue all or part of the business, obtain the approval of the Minister of Economy, Trade and Industry"]
def «第一項の認可を受ける義務» (w : «第三十五条の三の五十三の事実») («指定信用情報機関» : Ref «民法».«人»)
    (x : Ref «第三十五条の三の五十三の休廃止») : Option (Duty «民法».«人» «国家行政組織法».«行政機関») :=
  if «認可を要する休止又は廃止» w.«to第三十五条の三の五十三の休廃止の事実» «指定信用情報機関» x then
    some { obligor := .person «指定信用情報機関»
           owedTo := .organ («第四十八条_行使者» w.«to第四十八条の権限の事実»
             «第三十五条の三の五十三第一項の認可の権限» «指定信用情報機関»)
           deadline := .inAdvanceOf (w.«第三十五条の三の五十三_休止又は廃止の日» x) }
  else none

/-- 第一項の義務を満たす: 休止又は廃止の日に先立ち経済産業大臣の認可を受けた。 -/
@[provision "35_3_53/1"]
def «第一項の認可を受ける義務を満たす» (w : «第三十五条の三の五十三の事実») («指定信用情報機関» : Ref «民法».«人»)
    (x : Ref «第三十五条の三の五十三の休廃止») : Prop :=
  ∀ d ∈ («第一項の認可を受ける義務» w «指定信用情報機関» x).toList,
    ∃ f ∈ (w.«第三十五条の三の五十三_休廃止の認可を受けた日» x).toList, d.deadline.metBy f false = true

instance (w : «第三十五条の三の五十三の事実») (m : Ref «民法».«人») (x : Ref «第三十五条の三の五十三の休廃止») :
    Decidable («第一項の認可を受ける義務を満たす» w m x) := by
  unfold «第一項の認可を受ける義務を満たす»; infer_instance

/-! ## 第二項 -/

/-- 第二項後段: 指定信用情報機関がその休止した当該特定信用情報提供等業務の全部又は一部を再開するとき（再開の
日。その日に指定信用情報機関である。）。 -/
@[provision "35_3_53/2", term "指定信用情報機関がその休止した当該特定信用情報提供等業務の全部又は一部を再開するとき"
    en "when the designated credit information agency resumes all or part of the business it suspended (the date)"]
def «再開の日» (w : «第三十五条の三の五十三の休廃止の事実») («指定信用情報機関» : Ref «民法».«人»)
    (x : Ref «第三十五条の三の五十三の休廃止») : Option Date :=
  if «やむを得ない理由により休止した» w «指定信用情報機関» x then
    match w.«第三十五条の三の五十三_休止した業務を再開した日» x with
    | some r =>
      if «割賦販売法».«指定信用情報機関» r w.«to指定信用情報機関の事実» «指定信用情報機関» then some r else none
    | none => none
  else none

/-- 第二項: 通知の相手方。事由の日に、その機関の加入包括信用購入あつせん業者若しくは加入個別信用購入あつせん
業者である者、又は指定信用情報機関である当該機関以外の者（他の指定信用情報機関）。 -/
@[provision "35_3_53/2", term "加入包括信用購入あつせん業者及び加入個別信用購入あつせん業者並びに他の指定信用情報機関"
    en "the member comprehensive credit purchase intermediaries, the member individual credit purchase intermediaries and the other designated credit information agencies"]
def «通知の相手方» («事由の日» : Date) (w : «第三十五条の三の五十三の事実») («指定信用情報機関» «相手方» : Ref «民法».«人») :
    Prop :=
  «加入包括信用購入あつせん業者又は加入個別信用購入あつせん業者» «事由の日» w.«to第三十五条の三の四十三の事実»
      «指定信用情報機関» «相手方» ∨
  («相手方» ≠ «指定信用情報機関» ∧
    «割賦販売法».«指定信用情報機関» «事由の日» w.«to指定信用情報機関の事実» «相手方»)

instance (d : Date) (w : «第三十五条の三の五十三の事実») (m p : Ref «民法».«人») :
    Decidable («通知の相手方» d w m p) := by
  unfold «通知の相手方»; infer_instance

/-- 第二項: 理由を付して経済産業大臣に届け出た（届出の日は事由の日以後）。 -/
@[provision "35_3_53/2", term "理由を付して経済産業大臣に届け出る" en "notify the Minister stating the reasons"]
def «理由を付して届け出た» («事由の日» : Date) (w : «第三十五条の三の五十三の事実»)
    (x : Ref «第三十五条の三の五十三の休廃止») (e : «第三十五条の三の五十三_休止又は再開») : Prop :=
  (∃ f ∈ (w.«第三十五条の三の五十三_大臣に届け出た日» x e).toList, «事由の日» ≤ f) ∧
  w.«第三十五条の三の五十三_届出に理由を付した» x e = true

instance (d : Date) (w : «第三十五条の三の五十三の事実») (x : Ref «第三十五条の三の五十三の休廃止»)
    (e : «第三十五条の三の五十三_休止又は再開») : Decidable («理由を付して届け出た» d w x e) := by
  unfold «理由を付して届け出た»; infer_instance

/-- 第二項: 相手方に通知した（事由の日以後）。 -/
@[provision "35_3_53/2", term "加入包括信用購入あつせん業者及び加入個別信用購入あつせん業者並びに他の指定信用情報機関に通知し"
    en "notify the member intermediaries and the other designated credit information agencies"]
def «相手方に通知した» («事由の日» : Date) (w : «第三十五条の三の五十三の事実»)
    (x : Ref «第三十五条の三の五十三の休廃止») (e : «第三十五条の三の五十三_休止又は再開») («相手方» : Ref «民法».«人») :
    Prop :=
  ∃ f ∈ (w.«第三十五条の三の五十三_通知した日» x e «相手方»).toList, «事由の日» ≤ f

instance (d : Date) (w : «第三十五条の三の五十三の事実») (x : Ref «第三十五条の三の五十三の休廃止»)
    (e : «第三十五条の三の五十三_休止又は再開») (p : Ref «民法».«人») :
    Decidable («相手方に通知した» d w x e p) := by
  unfold «相手方に通知した»; infer_instance

/-- 第二項前段: 指定信用情報機関が、天災その他のやむを得ない理由により特定信用情報提供等業務の全部又は一部を
休止した場合には、直ちにその旨を、理由を付して経済産業大臣に届け出なければならない。届出の受理の権限を第四十八条
により行使する行政機関に対して負う。 -/
@[provision "35_3_53/2", term "指定信用情報機関が、天災その他のやむを得ない理由により特定信用情報提供等業務の全部又は一部を休止した場合には、直ちにその旨を、理由を付して経済産業大臣に届け出る" "なければならない"
    en "where a designated credit information agency has suspended the business for unavoidable reasons, it shall immediately notify the Minister to that effect, stating the reasons"]
def «休止の届出義務» (w : «第三十五条の三の五十三の事実») («指定信用情報機関» : Ref «民法».«人»)
    (x : Ref «第三十五条の三の五十三の休廃止») : Option (Duty «民法».«人» «国家行政組織法».«行政機関») :=
  if «やむを得ない理由により休止した» w.«to第三十五条の三の五十三の休廃止の事実» «指定信用情報機関» x then
    some { obligor := .person «指定信用情報機関»
           owedTo := .organ («第四十八条_行使者» w.«to第四十八条の権限の事実»
             «第三十五条の三の五十三第二項の届出の受理の権限» «指定信用情報機関»)
           deadline := .immediately }
  else none

/-- 第二項前段: …加入包括信用購入あつせん業者及び加入個別信用購入あつせん業者並びに他の指定信用情報機関に通知
しなければならない。休止の日に通知の相手方である者のそれぞれに対して負う。 -/
@[provision "35_3_53/2", term "指定信用情報機関が、天災その他のやむを得ない理由により特定信用情報提供等業務の全部又は一部を休止した場合には、" "加入包括信用購入あつせん業者及び加入個別信用購入あつせん業者並びに他の指定信用情報機関に通知しなければならない"
    en "where a designated credit information agency has suspended the business for unavoidable reasons, it shall notify the member intermediaries and the other designated credit information agencies"]
def «休止の通知義務» (w : «第三十五条の三の五十三の事実») («指定信用情報機関» : Ref «民法».«人»)
    (x : Ref «第三十五条の三の五十三の休廃止») («相手方» : Ref «民法».«人») :
    Option (Duty «民法».«人» «国家行政組織法».«行政機関») :=
  if «やむを得ない理由により休止した» w.«to第三十五条の三の五十三の休廃止の事実» «指定信用情報機関» x ∧
      «通知の相手方» (w.«第三十五条の三の五十三_休止又は廃止の日» x) w «指定信用情報機関» «相手方» then
    some { obligor := .person «指定信用情報機関»
           owedTo := .person «相手方»
           deadline := .immediately }
  else none

/-- 第二項後段: 指定信用情報機関がその休止した当該特定信用情報提供等業務の全部又は一部を再開するときも、同様
とする。再開の日に生ずる義務のすべて: 直ちにその旨を、理由を付して経済産業大臣に届け出る義務（届出の受理の権限を
第四十八条により行使する行政機関に対して負う。）と、再開の日に通知の相手方である状況の人のそれぞれに対して負う、
直ちにその旨を通知する義務（再開していなければ空）。 -/
@[provision "35_3_53/2", term "指定信用情報機関がその休止した当該特定信用情報提供等業務の全部又は一部を再開するときも、同様とする"
    en "the same applies when the agency resumes all or part of the business it suspended (duties to notify the Minister and give notice)"]
def «再開の義務» (w : «第三十五条の三の五十三の事実») («指定信用情報機関» : Ref «民法».«人»)
    (x : Ref «第三十五条の三の五十三の休廃止») : List (Duty «民法».«人» «国家行政組織法».«行政機関») :=
  match «再開の日» w.«to第三十五条の三の五十三の休廃止の事実» «指定信用情報機関» x with
  | some r =>
    { obligor := .person «指定信用情報機関»
      owedTo := .organ («第四十八条_行使者» w.«to第四十八条の権限の事実»
        «第三十五条の三の五十三第二項の届出の受理の権限» «指定信用情報機関»)
      deadline := .immediately } ::
    ((w.«この状況の人».filter fun p => decide («通知の相手方» r w «指定信用情報機関» p)).map fun p =>
      { obligor := .person «指定信用情報機関»
        owedTo := .person p
        deadline := .immediately })
  | none => []

/-- 第二項前段の義務を満たす（届出）: 直ちにその旨を、理由を付して経済産業大臣に届け出た。 -/
@[provision "35_3_53/2"]
def «休止の届出義務を満たす» (w : «第三十五条の三の五十三の事実») («指定信用情報機関» : Ref «民法».«人»)
    (x : Ref «第三十五条の三の五十三の休廃止») : Prop :=
  ∀ _d ∈ («休止の届出義務» w «指定信用情報機関» x).toList,
    «理由を付して届け出た» (w.«第三十五条の三の五十三_休止又は廃止の日» x) w x .«休止» ∧
    w.«第三十五条の三の五十三_直ちにした» x .«休止» none = true

instance (w : «第三十五条の三の五十三の事実») (m : Ref «民法».«人») (x : Ref «第三十五条の三の五十三の休廃止») :
    Decidable («休止の届出義務を満たす» w m x) := by
  unfold «休止の届出義務を満たす»; infer_instance

/-- 第二項前段の義務を満たす（通知）: 直ちにその旨を、状況の人のうち通知の相手方であるすべての者に通知した。 -/
@[provision "35_3_53/2"]
def «休止の通知義務を満たす» (w : «第三十五条の三の五十三の事実») («指定信用情報機関» : Ref «民法».«人»)
    (x : Ref «第三十五条の三の五十三の休廃止») : Prop :=
  ∀ p ∈ w.«この状況の人», ∀ _d ∈ («休止の通知義務» w «指定信用情報機関» x p).toList,
    «相手方に通知した» (w.«第三十五条の三の五十三_休止又は廃止の日» x) w x .«休止» p ∧
    w.«第三十五条の三の五十三_直ちにした» x .«休止» (some p) = true

instance (w : «第三十五条の三の五十三の事実») (m : Ref «民法».«人») (x : Ref «第三十五条の三の五十三の休廃止») :
    Decidable («休止の通知義務を満たす» w m x) := by
  unfold «休止の通知義務を満たす»; infer_instance

/-- 第二項後段の義務を満たす: 再開についても同様に、直ちに理由を付して届け出て、直ちに通知の相手方のすべてに
通知した。 -/
@[provision "35_3_53/2"]
def «再開の義務を満たす» (w : «第三十五条の三の五十三の事実») («指定信用情報機関» : Ref «民法».«人»)
    (x : Ref «第三十五条の三の五十三の休廃止») : Prop :=
  ∀ r ∈ («再開の日» w.«to第三十五条の三の五十三の休廃止の事実» «指定信用情報機関» x).toList,
    («理由を付して届け出た» r w x .«再開» ∧ w.«第三十五条の三の五十三_直ちにした» x .«再開» none = true) ∧
    ∀ p ∈ w.«この状況の人», «通知の相手方» r w «指定信用情報機関» p →
      «相手方に通知した» r w x .«再開» p ∧ w.«第三十五条の三の五十三_直ちにした» x .«再開» (some p) = true

instance (w : «第三十五条の三の五十三の事実») (m : Ref «民法».«人») (x : Ref «第三十五条の三の五十三の休廃止») :
    Decidable («再開の義務を満たす» w m x) := by
  unfold «再開の義務を満たす»; infer_instance

/-! ## 第三項 -/

/-- 第三項: 前二項の規定により指定信用情報機関による特定信用情報提供等業務が基準日に休止している（第一項の
認可を休止の日までに受け、又は第二項の理由により休止し、基準日が休止の日以後、再開の日の前）。 -/
@[provision "35_3_53/3", term "前二項の規定により指定信用情報機関による特定信用情報提供等業務が休止している"
    en "the specified credit information provision business by the designated credit information agency is suspended under the preceding two paragraphs"]
def «前二項の規定により休止している» («基準日» : Date) (w : «第三十五条の三の五十三の休廃止の事実»)
    («指定信用情報機関» : Ref «民法».«人») (x : Ref «第三十五条の三の五十三の休廃止») : Prop :=
  w.«第三十五条の三の五十三_休止又は廃止の別» x = .«休止» ∧
  w.«第三十五条の三の五十三_休止又は廃止の日» x ≤ «基準日» ∧
  (∀ r ∈ (w.«第三十五条の三の五十三_休止した業務を再開した日» x).toList, «基準日» < r) ∧
  ((«認可を要する休止又は廃止» w «指定信用情報機関» x ∧
      ∃ f ∈ (w.«第三十五条の三の五十三_休廃止の認可を受けた日» x).toList,
        (Deadline.inAdvanceOf (w.«第三十五条の三の五十三_休止又は廃止の日» x)).metBy f false = true) ∨
    «やむを得ない理由により休止した» w «指定信用情報機関» x)

instance (d : Date) (w : «第三十五条の三の五十三の休廃止の事実») (m : Ref «民法».«人»)
    (x : Ref «第三十五条の三の五十三の休廃止») : Decidable («前二項の規定により休止している» d w m x) := by
  unfold «前二項の規定により休止している»; infer_instance

/-- 第三項: 前二項の規定により指定信用情報機関による特定信用情報提供等業務が休止している場合において、包括信用
購入あつせん業者又は個別信用購入あつせん業者が指定信用情報機関の保有する特定信用情報の全部又は一部を使用する
ことができないとき。状況の人のうち、基準日にそのように休止している指定信用情報機関があり、業者がその休止に
ついて使用することができない。 -/
@[provision "35_3_53/3", term "前二項の規定により指定信用情報機関による特定信用情報提供等業務が休止している場合において、包括信用購入あつせん業者又は個別信用購入あつせん業者が指定信用情報機関の保有する特定信用情報の全部又は一部を使用することができないときは、第三十条の二第三項、第三十条の五の五第二項、第三十五条の二の四第二項又は第三十五条の三の三第三項の規定は、適用しない"
    en "where the business is suspended under the preceding two paragraphs and a comprehensive or individual credit purchase intermediary cannot use all or part of the specified credit information held by the agency, Article 30-2(3), Article 30-5-5(2), Article 35-2-4(2) and Article 35-3-3(3) do not apply"]
def «第三項の規定は、適用しない» («基準日» : Date) (w : «第三十五条の三の五十三の休廃止の事実»)
    («業者» : Ref «民法».«人») : Prop :=
  ∃ m ∈ w.«この状況の人», ∃ x ∈ w.«第三十五条の三の五十三_した休廃止» m,
    «前二項の規定により休止している» «基準日» w m x ∧
    w.«第三十五条の三の五十三_保有する特定信用情報を使用することができない» «業者» x = true

instance (d : Date) (w : «第三十五条の三の五十三の休廃止の事実») (p : Ref «民法».«人») :
    Decidable («第三項の規定は、適用しない» d w p) := by
  unfold «第三項の規定は、適用しない»; infer_instance

/-- 第三項の適用を判断する、第三十条の二の事実と休廃止の事実。 -/
@[provision "35_3_53/3", situation]
structure «第三十五条の三の五十三_第三十条の二の事実» extends «第三十条の二».«第三十条の二の事実»,
    «第三十五条の三の五十三の休廃止の事実» where

/-- 第三項の適用を判断する、第三十条の五の五の事実と休廃止の事実。 -/
@[provision "35_3_53/3", situation]
structure «第三十五条の三の五十三_第三十条の五の五の事実» extends «第三十条の五の五».«第三十条の五の五の事実»,
    «第三十五条の三の五十三の休廃止の事実» where

/-- 第三項の適用を判断する、第三十五条の二の四の事実と休廃止の事実。 -/
@[provision "35_3_53/3", situation]
structure «第三十五条の三の五十三_第三十五条の二の四の事実» extends «第三十五条の二の四».«第三十五条の二の四の事実»,
    «第三十五条の三の五十三の休廃止の事実» where

/-- 第三項の適用を判断する、第三十五条の三の三の事実と休廃止の事実。 -/
@[provision "35_3_53/3", situation]
structure «第三十五条の三の五十三_第三十五条の三の三の事実» extends «第三十五条の三の三».«第三十五条の三の三の事実»,
    «第三十五条の三の五十三の休廃止の事実» where

/-- 第三項: 第三十条の二第三項の規定は、適用しない。包括信用購入あつせん業者が交付等又は増額をする日に第三項に
該当するときは同項の義務は生じない。 -/
@[provision "35_3_53/3", term "第三十条の二第三項"
    en "Article 30-2(3) (the provision that does not apply where the business is suspended and the intermediary cannot use the information)"]
def «第三十条の二第三項の義務» (w : «第三十五条の三の五十三_第三十条の二の事実»)
    («包括信用購入あつせん業者» «利用者» : Ref «民法».«人») (a : Ref «カード等の交付等又は極度額の増額») :
    Option (Duty «民法».«人» «国家行政組織法».«行政機関») :=
  if «第三項の規定は、適用しない» («交付等又は増額の日» w.«toカード等の交付等又は極度額の増額の事実» a)
      w.«to第三十五条の三の五十三の休廃止の事実» «包括信用購入あつせん業者» then none
  else «第三十条の二».«第三項の義務» w.«to第三十条の二の事実» «包括信用購入あつせん業者» «利用者» a

/-- 第三項: 第三十五条の三の三第三項の規定は、適用しない。個別信用購入あつせん業者が受領契約を締結する日に第三項
に該当するときは同項の義務は生じない。 -/
@[provision "35_3_53/3", term "第三十五条の三の三第三項"
    en "Article 35-3-3(3) (the provision that does not apply where the business is suspended and the intermediary cannot use the information)"]
def «第三十五条の三の三第三項の義務» (w : «第三十五条の三の五十三_第三十五条の三の三の事実»)
    («個別信用購入あつせん業者» «購入者等» : Ref «民法».«人») (c : Ref «個別信用購入あつせん関係受領契約») :
    Option (Duty «民法».«人» «国家行政組織法».«行政機関») :=
  if «第三項の規定は、適用しない» (w.«個別信用購入あつせん関係受領契約の締結の日» c)
      w.«to第三十五条の三の五十三の休廃止の事実» «個別信用購入あつせん業者» then none
  else «第三十五条の三の三».«第三項の義務» w.«to第三十五条の三の三の事実» «個別信用購入あつせん業者» «購入者等» c

/-- 第三項: 第三十条の五の五第二項の規定は、適用しない。認定包括信用購入あつせん業者が交付等又は増額をする日に
第三項に該当するときは同項の義務は生じない。 -/
@[provision "35_3_53/3", term "第三十条の五の五第二項"
    en "Article 30-5-5(2) (the provision that does not apply where the business is suspended and the intermediary cannot use the information)"]
def «第三十条の五の五第二項の義務» (w : «第三十五条の三の五十三_第三十条の五の五の事実»)
    («認定包括信用購入あつせん業者» «利用者» : Ref «民法».«人») (a : Ref «カード等の交付等又は極度額の増額») :
    Option (Duty «民法».«人» «国家行政組織法».«行政機関») :=
  if «第三項の規定は、適用しない» («交付等又は増額の日» w.«toカード等の交付等又は極度額の増額の事実» a)
      w.«to第三十五条の三の五十三の休廃止の事実» «認定包括信用購入あつせん業者» then none
  else «第三十条の五の五».«第二項の使用義務» w.«to第三十条の五の五の事実» «認定包括信用購入あつせん業者» «利用者» a

/-- 第三項: 第三十五条の二の四第二項の規定は、適用しない。登録少額包括信用購入あつせん業者が交付等又は増額をする
日に第三項に該当するときは同項の義務は生じない。 -/
@[provision "35_3_53/3", term "第三十五条の二の四第二項"
    en "Article 35-2-4(2) (the provision that does not apply where the business is suspended and the intermediary cannot use the information)"]
def «第三十五条の二の四第二項の義務» («極度額の上限として政令で定める金額» : Nat)
    (w : «第三十五条の三の五十三_第三十五条の二の四の事実»)
    («登録少額包括信用購入あつせん業者» «利用者» : Ref «民法».«人») (a : Ref «カード等の交付等又は極度額の増額») :
    Option (Duty «民法».«人» «国家行政組織法».«行政機関») :=
  if «第三項の規定は、適用しない» («交付等又は増額の日» w.«toカード等の交付等又は極度額の増額の事実» a)
      w.«to第三十五条の三の五十三の休廃止の事実» «登録少額包括信用購入あつせん業者» then none
  else «第三十五条の二の四».«第二項の使用義務» «極度額の上限として政令で定める金額» w.«to第三十五条の二の四の事実»
    «登録少額包括信用購入あつせん業者» «利用者» a

end «第三十五条の三の五十三»

end «割賦販売法»
