import Horei
import Law.L129AC0000000089.Persons
import Law.L129AC0000000089.Art141
import Law.L356AC0000000059.Art2
import Law.L356AC0000000059.Art59

/-! # 銀行法 第十六条の二（銀行の子会社の範囲等）

第一項（子会社対象会社以外の会社を子会社とすることの禁止と子会社対象会社の各号）、第二項（用語）、
第三項・第五項・第十二項・第十六項（一年以内に子会社等でなくなるよう措置を講ずる義務）、第四項・
第七項・第十三項（あらかじめ内閣総理大臣の認可を受ける義務）、第六項・第八項・第十一項・第十四項
（第一項の規定にかかわらず子会社とすることができる場合）、第九項・第十五項（承認をするものとする
場合）及び第十項（期間の延長）を符号化する。

読み方（関係による符号化、`Horei.Relation`）:

* 銀行、会社、子会社は人（`Ref «民法».«人»`）であり、銀行・会社・子会社・持株会社・総株主等の議決権・
  子会社の一覧は第二条の定義（`«持株会社の事実»` が拡張する状況）による。本条の事実は
  `«第十六条の二の事実»`に置き、これは `«持株会社の事実»` と
  第五十九条の `«権限の委任の事実»` を拡張する。
* 会社だけについての事実（長期信用銀行であるか、営む業務、内閣府令で定める会社に該当するか …）はその会社の
  事実（`Ref 人 → …`）、銀行とその会社の間の事実（子会社となつた日・事由、子会社としようとする日、認可・承認、
  子会社でなくなつた日 …）は二人の事実（`(«銀行» «会社» : Ref 人) → …`）である。
* 「その子会社」「現に子会社としている」は第二条の `«子会社の一覧»` で求める。
* 第六項第一号・第十一項の「現に子会社としている子会社対象外国会社又は外国特定金融関連業務会社」を通じて
  子会社とすることは、当該銀行の子会社のうち当該会社を子会社とする子会社対象外国会社又は外国特定金融関連業務会社が
  あることとして判断する（`«子会社対象外国会社等を通じて子会社とする»`）。第七項・第十二項の「子会社としようとする
  （子会社となつた）子会社対象銀行等又は他の外国特定金融関連業務会社が現に子会社としている」も同様に、第七項は
  この状況の人のうち当該銀行が子会社としようとするもの、第十二項は当該銀行の子会社のうちから求める。
* 第十六号・第十七号の「子会社対象会社のみを子会社とする」は子会社対象会社の定義を再帰的に用いるので、
  段階を設けて計算する（`«子会社対象会社であるか»`）。子会社の子会社はみなしにより子会社であるから、
  連鎖の深さは当該会社の子会社の数を超えない。
* 基準議決権数は第十六条の四第一項（「国内の会社の総株主等の議決権に百分の五を乗じて得た議決権の数」）の
  定義による。同条は本条を参照する（循環する）ので、その文言どおりここで計算する（PLACEHOLDER）。
* 他の法令の概念（長期信用銀行、資金移動業者、金融商品取引業者、金融商品仲介業者、金融サービス仲介業者、
  保険会社、少額短期保険業者、信託会社、有価証券関連業、保険業、信託業、兼営法の認可）、及び第三十条第一項から
  第三項まで・金融機関の合併及び転換に関する法律第五条第一項の認可は、それぞれ一つの入力を読む定義とする
  （PLACEHOLDER）。
* 第一項第四号イからニまで・第四号の二イからハまでの行為は、行為ごとに各号の行為に当たるかを問う
  （どれにも当たらない行為を表せる。）。第二項各号の業務も、業務ごとに各号の内閣府令で定めるものに当たるかを問う。
* 「内閣府令で定める」ものは `status "delegated"`、「認められる」「やむを得ない事情」などの判断は
  `status "open"` の入力とする。
* 義務は `Option (Duty «民法».«人» «国家行政組織法».«行政機関»)` である。措置を講ずる義務は銀行が負い、特定の者に
  対して負うものではない。認可を受ける義務は銀行が負い、第四項の認可の権限を行う行政機関（第五十九条）に
  対して負う。第九項・第十五項の承認をする義務は、第八項・第十四項の承認の権限を行う行政機関（第五十九条）が
  銀行に対して負い、期限の定めがないので `.continuing` とする。条文は承認の申請を条件としないので、各号に
  該当する場合に生ずる。内閣総理大臣の権限は、それを定める項が名指す定数（`«権限»`）である。
* 第十項の延長は一回につき一年とし、延長された回数を銀行と会社の間の事実とする。
* 第十三項の「他の号に掲げる会社に該当する子会社としようとする」は、変更後の状況（`«変更後»`）と現在の
  状況を号ごとに比べて判断する。変更しようとする日は銀行と会社の間の事実である。
* 第十四項各号の「…としようとする」は、変更後の状況（当該会社が外国特定金融関連業務会社又は子会社対象会社以外の
  外国の会社であること）と、各号の変更をしようとすることの事実で判断する。
* 第七項・第十三項・第十五項の準用は、文全体を項の準用（属性のない実体）とし、`applies` を持つ義務がその中に
  入る。第二項の柱書（用語の意義）も同様に一の実体とする。
* 第一項第二号から第四号の二まで・第二項各号の「内閣府令で定める業務」は業務（`Ref «業務»`）ごとの委任事項とし
  （その銀行を参照する号は `(«銀行» : Ref 人) → Ref «業務» → Bool`）、「専ら…営む」「…のために営む」の量化は
  本条が `«営む業務»` の一覧の上で行う。第十二号から第十四号までの内閣府令で定める会社の該当性は判断の日に
  よるので、該当性の事実と、子会社対象会社・各号の会社及びそれらを読む定義は最後に
  `(«判断の日» : Date)` を取る（文に日のない参加者は引数。義務は状況の日（子会社としようとする日・子会社と
  なつた日 …）を結ぶ。）。
-/


open Horei

namespace «銀行法»

instrument "356AC0000000059" "356AC0000000059_20260812_508AC0000000064" "法律" "銀行法"

/-! ## 事実 -/

/-- 第一項第四号イ〜ニ: 金融商品仲介業として営む一の行為が、イからニまでのどの行為に当たるか。 -/
@[provision "16_2/1/4", term "行為" context "次に掲げる行為のいずれかを営む業務" en "act"]
structure «金融商品仲介業の行為» where
  /-- イ: 金融商品取引法第二条第十一項第一号に掲げる行為であるか。 -/
  «第二条第十一項第一号に掲げる行為» : Bool
  /-- ロ: 取引所金融商品市場又は外国金融商品市場における有価証券の売買の委託の媒介であるか。 -/
  «市場における有価証券の売買の委託の媒介» : Bool
  /-- ハ: 金融商品取引法第二十八条第八項第三号又は第五号に掲げる行為の委託の媒介であるか。 -/
  «第二十八条第八項第三号又は第五号に掲げる行為の委託の媒介» : Bool
  /-- ニ: 金融商品取引法第二条第十一項第三号に掲げる行為であるか。 -/
  «第二条第十一項第三号に掲げる行為» : Bool
  deriving Repr, DecidableEq
attribute [provision "16_2/1/4/1", term "金融商品取引法第二条第十一項第一号に掲げる行為" en "act listed in Article 2(11)(i) of the Financial Instruments and Exchange Act"] «銀行法».«金融商品仲介業の行為».«第二条第十一項第一号に掲げる行為»
attribute [provision "16_2/1/4/2", term "金融商品取引法第二条第十七項に規定する取引所金融商品市場又は同条第八項第三号ロに規定する外国金融商品市場における有価証券の売買の委託の媒介" en "intermediation of brokerage for the purchase and sale of securities on a financial instruments exchange market prescribed in Article 2(17) of the Financial Instruments and Exchange Act or a foreign financial instruments market prescribed in Article 2(8)(iii)(b)"] «銀行法».«金融商品仲介業の行為».«市場における有価証券の売買の委託の媒介»
attribute [provision "16_2/1/4/3", term "金融商品取引法第二十八条第八項第三号又は第五号に掲げる行為の委託の媒介" en "intermediation of brokerage for acts listed in Article 28(8)(iii) or (v) of the Financial Instruments and Exchange Act"] «銀行法».«金融商品仲介業の行為».«第二十八条第八項第三号又は第五号に掲げる行為の委託の媒介»
attribute [provision "16_2/1/4/4", term "金融商品取引法第二条第十一項第三号に掲げる行為" en "act listed in Article 2(11)(iii) of the Financial Instruments and Exchange Act"] «銀行法».«金融商品仲介業の行為».«第二条第十一項第三号に掲げる行為»

/-- 第一項第四号の二イ〜ハ: 有価証券等仲介業務として行う一の行為が、イからハまでのどの行為に当たるか。 -/
@[provision "16_2/1/4_2", term "行為" context "次に掲げる行為のいずれかを行う業務" en "act"]
structure «有価証券等仲介業務の行為» where
  /-- イ: 金融サービスの提供及び利用環境の整備等に関する法律第十一条第四項第一号に掲げる行為であるか。 -/
  «第十一条第四項第一号に掲げる行為» : Bool
  /-- ロ: 同項第二号に掲げる行為であるか。 -/
  «第十一条第四項第二号に掲げる行為» : Bool
  /-- ハ: 同項第三号に掲げる行為であるか。 -/
  «第十一条第四項第三号に掲げる行為» : Bool
  /-- ロ: 当該行為を第四号の行為として見たときに、同号ロ又はハに掲げる行為に当たるか（その類型）。 -/
  «第四号の行為としての類型» : «金融商品仲介業の行為»
  deriving Repr, DecidableEq
attribute [provision "16_2/1/4_2/1", term "金融サービスの提供及び利用環境の整備等に関する法律第十一条第四項第一号に掲げる行為" en "act listed in Article 11(4)(i) of the Act on the Provision of Financial Services"] «銀行法».«有価証券等仲介業務の行為».«第十一条第四項第一号に掲げる行為»
attribute [provision "16_2/1/4_2/2", term "金融サービスの提供及び利用環境の整備等に関する法律第十一条第四項第二号に掲げる行為" en "act listed in Article 11(4)(ii) of the Act on the Provision of Financial Services"] «銀行法».«有価証券等仲介業務の行為».«第十一条第四項第二号に掲げる行為»
attribute [provision "16_2/1/4_2/3", term "金融サービスの提供及び利用環境の整備等に関する法律第十一条第四項第三号に掲げる行為" en "act listed in Article 11(4)(iii) of the Act on the Provision of Financial Services"] «銀行法».«有価証券等仲介業務の行為».«第十一条第四項第三号に掲げる行為»
attribute [provision "16_2/1/4_2/2", term "前号ロ又はハに掲げる行為" en "acts listed in (b) or (c) of the preceding item"] «銀行法».«有価証券等仲介業務の行為».«第四号の行為としての類型»

/-- 第二項: 第一項の用語（従属業務、金融関連業務、証券専門関連業務、保険専門関連業務、信託専門関連業務）の
意義は、第二項各号に定めるところによる。それぞれの定義が、この項の各号の定義である。 -/
@[provision "16_2/2", term "前項において、次の各号に掲げる用語の意義は、当該各号に定めるところによる"
    en "In the preceding paragraph, the meanings of the terms listed in the following items are as prescribed in those items",
    entity]
structure «第十六条の二第二項の用語の意義» where
  deriving Repr, DecidableEq
/-- 第三項・第五項・第十二項: 会社が銀行の子会社となつた事由の別。 -/
@[provision "16_2/3", term "事由" context "事由により当該銀行の子会社となる" en "ground"]
inductive «子会社となつた事由の別» where
  /-- 銀行又はその子会社の担保権の実行による株式等の取得。 -/
  | «担保権の実行による株式等の取得»
  /-- 銀行又はその子会社による第一項第十二号から第十四号までに掲げる会社の株式等の取得。 -/
  | «第十二号から第十四号までに掲げる会社の株式等の取得»
  /-- その他内閣府令で定める事由（各項が定める内閣府令の事由に当たるかは、その項の委任事項の事実で別に問う。銀行が子会社としようとして子会社とした場合もこの別とし、委任事項の事実が偽となる。）。 -/
  | «その他の事由»
  deriving Repr, DecidableEq
attribute [provision "16_2/3", term "銀行又はその子会社の担保権の実行による株式等の取得" en "acquisition of shares, etc. through the enforcement of a security interest by the bank or its subsidiary"] «銀行法».«子会社となつた事由の別».«担保権の実行による株式等の取得»
attribute [provision "16_2/3", term "銀行又はその子会社による同項第十二号から第十四号までに掲げる会社の株式等の取得" context "銀行又はその子会社による同項第十二号から第十四号までに掲げる会社の株式等の取得その他内閣府令で定める事由により" en "acquisition by the bank or its subsidiary of shares, etc. of a company listed in items (xii) to (xiv) of that paragraph"] «銀行法».«子会社となつた事由の別».«第十二号から第十四号までに掲げる会社の株式等の取得»
attribute [provision "16_2/3", term "その他内閣府令で定める事由" context "その他内閣府令で定める事由により" en "other grounds specified by Cabinet Office Order"] «銀行法».«子会社となつた事由の別».«その他の事由»

/-- 第十六条の二の判断に必要な事実。会社だけについての事実は会社の
事実、銀行とその会社の間の事実は二人の事実とする。銀行、会社、子会社、持株会社の判断は第二条の事実
（`«持株会社の事実»`）により、権限を行う行政機関は第五十九条の事実による。 -/
@[provision "16_2", situation]
structure «第十六条の二の事実» extends «持株会社の事実», «権限の委任の事実» where
  /-- 第二号: 長期信用銀行法第二条に規定する長期信用銀行であるか。 -/
  «長期信用銀行である» : Ref «民法».«人» → Bool
  /-- 第二号の二: 資金決済に関する法律第二条第三項に規定する資金移動業者であるか。 -/
  «資金移動業者である» : Ref «民法».«人» → Bool
  /-- 第二号の二: その業務が資金移動業であるか。 -/
  «資金移動業である» : Ref «業務» → Bool
  /-- 第二号の二: その業務が、当該銀行について、資金移動業のほかその他内閣府令で定める業務に当たるか（委任事項）。 -/
  «第二号の二の内閣府令で定める業務に該当する» : («銀行» : Ref «民法».«人») → Ref «業務» → Bool
  /-- 第三号: 金融商品取引法第二条第九項に規定する金融商品取引業者であるか。 -/
  «金融商品取引業者である» : Ref «民法».«人» → Bool
  /-- 第三号: その業務が有価証券関連業であるか。 -/
  «有価証券関連業である» : Ref «業務» → Bool
  /-- 第三号: その業務が、当該銀行について、金融商品取引法第三十五条第一項第一号から第八号までに掲げる
  行為を行う業務その他の内閣府令で定める業務に当たるか（委任事項）。 -/
  «第三号の内閣府令で定める業務に該当する» : («銀行» : Ref «民法».«人») → Ref «業務» → Bool
  /-- 第四号: 金融商品取引法第二条第十二項に規定する金融商品仲介業者であるか。 -/
  «金融商品仲介業者である» : Ref «民法».«人» → Bool
  /-- 第四号: 金融商品仲介業として営む行為（すべてを挙げる。）。 -/
  «金融商品仲介業として営む行為» : Ref «民法».«人» → List «金融商品仲介業の行為»
  /-- 第四号: その業務が金融商品仲介業であるか。 -/
  «金融商品仲介業である» : Ref «業務» → Bool
  /-- 第四号: その業務が、当該銀行について、金融商品仲介業に付随する業務その他の内閣府令で定める業務に
  当たるか（委任事項）。 -/
  «第四号の内閣府令で定める業務に該当する» : («銀行» : Ref «民法».«人») → Ref «業務» → Bool
  /-- 第四号の二: 金融サービスの提供及び利用環境の整備等に関する法律第十一条第六項に規定する
  金融サービス仲介業者であるか。 -/
  «金融サービス仲介業者である» : Ref «民法».«人» → Bool
  /-- 第四号の二: 有価証券等仲介業務として行う行為（すべてを挙げる。）。 -/
  «有価証券等仲介業務として行う行為» : Ref «民法».«人» → List «有価証券等仲介業務の行為»
  /-- 第四号の二: その業務が有価証券等仲介業務であるか。 -/
  «有価証券等仲介業務である» : Ref «業務» → Bool
  /-- 第四号の二: その業務が、当該銀行について、有価証券等仲介業務に付随する業務その他の内閣府令で定める
  業務に当たるか（委任事項）。 -/
  «第四号の二の内閣府令で定める業務に該当する» : («銀行» : Ref «民法».«人») → Ref «業務» → Bool
  /-- 第五号: 保険業法第二条第二項に規定する保険会社であるか。 -/
  «保険会社である» : Ref «民法».«人» → Bool
  /-- 第五号の二: 保険業法第二条第十八項に規定する少額短期保険業者であるか。 -/
  «少額短期保険業者である» : Ref «民法».«人» → Bool
  /-- 第六号: 信託業法第二条第二項に規定する信託会社であるか。 -/
  «信託会社である» : Ref «民法».«人» → Bool
  /-- 第六号: 信託業務（兼営法第一条第一項に規定する信託業務）を専ら営むか。 -/
  «信託業務を専ら営む» : Ref «民法».«人» → Bool
  /-- 第十一号ロ: 兼営法第一条第一項の認可を受けて信託業務を営むか（銀行である場合に限つて問う。）。 -/
  «兼営法第一条第一項の認可を受けて信託業務を営む» : Ref «民法».«人» → Bool
  /-- 第八号: 有価証券関連業（金融商品取引法第二十八条第八項）を営むか。 -/
  «有価証券関連業を営む» : Ref «民法».«人» → Bool
  /-- 第九号: 保険業（保険業法第二条第一項）を営むか。 -/
  «保険業を営む» : Ref «民法».«人» → Bool
  /-- 第十号: 信託業（信託業法第二条第一項）を営むか。 -/
  «信託業を営む» : Ref «民法».«人» → Bool
  /-- 第十一号・第四項: その会社の営む業務（法第二条の実体 `«業務»`。すべてを挙げる。）。 -/
  «営む業務» : Ref «民法».«人» → List (Ref «業務»)
  /-- 第二項第一号: その業務が、銀行又は第一項第二号から第十号までに掲げる会社の営む業務に従属する業務として
  内閣府令で定めるものに当たるか（委任事項）。 -/
  «従属する業務として内閣府令で定めるもの» : Ref «業務» → Bool
  /-- 第二項第二号: その業務が、銀行業、有価証券関連業、保険業又は信託業に付随し、又は関連する業務として内閣府令で
  定めるものに当たるか（委任事項）。 -/
  «付随し又は関連する業務として内閣府令で定めるもの» : Ref «業務» → Bool
  /-- 第二項第三号: その業務が、専ら有価証券関連業に付随し、又は関連する業務として内閣府令で定めるものに当たるか
  （委任事項）。 -/
  «専ら有価証券関連業に付随し又は関連する業務として内閣府令で定めるもの» : Ref «業務» → Bool
  /-- 第二項第四号: その業務が、専ら保険業に付随し、又は関連する業務として内閣府令で定めるものに当たるか（委任事項）。 -/
  «専ら保険業に付随し又は関連する業務として内閣府令で定めるもの» : Ref «業務» → Bool
  /-- 第二項第五号: その業務が、専ら信託業に付随し、又は関連する業務として内閣府令で定めるものに当たるか（委任事項）。 -/
  «専ら信託業に付随し又は関連する業務として内閣府令で定めるもの» : Ref «業務» → Bool
  /-- 第四項: その業務が、銀行業に付随し、又は関連する業務として内閣府令で定めるものに当たるか（委任事項）。 -/
  «銀行業に付随し又は関連する業務として内閣府令で定めるものに該当する» : Ref «業務» → Bool
  /-- 第十一号括弧書: その会社が、その業務を、その者の営む業務のために営んでいる相手（すべてを挙げる。）。 -/
  «その営む業務のためにその業務を営んでいる者» : («会社» : Ref «民法».«人») → List (Ref «民法».«人»)
  /-- 第十一号括弧書: その者が、当該銀行及びその子会社に類する者として内閣府令で定めるものに当たるか（委任事項。
  当該銀行について問う。）。 -/
  «これらに類する者として内閣府令で定めるものに該当する» :
    («銀行» : Ref «民法».«人») → («者» : Ref «民法».«人») → Bool
  /-- 第十二号: 前号に掲げる会社で内閣府令で定めるもの（特定子会社）に該当するか（委任事項）。 -/
  «特定子会社として内閣府令で定めるものに該当する» : Ref «民法».«人» → Bool
  /-- 第十二号: 新たな事業分野を開拓する会社として内閣府令で定める会社に該当するか（委任事項）。 -/
  «新たな事業分野を開拓する会社として内閣府令で定める会社に該当する» :
    («銀行» «会社» : Ref «民法».«人») → («判断の日» : Date) → Bool
  /-- 第十三号: 経営の向上に相当程度寄与すると認められる新たな事業活動を行う会社として内閣府令で
  定める会社に該当するか（委任事項）。 -/
  «経営の向上に寄与する新たな事業活動を行う会社として内閣府令で定める会社に該当する» :
    («銀行» «会社» : Ref «民法».«人») → («判断の日» : Date) → Bool
  /-- 第十三号括弧書: その事業に係る計画又は当該計画に基づく措置について内閣府令で定める要件に
  該当するか（委任事項）。 -/
  «事業に係る計画又は措置が内閣府令で定める要件に該当する» :
    («銀行» «会社» : Ref «民法».«人») → («判断の日» : Date) → Bool
  /-- 第十四号: 地域の活性化に資すると認められる事業活動を行う会社として内閣府令で定める会社に
  該当するか（委任事項）。 -/
  «地域の活性化に資する事業活動を行う会社として内閣府令で定める会社に該当する» :
    («銀行» «会社» : Ref «民法».«人») → («判断の日» : Date) → Bool
  /-- 第十五号: その会社が、情報通信技術その他の技術を活用した当該銀行の営む銀行業の高度化若しくは当該銀行の
  利用者の利便の向上に資する業務若しくは地域の活性化、産業の生産性の向上その他の持続可能な社会の
  構築に資する業務又はこれらに資すると見込まれる業務を営むか（判断を要する事項）。 -/
  «銀行業の高度化等に資する業務を営む» : («銀行» : Ref «民法».«人») → («会社» : Ref «民法».«人») → Bool
  /-- 第十六号: 持株会社で内閣府令で定めるものに該当するか（委任事項）。 -/
  «第十六号の内閣府令で定める持株会社に該当する» : («銀行» «会社» : Ref «民法».«人») → Bool
  /-- 第十六号: 持株会社になることを予定している会社であるか。 -/
  «持株会社になることを予定している» : Ref «民法».«人» → Bool
  /-- 第六項・第十七号: 外国の会社であつて、持株会社と同種のもの又は持株会社に類似するものであるか。 -/
  «持株会社と同種のもの又は持株会社に類似するもの» : Ref «民法».«人» → Bool
  /-- 第十七号: 持株会社と同種のもの又は持株会社に類似するものになることを予定している会社であるか。 -/
  «持株会社と同種又は類似のものになることを予定している» : Ref «民法».«人» → Bool
  /-- 第四項・第五項: 第一項第十五号に掲げる会社のうち内閣府令で定める会社に該当するか（委任事項）。 -/
  «第四項の内閣府令で定める会社に該当する» : («銀行» «会社» : Ref «民法».«人») → Bool
  /-- 第十三項: その業務により当該銀行又は第一項第十五号に掲げる会社の業務に係る顧客の利益が不当に
  害される著しいおそれがあると認められないことその他の要件を満たす会社として内閣府令で定める会社に
  該当するか（委任事項）。 -/
  «第十三項の内閣府令で定める会社に該当する» : («銀行» «会社» : Ref «民法».«人») → Bool
  /-- 第六項: 金融関連業務のうち内閣府令で定めるものを主として営むか（委任事項）。 -/
  «内閣府令で定める金融関連業務を主として営む» : Ref «民法».«人» → Bool
  /-- 第三項・第五項・第六項・第十二項: その会社が当該銀行の子会社となつた日。子会社となつていなければ none。 -/
  «子会社となつた日» : («銀行» : Ref «民法».«人») → («会社» : Ref «民法».«人») → Option Date
  /-- 第三項・第五項・第十二項: その会社が当該銀行の子会社となつた事由。 -/
  «子会社となつた事由» : («銀行» : Ref «民法».«人») → («会社» : Ref «民法».«人») → «子会社となつた事由の別»
  /-- 第三項・第十二項: その他の事由が、第一項の規定を適用しない事由として内閣府令で定めるものに
  該当するか（委任事項）。 -/
  «第一項を適用しない内閣府令で定める事由に該当する» :
    («銀行» : Ref «民法».«人») → («会社» : Ref «民法».«人») → Bool
  /-- 第三項・第十二項ただし書: その他の事由が、措置を講ずる義務から除かれる事由として内閣府令で
  定めるものに該当するか（委任事項）。 -/
  «ただし書から除かれる内閣府令で定める事由に該当する» :
    («銀行» : Ref «民法».«人») → («会社» : Ref «民法».«人») → Bool
  /-- 第五項: 子会社となつた事由が、第四項の規定を適用しない事由として内閣府令で定めるもの（担保権の
  実行による株式等の取得その他）に該当するか（委任事項）。 -/
  «第五項の内閣府令で定める事由に該当する» : («銀行» : Ref «民法».«人») → («会社» : Ref «民法».«人») → Bool
  /-- 第四項・第七項: 当該銀行がその会社を子会社としようとする日。予定がなければ none。 -/
  «子会社としようとする日» : («銀行» : Ref «民法».«人») → («会社» : Ref «民法».«人») → Option Date
  /-- 第四項括弧書: 当該銀行又はその子会社が、その会社について合算してその基準議決権数を超える議決権を取得し、
  又は保有しようとする日。予定がなければ none。 -/
  «基準議決権数を超える議決権を取得し又は保有しようとする日» :
    («銀行» : Ref «民法».«人») → («会社» : Ref «民法».«人») → Option Date
  /-- 第十三項: 当該銀行が現に子会社としているその会社を他の号に掲げる会社（又は第十五号の内閣府令で定める
  会社以外の会社）に該当する子会社としようとする日。予定がなければ none。 -/
  «変更しようとする日» : («銀行» : Ref «民法».«人») → («会社» : Ref «民法».«人») → Option Date
  /-- 第四項・第七項・第十三項: その会社の子会社化（号の変更を含む。）について当該銀行が内閣総理大臣の認可を
  受けた日。受けていなければ none。 -/
  «第四項の認可を受けた日» : («銀行» : Ref «民法».«人») → («会社» : Ref «民法».«人») → Option Date
  /-- 第四項: その会社について、第三十条第一項から第三項までの規定により合併、会社分割又は事業の譲受けの
  認可を受けるか。 -/
  «第三十条第一項から第三項までの認可を受ける» : («銀行» : Ref «民法».«人») → («会社» : Ref «民法».«人») → Bool
  /-- 第四項: その会社について、金融機関の合併及び転換に関する法律第五条第一項の規定により合併の認可を
  受けるか。 -/
  «合併転換法第五条第一項の認可を受ける» : («銀行» : Ref «民法».«人») → («会社» : Ref «民法».«人») → Bool
  /-- 第五項ただし書: その会社を引き続き子会社とすることについて内閣総理大臣の認可を受けたか。 -/
  «第五項ただし書の認可を受けた» : («銀行» : Ref «民法».«人») → («会社» : Ref «民法».«人») → Bool
  /-- 第十二項ただし書: その会社を引き続き子会社とすることについて内閣総理大臣の認可を受けたか。 -/
  «第十二項ただし書の認可を受けた» : («銀行» : Ref «民法».«人») → («会社» : Ref «民法».«人») → Bool
  /-- 第三項・第五項・第十二項: その会社が当該銀行の子会社でなくなつた日。なくなつていなければ none。 -/
  «子会社でなくなつた日» : («銀行» : Ref «民法».«人») → («会社» : Ref «民法».«人») → Option Date
  /-- 第五項・第十六項: その会社が、当該銀行又はその子会社が合算してその基準議決権数を超える議決権を保有する
  会社でなくなつた日。なくなつていなければ none。 -/
  «基準議決権数を超える議決権を保有する会社でなくなつた日» :
    («銀行» : Ref «民法».«人») → («会社» : Ref «民法».«人») → Option Date
  /-- 第八項: その会社について内閣総理大臣の承認を受けたか。 -/
  «第八項の承認を受けた» : («銀行» : Ref «民法».«人») → («会社» : Ref «民法».«人») → Bool
  /-- 第九項第一号: 当該銀行が現に子会社としている子会社対象外国会社又は外国特定金融関連業務会社の
  競争力の確保その他の事情に照らして、その会社を引き続き子会社とすることが必要であると認められるか
  （判断を要する事項）。 -/
  «引き続き子会社とすることが必要であると認められる» :
    («銀行» : Ref «民法».«人») → («会社» : Ref «民法».«人») → Bool
  /-- 第九項第二号: 同様の事情に照らして、その外国特定金融関連業務会社が引き続き金融関連業務以外の業務を
  営むことが必要であると認められるか（判断を要する事項）。 -/
  «引き続き金融関連業務以外の業務を営むことが必要であると認められる» :
    («銀行» : Ref «民法».«人») → («会社» : Ref «民法».«人») → Bool
  /-- 第八項: その会社が、当該承認（内閣総理大臣の承認）に係る子会社対象会社以外の外国の会社である（承認の
  対象とされている）か。 -/
  «第八項の承認に係る» : («銀行» : Ref «民法».«人») → («会社» : Ref «民法».«人») → Bool
  /-- 第十項: その会社について期間の延長を申請したか。 -/
  «第十項の延長を申請した» : («銀行» : Ref «民法».«人») → («会社» : Ref «民法».«人») → Bool
  /-- 第十項第一号: 金融市場又は資本市場の状況その他の事情に照らして、期間の末日までにその会社が子会社で
  なくなるよう所要の措置を講ずることができないことについてやむを得ない事情があると認められるか（判断を要する
  事項）。 -/
  «措置を講ずることができないやむを得ない事情がある» :
    («銀行» : Ref «民法».«人») → («会社» : Ref «民法».«人») → Bool
  /-- 第十項第二号: 当該銀行が子会社とした子会社対象外国会社又は外国特定金融関連業務会社の事業の遂行のため、
  その会社を引き続き子会社とすることについてやむを得ない事情があると認められるか（判断を要する事項）。 -/
  «事業の遂行のため引き続き子会社とするやむを得ない事情がある» :
    («銀行» : Ref «民法».«人») → («会社» : Ref «民法».«人») → Bool
  /-- 第十項: その会社について第十項の規定により期間が延長された回数（一回につき一年）。 -/
  «第十項により延長された回数» : («銀行» : Ref «民法».«人») → («会社» : Ref «民法».«人») → Nat
  /-- 第十一項: その会社について内閣総理大臣の認可を受けたか。 -/
  «第十一項の認可を受けた» : («銀行» : Ref «民法».«人») → («会社» : Ref «民法».«人») → Bool
  /-- 第十四項第一号: 当該銀行が現に子会社としている第一項第十一号に掲げる会社であるその会社を外国特定金融関連業務
  会社としようとする（とした）か。 -/
  «第十一号に掲げる会社を外国特定金融関連業務会社としようとする» :
    («銀行» : Ref «民法».«人») → («会社» : Ref «民法».«人») → Bool
  /-- 第十四項第二号: 当該銀行が現に子会社としている外国の会社（子会社対象会社に限る。）であるその会社を子会社
  対象会社以外の外国の会社としようとする（とした）か。 -/
  «子会社対象会社を子会社対象会社以外の外国の会社としようとする» :
    («銀行» : Ref «民法».«人») → («会社» : Ref «民法».«人») → Bool
  /-- 第十四項: その会社が、当該承認（内閣総理大臣の承認）に係る子会社対象会社以外の外国の会社である（承認の
  対象とされている）か。 -/
  «第十四項の承認に係る» : («銀行» : Ref «民法».«人») → («会社» : Ref «民法».«人») → Bool
  /-- 第十四項: その会社について内閣総理大臣の承認を受けたか。 -/
  «第十四項の承認を受けた» : («銀行» : Ref «民法».«人») → («会社» : Ref «民法».«人») → Bool
  /-- 第十六項: その会社について、第一項第十五号に掲げる会社となつたことその他内閣府令で定める事実を当該銀行が
  知つた日。知らなければ none。 -/
  «第十六項の事実を知つた日» : («銀行» : Ref «民法».«人») → («会社» : Ref «民法».«人») → Option Date
  /-- 第十六項: 当該事実が、第十五号に掲げる会社となつたことのほか内閣府令で定める事実に当たるか（委任事項）。 -/
  «第十六項の内閣府令で定める事実に該当する» : («銀行» : Ref «民法».«人») → («会社» : Ref «民法».«人») → Bool
  /-- 第十六項: その会社について、引き続きその基準議決権数を超える議決権を保有することについて内閣総理大臣の
  認可を受けたか。 -/
  «第十六項の認可を受けた» : («銀行» : Ref «民法».«人») → («会社» : Ref «民法».«人») → Bool
