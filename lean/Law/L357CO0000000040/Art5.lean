import Horei
import Law.L323AC0000000120.Organs
import Law.L132AC0000000048.Offices
import Law.L356AC0000000059.Art2
import Law.L356AC0000000059.Art15
import Law.L356AC0000000059.Art59
import Law.L129AC0000000089.Art142
import Law.L416AC0000000075.Bankruptcy
import Law.L356AC0000000059.Art21

/-! # 銀行法施行令 第五条（休日）

法第十五条第一項の「政令で定める日」（第一項: 国民の祝日に関する法律に規定する休日、十二月三十一日から
翌年一月三日までの日、土曜日）、銀行の営業所の休日とすることができるその他の日（第二項: 金融庁長官が
告示した一般の休日、本店その他の内閣府令で定める営業所につき金融庁長官が承認した日、その他の営業所に
つき金融庁長官に届出をした日）及び第二項第二号・第三号の日を休日とする銀行の店頭掲示・自動公衆送信の
義務（第三項）を符号化する。

* 「国民の祝日に関する法律に規定する休日」（同法第三条）は未符号化であり、民法第百四十二条が置く `status "external"`
  の定義 `«民法».«国民の祝日に関する法律に規定する休日»`（その休日の一覧 `«民法».«国民の祝日に関する法律の休日の一覧»` を
  入力とする。）で判断する。この一覧は誰についての事実でもない値なので、規定の引数とする。
* 第一項の日は法第十五条のプレースホルダー `«銀行法».«第十五条第一項の政令で定める日»` が問う日であり、
  `«第五条第一項_政令で定める日»` がこれに当たる（`defines`。同条は本条を参照されるので本条を import できず、
  プレースホルダーのままとなる。）。第二項の日を加えた営業所ごとの休日とすることができる日は
  `«第五条_営業所の休日とすることができる日»` とする。
* 第二項第二号の「業務の健全かつ適切な運営を妨げるおそれがないもの」は金融庁長官の承認の基準であり、
  承認した日の一覧に含めて問う。
* 第三項の義務は期限の定めがないので `.continuing` とし、店頭への掲示と自動公衆送信による公衆の閲覧は
  それぞれの義務とする（「自動公衆送信」は法第十六条第二項の定義による。）。銀行が負い、公衆（特定の者で
  ない。）の閲覧に供するものなので、特定の者に対して負うものではない（`owedTo := .none`）。

関係による符号化（`Horei.Relation`）:

* 銀行は人（`Ref «民法».«人»`）であり、法第二条第一項の `«銀行法».«銀行»` で判断する（引数名 `«銀行»` が定義を
  覆うので限定して呼ぶ。）。営業所は `«商法».«営業所»` の実体であり、銀行が置く営業所は
  `«商法».«営業所の事実».«置く営業所»` が挙げる。第二項・第三項の規定は銀行とその営業所を受け取り、営業所が
  その銀行の営業所であることを確かめる（旧符号化は営業所の記録に営業所を置く者（`«主体»`）を持たせていた。）。
* 本店その他の内閣府令で定める営業所であるか、所在地の一般の休日、金融庁長官が告示・承認した日、銀行が届出を
  した日・休日とする日、掲示と閲覧は、いずれも営業所の事実（`«第五条の営業所の休日の事実»`）とする。
  告示・承認は金融庁長官が、届出・休日とすること・掲示・閲覧は銀行がするので、その項目は `actor` を持つ。
-/

open Horei

namespace «銀行法施行令»

open «銀行法»

instrument "357CO0000000040" "357CO0000000040_20260525_507CO0000000244" "政令" "銀行法施行令"

/-! ## 第一項 -/

/-- 第一項第一号: 国民の祝日に関する法律（昭和二十三年法律第百七十八号）に規定する休日。同法は未符号化であり、民法
第百四十二条が置く `status "external"` の定義 `«民法».«国民の祝日に関する法律に規定する休日»`（同法の休日の一覧を
入力とする。）で判断する。 -/
@[provision "5/1/1", term "国民の祝日に関する法律（昭和二十三年法律第百七十八号）に規定する休日"
    en "holiday under the Act on National Holidays (Act No. 178 of 1948)"]
def «第五条第一項第一号_国民の祝日に関する法律に規定する休日» (h : «民法».«国民の祝日に関する法律の休日の一覧») (d : Date) : Prop :=
  «民法».«国民の祝日に関する法律に規定する休日» h d

