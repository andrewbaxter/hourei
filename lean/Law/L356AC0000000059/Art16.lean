import Horei
import Law.L132AC0000000048.Offices
import Law.L356AC0000000059.Art2
import Law.L356AC0000000059.Art57
import Law.L356AC0000000059.Art59

/-! # 銀行法 第十六条（臨時休業等）

銀行が天災その他のやむを得ない理由により営業所において臨時に業務の全部又は一部を休止し、又は再開する
ときの届出・公告・店頭掲示（第一項）、電子公告を除く新聞掲載の公告方法を定める銀行の自動公衆送信による
閲覧（第二項）及びその免除（第三項・第四項）を符号化する。

読み方（関係による符号化。`Horei.Relation`）:

* 一の営業所における一の休止又は再開は実体（`«第十六条の休止又は再開»`）であり、休止し又は再開する営業所、
  休止又は再開の別、業務の範囲、理由、届出・公告・掲示・閲覧の事実はその休止又は再開の事実として問う。規定は、
  状況と銀行（`Ref «民法».«人»`）と休止又は再開を受け取る。営業所は商法の実体 `«商法».«営業所»` であり、
  「その営業所」は当該銀行の `«置く営業所»` の一である。銀行であるかは第二条の `«銀行»` で、定款の公告方法は
  第五十七条の `«定款で定めた公告方法»`（当該銀行の事実）で、第五十七条第一号の方法を定めているかは同条の
  構成子 `.«時事に関する事項を掲載する日刊新聞紙に掲載する方法»` で判断する（旧符号化では、銀行と公告方法を第五十七条の
  記録に入れていた。）。
* 無人の営業所であるかは営業所の事実（`«第十六条_無人の営業所である»`）とする。第五十二条の六十も同じ事実を
  その条の名で置いており、共通の事実とすべきものである。
* 「天災その他のやむを得ない理由」は評価を要する概念（`status "open"`）。再開の場合は、再開する業務の休止が
  当該理由による臨時のものであつたかを問う。
* 第一項の「内閣府令で定める場合」、第三項・第四項の「その他の内閣府令で定める場合」、第一項の掲示及び
  第二項の閲覧の「内閣府令で定めるところにより」はいずれも委任事項（`status "delegated"`。銀行法施行規則）
  の入力とする。第三項・第四項の無人の営業所の場合は法律が定めるので計算する（第三項は休止する
  場合、第四項は業務の一部を休止する場合に限る。）。
* 義務は `Option (Duty …)` で、義務を負う銀行と、届出の相手方である行政機関（第五十九条により、届出を受ける
  権限を行う行政機関）を示す。公告・掲示・閲覧は特定の者に対して負うものではない。第一項の義務は「直ちに」
  （`.immediately`）とし、直ちにしたかは入力とする。第二項の義務には時期の定めがないので `.continuing` とする。
* 第三項は前項の閲覧に供する措置を免除するもので、免除は前項の `«第十六条第二項の閲覧義務»` が本項の
  `«第十六条第三項_公告及び閲覧を要しない»` を呼ぶことで適用している（本項から前項の定義を呼ぶと循環する。）。 -/

-- lint: allow reference 16/3 第三項は前項の閲覧に供する措置を免除するもので、免除は前項の «第十六条第二項の閲覧義務» が本項の «第十六条第三項_公告及び閲覧を要しない» を呼ぶことで適用している（本項から前項の定義を呼ぶと循環する。）。

open Horei

namespace «銀行法»

instrument "356AC0000000059" "356AC0000000059_20260812_508AC0000000064" "法律" "銀行法"

/-! ## 事実 -/

/-- 第一項: 銀行の一の営業所における、臨時の業務の休止又はその再開の一。 -/
@[provision "16/1", term "休止" "再開" en "a suspension or resumption (one event)", entity]
structure «第十六条の休止又は再開» where
  deriving Repr, DecidableEq

/-- 第一項: 営業所における臨時の業務の休止又はその再開の別。 -/
@[provision "16/1", term "休止する" "再開する" en "whether suspending or resuming"]
inductive «第十六条_休止又は再開» where
  /-- 臨時にその業務の全部又は一部を休止する（第一項前段）。 -/
  | «臨時の休止»
  /-- 臨時にその業務の全部又は一部を休止した営業所においてその業務の全部又は一部を再開する（第一項後段）。 -/
  | «臨時に休止した業務の再開»
  deriving Repr, DecidableEq
