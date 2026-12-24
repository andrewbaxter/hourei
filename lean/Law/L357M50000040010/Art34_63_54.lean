import Horei
import Law.L356AC0000000059.Art52_60_17
import Law.L357M50000040010.Art14_11_26

/-! # 銀行法施行規則 第三十四条の六十三の五十四（契約締結前交付書面の記載事項）

法第五十二条の六十の十七において準用する金融商品取引法第三十七条の三第一項第七号（電子決済等取扱業者が特定預金等
契約の締結の媒介を行うときに、あらかじめ顧客に提供すべき「顧客の判断に影響を及ぼすこととなる重要なものとして内閣府令
で定める事項」）を定める第一号〜第十九号を符号化する。

読み方（関係による符号化。`Horei.Relation`）:

* 一の媒介は法第五十二条の六十の十七の実体 `«銀行法».«第五十二条の六十の十七の取引»` であり、媒介を行う者（電子決済等
  取扱業者）、媒介する特定預金等契約（`«取引に係る契約»`、法第十三条の四の実体）とその当事者たる銀行・顧客は同条の
  事実が問う。
* 本条の各号は、銀行について同じ事項を定める第十四条の十一の二十六と、「当該銀行」を「当該特定預金等契約に係る
  委託銀行」とするほかは同じ文言である。
* 情報を提供したかは、銀行が契約の締結に先立つて提供したか（第十四条の十一の二十六）とは別に、電子決済等取扱業者が
  その媒介（取引）に先立つて提供したかであるので、取引についての本条の事実とする（第三十四条の六十三の五十三と同じ
  扱い。）。本条の状況 `«第三十四条の六十三の五十四の事実»` は法第五十二条の六十の十七の取引の事実と第十四条の十一の
  二十六の事実を拡張する。各号の定義は取引についての本条の事実を直接問い、提供した事項以外の事実（指標に係る変動
  による損失のおそれ、延長する権利、組み合わされた取引、全額返還の保証の有無、変動金利の基準、対象事業者・認定業務、
  指定銀行業務紛争解決機関の有無）は、その取引に係る契約について第十四条の十一の二十六の条件の定義を呼ぶ（以前は
  本条の事実から同条の状況を組み立てる定義を置いていたが、本文の語のない補助であつたので各号に畳み込んだ。）。
* 当該特定預金等契約に係る委託銀行は、媒介する契約の当事者たる銀行（`«取引の当事者たる銀行»`）であり、第十四条の
  十一の二十六の「当該銀行」と同じ人である。それが媒介に係る電子決済等取扱
  行為の委託銀行（法第二条第十七項第二号）であることは、法第五十二条の六十の十七の準用の対象となる取引
  （`«第五十二条の六十の十七の準用の対象となる取引»`）の要件に含まれる。参照符号化は提供の記録の当該銀行（法第十二条の
  三の措置を講ずべき銀行）を委託銀行と照合していたが、当該銀行は契約から定まるので照合は要しない。委託銀行について
  の号（第十二号・第十六号〜第十八号）は、参照符号化と同じく、契約の当事者たる銀行が委託銀行であること
  （`«第三十四条の六十三の五十四_当該特定預金等契約に係る委託銀行である»`、法第二条第十七項第二号）を条件とする
  含意とする。
* 第十三号イ〜ホの取引の区分、第十七号の対象事業者・認定業務（PLACEHOLDER）は第十四条の十一の二十六の定義による。
* 本条は法第五十二条の六十の十七の委任事項 `«銀行法».«第五十二条の六十の十七_第三十七条の三第一項第七号の事項を提供した»`
  に、次条（外貨預金等の特則）とともに答える（`defines part`。両条で一つの委任事項を分担する）。情報の提供義務そのものは法第五十二条の六十の十七で符号化されている。
-/

open Horei «銀行法» «銀行法施行令»

namespace «銀行法施行規則»

instrument "357M50000040010" "357M50000040010_20260930_508M60000002086" "府省令" "銀行法施行規則"

/-! ## 取引についての事実 -/

