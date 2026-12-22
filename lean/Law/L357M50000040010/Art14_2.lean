import Horei
import Law.L356AC0000000059.Art13
import Law.L356AC0000000059.Art14_2
import Law.L357M50000040010.Art14

/-! # 銀行法施行規則 第十四条の二（法第十三条第一項の規定の適用に関し必要な事項）

第一項（同一人に対する信用の供与等の額＝単体信用供与等総額の計算と、第一号〜第六号の控除額）、第二項（自己資本比率
の算出に信用リスク削減手法を適用する場合の計算と、保全される額の担保等提供者に対する信用の供与等へのみなし）、
第三項（法第十三条第一項本文の自己資本の額）を符号化する。

* 名を法第十四条の二の定義と区別するため「施行規則第十四条の二」を冠する。
* 第一項各号の控除額は信用の供与等ごとに、その種類（前条第一項の貸出金、第二項の債務の保証、第三項の出資、第四項各号の
  勘定・別に定めるもの）に応じて計算する。「…の額のうち当該担保の額（保険金額）」は、当該信用の供与等の額を上限とする
  （`min`）。第一号ホの「船積書類到着後六月以内」は到着の日から六月（民法の期間計算、`withinPeriod`）とする。控除後の
  額は自然数の差（負にならない。）とする。
* 「金融庁長官が別に定めるところにより計上され、又は算出される」か、「銀行その他の金融庁長官が定める者」か、第六号・
  第二項の「金融庁長官が定める」額・手段は告示への委任（`status "delegated"`）の入力とする。
* 第三項の自己資本の額は、法第十四条の二第一号に掲げる基準（内閣総理大臣が定める告示。同条では入力）に従い算出される
  自己資本の額（入力）に金融庁長官が定める調整（告示への委任。符号付きの額）を加えた額とする。
* 本条は法第十三条第六項の委任（`«銀行法».«第十三条の自己資本の額»`、`«銀行法».«第十三条の信用の供与等の額»`）に答える
  （`defines` / `defines part`）。

関係による符号化（`Horei.Relation`）:
* 銀行と同一人は人（`Ref «民法».«人»`）であり、規定はこれらを `«銀行»`・`«同一人»` として受け取る（参照符号化は法第十三条の
  事情の記録 `«第十三条の判定の事情»` から取り出していた。）。銀行が行つた一の信用の供与等は法第十三条の取引
  （`Ref «第十三条の取引»`）であり、銀行の `«行つた信用の供与等»` が挙げる。状況 `«第十四条の二の事実»` は前条の
  `«第十四条の事実»`（法第十三条の事実を含む。）を拡張し、計上される貸借対照表、計上され又は算出される額、担保・保険・
  保証の額などを取引の事実とする（参照符号化の信用の供与等の記録とその部分記録、相手方の番号に代わる。）。
* 信用の供与等が当該同一人に係るかは、法第十三条第五項により規定を適用する相手方（`«第十三条の規定を適用する相手方»`）が
  当該同一人（政令で定める特殊の関係のある者を含む。`«第十三条の同一人に含まれる»`）であることで判断する（参照符号化は
  相手方の番号によつていた。）。「銀行その他の金融庁長官が定める者」であるかは、取引の名義人（人）の事実とする。
* 「前条各項の規定により計上され」るかは前条第一項〜第四項（第五項の除外を含む。）のいずれかに当たるか、前条第六項の間接的信用
  供与等は同項の `«第十四条第六項_個別資産等に係る者に対する信用の供与等とみなす»` による。銀行が行つた間接的信用供与等の
  個別資産等のうち、実質的に受けている者が当該同一人であるものの額を合計する。
* 第二項の信用リスク削減手法は実体（`«施行規則第十四条の二の信用リスク削減手法»`）であり、取引ごとにその取引に適用する
  ものを挙げる。保全される額、債務を負担する者等（人）、発行者（人。発行者があるかを先に問う。）、告示への該当はその
  手法の事実である。担保等提供者は発行者があれば発行者、なければ債務を負担する者等とする。
* 第六号の額、第二項の場合（自己資本比率の算出において信用リスク削減手法を適用するか）、第三項の額は銀行（第六号は
  銀行と同一人の組）の事実とする。
-/

-- lint: allow reference 14_2/2 「法第十四条の二第一号に掲げる基準に係る算式により得られる比率」は自己資本比率の語を定めるだけであり、同号の基準の算式は告示にあり法第十四条の二の符号化に定義がない。本項は自己資本比率を算出する場合かを入力で受け取る。
-- lint: allow reference 14_2/1/6 「前各号に掲げる額に準ずるものとして金融庁長官が定める額」は前各号の額に準ずる額の決定を告示に委ねるもので、前各号の額の計算を用いない（委任された額を入力とする）。
-- lint: allow reference 14_2/3 法第十四条の二第一号の基準は告示に委ねられ、同条の符号化には基準に従い算出される自己資本の額の定義がない。その額を入力とする。

open Horei «銀行法»

namespace «銀行法施行規則»

instrument "357M50000040010" "357M50000040010_20260930_508M60000002086" "府省令" "銀行法施行規則"

/-! ## 事実 -/

/-- 第二項: 一の信用の供与等に適用する一の信用リスク削減手法（担保、保険、債務の保証その他の債権を保全するために提供
された手段）。 -/
@[provision "14_2/2", term "担保、保険、債務の保証その他の銀行の同一人に対する信用の供与等に係る債権を保全するために提供された手段" en "collateral, insurance, guarantees and other means provided to secure claims relating to a bank's credit extension to the same person", entity]
structure «施行規則第十四条の二の信用リスク削減手法» where
  deriving Repr, DecidableEq

