import Horei
import Law.L356AC0000000059.Art2
import Law.L356AC0000000059.Art57

/-! # 銀行法 第十六条（臨時休業等）

銀行が天災その他のやむを得ない理由により営業所において臨時に業務の全部又は一部を休止し、又は再開する
ときの届出・公告・店頭掲示（第一項）、電子公告を除く新聞掲載の公告方法を定める銀行の自動公衆送信による
閲覧（第二項）及びその免除（第三項・第四項）を符号化する。

* 一の営業所における一の休止又は再開ごとに問う。銀行とその定款の公告方法は第五十七条の
  `«第五十七条の事実»`（公告方法を定款で定める者を当該銀行とする。）で受け取り、銀行であるかは第二条の
  `«銀行»` で、第五十七条第一号の方法を定めているかは同条の
  `«第五十七条第一項第一号_日刊新聞紙に掲載する方法»` で判断する。
* 「天災その他のやむを得ない理由」は評価を要する概念（`status "open"`）。再開の場合は、再開する業務の休止が
  当該理由による臨時のものであつたかを問う。
* 第一項の「内閣府令で定める場合」、第三項・第四項の「その他の内閣府令で定める場合」、第一項の掲示及び
  第二項の閲覧の「内閣府令で定めるところにより」はいずれも委任事項（`status "delegated"`。銀行法施行規則）
  の入力とする。第三項・第四項の無人の営業所の場合は法律が定めるので計算する（第三項は休止する
  場合、第四項は業務の一部を休止する場合に限る。）。
* 第一項の義務は「直ちに」（`.immediately`）とし、直ちにしたかは入力とする。第二項の義務には時期の定めが
  ないので `.continuing` とする。 -/

-- lint: allow reference 16/3 第三項は前項の閲覧に供する措置を免除するもので、免除は前項の «第十六条第二項の閲覧義務» が本項の «第十六条第三項_公告及び閲覧を要しない» を呼ぶことで適用している（本項から前項の定義を呼ぶと循環する。）。

open Horei

namespace «銀行法»

instrument "356AC0000000059" "356AC0000000059_20260812_508AC0000000064" "法律" "銀行法"

/-! ## 事実 -/

/-- 第一項: 営業所における業務の休止又は再開の別。 -/
@[provision "16/1"]
inductive «第十六条_休止又は再開» where
  /-- 臨時にその業務の全部又は一部を休止する（第一項前段）。 -/
  | «臨時の休止»
  /-- 臨時にその業務の全部又は一部を休止した営業所においてその業務の全部又は一部を再開する（第一項後段）。 -/
  | «臨時に休止した業務の再開»
  /-- 臨時でない休止又は再開（本条の対象でない。）。 -/
  | «臨時でない休止又は再開»
  deriving Repr, DecidableEq

/-- 第一項・第四項: 休止し、又は再開する業務の範囲。 -/
@[provision "16/1"]
inductive «第十六条_業務の範囲» where
  /-- 業務の全部。 -/
  | «全部»
  /-- 業務の一部。 -/
  | «一部»
  deriving Repr, DecidableEq

