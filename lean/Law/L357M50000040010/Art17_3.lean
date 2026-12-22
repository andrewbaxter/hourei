import Horei
import Law.L129AC0000000089.Persons
import Law.L356AC0000000059.Art2
import Law.L356AC0000000059.Art10
import Law.L356AC0000000059.Art11
import Law.L356AC0000000059.Art16_2
import Law.L357M50000040010.Art13_2_5

/-! # 銀行法施行規則 第十七条の三（銀行の子会社の範囲等）

法第十六条の二第二項各号の「内閣府令で定めるもの」を定める。第一項は従属業務（同項第一号）、第二項は金融関連業務
（同項第二号）、第三項は証券専門関連業務（同項第三号）、第四項は保険専門関連業務（同項第四号）、第五項は信託専門関連
業務（同項第五号）であり、それぞれ法第十六条の二の委任の入力 `«銀行法».«従属業務»`・`«銀行法».«金融関連業務»`・
`«銀行法».«証券専門関連業務»`・`«銀行法».«保険専門関連業務»`・`«銀行法».«信託専門関連業務»` に答える（`defines` 属性）。

読み方（関係による符号化、`Horei.Relation`）:

* 会社の営む一の業務は法第二条の実体 `«銀行法».«業務»` であり、それを営む者は法第二条の事実 `«業務を営む者»` に
  よる。各号の規定は状況 `«第十七条の三の事実»` と業務を受け取る。旧符号化の `«第十七条の三_業務»`（記述と相手方の
  記録）と `«第十七条の三_会社»`（関係者・会社の事実・営む業務の一覧を持つ記録）はなくなつた。
* 業務が当てはまる各号の記述（`«第十七条の三_業務の記述»` の一覧）は業務の事実とし、各号の括弧書の除外（「第九号に
  掲げる業務に該当するものを除く」など）は除外される号の定義を呼んで判断する。各号の括弧書が限定する判断（「国内において
  営む場合」「業として行うもの」など）は、記述の構成子の引数ではなく、業務ごとの状況の事実（`Ref «業務» → Bool`）とする。
* 「他の事業者等」は、業務の相手方（第十三条の二の五の `«第十三条の二の五_業務の相手方»`）が第十三条の二の五の
  `«第十三条の二の五_事業者等»` であり、業務を営む者自身でないこととする（旧符号化は「他の」を問えなかつた。）。
  第一項第二十三号の「保険会社のために」、第二十四号の「親銀行等のために」の相手も同じ事実で問う（旧符号化の番号の
  引数はなくなつた。）。「自らを子会社とする」は業務を営む者を子会社とすることであり、法第二条の `«子会社»` による。
* 第一項第十六号（労働者派遣事業）と第二項第十五号（経営相談等業務）は第十三条の二の五の定義を業務について呼ぶ。
  第二項第三号（法第十条第二項に規定する業務）は法第十条の事実（`«業務の類型»` など）、第十八号の四（法第十一条第四号に
  掲げる業務）は法第十一条の事実で、同じ業務について判断する。有価証券関連業に該当するか（第二項第三号・第二十三号）は
  一つの業務の事実とした（旧符号化は記述の引数として二度問うていた。）。
* 第一項第二十四号の「親銀行等」（自らを子会社とする銀行、その子会社である銀行、長期信用銀行又は保険会社）は、
  自らを子会社とする者、又は自らを子会社とする銀行（この状況の人から探す。）の子会社である者で、銀行、長期信用銀行
  又は保険会社であるものと読む。
* 附帯する業務（第一項第二十六号・第二項第三十九号・第三項第三号・第四項第三号・第五項第三号）は、その業務が附帯する
  業務（業務の事実 `«第十七条の三_附帯の対象である業務»`）のうち同じ者が営むもの（「当該各号に掲げる業務を営む者が
  営むものに限る」）が当該各号に掲げる業務であるかで判断する（旧符号化の一覧の位置はなくなつた。）。
* 第二項第三十五号の受託者は業務の事実（人の一覧）、第三十六号の「信託兼営銀行に相当するもの」はその人の事実である。
  議決権を保有する銀行又は銀行持株会社、その子会社である信託専門会社等は、この状況の人から探す。
* 「金融庁長官が定める」業務・機械・基準は `status "delegated"` とし、入力とする。「原則として」「適正な価格」は判断を
  含む入力とする。
* 他の法令の用語（資金移動業、信託契約代理業、保険募集、投資助言業務 等）は、業務の記述そのものとして問う。括弧書が
  他の法令の規定（兼営法施行令・同法施行規則、債権管理回収業法第十二条第二号 等）で除外又は限定するものは、記述の引数
  として問う。
* 「信託専門会社等」は第十七条の二第一項の定義（未符号化）であり、法第十六条の二の信託専門会社・信託兼営銀行・信託業を
  営む外国の会社の定義で判断する（PLACEHOLDER。第十七条の二は本条を import するので、同条の定義を呼ぶと循環する。）。
* 第六項（議決権について法第二条第十一項を準用）は、第二項第三十五号・第三十六号の「議決権を保有する」を、法第二条第十一項
  により算入される議決権の数（`«保有する議決権の数の合計»`）が正であることとして符号化する。
* 第二項第五号・第十号・第二十五号は削除。
-/

-- lint: allow reference 17_3/1/25 前各号に「準ずるもの」は金融庁長官が定める業務であり、前各号の定義では判断しない（委任事項）。
-- lint: allow reference 17_3/2/38 第一項第二十五号と同じ理由による。
-- lint: allow reference 17_3/3/2 第一項第二十五号と同じ理由による。
-- lint: allow reference 17_3/4/2 第一項第二十五号と同じ理由による。
-- lint: allow reference 17_3/5/2 第一項第二十五号と同じ理由による。
-- lint: allow party 17_3/2/1 「これらの法人をもつて組織する連合会」は代理又は媒介の対象となる業務の主体を述べるだけで、業務を営む会社や相手方の法人格を問う規定ではない。
-- lint: allow party 17_3/2/1_4 資金移動業者は代理又は媒介の対象となる業務（資金移動業）の主体を述べるだけで、業務の記述として問う。
-- lint: allow party 17_3/2/21 株式会社は広告等の対象を述べるだけで、業務の記述として問う。
-- lint: allow reference 17_3/2/11 「金融庁長官が定める基準により主として法第十条第二項第十八号に掲げる業務が行われる」かは金融庁長官の基準に委ねられた判断であり、一つの入力として問う。
-- lint: allow reference 17_3/2/3 「同項第二十一号」は法第十条第二項第二十一号であり、«第二項第二十一号の業務»（法第十条）で判断している。
-- lint: allow party 17_3/1/1 「自らを子会社とする銀行又はその子会社から取得し、又は賃借した事業用不動産」は賃貸の対象となる不動産の由来を限る語（「原則として」）であり、業務の事実として問う。第十七条の四の «銀行又はその子会社による» は同条の事由についての定義で、本号が引くものではない。
-- lint: allow party 17_3/2/13 「投資信託委託会社又は資産運用会社として行う業務（外国においてはこれらと同種類のもの）」は業務の記述であり（外国の同種類のものを含むので、投資信託及び投資法人に関する法律の資格を問う規定ではない。）、第二項第一号・第二十一号と同じく業務の記述として問う。
-- lint: allow party 17_3/2/35 「当該銀行の子会社」は法第二条第八項の子会社であり «銀行法».«当該銀行又はその子会社»・«子会社» で判断している。令第四条の二第一項第一号の «第一号の要件» は特定関係者の要件としての同じ語で、本号が引く定義ではない。
-- lint: allow party 17_3/2/36 「当該銀行」は当該業務を行う会社の議決権を保有する銀行（«第十七条の三第二項第三十五号_議決権を保有する銀行又は銀行持株会社» の p）であり、法第三十七条の «第三十七条_事項に係る銀行»（廃止・合併・解散の事項に係る銀行）は本号が引く定義ではない。
-- lint: allow duplicate-definition 17_3/2/35 信託専門会社等は第十七条の二第一項第二号で定義される語で、その定義は «第十七条の二_信託専門会社等» である。第十七条の二は本条の業務の列挙を import するため本条から第十七条の二を import できず（循環）、本定義は法第十六条の二の同じ定義で判断する PLACEHOLDER として残す（第十七条の二の allow と対）。



open Horei «銀行法»

namespace «銀行法施行規則»

instrument "357M50000040010" "357M50000040010_20260930_508M60000002086" "府省令" "銀行法施行規則"


/-! ## 業務の記述 -/

/-- 第二項第四号: 行為が掲げられている金融商品取引法第二条第八項の号。 -/
@[provision "17_3/2/4", term "第七号、第十三号及び第十五号" en "items (vii), (xiii) and (xv)"]
inductive «第十七条の三_金融商品取引法第二条第八項の号» where
  /-- 第七号。 -/
  | «第七号»
  /-- 第十三号。 -/
  | «第十三号»
  /-- 第十五号。 -/
  | «第十五号»
  deriving Repr, DecidableEq
attribute [provision "17_3/2/4", term "第七号" en "item (vii)"] «銀行法施行規則».«第十七条の三_金融商品取引法第二条第八項の号».«第七号»
attribute [provision "17_3/2/4", term "第十三号" en "item (xiii)"] «銀行法施行規則».«第十七条の三_金融商品取引法第二条第八項の号».«第十三号»
attribute [provision "17_3/2/4", term "第十五号" en "item (xv)"] «銀行法施行規則».«第十七条の三_金融商品取引法第二条第八項の号».«第十五号»

/-- 第二項第十二号イからヘまで: 他の国内の会社その他の団体に対しその事業に必要な資金を供給する行為。 -/
@[provision "17_3/2/12", term "行為" en "acts"]
inductive «第十七条の三_資金を供給する行為» where
  /-- イ: 当該団体に対し資金の貸付けを行うこと。 -/
  | «資金の貸付け»
  /-- ロ: 当該団体の発行する社債を取得すること。引数は、取得する社債の短期社債等の別（法第十条第三項）。 -/
  | «社債の取得» («取得する社債の短期社債等の別» : Option «短期社債等の別»)
  /-- ハ: 当該団体の発行する新株予約権を取得すること。 -/
  | «新株予約権の取得»
  /-- ニ: 当該団体の株式等を取得すること。配当又は売却益を得ることを目的とするかは業務の事実
  `«第十七条の三_株式等の取得が配当又は売却益を得ることを目的とする»`。 -/
  | «株式等の取得»
  /-- ホ: 当該団体の発行する信託の受益権を取得すること。 -/
  | «信託の受益権の取得»
  /-- ヘ: 民法の組合契約、商法の匿名組合契約、投資事業有限責任組合契約、有限責任事業組合契約又は外国におけるこれらの
  契約に類する契約を締結すること。イからホまでの行為を目的とするかは業務の事実
  `«第十七条の三_組合契約等の締結がイからホまでの行為を行うことを目的とする»`。 -/
  | «組合契約等の締結»
  deriving Repr, DecidableEq
attribute [provision "17_3/2/12/1", term "資金の貸付け" en "loan of funds"] «銀行法施行規則».«第十七条の三_資金を供給する行為».«資金の貸付け»
attribute [provision "17_3/2/12/2", term "当該団体の発行する社債" en "corporate bonds issued by the organization"] «銀行法施行規則».«第十七条の三_資金を供給する行為».«社債の取得»
attribute [provision "17_3/2/12/3", term "当該団体の発行する新株予約権" en "share options issued by the organization"] «銀行法施行規則».«第十七条の三_資金を供給する行為».«新株予約権の取得»
attribute [provision "17_3/2/12/4", term "当該団体の株式等を取得する" en "acquire shares etc. of the organization"] «銀行法施行規則».«第十七条の三_資金を供給する行為».«株式等の取得»
attribute [provision "17_3/2/12/5", term "当該団体の発行する信託の受益権" en "beneficial interests in trusts issued by the organization"] «銀行法施行規則».«第十七条の三_資金を供給する行為».«信託の受益権の取得»
attribute [provision "17_3/2/12/6", term "民法第六百六十七条第一項に規定する組合契約、商法第五百三十五条に規定する匿名組合契約、投資事業有限責任組合契約に関する法律第三条第一項に規定する投資事業有限責任組合契約若しくは有限責任事業組合契約に関する法律第三条第一項に規定する有限責任事業組合契約又は外国におけるこれらの契約に類する契約を締結する" en "conclude a partnership contract, silent partnership contract, investment limited partnership contract or limited liability partnership contract, or a similar contract under foreign law"] «銀行法施行規則».«第十七条の三_資金を供給する行為».«組合契約等の締結»

/-- 第一項第二十五号・第二項第三十八号・第三項第二号・第四項第二号・第五項第二号: 金融庁長官が定める業務の別。 -/
@[provision "17_3", term "準ずるもの" en "what it is equivalent to"]
inductive «第十七条の三_金融庁長官が定める業務の別» where
  /-- 第一項第二十五号: 第一項各号に掲げる業務に準ずるもの。 -/
  | «第一項第二十五号»
  /-- 第二項第三十八号: 第二項各号に掲げる業務に準ずるもの。 -/
  | «第二項第三十八号»
  /-- 第三項第二号: 第三項第一号に掲げる業務に準ずるもの。 -/
  | «第三項第二号»
  /-- 第四項第二号: 第四項第一号に掲げる業務に準ずるもの。 -/
  | «第四項第二号»
  /-- 第五項第二号: 第五項第一号に掲げる業務に準ずるもの。 -/
  | «第五項第二号»
  deriving Repr, DecidableEq
attribute [provision "17_3/1/25", term "前各号に掲げる業務に準ずるもの" en "what is equivalent to the business listed in the preceding items"] «銀行法施行規則».«第十七条の三_金融庁長官が定める業務の別».«第一項第二十五号»
attribute [provision "17_3/2/38", term "前各号に掲げる業務に準ずるもの" en "what is equivalent to the business listed in the preceding items"] «銀行法施行規則».«第十七条の三_金融庁長官が定める業務の別».«第二項第三十八号»
attribute [provision "17_3/3/2", term "前号に掲げる業務に準ずるもの" en "what is equivalent to the business listed in the preceding item"] «銀行法施行規則».«第十七条の三_金融庁長官が定める業務の別».«第三項第二号»
attribute [provision "17_3/4/2", term "前号に掲げる業務に準ずるもの" en "what is equivalent to the business listed in the preceding item"] «銀行法施行規則».«第十七条の三_金融庁長官が定める業務の別».«第四項第二号»
attribute [provision "17_3/5/2", term "前号に掲げる業務に準ずるもの" en "what is equivalent to the business listed in the preceding item"] «銀行法施行規則».«第十七条の三_金融庁長官が定める業務の別».«第五項第二号»

/-- 会社の営む一の業務が当てはまる各号の記述（各号の括弧書の除外は各号の定義が判断する。）。 -/
@[provision "17_3", term "次に掲げるもの" en "the following"]
inductive «第十七条の三_業務の記述» where
  /-- 第一項第一号: 他の事業者等のための不動産（原則として、自らを子会社とする銀行又はその子会社から取得し、又は賃借した事業用不動産に限る。）の賃貸を行う業務 -/
  | «不動産の賃貸»
  /-- 第一項第一号: 他の事業者等の所有する不動産若しくはそれに付随する設備の保守、点検その他の管理を行う業務 -/
  | «不動産等の管理»
  /-- 第一項第二号: 他の事業者等の役員又は職員のための福利厚生に関する事務を行う業務 -/
  | «福利厚生に関する事務»
  /-- 第一項第三号: 他の事業者等の事務の用に供する物品の購入又は管理を行う業務 -/
  | «物品の購入又は管理»
  /-- 第一項第四号: 他の事業者等の事務に係る文書、証票その他の書類の印刷又は製本を行う業務 -/
  | «書類の印刷又は製本»
  /-- 第一項第五号: 他の事業者等の業務に関する広告、宣伝、調査、情報の分析又は情報の提供を行う業務（第九号に掲げる業務に該当するものを除く。） -/
  | «広告宣伝調査情報の分析又は提供»
  /-- 第一項第六号: 他の事業者等のための自動車の運行又は保守、点検その他の管理を行う業務 -/
  | «自動車の運行又は管理»
  /-- 第一項第七号: 他の事業者等の現金自動支払機その他の金融庁長官が別に定める機械（現金自動支払機等）の保守、点検その他の管理を行う業務 -/
  | «現金自動支払機等の管理»
  /-- 第一項第八号: 他の事業者等の業務に係る契約の締結についての勧誘又は当該契約の内容に係る説明を行う葉書又は封書の作成又は発送を行う業務 -/
  | «勧誘等の葉書又は封書の作成又は発送»
  /-- 第一項第九号: 他の事業者等の行う資金の貸付けその他の信用供与に係る債権の担保の目的となる財産の評価、当該担保の目的となつている財産の管理その他当該財産に関し必要となる事務を行う業務 -/
  | «担保財産の評価又は管理»
  /-- 第一項第十号: 他の事業者等が資金の貸付けその他の信用供与に係る債権の回収のために担保権を実行する必要がある場合に、当該他の事業者等のために当該債権の担保の目的となつている財産（不動産を除く。）の売買の代理又は媒介を行う業務 -/
  | «担保財産の売買の代理又は媒介»
  /-- 第一項第十一号: 他の事業者等の行う資金の貸付けに関し相談に応ずる業務又は当該資金の貸付けに係る事務の取次ぎその他当該資金の貸付けに関し必要となる事務を行う業務（資金の貸付けは住宅の購入に必要な資金の貸付けその他の消費者に対する資金の貸付けに限る。） -/
  | «消費者向け貸付けに関する相談又は事務»
  /-- 第一項第十二号: 他の事業者等の行う外国為替取引、信用状若しくは旅行小切手に関する業務又は輸出入その他の対外取引のため直接必要な資金に関する貸付け、手形の割引、債務の保証若しくは手形の引受けに関し必要となる事務を行う業務 -/
  | «外国為替取引等に関する事務»
  /-- 第一項第十三号: 他の事業者等の事務に係る計算を行う業務 -/
  | «事務に係る計算»
  /-- 第一項第十四号: 他の事業者等の事務に係る文書、証票その他の書類の作成、整理、保管、発送又は配送を行う業務 -/
  | «書類の作成整理保管発送又は配送»
  /-- 第一項第十五号: 他の事業者等と当該他の事業者等の顧客との間の事務の取次ぎを行う業務 -/
  | «顧客との間の事務の取次ぎ»
  /-- 第一項第十七号: 他の事業者等のために電子計算機に関する事務を行う業務（電子計算機を使用することにより機能するシステムの設計、開発若しくは保守又はプログラムの設計、作成、販売（プログラムの販売に伴い必要となる附属機器の販売を含む。）若しくは保守を行う業務を含む。） -/
  | «電子計算機に関する事務»
  /-- 第一項第十八号: 他の事業者等の役員又は職員に対する教育又は研修を行う業務 -/
  | «教育又は研修»
  /-- 第一項第十九号: 他の事業者等の現金、小切手、手形又は有価証券の輸送を行う業務（次号及び第二十一号に掲げる業務に該当するものを除く。） -/
  | «現金等の輸送»
  /-- 第一項第二十号: 他の事業者等の主要な取引先に対する現金、小切手、手形又は証書の集配を行う業務 -/
  | «主要な取引先に対する集配»
  /-- 第一項第二十一号: 他の事業者等の主要な取引先との間で当該他の事業者等の業務に係る有価証券の受渡しを行う業務 -/
  | «主要な取引先との有価証券の受渡し»
  /-- 第一項第二十二号: 他の事業者等のために現金、小切手、手形又は有価証券を整理し、その金額若しくは枚数を確認し、又は一時的にその保管を行う業務 -/
  | «現金等の整理確認又は保管»
  /-- 第一項第二十三号: 自らを子会社とする保険会社のために投資を行う業務 -/
  | «親保険会社のための投資»
  /-- 第一項第二十四号: 自らを子会社とする銀行、その子会社である銀行、長期信用銀行又は保険会社（親銀行等）が資金の貸付けその他の信用供与に係る債権の回収のために担保権を実行する必要がある場合に、当該親銀行等のために当該債権の担保の目的となつている財産を適正な価格で購入し、並びに購入した財産の所有及び管理その他当該財産に関し必要となる事務を行う業務 -/
  | «親銀行等のための担保財産の購入及び管理»
  /-- 第二項第一号: 銀行、長期信用銀行又は信用金庫、信用協同組合若しくは労働金庫（これらの法人をもつて組織する連合会を含む。）の業務（第一号の七に掲げる業務に該当するものを除く。）の代理又は媒介 -/
  | «銀行等の業務の代理又は媒介»
  /-- 第二項第一号の二: 農業協同組合若しくは農業協同組合連合会が行う農業協同組合法第十一条第二項に規定する信用事業、漁業協同組合若しくは漁業協同組合連合会若しくは水産加工業協同組合若しくは水産加工業協同組合連合会が行う水産業協同組合法第五十四条の二第二項に規定する信用事業又は農林中央金庫の業務の代理又は媒介（いずれも第一号の七に掲げる業務に該当するものを除く。） -/
  | «協同組合等の信用事業の代理又は媒介»
  /-- 第二項第一号の三: 銀行業を営む外国の会社の業務の代理又は媒介（国内において営む場合にあつては、有価証券の保護預り、顧客からの指図に基づく有価証券の取引に関する決済、当該保管している有価証券に係る利金等の授受、指図に基づく当該保管している有価証券の第三者への貸付け若しくは当該保管している有価証券の指図に基づく権利の行使又はこれらに附帯する業務の媒介に限る。） -/
  | «外国銀行の業務の代理又は媒介»
  /-- 第二項第一号の四: 資金移動業者が営む資金移動業の代理又は媒介 -/
  | «資金移動業の代理又は媒介»
  /-- 第二項第一号の五: 資金決済に関する法律第二条第十一項に規定する電子決済手段関連業務 -/
  | «電子決済手段関連業務»
  /-- 第二項第一号の六: 資金決済に関する法律第二条第十八項に規定する電子決済手段・暗号資産サービス仲介業（同項に規定する暗号資産仲介行為に係る業務に限る。） -/
  | «電子決済手段暗号資産サービス仲介業»
  /-- 第二項第一号の七: 信託業法第二条第八項に規定する信託契約代理業（金融機関の信託業務の兼営等に関する法律施行令第三条第二号及び同法施行規則第三条第一項第二号に掲げる業務に該当するものを除く。） -/
  | «信託契約代理業»
  /-- 第二項第一号の八: 信託業務を営む金融機関が営む金融機関の信託業務の兼営等に関する法律第一条第一項第三号から第七号までに掲げる業務（同法施行令第三条第三号及び同法施行規則第三条第一項第三号から第五号までに掲げる業務に該当するものを除く。）を受託する契約の締結の代理又は媒介 -/
  | «信託業務の受託契約の締結の代理又は媒介»
  /-- 第二項第二号: 金銭の貸付け又は金銭の貸借の媒介（手形の割引、売渡担保その他これらに類する方法によつてする金銭の交付又は当該方法によつてする金銭の授受の媒介を含む。）であつて業として行うもの（第一号から第一号の三までに掲げる業務に該当するものを除く。） -/
  | «金銭の貸付け又は貸借の媒介»
  /-- 第二項第二号の二: 金銭の貸付け以外の取引に係る業務であつて、金銭の貸付けと同視すべきもの（宗教上の規律の制約により利息を受領することが禁じられており、かつ、当該取引が金銭の貸付け以外の取引であることにつき宗教上の規律について専門的な知見を有する者により構成される合議体の判定に基づき行われるものに限る。） -/
  | «金銭の貸付けと同視すべき取引に係る業務»
  /-- 第二項第二号の三: 電子決済等代行業に係る業務 -/
  | «電子決済等代行業に係る業務»
  /-- 第二項第三号の二: 債権管理回収業に関する特別措置法第二条第二項に規定する債権管理回収業及び同法第十二条各号に掲げる業務（同条第二号に規定する業務を行う場合にあつては、金融庁長官の定める基準を全て満たす場合に限る。） -/
  | «債権管理回収業等»
  /-- 第二項第三号の三: 確定拠出年金法第二条第七項に規定する確定拠出年金運営管理業又は同法第六十一条第一項各号に掲げる事務を行う業務 -/
  | «確定拠出年金運営管理業等»
  /-- 第二項第三号の四: 保険業法第二条第二十六項に規定する保険募集 -/
  | «保険募集»
  /-- 第二項第三号の五: 金融サービスの提供及び利用環境の整備等に関する法律第十一条第三項に規定する保険媒介業務 -/
  | «保険媒介業務»
  /-- 第二項第四号: 金融商品取引法第二条第八項第七号、第十三号及び第十五号に掲げる行為（同号に掲げる行為にあつては、暗号等資産の価値等の分析に基づく投資判断に基づいて財産の運用を行うものを除く。）を行う業務 -/
  | «金融商品取引法第二条第八項第七号等の行為» («金融商品取引法第二条第八項の号» : «第十七条の三_金融商品取引法第二条第八項の号»)
  /-- 第二項第六号: 商品投資に係る事業の規制に関する法律第二条第三項に規定する商品投資顧問業 -/
  | «商品投資顧問業»
  /-- 第二項第七号: カード等を利用者に交付し又は付与し、利用者がそれを提示し若しくは通知して、又はそれと引換えに特定の販売業者又は役務提供事業者から商品若しくは権利を購入し又は役務の提供を受けたときは、利用者から代金又は対価に相当する額を受領し、当該販売業者又は役務提供事業者に当該金額の交付（他の者を通じた交付を含む。）をする業務 -/
  | «カード等による代金の交付»
  /-- 第二項第八号: 利用者がカード等を利用することなく特定の販売業者又は役務提供事業者からの商品若しくは権利の購入又は役務の提供を条件として、当該販売業者又は役務提供事業者に代金又は対価に相当する額の交付（他の者を通じた交付を含む。）をし、利用者から当該金額を受領する業務 -/
  | «カード等によらない代金の交付»
  /-- 第二項第九号: 資金決済に関する法律第三条第四項に規定する自家型前払式支払手段若しくは同条第五項に規定する第三者型前払式支払手段を発行する業務又はこれらの手段を販売する業務 -/
  | «前払式支払手段の発行又は販売»
  /-- 第二項第十一号: 機械類その他の物件を使用させる業務（金融庁長官が定める基準により主として法第十条第二項第十八号に掲げる業務が行われる場合に限る。） -/
  | «物件を使用させる業務»
  /-- 第二項第十三号: 投資信託委託会社又は資産運用会社として行う業務（外国においてはこれらと同種類のもの。投資信託委託会社がその運用の指図を行う投資信託財産又は資産運用会社が資産の運用を行う投資法人の資産に属する不動産の管理を行う業務を含む。） -/
  | «投資信託委託会社又は資産運用会社としての業務»
  /-- 第二項第十四号: 投資助言業務又は投資一任契約（暗号等資産の価値等の分析に基づく投資判断の全部又は一部を一任されるものを除く。）に係る業務 -/
  | «投資助言業務又は投資一任契約に係る業務»
  /-- 第二項第十四号の二: 投資信託及び投資法人に関する法律施行令第三条第一号、第二号及び第六号から第八号までに掲げる資産に対する投資として、他人のため金銭その他の財産の運用（その指図を含む。）を行う業務（第四号及び前二号に掲げる業務に該当するものを除く。） -/
  | «投信法施行令資産への投資としての運用»
  /-- 第二項第十四号の三: 他の事業者等の事業の譲渡、合併、会社の分割、株式交換、株式移転若しくは株式交付に関する相談に応じ、又はこれらに関し仲介を行う業務 -/
  | «事業の譲渡等に関する相談又は仲介»
  /-- 第二項第十六号: 金融その他経済に関する調査又は研究を行う業務 -/
  | «金融経済の調査又は研究»
  /-- 第二項第十七号: 個人の財産形成に関する相談に応ずる業務 -/
  | «個人の財産形成に関する相談»
  /-- 第二項第十八号: 主として銀行持株会社、長期信用銀行持株会社若しくは子会社対象会社に該当する会社その他金融庁長官の定める金融機関の業務に関するデータ又は事業者等の財務に関するデータの処理を行う業務及びこれらのデータの伝送役務を提供する業務 -/
  | «金融機関等のデータ処理及び伝送»
  /-- 第二項第十八号の二: 主として銀行持株会社、長期信用銀行持株会社若しくは子会社対象会社に該当する会社その他金融庁長官の定める金融機関の業務又は事業者等の財務に関する電子計算機のプログラムの設計、作成若しくは販売（プログラムの販売に伴い必要となる附属機器の販売を含む。）を行う業務及び計算受託業務（第三十二号に掲げる業務に該当するものを除く。） -/
  | «金融機関等のプログラムの作成等及び計算受託»
  /-- 第二項第十八号の三: 確定給付企業年金法第二条第一項に規定する確定給付企業年金その他これに準ずる年金に係る掛金又は給付金等の計算に関する業務及び書類等の作成又は授受に関する業務 -/
  | «確定給付企業年金等の計算等»
  /-- 第二項第十八号の五: 電子記録債権法第五十一条第一項に規定する電子債権記録業 -/
  | «電子債権記録業»
  /-- 第二項第十九号: 有価証券の所有者と発行者との間の当該有価証券に関する事務の取次ぎを行う業務 -/
  | «有価証券に関する事務の取次ぎ»
  /-- 第二項第二十号: 有価証券に関する顧客の代理 -/
  | «有価証券に関する顧客の代理»
  /-- 第二項第二十一号: 株式会社の株式の発行による事業資金の調達を容易にすることを目的として当該株式会社に係る広告、宣伝又は調査を行う業務その他当該株式会社に対する投資者の評価を高めることに資する業務 -/
  | «株式会社に対する投資者の評価を高める業務»
  /-- 第二項第二十二号: 有価証券に関連する情報の提供又は助言（第十九号及び前号に掲げる業務に該当するものを除く。） -/
  | «有価証券に関連する情報の提供又は助言»
  /-- 第二項第二十三号: 民法第六百六十七条第一項に規定する組合契約又は商法第五百三十五条に規定する匿名組合契約の締結の媒介、取次ぎ又は代理を行う業務（有価証券関連業に該当するものを除く。） -/
  | «組合契約の締結の媒介等»
  /-- 第二項第二十四号: 保険会社又は少額短期保険業者の保険業に係る業務の代理（第三号の四及び第三号の五に掲げる業務に該当するものを除く。） -/
  | «保険業に係る業務の代理»
  /-- 第二項第二十四号: 保険会社又は少額短期保険業者の保険業に係る事務の代行 -/
  | «保険業に係る事務の代行»
  /-- 第二項第二十六号: 保険事故その他の保険契約に係る事項の調査を行う業務 -/
  | «保険事故等の調査»
  /-- 第二項第二十七号: 保険募集又は保険媒介業務を行う者の教育を行う業務 -/
  | «保険募集等を行う者の教育»
  /-- 第二項第二十八号: 老人福祉施設等（老人福祉法第五条の三に規定する老人福祉施設及び同法第二十九条第一項に規定する有料老人ホーム）に関する役務その他老人、身体障害者等の福祉に関する役務の提供を行う業務 -/
  | «老人福祉等の役務の提供»
  /-- 第二項第二十九号: 健康の維持若しくは増進のための運動を行う施設又は温泉を利用して健康の維持若しくは増進を図るための施設の運営を行う業務 -/
  | «健康の維持増進のための施設の運営»
  /-- 第二項第三十号: 事故その他の危険の発生の防止若しくは危険の発生に伴う損害の防止若しくは軽減を図るため、又は危険の発生に伴う損害の規模等を評価するための調査、分析又は助言を行う業務 -/
  | «危険の防止等のための調査分析又は助言»
  /-- 第二項第三十一号: 健康、福祉又は医療に関する調査、分析又は助言を行う業務 -/
  | «健康福祉医療に関する調査分析又は助言»
  /-- 第二項第三十二号: 主として保険持株会社、少額短期保険持株会社、子会社対象会社に該当する会社（保険会社等に限る。）又は保険募集人の業務に関する電子計算機のプログラムの設計、作成又は販売（プログラムの販売に伴い必要となる附属機器の販売を含む。）を行う業務及び計算受託業務 -/
  | «保険会社等のプログラムの作成等及び計算受託»
  /-- 第二項第三十三号: 自動車修理業者等のあつせん又は紹介に関する業務 -/
  | «自動車修理業者等のあつせん又は紹介»
  /-- 第二項第三十四号: 保険契約者からの保険事故に関する報告の取次ぎを行う業務又は保険契約に関し相談に応ずる業務 -/
  | «保険事故の報告の取次ぎ又は保険契約の相談»
  /-- 第二項第三十五号: 財産の管理に関する業務（第十七条の三第二項第三十五号括弧書の信託財産と同じ種類の財産につき同じ方法により管理を行うものに限り、第三号に掲げる業務に該当するものを除く。）及び当該財産の管理に関する業務に係る代理事務 -/
  | «財産の管理に関する業務»
  /-- 第二項第三十六号: 金融機関の信託業務の兼営等に関する法律第一条第一項第四号から第七号までに掲げる業務（範囲の限定及び除外は第十七条の三第二項第三十六号括弧書による。） -/
  | «兼営法第一条第一項第四号から第七号までの業務»
  /-- 第二項第三十七号: 信託を引き受ける場合におけるその財産（不動産を除く。）の評価に関する業務 -/
  | «信託財産の評価»
  /-- 第二項第十二号: 次に掲げる行為により他の国内の会社その他の団体に対しその事業に必要な資金を供給する業務。引数は、
  供給の手段とする行為。 -/
  | «事業に必要な資金を供給する業務»
      («資金を供給する行為» : List «第十七条の三_資金を供給する行為»)
  /-- 第一項第二十五号・第二項第三十八号・第三項第二号・第四項第二号・第五項第二号: 金融庁長官が定める業務。 -/
  | «金融庁長官が定める業務» («金融庁長官が定める業務の別» : «第十七条の三_金融庁長官が定める業務の別»)
  deriving Repr, DecidableEq