/-- 第一項・第二項: 銀行の同一人に対する単体信用供与等総額の計算に必要な事実（前条の事実を拡張する。各事実はその取引の
種類に当たる場合に限つて問う。）。 -/
@[provision "14_2", situation]
structure «第十四条の二の事実» extends «第十四条の事実» where
  /-- その信用の供与等が計上される貸借対照表（前条）。 -/
  «施行規則第十四条の二_計上される貸借対照表» : Ref «第十三条の取引» → Ref «第十四条の貸借対照表»
  /-- 金融庁長官が別に定めるところにより計上され、又は算出される信用の供与等であるか（告示への委任）。 -/
  «施行規則第十四条の二_金融庁長官が別に定めるところにより計上され又は算出される» : Ref «第十三条の取引» → Bool
  /-- 前条各項の規定により、又は金融庁長官が別に定めるところにより計上され、又は算出される信用の供与等の額（円）。 -/
  «施行規則第十四条の二_計上され又は算出される信用の供与等の額» : Ref «第十三条の取引» → Nat
  /-- その者が銀行その他の金融庁長官が定める者であるか（告示への委任）。 -/
  «施行規則第十四条の二_銀行その他の金融庁長官が定める者である» : Ref «民法».«人» → Bool
  /-- 当該信用の供与等に係る債権債務の決済が同日に行われるものであるか。 -/
  «施行規則第十四条の二_債権債務の決済が同日に行われる» : Ref «第十三条の取引» → Bool
  /-- 第一号イ・第五号イ: 当該銀行に対する預金等に係る債権を担保とする当該担保の額（円）。 -/
  «施行規則第十四条の二_預金等に係る債権を担保とする担保の額» : Ref «第十三条の取引» → Nat
  /-- 第一号ロ・第五号ロ: 国債又は地方債を担保とする当該担保の額（円）。 -/
  «施行規則第十四条の二_国債又は地方債を担保とする担保の額» : Ref «第十三条の取引» → Nat
  /-- 第一号ハ: 貸借対照表の貸倒引当金勘定に計上されるものの額のうち当該貸出金に対して計上される額（円）。 -/
  «施行規則第十四条の二_貸出金に対して計上される貸倒引当金の額» : Ref «第十三条の取引» → Nat
  /-- 第一号ニ前段: 貿易保険法第四十四条第二項第二号の損失（仲介貿易者が仲介貿易契約に基づいて貨物を販売し、又は賃貸
  した場合に同号イからホまでの事由によつて代金又は賃貸料を回収できないことにより受ける損失を除く。）に係る普通貿易保険
  及び同法第五十一条第二項に規定する貿易代金貸付保険の保険金請求権を担保とする当該担保の額（円）。 -/
  «施行規則第十四条の二_貿易保険の保険金請求権を担保とする担保の額» : Ref «第十三条の取引» → Nat
  /-- 第一号ニ後段: 当該貸出金に付された貿易保険法第七十一条第二項に規定する海外事業資金貸付保険の保険金額（円。付されて
  いなければ零）。 -/
  «施行規則第十四条の二_貸出金に付された海外事業資金貸付保険の保険金額» : Ref «第十三条の取引» → Nat
  /-- 第一号ホ: 貨物の輸入者に対する当該貨物の代金（当該貨物に係る運賃又は保険料を含む。）の決済に係る本邦通貨による
  貸付金であるか。 -/
  «施行規則第十四条の二_輸入代金の決済に係る本邦通貨による貸付金である» : Ref «第十三条の取引» → Bool
  /-- 第一号ホ: 当該貨物に係る船積書類が到着した日（貸付金である場合に限つて問う。）。 -/
  «施行規則第十四条の二_船積書類到着の日» : Ref «第十三条の取引» → Date
  /-- 第一号ホ: 当該貸付金の返済期限（貸付金である場合に限つて問う。）。 -/
  «施行規則第十四条の二_返済期限» : Ref «第十三条の取引» → Date
  /-- 第一号ヘ: 信用保証協会が債務の保証をした貸出金であるか。 -/
  «施行規則第十四条の二_信用保証協会が債務の保証をした貸出金である» : Ref «第十三条の取引» → Bool
  /-- 第一号ヘ: 株式会社日本政策金融公庫により当該保証に付されている保険の保険金額（円。保険が付されていなければ零。
  信用保証協会の保証がある場合に限つて問う。）。 -/
  «施行規則第十四条の二_日本政策金融公庫の保険の保険金額» : Ref «第十三条の取引» → Nat
  /-- 第二号イ: 法律の定めるところにより、予算について国会の議決を経、又は承認を受けなければならない法人の業務の代理に
  付随してされる債務の保証であるか。 -/
  «施行規則第十四条の二_法人の業務の代理に付随してされる債務の保証である» : Ref «第十三条の取引» → Bool
  /-- 第二号ロ: 銀行その他の金融機関が支払人となつている手形の引受け又は裏書きであるか。 -/
  «施行規則第十四条の二_金融機関が支払人となつている手形の引受け又は裏書きである» : Ref «第十三条の取引» → Bool
  /-- 第二号ハ: 国税又は地方税の徴収猶予又は延納の担保等についてする保証であるか。 -/
  «施行規則第十四条の二_国税又は地方税の徴収猶予又は延納の担保等についてする保証である» : Ref «第十三条の取引» → Bool
  /-- 第二号ニ: 輸入取引に伴つてされる保証又は手形の引受けであるか。 -/
  «施行規則第十四条の二_輸入取引に伴つてされる保証又は手形の引受けである» : Ref «第十三条の取引» → Bool
  /-- 第二号ホ: 当該保証に付されている貿易保険法第七十一条第二項に規定する海外事業資金貸付保険の保険金額（円。付されて
  いなければ零）。 -/
  «施行規則第十四条の二_保証に付された海外事業資金貸付保険の保険金額» : Ref «第十三条の取引» → Nat
  /-- 第三号: 貸借対照表計上額（円）。 -/
  «施行規則第十四条の二_貸借対照表計上額» : Ref «第十三条の取引» → Nat
  /-- 第三号: 帳簿価額（円）。 -/
  «施行規則第十四条の二_帳簿価額» : Ref «第十三条の取引» → Nat
  /-- 第四号: 当該社債に係る信用保証協会の債務の保証相当額（円。保証がなければ零）。 -/
  «施行規則第十四条の二_社債に係る信用保証協会の債務の保証相当額» : Ref «第十三条の取引» → Nat
  /-- 第四号: 株式会社日本政策金融公庫により当該保証に保険の付されているものの額のうち当該保険金相当額（円。付されて
  いなければ零）。 -/
  «施行規則第十四条の二_社債の保証に付された日本政策金融公庫の保険金相当額» : Ref «第十三条の取引» → Nat
  /-- 第二項: 当該信用の供与等に係る債権を保全するために提供された信用リスク削減手法（すべてを挙げる。）。 -/
  «施行規則第十四条の二_適用する信用リスク削減手法» :
    Ref «第十三条の取引» → List (Ref «施行規則第十四条の二の信用リスク削減手法»)
  /-- 第二項: 当該手段が、債権を保全するために提供された手段として金融庁長官が定める手段であるか（告示への委任）。 -/
  «施行規則第十四条の二_金融庁長官が定める手段に該当する» : Ref «施行規則第十四条の二の信用リスク削減手法» → Bool
  /-- 第二項: 当該信用リスク削減手法により保全される額（円）。 -/
  «施行規則第十四条の二_信用リスク削減手法により保全される額» : Ref «施行規則第十四条の二の信用リスク削減手法» → Nat
  /-- 第二項: 当該信用リスク削減手法により債務を負担する者等。 -/
  «施行規則第十四条の二_信用リスク削減手法により債務を負担する者等» :
    Ref «施行規則第十四条の二の信用リスク削減手法» → Ref «民法».«人»
  /-- 第二項: 当該信用リスク削減手法に係る発行者があるか。 -/
  «施行規則第十四条の二_信用リスク削減手法に係る発行者がある» : Ref «施行規則第十四条の二の信用リスク削減手法» → Bool
  /-- 第二項: 当該信用リスク削減手法に係る発行者（発行者がある場合に限つて問う。）。 -/
  «施行規則第十四条の二_信用リスク削減手法に係る発行者» :
    Ref «施行規則第十四条の二の信用リスク削減手法» → Ref «民法».«人»
  /-- 第二項ただし書: 信用の供与等とみなして合計して計算することを要しないものとして金融庁長官が定めるものに該当するか
  （告示への委任）。 -/
  «施行規則第十四条の二_合計を要しないものとして金融庁長官が定めるものに該当する» :
    Ref «施行規則第十四条の二の信用リスク削減手法» → Bool
  /-- 第一項第六号: 当該銀行の当該同一人に係る前各号に掲げる額に準ずるものとして金融庁長官が定める額（円。告示への
  委任）。 -/
  «施行規則第十四条の二_前各号に準ずるものとして金融庁長官が定める額» :
    («銀行» : Ref «民法».«人») → («同一人» : Ref «民法».«人») → Nat
  /-- 第二項: その銀行が、自己資本比率（法第十四条の二第一号に掲げる基準に係る算式により得られる比率）を算出する場合に
  おいて、信用リスク削減手法を適用するか。 -/
  «施行規則第十四条の二_自己資本比率の算出において信用リスク削減手法を適用する» : Ref «民法».«人» → Bool
