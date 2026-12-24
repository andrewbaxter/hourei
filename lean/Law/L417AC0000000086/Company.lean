import Horei
import Law.L129AC0000000089.Persons

/-!
# 会社法 第二条（定義）

会社法のうち、他の法令が用いる第二条の定義を、第二条の文言どおりに符号化する。会社法の他の条は
符号化されていないので、第二条が他の条に委ねる判断（「この法律の規定により取締役会を置かなければ
ならない株式会社」など）と法務省令に委ねる判断は、問う事実（`status "external"`、`status "delegated"`）
のままである。

* 一の会社に関する事実は `«会社»`（第一号の「会社」）に持つ。会社の種類（第一号）、定款の定め（第五号）、
  貸借対照表の額（第六号）、機関（第七号から第十三号まで）を問い、第五号から第十三号までの各定義は
  これを読む定義である。
* 他の法令の規律は、ある者の会社としての事実を人ごとの状況 `«会社の事実»` で問い、自らは問わない（その状況が
  これを `extends` する。）。会社と他の者との関係の事実（第二号から第四号の二まで、第十五号、第十六号）は
  `«第二条の関係の事実»` に持つ。第二号の「外国の団体」は民法の置き場（`«民法».«会社法第二条の事実»`）が
  既に問うので、これを `extends` する。
* 株式、新株予約権、社債、事業年度、配当財産、組織再編の各行為（第十四号、第十七号から第三十二号の二まで）
  と公告方法（第三十三号・第三十四号）は、定義された語を種類（`entity`）として宣言する。その事実は、
  それらを用いる条が符号化されるときに加わる。
-/

open Horei

namespace «会社法»

instrument "417AC0000000086" "417AC0000000086_20260812_508AC0000000064" "法律" "会社法"

/-- 第二条柱書: この法律において、次の各号に掲げる用語の意義は、当該各号に定めるところによる。 -/
@[provision "2/1", term "この法律において、次の各号に掲げる用語の意義は、当該各号に定めるところによる"
    en "in this Act, the meanings of the terms listed in the following items are as prescribed respectively in those items", entity]
structure «第二条の用語の定義» where
  deriving Repr, DecidableEq

/-! ## 第一号 会社 -/

/-- 第二条第一号: 会社の種類（株式会社、合名会社、合資会社又は合同会社）。会社はこのうちの一つである。 -/
@[provision "2/1/1"]
inductive «会社の種類» where
  /-- 株式会社。 -/
  | «株式会社»
  /-- 合名会社。 -/
  | «合名会社»
  /-- 合資会社。 -/
  | «合資会社»
  /-- 合同会社。 -/
  | «合同会社»
  deriving Repr, DecidableEq
attribute [provision "2/1/1", term "株式会社" en "stock company"] «会社法».«会社の種類».«株式会社»
attribute [provision "2/1/1", term "合名会社" en "general partnership company"] «会社法».«会社の種類».«合名会社»
attribute [provision "2/1/1", term "合資会社" en "limited partnership company"] «会社法».«会社の種類».«合資会社»
attribute [provision "2/1/1", term "合同会社" en "limited liability company"] «会社法».«会社の種類».«合同会社»

/-- 第二条第一号の会社（株式会社、合名会社、合資会社又は合同会社）。一の会社に関する事実: 会社の種類、
定款の定め（第五号）、最終事業年度に係る貸借対照表の額（第六号）、機関（第七号から第十三号まで）。
株式会社でなければ第五号以下の事実は読まれない。 -/
@[provision "2/1/1", term "会社株式会社、合名会社、合資会社又は合同会社をいう"
    en "\"company\" means a stock company, general partnership company, limited partnership company or limited liability company"]
structure «会社» where
  /-- 株式会社、合名会社、合資会社又は合同会社の別。 -/
  «種類» : «会社の種類»
  /-- 第五号: その発行する全部又は一部の株式の内容として譲渡による当該株式の取得について株式会社の承認を
  要する旨の定款の定めを設けているか。 -/
  «譲渡による株式の取得について承認を要する旨の定款の定めを設けている» : Bool
  /-- 第六号イ: 最終事業年度に係る貸借対照表に資本金として計上した額（円）。 -/
  «最終事業年度に係る貸借対照表に資本金として計上した額» : Nat
  /-- 第六号ロ: 最終事業年度に係る貸借対照表の負債の部に計上した額の合計額（円）。 -/
  «最終事業年度に係る貸借対照表の負債の部に計上した額の合計額» : Nat
  /-- 第七号: 取締役会を置いているか。 -/
  «取締役会を置いている» : Bool
  /-- 第七号: この法律の規定（第三百二十七条第一項等）により取締役会を置かなければならない株式会社であるか。
  会社法のその規定が符号化されるまでは問う。 -/
  «この法律の規定により取締役会を置かなければならない» : Bool
  /-- 第八号: 会計参与を置いているか。 -/
  «会計参与を置いている» : Bool
  /-- 第九号: 監査役を置いているか。 -/
  «監査役を置いている» : Bool
  /-- 第九号括弧書: その監査役の監査の範囲を会計に関するものに限定する旨の定款の定めがあるか。 -/
  «その監査役の監査の範囲を会計に関するものに限定する旨の定款の定めがある» : Bool
  /-- 第九号: この法律の規定（第三百二十七条第二項等）により監査役を置かなければならない株式会社であるか。 -/
  «この法律の規定により監査役を置かなければならない» : Bool
  /-- 第十号: 監査役会を置いているか。 -/
  «監査役会を置いている» : Bool
  /-- 第十号: この法律の規定（第三百二十八条第一項）により監査役会を置かなければならない株式会社であるか。 -/
  «この法律の規定により監査役会を置かなければならない» : Bool
  /-- 第十一号: 会計監査人を置いているか。 -/
  «会計監査人を置いている» : Bool
  /-- 第十一号: この法律の規定（第三百二十七条第五項、第三百二十八条）により会計監査人を置かなければならない
  株式会社であるか。 -/
  «この法律の規定により会計監査人を置かなければならない» : Bool
  /-- 第十一号の二: 監査等委員会を置いているか。 -/
  «監査等委員会を置いている» : Bool
  /-- 第十二号: 指名委員会、監査委員会及び報酬委員会（指名委員会等）を置いているか。 -/
  «指名委員会等を置いている» : Bool
  /-- 第十三号: 剰余金の配当その他の第百八条第一項各号に掲げる事項について内容の異なる二以上の種類の株式を
  発行しているか。 -/
  «内容の異なる二以上の種類の株式を発行している» : Bool
  deriving Repr, DecidableEq

attribute [provision "2/1/5", term "その発行する全部又は一部の株式の内容として譲渡による当該株式の取得について株式会社の承認を要する旨の定款の定めを設け"
    en "has a provision in its articles of incorporation requiring the company's approval for the acquisition by transfer of all or part of the shares it issues"]
  «会社法».«会社».«譲渡による株式の取得について承認を要する旨の定款の定めを設けている»
attribute [provision "2/1/6/1", term "最終事業年度に係る貸借対照表（第四百三十九条前段に規定する場合にあっては、同条の規定により定時株主総会に報告された貸借対照表をいい、株式会社の成立後最初の定時株主総会までの間においては、第四百三十五条第一項の貸借対照表をいう。ロにおいて同じ。）に資本金として計上した額"
    en "the amount recorded as stated capital in the balance sheet for the most recent business year"]
  «会社法».«会社».«最終事業年度に係る貸借対照表に資本金として計上した額»
