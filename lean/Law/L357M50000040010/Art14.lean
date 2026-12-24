import Horei
import Law.L129AC0000000089.Persons
import Law.L323AC0000000120.Organs
import Law.L356AC0000000059.Art2
import Law.L356AC0000000059.Art10
import Law.L356AC0000000059.Art13
import Law.L356AC0000000059.Art47
import Law.L357CO0000000040.Art4
import Law.L357M50000040010.Art13_6_3

/-! # 銀行法施行規則 第十四条（同一人に対する信用の供与等）

第一項〜第四項（銀行法施行令第四条第六項各号の「内閣府令で定めるもの」: 貸借対照表の勘定による貸出金・債務の
保証・出資・これらに類するもの）、第五項（清算機関に対する信用の供与等の適用除外）、第六項（間接的信用供与等の
みなしと計上・算出）をすべて符号化する。

関係による符号化（`Horei.Relation`）:

* 一の貸借対照表は実体（`«第十四条の貸借対照表»`）であり、別紙様式中の貸借対照表によるものであるかはその事実
  である。作成する者は本文が名指さないため事実とせず、様式の別（`«第十四条_貸借対照表の様式»`）では引数とし、
  第四項第五号・第六号ではその取引を行つた者（この状況の人のうち `«行つた信用の供与等»` にその取引があるもの）
  とする。計上される一のもの（信用の供与等）は法第十三条の取引（`Ref «第十三条の取引»`。
  施行令第四条第六項もこれについて問う。）であり、計上される勘定、金融庁長官が定めるもの・別に定めるものへの
  該当、第五項の業務はその取引の事実である。本条に掲げる勘定のいずれかに計上されるかを問い、そのときに限つて
  勘定を互いに排他的な列挙 `«第十四条_勘定»` で問う（掲げる勘定以外の「その他」の構成子は置かない。）。参照符号化の
  計上されるものの記録、貸借対照表の記録、作成する者の列挙は
  なくなつた。第二項・第四項の「金融庁長官が別に定めるもの」はそれぞれ別の入力とする。
* 作成する者が外国銀行支店であるかは、この状況の人（`«この状況の人»`）のうち、法第四十七条第二項によりその外国
  銀行支店が一の銀行とみなされる外国銀行について、その一の銀行とみなされる者（`«第四十七条第二項_一の銀行と
  みなされる外国銀行支店»`）が作成する者であることとする。そうでなければ銀行（法第二条の `«銀行»`）として、
  特定取引勘定設置銀行であるかは施行規則第十三条の六の三の定義による。第三十五条第一項第二十八号に掲げる場合に
  該当するか、法第五十三条の規定による届出を行つたかは、外国銀行支店（人）の事実とする。第一項の様式の別は
  `«第十四条_貸借対照表の様式»` で求め、貸借対照表がその様式によるかは入力とする（様式は画像のみで本文データが
  ない。）。第四項第五号・第六号の「特定取引勘定設置銀行（以外の銀行）」は、外国銀行支店（法第四十七条第二項に
  より銀行とみなされる。）については特定取引勘定届出外国銀行支店であるか否かで判断する。
* その他の証券勘定の発行者は人であり、その取引の事実（`«第十四条_証券又は証書の発行者»`）として問う（参照
  符号化は勘定の列挙に発行者の `«民法».«人»` の記録を持たせていた。）。外国法人であるかはその人の事実による。
  第四項第十号ニの付随費用に係るリース契約は法第十条の実体（`Ref «リース契約»`）であり、取引の事実として問う。
* 第五項の清算機関であるかは、信用の供与等の相手方（法第十三条第五項の取引の名義人）についての人の事実とする
  （参照符号化は相手方の記録を計上されるものに持たせていた。）。
* 本条は銀行法施行令第四条第六項第一号〜第四号の委任（`«銀行法施行令».«貸出金として内閣府令で定めるもの»` 等）
  に答える（`defines`）。
* 「金融庁長官が定めるもの」「金融庁長官が別に定めるもの」「金融庁長官が定める取引・方法・場合」は告示への委任
  （`status "delegated"`）の入力とする。「適切な規制及び監督の枠組み」「準ずる外国の機関」は判断を要する事項
  （`status "open"`）とする。
* 未符号化の参照先（PLACEHOLDER）: 施行規則第三十五条第一項第二十八号、法第五十三条の届出（第二十八号の場合の
  届出）、金融商品取引法第二条第二十九項（金融商品取引清算機関）・第百五十六条の三第一項第六号（金融商品債務
  引受業等）、商品先物取引法第二条第十八項（商品取引清算機関）・第百七十条第二項（商品取引債務引受業等）。
* 第四項第十号ニの「リース物件を使用させるために必要となる付随費用」は、法第十条第二項第十八号イのリース契約
  の付随費用で、リース投資資産勘定に計上されないものを一の計上されるものとして扱う。
* 第五項の「信用の供与等」（法第十三条第一項本文）は、本条第二項・第四項により信用の供与等に当たる計上される
  ものとする。第五項は第二項・第四項を適用しないとするから、その除外は第二項・第四項の定義の中で判断する。第五項の「及び金融庁長官が定めるもの」は、清算機関の業務に係るものと並ぶ別の除外として読む。
* 第六項は一の間接的信用供与等（法第十三条の取引）ごとに判断する。個別資産等は実体
  （`«第十四条第六項の個別資産等»`）であり、実質的に当該間接的信用供与等を受けている者（人。参照符号化の番号に
  代わる。）と、金融庁長官が定める方法により計上され又は算出される額はその事実である。ただし書の額の比較は
  個別資産等ごとに行い、自己資本の額は法第十三条の `«第十三条の自己資本の額»`（当該取引を行つた銀行のもの）に
  よる（一万分の二十五は分母を払つて自然数で比べる。）。「計上し、又は算出するものとする」は期限の定めのない
  継続的な義務（`.continuing`）で、当該取引を行つた銀行が負い、特定の者に対して負うものではない。
-/

open Horei «銀行法»

namespace «銀行法施行規則»

instrument "357M50000040010" "357M50000040010_20260930_508M60000002086" "府省令" "銀行法施行規則"

/-! ## 事実 -/

/-- 第一項: 一の貸借対照表。 -/
@[provision "14/1", term "貸借対照表" context "中の貸借対照表（以下" en "balance sheet", entity]
structure «第十四条の貸借対照表» where
  deriving Repr, DecidableEq

/-- 第六項: 原資産を構成する一の個別の資産又は取引（個別資産等）。 -/
@[provision "14/6", term "当該原資産を構成する個別の資産及び取引（以下この項において「個別資産等」という"
    en "the individual assets and transactions constituting the underlying assets (hereinafter \"individual assets, etc.\")", entity]
structure «第十四条第六項の個別資産等» where
  deriving Repr, DecidableEq

/-- 第一項: 別紙様式の別。 -/
@[provision "14/1", term "別紙様式" context "は、別紙様式第三号（" en "annexed form"]
inductive «第十四条_別紙様式» where
  /-- 別紙様式第三号（銀行）。 -/
  | «別紙様式第三号»
  /-- 別紙様式第三号の二（特定取引勘定設置銀行）。 -/
  | «別紙様式第三号の二»
  /-- 別紙様式第四号（外国銀行支店）。 -/
  | «別紙様式第四号»
  /-- 別紙様式第四号の二（特定取引勘定届出外国銀行支店）。 -/
  | «別紙様式第四号の二»
  deriving Repr, DecidableEq
attribute [provision "14/1", term "別紙様式第三号" context "別紙様式第三号（特定取引勘定設置銀行" en "Annexed Form No. 3"] «銀行法施行規則».«第十四条_別紙様式».«別紙様式第三号»
attribute [provision "14/1", term "別紙様式第三号の二" en "Annexed Form No. 3-2"] «銀行法施行規則».«第十四条_別紙様式».«別紙様式第三号の二»
attribute [provision "14/1", term "別紙様式第四号" context "別紙様式第四号（第三十五条" en "Annexed Form No. 4"] «銀行法施行規則».«第十四条_別紙様式».«別紙様式第四号»
attribute [provision "14/1", term "別紙様式第四号の二" en "Annexed Form No. 4-2"] «銀行法施行規則».«第十四条_別紙様式».«別紙様式第四号の二»

/-- 第一項〜第四項: 計上される勘定（互いに排他的）。 -/
@[provision "14/1", term "次に掲げる勘定" en "the following accounts"]
inductive «第十四条_勘定» where
  /-- 第一項第一号: コールローン勘定。 -/
  | «コールローン勘定»
  /-- 第一項第二号: 買現先勘定。 -/
  | «買現先勘定»
  /-- 第一項第三号: 貸出金勘定。 -/
  | «貸出金勘定»
  /-- 第二項: 支払承諾見返勘定。 -/
  | «支払承諾見返勘定»
  /-- 第三項: 有価証券勘定のうち株式勘定。 -/
  | «株式勘定»
  /-- 第三項・第四項第八号: 有価証券勘定のうちその他の証券勘定（発行者と、証券又は証書に表示される権利が株式
  又は出資の性質を有するかは、取引の事実として問う。）。 -/
  | «その他の証券勘定»
  /-- 第四項第八号: 有価証券勘定のうち短期社債勘定。 -/
  | «短期社債勘定»
  /-- 第四項第八号: 有価証券勘定のうち社債勘定。 -/
  | «社債勘定»
  /-- 第四項第一号: 現金預け金勘定のうち預け金勘定。 -/
  | «預け金勘定»
  /-- 第四項第二号: 債券貸借取引支払保証金勘定。 -/
  | «債券貸借取引支払保証金勘定»
  /-- 第四項第三号: 買入手形勘定。 -/
  | «買入手形勘定»
  /-- 第四項第四号: 買入金銭債権勘定。 -/
  | «買入金銭債権勘定»
  /-- 第四項第五号: 商品有価証券勘定。 -/
  | «商品有価証券勘定»
  /-- 第四項第六号: 特定取引資産勘定。 -/
  | «特定取引資産勘定»
  /-- 第四項第七号: 金銭の信託勘定。 -/
  | «金銭の信託勘定»
  /-- 第四項第九号: 外国為替勘定。 -/
  | «外国為替勘定»
  /-- 第四項第十号イ: その他資産勘定のうち先物取引差入証拠金勘定。 -/
  | «先物取引差入証拠金勘定»
  /-- 第四項第十号ロ: その他資産勘定のうち先物取引差金勘定。 -/
  | «先物取引差金勘定»
  /-- 第四項第十号ハ: その他資産勘定のうち金融商品等差入担保金勘定。 -/
  | «金融商品等差入担保金勘定»
  /-- 第四項第十号ニ: その他資産勘定のうちリース投資資産勘定。 -/
  | «リース投資資産勘定»
  /-- 第四項第十号ニ括弧書: リース投資資産勘定に計上されない当該付随費用（リース契約と、計上されないかは取引の
  事実として問う。）。 -/
  | «リース物件の付随費用»
  deriving Repr, DecidableEq