attribute [provision "14_2/1", term "前条各項の規定により" "計上され" en "recorded under the provisions of the preceding Article"] «銀行法施行規則».«第十四条の二の事実».«施行規則第十四条の二_計上される貸借対照表»
attribute [provision "14_2/1", term "金融庁長官が別に定めるところにより計上され、又は算出される信用の供与等" en "credit extension recorded or calculated as separately specified by the Commissioner of the FSA"] «銀行法施行規則».«第十四条の二の事実».«施行規則第十四条の二_金融庁長官が別に定めるところにより計上され又は算出される»
attribute [provision "14_2/2", term "計上され、又は算出される信用の供与等の額" en "amount of credit extension recorded or calculated"] «銀行法施行規則».«第十四条の二の事実».«施行規則第十四条の二_計上され又は算出される信用の供与等の額»
attribute [provision "14_2/1", term "銀行その他の金融庁長官が定める者" en "banks and other persons specified by the Commissioner of the FSA"] «銀行法施行規則».«第十四条の二の事実».«施行規則第十四条の二_銀行その他の金融庁長官が定める者である»
attribute [provision "14_2/1", term "債権債務の決済が同日に行われる" en "involves claims and obligations settled on the same day"] «銀行法施行規則».«第十四条の二の事実».«施行規則第十四条の二_債権債務の決済が同日に行われる»
attribute [provision "14_2/1/1/1", term "当該銀行に対する預金等に係る債権を担保とする" en "secured by claims on deposits, etc. with the bank"] «銀行法施行規則».«第十四条の二の事実».«施行規則第十四条の二_預金等に係る債権を担保とする担保の額»
attribute [provision "14_2/1/1/2", term "国債又は地方債を担保とする" en "secured by national or local government bonds"] «銀行法施行規則».«第十四条の二の事実».«施行規則第十四条の二_国債又は地方債を担保とする担保の額»
attribute [provision "14_2/1/1/3", term "貸借対照表の貸倒引当金勘定に計上されるものの額のうち当該貸出金に対して計上される額" en "amount of the loan-loss allowance recorded for the loan"] «銀行法施行規則».«第十四条の二の事実».«施行規則第十四条の二_貸出金に対して計上される貸倒引当金の額»
attribute [provision "14_2/1/1/4", term "貿易保険法（昭和二十五年法律第六十七号）第四十四条第二項第二号の損失（同法第二条第四項に規定する仲介貿易者が同条第三項に規定する仲介貿易契約に基づいて貨物を販売し、又は賃貸した場合に同法第四十四条第二項第二号イからホまでのいずれかに該当する事由によつて当該貨物の代金又は賃貸料を回収することができないことにより受ける損失を除く。）に係る同項に規定する普通貿易保険及び本邦法人若しくは本邦人又は外国法人若しくは外国人が行う同法第二条第五項に規定する外国政府等、外国法人又は外国人に対する同条第十三項第一号又は第三号に掲げるものの支払に充てられる資金に充てられる貸付金に係る債権の取得を行った者が同法第五十一条第二項各号のいずれかに該当する事由によつて当該債権の同項に規定する貸付金等を回収することができないことにより受ける損失に係る同項に規定する貿易代金貸付保険の保険金請求権を担保とする" en "secured by insurance claims under ordinary trade insurance and trade finance loan insurance under the Trade Insurance Act"] «銀行法施行規則».«第十四条の二の事実».«施行規則第十四条の二_貿易保険の保険金請求権を担保とする担保の額»
attribute [provision "14_2/1/1/4", term "海外事業資金貸付保険の付された貸出金の額のうち当該保険金額" en "insured amount of overseas business fund loan insurance attached to the loan"] «銀行法施行規則».«第十四条の二の事実».«施行規則第十四条の二_貸出金に付された海外事業資金貸付保険の保険金額»
attribute [provision "14_2/1/1/5", term "貨物の輸入者に対する当該貨物の代金（当該貨物に係る運賃又は保険料を含む。）の決済に係る本邦通貨による貸付金" en "yen loan for settling, with the importer of goods, the price of the goods (including freight or insurance premiums)"] «銀行法施行規則».«第十四条の二の事実».«施行規則第十四条の二_輸入代金の決済に係る本邦通貨による貸付金である»
attribute [provision "14_2/1/1/5", term "当該貨物に係る船積書類到着" en "arrival of the shipping documents for the goods"] «銀行法施行規則».«第十四条の二の事実».«施行規則第十四条の二_船積書類到着の日»
attribute [provision "14_2/1/1/5", term "返済期限" en "repayment due date"] «銀行法施行規則».«第十四条の二の事実».«施行規則第十四条の二_返済期限»
attribute [provision "14_2/1/1/6", term "信用保証協会が債務の保証をした貸出金" en "loan guaranteed by a credit guarantee corporation"] «銀行法施行規則».«第十四条の二の事実».«施行規則第十四条の二_信用保証協会が債務の保証をした貸出金である»
attribute [provision "14_2/1/1/6", term "当該保険金額" en "the insured amount"] «銀行法施行規則».«第十四条の二の事実».«施行規則第十四条の二_日本政策金融公庫の保険の保険金額»
attribute [provision "14_2/1/2/1", term "法律の定めるところにより、予算について国会の議決を経、又は承認を受けなければならない法人の業務の代理に付随してされる債務の保証" en "guarantee given incidentally to acting for a corporation whose budget must by law be voted on or approved by the Diet"] «銀行法施行規則».«第十四条の二の事実».«施行規則第十四条の二_法人の業務の代理に付随してされる債務の保証である»
attribute [provision "14_2/1/2/2", term "銀行その他の金融機関が支払人となつている手形の引受け又は裏書き" en "acceptance or endorsement of bills on which a bank or other financial institution is the payer"] «銀行法施行規則».«第十四条の二の事実».«施行規則第十四条の二_金融機関が支払人となつている手形の引受け又は裏書きである»
attribute [provision "14_2/1/2/3", term "国税又は地方税の徴収猶予又は延納の担保等についてする保証" en "guarantee given as security, etc. for deferral of collection or deferred payment of national or local taxes"] «銀行法施行規則».«第十四条の二の事実».«施行規則第十四条の二_国税又は地方税の徴収猶予又は延納の担保等についてする保証である»
attribute [provision "14_2/1/2/4", term "輸入取引に伴つてされる保証又は手形の引受け" en "guarantee or acceptance of bills given in connection with import transactions"] «銀行法施行規則».«第十四条の二の事実».«施行規則第十四条の二_輸入取引に伴つてされる保証又は手形の引受けである»
attribute [provision "14_2/1/2/5", term "海外事業資金貸付保険の付されている保証の額のうち当該保険金額" en "insured amount of overseas business fund loan insurance attached to the guarantee"] «銀行法施行規則».«第十四条の二の事実».«施行規則第十四条の二_保証に付された海外事業資金貸付保険の保険金額»
attribute [provision "14_2/1/3", term "貸借対照表計上額" en "amount recorded on the balance sheet"] «銀行法施行規則».«第十四条の二の事実».«施行規則第十四条の二_貸借対照表計上額»
attribute [provision "14_2/1/3", term "帳簿価額" en "book value"] «銀行法施行規則».«第十四条の二の事実».«施行規則第十四条の二_帳簿価額»
attribute [provision "14_2/1/4", term "信用保証協会の債務の保証相当額" en "amount equivalent to the credit guarantee corporation's guarantee of obligations"] «銀行法施行規則».«第十四条の二の事実».«施行規則第十四条の二_社債に係る信用保証協会の債務の保証相当額»
attribute [provision "14_2/1/4", term "株式会社日本政策金融公庫により当該保証に保険の付されているものの額のうち当該保険金相当額" en "amount equivalent to the insurance proceeds where Japan Finance Corporation insures the guarantee"] «銀行法施行規則».«第十四条の二の事実».«施行規則第十四条の二_社債の保証に付された日本政策金融公庫の保険金相当額»
attribute [provision "14_2/2", term "信用の供与等に係る債権を保全するために提供された手段" en "means provided to secure the claims relating to the credit extension"] «銀行法施行規則».«第十四条の二の事実».«施行規則第十四条の二_適用する信用リスク削減手法»
attribute [provision "14_2/2", term "担保、保険、債務の保証その他の銀行の同一人に対する信用の供与等に係る債権を保全するために提供された手段として金融庁長官が定める手段（以下この項において「信用リスク削減手法」という" en "collateral, insurance, guarantees and other means provided to secure claims relating to a bank's credit extension to the same person, as specified by the Commissioner of the FSA (\"credit risk mitigation techniques\")"] «銀行法施行規則».«第十四条の二の事実».«施行規則第十四条の二_金融庁長官が定める手段に該当する»
attribute [provision "14_2/2", term "信用リスク削減手法により保全される額" en "amount secured by the credit risk mitigation technique"] «銀行法施行規則».«第十四条の二の事実».«施行規則第十四条の二_信用リスク削減手法により保全される額»
attribute [provision "14_2/2", term "信用リスク削減手法により債務を負担する者等" en "person bearing the obligation under the credit risk mitigation technique"] «銀行法施行規則».«第十四条の二の事実».«施行規則第十四条の二_信用リスク削減手法により債務を負担する者等»
attribute [provision "14_2/2", term "当該信用リスク削減手法に係る発行者がある" en "there is an issuer relating to the credit risk mitigation technique"] «銀行法施行規則».«第十四条の二の事実».«施行規則第十四条の二_信用リスク削減手法に係る発行者がある»
attribute [provision "14_2/2", term "信用リスク削減手法に係る発行者" en "issuer relating to the credit risk mitigation technique"] «銀行法施行規則».«第十四条の二の事実».«施行規則第十四条の二_信用リスク削減手法に係る発行者»
attribute [provision "14_2/2", term "信用リスク削減手法のうち金融庁長官が定めるもの" en "credit risk mitigation techniques specified by the Commissioner of the FSA"] «銀行法施行規則».«第十四条の二の事実».«施行規則第十四条の二_合計を要しないものとして金融庁長官が定めるものに該当する»
attribute [provision "14_2/1/6", term "前各号に掲げる額に準ずるものとして金融庁長官が定める額" en "amounts specified by the Commissioner of the FSA as equivalent to the preceding items"] «銀行法施行規則».«第十四条の二の事実».«施行規則第十四条の二_前各号に準ずるものとして金融庁長官が定める額»
attribute [provision "14_2/2", term "自己資本比率（法第十四条の二第一号に掲げる基準に係る算式により得られる比率をいう。）を算出する場合において、担保、保険、債務の保証その他の銀行の同一人に対する信用の供与等に係る債権を保全するために提供された手段として金融庁長官が定める手段（以下この項において「信用リスク削減手法」という。）を適用する" en "applies, in calculating its capital adequacy ratio (the ratio obtained by the formula for the standard in Article 14-2(i) of the Act), the means specified by the Commissioner of the FSA (\"credit risk mitigation techniques\")"] «銀行法施行規則».«第十四条の二の事実».«施行規則第十四条の二_自己資本比率の算出において信用リスク削減手法を適用する»

/-! ## 第一項柱書 -/

/-- 第一項: 信用の供与等が当該同一人（法第十三条第一項本文に規定する同一人。政令で定める特殊の関係のある者を含む。）に
係る（同条第五項により規定を適用する相手方が当該同一人に含まれる。）。 -/
@[provision "14_2/1", term "同一人に係る" en "relating to the same person"]
def «施行規則第十四条の二_同一人に係る» (w : «第十四条の二の事実») («同一人» : Ref «民法».«人»)
    (t : Ref «第十三条の取引») : Prop :=
  «第十三条の同一人に含まれる» w.«to第十四条の事実».«to第十三条の事実» «同一人»
    («第十三条の規定を適用する相手方» w.«to第十四条の事実».«to第十三条の事実» t)

instance (w : «第十四条の二の事実») (s : Ref «民法».«人») (t : Ref «第十三条の取引») :
    Decidable («施行規則第十四条の二_同一人に係る» w s t) := by
  unfold «施行規則第十四条の二_同一人に係る»; infer_instance

/-- 第一項: 金融庁長官が別に定めるところにより計上され、又は算出される信用の供与等（告示への委任）。 -/
@[provision "14_2/1", term "金融庁長官が別に定めるところにより計上され、又は算出される信用の供与等" en "credit extension recorded or calculated as separately specified by the Commissioner of the FSA" status "delegated"]
def «施行規則第十四条の二_金融庁長官が別に定めるところによる信用の供与等» (w : «第十四条の二の事実»)
    (t : Ref «第十三条の取引») : Prop :=
  w.«施行規則第十四条の二_金融庁長官が別に定めるところにより計上され又は算出される» t = true