attribute [provision "16_2/1/2", term "長期信用銀行" en "is a long-term credit bank"] «銀行法».«第十六条の二の事実».«長期信用銀行である»
attribute [provision "16_2/1/2_2", term "資金決済に関する法律（平成二十一年法律第五十九号）第二条第三項（定義）に規定する資金移動業者" en "is a funds transfer service provider prescribed in Article 2(3) of the Payment Services Act"] «銀行法».«第十六条の二の事実».«資金移動業者である»
attribute [provision "16_2/1/3", term "金融商品取引業者" en "is a financial instruments business operator"] «銀行法».«第十六条の二の事実».«金融商品取引業者である»
attribute [provision "16_2/1/4", term "金融商品取引法第二条第十二項（定義）に規定する金融商品仲介業者" en "is a financial instruments intermediary service provider prescribed in Article 2(12) of the Financial Instruments and Exchange Act"] «銀行法».«第十六条の二の事実».«金融商品仲介業者である»
attribute [provision "16_2/1/4", term "次に掲げる行為のいずれかを営む業務に係るものに限る" en "acts it conducts in its financial instruments intermediary service (limited to business of conducting any of the following acts)"] «銀行法».«第十六条の二の事実».«金融商品仲介業として営む行為»
attribute [provision "16_2/1/4_2", term "金融サービスの提供及び利用環境の整備等に関する法律（平成十二年法律第百一号）第十一条第六項（定義）に規定する金融サービス仲介業者" en "is a financial service intermediary prescribed in Article 11(6) of the Act on the Provision of Financial Services"] «銀行法».«第十六条の二の事実».«金融サービス仲介業者である»
attribute [provision "16_2/1/4_2", term "次に掲げる行為のいずれかを行う業務に係るものに限る" en "acts it conducts in its securities, etc. intermediary business (limited to business of conducting any of the following acts)"] «銀行法».«第十六条の二の事実».«有価証券等仲介業務として行う行為»
attribute [provision "16_2/1/2_2", term "資金移動業（同条第二項に規定する資金移動業をいう。）" en "the business is funds transfer service (as prescribed in Article 2(2) of that Act)"] «銀行法».«第十六条の二の事実».«資金移動業である»
attribute [provision "16_2/1/2_2", term "その他内閣府令で定める業務" en "the business falls under other business specified by Cabinet Office Order (for the bank)" status "delegated"] «銀行法».«第十六条の二の事実».«第二号の二の内閣府令で定める業務に該当する»
attribute [provision "16_2/1/3", term "有価証券関連業（金融商品取引法第二十八条第八項（通則）に規定する有価証券関連業をいう。以下同じ。）" en "the business is securities-related business (as prescribed in Article 28(8) of the Financial Instruments and Exchange Act)"] «銀行法».«第十六条の二の事実».«有価証券関連業である»
attribute [provision "16_2/1/3", term "同法第三十五条第一項第一号から第八号まで（第一種金融商品取引業又は投資運用業を行う者の業務の範囲）に掲げる行為を行う業務その他の内閣府令で定める業務" en "the business falls under business of performing the acts listed in Article 35(1)(i) to (viii) of that Act or other business specified by Cabinet Office Order (for the bank)" status "delegated"] «銀行法».«第十六条の二の事実».«第三号の内閣府令で定める業務に該当する»
attribute [provision "16_2/1/4", term "金融商品仲介業（同条第十一項に規定する金融商品仲介業をいい、次に掲げる行為のいずれかを営む業務に係るものに限る。以下この号において同じ。）" en "the business is financial instruments intermediary service (as prescribed in Article 2(11) of that Act, limited to business of conducting any of the following acts)"] «銀行法».«第十六条の二の事実».«金融商品仲介業である»
attribute [provision "16_2/1/4", term "金融商品仲介業に付随する業務その他の内閣府令で定める業務" en "the business falls under business incidental to financial instruments intermediary service or other business specified by Cabinet Office Order (for the bank)" status "delegated"] «銀行法».«第十六条の二の事実».«第四号の内閣府令で定める業務に該当する»
attribute [provision "16_2/1/4_2", term "有価証券等仲介業務（同条第四項に規定する有価証券等仲介業務をいい、次に掲げる行為のいずれかを行う業務に係るものに限る。以下この号において同じ。）" en "the business is securities, etc. intermediary business (as prescribed in Article 11(4) of that Act, limited to business of conducting any of the following acts)"] «銀行法».«第十六条の二の事実».«有価証券等仲介業務である»
attribute [provision "16_2/1/4_2", term "有価証券等仲介業務に付随する業務その他の内閣府令で定める業務" en "the business falls under business incidental to securities, etc. intermediary business or other business specified by Cabinet Office Order (for the bank)" status "delegated"] «銀行法».«第十六条の二の事実».«第四号の二の内閣府令で定める業務に該当する»
attribute [provision "16_2/2/1", term "銀行又は前項第二号から第十号までに掲げる会社の営む業務に従属する業務として内閣府令で定めるもの" en "the business is specified by Cabinet Office Order as subordinate to the business of a bank or of a company listed in items (ii) to (x) of the preceding paragraph" status "delegated"] «銀行法».«第十六条の二の事実».«従属する業務として内閣府令で定めるもの»
attribute [provision "16_2/2/2", term "銀行業、有価証券関連業、保険業又は信託業に付随し、又は関連する業務として内閣府令で定めるもの" en "the business is specified by Cabinet Office Order as incidental or related to banking, securities-related business, insurance business or trust business" status "delegated"] «銀行法».«第十六条の二の事実».«付随し又は関連する業務として内閣府令で定めるもの»
attribute [provision "16_2/2/3", term "専ら有価証券関連業に付随し、又は関連する業務として内閣府令で定めるもの" en "the business is specified by Cabinet Office Order as incidental or related exclusively to securities-related business" status "delegated"] «銀行法».«第十六条の二の事実».«専ら有価証券関連業に付随し又は関連する業務として内閣府令で定めるもの»
attribute [provision "16_2/2/4", term "専ら保険業に付随し、又は関連する業務として内閣府令で定めるもの" en "the business is specified by Cabinet Office Order as incidental or related exclusively to insurance business" status "delegated"] «銀行法».«第十六条の二の事実».«専ら保険業に付随し又は関連する業務として内閣府令で定めるもの»
attribute [provision "16_2/2/5", term "専ら信託業に付随し、又は関連する業務として内閣府令で定めるもの" en "the business is specified by Cabinet Office Order as incidental or related exclusively to trust business" status "delegated"] «銀行法».«第十六条の二の事実».«専ら信託業に付随し又は関連する業務として内閣府令で定めるもの»
attribute [provision "16_2/4", term "銀行業に付随し、若しくは関連する業務として内閣府令で定めるもの" en "the business is specified by Cabinet Office Order as incidental or related to banking" status "delegated"] «銀行法».«第十六条の二の事実».«銀行業に付随し又は関連する業務として内閣府令で定めるものに該当する»
attribute [provision "16_2/1/5", term "保険会社" en "is an insurance company"] «銀行法».«第十六条の二の事実».«保険会社である»
attribute [provision "16_2/1/5_2", term "保険業法第二条第十八項（定義）に規定する少額短期保険業者（第十一号ロ並びに第五十二条の二十三第一項第四号の二及び第十号ロにおいて「少額短期保険業者」という" en "is a small-amount and short-term insurance provider prescribed in Article 2(18) of the Insurance Business Act (referred to as a \"small-amount and short-term insurance provider\")"] «銀行法».«第十六条の二の事実».«少額短期保険業者である»
attribute [provision "16_2/1/6", term "信託業法（平成十六年法律第百五十四号）第二条第二項（定義）に規定する信託会社" en "is a trust company prescribed in Article 2(2) of the Trust Business Act"] «銀行法».«第十六条の二の事実».«信託会社である»
attribute [provision "16_2/1/6", term "信託業務（金融機関の信託業務の兼営等に関する法律（昭和十八年法律第四十三号。第十一号ロにおいて「兼営法」という。）第一条第一項（兼営の認可）に規定する信託業務をいう。以下同じ。）を専ら営む" en "exclusively conducts trust business (trust business prescribed in Article 1(1) of the Concurrent Operation Act)"] «銀行法».«第十六条の二の事実».«信託業務を専ら営む»
attribute [provision "16_2/1/11/2", term "兼営法第一条第一項の認可を受けて信託業務を営む" en "conducts trust business with the authorization under Article 1(1) of the Concurrent Operation Act"] «銀行法».«第十六条の二の事実».«兼営法第一条第一項の認可を受けて信託業務を営む»
attribute [provision "16_2/1/8", term "有価証券関連業を営む" en "conducts securities-related business"] «銀行法».«第十六条の二の事実».«有価証券関連業を営む»
attribute [provision "16_2/1/9", term "保険業（保険業法第二条第一項に規定する保険業をいう。以下同じ。）を営む" en "conducts insurance business (as prescribed in Article 2(1) of the Insurance Business Act)"] «銀行法».«第十六条の二の事実».«保険業を営む»
attribute [provision "16_2/1/10", term "信託業（信託業法第二条第一項に規定する信託業をいう。以下同じ。）を営む" en "conducts trust business (as prescribed in Article 2(1) of the Trust Business Act)"] «銀行法».«第十六条の二の事実».«信託業を営む»
attribute [provision "16_2/1/11", term "業務を営む" context "イに掲げる業務を営む会社" en "businesses it conducts"] «銀行法».«第十六条の二の事実».«営む業務»
attribute [provision "16_2/1/11", term "営む業務のためにその業務を営んでいる" en "the persons for whose business the company conducts its business"] «銀行法».«第十六条の二の事実».«その営む業務のためにその業務を営んでいる者»
attribute [provision "16_2/1/11", term "これらに類する者として内閣府令で定めるもの" en "the person is one specified by Cabinet Office Order as similar to the bank and its subsidiaries" status "delegated"] «銀行法».«第十六条の二の事実».«これらに類する者として内閣府令で定めるものに該当する»
attribute [provision "16_2/1/12", term "前号に掲げる会社で内閣府令で定めるもの" en "falls under the companies listed in the preceding item specified by Cabinet Office Order" status "delegated"] «銀行法».«第十六条の二の事実».«特定子会社として内閣府令で定めるものに該当する»
attribute [provision "16_2/1/12", term "新たな事業分野を開拓する会社として内閣府令で定める会社" en "is a company specified by Cabinet Office Order as developing new business fields" status "delegated"] «銀行法».«第十六条の二の事実».«新たな事業分野を開拓する会社として内閣府令で定める会社に該当する»
attribute [provision "16_2/1/13", term "経営の向上に相当程度寄与すると認められる新たな事業活動を行う会社として内閣府令で定める会社" en "is a company specified by Cabinet Office Order as conducting new business activities found to contribute considerably to management improvement" status "delegated"] «銀行法».«第十六条の二の事実».«経営の向上に寄与する新たな事業活動を行う会社として内閣府令で定める会社に該当する»
attribute [provision "16_2/1/13", term "その事業に係る計画又は当該計画に基づく措置について内閣府令で定める要件に該当し" en "its business plan or the measures under the plan meet the requirements specified by Cabinet Office Order" status "delegated"] «銀行法».«第十六条の二の事実».«事業に係る計画又は措置が内閣府令で定める要件に該当する»
attribute [provision "16_2/1/14", term "地域の活性化に資すると認められる事業活動を行う会社として内閣府令で定める会社" en "is a company specified by Cabinet Office Order as conducting business activities found to contribute to regional revitalization" status "delegated"] «銀行法».«第十六条の二の事実».«地域の活性化に資する事業活動を行う会社として内閣府令で定める会社に該当する»
attribute [provision "16_2/1/15", term "情報通信技術その他の技術を活用した当該銀行の営む銀行業の高度化若しくは当該銀行の利用者の利便の向上に資する業務若しくは地域の活性化、産業の生産性の向上その他の持続可能な社会の構築に資する業務又はこれらに資すると見込まれる業務を営む" en "conducts business contributing to the advancement of the bank's banking or the convenience of its users using information and communications technology or other technology, business contributing to regional revitalization, improvement of industrial productivity or other building of a sustainable society, or business expected to so contribute" status "open"] «銀行法».«第十六条の二の事実».«銀行業の高度化等に資する業務を営む»
attribute [provision "16_2/1/16", term "持株会社で内閣府令で定めるもの" en "falls under the holding companies specified by Cabinet Office Order" status "delegated"] «銀行法».«第十六条の二の事実».«第十六号の内閣府令で定める持株会社に該当する»
attribute [provision "16_2/1/16", term "当該持株会社になることを予定している" en "is planning to become such a holding company"] «銀行法».«第十六条の二の事実».«持株会社になることを予定している»
attribute [provision "16_2/1/17", term "持株会社と同種のもの又は持株会社に類似するもの" en "is of the same kind as or similar to a holding company"] «銀行法».«第十六条の二の事実».«持株会社と同種のもの又は持株会社に類似するもの»
attribute [provision "16_2/1/17", term "当該会社になることを予定している" en "is planning to become such a company"] «銀行法».«第十六条の二の事実».«持株会社と同種又は類似のものになることを予定している»
attribute [provision "16_2/4", term "内閣府令で定める会社" en "falls under the companies specified by Cabinet Office Order (among item (xv) companies)" status "delegated"] «銀行法».«第十六条の二の事実».«第四項の内閣府令で定める会社に該当する»
attribute [provision "16_2/13", term "その業務により当該銀行又は当該同号に掲げる会社の業務に係る顧客の利益が不当に害される著しいおそれがあると認められないことその他の要件を満たす会社として内閣府令で定める会社" en "falls under the companies specified by Cabinet Office Order as meeting requirements including that there is no significant risk of its business unjustly harming the interests of customers" status "delegated"] «銀行法».«第十六条の二の事実».«第十三項の内閣府令で定める会社に該当する»
attribute [provision "16_2/6/1", term "金融関連業務（第二項第二号に規定する金融関連業務をいう。第九項及び第五十二条の二十三において同じ。）のうち内閣府令で定めるものを主として営む" en "mainly conducts finance-related business specified by Cabinet Office Order" status "delegated"] «銀行法».«第十六条の二の事実».«内閣府令で定める金融関連業務を主として営む»
attribute [provision "16_2/6", term "子会社となつた日" en "date on which it became a subsidiary"] «銀行法».«第十六条の二の事実».«子会社となつた日»
attribute [provision "16_2/3", term "銀行又はその子会社の担保権の実行による株式等の取得、銀行又はその子会社による同項第十二号から第十四号までに掲げる会社の株式等の取得その他内閣府令で定める事由により当該銀行の子会社となる" en "becomes a subsidiary of the bank on the ground of acquisition of shares, etc. through enforcement of a security interest, acquisition of shares, etc. of an item (xii) to (xiv) company, or other grounds"] «銀行法».«第十六条の二の事実».«子会社となつた事由»
attribute [provision "16_2/3", term "内閣府令で定める事由" context "その他内閣府令で定める事由により" en "grounds specified by Cabinet Office Order (main clause)" status "delegated"] «銀行法».«第十六条の二の事実».«第一項を適用しない内閣府令で定める事由に該当する»
attribute [provision "16_2/3", term "内閣府令で定める事由" context "その他内閣府令で定める事由を除く" en "grounds specified by Cabinet Office Order (proviso)" status "delegated"] «銀行法».«第十六条の二の事実».«ただし書から除かれる内閣府令で定める事由に該当する»
attribute [provision "16_2/5", term "内閣府令で定める事由" en "grounds specified by Cabinet Office Order" status "delegated"] «銀行法».«第十六条の二の事実».«第五項の内閣府令で定める事由に該当する»
attribute [provision "16_2/4", term "子会社としようとする" en "date on which the bank intends to make it a subsidiary"] «銀行法».«第十六条の二の事実».«子会社としようとする日»
attribute [provision "16_2/4", term "合算してその基準議決権数を超える議決権を取得し、又は保有しようとする" en "date on which the bank or its subsidiaries intend to acquire or hold, in aggregate, voting rights exceeding the base number of voting rights"] «銀行法».«第十六条の二の事実».«基準議決権数を超える議決権を取得し又は保有しようとする日»
attribute [provision "16_2/13", term "子会社としようとする" context "子会社としようとするとき及び" en "date on which the bank intends to make the change"] «銀行法».«第十六条の二の事実».«変更しようとする日»
attribute [provision "16_2/4", term "内閣総理大臣の認可を受け" en "date of receiving the authorization of the Prime Minister"] «銀行法».«第十六条の二の事実».«第四項の認可を受けた日»
attribute [provision "16_2/4", term "第三十条第一項から第三項まで" en "receives authorization for a merger, company split or business acquisition under Article 30(1) to (3)"] «銀行法».«第十六条の二の事実».«第三十条第一項から第三項までの認可を受ける»
attribute [provision "16_2/4", term "金融機関の合併及び転換に関する法律（昭和四十三年法律第八十六号）第五条第一項（認可）" en "receives authorization for a merger under Article 5(1) of the Act on Mergers and Conversions of Financial Institutions"] «銀行法».«第十六条の二の事実».«合併転換法第五条第一項の認可を受ける»
attribute [provision "16_2/5", term "引き続き子会社とすることについて内閣総理大臣の認可を受け" en "has received the authorization of the Prime Minister to keep it as a subsidiary"] «銀行法».«第十六条の二の事実».«第五項ただし書の認可を受けた»
attribute [provision "16_2/12", term "引き続き子会社とすることについて内閣総理大臣の認可を受け" en "has received the authorization of the Prime Minister to keep it as a subsidiary"] «銀行法».«第十六条の二の事実».«第十二項ただし書の認可を受けた»
attribute [provision "16_2/3", term "子会社でなくなる" en "date on which it ceased to be a subsidiary"] «銀行法».«第十六条の二の事実».«子会社でなくなつた日»
attribute [provision "16_2/16", term "当該銀行又はその子会社が合算してその基準議決権数を超える議決権を保有する会社でなくなる" en "date on which it ceased to be a company in which the bank or its subsidiaries hold, in aggregate, voting rights exceeding the base number of voting rights"] «銀行法».«第十六条の二の事実».«基準議決権数を超える議決権を保有する会社でなくなつた日»
attribute [provision "16_2/8", term "内閣総理大臣の承認を受け" en "has received the approval of the Prime Minister"] «銀行法».«第十六条の二の事実».«第八項の承認を受けた»
attribute [provision "16_2/9/1", term "引き続き子会社とすることが必要であると認められる" en "is found necessary to keep as a subsidiary" status "open"] «銀行法».«第十六条の二の事実».«引き続き子会社とすることが必要であると認められる»
attribute [provision "16_2/9/2", term "引き続き金融関連業務以外の業務を営むことが必要であると認められる" en "is found necessary to continue conducting business other than finance-related business" status "open"] «銀行法».«第十六条の二の事実».«引き続き金融関連業務以外の業務を営むことが必要であると認められる»
attribute [provision "16_2/8", term "当該承認に係る子会社対象会社以外の外国の会社" en "the foreign company other than an eligible subsidiary company to which the approval relates"] «銀行法».«第十六条の二の事実».«第八項の承認に係る»
attribute [provision "16_2/10", term "当該銀行の申請" en "has applied (application by the bank)"] «銀行法».«第十六条の二の事実».«第十項の延長を申請した»
attribute [provision "16_2/10/1", term "やむを得ない事情があると認められる" en "unavoidable circumstances are found" status "open"] «銀行法».«第十六条の二の事実».«措置を講ずることができないやむを得ない事情がある»
attribute [provision "16_2/10/2", term "引き続き子会社とすることについてやむを得ない事情があると認められる" en "unavoidable circumstances for keeping it as a subsidiary are found" status "open"] «銀行法».«第十六条の二の事実».«事業の遂行のため引き続き子会社とするやむを得ない事情がある»
attribute [provision "16_2/10", term "この項の規定により延長された期間" context "第六項の期間又はこの項の規定により延長された期間を延長する" en "number of times the period has been extended under this paragraph"] «銀行法».«第十六条の二の事実».«第十項により延長された回数»
attribute [provision "16_2/11", term "内閣総理大臣の認可を受け" en "has received the authorization of the Prime Minister"] «銀行法».«第十六条の二の事実».«第十一項の認可を受けた»
attribute [provision "16_2/14/1", term "現に子会社としている第一項第十一号に掲げる会社を外国特定金融関連業務会社としようとする" en "intends to turn an item (xi) company it currently holds as a subsidiary into a foreign specified finance-related company"] «銀行法».«第十六条の二の事実».«第十一号に掲げる会社を外国特定金融関連業務会社としようとする»
attribute [provision "16_2/14/2", term "現に子会社としている外国の会社（子会社対象会社に限る。）を子会社対象会社以外の外国の会社としようとする" en "intends to turn a foreign company it currently holds as a subsidiary (limited to an eligible subsidiary company) into a foreign company other than an eligible subsidiary company"] «銀行法».«第十六条の二の事実».«子会社対象会社を子会社対象会社以外の外国の会社としようとする»
attribute [provision "16_2/14", term "当該承認に係る子会社対象会社以外の外国の会社" en "the foreign company other than an eligible subsidiary company to which the approval relates"] «銀行法».«第十六条の二の事実».«第十四項の承認に係る»
attribute [provision "16_2/14", term "内閣総理大臣の承認を受け" en "has received the approval of the Prime Minister"] «銀行法».«第十六条の二の事実».«第十四項の承認を受けた»
attribute [provision "16_2/16", term "これを知つた日" en "date on which the bank learned of the fact"] «銀行法».«第十六条の二の事実».«第十六項の事実を知つた日»
attribute [provision "16_2/16", term "内閣府令で定める事実" en "falls under the facts specified by Cabinet Office Order" status "delegated"] «銀行法».«第十六条の二の事実».«第十六項の内閣府令で定める事実に該当する»
attribute [provision "16_2/16", term "引き続きその基準議決権数を超える議決権を保有することについて内閣総理大臣の認可を受け" en "has received the authorization of the Prime Minister to continue holding voting rights exceeding the base number of voting rights"] «銀行法».«第十六条の二の事実».«第十六項の認可を受けた»

/-! ## 内閣総理大臣の権限 -/

/-- 第四項（第七項・第十三項において準用する場合を含む。）: 子会社対象銀行等を子会社とすることなどについて
認可をする権限。 -/
@[provision "16_2/4", term "内閣総理大臣の認可" actor "内閣総理大臣"
    en "authorization by the Prime Minister (to make an eligible bank, etc. a subsidiary)"]
def «第十六条の二第四項の認可の権限» : Ref «権限» := named% "銀行法第十六条の二第四項の認可"

/-- 第五項ただし書: 子会社対象銀行等を引き続き子会社とすることについて認可をする権限。 -/
@[provision "16_2/5", term "内閣総理大臣の認可" actor "内閣総理大臣"
    en "authorization by the Prime Minister (to keep an eligible bank, etc. as a subsidiary)"]
def «第十六条の二第五項の認可の権限» : Ref «権限» := named% "銀行法第十六条の二第五項の認可"

/-- 第八項: 第六項の期間を超えて引き続き子会社とすることについて承認をする権限。 -/
@[provision "16_2/8", term "内閣総理大臣の承認" actor "内閣総理大臣"
    en "approval by the Prime Minister (to keep the company as a subsidiary beyond the period)"]
