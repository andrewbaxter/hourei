import Horei
import Law.L129AC0000000089.Persons
import Law.L323AC0000000120.Organs
import Law.L356AC0000000059.Art2
import Law.L356AC0000000059.Art52_26
import Law.L356AC0000000059.Art57

/-! # 銀行法 第五十二条の二十八（銀行持株会社に係る貸借対照表等の公告等）

第一項（中間連結貸借対照表等・連結貸借対照表等の作成）、第二項（電磁的記録による作成）、第三項（三月以内の
公告とただし書の延期）、第四項（公告方法が第五十七条第一号の方法である銀行持株会社の要旨の公告と第三項
ただし書の準用）、第五項（電磁的方法による五年間の措置と公告のみなし）、第六項（有価証券報告書提出会社の
適用除外）を、関係による符号化（`Horei.Relation`）で符号化する。

読み方:

* 銀行持株会社は人（`Ref «民法».«人»`）であり、銀行持株会社であるかは第二条の `«銀行持株会社»`、公告方法は
  第五十七条の `«定款で定めた公告方法»` でその人について判断する（状況は第五十七条の事実を拡張する。）。
* 一の銀行持株会社の一の事業年度に係る中間連結貸借対照表等又は連結貸借対照表等は実体（`«第五十二条の二十八の書類»`）
  であり、それを作成すべき者、書類の種類（中間連結貸借対照表等か連結貸借対照表等か）、係る事業年度、作成・公告・
  措置の事実はその実体の事実である（旧符号化は一の事業年度の事実の記録に二つの書類の記録と関係者を持たせていた。）。
  規定は銀行持株会社と書類を受け取り、書類がその会社の作成すべきその種類の書類であるかを確かめる。
* 旧符号化の訂正: 旧符号化は銀行持株会社の事業年度が法定されていないとして事業年度の初日と末日を入力としていたが、
  第五十二条の二十六が銀行持株会社の事業年度を四月一日から翌年三月三十一日までと定める。事業年度はその初日の属する
  年で識別し（第五十二条の二十六に同じ。）、その末日は同条の `«銀行持株会社の事業年度の末日»` による。
* 中間事業年度は法第十九条第一項括弧書（「当該事業年度の四月一日から九月三十日までの期間をいう。以下同じ。」）の
  定義による。第十九条は銀行の報告書について定めるので、本条でその末日（事業年度の初日の属する年の九月三十日）を
  求める。
* 「中間事業年度経過後三月以内」は末日の翌日から三月（民法の期間計算）とし、`Deadline.between` で表す。
  公告は行政庁への提出ではないので休日による繰下げはしない。
* 「子会社等」の範囲、作成・公告・措置の方法は内閣府令の定めるところによる（委任）。作成・公告・措置が
  内閣府令で定めるところによるかを、書類ごとに `status "delegated"` の入力とする。
* 作成・公告の義務は銀行持株会社が負い、特定の者に対して負うものではない（`.none`）。作成の義務には期限の定めが
  ないので `.continuing` とする。
* 第三項ただし書の延期は、やむを得ない理由（`status "open"`）があり、内閣総理大臣の承認を受けた場合に、
  承認を受けた延期後の公告の期日までとする。第四項後段はこれを準用する（`applies "52_28/3"`）。
* 第六項の金融商品取引法第二十四条第一項（有価証券報告書の提出）は未符号化であり、提出しなければならない
  かをその人について一つの入力で問うプレースホルダー
  `«金融商品取引法第二十四条第一項_有価証券報告書を提出しなければならない»` を置く。
* 本条違反の罰則は別条（第六十三条以下）に定められ、本条では符号化しない。
-/

open Horei

namespace «銀行法»

instrument "356AC0000000059" "356AC0000000059_20260812_508AC0000000064" "法律" "銀行法"

/-! ## 事実 -/

/-- 第三項・第四項: 公告した内容の範囲。 -/
@[provision "52_28/4", term "要旨を公告" en "what is publicly notified (the statements or their summary)"]
inductive «第五十二条の二十八_公告した内容» where
  /-- 書類の全部を公告した。 -/
  | «書類の全部»
  /-- 書類の要旨のみを公告した。 -/
  | «書類の要旨»
  deriving Repr, DecidableEq
attribute [provision "52_28/3", term "これらの書類の公告" en "public notice of these statements themselves"] «銀行法».«第五十二条の二十八_公告した内容».«書類の全部»
attribute [provision "52_28/4", term "要旨" en "summary"] «銀行法».«第五十二条の二十八_公告した内容».«書類の要旨»

/-- 第一項: 書類の種類。 -/
@[provision "52_28/2", term "中間連結貸借対照表等及び連結貸借対照表等" en "interim consolidated balance sheet, etc. and consolidated balance sheet, etc. (kind of statements)"]
inductive «第五十二条の二十八_書類の種類» where
  /-- 当該事業年度の中間事業年度に係る貸借対照表及び損益計算書（中間連結貸借対照表等）。 -/
  | «中間連結貸借対照表等»
  /-- 当該事業年度に係る貸借対照表及び損益計算書（連結貸借対照表等）。 -/
  | «連結貸借対照表等»
  deriving Repr, DecidableEq
attribute [provision "52_28/1", term "当該事業年度の中間事業年度に係る貸借対照表及び損益計算書（以下この条において「中間連結貸借対照表等」という" en "balance sheet and profit and loss statement for the interim business year of the business year (\"interim consolidated balance sheet, etc.\")"] «銀行法».«第五十二条の二十八_書類の種類».«中間連結貸借対照表等»
attribute [provision "52_28/1", term "当該事業年度に係る貸借対照表及び損益計算書（以下この条において「連結貸借対照表等」という" en "balance sheet and profit and loss statement for the business year (\"consolidated balance sheet, etc.\")"] «銀行法».«第五十二条の二十八_書類の種類».«連結貸借対照表等»

