import Horei
import Law.L356AC0000000059.Art13_4
import Law.L357CO0000000040.Art4_5
import Law.L357M50000040010.Art14_11_23

/-! # 銀行法施行規則 第十四条の十一の十七（広告類似行為）

法第十三条の四において準用する金融商品取引法第三十七条各項に規定する「（広告その他これに類似するものとして）
内閣府令で定める行為」（広告類似行為）を定める: 郵便、信書便、ファクシミリ、電子メール、ビラ又はパンフレットの配布
その他の方法により多数の者に対して同様の内容で行う情報の提供（第一号〜第三号に掲げる方法を除く。）。

読み方（関係による符号化。`Horei.Relation`）:

* 一の情報の提供は法第十三条の四の実体 `«銀行法».«第十三条の四_第三十七条の広告»`（広告その他これに類似する一の
  行為）であり、規定は状況とその行為を受け取る。情報の提供をする銀行（`«広告をした銀行»`）、対象の契約及び表示した
  事項（令第四条の五）はその行為についての令第四条の五の状況 `«銀行法施行令».«第四条の五の広告の事実»` の事実に
  より、本条の状況 `«第十四条の十一の十七の事実»` はこれを拡張して、多数の者に対して行うか、同様の内容で行うか、
  配布し又は提供するものの別をその行為についての事実として置く（参照符号化は一の情報の提供の記録
  （`«第十四条の十一の十七の情報の提供»`）に令第四条の五の広告の記録を値として含めていた。）。
* 情報の提供の方法は例示（「その他の方法」）であり、方法の別は判断に影響しない。本条が定義する「信書便」
  （民間事業者による信書の送達に関する法律第二条第二項・第六項・第九項）と「電子メール」（特定電子メールの送信の
  適正化等に関する法律第二条第一号）は「以下同じ」として後の条が用いるので、それぞれ定義とし、他の法律の定義は
  一つの入力を読む PLACEHOLDER とする（法令本文は e-Gov の版による。）。一の信書の送達（`«第十四条の十一の十七の
  信書の送達»`）と一の電気通信（`«第十四条の十一の十七の電気通信»`）は実体とし、一般信書便事業者・特定信書便
  事業者であるかは送達の役務を提供する人の事実とした（参照符号化は送達の記録の中で問うていた。）。
* 除かれる方法（第一号〜第三号）は、配布し又は提供するものの別（`«第十四条の十一の十七_提供するもの»`。人を含まない
  値）で受け取る。第三号の景品その他の物品の表示はその構成子に置く（物品に表示した事項の記録
  `«第十四条の十一の十七_物品の表示»` は人を含まず、第三十四条の二の十七・第三十四条の六十三の四十五も用いる。）。
  各事項の表示は、物品に表示されていない事項を表示した他の物品と一体のものとして提供する場合のその他の物品への表示を
  含む（第三号括弧書）。
* 第三号ロの「銀行」は、情報の提供をする者（令第四条の五の `«広告をした銀行»`）について法第二条の `«銀行法».«銀行»` で判断する。
* 第三号ハの「令第四条の五第二項第一号に掲げる事項」は同条の `«第四条の五第二項第一号の事項を表示した»` で判断する。
  「明瞭かつ正確に」「著しく異ならない大きさ」は判断（open）とする。
* 本条は法第十三条の四の委任事項 `«銀行法».«第十三条の四_第三十七条の広告等»`（広告その他これに類似するものとして
  内閣府令で定める行為）のうち、広告に類似する行為の部分に答える（`defines part`）。
-/


open Horei «銀行法» «銀行法施行令»

namespace «銀行法施行規則»

instrument "357M50000040010" "357M50000040010_20260930_508M60000002086" "府省令" "銀行法施行規則"

/-! ## 信書便・電子メール -/

/-- 柱書括弧書: 一の信書の送達（民間事業者による信書の送達に関する法律による。）。 -/
@[provision "14_11_17/1", term "信書便" context "郵便、信書便（" en "correspondence delivery (one delivery)", entity]
structure «第十四条の十一の十七の信書の送達» where
  deriving Repr, DecidableEq

