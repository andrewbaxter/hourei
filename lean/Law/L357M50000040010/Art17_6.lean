import Horei
import Law.L323AC0000000120.Organs
import Law.L410AC0000000130.Organs
import Law.L356AC0000000059.Art2
import Law.L356AC0000000059.Art16_4
import Law.L357M50000040010.Art17_2
import Law.L357M50000040010.Art17_4

/-! # 銀行法施行規則 第十七条の六（法第十六条の四第一項の規定が適用されないこととなる事由）

法第十六条の四第二項の「担保権の実行による株式等の取得その他の内閣府令で定める事由」（第一項）、第一項第十号の
承認の申請（第二項）及び金融庁長官の審査（第三項）を符号化する。

読み方（関係による符号化。`Horei.Relation`）:

* 当該銀行又はその子会社が当該会社の議決権を基準議決権数を超えて取得し、又は保有することとなる一の事由は実体
  `«第十七条の六の事由»` である。銀行と会社の間に生じた事由は二人の事実 `«第十七条の六_生じた事由»`（すべてを
  日付の順に挙げる。）、事由の別（どの号に掲げる事由か。第一号から第八号までは株式等の取得等を伴う。）と
  基準議決権数を超えることとなる日は事由の事実である。旧符号化の `«第十七条の六の事由の事実»` などの記録と、当該銀行と
  関係者を番号で表した `«第十七条の二_銀行の関係»` はなくなり、規則は状況、当該銀行、当該会社（人）と事由を受け取る。
* 第一号から第八号までの株式等の取得その他の事象は、第十七条の四の実体 `«子会社化の事由»`（類型と、取得し又は株式等を
  所有する者）である。第二号・第四号から第八号までは第十七条の四第一項第一号から第六号までと同文であり、その定義を呼ぶ。
  第一号（担保権の実行）は同条の `«銀行又はその子会社による»` と類型で判断する。第三号の計画に基づく取得の事情はその
  取得の事実、「その取引先である会社」は取得した者と当該会社の間の事実（`«第十七条の六第一項第三号の事実»`）で問う
  （「合理的な」「相当の期間内に…見込まれる」は判断を要する事項）。この小さな状況は、銀行持株会社について同じことを
  定める第三十四条の二十も拡張できるよう分けた。
* 第九号の「新規事業分野開拓会社等」「事業再生会社」は第十七条の二第十二項の定義（`«第十七条の二_新規事業分野開拓会社»`・
  `«第十七条の二_事業再生会社»`・`«第十七条の二_地域活性化事業会社»`。第十三項の事業再生会社は同条第十二項ただし書により
  第七項の要件に該当するものに限る。）を、当該会社について処分を行おうとする日に呼ぶ。旧符号化は議決権に係る会社を
  記録として持つていたが、それは当該会社である。「やむを得ないと認められる理由」「著しく困難」は判断を要する事項。
* 第十号の「あらかじめ」は、承認を受けた日が基準議決権数を超えることとなる日以前であることとする。承認の対象となる
  理由のうち株式の転換は、その転換（`«子会社化の事由»`）を伴う。
* 第一項の事由 `«第十七条の六第一項の事由»` は、法第十六条の四の委任事項 `«銀行法».«内閣府令で定める事由により超えることと
  なつた»` に答える（defines）。`«第十七条の六_法第十六条の四第一項を適用しない»`（「法第十六条の四第二項に規定する」）は、当該銀行と
  当該会社の間の入力（超えることとなつた日）を、二人の間に生じた事由のうち第一項の事由に当たる最初のものの日で置き換え、
  法第十六条の四第二項をそのまま適用する。その判断だけが法第十六条の四の事実を要するので、状況 `«第十七条の六を法第十六条の四に適用する事実»` を分けた。
* 第二項の提出義務は、承認を受けようとする事由ごとに、基準議決権数を超えることとなる日に先立つ（あらかじめ）ものとし、
  銀行が府令の名指す金融庁長官に対して負う。第三項の審査は金融庁長官が申請をした銀行に対して行うもので、期限の定めがない
  ので `.continuing` とし、審査の対象（合理的な理由、処分の方法に関する方針の妥当性）は判断を要する事項とする。
-/

-- lint: allow reference 17_6/2/4 「次項の規定による審査をするため」は添付する書面の内容を示すだけで、書面を添付したかの判断は審査の結果によらない。
-- lint: allow duplicate-definition 17_6/1/9 第三十四条の二十第一項第九号は同文の判断事項を銀行持株会社について定める別の用語（文脈「銀行持株会社の議決権の処分」）で、本条の事実を用いて読む（同条の側にも同じ理由の allow がある。）。

open Horei «銀行法»

namespace «銀行法施行規則»

instrument "357M50000040010" "357M50000040010_20260930_508M60000002086" "府省令" "銀行法施行規則"

/-! ## 事実 -/

/-- 第一項: 当該銀行又はその子会社が国内の会社の議決権を基準議決権数を超えて取得し、又は保有することとなる一の事由。 -/
@[provision "17_6/1", term "事由" en "event", entity]
structure «第十七条の六の事由» where
  deriving Repr, DecidableEq

/-- 第一項各号: 事由がどの号に掲げる事由であるか。第一号から第八号までは株式等の取得その他の事象（第十七条の四の子会社化の
事由）を伴う。 -/
@[provision "17_6/1", term "次に掲げる事由" en "the following events"]
inductive «第十七条の六の事由の別» where
  /-- 第一号: 担保権の実行による株式等の取得。 -/
  | «担保権の実行による株式等の取得» («取得等» : Ref «子会社化の事由»)
  /-- 第二号: 代物弁済の受領による株式等の取得。 -/
  | «代物弁済の受領による株式等の取得» («取得等» : Ref «子会社化の事由»)
  /-- 第三号: 取引先である会社との間の合理的な経営改善のための計画に基づく株式等の取得。 -/
  | «経営改善のための計画に基づく株式等の取得» («取得等» : Ref «子会社化の事由»)
  /-- 第四号: 議決権を行使することができない株式又は持分に係る議決権の取得。 -/
  | «議決権を行使することができない株式等に係る議決権の取得» («取得等» : Ref «子会社化の事由»)
  /-- 第五号: 株式の転換。 -/
  | «株式の転換» («取得等» : Ref «子会社化の事由»)
  /-- 第六号: 株式等の併合若しくは分割又は株式無償割当て。 -/
  | «株式等の併合若しくは分割又は株式無償割当て» («取得等» : Ref «子会社化の事由»)
  /-- 第七号: 定款の変更による株式等に係る権利の内容又は一単元の株式の数の変更。 -/
  | «定款の変更による権利の内容又は一単元の株式の数の変更» («取得等» : Ref «子会社化の事由»)
  /-- 第八号: 自己の株式等の取得。 -/
  | «自己の株式等の取得» («取得等» : Ref «子会社化の事由»)
  /-- 第九号: 議決権を処分することができないこと。 -/
  | «議決権を処分することができない»
  /-- 第十号: あらかじめ金融庁長官の承認を受けた場合。 -/
  | «金融庁長官の承認に係る場合»
  deriving Repr, DecidableEq