/-- 第一項: 一の銀行持株会社の一の事業年度に係る中間連結貸借対照表等又は連結貸借対照表等。 -/
@[provision "52_28/3", term "これらの書類" en "these statements (one set)", entity]
structure «第五十二条の二十八の書類» where
  deriving Repr, DecidableEq

/-- 第五十二条の二十八の判断に必要な、銀行持株会社の公告方法と、その書類の作成・公告・措置に関する事実。 -/
@[provision "52_28", situation]
structure «第五十二条の二十八の事実» extends «第五十七条の事実» where
  /-- 第六項: その者が金融商品取引法第二十四条第一項の規定により有価証券報告書を内閣総理大臣に提出しなければ
  ならないか（同項が符号化されるまでの入力）。 -/
  «同項の規定により有価証券報告書を内閣総理大臣に提出しなければならない» : Ref «民法».«人» → Bool
  /-- 第一項: その書類を作成すべき銀行持株会社。 -/
  «第五十二条の二十八_書類を作成すべき者» : Ref «第五十二条の二十八の書類» → Ref «民法».«人»
  /-- 第一項: その書類の種類（中間連結貸借対照表等か連結貸借対照表等か）。 -/
  «第五十二条の二十八_書類の別» : Ref «第五十二条の二十八の書類» → «第五十二条の二十八_書類の種類»
  /-- 第一項: その書類に係る事業年度（その初日（四月一日）の属する年）。 -/
  «第五十二条の二十八_書類に係る事業年度» : Ref «第五十二条の二十八の書類» → Nat
  /-- 第一項・第二項: 当該書類を作成したか、作成したときは電磁的記録をもつて作成したか（作成していなければ none、
  電磁的記録をもつて作成したときは some true）。 -/
  «第五十二条の二十八_書類を作成した方法» : Ref «第五十二条の二十八の書類» → Option Bool
  /-- 第一項: 当該書類を内閣府令で定めるところにより作成したか。 -/
  «第五十二条の二十八_書類を内閣府令で定めるところにより作成した» : Ref «第五十二条の二十八の書類» → Bool
  /-- 第三項・第四項: 当該書類（又はその要旨）を公告した日（公告していなければ none）。 -/
  «第五十二条の二十八_書類を公告した日» : Ref «第五十二条の二十八の書類» → Option Date
  /-- 第三項・第四項: 公告した内容（書類の全部か要旨か）。 -/
  «第五十二条の二十八_書類の公告した内容» : Ref «第五十二条の二十八の書類» → «第五十二条の二十八_公告した内容»
  /-- 第三項・第四項: 公告を内閣府令で定めるところにより行つたか。 -/
  «第五十二条の二十八_書類を内閣府令で定めるところにより公告した» : Ref «第五十二条の二十八の書類» → Bool
  /-- 第三項ただし書: やむを得ない理由により当該三月以内に公告をすることができないか（判断を要する。）。 -/
  «第五十二条の二十八_やむを得ない理由により三月以内に公告をすることができない» :
    Ref «第五十二条の二十八の書類» → Bool
  /-- 第三項ただし書: 内閣総理大臣の承認を受けて延期した公告の期日（承認を受けていなければ none）。 -/
  «第五十二条の二十八_内閣総理大臣の承認を受けた延期後の公告の期日» : Ref «第五十二条の二十八の書類» → Option Date
  /-- 第五項: 書類の内容である情報を電磁的方法により不特定多数の者が提供を受けることができる状態に置く
  措置をとつた日（とつていなければ none）。 -/
  «第五十二条の二十八_電磁的方法による措置をとつた日» : Ref «第五十二条の二十八の書類» → Option Date
  /-- 第五項: 当該措置を五年間継続したか（継続して状態に置いているか）。 -/
  «第五十二条の二十八_措置を五年間継続した» : Ref «第五十二条の二十八の書類» → Bool
  /-- 第五項: 当該措置を内閣府令で定めるところによりとつたか。 -/
  «第五十二条の二十八_措置を内閣府令で定めるところによりとつた» : Ref «第五十二条の二十八の書類» → Bool
attribute [provision "52_28/6", term "金融商品取引法第二十四条第一項（有価証券報告書の提出）の規定により有価証券報告書を内閣総理大臣に提出しなければならない" en "required to submit an annual securities report to the Prime Minister under Article 24(1) of the Financial Instruments and Exchange Act" status "external"] «銀行法».«第五十二条の二十八の事実».«同項の規定により有価証券報告書を内閣総理大臣に提出しなければならない»
attribute [provision "52_28/1", term "銀行持株会社は" en "a bank holding company (that prepares the statements)"] «銀行法».«第五十二条の二十八の事実».«第五十二条の二十八_書類を作成すべき者»
attribute [provision "52_28/2", term "中間連結貸借対照表等及び連結貸借対照表等" en "interim consolidated balance sheet, etc. or consolidated balance sheet, etc. (which one)"] «銀行法».«第五十二条の二十八の事実».«第五十二条の二十八_書類の別»
attribute [provision "52_28/1", term "当該事業年度" en "the business year to which the statements relate"] «銀行法».«第五十二条の二十八の事実».«第五十二条の二十八_書類に係る事業年度»
attribute [provision "52_28/2", term "電磁的記録をもつて作成" en "prepared (and whether in the form of an electronic or magnetic record)"] «銀行法».«第五十二条の二十八の事実».«第五十二条の二十八_書類を作成した方法»
attribute [provision "52_28/1", term "内閣府令で定めるところにより" en "as provided by Cabinet Office Order (preparation)" status "delegated"] «銀行法».«第五十二条の二十八の事実».«第五十二条の二十八_書類を内閣府令で定めるところにより作成した»
attribute [provision "52_28/3", term "公告し" en "(the date of) giving public notice"] «銀行法».«第五十二条の二十八の事実».«第五十二条の二十八_書類を公告した日»
attribute [provision "52_28/4", term "要旨を公告" en "what is publicly notified (the statements or their summary)"] «銀行法».«第五十二条の二十八の事実».«第五十二条の二十八_書類の公告した内容»
attribute [provision "52_28/3", term "内閣府令で定めるところにより" en "as provided by Cabinet Office Order (public notice)" status "delegated"] «銀行法».«第五十二条の二十八の事実».«第五十二条の二十八_書類を内閣府令で定めるところにより公告した»
attribute [provision "52_28/3", term "やむを得ない理由により当該三月以内にこれらの書類の公告をすることができない" en "cannot give public notice within the three months for an unavoidable reason" status "open"] «銀行法».«第五十二条の二十八の事実».«第五十二条の二十八_やむを得ない理由により三月以内に公告をすることができない»
attribute [provision "52_28/3", term "内閣総理大臣の承認を受けて、当該公告を延期" en "(the date to which) the public notice is postponed with the approval of the Prime Minister"] «銀行法».«第五十二条の二十八の事実».«第五十二条の二十八_内閣総理大臣の承認を受けた延期後の公告の期日»
attribute [provision "52_28/5", term "電磁的方法により不特定多数の者が提供を受けることができる状態に置く措置" en "(the date of taking) the measure making the information available to many unspecified persons by electronic or magnetic means"] «銀行法».«第五十二条の二十八の事実».«第五十二条の二十八_電磁的方法による措置をとつた日»
attribute [provision "52_28/5", term "五年間継続して" en "continuously for five years"] «銀行法».«第五十二条の二十八の事実».«第五十二条の二十八_措置を五年間継続した»
attribute [provision "52_28/5", term "内閣府令で定めるところにより" en "as provided by Cabinet Office Order (measure)" status "delegated"] «銀行法».«第五十二条の二十八の事実».«第五十二条の二十八_措置を内閣府令で定めるところによりとつた»

