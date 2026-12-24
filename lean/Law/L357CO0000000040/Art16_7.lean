import Horei
import Law.L323AC0000000120.Organs
import Law.L132AC0000000048.Offices
import Law.L356AC0000000059.Art2
import Law.L356AC0000000059.Art52_46
import Law.L357CO0000000040.Art5

/-! # 銀行法施行令 第十六条の七（特定銀行代理業者の休日）

法第五十二条の四十六第一項の「政令で定める日」（第一項: 第五条第一項各号に掲げる日）、特定銀行代理業者が
営業所等の区分に応じて休日とすることができるその他の日（第二項: 特定銀行代理行為を行わない営業所等は第一項の
日以外の日、その他の営業所等は金融庁長官が承認した日（主たる営業所等その他の内閣府令で定める営業所等）又は
金融庁長官に届出をした日（その他の営業所等））及び第二項第二号の日を休日とする特定銀行代理業者の店頭掲示・
自動公衆送信の義務（第三項）を符号化する。

* 第一項の日は第五条の `«第五条第一項_政令で定める日»` による。これは法第五十二条の四十六の委任事項
  `«銀行法».«第五十二条の四十六第一項_政令で定める日»` が問う日である（defines）。国民の祝日に関する法律に規定する
  休日の一覧は、第五条と同じく誰についての事実でもない値として規定の引数とする。
* 特定銀行代理業者・特定銀行代理行為は法第五十二条の四十六の `«銀行法».«特定銀行代理業者»` と
  `«銀行法».«特定銀行代理行為»` で判定する。営業所等（又はその施設）ごとに、そこで行う銀行代理行為を問い、
  特定銀行代理行為を行わないか（第二項第一号。括弧書の「特定銀行代理行為を行う施設以外の施設」は、その施設を
  一の営業所等（`Ref «商法».«営業所»`）とし、その施設で行う行為で同じく判定する。施行規則第三十四条の五十五の
  `«第三十四条の五十五_特定銀行代理行為を行う施設である»` は、法第五十二条の四十六を import できない同条の入力で
  あり、本条は読まない。）を判定する。
* 金融庁長官の承認と特定銀行代理業者の届出は、営業所等ごとのその日の一覧を入力とする。「業務の健全かつ適切な
  運営を妨げるおそれがないもの」は金融庁長官の承認の基準であり、承認した日の一覧に含めて問う。「主たる営業所等
  その他の内閣府令で定める営業所等」「その事業の規模が著しく小さい場合その他の内閣府令で定める場合」「内閣府令で
  定めるところにより」は委任事項（`status "delegated"`。施行規則第三十四条の五十四の二が `defines` で答える。）と
  する。
* 第三項の義務は期限の定めがないので `.continuing` とし、店頭への掲示と自動公衆送信による公衆の閲覧はそれぞれの
  義務とする（「自動公衆送信」は法第十六条第二項の定義による。）。特定銀行代理業者が負い、公衆の閲覧に供するもの
  なので特定の者に対して負うものではない（`owedTo := .none`）。

関係による符号化（`Horei.Relation`）:

* 特定銀行代理業者は人（`Ref «民法».«人»`）、営業所等は `«商法».«営業所»` の実体であり、その者の営業所等であるかは
  共通の事実 `«置く営業所»` による（参照符号化は営業所等の記録に営業所等を置く者の法第五十二条の四十六の事実を
  持たせていた。）。規定は特定銀行代理業者と営業所等を受け取る。
* 営業所等で行う銀行代理行為（第二条の実体 `Ref «銀行代理行為»`）、内閣府令で定める営業所等であるか、承認・届出を
  した日、休日とする日、掲示と閲覧は営業所等の事実、「事業の規模が著しく小さい場合その他の内閣府令で定める場合」は
  特定銀行代理業者の事実とする（参照符号化は営業所等の記録に置いていた。）。承認は金融庁長官が、届出・休日と
  すること・掲示・閲覧は特定銀行代理業者がするので、その項目は `actor` を持つ。