def «第十六条の二第八項の承認の権限» : Ref «権限» := named% "銀行法第十六条の二第八項の承認"

/-- 第十項: 第六項の期間を延長する権限。 -/
@[provision "16_2/10", term "第六項の期間又はこの項の規定により延長された期間を延長することができる" actor "内閣総理大臣"
    en "may extend the period under paragraph 6 or the period extended under this paragraph"]
def «第十六条の二第十項の延長の権限» : Ref «権限» := named% "銀行法第十六条の二第十項の延長"

/-- 第十一項: 子会社対象外国会社等が子会社としようとする外国の会社を子会社とすることについて認可をする権限。 -/
@[provision "16_2/11", term "内閣総理大臣の認可" actor "内閣総理大臣"
    en "authorization by the Prime Minister (a subsidiary through an eligible foreign subsidiary)"]
def «第十六条の二第十一項の認可の権限» : Ref «権限» := named% "銀行法第十六条の二第十一項の認可"

/-- 第十二項ただし書: 子会社対象会社以外の外国の会社を引き続き子会社とすることについて認可をする権限。 -/
@[provision "16_2/12", term "内閣総理大臣の認可" actor "内閣総理大臣"
    en "authorization by the Prime Minister (to keep a foreign company as a subsidiary)"]
def «第十六条の二第十二項の認可の権限» : Ref «権限» := named% "銀行法第十六条の二第十二項の認可"

/-- 第十四項: 子会社対象会社以外の外国の会社となつた会社を引き続き子会社とすることについて承認をする権限。 -/
@[provision "16_2/14", term "内閣総理大臣の承認" actor "内閣総理大臣"
    en "approval by the Prime Minister (to keep a company that became ineligible as a subsidiary)"]
def «第十六条の二第十四項の承認の権限» : Ref «権限» := named% "銀行法第十六条の二第十四項の承認"

/-- 第十六項: 引き続き基準議決権数を超える議決権を保有することについて認可をする権限。 -/
@[provision "16_2/16", term "内閣総理大臣の認可" actor "内閣総理大臣"
    en "authorization by the Prime Minister (to continue holding voting rights exceeding the base number)"]
def «第十六条の二第十六項の認可の権限» : Ref «権限» := named% "銀行法第十六条の二第十六項の認可"

/-! ## 他の法令の概念 -/

-- PLACEHOLDER 327AC0000000187:2 «長期信用銀行»
/-- 第一項第二号: 長期信用銀行（長期信用銀行法第二条）。同法が符号化されるまでは入力とする。 -/
@[provision "16_2/1/2", term "長期信用銀行" en "long-term credit bank" status "external"]
def «長期信用銀行» (w : «第十六条の二の事実») (c : Ref «民法».«人») : Prop := w.«長期信用銀行である» c = true

instance (w : «第十六条の二の事実») (c : Ref «民法».«人») : Decidable («長期信用銀行» w c) := by
  unfold «長期信用銀行»; infer_instance

-- PLACEHOLDER 421AC0000000059:2/3 «資金移動業者»
/-- 第一項第二号の二: 資金決済に関する法律第二条第三項に規定する資金移動業者。 -/
@[provision "16_2/1/2_2", term "資金移動業者" en "funds transfer service provider" status "external"]
def «資金移動業者» (w : «第十六条の二の事実») (c : Ref «民法».«人») : Prop := w.«資金移動業者である» c = true

instance (w : «第十六条の二の事実») (c : Ref «民法».«人») : Decidable («資金移動業者» w c) := by
  unfold «資金移動業者»; infer_instance

-- PLACEHOLDER 323AC0000000025:2/9 «金融商品取引業者»
/-- 第一項第三号: 金融商品取引業者（金融商品取引法第二条第九項）。 -/
@[provision "16_2/1/3", term "金融商品取引業者" en "financial instruments business operator"
    status "external"]
def «金融商品取引業者» (w : «第十六条の二の事実») (c : Ref «民法».«人») : Prop :=
  w.«金融商品取引業者である» c = true

instance (w : «第十六条の二の事実») (c : Ref «民法».«人») : Decidable («金融商品取引業者» w c) := by
  unfold «金融商品取引業者»; infer_instance

-- PLACEHOLDER 323AC0000000025:2/12 «金融商品仲介業者»
/-- 第一項第四号: 金融商品取引法第二条第十二項に規定する金融商品仲介業者。 -/
@[provision "16_2/1/4", term "金融商品仲介業者" en "financial instruments intermediary service provider"
    status "external"]
def «金融商品仲介業者» (w : «第十六条の二の事実») (c : Ref «民法».«人») : Prop :=
  w.«金融商品仲介業者である» c = true

instance (w : «第十六条の二の事実») (c : Ref «民法».«人») : Decidable («金融商品仲介業者» w c) := by
  unfold «金融商品仲介業者»; infer_instance

-- PLACEHOLDER 412AC0000000101:11/6 «金融サービス仲介業者»
/-- 第一項第四号の二: 金融サービスの提供及び利用環境の整備等に関する法律第十一条第六項に規定する
金融サービス仲介業者。 -/
@[provision "16_2/1/4_2", term "金融サービス仲介業者" en "financial service intermediary"
    status "external"]
def «金融サービス仲介業者» (w : «第十六条の二の事実») (c : Ref «民法».«人») : Prop :=
  w.«金融サービス仲介業者である» c = true

instance (w : «第十六条の二の事実») (c : Ref «民法».«人») : Decidable («金融サービス仲介業者» w c) := by
  unfold «金融サービス仲介業者»; infer_instance

-- PLACEHOLDER 407AC0000000105:2/2 «保険会社»
/-- 第一項第五号: 保険会社（保険業法第二条第二項）。 -/
@[provision "16_2/1/5", term "保険会社" en "insurance company" status "external"]
def «保険会社» (w : «第十六条の二の事実») (c : Ref «民法».«人») : Prop := w.«保険会社である» c = true

instance (w : «第十六条の二の事実») (c : Ref «民法».«人») : Decidable («保険会社» w c) := by
  unfold «保険会社»; infer_instance

-- PLACEHOLDER 407AC0000000105:2/18 «少額短期保険業者»
/-- 第一項第五号の二: 保険業法第二条第十八項に規定する少額短期保険業者。 -/
@[provision "16_2/1/5_2", term "少額短期保険業者" context "に規定する少額短期保険業者" en "small-amount and short-term insurance provider"
    status "external"]
def «少額短期保険業者» (w : «第十六条の二の事実») (c : Ref «民法».«人») : Prop :=
  w.«少額短期保険業者である» c = true

instance (w : «第十六条の二の事実») (c : Ref «民法».«人») : Decidable («少額短期保険業者» w c) := by
  unfold «少額短期保険業者»; infer_instance

-- PLACEHOLDER 416AC0000000154:2/2 «信託会社»
/-- 第一項第六号: 信託業法第二条第二項に規定する信託会社。 -/
@[provision "16_2/1/6", term "信託会社" en "trust company" status "external"]
def «信託会社» (w : «第十六条の二の事実») (c : Ref «民法».«人») : Prop := w.«信託会社である» c = true

instance (w : «第十六条の二の事実») (c : Ref «民法».«人») : Decidable («信託会社» w c) := by
  unfold «信託会社»; infer_instance

-- PLACEHOLDER 318AC0000000043:1/1 «信託業務»
/-- 第一項第六号: 信託業務（金融機関の信託業務の兼営等に関する法律第一条第一項に規定する信託業務）を
専ら営む。 -/
@[provision "16_2/1/6", term "信託業務" context "信託業務（" en "trust business" status "external"]
def «信託業務を専ら営む» (w : «第十六条の二の事実») (c : Ref «民法».«人») : Prop :=
  w.«信託業務を専ら営む» c = true

instance (w : «第十六条の二の事実») (c : Ref «民法».«人») : Decidable («信託業務を専ら営む» w c) := by
  unfold «信託業務を専ら営む»; infer_instance

-- PLACEHOLDER 318AC0000000043:1/1 «兼営法第一条第一項の認可»
/-- 第一項第十一号ロ: 兼営法第一条第一項の認可を受けて信託業務を営む。 -/
@[provision "16_2/1/11/2", term "兼営法第一条第一項の認可" en "authorization under Article 1(1) of the Concurrent Operation Act"
    status "external"]
def «兼営法第一条第一項の認可を受けて信託業務を営む» (w : «第十六条の二の事実») (c : Ref «民法».«人») : Prop :=
  w.«兼営法第一条第一項の認可を受けて信託業務を営む» c = true

instance (w : «第十六条の二の事実») (c : Ref «民法».«人») :
    Decidable («兼営法第一条第一項の認可を受けて信託業務を営む» w c) := by
  unfold «兼営法第一条第一項の認可を受けて信託業務を営む»; infer_instance

-- PLACEHOLDER 323AC0000000025:28/8 «有価証券関連業»
/-- 第一項第三号・第八号: 有価証券関連業（金融商品取引法第二十八条第八項）を営む。 -/
@[provision "16_2/1/8", term "有価証券関連業" en "securities-related business" status "external"]
def «有価証券関連業を営む» (w : «第十六条の二の事実») (c : Ref «民法».«人») : Prop :=
  w.«有価証券関連業を営む» c = true

instance (w : «第十六条の二の事実») (c : Ref «民法».«人») : Decidable («有価証券関連業を営む» w c) := by
  unfold «有価証券関連業を営む»; infer_instance

-- PLACEHOLDER 407AC0000000105:2/1 «保険業»
/-- 第一項第九号: 保険業（保険業法第二条第一項）を営む。 -/
@[provision "16_2/1/9", term "保険業" context "保険業（" en "insurance business" status "external"]
def «保険業を営む» (w : «第十六条の二の事実») (c : Ref «民法».«人») : Prop := w.«保険業を営む» c = true

instance (w : «第十六条の二の事実») (c : Ref «民法».«人») : Decidable («保険業を営む» w c) := by
  unfold «保険業を営む»; infer_instance

-- PLACEHOLDER 416AC0000000154:2/1 «信託業»
/-- 第一項第十号: 信託業（信託業法第二条第一項）を営む。 -/
@[provision "16_2/1/10", term "信託業" context "信託業（" en "trust business" status "external"]
def «信託業を営む» (w : «第十六条の二の事実») (c : Ref «民法».«人») : Prop := w.«信託業を営む» c = true

instance (w : «第十六条の二の事実») (c : Ref «民法».«人») : Decidable («信託業を営む» w c) := by
  unfold «信託業を営む»; infer_instance

/-- 第一項第四号イ: 金融商品取引法第二条第十一項第一号に掲げる行為。 -/
@[provision "16_2/1/4/1", term "金融商品取引法第二条第十一項第一号に掲げる行為"
    en "act listed in Article 2(11)(i) of the Financial Instruments and Exchange Act"]
def «第十六条の二第一項第四号イの行為» (a : «金融商品仲介業の行為») : Prop := a.«第二条第十一項第一号に掲げる行為» = true

instance (a : «金融商品仲介業の行為») : Decidable («第十六条の二第一項第四号イの行為» a) := by
  unfold «第十六条の二第一項第四号イの行為»; infer_instance

/-- 第一項第四号ハ: 金融商品取引法第二十八条第八項第三号又は第五号に掲げる行為の委託の媒介。 -/
@[provision "16_2/1/4/3", term "金融商品取引法第二十八条第八項第三号又は第五号に掲げる行為の委託の媒介"
    en "intermediation of brokerage for acts listed in Article 28(8)(iii) or (v) of the Financial Instruments and Exchange Act"]
def «第十六条の二第一項第四号ハの行為» (a : «金融商品仲介業の行為») : Prop :=
  a.«第二十八条第八項第三号又は第五号に掲げる行為の委託の媒介» = true

instance (a : «金融商品仲介業の行為») : Decidable («第十六条の二第一項第四号ハの行為» a) := by
  unfold «第十六条の二第一項第四号ハの行為»; infer_instance

/-- 第一項第四号ロ: 金融商品取引法第二条第十七項に規定する取引所金融商品市場又は同条第八項第三号ロに
規定する外国金融商品市場における有価証券の売買の委託の媒介（ハに掲げる行為に該当するものを除く。）。 -/
@[provision "16_2/1/4/2", term "金融商品取引法第二条第十七項に規定する取引所金融商品市場又は同条第八項第三号ロに規定する外国金融商品市場における有価証券の売買の委託の媒介（ハに掲げる行為に該当するものを除く。）"
    en "intermediation of brokerage for the purchase and sale of securities on a financial instruments exchange market or a foreign financial instruments market (excluding acts falling under (c))"]
def «第十六条の二第一項第四号ロの行為» (a : «金融商品仲介業の行為») : Prop :=
  unless' (a.«市場における有価証券の売買の委託の媒介» = true) («第十六条の二第一項第四号ハの行為» a)

instance (a : «金融商品仲介業の行為») : Decidable («第十六条の二第一項第四号ロの行為» a) := by
  unfold «第十六条の二第一項第四号ロの行為»; infer_instance

/-- 第一項第四号ニ: 金融商品取引法第二条第十一項第三号に掲げる行為。 -/
@[provision "16_2/1/4/4", term "金融商品取引法第二条第十一項第三号に掲げる行為"
    en "act listed in Article 2(11)(iii) of the Financial Instruments and Exchange Act"]
def «第十六条の二第一項第四号ニの行為» (a : «金融商品仲介業の行為») : Prop := a.«第二条第十一項第三号に掲げる行為» = true

instance (a : «金融商品仲介業の行為») : Decidable («第十六条の二第一項第四号ニの行為» a) := by
  unfold «第十六条の二第一項第四号ニの行為»; infer_instance

/-- 第一項第四号の二イ: 金融サービスの提供及び利用環境の整備等に関する法律第十一条第四項第一号に
掲げる行為。 -/
@[provision "16_2/1/4_2/1", term "金融サービスの提供及び利用環境の整備等に関する法律第十一条第四項第一号に掲げる行為"
    en "act listed in Article 11(4)(i) of the Act on the Provision of Financial Services"]
def «第十六条の二第一項第四号の二イの行為» (a : «有価証券等仲介業務の行為») : Prop :=
  a.«第十一条第四項第一号に掲げる行為» = true

instance (a : «有価証券等仲介業務の行為») : Decidable («第十六条の二第一項第四号の二イの行為» a) := by
  unfold «第十六条の二第一項第四号の二イの行為»; infer_instance

/-- 第一項第四号の二ロ: 同法第十一条第四項第二号に掲げる行為（前号ロ又はハに掲げる行為に該当するものに
限る。）。 -/
@[provision "16_2/1/4_2/2", term "金融サービスの提供及び利用環境の整備等に関する法律第十一条第四項第二号に掲げる行為（前号ロ又はハに掲げる行為に該当するものに限る。）"
    en "act listed in Article 11(4)(ii) of the Act on the Provision of Financial Services (limited to acts falling under (b) or (c) of the preceding item)"]
def «第十六条の二第一項第四号の二ロの行為» (a : «有価証券等仲介業務の行為») : Prop :=
  a.«第十一条第四項第二号に掲げる行為» = true ∧
  («第十六条の二第一項第四号ロの行為» a.«第四号の行為としての類型» ∨ «第十六条の二第一項第四号ハの行為» a.«第四号の行為としての類型»)

instance (a : «有価証券等仲介業務の行為») : Decidable («第十六条の二第一項第四号の二ロの行為» a) := by
  unfold «第十六条の二第一項第四号の二ロの行為»; infer_instance

/-- 第一項第四号の二ハ: 同法第十一条第四項第三号に掲げる行為。 -/
@[provision "16_2/1/4_2/3", term "金融サービスの提供及び利用環境の整備等に関する法律第十一条第四項第三号に掲げる行為"
    en "act listed in Article 11(4)(iii) of the Act on the Provision of Financial Services"]
def «第十六条の二第一項第四号の二ハの行為» (a : «有価証券等仲介業務の行為») : Prop :=
  a.«第十一条第四項第三号に掲げる行為» = true

instance (a : «有価証券等仲介業務の行為») : Decidable («第十六条の二第一項第四号の二ハの行為» a) := by
  unfold «第十六条の二第一項第四号の二ハの行為»; infer_instance

/-! ## 第二項 用語 -/

/-- 第二項第一号: 従属業務（銀行又は前項第二号から第十号までに掲げる会社の営む業務に従属する業務として
内閣府令で定めるもの）。 -/
@[provision "16_2/2/1", term "従属業務" en "subordinate business" status "delegated"]
def «従属業務» (w : «第十六条の二の事実») (u : Ref «業務») : Prop :=
  w.«従属する業務として内閣府令で定めるもの» u = true

instance (w : «第十六条の二の事実») (u : Ref «業務») : Decidable («従属業務» w u) := by
  unfold «従属業務»; infer_instance

/-- 第二項第二号: 金融関連業務（銀行業、有価証券関連業、保険業又は信託業に付随し、又は関連する業務として
内閣府令で定めるもの）。第三号から第五号までの業務を含む。 -/
@[provision "16_2/2/2", term "金融関連業務" en "finance-related business" status "delegated"]
def «金融関連業務» (w : «第十六条の二の事実») (u : Ref «業務») : Prop :=
  w.«付随し又は関連する業務として内閣府令で定めるもの» u = true

instance (w : «第十六条の二の事実») (u : Ref «業務») : Decidable («金融関連業務» w u) := by
  unfold «金融関連業務»; infer_instance

/-- 第二項第三号: 証券専門関連業務（専ら有価証券関連業に付随し、又は関連する業務として内閣府令で定める
もの）。 -/
@[provision "16_2/2/3", term "証券専門関連業務" en "securities-specialized related business"
    status "delegated"]
def «証券専門関連業務» (w : «第十六条の二の事実») (u : Ref «業務») : Prop :=
  w.«専ら有価証券関連業に付随し又は関連する業務として内閣府令で定めるもの» u = true

instance (w : «第十六条の二の事実») (u : Ref «業務») : Decidable («証券専門関連業務» w u) := by
  unfold «証券専門関連業務»; infer_instance

/-- 第二項第四号: 保険専門関連業務（専ら保険業に付随し、又は関連する業務として内閣府令で定めるもの）。 -/
@[provision "16_2/2/4", term "保険専門関連業務" en "insurance-specialized related business"
    status "delegated"]
def «保険専門関連業務» (w : «第十六条の二の事実») (u : Ref «業務») : Prop :=
  w.«専ら保険業に付随し又は関連する業務として内閣府令で定めるもの» u = true

instance (w : «第十六条の二の事実») (u : Ref «業務») : Decidable («保険専門関連業務» w u) := by
  unfold «保険専門関連業務»; infer_instance

/-- 第二項第五号: 信託専門関連業務（専ら信託業に付随し、又は関連する業務として内閣府令で定めるもの）。 -/
@[provision "16_2/2/5", term "信託専門関連業務" en "trust-specialized related business"
    status "delegated"]
def «信託専門関連業務» (w : «第十六条の二の事実») (u : Ref «業務») : Prop :=
  w.«専ら信託業に付随し又は関連する業務として内閣府令で定めるもの» u = true

instance (w : «第十六条の二の事実») (u : Ref «業務») : Decidable («信託専門関連業務» w u) := by
  unfold «信託専門関連業務»; infer_instance

/-! ## 基準議決権数 -/

-- Kept as a placeholder: import cycle (Art16_4 imports this module), so the definition there cannot be called from here.
-- PLACEHOLDER 356AC0000000059:16_4/1 «基準議決権数»
/-- 第一項第十二号（第十六条の四第一項）: 「保有者たち」が、会社 c の議決権を、合算してその基準議決権数（国内の
会社の総株主等の議決権に百分の五を乗じて得た議決権の数）を超えて保有する。百倍して自然数で比べる。第十六条の四は
本条を参照するので、その文言どおりここで計算する。 -/
@[provision "16_2/1/12", term "合算してその基準議決権数（同条第一項に規定する基準議決権数をいう。以下この条において同じ。）を超える議決権を保有して"
    en "hold, in aggregate, voting rights exceeding the base number of voting rights"]
def «合算して基準議決権数を超える議決権を保有する» (w : «子会社の事実») («保有者たち» : List (Ref «民法».«人»))
    (c : Ref «民法».«人») : Prop :=
  «保有する議決権の数の合計» w «保有者たち» c * 100 > «総株主等の議決権» w.«to人及び法人の事実» c * 5

instance (w : «子会社の事実») (hs : List (Ref «民法».«人»)) (c : Ref «民法».«人») :
    Decidable («合算して基準議決権数を超える議決権を保有する» w hs c) := by
  unfold «合算して基準議決権数を超える議決権を保有する»; infer_instance

/-- 第四項・第五項・第十六項: 当該銀行及びその子会社。 -/
@[provision "16_2/4", term "当該銀行又はその子会社" en "the bank or its subsidiaries"]
def «当該銀行又はその子会社» (w : «子会社の事実») («当該銀行» : Ref «民法».«人») : List (Ref «民法».«人») :=
  «当該銀行» :: «子会社の一覧» w «当該銀行»

/-! ## 第一項各号 -/

/-- 外国の会社（会社であつて外国法人であるもの）。 -/
@[provision "16_2/1/7", term "外国の会社" en "foreign company"]
def «外国の会社» (w : «人及び法人の事実») (c : Ref «民法».«人») : Prop :=
  «会社» w c ∧ «民法».«外国法人» (w.«人としての事実» c)

instance (w : «人及び法人の事実») (c : Ref «民法».«人») : Decidable («外国の会社» w c) := by
  unfold «外国の会社»; infer_instance

/-- 第一項第一号: 銀行。 -/
@[provision "16_2/1/1", term "銀行" en "bank"]
def «第十六条の二第一項第一号に掲げる会社» (w : «銀行の事実») (c : Ref «民法».«人») : Prop := «銀行» w c

instance (w : «銀行の事実») (c : Ref «民法».«人») : Decidable («第十六条の二第一項第一号に掲げる会社» w c) := by
  unfold «第十六条の二第一項第一号に掲げる会社»; infer_instance

/-- 第一項第七号: 銀行業を営む外国の会社。 -/
@[provision "16_2/1/7", term "銀行業を営む外国の会社" en "foreign company conducting banking"]
def «第十六条の二第一項第七号に掲げる会社» (w : «第十六条の二の事実») (c : Ref «民法».«人») : Prop :=
  «外国の会社» w.«to人及び法人の事実» c ∧ «銀行業» w.«to銀行の事実» c

instance (w : «第十六条の二の事実») (c : Ref «民法».«人») :
    Decidable («第十六条の二第一項第七号に掲げる会社» w c) := by
  unfold «第十六条の二第一項第七号に掲げる会社»; infer_instance

/-- 第一項第二号の二: 資金移動業のほか、その他内閣府令で定める業務（委任事項。業務ごとに、当該銀行について問う。）。 -/
@[provision "16_2/1/2_2", term "その他内閣府令で定める業務" en "other business specified by Cabinet Office Order"
    status "delegated"]
def «第十六条の二第一項第二号の二の内閣府令で定める業務» (w : «第十六条の二の事実») («当該銀行» : Ref «民法».«人»)
    (u : Ref «業務») : Prop :=
  w.«第二号の二の内閣府令で定める業務に該当する» «当該銀行» u = true

instance (w : «第十六条の二の事実») (b : Ref «民法».«人») (u : Ref «業務») :
    Decidable («第十六条の二第一項第二号の二の内閣府令で定める業務» w b u) := by
  unfold «第十六条の二第一項第二号の二の内閣府令で定める業務»; infer_instance

/-- 第一項第三号: 有価証券関連業のほか、金融商品取引法第三十五条第一項第一号から第八号までに掲げる行為を行う業務
その他の内閣府令で定める業務（委任事項。業務ごとに、当該銀行について問う。）。 -/
@[provision "16_2/1/3", term "同法第三十五条第一項第一号から第八号まで（第一種金融商品取引業又は投資運用業を行う者の業務の範囲）に掲げる行為を行う業務その他の内閣府令で定める業務"
    en "business of performing the acts listed in Article 35(1)(i) to (viii) of that Act or other business specified by Cabinet Office Order"
    status "delegated"]
def «第十六条の二第一項第三号の内閣府令で定める業務» (w : «第十六条の二の事実») («当該銀行» : Ref «民法».«人»)
    (u : Ref «業務») : Prop :=
  w.«第三号の内閣府令で定める業務に該当する» «当該銀行» u = true

instance (w : «第十六条の二の事実») (b : Ref «民法».«人») (u : Ref «業務») :
    Decidable («第十六条の二第一項第三号の内閣府令で定める業務» w b u) := by
  unfold «第十六条の二第一項第三号の内閣府令で定める業務»; infer_instance

/-- 第一項第四号: 金融商品仲介業のほか、金融商品仲介業に付随する業務その他の内閣府令で定める業務（委任事項。業務ごとに、
当該銀行について問う。）。 -/
@[provision "16_2/1/4", term "金融商品仲介業に付随する業務その他の内閣府令で定める業務"
    en "business incidental to financial instruments intermediary service or other business specified by Cabinet Office Order"
    status "delegated"]
def «第十六条の二第一項第四号の内閣府令で定める業務» (w : «第十六条の二の事実») («当該銀行» : Ref «民法».«人»)
    (u : Ref «業務») : Prop :=
  w.«第四号の内閣府令で定める業務に該当する» «当該銀行» u = true

instance (w : «第十六条の二の事実») (b : Ref «民法».«人») (u : Ref «業務») :
    Decidable («第十六条の二第一項第四号の内閣府令で定める業務» w b u) := by
  unfold «第十六条の二第一項第四号の内閣府令で定める業務»; infer_instance

/-- 第一項第四号の二: 有価証券等仲介業務のほか、有価証券等仲介業務に付随する業務その他の内閣府令で定める業務
（委任事項。業務ごとに、当該銀行について問う。）。 -/
@[provision "16_2/1/4_2", term "有価証券等仲介業務に付随する業務その他の内閣府令で定める業務"
    en "business incidental to securities, etc. intermediary business or other business specified by Cabinet Office Order"
    status "delegated"]
def «第十六条の二第一項第四号の二の内閣府令で定める業務» (w : «第十六条の二の事実») («当該銀行» : Ref «民法».«人»)
    (u : Ref «業務») : Prop :=
  w.«第四号の二の内閣府令で定める業務に該当する» «当該銀行» u = true

instance (w : «第十六条の二の事実») (b : Ref «民法».«人») (u : Ref «業務») :
    Decidable («第十六条の二第一項第四号の二の内閣府令で定める業務» w b u) := by
  unfold «第十六条の二第一項第四号の二の内閣府令で定める業務»; infer_instance

/-- 第一項第二号の二: 資金移動業者（第七号に掲げる会社に該当するものを除く。）のうち、資金移動業その他
内閣府令で定める業務を専ら営むもの（資金移動専門会社）。営む業務のすべてが資金移動業又は内閣府令で定める業務で
あることとして判断する。 -/
@[provision "16_2/1/2_2", term "資金決済に関する法律（平成二十一年法律第五十九号）第二条第三項（定義）に規定する資金移動業者（第七号に掲げる会社に該当するものを除く。）のうち、資金移動業（同条第二項に規定する資金移動業をいう。）その他内閣府令で定める業務を専ら営むもの（第五十二条の二十三第一項第一号の二において「資金移動専門会社」という"
    en "specialized funds transfer company"]
def «資金移動専門会社» (w : «第十六条の二の事実») («当該銀行» c : Ref «民法».«人») : Prop :=
  unless' («資金移動業者» w c) («第十六条の二第一項第七号に掲げる会社» w c) ∧
  w.«営む業務» c ≠ [] ∧
  ∀ u ∈ w.«営む業務» c,
    w.«資金移動業である» u = true ∨ «第十六条の二第一項第二号の二の内閣府令で定める業務» w «当該銀行» u

instance (w : «第十六条の二の事実») (b c : Ref «民法».«人») : Decidable («資金移動専門会社» w b c) := by
  unfold «資金移動専門会社»; infer_instance

