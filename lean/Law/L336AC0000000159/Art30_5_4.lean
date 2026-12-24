import Horei
import Law.L323AC0000000120.Organs
import Law.L336AC0000000159.Art30
import Law.L336AC0000000159.Art30_2
import Law.L336AC0000000159.Art30_2_2
import Law.L336AC0000000159.Art30_5_3

/-!
# 割賦販売法 第三十条の五の四（認定包括信用購入あつせん業者）

第一項（利用者支払可能見込額の定義と、算定の方法・体制についての経済産業大臣の認定）、第二項（認定の基準）、
第三項（「認定包括信用購入あつせん業者」の定義と、方法・体制の変更の認定を受ける義務）、第四項（第二項の変更の
認定への準用）、第五項（認定の取消しと第一号〜第四号）、第六項（第三十条の二、第三十条の二の二及び前条の適用
除外）を符号化する。

関係による符号化（`Horei.Relation`）:
* 包括信用購入あつせん業者は人（`Ref «民法».«人»`）であり、第三十条の `«包括信用購入あつせん業者»` で判断する。
* 一の利用者支払可能見込額の算定（`«利用者支払可能見込額の算定»`）、一の認定の申請（`«第三十条の五の四の認定の申請»`）、
  方法又は体制の一の変更（`«第三十条の五の四の変更»`）、第三十条の六第一項の規定による一の命令
  （`«第三十条の六第一項の命令»`）は実体であり、その事実は状況 `«第三十条の五の四の事実»`（前条の事実を拡張する。）
  の欄とする。参照符号化は申請の記録に申請者（`«包括信用購入あつせんをする者»` の記録）を値として持ち、一の業者の
  認定・変更・命令・取消しを一の記録にまとめていた。本条では、認定を受けた日、基準日における方法及び体制、した変更、
  受けた命令、不正の手段、認定を取り消された日は業者（人）の事実である。算定をした日は本条が読まず、第三十条の五の五
  第一項（算定義務の期限）が初めて要するので、同条の事実（`«第三十条の五の五_算定をした日»`）とする。
* 算定の方法と体制が第一項各号の基準に適合するか（`«利用者支払可能見込額の算定の方法及び体制»`）は人を持たない記録
  であり、申請、変更（変更後）、業者（基準日）の事実の値とする。
* 第三十条の六は本条を import するので、同条第一項の命令の実体（`«第三十条の六第一項の命令»`）と、第五項第三号が
  問うその事実（係る規定、違反したか）は本条で宣言する。命令の名宛人は、業者の事実 `«第三十条の五の四_受けた命令»`
  が挙げる。
* 認定と変更の認定は経済産業大臣の権限であり、定数（`«第三十条の五の四第一項の認定の権限»`、
  `«第三十条の五の四第三項の認定の権限»`）とする。行使する行政機関は第四十八条（`«第四十八条_行使者»`）による。

第三十条の五の五以下が再利用する語彙（`«割賦販売法»` 直下）: `«利用者支払可能見込額の算定»` と
`«利用者支払可能見込額»`（第一項括弧書。以下同じ）、`«利用者支払可能見込額の算定の方法及び体制»`、
`«第三十条の五の四の認定の申請»`、`«第三十条の五の四の変更»`、`«第三十条の六第一項の命令»`、
`«第三十条の六第一項の命令に係る規定»`、`«第三十条の五の四の事実»` と `«認定包括信用購入あつせん業者»`（基準日に
認定を受けており、取り消されていない包括信用購入あつせん業者）。

読み方:
* 第一項「次の各号のいずれにも該当する旨の…認定を受けることができる」: 包括信用購入あつせん業者が利用者支払可能
  見込額の算定を行おうとする場合に、第一号・第二号の基準（委任事項）に適合するとき。「経済産業省令で定めるところに
  より」は申請の手続であり、認定の要件としない。
* 利用者支払可能見込額は「最低限度の生活の維持に支障を生ずることなく…支払に充てることができると見込まれる額」で
  あり、その額は算定の結果（算定の事実）とする。
* 第二項「認定をするものとする」は、認定の権限を行使する行政機関が申請者に対して負う、期限の定めのない
  （`.continuing`）義務とする。
* 第三項: 認定業者であるかは変更の日に判断し、変更に先立つて（`.inAdvanceOf`）、経済産業省令で定めるところにより
  （委任事項）、変更の認定の権限を行使する行政機関から変更の認定を受ける。
* 第四項: 変更後の方法及び体制について第二項を適用する（申請者は変更をする認定包括信用購入あつせん業者）。参照
  符号化は当初の申請の「算定を行おうとする」も問うたが、変更の認定は既に認定を受けた業者についてのものであり、
  問わない。
* 第五項第一号の「適合しなくなつたと認められる」は基準日の方法・体制の基準への適合（事実）で判断する。第三号は
  第三十条の六第一項の命令のうち、次条第一項本文・第二項・第三項又は第三十条の五の六本文に係るものへの違反。
* 第六項: 交付等又は増額の日（第三十条の二・第三十条の二の二）、命令の日（前条第一項・第二項）、意見を述べる日
  （前条第三項）に認定包括信用購入あつせん業者であるときは、各条の義務・禁止・権限は生じない。
-/


open Horei

namespace «割賦販売法»

instrument "336AC0000000159" "336AC0000000159_20250601_504AC0000000068" "法律" "割賦販売法"

/-! ## 実体と事実 -/

/-- 第一項括弧書: 一の利用者についての一の利用者支払可能見込額の算定。 -/
@[provision "30_5_4/1", term "算定" en "calculation" context "）の算定を行おうとする場合", entity]
structure «利用者支払可能見込額の算定» where
  deriving Repr, DecidableEq

