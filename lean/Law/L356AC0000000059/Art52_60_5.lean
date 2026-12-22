import Horei
import Law.L356AC0000000059.Art2
import Law.L356AC0000000059.Art52_60_4
import Law.L356AC0000000059.Art52_60_6

/-! # 銀行法 第五十二条の六十の五（登録の実施）

内閣総理大臣の電子決済等取扱業者登録簿への登録の義務（第一項）、登録申請者への通知の義務（第二項）及び
登録簿を公衆の縦覧に供する義務（第三項）を符号化する。

関係による符号化（`Horei.Relation`。第五十二条の六十一の四と同じ形）:

* 登録申請者は人（`Ref «民法».«人»`、規定の引数 `«登録申請者»`）である。状況 `«第五十二条の六十の五の登録の事実»` は
  第五十二条の六十の四の `«第五十二条の六十の四の登録申請の事実»` と第五十二条の六十の六の
  `«第五十二条の六十の六の登録申請者の事実»` を拡張し、内閣総理大臣による登録と通知を申請者ごとの事実とする。
* 「第五十二条の六十の三の登録の申請があつたとき」は、その者が第五十二条の六十の四の
  `«第五十二条の六十の四_登録申請者»` であり、登録申請書を内閣総理大臣に提出した（提出した登録申請書がある）ときと
  する。
* 「次条第一項の規定により登録を拒否する場合」は第五十二条の六十の六の `«第五十二条の六十の六第一項の登録拒否事由»`
  で、同じ申請者について判断する。拒否事由を判断する日は規定の引数（`«判断の日»`）とする（同条と同じ。）。
* 登録・通知の義務は内閣総理大臣の手続的義務であり、義務を負うのは第五十九条によりその権限
  （`«第五十二条の六十の五第一項の登録の権限»`・`«第五十二条の六十の五第二項の通知の権限»`）を行う行政機関である。
  第一項は特定の者に対して負うものでなく、第二項は登録申請者に対して負う。第一項には期限の定めがないので
  `.continuing`、第二項は `.withoutDelay`（遅滞なく通知したかは判断を要する入力）とする。
* 第一項第一号の「前条第一項各号に掲げる事項」は、登録申請書に記載された同項各号の事項
  （`«第五十二条の六十の四第一項_記載事項を満たす»` が求める事項）であり、それを登録簿に登録したかを入力とする。
* 第三項の電子決済等取扱業者登録簿は実体（`«電子決済等取扱業者登録簿»`。本条が名指す定数）であり、公衆の縦覧に
  供しているかはその事実である（旧符号化は人も実体も持たない記録を引数としていた。）。縦覧に供する義務は特定の者に
  係る権限ではないので、第五十九条第一項により金融庁長官に委任されていれば金融庁長官、政令で委任から除かれて
  いれば内閣総理大臣が負う（特定の者に係る財務局長等への再委任は問わない。）。
-/


open Horei

namespace «銀行法»

instrument "356AC0000000059" "356AC0000000059_20260812_508AC0000000064" "法律" "銀行法"

/-! ## 事実 -/

/-- 第一項・第三項: 電子決済等取扱業者登録簿。 -/
@[provision "52_60_5/1", term "電子決済等取扱業者登録簿"
    en "register of electronic payment handling service providers (kind)", entity]
structure «電子決済等取扱業者登録簿の実体» where
  deriving Repr, DecidableEq

/-- 第三項: 内閣総理大臣が備える電子決済等取扱業者登録簿（本条が名指す。）。 -/
@[provision "52_60_5/3", term "電子決済等取扱業者登録簿"
    en "register of electronic payment handling service providers"]
def «電子決済等取扱業者登録簿» : Ref «電子決済等取扱業者登録簿の実体» := named% "電子決済等取扱業者登録簿"