attribute [provision "14/1/1", term "コールローン勘定" en "call loans account"] «銀行法施行規則».«第十四条_勘定».«コールローン勘定»
attribute [provision "14/1/2", term "買現先勘定" en "receivables under resale agreements account"] «銀行法施行規則».«第十四条_勘定».«買現先勘定»
attribute [provision "14/1/3", term "貸出金勘定" en "loans and bills discounted account"] «銀行法施行規則».«第十四条_勘定».«貸出金勘定»
attribute [provision "14/2", term "支払承諾見返勘定" en "customers' liabilities for acceptances and guarantees account"] «銀行法施行規則».«第十四条_勘定».«支払承諾見返勘定»
attribute [provision "14/3", term "株式勘定" en "stocks account"] «銀行法施行規則».«第十四条_勘定».«株式勘定»
attribute [provision "14/3", term "その他の証券勘定" context "株式勘定又はその他の証券勘定" en "other securities account"] «銀行法施行規則».«第十四条_勘定».«その他の証券勘定»
attribute [provision "14/4/8", term "短期社債勘定" en "short-term corporate bonds account"] «銀行法施行規則».«第十四条_勘定».«短期社債勘定»
attribute [provision "14/4/8", term "社債勘定" context "社債勘定又はその他の証券勘定" en "corporate bonds account"] «銀行法施行規則».«第十四条_勘定».«社債勘定»
attribute [provision "14/4/1", term "現金預け金勘定のうち預け金勘定" en "due from banks account within the cash and due from banks account"] «銀行法施行規則».«第十四条_勘定».«預け金勘定»
attribute [provision "14/4/2", term "債券貸借取引支払保証金勘定" en "cash collateral paid for securities borrowed account"] «銀行法施行規則».«第十四条_勘定».«債券貸借取引支払保証金勘定»
attribute [provision "14/4/3", term "買入手形勘定" en "bills bought account"] «銀行法施行規則».«第十四条_勘定».«買入手形勘定»
attribute [provision "14/4/4", term "買入金銭債権勘定" en "monetary claims bought account"] «銀行法施行規則».«第十四条_勘定».«買入金銭債権勘定»
attribute [provision "14/4/5", term "商品有価証券勘定" en "trading account securities account"] «銀行法施行規則».«第十四条_勘定».«商品有価証券勘定»
attribute [provision "14/4/6", term "特定取引資産勘定" en "trading assets account"] «銀行法施行規則».«第十四条_勘定».«特定取引資産勘定»
attribute [provision "14/4/7", term "金銭の信託勘定" en "money held in trust account"] «銀行法施行規則».«第十四条_勘定».«金銭の信託勘定»
attribute [provision "14/4/9", term "外国為替勘定" en "foreign exchanges account"] «銀行法施行規則».«第十四条_勘定».«外国為替勘定»
attribute [provision "14/4/10/1", term "先物取引差入証拠金勘定" en "margins for futures transactions account"] «銀行法施行規則».«第十四条_勘定».«先物取引差入証拠金勘定»
attribute [provision "14/4/10/2", term "先物取引差金勘定" en "variation margins for futures transactions account"] «銀行法施行規則».«第十四条_勘定».«先物取引差金勘定»
attribute [provision "14/4/10/3", term "金融商品等差入担保金勘定" en "cash collateral paid for financial instruments account"] «銀行法施行規則».«第十四条_勘定».«金融商品等差入担保金勘定»
attribute [provision "14/4/10/4", term "リース投資資産勘定" context "リース投資資産勘定（法第十条" en "lease investment assets account"] «銀行法施行規則».«第十四条_勘定».«リース投資資産勘定»
attribute [provision "14/4/10/4", term "当該付随費用" en "the said incidental expenses"] «銀行法施行規則».«第十四条_勘定».«リース物件の付随費用»

/-- 第十四条の判断に必要な、貸借対照表、それに計上される取引（信用の供与等）、外国銀行支店、清算機関及び
間接的信用供与等に関する事実（法第十三条・第四十七条、施行規則第十三条の六の三の状況を拡張する。）。 -/
@[provision "14", situation]
structure «第十四条の事実» extends «第十三条の事実», «第十三条の六の三の事実», «第四十七条の外国銀行の事実» where
  /-- 第一項: その貸借対照表が、作成する者の別に応じた別紙様式（`«第十四条_貸借対照表の様式»`）中の貸借対照表
  によるものであるか（様式は本文データがない。）。 -/
  «第十四条_別紙様式中の貸借対照表によるものである» : Ref «第十四条の貸借対照表» → Bool
  /-- 第一項: その外国銀行支店が施行規則第三十五条第一項第二十八号に掲げる場合に該当するか（同条は本条を
  import するため、入力とする。）。 -/
  «第十四条_第三十五条第一項第二十八号に掲げる場合に該当する» : Ref «民法».«人» → Bool
  /-- 第一項: その外国銀行支店が法第五十三条の規定による（第三十五条第一項第二十八号に掲げる場合の）届出を
  行つたか。 -/
  «第十四条_法第五十三条の規定による届出を行つた» : Ref «民法».«人» → Bool
  /-- 第一項: その取引（信用の供与等）が、貸借対照表の同項各号に掲げる勘定のいずれかに計上されるか。 -/
  «第十四条第一項_次に掲げる勘定に計上される» : Ref «第十三条の取引» → Bool
  /-- 第二項: その取引が、貸借対照表の支払承諾見返勘定に計上されるか。 -/
  «第十四条第二項_支払承諾見返勘定に計上される» : Ref «第十三条の取引» → Bool
  /-- 第三項: その取引が、貸借対照表の有価証券勘定のうち株式勘定又はその他の証券勘定として計上されるか。 -/
  «第十四条第三項_株式勘定又はその他の証券勘定として計上される» : Ref «第十三条の取引» → Bool
  /-- 第四項: その取引が、貸借対照表の同項各号に掲げる勘定のいずれかに計上されるか。 -/
  «第十四条_次に掲げる勘定に計上される» : Ref «第十三条の取引» → Bool
  /-- 第一項〜第四項: その取引（信用の供与等）が計上される勘定（各項の計上されるかの事実が真である場合に限つて
  問う。）。 -/
  «第十四条_計上される勘定» : Ref «第十三条の取引» → «第十四条_勘定»
  /-- 第一項〜第四項: その取引（信用の供与等）が計上される貸借対照表（各項の計上されるかの事実が真である場合に限つて
  問う。旧符号化は規則の引数、次条の事実としていた。）。 -/
  «第十四条_計上される貸借対照表» : Ref «第十三条の取引» → Ref «第十四条の貸借対照表»
  /-- 第三項・第四項第八号: その他の証券勘定に計上される取引について、その証券又は証書の発行者。 -/
  «第十四条_証券又は証書の発行者» : Ref «第十三条の取引» → Ref «民法».«人»
  /-- 第三項・第四項第八号: その他の証券勘定に計上される取引について、証券又は証書に表示される権利が株式又は
  出資の性質を有するか。 -/
  «第十四条_株式又は出資の性質を有する» : Ref «第十三条の取引» → Bool
  /-- 第四項第十号ニ: 付随費用として計上される取引について、その付随費用に係るリース契約（法第十条第二項
  第十八号）。 -/
  «第十四条_付随費用に係るリース契約» : Ref «第十三条の取引» → Ref «リース契約»
  /-- 第四項第十号ニ: 付随費用として計上される取引について、当該付随費用の額が当該リース投資資産勘定に計上
  されないか。 -/
  «第十四条_付随費用の額がリース投資資産勘定に計上されない» : Ref «第十三条の取引» → Bool
  /-- 第一項・第四項: その取引が、除かれるものとして金融庁長官が定めるものに該当するか（告示への委任）。 -/
  «第十四条_除かれるものとして金融庁長官が定めるものに該当する» : Ref «第十三条の取引» → Bool
  /-- 第二項: その取引が、債務の保証として金融庁長官が別に定めるものに該当するか（告示への委任）。 -/
  «第十四条第二項_金融庁長官が別に定めるものに該当する» : Ref «第十三条の取引» → Bool
  /-- 第四項: その取引が、金融庁長官が別に定めるものに該当するか（告示への委任）。 -/
  «第十四条第四項_金融庁長官が別に定めるものに該当する» : Ref «第十三条の取引» → Bool
  /-- 第五項: その者が銀行（当該銀行以外の銀行を含む。）に一定の情報を提供しているか。 -/
  «第十四条_銀行に一定の情報を提供している» : Ref «民法».«人» → Bool
  /-- 第五項: その者が金融商品取引法第二条第二十九項に規定する金融商品取引清算機関であるか（同法は未符号化）。 -/
  «第十四条_金融商品取引法第二条第二十九項の金融商品取引清算機関である» : Ref «民法».«人» → Bool
  /-- 第五項: その者が商品先物取引法第二条第十八項に規定する商品取引清算機関であるか（同法は未符号化）。 -/
  «第十四条_商品先物取引法第二条第十八項の商品取引清算機関である» : Ref «民法».«人» → Bool
  /-- 第五項: その者がこれらに準ずる外国の機関であるか（判断を要する。）。 -/
  «第十四条_これらに準ずる外国の機関である» : Ref «民法».«人» → Bool
  /-- 第五項: 外国の機関について、設立された国において適切な規制及び監督の枠組みが構築されているか（判断を
  要する。）。 -/
  «第十四条_設立された国において適切な規制及び監督の枠組みが構築されている» : Ref «民法».«人» → Bool
  /-- 第五項: 外国の機関について、当該規制及び監督を受けているか。 -/
  «第十四条_当該規制及び監督を受けている» : Ref «民法».«人» → Bool
  /-- 第五項: その取引が金融商品取引法第百五十六条の三第一項第六号に規定する金融商品債務引受業等に係るか（同法
  は未符号化）。 -/
  «第十四条_金融商品取引法第百五十六条の三第一項第六号の金融商品債務引受業等に係る» : Ref «第十三条の取引» → Bool
  /-- 第五項: その取引が商品先物取引法第百七十条第二項に規定する商品取引債務引受業等に係るか（同法は未符号化）。 -/
  «第十四条_商品先物取引法第百七十条第二項の商品取引債務引受業等に係る» : Ref «第十三条の取引» → Bool
  /-- 第五項: その取引が外国の機関が行うこれらの業務と同種類の業務に係るか。 -/
  «第十四条_外国の機関が行うこれらの業務と同種類の業務に係る» : Ref «第十三条の取引» → Bool
  /-- 第五項: その取引が、適用しないものとして金融庁長官が定めるものに該当するか（告示への委任）。 -/
  «第十四条_第五項の金融庁長官が定めるものに該当する» : Ref «第十三条の取引» → Bool
  /-- 第六項: その間接的信用供与等が、金融庁長官が定める取引を通じた信用の供与等であるか（告示への委任）。 -/
  «第十四条第六項_金融庁長官が定める取引を通じたものである» : Ref «第十三条の取引» → Bool
  /-- 第六項: その間接的信用供与等の原資産を構成する個別資産等（すべてを挙げる。）。 -/
  «第十四条第六項_原資産を構成する個別資産等» : Ref «第十三条の取引» → List (Ref «第十四条第六項の個別資産等»)
  /-- 第六項: その個別資産等に係る債務を負担する者その他実質的に当該間接的信用供与等を受けている者。 -/
  «第十四条第六項_実質的に間接的信用供与等を受けている者» : Ref «第十四条第六項の個別資産等» → Ref «民法».«人»
  /-- 第六項: 金融庁長官が定める方法により計上され、又は算出される当該個別資産等の信用の供与等の額（円）。 -/
  «第十四条第六項_金融庁長官が定める方法により計上され又は算出される額» : Ref «第十四条第六項の個別資産等» → Nat
  /-- 第六項ただし書: 当該方法により信用の供与等の額を計上し、又は算出することが不適当である場合として金融庁長官
  が定める場合に該当するか（告示への委任）。 -/
  «第十四条第六項_不適当である場合として金融庁長官が定める場合に該当する» : Ref «第十三条の取引» → Bool
  /-- 第六項: その間接的信用供与等について、金融庁長官が定める方法により信用の供与等の額を計上し、又は算出して
  いるか。 -/
  «第十四条第六項_金融庁長官が定める方法により計上し又は算出している» : Ref «第十三条の取引» → Bool
