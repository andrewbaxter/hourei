import Horei
import Law.L129AC0000000089.Persons
import Law.L132AC0000000048.Offices
import Law.L323AC0000000120.Organs
import Law.L356AC0000000059.Art2
import Law.L356AC0000000059.Art57
import Law.L356AC0000000059.Art37
import Law.L416AC0000000075.Bankruptcy
import Law.L356AC0000000059.Art21

/-! # 銀行法 第三十八条（廃業等の公告等）

第一項（前条第一項の認可を受けた銀行の公告、所属銀行とする銀行代理業者への通知及び全営業所での一月以上の
掲示）と第二項（第五十七条第一号の公告方法を定める銀行の自動公衆送信による閲覧）を符号化する。

* 前条（第三十七条）第一項の認可は、同条の事項（実体 `«第三十七条の事項»`）について、同項の認可を要する事項
  （`«第三十七条第一項_認可を要する事項»`）であり内閣総理大臣の認可を受けたこと（同条の事実
  `«第三十七条_内閣総理大臣の認可を受けた»`）で判断する。その銀行が事項に係る銀行（決議をした銀行、合併の
  当事者である銀行）であることは同条の `«第三十七条_事項に係る銀行»` による。
* 第一項・第二項の「内閣府令で定めるところにより」（銀行法施行規則第二十六条）は委任事項
  （`status "delegated"`）の入力とする。
* 第一項の公告・通知・掲示はいずれも「直ちに」（`.immediately`）とし、直ちにしたかは入力とする。掲示は
  営業所ごとに、一月を下らない期間掲示したか（本文の「一月を下らない期間」）を入力とする（旧符号化は本文にない
  「掲示を続けた最後の日」から期間を計算していた。）。
* 第二項の閲覧に供する義務は「同項の期間」すなわち一月を下らない期間であり、時期の定めはないので
  `.continuing` とし、閲覧に供したか、同項の期間閲覧に供したかを入力とする（旧符号化は本文にない開始日と
  最後の日から期間を計算していた。）。

読み方（関係による符号化。`Horei.Relation`）:

* 銀行は人（`Ref «民法».«人»`）であり、規則は状況 `«第三十八条の事実»`、銀行及び第三十七条の事項を受け取る。
  公告・掲示・閲覧の事実はその事項についての事実とする（旧符号化は第三十七条・第五十七条の事実の記録を写し、
  銀行を番号で同定していた。）。銀行であるかは第二条の `«銀行»`、公告方法は第五十七条の `«定款で定めた公告方法»`
  （その銀行についての事実）による。
* 通知は銀行代理業者ごとの義務であり、通知を受ける者（`.person`）に対して負う。当該銀行を所属銀行とする銀行代理業者で
  あるかは第二条の `«所属銀行»` で判断し、すべての銀行代理業者への通知はこの状況の人（`«この状況の人»`）から探す
  （旧符号化は関係者の番号の一覧と、通知の記録に番号を持つていた。）。通知の事実はその事項と銀行代理業者の間の事実
  である。
* 「全ての営業所」は銀行の営業所（共有の事実 `«商法».«置く営業所»`）の全部であり、掲示の事実は事項と営業所の間の
  事実とする（旧符号化は全ての営業所に掲示したかを一つの入力としていた。）。
* 公告・掲示・閲覧は特定の者に対して負うものではない（`.none`）。 -/

open Horei

namespace «銀行法»

instrument "356AC0000000059" "356AC0000000059_20260812_508AC0000000064" "法律" "銀行法"

/-! ## 事実 -/