/-- 第一項: 電子決済等取扱業者が一の特定預金等契約の締結の媒介（取引）に先立つて顧客に提供した情報についての事実
（取引ごと。法第五十二条の六十の十七の取引の事実と、契約についての第十四条の十一の二十六の事実を拡張する。）。 -/
@[provision "34_63_54/1", situation]
structure «第三十四条の六十三の五十四の事実» extends «第十四条の十一の二十六の事実»,
    «第五十二条の六十の十七の取引の事実» where
  /-- 第一号: 当該契約締結前交付書面に記載すべき事項として提供される情報を十分に確認すべき旨を提供したか。 -/
  «第三十四条の六十三の五十四_情報を十分に確認すべき旨を提供した» : Ref «第五十二条の六十の十七の取引» → Bool
  /-- 第二号: 商品の名称（通称を含む。）を提供したか。 -/
  «第三十四条の六十三の五十四_商品の名称を提供した» : Ref «第五十二条の六十の十七の取引» → Bool
  /-- 第三号: 預金保険法第五十三条に規定する保険金の支払の対象であるかどうかの別を提供したか。 -/
  «第三十四条の六十三の五十四_預金保険の保険金の支払の対象であるかどうかの別を提供した» : Ref «第五十二条の六十の十七の取引» → Bool
  /-- 第四号: 受入れの対象となる者の範囲を提供したか。 -/
  «第三十四条の六十三の五十四_受入れの対象となる者の範囲を提供した» : Ref «第五十二条の六十の十七の取引» → Bool
  /-- 第五号: 預入期間（自動継続扱いの有無を含む。）を提供したか。 -/
  «第三十四条の六十三の五十四_預入期間を提供した» : Ref «第五十二条の六十の十七の取引» → Bool
  /-- 第六号: 最低預入金額、預入単位その他の預入れに関する事項を提供したか。 -/
  «第三十四条の六十三の五十四_預入れに関する事項を提供した» : Ref «第五十二条の六十の十七の取引» → Bool
  /-- 第七号: 払戻しの方法を提供したか。 -/
  «第三十四条の六十三の五十四_払戻しの方法を提供した» : Ref «第五十二条の六十の十七の取引» → Bool
  /-- 第八号: 利息の設定方法、支払方法、計算方法その他の利息に関する事項を提供したか。 -/
  «第三十四条の六十三の五十四_利息に関する事項を提供した» : Ref «第五十二条の六十の十七の取引» → Bool
  /-- 第九号: 付加することのできる特約に関する事項を提供したか。 -/
  «第三十四条の六十三の五十四_付加することのできる特約に関する事項を提供した» : Ref «第五十二条の六十の十七の取引» → Bool
  /-- 第十号: 預入期間の中途での解約時の取扱い（利息及び手数料の計算方法を含む。）を提供したか。 -/
  «第三十四条の六十三の五十四_中途解約時の取扱いを提供した» : Ref «第五十二条の六十の十七の取引» → Bool
  /-- 第十一号イ: 当該指標を提供したか。 -/
  «第三十四条の六十三の五十四_当該指標を提供した» : Ref «第五十二条の六十の十七の取引» → Bool
  /-- 第十一号ロ: 当該指標に係る変動により損失が生ずるおそれがある理由を提供したか。 -/
  «第三十四条の六十三の五十四_損失が生ずるおそれがある理由を提供した» : Ref «第五十二条の六十の十七の取引» → Bool
  /-- 第十二号: 当該権利が行使された場合に当該特定預金等の金利が市場金利を下回ることにより顧客に不利となるおそれがある旨を提供したか。 -/
  «第三十四条の六十三の五十四_延長により顧客に不利となるおそれがある旨を提供した» : Ref «第五十二条の六十の十七の取引» → Bool
  /-- 第十三号: 預入れ時の払込金が満期時に全額返還される保証のないことその他当該商品に関する詳細を提供したか。 -/
  «第三十四条の六十三の五十四_全額返還の保証のないことその他当該商品に関する詳細を提供した» : Ref «第五十二条の六十の十七の取引» → Bool
  /-- 第十四号: 当該基準及び方法並びに金利に関する事項を提供したか。 -/
  «第三十四条の六十三の五十四_金利の設定の基準及び方法並びに金利に関する事項を提供した» : Ref «第五十二条の六十の十七の取引» → Bool
  /-- 第十五号: 当該特定預金等契約に関する租税の概要を提供したか。 -/
  «第三十四条の六十三の五十四_租税の概要を提供した» : Ref «第五十二条の六十の十七の取引» → Bool
  /-- 第十六号: 顧客が当該特定預金等契約に係る委託銀行に連絡する方法を提供したか。 -/
  «第三十四条の六十三の五十四_委託銀行に連絡する方法を提供した» : Ref «第五十二条の六十の十七の取引» → Bool
  /-- 第十七号: 当該特定預金等契約に係る委託銀行が対象事業者となつている認定投資者保護団体の有無を提供したか。 -/
  «第三十四条の六十三の五十四_認定投資者保護団体の有無を提供した» : Ref «第五十二条の六十の十七の取引» → Bool
  /-- 第十七号括弧書: 対象事業者となつている場合に、その認定投資者保護団体の名称を提供したか。 -/
  «第三十四条の六十三の五十四_認定投資者保護団体の名称を提供した» : Ref «第五十二条の六十の十七の取引» → Bool
  /-- 第十八号イ: 手続実施基本契約の相手方である指定銀行業務紛争解決機関の商号又は名称を提供したか。 -/
  «第三十四条の六十三の五十四_指定銀行業務紛争解決機関の商号又は名称を提供した» : Ref «第五十二条の六十の十七の取引» → Bool
  /-- 第十八号ロ: 当該特定預金等契約に係る委託銀行の苦情処理措置及び紛争解決措置の内容を提供したか。 -/
  «第三十四条の六十三の五十四_苦情処理措置及び紛争解決措置の内容を提供した» : Ref «第五十二条の六十の十七の取引» → Bool
  /-- 第十九号: その他特定預金等の預入れに関し参考となると認められる事項を提供したか（判断）。 -/
  «第三十四条の六十三の五十四_参考となると認められる事項を提供した» : Ref «第五十二条の六十の十七の取引» → Bool