attribute [provision "16/1", term "臨時にその業務の全部又は一部を休止する" en "temporarily suspend all or part of its business"] «銀行法».«第十六条_休止又は再開».«臨時の休止»
attribute [provision "16/1", term "臨時にその業務の全部又は一部を休止した営業所においてその業務の全部又は一部を再開する" en "resume all or part of the business at an office where it temporarily suspended all or part of its business"] «銀行法».«第十六条_休止又は再開».«臨時に休止した業務の再開»

/-- 第一項・第四項: 休止し、又は再開する業務の範囲。 -/
@[provision "16/1", term "全部" "一部" en "all or part"]
inductive «第十六条_業務の範囲» where
  /-- 業務の全部。 -/
  | «全部»
  /-- 業務の一部。 -/
  | «一部»
  deriving Repr, DecidableEq
attribute [provision "16/1", term "全部" en "all"] «銀行法».«第十六条_業務の範囲».«全部»
attribute [provision "16/1", term "一部" en "part"] «銀行法».«第十六条_業務の範囲».«一部»

/-- 第十六条: 銀行であるか、その営業所と定款の公告方法（第二条・第五十七条の事実）、権限の委任（第五十九条）と、
営業所における臨時の休止又は再開に関する事実。 -/
@[provision "16", situation]
structure «第十六条の臨時休業等の事実» extends «第五十七条の事実», «商法».«営業所の事実», «権限の委任の事実» where
  /-- 第三項・第四項: その営業所が無人の営業所であるか。 -/
  «第十六条_無人の営業所である» : Ref «商法».«営業所» → Bool
  /-- 休止し、又は再開する営業所。 -/
  «第十六条_休止又は再開をする営業所» : Ref «第十六条の休止又は再開» → Ref «商法».«営業所»
  /-- 休止又は再開の別。 -/
  «第十六条_休止又は再開の別» : Ref «第十六条の休止又は再開» → «第十六条_休止又は再開»
  /-- 休止し、又は再開する業務の範囲。 -/
  «第十六条_業務の範囲» : Ref «第十六条の休止又は再開» → «第十六条_業務の範囲»
  /-- 休止（再開の場合は、再開する業務の休止）が天災その他のやむを得ない理由によるか（評価を要する。）。 -/
  «第十六条_天災その他のやむを得ない理由による» : Ref «第十六条の休止又は再開» → Bool
  /-- 第一項: 内閣府令で定める場合に当たるか（委任事項）。 -/
  «第十六条第一項_内閣府令で定める場合に当たる» : Ref «第十六条の休止又は再開» → Bool
  /-- 第三項: その他の内閣府令で定める場合に当たるか（委任事項）。 -/
  «第十六条第三項_その他の内閣府令で定める場合に当たる» : Ref «第十六条の休止又は再開» → Bool
  /-- 第四項: その他の内閣府令で定める場合に当たるか（委任事項）。 -/
  «第十六条第四項_その他の内閣府令で定める場合に当たる» : Ref «第十六条の休止又は再開» → Bool
  /-- 第一項: 内閣総理大臣に届け出た日。届け出ていなければ none。 -/
  «第十六条_届出の日» : Ref «第十六条の休止又は再開» → Option Date
  /-- 第一項: 届出に理由を付したか。 -/
  «第十六条_届出に理由を付した» : Ref «第十六条の休止又は再開» → Bool
  /-- 第一項: 公告した日。公告していなければ none。 -/
  «第十六条_公告の日» : Ref «第十六条の休止又は再開» → Option Date
  /-- 第一項: 当該営業所の店頭に掲示した日。掲示していなければ none。 -/
  «第十六条_店頭に掲示した日» : Ref «第十六条の休止又は再開» → Option Date
  /-- 第一項: 休止又は再開に対して、その日にした届出、公告又は掲示が直ちにしたものであるか（評価を要する。
  届出、公告及び掲示に共通の「直ちに」。）。 -/
  «第十六条_直ちに» : Ref «第十六条の休止又は再開» → Date → Bool
  /-- 第一項: 掲示が内閣府令で定めるところによるものか（委任事項）。 -/
  «第十六条_掲示が内閣府令で定めるところによる» : Ref «第十六条の休止又は再開» → Bool
  /-- 第二項: 掲示の内容を自動公衆送信により公衆の閲覧に供したか。 -/
  «第十六条_掲示の内容を自動公衆送信により閲覧に供した» : Ref «第十六条の休止又は再開» → Bool
  /-- 第二項: 閲覧に供する措置が内閣府令で定めるところによるものか（委任事項）。 -/
  «第十六条_閲覧が内閣府令で定めるところによる» : Ref «第十六条の休止又は再開» → Bool