attribute [provision "17_6/1/1", term "担保権の実行による株式等の取得" en "acquisition of shares, etc. through enforcement of a security interest"] «銀行法施行規則».«第十七条の六の事由の別».«担保権の実行による株式等の取得»
attribute [provision "17_6/1/2", term "代物弁済の受領による株式等の取得" en "acquisition of shares, etc. through receipt of payment in kind"] «銀行法施行規則».«第十七条の六の事由の別».«代物弁済の受領による株式等の取得»
attribute [provision "17_6/1/3", term "銀行又はその子会社の、その取引先である会社との間の合理的な経営改善のための計画に基づく株式等の取得" en "acquisition of shares, etc. by the bank or its subsidiary based on a reasonable business improvement plan with a company that is its business partner"] «銀行法施行規則».«第十七条の六の事由の別».«経営改善のための計画に基づく株式等の取得»
attribute [provision "17_6/1/4", term "銀行又はその子会社が所有する議決権を行使することができない株式又は持分に係る議決権の取得" en "acquisition of voting rights attached to non-voting shares or equity held by the bank or its subsidiary"] «銀行法施行規則».«第十七条の六の事由の別».«議決権を行使することができない株式等に係る議決権の取得»
attribute [provision "17_6/1/5", term "銀行又はその子会社が株式を所有する会社の株式の転換" en "conversion of shares of a company whose shares are held by the bank or its subsidiary"] «銀行法施行規則».«第十七条の六の事由の別».«株式の転換»
attribute [provision "17_6/1/6", term "株式等の併合若しくは分割又は株式無償割当て" en "consolidation or split of shares, etc. or allotment of shares without contribution"] «銀行法施行規則».«第十七条の六の事由の別».«株式等の併合若しくは分割又は株式無償割当て»
attribute [provision "17_6/1/7", term "定款の変更による株式等に係る権利の内容又は一単元の株式の数の変更" en "change in the content of rights attached to shares, etc. or in the number of shares constituting one unit by amendment of the articles of incorporation"] «銀行法施行規則».«第十七条の六の事由の別».«定款の変更による権利の内容又は一単元の株式の数の変更»
attribute [provision "17_6/1/8", term "自己の株式等の取得" en "acquisition of its own shares, etc."] «銀行法施行規則».«第十七条の六の事由の別».«自己の株式等の取得»
attribute [provision "17_6/1/9", term "当該議決権を処分することができないこと" en "being unable to dispose of the voting rights"] «銀行法施行規則».«第十七条の六の事由の別».«議決権を処分することができない»
attribute [provision "17_6/1/10", term "あらかじめ金融庁長官の承認を受けた場合" en "case where the Commissioner's approval has been obtained in advance"] «銀行法施行規則».«第十七条の六の事由の別».«金融庁長官の承認に係る場合»

/-- 第一項第九号: 議決権の処分の根拠となる第十七条の二の規定。 -/
@[provision "17_6/1/9", term "規定による処分" en "disposal under the provision"]
inductive «第十七条の六第一項第九号の処分の根拠» where
  /-- 新規事業分野開拓会社等の議決権についての第十七条の二第十二項の規定による処分。 -/
  | «第十七条の二第十二項»
  /-- 事業再生会社の議決権についての第十七条の二第十三項の規定による処分。 -/
  | «第十七条の二第十三項»
  deriving Repr, DecidableEq
attribute [provision "17_6/1/9", term "第十七条の二第十二項の規定による処分" en "disposal under Article 17-2(12)"] «銀行法施行規則».«第十七条の六第一項第九号の処分の根拠».«第十七条の二第十二項»
attribute [provision "17_6/1/9", term "同条第十三項の規定による処分" en "disposal under paragraph (13) of that Article"] «銀行法施行規則».«第十七条の六第一項第九号の処分の根拠».«第十七条の二第十三項»

/-- 第一項第十号: 承認の対象となる理由。 -/
@[provision "17_6/1/10", term "銀行又はその子会社の取引先である会社との間の合理的な経営改善のための計画に基づき取得した当該会社の発行する株式を当該会社の経営の状況の改善に伴い相当の期間内に処分するために必要な当該株式の転換（第五号に掲げる事由に該当するものを除く。）その他の合理的な理由"
    en "conversion of shares necessary to dispose, within a reasonable period, of shares acquired under a reasonable business improvement plan (excluding item (v)) or other reasonable grounds"]
inductive «第十七条の六第一項第十号の理由» where
  /-- 取引先である会社との間の合理的な経営改善のための計画に基づき取得した当該会社の発行する株式を当該会社の経営の
  状況の改善に伴い相当の期間内に処分するために必要な当該株式の転換（その転換）。 -/
  | «処分するために必要な株式の転換» («転換» : Ref «子会社化の事由»)
  /-- その他の合理的な理由。 -/
  | «その他の合理的な理由»
  deriving Repr, DecidableEq
attribute [provision "17_6/1/10", term "銀行又はその子会社の取引先である会社との間の合理的な経営改善のための計画に基づき取得した当該会社の発行する株式を当該会社の経営の状況の改善に伴い相当の期間内に処分するために必要な当該株式の転換（第五号に掲げる事由に該当するものを除く。）" en "conversion of shares necessary to dispose, within a reasonable period as the company's condition improves, of shares acquired under a reasonable business improvement plan with a business partner (excluding events under item (v))"] «銀行法施行規則».«第十七条の六第一項第十号の理由».«処分するために必要な株式の転換»
attribute [provision "17_6/1/10", term "その他の合理的な理由" en "other reasonable grounds"] «銀行法施行規則».«第十七条の六第一項第十号の理由».«その他の合理的な理由»

/-- 第二項: 承認申請書に添付する書面。 -/
@[provision "17_6/2", term "次に掲げる書面" en "the following documents"]
inductive «第十七条の六第二項の添付書面» where
  /-- 第一号: 理由書。 -/
  | «理由書»
  /-- 第二号: 当該承認に係る国内の会社の商号及び業務の内容を記載した書面。 -/
  | «国内の会社の商号及び業務の内容を記載した書面»
  /-- 第三号: 当該承認に係る国内の会社の議決権のうちその基準議決権数を超えて取得し、又は保有することとなつた部分の
  議決権の処分の方法に関する方針を記載した書面。 -/
  | «超える部分の議決権の処分の方法に関する方針を記載した書面»
  /-- 第四号: その他次項の規定による審査をするため参考となるべき事項を記載した書面。 -/
  | «審査をするため参考となるべき事項を記載した書面»
  deriving Repr, DecidableEq
attribute [provision "17_6/2/1", term "理由書" en "statement of reasons"] «銀行法施行規則».«第十七条の六第二項の添付書面».«理由書»
attribute [provision "17_6/2/2", term "当該承認に係る国内の会社の商号及び業務の内容を記載した書面" en "document stating the trade name and business of the domestic company concerned by the approval"] «銀行法施行規則».«第十七条の六第二項の添付書面».«国内の会社の商号及び業務の内容を記載した書面»
attribute [provision "17_6/2/3", term "当該承認に係る国内の会社の議決権のうちその基準議決権数を超えて取得し、又は保有することとなつた部分の議決権の処分の方法に関する方針を記載した書面" en "document stating the policy on the method of disposing of the portion of the voting rights of the domestic company concerned that came to be acquired or held in excess of the threshold number"] «銀行法施行規則».«第十七条の六第二項の添付書面».«超える部分の議決権の処分の方法に関する方針を記載した書面»
attribute [provision "17_6/2/4", term "その他次項の規定による審査をするため参考となるべき事項を記載した書面" en "other document stating matters that serve as reference for the examination under the next paragraph"] «銀行法施行規則».«第十七条の六第二項の添付書面».«審査をするため参考となるべき事項を記載した書面»