attribute [provision "2/1/6/2", term "最終事業年度に係る貸借対照表の負債の部に計上した額の合計額"
    en "the total amount recorded in the liabilities section of the balance sheet for the most recent business year"]
  «会社法».«会社».«最終事業年度に係る貸借対照表の負債の部に計上した額の合計額»
attribute [provision "2/1/7", term "取締役会を置く" en "has a board of directors"] «会社法».«会社».«取締役会を置いている»
attribute [provision "2/1/7", term "この法律の規定により取締役会を置かなければならない"
    en "is required by the provisions of this Act to have a board of directors" status "external"]
  «会社法».«会社».«この法律の規定により取締役会を置かなければならない»
attribute [provision "2/1/8", term "会計参与を置く" en "has an accounting advisor"] «会社法».«会社».«会計参与を置いている»
attribute [provision "2/1/9", term "監査役を置く" en "has a company auditor"] «会社法».«会社».«監査役を置いている»
attribute [provision "2/1/9", term "その監査役の監査の範囲を会計に関するものに限定する旨の定款の定めがある"
    en "its articles of incorporation limit the scope of the company auditor's audit to accounting matters"]
  «会社法».«会社».«その監査役の監査の範囲を会計に関するものに限定する旨の定款の定めがある»
attribute [provision "2/1/9", term "この法律の規定により監査役を置かなければならない"
    en "is required by the provisions of this Act to have a company auditor" status "external"]
  «会社法».«会社».«この法律の規定により監査役を置かなければならない»
attribute [provision "2/1/10", term "監査役会を置く" en "has a board of company auditors"] «会社法».«会社».«監査役会を置いている»
attribute [provision "2/1/10", term "この法律の規定により監査役会を置かなければならない"
    en "is required by the provisions of this Act to have a board of company auditors" status "external"]
  «会社法».«会社».«この法律の規定により監査役会を置かなければならない»
attribute [provision "2/1/11", term "会計監査人を置く" en "has an accounting auditor"] «会社法».«会社».«会計監査人を置いている»
attribute [provision "2/1/11", term "この法律の規定により会計監査人を置かなければならない"
    en "is required by the provisions of this Act to have an accounting auditor" status "external"]
  «会社法».«会社».«この法律の規定により会計監査人を置かなければならない»
attribute [provision "2/1/11_2", term "監査等委員会を置く" en "has an audit and supervisory committee"] «会社法».«会社».«監査等委員会を置いている»
attribute [provision "2/1/12", term "指名委員会、監査委員会及び報酬委員会（以下「指名委員会等」という。）を置く"
    en "has a nominating committee, an audit committee and a compensation committee (\"nominating committee, etc.\")"]
  «会社法».«会社».«指名委員会等を置いている»
attribute [provision "2/1/13", term "剰余金の配当その他の第百八条第一項各号に掲げる事項について内容の異なる二以上の種類の株式を発行する"
    en "issues two or more classes of shares with different features as to the dividend of surplus or other matters listed in the items of Article 108(1)"]
  «会社法».«会社».«内容の異なる二以上の種類の株式を発行している»

/-! ## 第二号から第四号の二まで 外国会社・子会社・親会社 -/

/-- 会社に関する事実（人ごと）。他の法令の規律は、ある者の会社の種類及び機関設計をこの状況で問い、自らは問わない
（その状況がこれを `extends` する。）。 -/
@[provision "2/1", situation]
structure «会社の事実» where
  /-- その者（会社）の種類及び機関設計。 -/
  «会社としての事実» : Ref «民法».«人» → «会社»
attribute [provision "2/1/1", term "会社株式会社、合名会社、合資会社又は合同会社をいう" en "the company (its kind and organs)"] «会社法».«会社の事実».«会社としての事実»

/-- 第二条が定める会社と他の者との関係の事実（人ごと）: 外国会社（第二号）、子会社・親会社（第三号から第四号の二まで）、
社外取締役・社外監査役（第十五号・第十六号）。第二号の「外国の団体」は民法の置き場（`«民法».«会社法第二条の事実»`）が
問うので、これを `extends` する。他の法令の状況はこれを `extends` せず `«会社の事実»` を `extends` する（他の法令は
これらの関係をまだ読まず、銀行法施行規則の状況は構造体の欄の上限に近い。）。会社法のこれらの関係を読む条が符号化される
ときは、その状況が両者を `extends` する。 -/
@[provision "2/1", situation]
structure «第二条の関係の事実» extends «民法».«会社法第二条の事実» where
  /-- 第二号: その者（外国の団体）が会社と同種のもの又は会社に類似するものであるか。 -/
  «会社と同種のもの又は会社に類似するものである» : Ref «民法».«人» → Bool
  /-- 第三号: その株式会社（第二引数）がその会社（第一引数）が総株主の議決権の過半数を有する株式会社であるか。 -/
  «会社がその総株主の議決権の過半数を有する株式会社である» : («会社» : Ref «民法».«人») → («株式会社» : Ref «民法».«人») → Bool
  /-- 第三号: その法人（第二引数）が当該会社（第一引数）がその経営を支配している法人として法務省令で定めるものであるか。 -/
  «当該会社がその経営を支配している法人として法務省令で定めるものである» : («会社» : Ref «民法».«人») → («法人» : Ref «民法».«人») → Bool
  /-- 第三号の二ロ: その法人（第二引数）が会社以外の者（第一引数）がその経営を支配している法人として法務省令で定めるものであるか。 -/
  «会社以外の者がその経営を支配している法人として法務省令で定めるものである» : («者» : Ref «民法».«人») → («法人» : Ref «民法».«人») → Bool
  /-- 第四号: その法人（第一引数）が当該株式会社（第二引数）の経営を支配している法人として法務省令で定めるものであるか。 -/
  «当該株式会社の経営を支配している法人として法務省令で定めるものである» : («法人» : Ref «民法».«人») → («株式会社» : Ref «民法».«人») → Bool
  /-- 第四号の二ロ: その者（第一引数）が株式会社（第二引数）の経営を支配している者（法人であるものを除く。）として法務省令で定めるものであるか。 -/
  «株式会社の経営を支配している者として法務省令で定めるものである» : («者» : Ref «民法».«人») → («株式会社» : Ref «民法».«人») → Bool
  /-- 第十五号: その者（第二引数）が株式会社（第一引数）の取締役であるか。 -/
  «株式会社の取締役である» : («株式会社» : Ref «民法».«人») → («者» : Ref «民法».«人») → Bool
  /-- 第十五号イ: 当該株式会社又はその子会社の業務執行取締役等でなく、かつ、その就任の前十年間当該株式会社又は
  その子会社の業務執行取締役等であったことがない。 -/
  «第十五号イ_当該株式会社又はその子会社の業務執行取締役等でなく、かつ、その就任の前十年間当該株式会社又はその子会社の業務執行取締役等であったことがない» : («株式会社» : Ref «民法».«人») → («者» : Ref «民法».«人») → Bool
  /-- 第十五号ロ: その就任の前十年内のいずれかの時において当該株式会社又はその子会社の取締役、会計参与又は監査役で
  あったことがある者（業務執行取締役等であったことがあるものを除く。）にあっては、当該取締役、会計参与又は監査役への
  就任の前十年間当該株式会社又はその子会社の業務執行取締役等であったことがない。 -/
  «第十五号ロ_取締役、会計参与又は監査役であったことがある者にあっては、その就任の前十年間当該株式会社又はその子会社の業務執行取締役等であったことがない» : («株式会社» : Ref «民法».«人») → («者» : Ref «民法».«人») → Bool
  /-- 第十五号ハ: 当該株式会社の親会社等（自然人であるものに限る。）又は親会社等の取締役若しくは執行役若しくは
  支配人その他の使用人でない。 -/
  «第十五号ハ_当該株式会社の親会社等又は親会社等の取締役若しくは執行役若しくは支配人その他の使用人でない» : («株式会社» : Ref «民法».«人») → («者» : Ref «民法».«人») → Bool
  /-- 第十五号ニ: 当該株式会社の親会社等の子会社等（当該株式会社及びその子会社を除く。）の業務執行取締役等でない。 -/
  «第十五号ニ_当該株式会社の親会社等の子会社等の業務執行取締役等でない» : («株式会社» : Ref «民法».«人») → («者» : Ref «民法».«人») → Bool
  /-- 第十五号ホ: 当該株式会社の取締役若しくは執行役若しくは支配人その他の重要な使用人又は親会社等（自然人である
  ものに限る。）の配偶者又は二親等内の親族でない。 -/
  «第十五号ホ_当該株式会社の取締役若しくは執行役若しくは支配人その他の重要な使用人又は親会社等の配偶者又は二親等内の親族でない» : («株式会社» : Ref «民法».«人») → («者» : Ref «民法».«人») → Bool
  /-- 第十六号: その者（第二引数）が株式会社（第一引数）の監査役であるか。 -/
  «株式会社の監査役である» : («株式会社» : Ref «民法».«人») → («者» : Ref «民法».«人») → Bool
  /-- 第十六号イ: その就任の前十年間当該株式会社又はその子会社の取締役、会計参与若しくは執行役又は支配人その他の
  使用人であったことがない。 -/
  «第十六号イ_その就任の前十年間当該株式会社又はその子会社の取締役、会計参与若しくは執行役又は支配人その他の使用人であったことがない» : («株式会社» : Ref «民法».«人») → («者» : Ref «民法».«人») → Bool
  /-- 第十六号ロ: その就任の前十年内のいずれかの時において当該株式会社又はその子会社の監査役であったことがある者に
  あっては、当該監査役への就任の前十年間当該株式会社又はその子会社の取締役、会計参与若しくは執行役又は支配人その他の
  使用人であったことがない。 -/
  «第十六号ロ_監査役であったことがある者にあっては、その就任の前十年間当該株式会社又はその子会社の取締役、会計参与若しくは執行役又は支配人その他の使用人であったことがない» : («株式会社» : Ref «民法».«人») → («者» : Ref «民法».«人») → Bool
  /-- 第十六号ハ: 当該株式会社の親会社等（自然人であるものに限る。）又は親会社等の取締役、監査役若しくは執行役
  若しくは支配人その他の使用人でない。 -/
  «第十六号ハ_当該株式会社の親会社等又は親会社等の取締役、監査役若しくは執行役若しくは支配人その他の使用人でない» : («株式会社» : Ref «民法».«人») → («者» : Ref «民法».«人») → Bool
  /-- 第十六号ニ: 当該株式会社の親会社等の子会社等（当該株式会社及びその子会社を除く。）の業務執行取締役等でない。 -/
  «第十六号ニ_当該株式会社の親会社等の子会社等の業務執行取締役等でない» : («株式会社» : Ref «民法».«人») → («者» : Ref «民法».«人») → Bool
  /-- 第十六号ホ: 当該株式会社の取締役若しくは支配人その他の重要な使用人又は親会社等（自然人であるものに限る。）の
  配偶者又は二親等内の親族でない。 -/
  «第十六号ホ_当該株式会社の取締役若しくは支配人その他の重要な使用人又は親会社等の配偶者又は二親等内の親族でない» : («株式会社» : Ref «民法».«人») → («者» : Ref «民法».«人») → Bool