/-- 第一項: 第一項の認定の一の申請。 -/
@[provision "30_5_4/2", term "前項の認定の申請" en "application for the certification under the preceding paragraph", entity]
structure «第三十条の五の四の認定の申請» where
  deriving Repr, DecidableEq

/-- 第三項: 認定に係る方法又は体制の一の変更。 -/
@[provision "30_5_4/4", term "前項の変更" en "change under the preceding paragraph", entity]
structure «第三十条の五の四の変更» where
  deriving Repr, DecidableEq

/-- 第五項第三号: 第三十条の六第一項の規定による一の命令（同条が本条を import するので、本条で宣言する。）。 -/
@[provision "30_5_4/5/3", term "命令" en "order", entity]
structure «第三十条の六第一項の命令» where
  deriving Repr, DecidableEq

/-- 第一項各号: 利用者支払可能見込額の算定の方法と、算定を行う体制（人を持たない記録）。 -/
@[provision "30_5_4/5/2", term "第一項第一号の方法又は同項第二号の体制" en "the method under paragraph 1 item 1 or the system under item 2 of that paragraph"]
structure «利用者支払可能見込額の算定の方法及び体制» where
  /-- 第一号: 算定の方法が、利用者の支払能力に関する情報を高度な技術的手法を用いて分析することにより利用者支払
  可能見込額を適確に算定することを可能とするものとして経済産業省令で定める基準に適合するか（委任事項）。 -/
  «算定の方法が府令で定める基準に適合する» : Bool
  /-- 第二号: 算定を行う体制が、経済産業省令で定める基準に適合するか（委任事項）。 -/
  «算定を行う体制が府令で定める基準に適合する» : Bool
  deriving Repr, DecidableEq
attribute [provision "30_5_4/1/1", term "当該算定の方法が、利用者の支払能力に関する情報を高度な技術的手法を用いて分析することにより利用者支払可能見込額を適確に算定することを可能とするものとして経済産業省令で定める基準に適合するものであること" en "the calculation method conforms to the standard specified by METI Order"] «割賦販売法».«利用者支払可能見込額の算定の方法及び体制».«算定の方法が府令で定める基準に適合する»
attribute [provision "30_5_4/1/2", term "当該算定を行う体制が、経済産業省令で定める基準に適合するものであること" en "the system for performing the calculation conforms to the standard specified by METI Order"] «割賦販売法».«利用者支払可能見込額の算定の方法及び体制».«算定を行う体制が府令で定める基準に適合する»

/-- 第五項第三号: 第三十条の六第一項の命令が係る規定。 -/
@[provision "30_5_4/5/3", term "第三十条の六第一項" en "(the provisions within) Article 30-6(1)"]
inductive «第三十条の六第一項の命令に係る規定» where
  /-- 第三十条の五の二。 -/
  | «第三十条の五の二»
  /-- 次条第一項本文。 -/
  | «第三十条の五の五第一項本文»
  /-- 次条第二項。 -/
  | «第三十条の五の五第二項»
  /-- 次条第三項。 -/
  | «第三十条の五の五第三項»
  /-- 第三十条の五の六本文。 -/
  | «第三十条の五の六本文»
  /-- 第三十五条の三の五十六から第三十五条の三の五十八まで又は第三十五条の三の五十九第一項。 -/
  | «第三十五条の三の五十六から第三十五条の三の五十九第一項まで»
  deriving Repr, DecidableEq
attribute [provision "34_2/2/1", term "第三十条の五の二" en "Article 30-5-2 (the part of Article 30-6(1) concerning it)"] «割賦販売法».«第三十条の六第一項の命令に係る規定».«第三十条の五の二»
attribute [provision "30_5_4/5/3", term "次条第一項本文" en "paragraph (1) main clause of the following article"] «割賦販売法».«第三十条の六第一項の命令に係る規定».«第三十条の五の五第一項本文»
attribute [provision "30_5_4/5/3", term "第二項" en "paragraph (2) (of the following article)"] «割賦販売法».«第三十条の六第一項の命令に係る規定».«第三十条の五の五第二項»
attribute [provision "30_5_4/5/3", term "第三項" en "paragraph (3) (of the following article)"] «割賦販売法».«第三十条の六第一項の命令に係る規定».«第三十条の五の五第三項»
attribute [provision "30_5_4/5/3", term "第三十条の五の六本文" en "Article 30-5-6 main clause"] «割賦販売法».«第三十条の六第一項の命令に係る規定».«第三十条の五の六本文»
attribute [provision "34_2/2/1", term "第三十五条の三の五十六から第三十五条の三の五十八まで及び第三十五条の三の五十九第一項" en "Articles 35-3-56 to 35-3-58 and Article 35-3-59(1) (the part of Article 30-6(1) concerning them)"] «割賦販売法».«第三十条の六第一項の命令に係る規定».«第三十五条の三の五十六から第三十五条の三の五十九第一項まで»