/-- 第五十二条の六十の五の判断に必要な、登録の申請（第五十二条の六十の四）、登録の拒否の事由（第五十二条の六十の六）
と内閣総理大臣による登録・通知・縦覧に関する事実。 -/
@[provision "52_60_5", situation]
structure «第五十二条の六十の五の登録の事実» extends «第五十二条の六十の四の登録申請の事実»,
    «第五十二条の六十の六の登録申請者の事実» where
  /-- 第一項: 内閣総理大臣がその者を電子決済等取扱業者登録簿に登録したか。 -/
  «第五十二条の六十の五_登録簿に登録した» : Ref «民法».«人» → Bool
  /-- 第一項第一号: 前条第一項各号に掲げる事項を登録簿に登録したか。 -/
  «第五十二条の六十の五_前条第一項各号に掲げる事項を登録した» : Ref «民法».«人» → Bool
  /-- 第一項第二号: 登録年月日及び登録番号を登録簿に登録したか。 -/
  «第五十二条の六十の五_登録年月日及び登録番号を登録した» : Ref «民法».«人» → Bool
  /-- 第二項: 登録をした旨をその者に通知した日（通知していなければ none）。 -/
  «第五十二条の六十の五_登録の旨を通知した日» : Ref «民法».«人» → Option Date
  /-- 第二項: 通知が遅滞なく行われたか（判断を要する。）。 -/
  «第五十二条の六十の五_登録の旨を遅滞なく通知した» : Ref «民法».«人» → Bool
  /-- 第三項: その登録簿を公衆の縦覧に供しているか。 -/
  «第五十二条の六十の五_公衆の縦覧に供している» : Ref «電子決済等取扱業者登録簿の実体» → Bool
attribute [provision "52_60_5/1", term "電子決済等取扱業者登録簿に登録し" actor "内閣総理大臣" en "enter in the register of electronic payment handling service providers (whether entered)"] «銀行法».«第五十二条の六十の五の登録の事実».«第五十二条の六十の五_登録簿に登録した»
attribute [provision "52_60_5/1/1", term "前条第一項各号に掲げる事項" actor "内閣総理大臣" en "the matters listed in the items of paragraph (1) of the preceding Article (whether entered)"] «銀行法».«第五十二条の六十の五の登録の事実».«第五十二条の六十の五_前条第一項各号に掲げる事項を登録した»
attribute [provision "52_60_5/1/2", term "登録年月日及び登録番号" actor "内閣総理大臣" en "the date of registration and the registration number (whether entered)"] «銀行法».«第五十二条の六十の五の登録の事実».«第五十二条の六十の五_登録年月日及び登録番号を登録した»
attribute [provision "52_60_5/2", term "その旨を登録申請者に通知し" actor "内閣総理大臣" en "notify the applicant of that fact (date notified)"] «銀行法».«第五十二条の六十の五の登録の事実».«第五十二条の六十の五_登録の旨を通知した日»
attribute [provision "52_60_5/2", term "遅滞なく" actor "内閣総理大臣" en "without delay (whether the notice was without delay)"] «銀行法».«第五十二条の六十の五の登録の事実».«第五十二条の六十の五_登録の旨を遅滞なく通知した»
attribute [provision "52_60_5/3", term "公衆の縦覧に供し" actor "内閣総理大臣" en "make available for public inspection (whether made available)"] «銀行法».«第五十二条の六十の五の登録の事実».«第五十二条の六十の五_公衆の縦覧に供している»

/-! ## 権限 -/

/-- 第一項: 電子決済等取扱業者登録簿に登録する権限。 -/
@[provision "52_60_5/1", term "次に掲げる事項を電子決済等取扱業者登録簿に登録し"
    en "enter the following matters in the register of electronic payment handling service providers (power)"]
def «第五十二条の六十の五第一項の登録の権限» : Ref «権限» := named% "銀行法第五十二条の六十の五第一項の登録"

/-- 第二項: 登録をした旨を登録申請者に通知する権限。 -/
@[provision "52_60_5/2", term "遅滞なく、その旨を登録申請者に通知し"
    en "notify the applicant of that fact without delay (power)"]
def «第五十二条の六十の五第二項の通知の権限» : Ref «権限» := named% "銀行法第五十二条の六十の五第二項の通知"

/-- 第三項: 電子決済等取扱業者登録簿を公衆の縦覧に供する権限。 -/
@[provision "52_60_5/3", term "電子決済等取扱業者登録簿を公衆の縦覧に供し"
    en "make the register of electronic payment handling service providers available for public inspection (power)"]
def «第五十二条の六十の五第三項の縦覧の権限» : Ref «権限» := named% "銀行法第五十二条の六十の五第三項の縦覧"

/-! ## 第一項 登録 -/

/-- 第一項: 第五十二条の六十の三の登録の申請があつた（登録申請者が登録申請書を内閣総理大臣に提出した。）。 -/
@[provision "52_60_5/1", term "第五十二条の六十の三の登録の申請があつた"
    en "an application for registration under Article 52-60-3 has been filed"]