attribute [provision "16/3", term "無人の営業所" en "unstaffed office"] «銀行法».«第十六条の臨時休業等の事実».«第十六条_無人の営業所である»
attribute [provision "16/1", term "その営業所" en "office where the business is suspended or resumed"] «銀行法».«第十六条の臨時休業等の事実».«第十六条_休止又は再開をする営業所»
attribute [provision "16/1", term "休止する" "再開する" en "whether suspending or resuming"] «銀行法».«第十六条の臨時休業等の事実».«第十六条_休止又は再開の別»
attribute [provision "16/1", term "業務の全部又は一部" en "all or part of the business (suspended or resumed)"] «銀行法».«第十六条の臨時休業等の事実».«第十六条_業務の範囲»
attribute [provision "16/1", term "天災その他のやむを得ない理由により" en "due to a natural disaster or other unavoidable reason"] «銀行法».«第十六条の臨時休業等の事実».«第十六条_天災その他のやむを得ない理由による»
attribute [provision "16/1", term "内閣府令で定める場合" en "cases specified by Cabinet Office Order"] «銀行法».«第十六条の臨時休業等の事実».«第十六条第一項_内閣府令で定める場合に当たる»
attribute [provision "16/3", term "その他の内閣府令で定める場合" en "other cases specified by Cabinet Office Order"] «銀行法».«第十六条の臨時休業等の事実».«第十六条第三項_その他の内閣府令で定める場合に当たる»
attribute [provision "16/4", term "その他の内閣府令で定める場合" en "other cases specified by Cabinet Office Order"] «銀行法».«第十六条の臨時休業等の事実».«第十六条第四項_その他の内閣府令で定める場合に当たる»
attribute [provision "16/1", term "内閣総理大臣に届け出" en "notify the Prime Minister (date)"] «銀行法».«第十六条の臨時休業等の事実».«第十六条_届出の日»
attribute [provision "16/1", term "理由を付して" en "stating the reasons"] «銀行法».«第十六条の臨時休業等の事実».«第十六条_届出に理由を付した»
attribute [provision "16/1", term "公告し" en "give public notice (date)"] «銀行法».«第十六条の臨時休業等の事実».«第十六条_公告の日»
attribute [provision "16/1", term "当該営業所の店頭に掲示し" en "post at the office (date)"] «銀行法».«第十六条の臨時休業等の事実».«第十六条_店頭に掲示した日»
attribute [provision "16/1", term "直ちに" en "immediately (the notification, public notice and posting)"] «銀行法».«第十六条の臨時休業等の事実».«第十六条_直ちに»
attribute [provision "16/1", term "内閣府令で定めるところにより" en "as specified by Cabinet Office Order (the posting)"] «銀行法».«第十六条の臨時休業等の事実».«第十六条_掲示が内閣府令で定めるところによる»
attribute [provision "16/2", term "同項の規定による掲示の内容を電気通信回線に接続して行う自動公衆送信（公衆によつて直接受信されることを目的として公衆からの求めに応じ自動的に送信を行うことをいい、放送又は有線放送に該当するものを除く。以下同じ。）により公衆の閲覧に供し" en "make the content of the posting available for public inspection by automatic public transmission"] «銀行法».«第十六条の臨時休業等の事実».«第十六条_掲示の内容を自動公衆送信により閲覧に供した»
attribute [provision "16/2", term "内閣府令で定めるところにより" en "as specified by Cabinet Office Order (the inspection)"] «銀行法».«第十六条の臨時休業等の事実».«第十六条_閲覧が内閣府令で定めるところによる»