attribute [provision "14/1", term "別紙様式第三号（特定取引勘定設置銀行にあつては別紙様式第三号の二、外国銀行支店にあつては別紙様式第四号（第三十五条第一項第二十八号に掲げる場合に該当し、法第五十三条の規定による届出を行つた外国銀行支店（以下「特定取引勘定届出外国銀行支店」という。）にあつては別紙様式第四号の二））中の貸借対照表（以下この条及び次条第一項第一号ハにおいて「貸借対照表」という" en "the balance sheet in Annexed Form No. 3 (... Annexed Form No. 4-2) (hereinafter \"balance sheet\")"] «銀行法施行規則».«第十四条の事実».«第十四条_別紙様式中の貸借対照表によるものである»
attribute [provision "14/1", term "第三十五条第一項第二十八号に掲げる場合に該当し" en "falls under the case listed in Article 35(1)(xxviii)"] «銀行法施行規則».«第十四条の事実».«第十四条_第三十五条第一項第二十八号に掲げる場合に該当する»
attribute [provision "14/1", term "法第五十三条の規定による届出を行つた" en "has made a notification under Article 53 of the Act"] «銀行法施行規則».«第十四条の事実».«第十四条_法第五十三条の規定による届出を行つた»
attribute [provision "14/1", term "次に掲げる勘定に計上される" en "is recorded in the following accounts"] «銀行法施行規則».«第十四条の事実».«第十四条第一項_次に掲げる勘定に計上される»
attribute [provision "14/2", term "支払承諾見返勘定に計上される" en "is recorded in the customers' liabilities for acceptances and guarantees account"] «銀行法施行規則».«第十四条の事実».«第十四条第二項_支払承諾見返勘定に計上される»
attribute [provision "14/3", term "株式勘定又はその他の証券勘定として計上される" en "is recorded as the stocks account or the other securities account"] «銀行法施行規則».«第十四条の事実».«第十四条第三項_株式勘定又はその他の証券勘定として計上される»
attribute [provision "14/4", term "次に掲げる勘定に計上される" en "is recorded in the following accounts"] «銀行法施行規則».«第十四条の事実».«第十四条_次に掲げる勘定に計上される»
attribute [provision "14/1"] «銀行法施行規則».«第十四条の事実».«第十四条_計上される勘定»
attribute [provision "14/1", term "貸借対照表" context "「貸借対照表」という。）の次に掲げる勘定に計上される" en "the balance sheet in which the transaction is recorded"] «銀行法施行規則».«第十四条の事実».«第十四条_計上される貸借対照表»
attribute [provision "14/3", term "外国法人の発行する証券又は証書" en "securities or certificates issued by a foreign juridical person"] «銀行法施行規則».«第十四条の事実».«第十四条_証券又は証書の発行者»
attribute [provision "14/3", term "株式又は出資の性質を有する" en "having the nature of shares or equity"] «銀行法施行規則».«第十四条の事実».«第十四条_株式又は出資の性質を有する»
attribute [provision "14/4/10/4", term "法第十条第二項第十八号イに規定するリース物件を使用させるために必要となる付随費用" en "incidental expenses necessary for having the leased property prescribed in Article 10(2)(xviii)(a) of the Act used"] «銀行法施行規則».«第十四条の事実».«第十四条_付随費用に係るリース契約»
attribute [provision "14/4/10/4", term "法第十条第二項第十八号イに規定するリース物件を使用させるために必要となる付随費用の額が当該リース投資資産勘定に計上されない" en "the amount of incidental expenses necessary for having the leased property prescribed in Article 10(2)(xviii)(a) of the Act used is not recorded in the said lease investment assets account"] «銀行法施行規則».«第十四条の事実».«第十四条_付随費用の額がリース投資資産勘定に計上されない»
attribute [provision "14/1", term "金融庁長官が定めるもの" en "items specified by the Commissioner of the Financial Services Agency (excluded)"] «銀行法施行規則».«第十四条の事実».«第十四条_除かれるものとして金融庁長官が定めるものに該当する»
attribute [provision "14/2", term "金融庁長官が別に定めるもの" en "items separately specified by the Commissioner of the Financial Services Agency"] «銀行法施行規則».«第十四条の事実».«第十四条第二項_金融庁長官が別に定めるものに該当する»
attribute [provision "14/4", term "金融庁長官が別に定めるもの" en "items separately specified by the Commissioner of the Financial Services Agency"] «銀行法施行規則».«第十四条の事実».«第十四条第四項_金融庁長官が別に定めるものに該当する»
attribute [provision "14/5", term "銀行（当該銀行以外の銀行を含む。）に一定の情報を提供している" en "provides certain information to banks (including banks other than the said bank)"] «銀行法施行規則».«第十四条の事実».«第十四条_銀行に一定の情報を提供している»
attribute [provision "14/5", term "金融商品取引法第二条第二十九項に規定する金融商品取引清算機関" en "financial instruments clearing organization prescribed in Article 2(29) of the Financial Instruments and Exchange Act"] «銀行法施行規則».«第十四条の事実».«第十四条_金融商品取引法第二条第二十九項の金融商品取引清算機関である»
attribute [provision "14/5", term "商品先物取引法第二条第十八項に規定する商品取引清算機関" en "commodity clearing organization prescribed in Article 2(18) of the Commodity Derivatives Act"] «銀行法施行規則».«第十四条の事実».«第十四条_商品先物取引法第二条第十八項の商品取引清算機関である»
attribute [provision "14/5", term "これらに準ずる外国の機関" en "foreign institutions equivalent to these"] «銀行法施行規則».«第十四条の事実».«第十四条_これらに準ずる外国の機関である»
attribute [provision "14/5", term "設立された国において適切な規制及び監督の枠組みが構築されて" en "an appropriate regulatory and supervisory framework has been established in the country of incorporation"] «銀行法施行規則».«第十四条の事実».«第十四条_設立された国において適切な規制及び監督の枠組みが構築されている»
attribute [provision "14/5", term "当該規制及び監督を受けている" en "is subject to that regulation and supervision"] «銀行法施行規則».«第十四条の事実».«第十四条_当該規制及び監督を受けている»
attribute [provision "14/5", term "金融商品取引法第百五十六条の三第一項第六号に規定する金融商品債務引受業等" en "financial instruments obligation assumption services prescribed in Article 156-3(1)(vi) of the Financial Instruments and Exchange Act"] «銀行法施行規則».«第十四条の事実».«第十四条_金融商品取引法第百五十六条の三第一項第六号の金融商品債務引受業等に係る»
attribute [provision "14/5", term "商品先物取引法第百七十条第二項に規定する商品取引債務引受業等" en "commodity transaction obligation assumption services prescribed in Article 170(2) of the Commodity Derivatives Act"] «銀行法施行規則».«第十四条の事実».«第十四条_商品先物取引法第百七十条第二項の商品取引債務引受業等に係る»
attribute [provision "14/5", term "外国の機関が行うこれらの業務と同種類の業務" en "services of the same kind as these conducted by foreign institutions"] «銀行法施行規則».«第十四条の事実».«第十四条_外国の機関が行うこれらの業務と同種類の業務に係る»
attribute [provision "14/5", term "金融庁長官が定めるもの" en "items specified by the Commissioner of the Financial Services Agency (paragraph 5)"] «銀行法施行規則».«第十四条の事実».«第十四条_第五項の金融庁長官が定めるものに該当する»
attribute [provision "14/6", term "金融庁長官が定める取引を通じた信用の供与等" en "credit extension through transactions specified by the Commissioner of the Financial Services Agency"] «銀行法施行規則».«第十四条の事実».«第十四条第六項_金融庁長官が定める取引を通じたものである»
attribute [provision "14/6", term "当該原資産を構成する個別の資産及び取引" en "the individual assets and transactions constituting the said underlying assets"] «銀行法施行規則».«第十四条の事実».«第十四条第六項_原資産を構成する個別資産等»
attribute [provision "14/6", term "当該原資産を構成する個別の資産及び取引（以下この項において「個別資産等」という。）に係る債務を負担する者その他実質的に当該間接的信用供与等を受けている者" en "persons bearing obligations relating to the individual assets, etc. and other persons who substantively receive the said indirect credit extension"] «銀行法施行規則».«第十四条の事実».«第十四条第六項_実質的に間接的信用供与等を受けている者»
attribute [provision "14/6", term "計上され、又は算出される個別資産等ごとの信用の供与等の額" en "amount of credit extension for each individual asset, etc. recorded or calculated"] «銀行法施行規則».«第十四条の事実».«第十四条第六項_金融庁長官が定める方法により計上され又は算出される額»
attribute [provision "14/6", term "当該方法により信用の供与等の額を計上し、若しくは算出することが不適当である場合として金融庁長官が定める場合" en "cases specified by the Commissioner of the Financial Services Agency as cases where recording or calculating the amount of credit extension by that method is inappropriate"] «銀行法施行規則».«第十四条の事実».«第十四条第六項_不適当である場合として金融庁長官が定める場合に該当する»
attribute [provision "14/6", term "金融庁長官が定める方法により信用の供与等の額を計上し、又は算出する" en "records or calculates the amount of credit extension by the method specified by the Commissioner of the Financial Services Agency"] «銀行法施行規則».«第十四条の事実».«第十四条第六項_金融庁長官が定める方法により計上し又は算出している»