/-- 第三十条の五の四の判断に必要な、算定・認定・変更・命令に関する事実（前条の事実を拡張する。）。 -/
@[provision "30_5_4", situation]
structure «第三十条の五の四の事実» extends «第三十条の五の三».«第三十条の五の三の事実» where
  /-- 第一項括弧書: その算定をした者（包括信用購入あつせん業者）。 -/
  «第三十条の五の四_算定をした者» : Ref «利用者支払可能見込額の算定» → Ref «民法».«人»
  /-- 第一項括弧書: その算定の対象である利用者。 -/
  «第三十条の五の四_算定の対象である利用者» : Ref «利用者支払可能見込額の算定» → Ref «民法».«人»
  /-- 第三項: 第一項の認定に係る同項第一号の方法により算定したか。 -/
  «第三十条の五の四_認定に係る方法により算定した» : Ref «利用者支払可能見込額の算定» → Bool
  /-- 第一項括弧書: 算定した額（円）。最低限度の生活の維持に支障を生ずることなく、利用者が包括信用購入あつせんに
  係る購入又は受領の方法により購入しようとする商品若しくは指定権利の代金又は受領しようとする役務の対価に相当する
  額の支払に充てることができると見込まれる額。 -/
  «第三十条の五の四_算定した額» : Ref «利用者支払可能見込額の算定» → Nat
  /-- 第一項: 認定の申請をする者。 -/
  «第三十条の五の四_申請をする者» : Ref «第三十条の五の四の認定の申請» → Ref «民法».«人»
  /-- 第一項: 申請者が、包括支払可能見込額に代えて、利用者支払可能見込額の算定を行おうとするか。 -/
  «第三十条の五の四_利用者支払可能見込額の算定を行おうとする» : Ref «第三十条の五の四の認定の申請» → Bool
  /-- 第一項各号: 申請に係る算定の方法と体制。 -/
  «第三十条の五の四_申請に係る方法及び体制» :
    Ref «第三十条の五の四の認定の申請» → «利用者支払可能見込額の算定の方法及び体制»
  /-- 第三項: その業者の第一項の認定を受けた日（受けていなければ none）。 -/
  «第三十条の五の四_認定を受けた日» : Ref «民法».«人» → Option Date
  /-- 第五項第一号: その業者の、基準日における方法と体制。 -/
  «第三十条の五の四_現在の方法及び体制» : Ref «民法».«人» → «利用者支払可能見込額の算定の方法及び体制»
  /-- 第三項・第五項第二号: その業者がした（しようとする）方法又は体制の変更（すべて）。 -/
  «第三十条の五の四_した変更» : Ref «民法».«人» → List (Ref «第三十条の五の四の変更»)
  /-- 第三項: 変更をする日。 -/
  «第三十条の五の四_変更の日» : Ref «第三十条の五の四の変更» → Date
  /-- 第三項・第四項: 変更後の方法と体制。 -/
  «第三十条の五の四_変更後の方法及び体制» :
    Ref «第三十条の五の四の変更» → «利用者支払可能見込額の算定の方法及び体制»
  /-- 第三項: 変更の認定を受けた日（受けていなければ none）。 -/
  «第三十条の五の四_変更の認定を受けた日» : Ref «第三十条の五の四の変更» → Option Date
  /-- 第三項: 経済産業省令で定めるところにより変更の認定を受けたか（委任事項）。 -/
  «第三十条の五の四_府令で定めるところにより変更の認定を受けた» : Ref «第三十条の五の四の変更» → Bool
  /-- 第五項第三号: その業者が受けた第三十条の六第一項の規定による命令（すべて）。 -/
  «第三十条の五の四_受けた命令» : Ref «民法».«人» → List (Ref «第三十条の六第一項の命令»)
  /-- 第五項第三号: 命令が係る規定（違反があつた規定）。 -/
  «第三十条の六第一項の命令に係る規定» : Ref «第三十条の六第一項の命令» → List «第三十条の六第一項の命令に係る規定»
  /-- 第五項第三号: 名宛人が当該命令に違反したか。 -/
  «第三十条の六第一項の命令に違反した» : Ref «第三十条の六第一項の命令» → Bool
  /-- 第五項第四号: その業者が不正の手段により第一項の認定又は第三項の変更の認定を受けたか。 -/
  «第三十条の五の四_不正の手段により認定を受けた» : Ref «民法».«人» → Bool
  /-- 第五項: その業者が認定を取り消された日（取り消されていなければ none）。 -/
  «第三十条の五の四_認定を取り消された日» : Ref «民法».«人» → Option Date