/-- 柱書括弧書: 信書の送達と、その役務を提供する者に関する事実（民間事業者による信書の送達に関する法律による。）。 -/
@[provision "14_11_17/1", situation]
structure «第十四条の十一の十七_信書の送達の事実» where
  /-- その送達が民間事業者による信書の送達に関する法律第二条第二項に規定する信書便（他人の信書を送達すること
  （郵便に該当するものを除く。））であるか（同法は未符号化）。 -/
  «第十四条の十一の十七_信書便法第二条第二項の信書便である» : Ref «第十四条の十一の十七の信書の送達» → Bool
  /-- その送達の役務を提供する者。 -/
  «第十四条の十一の十七_送達の役務を提供する者» : Ref «第十四条の十一の十七の信書の送達» → Ref «民法».«人»
  /-- その者が同法第二条第六項に規定する一般信書便事業者（同法第六条の許可を受けた者）であるか。 -/
  «第十四条の十一の十七_一般信書便事業者である» : Ref «民法».«人» → Bool
  /-- その者が同法第二条第九項に規定する特定信書便事業者（同法第二十九条の許可を受けた者）であるか。 -/
  «第十四条の十一の十七_特定信書便事業者である» : Ref «民法».«人» → Bool
attribute [provision "14_11_17/1", term "提供する" context "特定信書便事業者の提供する同条第二項に規定する信書便をいう" en "provider of the delivery service"] «銀行法施行規則».«第十四条の十一の十七_信書の送達の事実».«第十四条の十一の十七_送達の役務を提供する者»
attribute [provision "14_11_17/1", term "同条第二項に規定する信書便" en "correspondence delivery prescribed in paragraph 2 of that Article"] «銀行法施行規則».«第十四条の十一の十七_信書の送達の事実».«第十四条の十一の十七_信書便法第二条第二項の信書便である»
attribute [provision "14_11_17/1", term "民間事業者による信書の送達に関する法律（平成十四年法律第九十九号）第二条第六項に規定する一般信書便事業者" en "general correspondence delivery operator prescribed in Article 2(6) of the Act on Correspondence Delivery by Private Business Operators (Act No. 99 of 2002)"] «銀行法施行規則».«第十四条の十一の十七_信書の送達の事実».«第十四条の十一の十七_一般信書便事業者である»
attribute [provision "14_11_17/1", term "同条第九項に規定する特定信書便事業者" en "specified correspondence delivery operator prescribed in paragraph 9 of that Article"] «銀行法施行規則».«第十四条の十一の十七_信書の送達の事実».«第十四条の十一の十七_特定信書便事業者である»

-- PLACEHOLDER 414AC0000000099:2/2 «第十四条の十一の十七_信書便法の信書便»
/-- 民間事業者による信書の送達に関する法律第二条第二項に規定する信書便。 -/
@[provision "14_11_17/1", term "同条第二項に規定する信書便"
    en "correspondence delivery prescribed in paragraph 2 of that Article" status "external"]
def «第十四条の十一の十七_信書便法の信書便» (w : «第十四条の十一の十七_信書の送達の事実»)
    (s : Ref «第十四条の十一の十七の信書の送達») : Prop :=
  w.«第十四条の十一の十七_信書便法第二条第二項の信書便である» s = true

instance (w : «第十四条の十一の十七_信書の送達の事実») (s : Ref «第十四条の十一の十七の信書の送達») :
    Decidable («第十四条の十一の十七_信書便法の信書便» w s) := by
  unfold «第十四条の十一の十七_信書便法の信書便»; infer_instance

-- PLACEHOLDER 414AC0000000099:2/6 «第十四条の十一の十七_一般信書便事業者»
/-- 民間事業者による信書の送達に関する法律第二条第六項に規定する一般信書便事業者。 -/
@[provision "14_11_17/1", term "民間事業者による信書の送達に関する法律（平成十四年法律第九十九号）第二条第六項に規定する一般信書便事業者"
    en "general correspondence delivery operator prescribed in Article 2(6) of the Act on Correspondence Delivery by Private Business Operators (Act No. 99 of 2002)" status "external"]
def «第十四条の十一の十七_一般信書便事業者» (w : «第十四条の十一の十七_信書の送達の事実») (p : Ref «民法».«人») :
    Prop :=
  w.«第十四条の十一の十七_一般信書便事業者である» p = true

instance (w : «第十四条の十一の十七_信書の送達の事実») (p : Ref «民法».«人») :
    Decidable («第十四条の十一の十七_一般信書便事業者» w p) := by
  unfold «第十四条の十一の十七_一般信書便事業者»; infer_instance

-- PLACEHOLDER 414AC0000000099:2/9 «第十四条の十一の十七_特定信書便事業者»
/-- 民間事業者による信書の送達に関する法律第二条第九項に規定する特定信書便事業者。 -/
@[provision "14_11_17/1", term "同条第九項に規定する特定信書便事業者"
    en "specified correspondence delivery operator prescribed in paragraph 9 of that Article" status "external"]
def «第十四条の十一の十七_特定信書便事業者» (w : «第十四条の十一の十七_信書の送達の事実») (p : Ref «民法».«人») :
    Prop :=
  w.«第十四条の十一の十七_特定信書便事業者である» p = true