instance (w : «第十四条の二の事実») (t : Ref «第十三条の取引») :
    Decidable («施行規則第十四条の二_金融庁長官が別に定めるところによる信用の供与等» w t) := by
  unfold «施行規則第十四条の二_金融庁長官が別に定めるところによる信用の供与等»; infer_instance

/-- 第一項: 前条各項の規定により、又は金融庁長官が別に定めるところにより計上され、又は算出される信用の供与等である
（前条第一項〜第五項により令第四条第六項各号のいずれかに当たるもの又は金融庁長官が別に定めるところによるもの）。 -/
@[provision "14_2/1", term "前条各項の規定により、又は金融庁長官が別に定めるところにより計上され、又は算出される信用の供与等" en "credit extension recorded or calculated under the provisions of the preceding Article or as separately specified by the Commissioner of the FSA"]
def «施行規則第十四条の二_計上され又は算出される信用の供与等» (w : «第十四条の二の事実»)
    (t : Ref «第十三条の取引») : Prop :=
  («第十四条第一項_貸出金» w.«to第十四条の事実» (w.«施行規則第十四条の二_計上される貸借対照表» t) t ∨
      «第十四条第二項_債務の保証» w.«to第十四条の事実» (w.«施行規則第十四条の二_計上される貸借対照表» t) t ∨
      «第十四条第三項_出資» w.«to第十四条の事実» (w.«施行規則第十四条の二_計上される貸借対照表» t) t ∨
      «第十四条第四項_類するもの» w.«to第十四条の事実» (w.«施行規則第十四条の二_計上される貸借対照表» t) t) ∨
    «施行規則第十四条の二_金融庁長官が別に定めるところによる信用の供与等» w t

instance (w : «第十四条の二の事実») (t : Ref «第十三条の取引») :
    Decidable («施行規則第十四条の二_計上され又は算出される信用の供与等» w t) := by
  unfold «施行規則第十四条の二_計上され又は算出される信用の供与等»; infer_instance

/-- 第一項括弧書: 銀行その他の金融庁長官が定める者（告示への委任）。 -/
@[provision "14_2/1", term "銀行その他の金融庁長官が定める者"
    en "banks and other persons specified by the Commissioner of the FSA" status "delegated"]
def «施行規則第十四条の二_銀行その他の金融庁長官が定める者» (w : «第十四条の二の事実»)
    (p : Ref «民法».«人») : Prop :=
  w.«施行規則第十四条の二_銀行その他の金融庁長官が定める者である» p = true

instance (w : «第十四条の二の事実») (p : Ref «民法».«人») :
    Decidable («施行規則第十四条の二_銀行その他の金融庁長官が定める者» w p) := by
  unfold «施行規則第十四条の二_銀行その他の金融庁長官が定める者»; infer_instance

/-- 第一項括弧書: 銀行その他の金融庁長官が定める者（取引の名義人）に対する債権債務の決済が同日に行われるもの
（除かれる。）。 -/
@[provision "14_2/1", term "銀行その他の金融庁長官が定める者に対する債権債務の決済が同日に行われるもの" en "those whose claims and obligations against banks and other persons specified by the Commissioner of the FSA are settled on the same day"]
def «施行規則第十四条の二_同日に決済が行われるもの» (w : «第十四条の二の事実»)
    (t : Ref «第十三条の取引») : Prop :=
  «施行規則第十四条の二_銀行その他の金融庁長官が定める者» w (w.«取引の名義人» t) ∧
    w.«施行規則第十四条の二_債権債務の決済が同日に行われる» t = true

instance (w : «第十四条の二の事実») (t : Ref «第十三条の取引») :
    Decidable («施行規則第十四条の二_同日に決済が行われるもの» w t) := by
  unfold «施行規則第十四条の二_同日に決済が行われるもの»; infer_instance

/-- 第一項: 当該銀行が行つた信用の供与等のうち、同一人に係り、前条各項の規定により又は金融庁長官が別に定めるところにより
計上され又は算出されるもの（同日に決済が行われるものを除く。同じ取引は一度だけ数える。）。 -/
@[provision "14_2/1", term "同一人に係る前条各項の規定により、又は金融庁長官が別に定めるところにより計上され、又は算出される信用の供与等（銀行その他の金融庁長官が定める者に対する債権債務の決済が同日に行われるものを除く" en "credit extension relating to the same person recorded or calculated under the provisions of the preceding Article or as separately specified by the Commissioner of the FSA (excluding those settled on the same day with banks and other persons specified by the Commissioner)"]
def «施行規則第十四条の二_同一人に係る信用の供与等» (w : «第十四条の二の事実»)
    («銀行» «同一人» : Ref «民法».«人») : List (Ref «第十三条の取引») :=
  (w.«行つた信用の供与等» «銀行»).eraseDups.filter (fun t =>
    decide («施行規則第十四条の二_同一人に係る» w «同一人» t ∧
      «施行規則第十四条の二_計上され又は算出される信用の供与等» w t ∧
      ¬ «施行規則第十四条の二_同日に決済が行われるもの» w t))

/-- 第一項: 同一人に係る前条各項の規定により、又は金融庁長官が別に定めるところにより計上され、又は算出される信用の供与等
（同日に決済が行われるものを除く。）の額の合計額（円）。前条第六項により当該同一人（政令で定める特殊の関係のある者を
含む。）に対する信用の供与等とみなされる間接的信用供与等の個別資産等の額（実質的に受けている者が当該同一人に含まれる
もの）を含む。 -/
@[provision "14_2/1", term "同一人に係る前条各項の規定により、又は金融庁長官が別に定めるところにより計上され、又は算出される信用の供与等（銀行その他の金融庁長官が定める者に対する債権債務の決済が同日に行われるものを除く。）の額の合計額" en "total amount of credit extension relating to the same person recorded or calculated under the provisions of the preceding Article or as separately specified by the Commissioner of the FSA"]
def «施行規則第十四条の二_信用の供与等の額の合計額» (w : «第十四条の二の事実»)
    («銀行» «同一人» : Ref «民法».«人») : Nat :=
  ((«施行規則第十四条の二_同一人に係る信用の供与等» w «銀行» «同一人»).map
    (fun t => w.«施行規則第十四条の二_計上され又は算出される信用の供与等の額» t)).sum +
  ((w.«行つた信用の供与等» «銀行»).eraseDups.map (fun t =>
    (((w.«第十四条第六項_原資産を構成する個別資産等» t).filter (fun a =>
        decide («第十四条第六項_個別資産等に係る者に対する信用の供与等とみなす» w.«to第十四条の事実» «銀行» t a) &&
          decide («第十三条の同一人に含まれる» w.«to第十四条の事実».«to第十三条の事実» «同一人»
            (w.«第十四条第六項_実質的に間接的信用供与等を受けている者» a)))).map
      (fun a => w.«第十四条第六項_金融庁長官が定める方法により計上され又は算出される額» a)).sum)).sum

/-! ## 第一項第一号 貸出金 -/

/-- 第一号: 前条第一項に規定する貸出金である。 -/
@[provision "14_2/1/1", term "前条第一項に規定する貸出金" en "loans prescribed in paragraph (1) of the preceding Article"]
def «施行規則第十四条の二_貸出金である» (w : «第十四条の二の事実») (t : Ref «第十三条の取引») : Prop :=
  «第十四条第一項_貸出金» w.«to第十四条の事実» (w.«施行規則第十四条の二_計上される貸借対照表» t) t

instance (w : «第十四条の二の事実») (t : Ref «第十三条の取引») :
    Decidable («施行規則第十四条の二_貸出金である» w t) := by
  unfold «施行規則第十四条の二_貸出金である»; infer_instance

/-- 第一号イ: 当該銀行に対する預金等に係る債権を担保とする貸出金の額のうち当該担保の額。 -/
@[provision "14_2/1/1/1", term "当該銀行に対する預金等に係る債権を担保とする貸出金の額のうち当該担保の額" en "of the amount of loans secured by claims on deposits, etc. with the bank, the amount of that collateral"]
def «施行規則第十四条の二第一項第一号イの額» (w : «第十四条の二の事実») (t : Ref «第十三条の取引») : Nat :=
  min (w.«施行規則第十四条の二_預金等に係る債権を担保とする担保の額» t)
    (w.«施行規則第十四条の二_計上され又は算出される信用の供与等の額» t)

/-- 第一号ロ: 国債又は地方債を担保とする貸出金の額のうち当該担保の額。 -/
@[provision "14_2/1/1/2", term "国債又は地方債を担保とする貸出金の額のうち当該担保の額" en "of the amount of loans secured by national or local government bonds, the amount of that collateral"]
def «施行規則第十四条の二第一項第一号ロの額» (w : «第十四条の二の事実») (t : Ref «第十三条の取引») : Nat :=
  min (w.«施行規則第十四条の二_国債又は地方債を担保とする担保の額» t)
    (w.«施行規則第十四条の二_計上され又は算出される信用の供与等の額» t)

/-- 第一号ハ: 貸借対照表の貸倒引当金勘定に計上されるものの額のうち当該貸出金に対して計上される額。 -/
@[provision "14_2/1/1/3", term "貸借対照表の貸倒引当金勘定に計上されるものの額のうち当該貸出金に対して計上される額" en "of the amount recorded in the loan-loss allowance account of the balance sheet, the amount recorded for the loan"]
def «施行規則第十四条の二第一項第一号ハの額» (w : «第十四条の二の事実») (t : Ref «第十三条の取引») : Nat :=
  w.«施行規則第十四条の二_貸出金に対して計上される貸倒引当金の額» t