attribute [provision "2/1/2", term "会社と同種のもの又は会社に類似するもの" en "of the same kind as a company or similar to a company"]
  «会社法».«第二条の関係の事実».«会社と同種のもの又は会社に類似するものである»
attribute [provision "2/1/3", term "会社がその総株主の議決権の過半数を有する株式会社"
    en "a stock company the majority of the voting rights of all shareholders of which the company holds"]
  «会社法».«第二条の関係の事実».«会社がその総株主の議決権の過半数を有する株式会社である»
attribute [provision "2/1/3", term "当該会社がその経営を支配している法人として法務省令で定めるもの"
    en "a juridical person specified by Ministry of Justice Order as one whose management the company controls" status "delegated"]
  «会社法».«第二条の関係の事実».«当該会社がその経営を支配している法人として法務省令で定めるものである»
attribute [provision "2/1/3_2/2", term "会社以外の者がその経営を支配している法人として法務省令で定めるもの"
    en "a juridical person specified by Ministry of Justice Order as one whose management a person other than a company controls" status "delegated"]
  «会社法».«第二条の関係の事実».«会社以外の者がその経営を支配している法人として法務省令で定めるものである»
attribute [provision "2/1/4", term "当該株式会社の経営を支配している法人として法務省令で定めるもの"
    en "a juridical person specified by Ministry of Justice Order as one controlling the management of the stock company" status "delegated"]
  «会社法».«第二条の関係の事実».«当該株式会社の経営を支配している法人として法務省令で定めるものである»
attribute [provision "2/1/4_2/2", term "株式会社の経営を支配している者（法人であるものを除く。）として法務省令で定めるもの"
    en "a person (other than a juridical person) specified by Ministry of Justice Order as one controlling the management of the stock company" status "delegated"]
  «会社法».«第二条の関係の事実».«株式会社の経営を支配している者として法務省令で定めるものである»
attribute [provision "2/1/15", term "株式会社の取締役" context "社外取締役株式会社の取締役であって" en "director of the stock company"]
  «会社法».«第二条の関係の事実».«株式会社の取締役である»
attribute [provision "2/1/15/1", term "当該株式会社又はその子会社の業務執行取締役（株式会社の第三百六十三条第一項各号に掲げる取締役及び当該株式会社の業務を執行したその他の取締役をいう。以下同じ。）若しくは執行役又は支配人その他の使用人（以下「業務執行取締役等」という。）でなく、かつ、その就任の前十年間当該株式会社又はその子会社の業務執行取締役等であったことがないこと"
    en "is not an executive director, etc. of the stock company or its subsidiary and has not been one in the ten years before assuming office"]
  «会社法».«第二条の関係の事実».«第十五号イ_当該株式会社又はその子会社の業務執行取締役等でなく、かつ、その就任の前十年間当該株式会社又はその子会社の業務執行取締役等であったことがない»
attribute [provision "2/1/15/2", term "その就任の前十年内のいずれかの時において当該株式会社又はその子会社の取締役、会計参与（会計参与が法人であるときは、その職務を行うべき社員）又は監査役であったことがある者（業務執行取締役等であったことがあるものを除く。）にあっては、当該取締役、会計参与又は監査役への就任の前十年間当該株式会社又はその子会社の業務執行取締役等であったことがないこと"
    en "if the person was a director, accounting advisor or company auditor of the stock company or its subsidiary at any time in the ten years before assuming office, the person had not been an executive director, etc. of them in the ten years before assuming that office"]
  «会社法».«第二条の関係の事実».«第十五号ロ_取締役、会計参与又は監査役であったことがある者にあっては、その就任の前十年間当該株式会社又はその子会社の業務執行取締役等であったことがない»