/-! ## 第六項 適用除外 -/

-- PLACEHOLDER 323AC0000000025:24/1 «金融商品取引法第二十四条第一項_有価証券報告書を提出しなければならない»
/-- 金融商品取引法第二十四条第一項（有価証券報告書の提出）: 有価証券の発行者である会社は、その発行する
有価証券が同項各号のいずれかに該当する場合には、事業年度ごとに有価証券報告書を内閣総理大臣に提出しなければ
ならない（同項が符号化されるまでは一つの入力とする。）。 -/
@[provision "52_28/6", term "金融商品取引法第二十四条第一項（有価証券報告書の提出）の規定により有価証券報告書を内閣総理大臣に提出しなければならない"
    en "required to submit an annual securities report to the Prime Minister under Article 24(1) of the Financial Instruments and Exchange Act"
    status "external"]
def «金融商品取引法第二十四条第一項_有価証券報告書を提出しなければならない»
    (w : «第五十二条の二十八の事実») (p : Ref «民法».«人») : Prop :=
  w.«同項の規定により有価証券報告書を内閣総理大臣に提出しなければならない» p = true

instance (w : «第五十二条の二十八の事実») (p : Ref «民法».«人») :
    Decidable («金融商品取引法第二十四条第一項_有価証券報告書を提出しなければならない» w p) := by
  unfold «金融商品取引法第二十四条第一項_有価証券報告書を提出しなければならない»; infer_instance

/-- その者が銀行持株会社である。 -/
@[provision "52_28/1", term "銀行持株会社" en "bank holding company"]
def «第五十二条の二十八_銀行持株会社である» (w : «第五十二条の二十八の事実») (p : Ref «民法».«人») : Prop :=
  «銀行持株会社» w.«to持株会社の事実» p

instance (w : «第五十二条の二十八の事実») (p : Ref «民法».«人») :
    Decidable («第五十二条の二十八_銀行持株会社である» w p) := by
  unfold «第五十二条の二十八_銀行持株会社である»; infer_instance

/-- 第六項: 金融商品取引法第二十四条第一項の規定により有価証券報告書を内閣総理大臣に提出しなければならない
銀行持株会社については、第一項から第五項までの規定は、適用しない。その銀行持株会社である。 -/
@[provision "52_28/6", term "金融商品取引法第二十四条第一項（有価証券報告書の提出）の規定により有価証券報告書を内閣総理大臣に提出しなければならない銀行持株会社"
    en "bank holding company required to submit an annual securities report under Article 24(1) of the Financial Instruments and Exchange Act"]
def «第五十二条の二十八第六項_適用除外» (w : «第五十二条の二十八の事実») («銀行持株会社» : Ref «民法».«人») : Prop :=
  «第五十二条の二十八_銀行持株会社である» w «銀行持株会社» ∧
    «金融商品取引法第二十四条第一項_有価証券報告書を提出しなければならない» w «銀行持株会社»

instance (w : «第五十二条の二十八の事実») (p : Ref «民法».«人») : Decidable («第五十二条の二十八第六項_適用除外» w p) := by
  unfold «第五十二条の二十八第六項_適用除外»; infer_instance

/-- 第一項から第五項までの規定が適用される銀行持株会社である（第六項の銀行持株会社を除く。）。 -/
@[provision "52_28/6", term "金融商品取引法第二十四条第一項（有価証券報告書の提出）の規定により有価証券報告書を内閣総理大臣に提出しなければならない銀行持株会社については、前各項の規定は、適用しない"
    en "the preceding paragraphs do not apply to a bank holding company required to submit an annual securities report (a bank holding company to which they apply)"]
def «第五十二条の二十八_適用される銀行持株会社» (w : «第五十二条の二十八の事実») («銀行持株会社» : Ref «民法».«人») :
    Prop :=
  unless' («第五十二条の二十八_銀行持株会社である» w «銀行持株会社») («第五十二条の二十八第六項_適用除外» w «銀行持株会社»)

instance (w : «第五十二条の二十八の事実») (p : Ref «民法».«人») :
    Decidable («第五十二条の二十八_適用される銀行持株会社» w p) := by
  unfold «第五十二条の二十八_適用される銀行持株会社»; infer_instance

/-! ## 書類と中間事業年度 -/

/-- 書類が、その銀行持株会社の作成すべきその種類の書類である。 -/
@[provision "52_28/1", term "当該銀行持株会社及びその子会社等につき連結して記載した"
    en "stated on a consolidated basis for the bank holding company and its subsidiaries, etc. (the company's statements of the kind)"]