attribute [provision "17_3/1/1", term "不動産（原則として、自らを子会社とする銀行又はその子会社から取得し、又は賃借した事業用不動産に限る。）の賃貸" en "leasing of real property (in principle limited to business real property acquired or leased from the bank having it as a subsidiary or that bank's subsidiaries)"] «銀行法施行規則».«第十七条の三_業務の記述».«不動産の賃貸»
attribute [provision "17_3/1/1", term "不動産若しくはそれに付随する設備の保守、点検その他の管理" en "maintenance, inspection and other management of real property or equipment attached to it"] «銀行法施行規則».«第十七条の三_業務の記述».«不動産等の管理»
attribute [provision "17_3/1/2", term "福利厚生に関する事務を行う業務" en "business of administering welfare"] «銀行法施行規則».«第十七条の三_業務の記述».«福利厚生に関する事務»
attribute [provision "17_3/1/3", term "物品の購入又は管理を行う業務" en "business of purchasing or managing goods"] «銀行法施行規則».«第十七条の三_業務の記述».«物品の購入又は管理»
attribute [provision "17_3/1/4", term "書類の印刷又は製本を行う業務" en "business of printing or binding papers"] «銀行法施行規則».«第十七条の三_業務の記述».«書類の印刷又は製本»
attribute [provision "17_3/1/5", term "広告、宣伝、調査、情報の分析又は情報の提供を行う業務" en "business of advertising, publicity, research, analysis of information or provision of information"] «銀行法施行規則».«第十七条の三_業務の記述».«広告宣伝調査情報の分析又は提供»
attribute [provision "17_3/1/6", term "自動車の運行又は保守、点検その他の管理を行う業務" en "business of operating, or maintaining, inspecting and otherwise managing, automobiles"] «銀行法施行規則».«第十七条の三_業務の記述».«自動車の運行又は管理»
attribute [provision "17_3/1/7", term "現金自動支払機その他の金融庁長官が別に定める機械（以下「現金自動支払機等」という。）の保守、点検その他の管理を行う業務" en "business of maintaining, inspecting and otherwise managing automated teller machines and other machines separately specified by the Commissioner (\"automated teller machines, etc.\")"] «銀行法施行規則».«第十七条の三_業務の記述».«現金自動支払機等の管理»
attribute [provision "17_3/1/8", term "葉書又は封書の作成又は発送を行う業務" en "business of preparing or sending postcards or sealed letters"] «銀行法施行規則».«第十七条の三_業務の記述».«勧誘等の葉書又は封書の作成又は発送»
attribute [provision "17_3/1/9", term "財産の評価、当該担保の目的となつている財産の管理その他当該財産に関し必要となる事務を行う業務" en "business of appraising property, managing property that is the object of that security and other affairs necessary for that property"] «銀行法施行規則».«第十七条の三_業務の記述».«担保財産の評価又は管理»
attribute [provision "17_3/1/10", term "財産（不動産を除く。）の売買の代理又は媒介を行う業務" en "business of acting as agent or intermediary for the sale and purchase of property (excluding real property)"] «銀行法施行規則».«第十七条の三_業務の記述».«担保財産の売買の代理又は媒介»
attribute [provision "17_3/1/11", term "相談に応ずる業務又は当該資金の貸付けに係る事務の取次ぎその他当該資金の貸付けに関し必要となる事務を行う業務" en "business of giving consultation, or of acting as intermediary for affairs relating to those loans and other affairs necessary for them"] «銀行法施行規則».«第十七条の三_業務の記述».«消費者向け貸付けに関する相談又は事務»
attribute [provision "17_3/1/12", term "外国為替取引、信用状若しくは旅行小切手に関する業務又は輸出入その他の対外取引のため直接必要な資金に関する貸付け、手形の割引、債務の保証若しくは手形の引受けに関し必要となる事務を行う業務" en "business of affairs necessary for foreign exchange transactions, business concerning letters of credit or traveler's checks, or loans, discounting of bills, guarantee of obligations or acceptance of bills concerning funds directly necessary for external transactions"] «銀行法施行規則».«第十七条の三_業務の記述».«外国為替取引等に関する事務»
attribute [provision "17_3/1/13", term "事務に係る計算を行う業務" en "business of calculation relating to affairs"] «銀行法施行規則».«第十七条の三_業務の記述».«事務に係る計算»
attribute [provision "17_3/1/14", term "文書、証票その他の書類の作成、整理、保管、発送又は配送を行う業務" en "business of preparing, organizing, keeping, sending or delivering documents, vouchers and other papers"] «銀行法施行規則».«第十七条の三_業務の記述».«書類の作成整理保管発送又は配送»
attribute [provision "17_3/1/15", term "顧客との間の事務の取次ぎを行う業務" en "business of acting as intermediary for affairs with customers"] «銀行法施行規則».«第十七条の三_業務の記述».«顧客との間の事務の取次ぎ»
attribute [provision "17_3/1/17", term "電子計算機に関する事務を行う業務（電子計算機を使用することにより機能するシステムの設計、開発若しくは保守又はプログラムの設計、作成、販売（プログラムの販売に伴い必要となる附属機器の販売を含む。）若しくは保守を行う業務を含む。）" en "business of affairs concerning computers (including designing, developing or maintaining systems functioning by computers, or designing, creating, selling (including ancillary equipment) or maintaining programs)"] «銀行法施行規則».«第十七条の三_業務の記述».«電子計算機に関する事務»
attribute [provision "17_3/1/18", term "教育又は研修を行う業務" en "business of education or training"] «銀行法施行規則».«第十七条の三_業務の記述».«教育又は研修»
attribute [provision "17_3/1/19", term "現金、小切手、手形又は有価証券の輸送を行う業務" en "business of transporting cash, checks, bills or securities"] «銀行法施行規則».«第十七条の三_業務の記述».«現金等の輸送»
attribute [provision "17_3/1/20", term "現金、小切手、手形又は証書の集配を行う業務" en "business of collecting and delivering cash, checks, bills or certificates"] «銀行法施行規則».«第十七条の三_業務の記述».«主要な取引先に対する集配»
attribute [provision "17_3/1/21", term "当該他の事業者等の業務に係る有価証券の受渡しを行う業務" en "business of delivering and receiving securities relating to the business of those other business operators, etc."] «銀行法施行規則».«第十七条の三_業務の記述».«主要な取引先との有価証券の受渡し»
attribute [provision "17_3/1/22", term "現金、小切手、手形又は有価証券を整理し、その金額若しくは枚数を確認し、又は一時的にその保管を行う業務" en "business of sorting cash, checks, bills or securities, confirming their amounts or numbers, or temporarily keeping them"] «銀行法施行規則».«第十七条の三_業務の記述».«現金等の整理確認又は保管»
attribute [provision "17_3/1/23", term "投資を行う業務" en "business of investing"] «銀行法施行規則».«第十七条の三_業務の記述».«親保険会社のための投資»
attribute [provision "17_3/1/24", term "当該親銀行等のために当該債権の担保の目的となつている財産を適正な価格で購入し、並びに購入した財産の所有及び管理その他当該財産に関し必要となる事務を行う業務" en "business of purchasing at a fair price, for the parent bank, etc., property that is the object of security for the claims, and of owning and managing the purchased property and other affairs necessary for it"] «銀行法施行規則».«第十七条の三_業務の記述».«親銀行等のための担保財産の購入及び管理»
attribute [provision "17_3/2/1", term "代理又は媒介" en "agency or intermediation"] «銀行法施行規則».«第十七条の三_業務の記述».«銀行等の業務の代理又は媒介»
attribute [provision "17_3/2/1_2", term "代理又は媒介" en "agency or intermediation"] «銀行法施行規則».«第十七条の三_業務の記述».«協同組合等の信用事業の代理又は媒介»
attribute [provision "17_3/2/1_3", term "銀行業を営む外国の会社の業務の代理又は媒介" en "agency or intermediation of the business of a foreign company carrying on banking business"] «銀行法施行規則».«第十七条の三_業務の記述».«外国銀行の業務の代理又は媒介»
attribute [provision "17_3/2/1_4", term "資金移動業の代理又は媒介" en "agency or intermediation of funds transfer business"] «銀行法施行規則».«第十七条の三_業務の記述».«資金移動業の代理又は媒介»
attribute [provision "17_3/2/1_5", term "電子決済手段関連業務" en "electronic payment instruments-related business"] «銀行法施行規則».«第十七条の三_業務の記述».«電子決済手段関連業務»
attribute [provision "17_3/2/1_6", term "電子決済手段・暗号資産サービス仲介業" en "electronic payment instruments and crypto-asset service intermediary business"] «銀行法施行規則».«第十七条の三_業務の記述».«電子決済手段暗号資産サービス仲介業»
attribute [provision "17_3/2/1_7", term "信託契約代理業" en "trust agreement agency business"] «銀行法施行規則».«第十七条の三_業務の記述».«信託契約代理業»
attribute [provision "17_3/2/1_8", term "受託する契約の締結の代理又は媒介" en "agency or intermediation of the conclusion of contracts to undertake"] «銀行法施行規則».«第十七条の三_業務の記述».«信託業務の受託契約の締結の代理又は媒介»
attribute [provision "17_3/2/2", term "金銭の貸付け又は金銭の貸借の媒介" en "lending of money or intermediation of loans of money"] «銀行法施行規則».«第十七条の三_業務の記述».«金銭の貸付け又は貸借の媒介»
attribute [provision "17_3/2/2_2", term "金銭の貸付け以外の取引に係る業務であつて、金銭の貸付けと同視すべきもの" en "business relating to transactions other than lending of money that should be regarded as lending of money"] «銀行法施行規則».«第十七条の三_業務の記述».«金銭の貸付けと同視すべき取引に係る業務»
attribute [provision "17_3/2/2_3", term "電子決済等代行業" en "electronic payment agency services"] «銀行法施行規則».«第十七条の三_業務の記述».«電子決済等代行業に係る業務»
attribute [provision "17_3/2/3_2", term "債権管理回収業に関する特別措置法（平成十年法律第百二十六号）第二条第二項に規定する債権管理回収業及び同法第十二条各号に掲げる業務" en "claim management and collection business prescribed in Article 2(2) of the Act on Special Measures Concerning Claim Management and Collection Businesses and the business listed in the items of Article 12 of that Act"] «銀行法施行規則».«第十七条の三_業務の記述».«債権管理回収業等»
attribute [provision "17_3/2/3_3", term "確定拠出年金運営管理業又は同法第六十一条第一項各号に掲げる事務を行う業務" en "defined contribution pension plan management or business of the affairs listed in the items of Article 61(1) of that Act"] «銀行法施行規則».«第十七条の三_業務の記述».«確定拠出年金運営管理業等»
attribute [provision "17_3/2/3_4", term "保険業法第二条第二十六項に規定する保険募集" en "insurance solicitation prescribed in Article 2(26) of the Insurance Business Act"] «銀行法施行規則».«第十七条の三_業務の記述».«保険募集»
attribute [provision "17_3/2/3_5", term "金融サービスの提供及び利用環境の整備等に関する法律第十一条第三項に規定する保険媒介業務" en "insurance intermediary business prescribed in Article 11(3) of the Act on the Provision of Financial Services and the Development of the Usage Environment"] «銀行法施行規則».«第十七条の三_業務の記述».«保険媒介業務»
attribute [provision "17_3/2/4", term "金融商品取引法第二条第八項第七号、第十三号及び第十五号に掲げる行為" en "acts listed in Article 2(8)(vii), (xiii) and (xv) of the Financial Instruments and Exchange Act"] «銀行法施行規則».«第十七条の三_業務の記述».«金融商品取引法第二条第八項第七号等の行為»
attribute [provision "17_3/2/6", term "商品投資顧問業" en "commodity investment advisory business"] «銀行法施行規則».«第十七条の三_業務の記述».«商品投資顧問業»
attribute [provision "17_3/2/7", term "交付（当該販売業者又は当該役務提供事業者以外の者を通じた当該販売業者又は当該役務提供事業者への交付を含む。）をする業務" en "business of delivery (including delivery to the seller or service provider through a person other than them)"] «銀行法施行規則».«第十七条の三_業務の記述».«カード等による代金の交付»
attribute [provision "17_3/2/8", term "当該利用者から当該金額を受領する業務" en "business of receiving that amount from the user"] «銀行法施行規則».«第十七条の三_業務の記述».«カード等によらない代金の交付»
attribute [provision "17_3/2/9", term "自家型前払式支払手段を発行する業務若しくは同条第五項に規定する第三者型前払式支払手段を発行する業務又はこれらの手段を販売する業務" en "business of issuing own-business prepaid payment instruments or third-party business prepaid payment instruments under paragraph 5 of that Article, or selling those instruments"] «銀行法施行規則».«第十七条の三_業務の記述».«前払式支払手段の発行又は販売»
attribute [provision "17_3/2/11", term "機械類その他の物件を使用させる業務" en "business of letting others use machinery and other goods"] «銀行法施行規則».«第十七条の三_業務の記述».«物件を使用させる業務»
attribute [provision "17_3/2/13", term "投資信託委託会社又は資産運用会社として行う業務" en "business carried on as an investment trust management company or asset management company"] «銀行法施行規則».«第十七条の三_業務の記述».«投資信託委託会社又は資産運用会社としての業務»
attribute [provision "17_3/2/14", term "投資助言業務又は投資一任契約" en "investment advisory business or discretionary investment contracts"] «銀行法施行規則».«第十七条の三_業務の記述».«投資助言業務又は投資一任契約に係る業務»
attribute [provision "17_3/2/14_2", term "他人のため金銭その他の財産の運用（その指図を含む。）を行う業務" en "business of managing money and other property for others (including giving instructions)"] «銀行法施行規則».«第十七条の三_業務の記述».«投信法施行令資産への投資としての運用»
attribute [provision "17_3/2/14_3", term "事業の譲渡、合併、会社の分割、株式交換、株式移転若しくは株式交付に関する相談に応じ、又はこれらに関し仲介を行う業務" en "business of giving consultation on, or acting as intermediary for, business transfers, mergers, company splits, share exchanges, share transfers or share deliveries"] «銀行法施行規則».«第十七条の三_業務の記述».«事業の譲渡等に関する相談又は仲介»
attribute [provision "17_3/2/16", term "調査又は研究を行う業務" en "business of research or study"] «銀行法施行規則».«第十七条の三_業務の記述».«金融経済の調査又は研究»
attribute [provision "17_3/2/17", term "相談に応ずる業務" en "business of giving consultation"] «銀行法施行規則».«第十七条の三_業務の記述».«個人の財産形成に関する相談»
attribute [provision "17_3/2/18", term "データの処理を行う業務及びこれらのデータの伝送役務を提供する業務" en "business of processing data and of providing transmission services for that data"] «銀行法施行規則».«第十七条の三_業務の記述».«金融機関等のデータ処理及び伝送»
attribute [provision "17_3/2/18_2", term "電子計算機のプログラムの設計、作成若しくは販売（プログラムの販売に伴い必要となる附属機器の販売を含む。）を行う業務及び計算受託業務" en "business of designing, creating or selling computer programs (including ancillary equipment) and computation services"] «銀行法施行規則».«第十七条の三_業務の記述».«金融機関等のプログラムの作成等及び計算受託»
attribute [provision "17_3/2/18_3", term "掛金又は給付金等の計算に関する業務及び書類等の作成又は授受に関する業務" en "business concerning calculation of contributions or benefits and business concerning preparation or delivery of documents"] «銀行法施行規則».«第十七条の三_業務の記述».«確定給付企業年金等の計算等»
attribute [provision "17_3/2/18_5", term "電子債権記録業" en "electronic monetary claim recording business"] «銀行法施行規則».«第十七条の三_業務の記述».«電子債権記録業»
attribute [provision "17_3/2/19", term "当該有価証券に関する事務の取次ぎを行う業務" en "business of acting as intermediary for affairs concerning those securities"] «銀行法施行規則».«第十七条の三_業務の記述».«有価証券に関する事務の取次ぎ»
attribute [provision "17_3/2/20", term "顧客の代理" en "acting as agent of customers"] «銀行法施行規則».«第十七条の三_業務の記述».«有価証券に関する顧客の代理»
attribute [provision "17_3/2/21", term "当該株式会社に係る広告、宣伝又は調査を行う業務その他当該株式会社に対する投資者の評価を高めることに資する業務" en "business of advertising, publicity or research concerning that stock company and other business contributing to raising investors' evaluation of it"] «銀行法施行規則».«第十七条の三_業務の記述».«株式会社に対する投資者の評価を高める業務»
attribute [provision "17_3/2/22", term "有価証券に関連する情報の提供又は助言" en "provision of information or advice related to securities"] «銀行法施行規則».«第十七条の三_業務の記述».«有価証券に関連する情報の提供又は助言»
attribute [provision "17_3/2/23", term "民法第六百六十七条第一項に規定する組合契約又は商法第五百三十五条に規定する匿名組合契約の締結の媒介、取次ぎ又は代理を行う業務" en "business of intermediation, brokerage or agency for the conclusion of partnership contracts under Article 667(1) of the Civil Code or silent partnership contracts under Article 535 of the Commercial Code"] «銀行法施行規則».«第十七条の三_業務の記述».«組合契約の締結の媒介等»
attribute [provision "17_3/2/24", term "業務の代理" en "agency for business"] «銀行法施行規則».«第十七条の三_業務の記述».«保険業に係る業務の代理»
attribute [provision "17_3/2/24", term "事務の代行" en "performance of affairs on another's behalf"] «銀行法施行規則».«第十七条の三_業務の記述».«保険業に係る事務の代行»
attribute [provision "17_3/2/26", term "調査を行う業務" en "business of investigation"] «銀行法施行規則».«第十七条の三_業務の記述».«保険事故等の調査»
attribute [provision "17_3/2/27", term "教育を行う業務" en "business of education"] «銀行法施行規則».«第十七条の三_業務の記述».«保険募集等を行う者の教育»
attribute [provision "17_3/2/28", term "役務の提供を行う業務" en "business of providing services"] «銀行法施行規則».«第十七条の三_業務の記述».«老人福祉等の役務の提供»
attribute [provision "17_3/2/29", term "施設の運営を行う業務" en "business of operating facilities"] «銀行法施行規則».«第十七条の三_業務の記述».«健康の維持増進のための施設の運営»
attribute [provision "17_3/2/30", term "調査、分析又は助言を行う業務" en "business of research, analysis or advice"] «銀行法施行規則».«第十七条の三_業務の記述».«危険の防止等のための調査分析又は助言»
attribute [provision "17_3/2/31", term "調査、分析又は助言を行う業務" en "business of research, analysis or advice"] «銀行法施行規則».«第十七条の三_業務の記述».«健康福祉医療に関する調査分析又は助言»
attribute [provision "17_3/2/32", term "電子計算機のプログラムの設計、作成又は販売（プログラムの販売に伴い必要となる附属機器の販売を含む。）を行う業務及び計算受託業務" en "business of designing, creating or selling computer programs (including ancillary equipment) and computation services"] «銀行法施行規則».«第十七条の三_業務の記述».«保険会社等のプログラムの作成等及び計算受託»
attribute [provision "17_3/2/33", term "あつせん又は紹介に関する業務" en "business concerning arrangement or introduction"] «銀行法施行規則».«第十七条の三_業務の記述».«自動車修理業者等のあつせん又は紹介»
attribute [provision "17_3/2/34", term "報告の取次ぎを行う業務又は保険契約に関し相談に応ずる業務" en "business of relaying reports or of giving consultation on insurance contracts"] «銀行法施行規則».«第十七条の三_業務の記述».«保険事故の報告の取次ぎ又は保険契約の相談»
attribute [provision "17_3/2/35", term "財産の管理に関する業務" en "business concerning management of property"] «銀行法施行規則».«第十七条の三_業務の記述».«財産の管理に関する業務»
attribute [provision "17_3/2/36", term "金融機関の信託業務の兼営等に関する法律第一条第一項第四号から第七号までに掲げる業務" en "business listed in Article 1(1)(iv) to (vii) of the Act on Concurrent Operation of Trust Business by Financial Institutions"] «銀行法施行規則».«第十七条の三_業務の記述».«兼営法第一条第一項第四号から第七号までの業務»
attribute [provision "17_3/2/37", term "評価に関する業務" en "business concerning appraisal"] «銀行法施行規則».«第十七条の三_業務の記述».«信託財産の評価»
attribute [provision "17_3/2/12", term "その事業に必要な資金を供給する業務" en "business of supplying funds necessary for their business"] «銀行法施行規則».«第十七条の三_業務の記述».«事業に必要な資金を供給する業務»
attribute [provision "17_3", term "金融庁長官が定める業務" en "business specified by the Commissioner of the Financial Services Agency"] «銀行法施行規則».«第十七条の三_業務の記述».«金融庁長官が定める業務»

