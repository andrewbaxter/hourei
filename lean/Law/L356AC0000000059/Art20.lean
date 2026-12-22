import Horei
import Law.L323AC0000000120.Organs
import Law.L356AC0000000059.Art2
import Law.L356AC0000000059.Art14_2
import Law.L356AC0000000059.Art17
import Law.L356AC0000000059.Art57
import Law.L356AC0000000059.Art52_28

/-! # 銀行法 第二十条（貸借対照表等の公告等）

第一項（中間貸借対照表等・貸借対照表等の作成）、第二項（子会社等を有する銀行の中間連結貸借対照表等・
連結貸借対照表等の作成）、第三項（電磁的記録による作成と「電磁的記録」の定義）、第四項（三月以内の公告と、
やむを得ない理由による内閣総理大臣の承認を受けた延期）、第五項（公告方法が第五十七条第一号の方法である
銀行の要旨の公告と第四項ただし書の準用）、第六項（電磁的方法により五年間継続して提供を受けることが
できる状態に置く措置と公告のみなし、「電磁的方法」の定義）、第七項（有価証券報告書提出銀行への適用除外）
を符号化する。

読み方（関係による符号化。`Horei.Relation`）:

* 銀行は人（`Ref «民法».«人»`）であり、銀行であるかは第二条の `«銀行»`、定款で定めた公告方法は第五十七条の
  `«定款で定めた公告方法»`（会社法第二条第三十三号の公告方法）でその人について判断する。
* 一の銀行の一の事業年度に係る中間貸借対照表等、貸借対照表等、中間連結貸借対照表等又は連結貸借対照表等は
  実体（`«第二十条の書類»`）であり、それを作成すべき者、書類の種類、係る事業年度、作成・公告・延期・措置の
  事実はその書類の事実である（旧符号化は一の事業年度の事実の記録に四つの書類の記録と関係者を持たせ、措置を
  書類の中の記録で問うていた。）。規定は銀行と書類を受け取り、書類がその銀行の作成すべきその種類の書類で
  あるかを確かめる。義務は銀行が負い、特定の者に対して負うものではない（`.none`）。
* 「子会社等」は第十四条の二第二号の `«第十四条の二の子会社等»`（その一覧 `«第十四条の二の子会社等の一覧»`）で
  判定する（状況は第十四条の二の事実を拡張する。）。
* 事業年度（第十七条: 四月一日から翌年三月三十一日まで）は四月一日の属する年で特定し、その経過する日を
  第十七条の `«銀行の事業年度の末日»` とする。中間事業年度（第十九条第一項括弧書: 当該事業年度の四月一日から
  九月三十日まで）の経過する日は九月三十日とする（`«第二十条第四項_期間の末日»`）。
* 書類を作成した方式は、第三項括弧書の「人の知覚によつては認識することができない方式」の記録（電磁的記録の
  候補）と、人の知覚によつて認識することができる方式（書面）とに分ける。公告した内容は、要旨を公告したか
  （第五項）で表す。
* 作成の義務は期限の定めがないので `.continuing` とし、作成したかを書類の事実とする（作成の方法は内閣府令で
  定める。）。公告の義務は、中間事業年度又は事業年度の経過後（末日の翌日）から三月以内の期間とする。
  承認を受けて延期したときは、延期後の期限を本条は定めないので `.continuing` とする。
* 第七項の「金融商品取引法第二十四条第一項の規定により有価証券報告書を内閣総理大臣に提出しなければ
  ならない」は未符号化であり、第五十二条の二十八の PLACEHOLDER
  `«金融商品取引法第二十四条第一項_有価証券報告書を提出しなければならない»` を同じ人について用いる（状況は
  第五十二条の二十八の事実を拡張する。）。各項の規定は、銀行であつて `«第二十条第七項_前各項の規定を適用しない»`
  に当たらない者に適用する。
* 「経過後三月以内」（末日の翌日から三月）は第五十二条の二十八の `«第五十二条の二十八第三項_経過後三月以内»` を
  用いる（同じ期間の計算である。）。
* 罰則は罰則の各条で符号化する。
-/

-- lint: allow party 20/2 本項の「当該銀行」は同項冒頭の「子会社等を有する」銀行を指し返すだけで、«第三十七条_事項に係る銀行»（第三十七条の認可事項の決議・合併の当事者である銀行）とは無関係。

open Horei

namespace «銀行法»

instrument "356AC0000000059" "356AC0000000059_20260812_508AC0000000064" "法律" "銀行法"

/-! ## 事実 -/

/-- 第三項: 書類を作成する方式。 -/
@[provision "20/3", term "方式" en "form"]
inductive «第二十条_作成の方式» where
  /-- 人の知覚によつて認識することができる方式（書面）で作成する。 -/
  | «書面»
  /-- 電子的方式、磁気的方式その他人の知覚によつては認識することができない方式で作られる記録をもつて作成する
  （その記録が電子計算機による情報処理の用に供されるものとして内閣府令で定めるものであるかは、書類の事実
  `«第二十条_書類が電子計算機による情報処理の用に供されるものとして内閣府令で定めるものである»` による。第三項の
  定義はいずれも書類の事実から判断する。）。 -/
  | «電子的方式等で作られる記録»
  deriving Repr, DecidableEq
attribute [provision "20/3", term "人の知覚によつては認識することができ" en "can be perceived by human senses (writing)"] «銀行法».«第二十条_作成の方式».«書面»
attribute [provision "20/3", term "電子的方式、磁気的方式その他人の知覚によつては認識することができない方式で作られる記録" en "record made in an electronic form, a magnetic form or any other form not perceivable by human senses"] «銀行法».«第二十条_作成の方式».«電子的方式等で作られる記録»

