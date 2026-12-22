import Horei
import Law.L356AC0000000059.Art2
import Law.L356AC0000000059.Art57
import Law.L356AC0000000059.Art57_4

/-! # 銀行法施行規則 第三十六条の二（登記）

法第五十七条の四第一号・第二号の「情報の提供を受けるために必要な事項であつて内閣府令で定めるもの」（第一項）と、電子公告を
公告方法とする銀行・銀行持株会社が中間決算公告等の情報の提供を受けるための事項を別に登記することができること（第二項）を
符号化する。

読み方（関係による符号化。`Horei.Relation`）:

* 銀行・銀行持株会社は人（`Ref «民法».«人»`）であり、登記する一の事項（文字、記号その他の符号又はこれらの結合）は実体
  `«第三十六条の二_登記する事項»` である。事項についての事実（どの措置のための符号か、識別するための符号であるか、閲覧・
  記録ができるか、会社法第九百十一条第三項第二十八号イの事項であるか、情報を内容とする公告の種類）は事項の事実とする。状況
  `«第三十六条の二の事実»` は法第五十七条の四の事実（法第二十条・第五十二条の二十八・第五十七条の事実を含む。）を拡張する。
* 第一項: 一文が内閣府令で定めるもの（措置ごと）を定める（`«第三十六条の二第一項の内閣府令で定めるもの»`）。法第五十七条の四
  第一号・第二号に規定するものはその措置を定めて呼ぶ定義であり、同条の委任事項に答える（defines）。本条は登記したかを
  述べないので、その者が登記した事項の入力と、法第五十七条の四の登記の義務を本条の判断で読み直す定義は置かない（参照
  符号化の補助を除いた。）。
* 第二項: 公告方法が法第五十七条第二号（電子公告）である銀行・銀行持株会社は、第五十七条の定款で定めた公告方法
  （`«定款で定めた公告方法»`）と第二条の `«銀行»`・`«銀行持株会社»` で判断する。「中間決算公告等」は公告の種類
  （`«第三十六条の二_公告の種類»`。法第二十条第四項の公告のうち同条第一項の事業年度に係る貸借対照表及び損益計算書に
  関するものは別の種類とする。）で判断する。会社法第九百十一条第三項第二十八号イに掲げる事項であるかは、その事項についての
  入力とする（同号は未符号化。PLACEHOLDER）。「登記することができる」は許容であり、別に登記することができるかの `Prop` とする。
-/

open Horei «銀行法»

namespace «銀行法施行規則»

instrument "357M50000040010" "357M50000040010_20260930_508M60000002086" "府省令" "銀行法施行規則"

-- lint: allow reference 36_2/1 第一項は符号がどの措置（法第二十条第六項又は第五十二条の二十八第五項の規定による措置）をするために使用する装置に係るかを措置の別（«第三十六条の二_措置の別»）として述べるにとどまり、その措置をとつたか・公告をしたものとみなすか（«第五十二条の二十八第五項_電磁的方法による措置をとつた»等）は判断しない。法第二十条第六項の措置についても同じ扱いとする。
-- lint: allow party 36_2/1 第一項の「銀行又は銀行持株会社」は符号が識別する装置を使用する者を述べる語で、本項は符号（事項）が内閣府令で定めるものに当たるかを定め、人について判断しない。登記する者が銀行・銀行持株会社であることは法第五十七条の四第一号・第二号の義務（«第五十七条の四第一号_登記の義務»等）が判断する。

/-! ## 事実 -/

/-- 第一項: 符号を使用する措置の別。 -/
@[provision "36_2/1", term "法第二十条第六項又は第五十二条の二十八第五項の規定による措置"
    en "measure under Article 20(6) or Article 52-28(5) of the Act"]
inductive «第三十六条の二_措置の別» where
  /-- 銀行が法第二十条第六項の規定による措置をするために使用するもの。 -/
  | «法第二十条第六項の措置»
  /-- 銀行持株会社が法第五十二条の二十八第五項の規定による措置をするために使用するもの。 -/
  | «法第五十二条の二十八第五項の措置»
  deriving Repr, DecidableEq