def «第五十二条の二十八_銀行持株会社の書類» (w : «第五十二条の二十八の事実») («銀行持株会社» : Ref «民法».«人»)
    («書類» : Ref «第五十二条の二十八の書類») (k : «第五十二条の二十八_書類の種類») : Prop :=
  w.«第五十二条の二十八_書類を作成すべき者» «書類» = «銀行持株会社» ∧ w.«第五十二条の二十八_書類の別» «書類» = k

instance (w : «第五十二条の二十八の事実») (p : Ref «民法».«人») (d : Ref «第五十二条の二十八の書類»)
    (k : «第五十二条の二十八_書類の種類») : Decidable («第五十二条の二十八_銀行持株会社の書類» w p d k) := by
  unfold «第五十二条の二十八_銀行持株会社の書類»; infer_instance

/-- 中間事業年度（法第十九条第一項括弧書: 当該事業年度の四月一日から九月三十日までの期間）の末日。y 年四月一日に
始まる事業年度（第五十二条の二十六）の中間事業年度の末日は y 年九月三十日である。 -/
@[provision "52_28/1", term "当該事業年度の中間事業年度" en "the interim business year of the business year (its last day)"]
def «第五十二条の二十八_中間事業年度の末日» (y : Nat) : Date := ⟨y, 9, 30⟩

/-- 第三項: 書類について経過後三月以内の起算となる期間の末日（中間連結貸借対照表等は中間事業年度の末日、
連結貸借対照表等は事業年度の末日）。 -/
@[provision "52_28/3", term "その中間事業年度" "その事業年度" en "the interim business year / the business year (whose end starts the period)"]
def «第五十二条の二十八_書類の末日» (w : «第五十二条の二十八の事実») («書類» : Ref «第五十二条の二十八の書類») :
    Date :=
  match w.«第五十二条の二十八_書類の別» «書類» with
  | .«中間連結貸借対照表等» => «第五十二条の二十八_中間事業年度の末日» (w.«第五十二条の二十八_書類に係る事業年度» «書類»)
  | .«連結貸借対照表等» => «銀行持株会社の事業年度の末日» (w.«第五十二条の二十八_書類に係る事業年度» «書類»)

/-! ## 第一項・第二項 作成 -/

/-- 第一項: 銀行持株会社は、事業年度ごとに、内閣府令で定めるところにより、当該銀行持株会社及びその子会社等
につき連結して記載した当該事業年度の中間事業年度に係る貸借対照表及び損益計算書（中間連結貸借対照表等）を
作成しなければならない（期限の定めのない継続的な義務。特定の者に対して負う義務ではない。）。 -/
@[provision "52_28/1", term "当該事業年度の中間事業年度に係る貸借対照表及び損益計算書（以下この条において「中間連結貸借対照表等」という。）" "を作成しなければならない"
    en "must prepare the interim consolidated balance sheet, etc."]
def «第五十二条の二十八第一項_中間連結貸借対照表等の作成義務» (w : «第五十二条の二十八の事実»)
    («銀行持株会社» : Ref «民法».«人») («書類» : Ref «第五十二条の二十八の書類») :
    Option (Duty «民法».«人» «国家行政組織法».«行政機関») :=
  if «第五十二条の二十八_適用される銀行持株会社» w «銀行持株会社» ∧
      «第五十二条の二十八_銀行持株会社の書類» w «銀行持株会社» «書類» .«中間連結貸借対照表等» then
    some { obligor := .person «銀行持株会社», owedTo := .none, deadline := .continuing }
  else none

/-- 第一項: 銀行持株会社は、事業年度ごとに、内閣府令で定めるところにより、当該銀行持株会社及びその子会社等
につき連結して記載した当該事業年度に係る貸借対照表及び損益計算書（連結貸借対照表等）を作成しなければ
ならない（期限の定めのない継続的な義務。特定の者に対して負う義務ではない。）。 -/
@[provision "52_28/1", term "当該事業年度に係る貸借対照表及び損益計算書（以下この条において「連結貸借対照表等」という。）を作成しなければならない"
    en "must prepare the consolidated balance sheet, etc."]
def «第五十二条の二十八第一項_連結貸借対照表等の作成義務» (w : «第五十二条の二十八の事実»)
    («銀行持株会社» : Ref «民法».«人») («書類» : Ref «第五十二条の二十八の書類») :
    Option (Duty «民法».«人» «国家行政組織法».«行政機関») :=
  if «第五十二条の二十八_適用される銀行持株会社» w «銀行持株会社» ∧
      «第五十二条の二十八_銀行持株会社の書類» w «銀行持株会社» «書類» .«連結貸借対照表等» then
    some { obligor := .person «銀行持株会社», owedTo := .none, deadline := .continuing }
  else none

/-- 第二項: 中間連結貸借対照表等及び連結貸借対照表等は、電磁的記録をもつて作成することができる。その書類を作成した
方法が電磁的記録である（`some true`）。 -/
@[provision "52_28/2", term "中間連結貸借対照表等及び連結貸借対照表等は、電磁的記録をもつて作成することができる"
    en "the interim consolidated balance sheet, etc. and consolidated balance sheet, etc. may be prepared in the form of an electronic or magnetic record (prepared so)"]
def «第五十二条の二十八第二項_電磁的記録をもつて作成した» (w : «第五十二条の二十八の事実»)
    («書類» : Ref «第五十二条の二十八の書類») : Prop :=
  w.«第五十二条の二十八_書類を作成した方法» «書類» = some true

instance (w : «第五十二条の二十八の事実») (d : Ref «第五十二条の二十八の書類») :
    Decidable («第五十二条の二十八第二項_電磁的記録をもつて作成した» w d) := by
  unfold «第五十二条の二十八第二項_電磁的記録をもつて作成した»; infer_instance