-/

open Horei

namespace «銀行法施行令»

open «銀行法»

instrument "357CO0000000040" "357CO0000000040_20260525_507CO0000000244" "政令" "銀行法施行令"

/-! ## 第一項 -/

/-- 第一項: 法第五十二条の四十六第一項に規定する政令で定める日は、第五条第一項各号に掲げる日とする。 -/
@[provision "16_7/1", term "法第五十二条の四十六第一項に規定する政令で定める日は、第五条第一項各号に掲げる日とする"
    en "the days specified by Cabinet Order under Article 52-46(1) of the Act are the days listed in the items of Article 5(1)", defines «銀行法».«第五十二条の四十六第一項_政令で定める日»]
def «第十六条の七第一項_政令で定める日» («国民の祝日に関する法律に規定する休日の一覧» : List Date) (d : Date) : Prop :=
  «第五条第一項_政令で定める日» «国民の祝日に関する法律に規定する休日の一覧» d

instance (h : List Date) (d : Date) :
    Decidable («第十六条の七第一項_政令で定める日» h d) := by
  unfold «第十六条の七第一項_政令で定める日»; infer_instance

/-! ## 事実 -/

/-- 第二項・第三項の判断に必要な、特定銀行代理業者とその営業所又は事務所（営業所等）の休日に関する事実
（営業所等ごと）。法第五十二条の四十六の事実（特定銀行代理業者であるかの判定に用いる。営業所等を置く者を含む。）を
拡張する。 -/
@[provision "16_7", situation]
structure «第十六条の七の営業所等の休日の事実» extends «第五十二条の四十六の事実» where
  /-- 第二項第一号: 当該営業所等（営業所等の一部の施設について判断するときは、その施設）で行う銀行代理行為
  （すべてを挙げる。）。 -/
  «第十六条の七_営業所等で行う銀行代理行為» : Ref «商法».«営業所» → List (Ref «銀行代理行為»)
  /-- 第二項第二号イ: 当該営業所等が当該特定銀行代理業者の主たる営業所等その他の内閣府令で定める営業所等であるか
  （委任事項。特定銀行代理業者と営業所等で決まる。）。 -/
  «第十六条の七_主たる営業所等その他の内閣府令で定める営業所等である» : Ref «民法».«人» → Ref «商法».«営業所» → Bool
  /-- 第二項第二号イ: 当該営業所等の休日としても当該特定銀行代理業者の業務の健全かつ適切な運営を妨げるおそれが
  ないものとして金融庁長官が承認した日（すべてを挙げる。）。 -/
  «第十六条の七_金融庁長官が営業所等の休日として承認した日» : Ref «商法».«営業所» → List Date
  /-- 第二項第二号ロ: 当該特定銀行代理業者が当該営業所等の休日として金融庁長官に届出をした日（すべてを挙げる。）。 -/
  «第十六条の七_営業所等の休日として金融庁長官に届出をした日» : Ref «商法».«営業所» → List Date
  /-- 特定銀行代理業者が当該営業所等の休日とする日（すべてを挙げる。）。 -/
  «第十六条の七_営業所等の休日とする日» : Ref «商法».«営業所» → List Date
  /-- 第三項: 休日とする旨を当該営業所等の店頭に掲示しているか。 -/
  «第十六条の七_休日とする旨を店頭に掲示している» : Ref «商法».«営業所» → Bool
  /-- 第三項: その者がその事業の規模が著しく小さい場合その他の内閣府令で定める場合に該当するか（委任事項）。 -/
  «第十六条の七_事業の規模が著しく小さい場合その他の内閣府令で定める場合に該当する» : Ref «民法».«人» → Bool
  /-- 第三項: 休日とする旨を電気通信回線に接続して行う自動公衆送信により公衆の閲覧に供しているか。 -/
  «第十六条の七_休日とする旨を自動公衆送信により公衆の閲覧に供している» : Ref «商法».«営業所» → Bool
  /-- 第三項: 自動公衆送信による閲覧が内閣府令で定めるところによるか（委任事項）。 -/
  «第十六条の七_自動公衆送信による閲覧が内閣府令で定めるところによる» : Ref «商法».«営業所» → Bool