/-- 第十七条の三の判断に必要な、会社の営む業務に関する事実。業務を営む者は法第二条、子会社・保険会社・信託兼営銀行等は
法第十六条の二、法第十条第二項・第十一条第四号の業務は各条、事業者等・経営相談等業務・労働者派遣事業は第十三条の二の五の
事実による。 -/
@[provision "17_3", situation]
structure «第十七条の三の事実» extends «第十六条の二の事実», «第十一条の事実», «第十三条の二の五の事実»,
    «銀行業務等の事実» where
  /-- 当該業務が当てはまる各号の記述（括弧書の除外は考慮しないで、当てはまるものをすべて挙げる。）。 -/
  «第十七条の三_業務が該当する記述» : Ref «銀行法».«業務» → List «第十七条の三_業務の記述»
  /-- 第一項第二十六号・第二項第三十九号: 当該業務が附帯する業務（附帯する業務でなければ空。すべてを挙げる。）。 -/
  «第十七条の三_附帯の対象である業務» : Ref «銀行法».«業務» → List (Ref «銀行法».«業務»)
  /-- 第二項第三号・第二十三号: 当該業務が有価証券関連業に該当するか。 -/
  «第十七条の三_有価証券関連業に該当する» : Ref «銀行法».«業務» → Bool
  /-- 第二項第三号: 当該業務がその他金融庁長官の定める業務に該当するか（委任事項）。 -/
  «第十七条の三_第二項第三号の金融庁長官の定める業務に該当する» : Ref «銀行法».«業務» → Bool
  /-- 第二項第三十五号: 当該業務が、その受託する信託財産と同じ種類の財産につき業務方法書に規定する信託財産の管理の
  方法と同じ方法により管理を行うものである受託者（すべてを挙げる。）。 -/
  «第十七条の三_同じ種類の財産につき同じ方法により管理を行う信託財産の受託者» :
    Ref «銀行法».«業務» → List (Ref «民法».«人»)
  /-- 第二項第三十六号: その者（信託専門会社等）が信託兼営銀行に相当するものであるか（判断）。 -/
  «第十七条の三_信託兼営銀行に相当するものである» : Ref «民法».«人» → Bool
  /-- 17_3/1/1 括弧書: 当該業務について、原則として、自らを子会社とする銀行又はその子会社から取得し、又は賃借した事業用不動産。 -/
  «第十七条の三_原則として自らを子会社とする銀行又はその子会社から取得し又は賃借した事業用不動産である» : Ref «銀行法».«業務» → Bool
  /-- 17_3/1/7 括弧書: 当該業務について、現金自動支払機その他の金融庁長官が別に定める機械。 -/
  «第十七条の三_現金自動支払機その他の金融庁長官が別に定める機械である» : Ref «銀行法».«業務» → Bool
  /-- 17_3/1/10 括弧書: 当該業務について、他の事業者等が資金の貸付けその他の信用供与に係る債権の回収のために担保権を実行する必要がある場合に。 -/
  «第十七条の三_債権の回収のために担保権を実行する必要がある場合に行う» : Ref «銀行法».«業務» → Bool
  /-- 17_3/1/10 括弧書: 当該業務について、不動産。 -/
  «第十七条の三_売買の対象である財産が不動産である» : Ref «銀行法».«業務» → Bool
  /-- 17_3/1/11 括弧書: 当該業務について、住宅の購入に必要な資金の貸付けその他の消費者に対する資金の貸付け。 -/
  «第十七条の三_住宅の購入に必要な資金の貸付けその他の消費者に対する資金の貸付けである» : Ref «銀行法».«業務» → Bool
  /-- 17_3/1/24 括弧書: 当該業務について、資金の貸付けその他の信用供与に係る債権の回収のために担保権を実行する必要がある場合に。 -/
  «第十七条の三_親銀行等が担保権を実行する必要がある場合に行う» : Ref «銀行法».«業務» → Bool
  /-- 17_3/1/24 括弧書: 当該業務について、適正な価格で購入し。 -/
  «第十七条の三_適正な価格で購入する» : Ref «銀行法».«業務» → Bool
  /-- 17_3/2/1_3 括弧書: 当該業務について、国内において営む場合。 -/
  «第十七条の三_国内において営む» : Ref «銀行法».«業務» → Bool
  /-- 17_3/2/1_3 括弧書: 当該業務について、有価証券の保護預り、顧客からの指図に基づく有価証券の取引に関する決済、当該保管している有価証券に係る利金等の授受、指図に基づく当該保管している有価証券の第三者への貸付け若しくは当該保管している有価証券の指図に基づく権利の行使又はこれらに附帯する業務の媒介。 -/
  «第十七条の三_有価証券の保護預り等又はこれらに附帯する業務の媒介である» : Ref «銀行法».«業務» → Bool
  /-- 17_3/2/1_6 括弧書: 当該業務について、同項に規定する暗号資産仲介行為に係る業務。 -/
  «第十七条の三_暗号資産仲介行為に係る業務である» : Ref «銀行法».«業務» → Bool
  /-- 17_3/2/1_7 括弧書: 当該業務について、金融機関の信託業務の兼営等に関する法律施行令第三条第二号及び金融機関の信託業務の兼営等に関する法律施行規則第三条第一項第二号に掲げる業務に該当する。 -/
  «第十七条の三_兼営法施行令第三条第二号又は兼営法施行規則第三条第一項第二号に掲げる業務に該当する» : Ref «銀行法».«業務» → Bool
  /-- 17_3/2/1_8 括弧書: 当該業務について、金融機関の信託業務の兼営等に関する法律施行令第三条第三号及び金融機関の信託業務の兼営等に関する法律施行規則第三条第一項第三号から第五号までに掲げる業務に該当する。 -/
  «第十七条の三_兼営法施行令第三条第三号又は兼営法施行規則第三条第一項第三号から第五号までに掲げる業務に該当する» : Ref «銀行法».«業務» → Bool
  /-- 17_3/2/2 括弧書: 当該業務について、業として行う。 -/
  «第十七条の三_業として行う» : Ref «銀行法».«業務» → Bool
  /-- 17_3/2/2_2 括弧書: 当該業務について、宗教上の規律の制約により利息を受領することが禁じられて。 -/
  «第十七条の三_宗教上の規律の制約により利息を受領することが禁じられている» : Ref «銀行法».«業務» → Bool
  /-- 17_3/2/2_2 括弧書: 当該業務について、当該取引が金銭の貸付け以外の取引であることにつき宗教上の規律について専門的な知見を有する者により構成される合議体の判定に基づき行われる。 -/
  «第十七条の三_合議体の判定に基づき行われる» : Ref «銀行法».«業務» → Bool
  /-- 17_3/2/3_2 括弧書: 当該業務について、同条第二号に規定する業務を行う場合。 -/
  «第十七条の三_債権管理回収業法第十二条第二号に規定する業務である» : Ref «銀行法».«業務» → Bool
  /-- 17_3/2/3_2 括弧書: 当該業務について、金融庁長官の定める基準を全て満たす。 -/
  «第十七条の三_金融庁長官の定める基準を全て満たす» : Ref «銀行法».«業務» → Bool
  /-- 17_3/2/4 括弧書: 当該業務について、暗号等資産の価値等の分析に基づく投資判断に基づいて財産の運用を行う。 -/
  «第十七条の三_暗号等資産の価値等の分析に基づく投資判断に基づいて財産の運用を行う» : Ref «銀行法».«業務» → Bool
  /-- 17_3/2/11 括弧書: 当該業務について、金融庁長官が定める基準により主として法第十条第二項第十八号に掲げる業務が行われる。 -/
  «第十七条の三_金融庁長官が定める基準により主として法第十条第二項第十八号に掲げる業務が行われる» : Ref «銀行法».«業務» → Bool
  /-- 17_3/2/12 括弧書: 当該業務について、他の国内の会社その他の団体に対し。 -/
  «第十七条の三_供給先が国内の会社その他の団体である» : Ref «銀行法».«業務» → Bool
  /-- 17_3/2/12/4 括弧書: 当該業務について、株式等に係る配当を受け取ること又は株式等に係る売却益を得ることを目的として。 -/
  «第十七条の三_株式等の取得が配当又は売却益を得ることを目的とする» : Ref «銀行法».«業務» → Bool
  /-- 17_3/2/12/6 括弧書: 当該業務について、イからホまでに掲げるいずれかの行為を行うことを目的とする。 -/
  «第十七条の三_組合契約等の締結がイからホまでの行為を行うことを目的とする» : Ref «銀行法».«業務» → Bool
  /-- 17_3/2/14 括弧書: 当該業務について、暗号等資産の価値等の分析に基づく投資判断の全部又は一部を一任される。 -/
  «第十七条の三_投資判断の全部又は一部を一任される» : Ref «銀行法».«業務» → Bool
  /-- 17_3/2/36 括弧書: 当該業務について、当該信託専門会社等が信託業法第二十一条第二項の承認を受けた業務に係るもの。 -/
  «第十七条の三_信託専門会社等が信託業法第二十一条第二項の承認を受けた業務に係る» : Ref «銀行法».«業務» → Bool
  /-- 17_3/2/36 括弧書: 当該業務について、金融機関の信託業務の兼営等に関する法律施行令第三条第三号並びに金融機関の信託業務の兼営等に関する法律施行規則第三条第一項第三号及び第四号に掲げる業務に該当する。 -/
  «第十七条の三_兼営法施行令第三条第三号又は兼営法施行規則第三条第一項第三号若しくは第四号に掲げる業務に該当する» : Ref «銀行法».«業務» → Bool
attribute [provision "17_3", term "次に掲げるもの" en "the following"] «銀行法施行規則».«第十七条の三の事実».«第十七条の三_業務が該当する記述»
attribute [provision "17_3/1/26", term "附帯する" en "is incidental to"] «銀行法施行規則».«第十七条の三の事実».«第十七条の三_附帯の対象である業務»
attribute [provision "17_3/2/3", term "有価証券関連業" en "securities-related business"] «銀行法施行規則».«第十七条の三の事実».«第十七条の三_有価証券関連業に該当する»
attribute [provision "17_3/2/3", term "金融庁長官の定める業務" en "business specified by the Commissioner of the Financial Services Agency"] «銀行法施行規則».«第十七条の三の事実».«第十七条の三_第二項第三号の金融庁長官の定める業務に該当する»
attribute [provision "17_3/2/35", term "受託する信託財産と同じ種類の財産につき業務方法書に規定する信託財産の管理の方法と同じ方法により管理を行う" en "undertakes trust property of the same kind and manages it by the same method as prescribed in the statement of business procedures"] «銀行法施行規則».«第十七条の三の事実».«第十七条の三_同じ種類の財産につき同じ方法により管理を行う信託財産の受託者»
attribute [provision "17_3/2/36", term "信託兼営銀行に相当するもの" en "equivalent of a trust bank"] «銀行法施行規則».«第十七条の三の事実».«第十七条の三_信託兼営銀行に相当するものである»
attribute [provision "17_3/1/1", term "原則として、自らを子会社とする銀行又はその子会社から取得し、又は賃借した事業用不動産" en "in principle, business-use real estate acquired or leased from the bank of which it is a subsidiary or from a subsidiary of that bank" status "open"] «銀行法施行規則».«第十七条の三の事実».«第十七条の三_原則として自らを子会社とする銀行又はその子会社から取得し又は賃借した事業用不動産である»
attribute [provision "17_3/1/7", term "現金自動支払機その他の金融庁長官が別に定める機械" en "automated teller machines and other machines separately specified by the Commissioner of the Financial Services Agency" status "delegated"] «銀行法施行規則».«第十七条の三の事実».«第十七条の三_現金自動支払機その他の金融庁長官が別に定める機械である»
attribute [provision "17_3/1/10", term "他の事業者等が資金の貸付けその他の信用供与に係る債権の回収のために担保権を実行する必要がある場合に" en "where another business operator, etc. needs to enforce a security interest to recover a claim relating to a loan of funds or other extension of credit"] «銀行法施行規則».«第十七条の三の事実».«第十七条の三_債権の回収のために担保権を実行する必要がある場合に行う»
attribute [provision "17_3/1/10", term "不動産" en "real estate"] «銀行法施行規則».«第十七条の三の事実».«第十七条の三_売買の対象である財産が不動産である»
attribute [provision "17_3/1/11", term "住宅の購入に必要な資金の貸付けその他の消費者に対する資金の貸付け" en "loans of funds necessary for purchasing housing and other loans of funds to consumers"] «銀行法施行規則».«第十七条の三の事実».«第十七条の三_住宅の購入に必要な資金の貸付けその他の消費者に対する資金の貸付けである»
attribute [provision "17_3/1/24", term "資金の貸付けその他の信用供与に係る債権の回収のために担保権を実行する必要がある場合に" en "where it needs to enforce a security interest to recover a claim relating to a loan of funds or other extension of credit"] «銀行法施行規則».«第十七条の三の事実».«第十七条の三_親銀行等が担保権を実行する必要がある場合に行う»
attribute [provision "17_3/1/24", term "適正な価格で購入し" en "purchases at a fair price" status "open"] «銀行法施行規則».«第十七条の三の事実».«第十七条の三_適正な価格で購入する»
attribute [provision "17_3/2/1_3", term "国内において営む場合" en "where carried on in Japan"] «銀行法施行規則».«第十七条の三の事実».«第十七条の三_国内において営む»
attribute [provision "17_3/2/1_3", term "有価証券の保護預り、顧客からの指図に基づく有価証券の取引に関する決済、当該保管している有価証券に係る利金等の授受、指図に基づく当該保管している有価証券の第三者への貸付け若しくは当該保管している有価証券の指図に基づく権利の行使又はこれらに附帯する業務の媒介" en "intermediation of safekeeping of securities, settlement of securities transactions on customer instructions, receipt and payment of interest etc. on the securities in custody, lending of those securities to third parties on instructions or exercise of rights on those securities on instructions, or of business incidental thereto"] «銀行法施行規則».«第十七条の三の事実».«第十七条の三_有価証券の保護預り等又はこれらに附帯する業務の媒介である»
attribute [provision "17_3/2/1_6", term "同項に規定する暗号資産仲介行為に係る業務" en "business relating to crypto-asset intermediary acts prescribed in that paragraph"] «銀行法施行規則».«第十七条の三の事実».«第十七条の三_暗号資産仲介行為に係る業務である»
attribute [provision "17_3/2/1_7", term "金融機関の信託業務の兼営等に関する法律施行令第三条第二号及び金融機関の信託業務の兼営等に関する法律施行規則第三条第一項第二号に掲げる業務に該当する" en "falls under the business listed in Article 3(ii) of the Order for Enforcement of the Act on Engagement in Trust Business by Financial Institutions and Article 3(1)(ii) of its Regulation"] «銀行法施行規則».«第十七条の三の事実».«第十七条の三_兼営法施行令第三条第二号又は兼営法施行規則第三条第一項第二号に掲げる業務に該当する»
attribute [provision "17_3/2/1_8", term "金融機関の信託業務の兼営等に関する法律施行令第三条第三号及び金融機関の信託業務の兼営等に関する法律施行規則第三条第一項第三号から第五号までに掲げる業務に該当する" en "falls under the business listed in Article 3(iii) of the Order for Enforcement of the Act on Engagement in Trust Business by Financial Institutions and Article 3(1)(iii) to (v) of its Regulation"] «銀行法施行規則».«第十七条の三の事実».«第十七条の三_兼営法施行令第三条第三号又は兼営法施行規則第三条第一項第三号から第五号までに掲げる業務に該当する»
attribute [provision "17_3/2/2", term "業として行う" en "carried on as a business"] «銀行法施行規則».«第十七条の三の事実».«第十七条の三_業として行う»
attribute [provision "17_3/2/2_2", term "宗教上の規律の制約により利息を受領することが禁じられて" en "receipt of interest is prohibited by religious rules"] «銀行法施行規則».«第十七条の三の事実».«第十七条の三_宗教上の規律の制約により利息を受領することが禁じられている»
attribute [provision "17_3/2/2_2", term "当該取引が金銭の貸付け以外の取引であることにつき宗教上の規律について専門的な知見を有する者により構成される合議体の判定に基づき行われる" en "conducted based on a determination by a council of persons with expert knowledge of religious rules that the transaction is not a loan of money"] «銀行法施行規則».«第十七条の三の事実».«第十七条の三_合議体の判定に基づき行われる»
attribute [provision "17_3/2/3_2", term "同条第二号に規定する業務を行う場合" en "where carrying on the business prescribed in item (ii) of that Article"] «銀行法施行規則».«第十七条の三の事実».«第十七条の三_債権管理回収業法第十二条第二号に規定する業務である»
attribute [provision "17_3/2/3_2", term "金融庁長官の定める基準を全て満たす" en "satisfies all the criteria specified by the Commissioner of the Financial Services Agency" status "delegated"] «銀行法施行規則».«第十七条の三の事実».«第十七条の三_金融庁長官の定める基準を全て満たす»
attribute [provision "17_3/2/4", term "暗号等資産の価値等の分析に基づく投資判断に基づいて財産の運用を行う" en "manages property based on investment judgments based on analysis of the value etc. of crypto-assets etc."] «銀行法施行規則».«第十七条の三の事実».«第十七条の三_暗号等資産の価値等の分析に基づく投資判断に基づいて財産の運用を行う»
attribute [provision "17_3/2/11", term "金融庁長官が定める基準により主として法第十条第二項第十八号に掲げる業務が行われる" en "the business listed in Article 10(2)(xviii) of the Act is mainly carried on under the criteria specified by the Commissioner of the Financial Services Agency" status "delegated"] «銀行法施行規則».«第十七条の三の事実».«第十七条の三_金融庁長官が定める基準により主として法第十条第二項第十八号に掲げる業務が行われる»
attribute [provision "17_3/2/12", term "他の国内の会社その他の団体に対し" en "to other domestic companies and other organizations"] «銀行法施行規則».«第十七条の三の事実».«第十七条の三_供給先が国内の会社その他の団体である»
attribute [provision "17_3/2/12/4", term "株式等に係る配当を受け取ること又は株式等に係る売却益を得ることを目的として" en "for the purpose of receiving dividends on shares etc. or obtaining capital gains on shares etc."] «銀行法施行規則».«第十七条の三の事実».«第十七条の三_株式等の取得が配当又は売却益を得ることを目的とする»
attribute [provision "17_3/2/12/6", term "イからホまでに掲げるいずれかの行為を行うことを目的とする" en "for the purpose of any of the acts listed in (a) to (e)"] «銀行法施行規則».«第十七条の三の事実».«第十七条の三_組合契約等の締結がイからホまでの行為を行うことを目的とする»
attribute [provision "17_3/2/14", term "暗号等資産の価値等の分析に基づく投資判断の全部又は一部を一任される" en "is entrusted with all or part of investment judgments based on analysis of the value etc. of crypto-assets etc."] «銀行法施行規則».«第十七条の三の事実».«第十七条の三_投資判断の全部又は一部を一任される»
attribute [provision "17_3/2/36", term "当該信託専門会社等が信託業法第二十一条第二項の承認を受けた業務に係るもの" en "relates to business for which the trust company etc. has obtained approval under Article 21(2) of the Trust Business Act"] «銀行法施行規則».«第十七条の三の事実».«第十七条の三_信託専門会社等が信託業法第二十一条第二項の承認を受けた業務に係る»
attribute [provision "17_3/2/36", term "金融機関の信託業務の兼営等に関する法律施行令第三条第三号並びに金融機関の信託業務の兼営等に関する法律施行規則第三条第一項第三号及び第四号に掲げる業務に該当する" en "falls under the business listed in Article 3(iii) of the Order for Enforcement of the Act on Engagement in Trust Business by Financial Institutions and Article 3(1)(iii) and (iv) of its Regulation"] «銀行法施行規則».«第十七条の三の事実».«第十七条の三_兼営法施行令第三条第三号又は兼営法施行規則第三条第一項第三号若しくは第四号に掲げる業務に該当する»

/-- 第一項各号・第二項第十四号の三: 業務の相手方が他の事業者等である（業務を営む者以外の者で、事業者等であるもの）。 -/
@[provision "17_3/1", term "他の事業者等" en "other business operators, etc."]
def «第十七条の三_他の事業者等のための業務» (w : «第十七条の三の事実») (u : Ref «銀行法».«業務») : Prop :=
  w.«第十三条の二の五_業務の相手方» u ≠ w.«業務を営む者» u ∧
  «第十三条の二の五_事業者等» w.«to第十三条の二の五の事実» u (w.«第十三条の二の五_業務の相手方» u)

instance (w : «第十七条の三の事実») (u : Ref «銀行法».«業務») :
    Decidable («第十七条の三_他の事業者等のための業務» w u) := by
  unfold «第十七条の三_他の事業者等のための業務»; infer_instance

/-- 第一項第二十六号・第二項第三十九号: 業務 u が附帯する業務のうち、u を営む者が営むもの（「当該各号に掲げる業務を
営む者が営むものに限る」）。 -/
@[provision "17_3/1/26", term "当該各号に掲げる業務を営む者が営むもの" en "what is carried on by the person carrying on the business listed in those items"]
def «第十七条の三_附帯の対象となる業務» (w : «第十七条の三の事実») (u : Ref «銀行法».«業務») :
    List (Ref «銀行法».«業務») :=
  (w.«第十七条の三_附帯の対象である業務» u).filter (fun m => w.«業務を営む者» m == w.«業務を営む者» u)

/-! ## 第一項（従属業務） -/

/-- 第一項第二十三号: 保険会社 p が、会社 c を子会社とする保険会社である（自らを子会社とする保険会社）。 -/
@[provision "17_3/1/23", term "自らを子会社とする保険会社" en "insurance company having it as a subsidiary"]
def «第十七条の三_自らを子会社とする保険会社» (w : «第十七条の三の事実») (c p : Ref «民法».«人») : Prop :=
  «保険会社» w.«to第十六条の二の事実» p ∧ «子会社» w.«to子会社の事実» p c

instance (w : «第十七条の三の事実») (c p : Ref «民法».«人») :
    Decidable («第十七条の三_自らを子会社とする保険会社» w c p) := by
  unfold «第十七条の三_自らを子会社とする保険会社»; infer_instance

/-- 第一項第二十四号: p が銀行、長期信用銀行又は保険会社である。 -/
@[provision "17_3/1/24", term "銀行、長期信用銀行又は保険会社" en "bank, long-term credit bank or insurance company"]
def «第十七条の三第一項第二十四号_銀行長期信用銀行又は保険会社» (w : «第十七条の三の事実») (p : Ref «民法».«人») :
    Prop :=
  «銀行» w.«to銀行の事実» p ∨ «長期信用銀行» w.«to第十六条の二の事実» p ∨
    «保険会社» w.«to第十六条の二の事実» p

instance (w : «第十七条の三の事実») (p : Ref «民法».«人») :
    Decidable («第十七条の三第一項第二十四号_銀行長期信用銀行又は保険会社» w p) := by
  unfold «第十七条の三第一項第二十四号_銀行長期信用銀行又は保険会社»; infer_instance

/-- 第一項第二十四号: p が会社 c の親銀行等（自らを子会社とする銀行、その子会社である銀行、長期信用銀行又は保険会社）
である。 -/
@[provision "17_3/1/24", term "自らを子会社とする銀行、その子会社である銀行、長期信用銀行又は保険会社（以下この号において「親銀行等」という" en "a bank having it as a subsidiary, or a bank, long-term credit bank or insurance company that is a subsidiary of that bank (\"parent bank, etc.\")"]
def «第十七条の三第一項第二十四号_親銀行等» (w : «第十七条の三の事実») (c p : Ref «民法».«人») : Prop :=
  «第十七条の三第一項第二十四号_銀行長期信用銀行又は保険会社» w p ∧
    («子会社» w.«to子会社の事実» p c ∨
      ∃ b ∈ w.«この状況の人», «銀行» w.«to銀行の事実» b ∧
        «子会社» w.«to子会社の事実» b c ∧ «子会社» w.«to子会社の事実» b p)

instance (w : «第十七条の三の事実») (c p : Ref «民法».«人») :
    Decidable («第十七条の三第一項第二十四号_親銀行等» w c p) := by
  unfold «第十七条の三第一項第二十四号_親銀行等»; infer_instance

