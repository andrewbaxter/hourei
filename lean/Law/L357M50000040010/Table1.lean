import Horei
import Law.L129AC0000000089.Persons
import Law.L356AC0000000059.Art5
import Law.L357M50000040010.Art13_6_3
import Law.L357M50000040010.Art19_2

/-! # 銀行法施行規則 別表第一（第十九条の二第一項第三号ハ関係）

銀行の説明書類に業務の状況を示す指標として記載する事項（第十九条の二第一項第三号ハ）を項目ごとに定める表。
表の行ごとに、記載する事項（各号）を `«別表第一の記載事項»` の一覧としてデータで符号化し、説明書類に記載した事項が
それをすべて含むかを `«別表第一に掲げる事項を記載した»` で判断する。

読み方（関係による符号化。`Horei.Relation`）:

* 説明書類は法第二十一条の実体 `«第二十一条の説明書類»` であり、当該銀行はその説明書類を作成すべき者
  （第十九条の二の `«第十九条の二_当該銀行»`）である。業務の状況を示す指標として記載した事項は説明書類の事実とする
  （旧符号化は説明書類の記録に第十九条の二の説明書類の記録と第十三条の六の三の銀行の記録を持たせていた。）。
  状況 `«別表第一の事実»` は第十九条の二、第十三条の六の三、法第五条（資本金の額）の状況を合わせる。
* 各行の定義（`«別表第一第二行»` など）の span はその行の全文であり、各号の事項（`«別表第一の記載事項»` の構成子）、
  行の条件（第五行第一号括弧書、第六行の「信託業務を営む場合に限る」）を合わせる。
* 中間説明書類であるかは第十九条の二の `«第十九条の二_中間説明書類»` で判断し、第二行第六号は中間説明書類には
  総資産中間純利益率及び資本中間純利益率を、それ以外には総資産当期純利益率及び資本当期純利益率を求めるものと読む。
* 第五行第一号の「銀行が特定取引勘定を設けている場合を除く」は第十三条の六の三第三項の
  `«第十三条の六の三_特定取引勘定設置銀行»` を当該銀行について、第六行の「信託業務を営む場合に限る」は第十九条の二の
  `«第十九条の二_信託業務を営む»`（金融機関の信託業務の兼営等に関する法律第一条第一項。プレースホルダー）で判断する。
* 貸出金及び金銭信託等に係る貸出金はそれぞれ実体（`«別表第一の貸出金»`、`«別表第一の金銭信託等に係る貸出金»`）で
  あり、当該銀行の貸出金の一覧、貸出先（人）、残高等を事実とする。第四行第六号・第六行第十一号の「中小企業等」は
  貸出先が会社（法第二条の `«会社»`）であれば資本金の額（法第五条の `«資本金の額»`）、常時使用する従業員の数及び
  卸売業、サービス業、小売業及び飲食店のいずれであるか（括弧書ただし書の業種。この順に見る。）で、会社でなければ
  個人（`«民法».«個人»`）であるかで判断する（旧符号化は業種を「その他の業種」を含む列挙と上限の補助定義で表していたが、
  本文にない「その他の業種」を除き、上限は定義に畳み込んだ。）。中小企業等に対する貸出金残高は、外国に所在する営業所の
  貸出金及び特別国際金融取引勘定に係る貸出金を除いて合計し、貸出金の総額に占める割合の分母も同じ除外をした総額と読む。
  第六行第十一号の中小企業等は第四行第六号と同文であり、同じ定義を用いる。
* 第四行第七号の特定海外債権（特定海外債権引当金勘定の引当対象となる貸出金）の国別の残高は、当該銀行について
  特定海外債権のある国（銀行法施行令の実体 `«国»`）ごとの残高を入力（会計上の区分）とし、国別の残高を記載すべき国は
  残高の五パーセント以上を占める国（整数で `残高 × 100 ≥ 合計 × 5`）とする（旧符号化は国の番号の記録であつた。
  国の一覧を返す補助定義は除いた。）。
* 各指標の数値の正しさ（平均残高、利回り等の計算）は表が定めておらず、記載したかだけを判断する。
* 第十九条の二のプレースホルダー `«第十九条の二_別表第一に掲げる事項を記載した»` に当たる判断を本表で定める
  （`defines`）。
-/

open Horei «銀行法»

namespace «銀行法施行規則»

instrument "357M50000040010" "357M50000040010_20260930_508M60000002086" "府省令" "銀行法施行規則"

/-! ## 表の列 -/