/-- 第一項: 書類が内閣府令で定めるところにより作成されている（作成の方法の細目は内閣府令で定める。）。 -/
@[provision "52_28/1", term "内閣府令で定めるところにより" en "as provided by Cabinet Office Order (preparation)" status "delegated"]
def «第五十二条の二十八第一項_内閣府令で定めるところにより作成した» (w : «第五十二条の二十八の事実»)
    («書類» : Ref «第五十二条の二十八の書類») : Prop :=
  w.«第五十二条の二十八_書類を内閣府令で定めるところにより作成した» «書類» = true

instance (w : «第五十二条の二十八の事実») (d : Ref «第五十二条の二十八の書類») :
    Decidable («第五十二条の二十八第一項_内閣府令で定めるところにより作成した» w d) := by
  unfold «第五十二条の二十八第一項_内閣府令で定めるところにより作成した»; infer_instance

/-- 第一項・第二項: 書類を、（書面又は電磁的記録をもつて、）内閣府令で定めるところにより作成した。 -/
@[provision "52_28/1", term "作成し" en "prepared (as provided by Cabinet Office Order)"]
def «第五十二条の二十八_書類を作成した» (w : «第五十二条の二十八の事実») («書類» : Ref «第五十二条の二十八の書類») :
    Prop :=
  match w.«第五十二条の二十八_書類を作成した方法» «書類» with
  | some _ => «第五十二条の二十八第一項_内閣府令で定めるところにより作成した» w «書類»
  | none => False

instance (w : «第五十二条の二十八の事実») (d : Ref «第五十二条の二十八の書類») :
    Decidable («第五十二条の二十八_書類を作成した» w d) := by
  unfold «第五十二条の二十八_書類を作成した»; split <;> infer_instance

/-- 第一項: 書類の作成義務（中間連結貸借対照表等又は連結貸借対照表等）が履行された。 -/
@[provision "52_28/1", term "銀行持株会社は、事業年度ごとに、内閣府令で定めるところにより、当該銀行持株会社及びその子会社等につき連結して記載した当該事業年度の中間事業年度に係る貸借対照表及び損益計算書（以下この条において「中間連結貸借対照表等」という。）並びに当該事業年度に係る貸借対照表及び損益計算書（以下この条において「連結貸借対照表等」という。）を作成しなければならない"
    en "the bank holding company has prepared the interim consolidated and consolidated balance sheets, etc. as required"]
def «第五十二条の二十八第一項の義務を履行した» (w : «第五十二条の二十八の事実») («銀行持株会社» : Ref «民法».«人»)
    («書類» : Ref «第五十二条の二十八の書類») : Prop :=
  (∀ _d ∈ («第五十二条の二十八第一項_中間連結貸借対照表等の作成義務» w «銀行持株会社» «書類»).toList,
    «第五十二条の二十八_書類を作成した» w «書類») ∧
  (∀ _d ∈ («第五十二条の二十八第一項_連結貸借対照表等の作成義務» w «銀行持株会社» «書類»).toList,
    «第五十二条の二十八_書類を作成した» w «書類»)

instance (w : «第五十二条の二十八の事実») (p : Ref «民法».«人») (d : Ref «第五十二条の二十八の書類») :
    Decidable («第五十二条の二十八第一項の義務を履行した» w p d) := by
  unfold «第五十二条の二十八第一項の義務を履行した»; infer_instance

/-! ## 第三項 公告 -/

/-- 第三項: 期間の末日（中間事業年度又は事業年度の末日）の経過後三月以内（末日の翌日から三月の期間）。 -/
@[provision "52_28/3", term "経過後三月以内" en "within three months after the end"]
def «第五十二条の二十八第三項_経過後三月以内» («末日» : Date) : Deadline :=
  .between («末日».addDays 1) (Period.lastDay «末日» (.months 3))

/-- 第三項ただし書: やむを得ない理由により当該三月以内に公告をすることができない（判断を要する。）。 -/
@[provision "52_28/3", term "やむを得ない理由により当該三月以内にこれらの書類の公告をすることができない"
    en "cannot give public notice within the three months for an unavoidable reason" status "open"]
def «第五十二条の二十八第三項_やむを得ない理由により公告をすることができない» (w : «第五十二条の二十八の事実»)
    («書類» : Ref «第五十二条の二十八の書類») : Prop :=
  w.«第五十二条の二十八_やむを得ない理由により三月以内に公告をすることができない» «書類» = true

instance (w : «第五十二条の二十八の事実») (d : Ref «第五十二条の二十八の書類») :
    Decidable («第五十二条の二十八第三項_やむを得ない理由により公告をすることができない» w d) := by
  unfold «第五十二条の二十八第三項_やむを得ない理由により公告をすることができない»; infer_instance

/-- 第三項ただし書: やむを得ない理由により三月以内に公告をすることができない場合には、内閣総理大臣の承認を
受けて、当該公告を延期することができる。延期した公告の期日（延期しないときは none）。 -/
@[provision "52_28/3", term "ただし、やむを得ない理由により当該三月以内にこれらの書類の公告をすることができない場合には、内閣総理大臣の承認を受けて、当該公告を延期することができる"
    en "where public notice cannot be given within the three months for an unavoidable reason, it may be postponed with the approval of the Prime Minister (the postponed date)"]
def «第五十二条の二十八第三項ただし書_延期後の公告の期日» (w : «第五十二条の二十八の事実»)
    («書類» : Ref «第五十二条の二十八の書類») : Option Date :=
  if «第五十二条の二十八第三項_やむを得ない理由により公告をすることができない» w «書類» then
    w.«第五十二条の二十八_内閣総理大臣の承認を受けた延期後の公告の期日» «書類»
  else none

/-- 第三項: 公告の期限。延期したときは延期後の期日まで、そうでなければ末日経過後三月以内。 -/
@[provision "52_28/3", term "銀行持株会社は、内閣府令で定めるところにより、その中間事業年度経過後三月以内に中間連結貸借対照表等を、その事業年度経過後三月以内に連結貸借対照表等を公告しなければならない。ただし、やむを得ない理由により当該三月以内にこれらの書類の公告をすることができない場合には、内閣総理大臣の承認を受けて、当該公告を延期することができる"
    en "the deadline for public notice: within three months, unless postponed under the proviso"]