instance (w : «第十四条の十一の十七_信書の送達の事実») (p : Ref «民法».«人») :
    Decidable («第十四条の十一の十七_特定信書便事業者» w p) := by
  unfold «第十四条の十一の十七_特定信書便事業者»; infer_instance

/-- 柱書括弧書: 「信書便」とは、民間事業者による信書の送達に関する法律第二条第六項に規定する一般信書便事業者又は同条
第九項に規定する特定信書便事業者の提供する同条第二項に規定する信書便をいう（以下同じ）。 -/
@[provision "14_11_17/1", term "信書便（民間事業者による信書の送達に関する法律（平成十四年法律第九十九号）第二条第六項に規定する一般信書便事業者又は同条第九項に規定する特定信書便事業者の提供する同条第二項に規定する信書便をいう。以下同じ。）"
    en "correspondence delivery (meaning correspondence delivery under Article 2(2) of that Act provided by a general or specified correspondence delivery operator; the same applies hereinafter)"]
def «第十四条の十一の十七_信書便» (w : «第十四条の十一の十七_信書の送達の事実»)
    (s : Ref «第十四条の十一の十七の信書の送達») : Prop :=
  «第十四条の十一の十七_信書便法の信書便» w s ∧
  («第十四条の十一の十七_一般信書便事業者» w (w.«第十四条の十一の十七_送達の役務を提供する者» s) ∨
    «第十四条の十一の十七_特定信書便事業者» w (w.«第十四条の十一の十七_送達の役務を提供する者» s))

instance (w : «第十四条の十一の十七_信書の送達の事実») (s : Ref «第十四条の十一の十七の信書の送達») :
    Decidable («第十四条の十一の十七_信書便» w s) := by
  unfold «第十四条の十一の十七_信書便»; infer_instance

/-- 柱書括弧書: 一の電気通信による情報の伝達（特定電子メールの送信の適正化等に関する法律による。）。 -/
@[provision "14_11_17/1", term "電子メール" context "送信する方法、電子メール（" en "electronic mail (one transmission)", entity]
structure «第十四条の十一の十七の電気通信» where
  deriving Repr, DecidableEq

/-- 柱書括弧書: 電気通信による情報の伝達に関する事実（特定電子メールの送信の適正化等に関する法律による。）。 -/
@[provision "14_11_17/1", situation]
structure «第十四条の十一の十七_電子メールの事実» where
  /-- その電気通信が特定電子メールの送信の適正化等に関する法律第二条第一号に規定する電子メール（特定の者に対し
  通信文その他の情報をその使用する通信端末機器の映像面に表示されるようにすることにより伝達するための電気通信で
  あつて、総務省令で定める通信方式を用いるもの）であるか（同法は未符号化）。 -/
  «第十四条の十一の十七_特定電子メール法第二条第一号の電子メールである» : Ref «第十四条の十一の十七の電気通信» → Bool
attribute [provision "14_11_17/1", term "特定電子メールの送信の適正化等に関する法律（平成十四年法律第二十六号）第二条第一号に規定する電子メール" en "electronic mail prescribed in Article 2(i) of the Act on Regulation of Transmission of Specified Electronic Mail (Act No. 26 of 2002)"] «銀行法施行規則».«第十四条の十一の十七_電子メールの事実».«第十四条の十一の十七_特定電子メール法第二条第一号の電子メールである»

-- PLACEHOLDER 414AC0100000026:2/1/1 «第十四条の十一の十七_電子メール»
/-- 柱書括弧書: 「電子メール」とは、特定電子メールの送信の適正化等に関する法律第二条第一号に規定する電子メールを
いう（以下同じ）。 -/
@[provision "14_11_17/1", term "電子メール（特定電子メールの送信の適正化等に関する法律（平成十四年法律第二十六号）第二条第一号に規定する電子メールをいう。以下同じ。）"
    en "electronic mail (meaning electronic mail under Article 2(i) of that Act; the same applies hereinafter)" status "external"]
def «第十四条の十一の十七_電子メール» (w : «第十四条の十一の十七_電子メールの事実»)
    (m : Ref «第十四条の十一の十七の電気通信») : Prop :=
  w.«第十四条の十一の十七_特定電子メール法第二条第一号の電子メールである» m = true

instance (w : «第十四条の十一の十七_電子メールの事実») (m : Ref «第十四条の十一の十七の電気通信») :
    Decidable («第十四条の十一の十七_電子メール» w m) := by
  unfold «第十四条の十一の十七_電子メール»; infer_instance

/-! ## 事実 -/

