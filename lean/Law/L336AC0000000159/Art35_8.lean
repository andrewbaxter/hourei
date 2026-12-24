import Horei
import Law.L129AC0000000089.Persons
import Law.L129AC0000000089.Art141
import Law.L323AC0000000120.Organs
import Law.L336AC0000000159.Art35_4
import Law.L336AC0000000159.Art35_5
import Law.L336AC0000000159.Art48

/-!
# 割賦販売法 第三十五条の八（事業計画書等の提出） — 指定受託機関の事業計画書の提出（第一項）、その変更の届出（第二項）、事業報告書の提出（第三項）

関係による符号化（`Horei.Relation`）:
* 指定受託機関は人（`Ref «民法».«人»`）であり、規定はこれを `«指定受託機関»` として受け取る。指定受託機関で
  あるかは第三十五条の五の `«指定受託機関»`（第十八条の三の `«第十八条の三の事実»`）による。
* その機関の一の事業年度は実体（`«第三十五条の八の事業年度»`）であり、事業年度の初日・末日、その事業年度の
  事業計画書・事業報告書を提出した日は事業年度の事実である。事業計画書に記載した事項の一の変更も実体
  （`«第三十五条の八の事業計画書の記載事項の変更»`）であり、その事業年度の事業計画書についての変更（事業年度の
  事実）、変更した日・届け出た日・遅滞なく届け出たかは変更の事実である。参照符号化は事業年度の記録に機関の記録を
  持たせ、変更を値の記録の一覧としていた。
* 提出・届出は経済産業大臣に対してするが、提出又は届出を受ける権限（`«第三十五条の八第一項の事業計画書の受理の権限»`
  ほか。`named% "割賦販売法第三十五条の八第一項の事業計画書の受理"` 等）は第四十八条第一項により政令で地方支分
  部局の長に行わせることができるので、義務はその権限を行使する行政機関（`«第四十八条_行使者»`）に対して負う
  （参照符号化は義務を `Option Deadline` で表し、誰が誰に負うかを問わなかつた。）。
* 第一項「毎事業年度開始前に」: 事業年度の初日の前日までに（`.onOrBefore`）。
* 第二項「遅滞なく」: 判断を要する期限（`.withoutDelay`）。届け出たことと、それが遅滞なくであつたかを変更ごとに
  問う。
* 第三項「毎事業年度経過後三月以内に」: 事業年度の末日の翌日から起算して三月の期間の末日まで
  （民法第百四十条・第百四十三条）。経済産業大臣への提出であり、末日が行政機関の休日に当たるときはその翌日に
  延びる（行政機関の休日に関する法律第二条）。行政機関の休日はだれの事実でもないので規定の引数とする（本条の文言ではないので
  用語を置かない。）。
* 事業年度の末日は指定受託機関の事業年度についてのもので、第三十五条の三の五十一の指定信用情報機関の事業年度の
  末日とは別の問いである（参照符号化の `lint: allow duplicate-field` の理由。移行木では事実の名が異なり報告されない。）。
-/

open Horei

namespace «割賦販売法»

instrument "336AC0000000159" "336AC0000000159_20250601_504AC0000000068" "法律" "割賦販売法"

/-! ## 事実 -/

/-- 第三十五条の八: 指定受託機関の一の事業年度（事業計画書・事業報告書を作成し提出する単位）。 -/
@[provision "35_8/1", term "毎事業年度" en "each business year", entity]
structure «第三十五条の八の事業年度» where
  deriving Repr, DecidableEq

/-- 第二項: 事業計画書に記載した事項の一の変更。 -/
@[provision "35_8/2", term "変更" en "change", entity]
structure «第三十五条の八の事業計画書の記載事項の変更» where
  deriving Repr, DecidableEq