/-- 第十六条: 銀行の一の営業所における臨時の休止又は再開に関する事実。 -/
@[provision "16/1"]
structure «第十六条の臨時休業等の事実» where
  /-- 休止し、又は再開する者とその定款で定めた公告方法（第五十七条。公告方法を定款で定める者が当該者
  である。）。 -/
  «第十六条_休止する者と公告方法» : «第五十七条の事実»
  /-- 休止又は再開の別。 -/
  «第十六条_休止又は再開の別» : «第十六条_休止又は再開»
  /-- 休止し、又は再開する業務の範囲。 -/
  «第十六条_業務の範囲» : «第十六条_業務の範囲»
  /-- 休止（再開の場合は、再開する業務の休止）が天災その他のやむを得ない理由によるか（評価を要する。）。 -/
  «第十六条_天災その他のやむを得ない理由による» : Bool
  /-- 第一項: 内閣府令で定める場合に当たるか（委任事項）。 -/
  «第十六条第一項_内閣府令で定める場合に当たる» : Bool
  /-- 第三項・第四項: 当該営業所が無人の営業所であるか。 -/
  «第十六条_無人の営業所である» : Bool
  /-- 第三項: その他の内閣府令で定める場合に当たるか（委任事項）。 -/
  «第十六条第三項_その他の内閣府令で定める場合に当たる» : Bool
  /-- 第四項: その他の内閣府令で定める場合に当たるか（委任事項）。 -/
  «第十六条第四項_その他の内閣府令で定める場合に当たる» : Bool
  /-- 第一項: 内閣総理大臣に届け出た日。届け出ていなければ none。 -/
  «第十六条_届出の日» : Option Date
  /-- 第一項: 直ちに届け出たか（評価を要する。）。 -/
  «第十六条_直ちに届け出た» : Bool
  /-- 第一項: 届出に理由を付したか。 -/
  «第十六条_届出に理由を付した» : Bool
  /-- 第一項: 公告した日。公告していなければ none。 -/
  «第十六条_公告の日» : Option Date
  /-- 第一項: 直ちに公告したか（評価を要する。）。 -/
  «第十六条_直ちに公告した» : Bool
  /-- 第一項: 当該営業所の店頭に掲示した日。掲示していなければ none。 -/
  «第十六条_店頭に掲示した日» : Option Date
  /-- 第一項: 直ちに掲示したか（評価を要する。）。 -/
  «第十六条_直ちに掲示した» : Bool
  /-- 第一項: 掲示が内閣府令で定めるところによるものか（委任事項）。 -/
  «第十六条_掲示が内閣府令で定めるところによる» : Bool
  /-- 第二項: 掲示の内容を自動公衆送信により公衆の閲覧に供したか。 -/
  «第十六条_掲示の内容を自動公衆送信により閲覧に供した» : Bool
  /-- 第二項: 閲覧に供する措置が内閣府令で定めるところによるものか（委任事項）。 -/
  «第十六条_閲覧が内閣府令で定めるところによる» : Bool
  deriving Repr, DecidableEq
attribute [provision "16/1", term "休止又は再開の別" paraphrase "その業務の全部又は一部を再開するときも、同様とする" en "whether it is a suspension or a resumption"] «銀行法».«第十六条の臨時休業等の事実».«第十六条_休止又は再開の別»
attribute [provision "16/1", term "業務の全部又は一部" en "extent of the business suspended or resumed (all or part)"] «銀行法».«第十六条の臨時休業等の事実».«第十六条_業務の範囲»
attribute [provision "16/3", term "無人の営業所である" paraphrase "銀行の無人の営業所" en "is an unstaffed office"] «銀行法».«第十六条の臨時休業等の事実».«第十六条_無人の営業所である»
attribute [provision "16/1", term "内閣総理大臣に届け出た日" paraphrase "内閣総理大臣に届け出る" en "date of the notification to the Prime Minister"] «銀行法».«第十六条の臨時休業等の事実».«第十六条_届出の日»
attribute [provision "16/1", term "直ちに届け出た" paraphrase "直ちにその旨を、理由を付して内閣総理大臣に届け出る" en "has given the notification without delay"] «銀行法».«第十六条の臨時休業等の事実».«第十六条_直ちに届け出た»
attribute [provision "16/1", term "届出に理由を付した" paraphrase "理由を付して内閣総理大臣に届け出る" en "has stated the reasons in the notification"] «銀行法».«第十六条の臨時休業等の事実».«第十六条_届出に理由を付した»
attribute [provision "16/1", term "公告した日" paraphrase "公告し" en "date of the public notice"] «銀行法».«第十六条の臨時休業等の事実».«第十六条_公告の日»
attribute [provision "16/1", term "直ちに公告した" paraphrase "直ちにその旨を、理由を付して内閣総理大臣に届け出るとともに、公告し" en "has given public notice without delay"] «銀行法».«第十六条の臨時休業等の事実».«第十六条_直ちに公告した»
attribute [provision "16/1", term "店頭に掲示した日" paraphrase "当該営業所の店頭に掲示し" en "date of posting at the office"] «銀行法».«第十六条の臨時休業等の事実».«第十六条_店頭に掲示した日»
attribute [provision "16/1", term "直ちに掲示した" paraphrase "直ちにその旨を、理由を付して内閣総理大臣に届け出るとともに、公告し、かつ、内閣府令で定めるところにより、当該営業所の店頭に掲示し" en "has posted the notice at the office without delay"] «銀行法».«第十六条の臨時休業等の事実».«第十六条_直ちに掲示した»
attribute [provision "16/2", term "掲示の内容を自動公衆送信により公衆の閲覧に供した" paraphrase "公衆の閲覧に供しなければならない" en "has made the content of the posting available for public inspection by automatic public transmission"] «銀行法».«第十六条の臨時休業等の事実».«第十六条_掲示の内容を自動公衆送信により閲覧に供した»