attribute [provision "16_7/2/1", term "特定銀行代理行為を行う営業所等" en "office where specified bank agency acts are conducted"] «銀行法施行令».«第十六条の七の営業所等の休日の事実».«第十六条の七_営業所等で行う銀行代理行為»
attribute [provision "16_7/2/2/1", term "主たる営業所等その他の内閣府令で定める営業所等" en "principal business office or other offices specified by Cabinet Office Order"] «銀行法施行令».«第十六条の七の営業所等の休日の事実».«第十六条の七_主たる営業所等その他の内閣府令で定める営業所等である»
attribute [provision "16_7/2/2/1", term "当該営業所等の休日としても当該特定銀行代理業者の業務の健全かつ適切な運営を妨げるおそれがないものとして金融庁長官が承認した日" actor "金融庁長官" en "day approved by the Commissioner of the Financial Services Agency as not likely to hinder the sound and appropriate management of the specified bank agent's business even if made a holiday of the office"] «銀行法施行令».«第十六条の七の営業所等の休日の事実».«第十六条の七_金融庁長官が営業所等の休日として承認した日»
attribute [provision "16_7/2/2/2", term "休日として金融庁長官に届出をした日" actor "特定銀行代理業者" en "day notified to the Commissioner of the Financial Services Agency as a holiday"] «銀行法施行令».«第十六条の七の営業所等の休日の事実».«第十六条の七_営業所等の休日として金融庁長官に届出をした日»
attribute [provision "16_7/2", term "当該営業所等の休日とする" actor "特定銀行代理業者" en "make it a holiday of the office"] «銀行法施行令».«第十六条の七の営業所等の休日の事実».«第十六条の七_営業所等の休日とする日»
attribute [provision "16_7/3", term "その旨を当該営業所等の店頭に掲示" actor "特定銀行代理業者" en "post a notice to that effect at the office"] «銀行法施行令».«第十六条の七の営業所等の休日の事実».«第十六条の七_休日とする旨を店頭に掲示している»
attribute [provision "16_7/3", term "その事業の規模が著しく小さい場合その他の内閣府令で定める場合" en "cases specified by Cabinet Office Order such as where the scale of its business is remarkably small"] «銀行法施行令».«第十六条の七の営業所等の休日の事実».«第十六条の七_事業の規模が著しく小さい場合その他の内閣府令で定める場合に該当する»
attribute [provision "16_7/3", term "電気通信回線に接続して行う自動公衆送信により公衆の閲覧に供し" actor "特定銀行代理業者" en "make it available for public inspection by automatic public transmission connected to a telecommunications line"] «銀行法施行令».«第十六条の七の営業所等の休日の事実».«第十六条の七_休日とする旨を自動公衆送信により公衆の閲覧に供している»
attribute [provision "16_7/3", term "内閣府令で定めるところにより" en "in the manner specified by Cabinet Office Order"] «銀行法施行令».«第十六条の七の営業所等の休日の事実».«第十六条の七_自動公衆送信による閲覧が内閣府令で定めるところによる»

/-- 第二項: その者が特定銀行代理業者（法第五十二条の四十六第一項）であり、当該営業所等がその者の営業所又は事務所で
ある。 -/
@[provision "16_7/2", term "特定銀行代理業者（法第五十二条の四十六第一項に規定する特定銀行代理業者をいう。以下この条において同じ。）は、次の各号に掲げる営業所又は事務所（以下この条において「営業所等」という" en "an office or place of business (\"office\") of a specified bank agent (as defined in Article 52-46(1) of the Act)"]
def «第十六条の七_特定銀行代理業者の営業所等» (w : «第十六条の七の営業所等の休日の事実»)
    («特定銀行代理業者» : Ref «民法».«人») («営業所等» : Ref «商法».«営業所») : Prop :=
  «銀行法».«特定銀行代理業者» w.«to第五十二条の四十六の事実» «特定銀行代理業者» ∧
    «営業所等» ∈ w.«置く営業所» «特定銀行代理業者»