attribute [provision "30_5_4/1", term "利用者支払可能見込額（最低限度の生活の維持に支障を生ずることなく、利用者が包括信用購入あつせんに係る購入又は受領の方法により購入しようとする商品若しくは指定権利の代金又は受領しようとする役務の対価に相当する額の支払に充てることができると見込まれる額をいう。以下同じ。）の算定" en "the calculation of the user's estimated payable amount (who made it)"] «割賦販売法».«第三十条の五の四の事実».«第三十条の五の四_算定をした者»
attribute [provision "30_5_4/1", term "利用者" en "user (whom the calculation concerns)" context "利用者が包括信用購入あつせんに係る"] «割賦販売法».«第三十条の五の四の事実».«第三十条の五の四_算定の対象である利用者»
attribute [provision "30_5_4/3", term "当該認定に係る同項第一号の方法" en "(calculated by) the method under item 1 of that paragraph covered by the certification"] «割賦販売法».«第三十条の五の四の事実».«第三十条の五の四_認定に係る方法により算定した»
attribute [provision "30_5_4/1", term "包括信用購入あつせん業者" en "comprehensive credit purchase intermediary (who applies)"] «割賦販売法».«第三十条の五の四の事実».«第三十条の五の四_申請をする者»
attribute [provision "30_5_4/1", term "包括支払可能見込額に代えて、利用者支払可能見込額（最低限度の生活の維持に支障を生ずることなく、利用者が包括信用購入あつせんに係る購入又は受領の方法により購入しようとする商品若しくは指定権利の代金又は受領しようとする役務の対価に相当する額の支払に充てることができると見込まれる額をいう。以下同じ。）の算定を行おうとする" en "intends to calculate the user's estimated payable amount instead of the comprehensive estimated payable amount"] «割賦販売法».«第三十条の五の四の事実».«第三十条の五の四_利用者支払可能見込額の算定を行おうとする»
attribute [provision "30_5_4/1", term "次の各号" en "the following items (the application's calculation method and system they judge)"] «割賦販売法».«第三十条の五の四の事実».«第三十条の五の四_申請に係る方法及び体制»
attribute [provision "30_5_4/1", term "利用者支払可能見込額（最低限度の生活の維持に支障を生ずることなく、利用者が包括信用購入あつせんに係る購入又は受領の方法により購入しようとする商品若しくは指定権利の代金又は受領しようとする役務の対価に相当する額の支払に充てることができると見込まれる額をいう。以下同じ。）" en "user's estimated payable amount (the amount calculated)"] «割賦販売法».«第三十条の五の四の事実».«第三十条の五の四_算定した額»
attribute [provision "30_5_4/3", term "経済産業省令で定めるところにより" en "as specified by METI Order (certification of change)"] «割賦販売法».«第三十条の五の四の事実».«第三十条の五の四_府令で定めるところにより変更の認定を受けた»
attribute [provision "30_5_4/3", term "第一項の認定を受けた" en "received the certification under paragraph 1 (date)"] «割賦販売法».«第三十条の五の四の事実».«第三十条の五の四_認定を受けた日»
attribute [provision "30_5_4/3", term "当該認定に係る同項第一号の方法又は同項第二号の体制" en "the method under item 1 or the system under item 2 of that paragraph covered by the certification"] «割賦販売法».«第三十条の五の四の事実».«第三十条の五の四_現在の方法及び体制»
attribute [provision "30_5_4/5/2", term "第一項第一号の方法又は同項第二号の体制を変更した" en "changed the method under paragraph 1 item 1 or the system under item 2 of that paragraph (changes made)"] «割賦販売法».«第三十条の五の四の事実».«第三十条の五の四_した変更»
attribute [provision "30_5_4/5/2", term "変更した" en "changed (date)"] «割賦販売法».«第三十条の五の四の事実».«第三十条の五の四_変更の日»
attribute [provision "30_5_4/3", term "変更しようとする" en "intends to change (the method and system after the change)"] «割賦販売法».«第三十条の五の四の事実».«第三十条の五の四_変更後の方法及び体制»
attribute [provision "30_5_4/3", term "経済産業大臣の認定を受け" en "received the certification of the Minister of Economy, Trade and Industry (date)"] «割賦販売法».«第三十条の五の四の事実».«第三十条の五の四_変更の認定を受けた日»
attribute [provision "30_5_4/5/3", term "の規定による命令" en "orders under the provision (orders received)"] «割賦販売法».«第三十条の五の四の事実».«第三十条の五の四_受けた命令»
attribute [provision "30_5_4/5/3", term "次条第一項本文、第二項及び第三項並びに第三十条の五の六本文に係る部分" en "the part (of Article 30-6(1)) concerning the following article's paragraph (1) main clause, (2) and (3) and Article 30-5-6 main clause (the parts the order relates to)"] «割賦販売法».«第三十条の五の四の事実».«第三十条の六第一項の命令に係る規定»
attribute [provision "30_5_4/5/3", term "第三十条の六第一項（次条第一項本文、第二項及び第三項並びに第三十条の五の六本文に係る部分に限る。）の規定による命令に違反した" en "violated an order under Article 30-6(1) (limited to the part concerning the following article paragraphs (1) main clause, (2) and (3) and Article 30-5-6 main clause)"] «割賦販売法».«第三十条の五の四の事実».«第三十条の六第一項の命令に違反した»
attribute [provision "30_5_4/5/4", term "不正の手段により第一項の認定又は第三項の変更の認定を受けた" en "has obtained the certification under paragraph 1 or the certification of a change under paragraph 3 by wrongful means"] «割賦販売法».«第三十条の五の四の事実».«第三十条の五の四_不正の手段により認定を受けた»
attribute [provision "30_5_4/5", term "認定を取り消す" en "revoked the certification (date)"] «割賦販売法».«第三十条の五の四の事実».«第三十条の五の四_認定を取り消された日»

/-! ## 利用者支払可能見込額 -/

/-- 第一項括弧書: 利用者支払可能見込額（最低限度の生活の維持に支障を生ずることなく、利用者が包括信用購入あつせん
に係る購入又は受領の方法により購入しようとする商品若しくは指定権利の代金又は受領しようとする役務の対価に相当する
額の支払に充てることができると見込まれる額をいう。以下同じ。）。算定の結果の額。 -/
@[provision "30_5_4/1", term "利用者支払可能見込額（最低限度の生活の維持に支障を生ずることなく、利用者が包括信用購入あつせんに係る購入又は受領の方法により購入しようとする商品若しくは指定権利の代金又は受領しようとする役務の対価に相当する額の支払に充てることができると見込まれる額をいう。以下同じ。）" en "user's estimated payable amount"]
def «利用者支払可能見込額» (w : «第三十条の五の四の事実») («算定» : Ref «利用者支払可能見込額の算定») : Nat :=
  w.«第三十条の五の四_算定した額» «算定»

/-! ## 認定包括信用購入あつせん業者 -/