/-! ## 第一項 -/

/-- 第一項: 天災その他のやむを得ない理由（評価を要する概念）。 -/
@[provision "16/1", term "天災その他のやむを得ない理由" context "臨時休業"
    en "natural disaster or other unavoidable reason (temporary closure)" status "open"]
def «第十六条_天災その他のやむを得ない理由» (x : «第十六条の臨時休業等の事実») : Prop :=
  x.«第十六条_天災その他のやむを得ない理由による» = true

instance (x : «第十六条の臨時休業等の事実») : Decidable («第十六条_天災その他のやむを得ない理由» x) := by
  unfold «第十六条_天災その他のやむを得ない理由»; infer_instance

/-- 第一項: 内閣府令で定める場合（委任事項。銀行法施行規則で定める。）。 -/
@[provision "16/1", term "内閣府令で定める場合" context "第一項" en "cases specified by Cabinet Office Order exempt from notification of temporary closure" status "delegated"]
def «第十六条第一項の内閣府令で定める場合» (x : «第十六条の臨時休業等の事実») : Prop :=
  x.«第十六条第一項_内閣府令で定める場合に当たる» = true

instance (x : «第十六条の臨時休業等の事実») : Decidable («第十六条第一項の内閣府令で定める場合» x) := by
  unfold «第十六条第一項の内閣府令で定める場合»; infer_instance

/-- 第一項: 銀行が、内閣府令で定める場合を除き、天災その他のやむを得ない理由によりその営業所において臨時に
その業務の全部又は一部を休止するとき、又は臨時に休止した営業所においてその業務の全部又は一部を再開する
とき。 -/
@[provision "16/1"]
def «第十六条第一項の場合» (x : «第十六条の臨時休業等の事実») : Prop :=
  «銀行» x.«第十六条_休止する者と公告方法».«主体» ∧
  unless'
    ((x.«第十六条_休止又は再開の別» = .«臨時の休止» ∨
        x.«第十六条_休止又は再開の別» = .«臨時に休止した業務の再開») ∧
      «第十六条_天災その他のやむを得ない理由» x)
    («第十六条第一項の内閣府令で定める場合» x)

instance (x : «第十六条の臨時休業等の事実») : Decidable («第十六条第一項の場合» x) := by
  unfold «第十六条第一項の場合»; infer_instance

/-! ## 第三項・第四項 免除 -/

/-- 第三項: その他の内閣府令で定める場合（委任事項）。 -/
@[provision "16/3", term "その他の内閣府令で定める場合" context "第三項" en "cases specified by Cabinet Office Order exempt from public notice of temporary closure" status "delegated"]
def «第十六条第三項の内閣府令で定める場合» (x : «第十六条の臨時休業等の事実») : Prop :=
  x.«第十六条第三項_その他の内閣府令で定める場合に当たる» = true

instance (x : «第十六条の臨時休業等の事実») : Decidable («第十六条第三項の内閣府令で定める場合» x) := by
  unfold «第十六条第三項の内閣府令で定める場合»; infer_instance

/-- 第三項: 銀行の無人の営業所において臨時にその業務の全部又は一部を休止する場合その他の内閣府令で定める
場合（第一項の公告及び前項の閲覧に供する措置は、することを要しない。）。 -/
@[provision "16/3"]
def «第十六条第三項_公告及び閲覧を要しない» (x : «第十六条の臨時休業等の事実») : Prop :=
  (x.«第十六条_無人の営業所である» = true ∧ x.«第十六条_休止又は再開の別» = .«臨時の休止») ∨
  «第十六条第三項の内閣府令で定める場合» x

instance (x : «第十六条の臨時休業等の事実») : Decidable («第十六条第三項_公告及び閲覧を要しない» x) := by
  unfold «第十六条第三項_公告及び閲覧を要しない»; infer_instance

/-- 第四項: その他の内閣府令で定める場合（委任事項）。 -/
@[provision "16/4", term "その他の内閣府令で定める場合" context "第四項" en "cases specified by Cabinet Office Order exempt from posting at the office of temporary closure" status "delegated"]
def «第十六条第四項の内閣府令で定める場合» (x : «第十六条の臨時休業等の事実») : Prop :=
  x.«第十六条第四項_その他の内閣府令で定める場合に当たる» = true