def «第五十二条の六十の五_登録の申請があつた» (w : «第五十二条の六十の五の登録の事実»)
    («登録申請者» : Ref «民法».«人») : Prop :=
  «第五十二条の六十の四_登録申請者» w.«to第五十二条の六十の四の登録申請の事実» «登録申請者» ∧
  (w.«第五十二条の六十の四_内閣総理大臣に提出した登録申請書» «登録申請者»).isEmpty = false

instance (w : «第五十二条の六十の五の登録の事実») (p : Ref «民法».«人») :
    Decidable («第五十二条の六十の五_登録の申請があつた» w p) := by
  unfold «第五十二条の六十の五_登録の申請があつた»; infer_instance

/-- 第一項: 次条第一項の規定により登録を拒否する場合（同項の登録の拒否の事由がある。）。 -/
@[provision "52_60_5/1", term "次条第一項の規定により登録を拒否する場合"
    en "where registration is to be refused under paragraph (1) of the following Article"]
def «第五十二条の六十の五_次条第一項の規定により登録を拒否する場合» («判断の日» : Date)
    (w : «第五十二条の六十の五の登録の事実») («登録申請者» : Ref «民法».«人») : Prop :=
  «第五十二条の六十の六第一項の登録拒否事由» «判断の日» w.«to第五十二条の六十の六の登録申請者の事実» «登録申請者»

instance («判断の日» : Date) (w : «第五十二条の六十の五の登録の事実») (p : Ref «民法».«人») :
    Decidable («第五十二条の六十の五_次条第一項の規定により登録を拒否する場合» «判断の日» w p) := by
  unfold «第五十二条の六十の五_次条第一項の規定により登録を拒否する場合»; infer_instance

/-- 第一項: 内閣総理大臣は、第五十二条の六十の三の登録の申請があつたときは、次条第一項の規定により登録を拒否する
場合を除くほか、次に掲げる事項を電子決済等取扱業者登録簿に登録しなければならない（期限の定めのない義務。特定の
者に対して負うものではない。）。 -/
@[provision "52_60_5/1", term "内閣総理大臣は、第五十二条の六十の三の登録の申請があつたときは、次条第一項の規定により登録を拒否する場合を除くほか、次に掲げる事項を電子決済等取扱業者登録簿に登録しなければならない"
    en "when an application for registration under Article 52-60-3 has been filed, the Prime Minister must, except where registration is to be refused under paragraph (1) of the following Article, enter the following matters in the register of electronic payment handling service providers"]
def «第五十二条の六十の五第一項の登録義務» («判断の日» : Date) (w : «第五十二条の六十の五の登録の事実»)
    («登録申請者» : Ref «民法».«人») : Option (Duty «民法».«人» «国家行政組織法».«行政機関») :=
  if «第五十二条の六十の五_登録の申請があつた» w «登録申請者» ∧
      ¬ «第五十二条の六十の五_次条第一項の規定により登録を拒否する場合» «判断の日» w «登録申請者» then
    some { obligor := .organ («権限を行う行政機関» w.«to権限の委任の事実»
             «第五十二条の六十の五第一項の登録の権限» «登録申請者»)
           owedTo := .none, deadline := .continuing }
  else none

/-- 第一項の登録義務を満たす: 義務が生じていれば、次に掲げる事項（第一号・第二号）を登録簿に登録した。 -/
@[provision "52_60_5/1"]
def «第五十二条の六十の五第一項の登録義務を満たす» («判断の日» : Date) (w : «第五十二条の六十の五の登録の事実»)
    («登録申請者» : Ref «民法».«人») : Prop :=
  ∀ _d ∈ («第五十二条の六十の五第一項の登録義務» «判断の日» w «登録申請者»).toList,
    w.«第五十二条の六十の五_登録簿に登録した» «登録申請者» = true ∧
    w.«第五十二条の六十の五_前条第一項各号に掲げる事項を登録した» «登録申請者» = true ∧
    w.«第五十二条の六十の五_登録年月日及び登録番号を登録した» «登録申請者» = true

instance («判断の日» : Date) (w : «第五十二条の六十の五の登録の事実») (p : Ref «民法».«人») :
    Decidable («第五十二条の六十の五第一項の登録義務を満たす» «判断の日» w p) := by
  unfold «第五十二条の六十の五第一項の登録義務を満たす»; infer_instance

/-! ## 第二項 通知 -/