instance (h : «民法».«国民の祝日に関する法律の休日の一覧») (d : Date) :
    Decidable («第五条第一項第一号_国民の祝日に関する法律に規定する休日» h d) := by
  unfold «第五条第一項第一号_国民の祝日に関する法律に規定する休日»; infer_instance

/-- 第一項第二号: 十二月三十一日から翌年の一月三日までの日（前号に掲げる日を除く。）。 -/
@[provision "5/1/2", term "十二月三十一日から翌年の一月三日までの日（前号に掲げる日を除く。）"
    en "days from December 31 to January 3 of the following year (excluding the days in the preceding item)"]
def «第五条第一項第二号_年末年始の日» (h : «民法».«国民の祝日に関する法律の休日の一覧») (d : Date) : Prop :=
  ((d.month = 12 ∧ d.day = 31) ∨ (d.month = 1 ∧ d.day ≤ 3)) ∧
    ¬ «第五条第一項第一号_国民の祝日に関する法律に規定する休日» h d

instance (h : «民法».«国民の祝日に関する法律の休日の一覧») (d : Date) :
    Decidable («第五条第一項第二号_年末年始の日» h d) := by
  unfold «第五条第一項第二号_年末年始の日»; infer_instance

/-- 第一項第三号: 土曜日（`Date.weekday` が 6）。 -/
@[provision "5/1/3", term "土曜日" en "Saturday"]
def «第五条第一項第三号_土曜日» (d : Date) : Prop := d.weekday = 6

instance (d : Date) : Decidable («第五条第一項第三号_土曜日» d) := by
  unfold «第五条第一項第三号_土曜日»; infer_instance

/-- 第一項: 法第十五条第一項に規定する政令で定める日は、次に掲げる日（第一号から第三号まで）とする。法第十五条第一項の
委任事項（`«銀行法».«第十五条第一項の政令で定める日»`: 日の一覧と日）と同じ型で答え、一覧の入力は国民の祝日に関する法律に
規定する休日の一覧として読む。 -/
@[provision "5/1", term "法第十五条第一項に規定する政令で定める日は、次に掲げる日とする"
    en "the days specified by Cabinet Order under Article 15(1) of the Act are the following days", defines «銀行法».«第十五条第一項の政令で定める日»]
def «第五条第一項_政令で定める日» («国民の祝日に関する法律に規定する休日の一覧» : List Date) (d : Date) : Prop :=
  «第五条第一項第一号_国民の祝日に関する法律に規定する休日»
      { «国民の祝日に関する法律により休日とされる日» := «国民の祝日に関する法律に規定する休日の一覧» } d ∨
    «第五条第一項第二号_年末年始の日»
      { «国民の祝日に関する法律により休日とされる日» := «国民の祝日に関する法律に規定する休日の一覧» } d ∨
    «第五条第一項第三号_土曜日» d

instance (h : List Date) (d : Date) :
    Decidable («第五条第一項_政令で定める日» h d) := by
  unfold «第五条第一項_政令で定める日»; infer_instance

/-! ## 第二項 権限 -/

/-- 第二項第二号: 金融庁長官が営業所の休日とする日を承認する権限（第十七条の二第一項第四号の長官権限）。 -/
@[provision "5/2/2", term "金融庁長官が承認し" en "power of the Commissioner of the Financial Services Agency to approve (a day as a holiday of the business office)"]
def «第五条第二項第二号の承認の権限» : Ref «権限» := named% "銀行法施行令第五条第二項第二号の承認"

/-- 第二項第三号: 金融庁長官が営業所の休日の届出を受理する権限（第十七条の二第一項第五号の長官権限）。 -/
@[provision "5/2/3", term "金融庁長官に届出をし" en "power of the Commissioner of the Financial Services Agency to receive the notification (of a day as a holiday)"]
def «第五条第二項第三号の届出の受理の権限» : Ref «権限» := named% "銀行法施行令第五条第二項第三号の届出の受理"

/-! ## 第二項・第三項 事実 -/