/-- 記載する事項（第二列）に掲げる事項。 -/
@[provision "別表第一/1", term "記載する事項" en "matters to be stated"]
inductive «別表第一の記載事項» where
  /-- 第二行一: 業務粗利益、業務粗利益率、業務純益、実質業務純益、コア業務純益及びコア業務純益（投資信託解約損益を
  除く。）。 -/
  | «業務粗利益等»
  /-- 第二行二: 国内業務部門並びに国際業務部門の区分ごとの資金運用収支、役務取引等収支、特定取引収支及びその他業務
  収支。 -/
  | «部門別の資金運用収支等»
  /-- 第二行三: 国内業務部門並びに国際業務部門の区分ごとの資金運用勘定並びに資金調達勘定の平均残高、利息、利回り及び
  資金利ざや。 -/
  | «部門別の資金運用勘定及び資金調達勘定の平均残高等»
  /-- 第二行四: 国内業務部門並びに国際業務部門の区分ごとの受取利息及び支払利息の増減。 -/
  | «部門別の受取利息及び支払利息の増減»
  /-- 第二行五: 総資産経常利益率及び資本経常利益率。 -/
  | «総資産経常利益率及び資本経常利益率»
  /-- 第二行六前段: 総資産中間純利益率及び資本中間純利益率。 -/
  | «総資産中間純利益率及び資本中間純利益率»
  /-- 第二行六後段: 総資産当期純利益率及び資本当期純利益率。 -/
  | «総資産当期純利益率及び資本当期純利益率»
  /-- 第三行一: 国内業務部門及び国際業務部門の区分ごとの流動性預金、定期性預金、譲渡性預金その他の預金の平均残高。 -/
  | «部門別の預金の平均残高»
  /-- 第三行二: 固定金利定期預金、変動金利定期預金及びその他の区分ごとの定期預金の残存期間別の残高。 -/
  | «定期預金の残存期間別の残高»
  /-- 第四行一: 国内業務部門並びに国際業務部門の区分ごとの手形貸付、証書貸付、当座貸越及び割引手形の平均残高。 -/
  | «部門別の貸出金の平均残高»
  /-- 第四行二: 固定金利及び変動金利の区分ごとの貸出金の残存期間別の残高。 -/
  | «貸出金の残存期間別の残高»
  /-- 第四行三: 担保の種類別（有価証券、債権、商品、不動産、保証及び信用の区分）の貸出金残高及び支払承諾見返額。 -/
  | «担保の種類別の貸出金残高及び支払承諾見返額»
  /-- 第四行四: 使途別（設備資金及び運転資金の区分）の貸出金残高。 -/
  | «使途別の貸出金残高»
  /-- 第四行五: 業種別の貸出金残高及び貸出金の総額に占める割合。 -/
  | «業種別の貸出金残高及び割合»
  /-- 第四行六: 中小企業等に対する貸出金（外国に所在する営業所の貸出金及び特別国際金融取引勘定に係る貸出金を除く。）
  残高及び貸出金の総額に占める割合。 -/
  | «中小企業等に対する貸出金残高及び割合»
  /-- 第四行七: 特定海外債権残高の五パーセント以上を占める国別の残高。 -/
  | «特定海外債権の国別の残高»
  /-- 第四行八: 国内業務部門並びに国際業務部門の区分ごとの預貸率の期末値及び期中平均値。 -/
  | «部門別の預貸率»
  /-- 第五行一: 商品有価証券の種類別（商品国債、商品地方債、商品政府保証債及びその他の商品有価証券の区分）の
  平均残高。 -/
  | «商品有価証券の種類別の平均残高»
  /-- 第五行二: 有価証券の種類別（国債、地方債、短期社債、社債、株式、外国債券及び外国株式その他の証券の区分）の
  残存期間別の残高。 -/
  | «有価証券の種類別の残存期間別の残高»
  /-- 第五行三: 国内業務部門及び国際業務部門の区分ごとの有価証券の種類別の平均残高。 -/
  | «部門別の有価証券の種類別の平均残高»
  /-- 第五行四: 国内業務部門並びに国際業務部門の区分ごとの預証率の期末値及び期中平均値。 -/
  | «部門別の預証率»
  /-- 第六行一: 金融機関の信託業務の兼営等に関する法律施行規則別紙様式第八号の七の信託財産残高表（注記事項を
  含む。）。 -/
  | «信託財産残高表»
  /-- 第六行二: 金銭信託、年金信託、財産形成給付信託及び貸付信託（金銭信託等）の受託残高。 -/
  | «金銭信託等の受託残高»
  /-- 第六行三: 元本補塡契約のある信託（信託財産の運用のため再信託された信託を含む。）の種類別の受託残高。 -/
  | «元本補塡契約のある信託の種類別の受託残高»
  /-- 第六行四: 信託期間別の金銭信託及び貸付信託の元本残高。 -/
  | «信託期間別の金銭信託及び貸付信託の元本残高»
  /-- 第六行五: 金銭信託等の種類別の貸出金、有価証券、電子決済手段及び暗号資産の区分ごとの運用残高。 -/
  | «金銭信託等の種類別の運用残高»
  /-- 第六行六: 金銭信託等に係る貸出金の科目別（証書貸付、手形貸付及び割引手形の区分）の残高。 -/
  | «金銭信託等に係る貸出金の科目別の残高»
  /-- 第六行七: 金銭信託等に係る貸出金の契約期間別の残高。 -/
  | «金銭信託等に係る貸出金の契約期間別の残高»
  /-- 第六行八: 担保の種類別（有価証券、債権、商品、不動産、保証及び信用の区分）の金銭信託等に係る貸出金残高。 -/
  | «担保の種類別の金銭信託等に係る貸出金残高»
  /-- 第六行九: 使途別（設備資金及び運転資金の区分）の金銭信託等に係る貸出金残高。 -/
  | «使途別の金銭信託等に係る貸出金残高»
  /-- 第六行十: 業種別の金銭信託等に係る貸出金残高及び貸出金の総額に占める割合。 -/
  | «業種別の金銭信託等に係る貸出金残高及び割合»
  /-- 第六行十一: 中小企業等に対する金銭信託等に係る貸出金残高及び貸出金の総額に占める割合。 -/
  | «中小企業等に対する金銭信託等に係る貸出金残高及び割合»
  /-- 第六行十二: 金銭信託等に係る有価証券の種類別（国債、地方債、短期社債、社債及び株式その他の証券の区分）の
  残高。 -/
  | «金銭信託等に係る有価証券の種類別の残高»
  /-- 第六行十三: 電子決済手段の種類別の残高。 -/
  | «電子決済手段の種類別の残高»
  /-- 第六行十四: 暗号資産の種類別の残高。 -/
  | «暗号資産の種類別の残高»
  deriving Repr, DecidableEq