/-! ## 権限 -/

/-- 第一項: 臨時休業等の届出を受ける権限。 -/
@[provision "16/1", term "内閣総理大臣に届け出る" actor "内閣総理大臣"
    en "notify the Prime Minister (authority to receive the notification of temporary closure etc.)"]
def «第十六条第一項の届出の受理の権限» : Ref «権限» := named% "銀行法第十六条第一項の届出の受理"

/-! ## 第一項 -/

/-- 第一項: 天災その他のやむを得ない理由（評価を要する概念）。 -/
@[provision "16/1", term "天災その他のやむを得ない理由"
    en "natural disaster or other unavoidable reason" status "open"]
def «第十六条_天災その他のやむを得ない理由» (w : «第十六条の臨時休業等の事実») (t : Ref «第十六条の休止又は再開») :
    Prop :=
  w.«第十六条_天災その他のやむを得ない理由による» t = true

instance (w : «第十六条の臨時休業等の事実») (t : Ref «第十六条の休止又は再開») :
    Decidable («第十六条_天災その他のやむを得ない理由» w t) := by
  unfold «第十六条_天災その他のやむを得ない理由»; infer_instance

/-- 第一項: 内閣府令で定める場合（委任事項。銀行法施行規則で定める。）。 -/
@[provision "16/1", term "内閣府令で定める場合" en "cases specified by Cabinet Office Order (exempt from the duties on temporary closure)" status "delegated"]
def «第十六条第一項の内閣府令で定める場合» (w : «第十六条の臨時休業等の事実») (t : Ref «第十六条の休止又は再開») :
    Prop :=
  w.«第十六条第一項_内閣府令で定める場合に当たる» t = true

instance (w : «第十六条の臨時休業等の事実») (t : Ref «第十六条の休止又は再開») :
    Decidable («第十六条第一項の内閣府令で定める場合» w t) := by
  unfold «第十六条第一項の内閣府令で定める場合»; infer_instance

/-- 第一項前段: 銀行が、内閣府令で定める場合を除き、天災その他のやむを得ない理由によりその営業所（当該銀行の
営業所）において臨時にその業務の全部又は一部を休止するとき。 -/
@[provision "16/1", term "銀行は、内閣府令で定める場合を除き、天災その他のやむを得ない理由によりその営業所において臨時にその業務の全部又は一部を休止するとき"
    en "where a bank, except in cases specified by Cabinet Office Order, temporarily suspends all or part of its business at its office due to a natural disaster or other unavoidable reason"]
def «第十六条第一項前段の場合» (w : «第十六条の臨時休業等の事実») («銀行» : Ref «民法».«人»)
    (t : Ref «第十六条の休止又は再開») : Prop :=
  «銀行法».«銀行» w.«to銀行の事実» «銀行» ∧
  w.«第十六条_休止又は再開をする営業所» t ∈ w.«置く営業所» «銀行» ∧
  unless'
    (w.«第十六条_休止又は再開の別» t = .«臨時の休止» ∧ «第十六条_天災その他のやむを得ない理由» w t)
    («第十六条第一項の内閣府令で定める場合» w t)

instance (w : «第十六条の臨時休業等の事実») (b : Ref «民法».«人») (t : Ref «第十六条の休止又は再開») :
    Decidable («第十六条第一項前段の場合» w b t) := by
  unfold «第十六条第一項前段の場合»; infer_instance

/-- 第一項後段: 銀行が臨時にその業務の全部又は一部を休止した営業所（当該銀行の営業所）においてその業務の全部
又は一部を再開するときも、前段と同様とする（休止が天災その他のやむを得ない理由による臨時のものであり、内閣府令
で定める場合でないとき。）。 -/
@[provision "16/1", term "銀行が臨時にその業務の全部又は一部を休止した営業所においてその業務の全部又は一部を再開するときも、同様とする"
    en "the same applies where a bank resumes all or part of its business at an office where it temporarily suspended all or part of its business"]