/-- 第一号ニ: 普通貿易保険及び貿易代金貸付保険の保険金請求権を担保とする貸出金の額のうち当該担保の額又は海外事業資金貸付
保険の付された貸出金の額のうち当該保険金額。 -/
@[provision "14_2/1/1/4", term "貿易保険法（昭和二十五年法律第六十七号）第四十四条第二項第二号の損失（同法第二条第四項に規定する仲介貿易者が同条第三項に規定する仲介貿易契約に基づいて貨物を販売し、又は賃貸した場合に同法第四十四条第二項第二号イからホまでのいずれかに該当する事由によつて当該貨物の代金又は賃貸料を回収することができないことにより受ける損失を除く。）に係る同項に規定する普通貿易保険及び本邦法人若しくは本邦人又は外国法人若しくは外国人が行う同法第二条第五項に規定する外国政府等、外国法人又は外国人に対する同条第十三項第一号又は第三号に掲げるものの支払に充てられる資金に充てられる貸付金に係る債権の取得を行った者が同法第五十一条第二項各号のいずれかに該当する事由によつて当該債権の同項に規定する貸付金等を回収することができないことにより受ける損失に係る同項に規定する貿易代金貸付保険の保険金請求権を担保とする貸出金の額のうち当該担保の額又は同法第七十一条第二項に規定する海外事業資金貸付保険の付された貸出金の額のうち当該保険金額" en "of the amount of loans secured by insurance claims under ordinary trade insurance and trade finance loan insurance, the amount of that collateral, or of the amount of loans with overseas business fund loan insurance, the insured amount"]
def «施行規則第十四条の二第一項第一号ニの額» (w : «第十四条の二の事実») (t : Ref «第十三条の取引») : Nat :=
  min (w.«施行規則第十四条の二_貿易保険の保険金請求権を担保とする担保の額» t)
      (w.«施行規則第十四条の二_計上され又は算出される信用の供与等の額» t) +
    min (w.«施行規則第十四条の二_貸出金に付された海外事業資金貸付保険の保険金額» t)
      (w.«施行規則第十四条の二_計上され又は算出される信用の供与等の額» t)

/-- 第一号ホ: 六月以内（船積書類の到着の日から六月。民法の期間計算による。）。 -/
@[provision "14_2/1/1/5", term "六月" en "six months"]
def «施行規則第十四条の二_六月» : Period := .months 6

/-- 第一号ホ: 貨物の輸入者に対する当該貨物の代金（運賃又は保険料を含む。）の決済に係る本邦通貨による貸付金で、当該貨物に
係る船積書類到着後六月以内に返済期限が到来するものである。 -/
@[provision "14_2/1/1/5", term "貨物の輸入者に対する当該貨物の代金（当該貨物に係る運賃又は保険料を含む。）の決済に係る本邦通貨による貸付金（当該貨物に係る船積書類到着後六月以内に返済期限が到来するものに限る" en "yen loans for settling the price of imported goods (limited to those whose repayment falls due within six months after the arrival of the shipping documents)"]
def «施行規則第十四条の二第一項第一号ホの貸付金» (w : «第十四条の二の事実») (t : Ref «第十三条の取引») :
    Prop :=
  w.«施行規則第十四条の二_輸入代金の決済に係る本邦通貨による貸付金である» t = true ∧
    withinPeriod (w.«施行規則第十四条の二_船積書類到着の日» t) «施行規則第十四条の二_六月»
      (w.«施行規則第十四条の二_返済期限» t)

instance (w : «第十四条の二の事実») (t : Ref «第十三条の取引») :
    Decidable («施行規則第十四条の二第一項第一号ホの貸付金» w t) := by
  unfold «施行規則第十四条の二第一項第一号ホの貸付金»; infer_instance

/-- 第一号ホ: 当該貸付金の額。 -/
@[provision "14_2/1/1/5", term "貨物の輸入者に対する当該貨物の代金（当該貨物に係る運賃又は保険料を含む。）の決済に係る本邦通貨による貸付金（当該貨物に係る船積書類到着後六月以内に返済期限が到来するものに限る。）の額" en "amount of yen loans for settling the price of imported goods"]
def «施行規則第十四条の二第一項第一号ホの額» (w : «第十四条の二の事実») (t : Ref «第十三条の取引») : Nat :=
  if «施行規則第十四条の二第一項第一号ホの貸付金» w t then
    w.«施行規則第十四条の二_計上され又は算出される信用の供与等の額» t
  else 0

/-- 第一号ヘ: 信用保証協会が債務の保証をした貸出金であつて株式会社日本政策金融公庫により当該保証に保険の付されているものの
額のうち当該保険金額。 -/
@[provision "14_2/1/1/6", term "信用保証協会が債務の保証をした貸出金であつて株式会社日本政策金融公庫により当該保証に保険の付されているものの額のうち当該保険金額" en "of the amount of loans guaranteed by a credit guarantee corporation whose guarantee is insured by Japan Finance Corporation, the insured amount"]
def «施行規則第十四条の二第一項第一号ヘの額» (w : «第十四条の二の事実») (t : Ref «第十三条の取引») : Nat :=
  if w.«施行規則第十四条の二_信用保証協会が債務の保証をした貸出金である» t = true then
    min (w.«施行規則第十四条の二_日本政策金融公庫の保険の保険金額» t)
      (w.«施行規則第十四条の二_計上され又は算出される信用の供与等の額» t)
  else 0

/-- 第一号: 前条第一項に規定する貸出金に係る次に掲げる額（イ〜ヘ）の合計額。貸出金でなければ零。 -/
@[provision "14_2/1/1", term "前条第一項に規定する貸出金に係る次に掲げる額の合計額" en "total of the following amounts relating to loans prescribed in paragraph (1) of the preceding Article"]
def «施行規則第十四条の二第一項第一号の額» (w : «第十四条の二の事実») (t : Ref «第十三条の取引») : Nat :=
  if «施行規則第十四条の二_貸出金である» w t then
    «施行規則第十四条の二第一項第一号イの額» w t + «施行規則第十四条の二第一項第一号ロの額» w t +
      «施行規則第十四条の二第一項第一号ハの額» w t + «施行規則第十四条の二第一項第一号ニの額» w t +
      «施行規則第十四条の二第一項第一号ホの額» w t + «施行規則第十四条の二第一項第一号ヘの額» w t
  else 0

/-! ## 第一項第二号 債務の保証 -/

/-- 第二号: 前条第二項に規定する債務の保証である。 -/
@[provision "14_2/1/2", term "前条第二項に規定する債務の保証" en "guarantees prescribed in paragraph (2) of the preceding Article"]
def «施行規則第十四条の二_債務の保証である» (w : «第十四条の二の事実») (t : Ref «第十三条の取引») : Prop :=
  «第十四条第二項_債務の保証» w.«to第十四条の事実» (w.«施行規則第十四条の二_計上される貸借対照表» t) t

instance (w : «第十四条の二の事実») (t : Ref «第十三条の取引») :
    Decidable («施行規則第十四条の二_債務の保証である» w t) := by
  unfold «施行規則第十四条の二_債務の保証である»; infer_instance

/-- 第二号イ: 法律の定めるところにより、予算について国会の議決を経、又は承認を受けなければならない法人の業務の代理に付随
してされる債務の保証の額。 -/
@[provision "14_2/1/2/1", term "法律の定めるところにより、予算について国会の議決を経、又は承認を受けなければならない法人の業務の代理に付随してされる債務の保証の額" en "amount of guarantees given incidentally to acting for a corporation whose budget must by law be voted on or approved by the Diet"]
def «施行規則第十四条の二第一項第二号イの額» (w : «第十四条の二の事実») (t : Ref «第十三条の取引») : Nat :=
  if w.«施行規則第十四条の二_法人の業務の代理に付随してされる債務の保証である» t = true then
    w.«施行規則第十四条の二_計上され又は算出される信用の供与等の額» t
  else 0

/-- 第二号ロ: 銀行その他の金融機関が支払人となつている手形の引受け又は裏書きの額。 -/
@[provision "14_2/1/2/2", term "銀行その他の金融機関が支払人となつている手形の引受け又は裏書きの額" en "amount of acceptances or endorsements of bills on which a bank or other financial institution is the payer"]
def «施行規則第十四条の二第一項第二号ロの額» (w : «第十四条の二の事実») (t : Ref «第十三条の取引») : Nat :=
  if w.«施行規則第十四条の二_金融機関が支払人となつている手形の引受け又は裏書きである» t = true then
    w.«施行規則第十四条の二_計上され又は算出される信用の供与等の額» t
  else 0

/-- 第二号ハ: 国税又は地方税の徴収猶予又は延納の担保等についてする保証の額。 -/
@[provision "14_2/1/2/3", term "国税又は地方税の徴収猶予又は延納の担保等についてする保証の額" en "amount of guarantees given as security, etc. for deferral of collection or deferred payment of national or local taxes"]
def «施行規則第十四条の二第一項第二号ハの額» (w : «第十四条の二の事実») (t : Ref «第十三条の取引») : Nat :=
  if w.«施行規則第十四条の二_国税又は地方税の徴収猶予又は延納の担保等についてする保証である» t = true then
    w.«施行規則第十四条の二_計上され又は算出される信用の供与等の額» t
  else 0