/-- 第一項〜第三項: 書類の種類。 -/
@[provision "20/3", term "中間貸借対照表等、貸借対照表等、中間連結貸借対照表等及び連結貸借対照表等" en "the interim balance sheet, etc., the balance sheet, etc., the interim consolidated balance sheet, etc. and the consolidated balance sheet, etc."]
inductive «第二十条_書類の種類» where
  /-- 第一項: 当該事業年度の中間事業年度に係る貸借対照表及び損益計算書（中間貸借対照表等）。 -/
  | «中間貸借対照表等»
  /-- 第一項: 当該事業年度に係る貸借対照表及び損益計算書（貸借対照表等）。 -/
  | «貸借対照表等»
  /-- 第二項: 当該銀行及び子会社等につき連結して記載した中間事業年度に係る貸借対照表及び損益計算書
  （中間連結貸借対照表等）。 -/
  | «中間連結貸借対照表等»
  /-- 第二項: 当該銀行及び子会社等につき連結して記載した当該事業年度に係る貸借対照表及び損益計算書
  （連結貸借対照表等）。 -/
  | «連結貸借対照表等»
  deriving Repr, DecidableEq
attribute [provision "20/1", term "当該事業年度の中間事業年度に係る貸借対照表及び損益計算書（以下この条において「中間貸借対照表等」という" en "balance sheet and profit and loss statement for the interim business year of the business year (\"interim balance sheet, etc.\")"] «銀行法».«第二十条_書類の種類».«中間貸借対照表等»
attribute [provision "20/1", term "当該事業年度に係る貸借対照表及び損益計算書（以下この条において「貸借対照表等」という" en "balance sheet and profit and loss statement for the business year (\"balance sheet, etc.\")"] «銀行法».«第二十条_書類の種類».«貸借対照表等»
attribute [provision "20/2", term "当該銀行及び当該子会社等につき連結して記載した当該事業年度の中間事業年度に係る貸借対照表及び損益計算書（以下この条において「中間連結貸借対照表等」という" en "balance sheet and profit and loss statement for the interim business year, consolidating the bank and its subsidiaries, etc. (\"interim consolidated balance sheet, etc.\")"] «銀行法».«第二十条_書類の種類».«中間連結貸借対照表等»
attribute [provision "20/2", term "当該事業年度に係る貸借対照表及び損益計算書（以下この条において「連結貸借対照表等」という" en "consolidated balance sheet and profit and loss statement for the business year (\"consolidated balance sheet, etc.\")"] «銀行法».«第二十条_書類の種類».«連結貸借対照表等»

/-- 第一項・第二項: 一の銀行の一の事業年度に係る中間貸借対照表等、貸借対照表等、中間連結貸借対照表等又は
連結貸借対照表等。 -/
@[provision "20/4", term "これらの書類" en "these documents", entity]
structure «第二十条の書類» where
  deriving Repr, DecidableEq

/-- 第二十条の判断に必要な、銀行（その公告方法、子会社等、有価証券報告書の提出義務）と、その書類の作成・公告・
措置に関する事実。 -/
@[provision "20", situation]
structure «第二十条の事実» extends «第五十二条の二十八の事実», «第十四条の二の銀行の事実» where
  /-- 第一項・第二項: その書類を作成すべき銀行。 -/
  «第二十条_書類を作成すべき者» : Ref «第二十条の書類» → Ref «民法».«人»
  /-- 第一項・第二項: その書類の種類。 -/
  «第二十条_書類の別» : Ref «第二十条の書類» → «第二十条_書類の種類»
  /-- その書類に係る事業年度（第十七条: 四月一日から翌年三月三十一日まで）の四月一日の属する年。 -/
  «第二十条_事業年度の四月一日の属する年» : Ref «第二十条の書類» → Nat
  /-- 第一項・第二項: 内閣府令で定めるところにより当該書類を作成したか。 -/
  «第二十条_書類を内閣府令で定めるところにより作成した» : Ref «第二十条の書類» → Bool
  /-- 第三項: 当該書類を作成した方式。 -/
  «第二十条_書類を作成した方式» : Ref «第二十条の書類» → «第二十条_作成の方式»
  /-- 第三項括弧書: 当該書類の記録が、電子計算機による情報処理の用に供されるものとして内閣府令で定めるものであるか
  （委任事項。電子的方式等で作られる記録である場合に限つて問う。）。 -/
  «第二十条_書類が電子計算機による情報処理の用に供されるものとして内閣府令で定めるものである» : Ref «第二十条の書類» → Bool
  /-- 第四項・第五項: 当該書類を公告した日（公告していなければ none）。 -/
  «第二十条_書類を公告した日» : Ref «第二十条の書類» → Option Date
  /-- 第五項: 当該書類の要旨（全部でなく）を公告したか。 -/
  «第二十条_要旨を公告した» : Ref «第二十条の書類» → Bool
  /-- 第四項・第五項: 公告が内閣府令で定めるところによるか。 -/
  «第二十条_公告が内閣府令で定めるところによる» : Ref «第二十条の書類» → Bool
  /-- 第四項ただし書: やむを得ない理由により三月以内に当該書類の公告をすることができないか。 -/
  «第二十条_やむを得ない理由により三月以内に公告をすることができない» : Ref «第二十条の書類» → Bool
  /-- 第四項ただし書: 当該公告の延期について内閣総理大臣の承認を受けたか。 -/
  «第二十条_公告の延期について内閣総理大臣の承認を受けた» : Ref «第二十条の書類» → Bool
  /-- 第六項: 当該書類の内容である情報を不特定多数の者が提供を受けることができる状態に置く措置をとつた日
  （とつていなければ none）。 -/
  «第二十条_措置をとつた日» : Ref «第二十条の書類» → Option Date
  /-- 第六項: 当該措置が電子情報処理組織を使用する方法その他の情報通信の技術を利用する方法であつて内閣府令で
  定めるものによるか。 -/
  «第二十条_措置の方法が内閣府令で定める情報通信の技術を利用する方法である» : Ref «第二十条の書類» → Bool
  /-- 第六項: 当該措置を五年間継続してとるか。 -/
  «第二十条_措置を五年間継続してとる» : Ref «第二十条の書類» → Bool
  /-- 第六項: 当該措置が内閣府令で定めるところによるか。 -/
  «第二十条_措置が内閣府令で定めるところによる» : Ref «第二十条の書類» → Bool