/-- 第三十五条の八の判断に必要な、指定受託機関の事業年度、その事業計画書・事業報告書の提出と事業計画書の記載事項の
変更の届出に関する事実（事業年度ごと、変更ごと）。指定は第十八条の三の事実、提出・届出を受ける行政機関は第四十八条の
事実による。 -/
@[provision "35_8", situation]
structure «第三十五条の八の事実» extends «第十八条の三».«第十八条の三の事実», «第四十八条の権限の事実» where
  /-- 第一項: 事業年度の初日。 -/
  «第三十五条の八_事業年度の初日» : Ref «第三十五条の八の事業年度» → Date
  /-- 第三項: 事業年度の末日。 -/
  «第三十五条の八_事業年度の末日» : Ref «第三十五条の八の事業年度» → Date
  /-- 第一項: その事業年度の事業計画書を作成し、経済産業大臣に提出した日。提出していなければ none。 -/
  «第三十五条の八_事業計画書を提出した日» : Ref «第三十五条の八の事業年度» → Option Date
  /-- 第二項: その事業年度の事業計画書に記載した事項の変更（すべて）。 -/
  «第三十五条の八_事業計画書の変更» :
    Ref «第三十五条の八の事業年度» → List (Ref «第三十五条の八の事業計画書の記載事項の変更»)
  /-- 第二項: 事業計画書に記載した事項を変更した日。 -/
  «第三十五条の八_変更した日» : Ref «第三十五条の八の事業計画書の記載事項の変更» → Date
  /-- 第二項: その旨を経済産業大臣に届け出た日。届け出ていなければ none。 -/
  «第三十五条の八_変更を届け出た日» : Ref «第三十五条の八の事業計画書の記載事項の変更» → Option Date
  /-- 第二項: 届出が遅滞なくされたか（判断を要する事項）。 -/
  «第三十五条の八_変更を遅滞なく届け出た» : Ref «第三十五条の八の事業計画書の記載事項の変更» → Bool
  /-- 第三項: その事業年度の事業報告書を作成し、経済産業大臣に提出した日。提出していなければ none。 -/
  «第三十五条の八_事業報告書を提出した日» : Ref «第三十五条の八の事業年度» → Option Date
attribute [provision "35_8/1", term "毎事業年度開始" en "start of each business year"] «割賦販売法».«第三十五条の八の事実».«第三十五条の八_事業年度の初日»
attribute [provision "35_8/3", term "毎事業年度経過" en "end of each business year"] «割賦販売法».«第三十五条の八の事実».«第三十五条の八_事業年度の末日»
attribute [provision "35_8/1", term "その事業年度の事業計画書を作成し、経済産業大臣に提出し" en "prepare the business plan for that business year and submit it to the Minister of Economy, Trade and Industry"] «割賦販売法».«第三十五条の八の事実».«第三十五条の八_事業計画書を提出した日»
attribute [provision "35_8/2", term "事業計画書に記載した事項" en "the matters stated in the business plan"] «割賦販売法».«第三十五条の八の事実».«第三十五条の八_事業計画書の変更»
attribute [provision "35_8/2", term "変更したとき" en "when it has changed"] «割賦販売法».«第三十五条の八の事実».«第三十五条の八_変更した日»
attribute [provision "35_8/2", term "その旨を経済産業大臣に届け出" en "notify the Minister of Economy, Trade and Industry to that effect"] «割賦販売法».«第三十五条の八の事実».«第三十五条の八_変更を届け出た日»
attribute [provision "35_8/2", term "遅滞なく、その旨を経済産業大臣に届け出" en "notify the Minister of Economy, Trade and Industry to that effect without delay" status "open"] «割賦販売法».«第三十五条の八の事実».«第三十五条の八_変更を遅滞なく届け出た»
attribute [provision "35_8/3", term "その事業年度の事業報告書を作成し、経済産業大臣に提出し" en "prepare the business report for that business year and submit it to the Minister of Economy, Trade and Industry"] «割賦販売法».«第三十五条の八の事実».«第三十五条の八_事業報告書を提出した日»

/-! ## 権限 -/

/-- 第一項: 指定受託機関の事業計画書の提出を受ける経済産業大臣の権限。 -/
@[provision "35_8/1", term "経済産業大臣に提出し"
    en "submit to the Minister of Economy, Trade and Industry (the Minister's authority to receive the business plan)"]
def «第三十五条の八第一項の事業計画書の受理の権限» : Ref «第四十八条の権限» :=
  named% "割賦販売法第三十五条の八第一項の事業計画書の受理"