/-- 第一項第一号: 他の事業者等のための不動産（原則として、自らを子会社とする銀行又はその子会社から取得し、又は賃借した事業用不動産に限る。）の賃貸を行う業務。 -/
@[provision "17_3/1/1", term "他の事業者等のための不動産（原則として、自らを子会社とする銀行又はその子会社から取得し、又は賃借した事業用不動産に限る。）の賃貸" "を行う業務" en "business of leasing real property for other business operators, etc. (in principle limited to business real property acquired or leased from the bank having it as a subsidiary or that bank's subsidiaries)"]
def «第十七条の三第一項第一号の不動産の賃貸の業務» (w : «第十七条の三の事実») (u : Ref «銀行法».«業務») : Prop :=
  «第十七条の三_他の事業者等のための業務» w u ∧
    .«不動産の賃貸» ∈ w.«第十七条の三_業務が該当する記述» u ∧ w.«第十七条の三_原則として自らを子会社とする銀行又はその子会社から取得し又は賃借した事業用不動産である» u = true

instance (w : «第十七条の三の事実») (u : Ref «銀行法».«業務») : Decidable («第十七条の三第一項第一号の不動産の賃貸の業務» w u) := by
  unfold «第十七条の三第一項第一号の不動産の賃貸の業務»; infer_instance

/-- 第一項第一号: 他の事業者等の所有する不動産若しくはそれに付随する設備の保守、点検その他の管理を行う業務。 -/
@[provision "17_3/1/1", term "他の事業者等の所有する不動産若しくはそれに付随する設備の保守、点検その他の管理を行う業務" en "business of maintenance, inspection and other management of real property owned by other business operators, etc. or equipment attached to it"]
def «第十七条の三第一項第一号の不動産等の管理の業務» (w : «第十七条の三の事実») (u : Ref «銀行法».«業務») : Prop :=
  «第十七条の三_他の事業者等のための業務» w u ∧
    .«不動産等の管理» ∈ w.«第十七条の三_業務が該当する記述» u

instance (w : «第十七条の三の事実») (u : Ref «銀行法».«業務») : Decidable («第十七条の三第一項第一号の不動産等の管理の業務» w u) := by
  unfold «第十七条の三第一項第一号の不動産等の管理の業務»; infer_instance

/-- 第一項第一号: 他の事業者等のための不動産（原則として、自らを子会社とする銀行又はその子会社から取得し、又は賃借した事業用不動産に限る。）の賃貸を行う業務又は他の事業者等の所有する不動産若しくはそれに付随する設備の保守、点検その他の管理を行う業務。 -/
@[provision "17_3/1/1", term "他の事業者等のための不動産（原則として、自らを子会社とする銀行又はその子会社から取得し、又は賃借した事業用不動産に限る。）の賃貸又は他の事業者等の所有する不動産若しくはそれに付随する設備の保守、点検その他の管理を行う業務" en "business of leasing real property for other business operators, etc. (in principle limited to business real property acquired or leased from the bank having it as a subsidiary or that bank's subsidiaries) or of maintenance, inspection and other management of real property owned by other business operators, etc. or equipment attached to it"]
def «第十七条の三第一項第一号の業務» (w : «第十七条の三の事実») (u : Ref «銀行法».«業務») : Prop :=
  «第十七条の三第一項第一号の不動産の賃貸の業務» w u ∨ «第十七条の三第一項第一号の不動産等の管理の業務» w u

instance (w : «第十七条の三の事実») (u : Ref «銀行法».«業務») : Decidable («第十七条の三第一項第一号の業務» w u) := by
  unfold «第十七条の三第一項第一号の業務»; infer_instance

/-- 第一項第二号: 他の事業者等の役員又は職員のための福利厚生に関する事務を行う業務。 -/
@[provision "17_3/1/2", term "他の事業者等の役員又は職員のための福利厚生に関する事務を行う業務" en "business of administering welfare for officers or employees of other business operators, etc."]
def «第十七条の三第一項第二号の業務» (w : «第十七条の三の事実») (u : Ref «銀行法».«業務») : Prop :=
  «第十七条の三_他の事業者等のための業務» w u ∧
    .«福利厚生に関する事務» ∈ w.«第十七条の三_業務が該当する記述» u

instance (w : «第十七条の三の事実») (u : Ref «銀行法».«業務») : Decidable («第十七条の三第一項第二号の業務» w u) := by
  unfold «第十七条の三第一項第二号の業務»; infer_instance

/-- 第一項第三号: 他の事業者等の事務の用に供する物品の購入又は管理を行う業務。 -/
@[provision "17_3/1/3", term "他の事業者等の事務の用に供する物品の購入又は管理を行う業務" en "business of purchasing or managing goods used for the affairs of other business operators, etc."]
def «第十七条の三第一項第三号の業務» (w : «第十七条の三の事実») (u : Ref «銀行法».«業務») : Prop :=
  «第十七条の三_他の事業者等のための業務» w u ∧
    .«物品の購入又は管理» ∈ w.«第十七条の三_業務が該当する記述» u

instance (w : «第十七条の三の事実») (u : Ref «銀行法».«業務») : Decidable («第十七条の三第一項第三号の業務» w u) := by
  unfold «第十七条の三第一項第三号の業務»; infer_instance

/-- 第一項第四号: 他の事業者等の事務に係る文書、証票その他の書類の印刷又は製本を行う業務。 -/
@[provision "17_3/1/4", term "他の事業者等の事務に係る文書、証票その他の書類の印刷又は製本を行う業務" en "business of printing or binding documents, vouchers and other papers relating to the affairs of other business operators, etc."]
def «第十七条の三第一項第四号の業務» (w : «第十七条の三の事実») (u : Ref «銀行法».«業務») : Prop :=
  «第十七条の三_他の事業者等のための業務» w u ∧
    .«書類の印刷又は製本» ∈ w.«第十七条の三_業務が該当する記述» u

instance (w : «第十七条の三の事実») (u : Ref «銀行法».«業務») : Decidable («第十七条の三第一項第四号の業務» w u) := by
  unfold «第十七条の三第一項第四号の業務»; infer_instance

/-- 第一項第九号: 他の事業者等の行う資金の貸付けその他の信用供与に係る債権の担保の目的となる財産の評価、当該担保の目的となつている財産の管理その他当該財産に関し必要となる事務を行う業務。 -/
@[provision "17_3/1/9", term "他の事業者等の行う資金の貸付けその他の信用供与に係る債権の担保の目的となる財産の評価、当該担保の目的となつている財産の管理その他当該財産に関し必要となる事務を行う業務" en "business of appraising property that is the object of security for claims relating to loans of funds and other extensions of credit made by other business operators, etc., managing property that is the object of that security, and other affairs necessary for that property"]
def «第十七条の三第一項第九号の業務» (w : «第十七条の三の事実») (u : Ref «銀行法».«業務») : Prop :=
  «第十七条の三_他の事業者等のための業務» w u ∧
    .«担保財産の評価又は管理» ∈ w.«第十七条の三_業務が該当する記述» u

instance (w : «第十七条の三の事実») (u : Ref «銀行法».«業務») : Decidable («第十七条の三第一項第九号の業務» w u) := by
  unfold «第十七条の三第一項第九号の業務»; infer_instance

/-- 第一項第五号: 他の事業者等の業務に関する広告、宣伝、調査、情報の分析又は情報の提供を行う業務（第九号に掲げる業務に該当するものを除く。）。 -/
@[provision "17_3/1/5", term "他の事業者等の業務に関する広告、宣伝、調査、情報の分析又は情報の提供を行う業務（第九号に掲げる業務に該当するものを除く。）" en "business of advertising, publicity, research, analysis of information or provision of information concerning the business of other business operators, etc. (excluding what falls under the business listed in item 9)"]
def «第十七条の三第一項第五号の業務» (w : «第十七条の三の事実») (u : Ref «銀行法».«業務») : Prop :=
  unless' («第十七条の三_他の事業者等のための業務» w u ∧
    .«広告宣伝調査情報の分析又は提供» ∈ w.«第十七条の三_業務が該当する記述» u)
    («第十七条の三第一項第九号の業務» w u)

instance (w : «第十七条の三の事実») (u : Ref «銀行法».«業務») : Decidable («第十七条の三第一項第五号の業務» w u) := by
  unfold «第十七条の三第一項第五号の業務»; infer_instance

/-- 第一項第六号: 他の事業者等のための自動車の運行又は保守、点検その他の管理を行う業務。 -/
@[provision "17_3/1/6", term "他の事業者等のための自動車の運行又は保守、点検その他の管理を行う業務" en "business of operating, or maintaining, inspecting and otherwise managing, automobiles for other business operators, etc."]
def «第十七条の三第一項第六号の業務» (w : «第十七条の三の事実») (u : Ref «銀行法».«業務») : Prop :=
  «第十七条の三_他の事業者等のための業務» w u ∧
    .«自動車の運行又は管理» ∈ w.«第十七条の三_業務が該当する記述» u

instance (w : «第十七条の三の事実») (u : Ref «銀行法».«業務») : Decidable («第十七条の三第一項第六号の業務» w u) := by
  unfold «第十七条の三第一項第六号の業務»; infer_instance

/-- 第一項第七号: 他の事業者等の現金自動支払機その他の金融庁長官が別に定める機械（現金自動支払機等）の保守、点検その他の管理を行う業務。 -/
@[provision "17_3/1/7", term "他の事業者等の現金自動支払機その他の金融庁長官が別に定める機械（以下「現金自動支払機等」という。）の保守、点検その他の管理を行う業務" en "business of maintaining, inspecting and otherwise managing automated teller machines and other machines separately specified by the Commissioner of the Financial Services Agency (\"automated teller machines, etc.\") of other business operators, etc."]
def «第十七条の三第一項第七号の業務» (w : «第十七条の三の事実») (u : Ref «銀行法».«業務») : Prop :=
  «第十七条の三_他の事業者等のための業務» w u ∧
    .«現金自動支払機等の管理» ∈ w.«第十七条の三_業務が該当する記述» u ∧ w.«第十七条の三_現金自動支払機その他の金融庁長官が別に定める機械である» u = true

instance (w : «第十七条の三の事実») (u : Ref «銀行法».«業務») : Decidable («第十七条の三第一項第七号の業務» w u) := by
  unfold «第十七条の三第一項第七号の業務»; infer_instance

/-- 第一項第八号: 他の事業者等の業務に係る契約の締結についての勧誘又は当該契約の内容に係る説明を行う葉書又は封書の作成又は発送を行う業務。 -/
@[provision "17_3/1/8", term "他の事業者等の業務に係る契約の締結についての勧誘又は当該契約の内容に係る説明を行う葉書又は封書の作成又は発送を行う業務" en "business of preparing or sending postcards or sealed letters soliciting the conclusion of contracts relating to the business of other business operators, etc. or explaining the contents of those contracts"]
def «第十七条の三第一項第八号の業務» (w : «第十七条の三の事実») (u : Ref «銀行法».«業務») : Prop :=
  «第十七条の三_他の事業者等のための業務» w u ∧
    .«勧誘等の葉書又は封書の作成又は発送» ∈ w.«第十七条の三_業務が該当する記述» u

instance (w : «第十七条の三の事実») (u : Ref «銀行法».«業務») : Decidable («第十七条の三第一項第八号の業務» w u) := by
  unfold «第十七条の三第一項第八号の業務»; infer_instance

/-- 第一項第十号: 他の事業者等が資金の貸付けその他の信用供与に係る債権の回収のために担保権を実行する必要がある場合に、当該他の事業者等のために当該債権の担保の目的となつている財産（不動産を除く。）の売買の代理又は媒介を行う業務。 -/
@[provision "17_3/1/10", term "他の事業者等が資金の貸付けその他の信用供与に係る債権の回収のために担保権を実行する必要がある場合に、当該他の事業者等のために当該債権の担保の目的となつている財産（不動産を除く。）の売買の代理又は媒介を行う業務" en "business of acting as agent or intermediary for the sale and purchase of property (excluding real property) that is the object of security for claims, for other business operators, etc., where they need to enforce security interests to collect claims relating to loans of funds and other extensions of credit"]
def «第十七条の三第一項第十号の業務» (w : «第十七条の三の事実») (u : Ref «銀行法».«業務») : Prop :=
  «第十七条の三_他の事業者等のための業務» w u ∧
    .«担保財産の売買の代理又は媒介» ∈ w.«第十七条の三_業務が該当する記述» u ∧ w.«第十七条の三_債権の回収のために担保権を実行する必要がある場合に行う» u = true ∧ w.«第十七条の三_売買の対象である財産が不動産である» u = false

instance (w : «第十七条の三の事実») (u : Ref «銀行法».«業務») : Decidable («第十七条の三第一項第十号の業務» w u) := by
  unfold «第十七条の三第一項第十号の業務»; infer_instance

/-- 第一項第十一号: 他の事業者等の行う資金の貸付けに関し相談に応ずる業務又は当該資金の貸付けに係る事務の取次ぎその他当該資金の貸付けに関し必要となる事務を行う業務（資金の貸付けは住宅の購入に必要な資金の貸付けその他の消費者に対する資金の貸付けに限る。）。 -/
@[provision "17_3/1/11", term "他の事業者等の行う資金の貸付け（住宅の購入に必要な資金の貸付けその他の消費者に対する資金の貸付けに限る。）に関し相談に応ずる業務又は当該資金の貸付けに係る事務の取次ぎその他当該資金の貸付けに関し必要となる事務を行う業務" en "business of giving consultation on loans of funds made by other business operators, etc. (limited to loans of funds necessary for purchasing housing and other loans of funds to consumers), or of acting as intermediary for affairs relating to those loans and other affairs necessary for them"]
def «第十七条の三第一項第十一号の業務» (w : «第十七条の三の事実») (u : Ref «銀行法».«業務») : Prop :=
  «第十七条の三_他の事業者等のための業務» w u ∧
    .«消費者向け貸付けに関する相談又は事務» ∈ w.«第十七条の三_業務が該当する記述» u ∧ w.«第十七条の三_住宅の購入に必要な資金の貸付けその他の消費者に対する資金の貸付けである» u = true

instance (w : «第十七条の三の事実») (u : Ref «銀行法».«業務») : Decidable («第十七条の三第一項第十一号の業務» w u) := by
  unfold «第十七条の三第一項第十一号の業務»; infer_instance

/-- 第一項第十二号: 他の事業者等の行う外国為替取引、信用状若しくは旅行小切手に関する業務又は輸出入その他の対外取引のため直接必要な資金に関する貸付け、手形の割引、債務の保証若しくは手形の引受けに関し必要となる事務を行う業務。 -/
@[provision "17_3/1/12", term "他の事業者等の行う外国為替取引、信用状若しくは旅行小切手に関する業務又は輸出入その他の対外取引のため直接必要な資金に関する貸付け、手形の割引、債務の保証若しくは手形の引受けに関し必要となる事務を行う業務" en "business of affairs necessary for foreign exchange transactions, business concerning letters of credit or traveler's checks, or loans, discounting of bills, guarantee of obligations or acceptance of bills concerning funds directly necessary for exports, imports and other external transactions, of other business operators, etc."]
def «第十七条の三第一項第十二号の業務» (w : «第十七条の三の事実») (u : Ref «銀行法».«業務») : Prop :=
  «第十七条の三_他の事業者等のための業務» w u ∧
    .«外国為替取引等に関する事務» ∈ w.«第十七条の三_業務が該当する記述» u

instance (w : «第十七条の三の事実») (u : Ref «銀行法».«業務») : Decidable («第十七条の三第一項第十二号の業務» w u) := by
  unfold «第十七条の三第一項第十二号の業務»; infer_instance

/-- 第一項第十三号: 他の事業者等の事務に係る計算を行う業務。 -/
@[provision "17_3/1/13", term "他の事業者等の事務に係る計算を行う業務" en "business of calculation relating to the affairs of other business operators, etc."]
def «第十七条の三第一項第十三号の業務» (w : «第十七条の三の事実») (u : Ref «銀行法».«業務») : Prop :=
  «第十七条の三_他の事業者等のための業務» w u ∧
    .«事務に係る計算» ∈ w.«第十七条の三_業務が該当する記述» u

instance (w : «第十七条の三の事実») (u : Ref «銀行法».«業務») : Decidable («第十七条の三第一項第十三号の業務» w u) := by
  unfold «第十七条の三第一項第十三号の業務»; infer_instance

/-- 第一項第十四号: 他の事業者等の事務に係る文書、証票その他の書類の作成、整理、保管、発送又は配送を行う業務。 -/
@[provision "17_3/1/14", term "他の事業者等の事務に係る文書、証票その他の書類の作成、整理、保管、発送又は配送を行う業務" en "business of preparing, organizing, keeping, sending or delivering documents, vouchers and other papers relating to the affairs of other business operators, etc."]
def «第十七条の三第一項第十四号の業務» (w : «第十七条の三の事実») (u : Ref «銀行法».«業務») : Prop :=
  «第十七条の三_他の事業者等のための業務» w u ∧
    .«書類の作成整理保管発送又は配送» ∈ w.«第十七条の三_業務が該当する記述» u

instance (w : «第十七条の三の事実») (u : Ref «銀行法».«業務») : Decidable («第十七条の三第一項第十四号の業務» w u) := by
  unfold «第十七条の三第一項第十四号の業務»; infer_instance

/-- 第一項第十五号: 他の事業者等と当該他の事業者等の顧客との間の事務の取次ぎを行う業務。 -/
@[provision "17_3/1/15", term "他の事業者等と当該他の事業者等の顧客との間の事務の取次ぎを行う業務" en "business of acting as intermediary for affairs between other business operators, etc. and their customers"]
def «第十七条の三第一項第十五号の業務» (w : «第十七条の三の事実») (u : Ref «銀行法».«業務») : Prop :=
  «第十七条の三_他の事業者等のための業務» w u ∧
    .«顧客との間の事務の取次ぎ» ∈ w.«第十七条の三_業務が該当する記述» u

instance (w : «第十七条の三の事実») (u : Ref «銀行法».«業務») : Decidable («第十七条の三第一項第十五号の業務» w u) := by
  unfold «第十七条の三第一項第十五号の業務»; infer_instance

/-- 第一項第十六号: 労働者派遣事業の適正な運営の確保及び派遣労働者の保護等に関する法律第二条第三号に規定する労働者派遣事業（第十三条の二の五の定義による。）。 -/
@[provision "17_3/1/16", term "労働者派遣事業の適正な運営の確保及び派遣労働者の保護等に関する法律第二条第三号に規定する労働者派遣事業" en "worker dispatching business prescribed in Article 2(iii) of the Act on Securing the Proper Operation of Worker Dispatching Businesses and Protecting Dispatched Workers"]
def «第十七条の三第一項第十六号の業務» (w : «第十七条の三の事実») (u : Ref «銀行法».«業務») : Prop :=
  «第十三条の二の五_労働者派遣事業» w.«to第十三条の二の五の事実» u

instance (w : «第十七条の三の事実») (u : Ref «銀行法».«業務») : Decidable («第十七条の三第一項第十六号の業務» w u) := by
  unfold «第十七条の三第一項第十六号の業務»; infer_instance

/-- 第一項第十七号: 他の事業者等のために電子計算機に関する事務を行う業務（電子計算機を使用することにより機能するシステムの設計、開発若しくは保守又はプログラムの設計、作成、販売（プログラムの販売に伴い必要となる附属機器の販売を含む。）若しくは保守を行う業務を含む。）。 -/
@[provision "17_3/1/17", term "他の事業者等のために電子計算機に関する事務を行う業務（電子計算機を使用することにより機能するシステムの設計、開発若しくは保守又はプログラムの設計、作成、販売（プログラムの販売に伴い必要となる附属機器の販売を含む。）若しくは保守を行う業務を含む。）" en "business of affairs concerning computers for other business operators, etc. (including business of designing, developing or maintaining systems that function by using computers, or designing, creating, selling (including sale of ancillary equipment necessary for the sale of programs) or maintaining programs)"]
def «第十七条の三第一項第十七号の業務» (w : «第十七条の三の事実») (u : Ref «銀行法».«業務») : Prop :=
  «第十七条の三_他の事業者等のための業務» w u ∧
    .«電子計算機に関する事務» ∈ w.«第十七条の三_業務が該当する記述» u

instance (w : «第十七条の三の事実») (u : Ref «銀行法».«業務») : Decidable («第十七条の三第一項第十七号の業務» w u) := by
  unfold «第十七条の三第一項第十七号の業務»; infer_instance

/-- 第一項第十八号: 他の事業者等の役員又は職員に対する教育又は研修を行う業務。 -/
@[provision "17_3/1/18", term "他の事業者等の役員又は職員に対する教育又は研修を行う業務" en "business of educating or training officers or employees of other business operators, etc."]
def «第十七条の三第一項第十八号の業務» (w : «第十七条の三の事実») (u : Ref «銀行法».«業務») : Prop :=
  «第十七条の三_他の事業者等のための業務» w u ∧
    .«教育又は研修» ∈ w.«第十七条の三_業務が該当する記述» u

instance (w : «第十七条の三の事実») (u : Ref «銀行法».«業務») : Decidable («第十七条の三第一項第十八号の業務» w u) := by
  unfold «第十七条の三第一項第十八号の業務»; infer_instance

/-- 第一項第二十号: 他の事業者等の主要な取引先に対する現金、小切手、手形又は証書の集配を行う業務。 -/
@[provision "17_3/1/20", term "他の事業者等の主要な取引先に対する現金、小切手、手形又は証書の集配を行う業務" en "business of collecting and delivering cash, checks, bills or certificates to the major business partners of other business operators, etc."]
def «第十七条の三第一項第二十号の業務» (w : «第十七条の三の事実») (u : Ref «銀行法».«業務») : Prop :=
  «第十七条の三_他の事業者等のための業務» w u ∧
    .«主要な取引先に対する集配» ∈ w.«第十七条の三_業務が該当する記述» u

instance (w : «第十七条の三の事実») (u : Ref «銀行法».«業務») : Decidable («第十七条の三第一項第二十号の業務» w u) := by
  unfold «第十七条の三第一項第二十号の業務»; infer_instance

/-- 第一項第二十一号: 他の事業者等の主要な取引先との間で当該他の事業者等の業務に係る有価証券の受渡しを行う業務。 -/
@[provision "17_3/1/21", term "他の事業者等の主要な取引先との間で当該他の事業者等の業務に係る有価証券の受渡しを行う業務" en "business of delivering and receiving securities relating to the business of other business operators, etc. with their major business partners"]
def «第十七条の三第一項第二十一号の業務» (w : «第十七条の三の事実») (u : Ref «銀行法».«業務») : Prop :=
  «第十七条の三_他の事業者等のための業務» w u ∧
    .«主要な取引先との有価証券の受渡し» ∈ w.«第十七条の三_業務が該当する記述» u

instance (w : «第十七条の三の事実») (u : Ref «銀行法».«業務») : Decidable («第十七条の三第一項第二十一号の業務» w u) := by
  unfold «第十七条の三第一項第二十一号の業務»; infer_instance

/-- 第一項第十九号: 他の事業者等の現金、小切手、手形又は有価証券の輸送を行う業務（次号及び第二十一号に掲げる業務に該当するものを除く。）。 -/
@[provision "17_3/1/19", term "他の事業者等の現金、小切手、手形又は有価証券の輸送を行う業務（次号及び第二十一号に掲げる業務に該当するものを除く。）" en "business of transporting cash, checks, bills or securities of other business operators, etc. (excluding what falls under the business listed in the next item and item 21)"]
def «第十七条の三第一項第十九号の業務» (w : «第十七条の三の事実») (u : Ref «銀行法».«業務») : Prop :=
  unless' («第十七条の三_他の事業者等のための業務» w u ∧
    .«現金等の輸送» ∈ w.«第十七条の三_業務が該当する記述» u)
    («第十七条の三第一項第二十号の業務» w u ∨ «第十七条の三第一項第二十一号の業務» w u)

instance (w : «第十七条の三の事実») (u : Ref «銀行法».«業務») : Decidable («第十七条の三第一項第十九号の業務» w u) := by
  unfold «第十七条の三第一項第十九号の業務»; infer_instance

/-- 第一項第二十二号: 他の事業者等のために現金、小切手、手形又は有価証券を整理し、その金額若しくは枚数を確認し、又は一時的にその保管を行う業務。 -/
@[provision "17_3/1/22", term "他の事業者等のために現金、小切手、手形又は有価証券を整理し、その金額若しくは枚数を確認し、又は一時的にその保管を行う業務" en "business of sorting cash, checks, bills or securities, confirming their amounts or numbers, or temporarily keeping them, for other business operators, etc."]
def «第十七条の三第一項第二十二号の業務» (w : «第十七条の三の事実») (u : Ref «銀行法».«業務») : Prop :=
  «第十七条の三_他の事業者等のための業務» w u ∧
    .«現金等の整理確認又は保管» ∈ w.«第十七条の三_業務が該当する記述» u

instance (w : «第十七条の三の事実») (u : Ref «銀行法».«業務») : Decidable («第十七条の三第一項第二十二号の業務» w u) := by
  unfold «第十七条の三第一項第二十二号の業務»; infer_instance

/-- 第一項第二十三号: 自らを子会社とする保険会社のために投資を行う業務（業務の相手方が、業務を営む者を子会社とする保険会社である。）。 -/
@[provision "17_3/1/23", term "自らを子会社とする保険会社のために投資を行う業務" en "business of investing for the insurance company having it as a subsidiary"]
def «第十七条の三第一項第二十三号の業務» (w : «第十七条の三の事実») (u : Ref «銀行法».«業務») : Prop :=
  .«親保険会社のための投資» ∈ w.«第十七条の三_業務が該当する記述» u ∧
    «第十七条の三_自らを子会社とする保険会社» w (w.«業務を営む者» u) (w.«第十三条の二の五_業務の相手方» u)

instance (w : «第十七条の三の事実») (u : Ref «銀行法».«業務») : Decidable («第十七条の三第一項第二十三号の業務» w u) := by
  unfold «第十七条の三第一項第二十三号の業務»; infer_instance