/-- 第三項括弧書: 第一項の認定を受けた包括信用購入あつせん業者（以下「認定包括信用購入あつせん業者」という。）。
基準日以前に認定を受け、基準日までに取り消されていない包括信用購入あつせん業者。 -/
@[provision "30_5_4/3", term "第一項の認定を受けた包括信用購入あつせん業者（以下「認定包括信用購入あつせん業者」という" en "certified comprehensive credit purchase intermediary"]
def «認定包括信用購入あつせん業者» («基準日» : Date) (w : «第三十条の五の四の事実»)
    («認定包括信用購入あつせん業者» : Ref «民法».«人») : Prop :=
  «包括信用購入あつせん業者» w.«to包括信用購入あつせん業者の事実» «認定包括信用購入あつせん業者» ∧
  (∃ a ∈ (w.«第三十条の五の四_認定を受けた日» «認定包括信用購入あつせん業者»).toList, a ≤ «基準日») ∧
  ∀ r ∈ (w.«第三十条の五の四_認定を取り消された日» «認定包括信用購入あつせん業者»).toList, «基準日» < r

instance («基準日» : Date) (w : «第三十条の五の四の事実») (p : Ref «民法».«人») :
    Decidable («認定包括信用購入あつせん業者» «基準日» w p) := by
  unfold «認定包括信用購入あつせん業者»; infer_instance

namespace «第三十条の五の四»

/-! ## 第一項・第二項 -/

/-- 第一項: 利用者支払可能見込額の算定に係る経済産業大臣の認定の権限。 -/
@[provision "30_5_4/1", term "次の各号のいずれにも該当する旨の経済産業大臣の認定" actor "経済産業大臣"
    en "certification by the Minister of Economy, Trade and Industry that both of the following items are met"]
def «第三十条の五の四第一項の認定の権限» : Ref «第四十八条の権限» := named% "割賦販売法第三十条の五の四第一項の認定"

/-- 第三項: 方法又は体制の変更についての経済産業大臣の認定の権限。 -/
@[provision "30_5_4/3", term "経済産業大臣の認定" actor "経済産業大臣"
    en "certification by the Minister of Economy, Trade and Industry (of the change)"]
def «第三十条の五の四第三項の認定の権限» : Ref «第四十八条の権限» := named% "割賦販売法第三十条の五の四第三項の認定"

/-- 第一項第一号: 当該算定の方法が、…経済産業省令で定める基準に適合するものであること（委任事項）。 -/
@[provision "30_5_4/1/1", term "当該算定の方法が、利用者の支払能力に関する情報を高度な技術的手法を用いて分析することにより利用者支払可能見込額を適確に算定することを可能とするものとして経済産業省令で定める基準に適合するものであること" en "the calculation method conforms to the standard specified by METI Order as enabling accurate calculation of the user's estimated payable amount by analysing information on users' ability to pay with advanced technical methods" status "delegated"]
def «第一号の基準に適合する» (m : «利用者支払可能見込額の算定の方法及び体制») : Prop :=
  m.«算定の方法が府令で定める基準に適合する» = true

instance (m : «利用者支払可能見込額の算定の方法及び体制») : Decidable («第一号の基準に適合する» m) := by
  unfold «第一号の基準に適合する»; infer_instance

/-- 第一項第二号: 当該算定を行う体制が、経済産業省令で定める基準に適合するものであること（委任事項）。 -/
@[provision "30_5_4/1/2", term "当該算定を行う体制が、経済産業省令で定める基準に適合するものであること" en "the system for performing the calculation conforms to the standard specified by METI Order" status "delegated"]
def «第二号の基準に適合する» (m : «利用者支払可能見込額の算定の方法及び体制») : Prop :=
  m.«算定を行う体制が府令で定める基準に適合する» = true

instance (m : «利用者支払可能見込額の算定の方法及び体制») : Decidable («第二号の基準に適合する» m) := by
  unfold «第二号の基準に適合する»; infer_instance

/-- 第一項: 次の各号のいずれにも該当する。 -/
@[provision "30_5_4/1", term "次の各号のいずれにも該当する" en "meets both of the following items"]
def «第一項各号のいずれにも該当する» (m : «利用者支払可能見込額の算定の方法及び体制») : Prop :=
  «第一号の基準に適合する» m ∧ «第二号の基準に適合する» m

instance (m : «利用者支払可能見込額の算定の方法及び体制») : Decidable («第一項各号のいずれにも該当する» m) := by
  unfold «第一項各号のいずれにも該当する»; infer_instance

/-- 第一項: 包括信用購入あつせん業者は、包括支払可能見込額に代えて、利用者支払可能見込額の算定を行おうとする場合
は、経済産業省令で定めるところにより、次の各号のいずれにも該当する旨の経済産業大臣の認定を受けることができる
（申請をする者が。）。 -/
@[provision "30_5_4/1", term "包括信用購入あつせん業者は、包括支払可能見込額に代えて、利用者支払可能見込額（最低限度の生活の維持に支障を生ずることなく、利用者が包括信用購入あつせんに係る購入又は受領の方法により購入しようとする商品若しくは指定権利の代金又は受領しようとする役務の対価に相当する額の支払に充てることができると見込まれる額をいう。以下同じ。）の算定を行おうとする場合は、経済産業省令で定めるところにより、次の各号のいずれにも該当する旨の経済産業大臣の認定を受けることができる" en "a comprehensive credit purchase intermediary that intends to calculate the user's estimated payable amount instead of the comprehensive estimated payable amount may obtain the Minister's certification that both of the following items are met"]
def «第一項の認定を受けることができる» (w : «第三十条の五の四の事実») («申請» : Ref «第三十条の五の四の認定の申請») :
    Prop :=
  «包括信用購入あつせん業者» w.«to包括信用購入あつせん業者の事実» (w.«第三十条の五の四_申請をする者» «申請») ∧
  w.«第三十条の五の四_利用者支払可能見込額の算定を行おうとする» «申請» = true ∧
  «第一項各号のいずれにも該当する» (w.«第三十条の五の四_申請に係る方法及び体制» «申請»)