attribute [provision "36_2/1", term "法第二十条第六項" "の規定による措置" en "measure under Article 20(6) of the Act"] «銀行法施行規則».«第三十六条の二_措置の別».«法第二十条第六項の措置»
attribute [provision "36_2/1", term "第五十二条の二十八第五項の規定による措置" en "measure under Article 52-28(5) of the Act"] «銀行法施行規則».«第三十六条の二_措置の別».«法第五十二条の二十八第五項の措置»

/-- 第二項: 公告の種類。 -/
@[provision "36_2/2", term "公告" en "public notice"]
inductive «第三十六条の二_公告の種類» where
  /-- 法第二十条第四項の規定により銀行が行う公告（同条第一項の事業年度に係る貸借対照表及び損益計算書に関する公告を
  除く。）。 -/
  | «法第二十条第四項の公告»
  /-- 法第二十条第一項の事業年度に係る貸借対照表及び損益計算書に関する公告。 -/
  | «貸借対照表及び損益計算書に関する公告»
  /-- 法第五十二条の二十八第三項の規定により銀行持株会社が行う公告。 -/
  | «法第五十二条の二十八第三項の公告»
  /-- 中間決算公告等以外の公告（上に挙げたもののほか。）。 -/
  | «その他の公告»
  deriving Repr, DecidableEq
attribute [provision "36_2/2", term "法第二十条第四項の規定により銀行が行う公告" en "public notice given by a bank under Article 20(4) of the Act"] «銀行法施行規則».«第三十六条の二_公告の種類».«法第二十条第四項の公告»
attribute [provision "36_2/2", term "同条第一項の事業年度に係る貸借対照表及び損益計算書に関する公告" en "public notice of the balance sheet and profit and loss statement for the business year under paragraph 1 of that Article"] «銀行法施行規則».«第三十六条の二_公告の種類».«貸借対照表及び損益計算書に関する公告»
attribute [provision "36_2/2", term "第五十二条の二十八第三項の規定により銀行持株会社が行う公告" en "public notice given by a bank holding company under Article 52-28(3) of the Act"] «銀行法施行規則».«第三十六条の二_公告の種類».«法第五十二条の二十八第三項の公告»
attribute [provision "36_2/2", term "中間決算公告等以外の公告" en "public notice other than interim financial statement notices, etc."] «銀行法施行規則».«第三十六条の二_公告の種類».«その他の公告»

/-- 登記する一の事項（文字、記号その他の符号又はこれらの結合）。 -/
@[provision "36_2/1", term "文字、記号その他の符号又はこれらの結合" en "characters, symbols or other marks, or a combination of them", entity]
structure «第三十六条の二_登記する事項» where
  deriving Repr, DecidableEq

/-- 第三十六条の二の判断に必要な、登記する事項についての事実（法第五十七条の四の事実を拡張する。）。 -/
@[provision "36_2", situation]
structure «第三十六条の二の事実» extends «第五十七条の四の事実» where
  /-- 第一項: その事項（符号）が、どの措置をするために使用する自動公衆送信装置に係るものか。 -/
  «第三十六条の二_符号を使用する措置» : Ref «第三十六条の二_登記する事項» → «第三十六条の二_措置の別»
  /-- 第一項: その措置をするために使用する自動公衆送信装置のうち当該行為をするための用に供する部分をインターネットに
  おいて識別するための文字、記号その他の符号又はこれらの結合であるか。 -/
  «第三十六条の二_用に供する部分をインターネットにおいて識別するための符号である» :
    Ref «第三十六条の二_登記する事項» → Bool
  /-- 第一項: 情報の提供を受ける者がその使用に係る電子計算機に入力することによつて当該情報の内容を閲覧し、当該電子計算機
  に備えられたファイルに当該情報を記録することができるものであるか。 -/
  «第三十六条の二_入力により閲覧しファイルに記録することができる» : Ref «第三十六条の二_登記する事項» → Bool
  /-- 第二項: 会社法第九百十一条第三項第二十八号イに掲げる事項（電子公告により公告すべき内容である情報について不特定多数の
  者がその提供を受けるために必要な事項であつて法務省令で定めるもの）であるか（同号は未符号化）。 -/
  «第三十六条の二_会社法第九百十一条第三項第二十八号イに掲げる事項である» : Ref «第三十六条の二_登記する事項» → Bool
  /-- 第二項: その事項が提供を受けるための情報を内容とする公告の種類。 -/
  «第三十六条の二_情報を内容とする公告» : Ref «第三十六条の二_登記する事項» → «第三十六条の二_公告の種類»