/-- 第三号: 景品その他の物品に表示されている事項（人を含まない値）。各事項の表示には、当該物品に表示されていない
事項を表示した他の物品と当該物品とを一体のものとして提供する場合の、その他の物品への表示を含む（第三号括弧書）。 -/
@[provision "14_11_17/1/3", term "次に掲げる事項" en "the matters listed below (as displayed on the goods)"]
structure «第十四条の十一の十七_物品の表示» where
  /-- イ: 商品の名称（通称を含む。）を表示したか。 -/
  «第十四条の十一の十七_商品の名称を表示した» : Bool
  /-- ロ: 情報の提供をする銀行の商号又はその通称を表示したか。 -/
  «第十四条の十一の十七_銀行の商号又はその通称を表示した» : Bool
  /-- ハ括弧書: 令第四条の五第二項第一号に掲げる事項の文字又は数字が、当該事項以外の事項の文字又は数字のうち最も
  大きなものと著しく異ならない大きさで表示されているか（判断）。 -/
  «第十四条の十一の十七_ハの事項が著しく異ならない大きさで表示されている» : Bool
  /-- ニ: 第十四条の十一の二十三第一項に規定する方法により提供される情報を十分に確認すべき旨を表示したか。 -/
  «第十四条の十一の十七_情報を十分に確認すべき旨を表示した» : Bool
  /-- 柱書「のみ」: イからニまでに掲げる事項のみが表示されている（それ以外の事項を表示していない）か。 -/
  «第十四条の十一の十七_次に掲げる事項のみが表示されている» : Bool
  /-- 括弧書: ロからニまでに掲げる事項について明瞭かつ正確に表示されているか（判断）。 -/
  «第十四条の十一の十七_ロからニまでの事項が明瞭かつ正確に表示されている» : Bool
  deriving Repr, DecidableEq
attribute [provision "14_11_17/1/3/1", term "商品の名称（通称を含む。）" en "name of the product (including its common name)"] «銀行法施行規則».«第十四条の十一の十七_物品の表示».«第十四条の十一の十七_商品の名称を表示した»
attribute [provision "14_11_17/1/3/2", term "銀行の商号又はその通称" en "trade name of the bank or its common name"] «銀行法施行規則».«第十四条の十一の十七_物品の表示».«第十四条の十一の十七_銀行の商号又はその通称を表示した»
attribute [provision "14_11_17/1/3/3", term "当該事項の文字又は数字が当該事項以外の事項の文字又は数字のうち最も大きなものと著しく異ならない大きさで表示されている" en "the characters or numerals of that matter are displayed in a size not significantly different from the largest characters or numerals of other matters"] «銀行法施行規則».«第十四条の十一の十七_物品の表示».«第十四条の十一の十七_ハの事項が著しく異ならない大きさで表示されている»
attribute [provision "14_11_17/1/3/4", term "第十四条の十一の二十三第一項に規定する方法により提供される情報を十分に確認すべき旨" en "a statement that the information provided by the method prescribed in Article 14-11-23(1) should be checked thoroughly"] «銀行法施行規則».«第十四条の十一の十七_物品の表示».«第十四条の十一の十七_情報を十分に確認すべき旨を表示した»
attribute [provision "14_11_17/1/3", term "のみが表示されている" en "only (the listed matters) are displayed"] «銀行法施行規則».«第十四条の十一の十七_物品の表示».«第十四条の十一の十七_次に掲げる事項のみが表示されている»
attribute [provision "14_11_17/1/3", term "ロからニまでに掲げる事項について明瞭かつ正確に表示されている" en "the matters in (b) to (d) are displayed clearly and accurately"] «銀行法施行規則».«第十四条の十一の十七_物品の表示».«第十四条の十一の十七_ロからニまでの事項が明瞭かつ正確に表示されている»

/-- 第一号〜第三号: 情報の提供において配布し又は提供するものの別。 -/
@[provision "14_11_17/1", term "次に掲げるもの" en "the things listed below (distributed or provided)"]
inductive «第十四条の十一の十七_提供するもの» where
  /-- 第一号: 法令又は法令に基づく行政官庁の処分に基づき作成された書類（を配布する）。 -/
  | «法令又は行政官庁の処分に基づき作成された書類»
  /-- 第二号: 個別の企業の分析及び評価に関する資料（を配布する）。特定預金等契約の締結の勧誘に使用しないものかは
  状況の事実 `«第十四条の十一の十七_特定預金等契約の締結の勧誘に使用しない»` による。 -/
  | «個別の企業の分析及び評価に関する資料»
  /-- 第三号: 景品その他の物品（を提供する）。その表示を伴う。 -/
  | «景品その他の物品» («表示» : «第十四条の十一の十七_物品の表示»)
  /-- 前各号のいずれにも当たらないもの（広告文書、ビラ、パンフレット、電子メールの本文等）。 -/
  | «その他のもの»
  deriving Repr, DecidableEq