def «第五十二条の二十八第三項_公告の期限» («末日» : Date) («延期» : Option Date) : Deadline :=
  match «延期» with
  | some e => .onOrBefore e
  | none => «第五十二条の二十八第三項_経過後三月以内» «末日»

/-- 第四項: 公告方法が第五十七条第一号に掲げる方法（時事に関する事項を掲載する日刊新聞紙に掲載する方法）
である銀行持株会社。 -/
@[provision "52_28/4", term "その公告方法が第五十七条第一号に掲げる方法である銀行持株会社"
    en "bank holding company whose method of public notice is that listed in Article 57, item 1"]
def «第五十二条の二十八第四項_公告方法が日刊新聞紙に掲載する方法である銀行持株会社»
    (w : «第五十二条の二十八の事実») («銀行持株会社» : Ref «民法».«人») : Prop :=
  «第五十二条の二十八_適用される銀行持株会社» w «銀行持株会社» ∧
    ∃ m ∈ w.«定款で定めた公告方法» «銀行持株会社», m = .«時事に関する事項を掲載する日刊新聞紙に掲載する方法»

instance (w : «第五十二条の二十八の事実») (p : Ref «民法».«人») :
    Decidable («第五十二条の二十八第四項_公告方法が日刊新聞紙に掲載する方法である銀行持株会社» w p) := by
  unfold «第五十二条の二十八第四項_公告方法が日刊新聞紙に掲載する方法である銀行持株会社»; infer_instance

/-- 第三項: 銀行持株会社（前項の規定にかかわらず要旨の公告で足りる第四項の銀行持株会社を除く。）は、
内閣府令で定めるところにより、その中間事業年度経過後三月以内に中間連結貸借対照表等を公告しなければ
ならない（ただし書による延期があるときは延期後の期日まで。特定の者に対して負う義務ではない。）。 -/
@[provision "52_28/3", term "その中間事業年度経過後三月以内に中間連結貸借対照表等を"
    en "(must give public notice of) the interim consolidated balance sheet, etc. within three months after the interim business year"]
def «第五十二条の二十八第三項_中間連結貸借対照表等の公告義務» (w : «第五十二条の二十八の事実»)
    («銀行持株会社» : Ref «民法».«人») («書類» : Ref «第五十二条の二十八の書類») :
    Option (Duty «民法».«人» «国家行政組織法».«行政機関») :=
  if «第五十二条の二十八_適用される銀行持株会社» w «銀行持株会社» ∧
      ¬ «第五十二条の二十八第四項_公告方法が日刊新聞紙に掲載する方法である銀行持株会社» w «銀行持株会社» ∧
      «第五十二条の二十八_銀行持株会社の書類» w «銀行持株会社» «書類» .«中間連結貸借対照表等» then
    some { obligor := .person «銀行持株会社», owedTo := .none,
           deadline := «第五十二条の二十八第三項_公告の期限» («第五十二条の二十八_書類の末日» w «書類»)
             («第五十二条の二十八第三項ただし書_延期後の公告の期日» w «書類») }
  else none

/-- 第三項: 銀行持株会社（第四項の銀行持株会社を除く。）は、内閣府令で定めるところにより、その事業年度
経過後三月以内に連結貸借対照表等を公告しなければならない（ただし書による延期があるときは延期後の期日まで。
特定の者に対して負う義務ではない。）。 -/
@[provision "52_28/3", term "その事業年度経過後三月以内に連結貸借対照表等を公告しなければならない"
    en "must give public notice of the consolidated balance sheet, etc. within three months after the business year"]
def «第五十二条の二十八第三項_連結貸借対照表等の公告義務» (w : «第五十二条の二十八の事実»)
    («銀行持株会社» : Ref «民法».«人») («書類» : Ref «第五十二条の二十八の書類») :
    Option (Duty «民法».«人» «国家行政組織法».«行政機関») :=
  if «第五十二条の二十八_適用される銀行持株会社» w «銀行持株会社» ∧
      ¬ «第五十二条の二十八第四項_公告方法が日刊新聞紙に掲載する方法である銀行持株会社» w «銀行持株会社» ∧
      «第五十二条の二十八_銀行持株会社の書類» w «銀行持株会社» «書類» .«連結貸借対照表等» then
    some { obligor := .person «銀行持株会社», owedTo := .none,
           deadline := «第五十二条の二十八第三項_公告の期限» («第五十二条の二十八_書類の末日» w «書類»)
             («第五十二条の二十八第三項ただし書_延期後の公告の期日» w «書類») }
  else none

/-- 第三項: 公告が内閣府令で定めるところにより行われている（公告の方法の細目は内閣府令で定める。）。 -/
@[provision "52_28/3", term "内閣府令で定めるところにより" en "as provided by Cabinet Office Order (public notice)" status "delegated"]
def «第五十二条の二十八第三項_内閣府令で定めるところにより公告した» (w : «第五十二条の二十八の事実»)
    («書類» : Ref «第五十二条の二十八の書類») : Prop :=
  w.«第五十二条の二十八_書類を内閣府令で定めるところにより公告した» «書類» = true

instance (w : «第五十二条の二十八の事実») (d : Ref «第五十二条の二十八の書類») :
    Decidable («第五十二条の二十八第三項_内閣府令で定めるところにより公告した» w d) := by
  unfold «第五十二条の二十八第三項_内閣府令で定めるところにより公告した»; infer_instance

/-- 第三項: 書類の全部を、内閣府令で定めるところにより、期限内に公告した。 -/
@[provision "52_28/3", term "経過後三月以内に中間連結貸借対照表等を" "経過後三月以内に連結貸借対照表等を公告し"
    en "has given public notice of the statements within the period"]