attribute [provision "36_2/1", term "法第二十条第六項又は第五十二条の二十八第五項の規定による措置をするために使用する" en "used for the measure under Article 20(6) or Article 52-28(5) of the Act"] «銀行法施行規則».«第三十六条の二の事実».«第三十六条の二_符号を使用する措置»
attribute [provision "36_2/1", term "自動公衆送信装置のうち当該行為をするための用に供する部分をインターネットにおいて識別するための文字、記号その他の符号又はこれらの結合" en "characters, symbols or other marks, or a combination of them, identifying on the Internet the part of the automatic public transmission server used for that act"] «銀行法施行規則».«第三十六条の二の事実».«第三十六条の二_用に供する部分をインターネットにおいて識別するための符号である»
attribute [provision "36_2/1", term "情報の提供を受ける者がその使用に係る電子計算機に入力することによつて当該情報の内容を閲覧し、当該電子計算機に備えられたファイルに当該情報を記録することができる" en "lets a person receiving the information view its contents and record it in a file on their computer by entering it into that computer"] «銀行法施行規則».«第三十六条の二の事実».«第三十六条の二_入力により閲覧しファイルに記録することができる»
attribute [provision "36_2/2", term "会社法第九百十一条第三項第二十八号イに掲げる事項" en "is a matter listed in Article 911(3)(xxviii)(a) of the Companies Act"] «銀行法施行規則».«第三十六条の二の事実».«第三十六条の二_会社法第九百十一条第三項第二十八号イに掲げる事項である»
attribute [provision "36_2/2", term "の内容である情報の提供を受けるためのもの" context "同じ。）の内容である情報の提供を受けるためのもの" en "(which public notice) the matter is for receiving the information that is the content of"] «銀行法施行規則».«第三十六条の二の事実».«第三十六条の二_情報を内容とする公告»

/-! ## 第一項 -/

/-- 第一項: 法第五十七条の四第一号及び第二号に規定する内閣府令で定めるものは、銀行又は銀行持株会社がその措置をするために
使用する自動公衆送信装置のうち当該行為をするための用に供する部分をインターネットにおいて識別するための文字、記号その他の
符号又はこれらの結合であつて、情報の提供を受ける者が入力することによつて情報の内容を閲覧し、ファイルに記録することが
できるものとする。 -/
@[provision "36_2/1", term "法第五十七条の四第一号及び第二号に規定する内閣府令で定めるものは、銀行又は銀行持株会社が法第二十条第六項又は第五十二条の二十八第五項の規定による措置をするために使用する自動公衆送信装置のうち当該行為をするための用に供する部分をインターネットにおいて識別するための文字、記号その他の符号又はこれらの結合であつて、情報の提供を受ける者がその使用に係る電子計算機に入力することによつて当該情報の内容を閲覧し、当該電子計算機に備えられたファイルに当該情報を記録することができるものとする"
    en "the matters specified by Cabinet Office Order under Article 57-4(i) and (ii) of the Act are characters, symbols or other marks, or a combination of them, identifying on the Internet the part of the automatic public transmission server used by a bank or bank holding company for the measure under Article 20(6) or 52-28(5) of the Act, by entering which into their computer a person receiving the information can view its contents and record it in a file on that computer"]
def «第三十六条の二第一項の内閣府令で定めるもの» (w : «第三十六条の二の事実») («措置» : «第三十六条の二_措置の別»)
    («事項» : Ref «第三十六条の二_登記する事項») : Prop :=
  w.«第三十六条の二_符号を使用する措置» «事項» = «措置» ∧
    w.«第三十六条の二_用に供する部分をインターネットにおいて識別するための符号である» «事項» = true ∧
    w.«第三十六条の二_入力により閲覧しファイルに記録することができる» «事項» = true

instance (w : «第三十六条の二の事実») (m : «第三十六条の二_措置の別») (s : Ref «第三十六条の二_登記する事項») :
    Decidable («第三十六条の二第一項の内閣府令で定めるもの» w m s) := by
  unfold «第三十六条の二第一項の内閣府令で定めるもの»; infer_instance