/-! ## 第一項 貸借対照表・特定取引勘定届出外国銀行支店 -/

-- PLACEHOLDER 357M50000040010:35/1/28 «第十四条_第三十五条第一項第二十八号に掲げる場合に該当する»
-- 循環のため PLACEHOLDER のまま: 第三十五条（Law.L357M50000040010.Art35）が本条を import している。
/-- 第一項: 施行規則第三十五条第一項第二十八号に掲げる場合に該当する（同条は本条を import するため、入力とする。）。 -/
@[provision "14/1", term "第三十五条第一項第二十八号に掲げる場合に該当し"
    en "falls under the case listed in Article 35(1)(xxviii)"]
def «第十四条_第三十五条第一項第二十八号に掲げる場合に該当する» (w : «第十四条の事実»)
    («外国銀行支店» : Ref «民法».«人») : Prop :=
  w.«第十四条_第三十五条第一項第二十八号に掲げる場合に該当する» «外国銀行支店» = true

instance (w : «第十四条の事実») (p : Ref «民法».«人») :
    Decidable («第十四条_第三十五条第一項第二十八号に掲げる場合に該当する» w p) := by
  unfold «第十四条_第三十五条第一項第二十八号に掲げる場合に該当する»; infer_instance

/-- 第一項: 外国銀行支店（法第四十七条第二項により一の銀行とみなされるもの）である: この状況の人のうちいずれかの
外国銀行について、その外国銀行支店が一の銀行とみなされ、その一の銀行とみなされる者がその者である。 -/
@[provision "14/1", term "外国銀行支店" context "外国銀行支店にあつては" en "foreign bank branch"]
def «第十四条_外国銀行支店である» (w : «第十四条の事実») («外国銀行支店» : Ref «民法».«人») : Prop :=
  ∃ f ∈ w.«この状況の人»,
    «第四十七条第二項_外国銀行支店を一の銀行とみなす» w.«to第四十七条の外国銀行の事実» f ∧
    «第四十七条第二項_一の銀行とみなされる外国銀行支店» w.«to第四十七条の外国銀行の事実» f = «外国銀行支店»

instance (w : «第十四条の事実») (p : Ref «民法».«人») :
    Decidable («第十四条_外国銀行支店である» w p) := by
  unfold «第十四条_外国銀行支店である»; infer_instance

/-- 第一項: 「特定取引勘定届出外国銀行支店」とは、第三十五条第一項第二十八号に掲げる場合に該当し、法第五十三条の
規定による届出を行つた外国銀行支店をいう。 -/
@[provision "14/1", term "第三十五条第一項第二十八号に掲げる場合に該当し、法第五十三条の規定による届出を行つた外国銀行支店（以下「特定取引勘定届出外国銀行支店」という"
    en "foreign bank branch that falls under the case listed in Article 35(1)(xxviii) and has made a notification under Article 53 of the Act (hereinafter \"foreign bank branch notified of a trading account\")"]
def «第十四条_特定取引勘定届出外国銀行支店» (w : «第十四条の事実») («外国銀行支店» : Ref «民法».«人») : Prop :=
  «第十四条_外国銀行支店である» w «外国銀行支店» ∧
  «第十四条_第三十五条第一項第二十八号に掲げる場合に該当する» w «外国銀行支店» ∧
  w.«第十四条_法第五十三条の規定による届出を行つた» «外国銀行支店» = true

instance (w : «第十四条の事実») (p : Ref «民法».«人») :
    Decidable («第十四条_特定取引勘定届出外国銀行支店» w p) := by
  unfold «第十四条_特定取引勘定届出外国銀行支店»; infer_instance

/-- 第一項: 作成する者に応じた別紙様式。銀行は別紙様式第三号（特定取引勘定設置銀行にあつては第三号の二）、
外国銀行支店は別紙様式第四号（特定取引勘定届出外国銀行支店にあつては第四号の二）。作成する者は本文が名指さない
ため引数とする。 -/
@[provision "14/1", term "別紙様式第三号（特定取引勘定設置銀行にあつては別紙様式第三号の二、外国銀行支店にあつては別紙様式第四号（第三十五条第一項第二十八号に掲げる場合に該当し、法第五十三条の規定による届出を行つた外国銀行支店（以下「特定取引勘定届出外国銀行支店」という。）にあつては別紙様式第四号の二））"
    en "Annexed Form No. 3 (Annexed Form No. 3-2 for a bank with a trading account, Annexed Form No. 4 for a foreign bank branch (Annexed Form No. 4-2 for a foreign bank branch notified of a trading account))"]
def «第十四条_貸借対照表の様式» (w : «第十四条の事実») («作成する者» : Ref «民法».«人») : «第十四条_別紙様式» :=
  if «第十四条_外国銀行支店である» w «作成する者» then
    if «第十四条_特定取引勘定届出外国銀行支店» w «作成する者» then .«別紙様式第四号の二» else .«別紙様式第四号»
  else if «第十三条の六の三_特定取引勘定設置銀行» w.«to第十三条の六の三の事実» «作成する者» then
    .«別紙様式第三号の二»
  else .«別紙様式第三号»

/-- 第一項: 「貸借対照表」とは、作成する者に応じた別紙様式（`«第十四条_貸借対照表の様式»`）中の貸借対照表を
いう（この条及び次条第一項第一号ハにおいて同じ。）。 -/
@[provision "14/1", term "別紙様式第三号（特定取引勘定設置銀行にあつては別紙様式第三号の二、外国銀行支店にあつては別紙様式第四号（第三十五条第一項第二十八号に掲げる場合に該当し、法第五十三条の規定による届出を行つた外国銀行支店（以下「特定取引勘定届出外国銀行支店」という。）にあつては別紙様式第四号の二））中の貸借対照表（以下この条及び次条第一項第一号ハにおいて「貸借対照表」という"
    en "the balance sheet in Annexed Form No. 3 (...) (hereinafter in this Article and Article 14-2(1)(i)(c) \"balance sheet\")"]
def «第十四条_貸借対照表である» (w : «第十四条の事実») («貸借対照表» : Ref «第十四条の貸借対照表») : Prop :=
  w.«第十四条_別紙様式中の貸借対照表によるものである» «貸借対照表» = true

instance (w : «第十四条の事実») (s : Ref «第十四条の貸借対照表») : Decidable («第十四条_貸借対照表である» w s) := by
  unfold «第十四条_貸借対照表である»; infer_instance

/-- 第四項第六号: 計上する者が特定取引勘定設置銀行（外国銀行支店にあつては特定取引勘定届出外国銀行支店）である。 -/
@[provision "14/4/6", term "特定取引勘定設置銀行" en "bank with a trading account"]
def «第十四条_特定取引勘定を設けた者» (w : «第十四条の事実») («作成する者» : Ref «民法».«人») : Prop :=
  if «第十四条_外国銀行支店である» w «作成する者» then «第十四条_特定取引勘定届出外国銀行支店» w «作成する者»
  else «第十三条の六の三_特定取引勘定設置銀行» w.«to第十三条の六の三の事実» «作成する者»

instance (w : «第十四条の事実») (p : Ref «民法».«人») : Decidable («第十四条_特定取引勘定を設けた者» w p) := by
  unfold «第十四条_特定取引勘定を設けた者»; split <;> infer_instance

/-- 第四項第五号: 計上する者が特定取引勘定設置銀行以外の銀行（外国銀行支店にあつては特定取引勘定届出外国銀行
支店以外の外国銀行支店）である。 -/
@[provision "14/4/5", term "特定取引勘定設置銀行以外の銀行" en "bank other than a bank with a trading account"]
def «第十四条_特定取引勘定設置銀行以外の銀行» (w : «第十四条の事実») («作成する者» : Ref «民法».«人») : Prop :=
  if «第十四条_外国銀行支店である» w «作成する者» then ¬ «第十四条_特定取引勘定届出外国銀行支店» w «作成する者»
  else «銀行» w.«to銀行の事実» «作成する者» ∧
    ¬ «第十三条の六の三_特定取引勘定設置銀行» w.«to第十三条の六の三の事実» «作成する者»

instance (w : «第十四条の事実») (p : Ref «民法».«人») :
    Decidable («第十四条_特定取引勘定設置銀行以外の銀行» w p) := by
  unfold «第十四条_特定取引勘定設置銀行以外の銀行»; split <;> infer_instance

/-! ## 金融庁長官が定めるもの（告示への委任） -/

/-- 第一項・第四項: 金融庁長官が定めるもの（各項の勘定に計上されるもののうち除かれるもの）。 -/
@[provision "14/1", term "金融庁長官が定めるもの"
    en "items specified by the Commissioner of the Financial Services Agency (excluded)" status "delegated"]