/-- 第一項第三号: 取引先である会社との間の合理的な経営改善のための計画に基づく株式等の取得に関する事実（取得は
第十七条の四の子会社化の事由）。 -/
@[provision "17_6/1/3", situation]
structure «第十七条の六第一項第三号の事実» extends «第十七条の四の事実» where
  /-- 当該会社が、株式等を取得する者（銀行又はその子会社）の取引先である会社であるか。 -/
  «第十七条の六_取引先である» : («取得する者» : Ref «民法».«人») → («会社» : Ref «民法».«人») → Bool
  /-- 取得がその取引先である会社との間の合理的な経営改善のための計画に基づくか（判断を要する。）。 -/
  «第十七条の六_取引先との合理的な経営改善のための計画に基づく» : Ref «子会社化の事由» → Bool
  /-- 当該銀行又はその子会社に対する当該会社の債務を消滅させるために行うものであるか。 -/
  «第十七条の六_会社の債務を消滅させるために行う» : Ref «子会社化の事由» → Bool
  /-- 当該株式等の取得によつて相当の期間内に当該会社の経営の状況が改善されることが見込まれるか（判断を要する。）。 -/
  «第十七条の六_相当の期間内に経営の状況が改善されることが見込まれる» : Ref «子会社化の事由» → Bool
attribute [provision "17_6/1/3", term "銀行又はその子会社の、その取引先である会社" en "a company that is a business partner of the bank or its subsidiary"] «銀行法施行規則».«第十七条の六第一項第三号の事実».«第十七条の六_取引先である»
attribute [provision "17_6/1/3", term "合理的な経営改善のための計画" en "reasonable business improvement plan"] «銀行法施行規則».«第十七条の六第一項第三号の事実».«第十七条の六_取引先との合理的な経営改善のための計画に基づく»
attribute [provision "17_6/1/3", term "当該銀行又はその子会社に対する当該会社の債務を消滅させるために行う" en "is made to extinguish the company's debts owed to the bank or its subsidiary"] «銀行法施行規則».«第十七条の六第一項第三号の事実».«第十七条の六_会社の債務を消滅させるために行う»
attribute [provision "17_6/1/3", term "相当の期間内に当該会社の経営の状況が改善されることが見込まれる" en "is expected to improve the company's business condition within a reasonable period"] «銀行法施行規則».«第十七条の六第一項第三号の事実».«第十七条の六_相当の期間内に経営の状況が改善されることが見込まれる»

/-- 本条の判断に必要な事実。第一号から第八号までは第十七条の四、第九号の会社は第十七条の二の事実による。 -/
@[provision "17_6", situation]
structure «第十七条の六の事実» extends «第十七条の二の事実», «第十七条の六第一項第三号の事実» where
  /-- その銀行又はその子会社がその会社の議決権を基準議決権数を超えて取得し、又は保有することとなる事由（すべてを
  日付の順に挙げる。）。 -/
  «第十七条の六_生じた事由» : («銀行» : Ref «民法».«人») → («会社» : Ref «民法».«人») → List (Ref «第十七条の六の事由»)
  /-- 事由がどの号に掲げる事由であるか。 -/
  «第十七条の六_事由の別» : Ref «第十七条の六の事由» → «第十七条の六の事由の別»
  /-- その事由により基準議決権数を超えて取得し、又は保有することとなつた日。 -/
  «第十七条の六_基準議決権数を超えることとなる日» : Ref «第十七条の六の事由» → Date
  /-- 第九号: 処分の根拠となる規定（第九号の事由である場合に限つて問う。）。 -/
  «第十七条の六第九号_処分の根拠» : Ref «第十七条の六の事由» → «第十七条の六第一項第九号の処分の根拠»
  /-- 第九号: 処分を行おうとする日。 -/
  «第十七条の六第九号_処分を行おうとする日» : Ref «第十七条の六の事由» → Date
  /-- 第九号: やむを得ないと認められる理由があるか（判断を要する。）。 -/
  «第十七条の六第九号_やむを得ないと認められる理由がある» : Ref «第十七条の六の事由» → Bool
  /-- 第九号: その理由により当該議決権を譲渡することが著しく困難であるか（判断を要する。）。 -/
  «第十七条の六第九号_議決権を譲渡することが著しく困難である» : Ref «第十七条の六の事由» → Bool
  /-- 第九号: そのため当該議決権を処分することができないか。 -/
  «第十七条の六第九号_議決権を処分することができない» : Ref «第十七条の六の事由» → Bool
  /-- 第十号: 承認の対象となる理由（第十号の事由である場合に限つて問う。）。 -/
  «第十七条の六第十号_理由» : Ref «第十七条の六の事由» → «第十七条の六第一項第十号の理由»
  /-- 第十号: その理由が合理的な理由であるか（判断を要する。）。 -/
  «第十七条の六第十号_合理的な理由である» : Ref «第十七条の六の事由» → Bool
  /-- 第十号: 金融庁長官の承認を受けた日。受けていなければ none。 -/
  «第十七条の六第十号_金融庁長官の承認を受けた日» : Ref «第十七条の六の事由» → Option Date
  /-- 第二項: 承認申請書を金融庁長官に提出した日。提出していなければ none。 -/
  «第十七条の六第二項_承認申請書を提出した日» : Ref «第十七条の六の事由» → Option Date
  /-- 第二項: 承認申請書に添付した書面（すべてを挙げる。）。 -/
  «第十七条の六第二項_添付した書面» : Ref «第十七条の六の事由» → List «第十七条の六第二項の添付書面»
  /-- 第三項: 金融庁長官が申請を審査したか（期限の定めのない義務の履行）。 -/
  «第十七条の六第三項_金融庁長官が審査した» : Ref «第十七条の六の事由» → Bool
  /-- 第三項: 当該申請をした銀行が基準議決権数を超えて議決権を所有し、又は保有することについて合理的な理由があるか
  （判断を要する。）。 -/
  «第十七条の六第三項_超えて所有又は保有することに合理的な理由がある» : Ref «第十七条の六の事由» → Bool
  /-- 第三項: 提出された処分の方法に関する方針が妥当なものであるか（判断を要する。）。 -/
  «第十七条の六第三項_処分の方法に関する方針が妥当である» : Ref «第十七条の六の事由» → Bool