def «第五十二条の二十八第三項_書類を期限内に公告した» (dl : Deadline) (w : «第五十二条の二十八の事実»)
    («書類» : Ref «第五十二条の二十八の書類») : Prop :=
  w.«第五十二条の二十八_書類の公告した内容» «書類» = .«書類の全部» ∧
    «第五十二条の二十八第三項_内閣府令で定めるところにより公告した» w «書類» ∧
    ∃ f ∈ (w.«第五十二条の二十八_書類を公告した日» «書類»).toList, dl.metBy f false = true

instance (dl : Deadline) (w : «第五十二条の二十八の事実») (d : Ref «第五十二条の二十八の書類») :
    Decidable («第五十二条の二十八第三項_書類を期限内に公告した» dl w d) := by
  unfold «第五十二条の二十八第三項_書類を期限内に公告した»; infer_instance

/-! ## 第四項 要旨の公告 -/

/-- 第四項後段: 同項ただし書の規定を準用する（一の準用）。 -/
@[provision "52_28/4", term "この場合においては、同項ただし書の規定を準用する"
    en "in this case, the proviso to the same paragraph applies mutatis mutandis", entity]
structure «第五十二条の二十八第四項の準用» where
  deriving Repr, DecidableEq

/-- 第四項後段: 第三項ただし書の規定を準用する。やむを得ない理由により三月以内に要旨の公告をすることが
できない場合には、内閣総理大臣の承認を受けて、当該公告を延期することができる。 -/
@[provision "52_28/4", term "同項ただし書の規定を準用する"
    en "the proviso to the same paragraph applies mutatis mutandis (the postponed date of the summary notice)", applies "52_28/3"]
def «第五十二条の二十八第四項_準用する第三項ただし書_延期後の公告の期日» (w : «第五十二条の二十八の事実»)
    («書類» : Ref «第五十二条の二十八の書類») : Option Date :=
  «第五十二条の二十八第三項ただし書_延期後の公告の期日» w «書類»

/-- 第四項: 前項の規定にかかわらず、公告方法が第五十七条第一号に掲げる方法である銀行持株会社は、内閣府令で
定めるところにより、中間連結貸借対照表等の要旨を（中間事業年度経過後三月以内に）公告することで足りる。 -/
@[provision "52_28/4", term "中間連結貸借対照表等" "の要旨を公告することで足りる"
    en "it suffices to give public notice of a summary of the interim consolidated balance sheet, etc."]
def «第五十二条の二十八第四項_中間連結貸借対照表等の要旨の公告義務» (w : «第五十二条の二十八の事実»)
    («銀行持株会社» : Ref «民法».«人») («書類» : Ref «第五十二条の二十八の書類») :
    Option (Duty «民法».«人» «国家行政組織法».«行政機関») :=
  if «第五十二条の二十八第四項_公告方法が日刊新聞紙に掲載する方法である銀行持株会社» w «銀行持株会社» ∧
      «第五十二条の二十八_銀行持株会社の書類» w «銀行持株会社» «書類» .«中間連結貸借対照表等» then
    some { obligor := .person «銀行持株会社», owedTo := .none,
           deadline := «第五十二条の二十八第三項_公告の期限» («第五十二条の二十八_書類の末日» w «書類»)
             («第五十二条の二十八第四項_準用する第三項ただし書_延期後の公告の期日» w «書類») }
  else none

/-- 第四項: 公告方法が第五十七条第一号に掲げる方法である銀行持株会社は、内閣府令で定めるところにより、
連結貸借対照表等の要旨を（事業年度経過後三月以内に）公告することで足りる。 -/
@[provision "52_28/4", term "連結貸借対照表等の要旨を公告することで足りる"
    en "it suffices to give public notice of a summary of the consolidated balance sheet, etc."]
def «第五十二条の二十八第四項_連結貸借対照表等の要旨の公告義務» (w : «第五十二条の二十八の事実»)
    («銀行持株会社» : Ref «民法».«人») («書類» : Ref «第五十二条の二十八の書類») :
    Option (Duty «民法».«人» «国家行政組織法».«行政機関») :=
  if «第五十二条の二十八第四項_公告方法が日刊新聞紙に掲載する方法である銀行持株会社» w «銀行持株会社» ∧
      «第五十二条の二十八_銀行持株会社の書類» w «銀行持株会社» «書類» .«連結貸借対照表等» then
    some { obligor := .person «銀行持株会社», owedTo := .none,
           deadline := «第五十二条の二十八第三項_公告の期限» («第五十二条の二十八_書類の末日» w «書類»)
             («第五十二条の二十八第四項_準用する第三項ただし書_延期後の公告の期日» w «書類») }
  else none

/-- 第四項: 書類の全部又は要旨を、内閣府令で定めるところにより、期限内に公告した。 -/
@[provision "52_28/4", term "前項の規定にかかわらず、その公告方法が第五十七条第一号に掲げる方法である銀行持株会社は、内閣府令で定めるところにより、中間連結貸借対照表等及び連結貸借対照表等の要旨を公告することで足りる"
    en "has given public notice of (at least) the summary as provided by Cabinet Office Order within the period"]
def «第五十二条の二十八第四項_要旨を期限内に公告した» (dl : Deadline) (w : «第五十二条の二十八の事実»)
    («書類» : Ref «第五十二条の二十八の書類») : Prop :=
  «第五十二条の二十八第三項_内閣府令で定めるところにより公告した» w «書類» ∧
    ∃ f ∈ (w.«第五十二条の二十八_書類を公告した日» «書類»).toList, dl.metBy f false = true

instance (dl : Deadline) (w : «第五十二条の二十八の事実») (d : Ref «第五十二条の二十八の書類») :
    Decidable («第五十二条の二十八第四項_要旨を期限内に公告した» dl w d) := by
  unfold «第五十二条の二十八第四項_要旨を期限内に公告した»; infer_instance

/-! ## 第五項 電磁的方法による措置 -/