/-- 第二項・第三項の判断に必要な、銀行とその営業所の休日に関する事実（営業所ごと）。 -/
@[provision "5", situation]
structure «第五条の営業所の休日の事実» extends «銀行の事実», «破産法».«破産法第五条第一項の営業所の事実», «銀行法».«第二十一条第一項の営業所の事実» where
  /-- 第二項第二号: 当該営業所が銀行の本店その他の内閣府令で定める営業所であるか（委任事項）。 -/
  «第五条_本店その他の内閣府令で定める営業所である» : Ref «商法».«営業所» → Bool
  /-- 第二項第一号: 当該営業所の所在地における一般の休日に当たる日（すべてを挙げる。）。 -/
  «第五条_営業所の所在地における一般の休日» : Ref «商法».«営業所» → List Date
  /-- 第二項第一号: 金融庁長官が当該営業所の休日として告示した日（すべてを挙げる。）。 -/
  «第五条_金融庁長官が営業所の休日として告示した日» : Ref «商法».«営業所» → List Date
  /-- 第二項第二号: 当該営業所の休日としても当該銀行の業務の健全かつ適切な運営を妨げるおそれがないものと
  して金融庁長官が承認した日（すべてを挙げる。）。 -/
  «第五条_金融庁長官が営業所の休日として承認した日» : Ref «商法».«営業所» → List Date
  /-- 第二項第三号: 銀行が当該営業所の休日として金融庁長官に届出をした日（すべてを挙げる。）。 -/
  «第五条_営業所の休日として金融庁長官に届出をした日» : Ref «商法».«営業所» → List Date
  /-- 銀行が当該営業所の休日とする日（すべてを挙げる。）。 -/
  «第五条_営業所の休日とする日» : Ref «商法».«営業所» → List Date
  /-- 第三項: 休日とする旨を当該営業所の店頭に掲示しているか。 -/
  «第五条_休日とする旨を店頭に掲示している» : Ref «商法».«営業所» → Bool
  /-- 第三項: 休日とする旨を電気通信回線に接続して行う自動公衆送信により公衆の閲覧に供しているか。 -/
  «第五条_休日とする旨を自動公衆送信により公衆の閲覧に供している» : Ref «商法».«営業所» → Bool
  /-- 第三項: 自動公衆送信による閲覧が内閣府令で定めるところによるか（委任事項）。 -/
  «第五条_自動公衆送信による閲覧が内閣府令で定めるところによる» : Ref «商法».«営業所» → Bool
attribute [provision "5/2/1", term "営業所の所在地における一般の休日に当たる日" en "day that is a general holiday at the location of the business office"] «銀行法施行令».«第五条の営業所の休日の事実».«第五条_営業所の所在地における一般の休日»
attribute [provision "5/2/1", term "営業所の休日として金融庁長官が告示した日" actor "金融庁長官" en "day publicly notified by the Commissioner as a holiday of the business office"] «銀行法施行令».«第五条の営業所の休日の事実».«第五条_金融庁長官が営業所の休日として告示した日»
attribute [provision "5/2/2", term "当該営業所の休日としても当該銀行の業務の健全かつ適切な運営を妨げるおそれがないものとして金融庁長官が承認した日" actor "金融庁長官" en "day approved by the Commissioner as not likely to hinder the sound and appropriate management of the bank's business even if made a holiday of the business office"] «銀行法施行令».«第五条の営業所の休日の事実».«第五条_金融庁長官が営業所の休日として承認した日»
attribute [provision "5/2/3", term "休日として金融庁長官に届出をした日" actor "銀行" en "day notified to the Commissioner as a holiday"] «銀行法施行令».«第五条の営業所の休日の事実».«第五条_営業所の休日として金融庁長官に届出をした日»
attribute [provision "5/3", term "その営業所の休日とする" actor "銀行" en "makes (the day) a holiday of its business office"] «銀行法施行令».«第五条の営業所の休日の事実».«第五条_営業所の休日とする日»
attribute [provision "5/3", term "当該営業所の店頭に掲示する" actor "銀行" en "posts a notice to that effect at the business office"] «銀行法施行令».«第五条の営業所の休日の事実».«第五条_休日とする旨を店頭に掲示している»
attribute [provision "5/3", term "電気通信回線に接続して行う自動公衆送信（法第十六条第二項に規定する自動公衆送信をいう。第十六条の七第三項において同じ。）により公衆の閲覧に供し" actor "銀行" en "makes it available for public inspection by automatic public transmission performed by connecting to a telecommunications line (as defined in Article 16(2) of the Act)"] «銀行法施行令».«第五条の営業所の休日の事実».«第五条_休日とする旨を自動公衆送信により公衆の閲覧に供している»
attribute [provision "5/3", term "内閣府令で定めるところにより" actor "銀行" en "in the manner specified by Cabinet Office Order (whether followed)"] «銀行法施行令».«第五条の営業所の休日の事実».«第五条_自動公衆送信による閲覧が内閣府令で定めるところによる»
attribute [provision "5/2/2", term "本店その他の内閣府令で定める営業所" en "head office or other business office specified by Cabinet Office Order (whether it is one)"] «銀行法施行令».«第五条の営業所の休日の事実».«第五条_本店その他の内閣府令で定める営業所である»