attribute [provision "20/1", term "銀行は" en "a bank (that prepares the documents)"] «銀行法».«第二十条の事実».«第二十条_書類を作成すべき者»
attribute [provision "20/5", term "中間貸借対照表等、貸借対照表等、中間連結対照表等及び連結貸借対照表等" en "which of the interim balance sheet, etc., the balance sheet, etc., the interim consolidated balance sheet, etc. and the consolidated balance sheet, etc. the document is"] «銀行法».«第二十条の事実».«第二十条_書類の別»
attribute [provision "20/1", term "事業年度ごとに" en "for each business year"] «銀行法».«第二十条の事実».«第二十条_事業年度の四月一日の属する年»
attribute [provision "20/1", term "内閣府令で定めるところにより" en "as provided by Cabinet Office Order"] «銀行法».«第二十条の事実».«第二十条_書類を内閣府令で定めるところにより作成した»
attribute [provision "20/3", term "中間貸借対照表等、貸借対照表等、中間連結貸借対照表等及び連結貸借対照表等は、電磁的記録（電子的方式、磁気的方式その他人の知覚によつては認識することができない方式で作られる記録であつて、電子計算機による情報処理の用に供されるものとして内閣府令で定めるものをいう。以下同じ。）をもつて作成" en "the documents are prepared by electronic or magnetic record (the form in which they were prepared)"] «銀行法».«第二十条の事実».«第二十条_書類を作成した方式»attribute [provision "20/3", term "電子計算機による情報処理の用に供されるものとして内閣府令で定めるもの" en "specified by Cabinet Office Order as one used in information processing by computers" status "delegated"] «銀行法».«第二十条の事実».«第二十条_書類が電子計算機による情報処理の用に供されるものとして内閣府令で定めるものである»

attribute [provision "20/4", term "公告" en "public notice"] «銀行法».«第二十条の事実».«第二十条_書類を公告した日»
attribute [provision "20/5", term "要旨を公告" en "give public notice of the summary"] «銀行法».«第二十条の事実».«第二十条_要旨を公告した»
attribute [provision "20/4", term "内閣府令で定めるところにより" en "as provided by Cabinet Office Order"] «銀行法».«第二十条の事実».«第二十条_公告が内閣府令で定めるところによる»
attribute [provision "20/4", term "やむを得ない理由により当該三月以内にこれらの書類の公告をすることができない" en "is unable, for unavoidable reasons, to give public notice of these documents within the three months"] «銀行法».«第二十条の事実».«第二十条_やむを得ない理由により三月以内に公告をすることができない»
attribute [provision "20/4", term "内閣総理大臣の承認を受け" en "obtain the approval of the Prime Minister"] «銀行法».«第二十条の事実».«第二十条_公告の延期について内閣総理大臣の承認を受けた»
attribute [provision "20/6", term "不特定多数の者が提供を受けることができる状態に置く措置をと" en "take a measure to put (the information) in a state where many and unspecified persons can receive it"] «銀行法».«第二十条の事実».«第二十条_措置をとつた日»
attribute [provision "20/6", term "電磁的方法（電子情報処理組織を使用する方法その他の情報通信の技術を利用する方法であつて内閣府令で定めるものをいう。以下同じ。）" en "electronic or magnetic means (a method using an electronic data processing system or any other method using information and communications technology, as specified by Cabinet Office Order)"] «銀行法».«第二十条の事実».«第二十条_措置の方法が内閣府令で定める情報通信の技術を利用する方法である»
attribute [provision "20/6", term "五年間継続して" en "continuously for five years"] «銀行法».«第二十条の事実».«第二十条_措置を五年間継続してとる»
attribute [provision "20/6", term "内閣府令で定めるところにより" en "as provided by Cabinet Office Order"] «銀行法».«第二十条の事実».«第二十条_措置が内閣府令で定めるところによる»

/-! ## 第七項 適用除外 -/

/-- 第七項: 金融商品取引法第二十四条第一項の規定により有価証券報告書を内閣総理大臣に提出しなければならない
銀行については、前各項の規定は、適用しない。 -/
@[provision "20/7", term "金融商品取引法第二十四条第一項（有価証券報告書の提出）の規定により有価証券報告書を内閣総理大臣に提出しなければならない銀行については、前各項の規定は、適用しない" en "Paragraphs 1 to 6 do not apply to a bank that is required to submit an annual securities report to the Prime Minister under Article 24(1) of the Financial Instruments and Exchange Act"]
def «第二十条第七項_前各項の規定を適用しない» (w : «第二十条の事実») («銀行» : Ref «民法».«人») : Prop :=
  «銀行法».«銀行» w.«to銀行の事実» «銀行» ∧
    «金融商品取引法第二十四条第一項_有価証券報告書を提出しなければならない» w.«to第五十二条の二十八の事実» «銀行»

instance (w : «第二十条の事実») (p : Ref «民法».«人») : Decidable («第二十条第七項_前各項の規定を適用しない» w p) := by
  unfold «第二十条第七項_前各項の規定を適用しない»; infer_instance