attribute [provision "34_63_54/1/1", term "当該契約締結前交付書面に記載すべき事項として提供される情報を十分に確認すべき旨" en "a statement that the information provided as matters to be stated in the pre-contract document should be checked thoroughly (has it been provided)"] «銀行法施行規則».«第三十四条の六十三の五十四の事実».«第三十四条の六十三の五十四_情報を十分に確認すべき旨を提供した»
attribute [provision "34_63_54/1/2", term "商品の名称（通称を含む。）" en "the name of the product, including its common name (has it been provided)"] «銀行法施行規則».«第三十四条の六十三の五十四の事実».«第三十四条の六十三の五十四_商品の名称を提供した»
attribute [provision "34_63_54/1/3", term "預金保険法第五十三条に規定する保険金の支払の対象であるかどうかの別" en "whether it is covered by insurance payments under Article 53 of the Deposit Insurance Act (has it been provided)"] «銀行法施行規則».«第三十四条の六十三の五十四の事実».«第三十四条の六十三の五十四_預金保険の保険金の支払の対象であるかどうかの別を提供した»
attribute [provision "34_63_54/1/4", term "受入れの対象となる者の範囲" en "the range of persons eligible for acceptance (has it been provided)"] «銀行法施行規則».«第三十四条の六十三の五十四の事実».«第三十四条の六十三の五十四_受入れの対象となる者の範囲を提供した»
attribute [provision "34_63_54/1/5", term "預入期間（自動継続扱いの有無を含む。）" en "the deposit period, including whether it is automatically renewed (has it been provided)"] «銀行法施行規則».«第三十四条の六十三の五十四の事実».«第三十四条の六十三の五十四_預入期間を提供した»
attribute [provision "34_63_54/1/6", term "最低預入金額、預入単位その他の預入れに関する事項" en "the minimum deposit amount, deposit unit and other matters concerning deposits (has it been provided)"] «銀行法施行規則».«第三十四条の六十三の五十四の事実».«第三十四条の六十三の五十四_預入れに関する事項を提供した»
attribute [provision "34_63_54/1/7", term "払戻しの方法" en "the method of withdrawal (has it been provided)"] «銀行法施行規則».«第三十四条の六十三の五十四の事実».«第三十四条の六十三の五十四_払戻しの方法を提供した»
attribute [provision "34_63_54/1/8", term "利息の設定方法、支払方法、計算方法その他の利息に関する事項" en "the method of setting, paying and calculating interest and other matters concerning interest (has it been provided)"] «銀行法施行規則».«第三十四条の六十三の五十四の事実».«第三十四条の六十三の五十四_利息に関する事項を提供した»
attribute [provision "34_63_54/1/9", term "付加することのできる特約に関する事項" en "matters concerning special terms that may be added (has it been provided)"] «銀行法施行規則».«第三十四条の六十三の五十四の事実».«第三十四条の六十三の五十四_付加することのできる特約に関する事項を提供した»
attribute [provision "34_63_54/1/10", term "預入期間の中途での解約時の取扱い（利息及び手数料の計算方法を含む。）" en "the treatment on cancellation during the deposit period, including how interest and fees are calculated (has it been provided)"] «銀行法施行規則».«第三十四条の六十三の五十四の事実».«第三十四条の六十三の五十四_中途解約時の取扱いを提供した»
attribute [provision "34_63_54/1/11/1", term "当該指標" en "the indicator (has it been provided)"] «銀行法施行規則».«第三十四条の六十三の五十四の事実».«第三十四条の六十三の五十四_当該指標を提供した»
attribute [provision "34_63_54/1/11/2", term "当該指標に係る変動により損失が生ずるおそれがある理由" en "the reason why changes in the indicator may cause a loss (has it been provided)"] «銀行法施行規則».«第三十四条の六十三の五十四の事実».«第三十四条の六十三の五十四_損失が生ずるおそれがある理由を提供した»
attribute [provision "34_63_54/1/12", term "当該権利が行使された場合に当該特定預金等の金利が市場金利を下回ることにより顧客に不利となるおそれがある旨" en "a statement that, if the right is exercised, the customer may be disadvantaged because the interest rate falls below market rates (has it been provided)"] «銀行法施行規則».«第三十四条の六十三の五十四の事実».«第三十四条の六十三の五十四_延長により顧客に不利となるおそれがある旨を提供した»
attribute [provision "34_63_54/1/13", term "預入れ時の払込金が満期時に全額返還される保証のないことその他当該商品に関する詳細" en "that the amount paid in at deposit is not guaranteed to be returned in full at maturity, and other details of the product (has it been provided)"] «銀行法施行規則».«第三十四条の六十三の五十四の事実».«第三十四条の六十三の五十四_全額返還の保証のないことその他当該商品に関する詳細を提供した»
attribute [provision "34_63_54/1/14", term "当該基準及び方法並びに金利に関する事項" en "the reference and method and other matters concerning interest rates (has it been provided)"] «銀行法施行規則».«第三十四条の六十三の五十四の事実».«第三十四条の六十三の五十四_金利の設定の基準及び方法並びに金利に関する事項を提供した»
attribute [provision "34_63_54/1/15", term "当該特定預金等契約に関する租税の概要" en "an outline of the taxes on the specified deposit contract (has it been provided)"] «銀行法施行規則».«第三十四条の六十三の五十四の事実».«第三十四条の六十三の五十四_租税の概要を提供した»
attribute [provision "34_63_54/1/16", term "顧客が当該特定預金等契約に係る委託銀行に連絡する方法" en "the method by which the customer contacts the entrusting bank of the specified deposit contract (has it been provided)"] «銀行法施行規則».«第三十四条の六十三の五十四の事実».«第三十四条の六十三の五十四_委託銀行に連絡する方法を提供した»
attribute [provision "34_63_54/1/17", term "当該特定預金等契約に係る委託銀行が対象事業者となつている認定投資者保護団体の有無" en "whether there is a certified investor protection organisation of which the entrusting bank of the specified deposit contract is a covered business operator (has it been provided)"] «銀行法施行規則».«第三十四条の六十三の五十四の事実».«第三十四条の六十三の五十四_認定投資者保護団体の有無を提供した»
attribute [provision "34_63_54/1/17", term "その名称" en "its name (has it been provided)"] «銀行法施行規則».«第三十四条の六十三の五十四の事実».«第三十四条の六十三の五十四_認定投資者保護団体の名称を提供した»
attribute [provision "34_63_54/1/18/1", term "当該特定預金等契約に係る委託銀行が法第十二条の三第一項第一号に定める手続実施基本契約を締結する措置を講ずる当該手続実施基本契約の相手方である指定銀行業務紛争解決機関の商号又は名称" en "the trade name or name of the designated dispute resolution organisation for banking business that is the counterparty of the basic procedure implementation contract the entrusting bank concludes under Article 12-3(1)(i) of the Act (has it been provided)"] «銀行法施行規則».«第三十四条の六十三の五十四の事実».«第三十四条の六十三の五十四_指定銀行業務紛争解決機関の商号又は名称を提供した»
attribute [provision "34_63_54/1/18/2", term "当該特定預金等契約に係る委託銀行の法第十二条の三第一項第二号に定める苦情処理措置及び紛争解決措置の内容" en "the content of the entrusting bank's complaint handling and dispute resolution measures under Article 12-3(1)(ii) of the Act (has it been provided)"] «銀行法施行規則».«第三十四条の六十三の五十四の事実».«第三十四条の六十三の五十四_苦情処理措置及び紛争解決措置の内容を提供した»
attribute [provision "34_63_54/1/19", term "その他特定預金等の預入れに関し参考となると認められる事項" en "other matters deemed useful as reference for the deposit of specified deposits (has it been provided)"] «銀行法施行規則».«第三十四条の六十三の五十四の事実».«第三十四条の六十三の五十四_参考となると認められる事項を提供した»

/-- 当該特定預金等契約に係る委託銀行: 媒介する契約の当事者たる銀行が、媒介に係る電子決済等取扱行為の委託銀行（法
第二条第十七項第二号）である。 -/
@[provision "34_63_54/1/12", term "当該特定預金等契約に係る委託銀行"
    en "the entrusting bank of the specified deposit contract"]
def «第三十四条の六十三の五十四_当該特定預金等契約に係る委託銀行である» (w : «第三十四条の六十三の五十四の事実»)
    («取引» : Ref «第五十二条の六十の十七の取引») : Prop :=
  «委託銀行» w.«to電子決済等取扱業の事実» (w.«媒介に係る電子決済等取扱行為» «取引»)
    (w.«取引の当事者たる銀行» (w.«取引に係る契約» «取引»))

instance (w : «第三十四条の六十三の五十四の事実») (t : Ref «第五十二条の六十の十七の取引») :
    Decidable («第三十四条の六十三の五十四_当該特定預金等契約に係る委託銀行である» w t) := by
  unfold «第三十四条の六十三の五十四_当該特定預金等契約に係る委託銀行である»; infer_instance

/-! ## 第十三号イ〜ホ（組み合わされる取引） -/

/-- 第十三号イ: 市場デリバティブ取引又は外国市場デリバティブ取引（有価証券関連デリバティブ取引に該当するものを除く。）
（第十四条の十一の二十六第十三号イと同じ。）。 -/
@[provision "34_63_54/1/13/1", term "市場デリバティブ取引又は外国市場デリバティブ取引（有価証券関連デリバティブ取引に該当するものを除く。）"
    en "market derivatives transactions or foreign market derivatives transactions (excluding securities-related derivatives transactions)"]
def «第三十四条の六十三の五十四第十三号イの取引» (w : «第三十四条の二の二十六の組み合わされる取引の事実»)
    (t : Ref «取引») : Prop :=
  «第十四条の十一の二十六第十三号イの取引» w t