def «第十六条第一項後段の場合» (w : «第十六条の臨時休業等の事実») («銀行» : Ref «民法».«人»)
    (t : Ref «第十六条の休止又は再開») : Prop :=
  «銀行法».«銀行» w.«to銀行の事実» «銀行» ∧
  w.«第十六条_休止又は再開をする営業所» t ∈ w.«置く営業所» «銀行» ∧
  unless'
    (w.«第十六条_休止又は再開の別» t = .«臨時に休止した業務の再開» ∧ «第十六条_天災その他のやむを得ない理由» w t)
    («第十六条第一項の内閣府令で定める場合» w t)

instance (w : «第十六条の臨時休業等の事実») (b : Ref «民法».«人») (t : Ref «第十六条の休止又は再開») :
    Decidable («第十六条第一項後段の場合» w b t) := by
  unfold «第十六条第一項後段の場合»; infer_instance

/-! ## 第三項・第四項 免除 -/

/-- 第三項: その他の内閣府令で定める場合（委任事項）。 -/
@[provision "16/3", term "その他の内閣府令で定める場合" en "other cases specified by Cabinet Office Order (exempt from public notice and inspection)" status "delegated"]
def «第十六条第三項の内閣府令で定める場合» (w : «第十六条の臨時休業等の事実») (t : Ref «第十六条の休止又は再開») :
    Prop :=
  w.«第十六条第三項_その他の内閣府令で定める場合に当たる» t = true

instance (w : «第十六条の臨時休業等の事実») (t : Ref «第十六条の休止又は再開») :
    Decidable («第十六条第三項の内閣府令で定める場合» w t) := by
  unfold «第十六条第三項の内閣府令で定める場合»; infer_instance

/-- 第三項: 銀行の無人の営業所において臨時にその業務の全部又は一部を休止する場合その他の内閣府令で定める
場合（第一項の公告及び前項の閲覧に供する措置は、することを要しない。）。 -/
@[provision "16/3", term "前二項の規定にかかわらず、銀行の無人の営業所において臨時にその業務の全部又は一部を休止する場合その他の内閣府令で定める場合については、第一項の規定による公告及び前項の規定による閲覧に供する措置は、することを要しない"
    en "notwithstanding the preceding two paragraphs, where a bank temporarily suspends all or part of its business at an unstaffed office or in other cases specified by Cabinet Office Order, the public notice under paragraph (1) and the measure for public inspection under the preceding paragraph are not required"]
def «第十六条第三項_公告及び閲覧を要しない» (w : «第十六条の臨時休業等の事実») (t : Ref «第十六条の休止又は再開») :
    Prop :=
  (w.«第十六条_無人の営業所である» (w.«第十六条_休止又は再開をする営業所» t) = true ∧
      w.«第十六条_休止又は再開の別» t = .«臨時の休止») ∨
  «第十六条第三項の内閣府令で定める場合» w t

instance (w : «第十六条の臨時休業等の事実») (t : Ref «第十六条の休止又は再開») :
    Decidable («第十六条第三項_公告及び閲覧を要しない» w t) := by
  unfold «第十六条第三項_公告及び閲覧を要しない»; infer_instance

/-- 第四項: その他の内閣府令で定める場合（委任事項）。 -/
@[provision "16/4", term "その他の内閣府令で定める場合" en "other cases specified by Cabinet Office Order (exempt from posting at the office)" status "delegated"]
def «第十六条第四項の内閣府令で定める場合» (w : «第十六条の臨時休業等の事実») (t : Ref «第十六条の休止又は再開») :
    Prop :=
  w.«第十六条第四項_その他の内閣府令で定める場合に当たる» t = true

instance (w : «第十六条の臨時休業等の事実») (t : Ref «第十六条の休止又は再開») :
    Decidable («第十六条第四項の内閣府令で定める場合» w t) := by
  unfold «第十六条第四項の内閣府令で定める場合»; infer_instance

/-- 第四項: 銀行の無人の営業所において臨時にその業務の一部を休止する場合その他の内閣府令で定める場合
（第一項の店頭の掲示は、することを要しない。）。 -/
@[provision "16/4", term "第一項の規定にかかわらず、銀行の無人の営業所において臨時にその業務の一部を休止する場合その他の内閣府令で定める場合については、同項の規定による店頭の掲示は、することを要しない"
    en "notwithstanding paragraph (1), where a bank temporarily suspends part of its business at an unstaffed office or in other cases specified by Cabinet Office Order, the posting at the office under that paragraph is not required"]