attribute [provision "2/1/15/3", term "当該株式会社の親会社等（自然人であるものに限る。）又は親会社等の取締役若しくは執行役若しくは支配人その他の使用人でないこと"
    en "is not a parent company, etc. (natural person) of the stock company nor a director, executive officer, manager or other employee of a parent company, etc."]
  «会社法».«第二条の関係の事実».«第十五号ハ_当該株式会社の親会社等又は親会社等の取締役若しくは執行役若しくは支配人その他の使用人でない»
attribute [provision "2/1/15/4", term "当該株式会社の親会社等の子会社等（当該株式会社及びその子会社を除く。）の業務執行取締役等でないこと"
    en "is not an executive director, etc. of a subsidiary, etc. of a parent company, etc. of the stock company (other than the stock company and its subsidiaries)"]
  «会社法».«第二条の関係の事実».«第十五号ニ_当該株式会社の親会社等の子会社等の業務執行取締役等でない»
attribute [provision "2/1/15/5", term "当該株式会社の取締役若しくは執行役若しくは支配人その他の重要な使用人又は親会社等（自然人であるものに限る。）の配偶者又は二親等内の親族でないこと"
    en "is not the spouse or a relative within the second degree of a director, executive officer, manager or other important employee of the stock company or of a parent company, etc. (natural person)"]
  «会社法».«第二条の関係の事実».«第十五号ホ_当該株式会社の取締役若しくは執行役若しくは支配人その他の重要な使用人又は親会社等の配偶者又は二親等内の親族でない»
attribute [provision "2/1/16", term "株式会社の監査役" en "company auditor of the stock company"]
  «会社法».«第二条の関係の事実».«株式会社の監査役である»
attribute [provision "2/1/16/1", term "その就任の前十年間当該株式会社又はその子会社の取締役、会計参与（会計参与が法人であるときは、その職務を行うべき社員。ロにおいて同じ。）若しくは執行役又は支配人その他の使用人であったことがないこと"
    en "has not been a director, accounting advisor, executive officer, manager or other employee of the stock company or its subsidiary in the ten years before assuming office"]
  «会社法».«第二条の関係の事実».«第十六号イ_その就任の前十年間当該株式会社又はその子会社の取締役、会計参与若しくは執行役又は支配人その他の使用人であったことがない»
attribute [provision "2/1/16/2", term "その就任の前十年内のいずれかの時において当該株式会社又はその子会社の監査役であったことがある者にあっては、当該監査役への就任の前十年間当該株式会社又はその子会社の取締役、会計参与若しくは執行役又は支配人その他の使用人であったことがないこと"
    en "if the person was a company auditor of the stock company or its subsidiary at any time in the ten years before assuming office, the person had not been a director, accounting advisor, executive officer, manager or other employee of them in the ten years before assuming that office"]
  «会社法».«第二条の関係の事実».«第十六号ロ_監査役であったことがある者にあっては、その就任の前十年間当該株式会社又はその子会社の取締役、会計参与若しくは執行役又は支配人その他の使用人であったことがない»
attribute [provision "2/1/16/3", term "当該株式会社の親会社等（自然人であるものに限る。）又は親会社等の取締役、監査役若しくは執行役若しくは支配人その他の使用人でないこと"
    en "is not a parent company, etc. (natural person) of the stock company nor a director, company auditor, executive officer, manager or other employee of a parent company, etc."]
  «会社法».«第二条の関係の事実».«第十六号ハ_当該株式会社の親会社等又は親会社等の取締役、監査役若しくは執行役若しくは支配人その他の使用人でない»
attribute [provision "2/1/16/4", term "当該株式会社の親会社等の子会社等（当該株式会社及びその子会社を除く。）の業務執行取締役等でないこと"
    en "is not an executive director, etc. of a subsidiary, etc. of a parent company, etc. of the stock company (other than the stock company and its subsidiaries)"]
  «会社法».«第二条の関係の事実».«第十六号ニ_当該株式会社の親会社等の子会社等の業務執行取締役等でない»
attribute [provision "2/1/16/5", term "当該株式会社の取締役若しくは支配人その他の重要な使用人又は親会社等（自然人であるものに限る。）の配偶者又は二親等内の親族でないこと"
    en "is not the spouse or a relative within the second degree of a director, manager or other important employee of the stock company or of a parent company, etc. (natural person)"]
  «会社法».«第二条の関係の事実».«第十六号ホ_当該株式会社の取締役若しくは支配人その他の重要な使用人又は親会社等の配偶者又は二親等内の親族でない»

/-- 第二条第二号: 外国会社（外国の法令に準拠して設立された法人その他の外国の団体であって、会社と同種のもの又は
会社に類似するもの）である。 -/
@[provision "2/1/2", term "外国会社外国の法令に準拠して設立された法人その他の外国の団体であって、会社と同種のもの又は会社に類似するものをいう"
    en "\"foreign company\" means a juridical person established under foreign laws or other foreign organization that is of the same kind as a company or similar to a company"]
def «外国会社» (w : «第二条の関係の事実») (p : Ref «民法».«人») : Prop :=
  w.«外国の団体である» p ∧ w.«会社と同種のもの又は会社に類似するものである» p

instance (w : «第二条の関係の事実») (p : Ref «民法».«人») : Decidable («外国会社» w p) := by
  unfold «外国会社»; infer_instance

/-- 第二条第三号: その法人（第二引数）が会社（第一引数）の子会社（会社がその総株主の議決権の過半数を有する株式会社
その他の当該会社がその経営を支配している法人として法務省令で定めるもの）である。 -/
@[provision "2/1/3", term "子会社会社がその総株主の議決権の過半数を有する株式会社その他の当該会社がその経営を支配している法人として法務省令で定めるものをいう"
    en "\"subsidiary\" means a stock company the majority of the voting rights of all shareholders of which a company holds, or another juridical person specified by Ministry of Justice Order as one whose management the company controls"]
def «子会社» (w : «第二条の関係の事実») («会社» «法人» : Ref «民法».«人») : Prop :=
  w.«会社がその総株主の議決権の過半数を有する株式会社である» «会社» «法人» ∨
    w.«当該会社がその経営を支配している法人として法務省令で定めるものである» «会社» «法人»

instance (w : «第二条の関係の事実») («会社» «法人» : Ref «民法».«人») : Decidable («子会社» w «会社» «法人») := by
  unfold «子会社»; infer_instance

/-- 第二条第三号の二イ: 子会社。 -/
@[provision "2/1/3_2/1", term "子会社" en "a subsidiary"]
def «第三号の二イ_子会社» (w : «第二条の関係の事実») («者» «法人» : Ref «民法».«人») : Prop := «子会社» w «者» «法人»

instance (w : «第二条の関係の事実») («者» «法人» : Ref «民法».«人») : Decidable («第三号の二イ_子会社» w «者» «法人») := by
  unfold «第三号の二イ_子会社»; infer_instance

/-- 第二条第三号の二: その法人（第二引数）がその者（第一引数）の子会社等（子会社、又は会社以外の者がその経営を
支配している法人として法務省令で定めるもの）である。 -/
@[provision "2/1/3_2", term "子会社等次のいずれかに該当する者をいう"
    en "\"subsidiary, etc.\" means a person falling under any of the following"]
def «子会社等» (w : «第二条の関係の事実») («者» «法人» : Ref «民法».«人») : Prop :=
  «第三号の二イ_子会社» w «者» «法人» ∨
    w.«会社以外の者がその経営を支配している法人として法務省令で定めるものである» «者» «法人»

instance (w : «第二条の関係の事実») («者» «法人» : Ref «民法».«人») : Decidable («子会社等» w «者» «法人») := by
  unfold «子会社等»; infer_instance