instance (w : «第三十条の五の四の事実») (a : Ref «第三十条の五の四の認定の申請») :
    Decidable («第一項の認定を受けることができる» w a) := by
  unfold «第一項の認定を受けることができる»; infer_instance

/-- 第二項: 経済産業大臣は、前項の認定の申請が同項各号のいずれにも適合していると認めるときは、同項の認定をする
ものとする。 -/
@[provision "30_5_4/2", term "前項の認定の申請が同項各号のいずれにも適合していると認めるとき" en "when the Minister finds that the application for the certification under the preceding paragraph conforms to both items of that paragraph"]
def «認定をするものとする» (w : «第三十条の五の四の事実») («申請» : Ref «第三十条の五の四の認定の申請») : Prop :=
  «第一項の認定を受けることができる» w «申請»

instance (w : «第三十条の五の四の事実») (a : Ref «第三十条の五の四の認定の申請») :
    Decidable («認定をするものとする» w a) := by
  unfold «認定をするものとする»; infer_instance

/-- 第二項: 認定をする義務（認定の権限を行使する行政機関が、申請をする者に対して。期限の定めはない。）。 -/
@[provision "30_5_4/2", term "経済産業大臣は、前項の認定の申請が同項各号のいずれにも適合していると認めるときは、同項の認定をするものとする" en "the Minister shall grant the certification when finding that the application conforms to both items"]
def «第二項の認定義務» (w : «第三十条の五の四の事実») («申請» : Ref «第三十条の五の四の認定の申請») :
    Option (Duty «民法».«人» «国家行政組織法».«行政機関») :=
  if «認定をするものとする» w «申請» then
    some { obligor := .organ («第四十八条_行使者» w.«to第四十八条の権限の事実» «第三十条の五の四第一項の認定の権限»
             (w.«第三十条の五の四_申請をする者» «申請»))
           owedTo := .person (w.«第三十条の五の四_申請をする者» «申請»)
           deadline := .continuing }
  else none

/-! ## 第三項・第四項 -/

/-- 第三項: 認定包括信用購入あつせん業者は、当該認定に係る同項第一号の方法又は同項第二号の体制を変更しようとする
ときは、経済産業省令で定めるところにより、経済産業大臣の認定を受けなければならない（変更の日に認定包括信用購入
あつせん業者である業者が、変更の認定の権限を行使する行政機関に対して、変更に先立つて）。 -/
@[provision "30_5_4/3", term "第一項の認定を受けた包括信用購入あつせん業者（以下「認定包括信用購入あつせん業者」という。）は、当該認定に係る同項第一号の方法又は同項第二号の体制を変更しようとするときは、経済産業省令で定めるところにより、経済産業大臣の認定を受けなければならない" en "a certified comprehensive credit purchase intermediary intending to change the method or system covered by the certification shall obtain the Minister's certification as specified by METI Order"]
def «変更の認定を受ける義務» (w : «第三十条の五の四の事実») («認定包括信用購入あつせん業者» : Ref «民法».«人»)
    («変更» : Ref «第三十条の五の四の変更») : Option (Duty «民法».«人» «国家行政組織法».«行政機関») :=
  if «割賦販売法».«認定包括信用購入あつせん業者» (w.«第三十条の五の四_変更の日» «変更») w
      «認定包括信用購入あつせん業者» then
    some { obligor := .person «認定包括信用購入あつせん業者»
           owedTo := .organ («第四十八条_行使者» w.«to第四十八条の権限の事実» «第三十条の五の四第三項の認定の権限»
             «認定包括信用購入あつせん業者»)
           deadline := .inAdvanceOf (w.«第三十条の五の四_変更の日» «変更») }
  else none

/-- 第三項: 経済産業省令で定めるところにより（変更の認定。委任事項）。 -/
@[provision "30_5_4/3", term "経済産業省令で定めるところにより"
    en "as specified by METI Order (certification of change)" status "delegated"]
def «府令で定めるところによる変更の認定» (w : «第三十条の五の四の事実») («変更» : Ref «第三十条の五の四の変更») : Prop :=
  w.«第三十条の五の四_府令で定めるところにより変更の認定を受けた» «変更» = true

instance (w : «第三十条の五の四の事実») (v : Ref «第三十条の五の四の変更») :
    Decidable («府令で定めるところによる変更の認定» w v) := by
  unfold «府令で定めるところによる変更の認定»; infer_instance

/-- 第三項の義務を満たす: 変更に先立つて、府令で定めるところにより変更の認定を受けた。 -/
@[provision "30_5_4/3"]
def «変更の認定を受ける義務を満たす» (w : «第三十条の五の四の事実») («認定包括信用購入あつせん業者» : Ref «民法».«人»)
    («変更» : Ref «第三十条の五の四の変更») : Prop :=
  ∀ d ∈ («変更の認定を受ける義務» w «認定包括信用購入あつせん業者» «変更»).toList,
    (∃ f ∈ (w.«第三十条の五の四_変更の認定を受けた日» «変更»).toList, d.deadline.metBy f false = true) ∧
    «府令で定めるところによる変更の認定» w «変更»