/-- 第二号ニ: 輸入取引に伴つてされる保証又は手形の引受けの額。 -/
@[provision "14_2/1/2/4", term "輸入取引に伴つてされる保証又は手形の引受けの額" en "amount of guarantees or acceptances of bills given in connection with import transactions"]
def «施行規則第十四条の二第一項第二号ニの額» (w : «第十四条の二の事実») (t : Ref «第十三条の取引») : Nat :=
  if w.«施行規則第十四条の二_輸入取引に伴つてされる保証又は手形の引受けである» t = true then
    w.«施行規則第十四条の二_計上され又は算出される信用の供与等の額» t
  else 0

/-- 第二号ホ: 貿易保険法第七十一条第二項に規定する海外事業資金貸付保険の付されている保証の額のうち当該保険金額。 -/
@[provision "14_2/1/2/5", term "貿易保険法第七十一条第二項に規定する海外事業資金貸付保険の付されている保証の額のうち当該保険金額" en "of the amount of guarantees with overseas business fund loan insurance under Article 71(2) of the Trade Insurance Act, the insured amount"]
def «施行規則第十四条の二第一項第二号ホの額» (w : «第十四条の二の事実») (t : Ref «第十三条の取引») : Nat :=
  min (w.«施行規則第十四条の二_保証に付された海外事業資金貸付保険の保険金額» t)
    (w.«施行規則第十四条の二_計上され又は算出される信用の供与等の額» t)

/-- 第二号: 前条第二項に規定する債務の保証に係る次に掲げる額（イ〜ホ）の合計額。債務の保証でなければ零。イ〜ニは
「…の保証の額」であり、一の保証の額は一度だけ控除される（イ〜ニの二以上に当たる保証、ホの保険の付された保証も、
その保証の額を超えては控除しない。）。 -/
@[provision "14_2/1/2", term "前条第二項に規定する債務の保証に係る次に掲げる額の合計額" en "total of the following amounts relating to guarantees prescribed in paragraph (2) of the preceding Article"]
def «施行規則第十四条の二第一項第二号の額» (w : «第十四条の二の事実») (t : Ref «第十三条の取引») : Nat :=
  if «施行規則第十四条の二_債務の保証である» w t then
    min (w.«施行規則第十四条の二_計上され又は算出される信用の供与等の額» t)
      («施行規則第十四条の二第一項第二号イの額» w t + «施行規則第十四条の二第一項第二号ロの額» w t +
        «施行規則第十四条の二第一項第二号ハの額» w t + «施行規則第十四条の二第一項第二号ニの額» w t +
        «施行規則第十四条の二第一項第二号ホの額» w t)
  else 0

/-! ## 第一項第三号〜第五号 -/

/-- 第三号: 前条第三項に規定する出資又は同条第四項第四号、第七号若しくは第八号に掲げる勘定に計上されるもの。 -/
@[provision "14_2/1/3", term "前条第三項に規定する出資又は同条第四項第四号、第七号若しくは第八号に掲げる勘定に計上されるもの" en "investments prescribed in paragraph (3) of the preceding Article or items recorded in the accounts listed in paragraph (4)(iv), (vii) or (viii) of that Article"]
def «施行規則第十四条の二第一項第三号のもの» (w : «第十四条の二の事実») (t : Ref «第十三条の取引») : Prop :=
  «第十四条第三項_出資» w.«to第十四条の事実» (w.«施行規則第十四条の二_計上される貸借対照表» t) t ∨
    («第十四条_貸借対照表である» w.«to第十四条の事実» (w.«施行規則第十四条の二_計上される貸借対照表» t) ∧
      ((w.«第十四条_次に掲げる勘定に計上される» t = true ∧ w.«第十四条_計上される勘定» t = .«買入金銭債権勘定») ∨
        (w.«第十四条_次に掲げる勘定に計上される» t = true ∧ w.«第十四条_計上される勘定» t = .«金銭の信託勘定») ∨
        «第十四条第四項第八号» w.«to第十四条の事実» t))

instance (w : «第十四条の二の事実») (t : Ref «第十三条の取引») :
    Decidable («施行規則第十四条の二第一項第三号のもの» w t) := by
  unfold «施行規則第十四条の二第一項第三号のもの»; infer_instance

/-- 第三号: 貸借対照表計上額が帳簿価額を上回る場合における当該貸借対照表計上額と帳簿価額との差額（上回らなければ零）。 -/
@[provision "14_2/1/3", term "前条第三項に規定する出資又は同条第四項第四号、第七号若しくは第八号に掲げる勘定に計上されるものの貸借対照表計上額が帳簿価額を上回る場合における当該貸借対照表計上額と帳簿価額との差額" en "where the balance-sheet amount of such items exceeds their book value, the difference between the balance-sheet amount and the book value"]
def «施行規則第十四条の二第一項第三号の額» (w : «第十四条の二の事実») (t : Ref «第十三条の取引») : Nat :=
  if «施行規則第十四条の二第一項第三号のもの» w t ∧
      w.«施行規則第十四条の二_帳簿価額» t < w.«施行規則第十四条の二_貸借対照表計上額» t then
    w.«施行規則第十四条の二_貸借対照表計上額» t - w.«施行規則第十四条の二_帳簿価額» t
  else 0

/-- 第四号: 前条第四項第八号に掲げる社債（短期社債勘定又は社債勘定に計上されるもの）である。 -/
@[provision "14_2/1/4", term "前条第四項第八号に掲げる社債" en "bonds listed in paragraph (4)(viii) of the preceding Article"]
def «施行規則第十四条の二第一項第四号の社債» (w : «第十四条の二の事実») (t : Ref «第十三条の取引») : Prop :=
  «第十四条_貸借対照表である» w.«to第十四条の事実» (w.«施行規則第十四条の二_計上される貸借対照表» t) ∧
    «第十四条第四項第八号» w.«to第十四条の事実» t ∧
    ((w.«第十四条_次に掲げる勘定に計上される» t = true ∧ w.«第十四条_計上される勘定» t = .«短期社債勘定») ∨ (w.«第十四条_次に掲げる勘定に計上される» t = true ∧ w.«第十四条_計上される勘定» t = .«社債勘定»))

instance (w : «第十四条の二の事実») (t : Ref «第十三条の取引») :
    Decidable («施行規則第十四条の二第一項第四号の社債» w t) := by
  unfold «施行規則第十四条の二第一項第四号の社債»; infer_instance

/-- 第四号: 前条第四項第八号に掲げる社債に係る信用保証協会の債務の保証相当額（株式会社日本政策金融公庫により当該保証に
保険の付されているものの額のうち当該保険金相当額に限る。）。 -/
@[provision "14_2/1/4", term "前条第四項第八号に掲げる社債に係る信用保証協会の債務の保証相当額（株式会社日本政策金融公庫により当該保証に保険の付されているものの額のうち当該保険金相当額に限る" en "amount equivalent to a credit guarantee corporation's guarantee of bonds listed in paragraph (4)(viii) of the preceding Article (limited to the insurance proceeds where Japan Finance Corporation insures the guarantee)"]
def «施行規則第十四条の二第一項第四号の額» (w : «第十四条の二の事実») (t : Ref «第十三条の取引») : Nat :=
  if «施行規則第十四条の二第一項第四号の社債» w t then
    min (w.«施行規則第十四条の二_社債の保証に付された日本政策金融公庫の保険金相当額» t)
      (w.«施行規則第十四条の二_社債に係る信用保証協会の債務の保証相当額» t)
  else 0

/-- 第五号: 前条第四項各号に掲げるもの及び同項の金融庁長官が別に定めるものである。 -/
@[provision "14_2/1/5", term "前条第四項各号に掲げるもの及び同項の金融庁長官が別に定めるもの" en "items listed in paragraph (4) of the preceding Article and items separately specified by the Commissioner of the FSA under that paragraph"]
def «施行規則第十四条の二第一項第五号のもの» (w : «第十四条の二の事実») (t : Ref «第十三条の取引») : Prop :=
  «第十四条第四項_類するもの» w.«to第十四条の事実» (w.«施行規則第十四条の二_計上される貸借対照表» t) t

instance (w : «第十四条の二の事実») (t : Ref «第十三条の取引») :
    Decidable («施行規則第十四条の二第一項第五号のもの» w t) := by
  unfold «施行規則第十四条の二第一項第五号のもの»; infer_instance

/-- 第五号イ: 当該銀行に対する預金等に係る債権を担保とするもののうち当該担保の額。 -/
@[provision "14_2/1/5/1", term "当該銀行に対する預金等に係る債権を担保とするもののうち当該担保の額" en "of those secured by claims on deposits, etc. with the bank, the amount of that collateral"]
def «施行規則第十四条の二第一項第五号イの額» (w : «第十四条の二の事実») (t : Ref «第十三条の取引») : Nat :=
  min (w.«施行規則第十四条の二_預金等に係る債権を担保とする担保の額» t)
    (w.«施行規則第十四条の二_計上され又は算出される信用の供与等の額» t)