/-- 第二条第四号: その法人（第一引数）が株式会社（第二引数）の親会社（株式会社を子会社とする会社その他の当該株式会社の
経営を支配している法人として法務省令で定めるもの）である。 -/
@[provision "2/1/4", term "親会社株式会社を子会社とする会社その他の当該株式会社の経営を支配している法人として法務省令で定めるものをいう"
    en "\"parent company\" means a company that has a stock company as its subsidiary, or another juridical person specified by Ministry of Justice Order as one controlling the management of the stock company"]
def «親会社» (w : «第二条の関係の事実») («法人» «株式会社» : Ref «民法».«人») : Prop :=
  «子会社» w «法人» «株式会社» ∨
    w.«当該株式会社の経営を支配している法人として法務省令で定めるものである» «法人» «株式会社»

instance (w : «第二条の関係の事実») («法人» «株式会社» : Ref «民法».«人») : Decidable («親会社» w «法人» «株式会社») := by
  unfold «親会社»; infer_instance

/-- 第二条第四号の二イ: 親会社。 -/
@[provision "2/1/4_2/1", term "親会社" en "a parent company"]
def «第四号の二イ_親会社» (w : «第二条の関係の事実») («者» «株式会社» : Ref «民法».«人») : Prop := «親会社» w «者» «株式会社»

instance (w : «第二条の関係の事実») («者» «株式会社» : Ref «民法».«人») : Decidable («第四号の二イ_親会社» w «者» «株式会社») := by
  unfold «第四号の二イ_親会社»; infer_instance

/-- 第二条第四号の二: その者（第一引数）が株式会社（第二引数）の親会社等（親会社、又は株式会社の経営を支配している者
（法人であるものを除く。）として法務省令で定めるもの）である。 -/
@[provision "2/1/4_2", term "親会社等次のいずれかに該当する者をいう"
    en "\"parent company, etc.\" means a person falling under any of the following"]
def «親会社等» (w : «第二条の関係の事実») («者» «株式会社» : Ref «民法».«人») : Prop :=
  «第四号の二イ_親会社» w «者» «株式会社» ∨
    w.«株式会社の経営を支配している者として法務省令で定めるものである» «者» «株式会社»

instance (w : «第二条の関係の事実») («者» «株式会社» : Ref «民法».«人») : Decidable («親会社等» w «者» «株式会社») := by
  unfold «親会社等»; infer_instance

/-! ## 第五号から第十三号まで 株式会社の定款と機関による区分 -/

/-- 株式会社である（第二条第一号の会社の種類が株式会社であるか）。種類の文言は構成子 `«会社の種類».«株式会社»` が
持つので、これはその種類を調べる補助定義である。 -/
@[plumbing "補助: 構成子 «会社の種類».«株式会社» を調べるだけで、その文言は構成子が持つ"]
def «株式会社» (c : «会社») : Prop := c.«種類» = .«株式会社»

instance (c : «会社») : Decidable («株式会社» c) := by unfold «株式会社»; infer_instance

/-- 第二条第五号: 公開会社（その発行する全部又は一部の株式の内容として譲渡による当該株式の取得について株式会社の承認を
要する旨の定款の定めを設けていない株式会社）。 -/
@[provision "2/1/5", term "公開会社その発行する全部又は一部の株式の内容として譲渡による当該株式の取得について株式会社の承認を要する旨の定款の定めを設けていない株式会社をいう"
    en "\"public company\" means a stock company whose articles of incorporation do not require the company's approval for the acquisition by transfer of all or part of the shares it issues"]
def «公開会社» (c : «会社») : Prop :=
  «株式会社» c ∧ ¬ c.«譲渡による株式の取得について承認を要する旨の定款の定めを設けている»

instance (c : «会社») : Decidable («公開会社» c) := by unfold «公開会社»; infer_instance

/-- 第二条第六号イ: 最終事業年度に係る貸借対照表に資本金として計上した額が五億円以上であること。 -/
@[provision "2/1/6/1", term "最終事業年度に係る貸借対照表（第四百三十九条前段に規定する場合にあっては、同条の規定により定時株主総会に報告された貸借対照表をいい、株式会社の成立後最初の定時株主総会までの間においては、第四百三十五条第一項の貸借対照表をいう。ロにおいて同じ。）に資本金として計上した額が五億円以上であること"
    en "the amount recorded as stated capital in the balance sheet for the most recent business year is 500 million yen or more"]
def «資本金として計上した額が五億円以上である» (c : «会社») : Prop :=
  500000000 ≤ c.«最終事業年度に係る貸借対照表に資本金として計上した額»

instance (c : «会社») : Decidable («資本金として計上した額が五億円以上である» c) := by
  unfold «資本金として計上した額が五億円以上である»; infer_instance

/-- 第二条第六号ロ: 最終事業年度に係る貸借対照表の負債の部に計上した額の合計額が二百億円以上であること。 -/
@[provision "2/1/6/2", term "最終事業年度に係る貸借対照表の負債の部に計上した額の合計額が二百億円以上であること"
    en "the total amount recorded in the liabilities section of the balance sheet for the most recent business year is 20 billion yen or more"]
def «負債の部に計上した額の合計額が二百億円以上である» (c : «会社») : Prop :=
  20000000000 ≤ c.«最終事業年度に係る貸借対照表の負債の部に計上した額の合計額»

instance (c : «会社») : Decidable («負債の部に計上した額の合計額が二百億円以上である» c) := by
  unfold «負債の部に計上した額の合計額が二百億円以上である»; infer_instance

/-- 第二条第六号: 大会社（次に掲げる要件のいずれかに該当する株式会社）。 -/
@[provision "2/1/6", term "大会社次に掲げる要件のいずれかに該当する株式会社をいう"
    en "\"large company\" means a stock company that satisfies any of the following requirements"]
def «大会社» (c : «会社») : Prop :=
  «株式会社» c ∧
    («資本金として計上した額が五億円以上である» c ∨ «負債の部に計上した額の合計額が二百億円以上である» c)

instance (c : «会社») : Decidable («大会社» c) := by unfold «大会社»; infer_instance

/-- 第二条第七号: 取締役会設置会社（取締役会を置く株式会社又はこの法律の規定により取締役会を置かなければならない
株式会社）。 -/
@[provision "2/1/7", term "取締役会設置会社取締役会を置く株式会社又はこの法律の規定により取締役会を置かなければならない株式会社をいう"
    en "\"company with a board of directors\" means a stock company that has a board of directors or is required by this Act to have one"]
def «取締役会設置会社» (c : «会社») : Prop :=
  «株式会社» c ∧ (c.«取締役会を置いている» ∨ c.«この法律の規定により取締役会を置かなければならない»)

instance (c : «会社») : Decidable («取締役会設置会社» c) := by
  unfold «取締役会設置会社»; infer_instance

/-- 第二条第八号: 会計参与設置会社（会計参与を置く株式会社）。 -/
@[provision "2/1/8", term "会計参与設置会社会計参与を置く株式会社をいう"
    en "\"company with an accounting advisor\" means a stock company that has an accounting advisor"]
def «会計参与設置会社» (c : «会社») : Prop := «株式会社» c ∧ c.«会計参与を置いている»

instance (c : «会社») : Decidable («会計参与設置会社» c) := by
  unfold «会計参与設置会社»; infer_instance