/-! ## 第一項 -/

/-- 第一項: 銀行は、事業年度ごとに、内閣府令で定めるところにより、当該事業年度の中間事業年度に係る
貸借対照表及び損益計算書（中間貸借対照表等）を作成しなければならない（期限の定めがない。特定の者に対して
負う義務ではない。第七項の銀行を除く。）。 -/
@[provision "20/1", term "銀行は、事業年度ごとに、内閣府令で定めるところにより、当該事業年度の中間事業年度に係る貸借対照表及び損益計算書（以下この条において「中間貸借対照表等」という。）" "を作成しなければならない" en "a bank must, for each business year, prepare as provided by Cabinet Office Order the interim balance sheet, etc."]
def «第二十条第一項_中間貸借対照表等の作成義務» (w : «第二十条の事実») («銀行» : Ref «民法».«人»)
    («書類» : Ref «第二十条の書類») : Option (Duty «民法».«人» «国家行政組織法».«行政機関») :=
  if unless' («銀行法».«銀行» w.«to銀行の事実» «銀行») («第二十条第七項_前各項の規定を適用しない» w «銀行») ∧
      w.«第二十条_書類を作成すべき者» «書類» = «銀行» ∧ w.«第二十条_書類の別» «書類» = .«中間貸借対照表等» then
    some { obligor := .person «銀行», owedTo := .none, deadline := .continuing }
  else none

/-- 第一項: 銀行は、事業年度ごとに、内閣府令で定めるところにより、当該事業年度に係る貸借対照表及び
損益計算書（貸借対照表等）を作成しなければならない（期限の定めがない。特定の者に対して負う義務ではない。）。 -/
@[provision "20/1", term "銀行は、事業年度ごとに、内閣府令で定めるところにより、" "当該事業年度に係る貸借対照表及び損益計算書（以下この条において「貸借対照表等」という。）を作成しなければならない" en "a bank must, for each business year, prepare as provided by Cabinet Office Order the balance sheet, etc."]
def «第二十条第一項_貸借対照表等の作成義務» (w : «第二十条の事実») («銀行» : Ref «民法».«人»)
    («書類» : Ref «第二十条の書類») : Option (Duty «民法».«人» «国家行政組織法».«行政機関») :=
  if unless' («銀行法».«銀行» w.«to銀行の事実» «銀行») («第二十条第七項_前各項の規定を適用しない» w «銀行») ∧
      w.«第二十条_書類を作成すべき者» «書類» = «銀行» ∧ w.«第二十条_書類の別» «書類» = .«貸借対照表等» then
    some { obligor := .person «銀行», owedTo := .none, deadline := .continuing }
  else none

/-! ## 第二項 -/

/-- 第二項: 銀行が子会社等（第十四条の二第二号）を有する場合。 -/
@[provision "20/2", term "銀行が子会社等を有する場合" en "where a bank has subsidiaries, etc."]
def «第二十条第二項_子会社等を有する銀行» (w : «第二十条の事実») («銀行» : Ref «民法».«人») : Prop :=
  «銀行法».«銀行» w.«to銀行の事実» «銀行» ∧
    ∃ c ∈ «第十四条の二の子会社等の一覧» w.«to第十四条の二の銀行の事実» «銀行», c ≠ «銀行»

instance (w : «第二十条の事実») (p : Ref «民法».«人») : Decidable («第二十条第二項_子会社等を有する銀行» w p) := by
  unfold «第二十条第二項_子会社等を有する銀行»; infer_instance

/-- 第二項: 銀行が子会社等を有する場合には、当該銀行は、事業年度ごとに、中間貸借対照表等及び貸借対照表等の
ほか、内閣府令で定めるところにより、当該銀行及び当該子会社等につき連結して記載した当該事業年度の中間事業
年度に係る貸借対照表及び損益計算書（中間連結貸借対照表等）を作成しなければならない。 -/
@[provision "20/2", term "銀行が子会社等を有する場合には、当該銀行は、事業年度ごとに、中間貸借対照表等及び貸借対照表等のほか、内閣府令で定めるところにより、当該銀行及び当該子会社等につき連結して記載した当該事業年度の中間事業年度に係る貸借対照表及び損益計算書（以下この条において「中間連結貸借対照表等」という。）" "を作成しなければならない" en "where a bank has subsidiaries, etc., the bank must, for each business year, prepare the interim consolidated balance sheet, etc."]
def «第二十条第二項_中間連結貸借対照表等の作成義務» (w : «第二十条の事実») («銀行» : Ref «民法».«人»)
    («書類» : Ref «第二十条の書類») : Option (Duty «民法».«人» «国家行政組織法».«行政機関») :=
  if «第二十条第二項_子会社等を有する銀行» w «銀行» ∧ ¬ «第二十条第七項_前各項の規定を適用しない» w «銀行» ∧
      w.«第二十条_書類を作成すべき者» «書類» = «銀行» ∧ w.«第二十条_書類の別» «書類» = .«中間連結貸借対照表等» then
    some { obligor := .person «銀行», owedTo := .none, deadline := .continuing }
  else none