attribute [provision "14_11_17/1/1", term "法令又は法令に基づく行政官庁の処分に基づき作成された書類" en "documents prepared under laws and regulations or dispositions of administrative agencies based on them"] «銀行法施行規則».«第十四条の十一の十七_提供するもの».«法令又は行政官庁の処分に基づき作成された書類»
attribute [provision "14_11_17/1/2", term "個別の企業の分析及び評価に関する資料" en "materials on the analysis and evaluation of individual companies"] «銀行法施行規則».«第十四条の十一の十七_提供するもの».«個別の企業の分析及び評価に関する資料»
attribute [provision "14_11_17/1/3", term "景品その他の物品" context "全てのみが表示されている景品その他の物品（" en "premiums and other goods"] «銀行法施行規則».«第十四条の十一の十七_提供するもの».«景品その他の物品»
attribute [provision "14_11_17/1", term "その他の方法" en "other methods"] «銀行法施行規則».«第十四条の十一の十七_提供するもの».«その他のもの»

/-- 銀行がする一の情報の提供（郵便、信書便、ファクシミリ装置を用いて送信する方法、電子メールを送信する方法、ビラ又は
パンフレットを配布する方法その他の方法による。法第十三条の四の `«第十三条の四_第三十七条の広告»`）に関する事実。
情報の提供をする銀行、対象の契約及び表示した事項は令第四条の五の状況による。 -/
@[provision "14_11_17/1", situation]
structure «第十四条の十一の十七の事実» extends «第四条の五の広告の事実» where
  /-- その情報の提供が多数の者に対して行うものであるか。 -/
  «第十四条の十一の十七_多数の者に対して行う» : Ref «第十三条の四_第三十七条の広告» → Bool
  /-- その情報の提供が同様の内容で行うものであるか。 -/
  «第十四条の十一の十七_同様の内容で行う» : Ref «第十三条の四_第三十七条の広告» → Bool
  /-- その情報の提供において配布し又は提供するものの別（第一号〜第三号）。 -/
  «第十四条の十一の十七_配布し又は提供するもの» : Ref «第十三条の四_第三十七条の広告» →
    «第十四条の十一の十七_提供するもの»
  /-- 第二号: 配布する個別の企業の分析及び評価に関する資料が、特定預金等契約の締結の勧誘に使用しないものであるか。 -/
  «第十四条の十一の十七_特定預金等契約の締結の勧誘に使用しない» : Ref «第十三条の四_第三十七条の広告» → Bool
attribute [provision "14_11_17/1", term "多数の者に対して" context "により多数の者に対して同様の内容で行う情報の提供とする" en "to a large number of persons"] «銀行法施行規則».«第十四条の十一の十七の事実».«第十四条の十一の十七_多数の者に対して行う»
attribute [provision "14_11_17/1", term "同様の内容で行う" context "により多数の者に対して同様の内容で行う情報の提供とする" en "is made with the same content"] «銀行法施行規則».«第十四条の十一の十七の事実».«第十四条の十一の十七_同様の内容で行う»
attribute [provision "14_11_17/1", term "次に掲げるもの" en "the thing distributed or provided (whether one of those listed below)"] «銀行法施行規則».«第十四条の十一の十七の事実».«第十四条の十一の十七_配布し又は提供するもの»
attribute [provision "14_11_17/1/2", term "特定預金等契約の締結の勧誘に使用しない" en "is not used to solicit specified deposit contracts"] «銀行法施行規則».«第十四条の十一の十七の事実».«第十四条の十一の十七_特定預金等契約の締結の勧誘に使用しない»

/-! ## 第一号〜第三号 除かれる方法 -/

/-- 第一号: 法令又は法令に基づく行政官庁の処分に基づき作成された書類を配布する方法。 -/
@[provision "14_11_17/1/1", term "法令又は法令に基づく行政官庁の処分に基づき作成された書類を配布する方法"
    en "method of distributing documents prepared under laws and regulations or dispositions of administrative agencies based on them"]
def «第十四条の十一の十七第一号の方法» (w : «第十四条の十一の十七の事実») (a : Ref «第十三条の四_第三十七条の広告») :
    Prop :=
  w.«第十四条の十一の十七_配布し又は提供するもの» a = .«法令又は行政官庁の処分に基づき作成された書類»