/-- 第二条第九号: 監査役設置会社（監査役を置く株式会社（その監査役の監査の範囲を会計に関するものに限定する旨の定款の
定めがあるものを除く。）又はこの法律の規定により監査役を置かなければならない株式会社）。 -/
@[provision "2/1/9", term "監査役設置会社監査役を置く株式会社（その監査役の監査の範囲を会計に関するものに限定する旨の定款の定めがあるものを除く。）又はこの法律の規定により監査役を置かなければならない株式会社をいう"
    en "\"company with company auditors\" means a stock company that has a company auditor (excluding one whose articles of incorporation limit the scope of the auditor's audit to accounting matters) or is required by this Act to have one"]
def «監査役設置会社» (c : «会社») : Prop :=
  «株式会社» c ∧
    ((c.«監査役を置いている» ∧ ¬ c.«その監査役の監査の範囲を会計に関するものに限定する旨の定款の定めがある») ∨
      c.«この法律の規定により監査役を置かなければならない»)

instance (c : «会社») : Decidable («監査役設置会社» c) := by
  unfold «監査役設置会社»; infer_instance

/-- 第二条第十号: 監査役会設置会社（監査役会を置く株式会社又はこの法律の規定により監査役会を置かなければならない
株式会社）。 -/
@[provision "2/1/10", term "監査役会設置会社監査役会を置く株式会社又はこの法律の規定により監査役会を置かなければならない株式会社をいう"
    en "\"company with a board of company auditors\" means a stock company that has a board of company auditors or is required by this Act to have one"]
def «監査役会設置会社» (c : «会社») : Prop :=
  «株式会社» c ∧ (c.«監査役会を置いている» ∨ c.«この法律の規定により監査役会を置かなければならない»)

instance (c : «会社») : Decidable («監査役会設置会社» c) := by
  unfold «監査役会設置会社»; infer_instance

/-- 第二条第十一号: 会計監査人設置会社（会計監査人を置く株式会社又はこの法律の規定により会計監査人を置かなければ
ならない株式会社）。 -/
@[provision "2/1/11", term "会計監査人設置会社会計監査人を置く株式会社又はこの法律の規定により会計監査人を置かなければならない株式会社をいう"
    en "\"company with an accounting auditor\" means a stock company that has an accounting auditor or is required by this Act to have one"]
def «会計監査人設置会社» (c : «会社») : Prop :=
  «株式会社» c ∧ (c.«会計監査人を置いている» ∨ c.«この法律の規定により会計監査人を置かなければならない»)

instance (c : «会社») : Decidable («会計監査人設置会社» c) := by
  unfold «会計監査人設置会社»; infer_instance

/-- 第二条第十一号の二: 監査等委員会設置会社（監査等委員会を置く株式会社）。 -/
@[provision "2/1/11_2", term "監査等委員会設置会社監査等委員会を置く株式会社をいう"
    en "\"company with an audit and supervisory committee\" means a stock company that has an audit and supervisory committee"]
def «監査等委員会設置会社» (c : «会社») : Prop := «株式会社» c ∧ c.«監査等委員会を置いている»

instance (c : «会社») : Decidable («監査等委員会設置会社» c) := by
  unfold «監査等委員会設置会社»; infer_instance

/-- 第二条第十二号: 指名委員会等（指名委員会、監査委員会及び報酬委員会）。 -/
@[provision "2/1/12", term "指名委員会、監査委員会及び報酬委員会（以下「指名委員会等」という"
    en "nominating committee, audit committee and compensation committee (\"nominating committee, etc.\")", entity]
structure «指名委員会等» where
  deriving Repr, DecidableEq

/-- 第二条第十二号: 指名委員会等設置会社（指名委員会等を置く株式会社）。 -/
@[provision "2/1/12", term "指名委員会等設置会社指名委員会、監査委員会及び報酬委員会（以下「指名委員会等」という。）を置く株式会社をいう"
    en "\"company with a nominating committee, etc.\" means a stock company that has a nominating committee, an audit committee and a compensation committee"]
def «指名委員会等設置会社» (c : «会社») : Prop := «株式会社» c ∧ c.«指名委員会等を置いている»

instance (c : «会社») : Decidable («指名委員会等設置会社» c) := by
  unfold «指名委員会等設置会社»; infer_instance

/-- 第二条第十三号: 種類株式発行会社（剰余金の配当その他の第百八条第一項各号に掲げる事項について内容の異なる二以上の
種類の株式を発行する株式会社）。 -/
@[provision "2/1/13", term "種類株式発行会社剰余金の配当その他の第百八条第一項各号に掲げる事項について内容の異なる二以上の種類の株式を発行する株式会社をいう"
    en "\"company with class shares\" means a stock company that issues two or more classes of shares with different features as to the dividend of surplus or other matters listed in the items of Article 108(1)"]
def «種類株式発行会社» (c : «会社») : Prop := «株式会社» c ∧ c.«内容の異なる二以上の種類の株式を発行している»

instance (c : «会社») : Decidable («種類株式発行会社» c) := by
  unfold «種類株式発行会社»; infer_instance

/-! ## 第十四号 種類株主総会 -/

/-- 第二条第十四号: 種類株主（種類株式発行会社におけるある種類の株式の株主）。 -/
@[provision "2/1/14", term "種類株主（種類株式発行会社におけるある種類の株式の株主をいう"
    en "class shareholder (a shareholder of a certain class of shares in a company with class shares)", entity]
structure «種類株主» where
  deriving Repr, DecidableEq

/-- 第二条第十四号: 種類株主総会（種類株主の総会）。 -/
@[provision "2/1/14", term "種類株主総会種類株主（種類株式発行会社におけるある種類の株式の株主をいう。以下同じ。）の総会をいう"
    en "\"class meeting\" means a meeting of class shareholders", entity]
structure «種類株主総会» where
  deriving Repr, DecidableEq

/-! ## 第十五号・第十六号 社外取締役・社外監査役 -/

/-- 第二条第十五号イ: 業務執行取締役（株式会社の第三百六十三条第一項各号に掲げる取締役及び当該株式会社の業務を執行した
その他の取締役）。 -/
@[provision "2/1/15/1", term "業務執行取締役（株式会社の第三百六十三条第一項各号に掲げる取締役及び当該株式会社の業務を執行したその他の取締役をいう"
    en "executive director (a director listed in the items of Article 363(1) or any other director who has executed the business of the stock company)", entity]
structure «業務執行取締役» where
  deriving Repr, DecidableEq

/-- 第二条第十五号イ: 業務執行取締役等（業務執行取締役若しくは執行役又は支配人その他の使用人）。 -/
@[provision "2/1/15/1", term "業務執行取締役（株式会社の第三百六十三条第一項各号に掲げる取締役及び当該株式会社の業務を執行したその他の取締役をいう。以下同じ。）若しくは執行役又は支配人その他の使用人（以下「業務執行取締役等」という"
    en "executive director, executive officer, manager or other employee (\"executive director, etc.\")", entity]
structure «業務執行取締役等» where
  deriving Repr, DecidableEq

/-- 第二条第十五号: その者（第二引数）が株式会社（第一引数）の社外取締役（株式会社の取締役であって、イからホまでの
要件のいずれにも該当するもの）である。 -/
@[provision "2/1/15", term "社外取締役株式会社の取締役であって、次に掲げる要件のいずれにも該当するものをいう"
    en "\"outside director\" means a director of a stock company who satisfies all of the following requirements"]