attribute [provision "17_6/1", term "事由" en "events"] «銀行法施行規則».«第十七条の六の事実».«第十七条の六_生じた事由»
attribute [provision "17_6/1", term "次に掲げる事由" en "which of the following events"] «銀行法施行規則».«第十七条の六の事実».«第十七条の六_事由の別»
attribute [provision "17_6/2/3", term "基準議決権数を超えて取得し、又は保有することとなつた" en "came to be acquired or held in excess of the threshold number"] «銀行法施行規則».«第十七条の六の事実».«第十七条の六_基準議決権数を超えることとなる日»
attribute [provision "17_6/1/9", term "規定による処分" en "disposal under the provision"] «銀行法施行規則».«第十七条の六の事実».«第十七条の六第九号_処分の根拠»
attribute [provision "17_6/1/9", term "処分を行おうとする" en "is to make the disposal"] «銀行法施行規則».«第十七条の六の事実».«第十七条の六第九号_処分を行おうとする日»
attribute [provision "17_6/1/9", term "やむを得ないと認められる理由" en "unavoidable reason"] «銀行法施行規則».«第十七条の六の事実».«第十七条の六第九号_やむを得ないと認められる理由がある»
attribute [provision "17_6/1/9", term "議決権を譲渡することが著しく困難" en "transfer of voting rights is extremely difficult"] «銀行法施行規則».«第十七条の六の事実».«第十七条の六第九号_議決権を譲渡することが著しく困難である»
attribute [provision "17_6/1/9", term "当該議決権を処分することができない" en "is unable to dispose of the voting rights"] «銀行法施行規則».«第十七条の六の事実».«第十七条の六第九号_議決権を処分することができない»
attribute [provision "17_6/1/10", term "銀行又はその子会社の取引先である会社との間の合理的な経営改善のための計画に基づき取得した当該会社の発行する株式を当該会社の経営の状況の改善に伴い相当の期間内に処分するために必要な当該株式の転換（第五号に掲げる事由に該当するものを除く。）その他の合理的な理由" en "grounds for which approval is sought"] «銀行法施行規則».«第十七条の六の事実».«第十七条の六第十号_理由»
attribute [provision "17_6/1/10", term "合理的な理由" en "reasonable grounds"] «銀行法施行規則».«第十七条の六の事実».«第十七条の六第十号_合理的な理由である»
attribute [provision "17_6/1/10", term "金融庁長官の承認を受け" en "obtained the Commissioner's approval"] «銀行法施行規則».«第十七条の六の事実».«第十七条の六第十号_金融庁長官の承認を受けた日»
attribute [provision "17_6/2", term "金融庁長官に提出し" en "submitted to the Commissioner"] «銀行法施行規則».«第十七条の六の事実».«第十七条の六第二項_承認申請書を提出した日»
attribute [provision "17_6/2", term "次に掲げる書面" en "the following documents"] «銀行法施行規則».«第十七条の六の事実».«第十七条の六第二項_添付した書面»
attribute [provision "17_6/3", term "審査する" actor "金融庁長官" en "examines"] «銀行法施行規則».«第十七条の六の事実».«第十七条の六第三項_金融庁長官が審査した»
attribute [provision "17_6/3", term "基準議決権数を超えて議決権を所有し、又は保有することについて合理的な理由がある" en "there are reasonable grounds for owning or holding voting rights in excess of the threshold number"] «銀行法施行規則».«第十七条の六の事実».«第十七条の六第三項_超えて所有又は保有することに合理的な理由がある»
attribute [provision "17_6/3", term "提出される基準議決権数を超えて取得し、又は保有することとなつた部分の議決権の処分の方法に関する方針が妥当なものである" en "the submitted policy on disposing of the portion of voting rights acquired or held in excess of the threshold number is appropriate"] «銀行法施行規則».«第十七条の六の事実».«第十七条の六第三項_処分の方法に関する方針が妥当である»

/-- 法第十六条の四第二項への適用に必要な事実: 本条の事実と法第十六条の四の事実。 -/
@[provision "17_6/1", situation]
structure «第十七条の六を法第十六条の四に適用する事実» extends «第十七条の六の事実», «銀行法».«第十六条の四の事実» where

/-! ## 第一項第一号から第八号まで -/

/-- 第一項第一号: 銀行又はその子会社の担保権の実行による株式等の取得。 -/
@[provision "17_6/1/1", term "銀行又はその子会社の担保権の実行による株式等の取得"
    en "acquisition of shares, etc. through enforcement of a security interest by the bank or its subsidiary"]
def «第十七条の六第一項第一号» (w : «第十七条の四の事実») («当該銀行» : Ref «民法».«人»)
    («取得等» : Ref «子会社化の事由») : Prop :=
  «銀行又はその子会社による» w «当該銀行» «取得等» ∧
  (w.«第十七条の四_次に掲げる事由である» «取得等» = true ∧ w.«第十七条の四_事由の類型» «取得等» = .«担保権の実行による株式等の取得»)

instance (w : «第十七条の四の事実») (b : Ref «民法».«人») (e : Ref «子会社化の事由») :
    Decidable («第十七条の六第一項第一号» w b e) := by
  unfold «第十七条の六第一項第一号»; infer_instance

/-- 第一項第二号: 銀行又はその子会社の代物弁済の受領による株式等の取得（第十七条の四第一項第一号と同文）。 -/
@[provision "17_6/1/2", term "銀行又はその子会社の代物弁済の受領による株式等の取得"
    en "acquisition of shares, etc. through receipt of payment in kind by the bank or its subsidiary"]
def «第十七条の六第一項第二号» (w : «第十七条の四の事実») («当該銀行» : Ref «民法».«人»)
    («取得等» : Ref «子会社化の事由») : Prop :=
  «第十七条の四第一項第一号の事由» w «当該銀行» «取得等»

instance (w : «第十七条の四の事実») (b : Ref «民法».«人») (e : Ref «子会社化の事由») :
    Decidable («第十七条の六第一項第二号» w b e) := by
  unfold «第十七条の六第一項第二号»; infer_instance

/-- 第一項第三号: 取引先である会社との間の合理的な経営改善のための計画である（判断を要する。）。 -/
@[provision "17_6/1/3", term "合理的な経営改善のための計画"
    en "reasonable business improvement plan" status "open"]
def «第十七条の六第一項第三号_合理的な経営改善のための計画» (w : «第十七条の六第一項第三号の事実»)
    («取得等» : Ref «子会社化の事由») : Prop :=
  w.«第十七条の六_取引先との合理的な経営改善のための計画に基づく» «取得等» = true

instance (w : «第十七条の六第一項第三号の事実») (e : Ref «子会社化の事由») :
    Decidable («第十七条の六第一項第三号_合理的な経営改善のための計画» w e) := by
  unfold «第十七条の六第一項第三号_合理的な経営改善のための計画»; infer_instance

/-- 第一項第三号括弧書: 相当の期間内に当該会社の経営の状況が改善されることが見込まれる（判断を要する。）。 -/
@[provision "17_6/1/3", term "相当の期間内に当該会社の経営の状況が改善されることが見込まれる" en "is expected to improve the company's business condition within a reasonable period" status "open"]
def «第十七条の六第一項第三号_相当の期間内に改善が見込まれる» (w : «第十七条の六第一項第三号の事実»)
    («取得等» : Ref «子会社化の事由») : Prop :=
  w.«第十七条の六_相当の期間内に経営の状況が改善されることが見込まれる» «取得等» = true