def «第十六条第四項_店頭の掲示を要しない» (w : «第十六条の臨時休業等の事実») (t : Ref «第十六条の休止又は再開») :
    Prop :=
  (w.«第十六条_無人の営業所である» (w.«第十六条_休止又は再開をする営業所» t) = true ∧
      w.«第十六条_休止又は再開の別» t = .«臨時の休止» ∧ w.«第十六条_業務の範囲» t = .«一部») ∨
  «第十六条第四項の内閣府令で定める場合» w t

instance (w : «第十六条の臨時休業等の事実») (t : Ref «第十六条の休止又は再開») :
    Decidable («第十六条第四項_店頭の掲示を要しない» w t) := by
  unfold «第十六条第四項_店頭の掲示を要しない»; infer_instance

/-! ## 第一項 義務 -/

/-- 第一項: 銀行は、直ちにその旨を、理由を付して内閣総理大臣に届け出なければならない（後段の再開の場合も同様。
届出を受ける権限を行う行政機関に対して負う。）。 -/
@[provision "16/1", term "銀行は、内閣府令で定める場合を除き、天災その他のやむを得ない理由によりその営業所において臨時にその業務の全部又は一部を休止するときは、直ちにその旨を、理由を付して内閣総理大臣に届け出る" "なければならない"
    en "the bank must immediately notify the Prime Minister to that effect, stating the reasons"]
def «第十六条第一項の届出義務» (w : «第十六条の臨時休業等の事実») («銀行» : Ref «民法».«人»)
    (t : Ref «第十六条の休止又は再開») : Option (Duty «民法».«人» «国家行政組織法».«行政機関») :=
  if «第十六条第一項前段の場合» w «銀行» t ∨ «第十六条第一項後段の場合» w «銀行» t then
    some { obligor := .person «銀行»
           owedTo := .organ («権限を行う行政機関» w.«to権限の委任の事実» «第十六条第一項の届出の受理の権限» «銀行»)
           deadline := .immediately }
  else none

/-- 第一項: 届出義務を満たす（直ちに、理由を付して届け出た。）。 -/
@[provision "16/1"]
def «第十六条第一項の届出義務を満たす» (w : «第十六条の臨時休業等の事実») («銀行» : Ref «民法».«人»)
    (t : Ref «第十六条の休止又は再開») : Prop :=
  ∀ d ∈ («第十六条第一項の届出義務» w «銀行» t).toList,
    (∃ f ∈ (w.«第十六条_届出の日» t).toList, d.deadline.metBy f (w.«第十六条_直ちに» t f) = true) ∧
    w.«第十六条_届出に理由を付した» t = true

instance (w : «第十六条の臨時休業等の事実») (b : Ref «民法».«人») (t : Ref «第十六条の休止又は再開») :
    Decidable («第十六条第一項の届出義務を満たす» w b t) := by
  unfold «第十六条第一項の届出義務を満たす»; infer_instance

/-- 第一項・第三項: 銀行は、直ちにその旨を公告しなければならない（後段の再開の場合も同様。第三項の場合を
除く。特定の者に対して負うものではない。）。 -/
@[provision "16/1", term "銀行は、内閣府令で定める場合を除き、天災その他のやむを得ない理由によりその営業所において臨時にその業務の全部又は一部を休止するときは、直ちにその旨を、" "公告し"
    en "the bank must immediately give public notice to that effect"]
def «第十六条第一項の公告義務» (w : «第十六条の臨時休業等の事実») («銀行» : Ref «民法».«人»)
    (t : Ref «第十六条の休止又は再開») : Option (Duty «民法».«人» «国家行政組織法».«行政機関») :=
  if («第十六条第一項前段の場合» w «銀行» t ∨ «第十六条第一項後段の場合» w «銀行» t) ∧
      ¬ «第十六条第三項_公告及び閲覧を要しない» w t then
    some { obligor := .person «銀行», owedTo := .none, deadline := .immediately }
  else none