instance (w : «第三十四条の二の二十六の組み合わされる取引の事実») (t : Ref «取引») :
    Decidable («第三十四条の六十三の五十四第十三号イの取引» w t) := by
  unfold «第三十四条の六十三の五十四第十三号イの取引»; infer_instance

/-- 第十三号ロ: 法第十条第二項第十四号に規定する金融等デリバティブ取引（第十四条の十一の二十六第十三号ロと同じ。）。 -/
@[provision "34_63_54/1/13/2", term "法第十条第二項第十四号に規定する金融等デリバティブ取引"
    en "financial derivatives transactions under Article 10(2)(xiv) of the Act"]
def «第三十四条の六十三の五十四第十三号ロの取引» (w : «第三十四条の二の二十六の組み合わされる取引の事実»)
    (t : Ref «取引») : Prop :=
  «第十四条の十一の二十六第十三号ロの取引» w t

instance (w : «第三十四条の二の二十六の組み合わされる取引の事実») (t : Ref «取引») :
    Decidable («第三十四条の六十三の五十四第十三号ロの取引» w t) := by
  unfold «第三十四条の六十三の五十四第十三号ロの取引»; infer_instance

/-- 第十三号ハ: 先物外国為替取引（第十四条の十一の二十六第十三号ハと同じ。）。 -/
@[provision "34_63_54/1/13/3", term "先物外国為替取引"
    en "forward foreign exchange transactions"]
def «第三十四条の六十三の五十四第十三号ハの取引» (w : «第三十四条の二の二十六の組み合わされる取引の事実»)
    (t : Ref «取引») : Prop :=
  «第十四条の十一の二十六第十三号ハの取引» w t

instance (w : «第三十四条の二の二十六の組み合わされる取引の事実») (t : Ref «取引») :
    Decidable («第三十四条の六十三の五十四第十三号ハの取引» w t) := by
  unfold «第三十四条の六十三の五十四第十三号ハの取引»; infer_instance

/-- 第十三号ニ: 有価証券関連デリバティブ取引（金融商品取引法第二条第二十一項第一号に掲げる取引及び外国金融商品市場に
おける同号に掲げる取引と類似の取引を除く。）（第十四条の十一の二十六第十三号ニと同じ。）。 -/
@[provision "34_63_54/1/13/4", term "有価証券関連デリバティブ取引（金融商品取引法第二条第二十一項第一号に掲げる取引及び外国金融商品市場における同号に掲げる取引と類似の取引を除く。）"
    en "securities-related derivatives transactions (excluding transactions under Article 2(21)(i) of the FIEA and similar transactions on a foreign financial instruments market)"]
def «第三十四条の六十三の五十四第十三号ニの取引» (w : «第三十四条の二の二十六の組み合わされる取引の事実»)
    (t : Ref «取引») : Prop :=
  «第十四条の十一の二十六第十三号ニの取引» w t

instance (w : «第三十四条の二の二十六の組み合わされる取引の事実») (t : Ref «取引») :
    Decidable («第三十四条の六十三の五十四第十三号ニの取引» w t) := by
  unfold «第三十四条の六十三の五十四第十三号ニの取引»; infer_instance

/-- 第十三号ホ: 金融商品取引法第二条第二十一項第一号に掲げる取引又は外国金融商品市場における同号に掲げる取引と類似の
取引（国債証券等及び同条第一項第十七号に掲げる有価証券のうち同項第一号の性質を有するものに係るものに限る。）（第十四条
の十一の二十六第十三号ホと同じ。）。 -/
@[provision "34_63_54/1/13/5", term "金融商品取引法第二条第二十一項第一号に掲げる取引又は外国金融商品市場における同号に掲げる取引と類似の取引（国債証券等及び同条第一項第十七号に掲げる有価証券のうち同項第一号の性質を有するものに係るものに限る。）"
    en "transactions under Article 2(21)(i) of the FIEA or similar transactions on a foreign financial instruments market (limited to those on national government bonds etc. and securities under Article 2(1)(xvii) having the nature of item (i))"]
def «第三十四条の六十三の五十四第十三号ホの取引» (w : «第三十四条の二の二十六の組み合わされる取引の事実»)
    (t : Ref «取引») : Prop :=
  «第十四条の十一の二十六第十三号ホの取引» w t

instance (w : «第三十四条の二の二十六の組み合わされる取引の事実») (t : Ref «取引») :
    Decidable («第三十四条の六十三の五十四第十三号ホの取引» w t) := by
  unfold «第三十四条の六十三の五十四第十三号ホの取引»; infer_instance

/-! ## 各号 -/
/-- 第一号: 当該契約締結前交付書面に記載すべき事項として提供される情報を十分に確認すべき旨を提供した。 -/
@[provision "34_63_54/1/1", term "当該契約締結前交付書面に記載すべき事項として提供される情報を十分に確認すべき旨"
    en "a statement that the information provided as matters to be stated in the pre-contract document should be checked thoroughly (provided)"]
def «第三十四条の六十三の五十四第一号の事項を提供した» (w : «第三十四条の六十三の五十四の事実»)
    («取引» : Ref «第五十二条の六十の十七の取引») : Prop :=
  w.«第三十四条の六十三の五十四_情報を十分に確認すべき旨を提供した» «取引» = true

instance (w : «第三十四条の六十三の五十四の事実») (t : Ref «第五十二条の六十の十七の取引») :
    Decidable («第三十四条の六十三の五十四第一号の事項を提供した» w t) := by
  unfold «第三十四条の六十三の五十四第一号の事項を提供した»; infer_instance

/-- 第二号: 商品の名称（通称を含む。）を提供した。 -/
@[provision "34_63_54/1/2", term "商品の名称（通称を含む。）"
    en "the name of the product, including its common name (provided)"]
def «第三十四条の六十三の五十四第二号の事項を提供した» (w : «第三十四条の六十三の五十四の事実»)
    («取引» : Ref «第五十二条の六十の十七の取引») : Prop :=
  w.«第三十四条の六十三の五十四_商品の名称を提供した» «取引» = true

instance (w : «第三十四条の六十三の五十四の事実») (t : Ref «第五十二条の六十の十七の取引») :
    Decidable («第三十四条の六十三の五十四第二号の事項を提供した» w t) := by
  unfold «第三十四条の六十三の五十四第二号の事項を提供した»; infer_instance

/-- 第三号: 預金保険法第五十三条に規定する保険金の支払の対象であるかどうかの別を提供した。 -/
@[provision "34_63_54/1/3", term "預金保険法第五十三条に規定する保険金の支払の対象であるかどうかの別"
    en "whether it is covered by insurance payments under Article 53 of the Deposit Insurance Act (provided)"]