instance (w : «第十七条の六第一項第三号の事実») (e : Ref «子会社化の事由») :
    Decidable («第十七条の六第一項第三号_相当の期間内に改善が見込まれる» w e) := by
  unfold «第十七条の六第一項第三号_相当の期間内に改善が見込まれる»; infer_instance

/-- 第一項第三号: 銀行又はその子会社の、その取引先である会社（当該会社）との間の合理的な経営改善のための計画に基づく
株式等の取得（当該銀行又はその子会社に対する当該会社の債務を消滅させるために行うものであつて、当該株式等の取得によつて
相当の期間内に当該会社の経営の状況が改善されることが見込まれるものに限る。）。 -/
@[provision "17_6/1/3", term "銀行又はその子会社の、その取引先である会社との間の合理的な経営改善のための計画に基づく株式等の取得（当該銀行又はその子会社に対する当該会社の債務を消滅させるために行うものであつて、当該株式等の取得によつて相当の期間内に当該会社の経営の状況が改善されることが見込まれるものに限る。）"
    en "acquisition of shares, etc. by the bank or its subsidiary based on a reasonable business improvement plan with a business partner (limited to one made to extinguish the partner's debts and expected to improve its condition within a reasonable period)"]
def «第十七条の六第一項第三号» (w : «第十七条の六第一項第三号の事実») («当該銀行» «当該会社» : Ref «民法».«人»)
    («取得等» : Ref «子会社化の事由») : Prop :=
  «銀行又はその子会社による» w.«to第十七条の四の事実» «当該銀行» «取得等» ∧
  w.«第十七条の六_取引先である» (w.«第十七条の四_取得し又は株式等を所有する者» «取得等») «当該会社» = true ∧
  «第十七条の六第一項第三号_合理的な経営改善のための計画» w «取得等» ∧
  w.«第十七条の六_会社の債務を消滅させるために行う» «取得等» = true ∧
  «第十七条の六第一項第三号_相当の期間内に改善が見込まれる» w «取得等»

instance (w : «第十七条の六第一項第三号の事実») (b c : Ref «民法».«人») (e : Ref «子会社化の事由») :
    Decidable («第十七条の六第一項第三号» w b c e) := by
  unfold «第十七条の六第一項第三号»; infer_instance

/-- 第一項第四号: 銀行又はその子会社が所有する議決権を行使することができない株式又は持分に係る議決権の取得（当該
銀行又はその子会社の意思によらない事象の発生により取得するものに限る。第十七条の四第一項第二号と同文）。 -/
@[provision "17_6/1/4", term "銀行又はその子会社が所有する議決権を行使することができない株式又は持分に係る議決権の取得（当該銀行又はその子会社の意思によらない事象の発生により取得するものに限る。）"
    en "acquisition of voting rights attached to non-voting shares or equity held by the bank or its subsidiary (limited to acquisition through an event not caused by their will)"]
def «第十七条の六第一項第四号» (w : «第十七条の四の事実») («当該銀行» : Ref «民法».«人»)
    («取得等» : Ref «子会社化の事由») : Prop :=
  «第十七条の四第一項第二号の事由» w «当該銀行» «取得等»

instance (w : «第十七条の四の事実») (b : Ref «民法».«人») (e : Ref «子会社化の事由») :
    Decidable («第十七条の六第一項第四号» w b e) := by
  unfold «第十七条の六第一項第四号»; infer_instance

/-- 第一項第五号: 銀行又はその子会社が株式を所有する会社の株式の転換（当該銀行又はその子会社の請求による場合を
除く。第十七条の四第一項第三号と同文）。 -/
@[provision "17_6/1/5", term "銀行又はその子会社が株式を所有する会社の株式の転換（当該銀行又はその子会社の請求による場合を除く。）"
    en "conversion of shares of a company whose shares are held by the bank or its subsidiary (excluding conversion at their request)"]
def «第十七条の六第一項第五号» (w : «第十七条の四の事実») («当該銀行» : Ref «民法».«人»)
    («取得等» : Ref «子会社化の事由») : Prop :=
  «第十七条の四第一項第三号の事由» w «当該銀行» «取得等»

instance (w : «第十七条の四の事実») (b : Ref «民法».«人») (e : Ref «子会社化の事由») :
    Decidable («第十七条の六第一項第五号» w b e) := by
  unfold «第十七条の六第一項第五号»; infer_instance

/-- 第一項第六号: 銀行又はその子会社が株式等を所有する会社の株式等の併合若しくは分割又は株式無償割当て（第十七条の
四第一項第四号と同文）。 -/
@[provision "17_6/1/6", term "銀行又はその子会社が株式等を所有する会社の株式等の併合若しくは分割又は株式無償割当て"
    en "consolidation or split of shares, etc. or allotment of shares without contribution of a company whose shares, etc. are held by the bank or its subsidiary"]
def «第十七条の六第一項第六号» (w : «第十七条の四の事実») («当該銀行» : Ref «民法».«人»)
    («取得等» : Ref «子会社化の事由») : Prop :=
  «第十七条の四第一項第四号の事由» w «当該銀行» «取得等»

instance (w : «第十七条の四の事実») (b : Ref «民法».«人») (e : Ref «子会社化の事由») :
    Decidable («第十七条の六第一項第六号» w b e) := by
  unfold «第十七条の六第一項第六号»; infer_instance

/-- 第一項第七号: 銀行又はその子会社が株式等を所有する会社の定款の変更による株式等に係る権利の内容又は一単元の株式の
数の変更（第十七条の四第一項第五号と同文）。 -/
@[provision "17_6/1/7", term "銀行又はその子会社が株式等を所有する会社の定款の変更による株式等に係る権利の内容又は一単元の株式の数の変更"
    en "change in the content of rights attached to shares, etc. or in the number of shares constituting one unit by amendment of the articles of a company whose shares, etc. are held by the bank or its subsidiary"]
def «第十七条の六第一項第七号» (w : «第十七条の四の事実») («当該銀行» : Ref «民法».«人»)
    («取得等» : Ref «子会社化の事由») : Prop :=
  «第十七条の四第一項第五号の事由» w «当該銀行» «取得等»

instance (w : «第十七条の四の事実») (b : Ref «民法».«人») (e : Ref «子会社化の事由») :
    Decidable («第十七条の六第一項第七号» w b e) := by
  unfold «第十七条の六第一項第七号»; infer_instance

/-- 第一項第八号: 銀行又はその子会社が株式等を所有する会社の自己の株式等の取得（第十七条の四第一項第六号と同文）。 -/
@[provision "17_6/1/8", term "銀行又はその子会社が株式等を所有する会社の自己の株式等の取得"
    en "acquisition of its own shares, etc. by a company whose shares, etc. are held by the bank or its subsidiary"]
def «第十七条の六第一項第八号» (w : «第十七条の四の事実») («当該銀行» : Ref «民法».«人»)
    («取得等» : Ref «子会社化の事由») : Prop :=
  «第十七条の四第一項第六号の事由» w «当該銀行» «取得等»

instance (w : «第十七条の四の事実») (b : Ref «民法».«人») (e : Ref «子会社化の事由») :
    Decidable («第十七条の六第一項第八号» w b e) := by
  unfold «第十七条の六第一項第八号»; infer_instance