/-- 第二項: 子会社等を有する銀行は、事業年度ごとに、内閣府令で定めるところにより、当該銀行及び当該子会社等に
つき連結して記載した当該事業年度に係る貸借対照表及び損益計算書（連結貸借対照表等）を作成しなければならない。 -/
@[provision "20/2", term "銀行が子会社等を有する場合には、当該銀行は、事業年度ごとに、中間貸借対照表等及び貸借対照表等のほか、内閣府令で定めるところにより" "当該事業年度に係る貸借対照表及び損益計算書（以下この条において「連結貸借対照表等」という。）を作成しなければならない" en "where a bank has subsidiaries, etc., the bank must, for each business year, prepare the consolidated balance sheet, etc."]
def «第二十条第二項_連結貸借対照表等の作成義務» (w : «第二十条の事実») («銀行» : Ref «民法».«人»)
    («書類» : Ref «第二十条の書類») : Option (Duty «民法».«人» «国家行政組織法».«行政機関») :=
  if «第二十条第二項_子会社等を有する銀行» w «銀行» ∧ ¬ «第二十条第七項_前各項の規定を適用しない» w «銀行» ∧
      w.«第二十条_書類を作成すべき者» «書類» = «銀行» ∧ w.«第二十条_書類の別» «書類» = .«連結貸借対照表等» then
    some { obligor := .person «銀行», owedTo := .none, deadline := .continuing }
  else none

/-! ## 第三項 -/

/-- 第三項括弧書: 「電磁的記録」とは、電子的方式、磁気的方式その他人の知覚によつては認識することができない
方式で作られる記録であつて、電子計算機による情報処理の用に供されるものとして内閣府令で定めるものをいう。 -/
@[provision "20/3", term "電磁的記録（電子的方式、磁気的方式その他人の知覚によつては認識することができない方式で作られる記録であつて、電子計算機による情報処理の用に供されるものとして内閣府令で定めるものをいう。以下同じ。）" en "electronic or magnetic record (a record made in an electronic form, a magnetic form or any other form not perceivable by human senses, which is used in information processing by computers and specified by Cabinet Office Order)" status "delegated"]
def «第二十条第三項_電磁的記録» (w : «第二十条の事実») («書類» : Ref «第二十条の書類») : Prop :=
  w.«第二十条_書類を作成した方式» «書類» = .«電子的方式等で作られる記録» ∧
  w.«第二十条_書類が電子計算機による情報処理の用に供されるものとして内閣府令で定めるものである» «書類» = true

instance (w : «第二十条の事実») (d : Ref «第二十条の書類») : Decidable («第二十条第三項_電磁的記録» w d) := by
  unfold «第二十条第三項_電磁的記録»; infer_instance

/-- 第三項: 中間貸借対照表等、貸借対照表等、中間連結貸借対照表等及び連結貸借対照表等は、電磁的記録をもつて
作成することができる。書類が書面又は電磁的記録をもつて作成されている。 -/
@[provision "20/3", term "中間貸借対照表等、貸借対照表等、中間連結貸借対照表等及び連結貸借対照表等は、電磁的記録（電子的方式、磁気的方式その他人の知覚によつては認識することができない方式で作られる記録であつて、電子計算機による情報処理の用に供されるものとして内閣府令で定めるものをいう。以下同じ。）をもつて作成することができる" en "the interim balance sheet, etc., the balance sheet, etc., the interim consolidated balance sheet, etc. and the consolidated balance sheet, etc. may be prepared by electronic or magnetic record"]
def «第二十条第三項_作成することができる方式» (w : «第二十条の事実») («書類» : Ref «第二十条の書類») : Prop :=
  w.«第二十条_書類を作成した方式» «書類» = .«書面» ∨ «第二十条第三項_電磁的記録» w «書類»

instance (w : «第二十条の事実») (d : Ref «第二十条の書類») : Decidable («第二十条第三項_作成することができる方式» w d) := by
  unfold «第二十条第三項_作成することができる方式»; infer_instance

/-- 第一項: 作成の義務が生ずるときは、書類を内閣府令で定めるところにより、書面又は電磁的記録（第三項）をもつて
作成した。 -/
@[provision "20/1"]
def «第二十条第一項の義務を満たす» (w : «第二十条の事実») («銀行» : Ref «民法».«人»)
    («書類» : Ref «第二十条の書類») : Prop :=
  ((«第二十条第一項_中間貸借対照表等の作成義務» w «銀行» «書類»).isSome = true ∨
      («第二十条第一項_貸借対照表等の作成義務» w «銀行» «書類»).isSome = true) →
    w.«第二十条_書類を内閣府令で定めるところにより作成した» «書類» = true ∧
      «第二十条第三項_作成することができる方式» w «書類»

instance (w : «第二十条の事実») (p : Ref «民法».«人») (d : Ref «第二十条の書類») :
    Decidable («第二十条第一項の義務を満たす» w p d) := by
  unfold «第二十条第一項の義務を満たす»; infer_instance

/-- 第二項: 作成の義務が生ずるときは、書類を内閣府令で定めるところにより、書面又は電磁的記録（第三項）をもつて
作成した。 -/
@[provision "20/2"]
def «第二十条第二項の義務を満たす» (w : «第二十条の事実») («銀行» : Ref «民法».«人»)
    («書類» : Ref «第二十条の書類») : Prop :=
  ((«第二十条第二項_中間連結貸借対照表等の作成義務» w «銀行» «書類»).isSome = true ∨
      («第二十条第二項_連結貸借対照表等の作成義務» w «銀行» «書類»).isSome = true) →
    w.«第二十条_書類を内閣府令で定めるところにより作成した» «書類» = true ∧
      «第二十条第三項_作成することができる方式» w «書類»

instance (w : «第二十条の事実») (p : Ref «民法».«人») (d : Ref «第二十条の書類») :
    Decidable («第二十条第二項の義務を満たす» w p d) := by
  unfold «第二十条第二項の義務を満たす»; infer_instance

/-! ## 第四項 -/