instance (x : «第十六条の臨時休業等の事実») : Decidable («第十六条第四項の内閣府令で定める場合» x) := by
  unfold «第十六条第四項の内閣府令で定める場合»; infer_instance

/-- 第四項: 銀行の無人の営業所において臨時にその業務の一部を休止する場合その他の内閣府令で定める場合
（第一項の店頭の掲示は、することを要しない。）。 -/
@[provision "16/4"]
def «第十六条第四項_店頭の掲示を要しない» (x : «第十六条の臨時休業等の事実») : Prop :=
  (x.«第十六条_無人の営業所である» = true ∧ x.«第十六条_休止又は再開の別» = .«臨時の休止» ∧
      x.«第十六条_業務の範囲» = .«一部») ∨
  «第十六条第四項の内閣府令で定める場合» x

instance (x : «第十六条の臨時休業等の事実») : Decidable («第十六条第四項_店頭の掲示を要しない» x) := by
  unfold «第十六条第四項_店頭の掲示を要しない»; infer_instance

/-! ## 第一項 義務 -/

/-- 第一項: 銀行は、直ちにその旨を、理由を付して内閣総理大臣に届け出なければならない。 -/
@[provision "16/1", term "臨時休業等の届出" paraphrase "理由を付して内閣総理大臣に届け出る" en "notification of temporary closure etc."]
def «第十六条第一項の届出義務» (x : «第十六条の臨時休業等の事実») : Option Deadline :=
  if «第十六条第一項の場合» x then some .immediately else none

/-- 第一項: 届出義務を満たす（直ちに、理由を付して届け出た。）。 -/
@[provision "16/1"]
def «第十六条第一項の届出義務を満たす» (x : «第十六条の臨時休業等の事実») : Prop :=
  ∀ d ∈ («第十六条第一項の届出義務» x).toList,
    (∃ f ∈ x.«第十六条_届出の日».toList, d.metBy f x.«第十六条_直ちに届け出た» = true) ∧
    x.«第十六条_届出に理由を付した» = true

instance (x : «第十六条の臨時休業等の事実») : Decidable («第十六条第一項の届出義務を満たす» x) := by
  unfold «第十六条第一項の届出義務を満たす»; infer_instance

/-- 第一項・第三項: 銀行は、直ちにその旨を公告しなければならない（第三項の場合を除く。）。 -/
@[provision "16/1", term "臨時休業等の公告" paraphrase "公告し" en "public notice of temporary closure etc."]
def «第十六条第一項の公告義務» (x : «第十六条の臨時休業等の事実») : Option Deadline :=
  if «第十六条第一項の場合» x ∧ ¬ «第十六条第三項_公告及び閲覧を要しない» x then some .immediately
  else none

/-- 第一項: 公告義務を満たす（直ちに公告した。）。 -/
@[provision "16/1"]
def «第十六条第一項の公告義務を満たす» (x : «第十六条の臨時休業等の事実») : Prop :=
  ∀ d ∈ («第十六条第一項の公告義務» x).toList,
    ∃ f ∈ x.«第十六条_公告の日».toList, d.metBy f x.«第十六条_直ちに公告した» = true

instance (x : «第十六条の臨時休業等の事実») : Decidable («第十六条第一項の公告義務を満たす» x) := by
  unfold «第十六条第一項の公告義務を満たす»; infer_instance

/-- 第一項: 内閣府令で定めるところによる掲示（委任事項）。 -/
@[provision "16/1", term "臨時休業等の店頭掲示の方法" paraphrase "内閣府令で定めるところにより、当該営業所の店頭に掲示し" en "manner of posting of temporary closure at the office" status "delegated"]
def «第十六条第一項の内閣府令で定めるところによる掲示» (x : «第十六条の臨時休業等の事実») : Prop :=
  x.«第十六条_掲示が内閣府令で定めるところによる» = true

instance (x : «第十六条の臨時休業等の事実») :
    Decidable («第十六条第一項の内閣府令で定めるところによる掲示» x) := by
  unfold «第十六条第一項の内閣府令で定めるところによる掲示»; infer_instance

/-- 第一項・第四項: 銀行は、直ちに、内閣府令で定めるところにより、当該営業所の店頭に掲示しなければならない
（第四項の場合を除く。）。 -/
@[provision "16/1", term "臨時休業等の店頭掲示" paraphrase "当該営業所の店頭に掲示しなければならない" en "posting of temporary closure etc. at the office"]
def «第十六条第一項の掲示義務» (x : «第十六条の臨時休業等の事実») : Option Deadline :=
  if «第十六条第一項の場合» x ∧ ¬ «第十六条第四項_店頭の掲示を要しない» x then some .immediately
  else none