/-- 第一項第三号: 金融商品取引業者のうち、有価証券関連業のほか、内閣府令で定める業務を専ら営むもの
（証券専門会社）。 -/
@[provision "16_2/1/3", term "金融商品取引業者のうち、有価証券関連業（金融商品取引法第二十八条第八項（通則）に規定する有価証券関連業をいう。以下同じ。）のほか、同法第三十五条第一項第一号から第八号まで（第一種金融商品取引業又は投資運用業を行う者の業務の範囲）に掲げる行為を行う業務その他の内閣府令で定める業務を専ら営むもの（第十一号ロ並びに第五十二条の二十三第一項第二号及び第十号ロにおいて「証券専門会社」という"
    en "specialized securities company"]
def «証券専門会社» (w : «第十六条の二の事実») («当該銀行» c : Ref «民法».«人») : Prop :=
  «金融商品取引業者» w c ∧ w.«営む業務» c ≠ [] ∧
  ∀ u ∈ w.«営む業務» c,
    w.«有価証券関連業である» u = true ∨ «第十六条の二第一項第三号の内閣府令で定める業務» w «当該銀行» u

instance (w : «第十六条の二の事実») (b c : Ref «民法».«人») : Decidable («証券専門会社» w b c) := by
  unfold «証券専門会社»; infer_instance

/-- 第一項第四号: 金融商品仲介業として営む行為がイからニまでに掲げる行為のいずれかである。 -/
@[provision "16_2/1/4", term "次に掲げる行為のいずれか" en "any of the following acts"]
def «第十六条の二第一項第四号イからニまでの行為» (a : «金融商品仲介業の行為») : Prop :=
  «第十六条の二第一項第四号イの行為» a ∨ «第十六条の二第一項第四号ロの行為» a ∨ «第十六条の二第一項第四号ハの行為» a ∨
  «第十六条の二第一項第四号ニの行為» a

instance (a : «金融商品仲介業の行為») : Decidable («第十六条の二第一項第四号イからニまでの行為» a) := by
  unfold «第十六条の二第一項第四号イからニまでの行為»; infer_instance

/-- 第一項第四号: 金融商品仲介業者のうち、金融商品仲介業（イからニまでに掲げる行為のいずれかを営む業務に
係るものに限る。）のほか、内閣府令で定める業務を専ら営むもの（証券仲介専門会社）。 -/
@[provision "16_2/1/4", term "金融商品取引法第二条第十二項（定義）に規定する金融商品仲介業者のうち、金融商品仲介業（同条第十一項に規定する金融商品仲介業をいい、次に掲げる行為のいずれかを営む業務に係るものに限る。以下この号において同じ。）のほか、金融商品仲介業に付随する業務その他の内閣府令で定める業務を専ら営むもの（第十一号ロ並びに第五十二条の二十三第一項第三号及び第十号ロにおいて「証券仲介専門会社」という"
    en "specialized securities intermediary company"]
def «証券仲介専門会社» (w : «第十六条の二の事実») («当該銀行» c : Ref «民法».«人») : Prop :=
  «金融商品仲介業者» w c ∧
  (∀ a ∈ w.«金融商品仲介業として営む行為» c, «第十六条の二第一項第四号イからニまでの行為» a) ∧
  w.«営む業務» c ≠ [] ∧
  ∀ u ∈ w.«営む業務» c,
    w.«金融商品仲介業である» u = true ∨ «第十六条の二第一項第四号の内閣府令で定める業務» w «当該銀行» u

instance (w : «第十六条の二の事実») (b c : Ref «民法».«人») : Decidable («証券仲介専門会社» w b c) := by
  unfold «証券仲介専門会社»; infer_instance

/-- 第一項第四号の二: 金融サービス仲介業者のうち、有価証券等仲介業務（イからハまでに掲げる行為の
いずれかを行う業務に係るものに限る。）のほか、内閣府令で定める業務を専ら営むもの。 -/
@[provision "16_2/1/4_2", term "金融サービスの提供及び利用環境の整備等に関する法律（平成十二年法律第百一号）第十一条第六項（定義）に規定する金融サービス仲介業者のうち、有価証券等仲介業務（同条第四項に規定する有価証券等仲介業務をいい、次に掲げる行為のいずれかを行う業務に係るものに限る。以下この号において同じ。）のほか、有価証券等仲介業務に付随する業務その他の内閣府令で定める業務を専ら営むもの"
    en "financial service intermediary exclusively conducting securities, etc. intermediary business and incidental business specified by Cabinet Office Order"]
def «第十六条の二第一項第四号の二に掲げる会社» (w : «第十六条の二の事実») («当該銀行» c : Ref «民法».«人») : Prop :=
  «金融サービス仲介業者» w c ∧
  (∀ a ∈ w.«有価証券等仲介業務として行う行為» c,
    «第十六条の二第一項第四号の二イの行為» a ∨ «第十六条の二第一項第四号の二ロの行為» a ∨
    «第十六条の二第一項第四号の二ハの行為» a) ∧
  w.«営む業務» c ≠ [] ∧
  ∀ u ∈ w.«営む業務» c,
    w.«有価証券等仲介業務である» u = true ∨ «第十六条の二第一項第四号の二の内閣府令で定める業務» w «当該銀行» u

instance (w : «第十六条の二の事実») (b c : Ref «民法».«人») :
    Decidable («第十六条の二第一項第四号の二に掲げる会社» w b c) := by
  unfold «第十六条の二第一項第四号の二に掲げる会社»; infer_instance

/-- 第一項第六号: 信託会社のうち、信託業務を専ら営むもの（信託専門会社）。 -/
@[provision "16_2/1/6", term "信託業法（平成十六年法律第百五十四号）第二条第二項（定義）に規定する信託会社のうち、信託業務（金融機関の信託業務の兼営等に関する法律（昭和十八年法律第四十三号。第十一号ロにおいて「兼営法」という。）第一条第一項（兼営の認可）に規定する信託業務をいう。以下同じ。）を専ら営むもの（同号ロ並びに第五十二条の二十三第一項第五号及び第十号ロにおいて「信託専門会社」という"
    en "specialized trust company"]
def «信託専門会社» (w : «第十六条の二の事実») (c : Ref «民法».«人») : Prop :=
  «信託会社» w c ∧ «信託業務を専ら営む» w c

instance (w : «第十六条の二の事実») (c : Ref «民法».«人») : Decidable («信託専門会社» w c) := by
  unfold «信託専門会社»; infer_instance

/-- 第一項第八号: 有価証券関連業を営む外国の会社（前号に掲げる会社に該当するものを除く。）。 -/
@[provision "16_2/1/8", term "有価証券関連業を営む外国の会社（前号に掲げる会社に該当するものを除く。）"
    en "foreign company conducting securities-related business (excluding item (vii) companies)"]
def «第十六条の二第一項第八号に掲げる会社» (w : «第十六条の二の事実») (c : Ref «民法».«人») : Prop :=
  unless' («外国の会社» w.«to人及び法人の事実» c ∧ «有価証券関連業を営む» w c)
    («第十六条の二第一項第七号に掲げる会社» w c)

instance (w : «第十六条の二の事実») (c : Ref «民法».«人») :
    Decidable («第十六条の二第一項第八号に掲げる会社» w c) := by
  unfold «第十六条の二第一項第八号に掲げる会社»; infer_instance

/-- 第一項第九号: 保険業を営む外国の会社（第七号に掲げる会社に該当するものを除く。）。 -/
@[provision "16_2/1/9", term "保険業（保険業法第二条第一項に規定する保険業をいう。以下同じ。）を営む外国の会社（第七号に掲げる会社に該当するものを除く。）"
    en "foreign company conducting insurance business (excluding item (vii) companies)"]
def «第十六条の二第一項第九号に掲げる会社» (w : «第十六条の二の事実») (c : Ref «民法».«人») : Prop :=
  unless' («外国の会社» w.«to人及び法人の事実» c ∧ «保険業を営む» w c) («第十六条の二第一項第七号に掲げる会社» w c)

instance (w : «第十六条の二の事実») (c : Ref «民法».«人») :
    Decidable («第十六条の二第一項第九号に掲げる会社» w c) := by
  unfold «第十六条の二第一項第九号に掲げる会社»; infer_instance

/-- 第一項第十号: 信託業を営む外国の会社（第七号に掲げる会社に該当するものを除く。）。 -/
@[provision "16_2/1/10", term "信託業（信託業法第二条第一項に規定する信託業をいう。以下同じ。）を営む外国の会社（第七号に掲げる会社に該当するものを除く。）"
    en "foreign company conducting trust business (excluding item (vii) companies)"]
def «第十六条の二第一項第十号に掲げる会社» (w : «第十六条の二の事実») (c : Ref «民法».«人») : Prop :=
  unless' («外国の会社» w.«to人及び法人の事実» c ∧ «信託業を営む» w c) («第十六条の二第一項第七号に掲げる会社» w c)

instance (w : «第十六条の二の事実») (c : Ref «民法».«人») :
    Decidable («第十六条の二第一項第十号に掲げる会社» w c) := by
  unfold «第十六条の二第一項第十号に掲げる会社»; infer_instance

/-- 第十一号ロ: 当該銀行が、証券専門会社、証券仲介専門会社及び有価証券関連業を営む外国の会社のいずれをも
子会社としていない。 -/
@[provision "16_2/1/11/2", term "当該銀行が証券専門会社、証券仲介専門会社及び有価証券関連業を営む外国の会社のいずれをも子会社としていない"
    en "the bank holds none of specialized securities companies, specialized securities intermediary companies and foreign companies conducting securities-related business as subsidiaries"]
def «証券専門会社等を子会社としていない» (w : «第十六条の二の事実») («当該銀行» : Ref «民法».«人») : Prop :=
  ∀ d ∈ «子会社の一覧» w.«to子会社の事実» «当該銀行»,
    ¬ («証券専門会社» w «当該銀行» d ∨ «証券仲介専門会社» w «当該銀行» d ∨
      («外国の会社» w.«to人及び法人の事実» d ∧ «有価証券関連業を営む» w d))

instance (w : «第十六条の二の事実») (b : Ref «民法».«人») :
    Decidable («証券専門会社等を子会社としていない» w b) := by
  unfold «証券専門会社等を子会社としていない»; infer_instance

/-- 第十一号ロ: 当該銀行が、保険会社、少額短期保険業者及び保険業を営む外国の会社のいずれをも子会社として
いない。 -/
@[provision "16_2/1/11/2", term "当該銀行が保険会社、少額短期保険業者及び保険業を営む外国の会社のいずれをも子会社としていない"
    en "the bank holds none of insurance companies, small-amount and short-term insurance providers and foreign companies conducting insurance business as subsidiaries"]
def «保険会社等を子会社としていない» (w : «第十六条の二の事実») («当該銀行» : Ref «民法».«人») : Prop :=
  ∀ d ∈ «子会社の一覧» w.«to子会社の事実» «当該銀行»,
    ¬ («保険会社» w d ∨ «少額短期保険業者» w d ∨ («外国の会社» w.«to人及び法人の事実» d ∧ «保険業を営む» w d))

instance (w : «第十六条の二の事実») (b : Ref «民法».«人») :
    Decidable («保険会社等を子会社としていない» w b) := by
  unfold «保険会社等を子会社としていない»; infer_instance

/-- 第十一号ロ: 信託兼営銀行（兼営法第一条第一項の認可を受けて信託業務を営む銀行）。 -/
@[provision "16_2/1/11/2", term "信託兼営銀行（兼営法第一条第一項の認可を受けて信託業務を営む銀行をいう。以下このロ及び第五十二条の二十三第一項第十号ロにおいて同じ。）"
    en "bank concurrently engaged in trust business"]
def «信託兼営銀行» (w : «第十六条の二の事実») (c : Ref «民法».«人») : Prop :=
  «銀行» w.«to銀行の事実» c ∧ «兼営法第一条第一項の認可を受けて信託業務を営む» w c

instance (w : «第十六条の二の事実») (c : Ref «民法».«人») : Decidable («信託兼営銀行» w c) := by
  unfold «信託兼営銀行»; infer_instance

/-- 第十一号ロ: 当該銀行が信託兼営銀行である。 -/
@[provision "16_2/1/11/2", term "当該銀行が信託兼営銀行である" en "the bank is a bank concurrently engaged in trust business"]
def «当該銀行が信託兼営銀行である» (w : «第十六条の二の事実») («当該銀行» : Ref «民法».«人») : Prop :=
  «信託兼営銀行» w «当該銀行»

instance (w : «第十六条の二の事実») (b : Ref «民法».«人») : Decidable («当該銀行が信託兼営銀行である» w b) := by
  unfold «当該銀行が信託兼営銀行である»; infer_instance

/-- 第十一号ロ: 当該銀行が、信託兼営銀行、信託専門会社及び信託業を営む外国の会社のいずれをも子会社として
いない場合（当該銀行が信託兼営銀行である場合を除く。）。 -/
@[provision "16_2/1/11/2", term "当該銀行が信託兼営銀行（兼営法第一条第一項の認可を受けて信託業務を営む銀行をいう。以下このロ及び第五十二条の二十三第一項第十号ロにおいて同じ。）、信託専門会社及び信託業を営む外国の会社のいずれをも子会社としていない場合（当該銀行が信託兼営銀行である場合を除く。）"
    en "where the bank holds none of trust-concurrent banks, specialized trust companies and foreign companies conducting trust business as subsidiaries (except where the bank is a trust-concurrent bank)"]
def «信託兼営銀行等を子会社としていない» (w : «第十六条の二の事実») («当該銀行» : Ref «民法».«人») : Prop :=
  unless'
    (∀ d ∈ «子会社の一覧» w.«to子会社の事実» «当該銀行»,
      ¬ («信託兼営銀行» w d ∨ «信託専門会社» w d ∨ («外国の会社» w.«to人及び法人の事実» d ∧ «信託業を営む» w d)))
    («当該銀行が信託兼営銀行である» w «当該銀行»)

instance (w : «第十六条の二の事実») (b : Ref «民法».«人») :
    Decidable («信託兼営銀行等を子会社としていない» w b) := by
  unfold «信託兼営銀行等を子会社としていない»; infer_instance

/-- 第一項第十一号イ: 従属業務。 -/
@[provision "16_2/1/11/1", term "従属業務" en "subordinate business"]
def «第十六条の二第一項第十一号イの業務» (w : «第十六条の二の事実») (u : Ref «業務») : Prop := «従属業務» w u

instance (w : «第十六条の二の事実») (u : Ref «業務») : Decidable («第十六条の二第一項第十一号イの業務» w u) := by
  unfold «第十六条の二第一項第十一号イの業務»; infer_instance

/-- 第一項第十一号ロ: 金融関連業務（当該銀行が証券専門会社等のいずれをも子会社としていない場合にあつては
証券専門関連業務を、保険会社等のいずれをも子会社としていない場合にあつては保険専門関連業務を、信託兼営
銀行等のいずれをも子会社としていない場合（当該銀行が信託兼営銀行である場合を除く。）にあつては信託専門
関連業務を、それぞれ除く。）。 -/
@[provision "16_2/1/11/2", term "金融関連業務（当該銀行が証券専門会社、証券仲介専門会社及び有価証券関連業を営む外国の会社のいずれをも子会社としていない場合にあつては証券専門関連業務を、当該銀行が保険会社、少額短期保険業者及び保険業を営む外国の会社のいずれをも子会社としていない場合にあつては保険専門関連業務を、当該銀行が信託兼営銀行（兼営法第一条第一項の認可を受けて信託業務を営む銀行をいう。以下このロ及び第五十二条の二十三第一項第十号ロにおいて同じ。）、信託専門会社及び信託業を営む外国の会社のいずれをも子会社としていない場合（当該銀行が信託兼営銀行である場合を除く。）にあつては信託専門関連業務を、それぞれ除く。）"
    en "finance-related business (excluding the specialized related businesses where the bank holds none of the corresponding companies as subsidiaries)"]
def «第十六条の二第一項第十一号ロの業務» (w : «第十六条の二の事実») («当該銀行» : Ref «民法».«人»)
    (u : Ref «業務») : Prop :=
  «金融関連業務» w u ∧
  ¬ («証券専門関連業務» w u ∧ «証券専門会社等を子会社としていない» w «当該銀行») ∧
  ¬ («保険専門関連業務» w u ∧ «保険会社等を子会社としていない» w «当該銀行») ∧
  ¬ («信託専門関連業務» w u ∧ «信託兼営銀行等を子会社としていない» w «当該銀行»)

instance (w : «第十六条の二の事実») (b : Ref «民法».«人») (u : Ref «業務») :
    Decidable («第十六条の二第一項第十一号ロの業務» w b u) := by
  unfold «第十六条の二第一項第十一号ロの業務»; infer_instance

/-- 第一項第十一号括弧書: その者が、当該銀行及びその子会社に類する者として内閣府令で定めるものである（委任事項。
施行規則第十七条の二第四項が `defines` で定める。）。 -/
@[provision "16_2/1/11", term "これらに類する者として内閣府令で定めるもの" en "person specified by Cabinet Office Order as similar to the bank and its subsidiaries"
    status "delegated"]
def «第十六条の二第一項第十一号のこれらに類する者として内閣府令で定めるもの» (w : «第十六条の二の事実»)
    («当該銀行» d : Ref «民法».«人») : Prop :=
  w.«これらに類する者として内閣府令で定めるものに該当する» «当該銀行» d = true

instance (w : «第十六条の二の事実») (b d : Ref «民法».«人») :
    Decidable («第十六条の二第一項第十一号のこれらに類する者として内閣府令で定めるもの» w b d) := by
  unfold «第十六条の二第一項第十一号のこれらに類する者として内閣府令で定めるもの»; infer_instance

/-- 第一項第十一号括弧書: その会社が、当該銀行、その子会社（第一号から第二号の二まで及び第七号に掲げる会社に限る。）
その他これらに類する者として内閣府令で定めるものの営む業務のためにその業務を営んでいる（そのために営む相手があり、
そのすべてがこれらの者である。子会社であるかは第二条第八項の `«子会社»` で、各号の会社であるかはその号の定義で
判断する。）。 -/
@[provision "16_2/1/11", term "当該銀行、その子会社（第一号から第二号の二まで及び第七号に掲げる会社に限る。）その他これらに類する者として内閣府令で定めるものの営む業務のためにその業務を営んでいる"
    en "conducts its business for the business of the bank, its subsidiaries (limited to companies listed in items (i) to (ii)-2 and (vii)) or other persons specified by Cabinet Office Order as similar to them"]
def «第十六条の二第一項第十一号_当該銀行その他の者の営む業務のためにその業務を営んでいる» (w : «第十六条の二の事実»)
    («当該銀行» «当該会社» : Ref «民法».«人») : Prop :=
  w.«その営む業務のためにその業務を営んでいる者» «当該会社» ≠ [] ∧
  ∀ d ∈ w.«その営む業務のためにその業務を営んでいる者» «当該会社»,
    d = «当該銀行» ∨
    («子会社» w.«to子会社の事実» «当該銀行» d ∧
      («第十六条の二第一項第一号に掲げる会社» w.«to銀行の事実» d ∨ «長期信用銀行» w d ∨
        «資金移動専門会社» w «当該銀行» d ∨ «第十六条の二第一項第七号に掲げる会社» w d)) ∨
    «第十六条の二第一項第十一号のこれらに類する者として内閣府令で定めるもの» w «当該銀行» d

instance (w : «第十六条の二の事実») (b c : Ref «民法».«人») :
    Decidable («第十六条の二第一項第十一号_当該銀行その他の者の営む業務のためにその業務を営んでいる» w b c) := by
  unfold «第十六条の二第一項第十一号_当該銀行その他の者の営む業務のためにその業務を営んでいる»; infer_instance

/-- 第一項第十一号: 次に掲げる業務（イ・ロ）を専ら営む会社（イに掲げる業務を営む会社にあつては、当該
銀行、その子会社（第一号から第二号の二まで及び第七号に掲げる会社に限る。）その他これらに類する者として
内閣府令で定めるものの営む業務のためにその業務を営んでいるものに限る。）。 -/
@[provision "16_2/1/11", term "次に掲げる業務を専ら営む会社（イに掲げる業務を営む会社にあつては、当該銀行、その子会社（第一号から第二号の二まで及び第七号に掲げる会社に限る。）その他これらに類する者として内閣府令で定めるものの営む業務のためにその業務を営んでいるものに限る。）"
    en "company exclusively conducting the following businesses (for a company conducting the business in (a), limited to one conducting it for the business of the bank, its subsidiaries or similar persons)"]
def «第十六条の二第一項第十一号に掲げる会社» (w : «第十六条の二の事実») («当該銀行» «当該会社» : Ref «民法».«人») :
    Prop :=
  w.«営む業務» «当該会社» ≠ [] ∧
  (∀ u ∈ w.«営む業務» «当該会社»,
    «第十六条の二第一項第十一号イの業務» w u ∨ «第十六条の二第一項第十一号ロの業務» w «当該銀行» u) ∧
  ((∃ u ∈ w.«営む業務» «当該会社», «第十六条の二第一項第十一号イの業務» w u) →
    «第十六条の二第一項第十一号_当該銀行その他の者の営む業務のためにその業務を営んでいる» w «当該銀行» «当該会社»)

instance (w : «第十六条の二の事実») (b c : Ref «民法».«人») :
    Decidable («第十六条の二第一項第十一号に掲げる会社» w b c) := by
  unfold «第十六条の二第一項第十一号に掲げる会社»; infer_instance

/-- 第十二号括弧書: 当該銀行又はその子会社のうち第十一号に掲げる会社で内閣府令で定めるもの
（特定子会社）。その会社は当該銀行の特定子会社である。 -/
@[provision "16_2/1/12", term "当該銀行又はその子会社のうち前号に掲げる会社で内閣府令で定めるもの（次号及び第十四号並びに第十六条の四第七項及び第八項において「特定子会社」という"
    en "specified subsidiary company"]
def «特定子会社» (w : «第十六条の二の事実») («当該銀行» «当該会社» : Ref «民法».«人») : Prop :=
  «子会社» w.«to子会社の事実» «当該銀行» «当該会社» ∧
  «第十六条の二第一項第十一号に掲げる会社» w «当該銀行» «当該会社» ∧
  w.«特定子会社として内閣府令で定めるものに該当する» «当該会社» = true

instance (w : «第十六条の二の事実») (b d : Ref «民法».«人») : Decidable («特定子会社» w b d) := by
  unfold «特定子会社»; infer_instance

/-- 第十二号から第十四号まで: 当該銀行及びその特定子会社以外の子会社。 -/
@[provision "16_2/1/14", term "当該銀行又はその特定子会社以外の子会社" en "the bank or its subsidiaries other than specified subsidiary companies"]
def «当該銀行又はその特定子会社以外の子会社» (w : «第十六条の二の事実») («当該銀行» : Ref «民法».«人») :
    List (Ref «民法».«人») :=
  «当該銀行» :: («子会社の一覧» w.«to子会社の事実» «当該銀行»).filter
    (fun d => decide (¬ «特定子会社» w «当該銀行» d))

/-- 第十二号から第十四号まで: 当該銀行又はその特定子会社以外の子会社が、合算してその会社の基準議決権数を
超える議決権を保有している。 -/
@[provision "16_2/1/14", term "当該銀行又はその特定子会社以外の子会社が、合算してその基準議決権数を超える議決権を保有して"
    en "the bank or its subsidiaries other than specified subsidiary companies hold, in aggregate, voting rights exceeding the base number"]
def «特定子会社以外の子会社が合算して基準議決権数を超えて保有する» (w : «第十六条の二の事実»)
    («当該銀行» «当該会社» : Ref «民法».«人») : Prop :=
  «合算して基準議決権数を超える議決権を保有する» w.«to子会社の事実»
    («当該銀行又はその特定子会社以外の子会社» w «当該銀行») «当該会社»

instance (w : «第十六条の二の事実») (b c : Ref «民法».«人») :
    Decidable («特定子会社以外の子会社が合算して基準議決権数を超えて保有する» w b c) := by
  unfold «特定子会社以外の子会社が合算して基準議決権数を超えて保有する»; infer_instance

/-- 第十二号: 新たな事業分野を開拓する会社として内閣府令で定める会社（委任事項）。 -/
@[provision "16_2/1/12", term "新たな事業分野を開拓する会社として内閣府令で定める会社"
    en "company specified by Cabinet Office Order as developing new business fields" status "delegated"]
def «新たな事業分野を開拓する会社» («判断の日» : Date) (w : «第十六条の二の事実») («当該銀行» c : Ref «民法».«人») :
    Prop :=
  w.«新たな事業分野を開拓する会社として内閣府令で定める会社に該当する» «当該銀行» c «判断の日» = true

instance (d : Date) (w : «第十六条の二の事実») (b c : Ref «民法».«人») :
    Decidable («新たな事業分野を開拓する会社» d w b c) := by
  unfold «新たな事業分野を開拓する会社»; infer_instance

/-- 第一項第十二号: 新たな事業分野を開拓する会社として内閣府令で定める会社（当該銀行又はその特定子会社
以外の子会社が、合算してその基準議決権数を超える議決権を保有していないものに限る。）。 -/
@[provision "16_2/1/12", term "新たな事業分野を開拓する会社として内閣府令で定める会社（当該銀行又はその子会社のうち前号に掲げる会社で内閣府令で定めるもの（次号及び第十四号並びに第十六条の四第七項及び第八項において「特定子会社」という。）以外の子会社が、合算してその基準議決権数（同条第一項に規定する基準議決権数をいう。以下この条において同じ。）を超える議決権を保有していないものに限る。）"
    en "company developing new business fields specified by Cabinet Office Order (limited to one in which the bank and its non-specified subsidiaries do not hold, in aggregate, voting rights exceeding the base number)"]
def «第十六条の二第一項第十二号に掲げる会社» («判断の日» : Date) (w : «第十六条の二の事実») («当該銀行» «当該会社» : Ref «民法».«人») :
    Prop :=
  «新たな事業分野を開拓する会社» «判断の日» w «当該銀行» «当該会社» ∧
  ¬ «特定子会社以外の子会社が合算して基準議決権数を超えて保有する» w «当該銀行» «当該会社»

instance (d : Date) (w : «第十六条の二の事実») (b c : Ref «民法».«人») :
    Decidable («第十六条の二第一項第十二号に掲げる会社» d w b c) := by
  unfold «第十六条の二第一項第十二号に掲げる会社»; infer_instance

/-- 第十三号: 経営の向上に相当程度寄与すると認められる新たな事業活動を行う会社として内閣府令で定める会社
（委任事項）。 -/
@[provision "16_2/1/13", term "経営の向上に相当程度寄与すると認められる新たな事業活動を行う会社として内閣府令で定める会社"
    en "company specified by Cabinet Office Order as conducting new business activities contributing considerably to management improvement"
    status "delegated"]
def «経営の向上に寄与する新たな事業活動を行う会社» («判断の日» : Date) (w : «第十六条の二の事実») («当該銀行» c : Ref «民法».«人») : Prop :=
  w.«経営の向上に寄与する新たな事業活動を行う会社として内閣府令で定める会社に該当する» «当該銀行» c «判断の日» = true

instance (d : Date) (w : «第十六条の二の事実») (b c : Ref «民法».«人») :
    Decidable («経営の向上に寄与する新たな事業活動を行う会社» d w b c) := by
  unfold «経営の向上に寄与する新たな事業活動を行う会社»; infer_instance

/-- 第十三号括弧書: その事業に係る計画又は当該計画に基づく措置について内閣府令で定める要件に該当する
（委任事項）。 -/
@[provision "16_2/1/13", term "その事業に係る計画又は当該計画に基づく措置について内閣府令で定める要件に該当し" en "its business plan or the measures under the plan meet the requirements specified by Cabinet Office Order" status "delegated"]
def «計画又は措置が内閣府令で定める要件に該当する» («判断の日» : Date) (w : «第十六条の二の事実») («当該銀行» c : Ref «民法».«人») : Prop :=
  w.«事業に係る計画又は措置が内閣府令で定める要件に該当する» «当該銀行» c «判断の日» = true

instance (d : Date) (w : «第十六条の二の事実») (b c : Ref «民法».«人») :
    Decidable («計画又は措置が内閣府令で定める要件に該当する» d w b c) := by
  unfold «計画又は措置が内閣府令で定める要件に該当する»; infer_instance