/-- 第四項ただし書: やむを得ない理由により当該三月以内にこれらの書類の公告をすることができない（判断を要する
事項）。 -/
@[provision "20/4", term "やむを得ない理由により当該三月以内にこれらの書類の公告をすることができない" en "is unable, for unavoidable reasons, to give public notice of these documents within the three months" status "open"]
def «第二十条第四項_やむを得ない理由により公告をすることができない» (w : «第二十条の事実»)
    («書類» : Ref «第二十条の書類») : Prop :=
  w.«第二十条_やむを得ない理由により三月以内に公告をすることができない» «書類» = true

instance (w : «第二十条の事実») (d : Ref «第二十条の書類») :
    Decidable («第二十条第四項_やむを得ない理由により公告をすることができない» w d) := by
  unfold «第二十条第四項_やむを得ない理由により公告をすることができない»; infer_instance

/-- 第四項ただし書: やむを得ない理由により当該三月以内にこれらの書類の公告をすることができない場合には、
内閣総理大臣の承認を受けて、当該公告を延期することができる。 -/
@[provision "20/4", term "ただし、やむを得ない理由により当該三月以内にこれらの書類の公告をすることができない場合には、内閣総理大臣の承認を受けて、当該公告を延期することができる" en "however, where it is unable, for unavoidable reasons, to give public notice of these documents within the three months, it may postpone the public notice with the approval of the Prime Minister"]
def «第二十条第四項ただし書_公告を延期した» (w : «第二十条の事実») («書類» : Ref «第二十条の書類») : Prop :=
  «第二十条第四項_やむを得ない理由により公告をすることができない» w «書類» ∧
    w.«第二十条_公告の延期について内閣総理大臣の承認を受けた» «書類» = true

instance (w : «第二十条の事実») (d : Ref «第二十条の書類») :
    Decidable («第二十条第四項ただし書_公告を延期した» w d) := by
  unfold «第二十条第四項ただし書_公告を延期した»; infer_instance

/-! ## 第五項 -/

/-- 第五項: その公告方法（会社法第二条第三十三号に規定する公告方法）が第五十七条第一号に掲げる方法
（時事に関する事項を掲載する日刊新聞紙に掲載する方法）である銀行（第七項の銀行を除く。）。 -/
@[provision "20/5", term "その公告方法（会社法第二条第三十三号（定義）に規定する公告方法をいう。以下同じ。）が第五十七条第一号に掲げる方法である銀行" en "a bank whose method of public notice (as defined in Article 2(33) of the Companies Act) is the method listed in Article 57(1)"]
def «第二十条第五項に規定する銀行» (w : «第二十条の事実») («銀行» : Ref «民法».«人») : Prop :=
  unless' («銀行法».«銀行» w.«to銀行の事実» «銀行») («第二十条第七項_前各項の規定を適用しない» w «銀行») ∧
    ∃ m ∈ w.«定款で定めた公告方法» «銀行», m = .«時事に関する事項を掲載する日刊新聞紙に掲載する方法»

instance (w : «第二十条の事実») (p : Ref «民法».«人») : Decidable («第二十条第五項に規定する銀行» w p) := by
  unfold «第二十条第五項に規定する銀行»; infer_instance

/-- 第五項後段: この場合においては、第四項ただし書の規定を準用する。 -/
@[provision "20/5", term "この場合においては、同項ただし書の規定を準用する" en "in this case, the proviso to the preceding paragraph applies mutatis mutandis", entity]
structure «第二十条第五項の準用» where
  deriving Repr, DecidableEq

/-- 第五項後段: 準用する第四項ただし書により、やむを得ない理由により三月以内に要旨の公告をすることができない
場合には、内閣総理大臣の承認を受けて、当該公告を延期することができる。 -/
@[provision "20/5", applies "20/4", term "同項ただし書の規定を準用する" en "the proviso to the preceding paragraph applies mutatis mutandis"]
def «第二十条第五項後段_要旨の公告を延期した» (w : «第二十条の事実») («書類» : Ref «第二十条の書類») : Prop :=
  «第二十条第四項ただし書_公告を延期した» w «書類»

instance (w : «第二十条の事実») (d : Ref «第二十条の書類») :
    Decidable («第二十条第五項後段_要旨の公告を延期した» w d) := by
  unfold «第二十条第五項後段_要旨の公告を延期した»; infer_instance

/-- 第五項前段: 前項の規定にかかわらず、第五項に規定する銀行は、内閣府令で定めるところにより、書類の要旨を
公告することで足りる。公告した内容が足りる（書類の全部、又は第五項に規定する銀行にあつては要旨）。 -/
@[provision "20/5", term "前項の規定にかかわらず、その公告方法（会社法第二条第三十三号（定義）に規定する公告方法をいう。以下同じ。）が第五十七条第一号に掲げる方法である銀行は、内閣府令で定めるところにより、中間貸借対照表等、貸借対照表等、中間連結対照表等及び連結貸借対照表等の要旨を公告することで足りる" en "notwithstanding the preceding paragraph, a bank whose method of public notice is the method listed in Article 57(1) need only give public notice of the summary of the documents, as provided by Cabinet Office Order"]
def «第二十条第五項_公告した内容が足りる» (w : «第二十条の事実») («銀行» : Ref «民法».«人»)
    («書類» : Ref «第二十条の書類») : Prop :=
  w.«第二十条_要旨を公告した» «書類» = false ∨
    («第二十条第五項に規定する銀行» w «銀行» ∧ w.«第二十条_要旨を公告した» «書類» = true)

instance (w : «第二十条の事実») (p : Ref «民法».«人») (d : Ref «第二十条の書類») :
    Decidable («第二十条第五項_公告した内容が足りる» w p d) := by
  unfold «第二十条第五項_公告した内容が足りる»; infer_instance

/-! ## 第四項 公告の義務 -/