def «第三十四条の六十三の五十四第三号の事項を提供した» (w : «第三十四条の六十三の五十四の事実»)
    («取引» : Ref «第五十二条の六十の十七の取引») : Prop :=
  w.«第三十四条の六十三の五十四_預金保険の保険金の支払の対象であるかどうかの別を提供した» «取引» = true

instance (w : «第三十四条の六十三の五十四の事実») (t : Ref «第五十二条の六十の十七の取引») :
    Decidable («第三十四条の六十三の五十四第三号の事項を提供した» w t) := by
  unfold «第三十四条の六十三の五十四第三号の事項を提供した»; infer_instance

/-- 第四号: 受入れの対象となる者の範囲を提供した。 -/
@[provision "34_63_54/1/4", term "受入れの対象となる者の範囲"
    en "the range of persons eligible for acceptance (provided)"]
def «第三十四条の六十三の五十四第四号の事項を提供した» (w : «第三十四条の六十三の五十四の事実»)
    («取引» : Ref «第五十二条の六十の十七の取引») : Prop :=
  w.«第三十四条の六十三の五十四_受入れの対象となる者の範囲を提供した» «取引» = true

instance (w : «第三十四条の六十三の五十四の事実») (t : Ref «第五十二条の六十の十七の取引») :
    Decidable («第三十四条の六十三の五十四第四号の事項を提供した» w t) := by
  unfold «第三十四条の六十三の五十四第四号の事項を提供した»; infer_instance

/-- 第五号: 預入期間（自動継続扱いの有無を含む。）を提供した。 -/
@[provision "34_63_54/1/5", term "預入期間（自動継続扱いの有無を含む。）"
    en "the deposit period, including whether it is automatically renewed (provided)"]
def «第三十四条の六十三の五十四第五号の事項を提供した» (w : «第三十四条の六十三の五十四の事実»)
    («取引» : Ref «第五十二条の六十の十七の取引») : Prop :=
  w.«第三十四条の六十三の五十四_預入期間を提供した» «取引» = true

instance (w : «第三十四条の六十三の五十四の事実») (t : Ref «第五十二条の六十の十七の取引») :
    Decidable («第三十四条の六十三の五十四第五号の事項を提供した» w t) := by
  unfold «第三十四条の六十三の五十四第五号の事項を提供した»; infer_instance

/-- 第六号: 最低預入金額、預入単位その他の預入れに関する事項を提供した。 -/
@[provision "34_63_54/1/6", term "最低預入金額、預入単位その他の預入れに関する事項"
    en "the minimum deposit amount, deposit unit and other matters concerning deposits (provided)"]
def «第三十四条の六十三の五十四第六号の事項を提供した» (w : «第三十四条の六十三の五十四の事実»)
    («取引» : Ref «第五十二条の六十の十七の取引») : Prop :=
  w.«第三十四条の六十三の五十四_預入れに関する事項を提供した» «取引» = true

instance (w : «第三十四条の六十三の五十四の事実») (t : Ref «第五十二条の六十の十七の取引») :
    Decidable («第三十四条の六十三の五十四第六号の事項を提供した» w t) := by
  unfold «第三十四条の六十三の五十四第六号の事項を提供した»; infer_instance

/-- 第七号: 払戻しの方法を提供した。 -/
@[provision "34_63_54/1/7", term "払戻しの方法"
    en "the method of withdrawal (provided)"]
def «第三十四条の六十三の五十四第七号の事項を提供した» (w : «第三十四条の六十三の五十四の事実»)
    («取引» : Ref «第五十二条の六十の十七の取引») : Prop :=
  w.«第三十四条の六十三の五十四_払戻しの方法を提供した» «取引» = true

instance (w : «第三十四条の六十三の五十四の事実») (t : Ref «第五十二条の六十の十七の取引») :
    Decidable («第三十四条の六十三の五十四第七号の事項を提供した» w t) := by
  unfold «第三十四条の六十三の五十四第七号の事項を提供した»; infer_instance

/-- 第八号: 利息の設定方法、支払方法、計算方法その他の利息に関する事項を提供した。 -/
@[provision "34_63_54/1/8", term "利息の設定方法、支払方法、計算方法その他の利息に関する事項"
    en "the method of setting, paying and calculating interest and other matters concerning interest (provided)"]
def «第三十四条の六十三の五十四第八号の事項を提供した» (w : «第三十四条の六十三の五十四の事実»)
    («取引» : Ref «第五十二条の六十の十七の取引») : Prop :=
  w.«第三十四条の六十三の五十四_利息に関する事項を提供した» «取引» = true

instance (w : «第三十四条の六十三の五十四の事実») (t : Ref «第五十二条の六十の十七の取引») :
    Decidable («第三十四条の六十三の五十四第八号の事項を提供した» w t) := by
  unfold «第三十四条の六十三の五十四第八号の事項を提供した»; infer_instance

/-- 第九号: 付加することのできる特約に関する事項を提供した。 -/
@[provision "34_63_54/1/9", term "付加することのできる特約に関する事項"
    en "matters concerning special terms that may be added (provided)"]
def «第三十四条の六十三の五十四第九号の事項を提供した» (w : «第三十四条の六十三の五十四の事実»)
    («取引» : Ref «第五十二条の六十の十七の取引») : Prop :=
  w.«第三十四条の六十三の五十四_付加することのできる特約に関する事項を提供した» «取引» = true

instance (w : «第三十四条の六十三の五十四の事実») (t : Ref «第五十二条の六十の十七の取引») :
    Decidable («第三十四条の六十三の五十四第九号の事項を提供した» w t) := by
  unfold «第三十四条の六十三の五十四第九号の事項を提供した»; infer_instance

/-- 第十号: 預入期間の中途での解約時の取扱い（利息及び手数料の計算方法を含む。）を提供した。 -/
@[provision "34_63_54/1/10", term "預入期間の中途での解約時の取扱い（利息及び手数料の計算方法を含む。）"
    en "the treatment on cancellation during the deposit period, including how interest and fees are calculated (provided)"]
def «第三十四条の六十三の五十四第十号の事項を提供した» (w : «第三十四条の六十三の五十四の事実»)
    («取引» : Ref «第五十二条の六十の十七の取引») : Prop :=
  w.«第三十四条の六十三の五十四_中途解約時の取扱いを提供した» «取引» = true

instance (w : «第三十四条の六十三の五十四の事実») (t : Ref «第五十二条の六十の十七の取引») :
    Decidable («第三十四条の六十三の五十四第十号の事項を提供した» w t) := by
  unfold «第三十四条の六十三の五十四第十号の事項を提供した»; infer_instance