/-- 第二項: 内閣総理大臣は、前項の規定による登録をしたときは、遅滞なく、その旨を登録申請者に通知しなければ
ならない（登録申請者に対して負う。）。 -/
@[provision "52_60_5/2", term "内閣総理大臣は、前項の規定による登録をしたときは、遅滞なく、その旨を登録申請者に通知しなければならない"
    en "when the Prime Minister has made a registration under the preceding paragraph, the Prime Minister must notify the applicant of that fact without delay"]
def «第五十二条の六十の五第二項の通知義務» («判断の日» : Date) (w : «第五十二条の六十の五の登録の事実»)
    («登録申請者» : Ref «民法».«人») : Option (Duty «民法».«人» «国家行政組織法».«行政機関») :=
  if «第五十二条の六十の五_登録の申請があつた» w «登録申請者» ∧
      ¬ «第五十二条の六十の五_次条第一項の規定により登録を拒否する場合» «判断の日» w «登録申請者» ∧
      w.«第五十二条の六十の五_登録簿に登録した» «登録申請者» = true then
    some { obligor := .organ («権限を行う行政機関» w.«to権限の委任の事実»
             «第五十二条の六十の五第二項の通知の権限» «登録申請者»)
           owedTo := .person «登録申請者», deadline := .withoutDelay }
  else none

/-- 第二項の通知義務を満たす: 義務が生じていれば、遅滞なく、登録の旨を登録申請者に通知した。 -/
@[provision "52_60_5/2"]
def «第五十二条の六十の五第二項の通知義務を満たす» («判断の日» : Date) (w : «第五十二条の六十の五の登録の事実»)
    («登録申請者» : Ref «民法».«人») : Prop :=
  ∀ d ∈ («第五十二条の六十の五第二項の通知義務» «判断の日» w «登録申請者»).toList,
    ∃ f ∈ (w.«第五十二条の六十の五_登録の旨を通知した日» «登録申請者»).toList,
      d.deadline.metBy f (w.«第五十二条の六十の五_登録の旨を遅滞なく通知した» «登録申請者») = true

instance («判断の日» : Date) (w : «第五十二条の六十の五の登録の事実») (p : Ref «民法».«人») :
    Decidable («第五十二条の六十の五第二項の通知義務を満たす» «判断の日» w p) := by
  unfold «第五十二条の六十の五第二項の通知義務を満たす»; infer_instance

/-! ## 第三項 縦覧 -/

/-- 第三項: 内閣総理大臣は、電子決済等取扱業者登録簿を公衆の縦覧に供しなければならない（期限の定めのない継続的な
義務。特定の者に対して負うものではない。第五十九条第一項により金融庁長官に委任されていれば金融庁長官が負う。）。 -/
@[provision "52_60_5/3", term "内閣総理大臣は、電子決済等取扱業者登録簿を公衆の縦覧に供しなければならない"
    en "the Prime Minister must make the register of electronic payment handling service providers available for public inspection"]
def «第五十二条の六十の五第三項の縦覧義務» (w : «第五十二条の六十の五の登録の事実»)
    («登録簿» : Ref «電子決済等取扱業者登録簿の実体») : Option (Duty «民法».«人» «国家行政組織法».«行政機関») :=
  if «登録簿» = «電子決済等取扱業者登録簿» then
    some { obligor := .organ (if «金融庁長官に委任された権限» w.«to権限の委任の事実» «第五十二条の六十の五第三項の縦覧の権限»
                              then «金融庁設置法».«金融庁長官» else «内閣法».«内閣総理大臣»)
           owedTo := .none, deadline := .continuing }
  else none

/-- 第三項の縦覧義務を満たす: 登録簿を公衆の縦覧に供している。 -/
@[provision "52_60_5/3"]
def «第五十二条の六十の五第三項の縦覧義務を満たす» (w : «第五十二条の六十の五の登録の事実»)
    («登録簿» : Ref «電子決済等取扱業者登録簿の実体») : Prop :=
  ∀ _d ∈ («第五十二条の六十の五第三項の縦覧義務» w «登録簿»).toList,
    w.«第五十二条の六十の五_公衆の縦覧に供している» «登録簿» = true

instance (w : «第五十二条の六十の五の登録の事実») (r : Ref «電子決済等取扱業者登録簿の実体») :
    Decidable («第五十二条の六十の五第三項の縦覧義務を満たす» w r) := by
  unfold «第五十二条の六十の五第三項の縦覧義務を満たす»; infer_instance

end «銀行法»