/-- 第五号ロ: 国債又は地方債を担保とするもののうち当該担保の額。 -/
@[provision "14_2/1/5/2", term "国債又は地方債を担保とするもののうち当該担保の額" en "of those secured by national or local government bonds, the amount of that collateral"]
def «施行規則第十四条の二第一項第五号ロの額» (w : «第十四条の二の事実») (t : Ref «第十三条の取引») : Nat :=
  min (w.«施行規則第十四条の二_国債又は地方債を担保とする担保の額» t)
    (w.«施行規則第十四条の二_計上され又は算出される信用の供与等の額» t)

/-- 第五号: 前条第四項各号に掲げるもの及び同項の金融庁長官が別に定めるものに係る次に掲げる額（イ・ロ）の合計額。 -/
@[provision "14_2/1/5", term "前条第四項各号に掲げるもの及び同項の金融庁長官が別に定めるものに係る次に掲げる額の合計額" en "total of the following amounts relating to items listed in paragraph (4) of the preceding Article and items separately specified by the Commissioner of the FSA under that paragraph"]
def «施行規則第十四条の二第一項第五号の額» (w : «第十四条の二の事実») (t : Ref «第十三条の取引») : Nat :=
  if «施行規則第十四条の二第一項第五号のもの» w t then
    «施行規則第十四条の二第一項第五号イの額» w t + «施行規則第十四条の二第一項第五号ロの額» w t
  else 0

/-! ## 第一項第六号・単体信用供与等総額 -/

/-- 第六号: 前各号に掲げる額に準ずるものとして金融庁長官が定める額（告示への委任）。 -/
@[provision "14_2/1/6", term "前各号に掲げる額に準ずるものとして金融庁長官が定める額"
    en "amounts specified by the Commissioner of the FSA as equivalent to the preceding items" status "delegated"]
def «施行規則第十四条の二第一項第六号の額» (w : «第十四条の二の事実») («銀行» «同一人» : Ref «民法».«人») :
    Nat :=
  w.«施行規則第十四条の二_前各号に準ずるものとして金融庁長官が定める額» «銀行» «同一人»

/-- 第一項: 当該同一人に係る次の各号（第一号〜第六号）に掲げる額の合計額。第一号〜第五号は当該同一人に係る信用の供与等
ごとに計算して合計する。 -/
@[provision "14_2/1", term "当該同一人に係る次の各号に掲げる額の合計額" en "total of the amounts listed in the following items relating to that same person"]
def «施行規則第十四条の二第一項各号の額の合計額» (w : «第十四条の二の事実») («銀行» «同一人» : Ref «民法».«人») :
    Nat :=
  ((«施行規則第十四条の二_同一人に係る信用の供与等» w «銀行» «同一人»).map (fun t =>
      «施行規則第十四条の二第一項第一号の額» w t + «施行規則第十四条の二第一項第二号の額» w t +
        «施行規則第十四条の二第一項第三号の額» w t + «施行規則第十四条の二第一項第四号の額» w t +
        «施行規則第十四条の二第一項第五号の額» w t)).sum +
    «施行規則第十四条の二第一項第六号の額» w «銀行» «同一人»

/-- 第一項: 銀行の同一人に対する信用の供与等の額は、信用の供与等の額の合計額から当該同一人に係る各号に掲げる額の合計額を
控除して計算する（負にはならない。）。 -/
@[provision "14_2/1", term "銀行の同一人（法第十三条第一項本文に規定する同一人をいう。以下同じ。）に対する信用の供与等の額（次項及び第十四条の五第二項第一号において「単体信用供与等総額」という。）は、同一人に係る前条各項の規定により、又は金融庁長官が別に定めるところにより計上され、又は算出される信用の供与等（銀行その他の金融庁長官が定める者に対する債権債務の決済が同日に行われるものを除く。）の額の合計額から当該同一人に係る次の各号に掲げる額の合計額を控除して計算するものとする" en "a bank's credit extension, etc. to the same person is calculated by deducting from the total amount of credit extension relating to the same person the total of the amounts listed in the following items"]
def «施行規則第十四条の二第一項の単体信用供与等総額» (w : «第十四条の二の事実»)
    («銀行» «同一人» : Ref «民法».«人») : Nat :=
  «施行規則第十四条の二_信用の供与等の額の合計額» w «銀行» «同一人» -
    «施行規則第十四条の二第一項各号の額の合計額» w «銀行» «同一人»

/-! ## 第二項 信用リスク削減手法 -/

/-- 第二項: 信用リスク削減手法（担保、保険、債務の保証その他の銀行の同一人に対する信用の供与等に係る債権を保全するために
提供された手段として金融庁長官が定める手段。告示への委任）。 -/
@[provision "14_2/2", term "担保、保険、債務の保証その他の銀行の同一人に対する信用の供与等に係る債権を保全するために提供された手段として金融庁長官が定める手段（以下この項において「信用リスク削減手法」という" en "collateral, insurance, guarantees and other means provided to secure claims relating to a bank's credit extension to the same person, as specified by the Commissioner of the FSA (\"credit risk mitigation techniques\")" status "delegated"]
def «施行規則第十四条の二_信用リスク削減手法» (w : «第十四条の二の事実»)
    (m : Ref «施行規則第十四条の二の信用リスク削減手法») : Prop :=
  w.«施行規則第十四条の二_金融庁長官が定める手段に該当する» m = true

instance (w : «第十四条の二の事実») (m : Ref «施行規則第十四条の二の信用リスク削減手法») :
    Decidable («施行規則第十四条の二_信用リスク削減手法» w m) := by
  unfold «施行規則第十四条の二_信用リスク削減手法»; infer_instance

/-- 第二項: 担保等提供者（当該信用リスク削減手法により債務を負担する者等。発行者がある場合にあつては、当該発行者）。 -/
@[provision "14_2/2", term "当該信用リスク削減手法により債務を負担する者等（当該信用リスク削減手法に係る発行者がある場合にあつては、当該発行者。以下この項において「担保等提供者」という" en "the person bearing the obligation, etc. under the credit risk mitigation technique (where there is an issuer, the issuer; \"collateral provider, etc.\")"]
def «施行規則第十四条の二_担保等提供者» (w : «第十四条の二の事実»)
    (m : Ref «施行規則第十四条の二の信用リスク削減手法») : Ref «民法».«人» :=
  if w.«施行規則第十四条の二_信用リスク削減手法に係る発行者がある» m = true then
    w.«施行規則第十四条の二_信用リスク削減手法に係る発行者» m
  else w.«施行規則第十四条の二_信用リスク削減手法により債務を負担する者等» m

/-- 第二項ただし書: 信用リスク削減手法のうち金融庁長官が定めるもの（保全される額を信用の供与等とみなして合計することを
要しない。告示への委任）。 -/
@[provision "14_2/2", term "信用リスク削減手法のうち金融庁長官が定めるもの" en "credit risk mitigation techniques specified by the Commissioner of the FSA" status "delegated"]
def «施行規則第十四条の二第二項ただし書の手法» (w : «第十四条の二の事実»)
    (m : Ref «施行規則第十四条の二の信用リスク削減手法») : Prop :=
  w.«施行規則第十四条の二_合計を要しないものとして金融庁長官が定めるものに該当する» m = true

instance (w : «第十四条の二の事実») (m : Ref «施行規則第十四条の二の信用リスク削減手法») :
    Decidable («施行規則第十四条の二第二項ただし書の手法» w m) := by
  unfold «施行規則第十四条の二第二項ただし書の手法»; infer_instance

/-- 第二項: 銀行が、自己資本比率を算出する場合において、信用リスク削減手法を適用するとき。 -/
@[provision "14_2/2", term "銀行が、自己資本比率（法第十四条の二第一号に掲げる基準に係る算式により得られる比率をいう。）を算出する場合において、担保、保険、債務の保証その他の銀行の同一人に対する信用の供与等に係る債権を保全するために提供された手段として金融庁長官が定める手段（以下この項において「信用リスク削減手法」という。）を適用するときは" en "where a bank, in calculating its capital adequacy ratio, applies credit risk mitigation techniques"]
def «施行規則第十四条の二第二項の場合» (w : «第十四条の二の事実») («銀行» : Ref «民法».«人») : Prop :=
  w.«施行規則第十四条の二_自己資本比率の算出において信用リスク削減手法を適用する» «銀行» = true

instance (w : «第十四条の二の事実») (b : Ref «民法».«人») :
    Decidable («施行規則第十四条の二第二項の場合» w b) := by
  unfold «施行規則第十四条の二第二項の場合»; infer_instance

/-- 第二項後段: 信用リスク削減手法 m により保全される額が、担保等提供者である当該同一人（政令で定める特殊の関係の
ある者を含む。）に対する信用の供与等とみなされる。 -/
@[provision "14_2/2", term "当該信用リスク削減手法により保全される額は、当該信用リスク削減手法により債務を負担する者等（当該信用リスク削減手法に係る発行者がある場合にあつては、当該発行者。以下この項において「担保等提供者」という。）に対する信用の供与等とみなして" en "the amount secured by the credit risk mitigation technique is deemed credit extension to the collateral provider, etc."]
def «施行規則第十四条の二_担保等提供者に対する信用の供与等とみなす» (w : «第十四条の二の事実»)
    («同一人» : Ref «民法».«人») (m : Ref «施行規則第十四条の二の信用リスク削減手法») : Prop :=
  «施行規則第十四条の二_信用リスク削減手法» w m ∧
    «第十三条の同一人に含まれる» w.«to第十四条の事実».«to第十三条の事実» «同一人»
      («施行規則第十四条の二_担保等提供者» w m)