/-- 第一項第二十四号: 自らを子会社とする銀行、その子会社である銀行、長期信用銀行又は保険会社（親銀行等）が資金の貸付けその他の信用供与に係る債権の回収のために担保権を実行する必要がある場合に、当該親銀行等のために当該債権の担保の目的となつている財産を適正な価格で購入し、並びに購入した財産の所有及び管理その他当該財産に関し必要となる事務を行う業務。 -/
@[provision "17_3/1/24", term "自らを子会社とする銀行、その子会社である銀行、長期信用銀行又は保険会社（以下この号において「親銀行等」という。）が資金の貸付けその他の信用供与に係る債権の回収のために担保権を実行する必要がある場合に、当該親銀行等のために当該債権の担保の目的となつている財産を適正な価格で購入し、並びに購入した財産の所有及び管理その他当該財産に関し必要となる事務を行う業務" en "business of purchasing at a fair price, for the parent bank, etc., property that is the object of security for claims where the parent bank, etc. needs to enforce security interests to collect claims relating to loans of funds and other extensions of credit, and of owning and managing the purchased property and other affairs necessary for it"]
def «第十七条の三第一項第二十四号の業務» (w : «第十七条の三の事実») (u : Ref «銀行法».«業務») : Prop :=
  (.«親銀行等のための担保財産の購入及び管理» ∈ w.«第十七条の三_業務が該当する記述» u ∧ w.«第十七条の三_親銀行等が担保権を実行する必要がある場合に行う» u = true ∧ w.«第十七条の三_適正な価格で購入する» u = true) ∧
    «第十七条の三第一項第二十四号_親銀行等» w (w.«業務を営む者» u) (w.«第十三条の二の五_業務の相手方» u)

instance (w : «第十七条の三の事実») (u : Ref «銀行法».«業務») : Decidable («第十七条の三第一項第二十四号の業務» w u) := by
  unfold «第十七条の三第一項第二十四号の業務»; infer_instance

/-- 第一項第二十五号: その他前各号に掲げる業務に準ずるものとして金融庁長官が定める業務（金融庁長官の定めに委ねられる。）。 -/
@[provision "17_3/1/25", term "その他前各号に掲げる業務に準ずるものとして金融庁長官が定める業務" en "business specified by the Commissioner as equivalent to those in paragraph 1" status "delegated"]
def «第十七条の三第一項第二十五号の業務» (w : «第十七条の三の事実») (u : Ref «銀行法».«業務») : Prop :=
  .«金融庁長官が定める業務» .«第一項第二十五号» ∈ w.«第十七条の三_業務が該当する記述» u

instance (w : «第十七条の三の事実») (u : Ref «銀行法».«業務») : Decidable («第十七条の三第一項第二十五号の業務» w u) := by
  unfold «第十七条の三第一項第二十五号の業務»; infer_instance

/-- 第一項第一号から第二十五号までに掲げる業務。 -/
@[provision "17_3/1/26", term "前各号に掲げる業務" en "business listed in the preceding items"]
def «第十七条の三第一項第一号から第二十五号までの業務» (w : «第十七条の三の事実») (u : Ref «銀行法».«業務») : Prop :=
  «第十七条の三第一項第一号の業務» w u ∨
  «第十七条の三第一項第二号の業務» w u ∨
  «第十七条の三第一項第三号の業務» w u ∨
  «第十七条の三第一項第四号の業務» w u ∨
  «第十七条の三第一項第五号の業務» w u ∨
  «第十七条の三第一項第六号の業務» w u ∨
  «第十七条の三第一項第七号の業務» w u ∨
  «第十七条の三第一項第八号の業務» w u ∨
  «第十七条の三第一項第九号の業務» w u ∨
  «第十七条の三第一項第十号の業務» w u ∨
  «第十七条の三第一項第十一号の業務» w u ∨
  «第十七条の三第一項第十二号の業務» w u ∨
  «第十七条の三第一項第十三号の業務» w u ∨
  «第十七条の三第一項第十四号の業務» w u ∨
  «第十七条の三第一項第十五号の業務» w u ∨
  «第十七条の三第一項第十六号の業務» w u ∨
  «第十七条の三第一項第十七号の業務» w u ∨
  «第十七条の三第一項第十八号の業務» w u ∨
  «第十七条の三第一項第十九号の業務» w u ∨
  «第十七条の三第一項第二十号の業務» w u ∨
  «第十七条の三第一項第二十一号の業務» w u ∨
  «第十七条の三第一項第二十二号の業務» w u ∨
  «第十七条の三第一項第二十三号の業務» w u ∨
  «第十七条の三第一項第二十四号の業務» w u ∨
  «第十七条の三第一項第二十五号の業務» w u

instance (w : «第十七条の三の事実») (u : Ref «銀行法».«業務») :
    Decidable («第十七条の三第一項第一号から第二十五号までの業務» w u) := by
  unfold «第十七条の三第一項第一号から第二十五号までの業務»; infer_instance

/-- 第一項第二十六号: 前各号に掲げる業務に附帯する業務（当該各号に掲げる業務を営む者が営むものに限る。）。 -/
@[provision "17_3/1/26", term "前各号に掲げる業務に附帯する業務（当該各号に掲げる業務を営む者が営むものに限る。）" en "business incidental to the business listed in the preceding items (limited to what is carried on by the person carrying on the business listed in those items)"]
def «第十七条の三第一項第二十六号の業務» (w : «第十七条の三の事実») (u : Ref «銀行法».«業務») : Prop :=
  ∃ m ∈ «第十七条の三_附帯の対象となる業務» w u, «第十七条の三第一項第一号から第二十五号までの業務» w m

instance (w : «第十七条の三の事実») (u : Ref «銀行法».«業務») :
    Decidable («第十七条の三第一項第二十六号の業務» w u) := by
  unfold «第十七条の三第一項第二十六号の業務»; infer_instance

/-- 第一項: 法第十六条の二第二項第一号に規定する内閣府令で定めるもの（従属業務）は、第一号から第二十六号までに掲げる
ものとする。 -/
@[provision "17_3/1", term "法第十六条の二第二項第一号に規定する内閣府令で定めるものは、次に掲げるものとする" en "what is specified by Cabinet Office Order under Article 16-2(2)(i) of the Act is the following", defines «銀行法».«従属業務»]
def «第十七条の三第一項の業務» (w : «第十七条の三の事実») (u : Ref «銀行法».«業務») : Prop :=
  «第十七条の三第一項第一号から第二十五号までの業務» w u ∨ «第十七条の三第一項第二十六号の業務» w u

instance (w : «第十七条の三の事実») (u : Ref «銀行法».«業務») : Decidable («第十七条の三第一項の業務» w u) := by
  unfold «第十七条の三第一項の業務»; infer_instance


/-! ## 第二項（金融関連業務） -/

/-- 第六項: 法第二条第十一項の規定は、第二項第三十五号及び第三十六号に規定する議決権について準用する。 -/
@[provision "17_3/6", term "法第二条第十一項の規定は、第二項第三十五号及び第三十六号に規定する議決権について準用する" en "Article 2(11) of the Act applies mutatis mutandis to the voting rights prescribed in items 35 and 36 of paragraph 2", entity]
structure «第十七条の三第六項の準用» where
  deriving Repr, DecidableEq

/-- 第六項: 法第二条第十一項の規定は、第二項第三十五号及び第三十六号に規定する議決権について準用する。「保有者たち」が、
会社 c の議決権（法第二条第十一項により保有する議決権に算入されるもの）を保有する。 -/
@[provision "17_3/6", term "第二項第三十五号及び第三十六号に規定する議決権" en "voting rights prescribed in items 35 and 36 of paragraph 2", applies "356AC0000000059:2/11"]
def «第十七条の三第六項_議決権を保有する» (w : «子会社の事実») («保有者たち» : List (Ref «民法».«人»))
    (c : Ref «民法».«人») : Prop :=
  «保有する議決権の数の合計» w «保有者たち» c > 0

instance (w : «子会社の事実») (hs : List (Ref «民法».«人»)) (c : Ref «民法».«人») :
    Decidable («第十七条の三第六項_議決権を保有する» w hs c) := by
  unfold «第十七条の三第六項_議決権を保有する»; infer_instance

-- PLACEHOLDER 357M50000040010:17_2/1 «第十七条の三_信託専門会社等»
-- 循環のため PLACEHOLDER のまま: 第十七条の二（Law.L357M50000040010.Art17_2）が本条を import している。
/-- 信託専門会社等（第十七条の二第一項: 法第十六条の二第一項第六号に規定する信託専門会社、同項第十一号ロに規定する
信託兼営銀行又は信託業を営む外国の会社）。第十七条の二は本条を import するため、法第十六条の二の定義で判断する。 -/
@[provision "17_3/2/35", term "信託専門会社等" en "trust company, etc."]
def «第十七条の三_信託専門会社等» (w : «第十六条の二の事実») (d : Ref «民法».«人») : Prop :=
  «信託専門会社» w d ∨ «信託兼営銀行» w d ∨ («外国の会社» w.«to人及び法人の事実» d ∧ «信託業を営む» w d)

instance (w : «第十六条の二の事実») (d : Ref «民法».«人») : Decidable («第十七条の三_信託専門会社等» w d) := by
  unfold «第十七条の三_信託専門会社等»; infer_instance

/-- 第二項第三十五号・第三十六号: p が、会社 c の議決権を保有する銀行又は銀行持株会社（これらの子会社が当該議決権を
保有する場合における当該銀行又は当該銀行持株会社を含む。）である。 -/
@[provision "17_3/2/35", term "当該業務を営む会社の議決権を保有する銀行若しくは銀行持株会社（これらの子会社が当該議決権を保有する場合における当該銀行又は当該銀行持株会社を含む。）" en "bank or bank holding company holding voting rights in the company carrying on that business (including the bank or bank holding company where their subsidiaries hold those voting rights)"]
def «第十七条の三第二項第三十五号_議決権を保有する銀行又は銀行持株会社» (w : «第十七条の三の事実»)
    (c p : Ref «民法».«人») : Prop :=
  («銀行» w.«to銀行の事実» p ∨ «銀行持株会社» w.«to持株会社の事実» p) ∧
    «第十七条の三第六項_議決権を保有する» w.«to子会社の事実» («当該銀行又はその子会社» w.«to子会社の事実» p) c

instance (w : «第十七条の三の事実») (c p : Ref «民法».«人») :
    Decidable («第十七条の三第二項第三十五号_議決権を保有する銀行又は銀行持株会社» w c p) := by
  unfold «第十七条の三第二項第三十五号_議決権を保有する銀行又は銀行持株会社»; infer_instance

/-- 第二項第三十五号括弧書: t が、会社 c の議決権を保有する銀行（当該銀行が信託兼営銀行である場合に限り、当該銀行の
子会社が当該議決権を保有する場合における当該銀行を含む。）、又は会社 c の議決権を保有する銀行若しくは銀行持株会社
（これらの子会社が当該議決権を保有する場合を含む。）が子会社とする信託専門会社等である（その受託する信託財産と同じ
種類の財産につき同じ方法により管理を行うものに限られる。）。 -/
@[provision "17_3/2/35", term "当該業務を営む会社の議決権を保有する銀行（当該銀行が信託兼営銀行である場合に限り、当該銀行の子会社が当該議決権を保有する場合における当該銀行を含む。）又は当該業務を営む会社の議決権を保有する銀行若しくは銀行持株会社（これらの子会社が当該議決権を保有する場合における当該銀行又は当該銀行持株会社を含む。）が子会社とする信託専門会社等" en "a bank holding voting rights in the company carrying on that business (including, only where it is a trust bank, the bank whose subsidiary holds them), or a trust company etc. made a subsidiary by a bank or bank holding company holding those voting rights (including where their subsidiaries hold them)"]
def «第十七条の三第二項第三十五号_受託者» (w : «第十七条の三の事実») (c t : Ref «民法».«人») : Prop :=
  («銀行» w.«to銀行の事実» t ∧
      («第十七条の三第六項_議決権を保有する» w.«to子会社の事実» [t] c ∨
        («当該銀行が信託兼営銀行である» w.«to第十六条の二の事実» t ∧
          «第十七条の三第六項_議決権を保有する» w.«to子会社の事実» («当該銀行又はその子会社» w.«to子会社の事実» t) c))) ∨
    («第十七条の三_信託専門会社等» w.«to第十六条の二の事実» t ∧
      ∃ p ∈ w.«この状況の人»,
        «第十七条の三第二項第三十五号_議決権を保有する銀行又は銀行持株会社» w c p ∧ «子会社» w.«to子会社の事実» p t)

instance (w : «第十七条の三の事実») (c t : Ref «民法».«人») :
    Decidable («第十七条の三第二項第三十五号_受託者» w c t) := by
  unfold «第十七条の三第二項第三十五号_受託者»; infer_instance

/-- 第二項第三十六号: 信託兼営銀行に相当するもの（判断）。 -/
@[provision "17_3/2/36", term "信託兼営銀行に相当するもの" en "equivalent of a trust bank" status "open"]
def «第十七条の三_信託兼営銀行に相当する» (w : «第十七条の三の事実») (t : Ref «民法».«人») : Prop :=
  w.«第十七条の三_信託兼営銀行に相当するものである» t = true

instance (w : «第十七条の三の事実») (t : Ref «民法».«人») : Decidable («第十七条の三_信託兼営銀行に相当する» w t) := by
  unfold «第十七条の三_信託兼営銀行に相当する»; infer_instance

/-- 第二項第三十六号括弧書: 会社 c の議決権を保有する銀行又は銀行持株会社（これらの子会社が当該議決権を保有する場合を
含む。）の子会社である信託専門会社等のうちに信託兼営銀行に相当するものがない場合（当該銀行が信託兼営銀行である場合を
除く。）。 -/
@[provision "17_3/2/36", term "当該業務を行う会社の議決権を保有する銀行又は銀行持株会社（これらの子会社が当該議決権を保有する場合における当該銀行又は当該銀行持株会社を含む。）の子会社である信託専門会社等のうちに信託兼営銀行に相当するものがない場合（当該銀行が信託兼営銀行である場合を除く。）" en "where none of the trust companies etc. that are subsidiaries of the bank or bank holding company holding voting rights in the company carrying on that business (including where their subsidiaries hold them) is equivalent to a trust bank (except where the bank is a trust bank)"]
def «第十七条の三第二項第三十六号_信託兼営銀行に相当するものがない場合» (w : «第十七条の三の事実»)
    (c : Ref «民法».«人») : Prop :=
  unless'
    (¬ ∃ t ∈ w.«この状況の人»,
      «第十七条の三_信託専門会社等» w.«to第十六条の二の事実» t ∧
      (∃ p ∈ w.«この状況の人»,
        «第十七条の三第二項第三十五号_議決権を保有する銀行又は銀行持株会社» w c p ∧ «子会社» w.«to子会社の事実» p t) ∧
      «第十七条の三_信託兼営銀行に相当する» w t)
    (∃ p ∈ w.«この状況の人»,
      «第十七条の三第二項第三十五号_議決権を保有する銀行又は銀行持株会社» w c p ∧
      «当該銀行が信託兼営銀行である» w.«to第十六条の二の事実» p)

instance (w : «第十七条の三の事実») (c : Ref «民法».«人») :
    Decidable («第十七条の三第二項第三十六号_信託兼営銀行に相当するものがない場合» w c) := by
  unfold «第十七条の三第二項第三十六号_信託兼営銀行に相当するものがない場合»; infer_instance

/-- 第二項第一号の七: 信託業法第二条第八項に規定する信託契約代理業（金融機関の信託業務の兼営等に関する法律施行令第三条第二号及び同法施行規則第三条第一項第二号に掲げる業務に該当するものを除く。）。 -/
@[provision "17_3/2/1_7", term "信託業法第二条第八項に規定する信託契約代理業（金融機関の信託業務の兼営等に関する法律施行令第三条第二号及び金融機関の信託業務の兼営等に関する法律施行規則第三条第一項第二号に掲げる業務に該当するものを除く。）" en "trust agreement agency business prescribed in Article 2(8) of the Trust Business Act (excluding what falls under the business listed in Article 3(ii) of the Order and Article 3(1)(ii) of the Regulation for Enforcement of the Act on Engagement in Trust Business by Financial Institutions)"]
def «第十七条の三第二項第一号の七の業務» (w : «第十七条の三の事実») (u : Ref «銀行法».«業務») : Prop :=
  .«信託契約代理業» ∈ w.«第十七条の三_業務が該当する記述» u ∧ w.«第十七条の三_兼営法施行令第三条第二号又は兼営法施行規則第三条第一項第二号に掲げる業務に該当する» u = false

instance (w : «第十七条の三の事実») (u : Ref «銀行法».«業務») : Decidable («第十七条の三第二項第一号の七の業務» w u) := by
  unfold «第十七条の三第二項第一号の七の業務»; infer_instance

/-- 第二項第一号: 銀行、長期信用銀行又は信用金庫、信用協同組合若しくは労働金庫（これらの法人をもつて組織する連合会を含む。）の業務（第一号の七に掲げる業務に該当するものを除く。）の代理又は媒介。 -/
@[provision "17_3/2/1", term "銀行、長期信用銀行又は信用金庫、信用協同組合若しくは労働金庫（これらの法人をもつて組織する連合会を含む。）の業務（第一号の七に掲げる業務に該当するものを除く。）の代理又は媒介" en "agency or intermediation of the business of a bank, long-term credit bank, shinkin bank, credit cooperative or labour bank (including federations of these corporations) (excluding what falls under the business listed in item 1-7)"]
def «第十七条の三第二項第一号の業務» (w : «第十七条の三の事実») (u : Ref «銀行法».«業務») : Prop :=
  unless' (.«銀行等の業務の代理又は媒介» ∈ w.«第十七条の三_業務が該当する記述» u)
    («第十七条の三第二項第一号の七の業務» w u)

instance (w : «第十七条の三の事実») (u : Ref «銀行法».«業務») : Decidable («第十七条の三第二項第一号の業務» w u) := by
  unfold «第十七条の三第二項第一号の業務»; infer_instance

/-- 第二項第一号の二: 農業協同組合若しくは農業協同組合連合会が行う農業協同組合法第十一条第二項に規定する信用事業、漁業協同組合若しくは漁業協同組合連合会若しくは水産加工業協同組合若しくは水産加工業協同組合連合会が行う水産業協同組合法第五十四条の二第二項に規定する信用事業又は農林中央金庫の業務の代理又は媒介（いずれも第一号の七に掲げる業務に該当するものを除く。）。 -/
@[provision "17_3/2/1_2", term "農業協同組合若しくは農業協同組合連合会が行う農業協同組合法第十一条第二項に規定する信用事業（第一号の七に掲げる業務に該当するものを除く。）、漁業協同組合若しくは漁業協同組合連合会若しくは水産加工業協同組合若しくは水産加工業協同組合連合会が行う水産業協同組合法第五十四条の二第二項に規定する信用事業（同号に掲げる業務に該当するものを除く。）又は農林中央金庫の業務（同号に掲げる業務に該当するものを除く。）の代理又は媒介" en "agency or intermediation of the credit business under Article 11(2) of the Agricultural Cooperatives Act carried on by an agricultural cooperative or federation (excluding what falls under item 1-7), of the credit business under Article 54-2(2) of the Fishery Cooperatives Act carried on by a fishery or fishery processing cooperative or federation (excluding what falls under that item), or of the business of the Norinchukin Bank (excluding what falls under that item)"]
def «第十七条の三第二項第一号の二の業務» (w : «第十七条の三の事実») (u : Ref «銀行法».«業務») : Prop :=
  unless' (.«協同組合等の信用事業の代理又は媒介» ∈ w.«第十七条の三_業務が該当する記述» u)
    («第十七条の三第二項第一号の七の業務» w u)

instance (w : «第十七条の三の事実») (u : Ref «銀行法».«業務») : Decidable («第十七条の三第二項第一号の二の業務» w u) := by
  unfold «第十七条の三第二項第一号の二の業務»; infer_instance

/-- 第二項第一号の三: 銀行業を営む外国の会社の業務の代理又は媒介（国内において営む場合にあつては、有価証券の保護預り、顧客からの指図に基づく有価証券の取引に関する決済、当該保管している有価証券に係る利金等の授受、指図に基づく当該保管している有価証券の第三者への貸付け若しくは当該保管している有価証券の指図に基づく権利の行使又はこれらに附帯する業務の媒介に限る。）。 -/
@[provision "17_3/2/1_3", term "銀行業を営む外国の会社の業務の代理又は媒介（国内において営む場合にあつては、有価証券の保護預り、顧客からの指図に基づく有価証券の取引に関する決済、当該保管している有価証券に係る利金等の授受、指図に基づく当該保管している有価証券の第三者への貸付け若しくは当該保管している有価証券の指図に基づく権利の行使又はこれらに附帯する業務の媒介に限る。）" en "agency or intermediation of the business of a foreign company carrying on banking business (where carried on in Japan, limited to intermediation of safe custody of securities, settlement of securities transactions on customer instructions, receipt and payment of interest etc. on securities held, lending of securities held to third parties or exercise of rights on instructions, or business incidental to these)"]
def «第十七条の三第二項第一号の三の業務» (w : «第十七条の三の事実») (u : Ref «銀行法».«業務») : Prop :=
  .«外国銀行の業務の代理又は媒介» ∈ w.«第十七条の三_業務が該当する記述» u ∧ (w.«第十七条の三_国内において営む» u = false ∨ w.«第十七条の三_有価証券の保護預り等又はこれらに附帯する業務の媒介である» u = true)

instance (w : «第十七条の三の事実») (u : Ref «銀行法».«業務») : Decidable («第十七条の三第二項第一号の三の業務» w u) := by
  unfold «第十七条の三第二項第一号の三の業務»; infer_instance

/-- 第二項第一号の四: 資金移動業者が営む資金移動業の代理又は媒介。 -/
@[provision "17_3/2/1_4", term "資金移動業者が営む資金移動業の代理又は媒介" en "agency or intermediation of funds transfer business carried on by a funds transfer service provider"]
def «第十七条の三第二項第一号の四の業務» (w : «第十七条の三の事実») (u : Ref «銀行法».«業務») : Prop :=
  .«資金移動業の代理又は媒介» ∈ w.«第十七条の三_業務が該当する記述» u

instance (w : «第十七条の三の事実») (u : Ref «銀行法».«業務») : Decidable («第十七条の三第二項第一号の四の業務» w u) := by
  unfold «第十七条の三第二項第一号の四の業務»; infer_instance

/-- 第二項第一号の五: 資金決済に関する法律第二条第十一項に規定する電子決済手段関連業務。 -/
@[provision "17_3/2/1_5", term "資金決済に関する法律第二条第十一項に規定する電子決済手段関連業務" en "electronic payment instruments-related business prescribed in Article 2(11) of the Payment Services Act"]
def «第十七条の三第二項第一号の五の業務» (w : «第十七条の三の事実») (u : Ref «銀行法».«業務») : Prop :=
  .«電子決済手段関連業務» ∈ w.«第十七条の三_業務が該当する記述» u

instance (w : «第十七条の三の事実») (u : Ref «銀行法».«業務») : Decidable («第十七条の三第二項第一号の五の業務» w u) := by
  unfold «第十七条の三第二項第一号の五の業務»; infer_instance

/-- 第二項第一号の六: 資金決済に関する法律第二条第十八項に規定する電子決済手段・暗号資産サービス仲介業（同項に規定する暗号資産仲介行為に係る業務に限る。）。 -/
@[provision "17_3/2/1_6", term "資金決済に関する法律第二条第十八項に規定する電子決済手段・暗号資産サービス仲介業（同項に規定する暗号資産仲介行為に係る業務に限る。）" en "electronic payment instruments and crypto-asset service intermediary business prescribed in Article 2(18) of the Payment Services Act (limited to business relating to crypto-asset intermediary acts prescribed in that paragraph)"]
def «第十七条の三第二項第一号の六の業務» (w : «第十七条の三の事実») (u : Ref «銀行法».«業務») : Prop :=
  .«電子決済手段暗号資産サービス仲介業» ∈ w.«第十七条の三_業務が該当する記述» u ∧ w.«第十七条の三_暗号資産仲介行為に係る業務である» u = true

instance (w : «第十七条の三の事実») (u : Ref «銀行法».«業務») : Decidable («第十七条の三第二項第一号の六の業務» w u) := by
  unfold «第十七条の三第二項第一号の六の業務»; infer_instance

/-- 第二項第一号の八: 信託業務を営む金融機関が営む金融機関の信託業務の兼営等に関する法律第一条第一項第三号から第七号までに掲げる業務（同法施行令第三条第三号及び同法施行規則第三条第一項第三号から第五号までに掲げる業務に該当するものを除く。）を受託する契約の締結の代理又は媒介。 -/
@[provision "17_3/2/1_8", term "信託業務を営む金融機関が営む金融機関の信託業務の兼営等に関する法律第一条第一項第三号から第七号までに掲げる業務（金融機関の信託業務の兼営等に関する法律施行令第三条第三号及び金融機関の信託業務の兼営等に関する法律施行規則第三条第一項第三号から第五号までに掲げる業務に該当するものを除く。）を受託する契約の締結の代理又は媒介" en "agency or intermediation of the conclusion of contracts to undertake the business listed in Article 1(1)(iii) to (vii) of the Act on Engagement in Trust Business by Financial Institutions carried on by a financial institution engaged in trust business (excluding what falls under Article 3(iii) of its Order and Article 3(1)(iii) to (v) of its Regulation)"]
def «第十七条の三第二項第一号の八の業務» (w : «第十七条の三の事実») (u : Ref «銀行法».«業務») : Prop :=
  .«信託業務の受託契約の締結の代理又は媒介» ∈ w.«第十七条の三_業務が該当する記述» u ∧ w.«第十七条の三_兼営法施行令第三条第三号又は兼営法施行規則第三条第一項第三号から第五号までに掲げる業務に該当する» u = false

instance (w : «第十七条の三の事実») (u : Ref «銀行法».«業務») : Decidable («第十七条の三第二項第一号の八の業務» w u) := by
  unfold «第十七条の三第二項第一号の八の業務»; infer_instance