/-- 第十三号括弧書: 特別事業再生会社（第十三号の会社のうち、その事業に係る計画又は当該計画に基づく措置に
ついて内閣府令で定める要件に該当しない会社）。 -/
@[provision "16_2/1/13", term "その事業に係る計画又は当該計画に基づく措置について内閣府令で定める要件に該当しない会社（第十六条の四第一項及び第七項において「特別事業再生会社」という"
    en "special business revitalization company"]
def «特別事業再生会社» («判断の日» : Date) (w : «第十六条の二の事実») («当該銀行» c : Ref «民法».«人») : Prop :=
  «経営の向上に寄与する新たな事業活動を行う会社» «判断の日» w «当該銀行» c ∧
  ¬ «計画又は措置が内閣府令で定める要件に該当する» «判断の日» w «当該銀行» c

instance (d : Date) (w : «第十六条の二の事実») (b c : Ref «民法».«人») : Decidable («特別事業再生会社» d w b c) := by
  unfold «特別事業再生会社»; infer_instance

/-- 第一項第十三号: 経営の向上に相当程度寄与すると認められる新たな事業活動を行う会社として内閣府令で
定める会社（特別事業再生会社にあつては、当該銀行又はその特定子会社以外の子会社が、合算してその基準
議決権数を超える議決権を保有していないものに限る。）。 -/
@[provision "16_2/1/13", term "経営の向上に相当程度寄与すると認められる新たな事業活動を行う会社として内閣府令で定める会社（その事業に係る計画又は当該計画に基づく措置について内閣府令で定める要件に該当しない会社（第十六条の四第一項及び第七項において「特別事業再生会社」という。）にあつては、当該銀行又はその特定子会社以外の子会社が、合算してその基準議決権数を超える議決権を保有していないものに限る。）"
    en "company conducting new business activities contributing to management improvement specified by Cabinet Office Order (for a special business revitalization company, limited to one in which the bank and its non-specified subsidiaries do not hold voting rights exceeding the base number)"]
def «第十六条の二第一項第十三号に掲げる会社» («判断の日» : Date) (w : «第十六条の二の事実») («当該銀行» «当該会社» : Ref «民法».«人») :
    Prop :=
  «経営の向上に寄与する新たな事業活動を行う会社» «判断の日» w «当該銀行» «当該会社» ∧
  («特別事業再生会社» «判断の日» w «当該銀行» «当該会社» →
    ¬ «特定子会社以外の子会社が合算して基準議決権数を超えて保有する» w «当該銀行» «当該会社»)

instance (d : Date) (w : «第十六条の二の事実») (b c : Ref «民法».«人») :
    Decidable («第十六条の二第一項第十三号に掲げる会社» d w b c) := by
  unfold «第十六条の二第一項第十三号に掲げる会社»; infer_instance

/-- 第十四号: 地域の活性化に資すると認められる事業活動を行う会社として内閣府令で定める会社（委任事項）。 -/
@[provision "16_2/1/14", term "地域の活性化に資すると認められる事業活動を行う会社として内閣府令で定める会社"
    en "company specified by Cabinet Office Order as conducting business activities contributing to regional revitalization"
    status "delegated"]
def «地域の活性化に資する事業活動を行う会社» («判断の日» : Date) (w : «第十六条の二の事実») («当該銀行» c : Ref «民法».«人») : Prop :=
  w.«地域の活性化に資する事業活動を行う会社として内閣府令で定める会社に該当する» «当該銀行» c «判断の日» = true

instance (d : Date) (w : «第十六条の二の事実») (b c : Ref «民法».«人») :
    Decidable («地域の活性化に資する事業活動を行う会社» d w b c) := by
  unfold «地域の活性化に資する事業活動を行う会社»; infer_instance

/-- 第一項第十四号: 地域の活性化に資すると認められる事業活動を行う会社として内閣府令で定める会社（当該
銀行又はその特定子会社以外の子会社が、合算してその基準議決権数を超える議決権を保有していないものに
限る。）。 -/
@[provision "16_2/1/14", term "地域の活性化に資すると認められる事業活動を行う会社として内閣府令で定める会社（当該銀行又はその特定子会社以外の子会社が、合算してその基準議決権数を超える議決権を保有していないものに限る。）"
    en "company conducting business activities contributing to regional revitalization specified by Cabinet Office Order (limited to one in which the bank and its non-specified subsidiaries do not hold voting rights exceeding the base number)"]
def «第十六条の二第一項第十四号に掲げる会社» («判断の日» : Date) (w : «第十六条の二の事実») («当該銀行» «当該会社» : Ref «民法».«人») :
    Prop :=
  «地域の活性化に資する事業活動を行う会社» «判断の日» w «当該銀行» «当該会社» ∧
  ¬ «特定子会社以外の子会社が合算して基準議決権数を超えて保有する» w «当該銀行» «当該会社»

instance (d : Date) (w : «第十六条の二の事実») (b c : Ref «民法».«人») :
    Decidable («第十六条の二第一項第十四号に掲げる会社» d w b c) := by
  unfold «第十六条の二第一項第十四号に掲げる会社»; infer_instance

/-- 第一項第一号から第十四号まで（第十五号の「前各号に掲げる会社」）: その会社がそのいずれかに掲げる会社である。 -/
@[provision "16_2/1/15", term "前各号に掲げる会社" en "companies listed in the preceding items"]
def «第十六条の二第一項第一号から第十四号までに掲げる会社» («判断の日» : Date) (w : «第十六条の二の事実»)
    («当該銀行» «当該会社» : Ref «民法».«人») : Prop :=
  «第十六条の二第一項第一号に掲げる会社» w.«to銀行の事実» «当該会社» ∨ «長期信用銀行» w «当該会社» ∨
  «資金移動専門会社» w «当該銀行» «当該会社» ∨ «証券専門会社» w «当該銀行» «当該会社» ∨
  «証券仲介専門会社» w «当該銀行» «当該会社» ∨
  «第十六条の二第一項第四号の二に掲げる会社» w «当該銀行» «当該会社» ∨ «保険会社» w «当該会社» ∨
  «少額短期保険業者» w «当該会社» ∨ «信託専門会社» w «当該会社» ∨
  «第十六条の二第一項第七号に掲げる会社» w «当該会社» ∨ «第十六条の二第一項第八号に掲げる会社» w «当該会社» ∨
  «第十六条の二第一項第九号に掲げる会社» w «当該会社» ∨ «第十六条の二第一項第十号に掲げる会社» w «当該会社» ∨
  «第十六条の二第一項第十一号に掲げる会社» w «当該銀行» «当該会社» ∨
  «第十六条の二第一項第十二号に掲げる会社» «判断の日» w «当該銀行» «当該会社» ∨
  «第十六条の二第一項第十三号に掲げる会社» «判断の日» w «当該銀行» «当該会社» ∨
  «第十六条の二第一項第十四号に掲げる会社» «判断の日» w «当該銀行» «当該会社»

instance (d : Date) (w : «第十六条の二の事実») (b c : Ref «民法».«人») :
    Decidable («第十六条の二第一項第一号から第十四号までに掲げる会社» d w b c) := by
  unfold «第十六条の二第一項第一号から第十四号までに掲げる会社»; infer_instance

/-- 第十五号: 情報通信技術その他の技術を活用した当該銀行の営む銀行業の高度化若しくは当該銀行の利用者の
利便の向上に資する業務若しくは地域の活性化、産業の生産性の向上その他の持続可能な社会の構築に資する業務
又はこれらに資すると見込まれる業務を営む（判断を要する事項）。 -/
@[provision "16_2/1/15", term "情報通信技術その他の技術を活用した当該銀行の営む銀行業の高度化若しくは当該銀行の利用者の利便の向上に資する業務若しくは地域の活性化、産業の生産性の向上その他の持続可能な社会の構築に資する業務又はこれらに資すると見込まれる業務を営む" en "conducts business contributing to the advancement of banking, user convenience, regional revitalization, productivity or a sustainable society, or business expected to so contribute" status "open"]
def «銀行業の高度化等に資する業務を営む» (w : «第十六条の二の事実») («当該銀行» «当該会社» : Ref «民法».«人») :
    Prop :=
  w.«銀行業の高度化等に資する業務を営む» «当該銀行» «当該会社» = true

instance (w : «第十六条の二の事実») (b c : Ref «民法».«人») :
    Decidable («銀行業の高度化等に資する業務を営む» w b c) := by
  unfold «銀行業の高度化等に資する業務を営む»; infer_instance

/-- 第一項第十五号: 前各号に掲げる会社のほか、銀行業の高度化等に資する業務を営む会社。 -/
@[provision "16_2/1/15", term "前各号に掲げる会社のほか、情報通信技術その他の技術を活用した当該銀行の営む銀行業の高度化若しくは当該銀行の利用者の利便の向上に資する業務若しくは地域の活性化、産業の生産性の向上その他の持続可能な社会の構築に資する業務又はこれらに資すると見込まれる業務を営む会社"
    en "company, other than those listed in the preceding items, conducting business contributing to the advancement of banking or a sustainable society"]
def «第十六条の二第一項第十五号に掲げる会社» («判断の日» : Date) (w : «第十六条の二の事実») («当該銀行» «当該会社» : Ref «民法».«人») :
    Prop :=
  unless' («銀行業の高度化等に資する業務を営む» w «当該銀行» «当該会社»)
    («第十六条の二第一項第一号から第十四号までに掲げる会社» «判断の日» w «当該銀行» «当該会社»)

instance (d : Date) (w : «第十六条の二の事実») (b c : Ref «民法».«人») :
    Decidable («第十六条の二第一項第十五号に掲げる会社» d w b c) := by
  unfold «第十六条の二第一項第十五号に掲げる会社»; infer_instance

/-- 第十六号: 持株会社で内閣府令で定めるもの（委任事項）。 -/
@[provision "16_2/1/16", term "持株会社で内閣府令で定めるもの"
    en "holding company specified by Cabinet Office Ordinance" status "delegated"]
def «第十六号の内閣府令で定める持株会社» (w : «第十六条の二の事実») («当該銀行» c : Ref «民法».«人») : Prop :=
  w.«第十六号の内閣府令で定める持株会社に該当する» «当該銀行» c = true

instance (w : «第十六条の二の事実») (b c : Ref «民法».«人») :
    Decidable («第十六号の内閣府令で定める持株会社» w b c) := by
  unfold «第十六号の内閣府令で定める持株会社»; infer_instance

/-- 第十六号: 持株会社（当該持株会社になることを予定している会社を含む。）であつて、内閣府令で定めるもの。 -/
@[provision "16_2/1/16", term "持株会社で内閣府令で定めるもの（当該持株会社になることを予定している会社を含む。）"
    en "holding company specified by Cabinet Office Ordinance (including a company planning to become such a holding company)"]
def «第十六条の二第一項第十六号の持株会社の形態» (w : «第十六条の二の事実») («当該銀行» c : Ref «民法».«人») : Prop :=
  («持株会社» w.«to持株会社の事実» c ∨ w.«持株会社になることを予定している» c = true) ∧
  «第十六号の内閣府令で定める持株会社» w «当該銀行» c

instance (w : «第十六条の二の事実») (b c : Ref «民法».«人») :
    Decidable («第十六条の二第一項第十六号の持株会社の形態» w b c) := by
  unfold «第十六条の二第一項第十六号の持株会社の形態»; infer_instance

/-- 第十七号: 外国の会社であつて、持株会社と同種のもの又は持株会社に類似するもの（当該会社になることを
予定している会社を含み、前号に掲げる会社の形態に当たるものを除く。）の形態に当たる（子会社の範囲の要件を
除く。）。 -/
@[provision "16_2/1/17", term "外国の会社であつて、持株会社と同種のもの又は持株会社に類似するもの（当該会社になることを予定している会社を含み、前号に掲げる会社に該当するものを除く。）"
    en "foreign company of the same kind as or similar to a holding company (including one planning to become such a company and excluding item (xvi) companies)"]
def «第十六条の二第一項第十七号の外国の会社の形態» (w : «第十六条の二の事実») («当該銀行» c : Ref «民法».«人») : Prop :=
  unless'
    («外国の会社» w.«to人及び法人の事実» c ∧
      (w.«持株会社と同種のもの又は持株会社に類似するもの» c = true ∨
        w.«持株会社と同種又は類似のものになることを予定している» c = true))
    («第十六条の二第一項第十六号の持株会社の形態» w «当該銀行» c)

instance (w : «第十六条の二の事実») (b c : Ref «民法».«人») :
    Decidable («第十六条の二第一項第十七号の外国の会社の形態» w b c) := by
  unfold «第十六条の二第一項第十七号の外国の会社の形態»; infer_instance

/-- 第一項: その会社が当該銀行の子会社対象会社（次に掲げる会社）であるか。第十六号・第十七号の「子会社対象会社
のみを子会社とする」は子会社対象会社であることを再帰的に問うので、段階（子会社の連鎖の深さの上限）を設けて
計算する。第一号から第十五号までは会社であることを要する。 -/
@[provision "16_2/1", term "次に掲げる会社" en "the following companies"]
def «子会社対象会社であるか» («判断の日» : Date) (w : «第十六条の二の事実») («当該銀行» : Ref «民法».«人») («段階» : Nat)
    («当該会社» : Ref «民法».«人») : Bool :=
  match «段階» with
  | 0 =>
    decide («会社» w.«to人及び法人の事実» «当該会社» ∧
      («第十六条の二第一項第一号から第十四号までに掲げる会社» «判断の日» w «当該銀行» «当該会社» ∨
        «第十六条の二第一項第十五号に掲げる会社» «判断の日» w «当該銀行» «当該会社»))
  | n + 1 =>
    decide («会社» w.«to人及び法人の事実» «当該会社» ∧
      («第十六条の二第一項第一号から第十四号までに掲げる会社» «判断の日» w «当該銀行» «当該会社» ∨
        «第十六条の二第一項第十五号に掲げる会社» «判断の日» w «当該銀行» «当該会社»)) ||
      ((decide («第十六条の二第一項第十六号の持株会社の形態» w «当該銀行» «当該会社») ||
          decide («第十六条の二第一項第十七号の外国の会社の形態» w «当該銀行» «当該会社»)) &&
        («子会社の一覧» w.«to子会社の事実» «当該会社»).all
          (fun d => «子会社対象会社であるか» «判断の日» w «当該銀行» n d))

/-- 第一項: 「子会社対象会社」とは、次に掲げる会社をいう。その会社は当該銀行の子会社対象会社である
（子会社の子会社は子会社とみなされるので、連鎖の深さはその会社の子会社の数を超えない。）。 -/
@[provision "16_2/1", term "次に掲げる会社（以下この条及び次条第一項において「子会社対象会社」という"
    en "company eligible to be a subsidiary"]
def «子会社対象会社» («判断の日» : Date) (w : «第十六条の二の事実») («当該銀行» «当該会社» : Ref «民法».«人») : Prop :=
  «子会社対象会社であるか» «判断の日» w «当該銀行» ((«子会社の一覧» w.«to子会社の事実» «当該会社»).length + 1) «当該会社» = true

instance («判断の日» : Date) (w : «第十六条の二の事実») (b c : Ref «民法».«人») : Decidable («子会社対象会社» «判断の日» w b c) := by
  unfold «子会社対象会社»; infer_instance

/-- 第十六号・第十七号: 子会社対象会社のみを子会社とする。 -/
@[provision "16_2/1/16", term "子会社対象会社のみを子会社とする" en "holding only eligible subsidiary companies as subsidiaries"]
def «子会社対象会社のみを子会社とする» («判断の日» : Date) (w : «第十六条の二の事実») («当該銀行» «当該会社» : Ref «民法».«人») :
    Prop :=
  ∀ d ∈ «子会社の一覧» w.«to子会社の事実» «当該会社», «子会社対象会社» «判断の日» w «当該銀行» d

instance («判断の日» : Date) (w : «第十六条の二の事実») (b c : Ref «民法».«人») :
    Decidable («子会社対象会社のみを子会社とする» «判断の日» w b c) := by
  unfold «子会社対象会社のみを子会社とする»; infer_instance

/-- 第一項第十六号: 子会社対象会社のみを子会社とする持株会社で内閣府令で定めるもの（当該持株会社に
なることを予定している会社を含む。）。 -/
@[provision "16_2/1/16", term "子会社対象会社のみを子会社とする持株会社で内閣府令で定めるもの（当該持株会社になることを予定している会社を含む。）"
    en "holding company specified by Cabinet Office Ordinance holding only eligible subsidiary companies (including a company planning to become one)"]
def «第十六条の二第一項第十六号に掲げる会社» («判断の日» : Date) (w : «第十六条の二の事実») («当該銀行» «当該会社» : Ref «民法».«人») :
    Prop :=
  «第十六条の二第一項第十六号の持株会社の形態» w «当該銀行» «当該会社» ∧
  «子会社対象会社のみを子会社とする» «判断の日» w «当該銀行» «当該会社»

instance («判断の日» : Date) (w : «第十六条の二の事実») (b c : Ref «民法».«人») :
    Decidable («第十六条の二第一項第十六号に掲げる会社» «判断の日» w b c) := by
  unfold «第十六条の二第一項第十六号に掲げる会社»; infer_instance

/-- 第一項第十七号: 子会社対象会社のみを子会社とする外国の会社であつて、持株会社と同種のもの又は持株会社に
類似するもの（当該会社になることを予定している会社を含み、前号に掲げる会社に該当するものを除く。）。 -/
@[provision "16_2/1/17", term "子会社対象会社のみを子会社とする外国の会社であつて、持株会社と同種のもの又は持株会社に類似するもの（当該会社になることを予定している会社を含み、前号に掲げる会社に該当するものを除く。）"
    en "foreign company holding only eligible subsidiary companies that is of the same kind as or similar to a holding company"]
def «第十六条の二第一項第十七号に掲げる会社» («判断の日» : Date) (w : «第十六条の二の事実») («当該銀行» «当該会社» : Ref «民法».«人») :
    Prop :=
  «第十六条の二第一項第十七号の外国の会社の形態» w «当該銀行» «当該会社» ∧
  «子会社対象会社のみを子会社とする» «判断の日» w «当該銀行» «当該会社»

instance («判断の日» : Date) (w : «第十六条の二の事実») (b c : Ref «民法».«人») :
    Decidable («第十六条の二第一項第十七号に掲げる会社» «判断の日» w b c) := by
  unfold «第十六条の二第一項第十七号に掲げる会社»; infer_instance

/-! ## 第四項 子会社対象銀行等 -/

/-- 第四項括弧書: 従属業務又は銀行業に付随し、若しくは関連する業務として内閣府令で定めるものを専ら営む
会社。 -/
@[provision "16_2/4", term "従属業務（第二項第一号に規定する従属業務をいう。）又は銀行業に付随し、若しくは関連する業務として内閣府令で定めるものを専ら営む会社"
    en "company exclusively conducting subordinate business or business incidental or related to banking specified by Cabinet Office Ordinance"]
def «従属業務又は銀行業に付随する業務を専ら営む会社» (w : «第十六条の二の事実») (c : Ref «民法».«人») : Prop :=
  w.«営む業務» c ≠ [] ∧
  ∀ u ∈ w.«営む業務» c,
    «従属業務» w u ∨ w.«銀行業に付随し又は関連する業務として内閣府令で定めるものに該当する» u = true

instance (w : «第十六条の二の事実») (c : Ref «民法».«人») :
    Decidable («従属業務又は銀行業に付随する業務を専ら営む会社» w c) := by
  unfold «従属業務又は銀行業に付随する業務を専ら営む会社»; infer_instance

/-- 第四項: 第一項第一号から第十一号まで又は第十五号から第十七号までに掲げる会社である
（第十二号から第十四号までのみに掲げる会社は含まない。）。 -/
@[provision "16_2/4", term "第一項第一号から第十一号まで又は第十五号から第十七号までに掲げる会社"
    en "companies listed in items (i) to (xi) or items (xv) to (xvii) of paragraph 1"]
def «第十六条の二第一項第一号から第十一号まで又は第十五号から第十七号までに掲げる会社» («判断の日» : Date)
    (w : «第十六条の二の事実») («当該銀行» «当該会社» : Ref «民法».«人») : Prop :=
  «会社» w.«to人及び法人の事実» «当該会社» ∧
  («第十六条の二第一項第一号に掲げる会社» w.«to銀行の事実» «当該会社» ∨ «長期信用銀行» w «当該会社» ∨
    «資金移動専門会社» w «当該銀行» «当該会社» ∨ «証券専門会社» w «当該銀行» «当該会社» ∨
    «証券仲介専門会社» w «当該銀行» «当該会社» ∨
    «第十六条の二第一項第四号の二に掲げる会社» w «当該銀行» «当該会社» ∨ «保険会社» w «当該会社» ∨
    «少額短期保険業者» w «当該会社» ∨ «信託専門会社» w «当該会社» ∨
    «第十六条の二第一項第七号に掲げる会社» w «当該会社» ∨ «第十六条の二第一項第八号に掲げる会社» w «当該会社» ∨
    «第十六条の二第一項第九号に掲げる会社» w «当該会社» ∨ «第十六条の二第一項第十号に掲げる会社» w «当該会社» ∨
    «第十六条の二第一項第十一号に掲げる会社» w «当該銀行» «当該会社» ∨
    «第十六条の二第一項第十五号に掲げる会社» «判断の日» w «当該銀行» «当該会社» ∨
    «第十六条の二第一項第十六号に掲げる会社» «判断の日» w «当該銀行» «当該会社» ∨
    «第十六条の二第一項第十七号に掲げる会社» «判断の日» w «当該銀行» «当該会社»)

instance («判断の日» : Date) (w : «第十六条の二の事実») (b c : Ref «民法».«人») :
    Decidable («第十六条の二第一項第一号から第十一号まで又は第十五号から第十七号までに掲げる会社» «判断の日» w b c) := by
  unfold «第十六条の二第一項第一号から第十一号まで又は第十五号から第十七号までに掲げる会社»; infer_instance

/-- 第四項: 「子会社対象銀行等」とは、第一項第一号から第十一号まで又は第十五号から第十七号までに掲げる
会社（従属業務又は銀行業に付随し、若しくは関連する業務として内閣府令で定めるものを専ら営む会社を除く。）
をいう。 -/
@[provision "16_2/4", term "第一項第一号から第十一号まで又は第十五号から第十七号までに掲げる会社（従属業務（第二項第一号に規定する従属業務をいう。）又は銀行業に付随し、若しくは関連する業務として内閣府令で定めるものを専ら営む会社を除く。以下この条、第十六条の四第四項第一号、第五十三条第一項第三号及び第六十五条第六号において「子会社対象銀行等」という"
    en "banks, etc. eligible to be subsidiaries"]
def «子会社対象銀行等» («判断の日» : Date) (w : «第十六条の二の事実») («当該銀行» «当該会社» : Ref «民法».«人») : Prop :=
  unless' («第十六条の二第一項第一号から第十一号まで又は第十五号から第十七号までに掲げる会社» «判断の日» w «当該銀行» «当該会社»)
    («従属業務又は銀行業に付随する業務を専ら営む会社» w «当該会社»)

instance («判断の日» : Date) (w : «第十六条の二の事実») (b c : Ref «民法».«人») : Decidable («子会社対象銀行等» «判断の日» w b c) := by
  unfold «子会社対象銀行等»; infer_instance

/-- 第四項括弧書: 第一項第十五号に掲げる会社のうち内閣府令で定める会社（委任事項。当該銀行について問う。）。 -/
@[provision "16_2/4", term "内閣府令で定める会社" en "company specified by Cabinet Office Order" status "delegated"]
def «第四項の内閣府令で定める会社» (w : «第十六条の二の事実») («当該銀行» c : Ref «民法».«人») : Prop :=
  w.«第四項の内閣府令で定める会社に該当する» «当該銀行» c = true

instance (w : «第十六条の二の事実») (b c : Ref «民法».«人») : Decidable («第四項の内閣府令で定める会社» w b c) := by
  unfold «第四項の内閣府令で定める会社»; infer_instance

/-- 第四項括弧書: 第一項第十五号に掲げる会社（内閣府令で定める会社を除く。）。この会社については、
子会社としようとするときに代えて、当該銀行又はその子会社が合算してその基準議決権数を超える議決権を取得し、
又は保有しようとするときに認可を要する。 -/
@[provision "16_2/4", term "第一項第十五号に掲げる会社（内閣府令で定める会社を除く。）" en "item (xv) company (excluding companies specified by Cabinet Office Order)"]
def «基準議決権数で判断する第十五号に掲げる会社» («判断の日» : Date) (w : «第十六条の二の事実») («当該銀行» «当該会社» : Ref «民法».«人») :
    Prop :=
  «第十六条の二第一項第十五号に掲げる会社» «判断の日» w «当該銀行» «当該会社» ∧
  ¬ «第四項の内閣府令で定める会社» w «当該銀行» «当該会社»

instance («判断の日» : Date) (w : «第十六条の二の事実») (b c : Ref «民法».«人») :
    Decidable («基準議決権数で判断する第十五号に掲げる会社» «判断の日» w b c) := by
  unfold «基準議決権数で判断する第十五号に掲げる会社»; infer_instance

-- Kept as a placeholder: Art30 is not migrated; whether the authorization under Art30 is received is asked of the bank and the company.
-- PLACEHOLDER 356AC0000000059:30/1 «第三十条第一項から第三項までの規定による認可»
/-- 第四項: その会社について第三十条第一項から第三項までの規定により合併、会社分割又は事業の譲受けの認可を受ける
（同条が移行されるまでは入力）。 -/
@[provision "16_2/4", term "第三十条第一項から第三項まで" en "receives authorization for a merger, company split or business acquisition under Article 30(1) to (3)"]
def «第三十条第一項から第三項までの規定による認可» (w : «第十六条の二の事実») («当該銀行» «当該会社» : Ref «民法».«人») :
    Prop :=
  w.«第三十条第一項から第三項までの認可を受ける» «当該銀行» «当該会社» = true

instance (w : «第十六条の二の事実») (b c : Ref «民法».«人») :
    Decidable («第三十条第一項から第三項までの規定による認可» w b c) := by
  unfold «第三十条第一項から第三項までの規定による認可»; infer_instance

-- PLACEHOLDER 343AC0000000086:5/1 «金融機関の合併及び転換に関する法律第五条第一項の認可»
/-- 第四項: 金融機関の合併及び転換に関する法律第五条第一項の規定により合併の認可を受ける（同法が符号化
されるまでは入力）。 -/
@[provision "16_2/4", term "金融機関の合併及び転換に関する法律（昭和四十三年法律第八十六号）第五条第一項（認可）"
    en "authorization under Article 5(1) of the Act on Mergers and Conversions of Financial Institutions"
    status "external"]
def «合併転換法第五条第一項の認可» (w : «第十六条の二の事実») («当該銀行» «当該会社» : Ref «民法».«人») : Prop :=
  w.«合併転換法第五条第一項の認可を受ける» «当該銀行» «当該会社» = true

instance (w : «第十六条の二の事実») (b c : Ref «民法».«人») :
    Decidable («合併転換法第五条第一項の認可» w b c) := by
  unfold «合併転換法第五条第一項の認可»; infer_instance

/-- 第四項: 第三十条第一項から第三項まで又は金融機関の合併及び転換に関する法律第五条第一項の規定により
合併、会社分割又は事業の譲受けの認可を受ける場合。 -/
@[provision "16_2/4", term "第三十条第一項から第三項まで又は金融機関の合併及び転換に関する法律（昭和四十三年法律第八十六号）第五条第一項（認可）の規定により合併、会社分割又は事業の譲受けの認可を受ける場合"
    en "where authorization for a merger, company split or business acquisition is received under Article 30(1) to (3) or Article 5(1) of the Act on Mergers and Conversions of Financial Institutions"]
def «合併等の認可を受ける場合» (w : «第十六条の二の事実») («当該銀行» «当該会社» : Ref «民法».«人») : Prop :=
  «第三十条第一項から第三項までの規定による認可» w «当該銀行» «当該会社» ∨
  «合併転換法第五条第一項の認可» w «当該銀行» «当該会社»

instance (w : «第十六条の二の事実») (b c : Ref «民法».«人») :
    Decidable («合併等の認可を受ける場合» w b c) := by
  unfold «合併等の認可を受ける場合»; infer_instance