instance (w : «第三十条の五の四の事実») (p : Ref «民法».«人») (v : Ref «第三十条の五の四の変更») :
    Decidable («変更の認定を受ける義務を満たす» w p v) := by
  unfold «変更の認定を受ける義務を満たす»; infer_instance

/-- 第四項: 第二項の規定は、前項の変更の認定に準用する（経済産業大臣は、変更の認定の申請が第一項各号のいずれにも
適合していると認めるときは、変更の認定をするものとする。変更後の方法及び体制について。）。 -/
@[provision "30_5_4/4", applies "30_5_4/2", term "第二項の規定は、前項の変更の認定に準用する" en "paragraph (2) applies mutatis mutandis to the certification of the change under the preceding paragraph"]
def «変更の認定をするものとする» (w : «第三十条の五の四の事実») («認定包括信用購入あつせん業者» : Ref «民法».«人»)
    («変更» : Ref «第三十条の五の四の変更») : Prop :=
  «包括信用購入あつせん業者» w.«to包括信用購入あつせん業者の事実» «認定包括信用購入あつせん業者» ∧
  «第一項各号のいずれにも該当する» (w.«第三十条の五の四_変更後の方法及び体制» «変更»)

instance (w : «第三十条の五の四の事実») (p : Ref «民法».«人») (v : Ref «第三十条の五の四の変更») :
    Decidable («変更の認定をするものとする» w p v) := by
  unfold «変更の認定をするものとする»; infer_instance

/-! ## 第五項 -/

/-- 第五項第一号: 第一項各号のいずれかに適合しなくなつたと認められるとき。 -/
@[provision "30_5_4/5/1", term "第一項各号のいずれかに適合しなくなつたと認められるとき" en "when found to no longer conform to either item of paragraph 1"]
def «第五項第一号» (w : «第三十条の五の四の事実») («認定包括信用購入あつせん業者» : Ref «民法».«人») : Prop :=
  ¬ «第一項各号のいずれにも該当する» (w.«第三十条の五の四_現在の方法及び体制» «認定包括信用購入あつせん業者»)

instance (w : «第三十条の五の四の事実») (p : Ref «民法».«人») : Decidable («第五項第一号» w p) := by
  unfold «第五項第一号»; infer_instance

/-- 第五項第二号: 第三項の規定に違反して、同項の変更の認定を受けずに、第一項第一号の方法又は同項第二号の体制を
変更したとき。 -/
@[provision "30_5_4/5/2", term "第三項の規定に違反して、同項の変更の認定を受けずに、第一項第一号の方法又は同項第二号の体制を変更したとき" en "when it has changed the method or system without the certification of the change, in violation of paragraph 3"]
def «第五項第二号» (w : «第三十条の五の四の事実») («認定包括信用購入あつせん業者» : Ref «民法».«人») : Prop :=
  ∃ v ∈ w.«第三十条の五の四_した変更» «認定包括信用購入あつせん業者»,
    («変更の認定を受ける義務» w «認定包括信用購入あつせん業者» v).isSome ∧
    ¬ «変更の認定を受ける義務を満たす» w «認定包括信用購入あつせん業者» v

instance (w : «第三十条の五の四の事実») (p : Ref «民法».«人») : Decidable («第五項第二号» w p) := by
  unfold «第五項第二号»; infer_instance

/-- 第五項第三号: 第三十条の六第一項（次条第一項本文、第二項及び第三項並びに第三十条の五の六本文に係る部分に
限る。）の規定による命令に違反したとき。 -/
@[provision "30_5_4/5/3", term "第三十条の六第一項（次条第一項本文、第二項及び第三項並びに第三十条の五の六本文に係る部分に限る。）の規定による命令に違反したとき" en "when it has violated an order under Article 30-6(1) (limited to the part concerning the following article's paragraph (1) main clause, (2) and (3) and Article 30-5-6 main clause)"]
def «第五項第三号» (w : «第三十条の五の四の事実») («認定包括信用購入あつせん業者» : Ref «民法».«人») : Prop :=
  ∃ o ∈ w.«第三十条の五の四_受けた命令» «認定包括信用購入あつせん業者»,
    w.«第三十条の六第一項の命令に違反した» o = true ∧
    ∃ g ∈ w.«第三十条の六第一項の命令に係る規定» o,
      g ∈ [.«第三十条の五の五第一項本文», .«第三十条の五の五第二項», .«第三十条の五の五第三項»,
        .«第三十条の五の六本文»]

instance (w : «第三十条の五の四の事実») (p : Ref «民法».«人») : Decidable («第五項第三号» w p) := by
  unfold «第五項第三号»; infer_instance

/-- 第五項第四号: 不正の手段により第一項の認定又は第三項の変更の認定を受けたとき。 -/
@[provision "30_5_4/5/4", term "不正の手段により第一項の認定又は第三項の変更の認定を受けたとき" en "when it has obtained the certification or the certification of a change by wrongful means"]
def «第五項第四号» (w : «第三十条の五の四の事実») («認定包括信用購入あつせん業者» : Ref «民法».«人») : Prop :=
  w.«第三十条の五の四_不正の手段により認定を受けた» «認定包括信用購入あつせん業者» = true

instance (w : «第三十条の五の四の事実») (p : Ref «民法».«人») : Decidable («第五項第四号» w p) := by
  unfold «第五項第四号»; infer_instance