/-- 第一項: 掲示義務を満たす（直ちに、内閣府令で定めるところにより掲示した。）。 -/
@[provision "16/1"]
def «第十六条第一項の掲示義務を満たす» (x : «第十六条の臨時休業等の事実») : Prop :=
  ∀ d ∈ («第十六条第一項の掲示義務» x).toList,
    (∃ f ∈ x.«第十六条_店頭に掲示した日».toList, d.metBy f x.«第十六条_直ちに掲示した» = true) ∧
    «第十六条第一項の内閣府令で定めるところによる掲示» x

instance (x : «第十六条の臨時休業等の事実») : Decidable («第十六条第一項の掲示義務を満たす» x) := by
  unfold «第十六条第一項の掲示義務を満たす»; infer_instance

/-! ## 第二項 -/

/-- 第二項: 第五十七条の規定により公告方法として同条第一号に掲げる方法（時事に関する事項を掲載する日刊新聞紙
に掲載する方法）を定めている。 -/
@[provision "16/2"]
def «第十六条第二項_第五十七条第一号の公告方法を定めている» (x : «第十六条の臨時休業等の事実») : Prop :=
  ∃ m ∈ x.«第十六条_休止する者と公告方法».«第五十七条_定款で定めた公告方法»,
    «第五十七条第一項第一号_日刊新聞紙に掲載する方法» m

instance (x : «第十六条の臨時休業等の事実») :
    Decidable («第十六条第二項_第五十七条第一号の公告方法を定めている» x) := by
  unfold «第十六条第二項_第五十七条第一号の公告方法を定めている»; infer_instance

/-- 第二項: 内閣府令で定めるところによる閲覧に供する措置（委任事項）。 -/
@[provision "16/2", term "臨時休業等の掲示内容の自動公衆送信の方法" paraphrase "内閣府令で定めるところにより、同項の規定による掲示の内容" en "manner of making the posted content of temporary closure available by automatic public transmission" status "delegated"]
def «第十六条第二項の内閣府令で定めるところによる閲覧» (x : «第十六条の臨時休業等の事実») : Prop :=
  x.«第十六条_閲覧が内閣府令で定めるところによる» = true

instance (x : «第十六条の臨時休業等の事実») :
    Decidable («第十六条第二項の内閣府令で定めるところによる閲覧» x) := by
  unfold «第十六条第二項の内閣府令で定めるところによる閲覧»; infer_instance

/-- 第二項・第三項: 前項の場合において、第五十七条第一号に掲げる方法を公告方法として定めている銀行は、同項の
規定によるもののほか、内閣府令で定めるところにより、同項の掲示の内容を自動公衆送信（公衆によつて直接受信
されることを目的として公衆からの求めに応じ自動的に送信を行うことをいい、放送又は有線放送に該当するものを
除く。）により公衆の閲覧に供しなければならない（第三項の場合を除く。時期の定めがない。）。 -/
@[provision "16/2", term "臨時休業等の掲示内容の自動公衆送信による閲覧" paraphrase "公衆の閲覧に供しなければならない" en "making the posted content of temporary closure available by automatic public transmission"]
def «第十六条第二項の閲覧義務» (x : «第十六条の臨時休業等の事実») : Option Deadline :=
  if «第十六条第一項の場合» x ∧ «第十六条第二項_第五十七条第一号の公告方法を定めている» x ∧
      ¬ «第十六条第三項_公告及び閲覧を要しない» x then some .continuing
  else none

/-- 第二項: 閲覧義務を満たす（内閣府令で定めるところにより、掲示の内容を自動公衆送信により公衆の閲覧に
供した。）。 -/
@[provision "16/2"]
def «第十六条第二項の閲覧義務を満たす» (x : «第十六条の臨時休業等の事実») : Prop :=
  ∀ _d ∈ («第十六条第二項の閲覧義務» x).toList,
    x.«第十六条_掲示の内容を自動公衆送信により閲覧に供した» = true ∧
    «第十六条第二項の内閣府令で定めるところによる閲覧» x

instance (x : «第十六条の臨時休業等の事実») : Decidable («第十六条第二項の閲覧義務を満たす» x) := by
  unfold «第十六条第二項の閲覧義務を満たす»; infer_instance

end «銀行法»