/-- 第十一号イ: 当該指標を提供した。 -/
@[provision "34_63_54/1/11/1", term "当該指標"
    en "the indicator (provided)"]
def «第三十四条の六十三の五十四第十一号イの事項を提供した» (w : «第三十四条の六十三の五十四の事実»)
    («取引» : Ref «第五十二条の六十の十七の取引») : Prop :=
  w.«第三十四条の六十三の五十四_当該指標を提供した» «取引» = true

instance (w : «第三十四条の六十三の五十四の事実») (t : Ref «第五十二条の六十の十七の取引») :
    Decidable («第三十四条の六十三の五十四第十一号イの事項を提供した» w t) := by
  unfold «第三十四条の六十三の五十四第十一号イの事項を提供した»; infer_instance

/-- 第十一号ロ: 当該指標に係る変動により損失が生ずるおそれがある理由を提供した。 -/
@[provision "34_63_54/1/11/2", term "当該指標に係る変動により損失が生ずるおそれがある理由"
    en "the reason why changes in the indicator may cause a loss (provided)"]
def «第三十四条の六十三の五十四第十一号ロの事項を提供した» (w : «第三十四条の六十三の五十四の事実»)
    («取引» : Ref «第五十二条の六十の十七の取引») : Prop :=
  w.«第三十四条の六十三の五十四_損失が生ずるおそれがある理由を提供した» «取引» = true

instance (w : «第三十四条の六十三の五十四の事実») (t : Ref «第五十二条の六十の十七の取引») :
    Decidable («第三十四条の六十三の五十四第十一号ロの事項を提供した» w t) := by
  unfold «第三十四条の六十三の五十四第十一号ロの事項を提供した»; infer_instance

/-- 第十一号: 顧客が行う特定預金等契約の締結について金利、通貨の価格、金融商品市場における相場その他の指標に係る変動を直接の原因として損失が生ずることとなるおそれがある場合にあつては、イ・ロに掲げる事項を提供した（おそれがなければ要しない。）。 -/
@[provision "34_63_54/1/11", term "顧客が行う特定預金等契約の締結について金利、通貨の価格、金融商品市場における相場その他の指標に係る変動を直接の原因として損失が生ずることとなるおそれがある場合にあつては、次に掲げる事項"
    en "where the customer's conclusion of the specified deposit contract may cause a loss directly from changes in interest rates, currency prices, quotations on a financial instruments market or other indicators, the following matters (provided)"]
def «第三十四条の六十三の五十四第十一号の事項を提供した» (w : «第三十四条の六十三の五十四の事実»)
    («取引» : Ref «第五十二条の六十の十七の取引») : Prop :=
  «第十四条の十一の二十六第十一号の場合» w.«to第十四条の十一の二十六の事実» (w.«取引に係る契約» «取引») →
    «第三十四条の六十三の五十四第十一号イの事項を提供した» w «取引» ∧ «第三十四条の六十三の五十四第十一号ロの事項を提供した» w «取引»

instance (w : «第三十四条の六十三の五十四の事実») (t : Ref «第五十二条の六十の十七の取引») :
    Decidable («第三十四条の六十三の五十四第十一号の事項を提供した» w t) := by
  unfold «第三十四条の六十三の五十四第十一号の事項を提供した»; infer_instance

/-- 第十二号: 当該特定預金等契約に係る委託銀行が預入期間を延長する権利を有する特定預金等にあつては、当該権利が行使された場合に当該特定預金等の金利が市場金利を下回ることにより顧客に不利となるおそれがある旨を提供した（委託銀行は契約の当事者たる銀行である。）。 -/
@[provision "34_63_54/1/12", term "当該特定預金等契約に係る委託銀行が預入期間を延長する権利を有する特定預金等にあつては、当該権利が行使された場合に当該特定預金等の金利が市場金利を下回ることにより顧客に不利となるおそれがある旨"
    en "for a specified deposit for which the entrusting bank of the specified deposit contract has the right to extend the deposit period, a statement that the customer may be disadvantaged because the interest rate falls below market rates if the right is exercised (provided)"]
def «第三十四条の六十三の五十四第十二号の事項を提供した» (w : «第三十四条の六十三の五十四の事実»)
    («取引» : Ref «第五十二条の六十の十七の取引») : Prop :=
  «第三十四条の六十三の五十四_当該特定預金等契約に係る委託銀行である» w «取引» →
    «第十四条の十一の二十六第十二号の特定預金等» w.«to第十四条の十一の二十六の事実» (w.«取引に係る契約» «取引») →
      w.«第三十四条の六十三の五十四_延長により顧客に不利となるおそれがある旨を提供した» «取引» = true

instance (w : «第三十四条の六十三の五十四の事実») (t : Ref «第五十二条の六十の十七の取引») :
    Decidable («第三十四条の六十三の五十四第十二号の事項を提供した» w t) := by
  unfold «第三十四条の六十三の五十四第十二号の事項を提供した»; infer_instance

/-- 第十三号: イ〜ホに掲げるものと特定預金等との組合せによる預入れ時の払込金が満期時に全額返還される保証のない商品を取り扱う場合には、預入れ時の払込金が満期時に全額返還される保証のないことその他当該商品に関する詳細を提供した。 -/
@[provision "34_63_54/1/13", term "次に掲げるものと特定預金等との組合せによる預入れ時の払込金が満期時に全額返還される保証のない商品を取り扱う場合には、預入れ時の払込金が満期時に全額返還される保証のないことその他当該商品に関する詳細"
    en "where a product combining any of the following with specified deposits, whose amount paid in at deposit is not guaranteed to be returned in full at maturity, is handled, that fact and other details of the product (provided)"]
def «第三十四条の六十三の五十四第十三号の事項を提供した» (w : «第三十四条の六十三の五十四の事実»)
    («取引» : Ref «第五十二条の六十の十七の取引») : Prop :=
  «第十四条の十一の二十六第十三号の場合» w.«to第十四条の十一の二十六の事実» (w.«取引に係る契約» «取引») →
    w.«第三十四条の六十三の五十四_全額返還の保証のないことその他当該商品に関する詳細を提供した» «取引» = true

instance (w : «第三十四条の六十三の五十四の事実») (t : Ref «第五十二条の六十の十七の取引») :
    Decidable («第三十四条の六十三の五十四第十三号の事項を提供した» w t) := by
  unfold «第三十四条の六十三の五十四第十三号の事項を提供した»; infer_instance