/-- 第四項: 書類の期間が経過する日（中間貸借対照表等・中間連結貸借対照表等にあつては中間事業年度（第十九条
第一項括弧書: 当該事業年度の四月一日から九月三十日まで）の末日、その他の書類にあつては事業年度（第十七条）の
末日）。 -/
@[provision "20/4", term "その中間事業年度経過" "その事業年度経過" en "the elapse of the interim business year or of the business year"]
def «第二十条第四項_期間の末日» (w : «第二十条の事実») («書類» : Ref «第二十条の書類») : Date :=
  match w.«第二十条_書類の別» «書類» with
  | .«中間貸借対照表等» => ⟨w.«第二十条_事業年度の四月一日の属する年» «書類», 9, 30⟩
  | .«中間連結貸借対照表等» => ⟨w.«第二十条_事業年度の四月一日の属する年» «書類», 9, 30⟩
  | .«貸借対照表等» => «銀行の事業年度の末日» (w.«第二十条_事業年度の四月一日の属する年» «書類»)
  | .«連結貸借対照表等» => «銀行の事業年度の末日» (w.«第二十条_事業年度の四月一日の属する年» «書類»)

/-- 第四項: 公告の期限。経過後三月以内。承認を受けて延期したとき（第五項に規定する銀行にあつては、同項において
準用する第四項ただし書による。）は、延期後の期限を本条は定めないので期限の定めのない義務とする。 -/
@[provision "20/4", term "その中間事業年度経過後三月以内" "その事業年度経過後三月以内" en "within three months after the elapse of the interim business year or of the business year"]
def «第二十条第四項_公告の期限» (w : «第二十条の事実») («銀行» : Ref «民法».«人») («書類» : Ref «第二十条の書類») :
    Deadline :=
  if (if «第二十条第五項に規定する銀行» w «銀行» then «第二十条第五項後段_要旨の公告を延期した» w «書類»
      else «第二十条第四項ただし書_公告を延期した» w «書類») then .continuing
  else «第五十二条の二十八第三項_経過後三月以内» («第二十条第四項_期間の末日» w «書類»)

/-- 第四項: 銀行は、内閣府令で定めるところにより、その中間事業年度経過後三月以内に中間貸借対照表等を公告
しなければならない（特定の者に対して負う義務ではない。）。 -/
@[provision "20/4", term "銀行は、内閣府令で定めるところにより、その中間事業年度経過後三月以内に中間貸借対照表等" "公告しなければならない" en "a bank must, as provided by Cabinet Office Order, give public notice of the interim balance sheet, etc. within three months after the elapse of the interim business year"]
def «第二十条第四項_中間貸借対照表等の公告義務» (w : «第二十条の事実») («銀行» : Ref «民法».«人»)
    («書類» : Ref «第二十条の書類») : Option (Duty «民法».«人» «国家行政組織法».«行政機関») :=
  if («第二十条第一項_中間貸借対照表等の作成義務» w «銀行» «書類»).isSome then
    some { obligor := .person «銀行», owedTo := .none, deadline := «第二十条第四項_公告の期限» w «銀行» «書類» }
  else none

/-- 第四項: 銀行は、その中間事業年度経過後三月以内に中間連結貸借対照表等を公告しなければならない（中間連結
貸借対照表等を作成すべき銀行に限る。）。 -/
@[provision "20/4", term "銀行は、内閣府令で定めるところにより、その中間事業年度経過後三月以内に" "中間連結貸借対照表等を" "公告しなければならない" en "a bank must give public notice of the interim consolidated balance sheet, etc. within three months after the elapse of the interim business year"]
def «第二十条第四項_中間連結貸借対照表等の公告義務» (w : «第二十条の事実») («銀行» : Ref «民法».«人»)
    («書類» : Ref «第二十条の書類») : Option (Duty «民法».«人» «国家行政組織法».«行政機関») :=
  if («第二十条第二項_中間連結貸借対照表等の作成義務» w «銀行» «書類»).isSome then
    some { obligor := .person «銀行», owedTo := .none, deadline := «第二十条第四項_公告の期限» w «銀行» «書類» }
  else none

/-- 第四項: 銀行は、その事業年度経過後三月以内に貸借対照表等を公告しなければならない。 -/
@[provision "20/4", term "銀行は、内閣府令で定めるところにより、" "その事業年度経過後三月以内に貸借対照表等" "公告しなければならない" en "a bank must give public notice of the balance sheet, etc. within three months after the elapse of the business year"]
def «第二十条第四項_貸借対照表等の公告義務» (w : «第二十条の事実») («銀行» : Ref «民法».«人»)
    («書類» : Ref «第二十条の書類») : Option (Duty «民法».«人» «国家行政組織法».«行政機関») :=
  if («第二十条第一項_貸借対照表等の作成義務» w «銀行» «書類»).isSome then
    some { obligor := .person «銀行», owedTo := .none, deadline := «第二十条第四項_公告の期限» w «銀行» «書類» }
  else none

/-- 第四項: 銀行は、その事業年度経過後三月以内に連結貸借対照表等を公告しなければならない（連結貸借対照表等を
作成すべき銀行に限る。）。 -/
@[provision "20/4", term "銀行は、内閣府令で定めるところにより、" "その事業年度経過後三月以内に" "連結貸借対照表等を公告しなければならない" en "a bank must give public notice of the consolidated balance sheet, etc. within three months after the elapse of the business year"]
def «第二十条第四項_連結貸借対照表等の公告義務» (w : «第二十条の事実») («銀行» : Ref «民法».«人»)
    («書類» : Ref «第二十条の書類») : Option (Duty «民法».«人» «国家行政組織法».«行政機関») :=
  if («第二十条第二項_連結貸借対照表等の作成義務» w «銀行» «書類»).isSome then
    some { obligor := .person «銀行», owedTo := .none, deadline := «第二十条第四項_公告の期限» w «銀行» «書類» }
  else none