attribute [provision "別表第一/2", term "業務粗利益、業務粗利益率、業務純益、実質業務純益、コア業務純益及びコア業務純益（投資信託解約損益を除く。）" en "gross operating profit, gross operating profit ratio, net operating profit, actual net operating profit, core net operating profit and core net operating profit (excluding gains and losses on cancellation of investment trusts)"] «銀行法施行規則».«別表第一の記載事項».«業務粗利益等»
attribute [provision "別表第一/2", term "国内業務部門並びに国際業務部門の区分ごとの資金運用収支、役務取引等収支、特定取引収支及びその他業務収支" en "net interest income, net fees and commissions, net trading income and net other operating income by domestic and international operations"] «銀行法施行規則».«別表第一の記載事項».«部門別の資金運用収支等»
attribute [provision "別表第一/2", term "国内業務部門並びに国際業務部門の区分ごとの資金運用勘定並びに資金調達勘定の平均残高、利息、利回り及び資金利ざや" en "average balances, interest, yields and interest margin of interest-earning and interest-bearing accounts by domestic and international operations"] «銀行法施行規則».«別表第一の記載事項».«部門別の資金運用勘定及び資金調達勘定の平均残高等»
attribute [provision "別表第一/2", term "国内業務部門並びに国際業務部門の区分ごとの受取利息及び支払利息の増減" en "changes in interest income and interest expense by domestic and international operations"] «銀行法施行規則».«別表第一の記載事項».«部門別の受取利息及び支払利息の増減»
attribute [provision "別表第一/2", term "総資産経常利益率及び資本経常利益率" en "ordinary profit to total assets ratio and ordinary profit to capital ratio"] «銀行法施行規則».«別表第一の記載事項».«総資産経常利益率及び資本経常利益率»
attribute [provision "別表第一/2", term "総資産中間純利益率及び資本中間純利益率" en "interim net income to total assets ratio and interim net income to capital ratio"] «銀行法施行規則».«別表第一の記載事項».«総資産中間純利益率及び資本中間純利益率»
attribute [provision "別表第一/2", term "総資産当期純利益率及び資本当期純利益率" en "net income to total assets ratio and net income to capital ratio"] «銀行法施行規則».«別表第一の記載事項».«総資産当期純利益率及び資本当期純利益率»
attribute [provision "別表第一/3", term "国内業務部門及び国際業務部門の区分ごとの流動性預金、定期性預金、譲渡性預金その他の預金の平均残高" en "average balances of liquid deposits, time deposits, negotiable certificates of deposit and other deposits by domestic and international operations"] «銀行法施行規則».«別表第一の記載事項».«部門別の預金の平均残高»
attribute [provision "別表第一/3", term "固定金利定期預金、変動金利定期預金及びその他の区分ごとの定期預金の残存期間別の残高" en "balances of time deposits by remaining term, by fixed-rate time deposits, floating-rate time deposits and others"] «銀行法施行規則».«別表第一の記載事項».«定期預金の残存期間別の残高»
attribute [provision "別表第一/4", term "国内業務部門並びに国際業務部門の区分ごとの手形貸付、証書貸付、当座貸越及び割引手形の平均残高" en "average balances of loans on deeds, loans on bills, overdrafts and discounted bills by domestic and international operations"] «銀行法施行規則».«別表第一の記載事項».«部門別の貸出金の平均残高»
attribute [provision "別表第一/4", term "固定金利及び変動金利の区分ごとの貸出金の残存期間別の残高" en "balances of loans by remaining term, by fixed and floating rates"] «銀行法施行規則».«別表第一の記載事項».«貸出金の残存期間別の残高»
attribute [provision "別表第一/4", term "担保の種類別（有価証券、債権、商品、不動産、保証及び信用の区分をいう。）の貸出金残高及び支払承諾見返額" en "balance of loans and customers' liabilities for acceptances and guarantees by type of collateral (securities, claims, goods, real estate, guarantees and unsecured)"] «銀行法施行規則».«別表第一の記載事項».«担保の種類別の貸出金残高及び支払承諾見返額»
attribute [provision "別表第一/4", term "使途別（設備資金及び運転資金の区分をいう。）の貸出金残高" en "balance of loans by use (capital investment funds and working funds)"] «銀行法施行規則».«別表第一の記載事項».«使途別の貸出金残高»
attribute [provision "別表第一/4", term "業種別の貸出金残高及び貸出金の総額に占める割合" en "balance of loans by industry and its ratio to total loans"] «銀行法施行規則».«別表第一の記載事項».«業種別の貸出金残高及び割合»
attribute [provision "別表第一/4", term "中小企業等（資本金三億円以下の会社若しくは常時使用する従業員が三百人以下の会社又は個人をいう。ただし、卸売業にあつては資本金一億円以下の会社若しくは常時使用する従業員が百人以下の会社又は個人を、サービス業にあつては資本金五千万円以下若しくは常時使用する従業員が百人以下の会社又は個人を、小売業及び飲食店にあつては資本金五千万円以下若しくは常時使用する従業員が五十人以下の会社又は個人をいう。）に対する貸出金（外国に所在する営業所の貸出金及び特別国際金融取引勘定に係る貸出金を除く。）残高及び貸出金の総額に占める割合" en "balance of loans to small and medium-sized enterprises, etc. (excluding loans of business offices located in foreign countries and loans pertaining to the special international financial transactions account) and its ratio to total loans"] «銀行法施行規則».«別表第一の記載事項».«中小企業等に対する貸出金残高及び割合»
attribute [provision "別表第一/4", term "特定海外債権（特定海外債権引当金勘定の引当対象となる貸出金をいう。）残高の五パーセント以上を占める国別の残高" en "balances by country for countries accounting for five percent or more of the balance of specified overseas claims (loans subject to the reserve for specified overseas claims)"] «銀行法施行規則».«別表第一の記載事項».«特定海外債権の国別の残高»
attribute [provision "別表第一/4", term "国内業務部門並びに国際業務部門の区分ごとの預貸率の期末値及び期中平均値" en "period-end and average loan-to-deposit ratio by domestic and international operations"] «銀行法施行規則».«別表第一の記載事項».«部門別の預貸率»
attribute [provision "別表第一/5", term "商品有価証券の種類別（商品国債、商品地方債、商品政府保証債及びその他の商品有価証券の区分をいう。）の平均残高" en "average balance of trading securities by type (trading national government bonds, trading local government bonds, trading government-guaranteed bonds and other trading securities)"] «銀行法施行規則».«別表第一の記載事項».«商品有価証券の種類別の平均残高»
attribute [provision "別表第一/5", term "有価証券の種類別（国債、地方債、短期社債、社債、株式、外国債券及び外国株式その他の証券の区分をいう。）の残存期間別の残高" en "balances of securities by type (national government bonds, local government bonds, short-term corporate bonds, corporate bonds, shares, foreign bonds, foreign shares and other securities) by remaining term"] «銀行法施行規則».«別表第一の記載事項».«有価証券の種類別の残存期間別の残高»
attribute [provision "別表第一/5", term "国内業務部門及び国際業務部門の区分ごとの有価証券の種類別（国債、地方債、短期社債、社債、株式、外国債券及び外国株式その他の証券の区分をいう。）の平均残高" en "average balances of securities by type (national government bonds, local government bonds, short-term corporate bonds, corporate bonds, shares, foreign bonds, foreign shares and other securities) by domestic and international operations"] «銀行法施行規則».«別表第一の記載事項».«部門別の有価証券の種類別の平均残高»
attribute [provision "別表第一/5", term "国内業務部門並びに国際業務部門の区分ごとの預証率の期末値及び期中平均値" en "period-end and average securities-to-deposit ratio by domestic and international operations"] «銀行法施行規則».«別表第一の記載事項».«部門別の預証率»
attribute [provision "別表第一/6", term "金融機関の信託業務の兼営等に関する法律施行規則別紙様式第八号の七の信託財産残高表（注記事項を含む。）" en "statement of trust property balances in Form 8-7 of the Regulation for Enforcement of the Act on Concurrent Operation of Trust Business by Financial Institutions (including notes)"] «銀行法施行規則».«別表第一の記載事項».«信託財産残高表»
attribute [provision "別表第一/6", term "金銭信託、年金信託、財産形成給付信託及び貸付信託（以下「金銭信託等」という。）の受託残高" en "balance of entrusted money trusts, pension trusts, property accumulation benefit trusts and loan trusts (“money trusts, etc.”)"] «銀行法施行規則».«別表第一の記載事項».«金銭信託等の受託残高»
attribute [provision "別表第一/6", term "元本補塡契約のある信託（信託財産の運用のため再信託された信託を含む。）の種類別の受託残高" en "balance of entrusted trusts with principal compensation contracts (including trusts re-entrusted for managing trust property) by type"] «銀行法施行規則».«別表第一の記載事項».«元本補塡契約のある信託の種類別の受託残高»
attribute [provision "別表第一/6", term "信託期間別の金銭信託及び貸付信託の元本残高" en "principal balance of money trusts and loan trusts by trust period"] «銀行法施行規則».«別表第一の記載事項».«信託期間別の金銭信託及び貸付信託の元本残高»
attribute [provision "別表第一/6", term "金銭信託等の種類別の貸出金、有価証券、電子決済手段及び暗号資産の区分ごとの運用残高" en "balance invested by type of money trusts, etc., divided into loans, securities, electronic payment instruments and crypto-assets"] «銀行法施行規則».«別表第一の記載事項».«金銭信託等の種類別の運用残高»
attribute [provision "別表第一/6", term "金銭信託等に係る貸出金の科目別（証書貸付、手形貸付及び割引手形の区分をいう。）の残高" en "balance of loans pertaining to money trusts, etc. by account item (loans on deeds, loans on bills and discounted bills)"] «銀行法施行規則».«別表第一の記載事項».«金銭信託等に係る貸出金の科目別の残高»
attribute [provision "別表第一/6", term "金銭信託等に係る貸出金の契約期間別の残高" en "balance of loans pertaining to money trusts, etc. by contract period"] «銀行法施行規則».«別表第一の記載事項».«金銭信託等に係る貸出金の契約期間別の残高»
attribute [provision "別表第一/6", term "担保の種類別（有価証券、債権、商品、不動産、保証及び信用の区分をいう。）の金銭信託等に係る貸出金残高" en "balance of loans pertaining to money trusts, etc. by type of collateral (securities, claims, goods, real estate, guarantees and unsecured)"] «銀行法施行規則».«別表第一の記載事項».«担保の種類別の金銭信託等に係る貸出金残高»
attribute [provision "別表第一/6", term "使途別（設備資金及び運転資金の区分をいう。）の金銭信託等に係る貸出金残高" en "balance of loans pertaining to money trusts, etc. by use (capital investment funds and working funds)"] «銀行法施行規則».«別表第一の記載事項».«使途別の金銭信託等に係る貸出金残高»
attribute [provision "別表第一/6", term "業種別の金銭信託等に係る貸出金残高及び貸出金の総額に占める割合" en "balance of loans pertaining to money trusts, etc. by industry and its ratio to total loans"] «銀行法施行規則».«別表第一の記載事項».«業種別の金銭信託等に係る貸出金残高及び割合»
attribute [provision "別表第一/6", term "中小企業等（資本金三億円以下の会社若しくは常時使用する従業員が三百人以下の会社又は個人をいう。ただし、卸売業にあつては資本金一億円以下の会社若しくは常時使用する従業員が百人以下の会社又は個人を、サービス業にあつては資本金五千万円以下若しくは常時使用する従業員が百人以下の会社又は個人を、小売業及び飲食店にあつては資本金五千万円以下若しくは常時使用する従業員が五十人以下の会社又は個人をいう。）に対する金銭信託等に係る貸出金残高及び貸出金の総額に占める割合" en "balance of loans pertaining to money trusts, etc. to small and medium-sized enterprises, etc. and its ratio to total loans"] «銀行法施行規則».«別表第一の記載事項».«中小企業等に対する金銭信託等に係る貸出金残高及び割合»
attribute [provision "別表第一/6", term "金銭信託等に係る有価証券の種類別（国債、地方債、短期社債、社債及び株式その他の証券の区分をいう。）の残高" en "balance of securities pertaining to money trusts, etc. by type (national government bonds, local government bonds, short-term corporate bonds, corporate bonds, shares and other securities)"] «銀行法施行規則».«別表第一の記載事項».«金銭信託等に係る有価証券の種類別の残高»
attribute [provision "別表第一/6", term "電子決済手段の種類別の残高" en "balance of electronic payment instruments by type"] «銀行法施行規則».«別表第一の記載事項».«電子決済手段の種類別の残高»
attribute [provision "別表第一/6", term "暗号資産の種類別の残高" en "balance of crypto-assets by type"] «銀行法施行規則».«別表第一の記載事項».«暗号資産の種類別の残高»