/-- 第十四号: 変動金利預金の金利の設定の基準となる指標及び金利の設定の方法が定められている場合にあつては、当該基準及び方法並びに金利に関する事項を提供した。 -/
@[provision "34_63_54/1/14", term "変動金利預金の金利の設定の基準となる指標及び金利の設定の方法が定められている場合にあつては、当該基準及び方法並びに金利に関する事項"
    en "where the reference indicator and method for setting the interest rate of a floating-rate deposit are fixed, that reference and method and other matters concerning interest rates (provided)"]
def «第三十四条の六十三の五十四第十四号の事項を提供した» (w : «第三十四条の六十三の五十四の事実»)
    («取引» : Ref «第五十二条の六十の十七の取引») : Prop :=
  «第十四条の十一の二十六第十四号の場合» w.«to第十四条の十一の二十六の事実» (w.«取引に係る契約» «取引») →
    w.«第三十四条の六十三の五十四_金利の設定の基準及び方法並びに金利に関する事項を提供した» «取引» = true

instance (w : «第三十四条の六十三の五十四の事実») (t : Ref «第五十二条の六十の十七の取引») :
    Decidable («第三十四条の六十三の五十四第十四号の事項を提供した» w t) := by
  unfold «第三十四条の六十三の五十四第十四号の事項を提供した»; infer_instance

/-- 第十五号: 当該特定預金等契約に関する租税の概要を提供した。 -/
@[provision "34_63_54/1/15", term "当該特定預金等契約に関する租税の概要"
    en "an outline of the taxes on the specified deposit contract (provided)"]
def «第三十四条の六十三の五十四第十五号の事項を提供した» (w : «第三十四条の六十三の五十四の事実»)
    («取引» : Ref «第五十二条の六十の十七の取引») : Prop :=
  w.«第三十四条の六十三の五十四_租税の概要を提供した» «取引» = true

instance (w : «第三十四条の六十三の五十四の事実») (t : Ref «第五十二条の六十の十七の取引») :
    Decidable («第三十四条の六十三の五十四第十五号の事項を提供した» w t) := by
  unfold «第三十四条の六十三の五十四第十五号の事項を提供した»; infer_instance

/-- 第十六号: 顧客が当該特定預金等契約に係る委託銀行に連絡する方法を提供した。 -/
@[provision "34_63_54/1/16", term "顧客が当該特定預金等契約に係る委託銀行に連絡する方法"
    en "the method by which the customer contacts the entrusting bank of the specified deposit contract (provided)"]
def «第三十四条の六十三の五十四第十六号の事項を提供した» (w : «第三十四条の六十三の五十四の事実»)
    («取引» : Ref «第五十二条の六十の十七の取引») : Prop :=
  «第三十四条の六十三の五十四_当該特定預金等契約に係る委託銀行である» w «取引» →
    w.«第三十四条の六十三の五十四_委託銀行に連絡する方法を提供した» «取引» = true

instance (w : «第三十四条の六十三の五十四の事実») (t : Ref «第五十二条の六十の十七の取引») :
    Decidable («第三十四条の六十三の五十四第十六号の事項を提供した» w t) := by
  unfold «第三十四条の六十三の五十四第十六号の事項を提供した»; infer_instance

/-- 第十七号: 当該特定預金等契約に係る委託銀行が対象事業者となつている認定投資者保護団体の有無（対象事業者となつている場合にあつては、その名称）を提供した（団体は状況の人のうちから探す。）。 -/
@[provision "34_63_54/1/17", term "当該特定預金等契約に係る委託銀行が対象事業者となつている認定投資者保護団体の有無（対象事業者となつている場合にあつては、その名称）"
    en "whether there is a certified investor protection organisation of which the entrusting bank of the specified deposit contract is a covered business operator (and, if so, its name) (provided)"]
def «第三十四条の六十三の五十四第十七号の事項を提供した» (w : «第三十四条の六十三の五十四の事実»)
    («取引» : Ref «第五十二条の六十の十七の取引») : Prop :=
  «第三十四条の六十三の五十四_当該特定預金等契約に係る委託銀行である» w «取引» →
    w.«第三十四条の六十三の五十四_認定投資者保護団体の有無を提供した» «取引» = true ∧
      («第十四条の十一の二十六_対象事業者となつている» w.«to第十四条の十一の二十六の事実» (w.«取引に係る契約» «取引») →
        w.«第三十四条の六十三の五十四_認定投資者保護団体の名称を提供した» «取引» = true)

instance (w : «第三十四条の六十三の五十四の事実») (t : Ref «第五十二条の六十の十七の取引») :
    Decidable («第三十四条の六十三の五十四第十七号の事項を提供した» w t) := by
  unfold «第三十四条の六十三の五十四第十七号の事項を提供した»; infer_instance

/-- 第十八号イ: 指定銀行業務紛争解決機関が存在する場合には、当該特定預金等契約に係る委託銀行が法第十二条の三第一項第一号に定める手続実施基本契約を締結する措置を講ずる当該手続実施基本契約の相手方である指定銀行業務紛争解決機関の商号又は名称を提供した。 -/
@[provision "34_63_54/1/18/1", term "指定銀行業務紛争解決機関が存在する場合当該特定預金等契約に係る委託銀行が法第十二条の三第一項第一号に定める手続実施基本契約を締結する措置を講ずる当該手続実施基本契約の相手方である指定銀行業務紛争解決機関の商号又は名称"
    en "where a designated dispute resolution organisation for banking business exists: the trade name or name of the organisation that is the counterparty of the basic procedure implementation contract the entrusting bank concludes under Article 12-3(1)(i) of the Act (provided)"]
def «第三十四条の六十三の五十四第十八号イの事項を提供した» (w : «第三十四条の六十三の五十四の事実»)
    («取引» : Ref «第五十二条の六十の十七の取引») : Prop :=
  «第三十四条の六十三の五十四_当該特定預金等契約に係る委託銀行である» w «取引» →
    «第十二条の三第一項第一号に掲げる場合» w.«to第十四条の十一の二十六の事実».«to第十二条の三の事実» →
      w.«第三十四条の六十三の五十四_指定銀行業務紛争解決機関の商号又は名称を提供した» «取引» = true

instance (w : «第三十四条の六十三の五十四の事実») (t : Ref «第五十二条の六十の十七の取引») :
    Decidable («第三十四条の六十三の五十四第十八号イの事項を提供した» w t) := by
  unfold «第三十四条の六十三の五十四第十八号イの事項を提供した»; infer_instance