/-- 第五項: 経済産業大臣は、認定包括信用購入あつせん業者が次の各号のいずれかに該当するときは、その認定を取り消す
ことができる（基準日は取消しをする日）。 -/
@[provision "30_5_4/5", term "経済産業大臣は、認定包括信用購入あつせん業者が次の各号のいずれかに該当するときは、その認定を取り消すことができる" en "the Minister may revoke the certification when a certified comprehensive credit purchase intermediary falls under any of the following items"]
def «認定を取り消すことができる» («基準日» : Date) (w : «第三十条の五の四の事実»)
    («認定包括信用購入あつせん業者» : Ref «民法».«人») : Prop :=
  «割賦販売法».«認定包括信用購入あつせん業者» «基準日» w «認定包括信用購入あつせん業者» ∧
  («第五項第一号» w «認定包括信用購入あつせん業者» ∨ «第五項第二号» w «認定包括信用購入あつせん業者» ∨
    «第五項第三号» w «認定包括信用購入あつせん業者» ∨ «第五項第四号» w «認定包括信用購入あつせん業者»)

instance («基準日» : Date) (w : «第三十条の五の四の事実») (p : Ref «民法».«人») :
    Decidable («認定を取り消すことができる» «基準日» w p) := by
  unfold «認定を取り消すことができる»; infer_instance

/-! ## 第六項 -/

/-- 第六項: 第三十条の二、第三十条の二の二及び前条の規定は、認定包括信用購入あつせん業者については、適用しない
（その日に認定包括信用購入あつせん業者であるとき。）。 -/
@[provision "30_5_4/6", term "第三十条の二、第三十条の二の二及び前条の規定は、認定包括信用購入あつせん業者については、適用しない" en "Articles 30-2 and 30-2-2 and the preceding article do not apply to a certified comprehensive credit purchase intermediary"]
def «第六項により適用しない» («基準日» : Date) (w : «第三十条の五の四の事実») («包括信用購入あつせん業者» : Ref «民法».«人») :
    Prop :=
  «割賦販売法».«認定包括信用購入あつせん業者» «基準日» w «包括信用購入あつせん業者»

instance («基準日» : Date) (w : «第三十条の五の四の事実») (p : Ref «民法».«人») :
    Decidable («第六項により適用しない» «基準日» w p) := by
  unfold «第六項により適用しない»; infer_instance

/-- 第六項: 第三十条の二の規定は、認定包括信用購入あつせん業者については、適用しない。同条の規定（第一項本文の調査
義務、第三項の特定信用情報の使用義務、第四項の記録の作成・保存義務）は、基準日（交付等又は増額の日）に認定包括
信用購入あつせん業者であるときは生じない（`除外後` は生じない場合の値、`規定` は同条の規定による値）。 -/
@[provision "30_5_4/6", term "第三十条の二" en "Article 30-2 (as excluded)" context "第三十条の二、"]
def «第六項適用後の第三十条の二» {α : Type} («基準日» : Date) (w : «第三十条の五の四の事実»)
    («包括信用購入あつせん業者» : Ref «民法».«人») («除外後» «規定» : α) : α :=
  if «第六項により適用しない» «基準日» w «包括信用購入あつせん業者» then «除外後» else «規定»

instance («基準日» : Date) (w : «第三十条の五の四の事実») (p : Ref «民法».«人») (P : Prop) [Decidable P] :
    Decidable («第六項適用後の第三十条の二» «基準日» w p False P) := by
  unfold «第六項適用後の第三十条の二»; infer_instance

/-- 第六項: 第三十条の二の二の規定は、認定包括信用購入あつせん業者については、適用しない。 -/
@[provision "30_5_4/6", term "第三十条の二の二" en "Article 30-2-2 (as excluded)"]
def «第六項適用後の第三十条の二の二の禁止» («大臣が定める割合» : Rat) (w : «第三十条の五の四の事実»)
    («包括信用購入あつせん業者» «利用者» : Ref «民法».«人») (a : Ref «カード等の交付等又は極度額の増額») : Prop :=
  ¬ «第六項により適用しない»
      («交付等又は増額の日» w.«toカード等の交付等又は極度額の増額の事実» a) w «包括信用購入あつせん業者» ∧
  «第三十条の二の二_交付等をしてはならない» «大臣が定める割合» w.«to第三十条の二の二の事実»
    «包括信用購入あつせん業者» «利用者» a

instance (r : Rat) (w : «第三十条の五の四の事実») (p q : Ref «民法».«人») (a : Ref «カード等の交付等又は極度額の増額») :
    Decidable («第六項適用後の第三十条の二の二の禁止» r w p q a) := by
  unfold «第六項適用後の第三十条の二の二の禁止»; infer_instance

/-- 第六項: 前条の規定は、認定包括信用購入あつせん業者については、適用しない。同条の規定（第一項の命令をすることが
できること、第二項の協議義務、第三項の意見を述べることができること）は、基準日（命令をする日、意見を述べる日）に
認定包括信用購入あつせん業者であるときは生じない（`除外後` は生じない場合の値、`規定` は同条の規定による値）。 -/
@[provision "30_5_4/6", term "前条" en "the preceding article (as excluded)"]
def «第六項適用後の前条» {α : Type} («基準日» : Date) (w : «第三十条の五の四の事実»)
    («包括信用購入あつせん業者» : Ref «民法».«人») («除外後» «規定» : α) : α :=
  if «第六項により適用しない» «基準日» w «包括信用購入あつせん業者» then «除外後» else «規定»

instance («基準日» : Date) (w : «第三十条の五の四の事実») (p : Ref «民法».«人») (P : Prop) [Decidable P] :
    Decidable («第六項適用後の前条» «基準日» w p False P) := by
  unfold «第六項適用後の前条»; infer_instance

end «第三十条の五の四»

end «割賦販売法»