instance (w : «第十四条の十一の十七の事実») (a : Ref «第十三条の四_第三十七条の広告») :
    Decidable («第十四条の十一の十七第一号の方法» w a) := by
  unfold «第十四条の十一の十七第一号の方法»; infer_instance

/-- 第二号: 個別の企業の分析及び評価に関する資料であつて、特定預金等契約の締結の勧誘に使用しないものを配布する
方法。 -/
@[provision "14_11_17/1/2", term "個別の企業の分析及び評価に関する資料であつて、特定預金等契約の締結の勧誘に使用しないものを配布する方法"
    en "method of distributing materials on the analysis and evaluation of individual companies that are not used to solicit specified deposit contracts"]
def «第十四条の十一の十七第二号の方法» (w : «第十四条の十一の十七の事実») (a : Ref «第十三条の四_第三十七条の広告») :
    Prop :=
  w.«第十四条の十一の十七_配布し又は提供するもの» a = .«個別の企業の分析及び評価に関する資料» ∧
    w.«第十四条の十一の十七_特定預金等契約の締結の勧誘に使用しない» a = true

instance (w : «第十四条の十一の十七の事実») (a : Ref «第十三条の四_第三十七条の広告») :
    Decidable («第十四条の十一の十七第二号の方法» w a) := by
  unfold «第十四条の十一の十七第二号の方法»; infer_instance

/-- 第三号イ: 商品の名称（通称を含む。）。 -/
@[provision "14_11_17/1/3/1", term "商品の名称（通称を含む。）"
    en "name of the product (including its common name)"]
def «第十四条の十一の十七第三号イの事項を表示した» (p : «第十四条の十一の十七_物品の表示») : Prop :=
  p.«第十四条の十一の十七_商品の名称を表示した» = true

instance (p : «第十四条の十一の十七_物品の表示») : Decidable («第十四条の十一の十七第三号イの事項を表示した» p) := by
  unfold «第十四条の十一の十七第三号イの事項を表示した»; infer_instance

/-- 第三号ロ: この号に規定する方法により多数の者に対して同様の内容で行う情報の提供をする銀行の商号又はその通称
（情報の提供をする者が銀行であつて、その商号又は通称を表示した。）。 -/
@[provision "14_11_17/1/3/2", term "この号に規定する方法により多数の者に対して同様の内容で行う情報の提供をする銀行の商号又はその通称"
    en "trade name or common name of the bank providing information with the same content to a large number of persons by the method in this item"]
def «第十四条の十一の十七第三号ロの事項を表示した» (w : «第十四条の十一の十七の事実»)
    (a : Ref «第十三条の四_第三十七条の広告») (p : «第十四条の十一の十七_物品の表示») : Prop :=
  «銀行法».«銀行» w.«to銀行の事実» (w.«広告をした銀行» a) ∧
  p.«第十四条の十一の十七_銀行の商号又はその通称を表示した» = true

instance (w : «第十四条の十一の十七の事実») (a : Ref «第十三条の四_第三十七条の広告»)
    (p : «第十四条の十一の十七_物品の表示») : Decidable («第十四条の十一の十七第三号ロの事項を表示した» w a p) := by
  unfold «第十四条の十一の十七第三号ロの事項を表示した»; infer_instance

/-- 第三号ハ括弧書: 当該事項の文字又は数字が当該事項以外の事項の文字又は数字のうち最も大きなものと著しく異ならない
大きさで表示されている（判断）。 -/
@[provision "14_11_17/1/3/3", term "当該事項の文字又は数字が当該事項以外の事項の文字又は数字のうち最も大きなものと著しく異ならない大きさで表示されている"
    en "the characters or numerals of that matter are displayed in a size not significantly different from the largest characters or numerals of other matters" status "open"]
def «第十四条の十一の十七第三号ハ_著しく異ならない大きさ» (p : «第十四条の十一の十七_物品の表示») : Prop :=
  p.«第十四条の十一の十七_ハの事項が著しく異ならない大きさで表示されている» = true

instance (p : «第十四条の十一の十七_物品の表示») :
    Decidable («第十四条の十一の十七第三号ハ_著しく異ならない大きさ» p) := by
  unfold «第十四条の十一の十七第三号ハ_著しく異ならない大きさ»; infer_instance

/-- 第三号ハ: 令第四条の五第二項第一号に掲げる事項（損失が生ずることとなるおそれがある場合にあつては、当該おそれが
ある旨）（当該事項の文字又は数字が当該事項以外の事項の文字又は数字のうち最も大きなものと著しく異ならない大きさで
表示されているものに限る。）。おそれがない場合は表示すべき事項がない。 -/
@[provision "14_11_17/1/3/3", term "令第四条の五第二項第一号に掲げる事項（当該事項の文字又は数字が当該事項以外の事項の文字又は数字のうち最も大きなものと著しく異ならない大きさで表示されているものに限る。）"
    en "the matters listed in Article 4-5(2)(i) of the Order (limited to where displayed in a size not significantly different from the largest characters)"]