/-- 第二項: 指定受託機関の事業計画書の記載事項の変更の届出を受ける経済産業大臣の権限。 -/
@[provision "35_8/2", term "経済産業大臣に届け出"
    en "notify the Minister of Economy, Trade and Industry (the Minister's authority to receive it)"]
def «第三十五条の八第二項の届出の受理の権限» : Ref «第四十八条の権限» :=
  named% "割賦販売法第三十五条の八第二項の届出の受理"

/-- 第三項: 指定受託機関の事業報告書の提出を受ける経済産業大臣の権限。 -/
@[provision "35_8/3", term "経済産業大臣に提出し"
    en "submit to the Minister of Economy, Trade and Industry (the Minister's authority to receive the business report)"]
def «第三十五条の八第三項の事業報告書の受理の権限» : Ref «第四十八条の権限» :=
  named% "割賦販売法第三十五条の八第三項の事業報告書の受理"

/-! ## 第一項 -/

/-- 第一項: 指定受託機関は、毎事業年度開始前に、その事業年度の事業計画書を作成し、経済産業大臣に
提出しなければならない（提出を受ける権限を第四十八条により行使する行政機関に対して負う。）。 -/
@[provision "35_8/1", term "指定受託機関は、毎事業年度開始前に、その事業年度の事業計画書を作成し、経済産業大臣に提出しなければならない"
    en "a designated trust institution must, before the start of each business year, prepare the business plan for that business year and submit it to the Minister of Economy, Trade and Industry"]
def «受託機関の事業計画書提出義務» (w : «第三十五条の八の事実») («指定受託機関» : Ref «民法».«人»)
    («事業年度» : Ref «第三十五条の八の事業年度») : Option (Duty «民法».«人» «国家行政組織法».«行政機関») :=
  if «割賦販売法».«指定受託機関» w.«to第十八条の三の事実» «指定受託機関» then
    some { obligor := .person «指定受託機関»
           owedTo := .organ («第四十八条_行使者» w.«to第四十八条の権限の事実»
             «第三十五条の八第一項の事業計画書の受理の権限» «指定受託機関»)
           deadline := .onOrBefore ((w.«第三十五条の八_事業年度の初日» «事業年度»).subDays 1) }
  else none

/-- 第一項の義務を満たす。 -/
@[provision "35_8/1"]
def «受託機関の事業計画書提出義務を満たす» (w : «第三十五条の八の事実») («指定受託機関» : Ref «民法».«人»)
    («事業年度» : Ref «第三十五条の八の事業年度») : Prop :=
  ∀ d ∈ («受託機関の事業計画書提出義務» w «指定受託機関» «事業年度»).toList,
    ∃ f ∈ (w.«第三十五条の八_事業計画書を提出した日» «事業年度»).toList, d.deadline.metBy f false = true

instance (w : «第三十五条の八の事実») (p : Ref «民法».«人») (y : Ref «第三十五条の八の事業年度») :
    Decidable («受託機関の事業計画書提出義務を満たす» w p y) := by
  unfold «受託機関の事業計画書提出義務を満たす»; infer_instance

/-! ## 第二項 -/

/-- 第二項: 指定受託機関は、事業計画書に記載した事項を変更したときは、遅滞なく、その旨を経済産業
大臣に届け出なければならない（変更ごとの義務。届出を受ける権限を第四十八条により行使する行政機関に対して負う。）。 -/
@[provision "35_8/2", term "指定受託機関は、事業計画書に記載した事項を変更したときは、遅滞なく、その旨を経済産業大臣に届け出なければならない"
    en "a designated trust institution must, when it has changed the matters stated in the business plan, notify the Minister of Economy, Trade and Industry to that effect without delay"]
def «受託機関の事業計画書変更届出義務» (w : «第三十五条の八の事実») («指定受託機関» : Ref «民法».«人»)
    (_ : Ref «第三十五条の八の事業計画書の記載事項の変更») :
    Option (Duty «民法».«人» «国家行政組織法».«行政機関») :=
  if «割賦販売法».«指定受託機関» w.«to第十八条の三の事実» «指定受託機関» then
    some { obligor := .person «指定受託機関»
           owedTo := .organ («第四十八条_行使者» w.«to第四十八条の権限の事実»
             «第三十五条の八第二項の届出の受理の権限» «指定受託機関»)
           deadline := .withoutDelay }
  else none