/-! ## 第六項 -/

/-- 第六項括弧書: 「電磁的方法」とは、電子情報処理組織を使用する方法その他の情報通信の技術を利用する方法で
あつて内閣府令で定めるものをいう。 -/
@[provision "20/6", term "電磁的方法（電子情報処理組織を使用する方法その他の情報通信の技術を利用する方法であつて内閣府令で定めるものをいう。以下同じ。）" en "electronic or magnetic means (a method using an electronic data processing system or any other method using information and communications technology, as specified by Cabinet Office Order)" status "delegated"]
def «第二十条第六項_電磁的方法» (w : «第二十条の事実») («書類» : Ref «第二十条の書類») : Prop :=
  w.«第二十条_措置の方法が内閣府令で定める情報通信の技術を利用する方法である» «書類» = true

instance (w : «第二十条の事実») (d : Ref «第二十条の書類») : Decidable («第二十条第六項_電磁的方法» w d) := by
  unfold «第二十条第六項_電磁的方法»; infer_instance

/-- 第六項前段: 第五項に規定する銀行は、内閣府令で定めるところにより、その中間事業年度（又は事業年度）経過後
三月以内に書類の内容である情報を、五年間継続して電磁的方法により不特定多数の者が提供を受けることができる
状態に置く措置をとることができる。書類についてこの措置をとつた。 -/
@[provision "20/6", term "前項に規定する銀行は、内閣府令で定めるところにより、その中間事業年度経過後三月以内に中間貸借対照表等及び中間連結貸借対照表等の内容である情報を、その事業年度経過後三月以内に貸借対照表等及び連結貸借対照表等の内容である情報を、五年間継続して電磁的方法（電子情報処理組織を使用する方法その他の情報通信の技術を利用する方法であつて内閣府令で定めるものをいう。以下同じ。）により不特定多数の者が提供を受けることができる状態に置く措置をとることができる" en "a bank under the preceding paragraph may, as provided by Cabinet Office Order, take a measure to put the information contained in the documents, within three months after the elapse of the interim business year or the business year, continuously for five years in a state where many and unspecified persons can receive it by electronic or magnetic means"]
def «第二十条第六項_措置をとつた» (w : «第二十条の事実») («銀行» : Ref «民法».«人») («書類» : Ref «第二十条の書類») :
    Prop :=
  «第二十条第五項に規定する銀行» w «銀行» ∧
    «第二十条第六項_電磁的方法» w «書類» ∧
    w.«第二十条_措置を五年間継続してとる» «書類» = true ∧
    w.«第二十条_措置が内閣府令で定めるところによる» «書類» = true ∧
    ∃ f ∈ (w.«第二十条_措置をとつた日» «書類»).toList,
      («第五十二条の二十八第三項_経過後三月以内» («第二十条第四項_期間の末日» w «書類»)).metBy f false = true

instance (w : «第二十条の事実») (p : Ref «民法».«人») (d : Ref «第二十条の書類») :
    Decidable («第二十条第六項_措置をとつた» w p d) := by
  unfold «第二十条第六項_措置をとつた»; infer_instance

/-- 第六項後段: この場合（前段の措置をとつた場合）においては、第四項の規定による公告をしたものとみなす。 -/
@[provision "20/6", term "この場合においては、第四項の規定による公告をしたものとみなす" en "in this case, the bank is deemed to have given the public notice under paragraph 4"]
def «第二十条第六項_公告をしたものとみなす» (w : «第二十条の事実») («銀行» : Ref «民法».«人»)
    («書類» : Ref «第二十条の書類») : Prop :=
  «第二十条第六項_措置をとつた» w «銀行» «書類»

instance (w : «第二十条の事実») (p : Ref «民法».«人») (d : Ref «第二十条の書類») :
    Decidable («第二十条第六項_公告をしたものとみなす» w p d) := by
  unfold «第二十条第六項_公告をしたものとみなす»; infer_instance

/-! ## 公告の義務の履行 -/

/-- 第四項〜第六項: 各公告の義務が生ずるときは、期限内に、内閣府令で定めるところにより、足りる内容（全部又は
第五項の要旨）を公告したか、第六項により公告をしたものとみなされる。延期した公告（期限の定めがない。）は
公告したことで足りる。 -/
@[provision "20/4"]
def «第二十条第四項の義務を満たす» (w : «第二十条の事実») («銀行» : Ref «民法».«人»)
    («書類» : Ref «第二十条の書類») : Prop :=
  ∀ dl ∈ («第二十条第四項_中間貸借対照表等の公告義務» w «銀行» «書類»).toList ++
      («第二十条第四項_中間連結貸借対照表等の公告義務» w «銀行» «書類»).toList ++
      («第二十条第四項_貸借対照表等の公告義務» w «銀行» «書類»).toList ++
      («第二十条第四項_連結貸借対照表等の公告義務» w «銀行» «書類»).toList,
    (w.«第二十条_公告が内閣府令で定めるところによる» «書類» = true ∧
      «第二十条第五項_公告した内容が足りる» w «銀行» «書類» ∧
      ∃ f ∈ (w.«第二十条_書類を公告した日» «書類»).toList, dl.deadline.metBy f true = true) ∨
    «第二十条第六項_公告をしたものとみなす» w «銀行» «書類»

instance (w : «第二十条の事実») (p : Ref «民法».«人») (d : Ref «第二十条の書類») :
    Decidable («第二十条第四項の義務を満たす» w p d) := by
  unfold «第二十条第四項の義務を満たす»; infer_instance

end «銀行法»