/-! ## 事実 -/

/-- 第四行六: 一の貸出金。 -/
@[provision "別表第一/4", term "貸出金" context "に対する貸出金（" en "loan", entity]
structure «別表第一の貸出金» where
  deriving Repr, DecidableEq

/-- 第六行十一: 一の金銭信託等に係る貸出金。 -/
@[provision "別表第一/6", term "金銭信託等に係る貸出金" context "に対する金銭信託等に係る貸出金" en "loan pertaining to money trusts, etc.", entity]
structure «別表第一の金銭信託等に係る貸出金» where
  deriving Repr, DecidableEq

/-- 別表第一の判断に必要な、銀行の説明書類（第十九条の二）、特定取引勘定（第十三条の六の三）、貸出先の資本金の額
（法第五条）、当該銀行の貸出金・金銭信託等に係る貸出金・特定海外債権、説明書類に記載した事項に関する事実。 -/
@[provision "別表第一", situation]
structure «別表第一の事実» extends «第十九条の二の事実», «第十三条の六の三の事実», «第五条の事実» where
  /-- 別表第一: その説明書類に業務の状況を示す指標として記載した事項（挙げたものがすべてである。）。 -/
  «別表第一_記載した事項» : Ref «第二十一条の説明書類» → List «別表第一の記載事項»
  /-- 第四行六: その銀行の貸出金（挙げたものがすべてである。）。 -/
  «別表第一_銀行の貸出金» : Ref «民法».«人» → List (Ref «別表第一の貸出金»)
  /-- 第四行六: その貸出金の貸出先（その者に対する貸出金である。）。 -/
  «別表第一_貸出金の貸出先» : Ref «別表第一の貸出金» → Ref «民法».«人»
  /-- 第四行六: その貸出金の残高（円）。 -/
  «別表第一_貸出金の残高» : Ref «別表第一の貸出金» → Nat
  /-- 第四行六: その貸出金が外国に所在する営業所の貸出金であるか。 -/
  «別表第一_外国に所在する営業所の貸出金である» : Ref «別表第一の貸出金» → Bool
  /-- 第四行六: その貸出金が特別国際金融取引勘定に係る貸出金であるか。 -/
  «別表第一_特別国際金融取引勘定に係る貸出金である» : Ref «別表第一の貸出金» → Bool
  /-- 第六行十一: その銀行の金銭信託等に係る貸出金（挙げたものがすべてである。）。 -/
  «別表第一_銀行の金銭信託等に係る貸出金» : Ref «民法».«人» → List (Ref «別表第一の金銭信託等に係る貸出金»)
  /-- 第六行十一: その金銭信託等に係る貸出金の貸出先（その者に対する金銭信託等に係る貸出金である。）。 -/
  «別表第一_金銭信託等に係る貸出金の貸出先» : Ref «別表第一の金銭信託等に係る貸出金» → Ref «民法».«人»
  /-- 第六行十一: その金銭信託等に係る貸出金の残高（円）。 -/
  «別表第一_金銭信託等に係る貸出金の残高» : Ref «別表第一の金銭信託等に係る貸出金» → Nat
  /-- 第四行六・第六行十一: その者（会社）の常時使用する従業員の数。 -/
  «別表第一_常時使用する従業員の数» : Ref «民法».«人» → Nat
  /-- 第四行六・第六行十一: その者（会社）が卸売業を営むか。 -/
  «別表第一_卸売業» : Ref «民法».«人» → Bool
  /-- 第四行六・第六行十一: その者（会社）がサービス業を営むか。 -/
  «別表第一_サービス業» : Ref «民法».«人» → Bool
  /-- 第四行六・第六行十一: その者（会社）が小売業又は飲食店を営むか。 -/
  «別表第一_小売業及び飲食店» : Ref «民法».«人» → Bool
  /-- 第四行七: その銀行に特定海外債権（特定海外債権引当金勘定の引当対象となる貸出金）がある国（挙げたものがすべて
  である。）。 -/
  «別表第一_特定海外債権のある国» : Ref «民法».«人» → List (Ref «銀行法施行令».«国»)
  /-- 第四行七: その銀行のその国に係る特定海外債権の残高（円）。 -/
  «別表第一_国別の特定海外債権残高» : («銀行» : Ref «民法».«人») → («国» : Ref «銀行法施行令».«国») → Nat