/-! ## 第三項・第五項・第十二項 事由による子会社化 -/

/-- 第三項・第十二項: その他内閣府令で定める事由（委任事項）。 -/
@[provision "16_2/3", term "内閣府令で定める事由" context "その他内閣府令で定める事由により" en "grounds specified by Cabinet Office Ordinance (main clause)" status "delegated"]
def «第一項を適用しない内閣府令で定める事由» (w : «第十六条の二の事実») («当該銀行» «当該会社» : Ref «民法».«人») :
    Prop :=
  w.«第一項を適用しない内閣府令で定める事由に該当する» «当該銀行» «当該会社» = true

instance (w : «第十六条の二の事実») (b c : Ref «民法».«人») :
    Decidable («第一項を適用しない内閣府令で定める事由» w b c) := by
  unfold «第一項を適用しない内閣府令で定める事由»; infer_instance

/-- 第三項・第十二項: 銀行又はその子会社の担保権の実行による株式等の取得、銀行又はその子会社による第一項
第十二号から第十四号までに掲げる会社の株式等の取得その他内閣府令で定める事由により子会社となつた。 -/
@[provision "16_2/3", term "銀行又はその子会社の担保権の実行による株式等の取得、銀行又はその子会社による同項第十二号から第十四号までに掲げる会社の株式等の取得その他内閣府令で定める事由"
    en "acquisition of shares, etc. through enforcement of a security interest, acquisition of shares, etc. of an item (xii) to (xiv) company, or other grounds specified by Cabinet Office Order"]
def «第十六条の二第三項の事由により子会社となつた» (w : «第十六条の二の事実»)
    («当該銀行» «当該会社» : Ref «民法».«人») : Prop :=
  w.«子会社となつた事由» «当該銀行» «当該会社» = .«担保権の実行による株式等の取得» ∨
  w.«子会社となつた事由» «当該銀行» «当該会社» = .«第十二号から第十四号までに掲げる会社の株式等の取得» ∨
  (w.«子会社となつた事由» «当該銀行» «当該会社» = .«その他の事由» ∧
    «第一項を適用しない内閣府令で定める事由» w «当該銀行» «当該会社»)

instance (w : «第十六条の二の事実») (b c : Ref «民法».«人») :
    Decidable («第十六条の二第三項の事由により子会社となつた» w b c) := by
  unfold «第十六条の二第三項の事由により子会社となつた»; infer_instance

/-- 第三項・第十二項ただし書括弧書: 当該銀行又はその子会社による同項第十二号から第十四号までに掲げる会社の
株式等の取得その他内閣府令で定める事由（措置を講ずる義務から除かれる事由）。 -/
@[provision "16_2/3", term "内閣府令で定める事由" context "その他内閣府令で定める事由を除く" en "grounds specified by Cabinet Office Order (proviso)" status "delegated"]
def «ただし書から除かれる内閣府令で定める事由» (w : «第十六条の二の事実») («当該銀行» «当該会社» : Ref «民法».«人») :
    Prop :=
  w.«ただし書から除かれる内閣府令で定める事由に該当する» «当該銀行» «当該会社» = true

instance (w : «第十六条の二の事実») (b c : Ref «民法».«人») :
    Decidable («ただし書から除かれる内閣府令で定める事由» w b c) := by
  unfold «ただし書から除かれる内閣府令で定める事由»; infer_instance

/-- 第三項・第十二項ただし書括弧書: 同項第十二号から第十四号までに掲げる会社の株式等の取得、又はその他の事由で
あつて内閣府令で定めるもの。 -/
@[provision "16_2/3", term "当該銀行又はその子会社による同項第十二号から第十四号までに掲げる会社の株式等の取得その他内閣府令で定める事由を除く"
    en "excluding acquisition by the bank or its subsidiary of shares, etc. of an item (xii) to (xiv) company or other grounds specified by Cabinet Office Order"]
def «ただし書から除かれる事由» (w : «第十六条の二の事実») («当該銀行» «当該会社» : Ref «民法».«人») : Prop :=
  w.«子会社となつた事由» «当該銀行» «当該会社» = .«第十二号から第十四号までに掲げる会社の株式等の取得» ∨
  (w.«子会社となつた事由» «当該銀行» «当該会社» = .«その他の事由» ∧
    «ただし書から除かれる内閣府令で定める事由» w «当該銀行» «当該会社»)

instance (w : «第十六条の二の事実») (b c : Ref «民法».«人») : Decidable («ただし書から除かれる事由» w b c) := by
  unfold «ただし書から除かれる事由»; infer_instance

/-- 第三項本文: 第一項の規定は、子会社対象会社以外の国内の会社が、第三項の事由により当該銀行の子会社と
なる場合には、適用しない。 -/
@[provision "16_2/3", term "第一項の規定は、子会社対象会社以外の国内の会社が、銀行又はその子会社の担保権の実行による株式等の取得、銀行又はその子会社による同項第十二号から第十四号までに掲げる会社の株式等の取得その他内閣府令で定める事由により当該銀行の子会社となる場合には、適用しない"
    en "paragraph 1 does not apply where a domestic company other than an eligible subsidiary company becomes a subsidiary of the bank on those grounds"]
def «第十六条の二第三項により第一項を適用しない» («判断の日» : Date) (w : «第十六条の二の事実») («当該銀行» «当該会社» : Ref «民法».«人») :
    Prop :=
  «国内の会社» w.«to人及び法人の事実» «当該会社» ∧ ¬ «子会社対象会社» «判断の日» w «当該銀行» «当該会社» ∧
  «子会社» w.«to子会社の事実» «当該銀行» «当該会社» ∧
  «第十六条の二第三項の事由により子会社となつた» w «当該銀行» «当該会社»

instance («判断の日» : Date) (w : «第十六条の二の事実») (b c : Ref «民法».«人») :
    Decidable («第十六条の二第三項により第一項を適用しない» «判断の日» w b c) := by
  unfold «第十六条の二第三項により第一項を適用しない»; infer_instance

/-- 第三項ただし書: 当該銀行は、その子会社となつた会社が当該事由（第十二号から第十四号までに掲げる会社の
株式等の取得その他内閣府令で定める事由を除く。）の生じた日から一年を経過する日までに子会社でなくなるよう、
所要の措置を講じなければならない。義務は銀行が負い、特定の者に対して負うものではない。 -/
@[provision "16_2/3", term "ただし、当該銀行は、その子会社となつた会社が当該事由（当該銀行又はその子会社による同項第十二号から第十四号までに掲げる会社の株式等の取得その他内閣府令で定める事由を除く。）の生じた日から一年を経過する日までに子会社でなくなるよう、所要の措置を講じなければならない"
    en "however, the bank must take the necessary measures so that the company ceases to be its subsidiary within one year from the day on which the ground arose"]
def «第十六条の二第三項ただし書の措置義務» (w : «第十六条の二の事実») («当該銀行» «当該会社» : Ref «民法».«人») :
    Option (Duty «民法».«人» «国家行政組織法».«行政機関») :=
  match w.«子会社となつた日» «当該銀行» «当該会社» with
  | some d =>
    if «銀行» w.«to銀行の事実» «当該銀行» ∧ «第十六条の二第三項により第一項を適用しない» d w «当該銀行» «当該会社» ∧
        ¬ «ただし書から除かれる事由» w «当該銀行» «当該会社» then
      some { obligor := .person «当該銀行», owedTo := .none, deadline := .between d («民法».«期間の末日» { «期間» := .years 1, «期間の初日» := d, «午前零時から始まる» := false }) }
    else none
  | none => none

/-- 第三項ただし書の義務を満たす: 一年を経過する日までに子会社でなくなつた。 -/
@[provision "16_2/3"]
def «第十六条の二第三項ただし書の措置義務を満たす» (w : «第十六条の二の事実») («当該銀行» «当該会社» : Ref «民法».«人») :
    Prop :=
  ∀ d ∈ («第十六条の二第三項ただし書の措置義務» w «当該銀行» «当該会社»).toList,
    ∃ e ∈ (w.«子会社でなくなつた日» «当該銀行» «当該会社»).toList, d.deadline.metBy e false = true

instance (w : «第十六条の二の事実») (b c : Ref «民法».«人») :
    Decidable («第十六条の二第三項ただし書の措置義務を満たす» w b c) := by
  unfold «第十六条の二第三項ただし書の措置義務を満たす»; infer_instance

/-- 第五項: 銀行又はその子会社の担保権の実行による株式等の取得その他の内閣府令で定める事由（委任事項）。 -/
@[provision "16_2/5", term "内閣府令で定める事由" en "grounds specified by Cabinet Office Order" status "delegated"]
def «第五項の内閣府令で定める事由» (w : «第十六条の二の事実») («当該銀行» «当該会社» : Ref «民法».«人») : Prop :=
  w.«第五項の内閣府令で定める事由に該当する» «当該銀行» «当該会社» = true

instance (w : «第十六条の二の事実») (b c : Ref «民法».«人») :
    Decidable («第五項の内閣府令で定める事由» w b c) := by
  unfold «第五項の内閣府令で定める事由»; infer_instance

/-- 第五項: 銀行又はその子会社の担保権の実行による株式等の取得、又はその他の内閣府令で定める事由。 -/
@[provision "16_2/5", term "銀行又はその子会社の担保権の実行による株式等の取得その他の内閣府令で定める事由"
    en "acquisition of shares, etc. through enforcement of a security interest by the bank or its subsidiary or other grounds specified by Cabinet Office Order"]
def «第十六条の二第五項の事由» (w : «第十六条の二の事実») («当該銀行» «当該会社» : Ref «民法».«人») : Prop :=
  w.«子会社となつた事由» «当該銀行» «当該会社» = .«担保権の実行による株式等の取得» ∨
  «第五項の内閣府令で定める事由» w «当該銀行» «当該会社»

instance (w : «第十六条の二の事実») (b c : Ref «民法».«人») : Decidable («第十六条の二第五項の事由» w b c) := by
  unfold «第十六条の二第五項の事由»; infer_instance

/-- 第五項: 前項の規定は、子会社対象銀行等が第五項の事由により当該銀行の子会社（第一項第十五号に掲げる会社
（前項の内閣府令で定める会社を除く。）にあつては、当該銀行又はその子会社が合算してその基準議決権数を超える
議決権を保有する会社）となる場合には、適用しない。 -/
@[provision "16_2/5", term "前項の規定は、子会社対象銀行等が、銀行又はその子会社の担保権の実行による株式等の取得その他の内閣府令で定める事由により当該銀行の子会社（第一項第十五号に掲げる会社（前項に規定する内閣府令で定める会社を除く。）にあつては、当該銀行又はその子会社が、合算してその基準議決権数を超える議決権を保有する会社。以下この項において同じ。）となる場合には、適用しない"
    en "the preceding paragraph does not apply where an eligible bank, etc. becomes a subsidiary of the bank on those grounds"]
def «第十六条の二第五項により第四項を適用しない» («判断の日» : Date) (w : «第十六条の二の事実») («当該銀行» «当該会社» : Ref «民法».«人») :
    Prop :=
  «子会社対象銀行等» «判断の日» w «当該銀行» «当該会社» ∧ «第十六条の二第五項の事由» w «当該銀行» «当該会社» ∧
  (if «基準議決権数で判断する第十五号に掲げる会社» «判断の日» w «当該銀行» «当該会社» then
    «合算して基準議決権数を超える議決権を保有する» w.«to子会社の事実»
      («当該銀行又はその子会社» w.«to子会社の事実» «当該銀行») «当該会社»
  else «子会社» w.«to子会社の事実» «当該銀行» «当該会社»)

instance («判断の日» : Date) (w : «第十六条の二の事実») (b c : Ref «民法».«人») :
    Decidable («第十六条の二第五項により第四項を適用しない» «判断の日» w b c) := by
  unfold «第十六条の二第五項により第四項を適用しない»; infer_instance

/-- 第五項ただし書: 当該銀行は、その子会社となつた子会社対象銀行等を引き続き子会社とすることについて内閣
総理大臣の認可を受けた場合を除き、当該子会社対象銀行等が当該事由の生じた日から一年を経過する日までに子会社
でなくなるよう、所要の措置を講じなければならない。義務は銀行が負い、特定の者に対して負うものではない。 -/
@[provision "16_2/5", term "ただし、当該銀行は、その子会社となつた子会社対象銀行等を引き続き子会社とすることについて内閣総理大臣の認可を受けた場合を除き、当該子会社対象銀行等が当該事由の生じた日から一年を経過する日までに子会社でなくなるよう、所要の措置を講じなければならない"
    en "however, unless authorized to keep it, the bank must take the necessary measures so that the eligible bank, etc. ceases to be its subsidiary within one year"]
def «第十六条の二第五項ただし書の措置義務» (w : «第十六条の二の事実») («当該銀行» «当該会社» : Ref «民法».«人») :
    Option (Duty «民法».«人» «国家行政組織法».«行政機関») :=
  match w.«子会社となつた日» «当該銀行» «当該会社» with
  | some d =>
    if «銀行» w.«to銀行の事実» «当該銀行» ∧ «第十六条の二第五項により第四項を適用しない» d w «当該銀行» «当該会社» ∧
        ¬ w.«第五項ただし書の認可を受けた» «当該銀行» «当該会社» = true then
      some { obligor := .person «当該銀行», owedTo := .none, deadline := .between d («民法».«期間の末日» { «期間» := .years 1, «期間の初日» := d, «午前零時から始まる» := false }) }
    else none
  | none => none

/-- 第五項ただし書の義務を満たす: 一年を経過する日までに子会社（第十五号に掲げる会社にあつては、基準議決権数を
超える議決権を保有する会社）でなくなつた。 -/
@[provision "16_2/5"]
def «第十六条の二第五項ただし書の措置義務を満たす» (w : «第十六条の二の事実») («当該銀行» «当該会社» : Ref «民法».«人») :
    Prop :=
  ∀ «子会社となつた日» ∈ (w.«子会社となつた日» «当該銀行» «当該会社»).toList,
  ∀ d ∈ («第十六条の二第五項ただし書の措置義務» w «当該銀行» «当該会社»).toList,
    ∃ e ∈ (if «基準議決権数で判断する第十五号に掲げる会社» «子会社となつた日» w «当該銀行» «当該会社» then
        w.«基準議決権数を超える議決権を保有する会社でなくなつた日» «当該銀行» «当該会社»
      else w.«子会社でなくなつた日» «当該銀行» «当該会社»).toList,
      d.deadline.metBy e false = true

instance (w : «第十六条の二の事実») (b c : Ref «民法».«人») :
    Decidable («第十六条の二第五項ただし書の措置義務を満たす» w b c) := by
  unfold «第十六条の二第五項ただし書の措置義務を満たす»; infer_instance

/-! ## 第四項 認可 -/

/-- 第四項: 銀行は、子会社対象銀行等を子会社としようとするとき（第一項第十五号に掲げる会社（内閣府令で定める
会社を除く。）にあつては、当該銀行又はその子会社が、合算してその基準議決権数を超える議決権を取得し、又は
保有しようとするとき）は、第三十条第一項から第三項まで又は金融機関の合併及び転換に関する法律第五条第一項の
規定により合併、会社分割又は事業の譲受けの認可を受ける場合を除き、あらかじめ、内閣総理大臣の認可を受け
なければならない。義務は銀行が負い、この認可の権限を行う行政機関（第五十九条）に対して負う。 -/
@[provision "16_2/4", term "銀行は、第一項第一号から第十一号まで又は第十五号から第十七号までに掲げる会社（従属業務（第二項第一号に規定する従属業務をいう。）又は銀行業に付随し、若しくは関連する業務として内閣府令で定めるものを専ら営む会社を除く。以下この条、第十六条の四第四項第一号、第五十三条第一項第三号及び第六十五条第六号において「子会社対象銀行等」という。）を子会社としようとするとき（第一項第十五号に掲げる会社（内閣府令で定める会社を除く。）にあつては、当該銀行又はその子会社が、合算してその基準議決権数を超える議決権を取得し、又は保有しようとするとき）は、第三十条第一項から第三項まで又は金融機関の合併及び転換に関する法律（昭和四十三年法律第八十六号）第五条第一項（認可）の規定により合併、会社分割又は事業の譲受けの認可を受ける場合を除き、あらかじめ、内閣総理大臣の認可を受けなければならない"
    en "a bank intending to make an eligible bank, etc. its subsidiary must obtain the authorization of the Prime Minister in advance"]
def «第十六条の二第四項の認可を受ける義務» (w : «第十六条の二の事実») («当該銀行» «当該会社» : Ref «民法».«人») :
    Option (Duty «民法».«人» «国家行政組織法».«行政機関») :=
  match (w.«子会社としようとする日» «当該銀行» «当該会社»).orElse
      (fun _ => w.«基準議決権数を超える議決権を取得し又は保有しようとする日» «当該銀行» «当該会社») with
  | some «判断の日» =>
    if «銀行» w.«to銀行の事実» «当該銀行» ∧ «子会社対象銀行等» «判断の日» w «当該銀行» «当該会社» ∧
        ¬ «合併等の認可を受ける場合» w «当該銀行» «当該会社» ∧
        ¬ «第十六条の二第五項により第四項を適用しない» «判断の日» w «当該銀行» «当該会社» then
      (if «基準議決権数で判断する第十五号に掲げる会社» «判断の日» w «当該銀行» «当該会社» then
        w.«基準議決権数を超える議決権を取得し又は保有しようとする日» «当該銀行» «当該会社»
      else w.«子会社としようとする日» «当該銀行» «当該会社»).map fun d =>
        { obligor := .person «当該銀行»
          owedTo := .organ («権限を行う行政機関» w.«to権限の委任の事実» «第十六条の二第四項の認可の権限» «当該銀行»)
          deadline := Deadline.inAdvanceOf d }
    else none
  | none => none

/-- 第四項（第七項・第十三項において準用する場合を含む。）の義務を満たす: その義務の期限（`«期限»`、義務がなければ
none）までに、あらかじめ認可を受けた。 -/
@[provision "16_2/4"]
def «認可の義務を満たす» («期限» : Option Deadline)
    (w : «第十六条の二の事実») («当該銀行» «当該会社» : Ref «民法».«人») : Prop :=
  ∀ d ∈ «期限».toList,
    ∃ e ∈ (w.«第四項の認可を受けた日» «当該銀行» «当該会社»).toList, d.metBy e false = true

instance («期限» : Option Deadline) (w : «第十六条の二の事実»)
    (b c : Ref «民法».«人») : Decidable («認可の義務を満たす» «期限» w b c) := by
  unfold «認可の義務を満たす»; infer_instance

/-! ## 第六項 子会社対象外国会社・外国特定金融関連業務会社 -/

/-- 第六項第一号: 特例持株会社（持株会社であつて、子会社対象会社を子会社としているもの）。 -/
@[provision "16_2/6/1", term "持株会社（子会社対象会社を子会社としている会社に限る。第十六条の四第一項において「特例持株会社」という"
    en "special holding company"]
def «特例持株会社» («判断の日» : Date) (w : «第十六条の二の事実») («当該銀行» «当該会社» : Ref «民法».«人») : Prop :=
  «持株会社» w.«to持株会社の事実» «当該会社» ∧
  ∃ e ∈ «子会社の一覧» w.«to子会社の事実» «当該会社», «子会社対象会社» «判断の日» w «当該銀行» e

instance («判断の日» : Date) (w : «第十六条の二の事実») (b d : Ref «民法».«人») : Decidable («特例持株会社» «判断の日» w b d) := by
  unfold «特例持株会社»; infer_instance

/-- 第六項第一号・第九項第一号: 第一項第七号から第十一号まで及び第十五号に掲げる会社（第十一号及び第十五号に
掲げる会社にあつては、外国の会社に限る。）。 -/
@[provision "16_2/6/1", term "第一項第七号から第十一号まで及び第十五号に掲げる会社（同項第十一号及び第十五号に掲げる会社にあつては、外国の会社に限る。）"
    en "companies listed in items (vii) to (xi) and (xv) of paragraph 1 (limited to foreign companies for items (xi) and (xv))"]
def «第十六条の二第一項第七号から第十一号まで及び第十五号に掲げる外国の会社等» («判断の日» : Date) (w : «第十六条の二の事実»)
    («当該銀行» «当該会社» : Ref «民法».«人») : Prop :=
  «第十六条の二第一項第七号に掲げる会社» w «当該会社» ∨ «第十六条の二第一項第八号に掲げる会社» w «当該会社» ∨
  «第十六条の二第一項第九号に掲げる会社» w «当該会社» ∨ «第十六条の二第一項第十号に掲げる会社» w «当該会社» ∨
  («外国の会社» w.«to人及び法人の事実» «当該会社» ∧
    («第十六条の二第一項第十一号に掲げる会社» w «当該銀行» «当該会社» ∨
      «第十六条の二第一項第十五号に掲げる会社» «判断の日» w «当該銀行» «当該会社»))

instance («判断の日» : Date) (w : «第十六条の二の事実») (b d : Ref «民法».«人») :
    Decidable («第十六条の二第一項第七号から第十一号まで及び第十五号に掲げる外国の会社等» «判断の日» w b d) := by
  unfold «第十六条の二第一項第七号から第十一号まで及び第十五号に掲げる外国の会社等»; infer_instance

/-- 第六項第一号: 「子会社対象外国会社」とは、第一項第七号から第十一号まで及び第十五号に掲げる会社（同項
第十一号及び第十五号に掲げる会社にあつては、外国の会社に限る。）、特例持株会社又は外国の会社であつて持株
会社と同種のもの若しくは持株会社に類似するもの（子会社対象会社を子会社としているものに限り、持株会社を
除く。）をいう。 -/
@[provision "16_2/6/1", term "子会社対象外国会社（第一項第七号から第十一号まで及び第十五号に掲げる会社（同項第十一号及び第十五号に掲げる会社にあつては、外国の会社に限る。）、持株会社（子会社対象会社を子会社としている会社に限る。第十六条の四第一項において「特例持株会社」という。）又は外国の会社であつて持株会社と同種のもの若しくは持株会社に類似するもの（子会社対象会社を子会社としているものに限り、持株会社を除く。）をいう。以下この条において同じ。）"
    en "eligible foreign subsidiary company"]
def «子会社対象外国会社» («判断の日» : Date) (w : «第十六条の二の事実») («当該銀行» «当該会社» : Ref «民法».«人») : Prop :=
  «第十六条の二第一項第七号から第十一号まで及び第十五号に掲げる外国の会社等» «判断の日» w «当該銀行» «当該会社» ∨
  «特例持株会社» «判断の日» w «当該銀行» «当該会社» ∨
  (unless'
      («外国の会社» w.«to人及び法人の事実» «当該会社» ∧
        w.«持株会社と同種のもの又は持株会社に類似するもの» «当該会社» = true)
      («持株会社» w.«to持株会社の事実» «当該会社») ∧
    ∃ e ∈ «子会社の一覧» w.«to子会社の事実» «当該会社», «子会社対象会社» «判断の日» w «当該銀行» e)

instance («判断の日» : Date) (w : «第十六条の二の事実») (b d : Ref «民法».«人») : Decidable («子会社対象外国会社» «判断の日» w b d) := by
  unfold «子会社対象外国会社»; infer_instance

/-- 第六項第一号: 金融関連業務のうち内閣府令で定めるものを主として営む（委任事項）。 -/
@[provision "16_2/6/1", term "金融関連業務（第二項第二号に規定する金融関連業務をいう。第九項及び第五十二条の二十三において同じ。）のうち内閣府令で定めるものを主として営む" en "mainly conducts finance-related business specified by Cabinet Office Order" status "delegated"]
def «内閣府令で定める金融関連業務を主として営む» (w : «第十六条の二の事実») (c : Ref «民法».«人») : Prop :=
  w.«内閣府令で定める金融関連業務を主として営む» c = true

instance (w : «第十六条の二の事実») (c : Ref «民法».«人») :
    Decidable («内閣府令で定める金融関連業務を主として営む» w c) := by
  unfold «内閣府令で定める金融関連業務を主として営む»; infer_instance

/-- 第六項第一号: 「外国特定金融関連業務会社」とは、金融関連業務のうち内閣府令で定めるものを主として営む
外国の会社をいい、第一項第十一号に掲げる会社を除く。 -/
@[provision "16_2/6/1", term "外国特定金融関連業務会社（金融関連業務（第二項第二号に規定する金融関連業務をいう。第九項及び第五十二条の二十三において同じ。）のうち内閣府令で定めるものを主として営む外国の会社をいい、第一項第十一号に掲げる会社を除く。以下この条及び次条第一項において同じ。）"
    en "foreign specified finance-related company"]
def «外国特定金融関連業務会社» (w : «第十六条の二の事実») («当該銀行» «当該会社» : Ref «民法».«人») : Prop :=
  unless' («外国の会社» w.«to人及び法人の事実» «当該会社» ∧ «内閣府令で定める金融関連業務を主として営む» w «当該会社»)
    («第十六条の二第一項第十一号に掲げる会社» w «当該銀行» «当該会社»)

instance (w : «第十六条の二の事実») (b c : Ref «民法».«人») :
    Decidable («外国特定金融関連業務会社» w b c) := by
  unfold «外国特定金融関連業務会社»; infer_instance

/-- 子会社対象会社以外の外国の会社。 -/
@[provision "16_2/6", term "子会社対象会社以外の外国の会社" context "子会社対象会社以外の外国の会社が子会社となつた日" en "foreign company other than an eligible subsidiary company"]
def «子会社対象会社以外の外国の会社» («判断の日» : Date) (w : «第十六条の二の事実») («当該銀行» «当該会社» : Ref «民法».«人») :
    Prop :=
  «外国の会社» w.«to人及び法人の事実» «当該会社» ∧ ¬ «子会社対象会社» «判断の日» w «当該銀行» «当該会社»

instance («判断の日» : Date) (w : «第十六条の二の事実») (b c : Ref «民法».«人») :
    Decidable («子会社対象会社以外の外国の会社» «判断の日» w b c) := by
  unfold «子会社対象会社以外の外国の会社»; infer_instance

/-- 第六項第一号・第十一項: その会社を、当該銀行が現に子会社としている子会社対象外国会社又は外国特定金融関連
業務会社が子会社としている（当該銀行の子会社のうちに、その会社を子会社とする子会社対象外国会社又は外国特定
金融関連業務会社がある。）。 -/
@[provision "16_2/6/1", term "現に子会社対象会社以外の外国の会社を子会社としている子会社対象外国会社（第一項第七号から第十一号まで及び第十五号に掲げる会社（同項第十一号及び第十五号に掲げる会社にあつては、外国の会社に限る。）、持株会社（子会社対象会社を子会社としている会社に限る。第十六条の四第一項において「特例持株会社」という。）又は外国の会社であつて持株会社と同種のもの若しくは持株会社に類似するもの（子会社対象会社を子会社としているものに限り、持株会社を除く。）をいう。以下この条において同じ。）又は外国特定金融関連業務会社（金融関連業務（第二項第二号に規定する金融関連業務をいう。第九項及び第五十二条の二十三において同じ。）のうち内閣府令で定めるものを主として営む外国の会社をいい、第一項第十一号に掲げる会社を除く。以下この条及び次条第一項において同じ。）を子会社とすることにより子会社対象会社以外の外国の会社を子会社とする"
    en "makes a foreign company other than an eligible subsidiary company its subsidiary by holding an eligible foreign subsidiary company or foreign specified finance-related company that holds it"]
def «子会社対象外国会社等を通じて子会社とする» («判断の日» : Date) (w : «第十六条の二の事実») («当該銀行» «当該会社» : Ref «民法».«人») :
    Prop :=
  ∃ d ∈ «子会社の一覧» w.«to子会社の事実» «当該銀行», d ≠ «当該会社» ∧
    «子会社» w.«to子会社の事実» d «当該会社» ∧
    («子会社対象外国会社» «判断の日» w «当該銀行» d ∨ «外国特定金融関連業務会社» w «当該銀行» d)

instance («判断の日» : Date) (w : «第十六条の二の事実») (b c : Ref «民法».«人») :
    Decidable («子会社対象外国会社等を通じて子会社とする» «判断の日» w b c) := by
  unfold «子会社対象外国会社等を通じて子会社とする»; infer_instance