/-- 第二項: 銀行の営業所（その者が銀行であり、当該営業所がその者の置く営業所である。）。 -/
@[provision "5/2", term "銀行の営業所" context "次に掲げる日は、銀行の営業所の休日とすることができる" en "business office of a bank"]
def «第五条_銀行の営業所» (w : «第五条の営業所の休日の事実») («銀行» : Ref «民法».«人»)
    («営業所» : Ref «商法».«営業所») : Prop :=
  «銀行法».«銀行» w.«to銀行の事実» «銀行» ∧ «営業所» ∈ w.«置く営業所» «銀行»

instance (w : «第五条の営業所の休日の事実») (b : Ref «民法».«人») (o : Ref «商法».«営業所») :
    Decidable («第五条_銀行の営業所» w b o) := by
  unfold «第五条_銀行の営業所»; infer_instance

/-! ## 第二項 -/

/-- 第二項第二号: 銀行の本店その他の内閣府令で定める営業所である（委任事項）。 -/
@[provision "5/2/2", term "本店その他の内閣府令で定める営業所"
    en "head office or other business office specified by Cabinet Office Order" status "delegated"]
def «第五条第二項第二号_内閣府令で定める営業所» (w : «第五条の営業所の休日の事実»)
    («営業所» : Ref «商法».«営業所») : Prop :=
  w.«第五条_本店その他の内閣府令で定める営業所である» «営業所» = true

instance (w : «第五条の営業所の休日の事実») (o : Ref «商法».«営業所») :
    Decidable («第五条第二項第二号_内閣府令で定める営業所» w o) := by
  unfold «第五条第二項第二号_内閣府令で定める営業所»; infer_instance

/-- 第二項第一号: 銀行の営業所の所在地における一般の休日に当たる日で当該営業所の休日として金融庁長官が
告示した日。 -/
@[provision "5/2/1", term "銀行の営業所の所在地における一般の休日に当たる日で当該営業所の休日として金融庁長官が告示した日"
    en "a day that is a general holiday at the location of the bank's business office and that the Commissioner has publicly notified as a holiday of that office"]
def «第五条第二項第一号_告示した日» (w : «第五条の営業所の休日の事実») («営業所» : Ref «商法».«営業所»)
    (d : Date) : Prop :=
  d ∈ w.«第五条_営業所の所在地における一般の休日» «営業所» ∧
    d ∈ w.«第五条_金融庁長官が営業所の休日として告示した日» «営業所»

instance (w : «第五条の営業所の休日の事実») (o : Ref «商法».«営業所») (d : Date) :
    Decidable («第五条第二項第一号_告示した日» w o d) := by
  unfold «第五条第二項第一号_告示した日»; infer_instance

/-- 第二項第二号: 銀行の本店その他の内閣府令で定める営業所につき、当該営業所の休日としても当該銀行の業務の
健全かつ適切な運営を妨げるおそれがないものとして金融庁長官が承認した日。 -/
@[provision "5/2/2", term "銀行の本店その他の内閣府令で定める営業所につき、当該営業所の休日としても当該銀行の業務の健全かつ適切な運営を妨げるおそれがないものとして金融庁長官が承認した日"
    en "for the bank's head office or other business office specified by Cabinet Office Order, a day the Commissioner has approved as not likely to hinder the sound and appropriate management of the bank's business even if made a holiday of that office"]
def «第五条第二項第二号_承認した日» (w : «第五条の営業所の休日の事実») («営業所» : Ref «商法».«営業所»)
    (d : Date) : Prop :=
  «第五条第二項第二号_内閣府令で定める営業所» w «営業所» ∧
    d ∈ w.«第五条_金融庁長官が営業所の休日として承認した日» «営業所»

instance (w : «第五条の営業所の休日の事実») (o : Ref «商法».«営業所») (d : Date) :
    Decidable («第五条第二項第二号_承認した日» w o d) := by
  unfold «第五条第二項第二号_承認した日»; infer_instance