/-! ## 第一項第九号 -/

/-- 第一項第九号: 新規事業分野開拓会社等の議決権について第十七条の二第十二項の規定による処分を行おうとするとき又は事業
再生会社の議決権について同条第十三項の規定による処分を行おうとするとき。処分を行おうとする議決権に係る会社（当該会社）が、
処分の根拠に応じ、新規事業分野開拓会社等（第十七条の二第十二項）又は事業再生会社（同項ただし書により同条第七項の要件に
該当するものに限る。）である。 -/
@[provision "17_6/1/9", term "新規事業分野開拓会社等の議決権について第十七条の二第十二項の規定による処分を行おうとするとき又は事業再生会社の議決権について同条第十三項の規定による処分を行おうとするとき"
    en "when the bank is to dispose of voting rights in a new business field pioneering company, etc. under Article 17-2(12) or of voting rights in a business revitalization company under paragraph (13) of that Article"]
def «第十七条の六第一項第九号_処分の対象の会社» (w : «第十七条の六の事実») («当該銀行» «当該会社» : Ref «民法».«人»)
    («事由» : Ref «第十七条の六の事由») : Prop :=
  match w.«第十七条の六第九号_処分の根拠» «事由» with
  | .«第十七条の二第十二項» =>
      «第十七条の二_新規事業分野開拓会社» w.«to第十七条の二の事実» «当該銀行» «当該会社»
        (w.«第十七条の六第九号_処分を行おうとする日» «事由») ∨
      «第十七条の二_事業再生会社» w.«to第十七条の二の事実» «当該銀行» «当該会社»
        (w.«第十七条の六第九号_処分を行おうとする日» «事由») ∨
      «第十七条の二_地域活性化事業会社» w.«to第十七条の二の事実» «当該銀行» «当該会社»
        (w.«第十七条の六第九号_処分を行おうとする日» «事由»)
  | .«第十七条の二第十三項» =>
      «第十七条の二_第七項の要件に該当する事業再生会社» w.«to第十七条の二の事実» «当該銀行» «当該会社»
        (w.«第十七条の六第九号_処分を行おうとする日» «事由»)

instance (w : «第十七条の六の事実») (b c : Ref «民法».«人») (x : Ref «第十七条の六の事由») :
    Decidable («第十七条の六第一項第九号_処分の対象の会社» w b c x) := by
  unfold «第十七条の六第一項第九号_処分の対象の会社»; split <;> infer_instance

/-- 第一項第九号: やむを得ないと認められる理由（判断を要する。）。 -/
@[provision "17_6/1/9", term "やむを得ないと認められる理由"
    en "unavoidable reason (disposal of voting rights)" status "open"]
def «第十七条の六第一項第九号_やむを得ないと認められる理由» (w : «第十七条の六の事実») («事由» : Ref «第十七条の六の事由») :
    Prop :=
  w.«第十七条の六第九号_やむを得ないと認められる理由がある» «事由» = true

instance (w : «第十七条の六の事実») (x : Ref «第十七条の六の事由») :
    Decidable («第十七条の六第一項第九号_やむを得ないと認められる理由» w x) := by
  unfold «第十七条の六第一項第九号_やむを得ないと認められる理由»; infer_instance

/-- 第一項第九号: 議決権を譲渡することが著しく困難である（判断を要する。）。 -/
@[provision "17_6/1/9", term "議決権を譲渡することが著しく困難"
    en "transfer of voting rights is extremely difficult" status "open"]
def «第十七条の六第一項第九号_譲渡することが著しく困難» (w : «第十七条の六の事実») («事由» : Ref «第十七条の六の事由») :
    Prop :=
  w.«第十七条の六第九号_議決権を譲渡することが著しく困難である» «事由» = true

instance (w : «第十七条の六の事実») (x : Ref «第十七条の六の事由») :
    Decidable («第十七条の六第一項第九号_譲渡することが著しく困難» w x) := by
  unfold «第十七条の六第一項第九号_譲渡することが著しく困難»; infer_instance

/-- 第一項第九号: 新規事業分野開拓会社等の議決権について第十七条の二第十二項の規定による処分を行おうとするとき又は
事業再生会社の議決権について同条第十三項の規定による処分を行おうとするときにおいて、やむを得ないと認められる理由により
当該議決権を譲渡することが著しく困難であるため当該議決権を処分することができないこと。 -/
@[provision "17_6/1/9", term "新規事業分野開拓会社等の議決権について第十七条の二第十二項の規定による処分を行おうとするとき又は事業再生会社の議決権について同条第十三項の規定による処分を行おうとするときにおいて、やむを得ないと認められる理由により当該議決権を譲渡することが著しく困難であるため当該議決権を処分することができないこと"
    en "being unable to dispose of the voting rights because their transfer is extremely difficult for an unavoidable reason, when disposing of them under Article 17-2(12) or (13)"]
def «第十七条の六第一項第九号» (w : «第十七条の六の事実») («当該銀行» «当該会社» : Ref «民法».«人»)
    («事由» : Ref «第十七条の六の事由») : Prop :=
  «第十七条の六第一項第九号_処分の対象の会社» w «当該銀行» «当該会社» «事由» ∧
  «第十七条の六第一項第九号_やむを得ないと認められる理由» w «事由» ∧
  «第十七条の六第一項第九号_譲渡することが著しく困難» w «事由» ∧
  w.«第十七条の六第九号_議決権を処分することができない» «事由» = true

instance (w : «第十七条の六の事実») (b c : Ref «民法».«人») (x : Ref «第十七条の六の事由») :
    Decidable («第十七条の六第一項第九号» w b c x) := by
  unfold «第十七条の六第一項第九号»; infer_instance

/-! ## 第一項第十号 -/

/-- 第一項第十号: 合理的な理由（判断を要する。）。 -/
@[provision "17_6/1/10", term "合理的な理由"
    en "reasonable grounds (approval of holding voting rights)" status "open"]
def «第十七条の六第一項第十号_合理的な理由» (w : «第十七条の六の事実») («事由» : Ref «第十七条の六の事由») : Prop :=
  w.«第十七条の六第十号_合理的な理由である» «事由» = true

instance (w : «第十七条の六の事実») (x : Ref «第十七条の六の事由») :
    Decidable («第十七条の六第一項第十号_合理的な理由» w x) := by
  unfold «第十七条の六第一項第十号_合理的な理由»; infer_instance

/-- 第一項第十号: 銀行又はその子会社の取引先である会社との間の合理的な経営改善のための計画に基づき取得した当該会社の発行
する株式を当該会社の経営の状況の改善に伴い相当の期間内に処分するために必要な当該株式の転換（第五号に掲げる事由に該当
するものを除く。）その他の合理的な理由があることについてあらかじめ（基準議決権数を超えることとなる日以前に）金融庁長官の
承認を受けた場合。 -/
@[provision "17_6/1/10", term "銀行又はその子会社の取引先である会社との間の合理的な経営改善のための計画に基づき取得した当該会社の発行する株式を当該会社の経営の状況の改善に伴い相当の期間内に処分するために必要な当該株式の転換（第五号に掲げる事由に該当するものを除く。）その他の合理的な理由があることについてあらかじめ金融庁長官の承認を受けた場合"
    en "case where the Commissioner's approval has been obtained in advance that there are reasonable grounds, such as a conversion of shares necessary to dispose of shares acquired under a business improvement plan (excluding item (v))"]