/-- 第六項第一号: 当該銀行が、現に子会社対象会社以外の外国の会社を子会社としている子会社対象外国会社又は
外国特定金融関連業務会社を子会社とすることにより子会社対象会社以外の外国の会社を子会社とする場合。 -/
@[provision "16_2/6/1", term "当該銀行が、現に子会社対象会社以外の外国の会社を子会社としている子会社対象外国会社（第一項第七号から第十一号まで及び第十五号に掲げる会社（同項第十一号及び第十五号に掲げる会社にあつては、外国の会社に限る。）、持株会社（子会社対象会社を子会社としている会社に限る。第十六条の四第一項において「特例持株会社」という。）又は外国の会社であつて持株会社と同種のもの若しくは持株会社に類似するもの（子会社対象会社を子会社としているものに限り、持株会社を除く。）をいう。以下この条において同じ。）又は外国特定金融関連業務会社（金融関連業務（第二項第二号に規定する金融関連業務をいう。第九項及び第五十二条の二十三において同じ。）のうち内閣府令で定めるものを主として営む外国の会社をいい、第一項第十一号に掲げる会社を除く。以下この条及び次条第一項において同じ。）を子会社とすることにより子会社対象会社以外の外国の会社を子会社とする場合"
    en "where the bank makes a foreign company other than an eligible subsidiary company its subsidiary through an eligible foreign subsidiary company or foreign specified finance-related company"]
def «第十六条の二第六項第一号の場合» («判断の日» : Date) (w : «第十六条の二の事実») («当該銀行» «当該会社» : Ref «民法».«人») : Prop :=
  «子会社対象会社以外の外国の会社» «判断の日» w «当該銀行» «当該会社» ∧
  «子会社対象外国会社等を通じて子会社とする» «判断の日» w «当該銀行» «当該会社»

instance («判断の日» : Date) (w : «第十六条の二の事実») (b c : Ref «民法».«人») :
    Decidable («第十六条の二第六項第一号の場合» «判断の日» w b c) := by
  unfold «第十六条の二第六項第一号の場合»; infer_instance

/-- 第六項第二号: 当該子会社対象会社以外の外国の会社が外国特定金融関連業務会社である場合（前号に掲げる場合を
除く。）。 -/
@[provision "16_2/6/2", term "当該子会社対象会社以外の外国の会社が外国特定金融関連業務会社である場合（前号に掲げる場合を除く。）"
    en "where the foreign company is a foreign specified finance-related company (excluding the case in the preceding item)"]
def «第十六条の二第六項第二号の場合» («判断の日» : Date) (w : «第十六条の二の事実») («当該銀行» «当該会社» : Ref «民法».«人») : Prop :=
  unless' («子会社対象会社以外の外国の会社» «判断の日» w «当該銀行» «当該会社» ∧
      «外国特定金融関連業務会社» w «当該銀行» «当該会社»)
    («第十六条の二第六項第一号の場合» «判断の日» w «当該銀行» «当該会社»)

instance («判断の日» : Date) (w : «第十六条の二の事実») (b c : Ref «民法».«人») :
    Decidable («第十六条の二第六項第二号の場合» «判断の日» w b c) := by
  unfold «第十六条の二第六項第二号の場合»; infer_instance

/-- 第六項各号: 次の各号のいずれかに該当する場合。 -/
@[provision "16_2/6", term "次の各号のいずれかに該当する場合" en "where any of the following items applies"]
def «第十六条の二第六項各号の場合» («判断の日» : Date) (w : «第十六条の二の事実») («当該銀行» «当該会社» : Ref «民法».«人») : Prop :=
  «第十六条の二第六項第一号の場合» «判断の日» w «当該銀行» «当該会社» ∨ «第十六条の二第六項第二号の場合» «判断の日» w «当該銀行» «当該会社»

instance («判断の日» : Date) (w : «第十六条の二の事実») (b c : Ref «民法».«人») :
    Decidable («第十六条の二第六項各号の場合» «判断の日» w b c) := by
  unfold «第十六条の二第六項各号の場合»; infer_instance

/-- 第六項・第十項: 子会社となつた日 d から十年を経過する日（第十項の規定により延長されたときは、一回に
つき一年を加えた日）。 -/
@[provision "16_2/6", term "子会社となつた日から十年を経過する日"
    en "the day on which ten years elapse from becoming a subsidiary"]
def «第十六条の二第六項の期間の末日» (d : Date) (w : «第十六条の二の事実») («当該銀行» «当該会社» : Ref «民法».«人») : Date :=
  («民法».«期間の末日» { «期間» := .years 10, «期間の初日» := d, «午前零時から始まる» := false }).addYears (w.«第十項により延長された回数» «当該銀行» «当該会社»)

/-- 第六項: 銀行は、次の各号のいずれかに該当する場合には、第一項の規定にかかわらず、子会社対象会社以外の
外国の会社が子会社となつた日から十年を経過する日までの間（第十項により延長された期間を含む。）、当該会社を
子会社とすることができる。基準日において判断する。 -/
@[provision "16_2/6", term "銀行は、次の各号のいずれかに該当する場合には、第一項の規定にかかわらず、子会社対象会社以外の外国の会社が子会社となつた日から十年を経過する日までの間、当該子会社対象会社以外の外国の会社を子会社とすることができる"
    en "a bank may, notwithstanding paragraph 1, hold the foreign company as a subsidiary until ten years elapse from the day it became a subsidiary, where any of the following items applies"]
def «第十六条の二第六項により子会社とすることができる» («基準日» : Date) (w : «第十六条の二の事実»)
    («当該銀行» «当該会社» : Ref «民法».«人») : Prop :=
  «銀行» w.«to銀行の事実» «当該銀行» ∧ «第十六条の二第六項各号の場合» «基準日» w «当該銀行» «当該会社» ∧
  ∃ d ∈ (w.«子会社となつた日» «当該銀行» «当該会社»).toList,
    «基準日» ≤ «第十六条の二第六項の期間の末日» d w «当該銀行» «当該会社»

instance («基準日» : Date) (w : «第十六条の二の事実») (b c : Ref «民法».«人») :
    Decidable («第十六条の二第六項により子会社とすることができる» «基準日» w b c) := by
  unfold «第十六条の二第六項により子会社とすることができる»; infer_instance

/-! ## 第七項 -/

/-- 第七項: 第四項の規定は、銀行が、外国特定金融関連業務会社（…を除く。）を子会社としようとするときについて
準用する。準用する文の全体。 -/
@[provision "16_2/7", term "第四項の規定は、銀行が、外国特定金融関連業務会社（当該銀行が子会社対象銀行等又は他の外国特定金融関連業務会社を子会社としようとする場合における当該子会社対象銀行等又は他の外国特定金融関連業務会社が現に子会社としているものを除く。）を子会社としようとするときについて準用する"
    en "paragraph 4 applies mutatis mutandis where a bank intends to make a foreign specified finance-related company its subsidiary", entity]
structure «第十六条の二第七項の準用» where
  deriving Repr, DecidableEq

/-- 第七項括弧書: その会社が、当該銀行が子会社対象銀行等又は他の外国特定金融関連業務会社を子会社としようとする
場合における当該子会社対象銀行等又は他の外国特定金融関連業務会社が現に子会社としているものである（この状況の
人のうちに、当該銀行が子会社としようとする子会社対象銀行等又は他の外国特定金融関連業務会社であつて、その会社を
子会社としているものがある。）。 -/
@[provision "16_2/7", term "当該銀行が子会社対象銀行等又は他の外国特定金融関連業務会社を子会社としようとする場合における当該子会社対象銀行等又は他の外国特定金融関連業務会社が現に子会社としているもの"
    en "one currently held as a subsidiary by an eligible bank, etc. or other foreign specified finance-related company that the bank intends to make its subsidiary"]
def «子会社としようとする子会社対象銀行等又は他の外国特定金融関連業務会社が現に子会社としている» («判断の日» : Date)
    (w : «第十六条の二の事実») («当該銀行» «当該会社» : Ref «民法».«人») : Prop :=
  ∃ d ∈ w.«この状況の人», d ≠ «当該会社» ∧ (w.«子会社としようとする日» «当該銀行» d).isSome ∧
    («子会社対象銀行等» «判断の日» w «当該銀行» d ∨ «外国特定金融関連業務会社» w «当該銀行» d) ∧
    «子会社» w.«to子会社の事実» d «当該会社»

instance («判断の日» : Date) (w : «第十六条の二の事実») (b c : Ref «民法».«人») :
    Decidable («子会社としようとする子会社対象銀行等又は他の外国特定金融関連業務会社が現に子会社としている» «判断の日» w b c) := by
  unfold «子会社としようとする子会社対象銀行等又は他の外国特定金融関連業務会社が現に子会社としている»; infer_instance

/-- 第七項（第四項の準用）: 銀行は、外国特定金融関連業務会社（当該銀行が子会社対象銀行等又は他の外国特定
金融関連業務会社を子会社としようとする場合における当該子会社対象銀行等又は他の外国特定金融関連業務会社が現に
子会社としているものを除く。）を子会社としようとするときは、合併等の認可を受ける場合を除き、あらかじめ、
内閣総理大臣の認可を受けなければならない。 -/
@[provision "16_2/7", applies "16_2/4", term "あらかじめ、内閣総理大臣の認可を受けなければならない" en "must obtain the authorization of the Prime Minister in advance (making a foreign specified finance-related company a subsidiary)"]
def «第十六条の二第七項において準用する第四項の認可を受ける義務» (w : «第十六条の二の事実»)
    («当該銀行» «当該会社» : Ref «民法».«人») : Option (Duty «民法».«人» «国家行政組織法».«行政機関») :=
  match w.«子会社としようとする日» «当該銀行» «当該会社» with
  | some d =>
    if «銀行» w.«to銀行の事実» «当該銀行» ∧ «外国特定金融関連業務会社» w «当該銀行» «当該会社» ∧
        ¬ «子会社としようとする子会社対象銀行等又は他の外国特定金融関連業務会社が現に子会社としている» d w
          «当該銀行» «当該会社» ∧
        ¬ «合併等の認可を受ける場合» w «当該銀行» «当該会社» then
      some { obligor := .person «当該銀行»
             owedTo := .organ («権限を行う行政機関» w.«to権限の委任の事実» «第十六条の二第四項の認可の権限» «当該銀行»)
             deadline := Deadline.inAdvanceOf d }
    else none
  | none => none

/-! ## 第八項〜第十項 -/

/-- 第八項: 銀行は、第六項各号のいずれかに該当する場合において、内閣総理大臣の承認を受けたときは、第一項の
規定にかかわらず、第六項の期間を超えて当該承認に係る子会社対象会社以外の外国の会社を引き続き子会社とする
ことができる。 -/
@[provision "16_2/8", term "銀行は、第六項各号のいずれかに該当する場合において、内閣総理大臣の承認を受けたときは、第一項の規定にかかわらず、第六項の期間を超えて当該承認に係る子会社対象会社以外の外国の会社を引き続き子会社とすることができる"
    en "a bank that has received the approval of the Prime Minister may keep the foreign company as a subsidiary beyond the period under paragraph 6"]
def «第十六条の二第八項により引き続き子会社とすることができる» («判断の日» : Date) (w : «第十六条の二の事実»)
    («当該銀行» «当該会社» : Ref «民法».«人») : Prop :=
  «銀行» w.«to銀行の事実» «当該銀行» ∧ «第十六条の二第六項各号の場合» «判断の日» w «当該銀行» «当該会社» ∧
  w.«第八項の承認を受けた» «当該銀行» «当該会社» = true

instance («判断の日» : Date) (w : «第十六条の二の事実») (b c : Ref «民法».«人») :
    Decidable («第十六条の二第八項により引き続き子会社とすることができる» «判断の日» w b c) := by
  unfold «第十六条の二第八項により引き続き子会社とすることができる»; infer_instance

/-- 第九項第一号: 銀行が現に子会社としている子会社対象外国会社（第一項第七号から第十一号まで及び第十五号に
掲げる会社に限る。）又は外国特定金融関連業務会社の競争力の確保その他の事情に照らして、当該銀行が子会社
対象会社以外の外国の会社（外国特定金融関連業務会社を除く。）を引き続き子会社とすることが必要であると認め
られる場合。 -/
@[provision "16_2/9/1", term "銀行が現に子会社としている子会社対象外国会社（第一項第七号から第十一号まで及び第十五号に掲げる会社に限る。次号において同じ。）又は外国特定金融関連業務会社の競争力（外国特定金融関連業務会社にあつては、当該外国特定金融関連業務会社の営む金融関連業務における競争力に限る。同号において同じ。）の確保その他の事情に照らして、当該銀行が子会社対象会社以外の外国の会社（外国特定金融関連業務会社を除く。）を引き続き子会社とすることが必要であると認められる場合"
    en "where, in light of securing the competitiveness of its foreign subsidiaries, it is found necessary for the bank to keep the foreign company as a subsidiary"]
def «第十六条の二第九項第一号の場合» («判断の日» : Date) (w : «第十六条の二の事実») («当該銀行» «当該会社» : Ref «民法».«人») : Prop :=
  (∃ d ∈ «子会社の一覧» w.«to子会社の事実» «当該銀行», «子会社» w.«to子会社の事実» «当該銀行» d ∧
    («第十六条の二第一項第七号から第十一号まで及び第十五号に掲げる外国の会社等» «判断の日» w «当該銀行» d ∨
      «外国特定金融関連業務会社» w «当該銀行» d)) ∧
  ¬ «外国特定金融関連業務会社» w «当該銀行» «当該会社» ∧
  w.«引き続き子会社とすることが必要であると認められる» «当該銀行» «当該会社» = true

instance («判断の日» : Date) (w : «第十六条の二の事実») (b c : Ref «民法».«人») :
    Decidable («第十六条の二第九項第一号の場合» «判断の日» w b c) := by
  unfold «第十六条の二第九項第一号の場合»; infer_instance

/-- 第九項第二号: 銀行が現に子会社としている子会社対象外国会社又は外国特定金融関連業務会社の競争力の確保
その他の事情に照らして、外国特定金融関連業務会社が引き続き金融関連業務以外の業務を営むことが必要であると
認められる場合。 -/
@[provision "16_2/9/2", term "銀行が現に子会社としている子会社対象外国会社又は外国特定金融関連業務会社の競争力の確保その他の事情に照らして、外国特定金融関連業務会社が引き続き金融関連業務以外の業務を営むことが必要であると認められる場合"
    en "where, in light of securing competitiveness, it is found necessary for the foreign specified finance-related company to continue business other than finance-related business"]
def «第十六条の二第九項第二号の場合» («判断の日» : Date) (w : «第十六条の二の事実») («当該銀行» «当該会社» : Ref «民法».«人») : Prop :=
  (∃ d ∈ «子会社の一覧» w.«to子会社の事実» «当該銀行», «子会社» w.«to子会社の事実» «当該銀行» d ∧
    («子会社対象外国会社» «判断の日» w «当該銀行» d ∨ «外国特定金融関連業務会社» w «当該銀行» d)) ∧
  «外国特定金融関連業務会社» w «当該銀行» «当該会社» ∧
  w.«引き続き金融関連業務以外の業務を営むことが必要であると認められる» «当該銀行» «当該会社» = true

instance («判断の日» : Date) (w : «第十六条の二の事実») (b c : Ref «民法».«人») :
    Decidable («第十六条の二第九項第二号の場合» «判断の日» w b c) := by
  unfold «第十六条の二第九項第二号の場合»; infer_instance

/-- 第九項: 次の各号のいずれかに該当する場合。 -/
@[provision "16_2/9", term "次の各号のいずれかに該当する場合" en "where any of the following items applies"]
def «第十六条の二第九項各号の場合» («判断の日» : Date) (w : «第十六条の二の事実») («当該銀行» «当該会社» : Ref «民法».«人») : Prop :=
  «第十六条の二第九項第一号の場合» «判断の日» w «当該銀行» «当該会社» ∨ «第十六条の二第九項第二号の場合» «判断の日» w «当該銀行» «当該会社»

instance («判断の日» : Date) (w : «第十六条の二の事実») (b c : Ref «民法».«人») :
    Decidable («第十六条の二第九項各号の場合» «判断の日» w b c) := by
  unfold «第十六条の二第九項各号の場合»; infer_instance

/-- 第九項: 内閣総理大臣は、次の各号のいずれかに該当する場合には、前項の承認をするものとする。当該承認に係る
会社（第八項）について生ずる。義務を負うのは第八項の承認の権限を行う行政機関（第五十九条）であり、銀行に対して負う。期限の定めはないので `.continuing`
とする。 -/
@[provision "16_2/9", term "内閣総理大臣は、次の各号のいずれかに該当する場合には、前項の承認をするものとする" actor "内閣総理大臣" en "the Prime Minister is to grant the approval under the preceding paragraph where any of the following items applies"]
def «第十六条の二第八項の承認をする義務» («判断の日» : Date) (w : «第十六条の二の事実») («当該銀行» «当該会社» : Ref «民法».«人») :
    Option (Duty «民法».«人» «国家行政組織法».«行政機関») :=
  if «銀行» w.«to銀行の事実» «当該銀行» ∧ w.«第八項の承認に係る» «当該銀行» «当該会社» = true ∧
      «第十六条の二第六項各号の場合» «判断の日» w «当該銀行» «当該会社» ∧ «第十六条の二第九項各号の場合» «判断の日» w «当該銀行» «当該会社» then
    some { obligor := .organ («権限を行う行政機関» w.«to権限の委任の事実» «第十六条の二第八項の承認の権限» «当該銀行»)
           owedTo := .person «当該銀行», deadline := .continuing }
  else none

/-- 第九項の義務を満たす: 承認をした。 -/
@[provision "16_2/9"]
def «第十六条の二第八項の承認をする義務を満たす» («判断の日» : Date) (w : «第十六条の二の事実») («当該銀行» «当該会社» : Ref «民法».«人») :
    Prop :=
  ∀ _d ∈ («第十六条の二第八項の承認をする義務» «判断の日» w «当該銀行» «当該会社»).toList,
    w.«第八項の承認を受けた» «当該銀行» «当該会社» = true

instance («判断の日» : Date) (w : «第十六条の二の事実») (b c : Ref «民法».«人») :
    Decidable («第十六条の二第八項の承認をする義務を満たす» «判断の日» w b c) := by
  unfold «第十六条の二第八項の承認をする義務を満たす»; infer_instance

/-- 第十項第一号: 金融市場又は資本市場の状況その他の事情に照らして、期間の末日までに子会社でなくなるよう所要の
措置を講ずることができないことについてやむを得ない事情があると認められる（判断を要する事項）。 -/
@[provision "16_2/10/1", term "やむを得ない事情があると認められる"
    en "unavoidable circumstances are found" status "open"]
def «措置を講ずることができないやむを得ない事情» (w : «第十六条の二の事実») («当該銀行» «当該会社» : Ref «民法».«人») :
    Prop :=
  w.«措置を講ずることができないやむを得ない事情がある» «当該銀行» «当該会社» = true

instance (w : «第十六条の二の事実») (b c : Ref «民法».«人») :
    Decidable («措置を講ずることができないやむを得ない事情» w b c) := by
  unfold «措置を講ずることができないやむを得ない事情»; infer_instance

/-- 第十項第一号: 当該銀行が、現に子会社としている子会社対象会社以外の外国の会社又は当該会社を現に子会社と
している子会社対象外国会社の本店又は主たる事務所の所在する国の金融市場又は資本市場の状況その他の事情に
照らして、期間の末日までに子会社でなくなるよう所要の措置を講ずることができないことについてやむを得ない
事情があると認められる場合。 -/
@[provision "16_2/10/1", term "当該銀行が、現に子会社としている子会社対象会社以外の外国の会社又は当該会社を現に子会社としている子会社対象外国会社の本店又は主たる事務所の所在する国の金融市場又は資本市場の状況その他の事情に照らして、第六項の期間又はこの項の規定により延長された期間の末日までに当該子会社対象会社以外の外国の会社が子会社でなくなるよう、所要の措置を講ずることができないことについてやむを得ない事情があると認められる場合"
    en "where unavoidable circumstances are found that prevent the bank from taking the measures by the end of the period, in light of the state of the financial or capital markets"]
def «第十六条の二第十項第一号の場合» («判断の日» : Date) (w : «第十六条の二の事実») («当該銀行» «当該会社» : Ref «民法».«人») : Prop :=
  «銀行» w.«to銀行の事実» «当該銀行» ∧ «子会社» w.«to子会社の事実» «当該銀行» «当該会社» ∧
  «子会社対象会社以外の外国の会社» «判断の日» w «当該銀行» «当該会社» ∧
  «措置を講ずることができないやむを得ない事情» w «当該銀行» «当該会社»

instance («判断の日» : Date) (w : «第十六条の二の事実») (b c : Ref «民法».«人») :
    Decidable («第十六条の二第十項第一号の場合» «判断の日» w b c) := by
  unfold «第十六条の二第十項第一号の場合»; infer_instance

/-- 第十項第二号: 当該銀行が子会社とした子会社対象外国会社又は外国特定金融関連業務会社の事業の遂行のため、
当該銀行が現に子会社としている子会社対象会社以外の外国の会社を引き続き子会社とすることについてやむを得ない
事情があると認められる（判断を要する事項）。 -/
@[provision "16_2/10/2", term "引き続き子会社とすることについてやむを得ない事情があると認められる" en "unavoidable circumstances for keeping the company as a subsidiary are found" status "open"]
def «事業の遂行のため引き続き子会社とするやむを得ない事情» (w : «第十六条の二の事実»)
    («当該銀行» «当該会社» : Ref «民法».«人») : Prop :=
  w.«事業の遂行のため引き続き子会社とするやむを得ない事情がある» «当該銀行» «当該会社» = true

instance (w : «第十六条の二の事実») (b c : Ref «民法».«人») :
    Decidable («事業の遂行のため引き続き子会社とするやむを得ない事情» w b c) := by
  unfold «事業の遂行のため引き続き子会社とするやむを得ない事情»; infer_instance

/-- 第十項第二号: 当該銀行が子会社とした子会社対象外国会社又は外国特定金融関連業務会社の事業の遂行のため、
当該銀行が現に子会社としている子会社対象会社以外の外国の会社を引き続き子会社とすることについてやむを得ない
事情があると認められる場合。 -/
@[provision "16_2/10/2", term "当該銀行が子会社とした子会社対象外国会社又は外国特定金融関連業務会社の事業の遂行のため、当該銀行が現に子会社としている子会社対象会社以外の外国の会社を引き続き子会社とすることについてやむを得ない事情があると認められる場合"
    en "where unavoidable circumstances are found for keeping the foreign company as a subsidiary for the conduct of business of its foreign subsidiaries"]
def «第十六条の二第十項第二号の場合» («判断の日» : Date) (w : «第十六条の二の事実») («当該銀行» «当該会社» : Ref «民法».«人») : Prop :=
  «銀行» w.«to銀行の事実» «当該銀行» ∧ «子会社» w.«to子会社の事実» «当該銀行» «当該会社» ∧
  «子会社対象会社以外の外国の会社» «判断の日» w «当該銀行» «当該会社» ∧
  «事業の遂行のため引き続き子会社とするやむを得ない事情» w «当該銀行» «当該会社»

instance («判断の日» : Date) (w : «第十六条の二の事実») (b c : Ref «民法».«人») :
    Decidable («第十六条の二第十項第二号の場合» «判断の日» w b c) := by
  unfold «第十六条の二第十項第二号の場合»; infer_instance

/-- 第十項: 内閣総理大臣は、銀行につき次の各号のいずれかに該当する場合には、当該銀行の申請により、一年を
限り、第六項の期間又はこの項の規定により延長された期間を延長することができる。 -/
@[provision "16_2/10", term "内閣総理大臣は、銀行につき次の各号のいずれかに該当する場合には、当該銀行の申請により、一年を限り、第六項の期間又はこの項の規定により延長された期間を延長することができる" actor "内閣総理大臣" en "the Prime Minister may, on the application of the bank, extend the period by up to one year where any of the following items applies"]
def «第十六条の二第十項により延長することができる» («判断の日» : Date) (w : «第十六条の二の事実») («当該銀行» «当該会社» : Ref «民法».«人») :
    Prop :=
  «銀行» w.«to銀行の事実» «当該銀行» ∧ «第十六条の二第六項各号の場合» «判断の日» w «当該銀行» «当該会社» ∧
  w.«第十項の延長を申請した» «当該銀行» «当該会社» = true ∧
  («第十六条の二第十項第一号の場合» «判断の日» w «当該銀行» «当該会社» ∨ «第十六条の二第十項第二号の場合» «判断の日» w «当該銀行» «当該会社»)

instance («判断の日» : Date) (w : «第十六条の二の事実») (b c : Ref «民法».«人») :
    Decidable («第十六条の二第十項により延長することができる» «判断の日» w b c) := by
  unfold «第十六条の二第十項により延長することができる»; infer_instance

/-! ## 第十一項・第十二項 -/

/-- 第十一項: 銀行は、現に子会社としている子会社対象外国会社又は外国特定金融関連業務会社が、子会社対象会社
以外の外国の会社（外国特定金融関連業務会社を除く。）をその子会社としようとする場合において、内閣総理大臣の
認可を受けたときは、第一項の規定にかかわらず、当該認可に係る会社を子会社とすることができる。 -/
@[provision "16_2/11", term "銀行は、現に子会社としている子会社対象外国会社又は外国特定金融関連業務会社が、子会社対象会社以外の外国の会社（外国特定金融関連業務会社を除く。以下この項において同じ。）をその子会社としようとする場合において、内閣総理大臣の認可を受けたときは、第一項の規定にかかわらず、当該認可に係る子会社対象会社以外の外国の会社を子会社とすることができる"
    en "a bank may, with the authorization of the Prime Minister, hold as a subsidiary a foreign company that its foreign subsidiary intends to make its subsidiary"]
def «第十六条の二第十一項により子会社とすることができる» («判断の日» : Date) (w : «第十六条の二の事実»)
    («当該銀行» «当該会社» : Ref «民法».«人») : Prop :=
  «銀行» w.«to銀行の事実» «当該銀行» ∧ «子会社対象会社以外の外国の会社» «判断の日» w «当該銀行» «当該会社» ∧
  ¬ «外国特定金融関連業務会社» w «当該銀行» «当該会社» ∧
  «子会社対象外国会社等を通じて子会社とする» «判断の日» w «当該銀行» «当該会社» ∧
  w.«第十一項の認可を受けた» «当該銀行» «当該会社» = true

instance («判断の日» : Date) (w : «第十六条の二の事実») (b c : Ref «民法».«人») :
    Decidable («第十六条の二第十一項により子会社とすることができる» «判断の日» w b c) := by
  unfold «第十六条の二第十一項により子会社とすることができる»; infer_instance

/-- 第十二項本文: 第一項、第六項、第七項及び第十一項の規定は、子会社対象会社以外の外国の会社が、第三項の事由
（担保権の実行による株式等の取得、第一項第十二号から第十四号までに掲げる会社の株式等の取得その他内閣府令で
定める事由）により当該銀行の子会社となる場合には、適用しない。 -/
@[provision "16_2/12", term "第一項、第六項、第七項及び前項の規定は、子会社対象会社以外の外国の会社が、銀行又はその子会社の担保権の実行による株式等の取得、銀行又はその子会社による第一項第十二号から第十四号までに掲げる会社の株式等の取得その他内閣府令で定める事由により当該銀行の子会社となる場合には、適用しない"
    en "paragraphs 1, 6, 7 and the preceding paragraph do not apply where a foreign company other than an eligible subsidiary company becomes a subsidiary of the bank on those grounds"]
def «第十六条の二第十二項により適用しない» («判断の日» : Date) (w : «第十六条の二の事実») («当該銀行» «当該会社» : Ref «民法».«人») :
    Prop :=
  «子会社対象会社以外の外国の会社» «判断の日» w «当該銀行» «当該会社» ∧ «子会社» w.«to子会社の事実» «当該銀行» «当該会社» ∧
  «第十六条の二第三項の事由により子会社となつた» w «当該銀行» «当該会社»