instance (w : «第十六条の七の営業所等の休日の事実») (p : Ref «民法».«人») (o : Ref «商法».«営業所») :
    Decidable («第十六条の七_特定銀行代理業者の営業所等» w p o) := by
  unfold «第十六条の七_特定銀行代理業者の営業所等»; infer_instance

/-! ## 権限 -/

/-- 第二項第二号イ: 金融庁長官が営業所等の休日とする日を承認する権限（施行規則第三十四条の五十四の二・第十七条の四が参照する。）。 -/
@[provision "16_7/2/2/1", term "金融庁長官が承認" actor "金融庁長官"
    en "approval by the Commissioner of the Financial Services Agency (of a holiday of the office)"]
def «第十六条の七第二項第二号イの承認の権限» : Ref «権限» :=
  named% "銀行法施行令第十六条の七第二項第二号イの承認"

/-- 第二項第二号ロ: 金融庁長官が営業所等の休日の届出を受理する権限（施行規則第三十四条の五十四の二・第十七条の四が参照する。）。 -/
@[provision "16_7/2/2/2", term "金融庁長官に届出" actor "特定銀行代理業者"
    en "notification to the Commissioner of the Financial Services Agency (receipt of the notification of a holiday of the office)"]
def «第十六条の七第二項第二号ロの届出の受理の権限» : Ref «権限» :=
  named% "銀行法施行令第十六条の七第二項第二号ロの届出の受理"

/-! ## 第二項 -/

/-- 第二項第一号: 特定銀行代理業者の特定銀行代理行為（法第五十二条の四十六第一項）を行わない営業所等（特定銀行
代理行為を行う営業所等の当該特定銀行代理行為を行う施設以外の施設を含む。）。 -/
@[provision "16_7/2/1", term "特定銀行代理業者の特定銀行代理行為（法第五十二条の四十六第一項に規定する特定銀行代理行為をいう。以下この号において同じ。）を行わない営業所等（特定銀行代理行為を行う営業所等の当該特定銀行代理行為を行う施設以外の施設を含む。）" en "an office of a specified bank agent where it does not conduct specified bank agency acts (including facilities of an office conducting them other than the facility where they are conducted)"]
def «第十六条の七第二項第一号_特定銀行代理行為を行わない営業所等» (w : «第十六条の七の営業所等の休日の事実»)
    («特定銀行代理業者» : Ref «民法».«人») («営業所等» : Ref «商法».«営業所») : Prop :=
  «第十六条の七_特定銀行代理業者の営業所等» w «特定銀行代理業者» «営業所等» ∧
    ¬ (∃ a ∈ w.«第十六条の七_営業所等で行う銀行代理行為» «営業所等»,
      «特定銀行代理行為» w.«to第五十二条の四十六の事実» a)

instance (w : «第十六条の七の営業所等の休日の事実») (p : Ref «民法».«人») (o : Ref «商法».«営業所») :
    Decidable («第十六条の七第二項第一号_特定銀行代理行為を行わない営業所等» w p o) := by
  unfold «第十六条の七第二項第一号_特定銀行代理行為を行わない営業所等»; infer_instance

/-- 第二項第一号: 前項に定める日以外の日。 -/
@[provision "16_7/2/1", term "前項に定める日以外の日" en "days other than those specified in the preceding paragraph"]
def «第十六条の七第二項第一号_定める日» (h : «民法».«国民の祝日に関する法律の休日の一覧»)
    (w : «第十六条の七の営業所等の休日の事実») («特定銀行代理業者» : Ref «民法».«人»)
    («営業所等» : Ref «商法».«営業所») (d : Date) : Prop :=
  «第十六条の七第二項第一号_特定銀行代理行為を行わない営業所等» w «特定銀行代理業者» «営業所等» ∧
    ¬ «第十六条の七第一項_政令で定める日» h.«国民の祝日に関する法律により休日とされる日» d