/-- 第三十八条: 前条第一項の認可を受けた銀行の公告、通知、掲示及び閲覧に関する事実（第三十七条・第五十七条の事実、
銀行代理業の事実と営業所の事実を拡張する。）。 -/
@[provision "38", situation]
structure «第三十八条の事実» extends «第三十七条の事実», «第五十七条の事実», «銀行代理業の事実»,
    «破産法».«破産法第五条第一項の営業所の事実», «銀行法».«第二十一条第一項の営業所の事実» where
  /-- 第一項: その事項について公告した日。公告していなければ none。 -/
  «第三十八条_公告した日» : («事項» : Ref «第三十七条の事項») → Option Date
  /-- 第一項: 公告、通知及び掲示にその旨及び当該認可を受けた事項の内容を含むか（三者に共通の目的語。）。 -/
  «第三十八条_その旨及び認可を受けた事項の内容を含む» : («事項» : Ref «第三十七条の事項») → Bool
  /-- 第一項: その事項について、その日にした公告、通知又は掲示が直ちにしたものであるか（評価を要する。三者に共通の
  「直ちに」。）。 -/
  «第三十八条_直ちに» : («事項» : Ref «第三十七条の事項») → Date → Bool
  /-- 第一項: その事項についてその銀行代理業者に通知した日。通知していなければ none。 -/
  «第三十八条_通知した日» :
    («事項» : Ref «第三十七条の事項») → («銀行代理業者» : Ref «民法».«人») → Option Date
  /-- 第一項: その営業所に掲示した日（掲示を始めた日）。掲示していなければ none。 -/
  «第三十八条_掲示を始めた日» : («事項» : Ref «第三十七条の事項») → («営業所» : Ref «商法».«営業所») → Option Date
  /-- 第一項: その営業所に一月を下らない期間掲示したか。 -/
  «第三十八条_一月を下らない期間掲示した» : («事項» : Ref «第三十七条の事項») → («営業所» : Ref «商法».«営業所») → Bool
  /-- 第一項: その営業所の公衆の目につきやすい場所に掲示したか。 -/
  «第三十八条_公衆の目につきやすい場所に掲示した» :
    («事項» : Ref «第三十七条の事項») → («営業所» : Ref «商法».«営業所») → Bool
  /-- 第一項: 公告、通知及び掲示が内閣府令で定めるところによるものか（委任事項）。 -/
  «第三十八条第一項_内閣府令で定めるところによる» : («事項» : Ref «第三十七条の事項») → Bool
  /-- 第二項: 掲示の内容を自動公衆送信により公衆の閲覧に供したか。 -/
  «第三十八条_自動公衆送信により閲覧に供した» : («事項» : Ref «第三十七条の事項») → Bool
  /-- 第二項: 同項の期間（一月を下らない期間）閲覧に供したか。 -/
  «第三十八条_同項の期間閲覧に供した» : («事項» : Ref «第三十七条の事項») → Bool
  /-- 第二項: 閲覧に供する措置が内閣府令で定めるところによるものか（委任事項）。 -/
  «第三十八条第二項_内閣府令で定めるところによる» : («事項» : Ref «第三十七条の事項») → Bool
attribute [provision "38/1", term "公告する" en "give public notice (date)"] «銀行法».«第三十八条の事実».«第三十八条_公告した日»
attribute [provision "38/1", term "直ちに" en "immediately (the public notice, notice and posting)"] «銀行法».«第三十八条の事実».«第三十八条_直ちに»
attribute [provision "38/1", term "その旨及び当該認可を受けた事項の内容" en "that fact and the content of the authorized matter (in the public notice, notice and posting)"] «銀行法».«第三十八条の事実».«第三十八条_その旨及び認可を受けた事項の内容を含む»
attribute [provision "38/1", term "当該銀行を所属銀行とする銀行代理業者に通知し" en "notify the bank agents whose principal bank is the bank (date)"] «銀行法».«第三十八条の事実».«第三十八条_通知した日»
attribute [provision "38/1", term "掲示し" en "post (date posting began)"] «銀行法».«第三十八条の事実».«第三十八条_掲示を始めた日»
attribute [provision "38/1", term "一月を下らない期間" en "for a period of not less than one month (the posting)"] «銀行法».«第三十八条の事実».«第三十八条_一月を下らない期間掲示した»
attribute [provision "38/1", term "公衆の目につきやすい場所" en "a place easily visible to the public"] «銀行法».«第三十八条の事実».«第三十八条_公衆の目につきやすい場所に掲示した»
attribute [provision "38/1", term "内閣府令で定めるところにより" en "as specified by Cabinet Office Order (notice and posting)"] «銀行法».«第三十八条の事実».«第三十八条第一項_内閣府令で定めるところによる»
attribute [provision "38/2", term "同項の規定による掲示の内容を電気通信回線に接続して行う自動公衆送信により公衆の閲覧に供し" en "make the content of the posting under that paragraph available for public inspection by automatic public transmission"] «銀行法».«第三十八条の事実».«第三十八条_自動公衆送信により閲覧に供した»
attribute [provision "38/2", term "同項の期間" en "for the period under that paragraph"] «銀行法».«第三十八条の事実».«第三十八条_同項の期間閲覧に供した»
attribute [provision "38/2", term "内閣府令で定めるところにより" en "as specified by Cabinet Office Order (the public inspection)"] «銀行法».«第三十八条の事実».«第三十八条第二項_内閣府令で定めるところによる»

/-! ## 第一項 -/