/-- 第一項: 法第五十七条の四第一号に規定する内閣府令で定めるもの（銀行が法第二十条第六項の規定による措置をするために使用する
自動公衆送信装置に係る符号であつて、上の要件を満たすもの）。 -/
@[provision "36_2/1", term "法第五十七条の四第一号" "に規定する内閣府令で定めるもの" en "matters specified by Cabinet Office Order under Article 57-4(i) of the Act",
    defines «銀行法».«第五十七条の四第一号_内閣府令で定める事項の登記をした»]
def «第三十六条の二第一項_第一号の内閣府令で定めるもの» (w : «第三十六条の二の事実»)
    («事項» : Ref «第三十六条の二_登記する事項») : Prop :=
  «第三十六条の二第一項の内閣府令で定めるもの» w .«法第二十条第六項の措置» «事項»

instance (w : «第三十六条の二の事実») (s : Ref «第三十六条の二_登記する事項») :
    Decidable («第三十六条の二第一項_第一号の内閣府令で定めるもの» w s) := by
  unfold «第三十六条の二第一項_第一号の内閣府令で定めるもの»; infer_instance

/-- 第一項: 法第五十七条の四第二号に規定する内閣府令で定めるもの（銀行持株会社が法第五十二条の二十八第五項の規定による措置を
するために使用する自動公衆送信装置に係る符号であつて、上の要件を満たすもの）。 -/
@[provision "36_2/1", term "第二号に規定する内閣府令で定めるもの" en "matters specified by Cabinet Office Order under Article 57-4(ii) of the Act",
    defines «銀行法».«第五十七条の四第二号_内閣府令で定める事項の登記をした»]
def «第三十六条の二第一項_第二号の内閣府令で定めるもの» (w : «第三十六条の二の事実»)
    («事項» : Ref «第三十六条の二_登記する事項») : Prop :=
  «第三十六条の二第一項の内閣府令で定めるもの» w .«法第五十二条の二十八第五項の措置» «事項»

instance (w : «第三十六条の二の事実») (s : Ref «第三十六条の二_登記する事項») :
    Decidable («第三十六条の二第一項_第二号の内閣府令で定めるもの» w s) := by
  unfold «第三十六条の二第一項_第二号の内閣府令で定めるもの»; infer_instance

/-! ## 第二項 -/

/-- 第二項括弧書: 中間決算公告等（法第二十条第四項の規定により銀行が行う公告（同条第一項の事業年度に係る貸借対照表及び損益
計算書に関する公告を除く。）又は法第五十二条の二十八第三項の規定により銀行持株会社が行う公告）。 -/
@[provision "36_2/2", term "中間決算公告等（法第二十条第四項の規定により銀行が行う公告（同条第一項の事業年度に係る貸借対照表及び損益計算書に関する公告を除く。）又は第五十二条の二十八第三項の規定により銀行持株会社が行う公告をいう。以下この項において同じ。）"
    en "interim financial statement notices, etc. (public notices given by a bank under Article 20(4) of the Act, excluding those of the balance sheet and profit and loss statement for the business year under paragraph 1 of that Article, or by a bank holding company under Article 52-28(3); the same applies hereinafter in this paragraph)"]
def «第三十六条の二第二項_中間決算公告等» (k : «第三十六条の二_公告の種類») : Prop :=
  k = .«法第二十条第四項の公告» ∨ k = .«法第五十二条の二十八第三項の公告»

instance (k : «第三十六条の二_公告の種類») : Decidable («第三十六条の二第二項_中間決算公告等» k) := by
  unfold «第三十六条の二第二項_中間決算公告等»; infer_instance

-- PLACEHOLDER 417AC0000000086:911/3/28 «第三十六条の二_会社法第九百十一条第三項第二十八号イに掲げる事項»
/-- 会社法第九百十一条第三項第二十八号イ: 電子公告により公告すべき内容である情報について不特定多数の者がその提供を受けるために
必要な事項であつて法務省令で定めるもの（同号が符号化されるまでは一つの入力とする。）。 -/
@[provision "36_2/2", term "会社法第九百十一条第三項第二十八号イに掲げる事項"
    en "matter listed in Article 911(3)(xxviii)(a) of the Companies Act" status "external"]