attribute [provision "別表第一", term "記載する事項" en "matters stated"] «銀行法施行規則».«別表第一の事実».«別表第一_記載した事項»
attribute [provision "別表第一/4", term "貸出金" context "に対する貸出金（" en "loans"] «銀行法施行規則».«別表第一の事実».«別表第一_銀行の貸出金»
attribute [provision "別表第一/4", term "中小企業等（資本金三億円以下の会社若しくは常時使用する従業員が三百人以下の会社又は個人をいう。ただし、卸売業にあつては資本金一億円以下の会社若しくは常時使用する従業員が百人以下の会社又は個人を、サービス業にあつては資本金五千万円以下若しくは常時使用する従業員が百人以下の会社又は個人を、小売業及び飲食店にあつては資本金五千万円以下若しくは常時使用する従業員が五十人以下の会社又は個人をいう。）に対する貸出金" en "loans to small and medium-sized enterprises, etc."] «銀行法施行規則».«別表第一の事実».«別表第一_貸出金の貸出先»
attribute [provision "別表第一/4", term "残高" context "を除く。）残高" en "balance (of the loan)"] «銀行法施行規則».«別表第一の事実».«別表第一_貸出金の残高»
attribute [provision "別表第一/4", term "外国に所在する営業所の貸出金" en "loans of a business office located in a foreign country"] «銀行法施行規則».«別表第一の事実».«別表第一_外国に所在する営業所の貸出金である»
attribute [provision "別表第一/4", term "特別国際金融取引勘定に係る貸出金" en "loans pertaining to the special international financial transactions account"] «銀行法施行規則».«別表第一の事実».«別表第一_特別国際金融取引勘定に係る貸出金である»
attribute [provision "別表第一/6", term "金銭信託等に係る貸出金" context "に対する金銭信託等に係る貸出金" en "loans pertaining to money trusts, etc."] «銀行法施行規則».«別表第一の事実».«別表第一_銀行の金銭信託等に係る貸出金»
attribute [provision "別表第一/6", term "中小企業等（資本金三億円以下の会社若しくは常時使用する従業員が三百人以下の会社又は個人をいう。ただし、卸売業にあつては資本金一億円以下の会社若しくは常時使用する従業員が百人以下の会社又は個人を、サービス業にあつては資本金五千万円以下若しくは常時使用する従業員が百人以下の会社又は個人を、小売業及び飲食店にあつては資本金五千万円以下若しくは常時使用する従業員が五十人以下の会社又は個人をいう。）に対する金銭信託等に係る貸出金" en "loans pertaining to money trusts, etc. to small and medium-sized enterprises, etc."] «銀行法施行規則».«別表第一の事実».«別表第一_金銭信託等に係る貸出金の貸出先»
attribute [provision "別表第一/6", term "残高" context "に対する金銭信託等に係る貸出金残高" en "balance (of the loan pertaining to money trusts, etc.)"] «銀行法施行規則».«別表第一の事実».«別表第一_金銭信託等に係る貸出金の残高»
attribute [provision "別表第一/4", term "常時使用する従業員" context "常時使用する従業員が三百人以下" en "regular employees"] «銀行法施行規則».«別表第一の事実».«別表第一_常時使用する従業員の数»
attribute [provision "別表第一/4", term "卸売業" en "wholesale business"] «銀行法施行規則».«別表第一の事実».«別表第一_卸売業»
attribute [provision "別表第一/4", term "サービス業" en "service business"] «銀行法施行規則».«別表第一の事実».«別表第一_サービス業»
attribute [provision "別表第一/4", term "小売業及び飲食店" en "retail business and restaurants"] «銀行法施行規則».«別表第一の事実».«別表第一_小売業及び飲食店»
attribute [provision "別表第一/4", term "国別" en "by country (the countries with such claims)"] «銀行法施行規則».«別表第一の事実».«別表第一_特定海外債権のある国»
attribute [provision "別表第一/4", term "国別の残高" en "balance by country"] «銀行法施行規則».«別表第一の事実».«別表第一_国別の特定海外債権残高»

/-! ## 中小企業等 -/