/-- 前条（第三十七条）第一項の認可を受けた（同項各号に掲げる事項について内閣総理大臣の認可を受けた。）。 -/
@[provision "38/1", term "前条第一項の認可を受けた" en "has received the authorization under Article 37(1)"]
def «第三十七条第一項の認可を受けた» (w : «第三十七条の事実») («事項» : Ref «第三十七条の事項») : Prop :=
  «第三十七条第一項_認可を要する事項» w «事項» ∧ w.«第三十七条_内閣総理大臣の認可を受けた» «事項» = true

instance (w : «第三十七条の事実») (x : Ref «第三十七条の事項») : Decidable («第三十七条第一項の認可を受けた» w x) := by
  unfold «第三十七条第一項の認可を受けた»; infer_instance

/-- 第一項: 銀行が前条第一項の認可を受けたとき（その銀行に係る事項について認可を受けた。）。 -/
@[provision "38/1", term "銀行は、前条第一項の認可を受けたときは"
    en "where a bank has received the authorization under Article 37(1)"]
def «第三十八条第一項の場合» (w : «第三十八条の事実») («銀行» : Ref «民法».«人»)
    («事項» : Ref «第三十七条の事項») : Prop :=
  «銀行法».«銀行» w.«to銀行の事実» «銀行» ∧
  «第三十七条第一項の認可を受けた» w.«to第三十七条の事実» «事項» ∧
  «第三十七条_事項に係る銀行» w.«to第三十七条の事実» «銀行» «事項»

instance (w : «第三十八条の事実») (b : Ref «民法».«人») (x : Ref «第三十七条の事項») :
    Decidable («第三十八条第一項の場合» w b x) := by
  unfold «第三十八条第一項の場合»; infer_instance

/-- 第一項: 内閣府令で定めるところによる公告、通知及び掲示（委任事項。銀行法施行規則第二十六条）。 -/
@[provision "38/1", term "内閣府令で定めるところにより" en "as specified by Cabinet Office Order (notice and posting)" status "delegated"]
def «第三十八条第一項の内閣府令で定めるところによる» (w : «第三十八条の事実») («事項» : Ref «第三十七条の事項») :
    Prop :=
  w.«第三十八条第一項_内閣府令で定めるところによる» «事項» = true

instance (w : «第三十八条の事実») (x : Ref «第三十七条の事項») :
    Decidable («第三十八条第一項の内閣府令で定めるところによる» w x) := by
  unfold «第三十八条第一項の内閣府令で定めるところによる»; infer_instance

/-- 第一項: 銀行は、直ちに、その旨及び当該認可を受けた事項の内容を公告しなければならない（公衆に対するもので、
特定の者に対して負うものではない。）。 -/
@[provision "38/1", term "銀行は、前条第一項の認可を受けたときは、内閣府令で定めるところにより、直ちに、その旨及び当該認可を受けた事項の内容を公告する" "なければならない"
    en "the bank must, as specified by Cabinet Office Order, immediately give public notice of that fact and the content of the authorized matter"]
def «第三十八条第一項の公告義務» (w : «第三十八条の事実») («銀行» : Ref «民法».«人»)
    («事項» : Ref «第三十七条の事項») : Option (Duty «民法».«人» «国家行政組織法».«行政機関») :=
  if «第三十八条第一項の場合» w «銀行» «事項» then
    some { obligor := .person «銀行», owedTo := .none, deadline := .immediately }
  else none

/-- 第一項: 公告義務を満たす（直ちに、内閣府令で定めるところにより、その旨及び認可を受けた事項の内容を公告
した。）。 -/
@[provision "38/1"]
def «第三十八条第一項の公告義務を満たす» (w : «第三十八条の事実») («銀行» : Ref «民法».«人»)
    («事項» : Ref «第三十七条の事項») : Prop :=
  ∀ d ∈ («第三十八条第一項の公告義務» w «銀行» «事項»).toList,
    (∃ f ∈ (w.«第三十八条_公告した日» «事項»).toList,
      d.deadline.metBy f (w.«第三十八条_直ちに» «事項» f) = true) ∧
    w.«第三十八条_その旨及び認可を受けた事項の内容を含む» «事項» = true ∧
    «第三十八条第一項の内閣府令で定めるところによる» w «事項»

instance (w : «第三十八条の事実») (b : Ref «民法».«人») (x : Ref «第三十七条の事項») :
    Decidable («第三十八条第一項の公告義務を満たす» w b x) := by
  unfold «第三十八条第一項の公告義務を満たす»; infer_instance