def «社外取締役» (w : «第二条の関係の事実») («株式会社» «者» : Ref «民法».«人») : Prop :=
  w.«株式会社の取締役である» «株式会社» «者» ∧
    w.«第十五号イ_当該株式会社又はその子会社の業務執行取締役等でなく、かつ、その就任の前十年間当該株式会社又はその子会社の業務執行取締役等であったことがない» «株式会社» «者» ∧
    w.«第十五号ロ_取締役、会計参与又は監査役であったことがある者にあっては、その就任の前十年間当該株式会社又はその子会社の業務執行取締役等であったことがない» «株式会社» «者» ∧
    w.«第十五号ハ_当該株式会社の親会社等又は親会社等の取締役若しくは執行役若しくは支配人その他の使用人でない» «株式会社» «者» ∧
    w.«第十五号ニ_当該株式会社の親会社等の子会社等の業務執行取締役等でない» «株式会社» «者» ∧
    w.«第十五号ホ_当該株式会社の取締役若しくは執行役若しくは支配人その他の重要な使用人又は親会社等の配偶者又は二親等内の親族でない» «株式会社» «者»

instance (w : «第二条の関係の事実») («株式会社» «者» : Ref «民法».«人») : Decidable («社外取締役» w «株式会社» «者») := by
  unfold «社外取締役»; infer_instance

/-- 第二条第十六号: その者（第二引数）が株式会社（第一引数）の社外監査役（株式会社の監査役であって、イからホまでの
要件のいずれにも該当するもの）である。 -/
@[provision "2/1/16", term "社外監査役株式会社の監査役であって、次に掲げる要件のいずれにも該当するものをいう"
    en "\"outside company auditor\" means a company auditor of a stock company who satisfies all of the following requirements"]
def «社外監査役» (w : «第二条の関係の事実») («株式会社» «者» : Ref «民法».«人») : Prop :=
  w.«株式会社の監査役である» «株式会社» «者» ∧
    w.«第十六号イ_その就任の前十年間当該株式会社又はその子会社の取締役、会計参与若しくは執行役又は支配人その他の使用人であったことがない» «株式会社» «者» ∧
    w.«第十六号ロ_監査役であったことがある者にあっては、その就任の前十年間当該株式会社又はその子会社の取締役、会計参与若しくは執行役又は支配人その他の使用人であったことがない» «株式会社» «者» ∧
    w.«第十六号ハ_当該株式会社の親会社等又は親会社等の取締役、監査役若しくは執行役若しくは支配人その他の使用人でない» «株式会社» «者» ∧
    w.«第十六号ニ_当該株式会社の親会社等の子会社等の業務執行取締役等でない» «株式会社» «者» ∧
    w.«第十六号ホ_当該株式会社の取締役若しくは支配人その他の重要な使用人又は親会社等の配偶者又は二親等内の親族でない» «株式会社» «者»

instance (w : «第二条の関係の事実») («株式会社» «者» : Ref «民法».«人») : Decidable («社外監査役» w «株式会社» «者») := by
  unfold «社外監査役»; infer_instance

/-! ## 第十七号から第二十五号まで 株式・新株予約権・社債・事業年度・配当財産 -/

/-- 第二条第十七号: 譲渡制限株式。 -/
@[provision "2/1/17", term "譲渡制限株式株式会社がその発行する全部又は一部の株式の内容として譲渡による当該株式の取得について当該株式会社の承認を要する旨の定めを設けている場合における当該株式をいう"
    en "\"shares with restriction on transfer\" means shares for which the stock company provides, as a feature of all or part of the shares it issues, that its approval is required for their acquisition by transfer", entity]
structure «譲渡制限株式» where
  deriving Repr, DecidableEq

/-- 第二条第十八号: 取得請求権付株式。 -/
@[provision "2/1/18", term "取得請求権付株式株式会社がその発行する全部又は一部の株式の内容として株主が当該株式会社に対して当該株式の取得を請求することができる旨の定めを設けている場合における当該株式をいう"
    en "\"shares with put option\" means shares for which the stock company provides, as a feature of all or part of the shares it issues, that shareholders may demand that it acquire them", entity]
structure «取得請求権付株式» where
  deriving Repr, DecidableEq

/-- 第二条第十九号: 取得条項付株式。 -/
@[provision "2/1/19", term "取得条項付株式株式会社がその発行する全部又は一部の株式の内容として当該株式会社が一定の事由が生じたことを条件として当該株式を取得することができる旨の定めを設けている場合における当該株式をいう"
    en "\"shares subject to call\" means shares for which the stock company provides, as a feature of all or part of the shares it issues, that it may acquire them on the occurrence of a certain event", entity]
structure «取得条項付株式» where
  deriving Repr, DecidableEq

/-- 第二条第二十号: 単元株式数。 -/
@[provision "2/1/20", term "単元株式数株式会社がその発行する株式について、一定の数の株式をもって株主が株主総会又は種類株主総会において一個の議決権を行使することができる一単元の株式とする旨の定款の定めを設けている場合における当該一定の数をいう"
    en "\"share unit\" means the certain number of shares which, under a provision of the articles of incorporation, constitute one unit entitling a shareholder to one vote at a shareholders meeting or class meeting", entity]
structure «単元株式数» where
  deriving Repr, DecidableEq

/-- 第二条第二十一号: 新株予約権。 -/
@[provision "2/1/21", term "新株予約権株式会社に対して行使することにより当該株式会社の株式の交付を受けることができる権利をいう"
    en "\"share option\" means a right the exercise of which against a stock company entitles the holder to receive its shares", entity]
structure «新株予約権» where
  deriving Repr, DecidableEq

/-- 第二条第二十二号: 新株予約権付社債。 -/
@[provision "2/1/22", term "新株予約権付社債新株予約権を付した社債をいう"
    en "\"bond with share option\" means a bond to which a share option is attached", entity]
structure «新株予約権付社債» where
  deriving Repr, DecidableEq

/-- 第二条第二十三号: 社債。 -/
@[provision "2/1/23", term "社債この法律の規定により会社が行う割当てにより発生する当該会社を債務者とする金銭債権であって、第六百七十六条各号に掲げる事項についての定めに従い償還されるものをいう"
    en "\"bond\" means a monetary claim against a company that arises from an allotment made by the company under this Act and is redeemed according to the provisions on the matters listed in the items of Article 676", entity]
structure «社債» where
  deriving Repr, DecidableEq

/-- 第二条第二十四号: 最終事業年度。 -/
@[provision "2/1/24", term "最終事業年度各事業年度に係る第四百三十五条第二項に規定する計算書類につき第四百三十八条第二項の承認（第四百三十九条前段に規定する場合にあっては、第四百三十六条第三項の承認）を受けた場合における当該各事業年度のうち最も遅いものをいう"
    en "\"most recent business year\" means the latest of the business years for which the financial statements under Article 435(2) have received the approval under Article 438(2) (or Article 436(3) in the case of the first sentence of Article 439)", entity]
structure «最終事業年度» where
  deriving Repr, DecidableEq

/-- 第二条第二十五号: 配当財産。 -/
@[provision "2/1/25", term "配当財産株式会社が剰余金の配当をする場合における配当する財産をいう"
    en "\"dividend property\" means the property a stock company distributes when it pays a dividend of surplus", entity]
structure «配当財産» where
  deriving Repr, DecidableEq

/-! ## 第二十六号から第三十二号の二まで 組織変更・合併・分割・株式交換・株式移転・株式交付 -/

/-- 第二条第二十六号イ・ロ: 組織変更の区分（株式会社が持分会社となるか、持分会社が株式会社となるか）。 -/
@[provision "2/1/26"]
inductive «組織変更の区分» where
  /-- イ: 株式会社が合名会社、合資会社又は合同会社となる。 -/
  | «株式会社が合名会社、合資会社又は合同会社となる»
  /-- ロ: 合名会社、合資会社又は合同会社が株式会社となる。 -/
  | «合名会社、合資会社又は合同会社が株式会社となる»
  deriving Repr, DecidableEq