def «第十四条_除かれるものとして金融庁長官が定めるもの» (w : «第十四条の事実») (t : Ref «第十三条の取引») : Prop :=
  w.«第十四条_除かれるものとして金融庁長官が定めるものに該当する» t = true

instance (w : «第十四条の事実») (t : Ref «第十三条の取引») :
    Decidable («第十四条_除かれるものとして金融庁長官が定めるもの» w t) := by
  unfold «第十四条_除かれるものとして金融庁長官が定めるもの»; infer_instance

/-- 第二項: 債務の保証として金融庁長官が別に定めるもの。 -/
@[provision "14/2", term "金融庁長官が別に定めるもの"
    en "items separately specified by the Commissioner of the Financial Services Agency" status "delegated"]
def «第十四条第二項_金融庁長官が別に定めるもの» (w : «第十四条の事実») (t : Ref «第十三条の取引») : Prop :=
  w.«第十四条第二項_金融庁長官が別に定めるものに該当する» t = true

instance (w : «第十四条の事実») (t : Ref «第十三条の取引») :
    Decidable («第十四条第二項_金融庁長官が別に定めるもの» w t) := by
  unfold «第十四条第二項_金融庁長官が別に定めるもの»; infer_instance

/-- 第四項: 金融庁長官が別に定めるもの。 -/
@[provision "14/4", term "金融庁長官が別に定めるもの"
    en "items separately specified by the Commissioner of the Financial Services Agency" status "delegated"]
def «第十四条第四項_金融庁長官が別に定めるもの» (w : «第十四条の事実») (t : Ref «第十三条の取引») : Prop :=
  w.«第十四条第四項_金融庁長官が別に定めるものに該当する» t = true

instance (w : «第十四条の事実») (t : Ref «第十三条の取引») :
    Decidable («第十四条第四項_金融庁長官が別に定めるもの» w t) := by
  unfold «第十四条第四項_金融庁長官が別に定めるもの»; infer_instance

/-! ## 第一項 貸出金 -/

/-- 第一項: 令第四条第六項第一号に規定する貸出金として内閣府令で定めるものは、貸借対照表の次に掲げる勘定
（第一号コールローン勘定、第二号買現先勘定、第三号貸出金勘定）に計上されるもの（金融庁長官が定めるものを除く。）
とする。 -/
@[provision "14/1", term "令第四条第六項第一号に規定する貸出金として内閣府令で定めるものは、別紙様式第三号（特定取引勘定設置銀行にあつては別紙様式第三号の二、外国銀行支店にあつては別紙様式第四号（第三十五条第一項第二十八号に掲げる場合に該当し、法第五十三条の規定による届出を行つた外国銀行支店（以下「特定取引勘定届出外国銀行支店」という。）にあつては別紙様式第四号の二））中の貸借対照表（以下この条及び次条第一項第一号ハにおいて「貸借対照表」という。）の次に掲げる勘定に計上されるもの（金融庁長官が定めるものを除く。）とする"
    en "the loans specified by Cabinet Office Ordinance under Article 4(6)(i) of the Order are those recorded in the following accounts of the balance sheet (excluding those specified by the Commissioner of the Financial Services Agency)", defines «銀行法施行令».«貸出金として内閣府令で定めるもの»]
def «第十四条第一項_貸出金» (w : «第十四条の事実») («信用の供与等» : Ref «第十三条の取引») : Prop :=
  «第十四条_貸借対照表である» w (w.«第十四条_計上される貸借対照表» «信用の供与等») ∧
  ((w.«第十四条第一項_次に掲げる勘定に計上される» «信用の供与等» = true ∧ w.«第十四条_計上される勘定» «信用の供与等» = .«コールローン勘定») ∨
    (w.«第十四条第一項_次に掲げる勘定に計上される» «信用の供与等» = true ∧ w.«第十四条_計上される勘定» «信用の供与等» = .«買現先勘定») ∨
    (w.«第十四条第一項_次に掲げる勘定に計上される» «信用の供与等» = true ∧ w.«第十四条_計上される勘定» «信用の供与等» = .«貸出金勘定»)) ∧
  ¬ «第十四条_除かれるものとして金融庁長官が定めるもの» w «信用の供与等»

instance (w : «第十四条の事実») (t : Ref «第十三条の取引») :
    Decidable («第十四条第一項_貸出金» w t) := by
  unfold «第十四条第一項_貸出金»; infer_instance

/-! ## 第五項 清算機関に対する信用の供与等 -/

-- PLACEHOLDER 323AC0000000025:2/29 «第十四条_金融商品取引清算機関»
/-- 第五項: 金融商品取引清算機関（金融商品取引法第二条第二十九項に規定する金融商品取引清算機関をいう。）。 -/
@[provision "14/5", term "金融商品取引清算機関（金融商品取引法第二条第二十九項に規定する金融商品取引清算機関をいう"
    en "financial instruments clearing organization (meaning a financial instruments clearing organization prescribed in Article 2(29) of the Financial Instruments and Exchange Act)"]
def «第十四条_金融商品取引清算機関» (w : «第十四条の事実») («清算機関» : Ref «民法».«人») : Prop :=
  w.«第十四条_金融商品取引法第二条第二十九項の金融商品取引清算機関である» «清算機関» = true

instance (w : «第十四条の事実») (p : Ref «民法».«人») :
    Decidable («第十四条_金融商品取引清算機関» w p) := by
  unfold «第十四条_金融商品取引清算機関»; infer_instance

-- PLACEHOLDER 325AC0000000239:2/18 «第十四条_商品取引清算機関»
/-- 第五項: 商品取引清算機関（商品先物取引法第二条第十八項に規定する商品取引清算機関をいう。）。 -/
@[provision "14/5", term "商品取引清算機関（商品先物取引法第二条第十八項に規定する商品取引清算機関をいう"
    en "commodity clearing organization (meaning a commodity clearing organization prescribed in Article 2(18) of the Commodity Derivatives Act)"]
def «第十四条_商品取引清算機関» (w : «第十四条の事実») («清算機関» : Ref «民法».«人») : Prop :=
  w.«第十四条_商品先物取引法第二条第十八項の商品取引清算機関である» «清算機関» = true

instance (w : «第十四条の事実») (p : Ref «民法».«人») :
    Decidable («第十四条_商品取引清算機関» w p) := by
  unfold «第十四条_商品取引清算機関»; infer_instance

/-- 第五項: これらに準ずる外国の機関であること（判断を要する。）。 -/
@[provision "14/5", term "これらに準ずる外国の機関" en "foreign institutions equivalent to these" status "open"]
def «第十四条_これらに準ずる外国の機関である» (w : «第十四条の事実») («清算機関» : Ref «民法».«人») : Prop :=
  w.«第十四条_これらに準ずる外国の機関である» «清算機関» = true

instance (w : «第十四条の事実») (p : Ref «民法».«人») :
    Decidable («第十四条_これらに準ずる外国の機関である» w p) := by
  unfold «第十四条_これらに準ずる外国の機関である»; infer_instance

/-- 第五項: 設立された国において適切な規制及び監督の枠組みが構築されていること（判断を要する。）。 -/
@[provision "14/5", term "設立された国において適切な規制及び監督の枠組みが構築されて"
    en "an appropriate regulatory and supervisory framework has been established in the country of incorporation"
    status "open"]
def «第十四条_適切な規制及び監督の枠組みが構築されている» (w : «第十四条の事実») («清算機関» : Ref «民法».«人») :
    Prop :=
  w.«第十四条_設立された国において適切な規制及び監督の枠組みが構築されている» «清算機関» = true

instance (w : «第十四条の事実») (p : Ref «民法».«人») :
    Decidable («第十四条_適切な規制及び監督の枠組みが構築されている» w p) := by
  unfold «第十四条_適切な規制及び監督の枠組みが構築されている»; infer_instance

/-- 第五項: これらに準ずる外国の機関（設立された国において適切な規制及び監督の枠組みが構築されており、かつ、
当該規制及び監督を受けている者に限る。）。 -/
@[provision "14/5", term "これらに準ずる外国の機関（設立された国において適切な規制及び監督の枠組みが構築されており、かつ、当該規制及び監督を受けている者に限る。以下この項において同じ"
    en "foreign institutions equivalent to these (limited to those for which an appropriate regulatory and supervisory framework has been established in the country of incorporation and which are subject to that regulation and supervision; the same applies hereinafter in this paragraph)"]
def «第十四条_準ずる外国の機関» (w : «第十四条の事実») («清算機関» : Ref «民法».«人») : Prop :=
  «第十四条_これらに準ずる外国の機関である» w «清算機関» ∧
  «第十四条_適切な規制及び監督の枠組みが構築されている» w «清算機関» ∧
  w.«第十四条_当該規制及び監督を受けている» «清算機関» = true

instance (w : «第十四条の事実») (p : Ref «民法».«人») :
    Decidable («第十四条_準ずる外国の機関» w p) := by
  unfold «第十四条_準ずる外国の機関»; infer_instance

/-- 第五項: 「清算機関」とは、銀行（当該銀行以外の銀行を含む。）に一定の情報を提供している者であつて、
金融商品取引清算機関、商品取引清算機関及びこれらに準ずる外国の機関をいう。 -/
@[provision "14/5", term "清算機関（銀行（当該銀行以外の銀行を含む。）に一定の情報を提供している者であつて、金融商品取引清算機関（金融商品取引法第二条第二十九項に規定する金融商品取引清算機関をいう。）、商品取引清算機関（商品先物取引法第二条第十八項に規定する商品取引清算機関をいう。）及びこれらに準ずる外国の機関（設立された国において適切な規制及び監督の枠組みが構築されており、かつ、当該規制及び監督を受けている者に限る。以下この項において同じ。）をいう。以下この項において同じ"
    en "clearing organization (meaning a person providing certain information to banks (including banks other than the said bank) that is a financial instruments clearing organization, a commodity clearing organization or a foreign institution equivalent to these; the same applies hereinafter in this paragraph)"]
def «第十四条_清算機関» (w : «第十四条の事実») («清算機関» : Ref «民法».«人») : Prop :=
  w.«第十四条_銀行に一定の情報を提供している» «清算機関» = true ∧
  («第十四条_金融商品取引清算機関» w «清算機関» ∨ «第十四条_商品取引清算機関» w «清算機関» ∨
    «第十四条_準ずる外国の機関» w «清算機関»)