/-- 第二項第三号: 銀行がその営業所（前号に規定する営業所を除く。）の休日として金融庁長官に届出をした日。 -/
@[provision "5/2/3", term "銀行がその営業所（前号に規定する営業所を除く。）の休日として金融庁長官に届出をした日"
    en "a day the bank has notified to the Commissioner as a holiday of its business office (excluding offices in the preceding item)"]
def «第五条第二項第三号_届出をした日» (w : «第五条の営業所の休日の事実») («営業所» : Ref «商法».«営業所»)
    (d : Date) : Prop :=
  ¬ «第五条第二項第二号_内閣府令で定める営業所» w «営業所» ∧
    d ∈ w.«第五条_営業所の休日として金融庁長官に届出をした日» «営業所»

instance (w : «第五条の営業所の休日の事実») (o : Ref «商法».«営業所») (d : Date) :
    Decidable («第五条第二項第三号_届出をした日» w o d) := by
  unfold «第五条第二項第三号_届出をした日»; infer_instance

/-- 第二項: 前項各号に掲げる日のほか、次に掲げる日（第一号から第三号まで）は、銀行の営業所の休日とする
ことができる。 -/
@[provision "5/2", term "次に掲げる日は、銀行の営業所の休日とすることができる"
    en "the following days may be made holidays of a bank's business office"]
def «第五条第二項_営業所の休日とすることができる日» (w : «第五条の営業所の休日の事実»)
    («銀行» : Ref «民法».«人») («営業所» : Ref «商法».«営業所») (d : Date) : Prop :=
  «第五条_銀行の営業所» w «銀行» «営業所» ∧
    («第五条第二項第一号_告示した日» w «営業所» d ∨ «第五条第二項第二号_承認した日» w «営業所» d ∨
      «第五条第二項第三号_届出をした日» w «営業所» d)

instance (w : «第五条の営業所の休日の事実») (b : Ref «民法».«人») (o : Ref «商法».«営業所») (d : Date) :
    Decidable («第五条第二項_営業所の休日とすることができる日» w b o d) := by
  unfold «第五条第二項_営業所の休日とすることができる日»; infer_instance

/-- 第一項・第二項: 日 d は、当該銀行の営業所について、前項各号に掲げる日又は第二項各号に掲げる日である
（日曜日のほかに当該営業所の休日とすることができる日）。 -/
@[provision "5/2", term "前項各号に掲げる日のほか、次に掲げる日は、銀行の営業所の休日とすることができる"
    en "in addition to the days in the items of the preceding paragraph, the following days may be made holidays of a bank's business office"]
def «第五条_営業所の休日とすることができる日» (h : «民法».«国民の祝日に関する法律の休日の一覧»)
    (w : «第五条の営業所の休日の事実») («銀行» : Ref «民法».«人») («営業所» : Ref «商法».«営業所»)
    (d : Date) : Prop :=
  «第五条第一項_政令で定める日» h.«国民の祝日に関する法律により休日とされる日» d ∨
    «第五条第二項_営業所の休日とすることができる日» w «銀行» «営業所» d

instance (h : «民法».«国民の祝日に関する法律の休日の一覧») (w : «第五条の営業所の休日の事実»)
    (b : Ref «民法».«人») (o : Ref «商法».«営業所») (d : Date) :
    Decidable («第五条_営業所の休日とすることができる日» h w b o d) := by
  unfold «第五条_営業所の休日とすることができる日»; infer_instance

/-! ## 第三項 -/

/-- 第三項: 銀行が前項第二号又は第三号に掲げる日をその営業所の休日とするとき。 -/
@[provision "5/3", term "前項第二号又は第三号に掲げる日をその営業所の休日とするときは"
    en "when it makes a day in item 2 or 3 of the preceding paragraph a holiday of its business office"]
def «第五条第三項_第二号又は第三号の日を休日とする» (w : «第五条の営業所の休日の事実»)
    («銀行» : Ref «民法».«人») («営業所» : Ref «商法».«営業所») : Prop :=
  «第五条_銀行の営業所» w «銀行» «営業所» ∧
    ∃ d ∈ w.«第五条_営業所の休日とする日» «営業所»,
      «第五条第二項第二号_承認した日» w «営業所» d ∨ «第五条第二項第三号_届出をした日» w «営業所» d

instance (w : «第五条の営業所の休日の事実») (b : Ref «民法».«人») (o : Ref «商法».«営業所») :
    Decidable («第五条第三項_第二号又は第三号の日を休日とする» w b o) := by
  unfold «第五条第三項_第二号又は第三号の日を休日とする»; infer_instance