/-- 第一項: 公告義務を満たす（直ちに公告した。）。 -/
@[provision "16/1"]
def «第十六条第一項の公告義務を満たす» (w : «第十六条の臨時休業等の事実») («銀行» : Ref «民法».«人»)
    (t : Ref «第十六条の休止又は再開») : Prop :=
  ∀ d ∈ («第十六条第一項の公告義務» w «銀行» t).toList,
    ∃ f ∈ (w.«第十六条_公告の日» t).toList, d.deadline.metBy f (w.«第十六条_直ちに» t f) = true

instance (w : «第十六条の臨時休業等の事実») (b : Ref «民法».«人») (t : Ref «第十六条の休止又は再開») :
    Decidable («第十六条第一項の公告義務を満たす» w b t) := by
  unfold «第十六条第一項の公告義務を満たす»; infer_instance

/-- 第一項: 内閣府令で定めるところによる掲示（委任事項）。 -/
@[provision "16/1", term "内閣府令で定めるところにより" en "as specified by Cabinet Office Order (the posting at the office)" status "delegated"]
def «第十六条第一項の内閣府令で定めるところによる掲示» (w : «第十六条の臨時休業等の事実»)
    (t : Ref «第十六条の休止又は再開») : Prop :=
  w.«第十六条_掲示が内閣府令で定めるところによる» t = true

instance (w : «第十六条の臨時休業等の事実») (t : Ref «第十六条の休止又は再開») :
    Decidable («第十六条第一項の内閣府令で定めるところによる掲示» w t) := by
  unfold «第十六条第一項の内閣府令で定めるところによる掲示»; infer_instance

/-- 第一項・第四項: 銀行は、直ちに、内閣府令で定めるところにより、当該営業所の店頭に掲示しなければならない
（後段の再開の場合も同様。第四項の場合を除く。特定の者に対して負うものではない。）。 -/
@[provision "16/1", term "銀行は、内閣府令で定める場合を除き、天災その他のやむを得ない理由によりその営業所において臨時にその業務の全部又は一部を休止するときは、直ちにその旨を、" "かつ、内閣府令で定めるところにより、当該営業所の店頭に掲示しなければならない"
    en "the bank must immediately post a notice to that effect at the office, as specified by Cabinet Office Order"]
def «第十六条第一項の掲示義務» (w : «第十六条の臨時休業等の事実») («銀行» : Ref «民法».«人»)
    (t : Ref «第十六条の休止又は再開») : Option (Duty «民法».«人» «国家行政組織法».«行政機関») :=
  if («第十六条第一項前段の場合» w «銀行» t ∨ «第十六条第一項後段の場合» w «銀行» t) ∧
      ¬ «第十六条第四項_店頭の掲示を要しない» w t then
    some { obligor := .person «銀行», owedTo := .none, deadline := .immediately }
  else none

/-- 第一項: 掲示義務を満たす（直ちに、内閣府令で定めるところにより掲示した。）。 -/
@[provision "16/1"]
def «第十六条第一項の掲示義務を満たす» (w : «第十六条の臨時休業等の事実») («銀行» : Ref «民法».«人»)
    (t : Ref «第十六条の休止又は再開») : Prop :=
  ∀ d ∈ («第十六条第一項の掲示義務» w «銀行» t).toList,
    (∃ f ∈ (w.«第十六条_店頭に掲示した日» t).toList, d.deadline.metBy f (w.«第十六条_直ちに» t f) = true) ∧
    «第十六条第一項の内閣府令で定めるところによる掲示» w t

instance (w : «第十六条の臨時休業等の事実») (b : Ref «民法».«人») (t : Ref «第十六条の休止又は再開») :
    Decidable («第十六条第一項の掲示義務を満たす» w b t) := by
  unfold «第十六条第一項の掲示義務を満たす»; infer_instance

/-! ## 第二項 -/

/-- 第二項: 第五十七条の規定により公告方法として同条第一号に掲げる方法（時事に関する事項を掲載する日刊新聞紙
に掲載する方法）を定めている（当該銀行の定款で定めた公告方法による。）。 -/
@[provision "16/2", term "第五十七条の規定により公告方法として同条第一号に掲げる方法を定めている"
    en "has specified the method listed in item (i) of Article 57 as its method of public notice"]