instance (w : «第十四条の事実») (p : Ref «民法».«人») :
    Decidable («第十四条_清算機関» w p) := by
  unfold «第十四条_清算機関»; infer_instance

-- PLACEHOLDER 323AC0000000025:156_3/1/6 «第十四条_金融商品債務引受業等»
/-- 第五項: 金融商品取引法第百五十六条の三第一項第六号に規定する金融商品債務引受業等。 -/
@[provision "14/5", term "金融商品取引法第百五十六条の三第一項第六号に規定する金融商品債務引受業等"
    en "financial instruments obligation assumption services prescribed in Article 156-3(1)(vi) of the Financial Instruments and Exchange Act"]
def «第十四条_金融商品債務引受業等» (w : «第十四条の事実») (t : Ref «第十三条の取引») : Prop :=
  w.«第十四条_金融商品取引法第百五十六条の三第一項第六号の金融商品債務引受業等に係る» t = true

instance (w : «第十四条の事実») (t : Ref «第十三条の取引») :
    Decidable («第十四条_金融商品債務引受業等» w t) := by
  unfold «第十四条_金融商品債務引受業等»; infer_instance

-- PLACEHOLDER 325AC0000000239:170/2 «第十四条_商品取引債務引受業等»
/-- 第五項: 商品先物取引法第百七十条第二項に規定する商品取引債務引受業等。 -/
@[provision "14/5", term "商品先物取引法第百七十条第二項に規定する商品取引債務引受業等"
    en "commodity transaction obligation assumption services prescribed in Article 170(2) of the Commodity Derivatives Act"]
def «第十四条_商品取引債務引受業等» (w : «第十四条の事実») (t : Ref «第十三条の取引») : Prop :=
  w.«第十四条_商品先物取引法第百七十条第二項の商品取引債務引受業等に係る» t = true

instance (w : «第十四条の事実») (t : Ref «第十三条の取引») :
    Decidable («第十四条_商品取引債務引受業等» w t) := by
  unfold «第十四条_商品取引債務引受業等»; infer_instance

/-- 第五項: 清算機関が行う業務（金融商品債務引受業等、商品取引債務引受業等及び外国の機関が行うこれらの業務と
同種類の業務をいう。）に係る。 -/
@[provision "14/5", term "清算機関が行う業務（金融商品取引法第百五十六条の三第一項第六号に規定する金融商品債務引受業等、商品先物取引法第百七十条第二項に規定する商品取引債務引受業等及び外国の機関が行うこれらの業務と同種類の業務をいう。）に係る"
    en "relating to the business conducted by clearing organizations (meaning financial instruments obligation assumption services, commodity transaction obligation assumption services and services of the same kind conducted by foreign institutions)"]
def «第十四条_清算機関が行う業務に係る» (w : «第十四条の事実») (t : Ref «第十三条の取引») : Prop :=
  «第十四条_金融商品債務引受業等» w t ∨ «第十四条_商品取引債務引受業等» w t ∨
  w.«第十四条_外国の機関が行うこれらの業務と同種類の業務に係る» t = true

instance (w : «第十四条の事実») (t : Ref «第十三条の取引») :
    Decidable («第十四条_清算機関が行う業務に係る» w t) := by
  unfold «第十四条_清算機関が行う業務に係る»; infer_instance

/-- 第五項: 適用しないものとして金融庁長官が定めるもの（告示への委任）。 -/
@[provision "14/5", term "金融庁長官が定めるもの"
    en "items specified by the Commissioner of the Financial Services Agency (paragraph 5)" status "delegated"]
def «第十四条第五項_金融庁長官が定めるもの» (w : «第十四条の事実») (t : Ref «第十三条の取引») : Prop :=
  w.«第十四条_第五項の金融庁長官が定めるものに該当する» t = true

instance (w : «第十四条の事実») (t : Ref «第十三条の取引») :
    Decidable («第十四条第五項_金融庁長官が定めるもの» w t) := by
  unfold «第十四条第五項_金融庁長官が定めるもの»; infer_instance

/-- 第五項: 第二項及び前項の規定は、清算機関に対する信用の供与等（法第十三条第一項本文に規定する信用の供与等。
相手方はその取引の名義人）であつて清算機関が行う業務に係るもの及び金融庁長官が定めるものについては、適用しない
（第二項・第四項の定義がこれを除く。）。 -/
@[provision "14/5", term "第二項及び前項の規定は、銀行の清算機関（銀行（当該銀行以外の銀行を含む。）に一定の情報を提供している者であつて、金融商品取引清算機関（金融商品取引法第二条第二十九項に規定する金融商品取引清算機関をいう。）、商品取引清算機関（商品先物取引法第二条第十八項に規定する商品取引清算機関をいう。）及びこれらに準ずる外国の機関（設立された国において適切な規制及び監督の枠組みが構築されており、かつ、当該規制及び監督を受けている者に限る。以下この項において同じ。）をいう。以下この項において同じ。）に対する信用の供与等（法第十三条第一項本文に規定する信用の供与等をいう。以下この条から第十四条の三まで、第十四条の五及び第十四条の六において同じ。）であつて、清算機関が行う業務（金融商品取引法第百五十六条の三第一項第六号に規定する金融商品債務引受業等、商品先物取引法第百七十条第二項に規定する商品取引債務引受業等及び外国の機関が行うこれらの業務と同種類の業務をいう。）に係るもの及び金融庁長官が定めるものについては、適用しない"
    en "the provisions of paragraph (2) and the preceding paragraph do not apply to credit extensions to clearing organizations that relate to the business conducted by clearing organizations, or to those specified by the Commissioner of the Financial Services Agency"]
def «第十四条第五項_適用しない» (w : «第十四条の事実») (t : Ref «第十三条の取引») : Prop :=
  («第十四条_清算機関» w (w.«取引の名義人» t) ∧ «第十四条_清算機関が行う業務に係る» w t) ∨
  «第十四条第五項_金融庁長官が定めるもの» w t

instance (w : «第十四条の事実») (t : Ref «第十三条の取引») :
    Decidable («第十四条第五項_適用しない» w t) := by
  unfold «第十四条第五項_適用しない»; infer_instance

/-! ## 第二項 債務の保証 -/

/-- 第二項: 令第四条第六項第二号に規定する債務の保証として内閣府令で定めるものは、貸借対照表の支払承諾見返勘定に
計上されるもの及び金融庁長官が別に定めるものとする。第五項によりその適用しないものを除く。 -/
@[provision "14/2", term "令第四条第六項第二号に規定する債務の保証として内閣府令で定めるものは、貸借対照表の支払承諾見返勘定に計上されるもの及び金融庁長官が別に定めるものとする"
    en "the guarantees of obligations specified by Cabinet Office Ordinance under Article 4(6)(ii) of the Order are those recorded in the customers' liabilities for acceptances and guarantees account of the balance sheet and those separately specified by the Commissioner of the Financial Services Agency", defines «銀行法施行令».«債務の保証として内閣府令で定めるもの»]
def «第十四条第二項_債務の保証» (w : «第十四条の事実») («信用の供与等» : Ref «第十三条の取引») : Prop :=
  ¬ «第十四条第五項_適用しない» w «信用の供与等» ∧
  ((«第十四条_貸借対照表である» w (w.«第十四条_計上される貸借対照表» «信用の供与等») ∧
      (w.«第十四条第二項_支払承諾見返勘定に計上される» «信用の供与等» = true ∧ w.«第十四条_計上される勘定» «信用の供与等» = .«支払承諾見返勘定»)) ∨
    «第十四条第二項_金融庁長官が別に定めるもの» w «信用の供与等»)

instance (w : «第十四条の事実») (t : Ref «第十三条の取引») :
    Decidable («第十四条第二項_債務の保証» w t) := by
  unfold «第十四条第二項_債務の保証»; infer_instance

/-! ## 第三項 出資 -/

/-- 第三項: 「外国法人の発行する株式等」とは、外国法人の発行する証券又は証書に表示される権利で株式又は出資の
性質を有するもの（その他の証券勘定として計上されるもの）をいう（次項において同じ。）。 -/
@[provision "14/3", term "外国法人の発行する証券又は証書に表示される権利で株式又は出資の性質を有するもの（次項において「外国法人の発行する株式等」という"
    en "rights indicated on securities or certificates issued by a foreign juridical person that have the nature of shares or equity (referred to in the following paragraph as \"shares, etc. issued by a foreign juridical person\")"]
def «第十四条_外国法人の発行する株式等» (w : «第十四条の事実») (t : Ref «第十三条の取引») : Prop :=
  (w.«第十四条第三項_株式勘定又はその他の証券勘定として計上される» t = true ∧ w.«第十四条_計上される勘定» t = .«その他の証券勘定») ∧
  «民法».«外国法人» (w.«人としての事実» (w.«第十四条_証券又は証書の発行者» t)) ∧
  w.«第十四条_株式又は出資の性質を有する» t = true

instance (w : «第十四条の事実») (t : Ref «第十三条の取引») :
    Decidable («第十四条_外国法人の発行する株式等» w t) := by
  unfold «第十四条_外国法人の発行する株式等»; infer_instance

/-- 第三項: 令第四条第六項第三号に規定する出資として内閣府令で定めるものは、貸借対照表の有価証券勘定のうち株式
勘定又はその他の証券勘定として計上されるもの（その他の証券勘定として計上されるものについては、外国法人の発行
する株式等に限る。）とする。 -/
@[provision "14/3", term "令第四条第六項第三号に規定する出資として内閣府令で定めるものは、貸借対照表の有価証券勘定のうち株式勘定又はその他の証券勘定として計上されるもの（その他の証券勘定として計上されるものについては、外国法人の発行する証券又は証書に表示される権利で株式又は出資の性質を有するもの（次項において「外国法人の発行する株式等」という。）に限る。）とする"
    en "the investments specified by Cabinet Office Ordinance under Article 4(6)(iii) of the Order are those recorded as the stocks account or the other securities account within the securities account of the balance sheet (for the other securities account, limited to shares, etc. issued by a foreign juridical person)", defines «銀行法施行令».«出資として内閣府令で定めるもの»]
def «第十四条第三項_出資» (w : «第十四条の事実») («信用の供与等» : Ref «第十三条の取引») : Prop :=
  «第十四条_貸借対照表である» w (w.«第十四条_計上される貸借対照表» «信用の供与等») ∧
  ((w.«第十四条第三項_株式勘定又はその他の証券勘定として計上される» «信用の供与等» = true ∧ w.«第十四条_計上される勘定» «信用の供与等» = .«株式勘定») ∨
    «第十四条_外国法人の発行する株式等» w «信用の供与等»)