def «第十七条の六第一項第十号» (w : «第十七条の六の事実») («当該銀行» : Ref «民法».«人»)
    («事由» : Ref «第十七条の六の事由») : Prop :=
  (match w.«第十七条の六第十号_理由» «事由» with
   | .«処分するために必要な株式の転換» e =>
       (w.«第十七条の四_次に掲げる事由である» e = true ∧ w.«第十七条の四_事由の類型» e = .«株式の転換») ∧
       ¬ «第十七条の六第一項第五号» w.«to第十七条の四の事実» «当該銀行» e ∧
       «第十七条の六第一項第十号_合理的な理由» w «事由»
   | .«その他の合理的な理由» => «第十七条の六第一項第十号_合理的な理由» w «事由») ∧
  ∃ a ∈ (w.«第十七条の六第十号_金融庁長官の承認を受けた日» «事由»).toList,
    a ≤ w.«第十七条の六_基準議決権数を超えることとなる日» «事由»

instance (w : «第十七条の六の事実») (b : Ref «民法».«人») (x : Ref «第十七条の六の事由») :
    Decidable («第十七条の六第一項第十号» w b x) := by
  unfold «第十七条の六第一項第十号»; split <;> infer_instance

/-! ## 第一項 -/

/-- 第一項: 法第十六条の四第二項に規定する内閣府令で定める事由は、次に掲げる事由とする。当該銀行又はその子会社が当該会社の
議決権を基準議決権数を超えて取得し、又は保有することとなる事由が、その号に掲げる事由に当たる。 -/
@[provision "17_6/1", term "法第十六条の四第二項に規定する内閣府令で定める事由は、次に掲げる事由とする"
    en "the grounds specified by Cabinet Office Order under Article 16-4(2) of the Act are the following", defines «銀行法».«内閣府令で定める事由により超えることとなつた»]
def «第十七条の六第一項の事由» (w : «第十七条の六の事実») («当該銀行» «当該会社» : Ref «民法».«人»)
    («事由» : Ref «第十七条の六の事由») : Prop :=
  «銀行» w.«to銀行の事実» «当該銀行» ∧
  match w.«第十七条の六_事由の別» «事由» with
  | .«担保権の実行による株式等の取得» e => «第十七条の六第一項第一号» w.«to第十七条の四の事実» «当該銀行» e
  | .«代物弁済の受領による株式等の取得» e => «第十七条の六第一項第二号» w.«to第十七条の四の事実» «当該銀行» e
  | .«経営改善のための計画に基づく株式等の取得» e =>
      «第十七条の六第一項第三号» w.«to第十七条の六第一項第三号の事実» «当該銀行» «当該会社» e
  | .«議決権を行使することができない株式等に係る議決権の取得» e =>
      «第十七条の六第一項第四号» w.«to第十七条の四の事実» «当該銀行» e
  | .«株式の転換» e => «第十七条の六第一項第五号» w.«to第十七条の四の事実» «当該銀行» e
  | .«株式等の併合若しくは分割又は株式無償割当て» e => «第十七条の六第一項第六号» w.«to第十七条の四の事実» «当該銀行» e
  | .«定款の変更による権利の内容又は一単元の株式の数の変更» e =>
      «第十七条の六第一項第七号» w.«to第十七条の四の事実» «当該銀行» e
  | .«自己の株式等の取得» e => «第十七条の六第一項第八号» w.«to第十七条の四の事実» «当該銀行» e
  | .«議決権を処分することができない» => «第十七条の六第一項第九号» w «当該銀行» «当該会社» «事由»
  | .«金融庁長官の承認に係る場合» => «第十七条の六第一項第十号» w «当該銀行» «事由»

instance (w : «第十七条の六の事実») (b c : Ref «民法».«人») (x : Ref «第十七条の六の事由») :
    Decidable («第十七条の六第一項の事由» w b c x) := by
  unfold «第十七条の六第一項の事由»; split <;> infer_instance

/-- 第一項（法第十六条の四第二項に規定する）: 当該銀行と当該会社の間の、内閣府令で定める事由により超えることとなつた日の
入力（委任事項）を、二人の間に生じた事由（日付の順）のうち第一項の事由に当たる最初のものにより基準議決権数を超えて取得し、
又は保有することとなつた日（当たるものがなければ none）で置き換え、法第十六条の四第二項をそのまま適用する（一年の保有制限を
含む。）。法第十六条の四第一項の規定は適用しない。 -/
@[provision "17_6/1", term "法第十六条の四第二項に規定する"
    en "provided in Article 16-4(2) of the Act"]
def «第十七条の六_法第十六条の四第一項を適用しない» («基準日» : Date) (w : «第十七条の六を法第十六条の四に適用する事実»)
    («当該銀行» «当該会社» : Ref «民法».«人») : Prop :=
  «第二項により第一項を適用しない» «基準日»
    { w.«to第十六条の四の事実» with
      «内閣府令で定める事由により超えることとなつた日» := fun b c =>
        if b = «当該銀行» ∧ c = «当該会社» then
          (((w.«第十七条の六_生じた事由» «当該銀行» «当該会社»).filter
              fun x => decide («第十七条の六第一項の事由» w.«to第十七条の六の事実» «当該銀行» «当該会社» x)).map
            fun x => w.«第十七条の六_基準議決権数を超えることとなる日» x).head?
        else w.«内閣府令で定める事由により超えることとなつた日» b c }
    «当該銀行» «当該会社»

instance («基準日» : Date) (w : «第十七条の六を法第十六条の四に適用する事実») (b c : Ref «民法».«人») :
    Decidable («第十七条の六_法第十六条の四第一項を適用しない» «基準日» w b c) := by
  unfold «第十七条の六_法第十六条の四第一項を適用しない»; infer_instance

/-! ## 第二項 -/

/-- 第二項: 承認申請書に次に掲げる書面（第一号から第四号まで）をすべて添付した。 -/
@[provision "17_6/2", term "承認申請書に次に掲げる書面を添付し"
    en "attached the following documents to the written application for approval"]
def «第十七条の六第二項_書面を添付した» (w : «第十七条の六の事実») («事由» : Ref «第十七条の六の事由») : Prop :=
  .«理由書» ∈ w.«第十七条の六第二項_添付した書面» «事由» ∧
  .«国内の会社の商号及び業務の内容を記載した書面» ∈ w.«第十七条の六第二項_添付した書面» «事由» ∧
  .«超える部分の議決権の処分の方法に関する方針を記載した書面» ∈ w.«第十七条の六第二項_添付した書面» «事由» ∧
  .«審査をするため参考となるべき事項を記載した書面» ∈ w.«第十七条の六第二項_添付した書面» «事由»

instance (w : «第十七条の六の事実») (x : Ref «第十七条の六の事由») :
    Decidable («第十七条の六第二項_書面を添付した» w x) := by
  unfold «第十七条の六第二項_書面を添付した»; infer_instance