instance (h : «民法».«国民の祝日に関する法律の休日の一覧») (w : «第十六条の七の営業所等の休日の事実»)
    (p : Ref «民法».«人») (o : Ref «商法».«営業所») (d : Date) :
    Decidable («第十六条の七第二項第一号_定める日» h w p o d) := by
  unfold «第十六条の七第二項第一号_定める日»; infer_instance

/-- 第二項第二号: 前号に掲げる営業所等以外の特定銀行代理業者の営業所等。 -/
@[provision "16_7/2/2", term "前号に掲げる営業所等以外の特定銀行代理業者の営業所等" en "offices of a specified bank agent other than those in the preceding item"]
def «第十六条の七第二項第二号_営業所等» (w : «第十六条の七の営業所等の休日の事実»)
    («特定銀行代理業者» : Ref «民法».«人») («営業所等» : Ref «商法».«営業所») : Prop :=
  «第十六条の七_特定銀行代理業者の営業所等» w «特定銀行代理業者» «営業所等» ∧
    ¬ «第十六条の七第二項第一号_特定銀行代理行為を行わない営業所等» w «特定銀行代理業者» «営業所等»

instance (w : «第十六条の七の営業所等の休日の事実») (p : Ref «民法».«人») (o : Ref «商法».«営業所») :
    Decidable («第十六条の七第二項第二号_営業所等» w p o) := by
  unfold «第十六条の七第二項第二号_営業所等»; infer_instance

/-- 第二項第二号イ: 主たる営業所等その他の内閣府令で定める営業所等（委任事項）。 -/
@[provision "16_7/2/2/1", term "主たる営業所等その他の内閣府令で定める営業所等"
    en "principal business office or other offices specified by Cabinet Office Order" status "delegated"]
def «第十六条の七第二項第二号イ_内閣府令で定める営業所等» (w : «第十六条の七の営業所等の休日の事実»)
    («特定銀行代理業者» : Ref «民法».«人») («営業所等» : Ref «商法».«営業所») : Prop :=
  w.«第十六条の七_主たる営業所等その他の内閣府令で定める営業所等である» «特定銀行代理業者» «営業所等» = true

instance (w : «第十六条の七の営業所等の休日の事実») (p : Ref «民法».«人») (o : Ref «商法».«営業所») :
    Decidable («第十六条の七第二項第二号イ_内閣府令で定める営業所等» w p o) := by
  unfold «第十六条の七第二項第二号イ_内閣府令で定める営業所等»; infer_instance

/-- 第二項第二号イ: 当該営業所等（主たる営業所等その他の内閣府令で定める営業所等に限る。）につき、当該営業所等の
休日としても当該特定銀行代理業者の業務の健全かつ適切な運営を妨げるおそれがないものとして金融庁長官が承認した日。 -/
@[provision "16_7/2/2/1", term "当該営業所等（主たる営業所等その他の内閣府令で定める営業所等に限る。イにおいて同じ。）につき、当該営業所等の休日としても当該特定銀行代理業者の業務の健全かつ適切な運営を妨げるおそれがないものとして金融庁長官が承認した日" en "for the office (limited to its principal office or other offices specified by Cabinet Office Order), a day approved by the Commissioner of the Financial Services Agency as not likely to hinder the sound and appropriate management of the specified bank agent's business even if made a holiday of the office"]
def «第十六条の七第二項第二号イ_承認した日» (w : «第十六条の七の営業所等の休日の事実»)
    («特定銀行代理業者» : Ref «民法».«人») («営業所等» : Ref «商法».«営業所») (d : Date) : Prop :=
  «第十六条の七第二項第二号_営業所等» w «特定銀行代理業者» «営業所等» ∧
    «第十六条の七第二項第二号イ_内閣府令で定める営業所等» w «特定銀行代理業者» «営業所等» ∧
    d ∈ w.«第十六条の七_金融庁長官が営業所等の休日として承認した日» «営業所等»