/-- 第二項の義務を満たす: その事業年度の事業計画書の変更のすべてについて、変更の後、遅滞なく届け出た。 -/
@[provision "35_8/2"]
def «受託機関の事業計画書変更届出義務を満たす» (w : «第三十五条の八の事実») («指定受託機関» : Ref «民法».«人»)
    («事業年度» : Ref «第三十五条の八の事業年度») : Prop :=
  ∀ c ∈ w.«第三十五条の八_事業計画書の変更» «事業年度»,
    ∀ d ∈ («受託機関の事業計画書変更届出義務» w «指定受託機関» c).toList,
      ∃ f ∈ (w.«第三十五条の八_変更を届け出た日» c).toList,
        w.«第三十五条の八_変更した日» c ≤ f ∧
          d.deadline.metBy f (w.«第三十五条の八_変更を遅滞なく届け出た» c) = true

instance (w : «第三十五条の八の事実») (p : Ref «民法».«人») (y : Ref «第三十五条の八の事業年度») :
    Decidable («受託機関の事業計画書変更届出義務を満たす» w p y) := by
  unfold «受託機関の事業計画書変更届出義務を満たす»; infer_instance

/-! ## 第三項 -/

/-- 第三項: 毎事業年度経過後三月以内（事業報告書の提出の期間）。 -/
@[provision "35_8/3", term "毎事業年度経過後三月以内" en "within three months after the end of each business year"]
def «事業報告書の提出期間» : Period := .months 3

/-- 第三項: 指定受託機関は、毎事業年度経過後三月以内に、その事業年度の事業報告書を作成し、経済産業
大臣に提出しなければならない（提出を受ける権限を第四十八条により行使する行政機関に対して負う。期間の末日が
行政機関の休日に当たるときは翌開庁日に延びる。）。 -/
@[provision "35_8/3", term "指定受託機関は、毎事業年度経過後三月以内に、その事業年度の事業報告書を作成し、経済産業大臣に提出しなければならない"
    en "a designated trust institution must, within three months after the end of each business year, prepare the business report for that business year and submit it to the Minister of Economy, Trade and Industry"]
def «受託機関の事業報告書提出義務» («行政機関の休日» : List Date) (w : «第三十五条の八の事実»)
    («指定受託機関» : Ref «民法».«人») («事業年度» : Ref «第三十五条の八の事業年度») :
    Option (Duty «民法».«人» «国家行政組織法».«行政機関») :=
  if «割賦販売法».«指定受託機関» w.«to第十八条の三の事実» «指定受託機関» then
    some { obligor := .person «指定受託機関»
           owedTo := .organ («第四十八条_行使者» w.«to第四十八条の権限の事実»
             «第三十五条の八第三項の事業報告書の受理の権限» «指定受託機関»)
           deadline := .between (w.«第三十五条の八_事業年度の末日» «事業年度»)
             (Date.rollForward («民法».«期間の末日» { «期間» := «事業報告書の提出期間», «期間の初日» := w.«第三十五条の八_事業年度の末日» «事業年度», «午前零時から始まる» := false }) «行政機関の休日» true) }
  else none

/-- 第三項の義務を満たす。 -/
@[provision "35_8/3"]
def «受託機関の事業報告書提出義務を満たす» («行政機関の休日» : List Date) (w : «第三十五条の八の事実»)
    («指定受託機関» : Ref «民法».«人») («事業年度» : Ref «第三十五条の八の事業年度») : Prop :=
  ∀ d ∈ («受託機関の事業報告書提出義務» «行政機関の休日» w «指定受託機関» «事業年度»).toList,
    ∃ f ∈ (w.«第三十五条の八_事業報告書を提出した日» «事業年度»).toList, d.deadline.metBy f false = true

instance (h : List Date) (w : «第三十五条の八の事実») (p : Ref «民法».«人») (y : Ref «第三十五条の八の事業年度») :
    Decidable («受託機関の事業報告書提出義務を満たす» h w p y) := by
  unfold «受託機関の事業報告書提出義務を満たす»; infer_instance

end «割賦販売法»