/-- 第三項: 銀行は、前項第二号又は第三号に掲げる日をその営業所の休日とするときは、その旨を当該営業所の
店頭に掲示しなければならない（期限の定めがない。銀行が負い、特定の者に対して負うものではない。）。 -/
@[provision "5/3", term "銀行は、前項第二号又は第三号に掲げる日をその営業所の休日とするときは、その旨を当該営業所の店頭に掲示する" "なければならない"
    en "when a bank makes a day in item 2 or 3 of the preceding paragraph a holiday of its business office, it must post a notice to that effect at the office"]
def «第五条第三項_店頭掲示義務» (w : «第五条の営業所の休日の事実») («銀行» : Ref «民法».«人»)
    («営業所» : Ref «商法».«営業所») : Option (Duty «民法».«人» «国家行政組織法».«行政機関») :=
  if «第五条第三項_第二号又は第三号の日を休日とする» w «銀行» «営業所» then
    some { obligor := .person «銀行», owedTo := .none, deadline := .continuing }
  else none

/-- 第三項: 銀行は、前項第二号又は第三号に掲げる日をその営業所の休日とするときは、内閣府令で定めるところに
より、その旨を電気通信回線に接続して行う自動公衆送信（法第十六条第二項に規定する自動公衆送信）により公衆の
閲覧に供しなければならない（期限の定めがない。銀行が負い、特定の者に対して負うものではない。）。 -/
@[provision "5/3", term "銀行は、前項第二号又は第三号に掲げる日をその営業所の休日とするときは、その旨を" "内閣府令で定めるところにより、電気通信回線に接続して行う自動公衆送信（法第十六条第二項に規定する自動公衆送信をいう。第十六条の七第三項において同じ。）により公衆の閲覧に供しなければならない"
    en "when a bank makes such a day a holiday of its business office, it must make that fact available for public inspection, in the manner specified by Cabinet Office Order, by automatic public transmission"]
def «第五条第三項_公衆の閲覧に供する義務» (w : «第五条の営業所の休日の事実») («銀行» : Ref «民法».«人»)
    («営業所» : Ref «商法».«営業所») : Option (Duty «民法».«人» «国家行政組織法».«行政機関») :=
  if «第五条第三項_第二号又は第三号の日を休日とする» w «銀行» «営業所» then
    some { obligor := .person «銀行», owedTo := .none, deadline := .continuing }
  else none

/-- 第三項: 自動公衆送信による公衆の閲覧が内閣府令で定めるところによる（委任事項）。 -/
@[provision "5/3", term "内閣府令で定めるところにより" en "in the manner specified by Cabinet Office Order" status "delegated"]
def «第五条第三項_内閣府令で定めるところによる閲覧» (w : «第五条の営業所の休日の事実»)
    («営業所» : Ref «商法».«営業所») : Prop :=
  w.«第五条_自動公衆送信による閲覧が内閣府令で定めるところによる» «営業所» = true

instance (w : «第五条の営業所の休日の事実») (o : Ref «商法».«営業所») :
    Decidable («第五条第三項_内閣府令で定めるところによる閲覧» w o) := by
  unfold «第五条第三項_内閣府令で定めるところによる閲覧»; infer_instance

/-- 第三項: 店頭掲示と公衆の閲覧の義務がいずれも満たされている（義務が生じないときは真。義務の文言は各義務の定義が持つ。）。 -/
@[provision "5/3"]
def «第五条第三項の義務を満たす» (w : «第五条の営業所の休日の事実») («銀行» : Ref «民法».«人»)
    («営業所» : Ref «商法».«営業所») : Prop :=
  (∀ _d ∈ («第五条第三項_店頭掲示義務» w «銀行» «営業所»).toList,
    w.«第五条_休日とする旨を店頭に掲示している» «営業所» = true) ∧
  (∀ _d ∈ («第五条第三項_公衆の閲覧に供する義務» w «銀行» «営業所»).toList,
    w.«第五条_休日とする旨を自動公衆送信により公衆の閲覧に供している» «営業所» = true ∧
      «第五条第三項_内閣府令で定めるところによる閲覧» w «営業所»)

instance (w : «第五条の営業所の休日の事実») (b : Ref «民法».«人») (o : Ref «商法».«営業所») :
    Decidable («第五条第三項の義務を満たす» w b o) := by
  unfold «第五条第三項の義務を満たす»; infer_instance

end «銀行法施行令»