attribute [provision "2/1/26/1", term "株式会社" "合名会社、合資会社又は合同会社"
    en "a stock company becoming a general partnership company, limited partnership company or limited liability company"]
  «会社法».«組織変更の区分».«株式会社が合名会社、合資会社又は合同会社となる»
attribute [provision "2/1/26/2", term "合名会社、合資会社又は合同会社" "株式会社"
    en "a general partnership company, limited partnership company or limited liability company becoming a stock company"]
  «会社法».«組織変更の区分».«合名会社、合資会社又は合同会社が株式会社となる»

/-- 第二条第二十六号: 組織変更（イ又はロに掲げる会社がその組織を変更することにより当該イ又はロに定める会社となること）。 -/
@[provision "2/1/26", term "組織変更次のイ又はロに掲げる会社がその組織を変更することにより当該イ又はロに定める会社となることをいう"
    en "\"entity conversion\" means a company listed in (a) or (b) becoming the company specified in that (a) or (b) by changing its organizational form"]
structure «組織変更» where
  /-- イ又はロの別。 -/
  «区分» : «組織変更の区分»
  deriving Repr, DecidableEq

/-- 第二条第二十七号: 吸収合併。 -/
@[provision "2/1/27", term "吸収合併会社が他の会社とする合併であって、合併により消滅する会社の権利義務の全部を合併後存続する会社に承継させるものをいう"
    en "\"absorption-type merger\" means a merger of a company with another company under which the surviving company succeeds to all rights and obligations of the company that ceases to exist", entity]
structure «吸収合併» where
  deriving Repr, DecidableEq

/-- 第二条第二十八号: 新設合併。 -/
@[provision "2/1/28", term "新設合併二以上の会社がする合併であって、合併により消滅する会社の権利義務の全部を合併により設立する会社に承継させるものをいう"
    en "\"consolidation-type merger\" means a merger of two or more companies under which the company incorporated by the merger succeeds to all rights and obligations of the companies that cease to exist", entity]
structure «新設合併» where
  deriving Repr, DecidableEq

/-- 第二条第二十九号: 吸収分割。 -/
@[provision "2/1/29", term "吸収分割株式会社又は合同会社がその事業に関して有する権利義務の全部又は一部を分割後他の会社に承継させることをいう"
    en "\"absorption-type company split\" means a stock company or limited liability company causing another company to succeed to all or part of the rights and obligations it holds in connection with its business", entity]
structure «吸収分割» where
  deriving Repr, DecidableEq

/-- 第二条第三十号: 新設分割。 -/
@[provision "2/1/30", term "新設分割一又は二以上の株式会社又は合同会社がその事業に関して有する権利義務の全部又は一部を分割により設立する会社に承継させることをいう"
    en "\"incorporation-type company split\" means one or more stock companies or limited liability companies causing a company incorporated by the split to succeed to all or part of the rights and obligations they hold in connection with their business", entity]
structure «新設分割» where
  deriving Repr, DecidableEq

/-- 第二条第三十一号: 発行済株式（株式会社が発行している株式）。 -/
@[provision "2/1/31", term "発行済株式（株式会社が発行している株式をいう" en "issued shares (shares a stock company has issued)", entity]
structure «発行済株式» where
  deriving Repr, DecidableEq

/-- 第二条第三十一号: 株式交換。 -/
@[provision "2/1/31", term "株式交換株式会社がその発行済株式（株式会社が発行している株式をいう。以下同じ。）の全部を他の株式会社又は合同会社に取得させることをいう"
    en "\"share exchange\" means a stock company causing another stock company or limited liability company to acquire all of its issued shares", entity]
structure «株式交換» where
  deriving Repr, DecidableEq

/-- 第二条第三十二号: 株式移転。 -/
@[provision "2/1/32", term "株式移転一又は二以上の株式会社がその発行済株式の全部を新たに設立する株式会社に取得させることをいう"
    en "\"share transfer\" means one or more stock companies causing a newly incorporated stock company to acquire all of their issued shares", entity]
structure «株式移転» where
  deriving Repr, DecidableEq

/-- 第二条第三十二号の二: 株式交付（株式会社が他の株式会社をその子会社（法務省令で定めるものに限る。）とするために
当該他の株式会社の株式を譲り受け、当該株式の譲渡人に対して当該株式の対価として当該株式会社の株式を交付すること）。 -/
@[provision "2/1/32_2", term "株式交付株式会社が他の株式会社をその子会社（法務省令で定めるものに限る。第七百七十四条の三第二項において同じ。）とするために当該他の株式会社の株式を譲り受け、当該株式の譲渡人に対して当該株式の対価として当該株式会社の株式を交付することをいう"
    en "\"share delivery\" means a stock company acquiring shares of another stock company in order to make it its subsidiary (limited to those specified by Ministry of Justice Order) and delivering its own shares to the transferors as consideration"]
structure «株式交付» where
  /-- 子会社とする他の株式会社が、法務省令で定める子会社に当たるか。 -/
  «子会社とする他の株式会社が法務省令で定めるものである» : Bool
  deriving Repr, DecidableEq
attribute [provision "2/1/32_2", term "法務省令で定めるものに限る" en "limited to those specified by Ministry of Justice Order" status "delegated"]
  «会社法».«株式交付».«子会社とする他の株式会社が法務省令で定めるものである»

/-! ## 第三十三号・第三十四号 公告方法・電子公告 -/

/-- 第二条第三十四号: 電磁的方法（電子情報処理組織を使用する方法その他の情報通信の技術を利用する方法であって法務省令で
定めるもの）。 -/
@[provision "2/1/34", term "電磁的方法（電子情報処理組織を使用する方法その他の情報通信の技術を利用する方法であって法務省令で定めるものをいう"
    en "electronic or magnetic means (a method using an electronic data processing system or other information and communications technology, specified by Ministry of Justice Order)" status "delegated", entity]
structure «電磁的方法» where
  deriving Repr, DecidableEq

/-- 第二条第三十三号: 公告方法（会社（外国会社を含む。）が公告（この法律又は他の法律の規定により官報に掲載する方法により
しなければならないものとされているものを除く。）をする方法）。第三十四号の電子公告であるかの事実を持つ。 -/
@[provision "2/1/33", term "公告方法会社（外国会社を含む。）が公告（この法律又は他の法律の規定により官報に掲載する方法によりしなければならないものとされているものを除く。）をする方法をいう"
    en "\"method of public notice\" means the method by which a company (including a foreign company) gives public notice (other than notice that this or another Act requires to be published in the Official Gazette)"]
structure «公告方法» where
  /-- 第三十四号: 電子公告（公告方法のうち、電磁的方法により不特定多数の者が公告すべき内容である情報の提供を受けることが
  できる状態に置く措置であって法務省令で定めるものをとる方法）であるか。 -/
  «電子公告である» : Bool
  deriving Repr, DecidableEq
attribute [provision "2/1/34", term "電子公告公告方法のうち、電磁的方法（電子情報処理組織を使用する方法その他の情報通信の技術を利用する方法であって法務省令で定めるものをいう。以下同じ。）により不特定多数の者が公告すべき内容である情報の提供を受けることができる状態に置く措置であって法務省令で定めるものをとる方法をいう"
    en "\"electronic public notice\" means a method of public notice that takes measures specified by Ministry of Justice Order to make the information to be published available by electronic or magnetic means to unspecified many persons" status "delegated"]
  «会社法».«公告方法».«電子公告である»

end «会社法»