/-- 第四行六括弧書: 「中小企業等」とは、資本金三億円以下の会社若しくは常時使用する従業員が三百人以下の会社又は個人
をいう。ただし、卸売業にあつては資本金一億円以下の会社若しくは常時使用する従業員が百人以下の会社又は個人を、
サービス業にあつては資本金五千万円以下若しくは常時使用する従業員が百人以下の会社又は個人を、小売業及び飲食店に
あつては資本金五千万円以下若しくは常時使用する従業員が五十人以下の会社又は個人をいう。その者がそれである。 -/
@[provision "別表第一/4", term "中小企業等（資本金三億円以下の会社若しくは常時使用する従業員が三百人以下の会社又は個人をいう。ただし、卸売業にあつては資本金一億円以下の会社若しくは常時使用する従業員が百人以下の会社又は個人を、サービス業にあつては資本金五千万円以下若しくは常時使用する従業員が百人以下の会社又は個人を、小売業及び飲食店にあつては資本金五千万円以下若しくは常時使用する従業員が五十人以下の会社又は個人をいう。）" en "small and medium-sized enterprises, etc. (companies with stated capital of 300 million yen or less or with 300 or fewer regular employees, or individuals; for wholesale business 100 million yen or 100 employees, for service business 50 million yen or 100 employees, for retail business and restaurants 50 million yen or 50 employees)"]
def «別表第一_中小企業等» (w : «別表第一の事実») («貸出先» : Ref «民法».«人») : Prop :=
  («会社» w.«to人及び法人の事実» «貸出先» ∧
    (if w.«別表第一_卸売業» «貸出先» then
       w.«資本金の額» «貸出先» ≤ 100000000 ∨ w.«別表第一_常時使用する従業員の数» «貸出先» ≤ 100
     else if w.«別表第一_サービス業» «貸出先» then
       w.«資本金の額» «貸出先» ≤ 50000000 ∨ w.«別表第一_常時使用する従業員の数» «貸出先» ≤ 100
     else if w.«別表第一_小売業及び飲食店» «貸出先» then
       w.«資本金の額» «貸出先» ≤ 50000000 ∨ w.«別表第一_常時使用する従業員の数» «貸出先» ≤ 50
     else
       w.«資本金の額» «貸出先» ≤ 300000000 ∨ w.«別表第一_常時使用する従業員の数» «貸出先» ≤ 300)) ∨
  «民法».«個人» (w.«人としての事実» «貸出先»)

instance (w : «別表第一の事実») (p : Ref «民法».«人») : Decidable («別表第一_中小企業等» w p) := by
  unfold «別表第一_中小企業等»; infer_instance

/-- 第四行六: 当該銀行の中小企業等に対する貸出金（外国に所在する営業所の貸出金及び特別国際金融取引勘定に係る貸出金を
除く。）残高（円）。 -/
@[provision "別表第一/4", term "中小企業等（資本金三億円以下の会社若しくは常時使用する従業員が三百人以下の会社又は個人をいう。ただし、卸売業にあつては資本金一億円以下の会社若しくは常時使用する従業員が百人以下の会社又は個人を、サービス業にあつては資本金五千万円以下若しくは常時使用する従業員が百人以下の会社又は個人を、小売業及び飲食店にあつては資本金五千万円以下若しくは常時使用する従業員が五十人以下の会社又は個人をいう。）に対する貸出金（外国に所在する営業所の貸出金及び特別国際金融取引勘定に係る貸出金を除く。）残高" en "balance of loans to small and medium-sized enterprises, etc. (excluding loans of business offices located in foreign countries and loans pertaining to the special international financial transactions account)"]
def «別表第一第四行第六号_中小企業等に対する貸出金残高» (w : «別表第一の事実») («銀行» : Ref «民法».«人») : Nat :=
  ((((w.«別表第一_銀行の貸出金» «銀行»).filter (fun l =>
      !w.«別表第一_外国に所在する営業所の貸出金である» l && !w.«別表第一_特別国際金融取引勘定に係る貸出金である» l)).filter
    (fun l => decide («別表第一_中小企業等» w (w.«別表第一_貸出金の貸出先» l)))).map w.«別表第一_貸出金の残高»).sum

/-- 第四行六: 中小企業等に対する貸出金残高の貸出金の総額（同じ除外をしたもの）に占める割合。 -/
@[provision "別表第一/4", term "貸出金の総額に占める割合" context "を除く。）残高及び貸出金の総額に占める割合" en "ratio to total loans"]
def «別表第一第四行第六号_中小企業等に対する貸出金の割合» (w : «別表第一の事実») («銀行» : Ref «民法».«人») : Rat :=
  («別表第一第四行第六号_中小企業等に対する貸出金残高» w «銀行» : Rat) /
    ((((w.«別表第一_銀行の貸出金» «銀行»).filter (fun l =>
      !w.«別表第一_外国に所在する営業所の貸出金である» l && !w.«別表第一_特別国際金融取引勘定に係る貸出金である» l)).map
      w.«別表第一_貸出金の残高»).sum : Rat)

/-- 第六行十一: 中小企業等（第四行六括弧書と同文の定義）に対する金銭信託等に係る貸出金である。 -/
@[provision "別表第一/6", term "中小企業等（資本金三億円以下の会社若しくは常時使用する従業員が三百人以下の会社又は個人をいう。ただし、卸売業にあつては資本金一億円以下の会社若しくは常時使用する従業員が百人以下の会社又は個人を、サービス業にあつては資本金五千万円以下若しくは常時使用する従業員が百人以下の会社又は個人を、小売業及び飲食店にあつては資本金五千万円以下若しくは常時使用する従業員が五十人以下の会社又は個人をいう。）に対する金銭信託等に係る貸出金" en "loans pertaining to money trusts, etc. to small and medium-sized enterprises, etc. (defined as in row 4, item 6)"]
def «別表第一第六行第十一号_中小企業等に対する貸出金» (w : «別表第一の事実»)
    («貸出金» : Ref «別表第一の金銭信託等に係る貸出金») : Prop :=
  «別表第一_中小企業等» w (w.«別表第一_金銭信託等に係る貸出金の貸出先» «貸出金»)

instance (w : «別表第一の事実») (l : Ref «別表第一の金銭信託等に係る貸出金») :
    Decidable («別表第一第六行第十一号_中小企業等に対する貸出金» w l) := by
  unfold «別表第一第六行第十一号_中小企業等に対する貸出金»; infer_instance