/-- 第二項第二号: 金銭の貸付け又は金銭の貸借の媒介（手形の割引、売渡担保その他これらに類する方法によつてする金銭の交付又は当該方法によつてする金銭の授受の媒介を含む。）であつて業として行うもの（第一号から第一号の三までに掲げる業務に該当するものを除く。）。 -/
@[provision "17_3/2/2", term "金銭の貸付け又は金銭の貸借の媒介（手形の割引、売渡担保その他これらに類する方法によつてする金銭の交付又は当該方法によつてする金銭の授受の媒介を含む。）であつて業として行うもの（第一号から第一号の三までに掲げる業務に該当するものを除く。）" en "lending of money or intermediation of loans of money (including delivery of money by discounting of bills, sale by way of security or other similar methods, or intermediation of receipt and payment of money by those methods) carried on as a business (excluding what falls under the business listed in items 1 to 1-3)"]
def «第十七条の三第二項第二号の業務» (w : «第十七条の三の事実») (u : Ref «銀行法».«業務») : Prop :=
  unless' (.«金銭の貸付け又は貸借の媒介» ∈ w.«第十七条の三_業務が該当する記述» u ∧ w.«第十七条の三_業として行う» u = true)
    («第十七条の三第二項第一号の業務» w u ∨ «第十七条の三第二項第一号の二の業務» w u ∨ «第十七条の三第二項第一号の三の業務» w u)

instance (w : «第十七条の三の事実») (u : Ref «銀行法».«業務») : Decidable («第十七条の三第二項第二号の業務» w u) := by
  unfold «第十七条の三第二項第二号の業務»; infer_instance

/-- 第二項第二号の二: 金銭の貸付け以外の取引に係る業務であつて、金銭の貸付けと同視すべきもの（宗教上の規律の制約により利息を受領することが禁じられており、かつ、当該取引が金銭の貸付け以外の取引であることにつき宗教上の規律について専門的な知見を有する者により構成される合議体の判定に基づき行われるものに限る。）。 -/
@[provision "17_3/2/2_2", term "金銭の貸付け以外の取引に係る業務であつて、金銭の貸付けと同視すべきもの（宗教上の規律の制約により利息を受領することが禁じられており、かつ、当該取引が金銭の貸付け以外の取引であることにつき宗教上の規律について専門的な知見を有する者により構成される合議体の判定に基づき行われるものに限る。）" en "business relating to transactions other than lending of money that should be regarded as lending of money (limited to those where receipt of interest is prohibited by religious rules and that are carried out based on a determination by a council of experts in religious rules that the transaction is not lending of money)"]
def «第十七条の三第二項第二号の二の業務» (w : «第十七条の三の事実») (u : Ref «銀行法».«業務») : Prop :=
  .«金銭の貸付けと同視すべき取引に係る業務» ∈ w.«第十七条の三_業務が該当する記述» u ∧ w.«第十七条の三_宗教上の規律の制約により利息を受領することが禁じられている» u = true ∧ w.«第十七条の三_合議体の判定に基づき行われる» u = true

instance (w : «第十七条の三の事実») (u : Ref «銀行法».«業務») : Decidable («第十七条の三第二項第二号の二の業務» w u) := by
  unfold «第十七条の三第二項第二号の二の業務»; infer_instance

/-- 第二項第二号の三: 電子決済等代行業に係る業務。 -/
@[provision "17_3/2/2_3", term "電子決済等代行業に係る業務" en "business relating to electronic payment agency services"]
def «第十七条の三第二項第二号の三の業務» (w : «第十七条の三の事実») (u : Ref «銀行法».«業務») : Prop :=
  .«電子決済等代行業に係る業務» ∈ w.«第十七条の三_業務が該当する記述» u

instance (w : «第十七条の三の事実») (u : Ref «銀行法».«業務») : Decidable («第十七条の三第二項第二号の三の業務» w u) := by
  unfold «第十七条の三第二項第二号の三の業務»; infer_instance

/-- 第二項第三号: その他金融庁長官の定める業務（委任事項。金融庁長官の定めが符号化されるまでは入力とする。）。 -/
@[provision "17_3/2/3", term "金融庁長官の定める業務" en "business specified by the Commissioner of the Financial Services Agency" status "delegated"]
def «第十七条の三第二項第三号_金融庁長官の定める業務» (w : «第十七条の三の事実») (u : Ref «銀行法».«業務») : Prop :=
  w.«第十七条の三_第二項第三号の金融庁長官の定める業務に該当する» u = true

instance (w : «第十七条の三の事実») (u : Ref «銀行法».«業務») : Decidable («第十七条の三第二項第三号_金融庁長官の定める業務» w u) := by
  unfold «第十七条の三第二項第三号_金融庁長官の定める業務»; infer_instance

/-- 第二項第三号: 法第十条第二項に規定する業務（同項第八号、第八号の二、第十八号及び第二十一号に掲げる業務、有価証券関連業その他金融庁長官の定める業務に該当するものを除く。）。 -/
@[provision "17_3/2/3", term "法第十条第二項に規定する業務（同項第八号、第八号の二、第十八号及び第二十一号に掲げる業務、有価証券関連業その他金融庁長官の定める業務に該当するものを除く。）" en "business prescribed in Article 10(2) of the Act (excluding what falls under the business listed in items 8, 8-2, 18 and 21 of that paragraph, securities-related business and other business specified by the Commissioner of the Financial Services Agency)"]
def «第十七条の三第二項第三号の業務» (w : «第十七条の三の事実») (u : Ref «銀行法».«業務») : Prop :=
  «第二項の業務» w.«to第十条の事実» u ∧
    ¬ («第二項第八号の業務» w.«to第十条の事実» u ∨ «第二項第八号の二の業務» w.«to第十条の事実» u ∨
      «第二項第十八号の業務» w.«to第十条の事実» u ∨ «第二項第二十一号の業務» w.«to第十条の事実» u) ∧
    w.«第十七条の三_有価証券関連業に該当する» u = false ∧
    ¬ «第十七条の三第二項第三号_金融庁長官の定める業務» w u

instance (w : «第十七条の三の事実») (u : Ref «銀行法».«業務») : Decidable («第十七条の三第二項第三号の業務» w u) := by
  unfold «第十七条の三第二項第三号の業務»; infer_instance

/-- 第二項第三号の二: 債権管理回収業に関する特別措置法第二条第二項に規定する債権管理回収業及び同法第十二条各号に掲げる業務（同条第二号に規定する業務を行う場合にあつては、金融庁長官の定める基準を全て満たす場合に限る。）。 -/
@[provision "17_3/2/3_2", term "債権管理回収業に関する特別措置法（平成十年法律第百二十六号）第二条第二項に規定する債権管理回収業及び同法第十二条各号に掲げる業務（同条第二号に規定する業務を行う場合にあつては、金融庁長官の定める基準を全て満たす場合に限る。）" en "claim management and collection business prescribed in Article 2(2) of the Act on Special Measures Concerning Claim Management and Collection Businesses (Act No. 126 of 1998) and the business listed in the items of Article 12 of that Act (where carrying out the business prescribed in item 2 of that Article, limited to cases meeting all the standards specified by the Commissioner of the Financial Services Agency)"]
def «第十七条の三第二項第三号の二の業務» (w : «第十七条の三の事実») (u : Ref «銀行法».«業務») : Prop :=
  .«債権管理回収業等» ∈ w.«第十七条の三_業務が該当する記述» u ∧ (w.«第十七条の三_債権管理回収業法第十二条第二号に規定する業務である» u = false ∨ w.«第十七条の三_金融庁長官の定める基準を全て満たす» u = true)

instance (w : «第十七条の三の事実») (u : Ref «銀行法».«業務») : Decidable («第十七条の三第二項第三号の二の業務» w u) := by
  unfold «第十七条の三第二項第三号の二の業務»; infer_instance

/-- 第二項第三号の三: 確定拠出年金法第二条第七項に規定する確定拠出年金運営管理業又は同法第六十一条第一項各号に掲げる事務を行う業務。 -/
@[provision "17_3/2/3_3", term "確定拠出年金法（平成十三年法律第八十八号）第二条第七項に規定する確定拠出年金運営管理業又は同法第六十一条第一項各号に掲げる事務を行う業務" en "defined contribution pension plan management prescribed in Article 2(7) of the Defined Contribution Pension Act (Act No. 88 of 2001) or business of the affairs listed in the items of Article 61(1) of that Act"]
def «第十七条の三第二項第三号の三の業務» (w : «第十七条の三の事実») (u : Ref «銀行法».«業務») : Prop :=
  .«確定拠出年金運営管理業等» ∈ w.«第十七条の三_業務が該当する記述» u

instance (w : «第十七条の三の事実») (u : Ref «銀行法».«業務») : Decidable («第十七条の三第二項第三号の三の業務» w u) := by
  unfold «第十七条の三第二項第三号の三の業務»; infer_instance

/-- 第二項第三号の四: 保険業法第二条第二十六項に規定する保険募集。 -/
@[provision "17_3/2/3_4", term "保険業法第二条第二十六項に規定する保険募集（第二十七号及び第三十四条の四十八第一項において「保険募集」という。）" en "insurance solicitation prescribed in Article 2(26) of the Insurance Business Act (referred to as \"insurance solicitation\" in item 27 and Article 34-48(1))"]
def «第十七条の三第二項第三号の四の業務» (w : «第十七条の三の事実») (u : Ref «銀行法».«業務») : Prop :=
  .«保険募集» ∈ w.«第十七条の三_業務が該当する記述» u

instance (w : «第十七条の三の事実») (u : Ref «銀行法».«業務») : Decidable («第十七条の三第二項第三号の四の業務» w u) := by
  unfold «第十七条の三第二項第三号の四の業務»; infer_instance

/-- 第二項第三号の五: 金融サービスの提供及び利用環境の整備等に関する法律第十一条第三項に規定する保険媒介業務。 -/
@[provision "17_3/2/3_5", term "金融サービスの提供及び利用環境の整備等に関する法律第十一条第三項に規定する保険媒介業務（第二十七号及び第三十四条の四十八第一項において「保険媒介業務」という。）" en "insurance intermediary business prescribed in Article 11(3) of the Act on the Provision of Financial Services and the Development of the Usage Environment (referred to as \"insurance intermediary business\" in item 27 and Article 34-48(1))"]
def «第十七条の三第二項第三号の五の業務» (w : «第十七条の三の事実») (u : Ref «銀行法».«業務») : Prop :=
  .«保険媒介業務» ∈ w.«第十七条の三_業務が該当する記述» u

instance (w : «第十七条の三の事実») (u : Ref «銀行法».«業務») : Decidable («第十七条の三第二項第三号の五の業務» w u) := by
  unfold «第十七条の三第二項第三号の五の業務»; infer_instance

/-- 第二項第四号: 金融商品取引法第二条第八項第七号、第十三号及び第十五号に掲げる行為（同号に掲げる行為にあつては、暗号等資産の価値等の分析に基づく投資判断に基づいて財産の運用を行うものを除く。）を行う業務。 -/
@[provision "17_3/2/4", term "金融商品取引法第二条第八項第七号、第十三号及び第十五号に掲げる行為（同号に掲げる行為にあつては、暗号等資産の価値等の分析に基づく投資判断に基づいて財産の運用を行うものを除く。）を行う業務" en "business of the acts listed in Article 2(8)(vii), (xiii) and (xv) of the Financial Instruments and Exchange Act (for the acts in item (xv), excluding the management of property based on investment judgments based on analysis of the value etc. of crypto-assets etc.)"]
def «第十七条の三第二項第四号の業務» (w : «第十七条の三の事実») (u : Ref «銀行法».«業務») : Prop :=
  (w.«第十七条の三_業務が該当する記述» u).any (fun d => match d with | .«金融商品取引法第二条第八項第七号等の行為» k => k == .«第七号» || k == .«第十三号» || (k == .«第十五号» && !(w.«第十七条の三_暗号等資産の価値等の分析に基づく投資判断に基づいて財産の運用を行う» u)) | _ => false)

instance (w : «第十七条の三の事実») (u : Ref «銀行法».«業務») : Decidable («第十七条の三第二項第四号の業務» w u) := by
  unfold «第十七条の三第二項第四号の業務»; infer_instance

/-- 第二項第六号: 商品投資に係る事業の規制に関する法律第二条第三項に規定する商品投資顧問業。 -/
@[provision "17_3/2/6", term "商品投資に係る事業の規制に関する法律第二条第三項に規定する商品投資顧問業" en "commodity investment advisory business prescribed in Article 2(3) of the Act on Regulation of Business Pertaining to Commodity Investment"]
def «第十七条の三第二項第六号の業務» (w : «第十七条の三の事実») (u : Ref «銀行法».«業務») : Prop :=
  .«商品投資顧問業» ∈ w.«第十七条の三_業務が該当する記述» u

instance (w : «第十七条の三の事実») (u : Ref «銀行法».«業務») : Decidable («第十七条の三第二項第六号の業務» w u) := by
  unfold «第十七条の三第二項第六号の業務»; infer_instance

/-- 第二項第七号: カード等を利用者に交付し又は付与し、利用者がそれを提示し若しくは通知して、又はそれと引換えに特定の販売業者又は役務提供事業者から商品若しくは権利を購入し又は役務の提供を受けたときは、利用者から代金又は対価に相当する額を受領し、当該販売業者又は役務提供事業者に当該金額の交付（他の者を通じた交付を含む。）をする業務。 -/
@[provision "17_3/2/7", term "それを提示し若しくは通知して、又はそれと引換えに特定の販売業者又は役務提供事業者から商品若しくは権利を購入し又は役務の提供を受けることができるカードその他の物又は番号、記号その他の符号（以下この号及び次号において「カード等」という。）をこれにより商品若しくは権利を購入しようとする者又は役務の提供を受けようとする者（以下この号及び次号において「利用者」という。）に交付し又は付与し、当該利用者がそのカード等を提示し若しくは通知して、又はそれと引換えに特定の販売業者又は役務提供事業者から商品若しくは権利を購入し又は役務の提供を受けたときは、当該利用者から当該商品若しくは当該権利の代金又は当該役務の対価に相当する額を受領し、当該販売業者又は当該役務提供事業者に当該金額の交付（当該販売業者又は当該役務提供事業者以外の者を通じた当該販売業者又は当該役務提供事業者への交付を含む。）をする業務" en "business of delivering or granting cards etc. to users and, when a user has purchased goods or rights or received services from specific sellers or service providers on presentation, notice or in exchange for the cards etc., receiving from the user an amount equivalent to the price or consideration and delivering that amount to the seller or service provider (including delivery through a third party)"]
def «第十七条の三第二項第七号の業務» (w : «第十七条の三の事実») (u : Ref «銀行法».«業務») : Prop :=
  .«カード等による代金の交付» ∈ w.«第十七条の三_業務が該当する記述» u

instance (w : «第十七条の三の事実») (u : Ref «銀行法».«業務») : Decidable («第十七条の三第二項第七号の業務» w u) := by
  unfold «第十七条の三第二項第七号の業務»; infer_instance

/-- 第二項第八号: 利用者がカード等を利用することなく特定の販売業者又は役務提供事業者からの商品若しくは権利の購入又は役務の提供を条件として、当該販売業者又は役務提供事業者に代金又は対価に相当する額の交付（他の者を通じた交付を含む。）をし、利用者から当該金額を受領する業務。 -/
@[provision "17_3/2/8", term "利用者がカード等を利用することなく特定の販売業者又は役務提供事業者からの商品若しくは権利の購入又は役務の提供を条件として、当該販売業者又は当該役務提供事業者に当該商品若しくは当該権利の代金又は当該役務の対価に相当する額の交付（当該販売業者又は当該役務提供事業者以外の者を通じた当該販売業者又は当該役務提供事業者への交付を含む。）をし、当該利用者から当該金額を受領する業務" en "business of delivering to specific sellers or service providers an amount equivalent to the price of goods or rights or the consideration for services, on condition of purchase from or service by them without the user using cards etc. (including delivery through a third party), and receiving that amount from the user"]
def «第十七条の三第二項第八号の業務» (w : «第十七条の三の事実») (u : Ref «銀行法».«業務») : Prop :=
  .«カード等によらない代金の交付» ∈ w.«第十七条の三_業務が該当する記述» u

instance (w : «第十七条の三の事実») (u : Ref «銀行法».«業務») : Decidable («第十七条の三第二項第八号の業務» w u) := by
  unfold «第十七条の三第二項第八号の業務»; infer_instance

/-- 第二項第九号: 資金決済に関する法律第三条第四項に規定する自家型前払式支払手段若しくは同条第五項に規定する第三者型前払式支払手段を発行する業務又はこれらの手段を販売する業務。 -/
@[provision "17_3/2/9", term "資金決済に関する法律第三条第四項に規定する自家型前払式支払手段を発行する業務若しくは同条第五項に規定する第三者型前払式支払手段を発行する業務又はこれらの手段を販売する業務" en "business of issuing own-business prepaid payment instruments under Article 3(4) or third-party business prepaid payment instruments under Article 3(5) of the Payment Services Act, or of selling those instruments"]
def «第十七条の三第二項第九号の業務» (w : «第十七条の三の事実») (u : Ref «銀行法».«業務») : Prop :=
  .«前払式支払手段の発行又は販売» ∈ w.«第十七条の三_業務が該当する記述» u

instance (w : «第十七条の三の事実») (u : Ref «銀行法».«業務») : Decidable («第十七条の三第二項第九号の業務» w u) := by
  unfold «第十七条の三第二項第九号の業務»; infer_instance

/-- 第二項第十一号: 機械類その他の物件を使用させる業務（金融庁長官が定める基準により主として法第十条第二項第十八号に掲げる業務が行われる場合に限る。）。 -/
@[provision "17_3/2/11", term "機械類その他の物件を使用させる業務（金融庁長官が定める基準により主として法第十条第二項第十八号に掲げる業務が行われる場合に限る。）" en "business of letting others use machinery and other goods (limited to where it is mainly the business listed in Article 10(2)(xviii) of the Act under standards specified by the Commissioner of the Financial Services Agency)"]
def «第十七条の三第二項第十一号の業務» (w : «第十七条の三の事実») (u : Ref «銀行法».«業務») : Prop :=
  .«物件を使用させる業務» ∈ w.«第十七条の三_業務が該当する記述» u ∧ w.«第十七条の三_金融庁長官が定める基準により主として法第十条第二項第十八号に掲げる業務が行われる» u = true

instance (w : «第十七条の三の事実») (u : Ref «銀行法».«業務») : Decidable («第十七条の三第二項第十一号の業務» w u) := by
  unfold «第十七条の三第二項第十一号の業務»; infer_instance

/-- 第二項第十二号イ: 当該団体に対し資金の貸付けを行うこと。 -/
@[provision "17_3/2/12/1", term "当該団体に対し資金の貸付けを行うこと" en "lending funds to the organization"]
def «第十七条の三第二項第十二号イの行為» (a : «第十七条の三_資金を供給する行為») : Prop := a = .«資金の貸付け»

instance (a : «第十七条の三_資金を供給する行為») : Decidable («第十七条の三第二項第十二号イの行為» a) := by
  unfold «第十七条の三第二項第十二号イの行為»; infer_instance

/-- 第二項第十二号ロ: 当該団体の発行する社債（法第十条第三項第一号に掲げる短期社債を除く。）を取得すること。 -/
@[provision "17_3/2/12/2", term "当該団体の発行する社債（法第十条第三項第一号に掲げる短期社債を除く。）を取得すること" en "acquiring corporate bonds issued by the organization (excluding the short-term corporate bonds listed in Article 10(3)(i) of the Act)"]
def «第十七条の三第二項第十二号ロの行為» (a : «第十七条の三_資金を供給する行為») : Prop :=
  match a with
  | .«社債の取得» k => k ≠ some .«振替法の短期社債»
  | _ => False

instance (a : «第十七条の三_資金を供給する行為») : Decidable («第十七条の三第二項第十二号ロの行為» a) := by
  unfold «第十七条の三第二項第十二号ロの行為»; split <;> infer_instance

/-- 第二項第十二号ハ: 当該団体の発行する新株予約権を取得すること。 -/
@[provision "17_3/2/12/3", term "当該団体の発行する新株予約権を取得すること" en "acquiring share options issued by the organization"]
def «第十七条の三第二項第十二号ハの行為» (a : «第十七条の三_資金を供給する行為») : Prop := a = .«新株予約権の取得»

instance (a : «第十七条の三_資金を供給する行為») : Decidable («第十七条の三第二項第十二号ハの行為» a) := by
  unfold «第十七条の三第二項第十二号ハの行為»; infer_instance

/-- 第二項第十二号ニ: 株式等に係る配当を受け取ること又は株式等に係る売却益を得ることを目的として当該団体の株式等を
取得すること。 -/
@[provision "17_3/2/12/4", term "株式等に係る配当を受け取ること又は株式等に係る売却益を得ることを目的として当該団体の株式等を取得すること" en "acquiring shares etc. of the organization for the purpose of receiving dividends on shares etc. or obtaining capital gains on shares etc."]
def «第十七条の三第二項第十二号ニの行為» (w : «第十七条の三の事実») (u : Ref «銀行法».«業務») (a : «第十七条の三_資金を供給する行為») : Prop :=
  match a with
  | .«株式等の取得» => w.«第十七条の三_株式等の取得が配当又は売却益を得ることを目的とする» u = true
  | _ => False

instance (w : «第十七条の三の事実») (u : Ref «銀行法».«業務») (a : «第十七条の三_資金を供給する行為») : Decidable («第十七条の三第二項第十二号ニの行為» w u a) := by
  unfold «第十七条の三第二項第十二号ニの行為»; split <;> infer_instance

/-- 第二項第十二号ホ: 当該団体の発行する信託の受益権を取得すること。 -/
@[provision "17_3/2/12/5", term "当該団体の発行する信託の受益権を取得すること" en "acquiring beneficial interests in trusts issued by the organization"]
def «第十七条の三第二項第十二号ホの行為» (a : «第十七条の三_資金を供給する行為») : Prop := a = .«信託の受益権の取得»

instance (a : «第十七条の三_資金を供給する行為») : Decidable («第十七条の三第二項第十二号ホの行為» a) := by
  unfold «第十七条の三第二項第十二号ホの行為»; infer_instance

/-- 第二項第十二号ヘ: イからホまでに掲げるいずれかの行為を行うことを目的とする組合契約、匿名組合契約、投資事業有限
責任組合契約若しくは有限責任事業組合契約又は外国におけるこれらの契約に類する契約を締結すること。 -/
@[provision "17_3/2/12/6", term "イからホまでに掲げるいずれかの行為を行うことを目的とする民法第六百六十七条第一項に規定する組合契約、商法第五百三十五条に規定する匿名組合契約、投資事業有限責任組合契約に関する法律第三条第一項に規定する投資事業有限責任組合契約若しくは有限責任事業組合契約に関する法律第三条第一項に規定する有限責任事業組合契約又は外国におけるこれらの契約に類する契約を締結すること" en "concluding a partnership contract, silent partnership contract, investment limited partnership contract or limited liability partnership contract, or a similar contract under foreign law, for the purpose of any of the acts listed in (a) to (e)"]
def «第十七条の三第二項第十二号ヘの行為» (w : «第十七条の三の事実») (u : Ref «銀行法».«業務») (a : «第十七条の三_資金を供給する行為») : Prop :=
  match a with
  | .«組合契約等の締結» => w.«第十七条の三_組合契約等の締結がイからホまでの行為を行うことを目的とする» u = true
  | _ => False

instance (w : «第十七条の三の事実») (u : Ref «銀行法».«業務») (a : «第十七条の三_資金を供給する行為») : Decidable («第十七条の三第二項第十二号ヘの行為» w u a) := by
  unfold «第十七条の三第二項第十二号ヘの行為»; split <;> infer_instance

/-- 第二項第十二号イからヘまで: 次に掲げる行為。 -/
@[provision "17_3/2/12", term "次に掲げる行為" en "the following acts"]
def «第十七条の三第二項第十二号の行為» (w : «第十七条の三の事実») (u : Ref «銀行法».«業務») (a : «第十七条の三_資金を供給する行為») : Prop :=
  «第十七条の三第二項第十二号イの行為» a ∨ «第十七条の三第二項第十二号ロの行為» a ∨
  «第十七条の三第二項第十二号ハの行為» a ∨ «第十七条の三第二項第十二号ニの行為» w u a ∨
  «第十七条の三第二項第十二号ホの行為» a ∨ «第十七条の三第二項第十二号ヘの行為» w u a

instance (w : «第十七条の三の事実») (u : Ref «銀行法».«業務») (a : «第十七条の三_資金を供給する行為») : Decidable («第十七条の三第二項第十二号の行為» w u a) := by
  unfold «第十七条の三第二項第十二号の行為»; infer_instance

/-- 第二項第十二号: 次に掲げる行為により他の国内の会社その他の団体に対しその事業に必要な資金を供給する業務。 -/
@[provision "17_3/2/12", term "次に掲げる行為により他の国内の会社その他の団体に対しその事業に必要な資金を供給する業務" en "business of supplying funds necessary for business to other domestic companies and other organizations by the following acts"]
def «第十七条の三第二項第十二号の業務» (w : «第十七条の三の事実») (u : Ref «銀行法».«業務») : Prop :=
  w.«第十七条の三_供給先が国内の会社その他の団体である» u = true ∧
  (w.«第十七条の三_業務が該当する記述» u).any (fun d => match d with | .«事業に必要な資金を供給する業務» acts => !acts.isEmpty && acts.all (fun a => decide («第十七条の三第二項第十二号の行為» w u a)) | _ => false)

instance (w : «第十七条の三の事実») (u : Ref «銀行法».«業務») : Decidable («第十七条の三第二項第十二号の業務» w u) := by
  unfold «第十七条の三第二項第十二号の業務»; infer_instance


/-- 第二項第十三号: 投資信託委託会社又は資産運用会社として行う業務（外国においてはこれらと同種類のもの。投資信託委託会社がその運用の指図を行う投資信託財産又は資産運用会社が資産の運用を行う投資法人の資産に属する不動産の管理を行う業務を含む。）。 -/
@[provision "17_3/2/13", term "投資信託委託会社又は資産運用会社として行う業務（外国においてはこれらと同種類のもの。投資信託委託会社がその運用の指図を行う投資信託財産又は資産運用会社が資産の運用を行う投資法人の資産に属する不動産の管理を行う業務を含む。）" en "business carried on as an investment trust management company or asset management company (in foreign states, of the same kind; including management of real property belonging to investment trust property or to the assets of investment corporations)"]
def «第十七条の三第二項第十三号の業務» (w : «第十七条の三の事実») (u : Ref «銀行法».«業務») : Prop :=
  .«投資信託委託会社又は資産運用会社としての業務» ∈ w.«第十七条の三_業務が該当する記述» u

instance (w : «第十七条の三の事実») (u : Ref «銀行法».«業務») : Decidable («第十七条の三第二項第十三号の業務» w u) := by
  unfold «第十七条の三第二項第十三号の業務»; infer_instance