instance (w : «第十四条の二の事実») (s : Ref «民法».«人») (m : Ref «施行規則第十四条の二の信用リスク削減手法») :
    Decidable («施行規則第十四条の二_担保等提供者に対する信用の供与等とみなす» w s m) := by
  unfold «施行規則第十四条の二_担保等提供者に対する信用の供与等とみなす»; infer_instance

/-- 第二項後段・ただし書: 当該同一人を担保等提供者として、当該銀行の他の信用の供与等（相手方を問わない。計上され又は
算出されるもので、同日に決済が行われるものでないものに限る。）に係る信用リスク削減手法により保全される額のうち、当該
同一人に対する信用の供与等とみなされる額の合計（ただし書の手法を除く。）。 -/
@[provision "14_2/2", term "この場合において、当該信用リスク削減手法により保全される額は、当該信用リスク削減手法により債務を負担する者等（当該信用リスク削減手法に係る発行者がある場合にあつては、当該発行者。以下この項において「担保等提供者」という。）に対する信用の供与等とみなして、当該担保等提供者に対する他の信用の供与等の額と合計して計算するものとする。ただし、信用リスク削減手法のうち金融庁長官が定めるものについては、当該信用リスク削減手法により保全される額を信用の供与等とみなして担保等提供者に対する他の信用の供与等と合計して計算することを要しない" en "in this case, the amount secured is deemed credit extension to the collateral provider, etc. and aggregated with other credit extension to it; however, this is not required for techniques specified by the Commissioner of the FSA"]
def «施行規則第十四条の二_担保等提供者として合計される額» (w : «第十四条の二の事実»)
    («銀行» «同一人» : Ref «民法».«人») : Nat :=
  (((w.«行つた信用の供与等» «銀行»).eraseDups.filter (fun t =>
      decide («施行規則第十四条の二_計上され又は算出される信用の供与等» w t) &&
        !decide («施行規則第十四条の二_同日に決済が行われるもの» w t))).map (fun t =>
    (((w.«施行規則第十四条の二_適用する信用リスク削減手法» t).filter (fun m =>
        decide («施行規則第十四条の二_担保等提供者に対する信用の供与等とみなす» w «同一人» m) &&
          !decide («施行規則第十四条の二第二項ただし書の手法» w m))).map
      (fun m => w.«施行規則第十四条の二_信用リスク削減手法により保全される額» m)).sum)).sum

/-- 第二項: 前項の規定にかかわらず、当該同一人に対する単体信用供与等総額は、信用の供与等の額の合計額から信用リスク削減手法に
より保全される額（信用の供与等ごとに、その額を上限とする。）を控除し、当該同一人が担保等提供者である信用リスク削減手法に
より保全される額を合計して計算する。 -/
@[provision "14_2/2", term "銀行が、自己資本比率（法第十四条の二第一号に掲げる基準に係る算式により得られる比率をいう。）を算出する場合において、担保、保険、債務の保証その他の銀行の同一人に対する信用の供与等に係る債権を保全するために提供された手段として金融庁長官が定める手段（以下この項において「信用リスク削減手法」という。）を適用するときは、前項の規定にかかわらず、当該同一人に対する単体信用供与等総額を計算するに当たり、当該同一人に係る前条各項の規定により、又は金融庁長官が別に定めるところにより計上され、又は算出される信用の供与等の額の合計額から信用リスク削減手法により保全される額を控除するものとする。この場合において、当該信用リスク削減手法により保全される額は、当該信用リスク削減手法により債務を負担する者等（当該信用リスク削減手法に係る発行者がある場合にあつては、当該発行者。以下この項において「担保等提供者」という。）に対する信用の供与等とみなして、当該担保等提供者に対する他の信用の供与等の額と合計して計算するものとする。ただし、信用リスク削減手法のうち金融庁長官が定めるものについては、当該信用リスク削減手法により保全される額を信用の供与等とみなして担保等提供者に対する他の信用の供与等と合計して計算することを要しない" en "where a bank applies credit risk mitigation techniques in calculating its capital adequacy ratio, its total credit extension to the same person is calculated by deducting the amount secured by the techniques and aggregating that amount into credit extension to the collateral provider, etc."]
def «施行規則第十四条の二第二項の単体信用供与等総額» (w : «第十四条の二の事実»)
    («銀行» «同一人» : Ref «民法».«人») : Nat :=
  «施行規則第十四条の二_信用の供与等の額の合計額» w «銀行» «同一人» -
      ((«施行規則第十四条の二_同一人に係る信用の供与等» w «銀行» «同一人»).map (fun t =>
        min (((w.«施行規則第十四条の二_適用する信用リスク削減手法» t).filter
            (fun m => decide («施行規則第十四条の二_信用リスク削減手法» w m))).map
            (fun m => w.«施行規則第十四条の二_信用リスク削減手法により保全される額» m)).sum
          (w.«施行規則第十四条の二_計上され又は算出される信用の供与等の額» t))).sum +
    «施行規則第十四条の二_担保等提供者として合計される額» w «銀行» «同一人»

/-- 第一項・第二項: 銀行の同一人に対する信用の供与等の額（単体信用供与等総額）。第二項の場合は同項により、それ以外の場合は
第一項により計算する。法第十三条第六項（第一項の信用の供与等の額の計算方法）に答える部分。 -/
@[provision "14_2/1", term "銀行の同一人（法第十三条第一項本文に規定する同一人をいう。以下同じ。）に対する信用の供与等の額（次項及び第十四条の五第二項第一号において「単体信用供与等総額」という" en "a bank's credit extension, etc. to the same person (\"total amount of non-consolidated credit extension, etc.\")", defines part «銀行法».«第十三条の信用の供与等の額»]
def «施行規則第十四条の二_単体信用供与等総額» (w : «第十四条の二の事実») («銀行» «同一人» : Ref «民法».«人») :
    Nat :=
  if «施行規則第十四条の二第二項の場合» w «銀行» then
    «施行規則第十四条の二第二項の単体信用供与等総額» w «銀行» «同一人»
  else «施行規則第十四条の二第一項の単体信用供与等総額» w «銀行» «同一人»

/-! ## 第三項 自己資本の額 -/

/-- 第三項: 法第十三条第一項本文に規定する自己資本の額の計算に必要な、銀行の事実。 -/
@[provision "14_2/3", situation]
structure «第十四条の二第三項の事実» where
  /-- その銀行の、法第十四条の二第一号に掲げる基準に従い算出される自己資本の額（円。同号の基準は告示による。）。 -/
  «施行規則第十四条の二_法第十四条の二第一号の基準に従い算出される自己資本の額» : Ref «民法».«人» → Nat
  /-- その銀行の自己資本の額に、金融庁長官が定めるところにより加える必要な調整の額（円。減ずる調整は負。告示への委任）。 -/
  «施行規則第十四条の二_金融庁長官が定めるところにより加える調整の額» : Ref «民法».«人» → Int
attribute [provision "14_2/3", term "法第十四条の二第一号に掲げる基準に従い算出される自己資本の額" en "amount of equity capital calculated under the standard in Article 14-2(i) of the Act"] «銀行法施行規則».«第十四条の二第三項の事実».«施行規則第十四条の二_法第十四条の二第一号の基準に従い算出される自己資本の額»
attribute [provision "14_2/3", term "金融庁長官が定めるところにより必要な調整" en "adjustments specified by the Commissioner of the FSA"] «銀行法施行規則».«第十四条の二第三項の事実».«施行規則第十四条の二_金融庁長官が定めるところにより加える調整の額»

/-- 第三項: 金融庁長官が定めるところにより必要な調整（告示への委任）。 -/
@[provision "14_2/3", term "金融庁長官が定めるところにより必要な調整" en "adjustments specified by the Commissioner of the FSA" status "delegated"]
def «施行規則第十四条の二第三項_必要な調整» (w : «第十四条の二第三項の事実») («銀行» : Ref «民法».«人») : Int :=
  w.«施行規則第十四条の二_金融庁長官が定めるところにより加える調整の額» «銀行»

/-- 第三項: 法第十三条第一項本文に規定する自己資本の額は、法第十四条の二第一号に掲げる基準に従い算出される自己資本の額に
ついて金融庁長官が定めるところにより必要な調整を加えた額とする（負となるときは零。）。 -/
@[provision "14_2/3", term "法第十三条第一項本文に規定する自己資本の額は、法第十四条の二第一号に掲げる基準に従い算出される自己資本の額について金融庁長官が定めるところにより必要な調整を加えた額とする"
    en "the amount of equity capital prescribed in the main clause of Article 13(1) of the Act is the amount of equity capital calculated under the standard in Article 14-2(i) of the Act with the necessary adjustments specified by the Commissioner of the FSA", defines «銀行法».«第十三条の自己資本の額»]
def «施行規則第十四条の二第三項_自己資本の額» (w : «第十四条の二第三項の事実») («銀行» : Ref «民法».«人») : Nat :=
  ((w.«施行規則第十四条の二_法第十四条の二第一号の基準に従い算出される自己資本の額» «銀行» : Int) +
    «施行規則第十四条の二第三項_必要な調整» w «銀行»).toNat

end «銀行法施行規則»