/-- 第六行十一: 当該銀行の中小企業等に対する金銭信託等に係る貸出金残高（円）。 -/
@[provision "別表第一/6", term "中小企業等（資本金三億円以下の会社若しくは常時使用する従業員が三百人以下の会社又は個人をいう。ただし、卸売業にあつては資本金一億円以下の会社若しくは常時使用する従業員が百人以下の会社又は個人を、サービス業にあつては資本金五千万円以下若しくは常時使用する従業員が百人以下の会社又は個人を、小売業及び飲食店にあつては資本金五千万円以下若しくは常時使用する従業員が五十人以下の会社又は個人をいう。）に対する金銭信託等に係る貸出金残高" en "balance of loans pertaining to money trusts, etc. to small and medium-sized enterprises, etc."]
def «別表第一第六行第十一号_中小企業等に対する貸出金残高» (w : «別表第一の事実») («銀行» : Ref «民法».«人») : Nat :=
  (((w.«別表第一_銀行の金銭信託等に係る貸出金» «銀行»).filter
    (fun l => decide («別表第一第六行第十一号_中小企業等に対する貸出金» w l))).map
    w.«別表第一_金銭信託等に係る貸出金の残高»).sum

/-- 第六行十一: 中小企業等に対する金銭信託等に係る貸出金残高の、金銭信託等に係る貸出金の総額に占める割合。 -/
@[provision "別表第一/6", term "貸出金の総額に占める割合" context "に対する金銭信託等に係る貸出金残高及び貸出金の総額に占める割合" en "ratio to total loans"]
def «別表第一第六行第十一号_中小企業等に対する貸出金の割合» (w : «別表第一の事実») («銀行» : Ref «民法».«人») : Rat :=
  («別表第一第六行第十一号_中小企業等に対する貸出金残高» w «銀行» : Rat) /
    (((w.«別表第一_銀行の金銭信託等に係る貸出金» «銀行»).map w.«別表第一_金銭信託等に係る貸出金の残高»).sum : Rat)

/-! ## 特定海外債権 -/

/-- 第四行七: その国が当該銀行の特定海外債権残高の五パーセント以上を占める国である（国別の残高を記載すべき国）。 -/
@[provision "別表第一/4", term "特定海外債権（特定海外債権引当金勘定の引当対象となる貸出金をいう。）残高の五パーセント以上を占める国" en "country accounting for five percent or more of the balance of specified overseas claims (loans subject to the reserve for specified overseas claims)"]
def «別表第一第四行第七号_五パーセント以上を占める国» (w : «別表第一の事実») («銀行» : Ref «民法».«人»)
    («国» : Ref «銀行法施行令».«国») : Prop :=
  w.«別表第一_国別の特定海外債権残高» «銀行» «国» * 100 ≥
    ((w.«別表第一_特定海外債権のある国» «銀行»).map (w.«別表第一_国別の特定海外債権残高» «銀行»)).sum * 5

instance (w : «別表第一の事実») (b : Ref «民法».«人») (c : Ref «銀行法施行令».«国») :
    Decidable («別表第一第四行第七号_五パーセント以上を占める国» w b c) := by
  unfold «別表第一第四行第七号_五パーセント以上を占める国»; infer_instance

/-! ## 行ごとの記載する事項 -/

/-- 第二行: 主要な業務の状況を示す指標 ｜ 一〜五、六 総資産中間純利益率及び資本中間純利益率（中間説明書類）又は
総資産当期純利益率及び資本当期純利益率（それ以外）。 -/
@[provision "別表第一/2", term "主要な業務の状況を示す指標 ｜ 一　業務粗利益、業務粗利益率、業務純益、実質業務純益、コア業務純益及びコア業務純益（投資信託解約損益を除く。）　二　国内業務部門並びに国際業務部門の区分ごとの資金運用収支、役務取引等収支、特定取引収支及びその他業務収支　三　国内業務部門並びに国際業務部門の区分ごとの資金運用勘定並びに資金調達勘定の平均残高、利息、利回り及び資金利ざや　四　国内業務部門並びに国際業務部門の区分ごとの受取利息及び支払利息の増減　五　総資産経常利益率及び資本経常利益率　六　総資産中間純利益率及び資本中間純利益率又は総資産当期純利益率及び資本当期純利益率" en "indicators showing the status of principal business | 1 to 5, and 6: interim net income ratios (interim explanatory documents) or net income ratios (otherwise)"]
def «別表第一第二行» (w : «別表第一の事実») («説明書類» : Ref «第二十一条の説明書類») : List «別表第一の記載事項» :=
  [.«業務粗利益等», .«部門別の資金運用収支等», .«部門別の資金運用勘定及び資金調達勘定の平均残高等»,
   .«部門別の受取利息及び支払利息の増減», .«総資産経常利益率及び資本経常利益率»,
   if «第十九条の二_中間説明書類» w.«to第二十一条の事実» «説明書類» then
     .«総資産中間純利益率及び資本中間純利益率»
   else .«総資産当期純利益率及び資本当期純利益率»]

/-- 第三行: 預金に関する指標 ｜ 一 部門別の預金の平均残高 二 定期預金の残存期間別の残高。 -/
@[provision "別表第一/3", term "預金に関する指標 ｜ 一　国内業務部門及び国際業務部門の区分ごとの流動性預金、定期性預金、譲渡性預金その他の預金の平均残高　二　固定金利定期預金、変動金利定期預金及びその他の区分ごとの定期預金の残存期間別の残高" en "indicators concerning deposits | 1 and 2"]
def «別表第一第三行» : List «別表第一の記載事項» :=
  [.«部門別の預金の平均残高», .«定期預金の残存期間別の残高»]

/-- 第四行: 貸出金等に関する指標 ｜ 一〜八。 -/
@[provision "別表第一/4", term "貸出金等に関する指標 ｜ 一　国内業務部門並びに国際業務部門の区分ごとの手形貸付、証書貸付、当座貸越及び割引手形の平均残高　二　固定金利及び変動金利の区分ごとの貸出金の残存期間別の残高　三　担保の種類別（有価証券、債権、商品、不動産、保証及び信用の区分をいう。）の貸出金残高及び支払承諾見返額　四　使途別（設備資金及び運転資金の区分をいう。）の貸出金残高　五　業種別の貸出金残高及び貸出金の総額に占める割合　六　中小企業等（資本金三億円以下の会社若しくは常時使用する従業員が三百人以下の会社又は個人をいう。ただし、卸売業にあつては資本金一億円以下の会社若しくは常時使用する従業員が百人以下の会社又は個人を、サービス業にあつては資本金五千万円以下若しくは常時使用する従業員が百人以下の会社又は個人を、小売業及び飲食店にあつては資本金五千万円以下若しくは常時使用する従業員が五十人以下の会社又は個人をいう。）に対する貸出金（外国に所在する営業所の貸出金及び特別国際金融取引勘定に係る貸出金を除く。）残高及び貸出金の総額に占める割合　七　特定海外債権（特定海外債権引当金勘定の引当対象となる貸出金をいう。）残高の五パーセント以上を占める国別の残高　八　国内業務部門並びに国際業務部門の区分ごとの預貸率の期末値及び期中平均値" en "indicators concerning loans, etc. | 1 to 8"]
def «別表第一第四行» : List «別表第一の記載事項» :=
  [.«部門別の貸出金の平均残高», .«貸出金の残存期間別の残高», .«担保の種類別の貸出金残高及び支払承諾見返額»,
   .«使途別の貸出金残高», .«業種別の貸出金残高及び割合», .«中小企業等に対する貸出金残高及び割合»,
   .«特定海外債権の国別の残高», .«部門別の預貸率»]