instance (w : «第十六条の七の営業所等の休日の事実») (p : Ref «民法».«人») (o : Ref «商法».«営業所»)
    (d : Date) : Decidable («第十六条の七第二項第二号イ_承認した日» w p o d) := by
  unfold «第十六条の七第二項第二号イ_承認した日»; infer_instance

/-- 第二項第二号ロ: 当該特定銀行代理業者が当該営業所等（イに規定する営業所等を除く。）の休日として金融庁長官に
届出をした日。 -/
@[provision "16_7/2/2/2", term "当該特定銀行代理業者が当該営業所等（イに規定する営業所等を除く。）の休日として金融庁長官に届出をした日" en "a day the specified bank agent notified to the Commissioner of the Financial Services Agency as a holiday of the office (excluding offices in (a))"]
def «第十六条の七第二項第二号ロ_届出をした日» (w : «第十六条の七の営業所等の休日の事実»)
    («特定銀行代理業者» : Ref «民法».«人») («営業所等» : Ref «商法».«営業所») (d : Date) : Prop :=
  «第十六条の七第二項第二号_営業所等» w «特定銀行代理業者» «営業所等» ∧
    ¬ «第十六条の七第二項第二号イ_内閣府令で定める営業所等» w «特定銀行代理業者» «営業所等» ∧
    d ∈ w.«第十六条の七_営業所等の休日として金融庁長官に届出をした日» «営業所等»

instance (w : «第十六条の七の営業所等の休日の事実») (p : Ref «民法».«人») (o : Ref «商法».«営業所»)
    (d : Date) : Decidable («第十六条の七第二項第二号ロ_届出をした日» w p o d) := by
  unfold «第十六条の七第二項第二号ロ_届出をした日»; infer_instance

/-- 第二項第二号: 次に掲げる日（イ又はロ）。 -/
@[provision "16_7/2/2", term "次に掲げる日" en "the following days"]
def «第十六条の七第二項第二号_定める日» (w : «第十六条の七の営業所等の休日の事実»)
    («特定銀行代理業者» : Ref «民法».«人») («営業所等» : Ref «商法».«営業所») (d : Date) : Prop :=
  «第十六条の七第二項第二号イ_承認した日» w «特定銀行代理業者» «営業所等» d ∨
    «第十六条の七第二項第二号ロ_届出をした日» w «特定銀行代理業者» «営業所等» d

instance (w : «第十六条の七の営業所等の休日の事実») (p : Ref «民法».«人») (o : Ref «商法».«営業所»)
    (d : Date) : Decidable («第十六条の七第二項第二号_定める日» w p o d) := by
  unfold «第十六条の七第二項第二号_定める日»; infer_instance

/-- 第二項: 前項に定める日のほか、特定銀行代理業者は、営業所等の区分に応じ、当該各号に定める日を当該営業所等の
休日とすることができる。 -/
@[provision "16_7/2", term "当該各号に定める日" en "the days specified in the respective items"]
def «第十六条の七第二項_営業所等の休日とすることができる日» (h : «民法».«国民の祝日に関する法律の休日の一覧»)
    (w : «第十六条の七の営業所等の休日の事実») («特定銀行代理業者» : Ref «民法».«人»)
    («営業所等» : Ref «商法».«営業所») (d : Date) : Prop :=
  «第十六条の七第二項第一号_定める日» h w «特定銀行代理業者» «営業所等» d ∨
    «第十六条の七第二項第二号_定める日» w «特定銀行代理業者» «営業所等» d