/-- 第一項: 銀行は、直ちに、その旨及び当該認可を受けた事項の内容を、当該銀行を所属銀行とする銀行代理業者に
通知しなければならない（その銀行代理業者に対して負う。）。 -/
@[provision "38/1", term "銀行は、前条第一項の認可を受けたときは、内閣府令で定めるところにより、直ちに、その旨及び当該認可を受けた事項の内容を" "当該銀行を所属銀行とする銀行代理業者に通知し" "なければならない"
    en "the bank must, as specified by Cabinet Office Order, immediately notify that fact and the content of the authorized matter to the bank agents whose principal bank is the bank"]
def «第三十八条第一項の通知義務» (w : «第三十八条の事実») («銀行» : Ref «民法».«人»)
    («事項» : Ref «第三十七条の事項») («銀行代理業者» : Ref «民法».«人») :
    Option (Duty «民法».«人» «国家行政組織法».«行政機関») :=
  if «第三十八条第一項の場合» w «銀行» «事項» ∧
      «所属銀行» w.«to銀行代理業の事実» «銀行代理業者» «銀行» then
    some { obligor := .person «銀行», owedTo := .person «銀行代理業者», deadline := .immediately }
  else none

/-- 第一項: 通知義務を満たす（この状況の人のうち、当該銀行を所属銀行とする全ての銀行代理業者に、直ちに、内閣府令で
定めるところにより、その旨及び認可を受けた事項の内容を通知した。）。 -/
@[provision "38/1"]
def «第三十八条第一項の通知義務を満たす» (w : «第三十八条の事実») («銀行» : Ref «民法».«人»)
    («事項» : Ref «第三十七条の事項») : Prop :=
  ∀ p ∈ w.«この状況の人», ∀ d ∈ («第三十八条第一項の通知義務» w «銀行» «事項» p).toList,
    (∃ f ∈ (w.«第三十八条_通知した日» «事項» p).toList,
      d.deadline.metBy f (w.«第三十八条_直ちに» «事項» f) = true) ∧
    w.«第三十八条_その旨及び認可を受けた事項の内容を含む» «事項» = true ∧
    «第三十八条第一項の内閣府令で定めるところによる» w «事項»

instance (w : «第三十八条の事実») (b : Ref «民法».«人») (x : Ref «第三十七条の事項») :
    Decidable («第三十八条第一項の通知義務を満たす» w b x) := by
  unfold «第三十八条第一項の通知義務を満たす»; infer_instance

/-- 第一項: 銀行は、直ちに、その旨及び当該認可を受けた事項の内容を、一月を下らない期間、全ての営業所の公衆の
目につきやすい場所に掲示しなければならない（公衆に対するもので、特定の者に対して負うものではない。）。 -/
@[provision "38/1", term "銀行は、前条第一項の認可を受けたときは、内閣府令で定めるところにより、直ちに、その旨及び当該認可を受けた事項の内容を" "一月を下らない期間、全ての営業所の公衆の目につきやすい場所に掲示しなければならない"
    en "the bank must, as specified by Cabinet Office Order, immediately post that fact and the content of the authorized matter for not less than one month at a place easily visible to the public in all of its business offices"]
def «第三十八条第一項の掲示義務» (w : «第三十八条の事実») («銀行» : Ref «民法».«人»)
    («事項» : Ref «第三十七条の事項») : Option (Duty «民法».«人» «国家行政組織法».«行政機関») :=
  if «第三十八条第一項の場合» w «銀行» «事項» then
    some { obligor := .person «銀行», owedTo := .none, deadline := .immediately }
  else none

/-- 第一項: 掲示義務を満たす（当該銀行の全ての営業所の公衆の目につきやすい場所に、直ちに、内閣府令で定めるところに
より、その旨及び認可を受けた事項の内容を一月を下らない期間掲示した。）。 -/
@[provision "38/1"]
def «第三十八条第一項の掲示義務を満たす» (w : «第三十八条の事実») («銀行» : Ref «民法».«人»)
    («事項» : Ref «第三十七条の事項») : Prop :=
  ∀ d ∈ («第三十八条第一項の掲示義務» w «銀行» «事項»).toList,
    (∀ o ∈ w.«置く営業所» «銀行»,
      (∃ s ∈ (w.«第三十八条_掲示を始めた日» «事項» o).toList,
        d.deadline.metBy s (w.«第三十八条_直ちに» «事項» s) = true) ∧
      w.«第三十八条_一月を下らない期間掲示した» «事項» o = true ∧
      w.«第三十八条_公衆の目につきやすい場所に掲示した» «事項» o = true) ∧
    w.«第三十八条_その旨及び認可を受けた事項の内容を含む» «事項» = true ∧
    «第三十八条第一項の内閣府令で定めるところによる» w «事項»