instance (w : «第十四条の事実») (t : Ref «第十三条の取引») :
    Decidable («第十四条第三項_出資» w t) := by
  unfold «第十四条第三項_出資»; infer_instance

/-! ## 第四項 前三号に類するもの -/

/-- 第四項第五号: 商品有価証券勘定（特定取引勘定設置銀行以外の銀行に限る。）。計上する銀行は、その取引を行つた
者（この状況の人のうち、行つた信用の供与等にその取引があるもの）とする。 -/
@[provision "14/4/5", term "商品有価証券勘定（特定取引勘定設置銀行以外の銀行に限る。）"
    en "trading account securities account (limited to banks other than banks with a trading account)"]
def «第十四条第四項第五号» (w : «第十四条の事実») (t : Ref «第十三条の取引») : Prop :=
  (w.«第十四条_次に掲げる勘定に計上される» t = true ∧ w.«第十四条_計上される勘定» t = .«商品有価証券勘定») ∧
  ∃ b ∈ w.«この状況の人», t ∈ w.«行つた信用の供与等» b ∧ «第十四条_特定取引勘定設置銀行以外の銀行» w b

instance (w : «第十四条の事実») (t : Ref «第十三条の取引») :
    Decidable («第十四条第四項第五号» w t) := by
  unfold «第十四条第四項第五号»; infer_instance

/-- 第四項第六号: 特定取引資産勘定（特定取引勘定設置銀行に限る。）。計上する銀行は第五号と同じ。 -/
@[provision "14/4/6", term "特定取引資産勘定（特定取引勘定設置銀行に限る。）"
    en "trading assets account (limited to banks with a trading account)"]
def «第十四条第四項第六号» (w : «第十四条の事実») (t : Ref «第十三条の取引») : Prop :=
  (w.«第十四条_次に掲げる勘定に計上される» t = true ∧ w.«第十四条_計上される勘定» t = .«特定取引資産勘定») ∧
  ∃ b ∈ w.«この状況の人», t ∈ w.«行つた信用の供与等» b ∧ «第十四条_特定取引勘定を設けた者» w b

instance (w : «第十四条の事実») (t : Ref «第十三条の取引») :
    Decidable («第十四条第四項第六号» w t) := by
  unfold «第十四条第四項第六号»; infer_instance

/-- 第四項第八号: 有価証券勘定のうち短期社債勘定、社債勘定又はその他の証券勘定（外国法人の発行する株式等として
計上されるものを除く。）。 -/
@[provision "14/4/8", term "有価証券勘定のうち短期社債勘定、社債勘定又はその他の証券勘定（外国法人の発行する株式等として計上されるものを除く。）"
    en "short-term corporate bonds account, corporate bonds account or other securities account within the securities account (excluding those recorded as shares, etc. issued by a foreign juridical person)"]
def «第十四条第四項第八号» (w : «第十四条の事実») (t : Ref «第十三条の取引») : Prop :=
  (w.«第十四条_次に掲げる勘定に計上される» t = true ∧ w.«第十四条_計上される勘定» t = .«短期社債勘定») ∨ (w.«第十四条_次に掲げる勘定に計上される» t = true ∧ w.«第十四条_計上される勘定» t = .«社債勘定») ∨
  ((w.«第十四条_次に掲げる勘定に計上される» t = true ∧ w.«第十四条_計上される勘定» t = .«その他の証券勘定») ∧ ¬ «第十四条_外国法人の発行する株式等» w t)

instance (w : «第十四条の事実») (t : Ref «第十三条の取引») :
    Decidable («第十四条第四項第八号» w t) := by
  unfold «第十四条第四項第八号»; infer_instance

/-- 第四項第十号ニ: リース投資資産勘定（法第十条第二項第十八号イに規定するリース物件を使用させるために必要と
なる付随費用の額が当該リース投資資産勘定に計上されない場合にあつては、当該付随費用を含む。）。 -/
@[provision "14/4/10/4", term "リース投資資産勘定（法第十条第二項第十八号イに規定するリース物件を使用させるために必要となる付随費用の額が当該リース投資資産勘定に計上されない場合にあつては、当該付随費用を含む。）"
    en "lease investment assets account (including the said incidental expenses where the amount of incidental expenses necessary for having the leased property prescribed in Article 10(2)(xviii)(a) of the Act used is not recorded in the said lease investment assets account)"]
def «第十四条第四項第十号ニ» (w : «第十四条の事実») (t : Ref «第十三条の取引») : Prop :=
  (w.«第十四条_次に掲げる勘定に計上される» t = true ∧ w.«第十四条_計上される勘定» t = .«リース投資資産勘定») ∨
  ((w.«第十四条_次に掲げる勘定に計上される» t = true ∧ w.«第十四条_計上される勘定» t = .«リース物件の付随費用») ∧
    «第十八号イ_中途解約不能» w.«to第十条の事実» (w.«第十四条_付随費用に係るリース契約» t) ∧
    w.«第十四条_付随費用の額がリース投資資産勘定に計上されない» t = true)

instance (w : «第十四条の事実») (t : Ref «第十三条の取引») :
    Decidable («第十四条第四項第十号ニ» w t) := by
  unfold «第十四条第四項第十号ニ»; infer_instance

/-- 第四項第十号: その他資産勘定のうち次に掲げる勘定（イ先物取引差入証拠金勘定、ロ先物取引差金勘定、ハ金融商品等
差入担保金勘定、ニ）。 -/
@[provision "14/4/10", term "その他資産勘定のうち次に掲げる勘定" en "the following accounts within the other assets account"]
def «第十四条第四項第十号» (w : «第十四条の事実») (t : Ref «第十三条の取引») : Prop :=
  (w.«第十四条_次に掲げる勘定に計上される» t = true ∧ w.«第十四条_計上される勘定» t = .«先物取引差入証拠金勘定») ∨ (w.«第十四条_次に掲げる勘定に計上される» t = true ∧ w.«第十四条_計上される勘定» t = .«先物取引差金勘定») ∨
  (w.«第十四条_次に掲げる勘定に計上される» t = true ∧ w.«第十四条_計上される勘定» t = .«金融商品等差入担保金勘定») ∨ «第十四条第四項第十号ニ» w t

instance (w : «第十四条の事実») (t : Ref «第十三条の取引») :
    Decidable («第十四条第四項第十号» w t) := by
  unfold «第十四条第四項第十号»; infer_instance

/-- 第四項: 次に掲げる勘定（第一号〜第十号）のいずれか。 -/
@[provision "14/4", term "次に掲げる勘定" context "貸借対照表の次に掲げる勘定" en "the following accounts"]
def «第十四条第四項各号の勘定» (w : «第十四条の事実») (t : Ref «第十三条の取引») : Prop :=
  (w.«第十四条_次に掲げる勘定に計上される» t = true ∧ w.«第十四条_計上される勘定» t = .«預け金勘定») ∨ (w.«第十四条_次に掲げる勘定に計上される» t = true ∧ w.«第十四条_計上される勘定» t = .«債券貸借取引支払保証金勘定») ∨
  (w.«第十四条_次に掲げる勘定に計上される» t = true ∧ w.«第十四条_計上される勘定» t = .«買入手形勘定») ∨ (w.«第十四条_次に掲げる勘定に計上される» t = true ∧ w.«第十四条_計上される勘定» t = .«買入金銭債権勘定») ∨
  «第十四条第四項第五号» w t ∨ «第十四条第四項第六号» w t ∨
  (w.«第十四条_次に掲げる勘定に計上される» t = true ∧ w.«第十四条_計上される勘定» t = .«金銭の信託勘定») ∨ «第十四条第四項第八号» w t ∨
  (w.«第十四条_次に掲げる勘定に計上される» t = true ∧ w.«第十四条_計上される勘定» t = .«外国為替勘定») ∨ «第十四条第四項第十号» w t

instance (w : «第十四条の事実») (t : Ref «第十三条の取引») :
    Decidable («第十四条第四項各号の勘定» w t) := by
  unfold «第十四条第四項各号の勘定»; infer_instance

/-- 第四項: 令第四条第六項第四号に規定する内閣府令で定めるものは、貸借対照表の次に掲げる勘定に計上されるもの
（金融庁長官が定めるものを除く。）及び金融庁長官が別に定めるものとする。第五項によりその適用しないものを除く。 -/
@[provision "14/4", term "令第四条第六項第四号に規定する内閣府令で定めるものは、貸借対照表の次に掲げる勘定に計上されるもの（金融庁長官が定めるものを除く。）及び金融庁長官が別に定めるものとする"
    en "the items specified by Cabinet Office Ordinance under Article 4(6)(iv) of the Order are those recorded in the following accounts of the balance sheet (excluding those specified by the Commissioner of the Financial Services Agency) and those separately specified by the Commissioner of the Financial Services Agency", defines «銀行法施行令».«前三号に類するものとして内閣府令で定めるもの»]
def «第十四条第四項_類するもの» (w : «第十四条の事実») («信用の供与等» : Ref «第十三条の取引») : Prop :=
  ¬ «第十四条第五項_適用しない» w «信用の供与等» ∧
  ((«第十四条_貸借対照表である» w (w.«第十四条_計上される貸借対照表» «信用の供与等») ∧
      «第十四条第四項各号の勘定» w «信用の供与等» ∧
      ¬ «第十四条_除かれるものとして金融庁長官が定めるもの» w «信用の供与等») ∨
    «第十四条第四項_金融庁長官が別に定めるもの» w «信用の供与等»)

instance (w : «第十四条の事実») (t : Ref «第十三条の取引») :
    Decidable («第十四条第四項_類するもの» w t) := by
  unfold «第十四条第四項_類するもの»; infer_instance

/-! ## 第六項 間接的信用供与等 -/

/-- 第六項: 金融庁長官が定める取引を通じた信用の供与等（告示への委任）。 -/
@[provision "14/6", term "金融庁長官が定める取引を通じた信用の供与等"
    en "credit extension through transactions specified by the Commissioner of the Financial Services Agency"
    status "delegated"]