/-- 第二項第十四号: 投資助言業務又は投資一任契約（暗号等資産の価値等の分析に基づく投資判断の全部又は一部を一任されるものを除く。）に係る業務。 -/
@[provision "17_3/2/14", term "投資助言業務又は投資一任契約（暗号等資産の価値等の分析に基づく投資判断の全部又は一部を一任されるものを除く。）に係る業務" en "business relating to investment advisory business or discretionary investment contracts (excluding those entrusting investment judgments based on analysis of the value etc. of crypto-assets etc.)"]
def «第十七条の三第二項第十四号の業務» (w : «第十七条の三の事実») (u : Ref «銀行法».«業務») : Prop :=
  .«投資助言業務又は投資一任契約に係る業務» ∈ w.«第十七条の三_業務が該当する記述» u ∧ w.«第十七条の三_投資判断の全部又は一部を一任される» u = false

instance (w : «第十七条の三の事実») (u : Ref «銀行法».«業務») : Decidable («第十七条の三第二項第十四号の業務» w u) := by
  unfold «第十七条の三第二項第十四号の業務»; infer_instance

/-- 第二項第十四号の二: 投資信託及び投資法人に関する法律施行令第三条第一号、第二号及び第六号から第八号までに掲げる資産に対する投資として、他人のため金銭その他の財産の運用（その指図を含む。）を行う業務（第四号及び前二号に掲げる業務に該当するものを除く。）。 -/
@[provision "17_3/2/14_2", term "投資信託及び投資法人に関する法律施行令（平成十二年政令第四百八十号）第三条第一号、第二号及び第六号から第八号までに掲げる資産に対する投資として、他人のため金銭その他の財産の運用（その指図を含む。）を行う業務（第四号及び前二号に掲げる業務に該当するものを除く。）" en "business of managing money and other property for others (including giving instructions) as investment in the assets listed in Article 3(i), (ii) and (vi) to (viii) of the Order for Enforcement of the Act on Investment Trusts and Investment Corporations (Cabinet Order No. 480 of 2000) (excluding what falls under the business listed in item 4 and the preceding two items)"]
def «第十七条の三第二項第十四号の二の業務» (w : «第十七条の三の事実») (u : Ref «銀行法».«業務») : Prop :=
  unless' (.«投信法施行令資産への投資としての運用» ∈ w.«第十七条の三_業務が該当する記述» u)
    («第十七条の三第二項第四号の業務» w u ∨ «第十七条の三第二項第十三号の業務» w u ∨ «第十七条の三第二項第十四号の業務» w u)

instance (w : «第十七条の三の事実») (u : Ref «銀行法».«業務») : Decidable («第十七条の三第二項第十四号の二の業務» w u) := by
  unfold «第十七条の三第二項第十四号の二の業務»; infer_instance

/-- 第二項第十四号の三: 他の事業者等の事業の譲渡、合併、会社の分割、株式交換、株式移転若しくは株式交付に関する相談に応じ、又はこれらに関し仲介を行う業務。 -/
@[provision "17_3/2/14_3", term "他の事業者等の事業の譲渡、合併、会社の分割、株式交換、株式移転若しくは株式交付に関する相談に応じ、又はこれらに関し仲介を行う業務" en "business of giving consultation on, or acting as intermediary for, business transfers, mergers, company splits, share exchanges, share transfers or share deliveries of other business operators etc."]
def «第十七条の三第二項第十四号の三の業務» (w : «第十七条の三の事実») (u : Ref «銀行法».«業務») : Prop :=
  «第十七条の三_他の事業者等のための業務» w u ∧
    .«事業の譲渡等に関する相談又は仲介» ∈ w.«第十七条の三_業務が該当する記述» u

instance (w : «第十七条の三の事実») (u : Ref «銀行法».«業務») : Decidable («第十七条の三第二項第十四号の三の業務» w u) := by
  unfold «第十七条の三第二項第十四号の三の業務»; infer_instance

/-- 第二項第十五号: 経営相談等業務（第十三条の二の五第一号）。 -/
@[provision "17_3/2/15", term "経営相談等業務" en "management consultation, etc. business"]
def «第十七条の三第二項第十五号の業務» (w : «第十七条の三の事実») (u : Ref «銀行法».«業務») : Prop :=
  «第十三条の二の五_経営相談等業務» w.«to第十三条の二の五の事実» u

instance (w : «第十七条の三の事実») (u : Ref «銀行法».«業務») : Decidable («第十七条の三第二項第十五号の業務» w u) := by
  unfold «第十七条の三第二項第十五号の業務»; infer_instance

/-- 第二項第十六号: 金融その他経済に関する調査又は研究を行う業務。 -/
@[provision "17_3/2/16", term "金融その他経済に関する調査又は研究を行う業務" en "business of research or study on finance and other economic matters"]
def «第十七条の三第二項第十六号の業務» (w : «第十七条の三の事実») (u : Ref «銀行法».«業務») : Prop :=
  .«金融経済の調査又は研究» ∈ w.«第十七条の三_業務が該当する記述» u

instance (w : «第十七条の三の事実») (u : Ref «銀行法».«業務») : Decidable («第十七条の三第二項第十六号の業務» w u) := by
  unfold «第十七条の三第二項第十六号の業務»; infer_instance

/-- 第二項第十七号: 個人の財産形成に関する相談に応ずる業務。 -/
@[provision "17_3/2/17", term "個人の財産形成に関する相談に応ずる業務" en "business of giving consultation on asset building of individuals"]
def «第十七条の三第二項第十七号の業務» (w : «第十七条の三の事実») (u : Ref «銀行法».«業務») : Prop :=
  .«個人の財産形成に関する相談» ∈ w.«第十七条の三_業務が該当する記述» u

instance (w : «第十七条の三の事実») (u : Ref «銀行法».«業務») : Decidable («第十七条の三第二項第十七号の業務» w u) := by
  unfold «第十七条の三第二項第十七号の業務»; infer_instance

/-- 第二項第十八号: 主として銀行持株会社、長期信用銀行持株会社若しくは子会社対象会社に該当する会社その他金融庁長官の定める金融機関の業務に関するデータ又は事業者等の財務に関するデータの処理を行う業務及びこれらのデータの伝送役務を提供する業務。 -/
@[provision "17_3/2/18", term "主として銀行持株会社、長期信用銀行持株会社若しくは子会社対象会社（法第十六条の二第一項に規定する子会社対象会社又は法第五十二条の二十三第一項に規定する子会社対象会社をいう。次号及び第三十二号において同じ。）に該当する会社その他金融庁長官の定める金融機関の業務に関するデータ又は事業者等の財務に関するデータの処理を行う業務及びこれらのデータの伝送役務を提供する業務" en "business of processing data concerning the business of companies that are mainly bank holding companies, long-term credit bank holding companies or companies eligible to be subsidiaries and other financial institutions specified by the Commissioner, or data concerning the finances of business operators etc., and of providing transmission services for that data"]
def «第十七条の三第二項第十八号の業務» (w : «第十七条の三の事実») (u : Ref «銀行法».«業務») : Prop :=
  .«金融機関等のデータ処理及び伝送» ∈ w.«第十七条の三_業務が該当する記述» u

instance (w : «第十七条の三の事実») (u : Ref «銀行法».«業務») : Decidable («第十七条の三第二項第十八号の業務» w u) := by
  unfold «第十七条の三第二項第十八号の業務»; infer_instance

/-- 第二項第三十二号: 主として保険持株会社、少額短期保険持株会社、子会社対象会社に該当する会社（保険会社等に限る。）又は保険募集人の業務に関する電子計算機のプログラムの設計、作成又は販売（プログラムの販売に伴い必要となる附属機器の販売を含む。）を行う業務及び計算受託業務。 -/
@[provision "17_3/2/32", term "主として保険持株会社、少額短期保険持株会社（保険業法第二百七十二条の三十七第二項に規定する少額短期保険持株会社をいう。）、子会社対象会社に該当する会社（保険会社等に限る。）又は保険募集人の業務に関する電子計算機のプログラムの設計、作成又は販売（プログラムの販売に伴い必要となる附属機器の販売を含む。）を行う業務及び計算受託業務" en "business of designing, creating or selling computer programs (including ancillary equipment) concerning mainly the business of insurance holding companies, small-amount short-term insurance holding companies, companies eligible to be subsidiaries (limited to insurance companies etc.) or insurance solicitors, and computation services"]
def «第十七条の三第二項第三十二号の業務» (w : «第十七条の三の事実») (u : Ref «銀行法».«業務») : Prop :=
  .«保険会社等のプログラムの作成等及び計算受託» ∈ w.«第十七条の三_業務が該当する記述» u

instance (w : «第十七条の三の事実») (u : Ref «銀行法».«業務») : Decidable («第十七条の三第二項第三十二号の業務» w u) := by
  unfold «第十七条の三第二項第三十二号の業務»; infer_instance

/-- 第二項第十八号の二: 主として銀行持株会社、長期信用銀行持株会社若しくは子会社対象会社に該当する会社その他金融庁長官の定める金融機関の業務又は事業者等の財務に関する電子計算機のプログラムの設計、作成若しくは販売（プログラムの販売に伴い必要となる附属機器の販売を含む。）を行う業務及び計算受託業務（第三十二号に掲げる業務に該当するものを除く。）。 -/
@[provision "17_3/2/18_2", term "主として銀行持株会社、長期信用銀行持株会社若しくは子会社対象会社に該当する会社その他金融庁長官の定める金融機関の業務又は事業者等の財務に関する電子計算機のプログラムの設計、作成若しくは販売（プログラムの販売に伴い必要となる附属機器の販売を含む。）を行う業務及び計算受託業務（第三十二号に掲げる業務に該当するものを除く。）" en "business of designing, creating or selling computer programs (including ancillary equipment) concerning the business of companies that are mainly bank holding companies, long-term credit bank holding companies or companies eligible to be subsidiaries or other financial institutions specified by the Commissioner, or concerning the finances of business operators etc., and computation services (excluding what falls under the business listed in item 32)"]
def «第十七条の三第二項第十八号の二の業務» (w : «第十七条の三の事実») (u : Ref «銀行法».«業務») : Prop :=
  unless' (.«金融機関等のプログラムの作成等及び計算受託» ∈ w.«第十七条の三_業務が該当する記述» u)
    («第十七条の三第二項第三十二号の業務» w u)

instance (w : «第十七条の三の事実») (u : Ref «銀行法».«業務») : Decidable («第十七条の三第二項第十八号の二の業務» w u) := by
  unfold «第十七条の三第二項第十八号の二の業務»; infer_instance

/-- 第二項第十八号の三: 確定給付企業年金法第二条第一項に規定する確定給付企業年金その他これに準ずる年金に係る掛金又は給付金等の計算に関する業務及び書類等の作成又は授受に関する業務。 -/
@[provision "17_3/2/18_3", term "確定給付企業年金法（平成十三年法律第五十号）第二条第一項に規定する確定給付企業年金その他これに準ずる年金に係る掛金又は給付金等の計算に関する業務及び書類等の作成又は授受に関する業務" en "business concerning calculation of contributions or benefits etc. for defined benefit corporate pensions prescribed in Article 2(1) of the Defined-Benefit Corporate Pension Act (Act No. 50 of 2001) and similar pensions, and business concerning preparation or delivery of documents etc."]
def «第十七条の三第二項第十八号の三の業務» (w : «第十七条の三の事実») (u : Ref «銀行法».«業務») : Prop :=
  .«確定給付企業年金等の計算等» ∈ w.«第十七条の三_業務が該当する記述» u

instance (w : «第十七条の三の事実») (u : Ref «銀行法».«業務») : Decidable («第十七条の三第二項第十八号の三の業務» w u) := by
  unfold «第十七条の三第二項第十八号の三の業務»; infer_instance

/-- 第二項第十八号の四: 法第十一条第四号に掲げる業務。 -/
@[provision "17_3/2/18_4", term "法第十一条第四号に掲げる業務" en "business listed in Article 11(iv) of the Act"]
def «第十七条の三第二項第十八号の四の業務» (w : «第十七条の三の事実») (u : Ref «銀行法».«業務») : Prop :=
  «第十一条第四号の業務» w.«to第十一条の事実» u

instance (w : «第十七条の三の事実») (u : Ref «銀行法».«業務») : Decidable («第十七条の三第二項第十八号の四の業務» w u) := by
  unfold «第十七条の三第二項第十八号の四の業務»; infer_instance

/-- 第二項第十八号の五: 電子記録債権法第五十一条第一項に規定する電子債権記録業。 -/
@[provision "17_3/2/18_5", term "電子記録債権法（平成十九年法律第百二号）第五十一条第一項に規定する電子債権記録業" en "electronic monetary claim recording business prescribed in Article 51(1) of the Electronically Recorded Monetary Claims Act (Act No. 102 of 2007)"]
def «第十七条の三第二項第十八号の五の業務» (w : «第十七条の三の事実») (u : Ref «銀行法».«業務») : Prop :=
  .«電子債権記録業» ∈ w.«第十七条の三_業務が該当する記述» u

instance (w : «第十七条の三の事実») (u : Ref «銀行法».«業務») : Decidable («第十七条の三第二項第十八号の五の業務» w u) := by
  unfold «第十七条の三第二項第十八号の五の業務»; infer_instance

/-- 第二項第十九号: 有価証券の所有者と発行者との間の当該有価証券に関する事務の取次ぎを行う業務。 -/
@[provision "17_3/2/19", term "有価証券の所有者と発行者との間の当該有価証券に関する事務の取次ぎを行う業務" en "business of acting as intermediary for affairs concerning securities between their owners and issuers"]
def «第十七条の三第二項第十九号の業務» (w : «第十七条の三の事実») (u : Ref «銀行法».«業務») : Prop :=
  .«有価証券に関する事務の取次ぎ» ∈ w.«第十七条の三_業務が該当する記述» u

instance (w : «第十七条の三の事実») (u : Ref «銀行法».«業務») : Decidable («第十七条の三第二項第十九号の業務» w u) := by
  unfold «第十七条の三第二項第十九号の業務»; infer_instance

/-- 第二項第二十号: 有価証券に関する顧客の代理。 -/
@[provision "17_3/2/20", term "有価証券に関する顧客の代理" en "acting as agent of customers concerning securities"]
def «第十七条の三第二項第二十号の業務» (w : «第十七条の三の事実») (u : Ref «銀行法».«業務») : Prop :=
  .«有価証券に関する顧客の代理» ∈ w.«第十七条の三_業務が該当する記述» u

instance (w : «第十七条の三の事実») (u : Ref «銀行法».«業務») : Decidable («第十七条の三第二項第二十号の業務» w u) := by
  unfold «第十七条の三第二項第二十号の業務»; infer_instance

/-- 第二項第二十一号: 株式会社の株式の発行による事業資金の調達を容易にすることを目的として当該株式会社に係る広告、宣伝又は調査を行う業務その他当該株式会社に対する投資者の評価を高めることに資する業務。 -/
@[provision "17_3/2/21", term "株式会社の株式の発行による事業資金の調達を容易にすることを目的として当該株式会社に係る広告、宣伝又は調査を行う業務その他当該株式会社に対する投資者の評価を高めることに資する業務" en "business of advertising, publicity or research concerning a stock company for the purpose of facilitating its raising of business funds by issuing shares, and other business contributing to raising investors' evaluation of that company"]
def «第十七条の三第二項第二十一号の業務» (w : «第十七条の三の事実») (u : Ref «銀行法».«業務») : Prop :=
  .«株式会社に対する投資者の評価を高める業務» ∈ w.«第十七条の三_業務が該当する記述» u

instance (w : «第十七条の三の事実») (u : Ref «銀行法».«業務») : Decidable («第十七条の三第二項第二十一号の業務» w u) := by
  unfold «第十七条の三第二項第二十一号の業務»; infer_instance

/-- 第二項第二十二号: 有価証券に関連する情報の提供又は助言（第十九号及び前号に掲げる業務に該当するものを除く。）。 -/
@[provision "17_3/2/22", term "有価証券に関連する情報の提供又は助言（第十九号及び前号に掲げる業務に該当するものを除く。）" en "provision of information or advice related to securities (excluding what falls under the business listed in item 19 and the preceding item)"]
def «第十七条の三第二項第二十二号の業務» (w : «第十七条の三の事実») (u : Ref «銀行法».«業務») : Prop :=
  unless' (.«有価証券に関連する情報の提供又は助言» ∈ w.«第十七条の三_業務が該当する記述» u)
    («第十七条の三第二項第十九号の業務» w u ∨ «第十七条の三第二項第二十一号の業務» w u)

instance (w : «第十七条の三の事実») (u : Ref «銀行法».«業務») : Decidable («第十七条の三第二項第二十二号の業務» w u) := by
  unfold «第十七条の三第二項第二十二号の業務»; infer_instance

/-- 第二項第二十三号: 民法第六百六十七条第一項に規定する組合契約又は商法第五百三十五条に規定する匿名組合契約の締結の媒介、取次ぎ又は代理を行う業務（有価証券関連業に該当するものを除く。）。 -/
@[provision "17_3/2/23", term "民法第六百六十七条第一項に規定する組合契約又は商法第五百三十五条に規定する匿名組合契約の締結の媒介、取次ぎ又は代理を行う業務（有価証券関連業に該当するものを除く。）" en "business of intermediation, brokerage or agency for the conclusion of partnership contracts under Article 667(1) of the Civil Code or silent partnership contracts under Article 535 of the Commercial Code (excluding what falls under securities-related business)"]
def «第十七条の三第二項第二十三号の業務» (w : «第十七条の三の事実») (u : Ref «銀行法».«業務») : Prop :=
  .«組合契約の締結の媒介等» ∈ w.«第十七条の三_業務が該当する記述» u ∧ w.«第十七条の三_有価証券関連業に該当する» u = false

instance (w : «第十七条の三の事実») (u : Ref «銀行法».«業務») : Decidable («第十七条の三第二項第二十三号の業務» w u) := by
  unfold «第十七条の三第二項第二十三号の業務»; infer_instance

/-- 第二項第二十四号: 保険会社又は少額短期保険業者の保険業に係る業務の代理（第三号の四及び第三号の五に掲げる業務に該当するものを除く。）。 -/
@[provision "17_3/2/24", term "保険会社又は少額短期保険業者の保険業に係る業務の代理（第三号の四及び第三号の五に掲げる業務に該当するものを除く。）" en "agency for business relating to insurance business of insurance companies or small-amount short-term insurers (excluding what falls under the business listed in items 3-4 and 3-5)"]
def «第十七条の三第二項第二十四号の業務の代理の業務» (w : «第十七条の三の事実») (u : Ref «銀行法».«業務») : Prop :=
  unless' (.«保険業に係る業務の代理» ∈ w.«第十七条の三_業務が該当する記述» u)
    («第十七条の三第二項第三号の四の業務» w u ∨ «第十七条の三第二項第三号の五の業務» w u)

instance (w : «第十七条の三の事実») (u : Ref «銀行法».«業務») : Decidable («第十七条の三第二項第二十四号の業務の代理の業務» w u) := by
  unfold «第十七条の三第二項第二十四号の業務の代理の業務»; infer_instance

/-- 第二項第二十四号: 保険会社又は少額短期保険業者の保険業に係る事務の代行。 -/
@[provision "17_3/2/24", term "保険会社又は少額短期保険業者の保険業に係る" "事務の代行" en "performance of affairs relating to insurance business of insurance companies or small-amount short-term insurers on their behalf"]
def «第十七条の三第二項第二十四号の事務の代行の業務» (w : «第十七条の三の事実») (u : Ref «銀行法».«業務») : Prop :=
  .«保険業に係る事務の代行» ∈ w.«第十七条の三_業務が該当する記述» u

instance (w : «第十七条の三の事実») (u : Ref «銀行法».«業務») : Decidable («第十七条の三第二項第二十四号の事務の代行の業務» w u) := by
  unfold «第十七条の三第二項第二十四号の事務の代行の業務»; infer_instance

/-- 第二項第二十四号: 保険会社又は少額短期保険業者の保険業に係る業務の代理（第三号の四及び第三号の五に掲げる業務に該当するものを除く。）又は保険会社又は少額短期保険業者の保険業に係る事務の代行。 -/
@[provision "17_3/2/24", term "保険会社又は少額短期保険業者の保険業に係る業務の代理（第三号の四及び第三号の五に掲げる業務に該当するものを除く。）又は事務の代行" en "agency for business relating to insurance business of insurance companies or small-amount short-term insurers (excluding what falls under the business listed in items 3-4 and 3-5) or performance of their affairs on their behalf"]
def «第十七条の三第二項第二十四号の業務» (w : «第十七条の三の事実») (u : Ref «銀行法».«業務») : Prop :=
  «第十七条の三第二項第二十四号の業務の代理の業務» w u ∨ «第十七条の三第二項第二十四号の事務の代行の業務» w u

instance (w : «第十七条の三の事実») (u : Ref «銀行法».«業務») : Decidable («第十七条の三第二項第二十四号の業務» w u) := by
  unfold «第十七条の三第二項第二十四号の業務»; infer_instance

/-- 第二項第二十六号: 保険事故その他の保険契約に係る事項の調査を行う業務。 -/
@[provision "17_3/2/26", term "保険事故その他の保険契約に係る事項の調査を行う業務" en "business of investigating insured events and other matters relating to insurance contracts"]
def «第十七条の三第二項第二十六号の業務» (w : «第十七条の三の事実») (u : Ref «銀行法».«業務») : Prop :=
  .«保険事故等の調査» ∈ w.«第十七条の三_業務が該当する記述» u

instance (w : «第十七条の三の事実») (u : Ref «銀行法».«業務») : Decidable («第十七条の三第二項第二十六号の業務» w u) := by
  unfold «第十七条の三第二項第二十六号の業務»; infer_instance

/-- 第二項第二十七号: 保険募集又は保険媒介業務を行う者の教育を行う業務。 -/
@[provision "17_3/2/27", term "保険募集又は保険媒介業務を行う者の教育を行う業務" en "business of educating persons who carry on insurance solicitation or insurance intermediary business"]
def «第十七条の三第二項第二十七号の業務» (w : «第十七条の三の事実») (u : Ref «銀行法».«業務») : Prop :=
  .«保険募集等を行う者の教育» ∈ w.«第十七条の三_業務が該当する記述» u

instance (w : «第十七条の三の事実») (u : Ref «銀行法».«業務») : Decidable («第十七条の三第二項第二十七号の業務» w u) := by
  unfold «第十七条の三第二項第二十七号の業務»; infer_instance

/-- 第二項第二十八号: 老人福祉施設等（老人福祉法第五条の三に規定する老人福祉施設及び同法第二十九条第一項に規定する有料老人ホーム）に関する役務その他老人、身体障害者等の福祉に関する役務の提供を行う業務。 -/
@[provision "17_3/2/28", term "老人福祉施設等（老人福祉法（昭和三十八年法律第百三十三号）第五条の三に規定する老人福祉施設及び同法第二十九条第一項に規定する有料老人ホームをいう。）に関する役務その他老人、身体障害者等の福祉に関する役務の提供を行う業務" en "business of providing services concerning welfare facilities for the elderly etc. and other services concerning the welfare of the elderly, persons with physical disabilities, etc."]
def «第十七条の三第二項第二十八号の業務» (w : «第十七条の三の事実») (u : Ref «銀行法».«業務») : Prop :=
  .«老人福祉等の役務の提供» ∈ w.«第十七条の三_業務が該当する記述» u

instance (w : «第十七条の三の事実») (u : Ref «銀行法».«業務») : Decidable («第十七条の三第二項第二十八号の業務» w u) := by
  unfold «第十七条の三第二項第二十八号の業務»; infer_instance

/-- 第二項第二十九号: 健康の維持若しくは増進のための運動を行う施設又は温泉を利用して健康の維持若しくは増進を図るための施設の運営を行う業務。 -/
@[provision "17_3/2/29", term "健康の維持若しくは増進のための運動を行う施設又は温泉を利用して健康の維持若しくは増進を図るための施設の運営を行う業務" en "business of operating facilities for exercise to maintain or improve health or facilities to maintain or improve health using hot springs"]
def «第十七条の三第二項第二十九号の業務» (w : «第十七条の三の事実») (u : Ref «銀行法».«業務») : Prop :=
  .«健康の維持増進のための施設の運営» ∈ w.«第十七条の三_業務が該当する記述» u

instance (w : «第十七条の三の事実») (u : Ref «銀行法».«業務») : Decidable («第十七条の三第二項第二十九号の業務» w u) := by
  unfold «第十七条の三第二項第二十九号の業務»; infer_instance

/-- 第二項第三十号: 事故その他の危険の発生の防止若しくは危険の発生に伴う損害の防止若しくは軽減を図るため、又は危険の発生に伴う損害の規模等を評価するための調査、分析又は助言を行う業務。 -/
@[provision "17_3/2/30", term "事故その他の危険の発生の防止若しくは危険の発生に伴う損害の防止若しくは軽減を図るため、又は危険の発生に伴う損害の規模等を評価するための調査、分析又は助言を行う業務" en "business of research, analysis or advice for preventing accidents and other risks or preventing or mitigating damage from risks, or for evaluating the scale etc. of damage from risks"]
def «第十七条の三第二項第三十号の業務» (w : «第十七条の三の事実») (u : Ref «銀行法».«業務») : Prop :=
  .«危険の防止等のための調査分析又は助言» ∈ w.«第十七条の三_業務が該当する記述» u

instance (w : «第十七条の三の事実») (u : Ref «銀行法».«業務») : Decidable («第十七条の三第二項第三十号の業務» w u) := by
  unfold «第十七条の三第二項第三十号の業務»; infer_instance

/-- 第二項第三十一号: 健康、福祉又は医療に関する調査、分析又は助言を行う業務。 -/
@[provision "17_3/2/31", term "健康、福祉又は医療に関する調査、分析又は助言を行う業務" en "business of research, analysis or advice concerning health, welfare or medical care"]
def «第十七条の三第二項第三十一号の業務» (w : «第十七条の三の事実») (u : Ref «銀行法».«業務») : Prop :=
  .«健康福祉医療に関する調査分析又は助言» ∈ w.«第十七条の三_業務が該当する記述» u

instance (w : «第十七条の三の事実») (u : Ref «銀行法».«業務») : Decidable («第十七条の三第二項第三十一号の業務» w u) := by
  unfold «第十七条の三第二項第三十一号の業務»; infer_instance