/-- 第五項: 措置が内閣府令で定めるところによりとられている（措置の細目は内閣府令で定める。）。 -/
@[provision "52_28/5", term "内閣府令で定めるところにより" en "as provided by Cabinet Office Order (measure)" status "delegated"]
def «第五十二条の二十八第五項_内閣府令で定めるところにより措置をとつた» (w : «第五十二条の二十八の事実»)
    («書類» : Ref «第五十二条の二十八の書類») : Prop :=
  w.«第五十二条の二十八_措置を内閣府令で定めるところによりとつた» «書類» = true

instance (w : «第五十二条の二十八の事実») (d : Ref «第五十二条の二十八の書類») :
    Decidable («第五十二条の二十八第五項_内閣府令で定めるところにより措置をとつた» w d) := by
  unfold «第五十二条の二十八第五項_内閣府令で定めるところにより措置をとつた»; infer_instance

/-- 第五項前段: 前項に規定する銀行持株会社は、内閣府令で定めるところにより、書類の末日（中間事業年度又は
事業年度の末日）の経過後三月以内に、書類の内容である情報を、五年間継続して電磁的方法により不特定多数の者が
提供を受けることができる状態に置く措置をとることができる。その措置をとつた。 -/
@[provision "52_28/5", term "前項に規定する銀行持株会社は、内閣府令で定めるところにより、その中間事業年度経過後三月以内に中間連結貸借対照表等を、その事業年度経過後三月以内に連結貸借対照表等の内容である情報を、五年間継続して電磁的方法により不特定多数の者が提供を受けることができる状態に置く措置をとることができる"
    en "the bank holding company under the preceding paragraph has taken, within three months, the measure making the information available by electronic or magnetic means continuously for five years"]
def «第五十二条の二十八第五項_電磁的方法による措置をとつた» (w : «第五十二条の二十八の事実»)
    («銀行持株会社» : Ref «民法».«人») («書類» : Ref «第五十二条の二十八の書類») : Prop :=
  «第五十二条の二十八第四項_公告方法が日刊新聞紙に掲載する方法である銀行持株会社» w «銀行持株会社» ∧
    «第五十二条の二十八第五項_内閣府令で定めるところにより措置をとつた» w «書類» ∧
    w.«第五十二条の二十八_措置を五年間継続した» «書類» = true ∧
    ∃ f ∈ (w.«第五十二条の二十八_電磁的方法による措置をとつた日» «書類»).toList,
      («第五十二条の二十八第三項_経過後三月以内» («第五十二条の二十八_書類の末日» w «書類»)).metBy f false = true

instance (w : «第五十二条の二十八の事実») (p : Ref «民法».«人») (d : Ref «第五十二条の二十八の書類») :
    Decidable («第五十二条の二十八第五項_電磁的方法による措置をとつた» w p d) := by
  unfold «第五十二条の二十八第五項_電磁的方法による措置をとつた»; infer_instance

/-- 第五項後段: 前段の措置をとつた場合には、第三項の規定による公告をしたものとみなす。書類について、期限内に
公告をした又は公告をしたものとみなされる（第四項の銀行持株会社について）。 -/
@[provision "52_28/5", term "この場合においては、第三項の規定による公告をしたものとみなす"
    en "in this case, the public notice under paragraph 3 is deemed to have been given"]
def «第五十二条の二十八第五項_公告をしたものとみなす» (dl : Deadline) (w : «第五十二条の二十八の事実»)
    («銀行持株会社» : Ref «民法».«人») («書類» : Ref «第五十二条の二十八の書類») : Prop :=
  «第五十二条の二十八第四項_要旨を期限内に公告した» dl w «書類» ∨
    «第五十二条の二十八第五項_電磁的方法による措置をとつた» w «銀行持株会社» «書類»

instance (dl : Deadline) (w : «第五十二条の二十八の事実») (p : Ref «民法».«人») (d : Ref «第五十二条の二十八の書類») :
    Decidable («第五十二条の二十八第五項_公告をしたものとみなす» dl w p d) := by
  unfold «第五十二条の二十八第五項_公告をしたものとみなす»; infer_instance

/-! ## 公告義務の履行 -/

/-- 第三項から第五項まで: 書類の公告義務が履行された（第三項の銀行持株会社は書類の全部を期限内に公告し、
第四項の銀行持株会社は全部若しくは要旨を期限内に公告し、又は第五項の措置をとつた。）。 -/
@[provision "52_28/3", term "銀行持株会社は、内閣府令で定めるところにより、その中間事業年度経過後三月以内に中間連結貸借対照表等を、その事業年度経過後三月以内に連結貸借対照表等を公告しなければならない"
    en "the bank holding company has given public notice of the statements within three months as required"]
def «第五十二条の二十八の公告義務を履行した» (w : «第五十二条の二十八の事実») («銀行持株会社» : Ref «民法».«人»)
    («書類» : Ref «第五十二条の二十八の書類») : Prop :=
  (∀ d ∈ («第五十二条の二十八第三項_中間連結貸借対照表等の公告義務» w «銀行持株会社» «書類»).toList,
    «第五十二条の二十八第三項_書類を期限内に公告した» d.deadline w «書類») ∧
  (∀ d ∈ («第五十二条の二十八第三項_連結貸借対照表等の公告義務» w «銀行持株会社» «書類»).toList,
    «第五十二条の二十八第三項_書類を期限内に公告した» d.deadline w «書類») ∧
  (∀ d ∈ («第五十二条の二十八第四項_中間連結貸借対照表等の要旨の公告義務» w «銀行持株会社» «書類»).toList,
    «第五十二条の二十八第五項_公告をしたものとみなす» d.deadline w «銀行持株会社» «書類») ∧
  (∀ d ∈ («第五十二条の二十八第四項_連結貸借対照表等の要旨の公告義務» w «銀行持株会社» «書類»).toList,
    «第五十二条の二十八第五項_公告をしたものとみなす» d.deadline w «銀行持株会社» «書類»)

instance (w : «第五十二条の二十八の事実») (p : Ref «民法».«人») (d : Ref «第五十二条の二十八の書類») :
    Decidable («第五十二条の二十八の公告義務を履行した» w p d) := by
  unfold «第五十二条の二十八の公告義務を履行した»; infer_instance

end «銀行法»