/-- 第十八号ロ: 指定銀行業務紛争解決機関が存在しない場合には、当該特定預金等契約に係る委託銀行の法第十二条の三第一項第二号に定める苦情処理措置及び紛争解決措置の内容を提供した。 -/
@[provision "34_63_54/1/18/2", term "指定銀行業務紛争解決機関が存在しない場合当該特定預金等契約に係る委託銀行の法第十二条の三第一項第二号に定める苦情処理措置及び紛争解決措置の内容"
    en "where no designated dispute resolution organisation for banking business exists: the content of the entrusting bank's complaint handling and dispute resolution measures under Article 12-3(1)(ii) of the Act (provided)"]
def «第三十四条の六十三の五十四第十八号ロの事項を提供した» (w : «第三十四条の六十三の五十四の事実»)
    («取引» : Ref «第五十二条の六十の十七の取引») : Prop :=
  «第三十四条の六十三の五十四_当該特定預金等契約に係る委託銀行である» w «取引» →
    «第十二条の三第一項第二号に掲げる場合» w.«to第十四条の十一の二十六の事実».«to第十二条の三の事実» →
      w.«第三十四条の六十三の五十四_苦情処理措置及び紛争解決措置の内容を提供した» «取引» = true

instance (w : «第三十四条の六十三の五十四の事実») (t : Ref «第五十二条の六十の十七の取引») :
    Decidable («第三十四条の六十三の五十四第十八号ロの事項を提供した» w t) := by
  unfold «第三十四条の六十三の五十四第十八号ロの事項を提供した»; infer_instance

/-- 第十八号: 次のイ又はロに掲げる場合の区分に応じ、当該イ又はロに定める事項を提供した。 -/
@[provision "34_63_54/1/18", term "次のイ又はロに掲げる場合の区分に応じ、当該イ又はロに定める事項"
    en "the matters specified in (a) or (b) below according to the case (provided)"]
def «第三十四条の六十三の五十四第十八号の事項を提供した» (w : «第三十四条の六十三の五十四の事実»)
    («取引» : Ref «第五十二条の六十の十七の取引») : Prop :=
  «第三十四条の六十三の五十四第十八号イの事項を提供した» w «取引» ∧ «第三十四条の六十三の五十四第十八号ロの事項を提供した» w «取引»

instance (w : «第三十四条の六十三の五十四の事実») (t : Ref «第五十二条の六十の十七の取引») :
    Decidable («第三十四条の六十三の五十四第十八号の事項を提供した» w t) := by
  unfold «第三十四条の六十三の五十四第十八号の事項を提供した»; infer_instance

/-- 第十九号: その他特定預金等の預入れに関し参考となると認められる事項を提供した（何が参考となると認められるかは判断に委ねられる。第十四条の十一の二十六第十九号と同じ語による。）。 -/
@[provision "34_63_54/1/19", term "その他特定預金等の預入れに関し参考となると認められる事項"
    en "other matters deemed useful as reference for the deposit of specified deposits (provided)"]
def «第三十四条の六十三の五十四第十九号の事項を提供した» (w : «第三十四条の六十三の五十四の事実»)
    («取引» : Ref «第五十二条の六十の十七の取引») : Prop :=
  w.«第三十四条の六十三の五十四_参考となると認められる事項を提供した» «取引» = true

instance (w : «第三十四条の六十三の五十四の事実») (t : Ref «第五十二条の六十の十七の取引») :
    Decidable («第三十四条の六十三の五十四第十九号の事項を提供した» w t) := by
  unfold «第三十四条の六十三の五十四第十九号の事項を提供した»; infer_instance

/-! ## 第一項 -/

/-- 第一項: 準用金融商品取引法第三十七条の三第一項第七号に規定する内閣府令で定める事項は、次に掲げる事項（第一号〜
第十九号）とする。媒介が法第五十二条の六十の十七の準用の対象となる取引であり、当該特定預金等契約に係る委託銀行のための
媒介である場合に、その取引でそれらをすべて提供した（条件付きの号は、その条件に当たる場合に限る。）。 -/
@[provision "34_63_54/1", term "準用金融商品取引法第三十七条の三第一項第七号に規定する内閣府令で定める事項は、次に掲げる事項とする"
    en "the matters specified by Cabinet Office Order under Article 37-3(1)(vii) of the FIEA as applied are the following", defines part «銀行法».«第五十二条の六十の十七_第三十七条の三第一項第七号の事項を提供した»]
def «第三十四条の六十三の五十四の内閣府令で定める事項をすべて提供した» (w : «第三十四条の六十三の五十四の事実»)
    («取引» : Ref «第五十二条の六十の十七の取引») : Prop :=
  «第五十二条の六十の十七の準用の対象となる取引» w.«to第五十二条の六十の十七の取引の事実» «取引» ∧
  «第三十四条の六十三の五十四_当該特定預金等契約に係る委託銀行である» w «取引» ∧
  «第三十四条の六十三の五十四第一号の事項を提供した» w «取引» ∧
  «第三十四条の六十三の五十四第二号の事項を提供した» w «取引» ∧
  «第三十四条の六十三の五十四第三号の事項を提供した» w «取引» ∧
  «第三十四条の六十三の五十四第四号の事項を提供した» w «取引» ∧
  «第三十四条の六十三の五十四第五号の事項を提供した» w «取引» ∧
  «第三十四条の六十三の五十四第六号の事項を提供した» w «取引» ∧
  «第三十四条の六十三の五十四第七号の事項を提供した» w «取引» ∧
  «第三十四条の六十三の五十四第八号の事項を提供した» w «取引» ∧
  «第三十四条の六十三の五十四第九号の事項を提供した» w «取引» ∧
  «第三十四条の六十三の五十四第十号の事項を提供した» w «取引» ∧
  «第三十四条の六十三の五十四第十一号の事項を提供した» w «取引» ∧
  «第三十四条の六十三の五十四第十二号の事項を提供した» w «取引» ∧
  «第三十四条の六十三の五十四第十三号の事項を提供した» w «取引» ∧
  «第三十四条の六十三の五十四第十四号の事項を提供した» w «取引» ∧
  «第三十四条の六十三の五十四第十五号の事項を提供した» w «取引» ∧
  «第三十四条の六十三の五十四第十六号の事項を提供した» w «取引» ∧
  «第三十四条の六十三の五十四第十七号の事項を提供した» w «取引» ∧
  «第三十四条の六十三の五十四第十八号の事項を提供した» w «取引» ∧
  «第三十四条の六十三の五十四第十九号の事項を提供した» w «取引»

instance (w : «第三十四条の六十三の五十四の事実») (t : Ref «第五十二条の六十の十七の取引») :
    Decidable («第三十四条の六十三の五十四の内閣府令で定める事項をすべて提供した» w t) := by
  unfold «第三十四条の六十三の五十四の内閣府令で定める事項をすべて提供した»; infer_instance

end «銀行法施行規則»