instance (w : «第三十八条の事実») (b : Ref «民法».«人») (x : Ref «第三十七条の事項») :
    Decidable («第三十八条第一項の掲示義務を満たす» w b x) := by
  unfold «第三十八条第一項の掲示義務を満たす»; infer_instance

/-! ## 第二項 -/

/-- 第二項: 第五十七条の規定により公告方法として同条第一号に掲げる方法（時事に関する事項を掲載する日刊新聞紙
に掲載する方法）を定めている。 -/
@[provision "38/2", term "第五十七条の規定により公告方法として同条第一号に掲げる方法を定めている"
    en "has specified the method listed in item (i) of Article 57 as its method of public notice"]
def «第三十八条第二項_第五十七条第一号の公告方法を定めている» (w : «第三十八条の事実») («銀行» : Ref «民法».«人») :
    Prop :=
  ∃ m ∈ w.«定款で定めた公告方法» «銀行», m = .«時事に関する事項を掲載する日刊新聞紙に掲載する方法»

instance (w : «第三十八条の事実») (b : Ref «民法».«人») :
    Decidable («第三十八条第二項_第五十七条第一号の公告方法を定めている» w b) := by
  unfold «第三十八条第二項_第五十七条第一号の公告方法を定めている»; infer_instance

/-- 第二項: 内閣府令で定めるところによる閲覧に供する措置（委任事項。銀行法施行規則第二十六条第二項）。 -/
@[provision "38/2", term "内閣府令で定めるところにより" en "as specified by Cabinet Office Order (the public inspection)" status "delegated"]
def «第三十八条第二項の内閣府令で定めるところによる閲覧» (w : «第三十八条の事実») («事項» : Ref «第三十七条の事項») :
    Prop :=
  w.«第三十八条第二項_内閣府令で定めるところによる» «事項» = true

instance (w : «第三十八条の事実») (x : Ref «第三十七条の事項») :
    Decidable («第三十八条第二項の内閣府令で定めるところによる閲覧» w x) := by
  unfold «第三十八条第二項の内閣府令で定めるところによる閲覧»; infer_instance

/-- 第二項: 前項の場合において、第五十七条の規定により公告方法として同条第一号に掲げる方法を定めている銀行は、
同項の規定によるもののほか、内閣府令で定めるところにより、同項の期間、同項の規定による掲示の内容を電気通信
回線に接続して行う自動公衆送信により公衆の閲覧に供しなければならない（時期の定めがない。公衆に対するもので、
特定の者に対して負うものではない。）。 -/
@[provision "38/2", term "前項の場合において、第五十七条の規定により公告方法として同条第一号に掲げる方法を定めている銀行は、同項の規定によるもののほか、内閣府令で定めるところにより、同項の期間、同項の規定による掲示の内容を電気通信回線に接続して行う自動公衆送信により公衆の閲覧に供しなければならない"
    en "in the case of the preceding paragraph, a bank that has specified the method in item (i) of Article 57 as its method of public notice must, in addition, make the content of the posting available for public inspection by automatic public transmission for the period under that paragraph, as specified by Cabinet Office Order"]
def «第三十八条第二項の閲覧義務» (w : «第三十八条の事実») («銀行» : Ref «民法».«人»)
    («事項» : Ref «第三十七条の事項») : Option (Duty «民法».«人» «国家行政組織法».«行政機関») :=
  if «第三十八条第一項の場合» w «銀行» «事項» ∧
      «第三十八条第二項_第五十七条第一号の公告方法を定めている» w «銀行» then
    some { obligor := .person «銀行», owedTo := .none, deadline := .continuing }
  else none

/-- 第二項: 閲覧義務を満たす（内閣府令で定めるところにより、前項の期間（一月を下らない期間）、掲示の内容を
自動公衆送信により公衆の閲覧に供した。）。 -/
@[provision "38/2"]
def «第三十八条第二項の閲覧義務を満たす» (w : «第三十八条の事実») («銀行» : Ref «民法».«人»)
    («事項» : Ref «第三十七条の事項») : Prop :=
  ∀ _d ∈ («第三十八条第二項の閲覧義務» w «銀行» «事項»).toList,
    w.«第三十八条_自動公衆送信により閲覧に供した» «事項» = true ∧
    w.«第三十八条_同項の期間閲覧に供した» «事項» = true ∧
    «第三十八条第二項の内閣府令で定めるところによる閲覧» w «事項»

instance (w : «第三十八条の事実») (b : Ref «民法».«人») (x : Ref «第三十七条の事項») :
    Decidable («第三十八条第二項の閲覧義務を満たす» w b x) := by
  unfold «第三十八条第二項の閲覧義務を満たす»; infer_instance

end «銀行法»