/-- 第二項第三十三号: 自動車修理業者等のあつせん又は紹介に関する業務。 -/
@[provision "17_3/2/33", term "自動車修理業者等のあつせん又は紹介に関する業務" en "business concerning arranging or introducing automobile repair businesses etc."]
def «第十七条の三第二項第三十三号の業務» (w : «第十七条の三の事実») (u : Ref «銀行法».«業務») : Prop :=
  .«自動車修理業者等のあつせん又は紹介» ∈ w.«第十七条の三_業務が該当する記述» u

instance (w : «第十七条の三の事実») (u : Ref «銀行法».«業務») : Decidable («第十七条の三第二項第三十三号の業務» w u) := by
  unfold «第十七条の三第二項第三十三号の業務»; infer_instance

/-- 第二項第三十四号: 保険契約者からの保険事故に関する報告の取次ぎを行う業務又は保険契約に関し相談に応ずる業務。 -/
@[provision "17_3/2/34", term "保険契約者からの保険事故に関する報告の取次ぎを行う業務又は保険契約に関し相談に応ずる業務" en "business of relaying reports of insured events from policyholders or of giving consultation on insurance contracts"]
def «第十七条の三第二項第三十四号の業務» (w : «第十七条の三の事実») (u : Ref «銀行法».«業務») : Prop :=
  .«保険事故の報告の取次ぎ又は保険契約の相談» ∈ w.«第十七条の三_業務が該当する記述» u

instance (w : «第十七条の三の事実») (u : Ref «銀行法».«業務») : Decidable («第十七条の三第二項第三十四号の業務» w u) := by
  unfold «第十七条の三第二項第三十四号の業務»; infer_instance

/-- 第二項第三十五号: 財産の管理に関する業務（第十七条の三第二項第三十五号括弧書の信託財産と同じ種類の財産につき同じ方法により管理を行うものに限り、第三号に掲げる業務に該当するものを除く。）及び当該財産の管理に関する業務に係る代理事務。 -/
@[provision "17_3/2/35", term "財産の管理に関する業務（当該業務を営む会社の議決権を保有する銀行（当該銀行が信託兼営銀行である場合に限り、当該銀行の子会社が当該議決権を保有する場合における当該銀行を含む。）又は当該業務を営む会社の議決権を保有する銀行若しくは銀行持株会社（これらの子会社が当該議決権を保有する場合における当該銀行又は当該銀行持株会社を含む。）が子会社とする信託専門会社等が受託する信託財産と同じ種類の財産につき業務方法書に規定する信託財産の管理の方法と同じ方法により管理を行うものに限り、第三号に掲げる業務に該当するものを除く。）及び当該財産の管理に関する業務に係る代理事務" en "business concerning management of property (limited to managing property of the same kind as trust property undertaken by the trust company etc. that the bank or bank holding company holding voting rights in the company makes its subsidiary, by the same method as prescribed in the statement of business procedures; excluding what falls under the business listed in item 3) and agency affairs relating to that business"]
def «第十七条の三第二項第三十五号の業務» (w : «第十七条の三の事実») (u : Ref «銀行法».«業務») : Prop :=
  unless' (.«財産の管理に関する業務» ∈ w.«第十七条の三_業務が該当する記述» u ∧
      ∃ t ∈ w.«第十七条の三_同じ種類の財産につき同じ方法により管理を行う信託財産の受託者» u,
        «第十七条の三第二項第三十五号_受託者» w (w.«業務を営む者» u) t)
    («第十七条の三第二項第三号の業務» w u)

instance (w : «第十七条の三の事実») (u : Ref «銀行法».«業務») : Decidable («第十七条の三第二項第三十五号の業務» w u) := by
  unfold «第十七条の三第二項第三十五号の業務»; infer_instance

/-- 第二項第三十六号: 金融機関の信託業務の兼営等に関する法律第一条第一項第四号から第七号までに掲げる業務（範囲の限定及び除外は第十七条の三第二項第三十六号括弧書による。）。 -/
@[provision "17_3/2/36", term "金融機関の信託業務の兼営等に関する法律第一条第一項第四号から第七号までに掲げる業務（当該業務を行う会社の議決権を保有する銀行又は銀行持株会社（これらの子会社が当該議決権を保有する場合における当該銀行又は当該銀行持株会社を含む。）の子会社である信託専門会社等のうちに信託兼営銀行に相当するものがない場合（当該銀行が信託兼営銀行である場合を除く。）における当該業務の範囲については当該信託専門会社等が信託業法第二十一条第二項の承認を受けた業務に係るものに限り、第六号及び前号、金融機関の信託業務の兼営等に関する法律施行令第三条第三号並びに金融機関の信託業務の兼営等に関する法律施行規則第三条第一項第三号及び第四号に掲げる業務に該当するものを除く。）" en "business listed in Article 1(1)(iv) to (vii) of the Act on Concurrent Operation of Trust Business by Financial Institutions (with the limitation where no subsidiary trust company etc. is equivalent to a trust bank, and the exclusions, stated in the parentheses)"]
def «第十七条の三第二項第三十六号の業務» (w : «第十七条の三の事実») (u : Ref «銀行法».«業務») : Prop :=
  unless' (.«兼営法第一条第一項第四号から第七号までの業務» ∈ w.«第十七条の三_業務が該当する記述» u ∧
      (¬ «第十七条の三第二項第三十六号_信託兼営銀行に相当するものがない場合» w (w.«業務を営む者» u) ∨ w.«第十七条の三_信託専門会社等が信託業法第二十一条第二項の承認を受けた業務に係る» u = true) ∧
      w.«第十七条の三_兼営法施行令第三条第三号又は兼営法施行規則第三条第一項第三号若しくは第四号に掲げる業務に該当する» u = false)
    («第十七条の三第二項第六号の業務» w u ∨ «第十七条の三第二項第三十五号の業務» w u)

instance (w : «第十七条の三の事実») (u : Ref «銀行法».«業務») : Decidable («第十七条の三第二項第三十六号の業務» w u) := by
  unfold «第十七条の三第二項第三十六号の業務»; infer_instance

/-- 第二項第三十七号: 信託を引き受ける場合におけるその財産（不動産を除く。）の評価に関する業務。 -/
@[provision "17_3/2/37", term "信託を引き受ける場合におけるその財産（不動産を除く。）の評価に関する業務" en "business concerning appraisal of property (excluding real property) when accepting a trust"]
def «第十七条の三第二項第三十七号の業務» (w : «第十七条の三の事実») (u : Ref «銀行法».«業務») : Prop :=
  .«信託財産の評価» ∈ w.«第十七条の三_業務が該当する記述» u

instance (w : «第十七条の三の事実») (u : Ref «銀行法».«業務») : Decidable («第十七条の三第二項第三十七号の業務» w u) := by
  unfold «第十七条の三第二項第三十七号の業務»; infer_instance

/-- 第二項第三十八号: その他前各号に掲げる業務に準ずるものとして金融庁長官が定める業務（金融庁長官の定めに委ねられる。）。 -/
@[provision "17_3/2/38", term "その他前各号に掲げる業務に準ずるものとして金融庁長官が定める業務" en "business specified by the Commissioner as equivalent to those in paragraph 2" status "delegated"]
def «第十七条の三第二項第三十八号の業務» (w : «第十七条の三の事実») (u : Ref «銀行法».«業務») : Prop :=
  .«金融庁長官が定める業務» .«第二項第三十八号» ∈ w.«第十七条の三_業務が該当する記述» u

instance (w : «第十七条の三の事実») (u : Ref «銀行法».«業務») : Decidable («第十七条の三第二項第三十八号の業務» w u) := by
  unfold «第十七条の三第二項第三十八号の業務»; infer_instance

/-- 第二項第一号から第三十八号までに掲げる業務。 -/
@[provision "17_3/2/39", term "前各号に掲げる業務" en "business listed in the preceding items"]
def «第十七条の三第二項第一号から第三十八号までの業務» (w : «第十七条の三の事実») (u : Ref «銀行法».«業務») : Prop :=
  «第十七条の三第二項第一号の業務» w u ∨
  «第十七条の三第二項第一号の二の業務» w u ∨
  «第十七条の三第二項第一号の三の業務» w u ∨
  «第十七条の三第二項第一号の四の業務» w u ∨
  «第十七条の三第二項第一号の五の業務» w u ∨
  «第十七条の三第二項第一号の六の業務» w u ∨
  «第十七条の三第二項第一号の七の業務» w u ∨
  «第十七条の三第二項第一号の八の業務» w u ∨
  «第十七条の三第二項第二号の業務» w u ∨
  «第十七条の三第二項第二号の二の業務» w u ∨
  «第十七条の三第二項第二号の三の業務» w u ∨
  «第十七条の三第二項第三号の業務» w u ∨
  «第十七条の三第二項第三号の二の業務» w u ∨
  «第十七条の三第二項第三号の三の業務» w u ∨
  «第十七条の三第二項第三号の四の業務» w u ∨
  «第十七条の三第二項第三号の五の業務» w u ∨
  «第十七条の三第二項第四号の業務» w u ∨
  «第十七条の三第二項第六号の業務» w u ∨
  «第十七条の三第二項第七号の業務» w u ∨
  «第十七条の三第二項第八号の業務» w u ∨
  «第十七条の三第二項第九号の業務» w u ∨
  «第十七条の三第二項第十一号の業務» w u ∨
  «第十七条の三第二項第十二号の業務» w u ∨
  «第十七条の三第二項第十三号の業務» w u ∨
  «第十七条の三第二項第十四号の業務» w u ∨
  «第十七条の三第二項第十四号の二の業務» w u ∨
  «第十七条の三第二項第十四号の三の業務» w u ∨
  «第十七条の三第二項第十五号の業務» w u ∨
  «第十七条の三第二項第十六号の業務» w u ∨
  «第十七条の三第二項第十七号の業務» w u ∨
  «第十七条の三第二項第十八号の業務» w u ∨
  «第十七条の三第二項第十八号の二の業務» w u ∨
  «第十七条の三第二項第十八号の三の業務» w u ∨
  «第十七条の三第二項第十八号の四の業務» w u ∨
  «第十七条の三第二項第十八号の五の業務» w u ∨
  «第十七条の三第二項第十九号の業務» w u ∨
  «第十七条の三第二項第二十号の業務» w u ∨
  «第十七条の三第二項第二十一号の業務» w u ∨
  «第十七条の三第二項第二十二号の業務» w u ∨
  «第十七条の三第二項第二十三号の業務» w u ∨
  «第十七条の三第二項第二十四号の業務» w u ∨
  «第十七条の三第二項第二十六号の業務» w u ∨
  «第十七条の三第二項第二十七号の業務» w u ∨
  «第十七条の三第二項第二十八号の業務» w u ∨
  «第十七条の三第二項第二十九号の業務» w u ∨
  «第十七条の三第二項第三十号の業務» w u ∨
  «第十七条の三第二項第三十一号の業務» w u ∨
  «第十七条の三第二項第三十二号の業務» w u ∨
  «第十七条の三第二項第三十三号の業務» w u ∨
  «第十七条の三第二項第三十四号の業務» w u ∨
  «第十七条の三第二項第三十五号の業務» w u ∨
  «第十七条の三第二項第三十六号の業務» w u ∨
  «第十七条の三第二項第三十七号の業務» w u ∨
  «第十七条の三第二項第三十八号の業務» w u

instance (w : «第十七条の三の事実») (u : Ref «銀行法».«業務») :
    Decidable («第十七条の三第二項第一号から第三十八号までの業務» w u) := by
  unfold «第十七条の三第二項第一号から第三十八号までの業務»; infer_instance

/-- 第二項第三十九号: 前各号に掲げる業務に附帯する業務（当該各号に掲げる業務を営む者が営むものに限る。）。 -/
@[provision "17_3/2/39", term "前各号に掲げる業務に附帯する業務（当該各号に掲げる業務を営む者が営むものに限る。）" en "business incidental to the business listed in the preceding items (limited to what is carried on by the person carrying on the business listed in those items)"]
def «第十七条の三第二項第三十九号の業務» (w : «第十七条の三の事実») (u : Ref «銀行法».«業務») : Prop :=
  ∃ m ∈ «第十七条の三_附帯の対象となる業務» w u, «第十七条の三第二項第一号から第三十八号までの業務» w m

instance (w : «第十七条の三の事実») (u : Ref «銀行法».«業務») :
    Decidable («第十七条の三第二項第三十九号の業務» w u) := by
  unfold «第十七条の三第二項第三十九号の業務»; infer_instance

/-- 第二項: 法第十六条の二第二項第二号に規定する内閣府令で定めるもの（金融関連業務）は、第一号から第三十九号までに
掲げるものとする。 -/
@[provision "17_3/2", term "法第十六条の二第二項第二号に規定する内閣府令で定めるものは、次に掲げるものとする" en "what is specified by Cabinet Office Order under Article 16-2(2)(ii) of the Act is the following", defines «銀行法».«金融関連業務»]
def «第十七条の三第二項の業務» (w : «第十七条の三の事実») (u : Ref «銀行法».«業務») : Prop :=
  «第十七条の三第二項第一号から第三十八号までの業務» w u ∨ «第十七条の三第二項第三十九号の業務» w u

instance (w : «第十七条の三の事実») (u : Ref «銀行法».«業務») : Decidable («第十七条の三第二項の業務» w u) := by
  unfold «第十七条の三第二項の業務»; infer_instance


/-! ## 第三項（証券専門関連業務） -/

/-- 第三項第一号: 前項第十九号から第二十三号までに掲げる業務。 -/
@[provision "17_3/3/1", term "前項第十九号から第二十三号までに掲げる業務" en "business listed in items 19 to 23 of the preceding paragraph"]
def «第十七条の三第三項第一号の業務» (w : «第十七条の三の事実») (u : Ref «銀行法».«業務») : Prop :=
  «第十七条の三第二項第十九号の業務» w u ∨
  «第十七条の三第二項第二十号の業務» w u ∨
  «第十七条の三第二項第二十一号の業務» w u ∨
  «第十七条の三第二項第二十二号の業務» w u ∨
  «第十七条の三第二項第二十三号の業務» w u

instance (w : «第十七条の三の事実») (u : Ref «銀行法».«業務») : Decidable («第十七条の三第三項第一号の業務» w u) := by
  unfold «第十七条の三第三項第一号の業務»; infer_instance

/-- 第三項第二号: その他前号に掲げる業務に準ずるものとして金融庁長官が定める業務（金融庁長官の定めに委ねられる。）。 -/
@[provision "17_3/3/2", term "その他前号に掲げる業務に準ずるものとして金融庁長官が定める業務" en "business specified by the Commissioner as equivalent to paragraph 3, item 1" status "delegated"]
def «第十七条の三第三項第二号の業務» (w : «第十七条の三の事実») (u : Ref «銀行法».«業務») : Prop :=
  .«金融庁長官が定める業務» .«第三項第二号» ∈ w.«第十七条の三_業務が該当する記述» u

instance (w : «第十七条の三の事実») (u : Ref «銀行法».«業務») : Decidable («第十七条の三第三項第二号の業務» w u) := by
  unfold «第十七条の三第三項第二号の業務»; infer_instance

/-- 第三項第一号又は第二号に掲げる業務。 -/
@[provision "17_3/3/3", term "前二号に掲げる業務" en "business listed in the preceding two items"]
def «第十七条の三第三項第一号又は第二号の業務» (w : «第十七条の三の事実») (u : Ref «銀行法».«業務») : Prop :=
  «第十七条の三第三項第一号の業務» w u ∨ «第十七条の三第三項第二号の業務» w u

instance (w : «第十七条の三の事実») (u : Ref «銀行法».«業務») : Decidable («第十七条の三第三項第一号又は第二号の業務» w u) := by
  unfold «第十七条の三第三項第一号又は第二号の業務»; infer_instance

/-- 第三項第三号: 前項第三十九号に掲げる業務のうち、前二号に掲げる業務に附帯する業務に係るもの。 -/
@[provision "17_3/3/3", term "前項第三十九号に掲げる業務のうち、前二号に掲げる業務に附帯する業務に係るもの" en "of the business listed in item 39 of the preceding paragraph, what relates to business incidental to the business listed in the preceding two items"]
def «第十七条の三第三項第三号の業務» (w : «第十七条の三の事実») (u : Ref «銀行法».«業務») : Prop :=
  «第十七条の三第二項第三十九号の業務» w u ∧
    ∃ m ∈ «第十七条の三_附帯の対象となる業務» w u, «第十七条の三第三項第一号又は第二号の業務» w m

instance (w : «第十七条の三の事実») (u : Ref «銀行法».«業務») : Decidable («第十七条の三第三項第三号の業務» w u) := by
  unfold «第十七条の三第三項第三号の業務»; infer_instance

/-- 第三項: 法第十六条の二第二項第三号に規定する内閣府令で定めるもの（証券専門関連業務）は、第一号から第三号までに掲げる
ものとする。 -/
@[provision "17_3/3", term "法第十六条の二第二項第三号に規定する内閣府令で定めるものは、次に掲げるものとする" en "what is specified by Cabinet Office Order under Article 16-2(2)(iii) of the Act is the following", defines «銀行法».«証券専門関連業務»]
def «第十七条の三第三項の業務» (w : «第十七条の三の事実») (u : Ref «銀行法».«業務») : Prop :=
  «第十七条の三第三項第一号又は第二号の業務» w u ∨ «第十七条の三第三項第三号の業務» w u

instance (w : «第十七条の三の事実») (u : Ref «銀行法».«業務») : Decidable («第十七条の三第三項の業務» w u) := by
  unfold «第十七条の三第三項の業務»; infer_instance

/-! ## 第四項（保険専門関連業務） -/

/-- 第四項第一号: 第二項第二十四号から第三十四号までに掲げる業務。 -/
@[provision "17_3/4/1", term "第二項第二十四号から第三十四号までに掲げる業務" en "business listed in items 24 to 34 of paragraph 2"]
def «第十七条の三第四項第一号の業務» (w : «第十七条の三の事実») (u : Ref «銀行法».«業務») : Prop :=
  «第十七条の三第二項第二十四号の業務» w u ∨
  «第十七条の三第二項第二十六号の業務» w u ∨
  «第十七条の三第二項第二十七号の業務» w u ∨
  «第十七条の三第二項第二十八号の業務» w u ∨
  «第十七条の三第二項第二十九号の業務» w u ∨
  «第十七条の三第二項第三十号の業務» w u ∨
  «第十七条の三第二項第三十一号の業務» w u ∨
  «第十七条の三第二項第三十二号の業務» w u ∨
  «第十七条の三第二項第三十三号の業務» w u ∨
  «第十七条の三第二項第三十四号の業務» w u

instance (w : «第十七条の三の事実») (u : Ref «銀行法».«業務») : Decidable («第十七条の三第四項第一号の業務» w u) := by
  unfold «第十七条の三第四項第一号の業務»; infer_instance

/-- 第四項第二号: その他前号に掲げる業務に準ずるものとして金融庁長官が定める業務（金融庁長官の定めに委ねられる。）。 -/
@[provision "17_3/4/2", term "その他前号に掲げる業務に準ずるものとして金融庁長官が定める業務" en "business specified by the Commissioner as equivalent to paragraph 4, item 1" status "delegated"]
def «第十七条の三第四項第二号の業務» (w : «第十七条の三の事実») (u : Ref «銀行法».«業務») : Prop :=
  .«金融庁長官が定める業務» .«第四項第二号» ∈ w.«第十七条の三_業務が該当する記述» u

instance (w : «第十七条の三の事実») (u : Ref «銀行法».«業務») : Decidable («第十七条の三第四項第二号の業務» w u) := by
  unfold «第十七条の三第四項第二号の業務»; infer_instance

/-- 第四項第一号又は第二号に掲げる業務。 -/
@[provision "17_3/4/3", term "前二号に掲げる業務" en "business listed in the preceding two items"]
def «第十七条の三第四項第一号又は第二号の業務» (w : «第十七条の三の事実») (u : Ref «銀行法».«業務») : Prop :=
  «第十七条の三第四項第一号の業務» w u ∨ «第十七条の三第四項第二号の業務» w u

instance (w : «第十七条の三の事実») (u : Ref «銀行法».«業務») : Decidable («第十七条の三第四項第一号又は第二号の業務» w u) := by
  unfold «第十七条の三第四項第一号又は第二号の業務»; infer_instance

/-- 第四項第三号: 第二項第三十九号に掲げる業務のうち、前二号に掲げる業務に附帯する業務に係るもの。 -/
@[provision "17_3/4/3", term "第二項第三十九号に掲げる業務のうち、前二号に掲げる業務に附帯する業務に係るもの" en "of the business listed in item 39 of paragraph 2, what relates to business incidental to the business listed in the preceding two items"]
def «第十七条の三第四項第三号の業務» (w : «第十七条の三の事実») (u : Ref «銀行法».«業務») : Prop :=
  «第十七条の三第二項第三十九号の業務» w u ∧
    ∃ m ∈ «第十七条の三_附帯の対象となる業務» w u, «第十七条の三第四項第一号又は第二号の業務» w m

instance (w : «第十七条の三の事実») (u : Ref «銀行法».«業務») : Decidable («第十七条の三第四項第三号の業務» w u) := by
  unfold «第十七条の三第四項第三号の業務»; infer_instance

/-- 第四項: 法第十六条の二第二項第四号に規定する内閣府令で定めるもの（保険専門関連業務）は、第一号から第三号までに掲げる
ものとする。 -/
@[provision "17_3/4", term "法第十六条の二第二項第四号に規定する内閣府令で定めるものは、次に掲げるものとする" en "what is specified by Cabinet Office Order under Article 16-2(2)(iv) of the Act is the following", defines «銀行法».«保険専門関連業務»]
def «第十七条の三第四項の業務» (w : «第十七条の三の事実») (u : Ref «銀行法».«業務») : Prop :=
  «第十七条の三第四項第一号又は第二号の業務» w u ∨ «第十七条の三第四項第三号の業務» w u

instance (w : «第十七条の三の事実») (u : Ref «銀行法».«業務») : Decidable («第十七条の三第四項の業務» w u) := by
  unfold «第十七条の三第四項の業務»; infer_instance

/-! ## 第五項（信託専門関連業務） -/

/-- 第五項第一号: 第二項第三十五号から第三十七号までに掲げる業務。 -/
@[provision "17_3/5/1", term "第二項第三十五号から第三十七号までに掲げる業務" en "business listed in items 35 to 37 of paragraph 2"]
def «第十七条の三第五項第一号の業務» (w : «第十七条の三の事実») (u : Ref «銀行法».«業務») : Prop :=
  «第十七条の三第二項第三十五号の業務» w u ∨
  «第十七条の三第二項第三十六号の業務» w u ∨
  «第十七条の三第二項第三十七号の業務» w u

instance (w : «第十七条の三の事実») (u : Ref «銀行法».«業務») : Decidable («第十七条の三第五項第一号の業務» w u) := by
  unfold «第十七条の三第五項第一号の業務»; infer_instance

/-- 第五項第二号: その他前号に掲げる業務に準ずるものとして金融庁長官が定める業務（金融庁長官の定めに委ねられる。）。 -/
@[provision "17_3/5/2", term "その他前号に掲げる業務に準ずるものとして金融庁長官が定める業務" en "business specified by the Commissioner as equivalent to paragraph 5, item 1" status "delegated"]
def «第十七条の三第五項第二号の業務» (w : «第十七条の三の事実») (u : Ref «銀行法».«業務») : Prop :=
  .«金融庁長官が定める業務» .«第五項第二号» ∈ w.«第十七条の三_業務が該当する記述» u

instance (w : «第十七条の三の事実») (u : Ref «銀行法».«業務») : Decidable («第十七条の三第五項第二号の業務» w u) := by
  unfold «第十七条の三第五項第二号の業務»; infer_instance

/-- 第五項第一号又は第二号に掲げる業務。 -/
@[provision "17_3/5/3", term "前二号に掲げる業務" en "business listed in the preceding two items"]
def «第十七条の三第五項第一号又は第二号の業務» (w : «第十七条の三の事実») (u : Ref «銀行法».«業務») : Prop :=
  «第十七条の三第五項第一号の業務» w u ∨ «第十七条の三第五項第二号の業務» w u

instance (w : «第十七条の三の事実») (u : Ref «銀行法».«業務») : Decidable («第十七条の三第五項第一号又は第二号の業務» w u) := by
  unfold «第十七条の三第五項第一号又は第二号の業務»; infer_instance

/-- 第五項第三号: 第二項第三十九号に掲げる業務のうち、前二号に掲げる業務に附帯する業務に係るもの。 -/
@[provision "17_3/5/3", term "第二項第三十九号に掲げる業務のうち、前二号に掲げる業務に附帯する業務に係るもの" en "of the business listed in item 39 of paragraph 2, what relates to business incidental to the business listed in the preceding two items"]
def «第十七条の三第五項第三号の業務» (w : «第十七条の三の事実») (u : Ref «銀行法».«業務») : Prop :=
  «第十七条の三第二項第三十九号の業務» w u ∧
    ∃ m ∈ «第十七条の三_附帯の対象となる業務» w u, «第十七条の三第五項第一号又は第二号の業務» w m

instance (w : «第十七条の三の事実») (u : Ref «銀行法».«業務») : Decidable («第十七条の三第五項第三号の業務» w u) := by
  unfold «第十七条の三第五項第三号の業務»; infer_instance

/-- 第五項: 法第十六条の二第二項第五号に規定する内閣府令で定めるもの（信託専門関連業務）は、第一号から第三号までに掲げる
ものとする。 -/
@[provision "17_3/5", term "法第十六条の二第二項第五号に規定する内閣府令で定めるものは、次に掲げるものとする" en "what is specified by Cabinet Office Order under Article 16-2(2)(v) of the Act is the following", defines «銀行法».«信託専門関連業務»]
def «第十七条の三第五項の業務» (w : «第十七条の三の事実») (u : Ref «銀行法».«業務») : Prop :=
  «第十七条の三第五項第一号又は第二号の業務» w u ∨ «第十七条の三第五項第三号の業務» w u

instance (w : «第十七条の三の事実») (u : Ref «銀行法».«業務») : Decidable («第十七条の三第五項の業務» w u) := by
  unfold «第十七条の三第五項の業務»; infer_instance

end «銀行法施行規則»