def «第十六条第二項_第五十七条第一号の公告方法を定めている» (w : «第十六条の臨時休業等の事実»)
    («銀行» : Ref «民法».«人») : Prop :=
  ∃ m ∈ w.«定款で定めた公告方法» «銀行», m = .«時事に関する事項を掲載する日刊新聞紙に掲載する方法»

instance (w : «第十六条の臨時休業等の事実») (b : Ref «民法».«人») :
    Decidable («第十六条第二項_第五十七条第一号の公告方法を定めている» w b) := by
  unfold «第十六条第二項_第五十七条第一号の公告方法を定めている»; infer_instance

/-- 第二項: 内閣府令で定めるところによる閲覧に供する措置（委任事項）。 -/
@[provision "16/2", term "内閣府令で定めるところにより" en "as specified by Cabinet Office Order (the public inspection)" status "delegated"]
def «第十六条第二項の内閣府令で定めるところによる閲覧» (w : «第十六条の臨時休業等の事実»)
    (t : Ref «第十六条の休止又は再開») : Prop :=
  w.«第十六条_閲覧が内閣府令で定めるところによる» t = true

instance (w : «第十六条の臨時休業等の事実») (t : Ref «第十六条の休止又は再開») :
    Decidable («第十六条第二項の内閣府令で定めるところによる閲覧» w t) := by
  unfold «第十六条第二項の内閣府令で定めるところによる閲覧»; infer_instance

/-- 第二項・第三項: 前項の場合において、第五十七条第一号に掲げる方法を公告方法として定めている銀行は、同項の
規定によるもののほか、内閣府令で定めるところにより、同項の掲示の内容を自動公衆送信（公衆によつて直接受信
されることを目的として公衆からの求めに応じ自動的に送信を行うことをいい、放送又は有線放送に該当するものを
除く。）により公衆の閲覧に供しなければならない（第三項の場合を除く。時期の定めがない。特定の者に対して負う
ものではない。）。 -/
@[provision "16/2", term "前項の場合において、第五十七条の規定により公告方法として同条第一号に掲げる方法を定めている銀行は、同項の規定によるもののほか、内閣府令で定めるところにより、同項の規定による掲示の内容を電気通信回線に接続して行う自動公衆送信（公衆によつて直接受信されることを目的として公衆からの求めに応じ自動的に送信を行うことをいい、放送又は有線放送に該当するものを除く。以下同じ。）により公衆の閲覧に供しなければならない"
    en "in the case of the preceding paragraph, a bank that has specified the method in item (i) of Article 57 as its method of public notice must, in addition, make the content of the posting available for public inspection by automatic public transmission, as specified by Cabinet Office Order"]
def «第十六条第二項の閲覧義務» (w : «第十六条の臨時休業等の事実») («銀行» : Ref «民法».«人»)
    (t : Ref «第十六条の休止又は再開») : Option (Duty «民法».«人» «国家行政組織法».«行政機関») :=
  if («第十六条第一項前段の場合» w «銀行» t ∨ «第十六条第一項後段の場合» w «銀行» t) ∧
      «第十六条第二項_第五十七条第一号の公告方法を定めている» w «銀行» ∧
      ¬ «第十六条第三項_公告及び閲覧を要しない» w t then
    some { obligor := .person «銀行», owedTo := .none, deadline := .continuing }
  else none

/-- 第二項: 閲覧義務を満たす（内閣府令で定めるところにより、掲示の内容を自動公衆送信により公衆の閲覧に
供した。）。 -/
@[provision "16/2"]
def «第十六条第二項の閲覧義務を満たす» (w : «第十六条の臨時休業等の事実») («銀行» : Ref «民法».«人»)
    (t : Ref «第十六条の休止又は再開») : Prop :=
  ∀ _d ∈ («第十六条第二項の閲覧義務» w «銀行» t).toList,
    w.«第十六条_掲示の内容を自動公衆送信により閲覧に供した» t = true ∧
    «第十六条第二項の内閣府令で定めるところによる閲覧» w t

instance (w : «第十六条の臨時休業等の事実») (b : Ref «民法».«人») (t : Ref «第十六条の休止又は再開») :
    Decidable («第十六条第二項の閲覧義務を満たす» w b t) := by
  unfold «第十六条第二項の閲覧義務を満たす»; infer_instance

end «銀行法»