instance (h : «民法».«国民の祝日に関する法律の休日の一覧») (w : «第十六条の七の営業所等の休日の事実»)
    (p : Ref «民法».«人») (o : Ref «商法».«営業所») (d : Date) :
    Decidable («第十六条の七第二項_営業所等の休日とすることができる日» h w p o d) := by
  unfold «第十六条の七第二項_営業所等の休日とすることができる日»; infer_instance

/-- 法第五十二条の四十六第一項・第一項・第二項: 特定銀行代理業者の営業所等であるときは、その休日とする日が、
いずれも日曜日、第一項に定める日又は第二項各号に定める日である。 -/
@[provision "16_7/2", term "前項に定める日のほか、特定銀行代理業者（法第五十二条の四十六第一項に規定する特定銀行代理業者をいう。以下この条において同じ。）は、次の各号に掲げる営業所又は事務所（以下この条において「営業所等」という。）の区分に応じ、当該各号に定める日を当該営業所等の休日とすることができる" en "in addition to the days specified in the preceding paragraph, a specified bank agent may make the days specified in the respective items holidays of its offices, according to the category of office listed in the items"]
def «第十六条の七_営業所等の休日が定める日に限られている» (h : «民法».«国民の祝日に関する法律の休日の一覧»)
    (w : «第十六条の七の営業所等の休日の事実») («特定銀行代理業者» : Ref «民法».«人»)
    («営業所等» : Ref «商法».«営業所») : Prop :=
  «第十六条の七_特定銀行代理業者の営業所等» w «特定銀行代理業者» «営業所等» →
    ∀ d ∈ w.«第十六条の七_営業所等の休日とする日» «営業所等»,
      d.weekday = 0 ∨ «第十六条の七第一項_政令で定める日» h.«国民の祝日に関する法律により休日とされる日» d ∨
        «第十六条の七第二項_営業所等の休日とすることができる日» h w «特定銀行代理業者» «営業所等» d

instance (h : «民法».«国民の祝日に関する法律の休日の一覧») (w : «第十六条の七の営業所等の休日の事実»)
    (p : Ref «民法».«人») (o : Ref «商法».«営業所») :
    Decidable («第十六条の七_営業所等の休日が定める日に限られている» h w p o) := by
  unfold «第十六条の七_営業所等の休日が定める日に限られている»; infer_instance

/-! ## 第三項 -/

/-- 第三項: 特定銀行代理業者が前項第二号に定める日をその営業所等の休日とするとき。 -/
@[provision "16_7/3", term "前項第二号に定める日をその営業所等の休日とするときは" en "when it makes a day specified in item (ii) of the preceding paragraph a holiday of its office"]
def «第十六条の七第三項_第二項第二号の日を休日とする» (w : «第十六条の七の営業所等の休日の事実»)
    («特定銀行代理業者» : Ref «民法».«人») («営業所等» : Ref «商法».«営業所») : Prop :=
  ∃ d ∈ w.«第十六条の七_営業所等の休日とする日» «営業所等»,
    «第十六条の七第二項第二号_定める日» w «特定銀行代理業者» «営業所等» d

instance (w : «第十六条の七の営業所等の休日の事実») (p : Ref «民法».«人») (o : Ref «商法».«営業所») :
    Decidable («第十六条の七第三項_第二項第二号の日を休日とする» w p o) := by
  unfold «第十六条の七第三項_第二項第二号の日を休日とする»; infer_instance

/-- 第三項: 特定銀行代理業者は、前項第二号に定める日をその営業所等の休日とするときは、その旨を当該営業所等の
店頭に掲示しなければならない（期限の定めがない。特定銀行代理業者が負い、特定の者に対して負うものではない。）。 -/
@[provision "16_7/3", term "特定銀行代理業者は、前項第二号に定める日をその営業所等の休日とするときは、" "その旨を当該営業所等の店頭に掲示する" "なければならない" en "when a specified bank agent makes a day specified in item (ii) of the preceding paragraph a holiday of its office, it shall post a notice to that effect at the office"]
def «第十六条の七第三項_店頭掲示義務» (w : «第十六条の七の営業所等の休日の事実»)
    («特定銀行代理業者» : Ref «民法».«人») («営業所等» : Ref «商法».«営業所») :
    Option (Duty «民法».«人» «国家行政組織法».«行政機関») :=
  if «第十六条の七第三項_第二項第二号の日を休日とする» w «特定銀行代理業者» «営業所等» then
    some { obligor := .person «特定銀行代理業者», owedTo := .none, deadline := .continuing }
  else none