def «第十四条第六項_金融庁長官が定める取引を通じた信用の供与等» (w : «第十四条の事実»)
    («間接的信用供与等» : Ref «第十三条の取引») : Prop :=
  w.«第十四条第六項_金融庁長官が定める取引を通じたものである» «間接的信用供与等» = true

instance (w : «第十四条の事実») (t : Ref «第十三条の取引») :
    Decidable («第十四条第六項_金融庁長官が定める取引を通じた信用の供与等» w t) := by
  unfold «第十四条第六項_金融庁長官が定める取引を通じた信用の供与等»; infer_instance

/-- 第六項ただし書: 当該方法により信用の供与等の額を計上し、若しくは算出することが不適当である場合として金融庁
長官が定める場合（告示への委任）。 -/
@[provision "14/6", term "当該方法により信用の供与等の額を計上し、若しくは算出することが不適当である場合として金融庁長官が定める場合"
    en "cases specified by the Commissioner of the Financial Services Agency as cases where recording or calculating the amount of credit extension by that method is inappropriate" status "delegated"]
def «第十四条第六項_不適当である場合として金融庁長官が定める場合» (w : «第十四条の事実»)
    («間接的信用供与等» : Ref «第十三条の取引») : Prop :=
  w.«第十四条第六項_不適当である場合として金融庁長官が定める場合に該当する» «間接的信用供与等» = true

instance (w : «第十四条の事実») (t : Ref «第十三条の取引») :
    Decidable («第十四条第六項_不適当である場合として金融庁長官が定める場合» w t) := by
  unfold «第十四条第六項_不適当である場合として金融庁長官が定める場合»; infer_instance

/-- 第六項ただし書: 当該方法により計上され、又は算出される個別資産等ごとの信用の供与等の額が法第十三条第一項本文に
規定する自己資本の額（当該銀行のもの）の一万分の二十五に相当する額を下回る（分母を払つて自然数で比べる。）。 -/
@[provision "14/6", term "当該方法により計上され、又は算出される個別資産等ごとの信用の供与等の額が法第十三条第一項本文に規定する自己資本の額の一万分の二十五に相当する額を下回る"
    en "the amount of credit extension for each individual asset, etc. recorded or calculated by that method falls below the amount equivalent to 25/10,000 of the amount of equity capital prescribed in the main clause of Article 13(1) of the Act"]
def «第十四条第六項_一万分の二十五に相当する額を下回る» (w : «第十四条の事実») («銀行» : Ref «民法».«人»)
    (a : Ref «第十四条第六項の個別資産等») : Prop :=
  w.«第十四条第六項_金融庁長官が定める方法により計上され又は算出される額» a * 10000 <
    «第十三条の自己資本の額» w.«to第十三条の事実» «銀行» * 25

instance (w : «第十四条の事実») (b : Ref «民法».«人») (a : Ref «第十四条第六項の個別資産等») :
    Decidable («第十四条第六項_一万分の二十五に相当する額を下回る» w b a) := by
  unfold «第十四条第六項_一万分の二十五に相当する額を下回る»; infer_instance

/-- 第六項ただし書: 個別資産等ごとの信用の供与等の額が自己資本の額の一万分の二十五に相当する額を下回る場合又は
不適当である場合として金融庁長官が定める場合は、この限りでない。 -/
@[provision "14/6", term "ただし、当該方法により計上され、又は算出される個別資産等ごとの信用の供与等の額が法第十三条第一項本文に規定する自己資本の額の一万分の二十五に相当する額を下回る場合又は当該方法により信用の供与等の額を計上し、若しくは算出することが不適当である場合として金融庁長官が定める場合は、この限りでない"
    en "however, this does not apply where the amount of credit extension for each individual asset, etc. falls below 25/10,000 of the amount of equity capital, or in cases specified by the Commissioner of the Financial Services Agency as inappropriate"]
def «第十四条第六項ただし書» (w : «第十四条の事実») («銀行» : Ref «民法».«人»)
    («間接的信用供与等» : Ref «第十三条の取引») (a : Ref «第十四条第六項の個別資産等») : Prop :=
  «第十四条第六項_一万分の二十五に相当する額を下回る» w «銀行» a ∨
  «第十四条第六項_不適当である場合として金融庁長官が定める場合» w «間接的信用供与等»

instance (w : «第十四条の事実») (b : Ref «民法».«人») (t : Ref «第十三条の取引»)
    (a : Ref «第十四条第六項の個別資産等») : Decidable («第十四条第六項ただし書» w b t a) := by
  unfold «第十四条第六項ただし書»; infer_instance

/-- 第六項: 間接的信用供与等のうち金融庁長官が定める取引を通じた信用の供与等は、個別資産等に係る債務を負担する
者その他実質的に当該間接的信用供与等を受けている者に対する信用の供与等とみなす（ただし書の場合を除く。）。 -/
@[provision "14/6", term "金融庁長官が定める取引を通じた信用の供与等については、当該原資産を構成する個別の資産及び取引（以下この項において「個別資産等」という。）に係る債務を負担する者その他実質的に当該間接的信用供与等を受けている者に対する信用の供与等とみなし"
    en "credit extension through transactions specified by the Commissioner of the Financial Services Agency is deemed to be credit extension to the persons bearing obligations relating to the individual assets, etc. and other persons who substantively receive the said indirect credit extension"]
def «第十四条第六項_個別資産等に係る者に対する信用の供与等とみなす» (w : «第十四条の事実») («銀行» : Ref «民法».«人»)
    («間接的信用供与等» : Ref «第十三条の取引») (a : Ref «第十四条第六項の個別資産等») : Prop :=
  «第十四条第六項_金融庁長官が定める取引を通じた信用の供与等» w «間接的信用供与等» ∧
  a ∈ w.«第十四条第六項_原資産を構成する個別資産等» «間接的信用供与等» ∧
  ¬ «第十四条第六項ただし書» w «銀行» «間接的信用供与等» a

instance (w : «第十四条の事実») (b : Ref «民法».«人») (t : Ref «第十三条の取引»)
    (a : Ref «第十四条第六項の個別資産等») :
    Decidable («第十四条第六項_個別資産等に係る者に対する信用の供与等とみなす» w b t a) := by
  unfold «第十四条第六項_個別資産等に係る者に対する信用の供与等とみなす»; infer_instance

/-- 第六項: その者（実質的に当該間接的信用供与等を受けている者）に対する信用の供与等とみなされる額（金融庁長官が
定める方法により計上され、又は算出される額の合計）。 -/
@[provision "14/6", term "当該原資産を構成する個別の資産及び取引（以下この項において「個別資産等」という。）に係る債務を負担する者その他実質的に当該間接的信用供与等を受けている者に対する信用の供与等"
    en "credit extension to the persons bearing obligations relating to the individual assets, etc. and other persons who substantively receive the said indirect credit extension"]
def «第十四条第六項_実質的に受けている者に対する信用の供与等の額» (w : «第十四条の事実») («銀行» : Ref «民法».«人»)
    («間接的信用供与等» : Ref «第十三条の取引») («実質的に受けている者» : Ref «民法».«人») : Nat :=
  ((w.«第十四条第六項_原資産を構成する個別資産等» «間接的信用供与等»).filter (fun a =>
      decide («第十四条第六項_個別資産等に係る者に対する信用の供与等とみなす» w «銀行» «間接的信用供与等» a) &&
        w.«第十四条第六項_実質的に間接的信用供与等を受けている者» a == «実質的に受けている者»)).map
    (fun a => w.«第十四条第六項_金融庁長官が定める方法により計上され又は算出される額» a) |>.sum

/-- 第六項: 一又は複数の資産（原資産）を裏付けとして間接的に行う信用の供与等（間接的信用供与等）のうち、金融庁長官が
定める取引を通じた信用の供与等については、当該みなしにより、金融庁長官が定める方法により信用の供与等の額を計上し、
又は算出するものとする（期限の定めのない継続的な義務）。銀行が行つた間接的信用供与等についてみなされる個別資産等が
ある場合に、当該銀行が負い、特定の者に対して負うものではない。 -/
@[provision "14/6", term "一又は複数の資産（以下この項において「原資産」という。）を裏付けとして間接的に行う信用の供与等（以下この項において「間接的信用供与等」という。）のうち、金融庁長官が定める取引を通じた信用の供与等については、当該原資産を構成する個別の資産及び取引（以下この項において「個別資産等」という。）に係る債務を負担する者その他実質的に当該間接的信用供与等を受けている者に対する信用の供与等とみなして、金融庁長官が定める方法により信用の供与等の額を計上し、又は算出するものとする"
    en "for credit extension made indirectly backed by one or more assets (underlying assets) (indirect credit extension) through transactions specified by the Commissioner of the Financial Services Agency, the amount of credit extension is to be recorded or calculated by the method specified by the Commissioner, deeming it credit extension to the persons who substantively receive it"]
def «第十四条第六項_計上し又は算出する義務» (w : «第十四条の事実») («銀行» : Ref «民法».«人»)
    («間接的信用供与等» : Ref «第十三条の取引») : Option (Duty «民法».«人» «国家行政組織法».«行政機関») :=
  if «銀行法».«銀行» w.«to銀行の事実» «銀行» ∧
      «間接的信用供与等» ∈ w.«行つた信用の供与等» «銀行» ∧
      (∃ a ∈ w.«第十四条第六項_原資産を構成する個別資産等» «間接的信用供与等»,
        «第十四条第六項_個別資産等に係る者に対する信用の供与等とみなす» w «銀行» «間接的信用供与等» a) then
    some { obligor := .person «銀行», owedTo := .none, deadline := .continuing }
  else none

/-- 第六項: 義務が生じていれば、金融庁長官が定める方法により信用の供与等の額を計上し、又は算出している。 -/
@[provision "14/6"]
def «第十四条第六項_義務を満たす» (w : «第十四条の事実») («銀行» : Ref «民法».«人»)
    («間接的信用供与等» : Ref «第十三条の取引») : Prop :=
  ∀ _d ∈ («第十四条第六項_計上し又は算出する義務» w «銀行» «間接的信用供与等»).toList,
    w.«第十四条第六項_金融庁長官が定める方法により計上し又は算出している» «間接的信用供与等» = true

instance (w : «第十四条の事実») (b : Ref «民法».«人») (t : Ref «第十三条の取引») :
    Decidable («第十四条第六項_義務を満たす» w b t) := by
  unfold «第十四条第六項_義務を満たす»; infer_instance

end «銀行法施行規則»