def «第十四条の十一の十七第三号ハの事項を表示した» (w : «第十四条の十一の十七の事実»)
    (a : Ref «第十三条の四_第三十七条の広告») (p : «第十四条の十一の十七_物品の表示») : Prop :=
  «第四条の五第二項第一号の事項を表示した» w.«to第四条の五の広告の事実» a ∧
  («第四条の五_指標に係る変動を直接の原因として損失が生ずるおそれがある場合» w.«to第四条の五の広告の事実» a →
    «第十四条の十一の十七第三号ハ_著しく異ならない大きさ» p)

instance (w : «第十四条の十一の十七の事実») (a : Ref «第十三条の四_第三十七条の広告»)
    (p : «第十四条の十一の十七_物品の表示») : Decidable («第十四条の十一の十七第三号ハの事項を表示した» w a p) := by
  unfold «第十四条の十一の十七第三号ハの事項を表示した»; infer_instance

/-- 第三号ニ: 第十四条の十一の二十三第一項に規定する方法により提供される情報を十分に確認すべき旨。 -/
@[provision "14_11_17/1/3/4", term "第十四条の十一の二十三第一項に規定する方法により提供される情報を十分に確認すべき旨"
    en "a statement that the information provided by the method prescribed in Article 14-11-23(1) should be checked thoroughly"]
def «第十四条の十一の十七第三号ニの事項を表示した» (p : «第十四条の十一の十七_物品の表示») : Prop :=
  p.«第十四条の十一の十七_情報を十分に確認すべき旨を表示した» = true

instance (p : «第十四条の十一の十七_物品の表示») : Decidable («第十四条の十一の十七第三号ニの事項を表示した» p) := by
  unfold «第十四条の十一の十七第三号ニの事項を表示した»; infer_instance

/-- 第三号括弧書: ロからニまでに掲げる事項について明瞭かつ正確に表示されている（判断）。 -/
@[provision "14_11_17/1/3", term "ロからニまでに掲げる事項について明瞭かつ正確に表示されている"
    en "the matters in (b) to (d) are displayed clearly and accurately" status "open"]
def «第十四条の十一の十七第三号_明瞭かつ正確に表示されている» (p : «第十四条の十一の十七_物品の表示») : Prop :=
  p.«第十四条の十一の十七_ロからニまでの事項が明瞭かつ正確に表示されている» = true

instance (p : «第十四条の十一の十七_物品の表示») :
    Decidable («第十四条の十一の十七第三号_明瞭かつ正確に表示されている» p) := by
  unfold «第十四条の十一の十七第三号_明瞭かつ正確に表示されている»; infer_instance

/-- 第三号: 次に掲げる事項（イ〜ニ）の全てのみが表示されている景品その他の物品（ロからニまでに掲げる事項について
明瞭かつ正確に表示されているものに限る。）（表示されていない事項を表示した他の物品と一体のものとして提供するもの
を含む。）。 -/
@[provision "14_11_17/1/3", term "次に掲げる事項の全てのみが表示されている景品その他の物品（ロからニまでに掲げる事項について明瞭かつ正確に表示されているものに限る。）"
    en "premiums and other goods on which all and only the listed matters are displayed (limited to those clearly and accurately displaying (b) to (d))"]
def «第十四条の十一の十七第三号の物品» (w : «第十四条の十一の十七の事実») (a : Ref «第十三条の四_第三十七条の広告»)
    (p : «第十四条の十一の十七_物品の表示») : Prop :=
  «第十四条の十一の十七第三号イの事項を表示した» p ∧
  «第十四条の十一の十七第三号ロの事項を表示した» w a p ∧
  «第十四条の十一の十七第三号ハの事項を表示した» w a p ∧
  «第十四条の十一の十七第三号ニの事項を表示した» p ∧
  p.«第十四条の十一の十七_次に掲げる事項のみが表示されている» = true ∧
  «第十四条の十一の十七第三号_明瞭かつ正確に表示されている» p

instance (w : «第十四条の十一の十七の事実») (a : Ref «第十三条の四_第三十七条の広告»)
    (p : «第十四条の十一の十七_物品の表示») : Decidable («第十四条の十一の十七第三号の物品» w a p) := by
  unfold «第十四条の十一の十七第三号の物品»; infer_instance