def «第三十六条の二_会社法第九百十一条第三項第二十八号イに掲げる事項» (w : «第三十六条の二の事実»)
    («事項» : Ref «第三十六条の二_登記する事項») : Prop :=
  w.«第三十六条の二_会社法第九百十一条第三項第二十八号イに掲げる事項である» «事項» = true

instance (w : «第三十六条の二の事実») (s : Ref «第三十六条の二_登記する事項») :
    Decidable («第三十六条の二_会社法第九百十一条第三項第二十八号イに掲げる事項» w s) := by
  unfold «第三十六条の二_会社法第九百十一条第三項第二十八号イに掲げる事項»; infer_instance

/-- 第二項: 公告方法（会社法第二条第三十三号に規定する公告方法）が法第五十七条第二号に掲げる方法（電子公告）である銀行又は
銀行持株会社である（定款で定めた公告方法による。）。 -/
@[provision "36_2/2", term "その公告方法（会社法第二条第三十三号に規定する公告方法をいう。）が法第五十七条第二号に掲げる方法である銀行及び銀行持株会社"
    en "a bank or bank holding company whose method of public notice (as prescribed in Article 2(xxxiii) of the Companies Act) is the method listed in Article 57(ii) of the Act"]
def «第三十六条の二第二項_公告方法が電子公告である銀行又は銀行持株会社» (w : «第三十六条の二の事実»)
    («銀行又は銀行持株会社» : Ref «民法».«人») : Prop :=
  («銀行法».«銀行» w.«to銀行の事実» «銀行又は銀行持株会社» ∨
      «銀行法».«銀行持株会社» w.«to持株会社の事実» «銀行又は銀行持株会社») ∧
    ∃ m ∈ w.«定款で定めた公告方法» «銀行又は銀行持株会社», m = .«電子公告»

instance (w : «第三十六条の二の事実») (p : Ref «民法».«人») :
    Decidable («第三十六条の二第二項_公告方法が電子公告である銀行又は銀行持株会社» w p) := by
  unfold «第三十六条の二第二項_公告方法が電子公告である銀行又は銀行持株会社»; infer_instance

/-- 第二項: その公告方法が法第五十七条第二号に掲げる方法である銀行及び銀行持株会社は、会社法第九百十一条第三項第二十八号イに
掲げる事項であつて、中間決算公告等の内容である情報の提供を受けるためのものを、当該事項であつて中間決算公告等以外の公告の内容で
ある情報の提供を受けるためのものと別に登記することができる。 -/
@[provision "36_2/2", term "その公告方法（会社法第二条第三十三号に規定する公告方法をいう。）が法第五十七条第二号に掲げる方法である銀行及び銀行持株会社は、会社法第九百十一条第三項第二十八号イに掲げる事項であつて、中間決算公告等（法第二十条第四項の規定により銀行が行う公告（同条第一項の事業年度に係る貸借対照表及び損益計算書に関する公告を除く。）又は第五十二条の二十八第三項の規定により銀行持株会社が行う公告をいう。以下この項において同じ。）の内容である情報の提供を受けるためのものを、当該事項であつて中間決算公告等以外の公告の内容である情報の提供を受けるためのものと別に登記することができる"
    en "a bank or bank holding company whose method of public notice is the method listed in Article 57(ii) of the Act may register the matters listed in Article 911(3)(xxviii)(a) of the Companies Act for receiving the information that is the content of interim financial statement notices, etc. separately from those matters for receiving the information that is the content of other public notices"]
def «第三十六条の二第二項_別に登記することができる» (w : «第三十六条の二の事実»)
    («銀行又は銀行持株会社» : Ref «民法».«人») («事項» : Ref «第三十六条の二_登記する事項») : Prop :=
  «第三十六条の二第二項_公告方法が電子公告である銀行又は銀行持株会社» w «銀行又は銀行持株会社» ∧
    «第三十六条の二_会社法第九百十一条第三項第二十八号イに掲げる事項» w «事項» ∧
    «第三十六条の二第二項_中間決算公告等» (w.«第三十六条の二_情報を内容とする公告» «事項»)

instance (w : «第三十六条の二の事実») (p : Ref «民法».«人») (s : Ref «第三十六条の二_登記する事項») :
    Decidable («第三十六条の二第二項_別に登記することができる» w p s) := by
  unfold «第三十六条の二第二項_別に登記することができる»; infer_instance

end «銀行法施行規則»