/-- 第二項: 銀行は、前項第十号の承認を受けようとするときは、承認申請書に次に掲げる書面を添付して金融庁長官に提出しなけ
ればならない。事由が第十号の承認に係るものであるとき、基準議決権数を超えることとなる日に先立つて（あらかじめ）、当該銀行が
金融庁長官に対して負う。 -/
@[provision "17_6/2", term "前項第十号の承認を受けようとするときは、承認申請書に次に掲げる書面を添付して金融庁長官に提出しなければならない"
    en "when seeking the approval under item (x) of the preceding paragraph, the bank must submit to the Commissioner a written application for approval with the following documents attached"]
def «第十七条の六第二項_承認申請書の提出義務» (w : «第十七条の六の事実») («当該銀行» : Ref «民法».«人»)
    («事由» : Ref «第十七条の六の事由») : Option (Duty «民法».«人» «国家行政組織法».«行政機関») :=
  if w.«第十七条の六_事由の別» «事由» = .«金融庁長官の承認に係る場合» ∧ «銀行» w.«to銀行の事実» «当該銀行» then
    some { obligor := .person «当該銀行»
           owedTo := .organ «金融庁設置法».«金融庁長官»
           deadline := .inAdvanceOf (w.«第十七条の六_基準議決権数を超えることとなる日» «事由») }
  else none

/-- 第二項: 提出義務を履行している（書面を添付した承認申請書を期限内に提出した。）。 -/
@[provision "17_6/2", term "承認申請書に次に掲げる書面を添付して金融庁長官に提出し"
    en "submitted to the Commissioner a written application for approval with the following documents attached"]
def «第十七条の六第二項_承認申請書の提出義務を履行している» (w : «第十七条の六の事実») («当該銀行» : Ref «民法».«人»)
    («事由» : Ref «第十七条の六の事由») : Prop :=
  ∀ d ∈ («第十七条の六第二項_承認申請書の提出義務» w «当該銀行» «事由»).toList,
    «第十七条の六第二項_書面を添付した» w «事由» ∧
    ∃ s ∈ (w.«第十七条の六第二項_承認申請書を提出した日» «事由»).toList, d.deadline.metBy s false = true

instance (w : «第十七条の六の事実») (b : Ref «民法».«人») (x : Ref «第十七条の六の事由») :
    Decidable («第十七条の六第二項_承認申請書の提出義務を履行している» w b x) := by
  unfold «第十七条の六第二項_承認申請書の提出義務を履行している»; infer_instance

/-! ## 第三項 -/

/-- 第三項: 当該申請をした銀行が基準議決権数を超えて議決権を所有し、又は保有することについて合理的な理由がある
（判断を要する。）。 -/
@[provision "17_6/3", term "基準議決権数を超えて議決権を所有し、又は保有することについて合理的な理由がある" en "there are reasonable grounds for owning or holding voting rights in excess of the threshold number" status "open"]
def «第十七条の六第三項_合理的な理由がある» (w : «第十七条の六の事実») («事由» : Ref «第十七条の六の事由») : Prop :=
  w.«第十七条の六第三項_超えて所有又は保有することに合理的な理由がある» «事由» = true

instance (w : «第十七条の六の事実») (x : Ref «第十七条の六の事由») :
    Decidable («第十七条の六第三項_合理的な理由がある» w x) := by
  unfold «第十七条の六第三項_合理的な理由がある»; infer_instance

/-- 第三項: 提出される基準議決権数を超えて取得し、又は保有することとなつた部分の議決権の処分の方法に関する方針が妥当な
ものである（判断を要する。）。 -/
@[provision "17_6/3", term "提出される基準議決権数を超えて取得し、又は保有することとなつた部分の議決権の処分の方法に関する方針が妥当なものである" en "the submitted policy on disposing of the portion of voting rights acquired or held in excess of the threshold number is appropriate" status "open"]
def «第十七条の六第三項_方針が妥当» (w : «第十七条の六の事実») («事由» : Ref «第十七条の六の事由») : Prop :=
  w.«第十七条の六第三項_処分の方法に関する方針が妥当である» «事由» = true

instance (w : «第十七条の六の事実») (x : Ref «第十七条の六の事由») : Decidable («第十七条の六第三項_方針が妥当» w x) := by
  unfold «第十七条の六第三項_方針が妥当»; infer_instance

/-- 第三項: 金融庁長官は、前項の規定による承認の申請があつたときは、当該申請をした銀行が基準議決権数を超えて議決権を
所有し、又は保有することについて合理的な理由があるかどうか、及び処分の方法に関する方針が妥当なものであるかどうかを
審査するものとする（期限の定めがない。申請をした銀行に対して行う。）。 -/
@[provision "17_6/3", term "金融庁長官は、前項の規定による承認の申請があつたときは、当該申請をした銀行が基準議決権数を超えて議決権を所有し、又は保有することについて合理的な理由があるかどうか、及び提出される基準議決権数を超えて取得し、又は保有することとなつた部分の議決権の処分の方法に関する方針が妥当なものであるかどうかを審査するものとする"
    en "upon an application for approval under the preceding paragraph, the Commissioner is to examine whether the applicant bank has reasonable grounds for owning or holding voting rights in excess of the threshold number and whether the submitted disposal policy is appropriate"]
def «第十七条の六第三項_審査義務» (w : «第十七条の六の事実») («当該銀行» : Ref «民法».«人»)
    («事由» : Ref «第十七条の六の事由») : Option (Duty «民法».«人» «国家行政組織法».«行政機関») :=
  if w.«第十七条の六_事由の別» «事由» = .«金融庁長官の承認に係る場合» ∧ «銀行» w.«to銀行の事実» «当該銀行» ∧
      (w.«第十七条の六第二項_承認申請書を提出した日» «事由»).isSome = true then
    some { obligor := .organ «金融庁設置法».«金融庁長官»
           owedTo := .person «当該銀行»
           deadline := .continuing }
  else none

/-- 第三項: 審査義務を履行している（当該申請をした銀行について二つの事項を審査した。）。 -/
@[provision "17_6/3", term "当該申請をした銀行が基準議決権数を超えて議決権を所有し、又は保有することについて合理的な理由があるかどうか、及び提出される基準議決権数を超えて取得し、又は保有することとなつた部分の議決権の処分の方法に関する方針が妥当なものであるかどうかを審査する"
    en "examines whether the applicant bank has reasonable grounds and whether the submitted disposal policy is appropriate"]
def «第十七条の六第三項_審査義務を履行している» (w : «第十七条の六の事実») («当該銀行» : Ref «民法».«人»)
    («事由» : Ref «第十七条の六の事由») : Prop :=
  ∀ _d ∈ («第十七条の六第三項_審査義務» w «当該銀行» «事由»).toList,
    w.«第十七条の六第三項_金融庁長官が審査した» «事由» = true

instance (w : «第十七条の六の事実») (b : Ref «民法».«人») (x : Ref «第十七条の六の事由») :
    Decidable («第十七条の六第三項_審査義務を履行している» w b x) := by
  unfold «第十七条の六第三項_審査義務を履行している»; infer_instance

end «銀行法施行規則»