/-- 第三項: その事業の規模が著しく小さい場合その他の内閣府令で定める場合（委任事項）。 -/
@[provision "16_7/3", term "その事業の規模が著しく小さい場合その他の内閣府令で定める場合"
    en "cases specified by Cabinet Office Order such as where the scale of its business is remarkably small (holidays of specified bank agents)"
    status "delegated"]
def «第十六条の七第三項_内閣府令で定める場合» (w : «第十六条の七の営業所等の休日の事実»)
    («特定銀行代理業者» : Ref «民法».«人») : Prop :=
  w.«第十六条の七_事業の規模が著しく小さい場合その他の内閣府令で定める場合に該当する» «特定銀行代理業者» = true

instance (w : «第十六条の七の営業所等の休日の事実») (p : Ref «民法».«人») :
    Decidable («第十六条の七第三項_内閣府令で定める場合» w p) := by
  unfold «第十六条の七第三項_内閣府令で定める場合»; infer_instance

/-- 第三項: 特定銀行代理業者は、前項第二号に定める日をその営業所等の休日とするときは、その事業の規模が著しく小さい
場合その他の内閣府令で定める場合を除き、内閣府令で定めるところにより、その旨を電気通信回線に接続して行う自動公衆
送信により公衆の閲覧に供しなければならない（期限の定めがない。特定銀行代理業者が負い、特定の者に対して負うもの
ではない。）。 -/
@[provision "16_7/3", term "特定銀行代理業者は、前項第二号に定める日をその営業所等の休日とするときは、" "その事業の規模が著しく小さい場合その他の内閣府令で定める場合を除き、内閣府令で定めるところにより、電気通信回線に接続して行う自動公衆送信により公衆の閲覧に供しなければならない" en "when a specified bank agent makes such a day a holiday of its office, it shall, except in cases specified by Cabinet Office Order such as where the scale of its business is remarkably small, make it available for public inspection by automatic public transmission in the manner specified by Cabinet Office Order"]
def «第十六条の七第三項_公衆の閲覧に供する義務» (w : «第十六条の七の営業所等の休日の事実»)
    («特定銀行代理業者» : Ref «民法».«人») («営業所等» : Ref «商法».«営業所») :
    Option (Duty «民法».«人» «国家行政組織法».«行政機関») :=
  if «第十六条の七第三項_第二項第二号の日を休日とする» w «特定銀行代理業者» «営業所等» ∧
      ¬ «第十六条の七第三項_内閣府令で定める場合» w «特定銀行代理業者» then
    some { obligor := .person «特定銀行代理業者», owedTo := .none, deadline := .continuing }
  else none

/-- 第三項: 自動公衆送信による公衆の閲覧が内閣府令で定めるところによる（委任事項）。 -/
@[provision "16_7/3", term "内閣府令で定めるところにより" en "in the manner specified by Cabinet Office Order" status "delegated"]
def «第十六条の七第三項_内閣府令で定めるところによる閲覧» (w : «第十六条の七の営業所等の休日の事実»)
    («営業所等» : Ref «商法».«営業所») : Prop :=
  w.«第十六条の七_自動公衆送信による閲覧が内閣府令で定めるところによる» «営業所等» = true

instance (w : «第十六条の七の営業所等の休日の事実») (o : Ref «商法».«営業所») :
    Decidable («第十六条の七第三項_内閣府令で定めるところによる閲覧» w o) := by
  unfold «第十六条の七第三項_内閣府令で定めるところによる閲覧»; infer_instance

end «銀行法施行令»