/-- 第三号: その景品その他の物品を提供する方法。 -/
@[provision "14_11_17/1/3", term "次に掲げる事項の全てのみが表示されている景品その他の物品（ロからニまでに掲げる事項について明瞭かつ正確に表示されているものに限る。）を提供する方法（当該事項のうち景品その他の物品に表示されていない事項がある場合にあつては、当該景品その他の物品と当該事項が表示されている他の物品とを一体のものとして提供する方法を含む。）"
    en "method of providing premiums and other goods displaying all and only the listed matters (including providing them together with other goods displaying the missing matters)"]
def «第十四条の十一の十七第三号の方法» (w : «第十四条の十一の十七の事実») (a : Ref «第十三条の四_第三十七条の広告») :
    Prop :=
  match w.«第十四条の十一の十七_配布し又は提供するもの» a with
  | .«景品その他の物品» p => «第十四条の十一の十七第三号の物品» w a p
  | _ => False

instance (w : «第十四条の十一の十七の事実») (a : Ref «第十三条の四_第三十七条の広告») :
    Decidable («第十四条の十一の十七第三号の方法» w a) := by
  unfold «第十四条の十一の十七第三号の方法»; split <;> infer_instance

/-! ## 柱書 広告類似行為 -/

/-- 柱書: 多数の者に対して同様の内容で行う情報の提供である。 -/
@[provision "14_11_17/1", term "多数の者に対して同様の内容で行う情報の提供"
    context "により多数の者に対して同様の内容で行う情報の提供とする"
    en "provision of information with the same content to a large number of persons"]
def «第十四条の十一の十七_多数の者に対して同様の内容で行う情報の提供» (w : «第十四条の十一の十七の事実»)
    (a : Ref «第十三条の四_第三十七条の広告») : Prop :=
  w.«第十四条の十一の十七_多数の者に対して行う» a = true ∧ w.«第十四条の十一の十七_同様の内容で行う» a = true

instance (w : «第十四条の十一の十七の事実») (a : Ref «第十三条の四_第三十七条の広告») :
    Decidable («第十四条の十一の十七_多数の者に対して同様の内容で行う情報の提供» w a) := by
  unfold «第十四条の十一の十七_多数の者に対して同様の内容で行う情報の提供»; infer_instance

/-- 柱書: 法第十三条の四において準用する金融商品取引法第三十七条各項に規定する内閣府令で定める行為は、郵便、信書便、
ファクシミリ装置を用いて送信する方法、電子メールを送信する方法、ビラ又はパンフレットを配布する方法その他の方法
（次に掲げるもの（第一号〜第三号）を除く。）により多数の者に対して同様の内容で行う情報の提供とする。 -/
@[provision "14_11_17/1", term "法第十三条の四において準用する金融商品取引法第三十七条各項に規定する内閣府令で定める行為は、郵便、信書便（民間事業者による信書の送達に関する法律（平成十四年法律第九十九号）第二条第六項に規定する一般信書便事業者又は同条第九項に規定する特定信書便事業者の提供する同条第二項に規定する信書便をいう。以下同じ。）、ファクシミリ装置を用いて送信する方法、電子メール（特定電子メールの送信の適正化等に関する法律（平成十四年法律第二十六号）第二条第一号に規定する電子メールをいう。以下同じ。）を送信する方法、ビラ又はパンフレットを配布する方法その他の方法（次に掲げるものを除く。）により多数の者に対して同様の内容で行う情報の提供とする"
    en "the acts specified by Cabinet Office Ordinance under the paragraphs of Article 37 of the Financial Instruments and Exchange Act as applied mutatis mutandis under Article 13-4 of the Act are the provision of information with the same content to a large number of persons by mail, correspondence delivery, facsimile, electronic mail, distributing leaflets or pamphlets or other methods (excluding those listed below)", defines part «銀行法».«第十三条の四_第三十七条の広告等»]
def «第十四条の十一の十七_広告類似行為» (w : «第十四条の十一の十七の事実») (a : Ref «第十三条の四_第三十七条の広告») :
    Prop :=
  «第十四条の十一の十七_多数の者に対して同様の内容で行う情報の提供» w a ∧
  ¬ («第十四条の十一の十七第一号の方法» w a ∨ «第十四条の十一の十七第二号の方法» w a ∨
    «第十四条の十一の十七第三号の方法» w a)

instance (w : «第十四条の十一の十七の事実») (a : Ref «第十三条の四_第三十七条の広告») :
    Decidable («第十四条の十一の十七_広告類似行為» w a) := by
  unfold «第十四条の十一の十七_広告類似行為»; infer_instance

end «銀行法施行規則»