/-- 第五行: 有価証券に関する指標 ｜ 一 商品有価証券の種類別の平均残高（銀行が特定取引勘定を設けている場合を
除く。） 二〜四。 -/
@[provision "別表第一/5", term "有価証券に関する指標 ｜ 一　商品有価証券の種類別（商品国債、商品地方債、商品政府保証債及びその他の商品有価証券の区分をいう。）の平均残高（銀行が特定取引勘定を設けている場合を除く。）　二　有価証券の種類別（国債、地方債、短期社債、社債、株式、外国債券及び外国株式その他の証券の区分をいう。）の残存期間別の残高　三　国内業務部門及び国際業務部門の区分ごとの有価証券の種類別（国債、地方債、短期社債、社債、株式、外国債券及び外国株式その他の証券の区分をいう。）の平均残高　四　国内業務部門並びに国際業務部門の区分ごとの預証率の期末値及び期中平均値" en "indicators concerning securities | 1 (except where the bank has established a specified transaction account) to 4"]
def «別表第一第五行» (w : «別表第一の事実») («説明書類» : Ref «第二十一条の説明書類») : List «別表第一の記載事項» :=
  (if «第十三条の六の三_特定取引勘定設置銀行» w.«to第十三条の六の三の事実»
      («第十九条の二_当該銀行» w.«to第二十一条の事実» «説明書類») then []
   else [.«商品有価証券の種類別の平均残高»]) ++
  [.«有価証券の種類別の残存期間別の残高», .«部門別の有価証券の種類別の平均残高», .«部門別の預証率»]

/-- 第六行: 信託業務に関する指標（信託業務を営む場合に限る。） ｜ 一〜十四。 -/
@[provision "別表第一/6", term "信託業務に関する指標（信託業務を営む場合に限る。） ｜ 一　金融機関の信託業務の兼営等に関する法律施行規則別紙様式第八号の七の信託財産残高表（注記事項を含む。）　二　金銭信託、年金信託、財産形成給付信託及び貸付信託（以下「金銭信託等」という。）の受託残高　三　元本補塡契約のある信託（信託財産の運用のため再信託された信託を含む。）の種類別の受託残高　四　信託期間別の金銭信託及び貸付信託の元本残高　五　金銭信託等の種類別の貸出金、有価証券、電子決済手段及び暗号資産の区分ごとの運用残高　六　金銭信託等に係る貸出金の科目別（証書貸付、手形貸付及び割引手形の区分をいう。）の残高　七　金銭信託等に係る貸出金の契約期間別の残高　八　担保の種類別（有価証券、債権、商品、不動産、保証及び信用の区分をいう。）の金銭信託等に係る貸出金残高　九　使途別（設備資金及び運転資金の区分をいう。）の金銭信託等に係る貸出金残高　十　業種別の金銭信託等に係る貸出金残高及び貸出金の総額に占める割合　十一　中小企業等（資本金三億円以下の会社若しくは常時使用する従業員が三百人以下の会社又は個人をいう。ただし、卸売業にあつては資本金一億円以下の会社若しくは常時使用する従業員が百人以下の会社又は個人を、サービス業にあつては資本金五千万円以下若しくは常時使用する従業員が百人以下の会社又は個人を、小売業及び飲食店にあつては資本金五千万円以下若しくは常時使用する従業員が五十人以下の会社又は個人をいう。）に対する金銭信託等に係る貸出金残高及び貸出金の総額に占める割合　十二　金銭信託等に係る有価証券の種類別（国債、地方債、短期社債、社債及び株式その他の証券の区分をいう。）の残高　十三　電子決済手段の種類別の残高　十四　暗号資産の種類別の残高" en "indicators concerning trust business (limited to cases where the bank engages in trust business) | 1 to 14"]
def «別表第一第六行» (w : «別表第一の事実») («説明書類» : Ref «第二十一条の説明書類») : List «別表第一の記載事項» :=
  if «第十九条の二_信託業務を営む» w.«to第十九条の二の事実» «説明書類» then
    [.«信託財産残高表», .«金銭信託等の受託残高», .«元本補塡契約のある信託の種類別の受託残高»,
     .«信託期間別の金銭信託及び貸付信託の元本残高», .«金銭信託等の種類別の運用残高»,
     .«金銭信託等に係る貸出金の科目別の残高», .«金銭信託等に係る貸出金の契約期間別の残高»,
     .«担保の種類別の金銭信託等に係る貸出金残高», .«使途別の金銭信託等に係る貸出金残高»,
     .«業種別の金銭信託等に係る貸出金残高及び割合», .«中小企業等に対する金銭信託等に係る貸出金残高及び割合»,
     .«金銭信託等に係る有価証券の種類別の残高», .«電子決済手段の種類別の残高», .«暗号資産の種類別の残高»]
  else []

/-- 別表第一（第十九条の二第一項第三号ハ）: 業務の状況を示す指標として別表第一に掲げる事項（項目ごとの記載する事項、
第二行から第六行まで）をすべて記載した。 -/
@[provision "別表第一", term "項目 ｜ 記載する事項" en "item | matters to be stated (all stated)",
  defines «銀行法施行規則».«第十九条の二_別表第一に掲げる事項を記載した»]
def «別表第一に掲げる事項を記載した» (w : «別表第一の事実») («説明書類» : Ref «第二十一条の説明書類») : Prop :=
  ∀ e ∈ «別表第一第二行» w «説明書類» ++ «別表第一第三行» ++ «別表第一第四行» ++ «別表第一第五行» w «説明書類» ++
      «別表第一第六行» w «説明書類»,
    e ∈ w.«別表第一_記載した事項» «説明書類»

instance (w : «別表第一の事実») (d : Ref «第二十一条の説明書類») : Decidable («別表第一に掲げる事項を記載した» w d) := by
  unfold «別表第一に掲げる事項を記載した»; infer_instance

end «銀行法施行規則»