instance («判断の日» : Date) (w : «第十六条の二の事実») (b c : Ref «民法».«人») :
    Decidable («第十六条の二第十二項により適用しない» «判断の日» w b c) := by
  unfold «第十六条の二第十二項により適用しない»; infer_instance

/-- 第十二項ただし書括弧書: その会社が、当該銀行の子会社となつた子会社対象銀行等又は他の外国特定金融関連業務会社が
現に子会社としているものである。 -/
@[provision "16_2/12", term "当該銀行の子会社となつた子会社対象銀行等又は他の外国特定金融関連業務会社が現に子会社としている"
    en "currently held as a subsidiary by an eligible bank, etc. or other foreign specified finance-related company that became a subsidiary of the bank"]
def «子会社となつた子会社対象銀行等又は他の外国特定金融関連業務会社が現に子会社としている» («判断の日» : Date)
    (w : «第十六条の二の事実») («当該銀行» «当該会社» : Ref «民法».«人») : Prop :=
  ∃ d ∈ «子会社の一覧» w.«to子会社の事実» «当該銀行», d ≠ «当該会社» ∧
    («子会社対象銀行等» «判断の日» w «当該銀行» d ∨ «外国特定金融関連業務会社» w «当該銀行» d) ∧
    «子会社» w.«to子会社の事実» d «当該会社»

instance («判断の日» : Date) (w : «第十六条の二の事実») (b c : Ref «民法».«人») :
    Decidable («子会社となつた子会社対象銀行等又は他の外国特定金融関連業務会社が現に子会社としている» «判断の日» w b c) := by
  unfold «子会社となつた子会社対象銀行等又は他の外国特定金融関連業務会社が現に子会社としている»; infer_instance

/-- 第十二項ただし書: 当該銀行は、その子会社となつた子会社対象会社以外の外国の会社（当該銀行の子会社となつた
子会社対象銀行等又は他の外国特定金融関連業務会社が現に子会社としている外国特定金融関連業務会社を除く。）を
引き続き子会社とすることについて内閣総理大臣の認可を受けた場合を除き、当該事由（第十二号から第十四号までに
掲げる会社の株式等の取得その他内閣府令で定める事由を除く。）の生じた日から一年を経過する日までに子会社で
なくなるよう、所要の措置を講じなければならない。義務は銀行が負い、特定の者に対して負うものではない。 -/
@[provision "16_2/12", term "ただし、当該銀行は、その子会社となつた子会社対象会社以外の外国の会社（当該銀行の子会社となつた子会社対象銀行等又は他の外国特定金融関連業務会社が現に子会社としている外国特定金融関連業務会社を除く。）を引き続き子会社とすることについて内閣総理大臣の認可を受けた場合を除き、当該子会社対象会社以外の外国の会社が当該事由（当該銀行又はその子会社による同項第十二号から第十四号までに掲げる会社の株式等の取得その他内閣府令で定める事由を除く。）の生じた日から一年を経過する日までに子会社でなくなるよう、所要の措置を講じなければならない"
    en "however, unless authorized to keep it, the bank must take the necessary measures so that the foreign company ceases to be its subsidiary within one year"]
def «第十六条の二第十二項ただし書の措置義務» (w : «第十六条の二の事実») («当該銀行» «当該会社» : Ref «民法».«人») :
    Option (Duty «民法».«人» «国家行政組織法».«行政機関») :=
  match w.«子会社となつた日» «当該銀行» «当該会社» with
  | some d =>
    if «銀行» w.«to銀行の事実» «当該銀行» ∧ «第十六条の二第十二項により適用しない» d w «当該銀行» «当該会社» ∧
        ¬ («外国特定金融関連業務会社» w «当該銀行» «当該会社» ∧
          «子会社となつた子会社対象銀行等又は他の外国特定金融関連業務会社が現に子会社としている» d w
            «当該銀行» «当該会社») ∧
        ¬ w.«第十二項ただし書の認可を受けた» «当該銀行» «当該会社» = true ∧
        ¬ «ただし書から除かれる事由» w «当該銀行» «当該会社» then
      some { obligor := .person «当該銀行», owedTo := .none, deadline := .between d («民法».«期間の末日» { «期間» := .years 1, «期間の初日» := d, «午前零時から始まる» := false }) }
    else none
  | none => none

/-- 第十二項ただし書の義務を満たす: 一年を経過する日までに子会社でなくなつた。 -/
@[provision "16_2/12"]
def «第十六条の二第十二項ただし書の措置義務を満たす» (w : «第十六条の二の事実»)
    («当該銀行» «当該会社» : Ref «民法».«人») : Prop :=
  ∀ d ∈ («第十六条の二第十二項ただし書の措置義務» w «当該銀行» «当該会社»).toList,
    ∃ e ∈ (w.«子会社でなくなつた日» «当該銀行» «当該会社»).toList, d.deadline.metBy e false = true

instance (w : «第十六条の二の事実») (b c : Ref «民法».«人») :
    Decidable («第十六条の二第十二項ただし書の措置義務を満たす» w b c) := by
  unfold «第十六条の二第十二項ただし書の措置義務を満たす»; infer_instance

/-! ## 第十三項 -/

/-- 第十三項: 第四項の規定は、号の変更をしようとするとき及び第十五号の会社の区分を変更しようとするときについて
準用する。準用する文の全体。 -/
@[provision "16_2/13", term "第四項の規定は、銀行が、現に子会社としている第一項各号に掲げる会社を当該各号のうち他の号に掲げる会社（子会社対象銀行等に限る。）に該当する子会社としようとするとき及び現に子会社としている同項第十五号に掲げる会社（その業務により当該銀行又は当該同号に掲げる会社の業務に係る顧客の利益が不当に害される著しいおそれがあると認められないことその他の要件を満たす会社として内閣府令で定める会社に限る。）を同号に掲げる会社（当該内閣府令で定める会社を除く。）に該当する子会社としようとするときについて準用する"
    en "paragraph 4 applies mutatis mutandis where a bank intends to change the item under which a subsidiary falls", entity]
structure «第十六条の二第十三項の準用» where
  deriving Repr, DecidableEq

/-- 第十三項: その会社が第一項各号のどれに掲げる会社であるかを号の順に並べたもの（第一号、第二号、
第二号の二、第三号、第四号、第四号の二、第五号、第五号の二、第六号から第十七号まで）。 -/
@[provision "16_2/13", term "第一項各号に掲げる会社" en "companies listed in the items of paragraph 1"]
def «第十六条の二第一項各号への該当» («判断の日» : Date) (w : «第十六条の二の事実») («当該銀行» «当該会社» : Ref «民法».«人») :
    List Bool :=
  [decide («第十六条の二第一項第一号に掲げる会社» w.«to銀行の事実» «当該会社»),
    decide («長期信用銀行» w «当該会社»), decide («資金移動専門会社» w «当該銀行» «当該会社»),
    decide («証券専門会社» w «当該銀行» «当該会社»), decide («証券仲介専門会社» w «当該銀行» «当該会社»),
    decide («第十六条の二第一項第四号の二に掲げる会社» w «当該銀行» «当該会社»),
    decide («保険会社» w «当該会社»), decide («少額短期保険業者» w «当該会社»), decide («信託専門会社» w «当該会社»),
    decide («第十六条の二第一項第七号に掲げる会社» w «当該会社»),
    decide («第十六条の二第一項第八号に掲げる会社» w «当該会社»),
    decide («第十六条の二第一項第九号に掲げる会社» w «当該会社»),
    decide («第十六条の二第一項第十号に掲げる会社» w «当該会社»),
    decide («第十六条の二第一項第十一号に掲げる会社» w «当該銀行» «当該会社»),
    decide («第十六条の二第一項第十二号に掲げる会社» «判断の日» w «当該銀行» «当該会社»),
    decide («第十六条の二第一項第十三号に掲げる会社» «判断の日» w «当該銀行» «当該会社»),
    decide («第十六条の二第一項第十四号に掲げる会社» «判断の日» w «当該銀行» «当該会社»),
    decide («第十六条の二第一項第十五号に掲げる会社» «判断の日» w «当該銀行» «当該会社»),
    decide («第十六条の二第一項第十六号に掲げる会社» «判断の日» w «当該銀行» «当該会社»),
    decide («第十六条の二第一項第十七号に掲げる会社» «判断の日» w «当該銀行» «当該会社»)]

/-- 第十三項前段: 現に子会社としている第一項各号に掲げる会社を当該各号のうち他の号に掲げる会社（子会社対象
銀行等に限る。）に該当する子会社としようとするとき。現在の状況 `w` と変更後の状況 `«変更後»` を比べる。 -/
@[provision "16_2/13", term "現に子会社としている第一項各号に掲げる会社を当該各号のうち他の号に掲げる会社（子会社対象銀行等に限る。）に該当する子会社としようとする"
    en "intends to turn a company listed in an item of paragraph 1 that it holds into a subsidiary falling under another item (limited to an eligible bank, etc.)"]
def «他の号に掲げる会社に該当する子会社としようとする» («判断の日» : Date) (w «変更後» : «第十六条の二の事実»)
    («当該銀行» «当該会社» : Ref «民法».«人») : Prop :=
  «子会社» w.«to子会社の事実» «当該銀行» «当該会社» ∧ «子会社対象会社» «判断の日» w «当該銀行» «当該会社» ∧
  «子会社対象銀行等» «判断の日» «変更後» «当該銀行» «当該会社» ∧
  ((«第十六条の二第一項各号への該当» «判断の日» w «当該銀行» «当該会社»).zip
      («第十六条の二第一項各号への該当» «判断の日» «変更後» «当該銀行» «当該会社»)).any
    (fun q => !q.1 && q.2) = true

instance («判断の日» : Date) (w w' : «第十六条の二の事実») (b c : Ref «民法».«人») :
    Decidable («他の号に掲げる会社に該当する子会社としようとする» «判断の日» w w' b c) := by
  unfold «他の号に掲げる会社に該当する子会社としようとする»; infer_instance

/-- 第十三項: その業務により当該銀行又は第一項第十五号に掲げる会社の業務に係る顧客の利益が不当に害される
著しいおそれがあると認められないことその他の要件を満たす会社として内閣府令で定める会社（委任事項）。 -/
@[provision "16_2/13", term "その業務により当該銀行又は当該同号に掲げる会社の業務に係る顧客の利益が不当に害される著しいおそれがあると認められないことその他の要件を満たす会社として内閣府令で定める会社"
    en "company specified by Cabinet Office Order as meeting requirements including that there is no significant risk of unjust harm to customers"
    status "delegated"]
def «第十六条の二第十三項の内閣府令で定める会社» (w : «第十六条の二の事実») («当該銀行» c : Ref «民法».«人») : Prop :=
  w.«第十三項の内閣府令で定める会社に該当する» «当該銀行» c = true

instance (w : «第十六条の二の事実») (b c : Ref «民法».«人») :
    Decidable («第十六条の二第十三項の内閣府令で定める会社» w b c) := by
  unfold «第十六条の二第十三項の内閣府令で定める会社»; infer_instance

/-- 第十三項後段: 現に子会社としている同項第十五号に掲げる会社（内閣府令で定める会社に限る。）を同号に掲げる
会社（当該内閣府令で定める会社を除く。）に該当する子会社としようとするとき。 -/
@[provision "16_2/13", term "現に子会社としている同項第十五号に掲げる会社（その業務により当該銀行又は当該同号に掲げる会社の業務に係る顧客の利益が不当に害される著しいおそれがあると認められないことその他の要件を満たす会社として内閣府令で定める会社に限る。）を同号に掲げる会社（当該内閣府令で定める会社を除く。）に該当する子会社としようとする"
    en "intends to turn an item (xv) company specified by Cabinet Office Order that it holds into an item (xv) subsidiary other than one so specified"]
def «第十六条の二第一項第十五号の会社の区分を変更しようとする» («判断の日» : Date) (w «変更後» : «第十六条の二の事実»)
    («当該銀行» «当該会社» : Ref «民法».«人») : Prop :=
  «子会社» w.«to子会社の事実» «当該銀行» «当該会社» ∧
  «第十六条の二第一項第十五号に掲げる会社» «判断の日» w «当該銀行» «当該会社» ∧
  «第十六条の二第十三項の内閣府令で定める会社» w «当該銀行» «当該会社» ∧
  «第十六条の二第一項第十五号に掲げる会社» «判断の日» «変更後» «当該銀行» «当該会社» ∧
  ¬ «第十六条の二第十三項の内閣府令で定める会社» «変更後» «当該銀行» «当該会社»

instance («判断の日» : Date) (w w' : «第十六条の二の事実») (b c : Ref «民法».«人») :
    Decidable («第十六条の二第一項第十五号の会社の区分を変更しようとする» «判断の日» w w' b c) := by
  unfold «第十六条の二第一項第十五号の会社の区分を変更しようとする»; infer_instance

/-- 第十三項（第四項の準用）: 銀行は、前段又は後段の変更をしようとするときは、合併等の認可を受ける場合を
除き、あらかじめ、内閣総理大臣の認可を受けなければならない。 -/
@[provision "16_2/13", applies "16_2/4", term "あらかじめ、内閣総理大臣の認可を受けなければならない" en "must obtain the authorization of the Prime Minister in advance (changing the item of a subsidiary)"]
def «第十六条の二第十三項において準用する第四項の認可を受ける義務» (w «変更後» : «第十六条の二の事実»)
    («当該銀行» «当該会社» : Ref «民法».«人») : Option (Duty «民法».«人» «国家行政組織法».«行政機関») :=
  match w.«変更しようとする日» «当該銀行» «当該会社» with
  | some d =>
    if «銀行» w.«to銀行の事実» «当該銀行» ∧
        («他の号に掲げる会社に該当する子会社としようとする» d w «変更後» «当該銀行» «当該会社» ∨
          «第十六条の二第一項第十五号の会社の区分を変更しようとする» d w «変更後» «当該銀行» «当該会社») ∧
        ¬ «合併等の認可を受ける場合» «変更後» «当該銀行» «当該会社» then
      some { obligor := .person «当該銀行»
             owedTo := .organ («権限を行う行政機関» w.«to権限の委任の事実» «第十六条の二第四項の認可の権限» «当該銀行»)
             deadline := Deadline.inAdvanceOf d }
    else none
  | none => none

/-! ## 第十四項・第十五項 -/

/-- 第十四項第一号: 現に子会社としている第一項第十一号に掲げる会社を外国特定金融関連業務会社としようとする
場合。 -/
@[provision "16_2/14/1", term "現に子会社としている第一項第十一号に掲げる会社を外国特定金融関連業務会社としようとする場合"
    en "where the bank intends to turn an item (xi) company it holds into a foreign specified finance-related company"]
def «第十六条の二第十四項第一号の場合» (w : «第十六条の二の事実») («当該銀行» «当該会社» : Ref «民法».«人») : Prop :=
  «外国特定金融関連業務会社» w «当該銀行» «当該会社» ∧
  w.«第十一号に掲げる会社を外国特定金融関連業務会社としようとする» «当該銀行» «当該会社» = true

instance (w : «第十六条の二の事実») (b c : Ref «民法».«人») :
    Decidable («第十六条の二第十四項第一号の場合» w b c) := by
  unfold «第十六条の二第十四項第一号の場合»; infer_instance

/-- 第十四項第二号: 現に子会社としている外国の会社（子会社対象会社に限る。）を子会社対象会社以外の外国の会社と
しようとする場合（第六項第二号に掲げる場合、第十一項及び第十二項本文に規定する場合並びに前号に掲げる場合を
除く。）。 -/
@[provision "16_2/14/2", term "現に子会社としている外国の会社（子会社対象会社に限る。）を子会社対象会社以外の外国の会社としようとする場合（第六項第二号に掲げる場合、第十一項及び第十二項本文に規定する場合並びに前号に掲げる場合を除く。）"
    en "where the bank intends to turn an eligible foreign subsidiary into a foreign company other than an eligible subsidiary company (with exceptions)"]
def «第十六条の二第十四項第二号の場合» («判断の日» : Date) (w : «第十六条の二の事実») («当該銀行» «当該会社» : Ref «民法».«人») : Prop :=
  unless'
    (w.«子会社対象会社を子会社対象会社以外の外国の会社としようとする» «当該銀行» «当該会社» = true)
    («第十六条の二第六項第二号の場合» «判断の日» w «当該銀行» «当該会社» ∨
      («子会社対象外国会社等を通じて子会社とする» «判断の日» w «当該銀行» «当該会社» ∧
        ¬ «外国特定金融関連業務会社» w «当該銀行» «当該会社») ∨
      «第十六条の二第十二項により適用しない» «判断の日» w «当該銀行» «当該会社» ∨
      «第十六条の二第十四項第一号の場合» w «当該銀行» «当該会社»)

instance («判断の日» : Date) (w : «第十六条の二の事実») (b c : Ref «民法».«人») :
    Decidable («第十六条の二第十四項第二号の場合» «判断の日» w b c) := by
  unfold «第十六条の二第十四項第二号の場合»; infer_instance

/-- 第十四項各号: 次の各号のいずれかに該当する場合。 -/
@[provision "16_2/14", term "次の各号のいずれかに該当する場合" en "where any of the following items applies"]
def «第十六条の二第十四項各号の場合» («判断の日» : Date) (w : «第十六条の二の事実») («当該銀行» «当該会社» : Ref «民法».«人») : Prop :=
  «子会社» w.«to子会社の事実» «当該銀行» «当該会社» ∧ «子会社対象会社以外の外国の会社» «判断の日» w «当該銀行» «当該会社» ∧
  («第十六条の二第十四項第一号の場合» w «当該銀行» «当該会社» ∨ «第十六条の二第十四項第二号の場合» «判断の日» w «当該銀行» «当該会社»)

instance («判断の日» : Date) (w : «第十六条の二の事実») (b c : Ref «民法».«人») :
    Decidable («第十六条の二第十四項各号の場合» «判断の日» w b c) := by
  unfold «第十六条の二第十四項各号の場合»; infer_instance

/-- 第十四項: 銀行は、次の各号のいずれかに該当する場合において、内閣総理大臣の承認を受けたときは、第一項の
規定にかかわらず、当該承認に係る子会社対象会社以外の外国の会社を引き続き子会社とすることができる。 -/
@[provision "16_2/14", term "銀行は、次の各号のいずれかに該当する場合において、内閣総理大臣の承認を受けたときは、第一項の規定にかかわらず、当該承認に係る子会社対象会社以外の外国の会社を引き続き子会社とすることができる"
    en "a bank that has received the approval of the Prime Minister may keep the foreign company as a subsidiary where any of the following items applies"]
def «第十六条の二第十四項により引き続き子会社とすることができる» («判断の日» : Date) (w : «第十六条の二の事実»)
    («当該銀行» «当該会社» : Ref «民法».«人») : Prop :=
  «銀行» w.«to銀行の事実» «当該銀行» ∧ «第十六条の二第十四項各号の場合» «判断の日» w «当該銀行» «当該会社» ∧
  w.«第十四項の承認を受けた» «当該銀行» «当該会社» = true

instance («判断の日» : Date) (w : «第十六条の二の事実») (b c : Ref «民法».«人») :
    Decidable («第十六条の二第十四項により引き続き子会社とすることができる» «判断の日» w b c) := by
  unfold «第十六条の二第十四項により引き続き子会社とすることができる»; infer_instance

/-- 第十五項: 第九項の規定は、前項の承認について準用する。準用する文の全体。 -/
@[provision "16_2/15", term "第九項の規定は、前項の承認について準用する"
    en "paragraph 9 applies mutatis mutandis to the approval under the preceding paragraph", entity]
structure «第十六条の二第十五項の準用» where
  deriving Repr, DecidableEq

/-- 第十五項（第九項の準用）: 内閣総理大臣は、第九項各号のいずれかに該当する場合には、前項の承認をするもの
とする。当該承認に係る会社（第十四項）について生ずる。義務を負うのは第十四項の承認の権限を行う行政機関（第五十九条）であり、銀行に対して負う。期限の定めは
ないので `.continuing` とする。 -/
@[provision "16_2/15", applies "16_2/9", term "内閣総理大臣は、次の各号のいずれかに該当する場合には、前項の承認をするものとする" actor "内閣総理大臣" en "the Prime Minister is to grant the approval under paragraph 14 where any of the items of paragraph 9 applies"]
def «第十六条の二第十四項の承認をする義務» («判断の日» : Date) (w : «第十六条の二の事実») («当該銀行» «当該会社» : Ref «民法».«人») :
    Option (Duty «民法».«人» «国家行政組織法».«行政機関») :=
  if «銀行» w.«to銀行の事実» «当該銀行» ∧ w.«第十四項の承認に係る» «当該銀行» «当該会社» = true ∧
      «第十六条の二第十四項各号の場合» «判断の日» w «当該銀行» «当該会社» ∧ «第十六条の二第九項各号の場合» «判断の日» w «当該銀行» «当該会社» then
    some { obligor := .organ («権限を行う行政機関» w.«to権限の委任の事実» «第十六条の二第十四項の承認の権限» «当該銀行»)
           owedTo := .person «当該銀行», deadline := .continuing }
  else none

/-- 第十五項の義務を満たす: 承認をした。 -/
@[provision "16_2/15"]
def «第十六条の二第十四項の承認をする義務を満たす» («判断の日» : Date) (w : «第十六条の二の事実») («当該銀行» «当該会社» : Ref «民法».«人») :
    Prop :=
  ∀ _d ∈ («第十六条の二第十四項の承認をする義務» «判断の日» w «当該銀行» «当該会社»).toList,
    w.«第十四項の承認を受けた» «当該銀行» «当該会社» = true

instance («判断の日» : Date) (w : «第十六条の二の事実») (b c : Ref «民法».«人») :
    Decidable («第十六条の二第十四項の承認をする義務を満たす» «判断の日» w b c) := by
  unfold «第十六条の二第十四項の承認をする義務を満たす»; infer_instance

/-! ## 第十六項 -/

/-- 第十六項: 第一項第十五号に掲げる会社（内閣府令で定める会社を除く。）となつたことその他内閣府令で定める
事実。 -/
@[provision "16_2/16", term "同号に掲げる会社となつたことその他内閣府令で定める事実" en "becoming an item (xv) company or other facts specified by Cabinet Office Ordinance"]
def «第十六条の二第十六項の事実» («判断の日» : Date) (w : «第十六条の二の事実») («当該銀行» «当該会社» : Ref «民法».«人») : Prop :=
  «基準議決権数で判断する第十五号に掲げる会社» «判断の日» w «当該銀行» «当該会社» ∨
  w.«第十六項の内閣府令で定める事実に該当する» «当該銀行» «当該会社» = true

instance («判断の日» : Date) (w : «第十六条の二の事実») (b c : Ref «民法».«人») :
    Decidable («第十六条の二第十六項の事実» «判断の日» w b c) := by
  unfold «第十六条の二第十六項の事実»; infer_instance

/-- 第十六項: 銀行は、当該銀行又はその子会社が合算してその基準議決権数を超える議決権を保有している子会社
対象会社（当該銀行の子会社及び第一項第十五号に掲げる会社（内閣府令で定める会社を除く。）を除く。）について、
同号に掲げる会社となつたことその他内閣府令で定める事実を知つたときは、引き続きその基準議決権数を超える議決権を
保有することについて内閣総理大臣の認可を受けた場合を除き、これを知つた日から一年を経過する日までに当該会社が
当該銀行又はその子会社が合算してその基準議決権数を超える議決権を保有する会社でなくなるよう、所要の措置を
講じなければならない。義務は銀行が負い、特定の者に対して負うものではない。 -/
@[provision "16_2/16", term "銀行は、当該銀行又はその子会社が合算してその基準議決権数を超える議決権を保有している子会社対象会社（当該銀行の子会社及び第一項第十五号に掲げる会社（内閣府令で定める会社を除く。以下この項において同じ。）を除く。）について、同号に掲げる会社となつたことその他内閣府令で定める事実を知つたときは、引き続きその基準議決権数を超える議決権を保有することについて内閣総理大臣の認可を受けた場合を除き、これを知つた日から一年を経過する日までに当該同号に掲げる会社が当該銀行又はその子会社が合算してその基準議決権数を超える議決権を保有する会社でなくなるよう、所要の措置を講じなければならない"
    en "a bank that learns that a company in which it holds voting rights exceeding the base number has become an item (xv) company must take the necessary measures within one year to reduce its holdings"]
def «第十六条の二第十六項の措置義務» (w : «第十六条の二の事実») («当該銀行» «当該会社» : Ref «民法».«人») :
    Option (Duty «民法».«人» «国家行政組織法».«行政機関») :=
  match w.«第十六項の事実を知つた日» «当該銀行» «当該会社» with
  | some d =>
    if «銀行» w.«to銀行の事実» «当該銀行» ∧ ¬ «子会社» w.«to子会社の事実» «当該銀行» «当該会社» ∧
      «合算して基準議決権数を超える議決権を保有する» w.«to子会社の事実»
        («当該銀行又はその子会社» w.«to子会社の事実» «当該銀行») «当該会社» ∧
      «第十六条の二第十六項の事実» d w «当該銀行» «当該会社» ∧
      ¬ w.«第十六項の認可を受けた» «当該銀行» «当該会社» = true then
      some { obligor := .person «当該銀行», owedTo := .none, deadline := .between d («民法».«期間の末日» { «期間» := .years 1, «期間の初日» := d, «午前零時から始まる» := false }) }
    else none
  | none => none

/-- 第十六項の義務を満たす: 一年を経過する日までに基準議決権数を超える議決権を保有する会社でなくなつた。 -/
@[provision "16_2/16"]
def «第十六条の二第十六項の措置義務を満たす» (w : «第十六条の二の事実») («当該銀行» «当該会社» : Ref «民法».«人») :
    Prop :=
  ∀ d ∈ («第十六条の二第十六項の措置義務» w «当該銀行» «当該会社»).toList,
    ∃ e ∈ (w.«基準議決権数を超える議決権を保有する会社でなくなつた日» «当該銀行» «当該会社»).toList,
      d.deadline.metBy e false = true

instance (w : «第十六条の二の事実») (b c : Ref «民法».«人») :
    Decidable («第十六条の二第十六項の措置義務を満たす» w b c) := by
  unfold «第十六条の二第十六項の措置義務を満たす»; infer_instance

/-! ## 第一項 禁止 -/

/-- 第一項: 銀行は、子会社対象会社以外の会社を子会社としてはならない。銀行が基準日において、子会社対象
会社以外の会社を、第三項・第十二項（適用しない）及び第六項・第八項・第十一項・第十四項（第一項の規定にかかわらず
子会社とすることができる）のいずれにもよらずに子会社としている。 -/
@[provision "16_2/1", term "銀行は、次に掲げる会社（以下この条及び次条第一項において「子会社対象会社」という。）以外の会社を子会社としてはならない"
    en "a bank must not hold as a subsidiary any company other than the following companies (eligible subsidiary companies)"]
def «第十六条の二第一項に違反して子会社としている» («基準日» : Date) (w : «第十六条の二の事実»)
    («当該銀行» : Ref «民法».«人») : Prop :=
  «銀行» w.«to銀行の事実» «当該銀行» ∧
  ∃ c ∈ «子会社の一覧» w.«to子会社の事実» «当該銀行»,
    ¬ «子会社対象会社» «基準日» w «当該銀行» c ∧
    ¬ («第十六条の二第三項により第一項を適用しない» «基準日» w «当該銀行» c ∨
      «第十六条の二第六項により子会社とすることができる» «基準日» w «当該銀行» c ∨
      «第十六条の二第八項により引き続き子会社とすることができる» «基準日» w «当該銀行» c ∨
      «第十六条の二第十一項により子会社とすることができる» «基準日» w «当該銀行» c ∨
      «第十六条の二第十二項により適用しない» «基準日» w «当該銀行» c ∨
      «第十六条の二第十四項により引き続き子会社とすることができる» «基準日» w «当該銀行» c)

instance («基準日» : Date) (w : «第十六条の二の事実») (b : Ref «民法».«人») :
    Decidable («第十六条の二第一項に違反して子会社としている» «基準日» w b) := by
  unfold «第十六条の二第一項に違反して子会社としている»; infer_instance

end «銀行法»
